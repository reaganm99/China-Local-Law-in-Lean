import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第十七条（节选）　森林公园内禁止建造坟墓。
直接禁止行为
-/
def check_61a10b6a14ea_17 : Rule := ⟨.direct, "森林公园内", "", "建造坟墓"⟩
theorem rule_61a10b6a14ea_17 (e : Evidence) :
    review check_61a10b6a14ea_17 e = .conflict ↔ conflictFacts check_61a10b6a14ea_17 e :=
  conflict_iff check_61a10b6a14ea_17 e
example : tests check_61a10b6a14ea_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第十八条（节选）　森林公园内禁止采伐林木。
直接禁止行为
-/
def check_61a10b6a14ea_18 : Rule := ⟨.direct, "森林公园内", "", "采伐林木"⟩
theorem rule_61a10b6a14ea_18 (e : Evidence) :
    review check_61a10b6a14ea_18 e = .conflict ↔ conflictFacts check_61a10b6a14ea_18 e :=
  conflict_iff check_61a10b6a14ea_18 e
example : tests check_61a10b6a14ea_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第二十一条（节选）　森林公园内禁止使用燃煤锅炉。
直接禁止行为
-/
def check_61a10b6a14ea_21 : Rule := ⟨.direct, "森林公园内", "", "使用燃煤锅炉"⟩
theorem rule_61a10b6a14ea_21 (e : Evidence) :
    review check_61a10b6a14ea_21 e = .conflict ↔ conflictFacts check_61a10b6a14ea_21 e :=
  conflict_iff check_61a10b6a14ea_21 e
example : tests check_61a10b6a14ea_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第二十八条（节选）　在孙水河干流和白马水库管理范围内，禁止采砂、洗砂。
直接禁止行为
-/
def check_eda45f650239_28 : Rule := ⟨.direct, "在孙水河干流和白马水库管理范围内，", "", "采砂、洗砂"⟩
theorem rule_eda45f650239_28 (e : Evidence) :
    review check_eda45f650239_28 e = .conflict ↔ conflictFacts check_eda45f650239_28 e :=
  conflict_iff check_eda45f650239_28 e
example : tests check_eda45f650239_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第十七条（节选）　在限养区、适养区内，不得擅自新建、扩建、改建畜禽养殖场、养殖小区。
擅自行为限制
-/
def check_38abec50d712_17 : Rule := ⟨.unilateral, "在限养区、适养区内，", "擅自", "新建、扩建、改建畜禽养殖场、养殖小区"⟩
theorem rule_38abec50d712_17 (e : Evidence) :
    review check_38abec50d712_17 e = .conflict ↔ conflictFacts check_38abec50d712_17 e :=
  conflict_iff check_38abec50d712_17 e
example : tests check_38abec50d712_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第十九条（节选）　禁止向水体排放、弃置船舶污染物和废弃物。
直接禁止行为
-/
def check_38abec50d712_19 : Rule := ⟨.direct, "", "", "向水体排放、弃置船舶污染物和废弃物"⟩
theorem rule_38abec50d712_19 (e : Evidence) :
    review check_38abec50d712_19 e = .conflict ↔ conflictFacts check_38abec50d712_19 e :=
  conflict_iff check_38abec50d712_19 e
example : tests check_38abec50d712_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十条（节选）　资江干流和支流水域上不得经营餐饮业。
直接禁止行为
-/
def check_38abec50d712_20 : Rule := ⟨.direct, "资江干流和支流水域上", "", "经营餐饮业"⟩
theorem rule_38abec50d712_20 (e : Evidence) :
    review check_38abec50d712_20 e = .conflict ↔ conflictFacts check_38abec50d712_20 e :=
  conflict_iff check_38abec50d712_20 e
example : tests check_38abec50d712_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十八条（节选）　禁止在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动。
直接禁止行为
-/
def check_38abec50d712_28 : Rule := ⟨.direct, "", "", "在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动"⟩
theorem rule_38abec50d712_28 (e : Evidence) :
    review check_38abec50d712_28 e = .conflict ↔ conflictFacts check_38abec50d712_28 e :=
  conflict_iff check_38abec50d712_28 e
example : tests check_38abec50d712_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
