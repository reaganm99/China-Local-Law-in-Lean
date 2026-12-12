import Std

/- 《常州市文明行为促进条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
-/

namespace LocalLaw.«江苏省».«常州市».«常州市文明行为促进条例»

/- 原文
第三十二条　因文明行为受到表彰的信息或者因不文明行为受到处罚的信息，有关部门应当依法录入市公共信用信息系统。
-/

/- 市公共信用信息系统的法定录入职责。有关部门应依法录入文明行为表彰信息或不文明行为处罚信息 -/
def article32RecordingRequired (civilConductCommended uncivilConductPenalized : Bool) : Bool :=
  civilConductCommended || uncivilConductPenalized

theorem article32_award_triggers_recording (uncivilConductPenalized : Bool) :
    article32RecordingRequired true uncivilConductPenalized = true := by
  simp [article32RecordingRequired]

example : article32RecordingRequired false true = true := rfl
example : article32RecordingRequired false false = false := rfl

/- 原文
第三十五条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作相关的社会服务的，有关部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，可以依法从轻、减轻或者免予处罚。
-/

/- 罚款事项中的社会服务安排与处罚裁量。符合罚款条件且自愿参与相关社会服务时可按规定安排；参与并完成对应服务时可依法从轻、减轻或免予处罚 -/
def article35MayArrange (fineApplicable volunteersForRelevantService : Bool) : Bool :=
  fineApplicable && volunteersForRelevantService

def article35MayMitigateOrWaive
    (fineApplicable volunteersForRelevantService participated completed : Bool) : Bool :=
  article35MayArrange fineApplicable volunteersForRelevantService && participated && completed

theorem article35_attendance_without_completion_insufficient :
    article35MayArrange true true = true ∧
    article35MayMitigateOrWaive true true true false = false := by
  decide

example : article35MayArrange true false = false := rfl
example : article35MayMitigateOrWaive true true true true = true := rfl
example : article35MayMitigateOrWaive false true true true = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市文明行为促进条例»
