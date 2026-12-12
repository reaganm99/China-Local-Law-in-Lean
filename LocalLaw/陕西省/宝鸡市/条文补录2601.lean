import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第五十六条（节选）　违反本条例第二十三条规定，生产、进口、销售不符合规定标准或者要求的锅炉的，由市、县（区）市场监督管理部门责令改正，
责令事项核对
-/
def check_0af3265117b0_56 : Rule := ⟨"违反本条例第二十三条规定，生产、进口、销售不符合规定标准或者要求的锅炉的", "市、县（区）市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_0af3265117b0_56 (e : Evidence) :
    review check_0af3265117b0_56 e = .matched ↔ matched check_0af3265117b0_56 e :=
  matched_iff check_0af3265117b0_56 e
example : tests check_0af3265117b0_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
