import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第三十条（节选）　违反本条例第二十一条规定，擅自改变绿地用地使用性质的，由城市管理综合行政执法机构责令限期改正；
限期指令核对
-/
def check_977cd93c1be2_30 : Rule := ⟨"违反本条例第二十一条规定，擅自改变绿地用地使用性质的", "城市管理综合行政执法机构", "", .deadline, "改正"⟩
theorem rule_977cd93c1be2_30 (e : Evidence) :
    review check_977cd93c1be2_30 e = .matched ↔ matched check_977cd93c1be2_30 e :=
  matched_iff check_977cd93c1be2_30 e
example : tests check_977cd93c1be2_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第三十条（节选）　违反本条例第二十八条第一款规定，未设置并规范使用病媒生物预防控制设施的，由卫生健康主管部门责令限期改正；
限期指令核对
-/
def check_4811a425e0f0_30 : Rule := ⟨"违反本条例第二十八条第一款规定，未设置并规范使用病媒生物预防控制设施的", "卫生健康主管部门", "", .deadline, "改正"⟩
theorem rule_4811a425e0f0_30 (e : Evidence) :
    review check_4811a425e0f0_30 e = .matched ↔ matched check_4811a425e0f0_30 e :=
  matched_iff check_4811a425e0f0_30 e
example : tests check_4811a425e0f0_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
