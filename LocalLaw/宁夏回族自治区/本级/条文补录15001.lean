import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十九条（节选）　获得互联网宗教信息服务行政许可的互联网信息传播平台，应当落实网络实名制，并与平台注册用户签订协议，核验注册用户真实身份信息。
主语或事项与履行记录
-/
def check_cb084507879e_49 : Rule :=
  ⟨"获得互联网宗教信息服务行政许可的互联网信息传播平台，", .subject, "应当落实网络实名制，并与平台注册用户签订协议，核验注册用户真实身份信息"⟩
theorem rule_cb084507879e_49 (e : Evidence) :
    review check_cb084507879e_49 e = .supports ↔ e.scope check_cb084507879e_49.lead = .yes ∧
      e.subject check_cb084507879e_49.lead = .yes ∧ frameMatches check_cb084507879e_49 e = .yes ∧ e.excepted = .no ∧
      found check_cb084507879e_49 e true = true ∧ found check_cb084507879e_49 e false = false :=
  support_iff check_cb084507879e_49 e
example : tests check_cb084507879e_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
