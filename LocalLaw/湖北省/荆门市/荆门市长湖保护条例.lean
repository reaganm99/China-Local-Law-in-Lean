import Std

/- 《荆门市长湖保护条例》
荆门市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市长湖保护条例»

/- 原文
第六条　长湖流域保护实行河湖长制。长湖流域各级河湖长负责长湖流域保护和发展相关工作，对长湖流域保护目标任务完成情况进行督导和考核。
-/

/- 各级河湖长履职。河湖长对保护目标任务的完成情况进行督导和考核。 -/
def reviewsLakeProtectionTargets (supervisesProgress assessesCompletion : Bool) : Bool :=
  supervisesProgress && assessesCompletion

theorem reviewsLakeProtectionTargetsRequiresAssessesCompletion (supervisesProgress : Bool) :
    reviewsLakeProtectionTargets supervisesProgress false = false := by
  cases supervisesProgress <;> rfl

example : reviewsLakeProtectionTargets true true = true := by decide
example : reviewsLakeProtectionTargets true false = false := by decide

/- 原文
第十二条　长湖流域保护和管理范围分为长湖保护范围和长湖主要入湖河道管理范围：
（一）长湖保护范围包括长湖保护区和长湖控制区。长湖保护区按照长湖设计洪水位划定，包括湖堤、湖泊水体、湖盆、湖洲、湖滩、湖心岛屿等。长湖控制区原则上按不少于保护区外围500米的范围划定。
（二）长湖主要入湖河道管理范围。有堤防的河道，其管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区，两岸堤防及护堤地；无堤防的河道，其管理范围按照历史最高洪水位或者设计洪水位划定。
市人民政府依法划定长湖保护范围和长湖主要入湖河道管理范围，勘界立桩，向社会公布。
-/

/- 市政府划界公开程序。市政府划定范围后还应勘界立桩并向社会公布。 -/
def fulfillsDemarcationPublication (surveysAndMarksBoundary publishesBoundary : Bool) : Bool :=
  surveysAndMarksBoundary && publishesBoundary

theorem fulfillsDemarcationPublicationRequiresPublishesBoundary (surveysAndMarksBoundary : Bool) :
    fulfillsDemarcationPublication surveysAndMarksBoundary false = false := by
  cases surveysAndMarksBoundary <;> rfl

example : fulfillsDemarcationPublication true true = true := by decide
example : fulfillsDemarcationPublication true false = false := by decide

/- 原文
第十九条　长湖及其主要入湖河道的水体水质根据水功能区划要求，按照不低于国家《地表水环境质量标准》Ⅱ类标准的目标采取保护和污染防治措施。
-/

/- 水质保护目标下限。以地表水类别的序号表示标准，目标须达到Ⅱ类或更严格类别。 -/
def meetsWaterQualityTarget (qualityClass : Nat) : Bool :=
  decide (1 ≤ qualityClass ∧ qualityClass ≤ 2)

theorem classThreeOrHigherFails (qualityClass : Nat) (h : 3 ≤ qualityClass) :
    meetsWaterQualityTarget qualityClass = false := by
  unfold meetsWaterQualityTarget
  apply decide_eq_false
  omega

example : meetsWaterQualityTarget 2 = true := by decide
example : meetsWaterQualityTarget 3 = false := by decide

/- 原文
第三十三条　市农业农村主管部门应当定期开展长湖流域渔业资源调查、监测，坚持自然增殖和人工放流相结合的原则，保护鲌类鱼等水产种质资源。
长湖设立禁渔区，确定禁渔期。在长湖禁渔区内和禁渔期间，任何单位和个人不得进行捕捞和爆破等水下作业，不得销售非法捕捞的渔获物。国家、省对以特定资源利用、科研调查、苗种繁育和增殖渔业等为目的的捕捞有规定的除外。
-/

/- 农业农村部门定期职责。市农业农村主管部门应定期开展渔业资源调查与监测。 -/
def fulfillsPeriodicFisheryReview (conductsRegularSurveys conductsRegularMonitoring : Bool) : Bool :=
  conductsRegularSurveys && conductsRegularMonitoring

theorem fulfillsPeriodicFisheryReviewRequiresConductsRegularMonitoring (conductsRegularSurveys : Bool) :
    fulfillsPeriodicFisheryReview conductsRegularSurveys false = false := by
  cases conductsRegularSurveys <;> rfl

example : fulfillsPeriodicFisheryReview true true = true := by decide
example : fulfillsPeriodicFisheryReview true false = false := by decide

end LocalLaw.«湖北省».«荆门市».«荆门市长湖保护条例»
