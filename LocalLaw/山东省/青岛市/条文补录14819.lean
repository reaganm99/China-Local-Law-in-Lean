import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十三条（节选）　禁止在浮山和太平山公园内建造坟墓。
直接禁止行为
-/
def check_a10912f5ae98_13 : Rule := ⟨.direct, "", "", "在浮山和太平山公园内建造坟墓"⟩
theorem rule_a10912f5ae98_13 (e : Evidence) :
    review check_a10912f5ae98_13 e = .conflict ↔ conflictFacts check_a10912f5ae98_13 e :=
  conflict_iff check_a10912f5ae98_13 e
example : tests check_a10912f5ae98_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第二十六条（节选）　禁止以商业为目的的取水行为。
直接禁止行为
-/
def check_a10912f5ae98_26 : Rule := ⟨.direct, "", "", "以商业为目的的取水行为"⟩
theorem rule_a10912f5ae98_26 (e : Evidence) :
    review check_a10912f5ae98_26 e = .conflict ↔ conflictFacts check_a10912f5ae98_26 e :=
  conflict_iff check_a10912f5ae98_26 e
example : tests check_a10912f5ae98_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
