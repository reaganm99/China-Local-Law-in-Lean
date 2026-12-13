import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第三十七条（节选）　建设项目用地范围内的道路、绿化、公共设施、雨污分流、管线、配电箱（柜）、调压柜等基础配套设施，建设单位或者个人应当按照审定的修建性详细规划、建设工程设计方案总平面图进行建设。
主语或事项与履行记录
-/
def check_a828623c4362_37 : Rule :=
  ⟨"建设项目用地范围内的道路、绿化、公共设施、雨污分流、管线、配电箱（柜）、调压柜等基础配套设施，建设单位或者个人", .subject, "应当按照审定的修建性详细规划、建设工程设计方案总平面图进行建设"⟩
theorem rule_a828623c4362_37 (e : Evidence) :
    review check_a828623c4362_37 e = .supports ↔ e.scope check_a828623c4362_37.lead = .yes ∧
      e.subject check_a828623c4362_37.lead = .yes ∧ frameMatches check_a828623c4362_37 e = .yes ∧ e.excepted = .no ∧
      found check_a828623c4362_37 e true = true ∧ found check_a828623c4362_37 e false = false :=
  support_iff check_a828623c4362_37 e
example : tests check_a828623c4362_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第十九条（节选）　经批准，举办节日庆典、商业宣传、文化娱乐或者其他群体性活动，临时占用城市道路及其他公共场所，应当保障周边交通畅通、保持周围环境卫生整洁。
主语或事项与履行记录
-/
def check_b10c271d7b12_19 : Rule :=
  ⟨"经批准，举办节日庆典、商业宣传、文化娱乐或者其他群体性活动，临时占用城市道路及其他公共场所，", .subject, "应当保障周边交通畅通、保持周围环境卫生整洁"⟩
theorem rule_b10c271d7b12_19 (e : Evidence) :
    review check_b10c271d7b12_19 e = .supports ↔ e.scope check_b10c271d7b12_19.lead = .yes ∧
      e.subject check_b10c271d7b12_19.lead = .yes ∧ frameMatches check_b10c271d7b12_19 e = .yes ∧ e.excepted = .no ∧
      found check_b10c271d7b12_19 e true = true ∧ found check_b10c271d7b12_19 e false = false :=
  support_iff check_b10c271d7b12_19 e
example : tests check_b10c271d7b12_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二十六条（节选）　城市道路交通设施，临街设置门头牌匾、电子显示屏、灯饰、商业橱窗、招贴栏、报栏、画廊、标示牌、城市景观灯等，应当符合城市容貌技术规范和标准。
主语或事项与履行记录
-/
def check_b10c271d7b12_26 : Rule :=
  ⟨"城市道路交通设施，临街设置门头牌匾、电子显示屏、灯饰、商业橱窗、招贴栏、报栏、画廊、标示牌、城市景观灯等，", .subject, "应当符合城市容貌技术规范和标准"⟩
theorem rule_b10c271d7b12_26 (e : Evidence) :
    review check_b10c271d7b12_26 e = .supports ↔ e.scope check_b10c271d7b12_26.lead = .yes ∧
      e.subject check_b10c271d7b12_26.lead = .yes ∧ frameMatches check_b10c271d7b12_26 e = .yes ∧ e.excepted = .no ∧
      found check_b10c271d7b12_26 e true = true ∧ found check_b10c271d7b12_26 e false = false :=
  support_iff check_b10c271d7b12_26 e
example : tests check_b10c271d7b12_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第三十四条（节选）　生活垃圾、餐厨垃圾的收集和清运应当方便居民，日产日清。
主语或事项与履行记录
-/
def check_b10c271d7b12_34 : Rule :=
  ⟨"生活垃圾、餐厨垃圾的收集和清运", .subject, "应当方便居民，日产日清"⟩
theorem rule_b10c271d7b12_34 (e : Evidence) :
    review check_b10c271d7b12_34 e = .supports ↔ e.scope check_b10c271d7b12_34.lead = .yes ∧
      e.subject check_b10c271d7b12_34.lead = .yes ∧ frameMatches check_b10c271d7b12_34 e = .yes ∧ e.excepted = .no ∧
      found check_b10c271d7b12_34 e true = true ∧ found check_b10c271d7b12_34 e false = false :=
  support_iff check_b10c271d7b12_34 e
example : tests check_b10c271d7b12_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十六条（节选）　机关、团体、企事业单位及其他组织的办公楼等公共建筑，各类市政、环卫建（构）筑物，适宜立体绿化的，应当实施立体绿化。
前件与履行记录
-/
def check_669c880f94e6_16 : Rule :=
  ⟨"机关、团体、企事业单位及其他组织的办公楼等公共建筑，各类市政、环卫建（构）筑物，适宜立体绿化的，", .condition, "应当实施立体绿化"⟩
theorem rule_669c880f94e6_16 (e : Evidence) :
    review check_669c880f94e6_16 e = .supports ↔ e.scope check_669c880f94e6_16.lead = .yes ∧
      e.subject check_669c880f94e6_16.lead = .yes ∧ frameMatches check_669c880f94e6_16 e = .yes ∧ e.excepted = .no ∧
      found check_669c880f94e6_16 e true = true ∧ found check_669c880f94e6_16 e false = false :=
  support_iff check_669c880f94e6_16 e
example : tests check_669c880f94e6_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第十六条（节选）　物业管理委员会应当由业主代表和街道办事处、乡镇人民政府、社区居（村）民委员会的代表组成。
主语或事项与履行记录
-/
def check_4a578a5cf8b0_16 : Rule :=
  ⟨"物业管理委员会", .subject, "应当由业主代表和街道办事处、乡镇人民政府、社区居（村）民委员会的代表组成"⟩
theorem rule_4a578a5cf8b0_16 (e : Evidence) :
    review check_4a578a5cf8b0_16 e = .supports ↔ e.scope check_4a578a5cf8b0_16.lead = .yes ∧
      e.subject check_4a578a5cf8b0_16.lead = .yes ∧ frameMatches check_4a578a5cf8b0_16 e = .yes ∧ e.excepted = .no ∧
      found check_4a578a5cf8b0_16 e true = true ∧ found check_4a578a5cf8b0_16 e false = false :=
  support_iff check_4a578a5cf8b0_16 e
example : tests check_4a578a5cf8b0_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第十一条（节选）　驾驶或者乘坐电动自行车应当规范佩戴安全头盔。
主语或事项与履行记录
-/
def check_ba19949f90c4_11 : Rule :=
  ⟨"驾驶或者乘坐电动自行车", .subject, "应当规范佩戴安全头盔"⟩
theorem rule_ba19949f90c4_11 (e : Evidence) :
    review check_ba19949f90c4_11 e = .supports ↔ e.scope check_ba19949f90c4_11.lead = .yes ∧
      e.subject check_ba19949f90c4_11.lead = .yes ∧ frameMatches check_ba19949f90c4_11 e = .yes ∧ e.excepted = .no ∧
      found check_ba19949f90c4_11 e true = true ∧ found check_ba19949f90c4_11 e false = false :=
  support_iff check_ba19949f90c4_11 e
example : tests check_ba19949f90c4_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
