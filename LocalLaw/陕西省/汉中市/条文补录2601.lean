import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第五十三条（节选）　违反本条例第二十三条规定，物业服务人将其应当提供的物业服务转委托给第三人或者将全部物业服务支解后分别转委托给第三人的，由市、县（区）住房和城乡建设主管部门责令限期改正，
限期指令核对
-/
def check_6e1c84881818_53 : Rule := ⟨"违反本条例第二十三条规定，物业服务人将其应当提供的物业服务转委托给第三人或者将全部物业服务支解后分别转委托给第三人的", "市、县（区）住房和城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_6e1c84881818_53 (e : Evidence) :
    review check_6e1c84881818_53 e = .matched ↔ matched check_6e1c84881818_53 e :=
  matched_iff check_6e1c84881818_53 e
example : tests check_6e1c84881818_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
