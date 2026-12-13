import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十三条（节选）　处置建筑垃圾的单位，应当向建筑垃圾所在地的市、县（区）市容环境卫生行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_e96b4b3ef705_33 : Rule :=
  ⟨"处置建筑垃圾的单位，", false, .toward, "建筑垃圾所在地的市、县（区）市容环境卫生行政主管部门", "提出", "申请"⟩
theorem rule_e96b4b3ef705_33 (e : Evidence) :
    review check_e96b4b3ef705_33 e = .matched ↔ confirmed check_e96b4b3ef705_33 e :=
  matched_iff check_e96b4b3ef705_33 e
example : tests check_e96b4b3ef705_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
