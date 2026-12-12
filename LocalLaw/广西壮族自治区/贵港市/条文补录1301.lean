import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第十四条（节选）　禁止在生态园内新建、改建、扩建、翻修坟墓。
直接禁止行为
-/
def check_75bb43cd6416_14 : Rule := ⟨.direct, "", "", "在生态园内新建、改建、扩建、翻修坟墓"⟩
theorem rule_75bb43cd6416_14 (e : Evidence) :
    review check_75bb43cd6416_14 e = .conflict ↔ conflictFacts check_75bb43cd6416_14 e :=
  conflict_iff check_75bb43cd6416_14 e
example : tests check_75bb43cd6416_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第十七条（节选）　严格保护生态园内的山体，不得开山、采矿、采石、挖砂、工程取土、非法弃土。
直接禁止行为
-/
def check_75bb43cd6416_17 : Rule := ⟨.direct, "严格保护生态园内的山体，", "", "开山、采矿、采石、挖砂、工程取土、非法弃土"⟩
theorem rule_75bb43cd6416_17 (e : Evidence) :
    review check_75bb43cd6416_17 e = .conflict ↔ conflictFacts check_75bb43cd6416_17 e :=
  conflict_iff check_75bb43cd6416_17 e
example : tests check_75bb43cd6416_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第二十六条（节选）　禁止每日的十二时至十四时三十分和二十二时至次日六时在生态园开展使用乐器或者扬声设备的唱歌、跳舞、健身等活动。
直接禁止行为
-/
def check_75bb43cd6416_26 : Rule := ⟨.direct, "", "", "每日的十二时至十四时三十分和二十二时至次日六时在生态园开展使用乐器或者扬声设备的唱歌、跳舞、健身等活动"⟩
theorem rule_75bb43cd6416_26 (e : Evidence) :
    review check_75bb43cd6416_26 e = .conflict ↔ conflictFacts check_75bb43cd6416_26 e :=
  conflict_iff check_75bb43cd6416_26 e
example : tests check_75bb43cd6416_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第十八条（节选）　在鹏山保护范围内禁止新种速生桉树等轮伐期不足十年的用材林。
直接禁止行为
-/
def check_9010004980d3_18 : Rule := ⟨.direct, "在鹏山保护范围内", "", "新种速生桉树等轮伐期不足十年的用材林"⟩
theorem rule_9010004980d3_18 (e : Evidence) :
    review check_9010004980d3_18 e = .conflict ↔ conflictFacts check_9010004980d3_18 e :=
  conflict_iff check_9010004980d3_18 e
example : tests check_9010004980d3_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第二十条（节选）　严格保护鹏山保护范围内的水资源，任何单位和个人不得擅自以围、填、堵、截、引等方式破坏水环境的自然状态。
擅自行为限制
-/
def check_9010004980d3_20 : Rule := ⟨.unilateral, "严格保护鹏山保护范围内的水资源，任何单位和个人", "擅自", "以围、填、堵、截、引等方式破坏水环境的自然状态"⟩
theorem rule_9010004980d3_20 (e : Evidence) :
    review check_9010004980d3_20 e = .conflict ↔ conflictFacts check_9010004980d3_20 e :=
  conflict_iff check_9010004980d3_20 e
example : tests check_9010004980d3_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第三十条（节选）　在鹏山旅游景区内，禁止修建破坏景观、妨碍游览的建（构）筑物或者与景观和游览无关的工程项目。
直接禁止行为
-/
def check_9010004980d3_30 : Rule := ⟨.direct, "在鹏山旅游景区内，", "", "修建破坏景观、妨碍游览的建（构）筑物或者与景观和游览无关的工程项目"⟩
theorem rule_9010004980d3_30 (e : Evidence) :
    review check_9010004980d3_30 e = .conflict ↔ conflictFacts check_9010004980d3_30 e :=
  conflict_iff check_9010004980d3_30 e
example : tests check_9010004980d3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
