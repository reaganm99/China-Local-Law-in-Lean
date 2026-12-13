import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三十四条（节选）　禁止在城市建成区燃放孔明灯等携带明火且不可控制的空中飘移物。
直接禁止行为
-/
def check_c61207ddad50_34 : Rule := ⟨.direct, "", "", "在城市建成区燃放孔明灯等携带明火且不可控制的空中飘移物"⟩
theorem rule_c61207ddad50_34 (e : Evidence) :
    review check_c61207ddad50_34 e = .conflict ↔ conflictFacts check_c61207ddad50_34 e :=
  conflict_iff check_c61207ddad50_34 e
example : tests check_c61207ddad50_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第十二条（节选）　不得将林地、湿地、河道滩地、采矿沉陷区及25度以上坡耕地规划为高标准粮田。
直接禁止行为
-/
def check_5a858afb2679_12 : Rule := ⟨.direct, "", "", "将林地、湿地、河道滩地、采矿沉陷区及25度以上坡耕地规划为高标准粮田"⟩
theorem rule_5a858afb2679_12 (e : Evidence) :
    review check_5a858afb2679_12 e = .conflict ↔ conflictFacts check_5a858afb2679_12 e :=
  conflict_iff check_5a858afb2679_12 e
example : tests check_5a858afb2679_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
