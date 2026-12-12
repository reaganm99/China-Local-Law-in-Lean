import Std

/- 《广西壮族自治区社会科学普及条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2017-07-28，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区社会科学普及条例»

/- 原文
第二十六条　县级以上人民政府应当将社会科学普及所需经费列入本级预算，建立与经济社会发展相适应的社会科学普及经费保障机制。
县级以上人民政府应当重点扶持民族地区、边境地区、革命老区、贫困地区开展社会科学普及工作。
-/

/- 县级以上政府重点扶持。民族地区、边境地区、革命老区或贫困地区的社会科学普及工作属于重点扶持范围。 -/
def prioritySupport (countyOrHigher ethnicArea borderArea formerRevolutionaryBase poorArea : Bool) : Bool :=
  countyOrHigher && (ethnicArea || borderArea || formerRevolutionaryBase || poorArea)

theorem borderArea_receivesPriority (e r p : Bool) :
    prioritySupport true e true r p = true := by
  cases e <;> rfl

example : prioritySupport true false false true false = true := by decide
example : prioritySupport true false false false false = false := by decide

/- 原文
第三十条　组织开展社会科学普及活动、兴办社会科学普及事业，可以依法获得资助和捐赠；鼓励和支持公民、法人和其他组织对社会科学普及事业进行捐赠；对捐赠款物用于社会科学普及事业或者投资建设社会科学普及场馆、设施的，依法享受有关优惠政策。
任何单位和个人不得侵占、截留、克扣、挪用社会科学普及经费以及公民、法人和其他组织资助、捐赠用于社会科学普及事业的款物。
-/

/- 社会科学普及事业优惠。捐赠款物用于社会科学普及事业或投资建设社会科学普及场馆、设施的，依法享受有关优惠。 -/
def preferenceApplies (donationUsedForOutreach facilityConstructionInvestment otherLegalConditions : Bool) : Bool :=
  (donationUsedForOutreach || facilityConstructionInvestment) && otherLegalConditions

theorem facilityInvestment_meetsPurpose (d : Bool) :
    preferenceApplies d true true = true := by
  cases d <;> rfl

example : preferenceApplies true false true = true := by decide
example : preferenceApplies false false true = false := by decide

/- 原文
第三十五条　自治区人民政府应当将社会科学普及成果纳入社会科学优秀成果奖评奖范围。
社会科学普及工作者、志愿者等有关人员的社会科学普及著作、论文、调研报告、获得的社会科学普及工作奖励以及开展社会科学普及工作的其他业绩等社会科学普及成果，可以作为评定相应专业技术职称的重要依据。
-/

/- 职称评定中的社会科学普及成果。相关人员的著作、论文、调研报告、工作奖励和其他普及业绩可以作为评定相应专业技术职称的重要依据。 -/
def maySupportProfessionalTitle
    (eligibleParticipant correspondingTitle book paper researchReport award otherAchievement : Bool) : Bool :=
  eligibleParticipant && correspondingTitle &&
    (book || paper || researchReport || award || otherAchievement)

theorem researchReport_maySupportTitle (b p a o : Bool) :
    maySupportProfessionalTitle true true b p true a o = true := by
  cases b <;> cases p <;> rfl

example : maySupportProfessionalTitle true true false false false true false = true := by decide
example : maySupportProfessionalTitle true false false false true false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区社会科学普及条例»
