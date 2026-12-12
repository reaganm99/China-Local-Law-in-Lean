import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第三十三条（节选）　违反本条例第二十二条第一、三项规定，市场经营者未亮证亮照经营或者拒绝配合食用农产品检测的，经市场管理人员劝阻无效的，由市场监督管理部门责令改正；
责令事项核对
-/
def check_f239a5ad7142_33 : Rule := ⟨"违反本条例第二十二条第一、三项规定，市场经营者未亮证亮照经营或者拒绝配合食用农产品检测的，经市场管理人员劝阻无效的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_f239a5ad7142_33 (e : Evidence) :
    review check_f239a5ad7142_33 e = .matched ↔ matched check_f239a5ad7142_33 e :=
  matched_iff check_f239a5ad7142_33 e
example : tests check_f239a5ad7142_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
