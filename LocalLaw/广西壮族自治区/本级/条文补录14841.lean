import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十一条（节选）　建筑垃圾运输应当按照规定路线行驶，
明示办理依据核对
-/
def check_1bb91f5e4999_31 : Rule :=
  ⟨"建筑垃圾运输应当", false, "按照规定", "路线行驶", .rules, false⟩
theorem rule_1bb91f5e4999_31 (e : Evidence) :
    review check_1bb91f5e4999_31 e = .met ↔ observed check_1bb91f5e4999_31 e :=
  met_iff check_1bb91f5e4999_31 e
example : tests check_1bb91f5e4999_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十五条（节选）　负有安全生产监督管理职责的部门、乡镇人民政府、街道办事处、功能区管理机构，应当按照各自职责，建立健全安全生产日常检查制度，
明示办理依据核对
-/
def check_5a84430c13b4_45 : Rule :=
  ⟨"负有安全生产监督管理职责的部门、乡镇人民政府、街道办事处、功能区管理机构，应当", false, "按照各自职责", "建立健全安全生产日常检查制度", .division, false⟩
theorem rule_5a84430c13b4_45 (e : Evidence) :
    review check_5a84430c13b4_45 e = .met ↔ observed check_5a84430c13b4_45 e :=
  met_iff check_5a84430c13b4_45 e
example : tests check_5a84430c13b4_45 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
