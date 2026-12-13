import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第三条（节选）　本条例所称城市地下综合管廊（以下简称综合管廊），是指建于城市地下，用于集中容纳电力、通信、广播电视、给水、排水、热力、燃气等城市工程管线的构筑物及附属设施。
地方用语在完整释义下的个案归类
-/
def check_917b78c19c03_3 : Rule :=
  ⟨"城市地下综合管廊（以下简称综合管廊）", "建于城市地下，用于集中容纳电力、通信、广播电视、给水、排水、热力、燃气等城市工程管线的构筑物及附属设施"⟩
theorem rule_917b78c19c03_3 (e : Review) :
    assess check_917b78c19c03_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_917b78c19c03_3.term = .yes ∧
      ((e.description check_917b78c19c03_3.meaning = .yes ∧ e.usage check_917b78c19c03_3.term = .no) ∨
       (e.description check_917b78c19c03_3.meaning = .no ∧ e.usage check_917b78c19c03_3.term = .yes)) :=
  conflict_iff check_917b78c19c03_3 e
example : tests check_917b78c19c03_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第三条（节选）　本条例所称房屋使用安全管理，是指为保障房屋使用安全所进行的管理活动，包括房屋安全使用、房屋安全鉴定、危险房屋治理和监督检查。
地方用语在完整释义下的个案归类
-/
def check_6308d9e71cf0_3 : Rule :=
  ⟨"房屋使用安全管理", "为保障房屋使用安全所进行的管理活动，包括房屋安全使用、房屋安全鉴定、危险房屋治理和监督检查"⟩
theorem rule_6308d9e71cf0_3 (e : Review) :
    assess check_6308d9e71cf0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6308d9e71cf0_3.term = .yes ∧
      ((e.description check_6308d9e71cf0_3.meaning = .yes ∧ e.usage check_6308d9e71cf0_3.term = .no) ∨
       (e.description check_6308d9e71cf0_3.meaning = .no ∧ e.usage check_6308d9e71cf0_3.term = .yes)) :=
  conflict_iff check_6308d9e71cf0_3 e
example : tests check_6308d9e71cf0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十六条（节选）　本条例所称的开发区，是指西安高新技术产业开发区、西安经济技术开发区、西安曲江新区、西安浐灞生态区、陕西航空经济技术开发区、陕西航天经济技术开发区等。
地方用语在完整释义下的个案归类
-/
def check_9d14d03d1de7_26 : Rule :=
  ⟨"开发区", "西安高新技术产业开发区、西安经济技术开发区、西安曲江新区、西安浐灞生态区、陕西航空经济技术开发区、陕西航天经济技术开发区等"⟩
theorem rule_9d14d03d1de7_26 (e : Review) :
    assess check_9d14d03d1de7_26 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9d14d03d1de7_26.term = .yes ∧
      ((e.description check_9d14d03d1de7_26.meaning = .yes ∧ e.usage check_9d14d03d1de7_26.term = .no) ∨
       (e.description check_9d14d03d1de7_26.meaning = .no ∧ e.usage check_9d14d03d1de7_26.term = .yes)) :=
  conflict_iff check_9d14d03d1de7_26 e
example : tests check_9d14d03d1de7_26 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第二条（节选）　本条例所称档案管理，是指档案的收集、移交、保管、鉴定、利用和行政管理。
地方用语在完整释义下的个案归类
-/
def check_99e3e5a0c876_2 : Rule :=
  ⟨"档案管理", "档案的收集、移交、保管、鉴定、利用和行政管理"⟩
theorem rule_99e3e5a0c876_2 (e : Review) :
    assess check_99e3e5a0c876_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_99e3e5a0c876_2.term = .yes ∧
      ((e.description check_99e3e5a0c876_2.meaning = .yes ∧ e.usage check_99e3e5a0c876_2.term = .no) ∨
       (e.description check_99e3e5a0c876_2.meaning = .no ∧ e.usage check_99e3e5a0c876_2.term = .yes)) :=
  conflict_iff check_99e3e5a0c876_2 e
example : tests check_99e3e5a0c876_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第二条（节选）　本条例所称气象灾害，是指暴雨、高温、低温、干旱、大风、雷电、冰雹、大雪、大雾、霜（冰）冻、寒潮、沙尘暴、干热风、连阴雨等灾害性天气所造成的灾害，以及由于上述气象因素引起的山体滑坡、泥石流、火灾、洪涝、大气污染等衍生灾害。
地方用语在完整释义下的个案归类
-/
def check_d54a50f9525d_2 : Rule :=
  ⟨"气象灾害", "暴雨、高温、低温、干旱、大风、雷电、冰雹、大雪、大雾、霜（冰）冻、寒潮、沙尘暴、干热风、连阴雨等灾害性天气所造成的灾害，以及由于上述气象因素引起的山体滑坡、泥石流、火灾、洪涝、大气污染等衍生灾害"⟩
theorem rule_d54a50f9525d_2 (e : Review) :
    assess check_d54a50f9525d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d54a50f9525d_2.term = .yes ∧
      ((e.description check_d54a50f9525d_2.meaning = .yes ∧ e.usage check_d54a50f9525d_2.term = .no) ∨
       (e.description check_d54a50f9525d_2.meaning = .no ∧ e.usage check_d54a50f9525d_2.term = .yes)) :=
  conflict_iff check_d54a50f9525d_2 e
example : tests check_d54a50f9525d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第二条（节选）　本条例所称涉案物品，是指司法机关、行政执法机关、海关和仲裁机构办理刑事、民事、行政和执行案件中需要确认价格的标的物，包括各种有形、无形资产。
地方用语在完整释义下的个案归类
-/
def check_c82fa09f88f7_2 : Rule :=
  ⟨"涉案物品", "司法机关、行政执法机关、海关和仲裁机构办理刑事、民事、行政和执行案件中需要确认价格的标的物，包括各种有形、无形资产"⟩
theorem rule_c82fa09f88f7_2 (e : Review) :
    assess check_c82fa09f88f7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c82fa09f88f7_2.term = .yes ∧
      ((e.description check_c82fa09f88f7_2.meaning = .yes ∧ e.usage check_c82fa09f88f7_2.term = .no) ∨
       (e.description check_c82fa09f88f7_2.meaning = .no ∧ e.usage check_c82fa09f88f7_2.term = .yes)) :=
  conflict_iff check_c82fa09f88f7_2 e
example : tests check_c82fa09f88f7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第三条（节选）　本条例所称的生活垃圾，指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地方用语在完整释义下的个案归类
-/
def check_bd90f033091b_3 : Rule :=
  ⟨"生活垃圾", "在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物"⟩
theorem rule_bd90f033091b_3 (e : Review) :
    assess check_bd90f033091b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bd90f033091b_3.term = .yes ∧
      ((e.description check_bd90f033091b_3.meaning = .yes ∧ e.usage check_bd90f033091b_3.term = .no) ∨
       (e.description check_bd90f033091b_3.meaning = .no ∧ e.usage check_bd90f033091b_3.term = .yes)) :=
  conflict_iff check_bd90f033091b_3 e
example : tests check_bd90f033091b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第二条（节选）　本条例所称经纪人，是指为交易双方提供中介服务、收取佣金的组织或个人。
地方用语在完整释义下的个案归类
-/
def check_4aaf1f404228_2 : Rule :=
  ⟨"经纪人", "为交易双方提供中介服务、收取佣金的组织或个人"⟩
theorem rule_4aaf1f404228_2 (e : Review) :
    assess check_4aaf1f404228_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4aaf1f404228_2.term = .yes ∧
      ((e.description check_4aaf1f404228_2.meaning = .yes ∧ e.usage check_4aaf1f404228_2.term = .no) ∨
       (e.description check_4aaf1f404228_2.meaning = .no ∧ e.usage check_4aaf1f404228_2.term = .yes)) :=
  conflict_iff check_4aaf1f404228_2 e
example : tests check_4aaf1f404228_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第二条（节选）　本规定所称行政审批中介服务（以下简称中介服务），是指审批部门在行政审批时，要求申请人委托企业、事业单位、社会组织等机构（以下统称中介服务机构）开展的作为办理行政审批条件的有偿服务，包括各类技术审查、论证、评估、评价、检验、检测、鉴证、鉴定、证明、咨询、试验等。
地方用语在完整释义下的个案归类
-/
def check_9e51e4e5653c_2 : Rule :=
  ⟨"行政审批中介服务（以下简称中介服务）", "审批部门在行政审批时，要求申请人委托企业、事业单位、社会组织等机构（以下统称中介服务机构）开展的作为办理行政审批条件的有偿服务，包括各类技术审查、论证、评估、评价、检验、检测、鉴证、鉴定、证明、咨询、试验等"⟩
theorem rule_9e51e4e5653c_2 (e : Review) :
    assess check_9e51e4e5653c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9e51e4e5653c_2.term = .yes ∧
      ((e.description check_9e51e4e5653c_2.meaning = .yes ∧ e.usage check_9e51e4e5653c_2.term = .no) ∨
       (e.description check_9e51e4e5653c_2.meaning = .no ∧ e.usage check_9e51e4e5653c_2.term = .yes)) :=
  conflict_iff check_9e51e4e5653c_2 e
example : tests check_9e51e4e5653c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
