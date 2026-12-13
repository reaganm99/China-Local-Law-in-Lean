import Std

/- 《石家庄市肉品管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-04-07
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市肉品管理条例»

/- 原文
第十三条　畜禽定点屠宰厂（点）由市人民政府组织农业农村、生态环境等有关部门依照本条例规定的条件审查，经征求省人民政府畜牧主管部门的意见确定，颁发畜禽定点屠宰证书和畜禽定点屠宰标志牌。
-/

/- 定点屠宰厂（点）的审查与确定程序。由市人民政府组织相关部门按条例条件审查，经征求省人民政府畜牧主管部门意见后确定，颁发证书和标志牌 -/
def designationStepsComplete (reviewed consulted designated certificate sign : Bool) : Prop :=
  reviewed = true ∧ consulted = true ∧ designated = true ∧
    certificate = true ∧ sign = true

theorem designation_requires_consultation_and_sign
    {reviewed consulted designated certificate sign : Bool}
    (h : designationStepsComplete reviewed consulted designated certificate sign) :
    consulted = true ∧ sign = true :=
  ⟨h.2.1, h.2.2.2.2⟩

example : designationStepsComplete true true true true true := by
  unfold designationStepsComplete
  decide

example : ¬ designationStepsComplete true false true true true := by
  unfold designationStepsComplete
  decide

example : ¬ designationStepsComplete true true true true false := by
  unfold designationStepsComplete
  decide

/- 原文
第三十条　肉品经营应当建立索证索票制度。
批发肉品应当如实记载供应方、采购方的名称、地址、联系方式和肉品基本信息。
采购肉品应当保存供货方的基本信息和详细记载肉品名称、进货时间、产地来源、规格、保质期限、数量等内容的票证。
销售肉品应当附有动物检疫、检验标志。禁止转让、伪造、变造肉品的检疫、检验证明和检疫、检验标志。
肉品检疫、检验标志使用管理办法由市畜牧主管部门制定。
-/

/- 批发记录和采购留存的义务。批发环节如实记载供采双方资料及肉品基本信息，采购环节保存供货方基本信息和载明法定内容的票证 -/
def recordkeepingMet (wholesale purchase supplierRecorded buyerRecorded meatRecorded
    supplierInfoKept detailedVoucherKept : Bool) : Prop :=
  (wholesale = true →
    supplierRecorded = true ∧ buyerRecorded = true ∧ meatRecorded = true) ∧
  (purchase = true → supplierInfoKept = true ∧ detailedVoucherKept = true)

theorem wholesaler_purchase_requires_voucher
    {supplierRecorded buyerRecorded meatRecorded supplierInfoKept detailedVoucherKept : Bool}
    (h : recordkeepingMet true true supplierRecorded buyerRecorded meatRecorded
      supplierInfoKept detailedVoucherKept) :
    buyerRecorded = true ∧ detailedVoucherKept = true :=
  ⟨(h.1 rfl).2.1, (h.2 rfl).2⟩

example : recordkeepingMet true true true true true true true := by
  unfold recordkeepingMet
  decide

example : ¬ recordkeepingMet true true true true true true false := by
  unfold recordkeepingMet
  decide

example : recordkeepingMet true false true true true false false := by
  unfold recordkeepingMet
  decide

end LocalLaw.«河北省».«石家庄市».«石家庄市肉品管理条例»
