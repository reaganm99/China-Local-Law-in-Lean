import Std

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128097b3d4b58
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国未成年人保护法》规定»

/- 原文
第十四条　专门为未成年人提供接送服务的车辆，应当经过有关部门安全技术检测合格，并在显著位置设置统一的未成年人专用车标志。遇有设置未成年人专用车标志的车辆时，其他车辆应当主动避让。
公安、交通等有关部门应当严格管理从事接送未成年人服务工作的车辆和驾驶人员。
-/

/- 第一款首句。专门接送未成年人的车辆应通过有关部门的安全技术检测并在显著位置设置统一专用车标志。 -/
def art14VehicleComplies (dedicated inspectionPassed conspicuousUniformMark : Bool) : Bool :=
  !dedicated || (inspectionPassed && conspicuousUniformMark)

theorem dedicatedVehicleStillNeedsMark (mark : Bool) :
    art14VehicleComplies true true mark = mark := by
  cases mark <;> rfl

example : art14VehicleComplies true true true = true := rfl
example : art14VehicleComplies true true false = false := rfl
example : art14VehicleComplies true false true = false := rfl

/- 原文
第三十三条　违反本规定，侵害未成年人的合法权益，《中华人民共和国未成年人保护法》和其他法律、法规已规定行政处罚的，从其规定；法律、法规没有处罚规定，人民政府负有监督管理职责的，人民政府应当责令其改正，视情节对有关责任人员给予行政处分。
-/

/- 人民政府责令改正的条件。违规侵害未成年人合法权益且无法律、法规规定行政处罚时，负有监督管理职责的人民政府应责令改正。 -/
def art33FallbackCorrection (violationInfringes penaltyProvided oversightDuty : Bool) : Bool :=
  violationInfringes && !penaltyProvided && oversightDuty

theorem existingPenaltyDisplacesFallback (violation oversight : Bool) :
    art33FallbackCorrection violation true oversight = false := by
  cases violation <;> rfl

example : art33FallbackCorrection true false true = true := rfl
example : art33FallbackCorrection true true true = false := rfl
example : art33FallbackCorrection true false false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国未成年人保护法》规定»
