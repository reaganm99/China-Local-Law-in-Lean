import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第十条（节选）　下列房地产登记，当事人可以单独申请：（一）初始登记；（二）因继承或者遗赠取得房地产权利的登记；（三）因人民法院已经发生法律效力的判决、裁定或者调解取得房地产权利的登记；（四）因仲裁机构已经发生法律效力的裁决、调解取得房地产权利的登记；（五）名称、地址或者房地产用途等变更的登记；（六）注销登记；（七）因房地产权属证书灭失、破损而重新申领、换领的登记；（八）法律、法规规定的其他情形。
列举事项的分项归属
-/
def check_449cd5692bdf_10 : Rule :=
  ⟨"下列房地产登记，当事人可以单独申请：", .candidate, ["初始登记", "因继承或者遗赠取得房地产权利的登记", "因人民法院已经发生法律效力的判决、裁定或者调解取得房地产权利的登记", "因仲裁机构已经发生法律效力的裁决、调解取得房地产权利的登记", "名称、地址或者房地产用途等变更的登记", "注销登记", "因房地产权属证书灭失、破损而重新申领、换领的登记", "法律、法规规定的其他情形"]⟩
theorem rule_449cd5692bdf_10 (e : Evidence) :
    confirmed check_449cd5692bdf_10 e = true ↔ e.sameCase = true ∧ e.common check_449cd5692bdf_10.head = .yes ∧
      (∃ s ∈ check_449cd5692bdf_10.items, matched check_449cd5692bdf_10 e s = true) ∧
      (requiresAll check_449cd5692bdf_10.mode = true → ∀ s ∈ check_449cd5692bdf_10.items, accounted check_449cd5692bdf_10 e s = true) :=
  confirmed_iff check_449cd5692bdf_10 e
set_option maxRecDepth 4096 in
example : tests check_449cd5692bdf_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十一条（节选）　培育、传承和弘扬良好家风，自觉遵守下列弘扬家庭传统美德的行为：（一）家庭成员之间和睦相处，自觉履行抚养、扶养、赡养义务；（二）夫妻互相忠实、互相尊重、勤俭持家；（三）尊敬长辈，经常关心、看望、照料老人；（四）关爱未成年人身心健康，从小培养文明行为习惯；（五）邻里之间友善相待，互帮互助，尊重他人隐私和生活方式；（六）其他体现家庭美德的行为。
列举事项的分项归属
-/
def check_a7368e6db50d_21 : Rule :=
  ⟨"培育、传承和弘扬良好家风，自觉遵守下列弘扬家庭传统美德的行为：", .candidate, ["家庭成员之间和睦相处，自觉履行抚养、扶养、赡养义务", "夫妻互相忠实、互相尊重、勤俭持家", "尊敬长辈，经常关心、看望、照料老人", "关爱未成年人身心健康，从小培养文明行为习惯", "邻里之间友善相待，互帮互助，尊重他人隐私和生活方式", "其他体现家庭美德的行为"]⟩
theorem rule_a7368e6db50d_21 (e : Evidence) :
    confirmed check_a7368e6db50d_21 e = true ↔ e.sameCase = true ∧ e.common check_a7368e6db50d_21.head = .yes ∧
      (∃ s ∈ check_a7368e6db50d_21.items, matched check_a7368e6db50d_21 e s = true) ∧
      (requiresAll check_a7368e6db50d_21.mode = true → ∀ s ∈ check_a7368e6db50d_21.items, accounted check_a7368e6db50d_21 e s = true) :=
  confirmed_iff check_a7368e6db50d_21 e
set_option maxRecDepth 4096 in
example : tests check_a7368e6db50d_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
