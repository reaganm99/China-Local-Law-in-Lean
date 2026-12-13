import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十六条（节选）　鼓励所有权人将传统风貌建筑集中交由村（居）民委员会、村级农村集体经济组织、专业企业等单位管理，管理人可以按照相关规定对其进行活化利用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da5f5b2408cd_16 : Rule :=
  ⟨"鼓励所有权人将传统风貌建筑集中交由村（居）民委员会、村级农村集体经济组织、专业企业等单位管理", "管理人", "", "按照相关规定对其进行活化利用", .choice⟩
theorem rule_da5f5b2408cd_16 (e : Evidence) :
    review check_da5f5b2408cd_16 e = outcome check_da5f5b2408cd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_da5f5b2408cd_16.context = .yes ∧ e.party check_da5f5b2408cd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da5f5b2408cd_16.action = .yes ∧ qualification check_da5f5b2408cd_16 e = .yes :=
  review_iff check_da5f5b2408cd_16 e
example : tests check_da5f5b2408cd_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第二十条（节选）　举办大型焰火燃放活动的主办单位，应当按照燃放级别依法向市、县(市)公安部门提出申请，取得《焰火燃放许可证》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_394524b89665_20 : Rule :=
  ⟨"举办大型焰火燃放活动的主办单位，", "本分句依上下文确定的适用主体", "", "按照燃放级别依法向市、县(市)公安部门提出申请，取得《焰火燃放许可证》", .duty⟩
theorem rule_394524b89665_20 (e : Evidence) :
    review check_394524b89665_20 e = outcome check_394524b89665_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_394524b89665_20.context = .yes ∧ e.party check_394524b89665_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_394524b89665_20.action = .yes ∧ qualification check_394524b89665_20 e = .yes :=
  review_iff check_394524b89665_20 e
example : tests check_394524b89665_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
