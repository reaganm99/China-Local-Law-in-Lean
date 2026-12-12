import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第十三条（节选）　在伍姓湖保护范围内，禁止建设与伍姓湖生态保护和防汛抗灾无关的项目。
直接禁止行为
-/
def check_20af533136c1_13 : Rule := ⟨.direct, "在伍姓湖保护范围内，", "", "建设与伍姓湖生态保护和防汛抗灾无关的项目"⟩
theorem rule_20af533136c1_13 (e : Evidence) :
    review check_20af533136c1_13 e = .conflict ↔ conflictFacts check_20af533136c1_13 e :=
  conflict_iff check_20af533136c1_13 e
example : tests check_20af533136c1_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第十四条（节选）　在伍姓湖保护范围内，禁止以任何形式围垦湖泊、违法占用湖泊水域。
直接禁止行为
-/
def check_20af533136c1_14 : Rule := ⟨.direct, "在伍姓湖保护范围内，", "", "以任何形式围垦湖泊、违法占用湖泊水域"⟩
theorem rule_20af533136c1_14 (e : Evidence) :
    review check_20af533136c1_14 e = .conflict ↔ conflictFacts check_20af533136c1_14 e :=
  conflict_iff check_20af533136c1_14 e
example : tests check_20af533136c1_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第二十二条（节选）　在伍姓湖保护范围以及主要径流区域内，禁止向水体排放超过国家或者省规定标准的水污染物；
直接禁止行为
-/
def check_20af533136c1_22 : Rule := ⟨.direct, "在伍姓湖保护范围以及主要径流区域内，", "", "向水体排放超过国家或者省规定标准的水污染物"⟩
theorem rule_20af533136c1_22 (e : Evidence) :
    review check_20af533136c1_22 e = .conflict ↔ conflictFacts check_20af533136c1_22 e :=
  conflict_iff check_20af533136c1_22 e
example : tests check_20af533136c1_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第二十三条（节选）　在伍姓湖保护范围内，禁止新建、改建、扩建排污口。
直接禁止行为
-/
def check_20af533136c1_23 : Rule := ⟨.direct, "在伍姓湖保护范围内，", "", "新建、改建、扩建排污口"⟩
theorem rule_20af533136c1_23 (e : Evidence) :
    review check_20af533136c1_23 e = .conflict ↔ conflictFacts check_20af533136c1_23 e :=
  conflict_iff check_20af533136c1_23 e
example : tests check_20af533136c1_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第二十四条（节选）　禁止以汽油、柴油等燃料为动力的船舶驶入伍姓湖。
直接禁止行为
-/
def check_20af533136c1_24 : Rule := ⟨.direct, "", "", "以汽油、柴油等燃料为动力的船舶驶入伍姓湖"⟩
theorem rule_20af533136c1_24 (e : Evidence) :
    review check_20af533136c1_24 e = .conflict ↔ conflictFacts check_20af533136c1_24 e :=
  conflict_iff check_20af533136c1_24 e
example : tests check_20af533136c1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十六条（节选）　禁止露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_d49ce57f65e5_16 : Rule := ⟨.direct, "", "", "露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_d49ce57f65e5_16 (e : Evidence) :
    review check_d49ce57f65e5_16 e = .conflict ↔ conflictFacts check_d49ce57f65e5_16 e :=
  conflict_iff check_d49ce57f65e5_16 e
example : tests check_d49ce57f65e5_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十九条（节选）　禁止将不符合农用标准和环境保护标准的固体废物和废水施入农田。
直接禁止行为
-/
def check_d49ce57f65e5_19 : Rule := ⟨.direct, "", "", "将不符合农用标准和环境保护标准的固体废物和废水施入农田"⟩
theorem rule_d49ce57f65e5_19 (e : Evidence) :
    review check_d49ce57f65e5_19 e = .conflict ↔ conflictFacts check_d49ce57f65e5_19 e :=
  conflict_iff check_d49ce57f65e5_19 e
example : tests check_d49ce57f65e5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第八条（节选）　在禁燃区内，禁止销售、燃用国家确定的高污染燃料；
直接禁止行为
-/
def check_d04c33921bfa_8 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用国家确定的高污染燃料"⟩
theorem rule_d04c33921bfa_8 (e : Evidence) :
    review check_d04c33921bfa_8 e = .conflict ↔ conflictFacts check_d04c33921bfa_8 e :=
  conflict_iff check_d04c33921bfa_8 e
example : tests check_d04c33921bfa_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第十五条（节选）　正常状态下排放黑烟等明显可视大气污染物的机动车，不得上道路行驶。
直接禁止行为
-/
def check_d04c33921bfa_15 : Rule := ⟨.direct, "正常状态下排放黑烟等明显可视大气污染物的机动车，", "", "上道路行驶"⟩
theorem rule_d04c33921bfa_15 (e : Evidence) :
    review check_d04c33921bfa_15 e = .conflict ↔ conflictFacts check_d04c33921bfa_15 e :=
  conflict_iff check_d04c33921bfa_15 e
example : tests check_d04c33921bfa_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第十九条（节选）　禁止占用临时停车泊位从事经营性活动。
直接禁止行为
-/
def check_91f42dcfaf89_19 : Rule := ⟨.direct, "", "", "占用临时停车泊位从事经营性活动"⟩
theorem rule_91f42dcfaf89_19 (e : Evidence) :
    review check_91f42dcfaf89_19 e = .conflict ↔ conflictFacts check_91f42dcfaf89_19 e :=
  conflict_iff check_91f42dcfaf89_19 e
example : tests check_91f42dcfaf89_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十四条（节选）　在地下水禁采区和限采区，不得开凿新井。
直接禁止行为
-/
def check_9e1b5bf1216a_14 : Rule := ⟨.direct, "在地下水禁采区和限采区，", "", "开凿新井"⟩
theorem rule_9e1b5bf1216a_14 (e : Evidence) :
    review check_9e1b5bf1216a_14 e = .conflict ↔ conflictFacts check_9e1b5bf1216a_14 e :=
  conflict_iff check_9e1b5bf1216a_14 e
example : tests check_9e1b5bf1216a_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十条（节选）　禁止占用或者征收、征用涑水河流域内的一级保护林地；
直接禁止行为
-/
def check_9e1b5bf1216a_20 : Rule := ⟨.direct, "", "", "占用或者征收、征用涑水河流域内的一级保护林地"⟩
theorem rule_9e1b5bf1216a_20 (e : Evidence) :
    review check_9e1b5bf1216a_20 e = .conflict ↔ conflictFacts check_9e1b5bf1216a_20 e :=
  conflict_iff check_9e1b5bf1216a_20 e
example : tests check_9e1b5bf1216a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
