import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十二条（节选）　不得以不合理的条件限制、排斥投标人或者供应商。
直接禁止行为
-/
def check_cad716ad2233_12 : Rule := ⟨.direct, "", "", "以不合理的条件限制、排斥投标人或者供应商"⟩
theorem rule_cad716ad2233_12 (e : Evidence) :
    review check_cad716ad2233_12 e = .conflict ↔ conflictFacts check_cad716ad2233_12 e :=
  conflict_iff check_cad716ad2233_12 e
example : tests check_cad716ad2233_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第十五条（节选）　本市城市建成区、县（市）人民政府所在地镇建成区原则上不得设置临时农贸市场。
直接禁止行为
-/
def check_46ffe9ea3ee1_15 : Rule := ⟨.direct, "本市城市建成区、县（市）人民政府所在地镇建成区原则上", "", "设置临时农贸市场"⟩
theorem rule_46ffe9ea3ee1_15 (e : Evidence) :
    review check_46ffe9ea3ee1_15 e = .conflict ↔ conflictFacts check_46ffe9ea3ee1_15 e :=
  conflict_iff check_46ffe9ea3ee1_15 e
example : tests check_46ffe9ea3ee1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第二十三条（节选）　禁止在海鲜等水产品包装、清洗、保鲜、贮存、运输过程中违法使用渔业投入品、添加有毒有害物质或者其他可能危害人体健康的物质。
直接禁止行为
-/
def check_46ffe9ea3ee1_23 : Rule := ⟨.direct, "", "", "在海鲜等水产品包装、清洗、保鲜、贮存、运输过程中违法使用渔业投入品、添加有毒有害物质或者其他可能危害人体健康的物质"⟩
theorem rule_46ffe9ea3ee1_23 (e : Evidence) :
    review check_46ffe9ea3ee1_23 e = .conflict ↔ conflictFacts check_46ffe9ea3ee1_23 e :=
  conflict_iff check_46ffe9ea3ee1_23 e
example : tests check_46ffe9ea3ee1_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第二十四条（节选）　任何单位和个人未经批准不得占用城市道路、桥梁、人行天桥、地下通道、广场、城市沿海沙滩以及其他公共场所从事摆摊、兜售等经营活动。
须事先取得批准
-/
def check_4ea739918036_24 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "占用城市道路、桥梁、人行天桥、地下通道、广场、城市沿海沙滩以及其他公共场所从事摆摊、兜售等经营活动"⟩
theorem rule_4ea739918036_24 (e : Evidence) :
    review check_4ea739918036_24 e = .conflict ↔ conflictFacts check_4ea739918036_24 e :=
  conflict_iff check_4ea739918036_24 e
example : tests check_4ea739918036_24 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第十六条（节选）　未经有关广告审查部门审查，禁止发布医疗、药品、特殊医学用途配方食品、医疗器械、农药、兽药和保健食品等小广告。
须事先办理手续
-/
def check_f2f61df2a5ee_16 : Rule := ⟨.prior .procedure, "未经有关广告审查部门审查，", "未经有关广告审查部门审查", "发布医疗、药品、特殊医学用途配方食品、医疗器械、农药、兽药和保健食品等小广告"⟩
theorem rule_f2f61df2a5ee_16 (e : Evidence) :
    review check_f2f61df2a5ee_16 e = .conflict ↔ conflictFacts check_f2f61df2a5ee_16 e :=
  conflict_iff check_f2f61df2a5ee_16 e
example : tests check_f2f61df2a5ee_16 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第十三条（节选）　禁止在岸滩弃置、堆放和处理海产品相关垃圾。
直接禁止行为
-/
def check_0afc9aad1b2a_13 : Rule := ⟨.direct, "", "", "在岸滩弃置、堆放和处理海产品相关垃圾"⟩
theorem rule_0afc9aad1b2a_13 (e : Evidence) :
    review check_0afc9aad1b2a_13 e = .conflict ↔ conflictFacts check_0afc9aad1b2a_13 e :=
  conflict_iff check_0afc9aad1b2a_13 e
example : tests check_0afc9aad1b2a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第十三条（节选）　在自然岸线保护范围内，禁止改变自然岸线属性的行为。
直接禁止行为
-/
def check_dde4cba85065_13 : Rule := ⟨.direct, "在自然岸线保护范围内，", "", "改变自然岸线属性的行为"⟩
theorem rule_dde4cba85065_13 (e : Evidence) :
    review check_dde4cba85065_13 e = .conflict ↔ conflictFacts check_dde4cba85065_13 e :=
  conflict_iff check_dde4cba85065_13 e
example : tests check_dde4cba85065_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第十六条（节选）　禁养区内禁止各类水产养殖活动。
直接禁止行为
-/
def check_dde4cba85065_16 : Rule := ⟨.direct, "禁养区内", "", "各类水产养殖活动"⟩
theorem rule_dde4cba85065_16 (e : Evidence) :
    review check_dde4cba85065_16 e = .conflict ↔ conflictFacts check_dde4cba85065_16 e :=
  conflict_iff check_dde4cba85065_16 e
example : tests check_dde4cba85065_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第十七条（节选）　海岸带范围内禁止新建、改建、扩建畜禽规模养殖场、养殖小区。
直接禁止行为
-/
def check_dde4cba85065_17 : Rule := ⟨.direct, "海岸带范围内", "", "新建、改建、扩建畜禽规模养殖场、养殖小区"⟩
theorem rule_dde4cba85065_17 (e : Evidence) :
    review check_dde4cba85065_17 e = .conflict ↔ conflictFacts check_dde4cba85065_17 e :=
  conflict_iff check_dde4cba85065_17 e
example : tests check_dde4cba85065_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第二十六条（节选）　在雨污分流区域禁止雨污管网混接。
直接禁止行为
-/
def check_dd01acd33b9b_26 : Rule := ⟨.direct, "在雨污分流区域", "", "雨污管网混接"⟩
theorem rule_dd01acd33b9b_26 (e : Evidence) :
    review check_dd01acd33b9b_26 e = .conflict ↔ conflictFacts check_dd01acd33b9b_26 e :=
  conflict_iff check_dd01acd33b9b_26 e
example : tests check_dd01acd33b9b_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第三十一条（节选）　防城江干流两岸外侧水平外延二百米、支流两岸外侧水平外延一百米、水库设计洪水水位线外延二百米的陆域范围内为畜禽养殖禁养区，畜禽养殖场、养殖小区、养殖专业户不得在禁养区内从事养殖活动。
直接禁止行为
-/
def check_dd01acd33b9b_31 : Rule := ⟨.direct, "防城江干流两岸外侧水平外延二百米、支流两岸外侧水平外延一百米、水库设计洪水水位线外延二百米的陆域范围内为畜禽养殖禁养区，畜禽养殖场、养殖小区、养殖专业户", "", "在禁养区内从事养殖活动"⟩
theorem rule_dd01acd33b9b_31 (e : Evidence) :
    review check_dd01acd33b9b_31 e = .conflict ↔ conflictFacts check_dd01acd33b9b_31 e :=
  conflict_iff check_dd01acd33b9b_31 e
example : tests check_dd01acd33b9b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第三十四条（节选）　禁止在河道、水库消落区种植农作物。
直接禁止行为
-/
def check_dd01acd33b9b_34 : Rule := ⟨.direct, "", "", "在河道、水库消落区种植农作物"⟩
theorem rule_dd01acd33b9b_34 (e : Evidence) :
    review check_dd01acd33b9b_34 e = .conflict ↔ conflictFacts check_dd01acd33b9b_34 e :=
  conflict_iff check_dd01acd33b9b_34 e
example : tests check_dd01acd33b9b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
