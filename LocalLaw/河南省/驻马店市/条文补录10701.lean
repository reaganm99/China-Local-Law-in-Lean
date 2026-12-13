import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第三十条（节选）　中小学校幼儿园应当成立膳食监督家长委员会，保障家长参与学校餐饮管理重大事项的监督管理。
主语或事项与履行记录
-/
def check_1074fba9df06_30 : Rule :=
  ⟨"中小学校幼儿园", .subject, "应当成立膳食监督家长委员会，保障家长参与学校餐饮管理重大事项的监督管理"⟩
theorem rule_1074fba9df06_30 (e : Evidence) :
    review check_1074fba9df06_30 e = .supports ↔ e.scope check_1074fba9df06_30.lead = .yes ∧
      e.subject check_1074fba9df06_30.lead = .yes ∧ frameMatches check_1074fba9df06_30 e = .yes ∧ e.excepted = .no ∧
      found check_1074fba9df06_30 e true = true ∧ found check_1074fba9df06_30 e false = false :=
  support_iff check_1074fba9df06_30 e
example : tests check_1074fba9df06_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三十四条（节选）　注册水表在安装前应当经法定计量检定机构检定合格。
主语或事项与履行记录
-/
def check_065526bfbc6a_34 : Rule :=
  ⟨"注册水表在安装前", .subject, "应当经法定计量检定机构检定合格"⟩
theorem rule_065526bfbc6a_34 (e : Evidence) :
    review check_065526bfbc6a_34 e = .supports ↔ e.scope check_065526bfbc6a_34.lead = .yes ∧
      e.subject check_065526bfbc6a_34.lead = .yes ∧ frameMatches check_065526bfbc6a_34 e = .yes ∧ e.excepted = .no ∧
      found check_065526bfbc6a_34 e true = true ∧ found check_065526bfbc6a_34 e false = false :=
  support_iff check_065526bfbc6a_34 e
example : tests check_065526bfbc6a_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
