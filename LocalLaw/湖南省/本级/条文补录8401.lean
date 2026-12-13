import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第二十四条（节选）　设区的市（自治州）、县（市、区）人民政府负责本行政区域土地征收工作，
属地管辖及办理职责核对
-/
def check_291b9d3cfd4d_24 : Rule :=
  ⟨"设区的市（自治州）、县（市、区）人民政府", .ordinary, some "本行政区域", "土地征收工作"⟩
theorem rule_291b9d3cfd4d_24 (e : Evidence) :
    review check_291b9d3cfd4d_24 e = .responsible ↔ withinRemit check_291b9d3cfd4d_24 e :=
  responsible_iff check_291b9d3cfd4d_24 e
example : tests check_291b9d3cfd4d_24 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四条（节选）　省、自治州、设区的市人民政府发展和改革部门负责本行政区域内招标投标活动的指导协调工作，
属地管辖及办理职责核对
-/
def check_4067b4996b07_4 : Rule :=
  ⟨"省、自治州、设区的市人民政府发展和改革部门", .ordinary, some "本行政区域内", "招标投标活动的指导协调工作"⟩
theorem rule_4067b4996b07_4 (e : Evidence) :
    review check_4067b4996b07_4 e = .responsible ↔ withinRemit check_4067b4996b07_4 e :=
  responsible_iff check_4067b4996b07_4 e
example : tests check_4067b4996b07_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第四条（节选）　各级矛盾纠纷多元预防化解工作领导机构牵头负责矛盾纠纷多元预防化解工作的统筹协调、调查研究、督导考核，
机构职责及分工核对
-/
def check_5972eb4140d5_4 : Rule :=
  ⟨"各级矛盾纠纷多元预防化解工作领导机构", .lead, none, "矛盾纠纷多元预防化解工作的统筹协调、调查研究、督导考核"⟩
theorem rule_5972eb4140d5_4 (e : Evidence) :
    review check_5972eb4140d5_4 e = .responsible ↔ withinRemit check_5972eb4140d5_4 e :=
  responsible_iff check_5972eb4140d5_4 e
example : tests check_5972eb4140d5_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .responsible, .mismatch] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十七条（节选）　涉及绿心的县（市、区）人民政府、乡（镇）人民政府具体负责实施本行政区域内绿心保护、建设、投入、管理和宣传教育，
机构职责及分工核对
-/
def check_a82c2c0dc2e1_17 : Rule :=
  ⟨"涉及绿心的县（市、区）人民政府、乡（镇）人民政府", .specific, none, "实施本行政区域内绿心保护、建设、投入、管理和宣传教育"⟩
theorem rule_a82c2c0dc2e1_17 (e : Evidence) :
    review check_a82c2c0dc2e1_17 e = .responsible ↔ withinRemit check_a82c2c0dc2e1_17 e :=
  responsible_iff check_a82c2c0dc2e1_17 e
example : tests check_a82c2c0dc2e1_17 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第六条（节选）　设区的市、自治州人民政府交通运输主管部门负责本行政区域内高速公路路政执法等工作，
属地管辖及办理职责核对
-/
def check_d85874de50f2_6 : Rule :=
  ⟨"设区的市、自治州人民政府交通运输主管部门", .ordinary, some "本行政区域内", "高速公路路政执法等工作"⟩
theorem rule_d85874de50f2_6 (e : Evidence) :
    review check_d85874de50f2_6 e = .responsible ↔ withinRemit check_d85874de50f2_6 e :=
  responsible_iff check_d85874de50f2_6 e
example : tests check_d85874de50f2_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
