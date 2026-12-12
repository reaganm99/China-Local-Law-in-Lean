import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第四十二条（节选）　违反本条例规定，建设单位配建的中小学校、幼儿园未按照建设工程规划许可证的规定进行建设的，由规划行政部门责令停止建设；
责令事项核对
-/
def check_8fee1b776d0f_42 : Rule := ⟨"违反本条例规定，建设单位配建的中小学校、幼儿园未按照建设工程规划许可证的规定进行建设的", "规划行政部门", "", .unmarked, "停止建设"⟩
theorem rule_8fee1b776d0f_42 (e : Evidence) :
    review check_8fee1b776d0f_42 e = .matched ↔ matched check_8fee1b776d0f_42 e :=
  matched_iff check_8fee1b776d0f_42 e
example : tests check_8fee1b776d0f_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第五十六条（节选）　违反本条例规定，经营快递业务的企业未按规定处理检查中发现的禁止寄递物品的，由邮政管理部门责令改正，
责令事项核对
-/
def check_21a3c99fbc5d_56 : Rule := ⟨"违反本条例规定，经营快递业务的企业未按规定处理检查中发现的禁止寄递物品的", "邮政管理部门", "", .unmarked, "改正"⟩
theorem rule_21a3c99fbc5d_56 (e : Evidence) :
    review check_21a3c99fbc5d_56 e = .matched ↔ matched check_21a3c99fbc5d_56 e :=
  matched_iff check_21a3c99fbc5d_56 e
example : tests check_21a3c99fbc5d_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
