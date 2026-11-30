-module(leap).
-export([leap_year/1]).

leap_year(Year) when Year rem 4 /= 0 -> false;
leap_year(Year) when Year rem 4 == 0 ->
  if
    Year rem 100 /= 0 -> true;
    Year rem 100 == 0 ->
      if
        Year rem 400 /= 0 -> false;
        Year rem 400 == 0 -> true
      end
  end.