import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十条（节选）　涉及需要省人民代表大会常务委员会审查批准的立法项目，应当报省人民代表大会常务委员会法制工作机构。
主语或事项与履行记录
-/
def check_d463517bf8b4_20 : Rule :=
  ⟨"涉及需要省人民代表大会常务委员会审查批准的立法项目，", .subject, "应当报省人民代表大会常务委员会法制工作机构"⟩
theorem rule_d463517bf8b4_20 (e : Evidence) :
    review check_d463517bf8b4_20 e = .supports ↔ e.scope check_d463517bf8b4_20.lead = .yes ∧
      e.subject check_d463517bf8b4_20.lead = .yes ∧ frameMatches check_d463517bf8b4_20 e = .yes ∧ e.excepted = .no ∧
      found check_d463517bf8b4_20 e true = true ∧ found check_d463517bf8b4_20 e false = false :=
  support_iff check_d463517bf8b4_20 e
example : tests check_d463517bf8b4_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十八条（节选）　城市绿地系统应当突出地方生态特色，保护自然肌理，展现自然田园景观风貌。
主语或事项与履行记录
-/
def check_cff42ec3936d_38 : Rule :=
  ⟨"城市绿地系统", .subject, "应当突出地方生态特色，保护自然肌理，展现自然田园景观风貌"⟩
theorem rule_cff42ec3936d_38 (e : Evidence) :
    review check_cff42ec3936d_38 e = .supports ↔ e.scope check_cff42ec3936d_38.lead = .yes ∧
      e.subject check_cff42ec3936d_38.lead = .yes ∧ frameMatches check_cff42ec3936d_38 e = .yes ∧ e.excepted = .no ∧
      found check_cff42ec3936d_38 e true = true ∧ found check_cff42ec3936d_38 e false = false :=
  support_iff check_cff42ec3936d_38 e
example : tests check_cff42ec3936d_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第三十三条（节选）　房屋装饰装修产生的建筑垃圾，应当按照物业服务人或者居（村）民委员会指定的地点堆放。
主语或事项与履行记录
-/
def check_421bb1e539e8_33 : Rule :=
  ⟨"房屋装饰装修产生的建筑垃圾，", .subject, "应当按照物业服务人或者居（村）民委员会指定的地点堆放"⟩
theorem rule_421bb1e539e8_33 (e : Evidence) :
    review check_421bb1e539e8_33 e = .supports ↔ e.scope check_421bb1e539e8_33.lead = .yes ∧
      e.subject check_421bb1e539e8_33.lead = .yes ∧ frameMatches check_421bb1e539e8_33 e = .yes ∧ e.excepted = .no ∧
      found check_421bb1e539e8_33 e true = true ∧ found check_421bb1e539e8_33 e false = false :=
  support_iff check_421bb1e539e8_33 e
example : tests check_421bb1e539e8_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第十三条（节选）　三级保护区应当控制建设，保持原有地形地貌，保护景观视廊通畅和自然山水地理格局。
主语或事项与履行记录
-/
def check_2e0867b974c7_13 : Rule :=
  ⟨"三级保护区", .subject, "应当控制建设，保持原有地形地貌，保护景观视廊通畅和自然山水地理格局"⟩
theorem rule_2e0867b974c7_13 (e : Evidence) :
    review check_2e0867b974c7_13 e = .supports ↔ e.scope check_2e0867b974c7_13.lead = .yes ∧
      e.subject check_2e0867b974c7_13.lead = .yes ∧ frameMatches check_2e0867b974c7_13 e = .yes ∧ e.excepted = .no ∧
      found check_2e0867b974c7_13 e true = true ∧ found check_2e0867b974c7_13 e false = false :=
  support_iff check_2e0867b974c7_13 e
example : tests check_2e0867b974c7_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十六条（节选）　爱国主义教育基地应当主动与机关、学校、社区、乡村、企业、单位等建立共建共管共享机制，创新宣传教育渠道载体和方法手段，充分发挥社会教育功能。
主语或事项与履行记录
-/
def check_fc50e20508c1_26 : Rule :=
  ⟨"爱国主义教育基地", .subject, "应当主动与机关、学校、社区、乡村、企业、单位等建立共建共管共享机制，创新宣传教育渠道载体和方法手段，充分发挥社会教育功能"⟩
theorem rule_fc50e20508c1_26 (e : Evidence) :
    review check_fc50e20508c1_26 e = .supports ↔ e.scope check_fc50e20508c1_26.lead = .yes ∧
      e.subject check_fc50e20508c1_26.lead = .yes ∧ frameMatches check_fc50e20508c1_26 e = .yes ∧ e.excepted = .no ∧
      found check_fc50e20508c1_26 e true = true ∧ found check_fc50e20508c1_26 e false = false :=
  support_iff check_fc50e20508c1_26 e
example : tests check_fc50e20508c1_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
