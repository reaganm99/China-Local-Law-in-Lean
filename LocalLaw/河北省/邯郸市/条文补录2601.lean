import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第七十六条（节选）　在乡、村庄规划区内未取得乡村建设规划许可证擅自建设或者未按照乡村建设规划许可证的规定建设的，由乡（镇）人民政府责令停止建设，
责令事项核对
-/
def check_9bed9089730c_76 : Rule := ⟨"在乡、村庄规划区内未取得乡村建设规划许可证擅自建设或者未按照乡村建设规划许可证的规定建设的", "乡（镇）人民政府", "", .unmarked, "停止建设"⟩
theorem rule_9bed9089730c_76 (e : Evidence) :
    review check_9bed9089730c_76 e = .matched ↔ matched check_9bed9089730c_76 e :=
  matched_iff check_9bed9089730c_76 e
example : tests check_9bed9089730c_76 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
