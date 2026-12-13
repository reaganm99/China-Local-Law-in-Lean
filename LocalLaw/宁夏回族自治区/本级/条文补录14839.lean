import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二条（节选）　本条例所称消费者，是指为生活消费需要购买、使用商品或者接受服务的个人和单位。
本法规术语与完整定义的双向比对
-/
def check_3bcca7453f14_2 : Rule :=
  ⟨"消费者", "为生活消费需要购买、使用商品或者接受服务的个人和单位"⟩
theorem rule_3bcca7453f14_2 (e : Review) :
    assess check_3bcca7453f14_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3bcca7453f14_2.term = .yes ∧
      ((e.description check_3bcca7453f14_2.meaning = .yes ∧ e.usage check_3bcca7453f14_2.term = .no) ∨
       (e.description check_3bcca7453f14_2.meaning = .no ∧ e.usage check_3bcca7453f14_2.term = .yes)) :=
  conflict_iff check_3bcca7453f14_2 e
example : tests check_3bcca7453f14_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第二条（节选）　本条例所称国家工作人员是指本自治区内的各级国家机关、社会团体、国营企业、事业单位和其他依照法律从事公务的人员。
本法规术语与完整定义的双向比对
-/
def check_f69ec1744fd5_2 : Rule :=
  ⟨"国家工作人员", "本自治区内的各级国家机关、社会团体、国营企业、事业单位和其他依照法律从事公务的人员"⟩
theorem rule_f69ec1744fd5_2 (e : Review) :
    assess check_f69ec1744fd5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f69ec1744fd5_2.term = .yes ∧
      ((e.description check_f69ec1744fd5_2.meaning = .yes ∧ e.usage check_f69ec1744fd5_2.term = .no) ∨
       (e.description check_f69ec1744fd5_2.meaning = .no ∧ e.usage check_f69ec1744fd5_2.term = .yes)) :=
  conflict_iff check_f69ec1744fd5_2 e
example : tests check_f69ec1744fd5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二条（节选）　本条例所称农业机械化，是指运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业生产技术水平和经济效益、生态效益的过程。
本法规术语与完整定义的双向比对
-/
def check_7e82613b92be_2 : Rule :=
  ⟨"农业机械化", "运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业生产技术水平和经济效益、生态效益的过程"⟩
theorem rule_7e82613b92be_2 (e : Review) :
    assess check_7e82613b92be_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7e82613b92be_2.term = .yes ∧
      ((e.description check_7e82613b92be_2.meaning = .yes ∧ e.usage check_7e82613b92be_2.term = .no) ∨
       (e.description check_7e82613b92be_2.meaning = .no ∧ e.usage check_7e82613b92be_2.term = .yes)) :=
  conflict_iff check_7e82613b92be_2 e
example : tests check_7e82613b92be_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三条（节选）　本条例所称劳动合同，是指用人单位与劳动者确立劳动关系，明确双方权利和义务的协议。
本法规术语与完整定义的双向比对
-/
def check_99e644f36e45_3 : Rule :=
  ⟨"劳动合同", "用人单位与劳动者确立劳动关系，明确双方权利和义务的协议"⟩
theorem rule_99e644f36e45_3 (e : Review) :
    assess check_99e644f36e45_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_99e644f36e45_3.term = .yes ∧
      ((e.description check_99e644f36e45_3.meaning = .yes ∧ e.usage check_99e644f36e45_3.term = .no) ∨
       (e.description check_99e644f36e45_3.meaning = .no ∧ e.usage check_99e644f36e45_3.term = .yes)) :=
  conflict_iff check_99e644f36e45_3 e
example : tests check_99e644f36e45_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二条（节选）　本办法所称侨眷是指华侨、归侨在国内的眷属，包括华侨、归侨的配偶，父母，子女及其配偶，兄弟姐妹，祖父母、外祖父母、孙子女、外孙子女，以及同华侨、归侨有长期抚养关系的其他亲属。
本法规术语与完整定义的双向比对
-/
def check_a65552261a7d_2 : Rule :=
  ⟨"侨眷", "华侨、归侨在国内的眷属，包括华侨、归侨的配偶，父母，子女及其配偶，兄弟姐妹，祖父母、外祖父母、孙子女、外孙子女，以及同华侨、归侨有长期抚养关系的其他亲属"⟩
theorem rule_a65552261a7d_2 (e : Review) :
    assess check_a65552261a7d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a65552261a7d_2.term = .yes ∧
      ((e.description check_a65552261a7d_2.meaning = .yes ∧ e.usage check_a65552261a7d_2.term = .no) ∨
       (e.description check_a65552261a7d_2.meaning = .no ∧ e.usage check_a65552261a7d_2.term = .yes)) :=
  conflict_iff check_a65552261a7d_2 e
example : tests check_a65552261a7d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第八条（节选）　本条例所称技术交易机构，是指以促进技术成果商品化为目的，从事技术交易活动的机构。
本法规术语与完整定义的双向比对
-/
def check_3a00ab540ea8_8 : Rule :=
  ⟨"技术交易机构", "以促进技术成果商品化为目的，从事技术交易活动的机构"⟩
theorem rule_3a00ab540ea8_8 (e : Review) :
    assess check_3a00ab540ea8_8 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a00ab540ea8_8.term = .yes ∧
      ((e.description check_3a00ab540ea8_8.meaning = .yes ∧ e.usage check_3a00ab540ea8_8.term = .no) ∨
       (e.description check_3a00ab540ea8_8.meaning = .no ∧ e.usage check_3a00ab540ea8_8.term = .yes)) :=
  conflict_iff check_3a00ab540ea8_8 e
example : tests check_3a00ab540ea8_8 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三条（节选）　本条例所称收费公路，是指按照公路法的规定，经批准依法收取车辆通行费的公路及其桥梁、隧道。
本法规术语与完整定义的双向比对
-/
def check_7c328f5835db_3 : Rule :=
  ⟨"收费公路", "按照公路法的规定，经批准依法收取车辆通行费的公路及其桥梁、隧道"⟩
theorem rule_7c328f5835db_3 (e : Review) :
    assess check_7c328f5835db_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7c328f5835db_3.term = .yes ∧
      ((e.description check_7c328f5835db_3.meaning = .yes ∧ e.usage check_7c328f5835db_3.term = .no) ∨
       (e.description check_7c328f5835db_3.meaning = .no ∧ e.usage check_7c328f5835db_3.term = .yes)) :=
  conflict_iff check_7c328f5835db_3 e
example : tests check_7c328f5835db_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第二条（节选）　本条例所称教育督导，是指县级以上人民政府依法对本行政区域内的教育工作及有关工作进行监督、检查、评估、指导的活动。
本法规术语与完整定义的双向比对
-/
def check_333fa1257d65_2 : Rule :=
  ⟨"教育督导", "县级以上人民政府依法对本行政区域内的教育工作及有关工作进行监督、检查、评估、指导的活动"⟩
theorem rule_333fa1257d65_2 (e : Review) :
    assess check_333fa1257d65_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_333fa1257d65_2.term = .yes ∧
      ((e.description check_333fa1257d65_2.meaning = .yes ∧ e.usage check_333fa1257d65_2.term = .no) ∨
       (e.description check_333fa1257d65_2.meaning = .no ∧ e.usage check_333fa1257d65_2.term = .yes)) :=
  conflict_iff check_333fa1257d65_2 e
example : tests check_333fa1257d65_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第三条（节选）　本条例所称各级各类学校，是指幼儿园、普通中小学、中等专业学校、职业学校、技工学校、成人学校、高等学校、特殊教育学校。
本法规术语与完整定义的双向比对
-/
def check_333fa1257d65_3 : Rule :=
  ⟨"各级各类学校", "幼儿园、普通中小学、中等专业学校、职业学校、技工学校、成人学校、高等学校、特殊教育学校"⟩
theorem rule_333fa1257d65_3 (e : Review) :
    assess check_333fa1257d65_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_333fa1257d65_3.term = .yes ∧
      ((e.description check_333fa1257d65_3.meaning = .yes ∧ e.usage check_333fa1257d65_3.term = .no) ∨
       (e.description check_333fa1257d65_3.meaning = .no ∧ e.usage check_333fa1257d65_3.term = .yes)) :=
  conflict_iff check_333fa1257d65_3 e
example : tests check_333fa1257d65_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第三条（节选）　本条例所称行政执法监督，是指上级行政机关基于行政隶属关系对下级行政机关的行政执法活动所实施的行政系统内部的层级监督。
本法规术语与完整定义的双向比对
-/
def check_59a581020a34_3 : Rule :=
  ⟨"行政执法监督", "上级行政机关基于行政隶属关系对下级行政机关的行政执法活动所实施的行政系统内部的层级监督"⟩
theorem rule_59a581020a34_3 (e : Review) :
    assess check_59a581020a34_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_59a581020a34_3.term = .yes ∧
      ((e.description check_59a581020a34_3.meaning = .yes ∧ e.usage check_59a581020a34_3.term = .no) ∨
       (e.description check_59a581020a34_3.meaning = .no ∧ e.usage check_59a581020a34_3.term = .yes)) :=
  conflict_iff check_59a581020a34_3 e
example : tests check_59a581020a34_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
