import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第二十七条（节选）　城市规划建设应当将建筑与居住区雨水收集利用、可渗透面积、蓝线划定与保护等海绵城市建设要求作为城市规划设计建设的重要内容，保持雨水径流特征在城市开发建设前后大体一致。
应为事项正反记录核对
-/
def check_8f1c9dab5d9a_27 : Rule :=
  ⟨"城市规划建设", .duty, "将建筑与居住区雨水收集利用、可渗透面积、蓝线划定与保护等海绵城市建设要求作为城市规划设计建设的重要内容，保持雨水径流特征在城市开发建设前后大体一致"⟩
theorem rule_8f1c9dab5d9a_27 (e : Evidence) :
    (review check_8f1c9dab5d9a_27 e = present check_8f1c9dab5d9a_27.mode ↔ eligible check_8f1c9dab5d9a_27 e ∧
      e.confirms check_8f1c9dab5d9a_27.conduct = .yes ∧ e.refutes check_8f1c9dab5d9a_27.conduct = .no) ∧
    (review check_8f1c9dab5d9a_27 e = absent check_8f1c9dab5d9a_27.mode ↔ eligible check_8f1c9dab5d9a_27 e ∧
      e.confirms check_8f1c9dab5d9a_27.conduct = .no ∧ e.refutes check_8f1c9dab5d9a_27.conduct = .yes) ∧
    (review check_8f1c9dab5d9a_27 e = .conflict ↔ eligible check_8f1c9dab5d9a_27 e ∧
      e.confirms check_8f1c9dab5d9a_27.conduct = .yes ∧ e.refutes check_8f1c9dab5d9a_27.conduct = .yes) :=
  outcomes check_8f1c9dab5d9a_27 e
example : tests check_8f1c9dab5d9a_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第十七条（节选）　排水户排放的污水不符合国家或者地方水质标准的，应当按照规定进行预处理，建设隔油池、沉泥井、沉砂池等污水预处理设施，并定期清疏，保障预处理设施正常运行。
应为事项正反记录核对
-/
def check_2a9b5e9f7e0f_17 : Rule :=
  ⟨"排水户排放的污水不符合国家或者地方水质标准的，", .duty, "按照规定进行预处理，建设隔油池、沉泥井、沉砂池等污水预处理设施，并定期清疏，保障预处理设施正常运行"⟩
theorem rule_2a9b5e9f7e0f_17 (e : Evidence) :
    (review check_2a9b5e9f7e0f_17 e = present check_2a9b5e9f7e0f_17.mode ↔ eligible check_2a9b5e9f7e0f_17 e ∧
      e.confirms check_2a9b5e9f7e0f_17.conduct = .yes ∧ e.refutes check_2a9b5e9f7e0f_17.conduct = .no) ∧
    (review check_2a9b5e9f7e0f_17 e = absent check_2a9b5e9f7e0f_17.mode ↔ eligible check_2a9b5e9f7e0f_17 e ∧
      e.confirms check_2a9b5e9f7e0f_17.conduct = .no ∧ e.refutes check_2a9b5e9f7e0f_17.conduct = .yes) ∧
    (review check_2a9b5e9f7e0f_17 e = .conflict ↔ eligible check_2a9b5e9f7e0f_17 e ∧
      e.confirms check_2a9b5e9f7e0f_17.conduct = .yes ∧ e.refutes check_2a9b5e9f7e0f_17.conduct = .yes) :=
  outcomes check_2a9b5e9f7e0f_17 e
example : tests check_2a9b5e9f7e0f_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第三条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、市场运作，坚持保障基本、适度普惠、就近便利、自愿选择。
应为事项正反记录核对
-/
def check_3ac151d1dd43_3 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、市场运作，坚持保障基本、适度普惠、就近便利、自愿选择"⟩
theorem rule_3ac151d1dd43_3 (e : Evidence) :
    (review check_3ac151d1dd43_3 e = present check_3ac151d1dd43_3.mode ↔ eligible check_3ac151d1dd43_3 e ∧
      e.confirms check_3ac151d1dd43_3.conduct = .yes ∧ e.refutes check_3ac151d1dd43_3.conduct = .no) ∧
    (review check_3ac151d1dd43_3 e = absent check_3ac151d1dd43_3.mode ↔ eligible check_3ac151d1dd43_3 e ∧
      e.confirms check_3ac151d1dd43_3.conduct = .no ∧ e.refutes check_3ac151d1dd43_3.conduct = .yes) ∧
    (review check_3ac151d1dd43_3 e = .conflict ↔ eligible check_3ac151d1dd43_3 e ∧
      e.confirms check_3ac151d1dd43_3.conduct = .yes ∧ e.refutes check_3ac151d1dd43_3.conduct = .yes) :=
  outcomes check_3ac151d1dd43_3 e
example : tests check_3ac151d1dd43_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第三十二条（节选）　12345政务服务便民热线统一受理有关居家养老服务的咨询、投诉、举报，有关部门应当按照职责及时处理。
应为事项正反记录核对
-/
def check_3ac151d1dd43_32 : Rule :=
  ⟨"12345政务服务便民热线统一受理有关居家养老服务的咨询、投诉、举报，有关部门", .duty, "按照职责及时处理"⟩
theorem rule_3ac151d1dd43_32 (e : Evidence) :
    (review check_3ac151d1dd43_32 e = present check_3ac151d1dd43_32.mode ↔ eligible check_3ac151d1dd43_32 e ∧
      e.confirms check_3ac151d1dd43_32.conduct = .yes ∧ e.refutes check_3ac151d1dd43_32.conduct = .no) ∧
    (review check_3ac151d1dd43_32 e = absent check_3ac151d1dd43_32.mode ↔ eligible check_3ac151d1dd43_32 e ∧
      e.confirms check_3ac151d1dd43_32.conduct = .no ∧ e.refutes check_3ac151d1dd43_32.conduct = .yes) ∧
    (review check_3ac151d1dd43_32 e = .conflict ↔ eligible check_3ac151d1dd43_32 e ∧
      e.confirms check_3ac151d1dd43_32.conduct = .yes ∧ e.refutes check_3ac151d1dd43_32.conduct = .yes) :=
  outcomes check_3ac151d1dd43_32 e
example : tests check_3ac151d1dd43_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第十四条（节选）　竣工验收合格后,施工单位应当向装修人出具工程质量保修书，并移交水、电、供暖、通讯等装饰装修竣工图。
应为事项正反记录核对
-/
def check_0ce9a52758d8_14 : Rule :=
  ⟨"竣工验收合格后,施工单位", .duty, "向装修人出具工程质量保修书，并移交水、电、供暖、通讯等装饰装修竣工图"⟩
theorem rule_0ce9a52758d8_14 (e : Evidence) :
    (review check_0ce9a52758d8_14 e = present check_0ce9a52758d8_14.mode ↔ eligible check_0ce9a52758d8_14 e ∧
      e.confirms check_0ce9a52758d8_14.conduct = .yes ∧ e.refutes check_0ce9a52758d8_14.conduct = .no) ∧
    (review check_0ce9a52758d8_14 e = absent check_0ce9a52758d8_14.mode ↔ eligible check_0ce9a52758d8_14 e ∧
      e.confirms check_0ce9a52758d8_14.conduct = .no ∧ e.refutes check_0ce9a52758d8_14.conduct = .yes) ∧
    (review check_0ce9a52758d8_14 e = .conflict ↔ eligible check_0ce9a52758d8_14 e ∧
      e.confirms check_0ce9a52758d8_14.conduct = .yes ∧ e.refutes check_0ce9a52758d8_14.conduct = .yes) :=
  outcomes check_0ce9a52758d8_14 e
example : tests check_0ce9a52758d8_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第十八条（节选）　已实行物业管理的小区，装修人在住宅装饰装修工程开工前，应当事先告知物业服务企业。
应为事项正反记录核对
-/
def check_0ce9a52758d8_18 : Rule :=
  ⟨"已实行物业管理的小区，装修人在住宅装饰装修工程开工前，", .duty, "事先告知物业服务企业"⟩
theorem rule_0ce9a52758d8_18 (e : Evidence) :
    (review check_0ce9a52758d8_18 e = present check_0ce9a52758d8_18.mode ↔ eligible check_0ce9a52758d8_18 e ∧
      e.confirms check_0ce9a52758d8_18.conduct = .yes ∧ e.refutes check_0ce9a52758d8_18.conduct = .no) ∧
    (review check_0ce9a52758d8_18 e = absent check_0ce9a52758d8_18.mode ↔ eligible check_0ce9a52758d8_18 e ∧
      e.confirms check_0ce9a52758d8_18.conduct = .no ∧ e.refutes check_0ce9a52758d8_18.conduct = .yes) ∧
    (review check_0ce9a52758d8_18 e = .conflict ↔ eligible check_0ce9a52758d8_18 e ∧
      e.confirms check_0ce9a52758d8_18.conduct = .yes ∧ e.refutes check_0ce9a52758d8_18.conduct = .yes) :=
  outcomes check_0ce9a52758d8_18 e
example : tests check_0ce9a52758d8_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第四十条（节选）　鼓励、支持公民、法人和其他组织参与淮海战役红色资源保护相关志愿服务活动，淮海战役红色资源相关管理单位应当为志愿服务活动提供便利。
应为事项正反记录核对
-/
def check_d47625cdd606_40 : Rule :=
  ⟨"鼓励、支持公民、法人和其他组织参与淮海战役红色资源保护相关志愿服务活动，淮海战役红色资源相关管理单位", .duty, "为志愿服务活动提供便利"⟩
theorem rule_d47625cdd606_40 (e : Evidence) :
    (review check_d47625cdd606_40 e = present check_d47625cdd606_40.mode ↔ eligible check_d47625cdd606_40 e ∧
      e.confirms check_d47625cdd606_40.conduct = .yes ∧ e.refutes check_d47625cdd606_40.conduct = .no) ∧
    (review check_d47625cdd606_40 e = absent check_d47625cdd606_40.mode ↔ eligible check_d47625cdd606_40 e ∧
      e.confirms check_d47625cdd606_40.conduct = .no ∧ e.refutes check_d47625cdd606_40.conduct = .yes) ∧
    (review check_d47625cdd606_40 e = .conflict ↔ eligible check_d47625cdd606_40 e ∧
      e.confirms check_d47625cdd606_40.conduct = .yes ∧ e.refutes check_d47625cdd606_40.conduct = .yes) :=
  outcomes check_d47625cdd606_40 e
example : tests check_d47625cdd606_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第九条（节选）　建设单位应当保证电梯的供电电源符合国家和省有关标准。
应为事项正反记录核对
-/
def check_daae9d32e122_9 : Rule :=
  ⟨"建设单位", .duty, "保证电梯的供电电源符合国家和省有关标准"⟩
theorem rule_daae9d32e122_9 (e : Evidence) :
    (review check_daae9d32e122_9 e = present check_daae9d32e122_9.mode ↔ eligible check_daae9d32e122_9 e ∧
      e.confirms check_daae9d32e122_9.conduct = .yes ∧ e.refutes check_daae9d32e122_9.conduct = .no) ∧
    (review check_daae9d32e122_9 e = absent check_daae9d32e122_9.mode ↔ eligible check_daae9d32e122_9 e ∧
      e.confirms check_daae9d32e122_9.conduct = .no ∧ e.refutes check_daae9d32e122_9.conduct = .yes) ∧
    (review check_daae9d32e122_9 e = .conflict ↔ eligible check_daae9d32e122_9 e ∧
      e.confirms check_daae9d32e122_9.conduct = .yes ∧ e.refutes check_daae9d32e122_9.conduct = .yes) :=
  outcomes check_daae9d32e122_9 e
example : tests check_daae9d32e122_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
