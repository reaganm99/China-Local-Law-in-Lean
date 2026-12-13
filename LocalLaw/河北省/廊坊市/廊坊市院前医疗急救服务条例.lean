import Std

/- 《廊坊市院前医疗急救服务条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2020-10-12，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市院前医疗急救服务条例»

/- 原文
第三十九条　急救救护车执行急救任务时，其他车辆和行人应当让行，不得阻碍急救救护车通行。其他车辆和行人有条件让行而拒不让行的，急救中心可以将阻碍急救救护车通行的情形通过视频记录固定证据，由公安机关依法处理；因让行而导致违反交通规则的，不予行政处罚。
其他车辆和行人因主动参与救护患者而导致违反交通规则的，经公安机关交通管理部门核实，不予行政处罚。
-/

/- 其他车辆和行人因相关事由违反交通规则时的行政处罚。因让行而违反交通规则，或者因主动参与救护而违反交通规则且经交管部门核实，均免予行政处罚 -/
def trafficPenaltyExempt (violated becauseYielding becauseVolunteering verified : Bool) : Bool :=
  violated && (becauseYielding || (becauseVolunteering && verified))

theorem unverifiedParticipationRequiresYielding (becauseYielding : Bool) :
    trafficPenaltyExempt true becauseYielding true false = becauseYielding := by
  cases becauseYielding <;> rfl

example : trafficPenaltyExempt true false true true = true := by decide
example : trafficPenaltyExempt true false true false = false := by decide
example : trafficPenaltyExempt true true false false = true := by decide

/- 原文
第四十五条　依法成立的志愿者组织可以招募、组织志愿者开展院前医疗急救公益性宣传、普及院前医疗急救知识等院前医疗急救志愿服务活动。
单位和个人可以通过志愿者组织参与院前医疗急救志愿服务活动，志愿者组织应当为志愿者提供院前医疗急救志愿服务所需的安全、卫生、医疗等条件和保障，开展相关的知识和技能培训。
-/

/- 单位和个人参与志愿服务以及组织的义务。单位和个人通过志愿者组织参与时，组织应提供安全、卫生及医疗条件和保障，并开展相关知识和技能培训 -/
def volunteerSupportCompliant (throughOrganization safety hygiene medical knowledgeTraining skillsTraining : Bool) : Bool :=
  !throughOrganization || (safety && hygiene && medical && knowledgeTraining && skillsTraining)

theorem trainingDoesNotReplaceSafetyAssurance (hygiene medical : Bool) :
    volunteerSupportCompliant true false hygiene medical true true = false := by
  rfl

example : volunteerSupportCompliant true true true true true true = true := by decide
example : volunteerSupportCompliant true true true false true true = false := by decide

end LocalLaw.«河北省».«廊坊市».«廊坊市院前医疗急救服务条例»
