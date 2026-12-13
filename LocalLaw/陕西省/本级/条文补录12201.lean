import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第一条（节选）　为了促进和保障中国（陕西）自由贸易试验区建设与发展，根据有关法律、行政法规以及国务院批准的《中国（陕西）自由贸易试验区总体方案》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_614625c854e5_1 : Rule :=
  ⟨["促进和保障中国（陕西）自由贸易试验区建设与发展"], some "根据有关法律、行政法规以及国务院批准的《中国（陕西）自由贸易试验区总体方案》", some "结合本省实际"⟩
theorem rule_614625c854e5_1 (e : Review) :
    linked check_614625c854e5_1 e = true ↔ e.sameVersion = true ∧ check_614625c854e5_1.goals ≠ [] ∧
      (∀ g ∈ check_614625c854e5_1.goals, e.supported g = true) ∧
      (∀ s, check_614625c854e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_614625c854e5_1.background = some s → e.identified s = true) :=
  linked_iff check_614625c854e5_1 e
set_option maxRecDepth 4096 in
example : tests check_614625c854e5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第一条（节选）　为了促进个体私营经济的发展，规范个体工商户和私营企业的生产经营行为，维护其合法权益，根据宪法和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2b3f3302ce0d_1 : Rule :=
  ⟨["促进个体私营经济的发展", "规范个体工商户和私营企业的生产经营行为", "维护其合法权益"], some "根据宪法和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_2b3f3302ce0d_1 (e : Review) :
    linked check_2b3f3302ce0d_1 e = true ↔ e.sameVersion = true ∧ check_2b3f3302ce0d_1.goals ≠ [] ∧
      (∀ g ∈ check_2b3f3302ce0d_1.goals, e.supported g = true) ∧
      (∀ s, check_2b3f3302ce0d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b3f3302ce0d_1.background = some s → e.identified s = true) :=
  linked_iff check_2b3f3302ce0d_1 e
set_option maxRecDepth 4096 in
example : tests check_2b3f3302ce0d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第一条（节选）　为了加强乡、民族乡、镇（以下简称乡镇）人民代表大会制度建设，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3a51a5bc3d4f_1 : Rule :=
  ⟨["加强乡、民族乡、镇（以下简称乡镇）人民代表大会制度建设"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律法规", some "结合本省实际"⟩
theorem rule_3a51a5bc3d4f_1 (e : Review) :
    linked check_3a51a5bc3d4f_1 e = true ↔ e.sameVersion = true ∧ check_3a51a5bc3d4f_1.goals ≠ [] ∧
      (∀ g ∈ check_3a51a5bc3d4f_1.goals, e.supported g = true) ∧
      (∀ s, check_3a51a5bc3d4f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a51a5bc3d4f_1.background = some s → e.identified s = true) :=
  linked_iff check_3a51a5bc3d4f_1 e
set_option maxRecDepth 4096 in
example : tests check_3a51a5bc3d4f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第一条（节选）　为了坚持和完善人民代表大会制度，加强陕西省人民代表大会常务委员会（以下简称常务委员会）“四个机关”建设，保障和规范常务委员会组成人员依法履行职责，依据宪法和有关法律法规规定，结合工作实际，制定本守则。
制定目的与依据及本地背景核对
-/
def check_91fc532e592d_1 : Rule :=
  ⟨["坚持和完善人民代表大会制度", "加强陕西省人民代表大会常务委员会（以下简称常务委员会）“四个机关”建设", "保障和规范常务委员会组成人员依法履行职责"], some "依据宪法和有关法律法规规定", some "结合工作实际"⟩
theorem rule_91fc532e592d_1 (e : Review) :
    linked check_91fc532e592d_1 e = true ↔ e.sameVersion = true ∧ check_91fc532e592d_1.goals ≠ [] ∧
      (∀ g ∈ check_91fc532e592d_1.goals, e.supported g = true) ∧
      (∀ s, check_91fc532e592d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_91fc532e592d_1.background = some s → e.identified s = true) :=
  linked_iff check_91fc532e592d_1 e
set_option maxRecDepth 4096 in
example : tests check_91fc532e592d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第一条（节选）　为保障和规范省人民代表大会常务委员会依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_27f331869016_1 : Rule :=
  ⟨["保障和规范省人民代表大会常务委员会依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律规定", some "结合本省实际"⟩
theorem rule_27f331869016_1 (e : Review) :
    linked check_27f331869016_1 e = true ↔ e.sameVersion = true ∧ check_27f331869016_1.goals ≠ [] ∧
      (∀ g ∈ check_27f331869016_1.goals, e.supported g = true) ∧
      (∀ s, check_27f331869016_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_27f331869016_1.background = some s → e.identified s = true) :=
  linked_iff check_27f331869016_1 e
set_option maxRecDepth 4096 in
example : tests check_27f331869016_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第一条（节选）　为了规范用人单位的工资支付行为,维护劳动者获得劳动报酬的合法权益,根据《中华人民共和国劳动法》及有关法律、行政法规,结合本省实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_0abbfd823baa_1 : Rule :=
  ⟨["规范用人单位的工资支付行为", "维护劳动者获得劳动报酬的合法权益"], some "根据《中华人民共和国劳动法》及有关法律、行政法规", some "结合本省实际"⟩
theorem rule_0abbfd823baa_1 (e : Review) :
    linked check_0abbfd823baa_1 e = true ↔ e.sameVersion = true ∧ check_0abbfd823baa_1.goals ≠ [] ∧
      (∀ g ∈ check_0abbfd823baa_1.goals, e.supported g = true) ∧
      (∀ s, check_0abbfd823baa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0abbfd823baa_1.background = some s → e.identified s = true) :=
  linked_iff check_0abbfd823baa_1 e
set_option maxRecDepth 4096 in
example : tests check_0abbfd823baa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，推动高质量发展，奋力谱写陕西新时代追赶超越新篇章，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7d5f79c19065_1 : Rule :=
  ⟨["持续优化营商环境", "激发市场主体活力", "维护市场主体合法权益", "推动高质量发展", "奋力谱写陕西新时代追赶超越新篇章"], some "根据国务院《优化营商环境条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_7d5f79c19065_1 (e : Review) :
    linked check_7d5f79c19065_1 e = true ↔ e.sameVersion = true ∧ check_7d5f79c19065_1.goals ≠ [] ∧
      (∀ g ∈ check_7d5f79c19065_1.goals, e.supported g = true) ∧
      (∀ s, check_7d5f79c19065_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7d5f79c19065_1.background = some s → e.identified s = true) :=
  linked_iff check_7d5f79c19065_1 e
set_option maxRecDepth 4096 in
example : tests check_7d5f79c19065_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐,规范宗教事务管理,根据国务院《宗教事务条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c35710361adb_1 : Rule :=
  ⟨["保障公民宗教信仰自由", "维护宗教和睦与社会和谐", "规范宗教事务管理"], some "根据国务院《宗教事务条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_c35710361adb_1 (e : Review) :
    linked check_c35710361adb_1 e = true ↔ e.sameVersion = true ∧ check_c35710361adb_1.goals ≠ [] ∧
      (∀ g ∈ check_c35710361adb_1.goals, e.supported g = true) ∧
      (∀ s, check_c35710361adb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c35710361adb_1.background = some s → e.identified s = true) :=
  linked_iff check_c35710361adb_1 e
set_option maxRecDepth 4096 in
example : tests check_c35710361adb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第一条（节选）　为了实施《中华人民共和国中小企业促进法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_4bdb5d66fb2b_1 : Rule :=
  ⟨["实施《中华人民共和国中小企业促进法》"], none, some "结合本省实际"⟩
theorem rule_4bdb5d66fb2b_1 (e : Review) :
    linked check_4bdb5d66fb2b_1 e = true ↔ e.sameVersion = true ∧ check_4bdb5d66fb2b_1.goals ≠ [] ∧
      (∀ g ∈ check_4bdb5d66fb2b_1.goals, e.supported g = true) ∧
      (∀ s, check_4bdb5d66fb2b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4bdb5d66fb2b_1.background = some s → e.identified s = true) :=
  linked_iff check_4bdb5d66fb2b_1 e
set_option maxRecDepth 4096 in
example : tests check_4bdb5d66fb2b_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第一条（节选）　为了实施《中华人民共和国义务教育法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_d267e6151080_1 : Rule :=
  ⟨["实施《中华人民共和国义务教育法》"], none, some "结合本省实际"⟩
theorem rule_d267e6151080_1 (e : Review) :
    linked check_d267e6151080_1 e = true ↔ e.sameVersion = true ∧ check_d267e6151080_1.goals ≠ [] ∧
      (∀ g ∈ check_d267e6151080_1.goals, e.supported g = true) ∧
      (∀ s, check_d267e6151080_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d267e6151080_1.background = some s → e.identified s = true) :=
  linked_iff check_d267e6151080_1 e
set_option maxRecDepth 4096 in
example : tests check_d267e6151080_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第一条（节选）　为了实施《中华人民共和国农村土地承包法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_f9e96bf302b1_1 : Rule :=
  ⟨["实施《中华人民共和国农村土地承包法》"], none, some "结合本省实际"⟩
theorem rule_f9e96bf302b1_1 (e : Review) :
    linked check_f9e96bf302b1_1 e = true ↔ e.sameVersion = true ∧ check_f9e96bf302b1_1.goals ≠ [] ∧
      (∀ g ∈ check_f9e96bf302b1_1.goals, e.supported g = true) ∧
      (∀ s, check_f9e96bf302b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9e96bf302b1_1.background = some s → e.identified s = true) :=
  linked_iff check_f9e96bf302b1_1 e
set_option maxRecDepth 4096 in
example : tests check_f9e96bf302b1_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第一条（节选）　为了实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法），根据有关法律、行政法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_221747cf4789_1 : Rule :=
  ⟨["实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_221747cf4789_1 (e : Review) :
    linked check_221747cf4789_1 e = true ↔ e.sameVersion = true ∧ check_221747cf4789_1.goals ≠ [] ∧
      (∀ g ∈ check_221747cf4789_1.goals, e.supported g = true) ∧
      (∀ s, check_221747cf4789_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_221747cf4789_1.background = some s → e.identified s = true) :=
  linked_iff check_221747cf4789_1 e
set_option maxRecDepth 4096 in
example : tests check_221747cf4789_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第一条（节选）　为了实施《中华人民共和国国家通用语言文字法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_c41f018e438d_1 : Rule :=
  ⟨["实施《中华人民共和国国家通用语言文字法》"], none, some "结合本省实际"⟩
theorem rule_c41f018e438d_1 (e : Review) :
    linked check_c41f018e438d_1 e = true ↔ e.sameVersion = true ∧ check_c41f018e438d_1.goals ≠ [] ∧
      (∀ g ∈ check_c41f018e438d_1.goals, e.supported g = true) ∧
      (∀ s, check_c41f018e438d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c41f018e438d_1.background = some s → e.identified s = true) :=
  linked_iff check_c41f018e438d_1 e
set_option maxRecDepth 4096 in
example : tests check_c41f018e438d_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第一条（节选）　为了实施《中华人民共和国妇女权益保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_14f4b20b85f3_1 : Rule :=
  ⟨["实施《中华人民共和国妇女权益保障法》"], none, some "结合本省实际"⟩
theorem rule_14f4b20b85f3_1 (e : Review) :
    linked check_14f4b20b85f3_1 e = true ↔ e.sameVersion = true ∧ check_14f4b20b85f3_1.goals ≠ [] ∧
      (∀ g ∈ check_14f4b20b85f3_1.goals, e.supported g = true) ∧
      (∀ s, check_14f4b20b85f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_14f4b20b85f3_1.background = some s → e.identified s = true) :=
  linked_iff check_14f4b20b85f3_1 e
set_option maxRecDepth 4096 in
example : tests check_14f4b20b85f3_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第一条（节选）　为了实施《中华人民共和国家庭教育促进法》，根据有关法律、行政法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_46d9e6c60d7d_1 : Rule :=
  ⟨["实施《中华人民共和国家庭教育促进法》"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_46d9e6c60d7d_1 (e : Review) :
    linked check_46d9e6c60d7d_1 e = true ↔ e.sameVersion = true ∧ check_46d9e6c60d7d_1.goals ≠ [] ∧
      (∀ g ∈ check_46d9e6c60d7d_1.goals, e.supported g = true) ∧
      (∀ s, check_46d9e6c60d7d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_46d9e6c60d7d_1.background = some s → e.identified s = true) :=
  linked_iff check_46d9e6c60d7d_1 e
set_option maxRecDepth 4096 in
example : tests check_46d9e6c60d7d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》，根据有关法律、行政法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_1e5dcf0eaa52_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_1e5dcf0eaa52_1 (e : Review) :
    linked check_1e5dcf0eaa52_1 e = true ↔ e.sameVersion = true ∧ check_1e5dcf0eaa52_1.goals ≠ [] ∧
      (∀ g ∈ check_1e5dcf0eaa52_1.goals, e.supported g = true) ∧
      (∀ s, check_1e5dcf0eaa52_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e5dcf0eaa52_1.background = some s → e.identified s = true) :=
  linked_iff check_1e5dcf0eaa52_1 e
set_option maxRecDepth 4096 in
example : tests check_1e5dcf0eaa52_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第一条（节选）　为了实施《中华人民共和国归侨侨眷权益保护法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_00cac4a9806e_1 : Rule :=
  ⟨["实施《中华人民共和国归侨侨眷权益保护法》"], none, some "结合本省实际"⟩
theorem rule_00cac4a9806e_1 (e : Review) :
    linked check_00cac4a9806e_1 e = true ↔ e.sameVersion = true ∧ check_00cac4a9806e_1.goals ≠ [] ∧
      (∀ g ∈ check_00cac4a9806e_1.goals, e.supported g = true) ∧
      (∀ s, check_00cac4a9806e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_00cac4a9806e_1.background = some s → e.identified s = true) :=
  linked_iff check_00cac4a9806e_1 e
set_option maxRecDepth 4096 in
example : tests check_00cac4a9806e_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第一条（节选）　为实施《中华人民共和国招标投标法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_cea0dbc5abea_1 : Rule :=
  ⟨["实施《中华人民共和国招标投标法》"], none, some "结合本省实际"⟩
theorem rule_cea0dbc5abea_1 (e : Review) :
    linked check_cea0dbc5abea_1 e = true ↔ e.sameVersion = true ∧ check_cea0dbc5abea_1.goals ≠ [] ∧
      (∀ g ∈ check_cea0dbc5abea_1.goals, e.supported g = true) ∧
      (∀ s, check_cea0dbc5abea_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cea0dbc5abea_1.background = some s → e.identified s = true) :=
  linked_iff check_cea0dbc5abea_1 e
set_option maxRecDepth 4096 in
example : tests check_cea0dbc5abea_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国教师法》（以下简称《教师法》），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_e0bc554e1d1d_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国教师法》（以下简称《教师法》）"], none, some "结合本省实际"⟩
theorem rule_e0bc554e1d1d_1 (e : Review) :
    linked check_e0bc554e1d1d_1 e = true ↔ e.sameVersion = true ∧ check_e0bc554e1d1d_1.goals ≠ [] ∧
      (∀ g ∈ check_e0bc554e1d1d_1.goals, e.supported g = true) ∧
      (∀ s, check_e0bc554e1d1d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e0bc554e1d1d_1.background = some s → e.identified s = true) :=
  linked_iff check_e0bc554e1d1d_1 e
set_option maxRecDepth 4096 in
example : tests check_e0bc554e1d1d_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国未成年人保护法》，根据有关法律、行政法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_22c5cd8c48b6_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国未成年人保护法》"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_22c5cd8c48b6_1 (e : Review) :
    linked check_22c5cd8c48b6_1 e = true ↔ e.sameVersion = true ∧ check_22c5cd8c48b6_1.goals ≠ [] ∧
      (∀ g ∈ check_22c5cd8c48b6_1.goals, e.supported g = true) ∧
      (∀ s, check_22c5cd8c48b6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_22c5cd8c48b6_1.background = some s → e.identified s = true) :=
  linked_iff check_22c5cd8c48b6_1 e
set_option maxRecDepth 4096 in
example : tests check_22c5cd8c48b6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第一条（节选）　为了实施《中华人民共和国母婴保健法》（以下简称《母婴保健法》），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_9bcc500c60e1_1 : Rule :=
  ⟨["实施《中华人民共和国母婴保健法》（以下简称《母婴保健法》）"], none, some "结合本省实际"⟩
theorem rule_9bcc500c60e1_1 (e : Review) :
    linked check_9bcc500c60e1_1 e = true ↔ e.sameVersion = true ∧ check_9bcc500c60e1_1.goals ≠ [] ∧
      (∀ g ∈ check_9bcc500c60e1_1.goals, e.supported g = true) ∧
      (∀ s, check_9bcc500c60e1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9bcc500c60e1_1.background = some s → e.identified s = true) :=
  linked_iff check_9bcc500c60e1_1 e
set_option maxRecDepth 4096 in
example : tests check_9bcc500c60e1_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第一条（节选）　为了实施《中华人民共和国民营经济促进法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_5824505e4a11_1 : Rule :=
  ⟨["实施《中华人民共和国民营经济促进法》"], none, some "结合本省实际"⟩
theorem rule_5824505e4a11_1 (e : Review) :
    linked check_5824505e4a11_1 e = true ↔ e.sameVersion = true ∧ check_5824505e4a11_1.goals ≠ [] ∧
      (∀ g ∈ check_5824505e4a11_1.goals, e.supported g = true) ∧
      (∀ s, check_5824505e4a11_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5824505e4a11_1.background = some s → e.identified s = true) :=
  linked_iff check_5824505e4a11_1 e
set_option maxRecDepth 4096 in
example : tests check_5824505e4a11_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第一条（节选）　为了实施《中华人民共和国水法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_c8ac1cd755d4_1 : Rule :=
  ⟨["实施《中华人民共和国水法》"], none, some "结合本省实际"⟩
theorem rule_c8ac1cd755d4_1 (e : Review) :
    linked check_c8ac1cd755d4_1 e = true ↔ e.sameVersion = true ∧ check_c8ac1cd755d4_1.goals ≠ [] ∧
      (∀ g ∈ check_c8ac1cd755d4_1.goals, e.supported g = true) ∧
      (∀ s, check_c8ac1cd755d4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c8ac1cd755d4_1.background = some s → e.identified s = true) :=
  linked_iff check_c8ac1cd755d4_1 e
set_option maxRecDepth 4096 in
example : tests check_c8ac1cd755d4_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第一条（节选）　为实施《中华人民共和国渔业法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_94e5dbdee1f6_1 : Rule :=
  ⟨["实施《中华人民共和国渔业法》"], none, some "结合本省实际"⟩
theorem rule_94e5dbdee1f6_1 (e : Review) :
    linked check_94e5dbdee1f6_1 e = true ↔ e.sameVersion = true ∧ check_94e5dbdee1f6_1.goals ≠ [] ∧
      (∀ g ∈ check_94e5dbdee1f6_1.goals, e.supported g = true) ∧
      (∀ s, check_94e5dbdee1f6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_94e5dbdee1f6_1.background = some s → e.identified s = true) :=
  linked_iff check_94e5dbdee1f6_1 e
set_option maxRecDepth 4096 in
example : tests check_94e5dbdee1f6_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第一条（节选）　为实施《中华人民共和国献血法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_ab29e1352fde_1 : Rule :=
  ⟨["实施《中华人民共和国献血法》"], none, some "结合本省实际"⟩
theorem rule_ab29e1352fde_1 (e : Review) :
    linked check_ab29e1352fde_1 e = true ↔ e.sameVersion = true ∧ check_ab29e1352fde_1.goals ≠ [] ∧
      (∀ g ∈ check_ab29e1352fde_1.goals, e.supported g = true) ∧
      (∀ s, check_ab29e1352fde_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ab29e1352fde_1.background = some s → e.identified s = true) :=
  linked_iff check_ab29e1352fde_1 e
set_option maxRecDepth 4096 in
example : tests check_ab29e1352fde_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第一条（节选）　为了实施《中华人民共和国种子法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_ca61f025824a_1 : Rule :=
  ⟨["实施《中华人民共和国种子法》"], none, some "结合本省实际"⟩
theorem rule_ca61f025824a_1 (e : Review) :
    linked check_ca61f025824a_1 e = true ↔ e.sameVersion = true ∧ check_ca61f025824a_1.goals ≠ [] ∧
      (∀ g ∈ check_ca61f025824a_1.goals, e.supported g = true) ∧
      (∀ s, check_ca61f025824a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ca61f025824a_1.background = some s → e.identified s = true) :=
  linked_iff check_ca61f025824a_1 e
set_option maxRecDepth 4096 in
example : tests check_ca61f025824a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第一条（节选）　为了实施《中华人民共和国粮食安全保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_835ba899f1a9_1 : Rule :=
  ⟨["实施《中华人民共和国粮食安全保障法》"], none, some "结合本省实际"⟩
theorem rule_835ba899f1a9_1 (e : Review) :
    linked check_835ba899f1a9_1 e = true ↔ e.sameVersion = true ∧ check_835ba899f1a9_1.goals ≠ [] ∧
      (∀ g ∈ check_835ba899f1a9_1.goals, e.supported g = true) ∧
      (∀ s, check_835ba899f1a9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_835ba899f1a9_1.background = some s → e.identified s = true) :=
  linked_iff check_835ba899f1a9_1 e
set_option maxRecDepth 4096 in
example : tests check_835ba899f1a9_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第一条（节选）　为了实施《中华人民共和国老年人权益保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_d8db80da7842_1 : Rule :=
  ⟨["实施《中华人民共和国老年人权益保障法》"], none, some "结合本省实际"⟩
theorem rule_d8db80da7842_1 (e : Review) :
    linked check_d8db80da7842_1 e = true ↔ e.sameVersion = true ∧ check_d8db80da7842_1.goals ≠ [] ∧
      (∀ g ∈ check_d8db80da7842_1.goals, e.supported g = true) ∧
      (∀ s, check_d8db80da7842_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d8db80da7842_1.background = some s → e.identified s = true) :=
  linked_iff check_d8db80da7842_1 e
set_option maxRecDepth 4096 in
example : tests check_d8db80da7842_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第一条（节选）　为了实施《中华人民共和国职业教育法》，根据有关法律、行政法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_732fcf0854bd_1 : Rule :=
  ⟨["实施《中华人民共和国职业教育法》"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_732fcf0854bd_1 (e : Review) :
    linked check_732fcf0854bd_1 e = true ↔ e.sameVersion = true ∧ check_732fcf0854bd_1.goals ≠ [] ∧
      (∀ g ∈ check_732fcf0854bd_1.goals, e.supported g = true) ∧
      (∀ s, check_732fcf0854bd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_732fcf0854bd_1.background = some s → e.identified s = true) :=
  linked_iff check_732fcf0854bd_1 e
set_option maxRecDepth 4096 in
example : tests check_732fcf0854bd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第一条（节选）　为了实施《中华人民共和国草原法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_f7d01ea47b07_1 : Rule :=
  ⟨["实施《中华人民共和国草原法》"], none, some "结合本省实际"⟩
theorem rule_f7d01ea47b07_1 (e : Review) :
    linked check_f7d01ea47b07_1 e = true ↔ e.sameVersion = true ∧ check_f7d01ea47b07_1.goals ≠ [] ∧
      (∀ g ∈ check_f7d01ea47b07_1.goals, e.supported g = true) ∧
      (∀ s, check_f7d01ea47b07_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f7d01ea47b07_1.background = some s → e.identified s = true) :=
  linked_iff check_f7d01ea47b07_1 e
set_option maxRecDepth 4096 in
example : tests check_f7d01ea47b07_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第一条（节选）　为了实施《中华人民共和国道路交通安全法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_d4eb0b0ee6bd_1 : Rule :=
  ⟨["实施《中华人民共和国道路交通安全法》"], none, some "结合本省实际"⟩
theorem rule_d4eb0b0ee6bd_1 (e : Review) :
    linked check_d4eb0b0ee6bd_1 e = true ↔ e.sameVersion = true ∧ check_d4eb0b0ee6bd_1.goals ≠ [] ∧
      (∀ g ∈ check_d4eb0b0ee6bd_1.goals, e.supported g = true) ∧
      (∀ s, check_d4eb0b0ee6bd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4eb0b0ee6bd_1.background = some s → e.identified s = true) :=
  linked_iff check_d4eb0b0ee6bd_1 e
set_option maxRecDepth 4096 in
example : tests check_d4eb0b0ee6bd_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》和有关法律、行政法规的规定，结合本省实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_561be661a124_1 : Rule :=
  ⟨["促进就业", "促进经济发展与扩大就业相协调", "促进社会和谐稳定"], some "根据《中华人民共和国就业促进法》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_561be661a124_1 (e : Review) :
    linked check_561be661a124_1 e = true ↔ e.sameVersion = true ∧ check_561be661a124_1.goals ≠ [] ∧
      (∀ g ∈ check_561be661a124_1.goals, e.supported g = true) ∧
      (∀ s, check_561be661a124_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_561be661a124_1.background = some s → e.identified s = true) :=
  linked_iff check_561be661a124_1 e
set_option maxRecDepth 4096 in
example : tests check_561be661a124_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第一条（节选）　为了加强石峁遗址的保护，根据《中华人民共和国文物保护法》和有关法律、行政法规，结合石峁遗址保护实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e26d9d33de57_1 : Rule :=
  ⟨["加强石峁遗址的保护"], some "根据《中华人民共和国文物保护法》和有关法律、行政法规", some "结合石峁遗址保护实际"⟩
theorem rule_e26d9d33de57_1 (e : Review) :
    linked check_e26d9d33de57_1 e = true ↔ e.sameVersion = true ∧ check_e26d9d33de57_1.goals ≠ [] ∧
      (∀ g ∈ check_e26d9d33de57_1.goals, e.supported g = true) ∧
      (∀ s, check_e26d9d33de57_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e26d9d33de57_1.background = some s → e.identified s = true) :=
  linked_iff check_e26d9d33de57_1 e
set_option maxRecDepth 4096 in
example : tests check_e26d9d33de57_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第一条（节选）　为了加强秦始皇陵保护，确保秦始皇陵作为世界文化遗产的真实性、完整性、协调性，发掘传播其历史、艺术、科学、文化和社会价值，根据《中华人民共和国文物保护法》和有关法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b8971c3d0208_1 : Rule :=
  ⟨["加强秦始皇陵保护", "确保秦始皇陵作为世界文化遗产的真实性、完整性、协调性", "发掘传播其历史、艺术、科学、文化和社会价值"], some "根据《中华人民共和国文物保护法》和有关法律、行政法规", some "结合实际"⟩
theorem rule_b8971c3d0208_1 (e : Review) :
    linked check_b8971c3d0208_1 e = true ↔ e.sameVersion = true ∧ check_b8971c3d0208_1.goals ≠ [] ∧
      (∀ g ∈ check_b8971c3d0208_1.goals, e.supported g = true) ∧
      (∀ s, check_b8971c3d0208_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b8971c3d0208_1.background = some s → e.identified s = true) :=
  linked_iff check_b8971c3d0208_1 e
set_option maxRecDepth 4096 in
example : tests check_b8971c3d0208_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第一条（节选）　为了保证食品安全，规范食品生产加工小作坊、小餐饮和食品摊贩生产经营行为，加强监督管理和服务工作，维护消费者和食品生产经营者合法权益，促进行业健康发展，根据《中华人民共和国食品安全法》和其他相关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_24bcf4fbd2f5_1 : Rule :=
  ⟨["保证食品安全", "规范食品生产加工小作坊、小餐饮和食品摊贩生产经营行为", "加强监督管理和服务工作", "维护消费者和食品生产经营者合法权益", "促进行业健康发展"], some "根据《中华人民共和国食品安全法》和其他相关法律、行政法规", some "结合本省实际"⟩
theorem rule_24bcf4fbd2f5_1 (e : Review) :
    linked check_24bcf4fbd2f5_1 e = true ↔ e.sameVersion = true ∧ check_24bcf4fbd2f5_1.goals ≠ [] ∧
      (∀ g ∈ check_24bcf4fbd2f5_1.goals, e.supported g = true) ∧
      (∀ s, check_24bcf4fbd2f5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_24bcf4fbd2f5_1.background = some s → e.identified s = true) :=
  linked_iff check_24bcf4fbd2f5_1 e
set_option maxRecDepth 4096 in
example : tests check_24bcf4fbd2f5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第一条（节选）　为了加强食盐管理，科学指导食盐加碘工作，确保食盐质量安全和供应安全，保护公众身体健康和生命安全，根据《中华人民共和国食品安全法》、国务院《食盐专营办法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3dbf31db2e1d_1 : Rule :=
  ⟨["加强食盐管理", "科学指导食盐加碘工作", "确保食盐质量安全和供应安全", "保护公众身体健康和生命安全"], some "根据《中华人民共和国食品安全法》、国务院《食盐专营办法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_3dbf31db2e1d_1 (e : Review) :
    linked check_3dbf31db2e1d_1 e = true ↔ e.sameVersion = true ∧ check_3dbf31db2e1d_1.goals ≠ [] ∧
      (∀ g ∈ check_3dbf31db2e1d_1.goals, e.supported g = true) ∧
      (∀ s, check_3dbf31db2e1d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3dbf31db2e1d_1.background = some s → e.identified s = true) :=
  linked_iff check_3dbf31db2e1d_1 e
set_option maxRecDepth 4096 in
example : tests check_3dbf31db2e1d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
