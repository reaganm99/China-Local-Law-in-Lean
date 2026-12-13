import Std

/- 《海口市城市环境卫生管理办法》
海口市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2018-12-10
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f
-/

namespace LocalLaw.«海南省».«海口市».«海口市城市环境卫生管理办法»

/- 原文
第一条　为加强本市城市环境卫生管理，维护城市的整洁，保障人体健康，根据国家有关法律、法规的规定，结合本市实际，制定本办法。\
-/

/- 所列行政规则。制定考虑本市实际和国家法律法规，目的包括加强管理、维护整洁和保障健康 -/
def sanitationPurposeAndBasis (nationalBasis localCircumstances management cleanliness health : Bool) : Bool := nationalBasis && localCircumstances && management && cleanliness && health

theorem sanitationPurposeAndBasisDecision (nationalBasis localCircumstances management cleanliness health : Bool) :
    sanitationPurposeAndBasis nationalBasis localCircumstances management cleanliness health = (nationalBasis && localCircumstances && management && cleanliness && health) := rfl

example : sanitationPurposeAndBasis true true true true true = true := by decide
example : sanitationPurposeAndBasis true false true true true = false := by decide

/- 原文
第二条　本办法适用于本市城市建成区范围内所有单位、居民和过往人员。\
-/

/- 所列行政规则。适用对象为城市建成区内的单位、居民及过往人员 -/
def coveredBySanitationMeasures (inBuiltUpArea unit resident passerby : Bool) : Bool := inBuiltUpArea && (unit || resident || passerby)

theorem coveredBySanitationMeasuresDecision (inBuiltUpArea unit resident passerby : Bool) :
    coveredBySanitationMeasures inBuiltUpArea unit resident passerby = (inBuiltUpArea && (unit || resident || passerby)) := rfl

example : coveredBySanitationMeasures true false false true = true := by decide
example : coveredBySanitationMeasures false true true true = false := by decide

/- 原文
第三条　城市环境卫生管理工作，实行统一领导、分级负责和社会监督相结合的原则。\
-/

/- 所列行政规则。管理兼采统一领导、分级负责、社会监督 -/
def sanitationPrinciples (unified leadershipByLevel publicOversight : Bool) : Bool := unified && leadershipByLevel && publicOversight

theorem sanitationPrinciplesDecision (unified leadershipByLevel publicOversight : Bool) :
    sanitationPrinciples unified leadershipByLevel publicOversight = (unified && leadershipByLevel && publicOversight) := rfl

example : sanitationPrinciples true true true = true := by decide
example : sanitationPrinciples true true false = false := by decide

/- 原文
第五条　市环境卫生行政管理部门是本市环境卫生工作的主管部门。\
区人民政府的环境卫生行政管理部门负责本行政区域的环境卫生工作。\
各单位必须服从所在区环境卫生行政管理部门对环境卫生的管理，搞好本单位的环境卫生工作。\
市、区人民政府规划、公安、工商、园林、城建、房管、城管、卫生、环保等行政管理部门，根据各自的职责协助管理城市环境卫生。\
-/

/- 所列行政规则。单位须服从所在区管理并搞好本单位环卫 -/
def unitSanitationDuty (followsDistrictManagement maintainsOwnSanitation : Bool) : Bool := followsDistrictManagement && maintainsOwnSanitation

theorem unitSanitationDutyDecision (followsDistrictManagement maintainsOwnSanitation : Bool) :
    unitSanitationDuty followsDistrictManagement maintainsOwnSanitation = (followsDistrictManagement && maintainsOwnSanitation) := rfl

example : unitSanitationDuty true true = true := by decide
example : unitSanitationDuty true false = false := by decide

/- 原文
第六条　任何单位和个人应当维护环境卫生，尊重环境卫生工作人员的劳动，不得阻碍环境卫生工作人员履行公务。\
-/

/- 所列行政规则。维护环境卫生、尊重环卫劳动且不得阻碍环卫公务 -/
def publicSanitationDuty (maintainsSanitation respectsLabor obstructsDuty : Bool) : Bool := maintainsSanitation && respectsLabor && !obstructsDuty

theorem publicSanitationDutyDecision (maintainsSanitation respectsLabor obstructsDuty : Bool) :
    publicSanitationDuty maintainsSanitation respectsLabor obstructsDuty = (maintainsSanitation && respectsLabor && !obstructsDuty) := rfl

example : publicSanitationDuty true true false = true := by decide
example : publicSanitationDuty true true true = false := by decide

/- 原文
第八条　市、区人民政府城市环境卫生专业队伍负责主要街道、广场、桥梁以及公共厕所、公共垃圾容器等的清扫保洁工作。\
居民区、街巷、开发区由街道办事处、居民委员会以及开发区物业管理部门组织专人分片负责清扫保洁。\
机场、车站、码头、公园、文化娱乐活动中心等公共场所，由各自管理部门负责清扫保洁。\
集贸市场由其管理单位负责清扫保洁。
各种摊点，由从业者负责清扫保洁。\
机关、团体、部队、企事业单位、个体经营户和住户应执行门前卫生、绿化、秩序责任制，搞好责任区内的清洁卫生，积极参加消灭蚊蝇孳生地等环境卫生活动。并对门前乱吐、乱丢、乱贴、乱摆卖等行为进行批评监督。\
在城市建成区水域行驶或者停泊的各类船舶应当依照港口卫生管理有关规定处理船上的垃圾、粪便。城市建成区的海域（包括滩涂）、江河、湖泊、排洪沟等水体的保洁，由市环境卫生行政管理部门负责。\
-/

/- 所列行政规则。环卫专业队伍负责主要街道、广场、桥梁、公共厕所及公共垃圾容器的清扫保洁 -/
def professionalCrewCleaning (mainStreet square bridge publicToilet publicWasteContainer : Bool) : Bool := mainStreet || square || bridge || publicToilet || publicWasteContainer

theorem professionalCrewCleaningDecision (mainStreet square bridge publicToilet publicWasteContainer : Bool) :
    professionalCrewCleaning mainStreet square bridge publicToilet publicWasteContainer = (mainStreet || square || bridge || publicToilet || publicWasteContainer) := rfl

example : professionalCrewCleaning false false true false false = true := by decide
example : professionalCrewCleaning false false false false false = false := by decide

/- 原文
第十一条　市、区环境卫生行政管理部门应当及时清运城市生活垃圾和公共厕所的粪便。街道、人行道、小巷和公共厕所应当在每日七时前普遍清扫一次，专人巡回保洁。对公共厕所定时冲洗，经常保持清洁。
违反前款规定，责令限期改正；逾期不改正的，对负责清扫保洁的单位或者责任人处二百元以上五百元以下的罚款。\
-/

/- 定量条件。经责令限期改正且逾期未改正，处二百至五百元罚款，指示值一表示该前提成立 -/
def sanitationCorrectionFine (overdueUncorrected amount : Nat) : Prop := overdueUncorrected = 1 ∧ 200 ≤ amount ∧ amount ≤ 500

theorem sanitationCorrectionFineConditions (overdueUncorrected amount : Nat) :
    sanitationCorrectionFine overdueUncorrected amount ↔ overdueUncorrected = 1 ∧ 200 ≤ amount ∧ amount ≤ 500 := Iff.rfl

example : sanitationCorrectionFine 1 500 := by unfold sanitationCorrectionFine; decide
example : ¬ sanitationCorrectionFine 0 500 := by unfold sanitationCorrectionFine; decide

/- 原文
第十二条　进入城市建成区的各种陆路交通工具，应当保持整洁，装载物不得沿途洒漏，污染街道。\
违反前款规定的，依照《[中华人民共和国固体废物污染环境防治法](javascript:SLC(56444,0))》的有关规定予以处罚。\
-/

/- 所列行政规则。在建成区内，陆路交通工具须保持整洁，装载物不得沿途洒漏污染街道 -/
def roadVehicleSanitation (inBuiltUpArea clean spilledPollutingLoad : Bool) : Bool := !inBuiltUpArea || (clean && !spilledPollutingLoad)

theorem roadVehicleSanitationDecision (inBuiltUpArea clean spilledPollutingLoad : Bool) :
    roadVehicleSanitation inBuiltUpArea clean spilledPollutingLoad = (!inBuiltUpArea || (clean && !spilledPollutingLoad)) := rfl

example : roadVehicleSanitation true true false = true := by decide
example : roadVehicleSanitation true true true = false := by decide

/- 原文
第十四条　清疏沟渠和下水道的污泥必须当日清运。\
违反前款规定，责令清运，并处二百元以上一千元以下的罚款。\
-/

/- 定量条件。沟渠和下水道清疏污泥当天未清运时责令清运并罚二百至一千元 -/
def delayedSludgeFine (daysAfterDredging amount : Nat) : Prop := 0 < daysAfterDredging ∧ 200 ≤ amount ∧ amount ≤ 1000

theorem delayedSludgeFineConditions (daysAfterDredging amount : Nat) :
    delayedSludgeFine daysAfterDredging amount ↔ 0 < daysAfterDredging ∧ 200 ≤ amount ∧ amount ≤ 1000 := Iff.rfl

example : delayedSludgeFine 1 200 := by unfold delayedSludgeFine; decide
example : ¬ delayedSludgeFine 0 200 := by unfold delayedSludgeFine; decide

/- 原文
第十五条　农贸市场、工业品市场和夜市必须建立卫生制度，设专人清扫场地，营业产生的垃圾须当日清运，不准堆积或者倒入居民生活垃圾桶内。\
违反前款规定，责令责任单位或者直接负责人清扫干净，并处一百元以上五百元以下罚款。\
-/

/- 所列行政规则。市场应有卫生制度、专人清扫、当日清运营业垃圾，并不得堆积或倒入居民生活垃圾桶 -/
def marketSanitation (policy designatedCleaner sameDay hauledIntoResidentialBin piledUp : Bool) : Bool := policy && designatedCleaner && sameDay && !hauledIntoResidentialBin && !piledUp

theorem marketSanitationDecision (policy designatedCleaner sameDay hauledIntoResidentialBin piledUp : Bool) :
    marketSanitation policy designatedCleaner sameDay hauledIntoResidentialBin piledUp = (policy && designatedCleaner && sameDay && !hauledIntoResidentialBin && !piledUp) := rfl

example : marketSanitation true true true false false = true := by decide
example : marketSanitation true true true true false = false := by decide

/- 原文
第十六条　下水道、沙井口、污水沟等设施应当保持完好畅通。禁止任何单位和住户将污水排放到道路上。\
污水沟等设施有损坏或者堵塞的，主管部门或者业权人必须及时修复和疏浚。将污水排放到道路上的，依照《[中华人民共和国固体废物污染环境防治法](javascript:SLC(56444,0))》的有关规定予以处罚。\
-/

/- 所列行政规则。排水设施损坏或堵塞，主管部门或业权人须及时修复、疏浚 -/
def drainageRepairRequired (damaged blocked : Bool) : Bool := damaged || blocked

theorem drainageRepairRequiredDecision (damaged blocked : Bool) :
    drainageRepairRequired damaged blocked = (damaged || blocked) := rfl

example : drainageRepairRequired false true = true := by decide
example : drainageRepairRequired false false = false := by decide

/- 原文
第十八条　城市环境卫生设施工程竣工后，建设单位应当依法组织竣工验收，并在竣工验收后三个月内，依法向市建设和环境卫生行政管理部门报送建设工程项目档案。未经验收或者验收不合格的，不得交付使用。\
-/

/- 所列行政规则。城市环境卫生工程须经验收合格方可交用 -/
def mayDeliverSanitationFacility (accepted passed : Bool) : Bool := accepted && passed

theorem mayDeliverSanitationFacilityDecision (accepted passed : Bool) :
    mayDeliverSanitationFacility accepted passed = (accepted && passed) := rfl

example : mayDeliverSanitationFacility true true = true := by decide
example : mayDeliverSanitationFacility true false = false := by decide

/- 原文
第二十二条　任何单位和个人不得擅自拆除、迁移、毁损、停用公共环境卫生设施或者改变其用途。
违反前款规定的，责令恢复原状或者赔偿损失，处二千元以上二万元以下的罚款。\
-/

/- 所列行政规则。未经授权，禁止拆除、迁移、毁损、停用公共环卫设施或者改变其用途 -/
def unauthorizedFacilityInterference (authorized demolished moved damaged deactivated repurposed : Bool) : Bool := !authorized && (demolished || moved || damaged || deactivated || repurposed)

theorem unauthorizedFacilityInterferenceDecision (authorized demolished moved damaged deactivated repurposed : Bool) :
    unauthorizedFacilityInterference authorized demolished moved damaged deactivated repurposed = (!authorized && (demolished || moved || damaged || deactivated || repurposed)) := rfl

example : unauthorizedFacilityInterference false false false false true false = true := by decide
example : unauthorizedFacilityInterference true false false false true false = false := by decide

/- 原文
第二十三条　产生城市生活垃圾的单位和个人，应当按照城市人民政府确定的生活垃圾处理费收费标准和有关规定缴纳城市生活垃圾处理费。
违反前款规定的，责令限期改正，逾期不改正的，对单位处应交城市生活垃圾处理费三倍以下且不超过三万元的罚款；对个人处应交城市生活垃圾处理费三倍以下且不超过一千元的罚款。\
-/

/- 定量条件。逾期不改正罚款不得超应缴费三倍，并同时受单位三万元、个人一千元的上限约束，单位指示值一，个人零 -/
def overdueSanitationFeeFine (overdueUncorrected unit fee amount : Nat) : Prop := overdueUncorrected = 1 ∧ (unit = 0 ∨ unit = 1) ∧ amount ≤ 3 * fee ∧ amount ≤ (if unit = 1 then 30000 else 1000)

theorem overdueSanitationFeeFineConditions (overdueUncorrected unit fee amount : Nat) :
    overdueSanitationFeeFine overdueUncorrected unit fee amount ↔ overdueUncorrected = 1 ∧ (unit = 0 ∨ unit = 1) ∧ amount ≤ 3 * fee ∧ amount ≤ (if unit = 1 then 30000 else 1000) := Iff.rfl

example : overdueSanitationFeeFine 1 1 20000 30000 := by unfold overdueSanitationFeeFine; decide
example : ¬ overdueSanitationFeeFine 1 0 20000 1001 := by unfold overdueSanitationFeeFine; decide

/- 原文
第二十四条　城市环境卫生行政管理部门设置卫生监察机构和监督电话、监督信箱，接受有关城市环境卫生管理事务的投诉、检举和控告，依法处理违反本办法的行为。\
-/

/- 所列行政规则。行政管理部门设卫生监察机构、监督电话和监督信箱 -/
def sanitationOversightChannels (inspectionBody hotline mailbox : Bool) : Bool := inspectionBody && hotline && mailbox

theorem sanitationOversightChannelsDecision (inspectionBody hotline mailbox : Bool) :
    sanitationOversightChannels inspectionBody hotline mailbox = (inspectionBody && hotline && mailbox) := rfl

example : sanitationOversightChannels true true true = true := by decide
example : sanitationOversightChannels true true false = false := by decide

/- 原文
第二十五条　本办法规定的行政处罚，由市、区环境卫生行政管理部门依法执行；根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。\
-/

/- 所列行政规则。市区环卫行政部门依法执行，处罚权已确定集中时依集中规定处理 -/
def sanitationDepartmentHandlesPenalty (isMunicipalOrDistrict alreadyCentralized : Bool) : Bool := isMunicipalOrDistrict && !alreadyCentralized

theorem sanitationDepartmentHandlesPenaltyDecision (isMunicipalOrDistrict alreadyCentralized : Bool) :
    sanitationDepartmentHandlesPenalty isMunicipalOrDistrict alreadyCentralized = (isMunicipalOrDistrict && !alreadyCentralized) := rfl

example : sanitationDepartmentHandlesPenalty true false = true := by decide
example : sanitationDepartmentHandlesPenalty true true = false := by decide

/- 原文
第二十七条　环境卫生管理人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分；构成犯罪的，由司法机关依法追究刑事责任。\
-/

/- 所列行政规则。环卫管理人员玩忽职守、滥用职权或徇私舞弊，由所在单位或上级主管机关处分 -/
def staffAdministrativeDiscipline (neglect abuse favoritism : Bool) : Bool := neglect || abuse || favoritism

theorem staffAdministrativeDisciplineDecision (neglect abuse favoritism : Bool) :
    staffAdministrativeDiscipline neglect abuse favoritism = (neglect || abuse || favoritism) := rfl

example : staffAdministrativeDiscipline false true false = true := by decide
example : staffAdministrativeDiscipline false false false = false := by decide

/- 原文
第二十八条　本办法的具体应用问题由海口市人民政府负责解释。\
-/

/- 所列行政规则。本办法的具体应用问题由海口市人民政府解释 -/
def mayInterpretApplication (haikouMunicipalGovernment specificApplicationIssue : Bool) : Bool := haikouMunicipalGovernment && specificApplicationIssue

theorem mayInterpretApplicationDecision (haikouMunicipalGovernment specificApplicationIssue : Bool) :
    mayInterpretApplication haikouMunicipalGovernment specificApplicationIssue = (haikouMunicipalGovernment && specificApplicationIssue) := rfl

example : mayInterpretApplication true true = true := by decide
example : mayInterpretApplication false true = false := by decide

/- 原文
第二十九条　本办法自公布之日起施行。
-/

/- 定量条件。本办法从公布日开始施行 -/
def sanitationMeasuresEffective (publicationDay observedDay : Nat) : Prop := publicationDay ≤ observedDay

theorem sanitationMeasuresEffectiveConditions (publicationDay observedDay : Nat) :
    sanitationMeasuresEffective publicationDay observedDay ↔ publicationDay ≤ observedDay := Iff.rfl

example : sanitationMeasuresEffective 10 10 := by unfold sanitationMeasuresEffective; decide
example : ¬ sanitationMeasuresEffective 10 9 := by unfold sanitationMeasuresEffective; decide

end LocalLaw.«海南省».«海口市».«海口市城市环境卫生管理办法»


/- 《海口市城市环境卫生管理办法》
海口市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2018-12-10
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f
-/

namespace LocalLaw.«海南省».«海口市».«海口市城市环境卫生管理办法».Extra19

/- 原文
第十九条　垃圾堆放场或者填埋场、储粪池等，必须远离居民集中的生活区、交通要道、公共娱乐场所、食品厂和水源防护地带，并定期喷洒药物，防止蚊蝇孳生和污染环境。\
-/

/- 垃圾及储粪设施避让范围。堆放、填埋及储粪设施须远离所列生活区、交通要道、娱乐场所、食品厂及水源防护带 -/
def sanitationFacilitySitingRestrictions (coveredWasteFacility denseResidentialArea majorRoad publicEntertainment foodFactory drinkingWaterBuffer : Bool) : Bool :=
  coveredWasteFacility && (denseResidentialArea || majorRoad || publicEntertainment || foodFactory || drinkingWaterBuffer)

theorem sanitationFacilitySitingRestrictionsBoundary :
    sanitationFacilitySitingRestrictions true true true true true true = true ∧ sanitationFacilitySitingRestrictions false true true true true true = false := by decide

example : sanitationFacilitySitingRestrictions true true true true true true = true := by decide
example : sanitationFacilitySitingRestrictions false true true true true true = false := by decide

end LocalLaw.«海南省».«海口市».«海口市城市环境卫生管理办法».Extra19
