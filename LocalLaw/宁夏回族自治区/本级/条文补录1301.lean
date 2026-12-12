import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第十六条（节选）　禁止在黄河干支流岸线一定范围内新建、扩建化工工业园区和化工项目。
直接禁止行为
-/
def check_14ccc0c73646_16 : Rule := ⟨.direct, "", "", "在黄河干支流岸线一定范围内新建、扩建化工工业园区和化工项目"⟩
theorem rule_14ccc0c73646_16 (e : Evidence) :
    review check_14ccc0c73646_16 e = .conflict ↔ conflictFacts check_14ccc0c73646_16 e :=
  conflict_iff check_14ccc0c73646_16 e
example : tests check_14ccc0c73646_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第七十六条（节选）　社会救助资金实行专项管理、分账核算、专款专用，任何单位或者个人不得挤占、挪用。
直接禁止行为
-/
def check_719fa6e5c2d3_76 : Rule := ⟨.direct, "社会救助资金实行专项管理、分账核算、专款专用，任何单位或者个人", "", "挤占、挪用"⟩
theorem rule_719fa6e5c2d3_76 (e : Evidence) :
    review check_719fa6e5c2d3_76 e = .conflict ↔ conflictFacts check_719fa6e5c2d3_76 e :=
  conflict_iff check_719fa6e5c2d3_76 e
example : tests check_719fa6e5c2d3_76 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
