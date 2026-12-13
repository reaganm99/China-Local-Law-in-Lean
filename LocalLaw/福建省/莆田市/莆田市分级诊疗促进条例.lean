import Std

/- 《莆田市分级诊疗促进条例》
莆田市人民代表大会常务委员会 · 索引公布日 2024-12-04，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市分级诊疗促进条例»

/- 原文
第一条　为了深化医药卫生体制改革，推动优质医疗资源扩容下沉和均衡配置，形成科学合理分级诊疗体系，促进基本医疗卫生服务公平可及，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举促进基本医疗卫生服务可及的制度目标 -/
inductive ServiceGoal where
  | fairness | accessibility | hospitalProfit

def isServiceGoal : ServiceGoal → Bool
  | .fairness | .accessibility => true
  | .hospitalProfit => false

theorem serviceGoalsIncludeFairnessAndAccess :
    isServiceGoal .fairness = true ∧ isServiceGoal .accessibility = true :=
  ⟨rfl, rfl⟩

example : isServiceGoal .accessibility = true := rfl
example : isServiceGoal .hospitalProfit = false := rfl

/- 原文
第二条　本市行政区域内基本医疗服务的分级诊疗管理及相关活动适用本条例。
-/

/- 地域与活动范围。本市行政区域内的基本医疗服务分级诊疗管理及相关活动适用 -/
inductive Activity where
  | management | related | unrelated

def applies (inCity : Bool) : Activity → Bool
  | .management | .related => inCity
  | .unrelated => false

theorem relatedActivityWithinCity : applies true .related = true := rfl

example : applies true .management = true := rfl
example : applies false .management = false := rfl
example : applies true .unrelated = false := rfl

/- 原文
第三条　分级诊疗工作应当遵循医学科学规律，坚持以人为本、群众自愿、统筹城乡、创新机制的原则。
-/

/- 工作原则。群众自愿、统筹城乡是分级诊疗工作原则 -/
inductive WorkPrinciple where
  | peopleCentered | voluntary | urbanRuralCoordination | mechanismInnovation | mandatory

def adoptedPrinciple : WorkPrinciple → Bool
  | .peopleCentered | .voluntary | .urbanRuralCoordination | .mechanismInnovation => true
  | .mandatory => false

theorem voluntaryParticipationIsPrinciple : adoptedPrinciple .voluntary = true := rfl

example : adoptedPrinciple .urbanRuralCoordination = true := rfl
example : adoptedPrinciple .mandatory = false := rfl

/- 原文
第十四条　市人民政府应当建立公立医疗卫生机构医疗服务价格动态调整机制和实行差别化价格政策，激励引导医疗机构落实功能定位、患者合理选择就医机构。
对于均质化程度高、适合在基层医疗卫生机构诊治的常见病种，可不区分医疗机构级别，逐步实行同城同病同价，促进分级诊疗。
按照总量控制、结构调整、有升有降、逐步到位的原则，降低药品、耗材、检查等价格，合理确定体现医务人员职业特点和技术劳务价值的项目价格。
-/

/- 市政府价格政策职责。市人民政府应建立公立医疗卫生机构服务价格动态调整机制并实行差别化价格政策 -/
def satisfiesPricingMeasures (dynamicAdjustment differentiatedPricing : Bool) : Bool :=
  dynamicAdjustment && differentiatedPricing

theorem pricingMeasuresRequireBoth :
    satisfiesPricingMeasures true false = false ∧ satisfiesPricingMeasures false true = false :=
  ⟨rfl, rfl⟩

example : satisfiesPricingMeasures true true = true := rfl
example : satisfiesPricingMeasures true false = false := rfl

/- 原文
第二十二条　各级人民政府有关部门、医疗卫生机构未履行本条例规定分级诊疗促进工作职责的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 责令改正与处分适用条件。未履责触发责令改正，未履责且情节严重进入依法处分范围 -/
inductive DutyOutcome where
  | neither | correction | correctionAndDiscipline
  deriving DecidableEq

def dutyOutcome (failedDuty serious : Bool) : DutyOutcome :=
  match failedDuty, serious with
  | false, _ => .neither
  | true, false => .correction
  | true, true => .correctionAndDiscipline

theorem seriousFailureTriggersBoth : dutyOutcome true true = .correctionAndDiscipline := rfl

example : dutyOutcome true false = .correction := rfl
example : dutyOutcome false true = .neither := rfl

/- 原文
第二十四条　本条例关于县（区）人民政府职责的规定，适用于湄洲岛国家旅游度假区管理委员会、湄洲湾北岸经济开发区管理委员会。
-/

/- 县区政府职责适用对象。两指定开发或度假区管委会适用本条例关于县区政府职责的规定 -/
inductive LocalBody where
  | countyOrDistrict | meizhouIsland | northShore | other

def countyDutyApplies : LocalBody → Bool
  | .countyOrDistrict | .meizhouIsland | .northShore => true
  | .other => false

theorem bothCommitteesCovered :
    countyDutyApplies .meizhouIsland = true ∧ countyDutyApplies .northShore = true :=
  ⟨rfl, rfl⟩

example : countyDutyApplies .countyOrDistrict = true := rfl
example : countyDutyApplies .other = false := rfl

end LocalLaw.«福建省».«莆田市».«莆田市分级诊疗促进条例»
