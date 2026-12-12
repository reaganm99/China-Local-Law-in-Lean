import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第三十四条（节选）　村民委员会未履行本条例规定职责的，由镇人民政府、街道办事处责令改正。
责令事项核对
-/
def check_cf4c0f4f1741_34 : Rule := ⟨"村民委员会未履行本条例规定职责的", "镇人民政府、街道办事处", "", .unmarked, "改正"⟩
theorem rule_cf4c0f4f1741_34 (e : Evidence) :
    review check_cf4c0f4f1741_34 e = .matched ↔ matched check_cf4c0f4f1741_34 e :=
  matched_iff check_cf4c0f4f1741_34 e
example : tests check_cf4c0f4f1741_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第三十五条（节选）　违反本条例第十六条第一款规定，未在指定的地点分类投放生活垃圾的，由县级人民政府环境卫生主管部门责令改正；
责令事项核对
-/
def check_cf4c0f4f1741_35 : Rule := ⟨"违反本条例第十六条第一款规定，未在指定的地点分类投放生活垃圾的", "县级人民政府环境卫生主管部门", "", .unmarked, "改正"⟩
theorem rule_cf4c0f4f1741_35 (e : Evidence) :
    review check_cf4c0f4f1741_35 e = .matched ↔ matched check_cf4c0f4f1741_35 e :=
  matched_iff check_cf4c0f4f1741_35 e
example : tests check_cf4c0f4f1741_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
