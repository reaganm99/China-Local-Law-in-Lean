import Std

/- 《无锡市献血条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-03-12，施行日 2020-06-14
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市献血条例»

/- 原文
第十六条　报刊、广播、电视、网络等新闻媒体应当每年有计划地开展献血公益宣传，免费刊播献血公益广告。
车站、机场、码头、广场、公园、影剧院、商场、医院等公共场所和公交、地铁等公共交通工具的管理、运营单位，应当通过其设置或者管理的宣传栏、公共视听载体等设施，开展献血宣传。
鼓励其他具有广告发布资源的企业发布献血公益广告。
-/

/- 第一款新闻媒体公益宣传。新闻媒体每年应有计划地开展公益宣传，并免费刊播公益广告 -/
def newsMediaFulfillsPublicity (plannedAnnualPublicity freeAdvertisement : Bool) : Bool :=
  plannedAnnualPublicity && freeAdvertisement

theorem newsMediaPaidAdvertisementInsufficient (plannedAnnualPublicity : Bool) :
    newsMediaFulfillsPublicity plannedAnnualPublicity false = false := by
  cases plannedAnnualPublicity <;> decide

example : newsMediaFulfillsPublicity true true = true := by decide
example : newsMediaFulfillsPublicity false true = false := by decide

/- 原文
第三十一条　对下列单位和个人，市、县级市、区人民政府和红十字会应当按照有关规定给予表扬和奖励：
（一）无偿献血量累计一千毫升以上或者捐献造血干细胞的个人；
（二）超额完成年度献血计划的单位；
（三）在献血宣传、教育、组织、动员工作中成绩显著的单位和个人；
（四）在采供血、医疗临床用血工作中成绩显著的单位和个人；
（五）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
（六）其他对献血事业作出特殊贡献的单位和个人。
-/

/- 第二、三项对单位表扬和奖励。单位超额完成年度献血计划，或者在献血宣传、教育、组织、动员工作中成绩显著，满足所选项之一 -/
def unitQualifiesUnderItemsTwoOrThree (annualPlan actual : Nat)
    (outstandingPublicityEducationOrganizationOrMobilization : Bool) : Bool :=
  decide (annualPlan < actual) || outstandingPublicityEducationOrganizationOrMobilization

theorem unitExactlyMeetingPlanWithoutPublicityAchievement (annualPlan : Nat) :
    unitQualifiesUnderItemsTwoOrThree annualPlan annualPlan false = false := by
  simp [unitQualifiesUnderItemsTwoOrThree]

example : unitQualifiesUnderItemsTwoOrThree 10 11 false = true := by decide
example : unitQualifiesUnderItemsTwoOrThree 10 9 true = true := by decide
example : unitQualifiesUnderItemsTwoOrThree 10 10 false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市献血条例»


/- 《无锡市献血条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-03-12，施行日 2020-06-14
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市献血条例».Extra9

/- 原文
第九条　采血点布局按照固定采血点为主、流动采血点为补充的原则，综合考虑交通便利性、人流量等因素确定。
-/

/- 全文。采血点布局须固定为主、流动补充，考虑交通和人流。 -/
def collectionSitePlan9 (fixedPrimary mobileSupplement transportConsidered footfallConsidered : Bool) : Bool := fixedPrimary && mobileSupplement && transportConsidered && footfallConsidered
theorem collectionSitePlan9Positive : collectionSitePlan9 true true true true = true := rfl
example : collectionSitePlan9 true true true true = true := rfl
example : collectionSitePlan9 false true true true = false := rfl

/- 原文
第十九条　血站应当按照规定向社会公布下列信息：
（一）采血量、供血量和血液库存量；
（二）医疗临床用血费用报销情况；
（三）采血点的服务时间、地址和联系方式；
（四）投诉举报受理方式及其程序。
-/

/- 全文。血站须公布数量、报销、采血点服务信息和投诉举报方式及程序。 -/
def informationPublished19 (bloodStation quantities reimbursement contactScheduleAddress complaintMethodsAndProcess : Bool) : Bool := bloodStation && quantities && reimbursement && contactScheduleAddress && complaintMethodsAndProcess
theorem informationPublished19Positive : informationPublished19 true true true true true = true := rfl
example : informationPublished19 true true true true true = true := rfl
example : informationPublished19 true true true true false = false := rfl

/- 原文
第二十二条　献血者献全血的，每次可以选择献四百毫升、三百毫升或者二百毫升血液，献血间隔期不少于六个月。
献血者献成分血的，每次献血量及献血间隔期按照国家有关规定执行。
-/

/- 第二款转引规则。成分献血的献血量和间隔均按国家有关规定执行。 -/
def componentRuleApplies22 (componentDonation quantityFollowsNationalRules intervalFollowsNationalRules : Bool) : Bool := componentDonation && quantityFollowsNationalRules && intervalFollowsNationalRules
theorem componentRuleApplies22Positive : componentRuleApplies22 true true true = true := rfl
example : componentRuleApplies22 true true true = true := rfl
example : componentRuleApplies22 true true false = false := rfl

/- 原文
第四十条　违反本条例规定，血站及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）采集、检测、制备、储存血液不符合国家规定的；
（二）提供的医疗临床用血不符合国家规定标准的；
（三）未按照规定管理、使用献血工作经费的；
（四）泄露献血者个人信息的。
-/

/- 第（三）、（四）项行政责任。血站或工作人员不合规管理使用经费或泄露个人信息时，直接责任人员依法受处分。 -/
def disciplinaryTrigger40 (stationOrStaff mishandledFunds disclosedPersonalInfo : Bool) : Bool := stationOrStaff && (mishandledFunds || disclosedPersonalInfo)
theorem disciplinaryTrigger40Positive : disciplinaryTrigger40 true false true = true := rfl
example : disciplinaryTrigger40 true false true = true := rfl
example : disciplinaryTrigger40 true false false = false := rfl

/- 原文
第四十一条　违反本条例规定，未经批准擅自拆除、迁移固定采血点的，由市、县级市人民政府责令改正。
-/

/- 全文。未经批准拆迁固定采血点，由市或县级市人民政府责令改正。 -/
def correctionOrder41 (fixedPoint approved removed relocated cityGovernment countyCityGovernment : Bool) : Bool := fixedPoint && !approved && (removed || relocated) && (cityGovernment || countyCityGovernment)
theorem correctionOrder41Positive : correctionOrder41 true false false true false true = true := rfl
example : correctionOrder41 true false false true false true = true := rfl
example : correctionOrder41 true true true false true false = false := rfl

/- 原文
第四十四条　本条例所称血液，是指用于医疗临床的全血和成分血。
本条例所称亲属，包括献血者以及造血干细胞捐献者的配偶、父母、子女、兄弟姐妹、配偶的父母。
在本市献血的献血者以及造血干细胞捐献者的祖父母和外祖父母，享受本条例所称亲属的同等待遇。
-/

/- 第二、三款。法定亲属范围内享受待遇，在本市捐献者的祖辈享有同等待遇。 -/
def relativeTreatment44 (donor spouse parent child sibling spouseParent cityDonation grandparent : Bool) : Bool := donor && (spouse || parent || child || sibling || spouseParent || (cityDonation && grandparent))
theorem relativeTreatment44Positive : relativeTreatment44 true false false false false false true true = true := rfl
example : relativeTreatment44 true false false false false false true true = true := rfl
example : relativeTreatment44 true false false false false false false true = false := rfl

/- 原文
第四十五条　外省、市居民以及外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民在本市献血以及捐献造血干细胞的，享受同等待遇。
-/

/- 全文。列举人员在本市献血或捐献造血干细胞享受同等待遇。 -/
def equalDonorTreatment45 (listedNonlocalGroup inCity donatedBlood donatedStemCells : Bool) : Bool := listedNonlocalGroup && inCity && (donatedBlood || donatedStemCells)
theorem equalDonorTreatment45Positive : equalDonorTreatment45 true true false true = true := rfl
example : equalDonorTreatment45 true true false true = true := rfl
example : equalDonorTreatment45 true false true false = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市献血条例».Extra9


/- 《无锡市献血条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-03-12，施行日 2020-06-14
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市献血条例».Extra30

/- 原文
第三十条　提倡实施自体输血，鼓励医疗临床用血新技术的研究和推广。
-/

/- 后半句。鼓励研究和推广医疗临床用血新技术。 -/
inductive PolicyActivity30 where
  | research | promotion | other

inductive PolicyObject30 where
  | newClinicalBloodUseTechnology | other

inductive NormativeForce30 where
  | encouragement | obligation
  deriving DecidableEq

def policyForce30 (activity : PolicyActivity30) (target : PolicyObject30) :
    Option NormativeForce30 :=
  match activity, target with
  | .research, .newClinicalBloodUseTechnology
  | .promotion, .newClinicalBloodUseTechnology => some .encouragement
  | _, _ => none

theorem clinicalPolicyEncouragesResearchAndPromotion30 :
    policyForce30 .research .newClinicalBloodUseTechnology = some .encouragement ∧
    policyForce30 .promotion .newClinicalBloodUseTechnology = some .encouragement :=
  ⟨rfl, rfl⟩

theorem clinicalPolicyDoesNotRequireActivity30 (activity : PolicyActivity30)
    (target : PolicyObject30) : policyForce30 activity target ≠ some .obligation := by
  cases activity <;> cases target <;> decide

example : policyForce30 .research .newClinicalBloodUseTechnology = some .encouragement := rfl
example : policyForce30 .research .other = none := rfl
example : policyForce30 .other .newClinicalBloodUseTechnology = none := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市献血条例».Extra30
