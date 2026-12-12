import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第三十二条（节选）　违反本条例第二十四条第二款规定，在未设置停放区域的地方临时停放电动自行车妨碍其他车辆、行人通行的，由城市管理执法部门责令改正，
责令事项核对
-/
def check_158a42322335_32 : Rule := ⟨"违反本条例第二十四条第二款规定，在未设置停放区域的地方临时停放电动自行车妨碍其他车辆、行人通行的", "城市管理执法部门", "", .unmarked, "改正"⟩
theorem rule_158a42322335_32 (e : Evidence) :
    review check_158a42322335_32 e = .matched ↔ matched check_158a42322335_32 e :=
  matched_iff check_158a42322335_32 e
example : tests check_158a42322335_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
