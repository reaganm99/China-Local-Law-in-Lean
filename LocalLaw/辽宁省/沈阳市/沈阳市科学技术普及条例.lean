import Std

/- 《沈阳市科学技术普及条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fede744010
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市科学技术普及条例»

/- 原文
第三条　本条例所称科学技术普及（以下简称科普），是指以提高公众科学文化素质为目的，用公众易于理解和接受的方式，将科学知识、科学精神、科学思想和科学方法向公众传播的行为。
-/

/- 科普的法定定义。以提高公众科学文化素质为目的，采用公众易于理解和接受的方式，并向公众传播条文所列科学内容。 -/
def IsPopularization (literacyAim understandable acceptable publicScienceCommunication : Prop) :
    Prop :=
  literacyAim ∧ understandable ∧ acceptable ∧ publicScienceCommunication

theorem popularizationRequiresAcceptablePresentation
    (literacyAim understandable acceptable publicScienceCommunication : Prop)
    (h : ¬ acceptable) :
    ¬ IsPopularization literacyAim understandable acceptable publicScienceCommunication :=
  fun qualifies => h qualifies.2.2.1

example : IsPopularization True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩
example : ¬ IsPopularization True True False True :=
  popularizationRequiresAcceptablePresentation True True False True id

/- 原文
第二十九条　科普工作者享有下列权利：（一）依法创办或者参加科普组织，自主开展科普活动；（二）向有关部门申请科普项目经费；（三）专职科普工作者按照有关规定参加相应系列的专业技术职称评审时，其科普著作、论文和其他科普优秀成果，应当作为晋升专业技术职称的依据之一；兼职科普工作者的科普著作、论文和其他科普优秀成果，应当作为晋升专业技术职称的参考条件；（四）参加专业技术培训，提高工作水平；（五）向有关部门提出科普工作意见和建议。
-/

/- 第三项专职科普工作者职称评审。在按规定参加相应系列评审、成果属于列举范围的条件下，专职人员的成果应列为晋升依据之一。兼职人员适用该项另列的参考条件。 -/
def FullTimeAchievementBasisRequired (fullTime relevantReview coveredAchievement : Prop) :
    Prop :=
  fullTime ∧ relevantReview ∧ coveredAchievement

theorem fullTimeAchievementRuleRequiresCoveredAchievement
    (fullTime relevantReview coveredAchievement : Prop) (h : ¬ coveredAchievement) :
    ¬ FullTimeAchievementBasisRequired fullTime relevantReview coveredAchievement :=
  fun applies => h applies.2.2

example : FullTimeAchievementBasisRequired True True True :=
  ⟨trivial, trivial, trivial⟩
example : ¬ FullTimeAchievementBasisRequired True True False :=
  fullTimeAchievementRuleRequiresCoveredAchievement True True False id

end LocalLaw.«辽宁省».«沈阳市».«沈阳市科学技术普及条例»
