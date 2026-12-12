import Std

/- 《浙江省禁毒条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-26
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省禁毒条例»

/- 原文
第十三条　教育、人力资源社会保障等部门应当将禁毒知识纳入各级各类学校的教育、教学内容，将毒品预防工作纳入平安校园、文明校园建设体系。
各级各类学校应当按照国家和省有关规定，根据不同阶段学生的心理特点和毒品认知能力，开展禁毒宣传教育活动。
中小学校应当按照教育大纲要求，将毒品预防专题教育纳入课程内容。教育主管部门应当将禁毒知识纳入中考考试范围。
父母或者其他监护人应当依照《中华人民共和国家庭教育促进法》《中华人民共和国禁毒法》等法律、法规相关规定，对未成年人开展禁毒教育。
-/

/- 第三款中小学校课程与中考范围。中小学校按教育大纲纳入毒品预防专题教育，教育主管部门将禁毒知识纳入中考考试范围 -/
def educationRequirementsMet (preventionInCurriculum knowledgeInExam : Bool) : Bool :=
  preventionInCurriculum && knowledgeInExam

theorem educationRequirementsAfterCurriculum (knowledgeInExam : Bool) :
    educationRequirementsMet true knowledgeInExam = knowledgeInExam := by
  cases knowledgeInExam <;> rfl

example : educationRequirementsMet true true = true := by decide
example : educationRequirementsMet true false = false := by decide

/- 原文
第四十条　强制隔离戒毒场所、戒毒医疗机构、维持治疗机构、戒毒康复场所及其工作人员以及社区戒毒和社区康复工作人员，应当按照规定的治疗和康复技术规范开展戒毒医疗和康复服务，并尊重戒毒和康复人员的人格尊严，保护其个人隐私，不得侵害其合法权益。
-/

/- 戒毒与康复人员权益保护。服务机构及相关工作人员须尊重人格尊严、保护个人隐私且不得侵害合法权益 -/
def rightsSafeguardsMet (dignity privacy noOtherInfringement : Bool) : Bool :=
  dignity && privacy && noOtherInfringement

theorem privacyAndDignityNecessary (dignity privacy noOtherInfringement : Bool)
    (met : rightsSafeguardsMet dignity privacy noOtherInfringement = true) :
    dignity = true ∧ privacy = true := by
  cases dignity <;> cases privacy <;> cases noOtherInfringement <;> simp [rightsSafeguardsMet] at met ⊢

example : rightsSafeguardsMet true true true = true := by decide
example : rightsSafeguardsMet true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省禁毒条例»
