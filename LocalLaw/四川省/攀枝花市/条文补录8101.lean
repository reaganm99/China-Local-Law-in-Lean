import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第三十七条（节选）　处置建筑垃圾的单位，应当向城市市容和环境卫生主管部门提出申请，
向字限定与同案行为核对
-/
def check_f6dbdcda5567_37 : Rule :=
  ⟨"处置建筑垃圾的单位，", false, .toward, "城市市容和环境卫生主管部门", "提出", "申请"⟩
theorem rule_f6dbdcda5567_37 (e : Evidence) :
    review check_f6dbdcda5567_37 e = .matched ↔ confirmed check_f6dbdcda5567_37 e :=
  matched_iff check_f6dbdcda5567_37 e
example : tests check_f6dbdcda5567_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第六十条（节选）　安宁河流域县人民政府应当与相邻同级人民政府协商解决安宁河流域保护的有关事项；
与字限定与同案行为核对
-/
def check_bfeb50896226_60 : Rule :=
  ⟨"安宁河流域县人民政府", false, .withParty, "相邻同级人民政府", "协商", "解决安宁河流域保护的有关事项"⟩
theorem rule_bfeb50896226_60 (e : Evidence) :
    review check_bfeb50896226_60 e = .matched ↔ confirmed check_bfeb50896226_60 e :=
  matched_iff check_bfeb50896226_60 e
example : tests check_bfeb50896226_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
