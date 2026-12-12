import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文节选
第四条（节选）　业主大会会议不得就已公示议题以外的事项进行表决。
直接禁止行为
-/
def check_6ec543ecdfa1_4 : Rule := ⟨.direct, "业主大会会议", "", "就已公示议题以外的事项进行表决"⟩
theorem rule_6ec543ecdfa1_4 (e : Evidence) :
    review check_6ec543ecdfa1_4 e = .conflict ↔ conflictFacts check_6ec543ecdfa1_4 e :=
  conflict_iff check_6ec543ecdfa1_4 e
example : tests check_6ec543ecdfa1_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第十三条（节选）　经营快递业务的企业不得以任何理由强行向收件人收取约定以外的投递费用。
直接禁止行为
-/
def check_9aa399e23cf7_13 : Rule := ⟨.direct, "经营快递业务的企业", "", "以任何理由强行向收件人收取约定以外的投递费用"⟩
theorem rule_9aa399e23cf7_13 (e : Evidence) :
    review check_9aa399e23cf7_13 e = .conflict ↔ conflictFacts check_9aa399e23cf7_13 e :=
  conflict_iff check_9aa399e23cf7_13 e
example : tests check_9aa399e23cf7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第十六条（节选）　禁止占用小区出入通道停放车辆影响城市市容。
直接禁止行为
-/
def check_4aadcdb051c4_16 : Rule := ⟨.direct, "", "", "占用小区出入通道停放车辆影响城市市容"⟩
theorem rule_4aadcdb051c4_16 (e : Evidence) :
    review check_4aadcdb051c4_16 e = .conflict ↔ conflictFacts check_4aadcdb051c4_16 e :=
  conflict_iff check_4aadcdb051c4_16 e
example : tests check_4aadcdb051c4_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第二十九条（节选）　禁止将厨余垃圾直接排入城镇排水管网。
直接禁止行为
-/
def check_4aadcdb051c4_29 : Rule := ⟨.direct, "", "", "将厨余垃圾直接排入城镇排水管网"⟩
theorem rule_4aadcdb051c4_29 (e : Evidence) :
    review check_4aadcdb051c4_29 e = .conflict ↔ conflictFacts check_4aadcdb051c4_29 e :=
  conflict_iff check_4aadcdb051c4_29 e
example : tests check_4aadcdb051c4_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第二十一条（节选）　禁止在城市规划区内设立煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂石等易产生扬尘污染的经营性露天物料堆场。
直接禁止行为
-/
def check_0abd37a36a3b_21 : Rule := ⟨.direct, "", "", "在城市规划区内设立煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂石等易产生扬尘污染的经营性露天物料堆场"⟩
theorem rule_0abd37a36a3b_21 (e : Evidence) :
    review check_0abd37a36a3b_21 e = .conflict ↔ conflictFacts check_0abd37a36a3b_21 e :=
  conflict_iff check_0abd37a36a3b_21 e
example : tests check_0abd37a36a3b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第十六条（节选）　在村庄道路两侧的村民建房不得临近道路建设围墙、挡坎、陡坡等影响视线、减损有效路面的设施。
直接禁止行为
-/
def check_b4ed4de3f226_16 : Rule := ⟨.direct, "在村庄道路两侧的村民建房", "", "临近道路建设围墙、挡坎、陡坡等影响视线、减损有效路面的设施"⟩
theorem rule_b4ed4de3f226_16 (e : Evidence) :
    review check_b4ed4de3f226_16 e = .conflict ↔ conflictFacts check_b4ed4de3f226_16 e :=
  conflict_iff check_b4ed4de3f226_16 e
example : tests check_b4ed4de3f226_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文节选
第八条（节选）　禁止在柑橘种植过程中使用砷酸盐类物质脱酸增甜。
直接禁止行为
-/
def check_a863abc8dabb_8 : Rule := ⟨.direct, "", "", "在柑橘种植过程中使用砷酸盐类物质脱酸增甜"⟩
theorem rule_a863abc8dabb_8 (e : Evidence) :
    review check_a863abc8dabb_8 e = .conflict ↔ conflictFacts check_a863abc8dabb_8 e :=
  conflict_iff check_a863abc8dabb_8 e
example : tests check_a863abc8dabb_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
