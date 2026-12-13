import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第十九条（节选）　新建住宅小区用水应当一户一表、水表出户、计量到户，实行智能化计量管理；已建项目应当按照有关规范要求逐步进行改造。
义务和义务分句分别核对
-/
def check_f50b929bac03_19 : Rule :=
  ⟨⟨"新建住宅小区用水", .duty, "一户一表、水表出户、计量到户，实行智能化计量管理"⟩, ⟨"已建项目", .duty, "按照有关规范要求逐步进行改造"⟩⟩
theorem rule_f50b929bac03_19 (a b : Evidence) :
    verified check_f50b929bac03_19.first a (review check_f50b929bac03_19 a b).1 ∧
    verified check_f50b929bac03_19.second b (review check_f50b929bac03_19 a b).2 :=
  verified_pair check_f50b929bac03_19 a b
example : tests check_f50b929bac03_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十条（节选）　个人账户余额可以转移使用；无法转移的，其余额应当退还本人。
选项和义务分句分别核对
-/
def check_42f4603e0bfc_20 : Rule :=
  ⟨⟨"个人账户余额", .option, "转移使用"⟩, ⟨"无法转移的，其余额", .duty, "退还本人"⟩⟩
theorem rule_42f4603e0bfc_20 (a b : Evidence) :
    verified check_42f4603e0bfc_20.first a (review check_42f4603e0bfc_20 a b).1 ∧
    verified check_42f4603e0bfc_20.second b (review check_42f4603e0bfc_20 a b).2 :=
  verified_pair check_42f4603e0bfc_20 a b
example : tests check_42f4603e0bfc_20 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第二十三条（节选）　县级以上税务机关可以根据有利于税收控管和方便纳税的原则，按照国家有关规定委托有关单位和个人代征零星分散和异地缴纳的税收，并应当对委托代征业务进行监督、管理和检查。
选项和义务分句分别核对
-/
def check_4aad6caace83_23 : Rule :=
  ⟨⟨"县级以上税务机关", .option, "根据有利于税收控管和方便纳税的原则，按照国家有关规定委托有关单位和个人代征零星分散和异地缴纳的税收"⟩, ⟨"并", .duty, "对委托代征业务进行监督、管理和检查"⟩⟩
theorem rule_4aad6caace83_23 (a b : Evidence) :
    verified check_4aad6caace83_23.first a (review check_4aad6caace83_23 a b).1 ∧
    verified check_4aad6caace83_23.second b (review check_4aad6caace83_23 a b).2 :=
  verified_pair check_4aad6caace83_23 a b
example : tests check_4aad6caace83_23 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
