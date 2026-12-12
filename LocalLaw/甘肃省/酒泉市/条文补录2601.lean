import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第三十五条（节选）　违反本条例第二十条第三款规定，物业服务人将应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人的，由县级以上人民政府住房和城乡建设部门责令限期改正，
限期指令核对
-/
def check_a0ee6a018fa7_35 : Rule := ⟨"违反本条例第二十条第三款规定，物业服务人将应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人的", "县级以上人民政府住房和城乡建设部门", "", .deadline, "改正"⟩
theorem rule_a0ee6a018fa7_35 (e : Evidence) :
    review check_a0ee6a018fa7_35 e = .matched ↔ matched check_a0ee6a018fa7_35 e :=
  matched_iff check_a0ee6a018fa7_35 e
example : tests check_a0ee6a018fa7_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
