import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第五条（节选）　农业农村主管部门负责本行政区域内青田稻鱼共生系统保护利用和稻鱼共生种养模式推广应用的协调推进，
分工和明示地域核对
-/
def check_5fe519a4b377_5 : Rule :=
  ⟨"农业农村主管部门", "", .responsible, (some "本行政区域内"), "青田稻鱼共生系统保护利用和稻鱼共生种养模式推广应用的协调推进"⟩
theorem rule_5fe519a4b377_5 (e : Evidence) :
    review check_5fe519a4b377_5 e = .matched ↔ confirmed check_5fe519a4b377_5 e :=
  matched_iff check_5fe519a4b377_5 e
example : tests check_5fe519a4b377_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第七条（节选）　村（居）民委员会协助做好所在区域内革命遗址保护、管理和利用工作。
分工和事项分别核对
-/
def check_73fbb7c1012e_7 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好所在区域内革命遗址保护、管理和利用工作"⟩
theorem rule_73fbb7c1012e_7 (e : Evidence) :
    review check_73fbb7c1012e_7 e = .matched ↔ confirmed check_73fbb7c1012e_7 e :=
  matched_iff check_73fbb7c1012e_7 e
example : tests check_73fbb7c1012e_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
