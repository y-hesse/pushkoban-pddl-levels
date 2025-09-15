(define
    (domain pushkoban_direction)
    (:requirements :typing :negative-preconditions)

    (:types
        position - object
        direction - object
    )

    (:constants
      up down left right - direction
    )

    (:predicates 
        (adjacent ?x - position ?y - position ?d - direction)
        (has_normal_box ?x - position)
        (has_goal_box ?x - position)
        (has_player ?x - position)
    )


    (:action move-player
        :parameters (?x - position ?y - position ?d - direction)
        :precondition (and 
                        (has_player ?x)
                        (adjacent ?x ?y ?d)
                        (not (has_normal_box ?y))
                        (not (has_goal_box ?y))
                     )
        :effect (and 
                    (has_player ?y)
                    (not (has_player ?x))
                )
    )

    (:action push-normal-box
        :parameters (?x - position ?y - position ?z - position ?d - direction)
        :precondition (and
                        (has_player ?x)
                        (has_normal_box ?y)
                        (adjacent ?x ?y ?d)
                        (adjacent ?y ?z ?d)
                        (not (has_normal_box ?z))
                        (not (has_goal_box ?z))
                     )
        :effect (and
                    (has_normal_box ?z)
                    (not (has_normal_box ?y))
                    (has_player ?y)
                    (not (has_player ?x))
                )
    )

    (:action push-goal-box
        :parameters (?x - position ?y - position ?z - position ?d - direction)
        :precondition (and
                        (has_player ?x)
                        (has_goal_box ?y)
                        (adjacent ?x ?y ?d)
                        (adjacent ?y ?z ?d)
                        (not (has_normal_box ?z))
                        (not (has_goal_box ?z))
                     )
        :effect (and
                    (has_goal_box ?z)
                    (not (has_goal_box ?y))
                    (has_player ?y)
                    (not (has_player ?x))
                )
    )
)
