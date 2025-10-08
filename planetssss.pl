% =======================================
% PLANETS DATABASE — GNU Prolog Version
% =======================================

% planet(Name, OrderFromSun, Diameter_km, DistanceFromSun_million_km, NumOfMoons)

planet(mercury, 1, 4879, 57.9, 0).
planet(venus,   2, 12104, 108.2, 0).
planet(earth,   3, 12742, 149.6, 1).
planet(mars,    4, 6779, 227.9, 2).
planet(jupiter, 5, 139820, 778.6, 79).
planet(saturn,  6, 116460, 1433.5, 83).
planet(uranus,  7, 50724, 2872.5, 27).
planet(neptune, 8, 49244, 4495.1, 14).

% ---------------------------------------
% RULES
% ---------------------------------------

% Planets that have at least one moon
has_moons(Planet) :-
    planet(Planet, _, _, _, Moons),
    Moons > 0.

% Planets larger than a given diameter (in km)
larger_than(Diameter, Planet) :-
    planet(Planet, _, D, _, _),
    D > Diameter.

% The closest planet to the Sun
closest_planet(Planet) :-
    planet(Planet, 1, _, _, _).

% Planets farther than a certain distance (in million km)
beyond_distance(Distance, Planet) :-
    planet(Planet, _, _, D, _),
    D > Distance.

% Get number of moons of a specific planet
moons_of(Planet, Moons) :-
    planet(Planet, _, _, _, Moons).

% Planets with no moons
no_moons(Planet) :-
    planet(Planet, _, _, _, 0).

% ---------------------------------------
% END OF DATABASE
% ---------------------------------------
