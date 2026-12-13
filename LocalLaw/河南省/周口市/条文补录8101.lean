import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第四十条（节选）　处置建筑垃圾的单位，应当向城市市容环境卫生行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_36b59f62c8a6_40 : Rule :=
  ⟨"处置建筑垃圾的单位，", false, .toward, "城市市容环境卫生行政主管部门", "提出", "申请"⟩
theorem rule_36b59f62c8a6_40 (e : Evidence) :
    review check_36b59f62c8a6_40 e = .matched ↔ confirmed check_36b59f62c8a6_40 e :=
  matched_iff check_36b59f62c8a6_40 e
example : tests check_36b59f62c8a6_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第九条（节选）　市人民政府应当与郑州市、开封市、许昌市人民政府加强区域协同，
与字限定与同案行为核对
-/
def check_d6b620e80e3c_9 : Rule :=
  ⟨"市人民政府", false, .withParty, "郑州市、开封市、许昌市人民政府", "加强", "区域协同"⟩
theorem rule_d6b620e80e3c_9 (e : Evidence) :
    review check_d6b620e80e3c_9 e = .matched ↔ confirmed check_d6b620e80e3c_9 e :=
  matched_iff check_d6b620e80e3c_9 e
example : tests check_d6b620e80e3c_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
