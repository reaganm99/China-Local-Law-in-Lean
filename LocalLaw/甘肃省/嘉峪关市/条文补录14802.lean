import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第二十八条（节选）　禁止在居民小区、商住楼内设立犬只养殖、销售、诊疗、展览、表演等场所。
直接禁止行为
-/
def check_16ad97ea7912_28 : Rule := ⟨.direct, "", "", "在居民小区、商住楼内设立犬只养殖、销售、诊疗、展览、表演等场所"⟩
theorem rule_16ad97ea7912_28 (e : Evidence) :
    review check_16ad97ea7912_28 e = .conflict ↔ conflictFacts check_16ad97ea7912_28 e :=
  conflict_iff check_16ad97ea7912_28 e
example : tests check_16ad97ea7912_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
