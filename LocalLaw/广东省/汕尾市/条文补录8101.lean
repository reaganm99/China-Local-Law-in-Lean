import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第十四条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构应当对立法建议项目进行初步审查，
对字限定与同案行为核对
-/
def check_689b32c685c6_14 : Rule :=
  ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", false, .regarding, "立法建议项目", "进行", "初步审查"⟩
theorem rule_689b32c685c6_14 (e : Evidence) :
    review check_689b32c685c6_14 e = .matched ↔ confirmed check_689b32c685c6_14 e :=
  matched_iff check_689b32c685c6_14 e
example : tests check_689b32c685c6_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五十三条（节选）　市人民代表大会常务委员会法制工作机构可以对有关具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_689b32c685c6_53 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_689b32c685c6_53 (e : Evidence) :
    review check_689b32c685c6_53 e = .matched ↔ confirmed check_689b32c685c6_53 e :=
  matched_iff check_689b32c685c6_53 e
example : tests check_689b32c685c6_53 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第十八条（节选）　海砂开采人应当在批准的开采期限内进行开采，
在字限定与同案行为核对
-/
def check_6e496d53be81_18 : Rule :=
  ⟨"海砂开采人", false, .setting, "批准的开采期限内", "进行", "开采"⟩
theorem rule_6e496d53be81_18 (e : Evidence) :
    review check_6e496d53be81_18 e = .matched ↔ confirmed check_6e496d53be81_18 e :=
  matched_iff check_6e496d53be81_18 e
example : tests check_6e496d53be81_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
