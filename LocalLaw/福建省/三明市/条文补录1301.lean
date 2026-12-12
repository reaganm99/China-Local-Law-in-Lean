import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文节选
第七条（节选）　禁止在种子生产基地及其周边从事种植与种子亲本花期间隔小于二十五日的其他水稻品种等对种子生产有害的活动。
直接禁止行为
-/
def check_a9d9939181bd_7 : Rule := ⟨.direct, "", "", "在种子生产基地及其周边从事种植与种子亲本花期间隔小于二十五日的其他水稻品种等对种子生产有害的活动"⟩
theorem rule_a9d9939181bd_7 (e : Evidence) :
    review check_a9d9939181bd_7 e = .conflict ↔ conflictFacts check_a9d9939181bd_7 e :=
  conflict_iff check_a9d9939181bd_7 e
example : tests check_a9d9939181bd_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第十六条（节选）　历史地段内的建设活动不得改变传统风貌。
直接禁止行为
-/
def check_f75aaeb10db0_16 : Rule := ⟨.direct, "历史地段内的建设活动", "", "改变传统风貌"⟩
theorem rule_f75aaeb10db0_16 (e : Evidence) :
    review check_f75aaeb10db0_16 e = .conflict ↔ conflictFacts check_f75aaeb10db0_16 e :=
  conflict_iff check_f75aaeb10db0_16 e
example : tests check_f75aaeb10db0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第十八条（节选）　严格保护历史城区内炉峰山等山体自然风貌，不得随意开挖山体、砍伐树木。
直接禁止行为
-/
def check_f75aaeb10db0_18 : Rule := ⟨.direct, "严格保护历史城区内炉峰山等山体自然风貌，", "", "随意开挖山体、砍伐树木"⟩
theorem rule_f75aaeb10db0_18 (e : Evidence) :
    review check_f75aaeb10db0_18 e = .conflict ↔ conflictFacts check_f75aaeb10db0_18 e :=
  conflict_iff check_f75aaeb10db0_18 e
example : tests check_f75aaeb10db0_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
