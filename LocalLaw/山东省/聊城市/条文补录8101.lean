import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第三十七条（节选）　供热主管部门应当对供热企业供热质量和服务质量进行监督检查和考核，
对字限定与同案行为核对
-/
def check_4e48627bf47d_37 : Rule :=
  ⟨"供热主管部门", false, .regarding, "供热企业供热质量和服务质量", "进行", "监督检查和考核"⟩
theorem rule_4e48627bf47d_37 (e : Evidence) :
    review check_4e48627bf47d_37 e = .matched ↔ confirmed check_4e48627bf47d_37 e :=
  matched_iff check_4e48627bf47d_37 e
example : tests check_4e48627bf47d_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第六十一条（节选）　市人民代表大会常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_8cc1596624e5_61 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_8cc1596624e5_61 (e : Evidence) :
    review check_8cc1596624e5_61 e = .matched ↔ confirmed check_8cc1596624e5_61 e :=
  matched_iff check_8cc1596624e5_61 e
example : tests check_8cc1596624e5_61 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二十六条（节选）　市、大运河沿线县（市、区）人民政府有关主管部门应当与周边大运河沿线相关市、县（市、区）人民政府有关主管部门建立大运河文化遗产保护传承利用联合执法协作机制，
与字限定与同案行为核对
-/
def check_3f97e241c666_26 : Rule :=
  ⟨"市、大运河沿线县（市、区）人民政府有关主管部门", false, .withParty, "周边大运河沿线相关市、县（市、区）人民政府有关主管部门", "建立", "大运河文化遗产保护传承利用联合执法协作机制"⟩
theorem rule_3f97e241c666_26 (e : Evidence) :
    review check_3f97e241c666_26 e = .matched ↔ confirmed check_3f97e241c666_26 e :=
  matched_iff check_3f97e241c666_26 e
example : tests check_3f97e241c666_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
