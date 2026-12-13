import Std

/- 《山西省水资源管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2024-07-26
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
-/

namespace LocalLaw.«山西省».«本级».«山西省水资源管理条例»

/- 原文
第三十七条　取水单位和个人通过采取节水措施节约的水资源，在取水许可的有效期和取水限额内，经原审批机关批准，可以依法有偿转让。
-/

/- 节水资源有偿转让。取水单位或个人采取节水措施节约的水资源，须符合许可有效期、取水限额和原审批机关批准，方可依法有偿转让 -/
def transferRequirements (savedByMeasures permitCurrent withinLimit approvedByOriginalAuthority : Bool) : Bool :=
  savedByMeasures && permitCurrent && withinLimit && approvedByOriginalAuthority

theorem outsideLimitBlocksTransfer (savedByMeasures permitCurrent : Bool) :
    transferRequirements savedByMeasures permitCurrent false true = false := by
  cases savedByMeasures <;> cases permitCurrent <;> decide

example : transferRequirements true true true true = true := by decide
example : transferRequirements true true true false = false := by decide

/- 原文
第四十七条　有关单位和个人对水政监督检查人员的监督检查工作应当给予配合，并如实提供有关资料和情况，不得拒绝或者阻碍水政监督检查人员依法执行职务。
-/

/- 依法开展水政监督检查。有关单位和个人应配合检查，如实提供资料和情况，且不得拒绝或者阻碍依法执行职务 -/
def inspectionCompliance (cooperates truthfulMaterials truthfulAccount refuses obstructs : Bool) : Bool :=
  cooperates && truthfulMaterials && truthfulAccount && !refuses && !obstructs

theorem refusalDefeatsInspectionCompliance (obstructs : Bool) :
    inspectionCompliance true true true true obstructs = false := by
  cases obstructs <;> decide

example : inspectionCompliance true true true false false = true := by decide
example : inspectionCompliance true true false false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省水资源管理条例»
