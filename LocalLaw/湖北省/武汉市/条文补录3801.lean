import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第三条（节选）　学校安全工作应当遵循预防为主、属地管理、社会参与、综合治理的原则。
原则适用核对
-/
def check_7833e3d77cd0_3 : Rule := ⟨"学校安全工作", none, .principle, "预防为主、属地管理、社会参与、综合治理的原则",
    "预防为主、属地管理、社会参与、综合治理的原则", [], none⟩
theorem rule_7833e3d77cd0_3 (e : Evidence) :
    review check_7833e3d77cd0_3 e = .unmet ↔ gap check_7833e3d77cd0_3 e :=
  gap_iff check_7833e3d77cd0_3 e
example : tests check_7833e3d77cd0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第三条（节选）　人民调解应当遵循依法合理、自愿平等、公平公正、及时便民、不限制当事人诉讼权利的原则。
原则适用核对
-/
def check_48547aa4c076_3 : Rule := ⟨"人民调解", none, .principle, "依法合理、自愿平等、公平公正、及时便民、不限制当事人诉讼权利的原则",
    "依法合理、自愿平等、公平公正、及时便民、不限制当事人诉讼权利的原则", [], none⟩
theorem rule_48547aa4c076_3 (e : Evidence) :
    review check_48547aa4c076_3 e = .unmet ↔ gap check_48547aa4c076_3 e :=
  gap_iff check_48547aa4c076_3 e
example : tests check_48547aa4c076_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第二条（节选）　本市行政区域内的一切组织和个人均应当遵守本条例。
遵守执行核对
-/
def check_5ddc593e2fa8_2 : Rule := ⟨"本市行政区域内的一切组织和个人均", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5ddc593e2fa8_2 (e : Evidence) :
    review check_5ddc593e2fa8_2 e = .unmet ↔ gap check_5ddc593e2fa8_2 e :=
  gap_iff check_5ddc593e2fa8_2 e
example : tests check_5ddc593e2fa8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第三条（节选）　企业和企业经营者权益保护工作应当遵循依法、平等、全面、共同参与的原则。
原则适用核对
-/
def check_eea03cf3f952_3 : Rule := ⟨"企业和企业经营者权益保护工作", none, .principle, "依法、平等、全面、共同参与的原则",
    "依法、平等、全面、共同参与的原则", [], none⟩
theorem rule_eea03cf3f952_3 (e : Evidence) :
    review check_eea03cf3f952_3 e = .unmet ↔ gap check_eea03cf3f952_3 e :=
  gap_iff check_eea03cf3f952_3 e
example : tests check_eea03cf3f952_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三条（节选）　全民健身活动应当遵循政府主导、全民参与、因地制宜、灵活多样和科学文明的原则。
原则适用核对
-/
def check_bb68b8c52b37_3 : Rule := ⟨"全民健身活动", none, .principle, "政府主导、全民参与、因地制宜、灵活多样和科学文明的原则",
    "政府主导、全民参与、因地制宜、灵活多样和科学文明的原则", [], none⟩
theorem rule_bb68b8c52b37_3 (e : Evidence) :
    review check_bb68b8c52b37_3 e = .unmet ↔ gap check_bb68b8c52b37_3 e :=
  gap_iff check_bb68b8c52b37_3 e
example : tests check_bb68b8c52b37_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第三条（节选）　地质灾害防治应当遵循预防为主、避让与治理相结合、突出重点、综合减灾的原则。
原则适用核对
-/
def check_e1a445aef35f_3 : Rule := ⟨"地质灾害防治", none, .principle, "预防为主、避让与治理相结合、突出重点、综合减灾的原则",
    "预防为主、避让与治理相结合、突出重点、综合减灾的原则", [], none⟩
theorem rule_e1a445aef35f_3 (e : Evidence) :
    review check_e1a445aef35f_3 e = .unmet ↔ gap check_e1a445aef35f_3 e :=
  gap_iff check_e1a445aef35f_3 e
example : tests check_e1a445aef35f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第二十七条（节选）　新建、改建或扩建城市道路、交通枢纽站、大型商业街区、旅游景点、体育场馆和住宅小区等，应当按照城市公共客运交通发展规划配建、增建公共交通场站设施。
依规办理核对
-/
def check_1af9c50b099a_27 : Rule := ⟨"新建、改建或扩建城市道路、交通枢纽站、大型商业街区、旅游景点、体育场馆和住宅小区等，", none, .applyRule, "城市公共客运交通发展规划",
    "城市公共客运交通发展规划", [], some "配建、增建公共交通场站设施"⟩
theorem rule_1af9c50b099a_27 (e : Evidence) :
    review check_1af9c50b099a_27 e = .unmet ↔ gap check_1af9c50b099a_27 e :=
  gap_iff check_1af9c50b099a_27 e
example : tests check_1af9c50b099a_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十五条（节选）　城市更新项目中具有重要历史价值、文化价值或者特定规划要求的建筑物，应当按照法律、法规规定以及经批准的城市更新片区策划方案等进行保护。
依规办理核对
-/
def check_88e8154fb0b1_35 : Rule := ⟨"城市更新项目中具有重要历史价值、文化价值或者特定规划要求的建筑物，", none, .applyRule, "法律、法规",
    "法律、法规", [], some "规定以及经批准的城市更新片区策划方案等进行保护"⟩
theorem rule_88e8154fb0b1_35 (e : Evidence) :
    review check_88e8154fb0b1_35 e = .unmet ↔ gap check_88e8154fb0b1_35 e :=
  gap_iff check_88e8154fb0b1_35 e
example : tests check_88e8154fb0b1_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第六条（节选）　宗教团体、宗教活动场所应当坚持独立自主自办的原则。
原则适用核对
-/
def check_95f689ff31a6_6 : Rule := ⟨"宗教团体、宗教活动场所", none, .principle, "独立自主自办的原则",
    "独立自主自办的原则", [], none⟩
theorem rule_95f689ff31a6_6 (e : Evidence) :
    review check_95f689ff31a6_6 e = .unmet ↔ gap check_95f689ff31a6_6 e :=
  gap_iff check_95f689ff31a6_6 e
example : tests check_95f689ff31a6_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三十八条（节选）　对废弃电器电子产品、报废机动车船、废轮胎、废铅酸电池等特定产品进行回收、拆解或者再利用，应当符合有关法律、法规的规定以及国家相关标准、技术规范要求。
符合要求核对
-/
def check_f13be06f7fe1_38 : Rule := ⟨"对废弃电器电子产品、报废机动车船、废轮胎、废铅酸电池等特定产品进行回收、拆解或者再利用，", none, .matchRule, "有关法律、法规的规定以及国家相关标准、技术规范要求",
    "有关法律、法规的规定以及国家相关标准、技术规范要求", [], none⟩
theorem rule_f13be06f7fe1_38 (e : Evidence) :
    review check_f13be06f7fe1_38 e = .unmet ↔ gap check_f13be06f7fe1_38 e :=
  gap_iff check_f13be06f7fe1_38 e
example : tests check_f13be06f7fe1_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_d0d85bf6baa2_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_d0d85bf6baa2_2 (e : Evidence) :
    review check_d0d85bf6baa2_2 e = .unmet ↔ gap check_d0d85bf6baa2_2 e :=
  gap_iff check_d0d85bf6baa2_2 e
example : tests check_d0d85bf6baa2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第六条（节选）　劳动保障、财政、工商、税务、安全生产监督管理等有关行政管理部门，应当按照各自的职责支持工会实施本条例。
依规办理核对
-/
def check_045fd4103b9f_6 : Rule := ⟨"劳动保障、财政、工商、税务、安全生产监督管理等有关行政管理部门，", none, .applyRule, "各自的职责",
    "各自的职责", [], some "支持工会实施本条例"⟩
theorem rule_045fd4103b9f_6 (e : Evidence) :
    review check_045fd4103b9f_6 e = .unmet ↔ gap check_045fd4103b9f_6 e :=
  gap_iff check_045fd4103b9f_6 e
example : tests check_045fd4103b9f_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第三条（节选）　在本市行政区域内从事文化经营活动的单位和个人，必须遵守有关法律、法规和本办法。
遵守执行核对
-/
def check_1ec5836c191b_3 : Rule := ⟨"在本市行政区域内从事文化经营活动的单位和个人，", some "本市行政区域内", .observe, "有关法律、法规和本办法",
    "有关法律、法规和本办法", [], none⟩
theorem rule_1ec5836c191b_3 (e : Evidence) :
    review check_1ec5836c191b_3 e = .unmet ↔ gap check_1ec5836c191b_3 e :=
  gap_iff check_1ec5836c191b_3 e
example : tests check_1ec5836c191b_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第三条（节选）　物业管理应当遵循党建引领、业主自治、社区协调、政府监管、多方参与的原则。
原则适用核对
-/
def check_e20e554c4e88_3 : Rule := ⟨"物业管理", none, .principle, "党建引领、业主自治、社区协调、政府监管、多方参与的原则",
    "党建引领、业主自治、社区协调、政府监管、多方参与的原则", [], none⟩
theorem rule_e20e554c4e88_3 (e : Evidence) :
    review check_e20e554c4e88_3 e = .unmet ↔ gap check_e20e554c4e88_3 e :=
  gap_iff check_e20e554c4e88_3 e
example : tests check_e20e554c4e88_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第四条（节选）　终身学习促进工作应当遵循政府主导、社会参与、统筹协调、资源共享的原则。
原则适用核对
-/
def check_f4d256f462ea_4 : Rule := ⟨"终身学习促进工作", none, .principle, "政府主导、社会参与、统筹协调、资源共享的原则",
    "政府主导、社会参与、统筹协调、资源共享的原则", [], none⟩
theorem rule_f4d256f462ea_4 (e : Evidence) :
    review check_f4d256f462ea_4 e = .unmet ↔ gap check_f4d256f462ea_4 e :=
  gap_iff check_f4d256f462ea_4 e
example : tests check_f4d256f462ea_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第三条（节选）　预算审查监督应当遵循依法实施、公开透明、突出重点、注重实效的原则。
原则适用核对
-/
def check_335eeeeaddca_3 : Rule := ⟨"预算审查监督", none, .principle, "依法实施、公开透明、突出重点、注重实效的原则",
    "依法实施", ["公开透明", "突出重点", "注重实效"], none⟩
theorem rule_335eeeeaddca_3 (e : Evidence) :
    review check_335eeeeaddca_3 e = .unmet ↔ gap check_335eeeeaddca_3 e :=
  gap_iff check_335eeeeaddca_3 e
example : tests check_335eeeeaddca_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第三条（节选）　台湾同胞投资应当遵守国家法律、法规。
遵守执行核对
-/
def check_22888001b60e_3 : Rule := ⟨"台湾同胞投资", none, .observe, "国家法律、法规",
    "国家法律、法规", [], none⟩
theorem rule_22888001b60e_3 (e : Evidence) :
    review check_22888001b60e_3 e = .unmet ↔ gap check_22888001b60e_3 e :=
  gap_iff check_22888001b60e_3 e
example : tests check_22888001b60e_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第七条（节选）　开发区内的企业、事业单位及其他组织和个人，必须遵守中华人民共和国的法律、法规和湖北省、武汉市的地方性法规。
遵守执行核对
-/
def check_159c8e3f5e67_7 : Rule := ⟨"开发区内的企业、事业单位及其他组织和个人，", none, .observe, "中华人民共和国的法律、法规和湖北省、武汉市的地方性法规",
    "中华人民共和国的法律、法规和湖北省、武汉市的地方性法规", [], none⟩
theorem rule_159c8e3f5e67_7 (e : Evidence) :
    review check_159c8e3f5e67_7 e = .unmet ↔ gap check_159c8e3f5e67_7 e :=
  gap_iff check_159c8e3f5e67_7 e
example : tests check_159c8e3f5e67_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
