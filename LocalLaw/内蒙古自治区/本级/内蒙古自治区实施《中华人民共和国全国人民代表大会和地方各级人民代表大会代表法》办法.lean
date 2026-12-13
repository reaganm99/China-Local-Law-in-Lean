import Std

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第三十二条　代表根据本级人民代表大会常务委员会或者苏木、乡、民族乡、镇的人民代表大会主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会或者苏木、乡、民族乡、镇的人民代表大会的重点工作，开展专题调研。根据安排，自治区、设区的市的人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
-/

/- 跨原选举单位专题调研。跨原选举单位调研以安排为前提，限自治区、设区的市代表在本行政区域内开展。 -/
def crossUnitResearchEligible (arranged autonomousRegionDeputy districtCityDeputy insideRegion : Bool) : Bool :=
  arranged && (autonomousRegionDeputy || districtCityDeputy) && insideRegion

theorem crossUnitOutsideRegionDenied (arranged autonomousRegionDeputy districtCityDeputy : Bool) :
    crossUnitResearchEligible arranged autonomousRegionDeputy districtCityDeputy false = false := by
  simp [crossUnitResearchEligible]

example : crossUnitResearchEligible true false true true = true := by decide
example : crossUnitResearchEligible false true false true = false := by decide

/- 原文
第五十三条　旗县级以上的各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，并及时通报情况。
-/

/- 代表议案审议。旗县级以上专门委员会审议本级主席团交付的代表议案时须联系沟通、充分听取意见并及时通报。 -/
def representativeMotionReviewCompliant (atLeastBannerCounty assignedBySameLevelPresidium contacted heard reportedPromptly : Bool) : Bool :=
  !(atLeastBannerCounty && assignedBySameLevelPresidium) || (contacted && heard && reportedPromptly)

theorem hearingRequiredForAssignedMotion (contacted reportedPromptly : Bool) :
    representativeMotionReviewCompliant true true contacted false reportedPromptly = false := by
  simp [representativeMotionReviewCompliant]

example : representativeMotionReviewCompliant true true true true true = true := by decide
example : representativeMotionReviewCompliant true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»
