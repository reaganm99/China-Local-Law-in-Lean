import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十五条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_97292c2c5e99_65 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究"⟩
theorem rule_97292c2c5e99_65 (e : Evidence) :
    review check_97292c2c5e99_65 e = .matched ↔ confirmed check_97292c2c5e99_65 e :=
  matched_iff check_97292c2c5e99_65 e
example : tests check_97292c2c5e99_65 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第二十八条（节选）　排水行政主管部门应当在公共排水设施的关键位置设置保护标识。
在字限定与同案行为核对
-/
def check_f9432a4443f3_28 : Rule :=
  ⟨"排水行政主管部门", false, .setting, "公共排水设施的关键位置", "设置", "保护标识"⟩
theorem rule_f9432a4443f3_28 (e : Evidence) :
    review check_f9432a4443f3_28 e = .matched ↔ confirmed check_f9432a4443f3_28 e :=
  matched_iff check_f9432a4443f3_28 e
example : tests check_f9432a4443f3_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
