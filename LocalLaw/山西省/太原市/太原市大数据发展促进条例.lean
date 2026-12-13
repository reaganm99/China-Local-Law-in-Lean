import Std

/- 《太原市大数据发展促进条例》
太原市人民代表大会常务委员会 · 索引公布日 2023-12-08，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
-/

namespace LocalLaw.«山西省».«太原市».«太原市大数据发展促进条例»

/- 原文
第十二条　市人民政府统筹规划培育数据要素市场，建立市场运营体系，推进数据要素市场化配置改革，促进数据要素依法有序流动。
市大数据发展应用主管部门应当支持、引导自然人、法人和非法人组织参与数据要素市场建设。
-/

/- 市级政府及市大数据主管部门的数据要素市场职责。市政府负责市场培育及改革等事项，市大数据发展应用主管部门支持和引导法定类别参与市场建设。 -/
inductive MarketParticipant where
  | naturalPerson
  | legalPerson
  | unincorporatedOrganization

def marketParticipantDuty (supported guided : MarketParticipant → Bool)
    (participant : MarketParticipant) : Bool :=
  supported participant && guided participant

theorem marketParticipationNeedsGuidanceAlongsideSupport
    (supported guided : MarketParticipant → Bool) (participant : MarketParticipant)
    (hasSupport : supported participant = true) :
    marketParticipantDuty supported guided participant = guided participant := by
  simp [marketParticipantDuty, hasSupport]

example : marketParticipantDuty (fun _ => true) (fun _ => true) .legalPerson = true := by decide
example : marketParticipantDuty (fun _ => true) (fun _ => false) .naturalPerson = false := by decide
example : marketParticipantDuty (fun _ => false) (fun _ => true)
    .unincorporatedOrganization = false := by decide

/- 原文
第二十八条　自然人、法人或者非法人组织利用依法获取的数据加工形成的数据产品和服务受法律保护。
开展数据处理活动，应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任，不得危害国家安全、公共利益，不得损害个人、组织的合法权益。
-/

/- 依法获取的数据加工形成的产品和服务。以第一款所列的主体范围、数据取得和加工形成条件表示本款的保护适用范围。 -/
def protectedDataOutput
    (listedParticipant lawfulAcquisition formedByProcessing : Bool) : Bool :=
  listedParticipant && lawfulAcquisition && formedByProcessing

theorem formedDataOutputNeedsLawfulAcquisition (lawfulAcquisition : Bool) :
    protectedDataOutput true lawfulAcquisition true = lawfulAcquisition := by
  cases lawfulAcquisition <;> decide

example : protectedDataOutput true true true = true := by decide
example : protectedDataOutput true false true = false := by decide
example : protectedDataOutput true true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市大数据发展促进条例»
