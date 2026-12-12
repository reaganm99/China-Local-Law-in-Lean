import Std

/- 《浙江省实施《中华人民共和国献血法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国献血法》办法»

/- 原文
第十七条　血站应当定期向社会公开固定献血屋、流动献血车的服务时间、采血地址和联系方式，血液采集和使用、血液库存预警信息，献血工作经费的使用情况。
财政、审计部门应当对献血工作有关资金的使用和管理情况进行监督。
-/

/- 第二款资金监督。财政、审计部门对献血工作有关资金的使用和管理实施监督。 -/
def fundingOversightComplete
    (financeUse financeManagement auditUse auditManagement : Bool) : Bool :=
  financeUse && financeManagement && auditUse && auditManagement

theorem spendingOnlyIsInsufficient (financeUse auditUse : Bool) :
    fundingOversightComplete financeUse false auditUse false = false := by
  cases financeUse <;> cases auditUse <;> decide

example : fundingOversightComplete true true true true = true := by decide
example : fundingOversightComplete true true true false = false := by decide

/- 原文
第二十五条　县级以上人民政府、红十字会应当按照国家和省有关规定，对积极献血或者在献血工作中作出显著成绩的单位和个人给予表彰、奖励。
本省累计献血量达到国家无偿献血奉献奖标准或在本省申报并已荣获国家无偿献血奉献奖的献血者，凭相关证件可以免费游览政府投资主办的公园、旅游风景区等场所，到非营利性医疗机构就诊免交门诊诊查费，免费乘坐城市公共交通工具。
县级以上人民政府可以根据本地实际，制定本行政区域关爱献血者的具体措施。
-/

/- 第二款免费乘坐城市公共交通工具。献血者持相关证件，且本省累计献血量达到国家无偿献血奉献奖标准，或者在本省申报且已获该奖，可免费乘坐城市公共交通工具。 -/
def freeUrbanTransit
    (credential localVolumeMeetsStandard appliedInProvince receivedAward : Bool) : Bool :=
  credential && (localVolumeMeetsStandard || (appliedInProvince && receivedAward))

theorem freeTransitRequiresCredential (localVolumeMeetsStandard appliedInProvince receivedAward : Bool) :
    freeUrbanTransit false localVolumeMeetsStandard appliedInProvince receivedAward = false := by
  rfl

example : freeUrbanTransit true true false false = true := by decide
example : freeUrbanTransit true false true true = true := by decide
example : freeUrbanTransit true false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国献血法》办法»
