import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十五条（节选）　历史地段范围内的建设活动不得改变传统格局和传统风貌。
直接禁止行为
-/
def check_97295f9ae7d5_15 : Rule := ⟨.direct, "历史地段范围内的建设活动", "", "改变传统格局和传统风貌"⟩
theorem rule_97295f9ae7d5_15 (e : Evidence) :
    review check_97295f9ae7d5_15 e = .conflict ↔ conflictFacts check_97295f9ae7d5_15 e :=
  conflict_iff check_97295f9ae7d5_15 e
example : tests check_97295f9ae7d5_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第二十七条（节选）　办事指南中的办理条件、所需材料不得含有模糊性兜底要求。
直接禁止行为
-/
def check_86e46b5115c1_27 : Rule := ⟨.direct, "办事指南中的办理条件、所需材料", "", "含有模糊性兜底要求"⟩
theorem rule_86e46b5115c1_27 (e : Evidence) :
    review check_86e46b5115c1_27 e = .conflict ↔ conflictFacts check_86e46b5115c1_27 e :=
  conflict_iff check_86e46b5115c1_27 e
example : tests check_86e46b5115c1_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第三十条（节选）　禁止擅自占用公共场地作为停车泊位使用。
擅自行为限制
-/
def check_abb0fd635a27_30 : Rule := ⟨.unilateral, "", "擅自", "占用公共场地作为停车泊位使用"⟩
theorem rule_abb0fd635a27_30 (e : Evidence) :
    review check_abb0fd635a27_30 e = .conflict ↔ conflictFacts check_abb0fd635a27_30 e :=
  conflict_iff check_abb0fd635a27_30 e
example : tests check_abb0fd635a27_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十九条（节选）　改建建设项目，不得增加排污量。
直接禁止行为
-/
def check_886a0c835495_19 : Rule := ⟨.direct, "改建建设项目，", "", "增加排污量"⟩
theorem rule_886a0c835495_19 (e : Evidence) :
    review check_886a0c835495_19 e = .conflict ↔ conflictFacts check_886a0c835495_19 e :=
  conflict_iff check_886a0c835495_19 e
example : tests check_886a0c835495_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第十八条（节选）　不得擅自在机动车上加载电子显示屏、音响等设施。
擅自行为限制
-/
def check_3abed9de5f4e_18 : Rule := ⟨.unilateral, "", "擅自", "在机动车上加载电子显示屏、音响等设施"⟩
theorem rule_3abed9de5f4e_18 (e : Evidence) :
    review check_3abed9de5f4e_18 e = .conflict ↔ conflictFacts check_3abed9de5f4e_18 e :=
  conflict_iff check_3abed9de5f4e_18 e
example : tests check_3abed9de5f4e_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第二十三条（节选）　在城市道路两侧以及隔离带上种植树木或者其他植物，不得妨碍安全视距、影响通行。
直接禁止行为
-/
def check_3abed9de5f4e_23 : Rule := ⟨.direct, "在城市道路两侧以及隔离带上种植树木或者其他植物，", "", "妨碍安全视距、影响通行"⟩
theorem rule_3abed9de5f4e_23 (e : Evidence) :
    review check_3abed9de5f4e_23 e = .conflict ↔ conflictFacts check_3abed9de5f4e_23 e :=
  conflict_iff check_3abed9de5f4e_23 e
example : tests check_3abed9de5f4e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第四十五条（节选）　不得使用鼓风机械吹扫地面。
直接禁止行为
-/
def check_3abed9de5f4e_45 : Rule := ⟨.direct, "", "", "使用鼓风机械吹扫地面"⟩
theorem rule_3abed9de5f4e_45 (e : Evidence) :
    review check_3abed9de5f4e_45 e = .conflict ↔ conflictFacts check_3abed9de5f4e_45 e :=
  conflict_iff check_3abed9de5f4e_45 e
example : tests check_3abed9de5f4e_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第二十六条（节选）　在世界文化遗产核心区内不得进行与世界文化遗产保护无关的工程建设。
直接禁止行为
-/
def check_0cf3cf18efbb_26 : Rule := ⟨.direct, "在世界文化遗产核心区内", "", "进行与世界文化遗产保护无关的工程建设"⟩
theorem rule_0cf3cf18efbb_26 (e : Evidence) :
    review check_0cf3cf18efbb_26 e = .conflict ↔ conflictFacts check_0cf3cf18efbb_26 e :=
  conflict_iff check_0cf3cf18efbb_26 e
example : tests check_0cf3cf18efbb_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
