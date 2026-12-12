import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第五十四条（节选）　违反本条例第三十一条规定，非机动车不在非机动车停放点停放，或者在未设置非机动车停放点的地方停放非机动车，妨碍其他车辆和行人安全通行的，由市、县级人民政府城市管理行政执法部门责令改正；
责令事项核对
-/
def check_489506208185_54 : Rule := ⟨"违反本条例第三十一条规定，非机动车不在非机动车停放点停放，或者在未设置非机动车停放点的地方停放非机动车，妨碍其他车辆和行人安全通行的", "市、县级人民政府城市管理行政执法部门", "", .unmarked, "改正"⟩
theorem rule_489506208185_54 (e : Evidence) :
    review check_489506208185_54 e = .matched ↔ matched check_489506208185_54 e :=
  matched_iff check_489506208185_54 e
example : tests check_489506208185_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
