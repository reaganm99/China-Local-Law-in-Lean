import Std

/- 《山西省土地整治条例》
山西省人民代表大会常务委员会 · 索引公布日 2014-05-29，施行日 2014-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
-/

namespace LocalLaw.«山西省».«本级».«山西省土地整治条例»

/- 原文
第九条　除土地权利人自筹资金以外，使用其他民间资本进行土地整治的，县（市、区）人民政府国土资源主管部门应当公告土地整治项目要求、双方权利义务等事项，通过公开、竞争等方式确定项目实施人，并签订合同。
-/

/- 其他民间资本土地整治的实施人确定。其他民间资本项目适用公告、公开竞争等方式确定实施人及签约要求。土地权利人自筹项目属于本条例外。 -/
def privateProjectProcess (ownerFunded otherPrivateCapital announced
    publiclySelected signed : Bool) : Bool :=
  !(otherPrivateCapital && !ownerFunded) || (announced && publiclySelected && signed)

theorem private_project_without_contract_fails (announced publiclySelected : Bool) :
    privateProjectProcess false true announced publiclySelected false = false := by
  simp [privateProjectProcess]

example : privateProjectProcess false true true true true = true := by decide
example : privateProjectProcess false true false true true = false := by decide
example : privateProjectProcess true false false false false = true := by decide

/- 原文
第三十一条　使用设区的市、县（市、区）耕地开垦费整治土地形成的新增耕地指标，经设区的市人民政府国土资源主管部门同意，可以通过有偿方式流转。
-/

/- 新增耕地指标有偿流转。用设区的市或县级耕地开垦费整治形成的新增耕地指标，经设区的市人民政府国土资源主管部门同意，可以有偿流转。 -/
def article31AllowsPaidTransfer
    (newQuota cityFee countyFee municipalConsent : Bool) : Bool :=
  newQuota && (cityFee || countyFee) && municipalConsent

theorem consent_required_for_paid_transfer (newQuota cityFee countyFee : Bool) :
    article31AllowsPaidTransfer newQuota cityFee countyFee false = false := by
  simp [article31AllowsPaidTransfer]

example : article31AllowsPaidTransfer true false true true = true := by decide
example : article31AllowsPaidTransfer true true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省土地整治条例»
