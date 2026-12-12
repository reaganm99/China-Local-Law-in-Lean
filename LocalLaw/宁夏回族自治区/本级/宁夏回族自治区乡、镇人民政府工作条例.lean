import Std

/- 《宁夏回族自治区乡、镇人民政府工作条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-03-26，施行日 2019-03-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区乡、镇人民政府工作条例»

/- 原文
第四条　乡、镇人民政府实行乡长、镇长负责制。乡长、镇长召集主持乡、镇人民政府办公会议，研究决定乡、镇人民政府工作中的重要事项。政府办公会议由乡长、副乡长，镇长、副镇长组成，有关人员可以列席。
-/

/- 乡、镇政府办公会议的组织。乡长或镇长召集并主持会议，研究决定重要事项；相应正副职组成会议。 -/
def meetingOrganization (headConvenes headChairs deputiesIncluded studiesImportantMatters : Bool) : Bool :=
  headConvenes && headChairs && deputiesIncluded && studiesImportantMatters

theorem deputyChairFails (convenes deputies matters : Bool) :
    meetingOrganization convenes false deputies matters = false := by
  cases convenes <;> rfl

example : meetingOrganization true true true true = true := rfl
example : meetingOrganization true true false true = false := rfl

/- 原文
第八条　乡、镇人民政府工作人员必须坚持四项基本原则，遵纪守法、发扬民主、实事求是、廉洁奉公，密切联系群众，接受群众监督，全心全意为人民服务。
-/

/- 乡、镇政府工作人员的群众工作要求。工作人员应密切联系群众、接受群众监督并全心全意为人民服务。 -/
def publicFacingDuties (maintainsContact acceptsOversight servesPeople : Bool) : Bool :=
  maintainsContact && acceptsOversight && servesPeople

theorem missingPublicOversight (contact service : Bool) :
    publicFacingDuties contact false service = false := by
  cases contact <;> rfl

example : publicFacingDuties true true true = true := rfl
example : publicFacingDuties true true false = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区乡、镇人民政府工作条例»
