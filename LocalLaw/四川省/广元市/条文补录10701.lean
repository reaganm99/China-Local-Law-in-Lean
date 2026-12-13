import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十三条（节选）　城市园林绿化应当突出地域特色，挖掘广元人文元素和历史文脉，保护和利用原有的地形地貌、水体、植被和历史文化遗址等资源，增加适宜儿童、老年人和残疾人休闲活动的配套设施。
主语或事项与履行记录
-/
def check_861956b7227f_13 : Rule :=
  ⟨"城市园林绿化", .subject, "应当突出地域特色，挖掘广元人文元素和历史文脉，保护和利用原有的地形地貌、水体、植被和历史文化遗址等资源，增加适宜儿童、老年人和残疾人休闲活动的配套设施"⟩
theorem rule_861956b7227f_13 (e : Evidence) :
    review check_861956b7227f_13 e = .supports ↔ e.scope check_861956b7227f_13.lead = .yes ∧
      e.subject check_861956b7227f_13.lead = .yes ∧ frameMatches check_861956b7227f_13 e = .yes ∧ e.excepted = .no ∧
      found check_861956b7227f_13 e true = true ∧ found check_861956b7227f_13 e false = false :=
  support_iff check_861956b7227f_13 e
example : tests check_861956b7227f_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第二十五条（节选）　在建（构）筑物及其附属设施上设置招牌的，应当符合法律法规的规定、规划要求、城市容貌标准、招牌设置技术规范。
前件与履行记录
-/
def check_76ff025e8a28_25 : Rule :=
  ⟨"在建（构）筑物及其附属设施上设置招牌的，", .condition, "应当符合法律法规的规定、规划要求、城市容貌标准、招牌设置技术规范"⟩
theorem rule_76ff025e8a28_25 (e : Evidence) :
    review check_76ff025e8a28_25 e = .supports ↔ e.scope check_76ff025e8a28_25.lead = .yes ∧
      e.subject check_76ff025e8a28_25.lead = .yes ∧ frameMatches check_76ff025e8a28_25 e = .yes ∧ e.excepted = .no ∧
      found check_76ff025e8a28_25 e true = true ∧ found check_76ff025e8a28_25 e false = false :=
  support_iff check_76ff025e8a28_25 e
example : tests check_76ff025e8a28_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四十一条（节选）　体积大、整体性强或者需要拆分再处理的家具、家电等大件垃圾，应当预约或者委托物业服务企业预约再生资源回收经营者或者环境卫生作业服务单位上门收集搬运。
主语或事项与履行记录
-/
def check_76ff025e8a28_41 : Rule :=
  ⟨"体积大、整体性强或者需要拆分再处理的家具、家电等大件垃圾，", .subject, "应当预约或者委托物业服务企业预约再生资源回收经营者或者环境卫生作业服务单位上门收集搬运"⟩
theorem rule_76ff025e8a28_41 (e : Evidence) :
    review check_76ff025e8a28_41 e = .supports ↔ e.scope check_76ff025e8a28_41.lead = .yes ∧
      e.subject check_76ff025e8a28_41.lead = .yes ∧ frameMatches check_76ff025e8a28_41 e = .yes ∧ e.excepted = .no ∧
      found check_76ff025e8a28_41 e true = true ∧ found check_76ff025e8a28_41 e false = false :=
  support_iff check_76ff025e8a28_41 e
example : tests check_76ff025e8a28_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十三条（节选）　市、县（区）人民政府自然资源主管部门应当依据详细规划将海绵城市建设主要指标纳入城市建设用地规划条件。
主语或事项与履行记录
-/
def check_f0810309e45a_13 : Rule :=
  ⟨"市、县（区）人民政府自然资源主管部门", .subject, "应当依据详细规划将海绵城市建设主要指标纳入城市建设用地规划条件"⟩
theorem rule_f0810309e45a_13 (e : Evidence) :
    review check_f0810309e45a_13 e = .supports ↔ e.scope check_f0810309e45a_13.lead = .yes ∧
      e.subject check_f0810309e45a_13.lead = .yes ∧ frameMatches check_f0810309e45a_13 e = .yes ∧ e.excepted = .no ∧
      found check_f0810309e45a_13 e true = true ∧ found check_f0810309e45a_13 e false = false :=
  support_iff check_f0810309e45a_13 e
example : tests check_f0810309e45a_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
