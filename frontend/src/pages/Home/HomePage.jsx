import React, { useEffect, useState } from "react";
import MobileGreeting from "./MobileGreeting";
import HeroBanner from "./HeroBanner";
import MobileSpotlightCard from "./MobileSpotlightCard";
import PopularBooks from "./PopularBooks";
import BrowseThemes from "./BrowseThemes";
import MasterCurators from "./MasterCurators";
import BenefitsBanner from "./BenefitBanner";
import { user, spotlightBook, popularBooks, themes, authors } from "./homeData";
import { useTranslation } from "react-i18next";
import { API_URL } from "@/api/auth/login";
import axios from "axios";

export const HomePage = () => {
  const [popularBooksList, setPopularBookList] = useState(popularBooks);
  const [themeList, setThemeList] = useState(themes);
  const [authorList, setAuthorList] = useState(authors);

  const { i18n } = useTranslation();
  const langPrefix = i18n.language === "fa" ? "fa" : "en";

  // popular books API call
  useEffect(() => {
    axios
      .get(`${API_URL}/api/v1/${langPrefix}/books/get_best_20_books/`)
      .then((response) => {
        if (Array.isArray(response.data) && response.data.length > 0) {
          setPopularBookList(response.data.slice(0, 4));
        }
      })
      .catch((error) => {
        console.error("Error fetching popular books:", error);
      });
  }, [langPrefix]);

  // theme list api call
  useEffect(() => {
    axios
      .get(`${API_URL}/api/v1/${langPrefix}/categories/`)
      .then((response) => {
        if (Array.isArray(response.data) && response.data.length > 0) {
          setThemeList(response.data);
        }
      })
      .catch((error) => {
        console.log("Error fetching categories:", error);
      });
  }, [langPrefix]);

  // author api call
  useEffect(() => {
    axios
      .get(`${API_URL}/api/v1/${langPrefix}/authors/`)
      .then((response) => {
        if (Array.isArray(response.data) && response.data.length > 0) {
          setAuthorList(response.data.slice(0, 3));
        }
      })
      .catch((error) => {
        console.log("Error fetching authors:", error);
      });
  }, [langPrefix]);

  return (
    <div className="page-container">
      <main className="content-container home-main">
        <MobileGreeting name={user.name} streakDays={user.streakDays} />
        <HeroBanner name={user.name} spotlightBook={spotlightBook} />
        <MobileSpotlightCard book={spotlightBook} />
        <PopularBooks books={popularBooksList} />
        <BrowseThemes themes={themeList} />
        <MasterCurators authors={authorList} />
        <BenefitsBanner />
      </main>
    </div>
  );
};

export default HomePage;
  