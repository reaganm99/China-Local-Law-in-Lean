import Std

/- 《随州市电动自行车管理条例》
随州市人民代表大会常务委员会 · 索引公布日 2026-04-14，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
-/

namespace LocalLaw.«湖北省».«随州市».«随州市电动自行车管理条例»

/- 原文
第十七条　本条例施行前购买的不符合强制性国家标准的电动自行车，实行过渡期管理，其所有人应当自本条例施行之日起三个月内，向公安机关交通管理部门申请办理临时登记，由公安机关交通管理部门发放临时号牌，实行限期退出，过渡期届满不得上道路行驶。具体过渡时限由市人民政府规定。
-/

/- 过渡期管理及临时登记。施行前购买且不符合强制性国家标准的电动自行车纳入过渡管理，车主应当在施行之日起三个月内申请临时登记。 -/
def transitionVehicle (boughtBeforeEffectiveDate conformsToStandard : Bool) : Bool :=
  boughtBeforeEffectiveDate && !conformsToStandard

def timelyTemporaryRegistration
    (boughtBeforeEffectiveDate conformsToStandard withinThreeMonths : Bool) : Bool :=
  transitionVehicle boughtBeforeEffectiveDate conformsToStandard && withinThreeMonths

theorem timelyTemporaryRegistrationOfTransitionVehicle :
    timelyTemporaryRegistration true false true = true := rfl

example : timelyTemporaryRegistration true false false = false := rfl
example : timelyTemporaryRegistration true true true = false := rfl

/- 原文
第三十三条　违反本条例规定，情节轻微未影响道路通行的，公安机关交通管理部门应当坚持教育为主，指出违法行为，给予口头警告后放行。
-/

/- 轻微违法且未影响道路通行的处理。违反条例且情节轻微、未影响道路通行的，交通管理部门应指出违法行为、给予口头警告后放行。 -/
def oralWarningThenReleaseRequired (violation minor affectedTraffic : Bool) : Bool :=
  violation && minor && !affectedTraffic

theorem roadObstructionPrecludesSimplifiedDisposition (violation minor : Bool) :
    oralWarningThenReleaseRequired violation minor true = false := by
  simp [oralWarningThenReleaseRequired]

example : oralWarningThenReleaseRequired true true false = true := rfl
example : oralWarningThenReleaseRequired true false false = false := rfl

/- 原文
第三十八条　违反本条例规定，电动自行车驾驶人自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务的，可以依法从轻或者免除罚款处罚。
-/

/- 自愿参与教育或服务后的罚款裁量。违反条例的电动自行车驾驶人自愿接受交通安全学习教育、协助维护交通秩序或参加其他社会服务的，可依法从轻或免除罚款。 -/
def fineMitigationEligible
    (violation voluntary education orderAssistance otherService : Bool) : Bool :=
  violation && voluntary && (education || orderAssistance || otherService)

theorem anyListedVoluntaryActivityQualifies (education orderAssistance otherService : Bool) :
    fineMitigationEligible true true education orderAssistance otherService =
      (education || orderAssistance || otherService) := rfl

example : fineMitigationEligible true true false true false = true := rfl
example : fineMitigationEligible true false true false false = false := rfl
example : fineMitigationEligible true true false false false = false := rfl

end LocalLaw.«湖北省».«随州市».«随州市电动自行车管理条例»
