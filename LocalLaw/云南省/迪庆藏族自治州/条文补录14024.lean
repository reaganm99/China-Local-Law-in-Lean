import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十五条（节选）　禁止在城市建成区内放养马、牛、羊、猪、犬等家畜。
直接禁止行为
-/
def check_1d9ccb0f1607_25 : Rule := ⟨.direct, "", "", "在城市建成区内放养马、牛、羊、猪、犬等家畜"⟩
theorem rule_1d9ccb0f1607_25 (e : Evidence) :
    review check_1d9ccb0f1607_25 e = .conflict ↔ conflictFacts check_1d9ccb0f1607_25 e :=
  conflict_iff check_1d9ccb0f1607_25 e
example : tests check_1d9ccb0f1607_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
