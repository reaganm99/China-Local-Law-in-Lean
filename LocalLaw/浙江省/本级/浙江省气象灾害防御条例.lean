import Std

/- 《浙江省气象灾害防御条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
-/

namespace LocalLaw.«浙江省».«本级».«浙江省气象灾害防御条例»

/- 原文
第十条　编制国土空间规划以及基础设施建设等规划，应当结合当地气象灾害的特点和危害，统筹考虑河湖水系、道路系统、城乡绿化建设和其他公共空间实际情况，科学规划防洪排涝体系和通风廊道系统，避免和减轻气象灾害造成的危害。
编制机关在组织编制前款规定的规划时，应当就气候可行性、气象灾害参数、空间布局等内容，书面征求气象主管机构意见。
-/

/- 第二款书面征求意见。编制机关组织编制第一款规定的规划时，应当书面征求气象主管机构对气候可行性、气象灾害参数、空间布局等内容的意见。 -/
def meetsListedConsultationConditions
    (written meteorologicalAuthority climateFeasibility disasterParameters spatialLayout : Bool) :
    Bool :=
  written && meteorologicalAuthority && climateFeasibility && disasterParameters && spatialLayout

theorem oralConsultationDoesNotSuffice
    (meteorologicalAuthority climateFeasibility disasterParameters spatialLayout : Bool) :
    meetsListedConsultationConditions false meteorologicalAuthority climateFeasibility
      disasterParameters spatialLayout = false := by
  rfl

example : meetsListedConsultationConditions true true true true true = true := by decide
example : meetsListedConsultationConditions false true true true true = false := by decide
example : meetsListedConsultationConditions true true true true false = false := by decide

/- 原文
第二十二条　广播、电视、报纸、网络等媒体和通信运营企业应当与当地气象主管机构所属的气象台站建立气象灾害预警信息获取机制，准确、及时、无偿向社会播发或者刊登适时灾害性天气警报和气象灾害预警信号。
对台风、暴雨、暴雪、道路结冰等橙色、红色预警信号和雷电、大风、冰雹等强对流天气的预警信号，广播、电视、网络等媒体和通信运营企业应当采用滚动字幕、加开视频窗口以及插播、短信提示、信息推送等方式实时播发。
-/

/- 第一款信息获取及向社会传播。媒体和通信运营企业应建立与当地气象主管机构所属气象台站的信息获取机制，准确、及时、无偿向社会播发或者刊登规定的警报和预警信号。 -/
def meetsWarningPublicationConditions
    (acquisitionMechanism accurate timely freeOfCharge : Bool) : Bool :=
  acquisitionMechanism && accurate && timely && freeOfCharge

theorem paidPublicationFails (acquisitionMechanism accurate timely : Bool) :
    meetsWarningPublicationConditions acquisitionMechanism accurate timely false = false := by
  cases acquisitionMechanism <;> cases accurate <;> cases timely <;> decide

example : meetsWarningPublicationConditions true true true true = true := by decide
example : meetsWarningPublicationConditions false true true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省气象灾害防御条例»
