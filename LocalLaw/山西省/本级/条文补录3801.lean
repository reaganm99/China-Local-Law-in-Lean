import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十六条（节选）　担任职工董事、职工监事，应当符合公司法规定的任职条件。
符合要求核对
-/
def check_eae9ad3893a9_36 : Rule := ⟨"担任职工董事、职工监事，", none, .matchRule, "公司法规定的任职条件",
    "公司法规定的任职条件", [], none⟩
theorem rule_eae9ad3893a9_36 (e : Evidence) :
    review check_eae9ad3893a9_36 e = .unmet ↔ gap check_eae9ad3893a9_36 e :=
  gap_iff check_eae9ad3893a9_36 e
example : tests check_eae9ad3893a9_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二条（节选）　在本省行政区域内从事土地整治及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_eda67111f45a_2 : Rule := ⟨"在本省行政区域内从事土地整治及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_eda67111f45a_2 (e : Evidence) :
    review check_eda67111f45a_2 e = .unmet ↔ gap check_eda67111f45a_2 e :=
  gap_iff check_eda67111f45a_2 e
example : tests check_eda67111f45a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第三条（节选）　土地整治应当坚持统筹规划、因地制宜、数量和质量并重、优化土地利用结构、提高土地利用率、保护和改善生态环境的原则。
原则适用核对
-/
def check_eda67111f45a_3 : Rule := ⟨"土地整治", none, .principle, "统筹规划、因地制宜、数量和质量并重、优化土地利用结构、提高土地利用率、保护和改善生态环境的原则",
    "统筹规划、因地制宜、数量和质量并重、优化土地利用结构、提高土地利用率、保护和改善生态环境的原则", [], none⟩
theorem rule_eda67111f45a_3 (e : Evidence) :
    review check_eda67111f45a_3 e = .unmet ↔ gap check_eda67111f45a_3 e :=
  gap_iff check_eda67111f45a_3 e
example : tests check_eda67111f45a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第十五条（节选）　矿山企业或者建设单位应当根据地质灾害危险性评估结果，配套建设地质灾害治理工程。
办理依据核对
-/
def check_97375abc40cf_15 : Rule := ⟨"矿山企业或者建设单位", none, .basedOn, "地质灾害危险性评估结果",
    "地质灾害危险性评估结果", [], some "配套建设地质灾害治理工程"⟩
theorem rule_97375abc40cf_15 (e : Evidence) :
    review check_97375abc40cf_15 e = .unmet ↔ gap check_97375abc40cf_15 e :=
  gap_iff check_97375abc40cf_15 e
example : tests check_97375abc40cf_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第十九条（节选）　职业学校应当按照国家有关规定开设课程、选用教材；
依规办理核对
-/
def check_aece02b685da_19 : Rule := ⟨"职业学校", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "开设课程、选用教材"⟩
theorem rule_aece02b685da_19 (e : Evidence) :
    review check_aece02b685da_19 e = .unmet ↔ gap check_aece02b685da_19 e :=
  gap_iff check_aece02b685da_19 e
example : tests check_aece02b685da_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和其他人员，应当遵守道路交通安全法律、行政法规和本办法。
遵守执行核对
-/
def check_4729a5747ba5_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和其他人员，", some "本省行政区域内", .observe, "道路交通安全法律、行政法规和本办法",
    "道路交通安全法律、行政法规和本办法", [], none⟩
theorem rule_4729a5747ba5_2 (e : Evidence) :
    review check_4729a5747ba5_2 e = .unmet ↔ gap check_4729a5747ba5_2 e :=
  gap_iff check_4729a5747ba5_2 e
example : tests check_4729a5747ba5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第二十八条（节选）　开辟或者调整公共汽车、电车、长途汽车的行驶路线或者车站，应当符合道路交通安全管理规划。
符合要求核对
-/
def check_4729a5747ba5_28 : Rule := ⟨"开辟或者调整公共汽车、电车、长途汽车的行驶路线或者车站，", none, .matchRule, "道路交通安全管理规划",
    "道路交通安全管理规划", [], none⟩
theorem rule_4729a5747ba5_28 (e : Evidence) :
    review check_4729a5747ba5_28 e = .unmet ↔ gap check_4729a5747ba5_28 e :=
  gap_iff check_4729a5747ba5_28 e
example : tests check_4729a5747ba5_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第六条（节选）　督学应当符合国务院《教育督导条例》规定的任职条件。
符合要求核对
-/
def check_27bb3d4d71c2_6 : Rule := ⟨"督学", none, .matchRule, "国务院《教育督导条例》规定的任职条件",
    "国务院《教育督导条例》规定的任职条件", [], none⟩
theorem rule_27bb3d4d71c2_6 (e : Evidence) :
    review check_27bb3d4d71c2_6 e = .unmet ↔ gap check_27bb3d4d71c2_6 e :=
  gap_iff check_27bb3d4d71c2_6 e
example : tests check_27bb3d4d71c2_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、综合治理的原则。
原则适用核对
-/
def check_13905b1b4cad_3 : Rule := ⟨"水污染防治", none, .principle, "预防为主、防治结合、综合治理的原则",
    "预防为主、防治结合、综合治理的原则", [], none⟩
theorem rule_13905b1b4cad_3 (e : Evidence) :
    review check_13905b1b4cad_3 e = .unmet ↔ gap check_13905b1b4cad_3 e :=
  gap_iff check_13905b1b4cad_3 e
example : tests check_13905b1b4cad_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第十三条（节选）　水污染防治设施应当符合经批准或者备案的环境影响评价文件的要求。
符合要求核对
-/
def check_65a5093646bd_13 : Rule := ⟨"水污染防治设施", none, .matchRule, "经批准或者备案的环境影响评价文件的要求",
    "经批准或者备案的环境影响评价文件的要求", [], none⟩
theorem rule_65a5093646bd_13 (e : Evidence) :
    review check_65a5093646bd_13 e = .unmet ↔ gap check_65a5093646bd_13 e :=
  gap_iff check_65a5093646bd_13 e
example : tests check_65a5093646bd_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
遵守执行核对
-/
def check_1e40c6ff9d63_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1e40c6ff9d63_2 (e : Evidence) :
    review check_1e40c6ff9d63_2 e = .unmet ↔ gap check_1e40c6ff9d63_2 e :=
  gap_iff check_1e40c6ff9d63_2 e
example : tests check_1e40c6ff9d63_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第三条（节选）　消费者合法权益的保护应当坚持经营者合法经营、消费者依法维权、政府监管、行业自律和社会监督相结合的原则。
原则适用核对
-/
def check_1e40c6ff9d63_3 : Rule := ⟨"消费者合法权益的保护", none, .principle, "经营者合法经营、消费者依法维权、政府监管、行业自律和社会监督相结合的原则",
    "经营者合法经营、消费者依法维权、政府监管、行业自律和社会监督相结合的原则", [], none⟩
theorem rule_1e40c6ff9d63_3 (e : Evidence) :
    review check_1e40c6ff9d63_3 e = .unmet ↔ gap check_1e40c6ff9d63_3 e :=
  gap_iff check_1e40c6ff9d63_3 e
example : tests check_1e40c6ff9d63_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第三条（节选）　煤炭清洁高效利用促进工作应当遵循政府引导、市场驱动、科技支撑、社会参与的原则。
原则适用核对
-/
def check_0606e41092f9_3 : Rule := ⟨"煤炭清洁高效利用促进工作", none, .principle, "政府引导、市场驱动、科技支撑、社会参与的原则",
    "政府引导、市场驱动、科技支撑、社会参与的原则", [], none⟩
theorem rule_0606e41092f9_3 (e : Evidence) :
    review check_0606e41092f9_3 e = .unmet ↔ gap check_0606e41092f9_3 e :=
  gap_iff check_0606e41092f9_3 e
example : tests check_0606e41092f9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第二条（节选）　在本省行政区域内勘查、开采和保护矿产资源，应当遵守本条例。
遵守执行核对
-/
def check_d758c040305c_2 : Rule := ⟨"在本省行政区域内勘查、开采和保护矿产资源，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d758c040305c_2 (e : Evidence) :
    review check_d758c040305c_2 e = .unmet ↔ gap check_d758c040305c_2 e :=
  gap_iff check_d758c040305c_2 e
example : tests check_d758c040305c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第三条（节选）　社区居家养老服务应当遵循政府主导、依托社区、家庭尽责、社会参与、保障基本的原则。
原则适用核对
-/
def check_c63211af4537_3 : Rule := ⟨"社区居家养老服务", none, .principle, "政府主导、依托社区、家庭尽责、社会参与、保障基本的原则",
    "政府主导、依托社区、家庭尽责、社会参与、保障基本的原则", [], none⟩
theorem rule_c63211af4537_3 (e : Evidence) :
    review check_c63211af4537_3 e = .unmet ↔ gap check_c63211af4537_3 e :=
  gap_iff check_c63211af4537_3 e
example : tests check_c63211af4537_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第三条（节选）　禁牧、轮牧、休牧应当坚持政府主导、统筹规划、保护优先、科学利用、系统治理、全民参与的原则。
原则适用核对
-/
def check_7b8bf3112d48_3 : Rule := ⟨"禁牧、轮牧、休牧", none, .principle, "政府主导、统筹规划、保护优先、科学利用、系统治理、全民参与的原则",
    "政府主导、统筹规划、保护优先、科学利用、系统治理、全民参与的原则", [], none⟩
theorem rule_7b8bf3112d48_3 (e : Evidence) :
    review check_7b8bf3112d48_3 e = .unmet ↔ gap check_7b8bf3112d48_3 e :=
  gap_iff check_7b8bf3112d48_3 e
example : tests check_7b8bf3112d48_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第三条（节选）　节能工作应当坚持政府引导、市场调节、科技推动、社会参与的原则。
原则适用核对
-/
def check_97994a3462b1_3 : Rule := ⟨"节能工作", none, .principle, "政府引导、市场调节、科技推动、社会参与的原则",
    "政府引导、市场调节、科技推动、社会参与的原则", [], none⟩
theorem rule_97994a3462b1_3 (e : Evidence) :
    review check_97994a3462b1_3 e = .unmet ↔ gap check_97994a3462b1_3 e :=
  gap_iff check_97994a3462b1_3 e
example : tests check_97994a3462b1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第二条（节选）　本省行政执法机关及其行政执法人员从事行政执法活动，应当遵守本条例。
遵守执行核对
-/
def check_c7eb78371378_2 : Rule := ⟨"本省行政执法机关及其行政执法人员从事行政执法活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c7eb78371378_2 (e : Evidence) :
    review check_c7eb78371378_2 e = .unmet ↔ gap check_c7eb78371378_2 e :=
  gap_iff check_c7eb78371378_2 e
example : tests check_c7eb78371378_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二条（节选）　在本省行政区域内从事计量活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_e2127be64680_2 : Rule := ⟨"在本省行政区域内从事计量活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e2127be64680_2 (e : Evidence) :
    review check_e2127be64680_2 e = .unmet ↔ gap check_e2127be64680_2 e :=
  gap_iff check_e2127be64680_2 e
example : tests check_e2127be64680_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第三条（节选）　预算审查监督应当坚持依法实施、强化约束、全面规范、公开透明、突出重点、注重实效的原则。
原则适用核对
-/
def check_b4b156ea0d40_3 : Rule := ⟨"预算审查监督", none, .principle, "依法实施、强化约束、全面规范、公开透明、突出重点、注重实效的原则",
    "依法实施", ["强化约束", "全面规范", "公开透明", "突出重点", "注重实效"], none⟩
theorem rule_b4b156ea0d40_3 (e : Evidence) :
    review check_b4b156ea0d40_3 e = .unmet ↔ gap check_b4b156ea0d40_3 e :=
  gap_iff check_b4b156ea0d40_3 e
example : tests check_b4b156ea0d40_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
