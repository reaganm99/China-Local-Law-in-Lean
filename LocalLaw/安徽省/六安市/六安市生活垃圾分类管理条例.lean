import Std

/- 《六安市生活垃圾分类管理条例》
六安市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-03
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
-/

namespace LocalLaw.«安徽省».«六安市».«六安市生活垃圾分类管理条例»

/- 原文
第七条　单位和个人可以通过政务服务便民热线或者向有关部门投诉、举报违反生活垃圾分类管理规定的行为，接到投诉、举报的部门应当按照规定处理。
-/

/- 投诉举报受理。对违反分类管理规定的行为，经热线或向有关部门投诉举报，由接报部门按规定处理 -/
def departmentHandlesWasteReport (classificationViolation viaHotline viaDepartment received : Bool) : Bool := classificationViolation && (viaHotline || viaDepartment) && received
theorem departmentHandlesWasteReportRule : departmentHandlesWasteReport true true false true = true ∧ departmentHandlesWasteReport true true false false = false := by decide
example : departmentHandlesWasteReport true false true true = true := by decide
example : departmentHandlesWasteReport true false false true = false := by decide

/- 原文
第十三条　实行生活垃圾分类投放管理责任人制度。生活垃圾分类投放管理责任人按照以下规定确定：
（一）住宅小区，委托物业服务企业管理的，物业服务企业为责任人；实行自我管理的，业主委员会为责任人；未实行物业管理且未成立业主委员会的，居民委员会或者村民委员会为责任人。
（二）机关、团体、部队、学校、医院以及其他企事业单位的管理区域，单位为责任人。
（三）商场、集贸市场、超市、商铺、住宿、餐饮、展览展销等经营场所，经营管理人为责任人。
（四）车站、码头、停车场、景区景点、文化体育场馆、公园、广场、娱乐场所等公共场所，经营管理单位为责任人。
（五）城市道路及其行人过街桥、人行地下过街通道等附属设施，管理单位为责任人。
（六）建设工程的施工现场，施工单位为责任人；尚未开工的建设工程用地，建设单位为责任人。
（七）公共水域、河湖、水库及其管理范围，管理单位为责任人。
（八）公路、铁路及其管理范围，管理单位为责任人。
（九）农村居民点，村民委员会为责任人。
不能确定生活垃圾分类投放管理责任人的，由所在地乡镇人民政府、街道办事处作为责任人或者由其指定责任人。
-/

/- 住宅小区责任人。物业管理由物业服务企业负责，自我管理由业委会负责，无物业管理且无业委会时由居委会或村委会负责 -/
inductive HousingManagement where
  | propertyService | selfManagement | neither
  deriving DecidableEq

inductive WasteManager where
  | propertyEnterprise | homeownersCommittee | residentsOrVillagersCommittee
  deriving DecidableEq

def housingWasteManager : HousingManagement → WasteManager
  | .propertyService => .propertyEnterprise
  | .selfManagement => .homeownersCommittee
  | .neither => .residentsOrVillagersCommittee

theorem housingManagerCases :
    housingWasteManager .propertyService = .propertyEnterprise ∧
      housingWasteManager .neither = .residentsOrVillagersCommittee := by decide
example : housingWasteManager .selfManagement = .homeownersCommittee := by decide
example : housingWasteManager .neither ≠ .propertyEnterprise := by decide

/- 原文
第二十六条　本条例自2026年1月1日起施行。
-/

/- 施行日。按正文规定的日期 20260101 起施行。索引施行日异于正文，边界按第二十六条原文。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def wasteInForce (dateCode : Nat) : Bool := decide (20260101 ≤ dateCode)
theorem wasteInForceBoundary : wasteInForce 20251231 = false ∧ wasteInForce 20260101 = true := by decide
example : wasteInForce 20260101 = true := by decide
example : wasteInForce 20251231 = false := by decide

end LocalLaw.«安徽省».«六安市».«六安市生活垃圾分类管理条例»
