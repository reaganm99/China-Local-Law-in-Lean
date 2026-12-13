import Std

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2016-08-03
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会代表建议、批评和意见工作条例»

/- 原文
第十二条　对同一问题代表意见有分歧，分别提出建议、批评和意见的，应当由省人大常委会代表工作机构协调后，交有关机关、组织研究处理。
-/

/- 分歧意见的协调和交办。对同一问题意见有分歧且分别提出时，由省人大常委会代表工作机构先协调，再交有关机关、组织研究处理 -/
def referralSteps (sameIssue differingViews submittedSeparately : Bool) : List String :=
  if sameIssue && differingViews && submittedSeparately then ["协调", "交办"] else []

theorem coordination_precedes_referral :
    referralSteps true true true = ["协调", "交办"] := rfl

example : referralSteps true true true = ["协调", "交办"] := rfl
example : referralSteps true true false = [] := rfl

/- 原文
第二十条　对省人大常委会督办的代表建议、批评和意见，以及综合性强、涉及面广、处理难度大或者问题反映比较集中的代表建议、批评和意见，承办单位应当作为重点，由主要负责人负责研究处理，并应当邀请相关代表参与研究。
-/

/- 建议、批评和意见的重点办理。省人大常委会督办或符合四种重点情形之一时，承办单位须由主要负责人负责研究处理，并邀请相关代表参与研究 -/
def priorityDuties (supervised comprehensive broad difficult concentrated : Bool) : List String :=
  if supervised || comprehensive || broad || difficult || concentrated then
    ["主要负责人负责研究处理", "邀请相关代表参与研究"]
  else []

theorem broad_scope_triggers_priority_duties (difficult concentrated : Bool) :
    priorityDuties false false true difficult concentrated =
      ["主要负责人负责研究处理", "邀请相关代表参与研究"] := rfl

example : priorityDuties true false false false false =
    ["主要负责人负责研究处理", "邀请相关代表参与研究"] := rfl
example : priorityDuties false false false false false = [] := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会代表建议、批评和意见工作条例»
