import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十五条（节选）　经申请列入名录的陶瓷文化资源，有下列情形之一的，应当退出名录：（一）陶瓷文化资源消失或者丧失保护价值的；（二）技艺代表人丧失传承、传播能力，难以履行传承义务的或者无正当理由不履行传承义务的；（三）其他应当退出名录的情形。
列举情形择一核对
-/
def check_1b8a3df69929_15 : Rule := ⟨"经申请列入名录的陶瓷文化资源，有", "下列情形之一的，应当退出名录",
    "陶瓷文化资源消失或者丧失保护价值的", "技艺代表人丧失传承、传播能力，难以履行传承义务的或者无正当理由不履行传承义务的", ["其他应当退出名录的情形"], some "其他应当退出名录的情形"⟩
theorem rule_1b8a3df69929_15 (e : Evidence) :
    review check_1b8a3df69929_15 e = .triggered ↔ hit check_1b8a3df69929_15 e :=
  hit_iff check_1b8a3df69929_15 e
example : tests check_1b8a3df69929_15 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
