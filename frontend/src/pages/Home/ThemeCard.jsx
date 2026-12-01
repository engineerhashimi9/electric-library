import React from "react";
import { useTranslation } from "react-i18next";
import { Link } from "react-router-dom";
import { getLocalized } from "@/utils/langHelper";
import { API_URL } from "@/api/auth/login";

export default function ThemeCard({ theme }) {
  const { i18n } = useTranslation();
  const lang = i18n.language;

  const name = getLocalized(theme.name, lang);
  const works = theme.works
    ? getLocalized(theme.works, lang)
    : theme.description || "";
  const genreVal = typeof theme.name === "object" ? theme.name.en : theme.name;

  const rawIcon = theme.icon_url || theme.icon;
  const iconSrc = rawIcon
    ? rawIcon.startsWith("http")
      ? rawIcon
      : rawIcon.startsWith("/categories/")
        ? `${API_URL}${rawIcon}`
        : rawIcon.startsWith("/")
          ? rawIcon
          : `/${rawIcon}`
    : "/litrary.png";

  return (
    <Link
      to={`/explorebooks?genre=${encodeURIComponent(genreVal)}`}
      className="theme-card-box"
      title={`Explore ${name}`}
    >
      <div className="theme-icon-circle">
        <img
          style={{ width: "100%", height: "100%", objectFit: "cover" }}
          src={iconSrc}
          alt=""
          aria-hidden="true"
        />
      </div>
      <div
        style={{
          display: "flex",
          flexDirection: "column",
          gap: "2px",
          width: "100%",
        }}
      >
        <h3 className="theme-name">{name}</h3>
        <p className="theme-count">{works}</p>
      </div>
    </Link>
  );
}
