import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第二十三条（节选）　不得在双向通行宽度不足十二米或者单向通行宽度不足九米的道路双侧同时设置道路停车泊位。
直接禁止行为
-/
def check_bf1f06d0e7b9_23 : Rule := ⟨.direct, "", "", "在双向通行宽度不足十二米或者单向通行宽度不足九米的道路双侧同时设置道路停车泊位"⟩
theorem rule_bf1f06d0e7b9_23 (e : Evidence) :
    review check_bf1f06d0e7b9_23 e = .conflict ↔ conflictFacts check_bf1f06d0e7b9_23 e :=
  conflict_iff check_bf1f06d0e7b9_23 e
example : tests check_bf1f06d0e7b9_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十三条（节选）　禁止伪造、变造、买卖、转借职业资格证书和注册证。
直接禁止行为
-/
def check_b8ecd6139c28_13 : Rule := ⟨.direct, "", "", "伪造、变造、买卖、转借职业资格证书和注册证"⟩
theorem rule_b8ecd6139c28_13 (e : Evidence) :
    review check_b8ecd6139c28_13 e = .conflict ↔ conflictFacts check_b8ecd6139c28_13 e :=
  conflict_iff check_b8ecd6139c28_13 e
example : tests check_b8ecd6139c28_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
