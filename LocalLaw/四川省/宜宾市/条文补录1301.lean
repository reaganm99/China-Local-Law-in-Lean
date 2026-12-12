import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第四十一条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_b4f1c5c264b9_41 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_b4f1c5c264b9_41 (e : Evidence) :
    review check_b4f1c5c264b9_41 e = .conflict ↔ conflictFacts check_b4f1c5c264b9_41 e :=
  conflict_iff check_b4f1c5c264b9_41 e
example : tests check_b4f1c5c264b9_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十三条（节选）　南广河流域实行严格的河道保护，禁止违法侵占河道水域。
直接禁止行为
-/
def check_3e0cae0666fa_13 : Rule := ⟨.direct, "南广河流域实行严格的河道保护，", "", "违法侵占河道水域"⟩
theorem rule_3e0cae0666fa_13 (e : Evidence) :
    review check_3e0cae0666fa_13 e = .conflict ↔ conflictFacts check_3e0cae0666fa_13 e :=
  conflict_iff check_3e0cae0666fa_13 e
example : tests check_3e0cae0666fa_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十四条（节选）　禁止违法利用、占用南广河干支流岸线。
直接禁止行为
-/
def check_3e0cae0666fa_14 : Rule := ⟨.direct, "", "", "违法利用、占用南广河干支流岸线"⟩
theorem rule_3e0cae0666fa_14 (e : Evidence) :
    review check_3e0cae0666fa_14 e = .conflict ↔ conflictFacts check_3e0cae0666fa_14 e :=
  conflict_iff check_3e0cae0666fa_14 e
example : tests check_3e0cae0666fa_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二十三条（节选）　禁止在南广河流域水生生物保护区进行生产性捕捞；
直接禁止行为
-/
def check_3e0cae0666fa_23 : Rule := ⟨.direct, "", "", "在南广河流域水生生物保护区进行生产性捕捞"⟩
theorem rule_3e0cae0666fa_23 (e : Evidence) :
    review check_3e0cae0666fa_23 e = .conflict ↔ conflictFacts check_3e0cae0666fa_23 e :=
  conflict_iff check_3e0cae0666fa_23 e
example : tests check_3e0cae0666fa_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二十四条（节选）　禁止在南广河流域开放水域养殖、投放外来物种或者其他非本地物种种质资源。
直接禁止行为
-/
def check_3e0cae0666fa_24 : Rule := ⟨.direct, "", "", "在南广河流域开放水域养殖、投放外来物种或者其他非本地物种种质资源"⟩
theorem rule_3e0cae0666fa_24 (e : Evidence) :
    review check_3e0cae0666fa_24 e = .conflict ↔ conflictFacts check_3e0cae0666fa_24 e :=
  conflict_iff check_3e0cae0666fa_24 e
example : tests check_3e0cae0666fa_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第三十一条（节选）　禁止在合规园区外新建、扩建钢铁、石化、化工、焦化、建材、有色金属、制浆造纸等高污染项目。
直接禁止行为
-/
def check_3e0cae0666fa_31 : Rule := ⟨.direct, "", "", "在合规园区外新建、扩建钢铁、石化、化工、焦化、建材、有色金属、制浆造纸等高污染项目"⟩
theorem rule_3e0cae0666fa_31 (e : Evidence) :
    review check_3e0cae0666fa_31 e = .conflict ↔ conflictFacts check_3e0cae0666fa_31 e :=
  conflict_iff check_3e0cae0666fa_31 e
example : tests check_3e0cae0666fa_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第三十四条（节选）　禁止将不符合农用标准和生态环境保护标准的固体废物、废水施入农田。
直接禁止行为
-/
def check_3e0cae0666fa_34 : Rule := ⟨.direct, "", "", "将不符合农用标准和生态环境保护标准的固体废物、废水施入农田"⟩
theorem rule_3e0cae0666fa_34 (e : Evidence) :
    review check_3e0cae0666fa_34 e = .conflict ↔ conflictFacts check_3e0cae0666fa_34 e :=
  conflict_iff check_3e0cae0666fa_34 e
example : tests check_3e0cae0666fa_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第三十七条（节选）　禁止擅自变更重点绿地的用地性质。
擅自行为限制
-/
def check_861b96fa9ff0_37 : Rule := ⟨.unilateral, "", "擅自", "变更重点绿地的用地性质"⟩
theorem rule_861b96fa9ff0_37 (e : Evidence) :
    review check_861b96fa9ff0_37 e = .conflict ↔ conflictFacts check_861b96fa9ff0_37 e :=
  conflict_iff check_861b96fa9ff0_37 e
example : tests check_861b96fa9ff0_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第二十条（节选）　按照规划建成的建筑物配建停车场、城镇公共停车场等机动车停车设施不得擅自停止使用或者挪作他用。
擅自行为限制
-/
def check_2cebf5a3fb07_20 : Rule := ⟨.unilateral, "按照规划建成的建筑物配建停车场、城镇公共停车场等机动车停车设施", "擅自", "停止使用或者挪作他用"⟩
theorem rule_2cebf5a3fb07_20 (e : Evidence) :
    review check_2cebf5a3fb07_20 e = .conflict ↔ conflictFacts check_2cebf5a3fb07_20 e :=
  conflict_iff check_2cebf5a3fb07_20 e
example : tests check_2cebf5a3fb07_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第十二条（节选）　电动自行车的废旧电池不得随意丢弃。
直接禁止行为
-/
def check_9c7c73fd3ca0_12 : Rule := ⟨.direct, "电动自行车的废旧电池", "", "随意丢弃"⟩
theorem rule_9c7c73fd3ca0_12 (e : Evidence) :
    review check_9c7c73fd3ca0_12 e = .conflict ↔ conflictFacts check_9c7c73fd3ca0_12 e :=
  conflict_iff check_9c7c73fd3ca0_12 e
example : tests check_9c7c73fd3ca0_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
