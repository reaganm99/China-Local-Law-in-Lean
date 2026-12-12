import Std

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例»

/- 原文
第六条　苏木、乡、民族乡、镇人民代表大会会议必须有三分之二以上的代表出席，始得举行。
-/

/- 人民代表大会会议的出席门槛。全体代表的三分之二以上出席才达到开会门槛。 -/
def townshipMeetingQuorum (present total : Nat) : Prop :=
  2 * total ≤ 3 * present

theorem fullAttendanceMeetsQuorum (total : Nat) :
    townshipMeetingQuorum total total := by
  unfold townshipMeetingQuorum
  omega

example : townshipMeetingQuorum 20 30 := by unfold townshipMeetingQuorum; decide
example : ¬ townshipMeetingQuorum 19 30 := by unfold townshipMeetingQuorum; decide

/- 原文
第十九条　苏木、乡、民族乡、镇人民代表大会设主席，并可以设副主席一至二人。主席、副主席由本级人民代表大会从代表中选出，任期同本级人民代表大会每届任期相同。
苏木、乡、民族乡、镇人民代表大会主席、副主席不得担任国家行政机关的职务；如果担任国家行政机关的职务，必须向本级人民代表大会辞去主席、副主席的职务。
-/

/- 可设置的副主席人数。可以设置副主席一至二人，也可以不设。 -/
def deputyChairCountAllowed (count : Nat) : Prop :=
  count ≤ 2

theorem threeDeputyChairsExceedLimit : ¬ deputyChairCountAllowed 3 := by unfold deputyChairCountAllowed; decide

example : deputyChairCountAllowed 0 := by unfold deputyChairCountAllowed; decide
example : deputyChairCountAllowed 2 := by unfold deputyChairCountAllowed; decide
example : ¬ deputyChairCountAllowed 4 := by unfold deputyChairCountAllowed; decide

/- 原文
第二十三条　苏木、乡、民族乡、镇人民代表大会举行会议的时候，主席团或者五分之一以上代表联名，可以提出对人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长的罢免案，由主席团提请大会审议。罢免案应当写明罢免理由。
被提出罢免的人员有权在主席团会议或者大会全体会议上提出申辩意见，或者书面提出申辩意见。在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。
-/

/- 罢免案提出者和理由要求。举行会议期间，由主席团或五分之一以上代表联名提出罢免案，案文应写明罢免理由。 -/
def removalMotionMeetsRequirements (meetingInSession byPresidium reasonsStated : Bool)
    (signers total : Nat) : Bool :=
  reasonsStated && meetingInSession && (byPresidium || decide (total ≤ 5 * signers))

theorem removalMotionNeedsReasons
    (meetingInSession byPresidium : Bool) (signers total : Nat) :
    removalMotionMeetsRequirements meetingInSession byPresidium false signers total = false := by
  rfl

example : removalMotionMeetsRequirements true false true 8 40 = true := by decide
example : removalMotionMeetsRequirements true false true 7 40 = false := by decide
example : removalMotionMeetsRequirements false true true 0 40 = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例»
