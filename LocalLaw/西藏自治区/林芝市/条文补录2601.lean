import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第三十六条（节选）　违反本条例规定，以歪曲、贬损、丑化等方式利用红色文化资源或者歪曲、丑化、亵渎、否定英雄烈士事迹和精神的，由市、县（市、区）人民政府文化和旅游主管部门责令改正，
责令事项核对
-/
def check_baf2b0814e43_36 : Rule := ⟨"违反本条例规定，以歪曲、贬损、丑化等方式利用红色文化资源或者歪曲、丑化、亵渎、否定英雄烈士事迹和精神的", "市、县（市、区）人民政府文化和旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_baf2b0814e43_36 (e : Evidence) :
    review check_baf2b0814e43_36 e = .matched ↔ matched check_baf2b0814e43_36 e :=
  matched_iff check_baf2b0814e43_36 e
example : tests check_baf2b0814e43_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
