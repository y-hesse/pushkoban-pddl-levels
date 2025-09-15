(define
    (domain pushkoban)
    (:requirements :typing :conditional-effects :negative-preconditions :derived-predicates)

    (:predicates (adjacent ?x ?y) (adjacent_2 ?x ?y) (has_normal_box ?x) (has_goal_box ?x) (has_player ?x) (quad_connected ?a ?b ?c ?d) (push ?x ?y ?z))

    (:derived (quad_connected ?a ?b ?c ?d)
        (and
            (adjacent ?a ?b)
            (adjacent ?b ?c)
            (adjacent ?c ?d)
            (adjacent ?d ?a)
            (not (adjacent ?a ?c))
            (not (adjacent ?b ?d))
        )
    )

    (:derived (push ?x ?y ?z)
        (and
          (adjacent ?x ?y) (adjacent ?y ?z) (adjacent_2 ?x ?z)
        )
    )

    (:action move-player
        :parameters (?x ?y)
        :precondition (and (adjacent ?x ?y) (not (has_normal_box ?y)) (not (has_goal_box ?y)) (has_player ?x))
        :effect (and (has_player ?y) (not (has_player ?x)))
    )

    (:action push-normal-box
        :parameters (?x ?y ?z)
        :precondition (and (has_player ?x) (has_normal_box ?y) (not (has_normal_box ?z)) (not (has_goal_box ?z)) (adjacent ?x ?y) (adjacent ?y ?z) (adjacent_2 ?x ?z))
        :effect (and (has_normal_box ?z) (not (has_normal_box ?y)) (has_player ?y) (not (has_player ?x)))
    )

    (:action push-goal-box
        :parameters (?x ?y ?z)
        :precondition (and (has_player ?x) (has_goal_box ?y) (not (has_normal_box ?z)) (not (has_goal_box ?z)) (adjacent ?x ?y) (adjacent ?y ?z) (adjacent_2 ?x ?z))
        :effect (and (has_goal_box ?z) (not (has_goal_box ?y)) (has_player ?y) (not (has_player ?x)))
    )
)
