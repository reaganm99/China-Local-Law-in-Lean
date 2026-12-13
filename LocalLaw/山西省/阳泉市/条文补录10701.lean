import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第十四条（节选）　市、县（区）人民政府住房和城乡建设行政主管部门应当公开选择商业银行作为专户管理银行，并签订专户管理协议，开设住宅专项维修资金专户。
主语或事项与履行记录
-/
def check_28d1f0f418bf_14 : Rule :=
  ⟨"市、县（区）人民政府住房和城乡建设行政主管部门", .subject, "应当公开选择商业银行作为专户管理银行，并签订专户管理协议，开设住宅专项维修资金专户"⟩
theorem rule_28d1f0f418bf_14 (e : Evidence) :
    review check_28d1f0f418bf_14 e = .supports ↔ e.scope check_28d1f0f418bf_14.lead = .yes ∧
      e.subject check_28d1f0f418bf_14.lead = .yes ∧ frameMatches check_28d1f0f418bf_14 e = .yes ∧ e.excepted = .no ∧
      found check_28d1f0f418bf_14 e true = true ∧ found check_28d1f0f418bf_14 e false = false :=
  support_iff check_28d1f0f418bf_14 e
example : tests check_28d1f0f418bf_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二十三条（节选）　常务委员会向市人民代表大会、主任会议向常务委员会、专门委员会向市人民代表大会或者其常务委员会提出的法规案，应当分别经常务委员会会议、主任会议、专门委员会全体会议讨论通过。
主语或事项与履行记录
-/
def check_88a1a68cbcbc_23 : Rule :=
  ⟨"常务委员会向市人民代表大会、主任会议向常务委员会、专门委员会向市人民代表大会或者其常务委员会提出的法规案，", .subject, "应当分别经常务委员会会议、主任会议、专门委员会全体会议讨论通过"⟩
theorem rule_88a1a68cbcbc_23 (e : Evidence) :
    review check_88a1a68cbcbc_23 e = .supports ↔ e.scope check_88a1a68cbcbc_23.lead = .yes ∧
      e.subject check_88a1a68cbcbc_23.lead = .yes ∧ frameMatches check_88a1a68cbcbc_23 e = .yes ∧ e.excepted = .no ∧
      found check_88a1a68cbcbc_23 e true = true ∧ found check_88a1a68cbcbc_23 e false = false :=
  support_iff check_88a1a68cbcbc_23 e
example : tests check_88a1a68cbcbc_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第十三条（节选）　智能网联汽车开展道路测试、示范应用和示范运营，应当按照规定配备安全员或者驾驶人。
主语或事项与履行记录
-/
def check_682d85304e29_13 : Rule :=
  ⟨"智能网联汽车开展道路测试、示范应用和示范运营，", .subject, "应当按照规定配备安全员或者驾驶人"⟩
theorem rule_682d85304e29_13 (e : Evidence) :
    review check_682d85304e29_13 e = .supports ↔ e.scope check_682d85304e29_13.lead = .yes ∧
      e.subject check_682d85304e29_13.lead = .yes ∧ frameMatches check_682d85304e29_13 e = .yes ∧ e.excepted = .no ∧
      found check_682d85304e29_13 e true = true ∧ found check_682d85304e29_13 e false = false :=
  support_iff check_682d85304e29_13 e
example : tests check_682d85304e29_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二十二条（节选）　展览展示的内容、史料以及讲解词，应当征求各级党史研究机构的意见。
主语或事项与履行记录
-/
def check_c71f2b232db9_22 : Rule :=
  ⟨"展览展示的内容、史料以及讲解词，", .subject, "应当征求各级党史研究机构的意见"⟩
theorem rule_c71f2b232db9_22 (e : Evidence) :
    review check_c71f2b232db9_22 e = .supports ↔ e.scope check_c71f2b232db9_22.lead = .yes ∧
      e.subject check_c71f2b232db9_22.lead = .yes ∧ frameMatches check_c71f2b232db9_22 e = .yes ∧ e.excepted = .no ∧
      found check_c71f2b232db9_22 e true = true ∧ found check_c71f2b232db9_22 e false = false :=
  support_iff check_c71f2b232db9_22 e
example : tests check_c71f2b232db9_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
