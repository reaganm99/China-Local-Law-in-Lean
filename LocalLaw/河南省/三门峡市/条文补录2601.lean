import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第二十三条（节选）　违反本条例规定，在传统建筑上刻划、涂污、张贴广告的，由乡镇人民政府、街道办事处责令停止违法行为，
责令事项核对
-/
def check_f9f1e2a64f0d_23 : Rule := ⟨"违反本条例规定，在传统建筑上刻划、涂污、张贴广告的", "乡镇人民政府、街道办事处", "", .unmarked, "停止违法行为"⟩
theorem rule_f9f1e2a64f0d_23 (e : Evidence) :
    review check_f9f1e2a64f0d_23 e = .matched ↔ matched check_f9f1e2a64f0d_23 e :=
  matched_iff check_f9f1e2a64f0d_23 e
example : tests check_f9f1e2a64f0d_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第三十七条（节选）　违反本条例第十条第七项规定，在禁止吸烟的场所吸烟的，由卫生健康主管部门责令立即改正，
立即指令核对
-/
def check_dfe6c882ef56_37 : Rule := ⟨"违反本条例第十条第七项规定，在禁止吸烟的场所吸烟的", "卫生健康主管部门", "", .immediate, "改正"⟩
theorem rule_dfe6c882ef56_37 (e : Evidence) :
    review check_dfe6c882ef56_37 e = .matched ↔ matched check_dfe6c882ef56_37 e :=
  matched_iff check_dfe6c882ef56_37 e
example : tests check_dfe6c882ef56_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .timingGap, .matched, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
