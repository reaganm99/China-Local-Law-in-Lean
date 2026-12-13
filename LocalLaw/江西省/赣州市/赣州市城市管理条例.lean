import Std

/- 《赣州市城市管理条例》
赣州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市城市管理条例»

/- 原文
第十九条　任何单位和个人不得有下列影响城市道路、桥梁安全或者通行的行为：
损坏或者擅自占用、挖掘城市道路、桥梁；
损坏或者擅自拆除、移动城市道路、桥梁附属设施；
在城市道路范围内擅自设置道闸、路桩、地锁、隔离墩等；
在桥梁施工控制范围内擅自实施河道疏浚、建筑打桩、地下管道铺设等危及城市桥梁安全的行为；
其他影响城市道路、桥梁安全或者通行的行为。
-/

/- 道路和桥梁保护。损坏、擅占、擅拆移、擅设障碍、控制范围内擅自进行危及桥梁安全的施工及其他妨碍行为均禁止。 -/
def article19BridgeWorkProhibited (insideControlZone authorized dangerous : Bool) : Bool :=
  insideControlZone && !authorized && dangerous

def article19Prohibited (damage unauthorizedOccupationOrDig unauthorizedFixtureChange unauthorizedObstacle dangerousBridgeWork otherInterference : Bool) : Bool :=
  damage || unauthorizedOccupationOrDig || unauthorizedFixtureChange ||
  unauthorizedObstacle || dangerousBridgeWork || otherInterference

theorem article19_bridge_rule_requires_danger (inside authorized : Bool) :
    article19BridgeWorkProhibited inside authorized false = false := by
  cases inside <;> cases authorized <;> rfl

example : article19BridgeWorkProhibited true false true = true := rfl
example : article19BridgeWorkProhibited true true true = false := rfl
example : article19Prohibited true false false false false false = true := rfl
example : article19Prohibited false false false false false false = false := rfl

/- 原文
第三十九条　在允许燃放的区域和时段燃放烟花爆竹，应当遵守有关法律、法规的规定，保障周边人员、建筑、物品的安全并及时清理燃放废弃物。
限制或者禁止燃放烟花爆竹的区域、时段和种类由县级以上人民政府根据当地实际确定，并向社会公布。
-/

/- 烟花爆竹管理的行政公布义务。县级以上政府依实际情况确定并公布限制。允许区域和时段内燃放须守法、保障安全并及时清理废弃物。 -/
def article39RestrictionCompliance (countyOrHigher considersLocalConditions announced : Bool) : Bool :=
  countyOrHigher && considersLocalConditions && announced

theorem article39_determination_needs_publication (qualified considered : Bool) :
    article39RestrictionCompliance qualified considered false = false := by
  cases qualified <;> cases considered <;> rfl

example : article39RestrictionCompliance true true true = true := rfl
example : article39RestrictionCompliance false true true = false := rfl

def article39PermittedAreaConductComplies (lawsObserved surroundingsSafe wasteClearedPromptly : Bool) : Bool :=
  lawsObserved && surroundingsSafe && wasteClearedPromptly

/- 原文
第四十八条　县级以上人民政府城市管理主管部门依法集中行使下列行政处罚权：
（一）住房城乡建设领域法律、法规、规章规定的全部行政处罚权；
（二）生态环境管理方面社会生活噪声污染、建筑施工噪声污染、建筑施工扬尘污染、餐饮服务业油烟污染、露天烧烤污染、城市焚烧沥青塑料垃圾等烟尘和恶臭污染、露天焚烧秸秆落叶等烟尘污染、燃放烟花爆竹污染等的行政处罚权；
（三）市场监督管理方面户外公共场所无照经营、违规设置户外广告、户外公共场所食品销售和餐饮摊点无证经营，以及违法回收贩卖药品的行政处罚权；
（四）交通管理方面侵占城市道路、违法停放车辆等的行政处罚权；
（五）水务管理方面向城市河道倾倒废弃物和垃圾，以及违规取土、城市河道违法建筑物拆除等的行政处罚权；
（六）其他依法确定由城市管理主管部门或者经省级人民政府批准集中行使的行政处罚权。
城市管理主管部门可以依法实施与前款规定的行政处罚权有关的行政强制措施。
由城市管理主管部门集中行使的行政处罚权，原执法单位不得再行使，但是应当按照职责分工依法履行相应的监管职责，并对城市管理主管部门的执法活动予以配合。
-/

/- 集中行政处罚权及相关强制措施。按法定或批准类别集中行使处罚权。原单位仍依法履行监管及配合义务，城管可依法实施相关强制措施。 -/
def article48OriginalPenaltyPower (originallyAuthorized centralized : Bool) : Bool :=
  originallyAuthorized && !centralized

def article48MayApplyMeasure (centralized related lawAuthorizes : Bool) : Bool :=
  centralized && related && lawAuthorizes

theorem article48_transfer_ends_original_penalty_power (authorized : Bool) :
    article48OriginalPenaltyPower authorized true = false := by
  cases authorized <;> rfl

example : article48OriginalPenaltyPower true false = true := rfl
example : article48OriginalPenaltyPower true true = false := rfl
example : article48MayApplyMeasure true true true = true := rfl
example : article48MayApplyMeasure true false true = false := rfl

inductive Article48PenaltyMatter where
  | housingAndConstruction | listedEnvironmental | listedMarketOversight
  | listedTraffic | listedWaterManagement | otherwiseLawfullyDesignated
  | approvedByProvincialGovernment | outsideScope

def article48CentralizedMatter : Article48PenaltyMatter → Bool
  | .outsideScope => false
  | _ => true

def article48OriginalUnitComplies (centralized fulfillsAssignedOversight cooperates : Bool) : Bool :=
  !centralized || (fulfillsAssignedOversight && cooperates)

/- 原文
第四十九条　城市管理执法由管理事项或者违法行为发生地的城市管理主管部门管辖。跨区域或者重大、复杂的违法案件，由市城市管理主管部门查处。
对管辖权发生争议的，报请共同的上一级城市管理主管部门指定管辖。
-/

/- 城市管理执法管辖。一般由发生地主管部门管辖，跨区域或重大复杂案件由市级查处，争议报共同上一级指定。 -/
inductive Article49Jurisdiction where
  | locality | city | designationByCommonSuperior

def article49Jurisdiction (crossRegion majorComplex dispute : Bool) : Article49Jurisdiction :=
  if dispute then .designationByCommonSuperior
  else if crossRegion || majorComplex then .city
  else .locality

theorem article49_dispute_goes_to_common_superior (crossRegion majorComplex : Bool) :
    article49Jurisdiction crossRegion majorComplex true = .designationByCommonSuperior := rfl

example : article49Jurisdiction false true false = .city := rfl
example : article49Jurisdiction false false false = .locality := rfl

end LocalLaw.«江西省».«赣州市».«赣州市城市管理条例»
