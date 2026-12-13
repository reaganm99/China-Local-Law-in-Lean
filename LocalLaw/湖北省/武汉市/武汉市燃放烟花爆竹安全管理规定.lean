import Std

/- 《武汉市燃放烟花爆竹安全管理规定》
武汉市人民代表大会常务委员会 · 索引公布日 2013-12-10
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市燃放烟花爆竹安全管理规定»

/- 原文
第四条　本市江岸区、江汉区、硚口区、汉阳区、武昌区、青山区、洪山区内禁止燃放烟花爆竹。
武汉东湖新技术开发区、武汉经济技术开发区、武汉市东湖生态旅游风景区、武汉化学工业区、武汉临空港经济技术开发区（以下简称开发区、风景区、化工区）的城市建成区内禁止燃放烟花爆竹，其他地区经开发区、风景区、化工区管委会报市人民政府批准，可以列为禁止燃放烟花爆竹的区域。
本市其他区禁止燃放烟花爆竹的区域、时间，由所在区人民政府确定。
-/

/- 禁止燃放区域和时段的确定。区分条文直接划定的区域、须经市政府批准划定的区域，以及其他区政府确定的区域和时段。 -/
inductive FireworksArea where
  | listedDistrict | listedBuiltUpArea | committeeArea | otherDistrict

def dischargeProhibited (area : FireworksArea)
    (municipalApproval designatedByCommittee districtRuleApplies : Bool) : Bool :=
  match area with
  | .listedDistrict | .listedBuiltUpArea => true
  | .committeeArea => municipalApproval && designatedByCommittee
  | .otherDistrict => districtRuleApplies

theorem committeeAreaRequiresMunicipalApproval (designated districtRule : Bool) :
    dischargeProhibited .committeeArea false designated districtRule = false := rfl

example : dischargeProhibited .listedBuiltUpArea false false false = true := rfl
example : dischargeProhibited .committeeArea true false false = false := rfl
example : dischargeProhibited .otherDistrict false false true = true := rfl

/- 原文
第七条　本市行政区域内禁止生产烟花爆竹，未经许可不得经营、运输烟花爆竹。
禁止燃放烟花爆竹区域内不得经营、储存烟花爆竹。
-/

/- 市内禁止或须经许可的活动。按活动类别、许可状态及是否属禁止燃放区域区分行政限制。 -/
inductive FireworksActivity where
  | production | trading | transport | storage

def activityProhibited (activity : FireworksActivity)
    (licensed inDischargeProhibitionArea : Bool) : Bool :=
  match activity with
  | .production => true
  | .trading => !licensed || inDischargeProhibitionArea
  | .transport => !licensed
  | .storage => inDischargeProhibitionArea

theorem licensedTradingProhibitedInRestrictedArea :
    activityProhibited .trading true true = true := rfl

example : activityProhibited .transport false false = true := rfl
example : activityProhibited .trading true false = false := rfl
example : activityProhibited .storage true true = true := rfl

/- 原文
第九条　违反本规定，非法经营、储存烟花爆竹或者超出许可范围经营烟花爆竹的，由安全生产监督管理部门、工商行政管理部门依法处理。
-/

/- 列明违法事项的主管部门处理。编码违法经营、违法储存、超许可范围经营三类事项及原文列明的处理部门。 -/
inductive FireworksViolation where
  | illegalTrading | illegalStorage | outOfScopeTrading | other

inductive FireworksHandlingDepartment where
  | workSafetySupervision | industryAndCommerceAdministration | other

def article9HandlingApplies (violation : FireworksViolation)
    (department : FireworksHandlingDepartment) : Bool :=
  match violation, department with
  | .other, _ | _, .other => false
  | _, _ => true

theorem outOfScopeTradingTriggersHandling :
    article9HandlingApplies .outOfScopeTrading .workSafetySupervision = true ∧
    article9HandlingApplies .outOfScopeTrading .industryAndCommerceAdministration = true :=
  ⟨rfl, rfl⟩

example : article9HandlingApplies .illegalStorage .industryAndCommerceAdministration = true := rfl
example : article9HandlingApplies .other .workSafetySupervision = false := rfl
example : article9HandlingApplies .illegalTrading .other = false := rfl

/- 原文
第十二条　对违反本规定燃放烟花爆竹的行为，任何单位和个人有权制止、举报。对制止或者举报有功的给予奖励；对打击报复制止、举报人的，依法处罚。
-/

/- 制止、举报及相应的奖励和责任。单位和个人可制止、举报违规燃放，有功者获奖励，打击报复者依法受处罚。 -/
inductive FireworksReporter where
  | organization | individual

inductive FireworksResponse where
  | stop | report

def canIntervene (violation : Bool) (_reporter : FireworksReporter)
    (_response : FireworksResponse) : Bool :=
  if violation then true else false

def rewardApplies (violation meritorious : Bool) (reporter : FireworksReporter)
    (response : FireworksResponse) : Bool :=
  canIntervene violation reporter response && meritorious

def retaliationPunishable (violation retaliation : Bool) (reporter : FireworksReporter)
    (response : FireworksResponse) : Bool :=
  canIntervene violation reporter response && retaliation

theorem meritoriousIndividualReportQualifiesForReward :
    canIntervene true .individual .report = true ∧
    rewardApplies true true .individual .report = true := ⟨rfl, rfl⟩

example : rewardApplies true false .organization .stop = false := rfl
example : retaliationPunishable true true .organization .stop = true := rfl
example : retaliationPunishable true false .individual .report = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市燃放烟花爆竹安全管理规定»
