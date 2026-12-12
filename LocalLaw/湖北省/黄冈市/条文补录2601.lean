import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第四十三条（节选）　建设单位、物业服务人违反本条例第三十六条，销售或者变相销售车位（库）的，由住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_f1658a0f6288_43 : Rule := ⟨"建设单位、物业服务人违反本条例第三十六条，销售或者变相销售车位（库）的", "住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_f1658a0f6288_43 (e : Evidence) :
    review check_f1658a0f6288_43 e = .matched ↔ matched check_f1658a0f6288_43 e :=
  matched_iff check_f1658a0f6288_43 e
example : tests check_f1658a0f6288_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
