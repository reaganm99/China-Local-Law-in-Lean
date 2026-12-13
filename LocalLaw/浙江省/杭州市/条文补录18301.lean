import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第十三条（节选）　杭州市人民政府有关部门和度假区所在地的人民政府应为度假区的建设发展创造良好条件。
单字义务词与主语或事项与履行记录
-/
def check_c878bac02b72_13 : Rule :=
  ⟨"杭州市人民政府有关部门和度假区所在地的人民政府", .subject, "应为度假区的建设发展创造良好条件"⟩
theorem rule_c878bac02b72_13 (e : Evidence) :
    review check_c878bac02b72_13 e = .supports ↔ e.scope check_c878bac02b72_13.lead = .yes ∧
      e.subject check_c878bac02b72_13.lead = .yes ∧ frameMatches check_c878bac02b72_13 e = .yes ∧ e.excepted = .no ∧
      found check_c878bac02b72_13 e true = true ∧ found check_c878bac02b72_13 e false = false :=
  support_iff check_c878bac02b72_13 e
example : tests check_c878bac02b72_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第十九条（节选）　度假区内的企业职工出国、出境进行技术考察、技术交流和从事本企业商务活动，有关部门应按规定简化出入境审批手续。
单字义务词与主语或事项与履行记录
-/
def check_c878bac02b72_19 : Rule :=
  ⟨"度假区内的企业职工出国、出境进行技术考察、技术交流和从事本企业商务活动，有关部门", .subject, "应按规定简化出入境审批手续"⟩
theorem rule_c878bac02b72_19 (e : Evidence) :
    review check_c878bac02b72_19 e = .supports ↔ e.scope check_c878bac02b72_19.lead = .yes ∧
      e.subject check_c878bac02b72_19.lead = .yes ∧ frameMatches check_c878bac02b72_19 e = .yes ∧ e.excepted = .no ∧
      found check_c878bac02b72_19 e true = true ∧ found check_c878bac02b72_19 e false = false :=
  support_iff check_c878bac02b72_19 e
example : tests check_c878bac02b72_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第十五条（节选）　公园绿化应合理配置植物群落，注重生态效应和园林造景，提高公园绿化园艺水平。
单字义务词与主语或事项与履行记录
-/
def check_f8c0ebd8656b_15 : Rule :=
  ⟨"公园绿化", .subject, "应合理配置植物群落，注重生态效应和园林造景，提高公园绿化园艺水平"⟩
theorem rule_f8c0ebd8656b_15 (e : Evidence) :
    review check_f8c0ebd8656b_15 e = .supports ↔ e.scope check_f8c0ebd8656b_15.lead = .yes ∧
      e.subject check_f8c0ebd8656b_15.lead = .yes ∧ frameMatches check_f8c0ebd8656b_15 e = .yes ∧ e.excepted = .no ∧
      found check_f8c0ebd8656b_15 e true = true ∧ found check_f8c0ebd8656b_15 e false = false :=
  support_iff check_f8c0ebd8656b_15 e
example : tests check_f8c0ebd8656b_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第十九条（节选）　公园业主单位应按照法律、法规的有关规定，制定游园守则和公园安全管理制度，落实防范措施，加强安全管理，以保障游客安全。
单字义务词与主语或事项与履行记录
-/
def check_f8c0ebd8656b_19 : Rule :=
  ⟨"公园业主单位", .subject, "应按照法律、法规的有关规定，制定游园守则和公园安全管理制度，落实防范措施，加强安全管理，以保障游客安全"⟩
theorem rule_f8c0ebd8656b_19 (e : Evidence) :
    review check_f8c0ebd8656b_19 e = .supports ↔ e.scope check_f8c0ebd8656b_19.lead = .yes ∧
      e.subject check_f8c0ebd8656b_19.lead = .yes ∧ frameMatches check_f8c0ebd8656b_19 e = .yes ∧ e.excepted = .no ∧
      found check_f8c0ebd8656b_19 e true = true ∧ found check_f8c0ebd8656b_19 e false = false :=
  support_iff check_f8c0ebd8656b_19 e
example : tests check_f8c0ebd8656b_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十三条（节选）　需取用城市规划区内地下水作为供水水源的，应经水行政主管部门批准。
单字义务词与前件与履行记录
-/
def check_0d59ff57251f_13 : Rule :=
  ⟨"需取用城市规划区内地下水作为供水水源的，", .condition, "应经水行政主管部门批准"⟩
theorem rule_0d59ff57251f_13 (e : Evidence) :
    review check_0d59ff57251f_13 e = .supports ↔ e.scope check_0d59ff57251f_13.lead = .yes ∧
      e.subject check_0d59ff57251f_13.lead = .yes ∧ frameMatches check_0d59ff57251f_13 e = .yes ∧ e.excepted = .no ∧
      found check_0d59ff57251f_13 e true = true ∧ found check_0d59ff57251f_13 e false = false :=
  support_iff check_0d59ff57251f_13 e
example : tests check_0d59ff57251f_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第二条（节选）　杭州市行政区域范围内的单位和个人应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_e7f66d2f8b24_2 : Rule :=
  ⟨"杭州市行政区域范围内的单位和个人", .subject, "应遵守本条例"⟩
theorem rule_e7f66d2f8b24_2 (e : Evidence) :
    review check_e7f66d2f8b24_2 e = .supports ↔ e.scope check_e7f66d2f8b24_2.lead = .yes ∧
      e.subject check_e7f66d2f8b24_2.lead = .yes ∧ frameMatches check_e7f66d2f8b24_2 e = .yes ∧ e.excepted = .no ∧
      found check_e7f66d2f8b24_2 e true = true ∧ found check_e7f66d2f8b24_2 e false = false :=
  support_iff check_e7f66d2f8b24_2 e
example : tests check_e7f66d2f8b24_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二十五条（节选）　西湖内种植的各种水生植物，应根据景观的要求合理布局，科学管理。
单字义务词与主语或事项与履行记录
-/
def check_e397102dc86f_25 : Rule :=
  ⟨"西湖内种植的各种水生植物，", .subject, "应根据景观的要求合理布局，科学管理"⟩
theorem rule_e397102dc86f_25 (e : Evidence) :
    review check_e397102dc86f_25 e = .supports ↔ e.scope check_e397102dc86f_25.lead = .yes ∧
      e.subject check_e397102dc86f_25.lead = .yes ∧ frameMatches check_e397102dc86f_25 e = .yes ∧ e.excepted = .no ∧
      found check_e397102dc86f_25 e true = true ∧ found check_e397102dc86f_25 e false = false :=
  support_iff check_e397102dc86f_25 e
example : tests check_e397102dc86f_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第二条（节选）　本市市区任何单位和个人均应遵守本规定。
单字义务词与主语或事项与履行记录
-/
def check_f08faaa45063_2 : Rule :=
  ⟨"本市市区任何单位和个人均", .subject, "应遵守本规定"⟩
theorem rule_f08faaa45063_2 (e : Evidence) :
    review check_f08faaa45063_2 e = .supports ↔ e.scope check_f08faaa45063_2.lead = .yes ∧
      e.subject check_f08faaa45063_2.lead = .yes ∧ frameMatches check_f08faaa45063_2 e = .yes ∧ e.excepted = .no ∧
      found check_f08faaa45063_2 e true = true ∧ found check_f08faaa45063_2 e false = false :=
  support_iff check_f08faaa45063_2 e
example : tests check_f08faaa45063_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第二条（节选）　在西湖风景名胜区及其外围保护地带范围内从事相关活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_c7039608f55f_2 : Rule :=
  ⟨"在西湖风景名胜区及其外围保护地带范围内从事相关活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_c7039608f55f_2 (e : Evidence) :
    review check_c7039608f55f_2 e = .supports ↔ e.scope check_c7039608f55f_2.lead = .yes ∧
      e.subject check_c7039608f55f_2.lead = .yes ∧ frameMatches check_c7039608f55f_2 e = .yes ∧ e.excepted = .no ∧
      found check_c7039608f55f_2 e true = true ∧ found check_c7039608f55f_2 e false = false :=
  support_iff check_c7039608f55f_2 e
example : tests check_c7039608f55f_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
