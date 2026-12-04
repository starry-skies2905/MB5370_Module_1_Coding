library(tidyverse)
library(ggplot2)
mpg
?mpg

# Create your first ggplot
ggplot(data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy))

# Aesthetic mappings
ggplot (data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy, colour = class))
ggplot (data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy, size = class))
# Warning: Using size for a discrete variable is not advised.
ggplot (data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy, alpha = class))
ggplot (data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy, shape = class))
ggplot (data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy), color = "blue")

# Facet and panel plots
ggplot (data = mpg) + 
  geom_point(mapping = aes(x = displ, y = hwy)) +
  facet_wrap(~ class, nrow = 2)
ggplot(data = mpg)+
  geom_point(mapping = aes (x = displ, y = hwy)) +
  facet_grid (drv ~ cyl)
ggplot(data = mpg)+
  geom_point(mapping = aes (x = displ, y = hwy)) +
  facet_grid (. ~ cyl)

# Fitting simple lines
ggplot(data = mpg) +
  #geom_point(mapping = aes (x = displ, y = hwy)) # points horrible
ggplot(data = mpg) + 
  geom_smooth(mapping = aes (x = displ, y = hwy)) # try smooth line
ggplot(data = mpg) +
  geom_smooth(mapping = aes(x = displ, y = hwy, linetype = drv))
# Groupping
ggplot (data = mpg) +
  geom_smooth(mapping = aes(x = displ, y = hwy, group = drv))
ggplot (data = mpg) +
  geom_smooth(mapping = aes(x = displ, y = hwy, color = drv),
              show.legend = FALSE,)
# Multiple geoms
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy)) +
  geom_smooth(mapping = aes(x = displ, y = hwy))
ggplot(data = mpg, mapping = aes(x = displ, y = hwy)) +
  geom_point() +
  geom_smooth()
ggplot(data = mpg, mapping = aes(x = displ, y = hwy)) +
  geom_point(mapping = aes(color = class)) +
  geom_smooth()
ggplot(data = mpg, mapping = aes(x = displ, y = hwy)) +
  geom_point(mapping = aes(color = class)) +
  geom_smooth(data = filter(mpg, class == "subcompact"), se = FALSE)

# Plotting statistics
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut))
 ggplot(data = diamonds) +
   stat_count(mapping = aes(x = cut))

 # Overriding defaults in ggplot2
 demo <- tribble(
   ~cut,           ~freq,
   "Fair",          1610,
   "Good",          4906,
   "Very Good",     12082,
   "Premium",       13791,
   "Ideal",         21551
   )
demo 
ggplot(data = demo) +
  geom_bar(mapping = aes(x = cut, y = freq), stat = "identity")
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, y = stat(prop),group = 1))
# Warning: 'stat(prop)' was deprecated in ggplot2 3.4.0.

# Plotting statistical details
ggplot(data = diamonds) +
  stat_summary(
    mapping = aes(x = cut, y = depth),
    fun.min = min,
    fun.max = max,
    fun = median
  )

# Aesthetic adjustments
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut,colour = cut))
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = cut))
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = clarity))
# To alter transpency (alpha)
ggplot(data = diamonds, mapping = aes(x = cut, fill = clarity)) +
  geom_bar(alpha = 1/5, position = "identity")
# To color the bar outlines with no fill color
ggplot(data = diamonds, mapping = aes(x = cut, colour = clarity)) +
  geom_bar(fill = NA, position = "identity")
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = clarity), position = "fill")
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = clarity), position = "dodge")
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy), position = "jitter")
