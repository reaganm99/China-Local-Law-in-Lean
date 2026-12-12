import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第十条（节选）　禁止将规划建设和投入使用的停车场改作他用。
直接禁止行为
-/
def check_7e1e9b627027_10 : Rule := ⟨.direct, "", "", "将规划建设和投入使用的停车场改作他用"⟩
theorem rule_7e1e9b627027_10 (e : Evidence) :
    review check_7e1e9b627027_10 e = .conflict ↔ conflictFacts check_7e1e9b627027_10 e :=
  conflict_iff check_7e1e9b627027_10 e
example : tests check_7e1e9b627027_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第十八条（节选）　新建、改建、扩建的建筑物、构筑物，不得违反规定在临街立面设置遮阳雨篷或者吊挂空调室外机及其他有碍市容的物品。
直接禁止行为
-/
def check_7e1e9b627027_18 : Rule := ⟨.direct, "新建、改建、扩建的建筑物、构筑物，", "", "违反规定在临街立面设置遮阳雨篷或者吊挂空调室外机及其他有碍市容的物品"⟩
theorem rule_7e1e9b627027_18 (e : Evidence) :
    review check_7e1e9b627027_18 e = .conflict ↔ conflictFacts check_7e1e9b627027_18 e :=
  conflict_iff check_7e1e9b627027_18 e
example : tests check_7e1e9b627027_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第三十条（节选）　拒不改正的，车辆不得上道路行驶。
直接禁止行为
-/
def check_fa9499f38c15_30 : Rule := ⟨.direct, "拒不改正的，车辆", "", "上道路行驶"⟩
theorem rule_fa9499f38c15_30 (e : Evidence) :
    review check_fa9499f38c15_30 e = .conflict ↔ conflictFacts check_fa9499f38c15_30 e :=
  conflict_iff check_fa9499f38c15_30 e
example : tests check_fa9499f38c15_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
