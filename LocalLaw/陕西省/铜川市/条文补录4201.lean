import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第六条（节选）　市人民政府应当按照国家有关规定建立健全耀州窑陶瓷人才奖励、激励制度，对符合下列条件之一的组织或者个人给予奖励：（一）在耀州窑陶瓷工艺传承创新、人才培养以及耀州窑陶瓷文化挖掘、整理、研究工作中取得显著成绩的；（二）在耀州窑陶瓷文化保护传承、活化利用、产业创新发展等方面做出重大贡献的。
列举条件择一核对
-/
def check_5f837c21fe33_6 : Rule := ⟨"市人民政府应当按照国家有关规定建立健全耀州窑陶瓷人才奖励、激励制度，对符合", "下列条件之一的组织或者个人给予奖励",
    "在耀州窑陶瓷工艺传承创新、人才培养以及耀州窑陶瓷文化挖掘、整理、研究工作中取得显著成绩的", "在耀州窑陶瓷文化保护传承、活化利用、产业创新发展等方面做出重大贡献的", [], none⟩
theorem rule_5f837c21fe33_6 (e : Evidence) :
    review check_5f837c21fe33_6 e = .triggered ↔ hit check_5f837c21fe33_6 e :=
  hit_iff check_5f837c21fe33_6 e
example : tests check_5f837c21fe33_6 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
