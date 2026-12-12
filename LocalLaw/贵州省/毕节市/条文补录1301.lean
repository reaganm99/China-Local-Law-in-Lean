import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第二十一条（节选）　禁止携带大型犬只、烈性犬只进入城市公园和广场。
直接禁止行为
-/
def check_04dc8b47d38f_21 : Rule := ⟨.direct, "", "", "携带大型犬只、烈性犬只进入城市公园和广场"⟩
theorem rule_04dc8b47d38f_21 (e : Evidence) :
    review check_04dc8b47d38f_21 e = .conflict ↔ conflictFacts check_04dc8b47d38f_21 e :=
  conflict_iff check_04dc8b47d38f_21 e
example : tests check_04dc8b47d38f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第三十五条（节选）　风景名胜区门票统一印制和管理，禁止伪造、变造、倒卖风景名胜区门票。
直接禁止行为
-/
def check_8682d7e20e7c_35 : Rule := ⟨.direct, "风景名胜区门票统一印制和管理，", "", "伪造、变造、倒卖风景名胜区门票"⟩
theorem rule_8682d7e20e7c_35 (e : Evidence) :
    review check_8682d7e20e7c_35 e = .conflict ↔ conflictFacts check_8682d7e20e7c_35 e :=
  conflict_iff check_8682d7e20e7c_35 e
example : tests check_8682d7e20e7c_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第十八条（节选）　任何单位和个人未经批准不得在景区内开展经营活动。
须事先取得批准
-/
def check_cf28c853c3ef_18 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "在景区内开展经营活动"⟩
theorem rule_cf28c853c3ef_18 (e : Evidence) :
    review check_cf28c853c3ef_18 e = .conflict ↔ conflictFacts check_cf28c853c3ef_18 e :=
  conflict_iff check_cf28c853c3ef_18 e
example : tests check_cf28c853c3ef_18 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
