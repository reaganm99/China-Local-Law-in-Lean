import Std

/- 《梧州市宝石加工环境污染防治条例》
梧州市人民代表大会常务委员会 · 索引公布日 2026-06-05，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市宝石加工环境污染防治条例»

/- 原文
第六条　其他有关行政管理部门按照下列规定履行宝石加工环境污染防治监督管理职责：
（一）工业和信息化部门负责对宝石产业实施行业管理；
（二）市场监督管理部门负责对宝石加工的生产经营活动进行督促、检查，对未依法取得营业执照从事宝石经营活动的，予以查处；对宝石加工设备和设施的技术规范标准负责监督管理；
（三）城市管理监督部门负责对从事宝石加工的单位和个人违反法律、法规规定将污水排入市政管网的行为依法查处；
（四）公安机关负责对宝石加工过程中产生的社会生活噪声干扰他人正常生活的行为，以及阻碍执行职务的违法行为依法查处；
（五）应急管理部门负责对宝石加工安全生产工作实施综合监督管理；
（六）自然资源主管部门负责对居民区内擅自改变住房使用性质用于宝石加工的违法行为进行监督管理；
（七）住房城乡建设主管部门负责对公共租赁住房、商品房屋租赁违反规定改变房屋使用性质用于宝石加工的行为进行监督管理；
（八）电力管理部门负责对宝石加工中违法用电行为依法查处；
（九）供水行政主管部门负责对宝石加工中违法用水行为依法查处。
-/

/- 宝石加工污染防治监督中的排水职责。违反法律、法规将宝石加工污水排入市政管网的，由城市管理监督部门依法查处。 -/
def requiresCityManagementInvestigation (gemProcessing municipalDischarge unlawful : Bool) : Bool :=
  gemProcessing && municipalDischarge && unlawful

theorem unlawfulMunicipalDischargeAssigned : requiresCityManagementInvestigation true true true = true := by decide

example : requiresCityManagementInvestigation true true true = true := by decide
example : requiresCityManagementInvestigation true true false = false := by decide

/- 原文
第二十条　从事宝石加工的单位和个人违反法律法规规定，造成或者可能造成严重污染环境、破坏生态等后果的，生态环境主管部门和其他依法负有生态环境保护监督管理职责的部门，可以依法查封、扣押有关场所、设施、设备、工具、物品。
-/

/- 生态环境部门等依法查封、扣押的授权条件。宝石加工单位或个人违法且已经或者可能造成严重污染、生态破坏等后果时，有法定监督职责的部门可以依法处置相关对象。 -/
def maySealOrSeize (gemProcessing unlawful actualSerious possibleSerious competent related : Bool) : Bool :=
  gemProcessing && unlawful && (actualSerious || possibleSerious) && competent && related

theorem seriousRiskCanMeetThreshold : maySealOrSeize true true false true true true = true := by decide

example : maySealOrSeize true true true false true true = true := by decide
example : maySealOrSeize true false false true true true = false := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市宝石加工环境污染防治条例»
