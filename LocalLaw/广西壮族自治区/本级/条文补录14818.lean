import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第七条（节选）　自治区交通运输行政主管部门主管全区港口工作，
分工和事项分别核对
-/
def check_e68db408a5d3_7 : Rule :=
  ⟨"自治区交通运输行政主管部门", "", .inCharge, none, "全区港口工作"⟩
theorem rule_e68db408a5d3_7 (e : Evidence) :
    review check_e68db408a5d3_7 e = .matched ↔ confirmed check_e68db408a5d3_7 e :=
  matched_iff check_e68db408a5d3_7 e
example : tests check_e68db408a5d3_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第五条（节选）　县级以上人民政府知识产权主管部门具体负责组织、协调、实施知识产权保护和促进工作。
分工和事项分别核对
-/
def check_ce6ed26cd901_5 : Rule :=
  ⟨"县级以上人民政府知识产权主管部门", "具体", .responsible, none, "组织、协调、实施知识产权保护和促进工作"⟩
theorem rule_ce6ed26cd901_5 (e : Evidence) :
    review check_ce6ed26cd901_5 e = .matched ↔ confirmed check_ce6ed26cd901_5 e :=
  matched_iff check_ce6ed26cd901_5 e
example : tests check_ce6ed26cd901_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障行政部门具体负责推进本行政区域一卡通工作。
分工和事项分别核对
-/
def check_65ff37285e87_5 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "具体", .responsible, none, "推进本行政区域一卡通工作"⟩
theorem rule_65ff37285e87_5 (e : Evidence) :
    review check_65ff37285e87_5 e = .matched ↔ confirmed check_65ff37285e87_5 e :=
  matched_iff check_65ff37285e87_5 e
example : tests check_65ff37285e87_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第二条（节选）　县级以上人民政府电力管理部门，负责本行政区域内预防和查处窃电行为的监督管理工作。
分工和明示地域核对
-/
def check_e38e2c5daf31_2 : Rule :=
  ⟨"县级以上人民政府电力管理部门", "", .responsible, (some "本行政区域内"), "预防和查处窃电行为的监督管理工作"⟩
theorem rule_e38e2c5daf31_2 (e : Evidence) :
    review check_e38e2c5daf31_2 e = .matched ↔ confirmed check_e38e2c5daf31_2 e :=
  matched_iff check_e38e2c5daf31_2 e
example : tests check_e38e2c5daf31_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
