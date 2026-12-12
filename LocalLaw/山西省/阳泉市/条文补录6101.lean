import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第三十四条（节选）　物业服务人依法享受相关政策和税收优惠，并履行以下职责：（一）按照物业服务合同约定提供物业服务并收取费用；（二）听取业主的意见和建议，接受业主监督；
列举前两项归类核对
-/
def check_464a96bedbd1_34 : Rule :=
  ⟨"物业服务人依法享受相关政策和税收优惠，并履行以下职责", .member, "按照物业服务合同约定提供物业服务并收取费用", "听取业主的意见和建议，接受业主监督"⟩
theorem rule_464a96bedbd1_34 (e : Evidence) (i : Position) :
    review check_464a96bedbd1_34 e i = .listed ↔
    e.applies check_464a96bedbd1_34 i (words check_464a96bedbd1_34 i) = .yes ∧
    e.fact check_464a96bedbd1_34 i (words check_464a96bedbd1_34 i) = .yes :=
  positive_iff check_464a96bedbd1_34 e i
example : tests check_464a96bedbd1_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第三十六条（节选）　物业服务人应当在物业管理区域内显著位置公示以下信息：（一）物业服务企业的营业执照、物业管理区域的负责人、联系方式、物业服务投诉电话；（二）物业服务内容和标准、收费标准和方式等；
列举前两项分别核对
-/
def check_464a96bedbd1_36 : Rule :=
  ⟨"物业服务人应当在物业管理区域内显著位置公示以下信息", .must, "物业服务企业的营业执照、物业管理区域的负责人、联系方式、物业服务投诉电话", "物业服务内容和标准、收费标准和方式等"⟩
theorem rule_464a96bedbd1_36 (e : Evidence) (i : Position) :
    review check_464a96bedbd1_36 e i = .fulfilled ↔
    e.applies check_464a96bedbd1_36 i (words check_464a96bedbd1_36 i) = .yes ∧
    e.fact check_464a96bedbd1_36 i (words check_464a96bedbd1_36 i) = .yes :=
  positive_iff check_464a96bedbd1_36 e i
example : tests check_464a96bedbd1_36 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
