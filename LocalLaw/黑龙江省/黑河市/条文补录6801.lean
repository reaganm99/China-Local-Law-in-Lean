import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第二十条（节选）　常务委员会法制工作机构负责督促年度立法计划的落实，
分工和事项分别核对
-/
def check_d1e809aaf680_20 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "督促年度立法计划的落实"⟩
theorem rule_d1e809aaf680_20 (e : Evidence) :
    review check_d1e809aaf680_20 e = .matched ↔ confirmed check_d1e809aaf680_20 e :=
  matched_iff check_d1e809aaf680_20 e
example : tests check_d1e809aaf680_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第二十五条（节选）　起草单位负责委托起草工作的组织管理，
分工和事项分别核对
-/
def check_d1e809aaf680_25 : Rule :=
  ⟨"起草单位", "", .responsible, none, "委托起草工作的组织管理"⟩
theorem rule_d1e809aaf680_25 (e : Evidence) :
    review check_d1e809aaf680_25 e = .matched ↔ confirmed check_d1e809aaf680_25 e :=
  matched_iff check_d1e809aaf680_25 e
example : tests check_d1e809aaf680_25 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第六条（节选）　精神文明建设指导委员会工作机构负责反餐饮浪费的宣传教育和引导，
分工和事项分别核对
-/
def check_4bab1cb1801d_6 : Rule :=
  ⟨"精神文明建设指导委员会工作机构", "", .responsible, none, "反餐饮浪费的宣传教育和引导"⟩
theorem rule_4bab1cb1801d_6 (e : Evidence) :
    review check_4bab1cb1801d_6 e = .matched ↔ confirmed check_4bab1cb1801d_6 e :=
  matched_iff check_4bab1cb1801d_6 e
example : tests check_4bab1cb1801d_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第五条（节选）　街道（乡镇）网格化管理服务机构负责本辖区内网格化管理服务的指挥调度、联动处置、跟踪反馈等工作，
分工和明示地域核对
-/
def check_0b076f2f1946_5 : Rule :=
  ⟨"街道（乡镇）网格化管理服务机构", "", .responsible, (some "本辖区内"), "网格化管理服务的指挥调度、联动处置、跟踪反馈等工作"⟩
theorem rule_0b076f2f1946_5 (e : Evidence) :
    review check_0b076f2f1946_5 e = .matched ↔ confirmed check_0b076f2f1946_5 e :=
  matched_iff check_0b076f2f1946_5 e
example : tests check_0b076f2f1946_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十六条（节选）　网格化管理服务机构负责对网格联动部门考核，
分工和事项分别核对
-/
def check_0b076f2f1946_26 : Rule :=
  ⟨"网格化管理服务机构", "", .responsible, none, "对网格联动部门考核"⟩
theorem rule_0b076f2f1946_26 (e : Evidence) :
    review check_0b076f2f1946_26 e = .matched ↔ confirmed check_0b076f2f1946_26 e :=
  matched_iff check_0b076f2f1946_26 e
example : tests check_0b076f2f1946_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
