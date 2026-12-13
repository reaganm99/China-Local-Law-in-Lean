import Std

/- 《常州市轨道交通条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
-/

namespace LocalLaw.«江苏省».«常州市».«常州市轨道交通条例»

/- 原文
第十二条　建（构）筑物需要与轨道交通站点连通的，其所有权人应当征得轨道交通经营单位同意，依法办理相关手续，并承担相关费用。
-/

/- 与轨道交通站点连通。建（构）筑物需要连通时，所有权人须取得轨道交通经营单位同意、依法办理手续并承担费用。 -/
def art12Connection (connectionNeeded operatorConsent filedProcedures paysCosts : Bool) : Bool :=
  !connectionNeeded || (operatorConsent && filedProcedures && paysCosts)

theorem art12_connection_iff (consent procedures costs : Bool) :
    art12Connection true consent procedures costs = true ↔
      consent = true ∧ procedures = true ∧ costs = true := by
  simp [art12Connection, Bool.and_eq_true, and_assoc]

example : art12Connection true true true true = true := rfl
example : art12Connection true true true false = false := rfl

/- 原文
第三十五条　学龄前儿童以及不能辨认或者不能控制自己行为的人，应当在看护人的陪护下进站、乘车。
-/

/- 进站乘车陪护。学龄前儿童以及不能辨认或不能控制自己行为的人须由看护人陪护进站、乘车。 -/
def art35EscortCompliant (preschool canRecognize canControl escorted : Bool) : Bool :=
  escorted || (!preschool && canRecognize && canControl)

theorem art35_unaccompanied_iff (preschool recognize control : Bool) :
    art35EscortCompliant preschool recognize control false = true ↔
      preschool = false ∧ recognize = true ∧ control = true := by
  simp [art35EscortCompliant, Bool.and_eq_true, and_assoc]

example : art35EscortCompliant false true true false = true := rfl
example : art35EscortCompliant false true false false = false := rfl
example : art35EscortCompliant true true true true = true := rfl

end LocalLaw.«江苏省».«常州市».«常州市轨道交通条例»


/- 《常州市轨道交通条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
-/

namespace LocalLaw.«江苏省».«常州市».«常州市轨道交通条例».Extra22

/- 原文
第二十二条　除必需的交通、市政公用、园林绿化、水利、人防等公共工程和对现有建（构）筑物进行改建、扩建或者拆除的建设工程外，特别保护区内不得进行与轨道交通工程无关的建设活动。
-/

/- 全文。特别保护区内，非轨道工程相关建设受禁，必要公共工程及现有建构筑物改扩建或拆除除外。 -/
def constructionProhibited22 (specialZone construction relatedToRail requiredPublicProject altersExistingStructure : Bool) : Bool := specialZone && construction && !relatedToRail && !requiredPublicProject && !altersExistingStructure
theorem constructionProhibited22Positive : constructionProhibited22 true true false false false = true := rfl
example : constructionProhibited22 true true false false false = true := rfl
example : constructionProhibited22 true true false true false = false := rfl

/- 原文
第五十八条　本条例所称轨道交通设施设备，包括轨道、路基、桥梁、隧道、高架、车站、出入口、通道、通风亭、冷却塔、变电站、集中冷站、控制中心、车辆基地、护栏护网等土建工程，车辆、供电、机电、通风空调、通信、信号、给排水、消防、防灾报警、环境设备监控、自动售检票、电梯、站台门、标志、管线、电缆、乘客信息等系统设备，以及为保障轨道交通运营和为乘客提供便利服务而设置的其他相关设施。
-/

/- 全文。轨道交通设施设备包括土建、系统设备及为运营保障和乘客服务设置的其他相关设施。 -/
def qualifiesRailFacility58 (railCivilWorks railSystemEquipment otherRelated operationsSupport passengerService : Bool) : Bool := railCivilWorks || railSystemEquipment || (otherRelated && operationsSupport && passengerService)
theorem qualifiesRailFacility58Positive : qualifiesRailFacility58 false true false false false = true := rfl
example : qualifiesRailFacility58 false true false false false = true := rfl
example : qualifiesRailFacility58 false false true false true = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市轨道交通条例».Extra22
