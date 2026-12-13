import Std

/- 《郑州市古树名木及古树后备资源保护条例》
郑州市人民代表大会常务委员会 · 索引公布日 2021-11-10，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市古树名木及古树后备资源保护条例»

/- 原文
第三条　古树名木及古树后备资源保护实行分级负责、属地管理，坚持政府主导、社会参与、全面保护、科学管养的原则。
-/

/- 古树名木与后备资源保护工作的管理原则。分级负责、属地管理，并落实政府主导、社会参与、全面保护和科学管养。 -/
def treeProtectionPrinciples (graded territorial government participation comprehensive scientific : Bool) : Bool :=
  graded && territorial && government && participation && comprehensive && scientific

theorem treeProtectionPrinciples_rule : treeProtectionPrinciples true true true false true true = false := by
  decide

example : treeProtectionPrinciples true true true true true true = true := by decide
example : treeProtectionPrinciples false true true true true true = false := by decide

/- 原文
第二十条　养护责任人发现古树名木受到人为损害、发生严重病虫害或者出现生长势衰弱、濒危等异常情形的，应当及时报告区县（市）古树名木主管部门。
区县（市）古树名木主管部门接到报告后，应当及时组织专家和技术人员进行现场调查，并采取土壤改良、有害生物防治、树洞防腐修补、树体支撑加固等复壮抢救措施，将复壮抢救情况记入古树名木档案。
-/

/- 异常发现后的报告、调查与归档。养护责任人发现所列异常时及时报告。主管部门接报后及时组织专家和技术人员现场调查、采取复壮抢救措施并归档。 -/
def abnormalTreeReport (humanDamage severePests weakGrowth endangered otherAbnormal : Bool) : Bool :=
  humanDamage || severePests || weakGrowth || endangered || otherAbnormal

def treeResponseComplete (reported timelySurvey experts technicians rescue recorded : Bool) : Bool :=
  !reported || (timelySurvey && experts && technicians && rescue && recorded)

theorem severePestsRequireReport : abnormalTreeReport false true false false false = true := by
  decide

example : abnormalTreeReport false false false false false = false := by decide
example : treeResponseComplete true true true true true true = true := by decide
example : treeResponseComplete true true true true true false = false := by decide

/- 原文
第三十七条　市、区县（市）人民政府设立的古树名木及古树后备资源保护经费，应当用于古树名木及古树后备资源的养护管理、资源普查、建档挂牌、抢救复壮、保护设施的建设维修、技术培训、养护费用补助等。
-/

/- 市和区县（市）人民政府设立的专项保护经费。经费应投向列举的用途等。本模型以另行认定的保护用途表示开放列举。 -/
def treeFundUse (maintenance census registry rescue facilities training subsidy otherProtectionUse : Bool) : Bool :=
  maintenance || census || registry || rescue || facilities || training || subsidy || otherProtectionUse

theorem treeFundUse_rule : treeFundUse false false false false false false true false = true := by
  decide

example : treeFundUse false true false false false false false false = true := by decide
example : treeFundUse false false false false false false false false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市古树名木及古树后备资源保护条例»
