import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第三十一条（节选）　违反本条例，未取得建设工程规划许可证或者违反建设工程规划许可证规定进行建设的，由市城市管理执法部门责令停止建设；
责令事项核对
-/
def check_7adbee12c46d_31 : Rule := ⟨"违反本条例，未取得建设工程规划许可证或者违反建设工程规划许可证规定进行建设的", "市城市管理执法部门", "", .unmarked, "停止建设"⟩
theorem rule_7adbee12c46d_31 (e : Evidence) :
    review check_7adbee12c46d_31 e = .matched ↔ matched check_7adbee12c46d_31 e :=
  matched_iff check_7adbee12c46d_31 e
example : tests check_7adbee12c46d_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
