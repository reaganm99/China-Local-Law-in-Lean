import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十四条（节选）　推动自贸试验区企业登记便利化改革，实行证照分离、企业简易注销登记改革，推行行政审批小时清单制、商事登记确认制改革。
制度和政策行动的记录与成效分核
-/
def check_ad3144615eaa_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "自贸试验区企业登记便利化改革，实行证照分离、企业简易注销登记改革，推行行政审批小时清单制、商事登记确认制改革"⟩
theorem rule_ad3144615eaa_24 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_24 e).1 = .recorded ↔
      check_ad3144615eaa_24.verbs ≠ [] ∧ e.scope check_ad3144615eaa_24.context = .yes ∧
      e.sameSubject check_ad3144615eaa_24.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_24.verbs, e.measure v check_ad3144615eaa_24.subject = .yes) ∧
    review check_ad3144615eaa_24 {e with outcome := f} = ((review check_ad3144615eaa_24 e).1, f check_ad3144615eaa_24.subject) :=
  ⟨recorded_iff check_ad3144615eaa_24 e, outcome_independent check_ad3144615eaa_24 e f⟩
example : tests check_ad3144615eaa_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十三条（节选）　对注册在海关特殊监管区域内的融资租赁企业进出口飞机、船舶、海洋工程结构物等大型结构设备涉及跨关区的，依法实行海关异地委托监管。
制度和政策行动的记录与成效分核
-/
def check_ad3144615eaa_33 : Rule :=
  ⟨"对注册在海关特殊监管区域内的融资租赁企业进出口飞机、船舶、海洋工程结构物等大型结构设备涉及跨关区的，依法", ["实行"], "海关异地委托监管"⟩
theorem rule_ad3144615eaa_33 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_33 e).1 = .recorded ↔
      check_ad3144615eaa_33.verbs ≠ [] ∧ e.scope check_ad3144615eaa_33.context = .yes ∧
      e.sameSubject check_ad3144615eaa_33.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_33.verbs, e.measure v check_ad3144615eaa_33.subject = .yes) ∧
    review check_ad3144615eaa_33 {e with outcome := f} = ((review check_ad3144615eaa_33 e).1, f check_ad3144615eaa_33.subject) :=
  ⟨recorded_iff check_ad3144615eaa_33 e, outcome_independent check_ad3144615eaa_33 e f⟩
example : tests check_ad3144615eaa_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十九条（节选）　代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展调研活动。
制度和政策行动的记录与成效分核
-/
def check_2b47bed82cb9_29 : Rule :=
  ⟨"代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，", ["开展"], "调研活动"⟩
theorem rule_2b47bed82cb9_29 (e : Evidence) (f : String → Fact) :
    ((review check_2b47bed82cb9_29 e).1 = .recorded ↔
      check_2b47bed82cb9_29.verbs ≠ [] ∧ e.scope check_2b47bed82cb9_29.context = .yes ∧
      e.sameSubject check_2b47bed82cb9_29.subject = .yes ∧
      ∀ v ∈ check_2b47bed82cb9_29.verbs, e.measure v check_2b47bed82cb9_29.subject = .yes) ∧
    review check_2b47bed82cb9_29 {e with outcome := f} = ((review check_2b47bed82cb9_29 e).1, f check_2b47bed82cb9_29.subject) :=
  ⟨recorded_iff check_2b47bed82cb9_29 e, outcome_independent check_2b47bed82cb9_29 e f⟩
example : tests check_2b47bed82cb9_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第一条（节选）　根据《中华人民共和国农村土地承包法》、《中华人民共和国农村集体经济组织法》等法律、行政法规，结合四川省实际，制定本实施办法。
制度和政策行动的记录与成效分核
-/
def check_80fe59cdfa5f_1 : Rule :=
  ⟨"根据《中华人民共和国农村土地承包法》、《中华人民共和国农村集体经济组织法》等法律、行政法规，结合四川省实际，", ["制定"], "本实施办法"⟩
theorem rule_80fe59cdfa5f_1 (e : Evidence) (f : String → Fact) :
    ((review check_80fe59cdfa5f_1 e).1 = .recorded ↔
      check_80fe59cdfa5f_1.verbs ≠ [] ∧ e.scope check_80fe59cdfa5f_1.context = .yes ∧
      e.sameSubject check_80fe59cdfa5f_1.subject = .yes ∧
      ∀ v ∈ check_80fe59cdfa5f_1.verbs, e.measure v check_80fe59cdfa5f_1.subject = .yes) ∧
    review check_80fe59cdfa5f_1 {e with outcome := f} = ((review check_80fe59cdfa5f_1 e).1, f check_80fe59cdfa5f_1.subject) :=
  ⟨recorded_iff check_80fe59cdfa5f_1 e, outcome_independent check_80fe59cdfa5f_1 e f⟩
example : tests check_80fe59cdfa5f_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第一条（节选）　根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等有关法律、法规，结合四川省实际，制定本实施办法。
制度和政策行动的记录与成效分核
-/
def check_3c5f79f45f1b_1 : Rule :=
  ⟨"根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等有关法律、法规，结合四川省实际，", ["制定"], "本实施办法"⟩
theorem rule_3c5f79f45f1b_1 (e : Evidence) (f : String → Fact) :
    ((review check_3c5f79f45f1b_1 e).1 = .recorded ↔
      check_3c5f79f45f1b_1.verbs ≠ [] ∧ e.scope check_3c5f79f45f1b_1.context = .yes ∧
      e.sameSubject check_3c5f79f45f1b_1.subject = .yes ∧
      ∀ v ∈ check_3c5f79f45f1b_1.verbs, e.measure v check_3c5f79f45f1b_1.subject = .yes) ∧
    review check_3c5f79f45f1b_1 {e with outcome := f} = ((review check_3c5f79f45f1b_1 e).1, f check_3c5f79f45f1b_1.subject) :=
  ⟨recorded_iff check_3c5f79f45f1b_1 e, outcome_independent check_3c5f79f45f1b_1 e f⟩
example : tests check_3c5f79f45f1b_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第六条（节选）　对村民委员会成员、村务监督机构成员、村民小组组长实行任职补助，给予基本报酬。
制度和政策行动的记录与成效分核
-/
def check_e485c6895669_6 : Rule :=
  ⟨"对村民委员会成员、村务监督机构成员、村民小组组长", ["实行"], "任职补助，给予基本报酬"⟩
theorem rule_e485c6895669_6 (e : Evidence) (f : String → Fact) :
    ((review check_e485c6895669_6 e).1 = .recorded ↔
      check_e485c6895669_6.verbs ≠ [] ∧ e.scope check_e485c6895669_6.context = .yes ∧
      e.sameSubject check_e485c6895669_6.subject = .yes ∧
      ∀ v ∈ check_e485c6895669_6.verbs, e.measure v check_e485c6895669_6.subject = .yes) ∧
    review check_e485c6895669_6 {e with outcome := f} = ((review check_e485c6895669_6 e).1, f check_e485c6895669_6.subject) :=
  ⟨recorded_iff check_e485c6895669_6 e, outcome_independent check_e485c6895669_6 e f⟩
example : tests check_e485c6895669_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第二十八条（节选）　县级以上人民政府设立母婴保健医学技术鉴定委员会，其成员由卫生行政部门提名，同级人民政府聘任。
制度和政策行动的记录与成效分核
-/
def check_9d360930a176_28 : Rule :=
  ⟨"县级以上人民政府", ["设立"], "母婴保健医学技术鉴定委员会，其成员由卫生行政部门提名，同级人民政府聘任"⟩
theorem rule_9d360930a176_28 (e : Evidence) (f : String → Fact) :
    ((review check_9d360930a176_28 e).1 = .recorded ↔
      check_9d360930a176_28.verbs ≠ [] ∧ e.scope check_9d360930a176_28.context = .yes ∧
      e.sameSubject check_9d360930a176_28.subject = .yes ∧
      ∀ v ∈ check_9d360930a176_28.verbs, e.measure v check_9d360930a176_28.subject = .yes) ∧
    review check_9d360930a176_28 {e with outcome := f} = ((review check_9d360930a176_28 e).1, f check_9d360930a176_28.subject) :=
  ⟨recorded_iff check_9d360930a176_28 e, outcome_independent check_9d360930a176_28 e f⟩
example : tests check_9d360930a176_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第一条（节选）　根据《中华人民共和国气象法》，结合四川实际，制定本实施办法。
制度和政策行动的记录与成效分核
-/
def check_d23a15aa40df_1 : Rule :=
  ⟨"根据《中华人民共和国气象法》，结合四川实际，", ["制定"], "本实施办法"⟩
theorem rule_d23a15aa40df_1 (e : Evidence) (f : String → Fact) :
    ((review check_d23a15aa40df_1 e).1 = .recorded ↔
      check_d23a15aa40df_1.verbs ≠ [] ∧ e.scope check_d23a15aa40df_1.context = .yes ∧
      e.sameSubject check_d23a15aa40df_1.subject = .yes ∧
      ∀ v ∈ check_d23a15aa40df_1.verbs, e.measure v check_d23a15aa40df_1.subject = .yes) ∧
    review check_d23a15aa40df_1 {e with outcome := f} = ((review check_d23a15aa40df_1 e).1, f check_d23a15aa40df_1.subject) :=
  ⟨recorded_iff check_d23a15aa40df_1 e, outcome_independent check_d23a15aa40df_1 e f⟩
example : tests check_d23a15aa40df_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第一条（节选）　根据《中华人民共和国水法》，结合四川省实际，制定本实施办法。
制度和政策行动的记录与成效分核
-/
def check_86573cdf3649_1 : Rule :=
  ⟨"根据《中华人民共和国水法》，结合四川省实际，", ["制定"], "本实施办法"⟩
theorem rule_86573cdf3649_1 (e : Evidence) (f : String → Fact) :
    ((review check_86573cdf3649_1 e).1 = .recorded ↔
      check_86573cdf3649_1.verbs ≠ [] ∧ e.scope check_86573cdf3649_1.context = .yes ∧
      e.sameSubject check_86573cdf3649_1.subject = .yes ∧
      ∀ v ∈ check_86573cdf3649_1.verbs, e.measure v check_86573cdf3649_1.subject = .yes) ∧
    review check_86573cdf3649_1 {e with outcome := f} = ((review check_86573cdf3649_1 e).1, f check_86573cdf3649_1.subject) :=
  ⟨recorded_iff check_86573cdf3649_1 e, outcome_independent check_86573cdf3649_1 e f⟩
example : tests check_86573cdf3649_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十一条（节选）　渔港（含渔用码头，下同）建设应遵守国家的统一规划，实行谁投资谁受益的原则。
制度和政策行动的记录与成效分核
-/
def check_9fa4ccb2e777_21 : Rule :=
  ⟨"渔港（含渔用码头，下同）建设应遵守国家的统一规划，", ["实行"], "谁投资谁受益的原则"⟩
theorem rule_9fa4ccb2e777_21 (e : Evidence) (f : String → Fact) :
    ((review check_9fa4ccb2e777_21 e).1 = .recorded ↔
      check_9fa4ccb2e777_21.verbs ≠ [] ∧ e.scope check_9fa4ccb2e777_21.context = .yes ∧
      e.sameSubject check_9fa4ccb2e777_21.subject = .yes ∧
      ∀ v ∈ check_9fa4ccb2e777_21.verbs, e.measure v check_9fa4ccb2e777_21.subject = .yes) ∧
    review check_9fa4ccb2e777_21 {e with outcome := f} = ((review check_9fa4ccb2e777_21 e).1, f check_9fa4ccb2e777_21.subject) :=
  ⟨recorded_iff check_9fa4ccb2e777_21 e, outcome_independent check_9fa4ccb2e777_21 e f⟩
example : tests check_9fa4ccb2e777_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第一条（节选）　根据《中华人民共和国节约能源法》和有关法律、行政法规，结合四川省实际，制定本实施办法。
制度和政策行动的记录与成效分核
-/
def check_085d916a94dc_1 : Rule :=
  ⟨"根据《中华人民共和国节约能源法》和有关法律、行政法规，结合四川省实际，", ["制定"], "本实施办法"⟩
theorem rule_085d916a94dc_1 (e : Evidence) (f : String → Fact) :
    ((review check_085d916a94dc_1 e).1 = .recorded ↔
      check_085d916a94dc_1.verbs ≠ [] ∧ e.scope check_085d916a94dc_1.context = .yes ∧
      e.sameSubject check_085d916a94dc_1.subject = .yes ∧
      ∀ v ∈ check_085d916a94dc_1.verbs, e.measure v check_085d916a94dc_1.subject = .yes) ∧
    review check_085d916a94dc_1 {e with outcome := f} = ((review check_085d916a94dc_1 e).1, f check_085d916a94dc_1.subject) :=
  ⟨recorded_iff check_085d916a94dc_1 e, outcome_independent check_085d916a94dc_1 e f⟩
example : tests check_085d916a94dc_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第三十一条（节选）　发挥市场调节机制作用，建立节能交易平台，鼓励重点用能单位开展节能量交易。
制度和政策行动的记录与成效分核
-/
def check_085d916a94dc_31 : Rule :=
  ⟨"发挥市场调节机制作用，", ["建立"], "节能交易平台，鼓励重点用能单位开展节能量交易"⟩
theorem rule_085d916a94dc_31 (e : Evidence) (f : String → Fact) :
    ((review check_085d916a94dc_31 e).1 = .recorded ↔
      check_085d916a94dc_31.verbs ≠ [] ∧ e.scope check_085d916a94dc_31.context = .yes ∧
      e.sameSubject check_085d916a94dc_31.subject = .yes ∧
      ∀ v ∈ check_085d916a94dc_31.verbs, e.measure v check_085d916a94dc_31.subject = .yes) ∧
    review check_085d916a94dc_31 {e with outcome := f} = ((review check_085d916a94dc_31 e).1, f check_085d916a94dc_31.subject) :=
  ⟨recorded_iff check_085d916a94dc_31 e, outcome_independent check_085d916a94dc_31 e f⟩
example : tests check_085d916a94dc_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第一条（节选）　根据《中华人民共和国草原法》，结合四川省实际，制定本实施办法。
制度和政策行动的记录与成效分核
-/
def check_ab01a316147c_1 : Rule :=
  ⟨"根据《中华人民共和国草原法》，结合四川省实际，", ["制定"], "本实施办法"⟩
theorem rule_ab01a316147c_1 (e : Evidence) (f : String → Fact) :
    ((review check_ab01a316147c_1 e).1 = .recorded ↔
      check_ab01a316147c_1.verbs ≠ [] ∧ e.scope check_ab01a316147c_1.context = .yes ∧
      e.sameSubject check_ab01a316147c_1.subject = .yes ∧
      ∀ v ∈ check_ab01a316147c_1.verbs, e.measure v check_ab01a316147c_1.subject = .yes) ∧
    review check_ab01a316147c_1 {e with outcome := f} = ((review check_ab01a316147c_1 e).1, f check_ab01a316147c_1.subject) :=
  ⟨recorded_iff check_ab01a316147c_1 e, outcome_independent check_ab01a316147c_1 e f⟩
example : tests check_ab01a316147c_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第十条（节选）　野生动物实行分类分级保护。
制度和政策行动的记录与成效分核
-/
def check_03e2e02345c9_10 : Rule :=
  ⟨"野生动物", ["实行"], "分类分级保护"⟩
theorem rule_03e2e02345c9_10 (e : Evidence) (f : String → Fact) :
    ((review check_03e2e02345c9_10 e).1 = .recorded ↔
      check_03e2e02345c9_10.verbs ≠ [] ∧ e.scope check_03e2e02345c9_10.context = .yes ∧
      e.sameSubject check_03e2e02345c9_10.subject = .yes ∧
      ∀ v ∈ check_03e2e02345c9_10.verbs, e.measure v check_03e2e02345c9_10.subject = .yes) ∧
    review check_03e2e02345c9_10 {e with outcome := f} = ((review check_03e2e02345c9_10 e).1, f check_03e2e02345c9_10.subject) :=
  ⟨recorded_iff check_03e2e02345c9_10 e, outcome_independent check_03e2e02345c9_10 e f⟩
example : tests check_03e2e02345c9_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十八条（节选）　本省对省重点保护野生动物及其制品实行专用标识管理。
制度和政策行动的记录与成效分核
-/
def check_03e2e02345c9_28 : Rule :=
  ⟨"本省对省重点保护野生动物及其制品", ["实行"], "专用标识管理"⟩
theorem rule_03e2e02345c9_28 (e : Evidence) (f : String → Fact) :
    ((review check_03e2e02345c9_28 e).1 = .recorded ↔
      check_03e2e02345c9_28.verbs ≠ [] ∧ e.scope check_03e2e02345c9_28.context = .yes ∧
      e.sameSubject check_03e2e02345c9_28.subject = .yes ∧
      ∀ v ∈ check_03e2e02345c9_28.verbs, e.measure v check_03e2e02345c9_28.subject = .yes) ∧
    review check_03e2e02345c9_28 {e with outcome := f} = ((review check_03e2e02345c9_28 e).1, f check_03e2e02345c9_28.subject) :=
  ⟨recorded_iff check_03e2e02345c9_28 e, outcome_independent check_03e2e02345c9_28 e f⟩
example : tests check_03e2e02345c9_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第十条（节选）　符合税收优惠条件的，鼓励享受相应税收优惠。
制度和政策行动的记录与成效分核
-/
def check_f1f6318e690d_10 : Rule :=
  ⟨"符合税收优惠条件的，", ["鼓励"], "享受相应税收优惠"⟩
theorem rule_f1f6318e690d_10 (e : Evidence) (f : String → Fact) :
    ((review check_f1f6318e690d_10 e).1 = .recorded ↔
      check_f1f6318e690d_10.verbs ≠ [] ∧ e.scope check_f1f6318e690d_10.context = .yes ∧
      e.sameSubject check_f1f6318e690d_10.subject = .yes ∧
      ∀ v ∈ check_f1f6318e690d_10.verbs, e.measure v check_f1f6318e690d_10.subject = .yes) ∧
    review check_f1f6318e690d_10 {e with outcome := f} = ((review check_f1f6318e690d_10 e).1, f check_f1f6318e690d_10.subject) :=
  ⟨recorded_iff check_f1f6318e690d_10 e, outcome_independent check_f1f6318e690d_10 e f⟩
example : tests check_f1f6318e690d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第二十三条（节选）　鼓励支持利用药食同源的川产道地中药材开展药膳、食疗的研究、开发。
制度和政策行动的记录与成效分核
-/
def check_269e820c5cf3_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持利用药食同源的川产道地中药材开展药膳、食疗的研究、开发"⟩
theorem rule_269e820c5cf3_23 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_23 e).1 = .recorded ↔
      check_269e820c5cf3_23.verbs ≠ [] ∧ e.scope check_269e820c5cf3_23.context = .yes ∧
      e.sameSubject check_269e820c5cf3_23.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_23.verbs, e.measure v check_269e820c5cf3_23.subject = .yes) ∧
    review check_269e820c5cf3_23 {e with outcome := f} = ((review check_269e820c5cf3_23 e).1, f check_269e820c5cf3_23.subject) :=
  ⟨recorded_iff check_269e820c5cf3_23 e, outcome_independent check_269e820c5cf3_23 e f⟩
example : tests check_269e820c5cf3_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第五条（节选）　在国家的统一部署下，乡村振兴实行省负总责、市（州）县（市、区）乡（镇）村抓落实的工作机制。
制度和政策行动的记录与成效分核
-/
def check_4f55605d201f_5 : Rule :=
  ⟨"在国家的统一部署下，乡村振兴", ["实行"], "省负总责、市（州）县（市、区）乡（镇）村抓落实的工作机制"⟩
theorem rule_4f55605d201f_5 (e : Evidence) (f : String → Fact) :
    ((review check_4f55605d201f_5 e).1 = .recorded ↔
      check_4f55605d201f_5.verbs ≠ [] ∧ e.scope check_4f55605d201f_5.context = .yes ∧
      e.sameSubject check_4f55605d201f_5.subject = .yes ∧
      ∀ v ∈ check_4f55605d201f_5.verbs, e.measure v check_4f55605d201f_5.subject = .yes) ∧
    review check_4f55605d201f_5 {e with outcome := f} = ((review check_4f55605d201f_5 e).1, f check_4f55605d201f_5.subject) :=
  ⟨recorded_iff check_4f55605d201f_5 e, outcome_independent check_4f55605d201f_5 e f⟩
example : tests check_4f55605d201f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第二条（节选）　代表建议、批评和意见工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题。
制度和政策行动的记录与成效分核
-/
def check_fd90b509d8b8_2 : Rule :=
  ⟨"代表建议、批评和意见工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题"⟩
theorem rule_fd90b509d8b8_2 (e : Evidence) (f : String → Fact) :
    ((review check_fd90b509d8b8_2 e).1 = .recorded ↔
      check_fd90b509d8b8_2.verbs ≠ [] ∧ e.scope check_fd90b509d8b8_2.context = .yes ∧
      e.sameSubject check_fd90b509d8b8_2.subject = .yes ∧
      ∀ v ∈ check_fd90b509d8b8_2.verbs, e.measure v check_fd90b509d8b8_2.subject = .yes) ∧
    review check_fd90b509d8b8_2 {e with outcome := f} = ((review check_fd90b509d8b8_2 e).1, f check_fd90b509d8b8_2.subject) :=
  ⟨recorded_iff check_fd90b509d8b8_2 e, outcome_independent check_fd90b509d8b8_2 e f⟩
example : tests check_fd90b509d8b8_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十七条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_ccd1be703674_17 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_ccd1be703674_17 (e : Evidence) (f : String → Fact) :
    ((review check_ccd1be703674_17 e).1 = .recorded ↔
      check_ccd1be703674_17.verbs ≠ [] ∧ e.scope check_ccd1be703674_17.context = .yes ∧
      e.sameSubject check_ccd1be703674_17.subject = .yes ∧
      ∀ v ∈ check_ccd1be703674_17.verbs, e.measure v check_ccd1be703674_17.subject = .yes) ∧
    review check_ccd1be703674_17 {e with outcome := f} = ((review check_ccd1be703674_17 e).1, f check_ccd1be703674_17.subject) :=
  ⟨recorded_iff check_ccd1be703674_17 e, outcome_independent check_ccd1be703674_17 e f⟩
example : tests check_ccd1be703674_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十四条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_9e9f764b8b56_24 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_9e9f764b8b56_24 (e : Evidence) (f : String → Fact) :
    ((review check_9e9f764b8b56_24 e).1 = .recorded ↔
      check_9e9f764b8b56_24.verbs ≠ [] ∧ e.scope check_9e9f764b8b56_24.context = .yes ∧
      e.sameSubject check_9e9f764b8b56_24.subject = .yes ∧
      ∀ v ∈ check_9e9f764b8b56_24.verbs, e.measure v check_9e9f764b8b56_24.subject = .yes) ∧
    review check_9e9f764b8b56_24 {e with outcome := f} = ((review check_9e9f764b8b56_24 e).1, f check_9e9f764b8b56_24.subject) :=
  ⟨recorded_iff check_9e9f764b8b56_24 e, outcome_independent check_9e9f764b8b56_24 e f⟩
example : tests check_9e9f764b8b56_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四条（节选）　对大多数商品和服务实行经营者定价；
制度和政策行动的记录与成效分核
-/
def check_b18bf3acba7a_4 : Rule :=
  ⟨"对大多数商品和服务", ["实行"], "经营者定价"⟩
theorem rule_b18bf3acba7a_4 (e : Evidence) (f : String → Fact) :
    ((review check_b18bf3acba7a_4 e).1 = .recorded ↔
      check_b18bf3acba7a_4.verbs ≠ [] ∧ e.scope check_b18bf3acba7a_4.context = .yes ∧
      e.sameSubject check_b18bf3acba7a_4.subject = .yes ∧
      ∀ v ∈ check_b18bf3acba7a_4.verbs, e.measure v check_b18bf3acba7a_4.subject = .yes) ∧
    review check_b18bf3acba7a_4 {e with outcome := f} = ((review check_b18bf3acba7a_4 e).1, f check_b18bf3acba7a_4.subject) :=
  ⟨recorded_iff check_b18bf3acba7a_4 e, outcome_independent check_b18bf3acba7a_4 e f⟩
example : tests check_b18bf3acba7a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第六条（节选）　实行统一领导、分级管理和必要调控。
制度和政策行动的记录与成效分核
-/
def check_b18bf3acba7a_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "统一领导、分级管理和必要调控"⟩
theorem rule_b18bf3acba7a_6 (e : Evidence) (f : String → Fact) :
    ((review check_b18bf3acba7a_6 e).1 = .recorded ↔
      check_b18bf3acba7a_6.verbs ≠ [] ∧ e.scope check_b18bf3acba7a_6.context = .yes ∧
      e.sameSubject check_b18bf3acba7a_6.subject = .yes ∧
      ∀ v ∈ check_b18bf3acba7a_6.verbs, e.measure v check_b18bf3acba7a_6.subject = .yes) ∧
    review check_b18bf3acba7a_6 {e with outcome := f} = ((review check_b18bf3acba7a_6 e).1, f check_b18bf3acba7a_6.subject) :=
  ⟨recorded_iff check_b18bf3acba7a_6 e, outcome_independent check_b18bf3acba7a_6 e f⟩
example : tests check_b18bf3acba7a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十四条（节选）　对国民经济、社会发展和人民生活有重大影响的少数商品、服务实行政府定价。
制度和政策行动的记录与成效分核
-/
def check_b18bf3acba7a_14 : Rule :=
  ⟨"对国民经济、社会发展和人民生活有重大影响的少数商品、服务", ["实行"], "政府定价"⟩
theorem rule_b18bf3acba7a_14 (e : Evidence) (f : String → Fact) :
    ((review check_b18bf3acba7a_14 e).1 = .recorded ↔
      check_b18bf3acba7a_14.verbs ≠ [] ∧ e.scope check_b18bf3acba7a_14.context = .yes ∧
      e.sameSubject check_b18bf3acba7a_14.subject = .yes ∧
      ∀ v ∈ check_b18bf3acba7a_14.verbs, e.measure v check_b18bf3acba7a_14.subject = .yes) ∧
    review check_b18bf3acba7a_14 {e with outcome := f} = ((review check_b18bf3acba7a_14 e).1, f check_b18bf3acba7a_14.subject) :=
  ⟨recorded_iff check_b18bf3acba7a_14 e, outcome_independent check_b18bf3acba7a_14 e f⟩
example : tests check_b18bf3acba7a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十七条（节选）　依法具有独占经营地位的企业的经营性收费，实行收费许可证和收费年检制度。
制度和政策行动的记录与成效分核
-/
def check_b18bf3acba7a_17 : Rule :=
  ⟨"依法具有独占经营地位的企业的经营性收费，", ["实行"], "收费许可证和收费年检制度"⟩
theorem rule_b18bf3acba7a_17 (e : Evidence) (f : String → Fact) :
    ((review check_b18bf3acba7a_17 e).1 = .recorded ↔
      check_b18bf3acba7a_17.verbs ≠ [] ∧ e.scope check_b18bf3acba7a_17.context = .yes ∧
      e.sameSubject check_b18bf3acba7a_17.subject = .yes ∧
      ∀ v ∈ check_b18bf3acba7a_17.verbs, e.measure v check_b18bf3acba7a_17.subject = .yes) ∧
    review check_b18bf3acba7a_17 {e with outcome := f} = ((review check_b18bf3acba7a_17 e).1, f check_b18bf3acba7a_17.subject) :=
  ⟨recorded_iff check_b18bf3acba7a_17 e, outcome_independent check_b18bf3acba7a_17 e f⟩
example : tests check_b18bf3acba7a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第十四条（节选）　行政机关在行政管理活动中，在不损害国家、社会和其他主体合法权益的前提下，遵循最有利于保护企业和企业经营者权益的原则。
制度和政策行动的记录与成效分核
-/
def check_858059421c4d_14 : Rule :=
  ⟨"行政机关在行政管理活动中，在不损害国家、社会和其他主体合法权益的前提下，", ["遵循"], "最有利于保护企业和企业经营者权益的原则"⟩
theorem rule_858059421c4d_14 (e : Evidence) (f : String → Fact) :
    ((review check_858059421c4d_14 e).1 = .recorded ↔
      check_858059421c4d_14.verbs ≠ [] ∧ e.scope check_858059421c4d_14.context = .yes ∧
      e.sameSubject check_858059421c4d_14.subject = .yes ∧
      ∀ v ∈ check_858059421c4d_14.verbs, e.measure v check_858059421c4d_14.subject = .yes) ∧
    review check_858059421c4d_14 {e with outcome := f} = ((review check_858059421c4d_14 e).1, f check_858059421c4d_14.subject) :=
  ⟨recorded_iff check_858059421c4d_14 e, outcome_independent check_858059421c4d_14 e f⟩
example : tests check_858059421c4d_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第三条（节选）　体育工作坚持中国共产党的领导，坚持以人民为中心，以全民健身为基础，普及与提高相结合，推动体育事业均衡、充分发展，推进体育强省和健康四川建设。
制度和政策行动的记录与成效分核
-/
def check_f25451725166_3 : Rule :=
  ⟨"体育工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，以全民健身为基础，普及与提高相结合，推动体育事业均衡、充分发展，推进体育强省和健康四川建设"⟩
theorem rule_f25451725166_3 (e : Evidence) (f : String → Fact) :
    ((review check_f25451725166_3 e).1 = .recorded ↔
      check_f25451725166_3.verbs ≠ [] ∧ e.scope check_f25451725166_3.context = .yes ∧
      e.sameSubject check_f25451725166_3.subject = .yes ∧
      ∀ v ∈ check_f25451725166_3.verbs, e.measure v check_f25451725166_3.subject = .yes) ∧
    review check_f25451725166_3 {e with outcome := f} = ((review check_f25451725166_3 e).1, f check_f25451725166_3.subject) :=
  ⟨recorded_iff check_f25451725166_3 e, outcome_independent check_f25451725166_3 e f⟩
example : tests check_f25451725166_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第十一条（节选）　本省构建统筹城乡、公平可及、服务便利、运行高效、保障有力的更高水平的全民健身公共服务体系，加强城乡全民健身设施建设，鼓励和支持公民参加全民健身活动，推动全民健身与全民健康深度融合。
制度和政策行动的记录与成效分核
-/
def check_f25451725166_11 : Rule :=
  ⟨"本省构建统筹城乡、公平可及、服务便利、运行高效、保障有力的更高水平的全民健身公共服务体系，", ["加强"], "城乡全民健身设施建设，鼓励和支持公民参加全民健身活动，推动全民健身与全民健康深度融合"⟩
theorem rule_f25451725166_11 (e : Evidence) (f : String → Fact) :
    ((review check_f25451725166_11 e).1 = .recorded ↔
      check_f25451725166_11.verbs ≠ [] ∧ e.scope check_f25451725166_11.context = .yes ∧
      e.sameSubject check_f25451725166_11.subject = .yes ∧
      ∀ v ∈ check_f25451725166_11.verbs, e.measure v check_f25451725166_11.subject = .yes) ∧
    review check_f25451725166_11 {e with outcome := f} = ((review check_f25451725166_11 e).1, f check_f25451725166_11.subject) :=
  ⟨recorded_iff check_f25451725166_11 e, outcome_independent check_f25451725166_11 e f⟩
example : tests check_f25451725166_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三条（节选）　供销合作社坚持中国共产党的领导，坚持为农服务根本宗旨，遵循自愿、民主、平等、互利等合作制原则。
制度和政策行动的记录与成效分核
-/
def check_cb02cc99a150_3 : Rule :=
  ⟨"供销合作社", ["坚持"], "中国共产党的领导，坚持为农服务根本宗旨，遵循自愿、民主、平等、互利等合作制原则"⟩
theorem rule_cb02cc99a150_3 (e : Evidence) (f : String → Fact) :
    ((review check_cb02cc99a150_3 e).1 = .recorded ↔
      check_cb02cc99a150_3.verbs ≠ [] ∧ e.scope check_cb02cc99a150_3.context = .yes ∧
      e.sameSubject check_cb02cc99a150_3.subject = .yes ∧
      ∀ v ∈ check_cb02cc99a150_3.verbs, e.measure v check_cb02cc99a150_3.subject = .yes) ∧
    review check_cb02cc99a150_3 {e with outcome := f} = ((review check_cb02cc99a150_3 e).1, f check_cb02cc99a150_3.subject) :=
  ⟨recorded_iff check_cb02cc99a150_3 e, outcome_independent check_cb02cc99a150_3 e f⟩
example : tests check_cb02cc99a150_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第四十一条（节选）　科技成果的价值评估分为科研价值评估和市场价值评估，科研价值评估遵循同行评议原则，市场价值评估遵循以市场导向为原则。
制度和政策行动的记录与成效分核
-/
def check_f0cd6d75015f_41 : Rule :=
  ⟨"科技成果的价值评估分为科研价值评估和市场价值评估，科研价值评估", ["遵循"], "同行评议原则，市场价值评估遵循以市场导向为原则"⟩
theorem rule_f0cd6d75015f_41 (e : Evidence) (f : String → Fact) :
    ((review check_f0cd6d75015f_41 e).1 = .recorded ↔
      check_f0cd6d75015f_41.verbs ≠ [] ∧ e.scope check_f0cd6d75015f_41.context = .yes ∧
      e.sameSubject check_f0cd6d75015f_41.subject = .yes ∧
      ∀ v ∈ check_f0cd6d75015f_41.verbs, e.measure v check_f0cd6d75015f_41.subject = .yes) ∧
    review check_f0cd6d75015f_41 {e with outcome := f} = ((review check_f0cd6d75015f_41 e).1, f check_f0cd6d75015f_41.subject) :=
  ⟨recorded_iff check_f0cd6d75015f_41 e, outcome_independent check_f0cd6d75015f_41 e f⟩
example : tests check_f0cd6d75015f_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第四十七条（节选）　省人民政府安排科技成果转化相关资金，引导社会力量和市（州）、县（市、区）人民政府增加科技成果转化投入。
制度和政策行动的记录与成效分核
-/
def check_f0cd6d75015f_47 : Rule :=
  ⟨"省人民政府安排科技成果转化相关资金，", ["引导"], "社会力量和市（州）、县（市、区）人民政府增加科技成果转化投入"⟩
theorem rule_f0cd6d75015f_47 (e : Evidence) (f : String → Fact) :
    ((review check_f0cd6d75015f_47 e).1 = .recorded ↔
      check_f0cd6d75015f_47.verbs ≠ [] ∧ e.scope check_f0cd6d75015f_47.context = .yes ∧
      e.sameSubject check_f0cd6d75015f_47.subject = .yes ∧
      ∀ v ∈ check_f0cd6d75015f_47.verbs, e.measure v check_f0cd6d75015f_47.subject = .yes) ∧
    review check_f0cd6d75015f_47 {e with outcome := f} = ((review check_f0cd6d75015f_47 e).1, f check_f0cd6d75015f_47.subject) :=
  ⟨recorded_iff check_f0cd6d75015f_47 e, outcome_independent check_f0cd6d75015f_47 e f⟩
example : tests check_f0cd6d75015f_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第六条（节选）　对见义勇为人员的奖励，坚持精神鼓励与物质奖励相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_4596a561c399_6 : Rule :=
  ⟨"对见义勇为人员的奖励，", ["坚持"], "精神鼓励与物质奖励相结合的原则"⟩
theorem rule_4596a561c399_6 (e : Evidence) (f : String → Fact) :
    ((review check_4596a561c399_6 e).1 = .recorded ↔
      check_4596a561c399_6.verbs ≠ [] ∧ e.scope check_4596a561c399_6.context = .yes ∧
      e.sameSubject check_4596a561c399_6.subject = .yes ∧
      ∀ v ∈ check_4596a561c399_6.verbs, e.measure v check_4596a561c399_6.subject = .yes) ∧
    review check_4596a561c399_6 {e with outcome := f} = ((review check_4596a561c399_6 e).1, f check_4596a561c399_6.subject) :=
  ⟨recorded_iff check_4596a561c399_6 e, outcome_independent check_4596a561c399_6 e f⟩
example : tests check_4596a561c399_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十七条（节选）　见义勇为保护奖励基金应严格按照预算外资金管理，实行收支两条线，专款专用，接受财政、审计及捐赠人的监督。
制度和政策行动的记录与成效分核
-/
def check_4596a561c399_27 : Rule :=
  ⟨"见义勇为保护奖励基金应严格按照预算外资金管理，", ["实行"], "收支两条线，专款专用，接受财政、审计及捐赠人的监督"⟩
theorem rule_4596a561c399_27 (e : Evidence) (f : String → Fact) :
    ((review check_4596a561c399_27 e).1 = .recorded ↔
      check_4596a561c399_27.verbs ≠ [] ∧ e.scope check_4596a561c399_27.context = .yes ∧
      e.sameSubject check_4596a561c399_27.subject = .yes ∧
      ∀ v ∈ check_4596a561c399_27.verbs, e.measure v check_4596a561c399_27.subject = .yes) ∧
    review check_4596a561c399_27 {e with outcome := f} = ((review check_4596a561c399_27 e).1, f check_4596a561c399_27.subject) :=
  ⟨recorded_iff check_4596a561c399_27 e, outcome_independent check_4596a561c399_27 e f⟩
example : tests check_4596a561c399_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会、归国华侨联合会、法学会等群团组织，按照各自职责参与公共法律服务体系建设，开展公共法律服务工作。
制度和政策行动的记录与成效分核
-/
def check_711c07427cd1_8 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会、归国华侨联合会、法学会等群团组织，按照各自职责参与公共法律服务体系建设，", ["开展"], "公共法律服务工作"⟩
theorem rule_711c07427cd1_8 (e : Evidence) (f : String → Fact) :
    ((review check_711c07427cd1_8 e).1 = .recorded ↔
      check_711c07427cd1_8.verbs ≠ [] ∧ e.scope check_711c07427cd1_8.context = .yes ∧
      e.sameSubject check_711c07427cd1_8.subject = .yes ∧
      ∀ v ∈ check_711c07427cd1_8.verbs, e.measure v check_711c07427cd1_8.subject = .yes) ∧
    review check_711c07427cd1_8 {e with outcome := f} = ((review check_711c07427cd1_8 e).1, f check_711c07427cd1_8.subject) :=
  ⟨recorded_iff check_711c07427cd1_8 e, outcome_independent check_711c07427cd1_8 e f⟩
example : tests check_711c07427cd1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第三十九条（节选）　推动成渝地区双城经济圈法律服务共同体建设，支持协同打造立足四川、辐射西部、影响全国、面向世界的天府中央法务区法律服务产业集群和智慧公共法律服务高地，推进中国（四川）自由贸易试验区公共法律服务集成，鼓励建立成德眉资等跨行政区域公共法律服务网络。
制度和政策行动的记录与成效分核
-/
def check_711c07427cd1_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "成渝地区双城经济圈法律服务共同体建设，支持协同打造立足四川、辐射西部、影响全国、面向世界的天府中央法务区法律服务产业集群和智慧公共法律服务高地，推进中国（四川）自由贸易试验区公共法律服务集成，鼓励建立成德眉资等跨行政区域公共法律服务网络"⟩
theorem rule_711c07427cd1_39 (e : Evidence) (f : String → Fact) :
    ((review check_711c07427cd1_39 e).1 = .recorded ↔
      check_711c07427cd1_39.verbs ≠ [] ∧ e.scope check_711c07427cd1_39.context = .yes ∧
      e.sameSubject check_711c07427cd1_39.subject = .yes ∧
      ∀ v ∈ check_711c07427cd1_39.verbs, e.measure v check_711c07427cd1_39.subject = .yes) ∧
    review check_711c07427cd1_39 {e with outcome := f} = ((review check_711c07427cd1_39 e).1, f check_711c07427cd1_39.subject) :=
  ⟨recorded_iff check_711c07427cd1_39 e, outcome_independent check_711c07427cd1_39 e f⟩
example : tests check_711c07427cd1_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第四条（节选）　各级红十字会应积极参与公民献血的宣传动员工作，推动公民献血工作的开展。
制度和政策行动的记录与成效分核
-/
def check_ca6aba71fa52_4 : Rule :=
  ⟨"各级红十字会应积极参与公民献血的宣传动员工作，", ["推动"], "公民献血工作的开展"⟩
theorem rule_ca6aba71fa52_4 (e : Evidence) (f : String → Fact) :
    ((review check_ca6aba71fa52_4 e).1 = .recorded ↔
      check_ca6aba71fa52_4.verbs ≠ [] ∧ e.scope check_ca6aba71fa52_4.context = .yes ∧
      e.sameSubject check_ca6aba71fa52_4.subject = .yes ∧
      ∀ v ∈ check_ca6aba71fa52_4.verbs, e.measure v check_ca6aba71fa52_4.subject = .yes) ∧
    review check_ca6aba71fa52_4 {e with outcome := f} = ((review check_ca6aba71fa52_4 e).1, f check_ca6aba71fa52_4.subject) :=
  ⟨recorded_iff check_ca6aba71fa52_4 e, outcome_independent check_ca6aba71fa52_4 e f⟩
example : tests check_ca6aba71fa52_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第十四条（节选）　农村集体经济组织的组织机构由成员大会、理事会、监事会等组成，表决实行一人一票制。
制度和政策行动的记录与成效分核
-/
def check_54a20cbc41e7_14 : Rule :=
  ⟨"农村集体经济组织的组织机构由成员大会、理事会、监事会等组成，表决", ["实行"], "一人一票制"⟩
theorem rule_54a20cbc41e7_14 (e : Evidence) (f : String → Fact) :
    ((review check_54a20cbc41e7_14 e).1 = .recorded ↔
      check_54a20cbc41e7_14.verbs ≠ [] ∧ e.scope check_54a20cbc41e7_14.context = .yes ∧
      e.sameSubject check_54a20cbc41e7_14.subject = .yes ∧
      ∀ v ∈ check_54a20cbc41e7_14.verbs, e.measure v check_54a20cbc41e7_14.subject = .yes) ∧
    review check_54a20cbc41e7_14 {e with outcome := f} = ((review check_54a20cbc41e7_14 e).1, f check_54a20cbc41e7_14.subject) :=
  ⟨recorded_iff check_54a20cbc41e7_14 e, outcome_independent check_54a20cbc41e7_14 e f⟩
example : tests check_54a20cbc41e7_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第五条（节选）　县级以上地方人民政府对农药实行严格的管理制度。
制度和政策行动的记录与成效分核
-/
def check_feb8921bf9fd_5 : Rule :=
  ⟨"县级以上地方人民政府对农药", ["实行"], "严格的管理制度"⟩
theorem rule_feb8921bf9fd_5 (e : Evidence) (f : String → Fact) :
    ((review check_feb8921bf9fd_5 e).1 = .recorded ↔
      check_feb8921bf9fd_5.verbs ≠ [] ∧ e.scope check_feb8921bf9fd_5.context = .yes ∧
      e.sameSubject check_feb8921bf9fd_5.subject = .yes ∧
      ∀ v ∈ check_feb8921bf9fd_5.verbs, e.measure v check_feb8921bf9fd_5.subject = .yes) ∧
    review check_feb8921bf9fd_5 {e with outcome := f} = ((review check_feb8921bf9fd_5 e).1, f check_feb8921bf9fd_5.subject) :=
  ⟨recorded_iff check_feb8921bf9fd_5 e, outcome_independent check_feb8921bf9fd_5 e f⟩
example : tests check_feb8921bf9fd_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第六条（节选）　劳动和社会保障监察实行劳动保障监察员制度。
制度和政策行动的记录与成效分核
-/
def check_30f10677ce82_6 : Rule :=
  ⟨"劳动和社会保障监察", ["实行"], "劳动保障监察员制度"⟩
theorem rule_30f10677ce82_6 (e : Evidence) (f : String → Fact) :
    ((review check_30f10677ce82_6 e).1 = .recorded ↔
      check_30f10677ce82_6.verbs ≠ [] ∧ e.scope check_30f10677ce82_6.context = .yes ∧
      e.sameSubject check_30f10677ce82_6.subject = .yes ∧
      ∀ v ∈ check_30f10677ce82_6.verbs, e.measure v check_30f10677ce82_6.subject = .yes) ∧
    review check_30f10677ce82_6 {e with outcome := f} = ((review check_30f10677ce82_6 e).1, f check_30f10677ce82_6.subject) :=
  ⟨recorded_iff check_30f10677ce82_6 e, outcome_independent check_30f10677ce82_6 e f⟩
example : tests check_30f10677ce82_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第三条（节选）　古树名木保护坚持政府主导、社会参与、属地管理、原地保护、科学管护的原则。
制度和政策行动的记录与成效分核
-/
def check_b4d576b45b1a_3 : Rule :=
  ⟨"古树名木保护", ["坚持"], "政府主导、社会参与、属地管理、原地保护、科学管护的原则"⟩
theorem rule_b4d576b45b1a_3 (e : Evidence) (f : String → Fact) :
    ((review check_b4d576b45b1a_3 e).1 = .recorded ↔
      check_b4d576b45b1a_3.verbs ≠ [] ∧ e.scope check_b4d576b45b1a_3.context = .yes ∧
      e.sameSubject check_b4d576b45b1a_3.subject = .yes ∧
      ∀ v ∈ check_b4d576b45b1a_3.verbs, e.measure v check_b4d576b45b1a_3.subject = .yes) ∧
    review check_b4d576b45b1a_3 {e with outcome := f} = ((review check_b4d576b45b1a_3 e).1, f check_b4d576b45b1a_3.subject) :=
  ⟨recorded_iff check_b4d576b45b1a_3 e, outcome_independent check_b4d576b45b1a_3 e f⟩
example : tests check_b4d576b45b1a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第六条（节选）　嘉陵江流域实行河湖长制，分级分段组织领导本行政区域内流域的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、水土流失防治、执法监督等工作，督促、协调政府有关部门履行法定职责。
制度和政策行动的记录与成效分核
-/
def check_2776517efd7d_6 : Rule :=
  ⟨"嘉陵江流域", ["实行"], "河湖长制，分级分段组织领导本行政区域内流域的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、水土流失防治、执法监督等工作，督促、协调政府有关部门履行法定职责"⟩
theorem rule_2776517efd7d_6 (e : Evidence) (f : String → Fact) :
    ((review check_2776517efd7d_6 e).1 = .recorded ↔
      check_2776517efd7d_6.verbs ≠ [] ∧ e.scope check_2776517efd7d_6.context = .yes ∧
      e.sameSubject check_2776517efd7d_6.subject = .yes ∧
      ∀ v ∈ check_2776517efd7d_6.verbs, e.measure v check_2776517efd7d_6.subject = .yes) ∧
    review check_2776517efd7d_6 {e with outcome := f} = ((review check_2776517efd7d_6 e).1, f check_2776517efd7d_6.subject) :=
  ⟨recorded_iff check_2776517efd7d_6 e, outcome_independent check_2776517efd7d_6 e f⟩
example : tests check_2776517efd7d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第四十条（节选）　城镇实行生活垃圾分类投放、分类收集、分类运输、分类处置。
制度和政策行动的记录与成效分核
-/
def check_3b3cf57934b0_40 : Rule :=
  ⟨"城镇", ["实行"], "生活垃圾分类投放、分类收集、分类运输、分类处置"⟩
theorem rule_3b3cf57934b0_40 (e : Evidence) (f : String → Fact) :
    ((review check_3b3cf57934b0_40 e).1 = .recorded ↔
      check_3b3cf57934b0_40.verbs ≠ [] ∧ e.scope check_3b3cf57934b0_40.context = .yes ∧
      e.sameSubject check_3b3cf57934b0_40.subject = .yes ∧
      ∀ v ∈ check_3b3cf57934b0_40.verbs, e.measure v check_3b3cf57934b0_40.subject = .yes) ∧
    review check_3b3cf57934b0_40 {e with outcome := f} = ((review check_3b3cf57934b0_40 e).1, f check_3b3cf57934b0_40.subject) :=
  ⟨recorded_iff check_3b3cf57934b0_40 e, outcome_independent check_3b3cf57934b0_40 e f⟩
example : tests check_3b3cf57934b0_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第四条（节选）　城市园林绿化实行统一规划、配套建设、分期实施、各负其责，专业管理和群众管理相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_69c6da57150c_4 : Rule :=
  ⟨"城市园林绿化", ["实行"], "统一规划、配套建设、分期实施、各负其责，专业管理和群众管理相结合的原则"⟩
theorem rule_69c6da57150c_4 (e : Evidence) (f : String → Fact) :
    ((review check_69c6da57150c_4 e).1 = .recorded ↔
      check_69c6da57150c_4.verbs ≠ [] ∧ e.scope check_69c6da57150c_4.context = .yes ∧
      e.sameSubject check_69c6da57150c_4.subject = .yes ∧
      ∀ v ∈ check_69c6da57150c_4.verbs, e.measure v check_69c6da57150c_4.subject = .yes) ∧
    review check_69c6da57150c_4 {e with outcome := f} = ((review check_69c6da57150c_4 e).1, f check_69c6da57150c_4.subject) :=
  ⟨recorded_iff check_69c6da57150c_4 e, outcome_independent check_69c6da57150c_4 e f⟩
example : tests check_69c6da57150c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第二十条（节选）　大熊猫国家公园按照生态系统功能、管控目标、利用价值划分为核心保护区和一般控制区，实行差异化保护管理。
制度和政策行动的记录与成效分核
-/
def check_a918762fe453_20 : Rule :=
  ⟨"大熊猫国家公园按照生态系统功能、管控目标、利用价值划分为核心保护区和一般控制区，", ["实行"], "差异化保护管理"⟩
theorem rule_a918762fe453_20 (e : Evidence) (f : String → Fact) :
    ((review check_a918762fe453_20 e).1 = .recorded ↔
      check_a918762fe453_20.verbs ≠ [] ∧ e.scope check_a918762fe453_20.context = .yes ∧
      e.sameSubject check_a918762fe453_20.subject = .yes ∧
      ∀ v ∈ check_a918762fe453_20.verbs, e.measure v check_a918762fe453_20.subject = .yes) ∧
    review check_a918762fe453_20 {e with outcome := f} = ((review check_a918762fe453_20 e).1, f check_a918762fe453_20.subject) :=
  ⟨recorded_iff check_a918762fe453_20 e, outcome_independent check_a918762fe453_20 e f⟩
example : tests check_a918762fe453_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第七条（节选）　县级以上地方人民政府住房城乡建设主管部门，对从事建筑活动的当事人实行统一的资质管理。
制度和政策行动的记录与成效分核
-/
def check_c7d575a98049_7 : Rule :=
  ⟨"县级以上地方人民政府住房城乡建设主管部门，对从事建筑活动的当事人", ["实行"], "统一的资质管理"⟩
theorem rule_c7d575a98049_7 (e : Evidence) (f : String → Fact) :
    ((review check_c7d575a98049_7 e).1 = .recorded ↔
      check_c7d575a98049_7.verbs ≠ [] ∧ e.scope check_c7d575a98049_7.context = .yes ∧
      e.sameSubject check_c7d575a98049_7.subject = .yes ∧
      ∀ v ∈ check_c7d575a98049_7.verbs, e.measure v check_c7d575a98049_7.subject = .yes) ∧
    review check_c7d575a98049_7 {e with outcome := f} = ((review check_c7d575a98049_7 e).1, f check_c7d575a98049_7.subject) :=
  ⟨recorded_iff check_c7d575a98049_7 e, outcome_independent check_c7d575a98049_7 e f⟩
example : tests check_c7d575a98049_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六十三条（节选）　加强数据领域省际合作，按照区域数据要素流通需求，推动数据安全流通技术的应用，促进区域间数据共享交换，建立跨区域的数据融合发展应用机制，发挥数据在跨区域协同发展中的创新驱动作用。
制度和政策行动的记录与成效分核
-/
def check_183c35c39f87_63 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "数据领域省际合作，按照区域数据要素流通需求，推动数据安全流通技术的应用，促进区域间数据共享交换，建立跨区域的数据融合发展应用机制，发挥数据在跨区域协同发展中的创新驱动作用"⟩
theorem rule_183c35c39f87_63 (e : Evidence) (f : String → Fact) :
    ((review check_183c35c39f87_63 e).1 = .recorded ↔
      check_183c35c39f87_63.verbs ≠ [] ∧ e.scope check_183c35c39f87_63.context = .yes ∧
      e.sameSubject check_183c35c39f87_63.subject = .yes ∧
      ∀ v ∈ check_183c35c39f87_63.verbs, e.measure v check_183c35c39f87_63.subject = .yes) ∧
    review check_183c35c39f87_63 {e with outcome := f} = ((review check_183c35c39f87_63 e).1, f check_183c35c39f87_63.subject) :=
  ⟨recorded_iff check_183c35c39f87_63 e, outcome_independent check_183c35c39f87_63 e f⟩
example : tests check_183c35c39f87_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第三十五条（节选）　学校以社会主义核心价值观为引领，加强中华优秀传统文化教育、党史教育和爱国主义教育，设置法治教育课程，配备法治副校长、法治辅导员，培养未成年人的法治素养。
制度和政策行动的记录与成效分核
-/
def check_fc14fff78fca_35 : Rule :=
  ⟨"学校以社会主义核心价值观为引领，", ["加强"], "中华优秀传统文化教育、党史教育和爱国主义教育，设置法治教育课程，配备法治副校长、法治辅导员，培养未成年人的法治素养"⟩
theorem rule_fc14fff78fca_35 (e : Evidence) (f : String → Fact) :
    ((review check_fc14fff78fca_35 e).1 = .recorded ↔
      check_fc14fff78fca_35.verbs ≠ [] ∧ e.scope check_fc14fff78fca_35.context = .yes ∧
      e.sameSubject check_fc14fff78fca_35.subject = .yes ∧
      ∀ v ∈ check_fc14fff78fca_35.verbs, e.measure v check_fc14fff78fca_35.subject = .yes) ∧
    review check_fc14fff78fca_35 {e with outcome := f} = ((review check_fc14fff78fca_35 e).1, f check_fc14fff78fca_35.subject) :=
  ⟨recorded_iff check_fc14fff78fca_35 e, outcome_independent check_fc14fff78fca_35 e f⟩
example : tests check_fc14fff78fca_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第四十四条（节选）　单位和个人用水实行一户一表，按表计量，水表符合计量标准。
制度和政策行动的记录与成效分核
-/
def check_1bf635de57c3_44 : Rule :=
  ⟨"单位和个人用水", ["实行"], "一户一表，按表计量，水表符合计量标准"⟩
theorem rule_1bf635de57c3_44 (e : Evidence) (f : String → Fact) :
    ((review check_1bf635de57c3_44 e).1 = .recorded ↔
      check_1bf635de57c3_44.verbs ≠ [] ∧ e.scope check_1bf635de57c3_44.context = .yes ∧
      e.sameSubject check_1bf635de57c3_44.subject = .yes ∧
      ∀ v ∈ check_1bf635de57c3_44.verbs, e.measure v check_1bf635de57c3_44.subject = .yes) ∧
    review check_1bf635de57c3_44 {e with outcome := f} = ((review check_1bf635de57c3_44 e).1, f check_1bf635de57c3_44.subject) :=
  ⟨recorded_iff check_1bf635de57c3_44 e, outcome_independent check_1bf635de57c3_44 e f⟩
example : tests check_1bf635de57c3_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十七条（节选）　在城市郊区、平原、丘陵地区的集镇和规模较大的村，推行综合开发、配套建设，集镇新区开发与旧区改建结合的方式，加快集镇功能的形成。
制度和政策行动的记录与成效分核
-/
def check_2ae89507143a_17 : Rule :=
  ⟨"在城市郊区、平原、丘陵地区的集镇和规模较大的村，", ["推行"], "综合开发、配套建设，集镇新区开发与旧区改建结合的方式，加快集镇功能的形成"⟩
theorem rule_2ae89507143a_17 (e : Evidence) (f : String → Fact) :
    ((review check_2ae89507143a_17 e).1 = .recorded ↔
      check_2ae89507143a_17.verbs ≠ [] ∧ e.scope check_2ae89507143a_17.context = .yes ∧
      e.sameSubject check_2ae89507143a_17.subject = .yes ∧
      ∀ v ∈ check_2ae89507143a_17.verbs, e.measure v check_2ae89507143a_17.subject = .yes) ∧
    review check_2ae89507143a_17 {e with outcome := f} = ((review check_2ae89507143a_17 e).1, f check_2ae89507143a_17.subject) :=
  ⟨recorded_iff check_2ae89507143a_17 e, outcome_independent check_2ae89507143a_17 e f⟩
example : tests check_2ae89507143a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三条（节选）　水上交通安全管理工作，坚持安全第一、预防为主、综合治理的方针；
制度和政策行动的记录与成效分核
-/
def check_034771c40f9d_3 : Rule :=
  ⟨"水上交通安全管理工作，", ["坚持"], "安全第一、预防为主、综合治理的方针"⟩
theorem rule_034771c40f9d_3 (e : Evidence) (f : String → Fact) :
    ((review check_034771c40f9d_3 e).1 = .recorded ↔
      check_034771c40f9d_3.verbs ≠ [] ∧ e.scope check_034771c40f9d_3.context = .yes ∧
      e.sameSubject check_034771c40f9d_3.subject = .yes ∧
      ∀ v ∈ check_034771c40f9d_3.verbs, e.measure v check_034771c40f9d_3.subject = .yes) ∧
    review check_034771c40f9d_3 {e with outcome := f} = ((review check_034771c40f9d_3 e).1, f check_034771c40f9d_3.subject) :=
  ⟨recorded_iff check_034771c40f9d_3 e, outcome_independent check_034771c40f9d_3 e f⟩
example : tests check_034771c40f9d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第三条（节选）　爱国卫生与健康促进工作坚持以人民为中心，把人民健康放在优先发展的战略地位，将健康理念融入各项政策；
制度和政策行动的记录与成效分核
-/
def check_8e0aa98900ac_3 : Rule :=
  ⟨"爱国卫生与健康促进工作", ["坚持"], "以人民为中心，把人民健康放在优先发展的战略地位，将健康理念融入各项政策"⟩
theorem rule_8e0aa98900ac_3 (e : Evidence) (f : String → Fact) :
    ((review check_8e0aa98900ac_3 e).1 = .recorded ↔
      check_8e0aa98900ac_3.verbs ≠ [] ∧ e.scope check_8e0aa98900ac_3.context = .yes ∧
      e.sameSubject check_8e0aa98900ac_3.subject = .yes ∧
      ∀ v ∈ check_8e0aa98900ac_3.verbs, e.measure v check_8e0aa98900ac_3.subject = .yes) ∧
    review check_8e0aa98900ac_3 {e with outcome := f} = ((review check_8e0aa98900ac_3 e).1, f check_8e0aa98900ac_3.subject) :=
  ⟨recorded_iff check_8e0aa98900ac_3 e, outcome_independent check_8e0aa98900ac_3 e f⟩
example : tests check_8e0aa98900ac_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三条（节选）　电力设施保护和供用电秩序维护坚持安全第一、预防为主、综合治理的方针，实行政府、企业和群众相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_3d0f2a230e2c_3 : Rule :=
  ⟨"电力设施保护和供用电秩序维护", ["坚持"], "安全第一、预防为主、综合治理的方针，实行政府、企业和群众相结合的原则"⟩
theorem rule_3d0f2a230e2c_3 (e : Evidence) (f : String → Fact) :
    ((review check_3d0f2a230e2c_3 e).1 = .recorded ↔
      check_3d0f2a230e2c_3.verbs ≠ [] ∧ e.scope check_3d0f2a230e2c_3.context = .yes ∧
      e.sameSubject check_3d0f2a230e2c_3.subject = .yes ∧
      ∀ v ∈ check_3d0f2a230e2c_3.verbs, e.measure v check_3d0f2a230e2c_3.subject = .yes) ∧
    review check_3d0f2a230e2c_3 {e with outcome := f} = ((review check_3d0f2a230e2c_3 e).1, f check_3d0f2a230e2c_3.subject) :=
  ⟨recorded_iff check_3d0f2a230e2c_3 e, outcome_independent check_3d0f2a230e2c_3 e f⟩
example : tests check_3d0f2a230e2c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第三条（节选）　矿产资源勘查、开发实行统一规划、合理布局、综合勘查、合理开采和综合利用的方针，坚持开发利用与保护并重的原则。
制度和政策行动的记录与成效分核
-/
def check_0f49f4e0d995_3 : Rule :=
  ⟨"矿产资源勘查、开发", ["实行"], "统一规划、合理布局、综合勘查、合理开采和综合利用的方针，坚持开发利用与保护并重的原则"⟩
theorem rule_0f49f4e0d995_3 (e : Evidence) (f : String → Fact) :
    ((review check_0f49f4e0d995_3 e).1 = .recorded ↔
      check_0f49f4e0d995_3.verbs ≠ [] ∧ e.scope check_0f49f4e0d995_3.context = .yes ∧
      e.sameSubject check_0f49f4e0d995_3.subject = .yes ∧
      ∀ v ∈ check_0f49f4e0d995_3.verbs, e.measure v check_0f49f4e0d995_3.subject = .yes) ∧
    review check_0f49f4e0d995_3 {e with outcome := f} = ((review check_0f49f4e0d995_3 e).1, f check_0f49f4e0d995_3.subject) :=
  ⟨recorded_iff check_0f49f4e0d995_3 e, outcome_independent check_0f49f4e0d995_3 e f⟩
example : tests check_0f49f4e0d995_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二十八条（节选）　科普组织和科普工作者的合法权益依法受到保护，鼓励科普组织和科普工作者自主开展科普活动。
制度和政策行动的记录与成效分核
-/
def check_25cf2ed37aa3_28 : Rule :=
  ⟨"科普组织和科普工作者的合法权益依法受到保护，", ["鼓励"], "科普组织和科普工作者自主开展科普活动"⟩
theorem rule_25cf2ed37aa3_28 (e : Evidence) (f : String → Fact) :
    ((review check_25cf2ed37aa3_28 e).1 = .recorded ↔
      check_25cf2ed37aa3_28.verbs ≠ [] ∧ e.scope check_25cf2ed37aa3_28.context = .yes ∧
      e.sameSubject check_25cf2ed37aa3_28.subject = .yes ∧
      ∀ v ∈ check_25cf2ed37aa3_28.verbs, e.measure v check_25cf2ed37aa3_28.subject = .yes) ∧
    review check_25cf2ed37aa3_28 {e with outcome := f} = ((review check_25cf2ed37aa3_28 e).1, f check_25cf2ed37aa3_28.subject) :=
  ⟨recorded_iff check_25cf2ed37aa3_28 e, outcome_independent check_25cf2ed37aa3_28 e f⟩
example : tests check_25cf2ed37aa3_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第四条（节选）　精神卫生工作实行预防为主的方针，坚持预防、治疗和康复相结合的原则，建立政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理机制。
制度和政策行动的记录与成效分核
-/
def check_04f118b6afa8_4 : Rule :=
  ⟨"精神卫生工作", ["实行"], "预防为主的方针，坚持预防、治疗和康复相结合的原则，建立政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理机制"⟩
theorem rule_04f118b6afa8_4 (e : Evidence) (f : String → Fact) :
    ((review check_04f118b6afa8_4 e).1 = .recorded ↔
      check_04f118b6afa8_4.verbs ≠ [] ∧ e.scope check_04f118b6afa8_4.context = .yes ∧
      e.sameSubject check_04f118b6afa8_4.subject = .yes ∧
      ∀ v ∈ check_04f118b6afa8_4.verbs, e.measure v check_04f118b6afa8_4.subject = .yes) ∧
    review check_04f118b6afa8_4 {e with outcome := f} = ((review check_04f118b6afa8_4 e).1, f check_04f118b6afa8_4.subject) :=
  ⟨recorded_iff check_04f118b6afa8_4 e, outcome_independent check_04f118b6afa8_4 e f⟩
example : tests check_04f118b6afa8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第四十七条（节选）　依托成渝地区双城经济圈建设，建立红色资源保护传承合作机制，加强川渝红色文化旅游合作，挖掘川渝红色文化内涵，提升川渝红色文化旅游整体水平。
制度和政策行动的记录与成效分核
-/
def check_0896c3aaf8a9_47 : Rule :=
  ⟨"依托成渝地区双城经济圈建设，", ["建立"], "红色资源保护传承合作机制，加强川渝红色文化旅游合作，挖掘川渝红色文化内涵，提升川渝红色文化旅游整体水平"⟩
theorem rule_0896c3aaf8a9_47 (e : Evidence) (f : String → Fact) :
    ((review check_0896c3aaf8a9_47 e).1 = .recorded ↔
      check_0896c3aaf8a9_47.verbs ≠ [] ∧ e.scope check_0896c3aaf8a9_47.context = .yes ∧
      e.sameSubject check_0896c3aaf8a9_47.subject = .yes ∧
      ∀ v ∈ check_0896c3aaf8a9_47.verbs, e.measure v check_0896c3aaf8a9_47.subject = .yes) ∧
    review check_0896c3aaf8a9_47 {e with outcome := f} = ((review check_0896c3aaf8a9_47 e).1, f check_0896c3aaf8a9_47.subject) :=
  ⟨recorded_iff check_0896c3aaf8a9_47 e, outcome_independent check_0896c3aaf8a9_47 e f⟩
example : tests check_0896c3aaf8a9_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第三条（节选）　统计的基本任务是对经济社会发展情况进行统计调查、统计分析，提供统计资料和统计咨询意见，实行统计监督。
制度和政策行动的记录与成效分核
-/
def check_931a7814ace7_3 : Rule :=
  ⟨"统计的基本任务是对经济社会发展情况进行统计调查、统计分析，提供统计资料和统计咨询意见，", ["实行"], "统计监督"⟩
theorem rule_931a7814ace7_3 (e : Evidence) (f : String → Fact) :
    ((review check_931a7814ace7_3 e).1 = .recorded ↔
      check_931a7814ace7_3.verbs ≠ [] ∧ e.scope check_931a7814ace7_3.context = .yes ∧
      e.sameSubject check_931a7814ace7_3.subject = .yes ∧
      ∀ v ∈ check_931a7814ace7_3.verbs, e.measure v check_931a7814ace7_3.subject = .yes) ∧
    review check_931a7814ace7_3 {e with outcome := f} = ((review check_931a7814ace7_3 e).1, f check_931a7814ace7_3.subject) :=
  ⟨recorded_iff check_931a7814ace7_3 e, outcome_independent check_931a7814ace7_3 e f⟩
example : tests check_931a7814ace7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十二条（节选）　城市绿化应保持历史特征和自然风貌，提倡立体绿化和家庭绿化，讲究绿化艺术。
制度和政策行动的记录与成效分核
-/
def check_1da57659e7a6_12 : Rule :=
  ⟨"城市绿化应保持历史特征和自然风貌，", ["提倡"], "立体绿化和家庭绿化，讲究绿化艺术"⟩
theorem rule_1da57659e7a6_12 (e : Evidence) (f : String → Fact) :
    ((review check_1da57659e7a6_12 e).1 = .recorded ↔
      check_1da57659e7a6_12.verbs ≠ [] ∧ e.scope check_1da57659e7a6_12.context = .yes ∧
      e.sameSubject check_1da57659e7a6_12.subject = .yes ∧
      ∀ v ∈ check_1da57659e7a6_12.verbs, e.measure v check_1da57659e7a6_12.subject = .yes) ∧
    review check_1da57659e7a6_12 {e with outcome := f} = ((review check_1da57659e7a6_12 e).1, f check_1da57659e7a6_12.subject) :=
  ⟨recorded_iff check_1da57659e7a6_12 e, outcome_independent check_1da57659e7a6_12 e f⟩
example : tests check_1da57659e7a6_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第三条（节选）　质量促进坚持质量第一、效益优先的理念，遵循党委领导、政府主导、部门联合、企业主体、行业自律、社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_c52b15759124_3 : Rule :=
  ⟨"质量促进", ["坚持"], "质量第一、效益优先的理念，遵循党委领导、政府主导、部门联合、企业主体、行业自律、社会参与的原则"⟩
theorem rule_c52b15759124_3 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_3 e).1 = .recorded ↔
      check_c52b15759124_3.verbs ≠ [] ∧ e.scope check_c52b15759124_3.context = .yes ∧
      e.sameSubject check_c52b15759124_3.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_3.verbs, e.measure v check_c52b15759124_3.subject = .yes) ∧
    review check_c52b15759124_3 {e with outcome := f} = ((review check_c52b15759124_3 e).1, f check_c52b15759124_3.subject) :=
  ⟨recorded_iff check_c52b15759124_3 e, outcome_independent check_c52b15759124_3 e f⟩
example : tests check_c52b15759124_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二十一条（节选）　实施品牌发展战略，围绕全省主导产业、优势产业和战略性新兴产业，开展高端品质认证，培育产品品牌、企业品牌、区域品牌。
制度和政策行动的记录与成效分核
-/
def check_c52b15759124_21 : Rule :=
  ⟨"实施品牌发展战略，围绕全省主导产业、优势产业和战略性新兴产业，", ["开展"], "高端品质认证，培育产品品牌、企业品牌、区域品牌"⟩
theorem rule_c52b15759124_21 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_21 e).1 = .recorded ↔
      check_c52b15759124_21.verbs ≠ [] ∧ e.scope check_c52b15759124_21.context = .yes ∧
      e.sameSubject check_c52b15759124_21.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_21.verbs, e.measure v check_c52b15759124_21.subject = .yes) ∧
    review check_c52b15759124_21 {e with outcome := f} = ((review check_c52b15759124_21 e).1, f check_c52b15759124_21.subject) :=
  ⟨recorded_iff check_c52b15759124_21 e, outcome_independent check_c52b15759124_21 e f⟩
example : tests check_c52b15759124_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四条（节选）　依靠全社会的力量，实行山、水、田、林、路综合治理，以生态效益为主，生态效益、经济效益、社会效益相结合。
制度和政策行动的记录与成效分核
-/
def check_e5ac3e7d973e_4 : Rule :=
  ⟨"依靠全社会的力量，", ["实行"], "山、水、田、林、路综合治理，以生态效益为主，生态效益、经济效益、社会效益相结合"⟩
theorem rule_e5ac3e7d973e_4 (e : Evidence) (f : String → Fact) :
    ((review check_e5ac3e7d973e_4 e).1 = .recorded ↔
      check_e5ac3e7d973e_4.verbs ≠ [] ∧ e.scope check_e5ac3e7d973e_4.context = .yes ∧
      e.sameSubject check_e5ac3e7d973e_4.subject = .yes ∧
      ∀ v ∈ check_e5ac3e7d973e_4.verbs, e.measure v check_e5ac3e7d973e_4.subject = .yes) ∧
    review check_e5ac3e7d973e_4 {e with outcome := f} = ((review check_e5ac3e7d973e_4 e).1, f check_e5ac3e7d973e_4.subject) :=
  ⟨recorded_iff check_e5ac3e7d973e_4 e, outcome_independent check_e5ac3e7d973e_4 e f⟩
example : tests check_e5ac3e7d973e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十九条（节选）　用材林实行小面积皆伐或择伐，采伐后应及时更新造林。
制度和政策行动的记录与成效分核
-/
def check_e5ac3e7d973e_39 : Rule :=
  ⟨"用材林", ["实行"], "小面积皆伐或择伐，采伐后应及时更新造林"⟩
theorem rule_e5ac3e7d973e_39 (e : Evidence) (f : String → Fact) :
    ((review check_e5ac3e7d973e_39 e).1 = .recorded ↔
      check_e5ac3e7d973e_39.verbs ≠ [] ∧ e.scope check_e5ac3e7d973e_39.context = .yes ∧
      e.sameSubject check_e5ac3e7d973e_39.subject = .yes ∧
      ∀ v ∈ check_e5ac3e7d973e_39.verbs, e.measure v check_e5ac3e7d973e_39.subject = .yes) ∧
    review check_e5ac3e7d973e_39 {e with outcome := f} = ((review check_e5ac3e7d973e_39 e).1, f check_e5ac3e7d973e_39.subject) :=
  ⟨recorded_iff check_e5ac3e7d973e_39 e, outcome_independent check_e5ac3e7d973e_39 e f⟩
example : tests check_e5ac3e7d973e_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
