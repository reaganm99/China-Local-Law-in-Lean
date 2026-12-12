import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十三条（节选）　不得在公园内新设与公园管理无关的单位。
直接禁止行为
-/
def check_d5c8356ed507_13 : Rule := ⟨.direct, "", "", "在公园内新设与公园管理无关的单位"⟩
theorem rule_d5c8356ed507_13 (e : Evidence) :
    review check_d5c8356ed507_13 e = .conflict ↔ conflictFacts check_d5c8356ed507_13 e :=
  conflict_iff check_d5c8356ed507_13 e
example : tests check_d5c8356ed507_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第十五条（节选）　农村公路交通安全设施建设和维护资金实行专项审核、专款专用，任何单位和个人不得截留、挤占或者挪用。
直接禁止行为
-/
def check_80e786fd73f1_15 : Rule := ⟨.direct, "农村公路交通安全设施建设和维护资金实行专项审核、专款专用，任何单位和个人", "", "截留、挤占或者挪用"⟩
theorem rule_80e786fd73f1_15 (e : Evidence) :
    review check_80e786fd73f1_15 e = .conflict ↔ conflictFacts check_80e786fd73f1_15 e :=
  conflict_iff check_80e786fd73f1_15 e
example : tests check_80e786fd73f1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十六条（节选）　禁止截留、挤占或者挪作他用。
直接禁止行为
-/
def check_1083206f7556_36 : Rule := ⟨.direct, "", "", "截留、挤占或者挪作他用"⟩
theorem rule_1083206f7556_36 (e : Evidence) :
    review check_1083206f7556_36 e = .conflict ↔ conflictFacts check_1083206f7556_36 e :=
  conflict_iff check_1083206f7556_36 e
example : tests check_1083206f7556_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第十三条（节选）　城镇开发边界内未编制详细规划的区域不得进行开发建设。
直接禁止行为
-/
def check_ad3f4c51018f_13 : Rule := ⟨.direct, "城镇开发边界内未编制详细规划的区域", "", "进行开发建设"⟩
theorem rule_ad3f4c51018f_13 (e : Evidence) :
    review check_ad3f4c51018f_13 e = .conflict ↔ conflictFacts check_ad3f4c51018f_13 e :=
  conflict_iff check_ad3f4c51018f_13 e
example : tests check_ad3f4c51018f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第十四条（节选）　城市道路范围内，不得新建架空管线设施。
直接禁止行为
-/
def check_207f9aafe634_14 : Rule := ⟨.direct, "城市道路范围内，", "", "新建架空管线设施"⟩
theorem rule_207f9aafe634_14 (e : Evidence) :
    review check_207f9aafe634_14 e = .conflict ↔ conflictFacts check_207f9aafe634_14 e :=
  conflict_iff check_207f9aafe634_14 e
example : tests check_207f9aafe634_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十一条（节选）　禁止擅自在城市道路范围内设置停车场、施划停车泊位。
擅自行为限制
-/
def check_207f9aafe634_21 : Rule := ⟨.unilateral, "", "擅自", "在城市道路范围内设置停车场、施划停车泊位"⟩
theorem rule_207f9aafe634_21 (e : Evidence) :
    review check_207f9aafe634_21 e = .conflict ↔ conflictFacts check_207f9aafe634_21 e :=
  conflict_iff check_207f9aafe634_21 e
example : tests check_207f9aafe634_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十六条（节选）　在城市道路及公共场所，禁止擅自散发宣传品。
擅自行为限制
-/
def check_207f9aafe634_26 : Rule := ⟨.unilateral, "在城市道路及公共场所，", "擅自", "散发宣传品"⟩
theorem rule_207f9aafe634_26 (e : Evidence) :
    review check_207f9aafe634_26 e = .conflict ↔ conflictFacts check_207f9aafe634_26 e :=
  conflict_iff check_207f9aafe634_26 e
example : tests check_207f9aafe634_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第三十条（节选）　禁止在人口集中地区、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶、树枝、枯草等产生烟尘污染的物质。
直接禁止行为
-/
def check_0abe56a7124d_30 : Rule := ⟨.direct, "", "", "在人口集中地区、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶、树枝、枯草等产生烟尘污染的物质"⟩
theorem rule_0abe56a7124d_30 (e : Evidence) :
    review check_0abe56a7124d_30 e = .conflict ↔ conflictFacts check_0abe56a7124d_30 e :=
  conflict_iff check_0abe56a7124d_30 e
example : tests check_0abe56a7124d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
