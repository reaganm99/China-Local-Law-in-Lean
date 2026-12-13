import Std

/- 《北京市实施《中华人民共和国防震减灾法》规定》
国家库镜像公布日 2013-07-26，施行日 2014-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防震减灾法》规定»

/- 原文 · 第二十八条
第二十八条　违反本规定第七条第二款规定，建设单位未建设强震动监测设施的，地震工作主管部门应当责令限期改正；逾期不改正的，处2万元以上20万元以下罚款。
-/

/-- 1 号「2万元以上20万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount28 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset28 (fen : Nat) :
    (amount28 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount28, decide_eq_true_eq] <;> omega

example : (amount28 1 1999999, amount28 1 2000000, amount28 1 20000000, amount28 1 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防震减灾法》规定»


/- 《北京市实施《中华人民共和国防震减灾法》规定》
北京市人民代表大会常务委员会 · 索引公布日 2013-07-26，施行日 2014-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防震减灾法》规定».Extra1

/- 原文
第一条　为了防御和减轻地震灾害，保护人民生命财产安全，根据《中华人民共和国防震减灾法》及相关法律法规，结合本市实际情况，制定本规定。
-/

/- 立法目的。防御或减轻地震灾害并保护人民生命财产安全 -/
def earthquakeMeasurePurposes (preventsDisaster mitigatesDisaster protectsLifeAndProperty : Bool) : Bool :=
  (preventsDisaster || mitigatesDisaster) && protectsLifeAndProperty

theorem earthquakeMeasurePurposesBoundary :
    earthquakeMeasurePurposes true true true = true ∧ earthquakeMeasurePurposes true true false = false := by decide

example : earthquakeMeasurePurposes true true true = true := by decide
example : earthquakeMeasurePurposes true true false = false := by decide

/- 原文
第六条　地震监测台网实行统一规划，分级、分类管理。
市和区县地震监测台网建设、运行和维护的经费，列入财政预算。
-/

/- 监测台网经费。市区县建设、运行和维护经费列入财政预算 -/
def monitoringNetworkAppropriation (municipalDistrictOrCountyNetwork construction operation maintenance : Bool) : Bool :=
  municipalDistrictOrCountyNetwork && (construction || operation || maintenance)

theorem monitoringNetworkAppropriationBoundary :
    monitoringNetworkAppropriation true true true true = true ∧ monitoringNetworkAppropriation false true true true = false := by decide

example : monitoringNetworkAppropriation true true true true = true := by decide
example : monitoringNetworkAppropriation false true true true = false := by decide

/- 原文
第十一条　下列建设工程，建设单位应当按照国家和本市规定进行地震安全性评价，并按照经审定的地震安全性评价报告确定的抗震设防要求进行抗震设防：
（一）对社会有重大价值或者重大影响的大型交通、电站、通信枢纽、广播电视设施、学校、医院、供水、供电、供气、供热设施等建设工程；
（二）受地震破坏后可能引发严重次生灾害的水库大坝、堤防，贮油、贮气设施，输油、输气设施，贮存易燃易爆、剧毒和强腐蚀性物质的设施，核供热、核能研究、核能利用放射性物质贮存设施等建设工程。
需要进行地震安全性评价的建设工程的具体范围由市地震工作主管部门会同市规划、发展改革、住房城乡建设等部门确定。
建设单位应当在竣工验收后将建设工程抗震设防情况向建设工程所在地的区县地震工作主管部门备案。
-/

/- 竣工验收后备案。相关建设单位在竣工验收后向工程所在区县地震主管部门备案 -/
def completedProjectFiling (coveredProject completionAccepted filedWithLocationAuthority : Bool) : Bool :=
  coveredProject && completionAccepted && filedWithLocationAuthority

theorem completedProjectFilingBoundary :
    completedProjectFiling true true true = true ∧ completedProjectFiling true true false = false := by decide

example : completedProjectFiling true true true = true := by decide
example : completedProjectFiling true true false = false := by decide

/- 原文
第十五条　按照国家和本市规定，经抗震鉴定、安全鉴定为危险房屋，需要停止使用的，房屋建筑所有权人及使用人应当根据鉴定报告的处理建议停止使用并搬出危险部位。
使用人拒不按照规定搬出的，住房城乡建设主管部门应当书面责令使用人搬出，情况紧急危及公共安全的，为预防突发事件的发生，区、县人民政府可以依法责成有关部门组织搬出，并妥善安置。
-/

/- 拒不搬出的书面命令。经鉴定为需停用的危险房屋，使用人拒不搬出时由住房城乡建设主管部门书面责令搬出 -/
def writtenVacateOrderDue (certifiedDangerous useMustStop occupantRefusesToVacate : Bool) : Bool :=
  certifiedDangerous && useMustStop && occupantRefusesToVacate

theorem writtenVacateOrderDueBoundary :
    writtenVacateOrderDue true true true = true ∧ writtenVacateOrderDue true true false = false := by decide

example : writtenVacateOrderDue true true true = true := by decide
example : writtenVacateOrderDue true true false = false := by decide

/- 原文
第二十一条　本市建立健全与国家有关部门，驻京中国人民解放军、中国人民武装警察部队，周边省、自治区、直辖市的地震应急联动机制，加强统一指挥，统筹应急资源，保障地震应急信息沟通，资源共享。
-/

/- 联动机制职责。统一指挥并统筹应急资源，保障信息沟通和资源共享 -/
def earthquakeCoordination (unifiedDirection coordinatedResources informationCommunication resourceSharing : Bool) : Bool :=
  unifiedDirection && coordinatedResources && informationCommunication && resourceSharing

theorem earthquakeCoordinationBoundary :
    earthquakeCoordination true true true true = true ∧ earthquakeCoordination true true true false = false := by decide

example : earthquakeCoordination true true true true = true := by decide
example : earthquakeCoordination true true true false = false := by decide

/- 原文
第二十七条　行政机关工作人员在防震减灾工作中不依法履行职责，依照《中华人民共和国防震减灾法》和《行政机关公务员处分条例》的规定给予行政处分。
-/

/- 工作人员行政处分。行政机关工作人员在防震减灾工作中不依法履责，应按引述规定处分 -/
def earthquakeOfficialDiscipline (administrativeOfficer earthquakeWork breachOfLegalDuty : Bool) : Bool :=
  administrativeOfficer && earthquakeWork && breachOfLegalDuty

theorem earthquakeOfficialDisciplineBoundary :
    earthquakeOfficialDiscipline true true true = true ∧ earthquakeOfficialDiscipline true true false = false := by decide

example : earthquakeOfficialDiscipline true true true = true := by decide
example : earthquakeOfficialDiscipline true true false = false := by decide

/- 原文
第二十九条　本规定所称建设工程或者房屋建筑的所有权人，包括产权人和依法承担产权人责任的管理人。
-/

/- 所有权人术语范围。包括产权人以及依法承担产权人责任的管理人 -/
def ownerLegallyDefined (titleHolder manager legallyBearsOwnerDuty : Bool) : Bool :=
  titleHolder || (manager && legallyBearsOwnerDuty)

theorem ownerLegallyDefinedBoundary :
    ownerLegallyDefined true true true = true ∧ ownerLegallyDefined false true false = false := by decide

example : ownerLegallyDefined true true true = true := by decide
example : ownerLegallyDefined false true false = false := by decide

/- 原文
第三十条　本规定自2014年1月1日起施行。2001年10月16日北京市第十一届人民代表大会常务委员会第三十次会议通过的《北京市实施〈中华人民共和国防震减灾法〉办法》同时废止。
-/

/- 施行日。以2014年1月1日为界。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveEarthquakeRule (date : Nat) : Bool :=
  decide (20140101 ≤ date)

theorem effectiveEarthquakeRuleBoundary :
    effectiveEarthquakeRule 20140101 = true ∧ effectiveEarthquakeRule 20131231 = false := by decide

example : effectiveEarthquakeRule 20140101 = true := by decide
example : effectiveEarthquakeRule 20131231 = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防震减灾法》规定».Extra1
