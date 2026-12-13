import Std

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
红河哈尼族彝族自治州人民代表大会常务委员会 · 索引公布日 2018-08-20，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
-/

namespace LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例»

/- 原文
第十一条　州、县（市）人民政府文化行政主管部门审议专家评审委员会意见后，拟定非遗代表性传承人名单并向社会公示，公示期为15天。公示期内有异议的，文化行政主管部门应当复核，并予以答复。
州、县（市）人民政府文化行政主管部门根据公示结果，确定非遗代表性传承人名单，予以公布。
-/

/- 拟定名单的公示和公示期内异议的处理。公示期为十五天，期内有异议时须复核并答复。 -/
def noticeAndObjectionCompliant (noticeDays : Nat)
    (timelyObjection reviewed replied : Bool) : Bool :=
  decide (noticeDays = 15) && (!timelyObjection || (reviewed && replied))

theorem timelyObjectionRequiresReviewAndReply (days : Nat) (reviewed replied : Bool)
    (h : noticeAndObjectionCompliant days true reviewed replied = true) :
    reviewed = true ∧ replied = true := by
  cases reviewed <;> cases replied <;> simp [noticeAndObjectionCompliant] at h ⊢

example : noticeAndObjectionCompliant 15 true true true = true := by decide
example : noticeAndObjectionCompliant 15 true true false = false := by decide
example : noticeAndObjectionCompliant 14 false false false = false := by decide

/- 原文
第二十一条　开展非遗项目及代表性传承人调查，应当征得调查对象的同意，尊重其风俗习惯，不得损害其合法权益。
任何单位和个人不得诋毁、贬损非遗代表性传承人，干扰、破坏非遗代表性传承人的传承活动。
-/

/- 非遗项目及代表性传承人调查的条件。调查须征得对象同意、尊重其风俗习惯且不损害其合法权益。 -/
def surveyCompliant (consented respectedCustoms harmedLawfulRights : Bool) : Bool :=
  consented && respectedCustoms && !harmedLawfulRights

theorem surveyRequiresConsentAndRespect (c r h : Bool)
    (compliant : surveyCompliant c r h = true) : c = true ∧ r = true := by
  cases c <;> cases r <;> simp [surveyCompliant] at compliant ⊢

example : surveyCompliant true true false = true := by decide
example : surveyCompliant true true true = false := by decide

end LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例»


/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
红河哈尼族彝族自治州人民代表大会常务委员会 · 索引公布日 2018-08-20，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
-/

namespace LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例».Extra10

/- 原文
第十条　州、县（市）人民政府文化行政主管部门专家评审委员会，对拟认定为本级或者推荐为上一级非遗代表性传承人的名单进行评审。
-/

/- 全文。州县市文化主管部门专家评审委员会评审拟本级认定或上级推荐的传承人名单。 -/
def expertHeritageReview10 (prefectureOrCountyCulturePanel representativeInheritorCandidate ownLevelRecognition higherLevelRecommendation : Bool) : Bool := prefectureOrCountyCulturePanel && representativeInheritorCandidate && (ownLevelRecognition || higherLevelRecommendation)
theorem expertHeritageReview10Positive : expertHeritageReview10 true true false true = true := rfl
example : expertHeritageReview10 true true false true = true := rfl
example : expertHeritageReview10 true true false false = false := rfl

end LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例».Extra10
