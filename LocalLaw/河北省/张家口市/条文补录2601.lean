import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第三十六条（节选）　违反本条例规定，快递企业不按照经营许可公示、公布的服务地域投递快件的，由邮政管理机构责令改正，
责令事项核对
-/
def check_8b7e3df0e11c_36 : Rule := ⟨"违反本条例规定，快递企业不按照经营许可公示、公布的服务地域投递快件的", "邮政管理机构", "", .unmarked, "改正"⟩
theorem rule_8b7e3df0e11c_36 (e : Evidence) :
    review check_8b7e3df0e11c_36 e = .matched ↔ matched check_8b7e3df0e11c_36 e :=
  matched_iff check_8b7e3df0e11c_36 e
example : tests check_8b7e3df0e11c_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
