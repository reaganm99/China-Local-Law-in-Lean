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


/- 《石家庄市肉品管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-04-07
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市肉品管理条例».Extra4

/- 原文
第四条　猪、牛、羊、鸡实行定点屠宰、集中检疫，其肉品实行定点批发、城区内定位销售。
-/

/- 列举畜禽及肉品的定点管理。猪、牛、羊、鸡实行定点屠宰、集中检疫，肉品定点批发且城区内定位销售 -/
inductive MeatSpecies where
  | pig | cattle | sheep | chicken | other
  deriving DecidableEq

def designatedMeatManagement : MeatSpecies → Bool
  | .pig | .cattle | .sheep | .chicken => true
  | .other => false

def locatedRetail (species : MeatSpecies) (inUrbanArea : Bool) : Bool :=
  designatedMeatManagement species && inUrbanArea

theorem listed_products_require_located_urban_sale (species : MeatSpecies)
    (listed : species ≠ .other) : locatedRetail species true = true := by
  cases species
  all_goals first | rfl | exact False.elim (listed rfl)

example : locatedRetail .chicken true = true := by decide
example : locatedRetail .pig false = false := by decide

/- 原文
第八条　动物卫生监督机构负责畜禽及其肉品的检疫。
-/

/- 检疫行政职责归属。动物卫生监督机构负责畜禽及其肉品的检疫 -/
inductive InspectionSubject where
  | livestockAndPoultry | meatProducts | unrelated
inductive InspectionAuthority where
  | animalHealthSupervision
  deriving DecidableEq

def inspectionAuthority : InspectionSubject → Option InspectionAuthority
  | .livestockAndPoultry | .meatProducts => some .animalHealthSupervision
  | .unrelated => none

theorem livestock_and_meat_share_quarantine_authority :
    inspectionAuthority .livestockAndPoultry = some .animalHealthSupervision ∧
    inspectionAuthority .meatProducts = some .animalHealthSupervision := by decide

example : inspectionAuthority .meatProducts = some .animalHealthSupervision := by decide
example : inspectionAuthority .unrelated ≠ some .animalHealthSupervision := by decide

/- 原文
第十条　县级动物卫生监督机构依法向定点屠宰厂（点）派驻（出）官方兽医，按有关法律、法规规定实施检疫。
对屠宰检疫合格的肉品，由官方兽医出具检疫证明，并监督屠宰厂、点在畜禽肉品或者规定的肉品包装物上加施检疫标志；对检疫不合格的肉品，监督屠宰企业按国家有关规定进行无害化处理或销毁。
-/

/- 派驻及检疫结果对应的行政职责。县级动物卫生监督机构向定点场所派驻或派出官方兽医，官方兽医对合格品出具证明并监督加施标志，对不合格品监督依法处理或销毁 -/
inductive InspectionFollowup where
  | issueCertificateAndSuperviseMark | superviseLawfulDisposition
  deriving DecidableEq

def inspectionFollowup (passed : Bool) : InspectionFollowup :=
  if passed then .issueCertificateAndSuperviseMark else .superviseLawfulDisposition

theorem passing_inspection_requires_certificate_and_mark (passed : Bool) :
    inspectionFollowup passed = .issueCertificateAndSuperviseMark ↔ passed = true := by
  cases passed <;> decide

example : inspectionFollowup true = .issueCertificateAndSuperviseMark := by decide
example : inspectionFollowup false = .superviseLawfulDisposition := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市肉品管理条例».Extra4
