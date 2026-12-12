import Std

/- 《宁波市农业机械管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-06-05
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市农业机械管理条例»

/- 原文
第九条　市农业机械管理部门会同同级财政等部门，根据国家、省支持推广的先进适用的农业机械产品目录和本市农业生产实际需要，制定和公布市支持推广的先进适用的农业机械产品目录，并定期调整。
列入前款目录的产品，应当由农业机械生产者自愿提出申请，并通过具备相应资质的农业机械试验鉴定机构进行的先进性、适用性、安全性和可靠性鉴定。
-/

/- 第二款目录准入条件。生产者自愿申请，并通过有资质机构对四项性能的鉴定 -/
def meetsCatalogConditions (voluntary qualified advanced suitable safe reliable : Bool) : Bool :=
  voluntary && qualified && advanced && suitable && safe && reliable

theorem catalogRequiresReliability (voluntary qualified advanced suitable safe : Bool) :
    meetsCatalogConditions voluntary qualified advanced suitable safe false = false := by
  simp [meetsCatalogConditions]

example : meetsCatalogConditions true true true true true true = true := by decide
example : meetsCatalogConditions true false true true true true = false := by decide

/- 原文
第二十四条　达到国家报废条件的拖拉机、联合收割机，由农业机械管理部门注销其登记，并在农业机械管理部门监督下解体。
报废拖拉机、联合收割机的回收办法由市人民政府根据国家有关规定另行制定。
-/

/- 第一款登记注销与监督解体。拖拉机或联合收割机达到国家报废条件时，触发注销及监督解体 -/
inductive MachineKind where
  | tractor | combine | other

def requiresDeregistrationAndSupervisedDismantling
    (kind : MachineKind) (meetsNationalScrapCriteria : Bool) : Bool :=
  match kind with
  | .tractor | .combine => meetsNationalScrapCriteria
  | .other => false

theorem otherMachinesOutsideScrapRule (meetsCriteria : Bool) :
    requiresDeregistrationAndSupervisedDismantling .other meetsCriteria = false := rfl

example : requiresDeregistrationAndSupervisedDismantling .combine true = true := by decide
example : requiresDeregistrationAndSupervisedDismantling .tractor false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市农业机械管理条例»
