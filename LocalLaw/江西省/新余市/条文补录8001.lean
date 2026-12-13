import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_c14790ea3bc6_32 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_c14790ea3bc6_32 (e : Evidence) :
    review check_c14790ea3bc6_32 e = branch check_c14790ea3bc6_32 ↔ matched check_c14790ea3bc6_32 e :=
  branch_iff check_c14790ea3bc6_32 e
example : tests check_c14790ea3bc6_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第三十四条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_62e80ebdc2cd_34 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_62e80ebdc2cd_34 (e : Evidence) :
    review check_62e80ebdc2cd_34 e = branch check_62e80ebdc2cd_34 ↔ matched check_62e80ebdc2cd_34 e :=
  branch_iff check_62e80ebdc2cd_34 e
example : tests check_62e80ebdc2cd_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_869dfc596e89_23 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_869dfc596e89_23 (e : Evidence) :
    review check_869dfc596e89_23 e = branch check_869dfc596e89_23 ↔ matched check_869dfc596e89_23 e :=
  branch_iff check_869dfc596e89_23 e
example : tests check_869dfc596e89_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_44f06a5d86ea_37 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_44f06a5d86ea_37 (e : Evidence) :
    review check_44f06a5d86ea_37 e = branch check_44f06a5d86ea_37 ↔ matched check_44f06a5d86ea_37 e :=
  branch_iff check_44f06a5d86ea_37 e
example : tests check_44f06a5d86ea_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第二十八条（节选）　违反本条例规定的其他不文明行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_67b52c40a270_28 : Rule :=
  ⟨"违反本条例规定的其他不文明行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_67b52c40a270_28 (e : Evidence) :
    review check_67b52c40a270_28 e = branch check_67b52c40a270_28 ↔ matched check_67b52c40a270_28 e :=
  branch_iff check_67b52c40a270_28 e
example : tests check_67b52c40a270_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_433548f44201_31 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_433548f44201_31 (e : Evidence) :
    review check_433548f44201_31 e = branch check_433548f44201_31 ↔ matched check_433548f44201_31 e :=
  branch_iff check_433548f44201_31 e
example : tests check_433548f44201_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第三条（节选）　市人民代表大会及其常务委员会依法可以对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_f74f5f7998ea_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会依法可以对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规，", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_f74f5f7998ea_3 (e : Evidence) :
    review check_f74f5f7998ea_3 e = branch check_f74f5f7998ea_3 ↔ matched check_f74f5f7998ea_3 e :=
  branch_iff check_f74f5f7998ea_3 e
example : tests check_f74f5f7998ea_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
