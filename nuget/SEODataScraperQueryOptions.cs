using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.SEODataScraper
{
    /// <summary>
    /// Query options for the SEO Data Scraper API
    /// </summary>
    public class SEODataScraperQueryOptions
    {
        /// <summary>
        /// The URL of the web page to scrape SEO data from (a full URL or a bare domain such as example.com; https:// is assumed when no scheme is given)
        /// </summary>
        [JsonProperty("url")]
        public string Url { get; set; }
    }
}
