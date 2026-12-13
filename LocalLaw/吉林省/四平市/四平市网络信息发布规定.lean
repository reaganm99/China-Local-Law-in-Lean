import Std

/- 《四平市网络信息发布规定》
四平市人民代表大会常务委员会 · 索引公布日 2024-12-13，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
-/

namespace LocalLaw.«吉林省».«四平市».«四平市网络信息发布规定»

/- 原文
第七条　网络信息发布平台发现其传输的信息属于本规定第五条规定违法网络信息的，应当依法立即停止传输，采取消除等处置措施，防止信息扩散，保存有关记录，向网信、公安等部门报告，并应当对网络信息发布者依法依约采取警示整改、限制功能、暂停更新、关闭账号等措施。
网络信息发布平台发现其传输的信息属于本规定第六条规定不良网络信息的，应当依法依约立即采取处置措施，保存有关记录，向网信部门报告。
-/

/- 第二款平台发现不良网络信息后的程序。平台发现其传输的信息属于第六条规定的不良网络信息后，应立即依法依约处置、保留有关记录，并向网信部门报告。 -/
def adverseInformationProcedureMet (found immediatelyHandled retainedRecords reported :
    Bool) : Bool :=
  !found || (immediatelyHandled && retainedRecords && reported)

theorem reportCompletesHandlingProcess (reported : Bool) :
    adverseInformationProcedureMet true true true reported = reported := by
  rfl

example : adverseInformationProcedureMet true true true true = true := by decide
example : adverseInformationProcedureMet true true true false = false := by decide

/- 原文
第十三条　违反本规定第八条第一款规定，网络信息发布平台未按照相关部门的要求采取措施处置违法网络信息的，由网信、公安等部门依照有关法律法规规定予以处罚。
-/

/- 行政处罚分支。网络信息发布平台违反第八条第一款，未按照相关部门要求处置违法网络信息的，进入本条行政处罚分支。 -/
def noncompliancePenaltyApplies (platform orderedUnderArticle8 complied : Bool) : Bool :=
  platform && orderedUnderArticle8 && !complied

theorem compliantHandlingExcludesPenalty (platform orderedUnderArticle8 : Bool) :
    noncompliancePenaltyApplies platform orderedUnderArticle8 true = false := by
  cases platform <;> cases orderedUnderArticle8 <;> rfl

example : noncompliancePenaltyApplies true true false = true := by decide
example : noncompliancePenaltyApplies true false false = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市网络信息发布规定»
