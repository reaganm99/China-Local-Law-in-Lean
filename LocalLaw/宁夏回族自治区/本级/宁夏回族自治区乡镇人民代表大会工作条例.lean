import Std

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区乡镇人民代表大会工作条例»

/- 原文
第十四条　乡、镇人民代表大会举行会议的时候，主席团和乡、镇人民政府可以提出属于乡、镇人民代表大会职权范围内的议案，由主席团决定提交大会审议。
乡、镇人民代表大会代表五人以上联名，可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，由主席团决定是否列入大会议程。
向人民代表大会提出的议案，在交付大会表决前，提案人要求撤回的，对该项议案的审议即行终止。
-/

/- 五名代表联名提出议案。大会举行会议时，五名以上代表可以联名提出本级人大职权范围内的议案。 -/
def jointMotionEligible (inSession withinAuthority : Bool) (signers : Nat) : Prop :=
  inSession = true ∧ withinAuthority = true ∧ 5 ≤ signers

theorem jointMotionAtThreshold (inSession withinAuthority : Bool) :
    jointMotionEligible inSession withinAuthority 5 ↔
      inSession = true ∧ withinAuthority = true := by
  simp [jointMotionEligible]

example : jointMotionEligible true true 5 := by
  unfold jointMotionEligible
  decide

example : ¬ jointMotionEligible true true 4 := by
  unfold jointMotionEligible
  decide

/- 原文
第二十条　乡、镇人民代表大会举行会议的时候，代表十人以上联名可以书面提出对本级人民政府的质询案，由主席团决定交乡、镇人民政府。乡、镇人民政府必须在会议中答复。
-/

/- 会议期间书面提出联名质询案。大会举行会议时，十名以上代表可以联名书面提出对本级人民政府的质询案。 -/
def jointInquiryEligible (inSession inWriting targetsOwnGovernment : Bool)
    (signers : Nat) : Prop :=
  inSession = true ∧ inWriting = true ∧ targetsOwnGovernment = true ∧ 10 ≤ signers

theorem jointInquiryAtThreshold (inSession inWriting targetsOwnGovernment : Bool) :
    jointInquiryEligible inSession inWriting targetsOwnGovernment 10 ↔
      inSession = true ∧ inWriting = true ∧ targetsOwnGovernment = true := by
  simp [jointInquiryEligible]

example : jointInquiryEligible true true true 10 := by
  unfold jointInquiryEligible
  decide

example : ¬ jointInquiryEligible true false true 12 := by
  unfold jointInquiryEligible
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区乡镇人民代表大会工作条例»
