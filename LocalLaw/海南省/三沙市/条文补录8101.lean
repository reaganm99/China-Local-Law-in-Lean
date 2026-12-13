import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第十八条（节选）　新的一届市人民政府领导人员依法选举产生后，市长应当在两个月内提请市人大常委会决定任命属于市人民政府组成人员的秘书长、局长、委员会主任。
在字限定与同案行为核对
-/
def check_6d38f7a3b3a0_18 : Rule :=
  ⟨"新的一届市人民政府领导人员依法选举产生后，市长", false, .setting, "两个月内", "提请", "市人大常委会决定任命属于市人民政府组成人员的秘书长、局长、委员会主任"⟩
theorem rule_6d38f7a3b3a0_18 (e : Evidence) :
    review check_6d38f7a3b3a0_18 e = .matched ↔ confirmed check_6d38f7a3b3a0_18 e :=
  matched_iff check_6d38f7a3b3a0_18 e
example : tests check_6d38f7a3b3a0_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第六十六条（节选）　市人大常委会法制工作机构可以对市地方性法规有关具体问题的询问进行研究后予以答复，
对字限定与同案行为核对
-/
def check_31c058ae6067_66 : Rule :=
  ⟨"市人大常委会法制工作机构", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究后予以答复"⟩
theorem rule_31c058ae6067_66 (e : Evidence) :
    review check_31c058ae6067_66 e = .matched ↔ confirmed check_31c058ae6067_66 e :=
  matched_iff check_31c058ae6067_66 e
example : tests check_31c058ae6067_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第六条（节选）　新建、改建、扩建海岸工程或者海洋工程建设项目，建设项目单位应当对可能影响海龟生存水域、场所和条件的情况进行科学调查和评估，
对字限定与同案行为核对
-/
def check_3158c292a873_6 : Rule :=
  ⟨"新建、改建、扩建海岸工程或者海洋工程建设项目，建设项目单位", false, .regarding, "可能影响海龟生存水域、场所和条件的情况", "进行", "科学调查和评估"⟩
theorem rule_3158c292a873_6 (e : Evidence) :
    review check_3158c292a873_6 e = .matched ↔ confirmed check_3158c292a873_6 e :=
  matched_iff check_3158c292a873_6 e
example : tests check_3158c292a873_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
