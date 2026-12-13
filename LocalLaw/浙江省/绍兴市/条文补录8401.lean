import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第十七条（节选）　住房和城乡建设部门、交通运输部门分别负责城市轨道交通建设和运营期间的保护区保护管理工作。
机构职责及分工核对
-/
def check_1cd8e404c84f_17 : Rule :=
  ⟨"住房和城乡建设部门、交通运输部门", .division, none, "城市轨道交通建设和运营期间的保护区保护管理工作"⟩
theorem rule_1cd8e404c84f_17 (e : Evidence) :
    review check_1cd8e404c84f_17 e = .responsible ↔ withinRemit check_1cd8e404c84f_17 e :=
  responsible_iff check_1cd8e404c84f_17 e
example : tests check_1cd8e404c84f_17 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第四条（节选）　市和区、县（市）精神文明建设工作指导机构具体负责本行政区域内文明行为促进工作的规划实施、指导协调、督促检查和评估通报。
属地管辖及办理职责核对
-/
def check_77715e9478cf_4 : Rule :=
  ⟨"市和区、县（市）精神文明建设工作指导机构", .specific, some "本行政区域内", "文明行为促进工作的规划实施、指导协调、督促检查和评估通报"⟩
theorem rule_77715e9478cf_4 (e : Evidence) :
    review check_77715e9478cf_4 e = .responsible ↔ withinRemit check_77715e9478cf_4 e :=
  responsible_iff check_77715e9478cf_4 e
example : tests check_77715e9478cf_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
