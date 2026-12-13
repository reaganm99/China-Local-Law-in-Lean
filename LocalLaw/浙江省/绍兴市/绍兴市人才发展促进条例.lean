import Std

/- 《绍兴市人才发展促进条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2024-04-07，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市人才发展促进条例»

/- 原文
第二十八条　加强青年人才引进培养，支持符合条件的青年人才参与重大政策咨询、重大项目论证、重大科技计划项目、重点工程建设、标准制定。
市、县（市、区）人民政府实施的各类人才计划、工程应当安排一定比例名额，用于支持青年人才引进培养。
-/

/- 青年人才引进培养名额。市、县（市、区）人民政府的人才计划、工程，应安排一定比例的青年人才引进培养名额。以正数名额是该要求的必要条件建模，其他比例要求单独输入。 -/
def youthSlotRuleMet (municipalOrCountyTalentPlanOrProject : Bool) (youthSlots : Nat)
    (meetsRequiredShare : Bool) : Bool :=
  !municipalOrCountyTalentPlanOrProject || (decide (0 < youthSlots) && meetsRequiredShare)

theorem covered_program_cannot_use_zero_slots (meetsRequiredShare : Bool) :
    youthSlotRuleMet true 0 meetsRequiredShare = false := by
  simp [youthSlotRuleMet]

example : youthSlotRuleMet true 2 true = true := by decide
example : youthSlotRuleMet true 2 false = false := by decide
example : youthSlotRuleMet false 0 false = true := by decide

/- 原文
第四十七条　建立人才工作容错免责制度，对财政支持的人才项目，未取得预期成效，用人单位、人才计划入选人才或者团队尽到诚信和勤勉义务的，可以按照有关规定免予追责；主管部门和责任人员履职尽责，决策符合规定条件、标准和程序，未为本人、他人或者单位谋取私利的，可以按照有关规定免予追责。
-/

/- 人才项目容错免责条件。财政支持的人才项目未取得预期成效时，用人单位、入选人才或团队须尽到诚信和勤勉义务方可按规定免予追责。主管部门和责任人员一侧以履职尽责、决策符合条件标准程序且未谋取私利为条件。 -/
def participantMayBeExempt (fiscallySupported missedExpectedResults honest diligent : Bool) : Bool :=
  fiscallySupported && missedExpectedResults && honest && diligent

def officialMayBeExempt (dutiesFulfilled conditionsMet standardsMet procedureFollowed privateGain : Bool) : Bool :=
  dutiesFulfilled && conditionsMet && standardsMet && procedureFollowed && !privateGain

theorem private_gain_blocks_official_exemption (dutiesFulfilled conditionsMet standardsMet procedureFollowed : Bool) :
    officialMayBeExempt dutiesFulfilled conditionsMet standardsMet procedureFollowed true = false := by
  simp [officialMayBeExempt]

example : participantMayBeExempt true true true true = true := by decide
example : participantMayBeExempt true true true false = false := by decide
example : officialMayBeExempt true true true true false = true := by decide
example : officialMayBeExempt true true true false false = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市人才发展促进条例»


/- 《绍兴市人才发展促进条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2024-04-07，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市人才发展促进条例».Extra17

/- 原文
第十七条　市、县（市、区）人民政府推进实验室、共建研究院、新型研发机构等科创平台高质量发展，鼓励民营人才创业园、人才飞地等建设，支持高等院校、职业学校、科研院所和企业事业单位等用人单位建设院士专家工作站、博士后工作站、博士创新站、企业研发中心、实训基地等平台。
-/

/- 平台发展与建设。市、县级政府推进科创平台发展，鼓励民营人才创业园及人才飞地建设，支持用人单位建设人才和研发平台。 -/
def talentPlatformMeasure (government employer sciencePlatform privateTalentPark talentEnclave employerPlatform : Bool) : Nat → Bool :=
  fun measure => government && ((measure == 0 && sciencePlatform) || (measure == 1 && (privateTalentPark || talentEnclave)) || (measure == 2 && employer && employerPlatform))

theorem employerPlatformSupported : talentPlatformMeasure true true false false false true 2 = true := by
  decide

example : talentPlatformMeasure true false false false true false 1 = true := by decide
example : talentPlatformMeasure true false false false false true 2 = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市人才发展促进条例».Extra17
