import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第四条（节选）　水系流经的区人民政府、街道办事处应当做好本辖区水系保护相关工作。
正向行为及其限定核对
-/
def check_235a1e614333_4 : Rule :=
  ⟨"水系流经的区人民政府、街道办事处", .duty, none, "做好", "本辖区水系保护相关工作"⟩
theorem rule_235a1e614333_4 (e : Evidence) :
    review check_235a1e614333_4 e = .fulfilled ∨ review check_235a1e614333_4 e = .exercised ∨
      review check_235a1e614333_4 e = .prohibited ↔ occurred check_235a1e614333_4 e :=
  event_iff check_235a1e614333_4 e
example : tests check_235a1e614333_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第二十六条（节选）　市人大常委会组成人员不得担任国家行政机关、审判机关和检察机关的职务，
禁止行为与对象同案核对
-/
def check_bf5276af94bf_26 : Rule :=
  ⟨"市人大常委会组成人员", .ban, none, "担任", "国家行政机关、审判机关和检察机关的职务"⟩
theorem rule_bf5276af94bf_26 (e : Evidence) :
    review check_bf5276af94bf_26 e = .fulfilled ∨ review check_bf5276af94bf_26 e = .exercised ∨
      review check_bf5276af94bf_26 e = .prohibited ↔ occurred check_bf5276af94bf_26 e :=
  event_iff check_bf5276af94bf_26 e
example : tests check_bf5276af94bf_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第三十三条（节选）　已经认定和批准公布的历史文化名城名镇名村和传统村落应当列入古村落名录。
正向行为及其限定核对
-/
def check_726544264685_33 : Rule :=
  ⟨"已经认定和批准公布的历史文化名城名镇名村和传统村落", .duty, none, "列入", "古村落名录"⟩
theorem rule_726544264685_33 (e : Evidence) :
    review check_726544264685_33 e = .fulfilled ∨ review check_726544264685_33 e = .exercised ∨
      review check_726544264685_33 e = .prohibited ↔ occurred check_726544264685_33 e :=
  event_iff check_726544264685_33 e
example : tests check_726544264685_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第十七条（节选）　户外广告、牌匾的设置单位或者个人应当加强日常维护，
正向行为及其限定核对
-/
def check_4cba56d63f79_17 : Rule :=
  ⟨"户外广告、牌匾的设置单位或者个人", .duty, none, "加强", "日常维护"⟩
theorem rule_4cba56d63f79_17 (e : Evidence) :
    review check_4cba56d63f79_17 e = .fulfilled ∨ review check_4cba56d63f79_17 e = .exercised ∨
      review check_4cba56d63f79_17 e = .prohibited ↔ occurred check_4cba56d63f79_17 e :=
  event_iff check_4cba56d63f79_17 e
example : tests check_4cba56d63f79_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十三条（节选）　经批准进入自然保护区内的单位和个人，应当自觉保护自然资源、景观、设施和维护环境卫生，
正向行为及其限定核对
-/
def check_debea8418514_13 : Rule :=
  ⟨"经批准进入自然保护区内的单位和个人，", .duty, (some "自觉"), "保护", "自然资源、景观、设施和维护环境卫生"⟩
theorem rule_debea8418514_13 (e : Evidence) :
    review check_debea8418514_13 e = .fulfilled ∨ review check_debea8418514_13 e = .exercised ∨
      review check_debea8418514_13 e = .prohibited ↔ occurred check_debea8418514_13 e :=
  event_iff check_debea8418514_13 e
example : tests check_debea8418514_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第十四条（节选）　经批准进入保护区内的单位和个人，应当自觉保护自然资源、景观、设施和维护环境卫生。
正向行为及其限定核对
-/
def check_49b6eea29375_14 : Rule :=
  ⟨"经批准进入保护区内的单位和个人，", .duty, (some "自觉"), "保护", "自然资源、景观、设施和维护环境卫生"⟩
theorem rule_49b6eea29375_14 (e : Evidence) :
    review check_49b6eea29375_14 e = .fulfilled ∨ review check_49b6eea29375_14 e = .exercised ∨
      review check_49b6eea29375_14 e = .prohibited ↔ occurred check_49b6eea29375_14 e :=
  event_iff check_49b6eea29375_14 e
example : tests check_49b6eea29375_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第二十一条（节选）　河道、湖泊、沼泽的开发利用和从事生产经营项目，必须符合有关防洪滞洪功能，
正向行为及其限定核对
-/
def check_f6f1d07f3e52_21 : Rule :=
  ⟨"河道、湖泊、沼泽的开发利用和从事生产经营项目，", .duty, none, "符合", "有关防洪滞洪功能"⟩
theorem rule_f6f1d07f3e52_21 (e : Evidence) :
    review check_f6f1d07f3e52_21 e = .fulfilled ∨ review check_f6f1d07f3e52_21 e = .exercised ∨
      review check_f6f1d07f3e52_21 e = .prohibited ↔ occurred check_f6f1d07f3e52_21 e :=
  event_iff check_f6f1d07f3e52_21 e
example : tests check_f6f1d07f3e52_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第二十四条（节选）　防汛期间，在超过警戒水位堤防上行驶的车辆及进行生产施工作业等活动的单位和个人，必须服从防汛指挥部的统一指挥。
正向行为及其限定核对
-/
def check_f6f1d07f3e52_24 : Rule :=
  ⟨"防汛期间，在超过警戒水位堤防上行驶的车辆及进行生产施工作业等活动的单位和个人，", .duty, none, "服从", "防汛指挥部的统一指挥"⟩
theorem rule_f6f1d07f3e52_24 (e : Evidence) :
    review check_f6f1d07f3e52_24 e = .fulfilled ∨ review check_f6f1d07f3e52_24 e = .exercised ∨
      review check_f6f1d07f3e52_24 e = .prohibited ↔ occurred check_f6f1d07f3e52_24 e :=
  event_iff check_f6f1d07f3e52_24 e
example : tests check_f6f1d07f3e52_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第十二条（节选）　开发、利用水资源，应当服从防洪的总体规划和安排，
正向行为及其限定核对
-/
def check_d3f1b09438f5_12 : Rule :=
  ⟨"开发、利用水资源，", .duty, none, "服从", "防洪的总体规划和安排"⟩
theorem rule_d3f1b09438f5_12 (e : Evidence) :
    review check_d3f1b09438f5_12 e = .fulfilled ∨ review check_d3f1b09438f5_12 e = .exercised ∨
      review check_d3f1b09438f5_12 e = .prohibited ↔ occurred check_d3f1b09438f5_12 e :=
  event_iff check_d3f1b09438f5_12 e
example : tests check_d3f1b09438f5_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十六条（节选）　物业服务区域内供水、供电、供气、供热、通信、有线电视等专业经营单位，应当依法承担分户计量装置或者入户端口以外设施设备的维修、养护和更新改造责任。
正向行为及其限定核对
-/
def check_6ce3c5d2fad8_66 : Rule :=
  ⟨"物业服务区域内供水、供电、供气、供热、通信、有线电视等专业经营单位，", .duty, (some "依法"), "承担", "分户计量装置或者入户端口以外设施设备的维修、养护和更新改造责任"⟩
theorem rule_6ce3c5d2fad8_66 (e : Evidence) :
    review check_6ce3c5d2fad8_66 e = .fulfilled ∨ review check_6ce3c5d2fad8_66 e = .exercised ∨
      review check_6ce3c5d2fad8_66 e = .prohibited ↔ occurred check_6ce3c5d2fad8_66 e :=
  event_iff check_6ce3c5d2fad8_66 e
example : tests check_6ce3c5d2fad8_66 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十四条（节选）　绿地建设费用应当纳入建设工程总投资。
正向行为及其限定核对
-/
def check_e4e2300e5ea0_14 : Rule :=
  ⟨"绿地建设费用", .duty, none, "纳入", "建设工程总投资"⟩
theorem rule_e4e2300e5ea0_14 (e : Evidence) :
    review check_e4e2300e5ea0_14 e = .fulfilled ∨ review check_e4e2300e5ea0_14 e = .exercised ∨
      review check_e4e2300e5ea0_14 e = .prohibited ↔ occurred check_e4e2300e5ea0_14 e :=
  event_iff check_e4e2300e5ea0_14 e
example : tests check_e4e2300e5ea0_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第十三条（节选）　老城区内的历史街巷应当保持原有的视线道廊、空间尺度及历史原貌。
正向行为及其限定核对
-/
def check_f03be32c6508_13 : Rule :=
  ⟨"老城区内的历史街巷", .duty, none, "保持", "原有的视线道廊、空间尺度及历史原貌"⟩
theorem rule_f03be32c6508_13 (e : Evidence) :
    review check_f03be32c6508_13 e = .fulfilled ∨ review check_f03be32c6508_13 e = .exercised ∨
      review check_f03be32c6508_13 e = .prohibited ↔ occurred check_f03be32c6508_13 e :=
  event_iff check_f03be32c6508_13 e
example : tests check_f03be32c6508_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第十七条（节选）　老城区核心保护区内禁止设置户外广告、电子显示屏，
禁止行为与对象同案核对
-/
def check_f03be32c6508_17 : Rule :=
  ⟨"老城区核心保护区内", .ban, none, "设置", "户外广告、电子显示屏"⟩
theorem rule_f03be32c6508_17 (e : Evidence) :
    review check_f03be32c6508_17 e = .fulfilled ∨ review check_f03be32c6508_17 e = .exercised ∨
      review check_f03be32c6508_17 e = .prohibited ↔ occurred check_f03be32c6508_17 e :=
  event_iff check_f03be32c6508_17 e
example : tests check_f03be32c6508_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第二十九条（节选）　在老城区公共场所举行的各类群众性活动，组织者在活动举行前应当征得老城区保护机构的同意。
正向行为及其限定核对
-/
def check_f03be32c6508_29 : Rule :=
  ⟨"在老城区公共场所举行的各类群众性活动，组织者在活动举行前", .duty, none, "征得", "老城区保护机构的同意"⟩
theorem rule_f03be32c6508_29 (e : Evidence) :
    review check_f03be32c6508_29 e = .fulfilled ∨ review check_f03be32c6508_29 e = .exercised ∨
      review check_f03be32c6508_29 e = .prohibited ↔ occurred check_f03be32c6508_29 e :=
  event_iff check_f03be32c6508_29 e
example : tests check_f03be32c6508_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
