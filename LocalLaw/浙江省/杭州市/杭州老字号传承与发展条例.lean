import Std

/- 《杭州老字号传承与发展条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-06-04，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州老字号传承与发展条例»

/- 原文
第十条　杭州老字号认定工作每三年开展一次。市商务主管部门应当在申报开始之日的三十日前，在市人民政府门户网站和本市主要媒体上公告杭州老字号申报和认定工作的具体安排。
申报杭州老字号的市场主体应当按照规定向所在地的区、县（市）商务主管部门提交申报材料。
申报杭州老字号的市场主体的相关信息，商务主管部门和相关部门可以通过政务信息系统取得的，不得要求市场主体另行提交。
-/

/- 第一款申报认定安排的公告时点和渠道。市商务主管部门须至少提前三十日，在市人民政府门户网站及本市主要媒体公告具体安排 -/
def recognitionAnnouncementMeetsTimingAndChannels
    (daysBeforeApplications : Nat) (cityPortal mainLocalMedia : Bool) : Bool :=
  decide (30 ≤ daysBeforeApplications) && cityPortal && mainLocalMedia

theorem boundaryAnnouncementNeedsBothChannels (cityPortal mainLocalMedia : Bool) :
    recognitionAnnouncementMeetsTimingAndChannels 30 cityPortal mainLocalMedia = true ↔
      cityPortal = true ∧ mainLocalMedia = true := by
  simp [recognitionAnnouncementMeetsTimingAndChannels]

example : recognitionAnnouncementMeetsTimingAndChannels 30 true true = true := by decide
example : recognitionAnnouncementMeetsTimingAndChannels 29 true true = false := by decide
example : recognitionAnnouncementMeetsTimingAndChannels 35 true false = false := by decide

/- 原文
第二十九条　市商务主管部门会同相关部门定期对杭州老字号开展复核，发现杭州老字号市场主体破产清算、解散、注销、连续三年未开展经营，或者有其他不再符合本条例第九条规定的情形的，可以撤销杭州老字号认定，移出杭州老字号名录并向社会公布。
-/

/- 定期复核发现连续未经营的撤销事由。复核发现连续三年未经营或发现其他列明事由时，市商务主管部门可以撤销认定、移出名录并向社会公布 -/
def recognitionRevocationGroundFound (foundInReview : Bool)
    (continuousInactiveYears : Nat) (otherListedGroundFound : Bool) : Bool :=
  foundInReview && (decide (3 ≤ continuousInactiveYears) || otherListedGroundFound)

theorem reviewInactivityRequiresThreeYearsWithoutOtherGrounds (years : Nat) :
    recognitionRevocationGroundFound true years false = true ↔ 3 ≤ years := by
  simp [recognitionRevocationGroundFound]

example : recognitionRevocationGroundFound true 3 false = true := by decide
example : recognitionRevocationGroundFound true 2 false = false := by decide
example : recognitionRevocationGroundFound true 2 true = true := by decide

end LocalLaw.«浙江省».«杭州市».«杭州老字号传承与发展条例»


/- 《杭州老字号传承与发展条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-06-04，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州老字号传承与发展条例».Extra35

/- 原文
第三十五条　本条例施行前已经认定的杭州老字号，依照本条例进行管理，不需要重新申报，但是应当依照本条例规定进行定期复核。
-/

/- 既有老字号免重新申报和复核义务。施行前已认定的杭州老字号按条例管理，无需重新申报，须定期复核 -/
def recognizedHeritageBrandsPeriodicReview (priorHangzhouHeritageBrandRecognition exemptNewApplication periodicReview : Bool) : Bool :=
  priorHangzhouHeritageBrandRecognition && exemptNewApplication && periodicReview

theorem recognizedHeritageBrandsPeriodicReviewBoundary :
    recognizedHeritageBrandsPeriodicReview true true true = true ∧ recognizedHeritageBrandsPeriodicReview true true false = false := by decide

example : recognizedHeritageBrandsPeriodicReview true true true = true := by decide
example : recognizedHeritageBrandsPeriodicReview true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州老字号传承与发展条例».Extra35
