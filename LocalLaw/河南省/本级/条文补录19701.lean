import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十五条（节选）　其中，未获得省人民代表大会通过的地方性法规案，应当提请省人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_8f72b9c1c125_55 : Rule :=
  ⟨"其中，未获得省人民代表大会通过的地方性法规案，", "本分句依上下文确定的适用主体", "", "提请省人民代表大会审议决定", .duty⟩
theorem rule_8f72b9c1c125_55 (e : Evidence) :
    review check_8f72b9c1c125_55 e = outcome check_8f72b9c1c125_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f72b9c1c125_55.context = .yes ∧ e.party check_8f72b9c1c125_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f72b9c1c125_55.action = .yes ∧ qualification check_8f72b9c1c125_55 e = .yes :=
  review_iff check_8f72b9c1c125_55 e
example : tests check_8f72b9c1c125_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十四条（节选）　各级人民政府应当采取措施，确保本行政区域内基本农田的数量不得减少，质量不得降低。
分句前提与独立义务核查
-/
def check_f35c2731f1ab_14 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "采取措施", .duty⟩
theorem rule_f35c2731f1ab_14 (e : Evidence) :
    review check_f35c2731f1ab_14 e = outcome check_f35c2731f1ab_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f35c2731f1ab_14.context = .yes ∧ e.party check_f35c2731f1ab_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f35c2731f1ab_14.action = .yes ∧ qualification check_f35c2731f1ab_14 e = .yes :=
  review_iff check_f35c2731f1ab_14 e
example : tests check_f35c2731f1ab_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十一条（节选）　未依法取得安全生产许可证的生产经营单位，不得从事该项生产活动。
分句前提与独立禁止事项核查
-/
def check_7112b0c8b543_31 : Rule :=
  ⟨"未依法取得安全生产许可证的生产经营单位，", "本分句依上下文确定的适用主体", "", "从事该项生产活动", .ban⟩
theorem rule_7112b0c8b543_31 (e : Evidence) :
    review check_7112b0c8b543_31 e = outcome check_7112b0c8b543_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_31.context = .yes ∧ e.party check_7112b0c8b543_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_31.action = .yes ∧ qualification check_7112b0c8b543_31 e = .yes :=
  review_iff check_7112b0c8b543_31 e
example : tests check_7112b0c8b543_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十三条（节选）　宗教活动场所应当于每年第一季度向主管的人民政府宗教事务部门提交上一年度的管理情况报告。
分句前提与独立义务核查
-/
def check_8ac7202f8442_23 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教活动场所", "", "于每年第一季度向主管的人民政府宗教事务部门提交上一年度的管理情况报告", .duty⟩
theorem rule_8ac7202f8442_23 (e : Evidence) :
    review check_8ac7202f8442_23 e = outcome check_8ac7202f8442_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ac7202f8442_23.context = .yes ∧ e.party check_8ac7202f8442_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ac7202f8442_23.action = .yes ∧ qualification check_8ac7202f8442_23 e = .yes :=
  review_iff check_8ac7202f8442_23 e
example : tests check_8ac7202f8442_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三十七条（节选）　各级人民政府应当重视和发展少数民族人口较多地方的医疗卫生事业，在卫生专项资金、医疗设备、医务人员配备等方面应当给予特殊照顾。
分句前提与独立义务核查
-/
def check_07f843d22685_37 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "重视和发展少数民族人口较多地方的医疗卫生事业", .duty⟩
theorem rule_07f843d22685_37 (e : Evidence) :
    review check_07f843d22685_37 e = outcome check_07f843d22685_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_07f843d22685_37.context = .yes ∧ e.party check_07f843d22685_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07f843d22685_37.action = .yes ∧ qualification check_07f843d22685_37 e = .yes :=
  review_iff check_07f843d22685_37 e
example : tests check_07f843d22685_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第六条（节选）　医疗保健机构应当在有关工作场所设置禁止非医学需要的胎儿性别鉴定和选择性别人工终止妊娠的醒目标志。
分句前提与独立义务核查
-/
def check_009fc2d4fca4_6 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗保健机构", "", "在有关工作场所设置禁止非医学需要的胎儿性别鉴定和选择性别人工终止妊娠的醒目标志", .duty⟩
theorem rule_009fc2d4fca4_6 (e : Evidence) :
    review check_009fc2d4fca4_6 e = outcome check_009fc2d4fca4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_009fc2d4fca4_6.context = .yes ∧ e.party check_009fc2d4fca4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_009fc2d4fca4_6.action = .yes ∧ qualification check_009fc2d4fca4_6 e = .yes :=
  review_iff check_009fc2d4fca4_6 e
example : tests check_009fc2d4fca4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第四十二条（节选）　在发生洪水灾害的地区，黄河河务、水利、电力、通信、交通运输等部门，应当做好所管辖水毁工程的修复工作，所需费用应当优先列入有关主管部门年度建设计划。
分句前提与独立义务核查
-/
def check_ae42efeacc0d_42 : Rule :=
  ⟨"在发生洪水灾害的地区，黄河河务、水利、电力、通信、交通运输等部门，", "本分句依上下文确定的适用主体", "", "做好所管辖水毁工程的修复工作", .duty⟩
theorem rule_ae42efeacc0d_42 (e : Evidence) :
    review check_ae42efeacc0d_42 e = outcome check_ae42efeacc0d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae42efeacc0d_42.context = .yes ∧ e.party check_ae42efeacc0d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae42efeacc0d_42.action = .yes ∧ qualification check_ae42efeacc0d_42 e = .yes :=
  review_iff check_ae42efeacc0d_42 e
example : tests check_ae42efeacc0d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
