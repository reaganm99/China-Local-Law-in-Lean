import Std

/- 《潮州市促进茶产业高质量发展条例》
潮州市人民代表大会常务委员会 · 索引公布日 2025-04-11，施行日 2025-05-21
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市促进茶产业高质量发展条例»

/- 原文
第九条　市、县（区）人民政府可以按照国家和省有关规定，对下列在茶产业高质量发展工作中做出显著成绩的单位和个人，给予表彰或者奖励：
（一）获得良好农业规范、食品安全管理体系认证以及绿色食品、有机产品等认证的单位和个人；
（二）产品质量管理先进和产品质量达到国际先进水平、成绩显著的单位和个人；
（三）长期从事茶叶生产加工技术推广，并做出突出贡献的农业技术推广单位和个人；
（四）主要技术经济指标居省内领先水平，推动了区域产业结构调整和优化升级，提高了企业和相关行业竞争能力，为本区域同行所认可的茶叶生产企业；
（五）在保护农业环境，推动茶树生态种植，实现茶叶加工绿色生产方面做出显著成绩的单位和个人；
（六）其他在促进茶产业高质量发展工作中做出显著成绩的单位和个人。
-/

/- 首款及第二项。按国家和省规定，质量管理先进、质量达到国际先进水平且成绩显著的单位或个人，可以由市、县区政府表彰或奖励。 -/
def qualityAwardRequiresAchievementCheck (nationalProvincialRules advancedManagement advancedInternationalQuality significant : Bool) : Bool :=
  nationalProvincialRules && advancedManagement && advancedInternationalQuality && significant

theorem QualityAwardRequiresAchievement (nationalProvincialRules advancedManagement advancedInternationalQuality significant : Bool)
    (h : qualityAwardRequiresAchievementCheck nationalProvincialRules advancedManagement advancedInternationalQuality significant = true) : significant = true := by
  simp [qualityAwardRequiresAchievementCheck] at h
  exact h.2

example : qualityAwardRequiresAchievementCheck true true true true = true := rfl
example : qualityAwardRequiresAchievementCheck true true false true = false := rfl

/- 原文
第十二条　市、县（区）人民政府有关主管部门应当按照各自职责，健全茶产业人才工作体制机制，支持茶产业专业人员的培养、引进和服务：
（一）加强职业教育和继续教育，组织开展茶叶种植、加工、营销等技能培训、返乡创业就业培训和职业技能培训，组织技能等级认定和专项职业能力考核；
（二）鼓励、支持普通高校、职业院校开设茶产业相关专业，加大茶产业专业人才培养力度，鼓励普通高校、职业院校毕业生到茶叶产区就业创业或者从事涉茶产业；
（三）加强茶产业推广技术人才培养，鼓励支持举办茶叶种植、加工、评茶、茶艺等技能大赛；
（四）引导各类主体在茶产业全链条创业创新，引入现代管理、经营理念、业态模式，培育茶产业领军人才、技术团队。
-/

/- 第一项人才培养。有关主管部门依职责加强教育、组织技能培训并组织技能等级认定和专项职业能力考核。 -/
def trainingIncludesOccupationalAssessmentCheck (education training skillsRecognition occupationalAssessment : Bool) : Bool :=
  education && training && skillsRecognition && occupationalAssessment

theorem TrainingIncludesOccupationalAssessment (education training skillsRecognition occupationalAssessment : Bool)
    (h : trainingIncludesOccupationalAssessmentCheck education training skillsRecognition occupationalAssessment = true) : occupationalAssessment = true := by
  simp [trainingIncludesOccupationalAssessmentCheck] at h
  exact h.2

example : trainingIncludesOccupationalAssessmentCheck true true true true = true := rfl
example : trainingIncludesOccupationalAssessmentCheck true true true false = false := rfl

/- 原文
第十三条　市、县（区）人民政府鼓励培育茶叶龙头企业，鼓励和支持茶叶生产经营主体发展生产、加工、销售一体化经营。
支持茶叶生产经营主体建设茶叶全产业链，培育茶鲜叶采摘、除草、施肥、病虫害防控等专业化服务组织。
鼓励创新和推广符合茶叶产区生产经营的管理模式，推动形成企业带动，生产基地、仓储设施、加工流通等各环节经营主体有机衔接、分工协作、协调配合的全产业链发展格局。
-/

/- 第一款一体化经营。本款鼓励支持茶叶生产经营主体发展生产、加工、销售一体化经营。 -/
def integratedOperationIncludesSalesCheck (teaOperator production processing sales : Bool) : Bool :=
  teaOperator && production && processing && sales

theorem IntegratedOperationIncludesSales (teaOperator production processing sales : Bool)
    (h : integratedOperationIncludesSalesCheck teaOperator production processing sales = true) : sales = true := by
  simp [integratedOperationIncludesSalesCheck] at h
  exact h.2

example : integratedOperationIncludesSalesCheck true true true true = true := rfl
example : integratedOperationIncludesSalesCheck true true true false = false := rfl

/- 原文
第二十条　茶鲜叶生产企业、农民专业合作社、农业社会化服务组织应当建立茶鲜叶生产记录，如实记载下列事项：
（一）使用农业投入品的名称、来源、用法、用量和使用、停用的日期；
（二）茶树病虫害的发生和防治情况；
（三）茶鲜叶的采摘日期。
茶鲜叶生产记录应当至少保存二年。禁止伪造、变造茶鲜叶生产记录。
鼓励其他茶鲜叶生产者建立茶鲜叶生产记录。
-/

/- 第二款保存及真实性要求。茶鲜叶生产记录须至少保存二年且不得伪造、变造。 -/
def teaRecordCompliant (years : Nat) (forged altered : Bool) : Bool :=
  decide (2 ≤ years) && !forged && !altered

theorem RecordsKeptAtLeastTwoYears (years : Nat) (forged altered : Bool)
    (h : teaRecordCompliant years forged altered = true) : 2 ≤ years := by
  simp [teaRecordCompliant] at h
  exact h.1.1

example : teaRecordCompliant 2 false false = true := rfl
example : teaRecordCompliant 1 false false = false := rfl
example : teaRecordCompliant 2 false true = false := rfl

end LocalLaw.«广东省».«潮州市».«潮州市促进茶产业高质量发展条例»
