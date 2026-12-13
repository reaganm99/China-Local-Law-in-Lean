import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十六条（节选）　取得互联网宗教信息服务许可的互联网信息传播平台，应当落实网络实名制，并与平台注册用户签订协议，核验注册用户真实身份信息，加强注册用户管理。
主语或事项与履行记录
-/
def check_72b689561d53_46 : Rule :=
  ⟨"取得互联网宗教信息服务许可的互联网信息传播平台，", .subject, "应当落实网络实名制，并与平台注册用户签订协议，核验注册用户真实身份信息，加强注册用户管理"⟩
theorem rule_72b689561d53_46 (e : Evidence) :
    review check_72b689561d53_46 e = .supports ↔ e.scope check_72b689561d53_46.lead = .yes ∧
      e.subject check_72b689561d53_46.lead = .yes ∧ frameMatches check_72b689561d53_46 e = .yes ∧ e.excepted = .no ∧
      found check_72b689561d53_46 e true = true ∧ found check_72b689561d53_46 e false = false :=
  support_iff check_72b689561d53_46 e
example : tests check_72b689561d53_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
