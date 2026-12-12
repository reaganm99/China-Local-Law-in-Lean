import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二十一条（节选）　严禁未批先建、越权审批、批建不符。
直接禁止行为
-/
def check_619024c77c1d_21 : Rule := ⟨.direct, "", "", "未批先建、越权审批、批建不符"⟩
theorem rule_619024c77c1d_21 (e : Evidence) :
    review check_619024c77c1d_21 e = .conflict ↔ conflictFacts check_619024c77c1d_21 e :=
  conflict_iff check_619024c77c1d_21 e
example : tests check_619024c77c1d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第十七条（节选）　在地表水集中式饮用水水源准保护区内，禁止新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_d30f74bd1776_17 : Rule := ⟨.direct, "在地表水集中式饮用水水源准保护区内，", "", "新建、扩建对水体污染严重的建设项目"⟩
theorem rule_d30f74bd1776_17 (e : Evidence) :
    review check_d30f74bd1776_17 e = .conflict ↔ conflictFacts check_d30f74bd1776_17 e :=
  conflict_iff check_d30f74bd1776_17 e
example : tests check_d30f74bd1776_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
