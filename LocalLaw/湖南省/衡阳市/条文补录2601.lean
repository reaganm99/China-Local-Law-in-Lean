import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第二十四条（节选）　违反本条例第九条第二款规定，供水、供电、供气等单位不按通知要求停止服务的，由作出停止通知的主管部门责令改正，
责令事项核对
-/
def check_bb257f50462f_24 : Rule := ⟨"违反本条例第九条第二款规定，供水、供电、供气等单位不按通知要求停止服务的", "作出停止通知的主管部门", "", .unmarked, "改正"⟩
theorem rule_bb257f50462f_24 (e : Evidence) :
    review check_bb257f50462f_24 e = .matched ↔ matched check_bb257f50462f_24 e :=
  matched_iff check_bb257f50462f_24 e
example : tests check_bb257f50462f_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
