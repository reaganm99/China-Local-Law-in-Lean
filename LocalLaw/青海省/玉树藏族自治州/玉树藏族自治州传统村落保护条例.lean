import Std

/- 《玉树藏族自治州传统村落保护条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2023-10-12，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州传统村落保护条例»

/- 原文
第十四条　申报、推荐县级、州级传统村落，应当提交所申报、推荐的传统村落的下列材料：
（一）历史沿革、基本情况、地方特色和重要人物、事件等的说明；
（二）不可移动文物、传统建筑的清单、说明；
（三）选址格局和历史风貌的现状、文献资料；
（四）非物质文化遗产项目和传统文化资源情况说明；
（五）已采取的保护措施以及拟保护的范围、目标和要求；
（六）村民会议或者村民代表会议同意申报的意见；
（七）其他需要提交的材料。
-/

/- 县级、州级传统村落申报或推荐材料。按七项材料逐项核验，其中同意申报的意见可由村民会议或者村民代表会议作出。 -/
def article14MaterialsComplete
    (history inventory landscape heritage protection residentOpinion delegateOpinion otherMaterials : Bool) : Bool :=
  history && inventory && landscape && heritage && protection &&
    (residentOpinion || delegateOpinion) && otherMaterials

theorem article14_missing_both_meeting_opinions (history inventory landscape heritage protection other : Bool) :
    article14MaterialsComplete history inventory landscape heritage protection false false other = false := by
  simp [article14MaterialsComplete]

example : article14MaterialsComplete true true true true true false true true = true := by decide
example : article14MaterialsComplete true false true true true true false true = false := by decide

/- 原文
第十六条　传统村落所在地县（市）人民政府应当在传统村落名录公布之日起一年内组织住房和城乡建设等主管部门编制完成传统村落保护发展规划。
传统村落保护发展规划应当符合国土空间规划要求，并与文化和旅游、文物保护、生态环境保护、乡村建设等规划相衔接。
传统村落同时是历史文化名村并已编制历史文化名村保护规划的，可以不再编制传统村落保护发展规划。
-/

/- 传统村落保护发展规划编制例外。传统村落同时属于历史文化名村并已有历史文化名村保护规划时，可免于另行编制。 -/
def article16SeparatePlanRequired (historicVillage historicProtectionPlanPrepared : Bool) : Bool :=
  !(historicVillage && historicProtectionPlanPrepared)

theorem article16_historic_village_without_plan :
    article16SeparatePlanRequired true false = true := by
  rfl

example : article16SeparatePlanRequired true true = false := by decide
example : article16SeparatePlanRequired false true = true := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州传统村落保护条例»
