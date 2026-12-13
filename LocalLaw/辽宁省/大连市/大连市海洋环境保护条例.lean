import Std

/- 《大连市海洋环境保护条例》
大连市人民代表大会 · 索引公布日 2020-08-12，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市海洋环境保护条例»

/- 原文
第十六条　市生态环境、自然资源、农业农村等主管部门以及海事管理机构对污染损害海洋生态环境的违法行为或者海洋污染事故，可以进行联合调查。
因陆源污染物或者船舶污染事故给渔业造成损害的，生态环境主管部门或者海事管理机构调查处理时，应当吸收农业农村主管部门参加。
前款规定的海洋污染事故以外的渔业污染事故，农业农村主管部门调查处理时，涉及其他主管部门的，应当吸收其他主管部门参加。
-/

/- 第二、三款的部门参加程序。陆源污染物或者船舶污染事故致渔业损害且由生态环境或者海事机构调查处理时，应吸收农业农村主管部门。其余渔业污染事故由农业农村主管部门调查处理且涉及其他主管部门时，应吸收所涉部门。 -/
inductive MarineInvestigator where
  | environment | maritime | agriculture | other

inductive RequiredParticipant where
  | agriculture | affectedAuthorities | none
deriving DecidableEq

def requiredMarineParticipant (landSourceOrShipAccident harmedFishery otherFisheryPollution
    otherAuthorityInvolved : Bool) (investigator : MarineInvestigator) : RequiredParticipant :=
  if landSourceOrShipAccident && harmedFishery then
    match investigator with
    | .environment | .maritime => .agriculture
    | _ => .none
  else
    match investigator with
    | .agriculture =>
      if otherFisheryPollution && otherAuthorityInvolved then .affectedAuthorities else .none
    | _ => .none

theorem maritimeInvestigationRequiresAgriculture (otherPollution involved : Bool) :
    requiredMarineParticipant true true otherPollution involved .maritime = .agriculture := rfl

example : requiredMarineParticipant false true true true .agriculture = .affectedAuthorities := by decide
example : requiredMarineParticipant false true true false .agriculture = .none := by decide

/- 原文
第三十二条　在滨海湿地内从事生态旅游、科普教育、生产经营等活动，应当符合法律法规规定以及湿地保护规划，不得超出滨海湿地承载能力、改变滨海湿地生态系统基本功能或者破坏海洋生物生存环境。
-/

/- 滨海湿地内活动的条件。活动须符合法律法规及保护规划，且不能超出承载能力、改变基本功能或破坏海洋生物生存环境。 -/
def wetlandActivityComplies
    (meetsLaw meetsPlan withinCapacity changesBasicFunction harmsHabitat : Bool) : Bool :=
  meetsLaw && meetsPlan && withinCapacity && !changesBasicFunction && !harmsHabitat

theorem habitatDamagePreventsCompliance (meetsLaw meetsPlan withinCapacity changesBasicFunction : Bool) :
    wetlandActivityComplies meetsLaw meetsPlan withinCapacity changesBasicFunction true = false := by
  simp [wetlandActivityComplies]

example : wetlandActivityComplies true true true false false = true := by decide
example : wetlandActivityComplies true false true false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市海洋环境保护条例»
