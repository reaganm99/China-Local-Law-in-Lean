import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第二十七条（节选）　违反本条例第二十一条规定，在既有建筑屋顶面搭棚、设架，不构成违法建筑或者设施的，由县级以上人民政府城市管理部门或街道办事处、乡（镇）人民政府责令限期改正，
限期指令核对
-/
def check_bad13381ab3a_27 : Rule := ⟨"违反本条例第二十一条规定，在既有建筑屋顶面搭棚、设架，不构成违法建筑或者设施的", "县级以上人民政府城市管理部门或街道办事处、乡（镇）人民政府", "", .deadline, "改正"⟩
theorem rule_bad13381ab3a_27 (e : Evidence) :
    review check_bad13381ab3a_27 e = .matched ↔ matched check_bad13381ab3a_27 e :=
  matched_iff check_bad13381ab3a_27 e
example : tests check_bad13381ab3a_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
