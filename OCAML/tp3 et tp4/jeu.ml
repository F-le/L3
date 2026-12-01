#use "deck.ml";;

let un_tour l1 l2 =
  match l1, l2 with
  | c1 :: q1, c2 :: q2 ->
      let resultat = compare c1 c2 in

      if resultat >= 0 then
        (append q1 [c1; c2], q2)
      else
        (q1, append q2 [c2; c1])

  | _ -> failwith "Un joueur n'a plus de cartes"
;;

let bataille_ouverte () =
  let (jeu1, jeu2) = distribue () in

  let rec joue jeu1 jeu2 =
    match jeu1, jeu2 with
    | [], _ -> (0, jeu2)
    | _, [] -> (jeu1, 0)
    | _ ->
        let (nouveau_jeu1, nouveau_jeu2) =
          un_tour jeu1 jeu2
        in
        joue nouveau_jeu1 nouveau_jeu2
  in

  joue jeu1 jeu2
;;

let strategie_premiere jeu =0
;;

let strategie_aleatoire jeu =Random.int (length jeu)
;;

let un_tour strategie1 strategie2 jeu1 jeu2 =
  match jeu1, jeu2 with
  | [], _ | _, [] ->
      failwith "Un joueur n'a plus de cartes"

  | _ ->
      let i1 = strategie1 jeu1 in
      let i2 = strategie2 jeu2 in

      let (c1, reste1) = pop_element jeu1 i1 in
      let (c2, reste2) = pop_element jeu2 i2 in

      let resultat = compare c1 c2 in

      if resultat >= 0 then
        (append reste1 [c1; c2], reste2)
      else
        (reste1, append reste2 [c2; c1])
;;

let bataille_ouverte strategie1 strategie2 () =
  let (jeu1, jeu2) = distribue () in

  let rec joue jeu1 jeu2 =
    match jeu1, jeu2 with
    | [], _ -> (jeu1, jeu2)
    | _, [] -> (jeu1, jeu2)

    | _ ->
        let (nouveau_jeu1, nouveau_jeu2) =
          un_tour strategie1 strategie2 jeu1 jeu2
        in

        joue nouveau_jeu1 nouveau_jeu2
  in

  joue jeu1 jeu2
;;

let resultat1 =bataille_ouverte strategie_premiere strategie_premiere ()
;;

let resultat2 = bataille_ouverte strategie_premiere strategie_aleatoire ()
;;

let resultat3 = bataille_ouverte strategie_aleatoire strategie_aleatoire ()
;;