import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第三条（节选）　禁止任何组织或个人侵占、破坏矿产资源。
直接禁止行为
-/
def check_6360480652f7_3 : Rule := ⟨.direct, "", "", "任何组织或个人侵占、破坏矿产资源"⟩
theorem rule_6360480652f7_3 (e : Evidence) :
    review check_6360480652f7_3 e = .conflict ↔ conflictFacts check_6360480652f7_3 e :=
  conflict_iff check_6360480652f7_3 e
example : tests check_6360480652f7_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二十四条（节选）　贾鲁河保护管理区域内不得擅自新建、改建、扩建建（构）筑物或者其他建设工程项目。
擅自行为限制
-/
def check_630ed554cab9_24 : Rule := ⟨.unilateral, "贾鲁河保护管理区域内", "擅自", "新建、改建、扩建建（构）筑物或者其他建设工程项目"⟩
theorem rule_630ed554cab9_24 (e : Evidence) :
    review check_630ed554cab9_24 e = .conflict ↔ conflictFacts check_630ed554cab9_24 e :=
  conflict_iff check_630ed554cab9_24 e
example : tests check_630ed554cab9_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
