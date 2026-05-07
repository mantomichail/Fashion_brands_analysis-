library(ggplot2)

fashion <- data.frame(
  brand = c("Louis Vuitton","Chanel","Hermes","Gucci","Dior",
            "Prada","Burberry","Versace","Balenciaga","Saint Laurent",
            "Zara","H&M","Uniqlo","Mango","Primark","Shein","Gap","Massimo Dutti"),
  category = c("Luxury","Luxury","Luxury","Luxury","Luxury",
               "Luxury","Premium","Premium","Premium","Premium",
               "Fast Fashion","Fast Fashion","Fast Fashion","Fast Fashion","Fast Fashion",
               "Fast Fashion","Fast Fashion","Premium"),
  revenue_billion_eur = c(22.2,16.3,13.0,7.7,8.0,3.9,3.1,0.9,1.8,2.8,
                          23.5,20.0,19.8,3.1,9.5,30.0,13.5,1.8),
  founded_year = c(1854,1910,1837,1921,1946,1913,1856,1978,1917,1961,
                   1975,1947,1949,1984,1969,2008,1969,1991),
  avg_price_eur = c(1500,2000,3000,900,1200,800,600,700,850,750,
                    35,25,30,40,12,8,45,80),
  sustainability_score = c(3,3,2,5,3,4,5,2,2,3,4,5,3,4,2,1,3,4)
)

avg_rev  <- tapply(fashion$revenue_billion_eur, fashion$category, mean)
avg_sust <- tapply(fashion$sustainability_score, fashion$category, mean)

avg_rev_df <- data.frame(
  category = names(avg_rev),
  revenue = as.numeric(avg_rev)
)

avg_sust_df <- data.frame(
  category = names(avg_sust),
  sustainability = as.numeric(avg_sust)
)

ggplot(avg_rev_df, aes(x = category, y = revenue)) +
  geom_bar(stat = 'identity', fill = 'steelblue') +
  labs(title = 'Average Revenue by Category',
       x = 'Category', y = 'Revenue (billion EUR)')

ggplot(avg_sust_df, aes(x = category, y = sustainability)) +
  geom_bar(stat = 'identity', fill = 'darkgreen') +
  labs(title = 'Average Sustainability Score by Category',
       x = 'Category', y = 'Sustainability Score (1-5)')

ggplot(fashion, aes(x = avg_price_eur, y = sustainability_score)) +
  geom_point(color = 'blue', size = 3) +
  geom_text(aes(label = brand), size = 3, vjust = -1) +
  labs(title = 'Average Price vs Sustainability Score',
       x = 'Average Price (EUR)', y = 'Sustainability Score (1-5)')
