import Std

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
玉林市人民代表大会常务委员会 · 索引公布日 2020-10-01，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市禁止生产销售使用含磷洗涤用品条例»

/- 原文
第四条　市、县（市、区）市场监督管理部门负责禁止生产、销售和使用含磷洗涤用品的统一监督管理。
市、县（市、区）生态环境、发展改革、工业和信息化、商务、农业农村、文化广电体育和旅游、交通运输、城市管理监督、卫生健康、自然资源等主管部门在各自的职责范围内做好禁止生产、销售和使用含磷洗涤用品的相关工作。
-/

/- 第一款统一监督职责。市或县级市场监督管理部门负责统一监督管理 -/
def countyMarketDepartmentSupervisesRule (city county marketRegulation : Bool) : Bool :=
  (city || county) && marketRegulation
theorem countyMarketDepartmentSupervises : countyMarketDepartmentSupervisesRule false true true = true := by rfl
example : countyMarketDepartmentSupervisesRule false true true = true := by decide
example : countyMarketDepartmentSupervisesRule false true false = false := by decide

/- 原文
第八条　在本市行政区域内生产的无磷洗涤用品，应当在其包装的显著位置标明"无磷"标识。
在本市行政区域内不得销售未标明"无磷"标识的洗涤用品。
-/

/- 第一款包装标识义务。市内生产的无磷洗涤用品应在包装显著位置标注无磷 -/
def localProductNeedsProminentLabelRule (localProduction phosphateFree prominentLabel : Bool) : Bool :=
  localProduction && phosphateFree && !prominentLabel
theorem localProductNeedsProminentLabel : localProductNeedsProminentLabelRule true true false = true := by rfl
example : localProductNeedsProminentLabelRule true true false = true := by decide
example : localProductNeedsProminentLabelRule true true true = false := by decide

/- 原文
第十五条　违反本条例第八条第二款规定，销售未标明"无磷"标识的洗涤用品的，由市、县（市、区）市场监督管理部门责令停止销售，没收违法所得和未销售的产品，并处违法销售产品货值金额一倍的罚款。
-/

/- 无标识用品销售罚款。销售未标明无磷标识的洗涤用品时，罚款为违法销售产品货值金额一倍 -/
def detergentFine (sold unlabeled : Bool) (goodsValue : Nat) : Option Nat :=
  if sold && unlabeled then some goodsValue else none
theorem unlabeledSaleFineEqualsValue (value : Nat) :
    detergentFine true true value = some value := by rfl
example : detergentFine true true 200 = some 200 := by decide
example : detergentFine true false 200 = none := by decide

/- 原文
第十七条　依照本条例行使监督管理权的部门，发现违反本条例行为或者接到对违反本条例行为的举报后不予查处的，或者有其他未依照本条例履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 不查处情形下直接责任人员处分。有监督管理权的部门发现违规或收到举报而不予查处时，对直接负责人员依法处分 -/
def ignoredReportTriggersDisciplineRule (supervisoryDepartment discovered reportReceived investigated directlyResponsible : Bool) : Bool :=
  supervisoryDepartment && (discovered || reportReceived) && !investigated && directlyResponsible
theorem ignoredReportTriggersDiscipline : ignoredReportTriggersDisciplineRule true false true false true = true := by rfl
example : ignoredReportTriggersDisciplineRule true false true false true = true := by decide
example : ignoredReportTriggersDisciplineRule true false true true true = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市禁止生产销售使用含磷洗涤用品条例»
