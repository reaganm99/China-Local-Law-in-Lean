import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第三十条（节选）　违反本条例第九条第十一项规定，携犬出户不束犬链、未为大型犬佩戴嘴套的，由城市管理部门责令改正，
责令事项核对
-/
def check_1ad5a704dfeb_30 : Rule := ⟨"违反本条例第九条第十一项规定，携犬出户不束犬链、未为大型犬佩戴嘴套的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_1ad5a704dfeb_30 (e : Evidence) :
    review check_1ad5a704dfeb_30 e = .matched ↔ matched check_1ad5a704dfeb_30 e :=
  matched_iff check_1ad5a704dfeb_30 e
example : tests check_1ad5a704dfeb_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第三十三条（节选）　违反本条例第十二条规定，建设单位未在建设项目所在地的显著位置公示园林绿地平面图或者公示的园林绿地平面图不符合要求的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_44748d93c05a_33 : Rule := ⟨"违反本条例第十二条规定，建设单位未在建设项目所在地的显著位置公示园林绿地平面图或者公示的园林绿地平面图不符合要求的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_44748d93c05a_33 (e : Evidence) :
    review check_44748d93c05a_33 e = .matched ↔ matched check_44748d93c05a_33 e :=
  matched_iff check_44748d93c05a_33 e
example : tests check_44748d93c05a_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
