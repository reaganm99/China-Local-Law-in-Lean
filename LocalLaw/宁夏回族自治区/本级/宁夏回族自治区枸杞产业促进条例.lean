import Std

/- 《宁夏回族自治区枸杞产业促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-06-02，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区枸杞产业促进条例»

/- 原文
第十八条　自治区人民政府应当将通过自治区级鉴定的枸杞生产、加工机械设备纳入农机具购置补贴范围。
对购买纳入农机具购置补贴范围的枸杞生产、加工机械设备的生产经营者，按照有关规定给予补贴优惠。
-/

/- 第二款。生产经营者购买纳入农机具购置补贴范围的枸杞生产或加工机械设备，并符合有关规定时，给予补贴优惠。 -/
def qualifiesForEquipmentSubsidy
    (isOperator isGojiEquipment listed purchased meetsOtherRules : Bool) : Prop :=
  isOperator = true ∧ isGojiEquipment = true ∧ listed = true ∧
    purchased = true ∧ meetsOtherRules = true

theorem purchaseRequiredForSubsidy {operator equipment listed purchased other : Bool}
    (h : qualifiesForEquipmentSubsidy operator equipment listed purchased other) :
    purchased = true := h.2.2.2.1

example : qualifiesForEquipmentSubsidy true true true true true := by
  unfold qualifiesForEquipmentSubsidy
  decide

example : ¬ qualifiesForEquipmentSubsidy true true true false true := by
  unfold qualifiesForEquipmentSubsidy
  decide

/- 原文
第四十八条　违反本条例规定，未执行枸杞种植信息登记备案制度或者进货检查验收、出厂检验、批发销售记录制度的，由县级以上人民政府林业草原（枸杞）管理部门或者市场监督管理部门依据职权责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业。
-/

/- 罚款条件及金额。违反所列登记或记录制度且拒不改正的，罚款五千元以上五万元以下。 -/
def qualifiesForRecordkeepingFine
    (violatedRecordkeeping refusedCorrection : Bool) (amount : Nat) : Prop :=
  violatedRecordkeeping = true ∧ refusedCorrection = true ∧
    5000 ≤ amount ∧ amount ≤ 50000

theorem noFineAfterCorrection (violated : Bool) (amount : Nat) :
    ¬ qualifiesForRecordkeepingFine violated false amount := by
  intro h
  cases h.2.1

example : qualifiesForRecordkeepingFine true true 5000 := by
  unfold qualifiesForRecordkeepingFine
  decide

example : ¬ qualifiesForRecordkeepingFine true true 50001 := by
  unfold qualifiesForRecordkeepingFine
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区枸杞产业促进条例»
