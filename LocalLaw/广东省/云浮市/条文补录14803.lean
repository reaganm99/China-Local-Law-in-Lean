import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第十八条（节选）　制造业企业在工业性质国有建设用地上已确权登记的厂房、仓库等物业，其国有建设用地使用权及房屋所有权可以按规定申请办理分割并办理不动产登记。
可选办理依据核对
-/
def check_116f64bd05ae_18 : Rule :=
  ⟨"制造业企业在工业性质国有建设用地上已确权登记的厂房、仓库等物业，其国有建设用地使用权及房屋所有权可以", true, "按规定", "申请办理分割并办理不动产登记", .rules, false⟩
theorem rule_116f64bd05ae_18 (e : Evidence) :
    review check_116f64bd05ae_18 e = .met ↔ observed check_116f64bd05ae_18 e :=
  met_iff check_116f64bd05ae_18 e
example : tests check_116f64bd05ae_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
