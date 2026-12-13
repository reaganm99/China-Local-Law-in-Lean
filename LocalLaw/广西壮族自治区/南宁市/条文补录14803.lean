import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第十七条（节选）　禁止销售、燃放孔明灯等产生或者使用明火且不可控制的空中漂移物。
直接禁止行为
-/
def check_4ce3e9d15f02_17 : Rule := ⟨.direct, "", "", "销售、燃放孔明灯等产生或者使用明火且不可控制的空中漂移物"⟩
theorem rule_4ce3e9d15f02_17 (e : Evidence) :
    review check_4ce3e9d15f02_17 e = .conflict ↔ conflictFacts check_4ce3e9d15f02_17 e :=
  conflict_iff check_4ce3e9d15f02_17 e
example : tests check_4ce3e9d15f02_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第二十条（节选）　室内公共场所、室内公共办公场所和公共交通工具内禁止吸烟（包括电子烟）。
直接禁止行为
-/
def check_5c3f6b84805c_20 : Rule := ⟨.direct, "室内公共场所、室内公共办公场所和公共交通工具内", "", "吸烟（包括电子烟）"⟩
theorem rule_5c3f6b84805c_20 (e : Evidence) :
    review check_5c3f6b84805c_20 e = .conflict ↔ conflictFacts check_5c3f6b84805c_20 e :=
  conflict_iff check_5c3f6b84805c_20 e
example : tests check_5c3f6b84805c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
