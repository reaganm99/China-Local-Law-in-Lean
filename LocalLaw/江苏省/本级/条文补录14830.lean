import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第三十三条（节选）　禁止稀释排放污水。
直接禁止行为
-/
def check_d9f6219c5c9a_33 : Rule := ⟨.direct, "", "", "稀释排放污水"⟩
theorem rule_d9f6219c5c9a_33 (e : Evidence) :
    review check_d9f6219c5c9a_33 e = .conflict ↔ conflictFacts check_d9f6219c5c9a_33 e :=
  conflict_iff check_d9f6219c5c9a_33 e
example : tests check_d9f6219c5c9a_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十九条（节选）　禁止任何单位和个人在高速公路上从事经营性修车活动。
直接禁止行为
-/
def check_c88e4faede7c_39 : Rule := ⟨.direct, "", "", "任何单位和个人在高速公路上从事经营性修车活动"⟩
theorem rule_c88e4faede7c_39 (e : Evidence) :
    review check_c88e4faede7c_39 e = .conflict ↔ conflictFacts check_c88e4faede7c_39 e :=
  conflict_iff check_c88e4faede7c_39 e
example : tests check_c88e4faede7c_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
