import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第十五条（节选）　禁止制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息。
直接禁止行为
-/
def check_5ecfb808a05d_15 : Rule := ⟨.direct, "", "", "制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息"⟩
theorem rule_5ecfb808a05d_15 (e : Evidence) :
    review check_5ecfb808a05d_15 e = .conflict ↔ conflictFacts check_5ecfb808a05d_15 e :=
  conflict_iff check_5ecfb808a05d_15 e
example : tests check_5ecfb808a05d_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
