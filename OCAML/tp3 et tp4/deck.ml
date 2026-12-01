#use "cartes.ml";;

let faces = [Deux; Trois; Quatre; Cinq; Six; Sept; Huit; Neuf; Dix; Valet; Dame; Roi; As];;

let couleurs = [Pique; Coeur; Carreau; Trefle];;

let deck =map (fun (valeur, couleur) -> { valeur = valeur; couleur = couleur }) (combine faces couleurs)
;;

let rec map f l =
  match l with
  | [] -> []
  | t :: q -> f t :: map f q
;;

let rec append l1 l2 =
  match l1 with
  | [] -> l2
  | t :: q -> t :: append q l2
;;

let rec associe x l =
  match l with
  | [] -> []
  | t :: q -> (t, x) :: associe x q
;;

let rec combine l1 l2 =
  match l2 with
  | [] -> []
  | t :: q -> append (associe t l1) (combine l1 q)
;;

let rec length l =
  match l with
  | [] -> 0
  | _ :: q -> 1 + length q
;;

let rec pop l i =
  match l with
  | [] -> failwith "Indice invalide"
  | t :: q ->
      if i < 0 then failwith "Indice invalide"
      else if i = 0 then q
      else t :: pop q (i - 1)
;;

let rec pop_element l i =
  match l with
  | [] -> failwith "Indice invalide"
  | t :: q ->
      if i < 0 then failwith "Indice invalide"
      else if i = 0 then (t, q)
      else
        let (element, reste) = pop_element q (i - 1) in
        (element, t :: reste)
;;

let rec melange l =
  match l with
  | [] -> []
  | _ ->
      let n = length l in
      let i = Random.int n in
      let (element, reste) = pop_element l i in
      element :: melange reste
;;

let rec separe l i =
  if i < 0 then
    failwith "Indice invalide"
  else
    match l with
    | [] ->
        if i = 0 then ([], [])
        else failwith "Indice trop grand"
    | t :: q ->
        if i = 0 then ([], l)
        else
          let (gauche, droite) = separe q (i - 1) in
          (t :: gauche, droite)
;;

let distribue () = let jeu = melange deck in 
                    separe jeu 26
;;