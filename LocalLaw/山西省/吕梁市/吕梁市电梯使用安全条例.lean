import Std

/- 《吕梁市电梯使用安全条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2018-12-11，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市电梯使用安全条例»

/- 原文
第十五条　电梯使用单位应当按照下列办法确定：
（一）新安装电梯未移交业主的，项目建设单位为电梯使用单位；
（二）委托物业服务机构或者其他单位管理的，受委托人为电梯使用单位；
（三）未委托物业服务机构或者其他单位管理的，电梯属于单一所有权人的，该所有权人为电梯使用单位；共有产权的，所有权人应当通过书面协议确定电梯使用单位；
（四）出租、出借或者以其他方式转移含有电梯的场所使用权的，应当约定使用单位；没有约定的，电梯所有权人为使用单位；
（五）使用单位不明确的，由电梯所在地乡（镇）人民政府、街道办事处协调确定，未确定使用单位的电梯不得投入使用。
-/

/- 第（四）项。含有电梯的场所使用权转移后，以约定者为使用单位；欠缺约定时由电梯所有权人担任 -/
def resolveTransferredSite (siteTransferred : Bool) (agreement : Option Nat)
    (elevatorOwner : Nat) : Option Nat :=
  if siteTransferred then some (agreement.getD elevatorOwner) else none

theorem resolveTransferredSite_withoutAgreement (elevatorOwner : Nat) :
    resolveTransferredSite true none elevatorOwner = some elevatorOwner := rfl

example : resolveTransferredSite true (some 9) 3 = some 9 := rfl
example : resolveTransferredSite false none 3 = none := rfl

/- 原文
第二十一条　依法设立的电梯检验机构在本行政区域内从事电梯检验活动，应当遵守下列规定：
（一）向电梯监督管理部门备案登记；
（二）规范开展检验活动，客观及时出具检验报告；
（三）发现电梯存在重大安全隐患及时告知电梯使用单位并报告电梯监督管理部门;
（四）建立检验数据信息传输网络，实时向电梯监督管理部门上传检验结果；
（五）对电梯使用单位或者所有权人提出的检验结果异议在10日内书面答复;
（六）建立质量、技术管理制度和电梯安全检验技术档案；
（七）不得从事或者参与电梯生产经营活动。
-/

/- 第（五）项。检验机构对使用单位或所有权人提出的检验结果异议须于十日内书面答复 -/
inductive Objector where
  | operatingEntity
  | owner
  | other

def followsInspectionReplyRule (objector : Objector) (written : Bool) (days : Nat) : Bool :=
  match objector with
  | .operatingEntity | .owner => written && decide (days ≤ 10)
  | .other => true

theorem writtenReplyOnDayTen (objector : Objector) :
    followsInspectionReplyRule objector true 10 = true := by
  cases objector <;> decide

example : followsInspectionReplyRule .owner true 11 = false := by decide
example : followsInspectionReplyRule .operatingEntity false 3 = false := by decide
example : followsInspectionReplyRule .owner true 10 = true := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市电梯使用安全条例»


/- 《吕梁市电梯使用安全条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2018-12-11，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市电梯使用安全条例».Extra19

/- 原文
第十九条　电梯维护保养单位不得有下列行为：
以恶意低价、商业贿赂等不正当竞争手段获取维护保养业务；
采用更改软件程序、变动硬件设施、设置主板控制器密码等方式设置技术障碍；
出借、出租相关资质证书。
-/

/- 维保资质及不正当竞争禁令。维保单位不得用不正当竞争获取业务或出借出租资质证书 -/
def elevatorServiceCredentialMisuse (elevatorMaintenanceCompany unfairCompetitionForBusiness lendsCertificate rentsCertificate : Bool) : Bool :=
  elevatorMaintenanceCompany && (unfairCompetitionForBusiness || lendsCertificate || rentsCertificate)

theorem elevatorServiceCredentialMisuseBoundary :
    elevatorServiceCredentialMisuse true true true true = true ∧ elevatorServiceCredentialMisuse false true true true = false := by decide

example : elevatorServiceCredentialMisuse true true true true = true := by decide
example : elevatorServiceCredentialMisuse false true true true = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市电梯使用安全条例».Extra19
