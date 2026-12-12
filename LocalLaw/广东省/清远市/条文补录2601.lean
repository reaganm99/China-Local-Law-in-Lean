import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第三十三条（节选）　违反本条例第九条第五项规定的，由市、县（市、区）人民政府卫生健康主管部门责令改正，
责令事项核对
-/
def check_d5f9d5512713_33 : Rule := ⟨"违反本条例第九条第五项规定的", "市、县（市、区）人民政府卫生健康主管部门", "", .unmarked, "改正"⟩
theorem rule_d5f9d5512713_33 (e : Evidence) :
    review check_d5f9d5512713_33 e = .matched ↔ matched check_d5f9d5512713_33 e :=
  matched_iff check_d5f9d5512713_33 e
example : tests check_d5f9d5512713_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第三十九条（节选）　占用耕地逾期不恢复或者恢复未达到种植条件的，由市、县（市、区）人民政府自然资源主管部门责令限期改正，
限期指令核对
-/
def check_410b59294965_39 : Rule := ⟨"占用耕地逾期不恢复或者恢复未达到种植条件的", "市、县（市、区）人民政府自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_410b59294965_39 (e : Evidence) :
    review check_410b59294965_39 e = .matched ↔ matched check_410b59294965_39 e :=
  matched_iff check_410b59294965_39 e
example : tests check_410b59294965_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
