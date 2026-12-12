import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第三十三条（节选）　违反本条例第十五条第一款规定，建设单位在未经验收或者验收不合格即交付使用的，由市住房和城乡建设行政主管部门责令改正，
责令事项核对
-/
def check_b49acdd4bc7e_33 : Rule := ⟨"违反本条例第十五条第一款规定，建设单位在未经验收或者验收不合格即交付使用的", "市住房和城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_b49acdd4bc7e_33 (e : Evidence) :
    review check_b49acdd4bc7e_33 e = .matched ↔ matched check_b49acdd4bc7e_33 e :=
  matched_iff check_b49acdd4bc7e_33 e
example : tests check_b49acdd4bc7e_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第三十四条（节选）　违反本条例第十六条规定，管线单位未按规定入廊的，由市住房和城乡建设行政主管部门责令限期改正；
限期指令核对
-/
def check_b49acdd4bc7e_34 : Rule := ⟨"违反本条例第十六条规定，管线单位未按规定入廊的", "市住房和城乡建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_b49acdd4bc7e_34 (e : Evidence) :
    review check_b49acdd4bc7e_34 e = .matched ↔ matched check_b49acdd4bc7e_34 e :=
  matched_iff check_b49acdd4bc7e_34 e
example : tests check_b49acdd4bc7e_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第三十七条（节选）　有关行政主管部门和单位及其工作人员在移风易俗促进工作中有玩忽职守、滥用职权、徇私舞弊和其他不履行职责行为的，由有管理权限的机关责令改正，
责令事项核对
-/
def check_80f7b6d93112_37 : Rule := ⟨"有关行政主管部门和单位及其工作人员在移风易俗促进工作中有玩忽职守、滥用职权、徇私舞弊和其他不履行职责行为的", "有管理权限的机关", "", .unmarked, "改正"⟩
theorem rule_80f7b6d93112_37 (e : Evidence) :
    review check_80f7b6d93112_37 e = .matched ↔ matched check_80f7b6d93112_37 e :=
  matched_iff check_80f7b6d93112_37 e
example : tests check_80f7b6d93112_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
