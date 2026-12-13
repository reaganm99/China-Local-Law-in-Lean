import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第三条（节选）　禁止任何组织或者个人用任何手段侵占或者破坏河道砂石资源。
直接禁止行为
-/
def check_7414f8ad09ff_3 : Rule := ⟨.direct, "", "", "任何组织或者个人用任何手段侵占或者破坏河道砂石资源"⟩
theorem rule_7414f8ad09ff_3 (e : Evidence) :
    review check_7414f8ad09ff_3 e = .conflict ↔ conflictFacts check_7414f8ad09ff_3 e :=
  conflict_iff check_7414f8ad09ff_3 e
example : tests check_7414f8ad09ff_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第九条（节选）　禁止拼装电动自行车。
直接禁止行为
-/
def check_f06651661462_9 : Rule := ⟨.direct, "", "", "拼装电动自行车"⟩
theorem rule_f06651661462_9 (e : Evidence) :
    review check_f06651661462_9 e = .conflict ↔ conflictFacts check_f06651661462_9 e :=
  conflict_iff check_f06651661462_9 e
example : tests check_f06651661462_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
