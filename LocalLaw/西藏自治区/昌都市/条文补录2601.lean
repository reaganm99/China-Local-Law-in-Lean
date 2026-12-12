import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第二十九条（节选）　未经批准擅自改变绿化规划、绿化用地性质的，由市、县（区）人民政府责令改正，
责令事项核对
-/
def check_31bf17b1427c_29 : Rule := ⟨"未经批准擅自改变绿化规划、绿化用地性质的", "市、县（区）人民政府", "", .unmarked, "改正"⟩
theorem rule_31bf17b1427c_29 (e : Evidence) :
    review check_31bf17b1427c_29 e = .matched ↔ matched check_31bf17b1427c_29 e :=
  matched_iff check_31bf17b1427c_29 e
example : tests check_31bf17b1427c_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
