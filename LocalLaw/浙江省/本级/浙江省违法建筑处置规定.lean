import Std

/- 《浙江省违法建筑处置规定》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省违法建筑处置规定»

/- 原文
第三条　本规定所称违法建筑，是指未依法取得规划许可或者未按照规划许可内容建设的建筑物和构筑物，以及超过规划许可期限未拆除的临时建筑物和构筑物，包括城镇开发边界内的违法建筑（以下简称城镇违法建筑）和城镇开发边界外的违法建筑（以下简称乡村违法建筑）。
设区的市人民政府或者县（市）人民政府可以根据国土空间规划法律、法规，结合本行政区域国土空间规划的实施情况，制定违法建筑的具体认定标准；具体认定标准，应当向社会公布，并报上一级人民政府备案。
-/

/- 违法建筑认定和地域分类。区分一般规划许可瑕疵与逾期未拆的临时建筑，再按城镇开发边界分类 -/
inductive UnlawfulStructureLocation where
  | urban | rural
  deriving DecidableEq

def classifyStructure (hasPermit followsPermit temporary pastPermitTerm removed insideBoundary : Bool) :
    Option UnlawfulStructureLocation :=
  if !hasPermit || !followsPermit || (temporary && pastPermitTerm && !removed) then
    some (if insideBoundary then .urban else .rural)
  else none

theorem expiredTemporaryOutsideIsRural :
    classifyStructure true true true true false false = some .rural := rfl

example : classifyStructure true true true true true false = none := rfl
example : classifyStructure false false false false false true = some .urban := rfl

/- 原文
第十八条　违法建筑当事人未在强制拆除公告载明的期限内搬离违法建筑内财物的，自然资源主管部门或者乡镇人民政府应当在公证机构公证或者无利害关系的第三方见证下，将财物登记造册，并运送他处存放，通知当事人领取。
-/

/- 财物逾期未搬离后的处置程序。建模公证或无利害关系第三方见证，以及登记、异地存放和通知领取这三个并列环节 -/
def satisfiesPropertyHandling (missedDeadline notarized independentWitness inventoried storedElsewhere notified : Bool) : Bool :=
  !missedDeadline || ((notarized || independentWitness) && inventoried && storedElsewhere && notified)

theorem independentWitnessSufficesWithAllSteps :
    satisfiesPropertyHandling true false true true true true = true := rfl

example : satisfiesPropertyHandling true true false true true false = false := rfl
example : satisfiesPropertyHandling false false false false false false = true := rfl

end LocalLaw.«浙江省».«本级».«浙江省违法建筑处置规定»
