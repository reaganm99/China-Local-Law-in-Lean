import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十七条（节选）　与老年人日常生活密切相关的各类服务单位和服务窗口应当保留人工咨询、现金支付等线下办理便捷渠道，为老年人提供优先、便利服务。
主语或事项与履行记录
-/
def check_2adb98857260_17 : Rule :=
  ⟨"与老年人日常生活密切相关的各类服务单位和服务窗口", .subject, "应当保留人工咨询、现金支付等线下办理便捷渠道，为老年人提供优先、便利服务"⟩
theorem rule_2adb98857260_17 (e : Evidence) :
    review check_2adb98857260_17 e = .supports ↔ e.scope check_2adb98857260_17.lead = .yes ∧
      e.subject check_2adb98857260_17.lead = .yes ∧ frameMatches check_2adb98857260_17 e = .yes ∧ e.excepted = .no ∧
      found check_2adb98857260_17 e true = true ∧ found check_2adb98857260_17 e false = false :=
  support_iff check_2adb98857260_17 e
example : tests check_2adb98857260_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第十一条（节选）　全社会应当尊重和支持志愿者及其提供的志愿服务。
主语或事项与履行记录
-/
def check_50f6d1ab0b4c_11 : Rule :=
  ⟨"全社会", .subject, "应当尊重和支持志愿者及其提供的志愿服务"⟩
theorem rule_50f6d1ab0b4c_11 (e : Evidence) :
    review check_50f6d1ab0b4c_11 e = .supports ↔ e.scope check_50f6d1ab0b4c_11.lead = .yes ∧
      e.subject check_50f6d1ab0b4c_11.lead = .yes ∧ frameMatches check_50f6d1ab0b4c_11 e = .yes ∧ e.excepted = .no ∧
      found check_50f6d1ab0b4c_11 e true = true ∧ found check_50f6d1ab0b4c_11 e false = false :=
  support_iff check_50f6d1ab0b4c_11 e
example : tests check_50f6d1ab0b4c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第十九条（节选）　志愿者参加志愿者组织开展的志愿服务活动时应当佩戴统一的志愿服务标志。
办理场合与履行记录
-/
def check_50f6d1ab0b4c_19 : Rule :=
  ⟨"志愿者参加志愿者组织开展的志愿服务活动时", .event, "应当佩戴统一的志愿服务标志"⟩
theorem rule_50f6d1ab0b4c_19 (e : Evidence) :
    review check_50f6d1ab0b4c_19 e = .supports ↔ e.scope check_50f6d1ab0b4c_19.lead = .yes ∧
      e.subject check_50f6d1ab0b4c_19.lead = .yes ∧ frameMatches check_50f6d1ab0b4c_19 e = .yes ∧ e.excepted = .no ∧
      found check_50f6d1ab0b4c_19 e true = true ∧ found check_50f6d1ab0b4c_19 e false = false :=
  support_iff check_50f6d1ab0b4c_19 e
example : tests check_50f6d1ab0b4c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第七条（节选）　公民、法人和其他组织应当遵守法律法规，尊重公序良俗，践行居民公约、村规民约、学生守则、行业规范等行为规范，遵守社会公德、严守职业道德、恪守家庭美德、提升个人品德，自觉抵制不文明行为，积极传承弘扬雷锋精神。
主语或事项与履行记录
-/
def check_87b01219eacf_7 : Rule :=
  ⟨"公民、法人和其他组织", .subject, "应当遵守法律法规，尊重公序良俗，践行居民公约、村规民约、学生守则、行业规范等行为规范，遵守社会公德、严守职业道德、恪守家庭美德、提升个人品德，自觉抵制不文明行为，积极传承弘扬雷锋精神"⟩
theorem rule_87b01219eacf_7 (e : Evidence) :
    review check_87b01219eacf_7 e = .supports ↔ e.scope check_87b01219eacf_7.lead = .yes ∧
      e.subject check_87b01219eacf_7.lead = .yes ∧ frameMatches check_87b01219eacf_7 e = .yes ∧ e.excepted = .no ∧
      found check_87b01219eacf_7 e true = true ∧ found check_87b01219eacf_7 e false = false :=
  support_iff check_87b01219eacf_7 e
example : tests check_87b01219eacf_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第二十三条（节选）　经营性停车场应当配建停车引导、电子收费、号牌识别系统等设施。
主语或事项与履行记录
-/
def check_6ed75a1ca7b4_23 : Rule :=
  ⟨"经营性停车场", .subject, "应当配建停车引导、电子收费、号牌识别系统等设施"⟩
theorem rule_6ed75a1ca7b4_23 (e : Evidence) :
    review check_6ed75a1ca7b4_23 e = .supports ↔ e.scope check_6ed75a1ca7b4_23.lead = .yes ∧
      e.subject check_6ed75a1ca7b4_23.lead = .yes ∧ frameMatches check_6ed75a1ca7b4_23 e = .yes ∧ e.excepted = .no ∧
      found check_6ed75a1ca7b4_23 e true = true ∧ found check_6ed75a1ca7b4_23 e false = false :=
  support_iff check_6ed75a1ca7b4_23 e
example : tests check_6ed75a1ca7b4_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第八条（节选）　每年9月最后一周为抚顺市红色资源保护利用主题宣传周，市、县（区）人民政府应当集中组织开展红色资源保护利用宣传、教育、褒奖等活动。
主语或事项与履行记录
-/
def check_b828ce1a951d_8 : Rule :=
  ⟨"每年9月最后一周为抚顺市红色资源保护利用主题宣传周，市、县（区）人民政府", .subject, "应当集中组织开展红色资源保护利用宣传、教育、褒奖等活动"⟩
theorem rule_b828ce1a951d_8 (e : Evidence) :
    review check_b828ce1a951d_8 e = .supports ↔ e.scope check_b828ce1a951d_8.lead = .yes ∧
      e.subject check_b828ce1a951d_8.lead = .yes ∧ frameMatches check_b828ce1a951d_8 e = .yes ∧ e.excepted = .no ∧
      found check_b828ce1a951d_8 e true = true ∧ found check_b828ce1a951d_8 e false = false :=
  support_iff check_b828ce1a951d_8 e
example : tests check_b828ce1a951d_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
