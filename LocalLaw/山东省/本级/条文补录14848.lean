import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第二十九条（节选）　禁止载客机动车辆进入台儿庄古城。
直接禁止行为
-/
def check_8da92f8a6530_29 : Rule := ⟨.direct, "", "", "载客机动车辆进入台儿庄古城"⟩
theorem rule_8da92f8a6530_29 (e : Evidence) :
    review check_8da92f8a6530_29 e = .conflict ↔ conflictFacts check_8da92f8a6530_29 e :=
  conflict_iff check_8da92f8a6530_29 e
example : tests check_8da92f8a6530_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十八条（节选）　开标后，招标人不得对评标方法和标准以及招标项目规模等实质性要件作出更改；
直接禁止行为
-/
def check_6abcebca8cd5_28 : Rule := ⟨.direct, "开标后，招标人", "", "对评标方法和标准以及招标项目规模等实质性要件作出更改"⟩
theorem rule_6abcebca8cd5_28 (e : Evidence) :
    review check_6abcebca8cd5_28 e = .conflict ↔ conflictFacts check_6abcebca8cd5_28 e :=
  conflict_iff check_6abcebca8cd5_28 e
example : tests check_6abcebca8cd5_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
