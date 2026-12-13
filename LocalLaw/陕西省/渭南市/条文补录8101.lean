import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第六十三条（节选）　市人民代表大会常务委员会法制工作委员会可以对市地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_c2820e8b8453_63 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_c2820e8b8453_63 (e : Evidence) :
    review check_c2820e8b8453_63 e = .matched ↔ confirmed check_c2820e8b8453_63 e :=
  matched_iff check_c2820e8b8453_63 e
example : tests check_c2820e8b8453_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十条（节选）　编制或者修改城市道路、绿地、水系统、排水防涝等专项规划，应当与海绵城市专项规划充分衔接。
与字限定与同案行为核对
-/
def check_8e637a517c4f_10 : Rule :=
  ⟨"编制或者修改城市道路、绿地、水系统、排水防涝等专项规划，", false, .withParty, "海绵城市专项规划充分", "衔接", ""⟩
theorem rule_8e637a517c4f_10 (e : Evidence) :
    review check_8e637a517c4f_10 e = .matched ↔ confirmed check_8e637a517c4f_10 e :=
  matched_iff check_8e637a517c4f_10 e
example : tests check_8e637a517c4f_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
