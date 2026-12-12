import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第三十八条（节选）　违反本条例第三十条规定，配套建设幼儿园未与居住区建设项目同步规划、同步设计、同步建设、同步验收、同步交付使用的，由住房城乡建设、自然资源和规划部门责令限期改正；
限期指令核对
-/
def check_66a9bb86ca12_38 : Rule := ⟨"违反本条例第三十条规定，配套建设幼儿园未与居住区建设项目同步规划、同步设计、同步建设、同步验收、同步交付使用的", "住房城乡建设、自然资源和规划部门", "", .deadline, "改正"⟩
theorem rule_66a9bb86ca12_38 (e : Evidence) :
    review check_66a9bb86ca12_38 e = .matched ↔ matched check_66a9bb86ca12_38 e :=
  matched_iff check_66a9bb86ca12_38 e
example : tests check_66a9bb86ca12_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第十九条（节选）　违反本条例第十七条第五项规定的，由水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_dc52aa856450_19 : Rule := ⟨"违反本条例第十七条第五项规定的", "水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_dc52aa856450_19 (e : Evidence) :
    review check_dc52aa856450_19 e = .matched ↔ matched check_dc52aa856450_19 e :=
  matched_iff check_dc52aa856450_19 e
example : tests check_dc52aa856450_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
