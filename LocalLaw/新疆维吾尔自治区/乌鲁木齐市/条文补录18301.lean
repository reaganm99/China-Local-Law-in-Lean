import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第三条（节选）　本市行政区域内公民、法人和其他组织应遵守本规定。
单字义务词与主语或事项与履行记录
-/
def check_cb2b2b2597cb_3 : Rule :=
  ⟨"本市行政区域内公民、法人和其他组织", .subject, "应遵守本规定"⟩
theorem rule_cb2b2b2597cb_3 (e : Evidence) :
    review check_cb2b2b2597cb_3 e = .supports ↔ e.scope check_cb2b2b2597cb_3.lead = .yes ∧
      e.subject check_cb2b2b2597cb_3.lead = .yes ∧ frameMatches check_cb2b2b2597cb_3 e = .yes ∧ e.excepted = .no ∧
      found check_cb2b2b2597cb_3 e true = true ∧ found check_cb2b2b2597cb_3 e false = false :=
  support_iff check_cb2b2b2597cb_3 e
example : tests check_cb2b2b2597cb_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第二十三条（节选）　发生灾害或者紧急事故不能正常供水的，城市供水企业应在抢修的同时通知用户，尽快恢复正常供水，并向水务行政主管部门报告。
单字义务词与前件与履行记录
-/
def check_59caad0b5898_23 : Rule :=
  ⟨"发生灾害或者紧急事故不能正常供水的，城市供水企业", .condition, "应在抢修的同时通知用户，尽快恢复正常供水，并向水务行政主管部门报告"⟩
theorem rule_59caad0b5898_23 (e : Evidence) :
    review check_59caad0b5898_23 e = .supports ↔ e.scope check_59caad0b5898_23.lead = .yes ∧
      e.subject check_59caad0b5898_23.lead = .yes ∧ frameMatches check_59caad0b5898_23 e = .yes ∧ e.excepted = .no ∧
      found check_59caad0b5898_23 e true = true ∧ found check_59caad0b5898_23 e false = false :=
  support_iff check_59caad0b5898_23 e
example : tests check_59caad0b5898_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第四十条（节选）　进行可能影响城市供水设施安全的施工或其他活动的，应事先征得水务行政主管部门和产权所有者同意。
单字义务词与前件与履行记录
-/
def check_59caad0b5898_40 : Rule :=
  ⟨"进行可能影响城市供水设施安全的施工或其他活动的，", .condition, "应事先征得水务行政主管部门和产权所有者同意"⟩
theorem rule_59caad0b5898_40 (e : Evidence) :
    review check_59caad0b5898_40 e = .supports ↔ e.scope check_59caad0b5898_40.lead = .yes ∧
      e.subject check_59caad0b5898_40.lead = .yes ∧ frameMatches check_59caad0b5898_40 e = .yes ∧ e.excepted = .no ∧
      found check_59caad0b5898_40 e true = true ∧ found check_59caad0b5898_40 e false = false :=
  support_iff check_59caad0b5898_40 e
example : tests check_59caad0b5898_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十一条（节选）　机关、团体、企事业单位产生的垃圾应自行清运或委托环境卫生专业单位有偿清运。
单字义务词与主语或事项与履行记录
-/
def check_c566d4a0ec6d_21 : Rule :=
  ⟨"机关、团体、企事业单位产生的垃圾", .subject, "应自行清运或委托环境卫生专业单位有偿清运"⟩
theorem rule_c566d4a0ec6d_21 (e : Evidence) :
    review check_c566d4a0ec6d_21 e = .supports ↔ e.scope check_c566d4a0ec6d_21.lead = .yes ∧
      e.subject check_c566d4a0ec6d_21.lead = .yes ∧ frameMatches check_c566d4a0ec6d_21 e = .yes ∧ e.excepted = .no ∧
      found check_c566d4a0ec6d_21 e true = true ∧ found check_c566d4a0ec6d_21 e false = false :=
  support_iff check_c566d4a0ec6d_21 e
example : tests check_c566d4a0ec6d_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十五条（节选）　由街道办事处聘用清扫人员负责清扫保洁的巷道，该巷道内的居民和单位应按规定缴纳服务费。
单字义务词与主语或事项与履行记录
-/
def check_c566d4a0ec6d_25 : Rule :=
  ⟨"由街道办事处聘用清扫人员负责清扫保洁的巷道，该巷道内的居民和单位", .subject, "应按规定缴纳服务费"⟩
theorem rule_c566d4a0ec6d_25 (e : Evidence) :
    review check_c566d4a0ec6d_25 e = .supports ↔ e.scope check_c566d4a0ec6d_25.lead = .yes ∧
      e.subject check_c566d4a0ec6d_25.lead = .yes ∧ frameMatches check_c566d4a0ec6d_25 e = .yes ∧ e.excepted = .no ∧
      found check_c566d4a0ec6d_25 e true = true ∧ found check_c566d4a0ec6d_25 e false = false :=
  support_iff check_c566d4a0ec6d_25 e
example : tests check_c566d4a0ec6d_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十八条（节选）　单位和城市居民都有清除冰雪的义务，应在规定时间内将责任地段的冰雪清除干净。
单字义务词与主语或事项与履行记录
-/
def check_c566d4a0ec6d_28 : Rule :=
  ⟨"单位和城市居民都有清除冰雪的义务，", .subject, "应在规定时间内将责任地段的冰雪清除干净"⟩
theorem rule_c566d4a0ec6d_28 (e : Evidence) :
    review check_c566d4a0ec6d_28 e = .supports ↔ e.scope check_c566d4a0ec6d_28.lead = .yes ∧
      e.subject check_c566d4a0ec6d_28.lead = .yes ∧ frameMatches check_c566d4a0ec6d_28 e = .yes ∧ e.excepted = .no ∧
      found check_c566d4a0ec6d_28 e true = true ∧ found check_c566d4a0ec6d_28 e false = false :=
  support_iff check_c566d4a0ec6d_28 e
example : tests check_c566d4a0ec6d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三十条（节选）　单位和城市居民倾倒冰雪的，应按规定的时间和指定的地点倾倒。
单字义务词与前件与履行记录
-/
def check_c566d4a0ec6d_30 : Rule :=
  ⟨"单位和城市居民倾倒冰雪的，", .condition, "应按规定的时间和指定的地点倾倒"⟩
theorem rule_c566d4a0ec6d_30 (e : Evidence) :
    review check_c566d4a0ec6d_30 e = .supports ↔ e.scope check_c566d4a0ec6d_30.lead = .yes ∧
      e.subject check_c566d4a0ec6d_30.lead = .yes ∧ frameMatches check_c566d4a0ec6d_30 e = .yes ∧ e.excepted = .no ∧
      found check_c566d4a0ec6d_30 e true = true ∧ found check_c566d4a0ec6d_30 e false = false :=
  support_iff check_c566d4a0ec6d_30 e
example : tests check_c566d4a0ec6d_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十条（节选）　城市排水建设工程项目的设计、施工、监理，应依法进行招投标。
单字义务词与主语或事项与履行记录
-/
def check_50a753d7c8bd_10 : Rule :=
  ⟨"城市排水建设工程项目的设计、施工、监理，", .subject, "应依法进行招投标"⟩
theorem rule_50a753d7c8bd_10 (e : Evidence) :
    review check_50a753d7c8bd_10 e = .supports ↔ e.scope check_50a753d7c8bd_10.lead = .yes ∧
      e.subject check_50a753d7c8bd_10.lead = .yes ∧ frameMatches check_50a753d7c8bd_10 e = .yes ∧ e.excepted = .no ∧
      found check_50a753d7c8bd_10 e true = true ∧ found check_50a753d7c8bd_10 e false = false :=
  support_iff check_50a753d7c8bd_10 e
example : tests check_50a753d7c8bd_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十一条（节选）　排水单位因意外将有毒、有害或易燃、易爆物质排入城市排水设施的，应立即向水务和市环境保护、公安以及所辖区、县水务等部门报告，并采取应急处理措施。
单字义务词与前件与履行记录
-/
def check_50a753d7c8bd_21 : Rule :=
  ⟨"排水单位因意外将有毒、有害或易燃、易爆物质排入城市排水设施的，", .condition, "应立即向水务和市环境保护、公安以及所辖区、县水务等部门报告，并采取应急处理措施"⟩
theorem rule_50a753d7c8bd_21 (e : Evidence) :
    review check_50a753d7c8bd_21 e = .supports ↔ e.scope check_50a753d7c8bd_21.lead = .yes ∧
      e.subject check_50a753d7c8bd_21.lead = .yes ∧ frameMatches check_50a753d7c8bd_21 e = .yes ∧ e.excepted = .no ∧
      found check_50a753d7c8bd_21 e true = true ∧ found check_50a753d7c8bd_21 e false = false :=
  support_iff check_50a753d7c8bd_21 e
example : tests check_50a753d7c8bd_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三十四条（节选）　用热户改变用热面积或者用热户发生变更的，应到供热企业办理有关手续，重新签订供用热合同。
单字义务词与前件与履行记录
-/
def check_b5316fb27c78_34 : Rule :=
  ⟨"用热户改变用热面积或者用热户发生变更的，", .condition, "应到供热企业办理有关手续，重新签订供用热合同"⟩
theorem rule_b5316fb27c78_34 (e : Evidence) :
    review check_b5316fb27c78_34 e = .supports ↔ e.scope check_b5316fb27c78_34.lead = .yes ∧
      e.subject check_b5316fb27c78_34.lead = .yes ∧ frameMatches check_b5316fb27c78_34 e = .yes ∧ e.excepted = .no ∧
      found check_b5316fb27c78_34 e true = true ∧ found check_b5316fb27c78_34 e false = false :=
  support_iff check_b5316fb27c78_34 e
example : tests check_b5316fb27c78_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第四十二条（节选）　供热企业可委托单位或个人代收代缴热费，委托时应签订代收代缴服务合同，并支付代办费用。
单字义务词与办理场合与履行记录
-/
def check_b5316fb27c78_42 : Rule :=
  ⟨"供热企业可委托单位或个人代收代缴热费，委托时", .event, "应签订代收代缴服务合同，并支付代办费用"⟩
theorem rule_b5316fb27c78_42 (e : Evidence) :
    review check_b5316fb27c78_42 e = .supports ↔ e.scope check_b5316fb27c78_42.lead = .yes ∧
      e.subject check_b5316fb27c78_42.lead = .yes ∧ frameMatches check_b5316fb27c78_42 e = .yes ∧ e.excepted = .no ∧
      found check_b5316fb27c78_42 e true = true ∧ found check_b5316fb27c78_42 e false = false :=
  support_iff check_b5316fb27c78_42 e
example : tests check_b5316fb27c78_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第二条（节选）　本市城市规划区内使用公共供水和自建设施供水的单位和个人应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_e2be91c522d3_2 : Rule :=
  ⟨"本市城市规划区内使用公共供水和自建设施供水的单位和个人", .subject, "应遵守本条例"⟩
theorem rule_e2be91c522d3_2 (e : Evidence) :
    review check_e2be91c522d3_2 e = .supports ↔ e.scope check_e2be91c522d3_2.lead = .yes ∧
      e.subject check_e2be91c522d3_2.lead = .yes ∧ frameMatches check_e2be91c522d3_2 e = .yes ∧ e.excepted = .no ∧
      found check_e2be91c522d3_2 e true = true ∧ found check_e2be91c522d3_2 e false = false :=
  support_iff check_e2be91c522d3_2 e
example : tests check_e2be91c522d3_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第五条（节选）　城市节约用水应纳入本市国民经济和社会发展规划。
单字义务词与主语或事项与履行记录
-/
def check_e2be91c522d3_5 : Rule :=
  ⟨"城市节约用水", .subject, "应纳入本市国民经济和社会发展规划"⟩
theorem rule_e2be91c522d3_5 (e : Evidence) :
    review check_e2be91c522d3_5 e = .supports ↔ e.scope check_e2be91c522d3_5.lead = .yes ∧
      e.subject check_e2be91c522d3_5.lead = .yes ∧ frameMatches check_e2be91c522d3_5 e = .yes ∧ e.excepted = .no ∧
      found check_e2be91c522d3_5 e true = true ∧ found check_e2be91c522d3_5 e false = false :=
  support_iff check_e2be91c522d3_5 e
example : tests check_e2be91c522d3_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第十二条（节选）　超计划用水的单位，应按有关规定缴纳超计划用水加价水费。
单字义务词与主语或事项与履行记录
-/
def check_e2be91c522d3_12 : Rule :=
  ⟨"超计划用水的单位，", .subject, "应按有关规定缴纳超计划用水加价水费"⟩
theorem rule_e2be91c522d3_12 (e : Evidence) :
    review check_e2be91c522d3_12 e = .supports ↔ e.scope check_e2be91c522d3_12.lead = .yes ∧
      e.subject check_e2be91c522d3_12.lead = .yes ∧ frameMatches check_e2be91c522d3_12 e = .yes ∧ e.excepted = .no ∧
      found check_e2be91c522d3_12 e true = true ∧ found check_e2be91c522d3_12 e false = false :=
  support_iff check_e2be91c522d3_12 e
example : tests check_e2be91c522d3_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第十六条（节选）　新建、改建、扩建工程应按国家规定建设相应的节约用水设施，并与主体工程同时设计、同时施工、同时投入使用。
单字义务词与主语或事项与履行记录
-/
def check_e2be91c522d3_16 : Rule :=
  ⟨"新建、改建、扩建工程", .subject, "应按国家规定建设相应的节约用水设施，并与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_e2be91c522d3_16 (e : Evidence) :
    review check_e2be91c522d3_16 e = .supports ↔ e.scope check_e2be91c522d3_16.lead = .yes ∧
      e.subject check_e2be91c522d3_16.lead = .yes ∧ frameMatches check_e2be91c522d3_16 e = .yes ∧ e.excepted = .no ∧
      found check_e2be91c522d3_16 e true = true ∧ found check_e2be91c522d3_16 e false = false :=
  support_iff check_e2be91c522d3_16 e
example : tests check_e2be91c522d3_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十七条（节选）　因不可抗力或突发事故造成城市道路照明设施损坏的，有关单位和个人应保护事故现场，并及时通知路灯管理机构进行抢修。
单字义务词与前件与履行记录
-/
def check_8486c41c8afe_17 : Rule :=
  ⟨"因不可抗力或突发事故造成城市道路照明设施损坏的，有关单位和个人", .condition, "应保护事故现场，并及时通知路灯管理机构进行抢修"⟩
theorem rule_8486c41c8afe_17 (e : Evidence) :
    review check_8486c41c8afe_17 e = .supports ↔ e.scope check_8486c41c8afe_17.lead = .yes ∧
      e.subject check_8486c41c8afe_17.lead = .yes ∧ frameMatches check_8486c41c8afe_17 e = .yes ∧ e.excepted = .no ∧
      found check_8486c41c8afe_17 e true = true ∧ found check_8486c41c8afe_17 e false = false :=
  support_iff check_8486c41c8afe_17 e
example : tests check_8486c41c8afe_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第十七条（节选）　城市道路出现险情，影响交通安全时，城市道路行政主管部门或公安交通管理部门应积极采取措施，保证过往车辆和行人安全。
单字义务词与办理场合与履行记录
-/
def check_5263dfcf94ea_17 : Rule :=
  ⟨"城市道路出现险情，影响交通安全时，城市道路行政主管部门或公安交通管理部门", .event, "应积极采取措施，保证过往车辆和行人安全"⟩
theorem rule_5263dfcf94ea_17 (e : Evidence) :
    review check_5263dfcf94ea_17 e = .supports ↔ e.scope check_5263dfcf94ea_17.lead = .yes ∧
      e.subject check_5263dfcf94ea_17.lead = .yes ∧ frameMatches check_5263dfcf94ea_17 e = .yes ∧ e.excepted = .no ∧
      found check_5263dfcf94ea_17 e true = true ∧ found check_5263dfcf94ea_17 e false = false :=
  support_iff check_5263dfcf94ea_17 e
example : tests check_5263dfcf94ea_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第十六条（节选）　设置发布的户外商业、公益广告应按规定标明户外广告设置审批字号。
单字义务词与主语或事项与履行记录
-/
def check_b8a3b682fcd5_16 : Rule :=
  ⟨"设置发布的户外商业、公益广告", .subject, "应按规定标明户外广告设置审批字号"⟩
theorem rule_b8a3b682fcd5_16 (e : Evidence) :
    review check_b8a3b682fcd5_16 e = .supports ↔ e.scope check_b8a3b682fcd5_16.lead = .yes ∧
      e.subject check_b8a3b682fcd5_16.lead = .yes ∧ frameMatches check_b8a3b682fcd5_16 e = .yes ∧ e.excepted = .no ∧
      found check_b8a3b682fcd5_16 e true = true ∧ found check_b8a3b682fcd5_16 e false = false :=
  support_iff check_b8a3b682fcd5_16 e
example : tests check_b8a3b682fcd5_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第六条（节选）　开发利用水资源应符合水资源规划。
单字义务词与主语或事项与履行记录
-/
def check_d381e2ed950a_6 : Rule :=
  ⟨"开发利用水资源", .subject, "应符合水资源规划"⟩
theorem rule_d381e2ed950a_6 (e : Evidence) :
    review check_d381e2ed950a_6 e = .supports ↔ e.scope check_d381e2ed950a_6.lead = .yes ∧
      e.subject check_d381e2ed950a_6.lead = .yes ∧ frameMatches check_d381e2ed950a_6 e = .yes ∧ e.excepted = .no ∧
      found check_d381e2ed950a_6 e true = true ∧ found check_d381e2ed950a_6 e false = false :=
  support_iff check_d381e2ed950a_6 e
example : tests check_d381e2ed950a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第十九条（节选）　申请取水的单位和个人，应依法向市水行政主管部门提交取水申请。
单字义务词与主语或事项与履行记录
-/
def check_d381e2ed950a_19 : Rule :=
  ⟨"申请取水的单位和个人，", .subject, "应依法向市水行政主管部门提交取水申请"⟩
theorem rule_d381e2ed950a_19 (e : Evidence) :
    review check_d381e2ed950a_19 e = .supports ↔ e.scope check_d381e2ed950a_19.lead = .yes ∧
      e.subject check_d381e2ed950a_19.lead = .yes ∧ frameMatches check_d381e2ed950a_19 e = .yes ∧ e.excepted = .no ∧
      found check_d381e2ed950a_19 e true = true ∧ found check_d381e2ed950a_19 e false = false :=
  support_iff check_d381e2ed950a_19 e
example : tests check_d381e2ed950a_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第二十一条（节选）　高新区的企业应按规定向管委会的财政、企业管理部门报送相关报表，并接受监督。
单字义务词与主语或事项与履行记录
-/
def check_e0ec2a3c178f_21 : Rule :=
  ⟨"高新区的企业", .subject, "应按规定向管委会的财政、企业管理部门报送相关报表，并接受监督"⟩
theorem rule_e0ec2a3c178f_21 (e : Evidence) :
    review check_e0ec2a3c178f_21 e = .supports ↔ e.scope check_e0ec2a3c178f_21.lead = .yes ∧
      e.subject check_e0ec2a3c178f_21.lead = .yes ∧ frameMatches check_e0ec2a3c178f_21 e = .yes ∧ e.excepted = .no ∧
      found check_e0ec2a3c178f_21 e true = true ∧ found check_e0ec2a3c178f_21 e false = false :=
  support_iff check_e0ec2a3c178f_21 e
example : tests check_e0ec2a3c178f_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第二十二条（节选）　高新区企业的变更、歇业或终止经营，须报管委会和批准机关登记备案，并到工商、税务等部门办理相应手续。
单字义务词与主语或事项与履行记录
-/
def check_e0ec2a3c178f_22 : Rule :=
  ⟨"高新区企业的变更、歇业或终止经营，", .subject, "须报管委会和批准机关登记备案，并到工商、税务等部门办理相应手续"⟩
theorem rule_e0ec2a3c178f_22 (e : Evidence) :
    review check_e0ec2a3c178f_22 e = .supports ↔ e.scope check_e0ec2a3c178f_22.lead = .yes ∧
      e.subject check_e0ec2a3c178f_22.lead = .yes ∧ frameMatches check_e0ec2a3c178f_22 e = .yes ∧ e.excepted = .no ∧
      found check_e0ec2a3c178f_22 e true = true ∧ found check_e0ec2a3c178f_22 e false = false :=
  support_iff check_e0ec2a3c178f_22 e
example : tests check_e0ec2a3c178f_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第二十五条（节选）　高新区的企业应依法参加社会保险统筹，执行国家有关劳资福利的规定，实行安全生产和劳动保护，保障劳动者的合法权益。
单字义务词与主语或事项与履行记录
-/
def check_e0ec2a3c178f_25 : Rule :=
  ⟨"高新区的企业", .subject, "应依法参加社会保险统筹，执行国家有关劳资福利的规定，实行安全生产和劳动保护，保障劳动者的合法权益"⟩
theorem rule_e0ec2a3c178f_25 (e : Evidence) :
    review check_e0ec2a3c178f_25 e = .supports ↔ e.scope check_e0ec2a3c178f_25.lead = .yes ∧
      e.subject check_e0ec2a3c178f_25.lead = .yes ∧ frameMatches check_e0ec2a3c178f_25 e = .yes ∧ e.excepted = .no ∧
      found check_e0ec2a3c178f_25 e true = true ∧ found check_e0ec2a3c178f_25 e false = false :=
  support_iff check_e0ec2a3c178f_25 e
example : tests check_e0ec2a3c178f_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
