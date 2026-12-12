import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第六十四条（节选）　业主、物业使用人和物业服务人违反本条例第五十二条规定的，由县（市、区）人民政府物业管理主管部门责令限期改正；
限期指令核对
-/
def check_038f39fadb8d_64 : Rule := ⟨"业主、物业使用人和物业服务人违反本条例第五十二条规定的", "县（市、区）人民政府物业管理主管部门", "", .deadline, "改正"⟩
theorem rule_038f39fadb8d_64 (e : Evidence) :
    review check_038f39fadb8d_64 e = .matched ↔ matched check_038f39fadb8d_64 e :=
  matched_iff check_038f39fadb8d_64 e
example : tests check_038f39fadb8d_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第四十条（节选）　违反本条例规定，在幼林地砍柴、毁苗、放牧造成林木毁坏的，由市、县（市、区）人民政府林业主管部门责令停止违法行为，
责令事项核对
-/
def check_dc6d3b0dbf17_40 : Rule := ⟨"违反本条例规定，在幼林地砍柴、毁苗、放牧造成林木毁坏的", "市、县（市、区）人民政府林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_dc6d3b0dbf17_40 (e : Evidence) :
    review check_dc6d3b0dbf17_40 e = .matched ↔ matched check_dc6d3b0dbf17_40 e :=
  matched_iff check_dc6d3b0dbf17_40 e
example : tests check_dc6d3b0dbf17_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
