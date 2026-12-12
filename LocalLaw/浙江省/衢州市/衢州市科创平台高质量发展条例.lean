import Std

/- 《衢州市科创平台高质量发展条例》
衢州市人民代表大会常务委员会 · 索引公布日 2024-12-18，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市科创平台高质量发展条例»

/- 原文
第十条　强化企业科技创新主体地位，鼓励企业和其他社会力量设立科创平台，引进和培养科学技术人才，实施科技计划项目，提高科技创新能力。
支持社会力量设立的科创平台申报科学技术、发展改革、经济和信息化等主管部门认定的重点实验室、技术创新中心（产业创新中心、制造业创新中心）、新型研发机构、企业研究院、工程研究中心、企业技术中心等。
县级以上人民政府及其有关部门应当按照国家、省、市相关规定做好科创平台认定工作，并将申报条件、评审程序、认定结果等予以公开，提供精准便捷服务。
-/

/- 第三款的认定信息公开。将申报条件、评审程序与认定结果分别作为公开事项 -/
def RecognitionDisclosure (conditions procedure result : Bool) : Prop :=
  conditions = true ∧ procedure = true ∧ result = true

theorem recognitionDisclosure_iff (conditions procedure result : Bool) :
    RecognitionDisclosure conditions procedure result ↔
      (conditions && procedure && result) = true := by
  unfold RecognitionDisclosure
  cases conditions <;> cases procedure <;> cases result <;> decide

example : RecognitionDisclosure true true true := by unfold RecognitionDisclosure; decide
example : ¬ RecognitionDisclosure true false true := by unfold RecognitionDisclosure; decide

/- 原文
第三十五条　有关单位和个人在推进科创活动过程中，作出的决策未能实现预期目标，但符合法律法规以及国家、浙江省和本市有关规定，且勤勉尽责、未牟取非法利益的，不作负面评价，依法免除相关责任。
有关单位和个人承担探索性强、不确定性高的科技计划项目，未能形成预期科技成果，但已严格履行科技项目合同，未违反诚信要求的，不作负面评价，依法免除相关责任。
-/

/- 第二款的科技计划项目免责条件。探索性强且不确定性高的项目未形成预期成果时，审查合同履行和诚信要求 -/
def ProjectProtection
    (exploratory uncertain missingResult contractFulfilled integrityKept : Bool) : Prop :=
  exploratory = true ∧ uncertain = true ∧ missingResult = true ∧
    contractFulfilled = true ∧ integrityKept = true

theorem projectProtection_iff
    (exploratory uncertain missingResult contractFulfilled integrityKept : Bool) :
    ProjectProtection exploratory uncertain missingResult contractFulfilled integrityKept ↔
      (exploratory && uncertain && missingResult && contractFulfilled && integrityKept) = true := by
  unfold ProjectProtection
  cases exploratory <;> cases uncertain <;> cases missingResult <;>
    cases contractFulfilled <;> cases integrityKept <;> decide

example : ProjectProtection true true true true true := by unfold ProjectProtection; decide
example : ¬ ProjectProtection true true true false true := by unfold ProjectProtection; decide

end LocalLaw.«浙江省».«衢州市».«衢州市科创平台高质量发展条例»
