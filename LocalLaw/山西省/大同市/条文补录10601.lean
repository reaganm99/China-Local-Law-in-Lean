import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第四条（节选）　在市人民代表大会闭会期间，市人大常委会主任因健康情况不能工作或者缺位的时候，由市人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止。
明列事项的承办核对
-/
def check_9fe493ce44e8_4 : Rule :=
  ⟨"在市人民代表大会闭会期间，市人大常委会主任因健康情况不能工作或者缺位的时候", .matter, "市人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止"⟩
theorem rule_9fe493ce44e8_4 (e : Evidence) :
    review check_9fe493ce44e8_4 e = .recorded ↔ e.scope check_9fe493ce44e8_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9fe493ce44e8_4 e = .yes ∧ e.office check_9fe493ce44e8_4.handling = .yes ∧
      e.action check_9fe493ce44e8_4.handling = .yes :=
  recorded_iff check_9fe493ce44e8_4 e
example : tests check_9fe493ce44e8_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第三十五条（节选）　已经常务委员会会议审议的地方性法规案，搁置审议满两年的，由主任会议向常务委员会报告，该地方性法规案终止审议。
明示前提的承办核对
-/
def check_96651660d287_35 : Rule :=
  ⟨"已经常务委员会会议审议的地方性法规案，搁置审议满两年的", .ifCase, "主任会议向常务委员会报告，该地方性法规案终止审议"⟩
theorem rule_96651660d287_35 (e : Evidence) :
    review check_96651660d287_35 e = .recorded ↔ e.scope check_96651660d287_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_96651660d287_35 e = .yes ∧ e.office check_96651660d287_35.handling = .yes ∧
      e.action check_96651660d287_35.handling = .yes :=
  recorded_iff check_96651660d287_35 e
example : tests check_96651660d287_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第六条（节选）　物业管理区域内业主人数较少且经全体业主一致同意，决定不成立业主大会的，由全体业主共同履行业主大会和业主委员会职责。
明示前提的承办核对
-/
def check_e3545483c009_6 : Rule :=
  ⟨"物业管理区域内业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "全体业主共同履行业主大会和业主委员会职责"⟩
theorem rule_e3545483c009_6 (e : Evidence) :
    review check_e3545483c009_6 e = .recorded ↔ e.scope check_e3545483c009_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e3545483c009_6 e = .yes ∧ e.office check_e3545483c009_6.handling = .yes ∧
      e.action check_e3545483c009_6.handling = .yes :=
  recorded_iff check_e3545483c009_6 e
example : tests check_e3545483c009_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
