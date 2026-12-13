import Std

/- 《辽宁省志愿服务条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-09-27
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省志愿服务条例»

/- 原文
第二十条　志愿服务主要包括扶贫、济困、扶老、救孤、恤幼、助残、救灾、助医、助学、环境保护、社会治理等促进社会发展进步的活动和其他大型社会活动。
-/

/- 列举的志愿服务活动。只取助学和环境保护两类列举事实。 -/
def listedVolunteerActivity (educationAid environmentalProtection : Bool) : Bool :=
  educationAid || environmentalProtection

theorem listedVolunteerActivity_of_either
    (educationAid environmentalProtection : Bool)
    (h : educationAid = true ∨ environmentalProtection = true) :
    listedVolunteerActivity educationAid environmentalProtection = true := by
  rcases h with h | h
  · simp [listedVolunteerActivity, h]
  · simp [listedVolunteerActivity, h]

example : listedVolunteerActivity false true = true := by decide
example : listedVolunteerActivity false false = false := by decide

/- 原文
第三十七条　省、市、县人民政府民政部门和其他有关部门及其工作人员有下列情形之一的，由上级机关或者监察机关责令改正；依法应当给予处分的，由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员给予处分：
(一)强行指派志愿者、志愿服务组织提供服务；
(二)未依法履行监督管理职责；
(三)其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 责令改正及其处分条件。区分已列明情形触发的责令改正与依法应当处分时另行处分。 -/
def correctionRequired (coveredActor forcedAssignment failedSupervision otherMisconduct : Bool) :
    Bool :=
  coveredActor && (forcedAssignment || failedSupervision || otherMisconduct)

def disciplineRequired (correctionGrounds disciplineDueUnderLaw : Bool) : Bool :=
  correctionGrounds && disciplineDueUnderLaw

theorem correction_without_discipline (forcedAssignment failedSupervision otherMisconduct : Bool)
    (h : forcedAssignment = true ∨ failedSupervision = true) :
    correctionRequired true forcedAssignment failedSupervision otherMisconduct = true ∧
    disciplineRequired (correctionRequired true forcedAssignment failedSupervision otherMisconduct)
      false = false := by
  rcases h with h | h
  · simp [correctionRequired, disciplineRequired, h]
  · simp [correctionRequired, disciplineRequired, h]

example : disciplineRequired (correctionRequired true false true false) true = true := by decide
example : correctionRequired false true false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省志愿服务条例»
