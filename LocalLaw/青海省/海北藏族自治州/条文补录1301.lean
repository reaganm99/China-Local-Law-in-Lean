import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第十三条（节选）　未依法进行环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_5f7d6001e15f_13 : Rule := ⟨.direct, "未依法进行环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_5f7d6001e15f_13 (e : Evidence) :
    review check_5f7d6001e15f_13 e = .conflict ↔ conflictFacts check_5f7d6001e15f_13 e :=
  conflict_iff check_5f7d6001e15f_13 e
example : tests check_5f7d6001e15f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十五条（节选）　严禁借生态修复、地质灾害防治、消除安全隐患等名义非法采矿。
直接禁止行为
-/
def check_5f7d6001e15f_25 : Rule := ⟨.direct, "", "", "借生态修复、地质灾害防治、消除安全隐患等名义非法采矿"⟩
theorem rule_5f7d6001e15f_25 (e : Evidence) :
    review check_5f7d6001e15f_25 e = .conflict ↔ conflictFacts check_5f7d6001e15f_25 e :=
  conflict_iff check_5f7d6001e15f_25 e
example : tests check_5f7d6001e15f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
