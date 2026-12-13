import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第四条（节选）　专门委员会与常务委员会的办事机构、工作机构在工作运行中涉及的有关事项，由常务委员会领导协调。
办理事项与权限核对
-/
def check_0637f9d1bc83_4 : Rule :=
  ⟨"专门委员会与常务委员会的办事机构、工作机构在工作运行中涉及的有关事项，", "常务委员会", none, "领导协调", false⟩
theorem rule_0637f9d1bc83_4 (e : Evidence) :
    review check_0637f9d1bc83_4 e = seen check_0637f9d1bc83_4 ↔
    e.scope check_0637f9d1bc83_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0637f9d1bc83_4.principal = .yes ∧ e.competent check_0637f9d1bc83_4.principal check_0637f9d1bc83_4.act = .yes ∧
    partnerStatus check_0637f9d1bc83_4 e = .yes ∧ e.recorded check_0637f9d1bc83_4.act = .yes :=
  seen_iff check_0637f9d1bc83_4 e
example : tests check_0637f9d1bc83_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十一条（节选）　专门委员会主任委员出缺时，可由常务委员会主任会议确定该专门委员会的一名副主任委员主持工作。
办理事项与权限核对
-/
def check_0637f9d1bc83_11 : Rule :=
  ⟨"专门委员会主任委员出缺时，可", "常务委员会主任会议", none, "确定该专门委员会的一名副主任委员主持工作", false⟩
theorem rule_0637f9d1bc83_11 (e : Evidence) :
    review check_0637f9d1bc83_11 e = seen check_0637f9d1bc83_11 ↔
    e.scope check_0637f9d1bc83_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0637f9d1bc83_11.principal = .yes ∧ e.competent check_0637f9d1bc83_11.principal check_0637f9d1bc83_11.act = .yes ∧
    partnerStatus check_0637f9d1bc83_11 e = .yes ∧ e.recorded check_0637f9d1bc83_11.act = .yes :=
  seen_iff check_0637f9d1bc83_11 e
example : tests check_0637f9d1bc83_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第二十条（节选）　组织实施由常务委员会对有关部门开展的与本专门委员会工作有关的专题询问。
办理事项与权限核对
-/
def check_0637f9d1bc83_20 : Rule :=
  ⟨"组织实施", "常务委员会对有关部门", none, "开展的与本专门委员会工作有关的专题询问", false⟩
theorem rule_0637f9d1bc83_20 (e : Evidence) :
    review check_0637f9d1bc83_20 e = seen check_0637f9d1bc83_20 ↔
    e.scope check_0637f9d1bc83_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0637f9d1bc83_20.principal = .yes ∧ e.competent check_0637f9d1bc83_20.principal check_0637f9d1bc83_20.act = .yes ∧
    partnerStatus check_0637f9d1bc83_20 e = .yes ∧ e.recorded check_0637f9d1bc83_20.act = .yes :=
  seen_iff check_0637f9d1bc83_20 e
example : tests check_0637f9d1bc83_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第二十九条（节选）　立法规划和立法计划由主任会议通过并向社会公布。
办理事项与权限核对
-/
def check_56ec4f7d4708_29 : Rule :=
  ⟨"立法规划和立法计划", "主任会议", none, "通过并向社会公布", false⟩
theorem rule_56ec4f7d4708_29 (e : Evidence) :
    review check_56ec4f7d4708_29 e = seen check_56ec4f7d4708_29 ↔
    e.scope check_56ec4f7d4708_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_56ec4f7d4708_29.principal = .yes ∧ e.competent check_56ec4f7d4708_29.principal check_56ec4f7d4708_29.act = .yes ∧
    partnerStatus check_56ec4f7d4708_29 e = .yes ∧ e.recorded check_56ec4f7d4708_29.act = .yes :=
  seen_iff check_56ec4f7d4708_29 e
example : tests check_56ec4f7d4708_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第四条（节选）　省人大常委会会议安排公民旁听，由省人大常委会主任会议根据需要决定。
办理事项与权限核对
-/
def check_1dfa7aa0849b_4 : Rule :=
  ⟨"省人大常委会会议安排公民旁听，", "省人大常委会主任会议", none, "根据需要决定", false⟩
theorem rule_1dfa7aa0849b_4 (e : Evidence) :
    review check_1dfa7aa0849b_4 e = seen check_1dfa7aa0849b_4 ↔
    e.scope check_1dfa7aa0849b_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1dfa7aa0849b_4.principal = .yes ∧ e.competent check_1dfa7aa0849b_4.principal check_1dfa7aa0849b_4.act = .yes ∧
    partnerStatus check_1dfa7aa0849b_4 e = .yes ∧ e.recorded check_1dfa7aa0849b_4.act = .yes :=
  seen_iff check_1dfa7aa0849b_4 e
example : tests check_1dfa7aa0849b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第六条（节选）　省人大常委会会议设固定的旁听席，旁听会议的公民人数由省人大常委会办公厅根据情况具体确定。
办理事项与权限核对
-/
def check_1dfa7aa0849b_6 : Rule :=
  ⟨"省人大常委会会议设固定的旁听席，旁听会议的公民人数", "省人大常委会办公厅", none, "根据情况具体确定", false⟩
theorem rule_1dfa7aa0849b_6 (e : Evidence) :
    review check_1dfa7aa0849b_6 e = seen check_1dfa7aa0849b_6 ↔
    e.scope check_1dfa7aa0849b_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1dfa7aa0849b_6.principal = .yes ∧ e.competent check_1dfa7aa0849b_6.principal check_1dfa7aa0849b_6.act = .yes ∧
    partnerStatus check_1dfa7aa0849b_6 e = .yes ∧ e.recorded check_1dfa7aa0849b_6.act = .yes :=
  seen_iff check_1dfa7aa0849b_6 e
example : tests check_1dfa7aa0849b_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第六条（节选）　农产品气候品质评价属于公益性农业气象技术服务范畴，农产品气候品质评价区域公用品牌由区域内农业生产经营主体共同享有。
办理事项与权限核对
-/
def check_d1fd2b37119a_6 : Rule :=
  ⟨"农产品气候品质评价属于公益性农业气象技术服务范畴，农产品气候品质评价区域公用品牌", "区域内农业生产经营主体", none, "共同享有", false⟩
theorem rule_d1fd2b37119a_6 (e : Evidence) :
    review check_d1fd2b37119a_6 e = seen check_d1fd2b37119a_6 ↔
    e.scope check_d1fd2b37119a_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d1fd2b37119a_6.principal = .yes ∧ e.competent check_d1fd2b37119a_6.principal check_d1fd2b37119a_6.act = .yes ∧
    partnerStatus check_d1fd2b37119a_6 e = .yes ∧ e.recorded check_d1fd2b37119a_6.act = .yes :=
  seen_iff check_d1fd2b37119a_6 e
example : tests check_d1fd2b37119a_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第八条（节选）　农田水利规划由县以上水行政主管部门根据当地国民经济和社会发展规划、流域综合规划和区域综合规划，组织逐级编制。
办理事项与权限核对
-/
def check_342de8a767b8_8 : Rule :=
  ⟨"农田水利规划", "县以上水行政主管部门", none, "根据当地国民经济和社会发展规划、流域综合规划和区域综合规划，组织逐级编制", false⟩
theorem rule_342de8a767b8_8 (e : Evidence) :
    review check_342de8a767b8_8 e = seen check_342de8a767b8_8 ↔
    e.scope check_342de8a767b8_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_342de8a767b8_8.principal = .yes ∧ e.competent check_342de8a767b8_8.principal check_342de8a767b8_8.act = .yes ∧
    partnerStatus check_342de8a767b8_8 e = .yes ∧ e.recorded check_342de8a767b8_8.act = .yes :=
  seen_iff check_342de8a767b8_8 e
example : tests check_342de8a767b8_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第四十三条（节选）　以欺骗、贿赂等不正当手段取得登记的由省司法行政部门撤销登记。
办理事项与权限核对
-/
def check_a7757cac9279_43 : Rule :=
  ⟨"以欺骗、贿赂等不正当手段取得登记的", "省司法行政部门", none, "撤销登记", false⟩
theorem rule_a7757cac9279_43 (e : Evidence) :
    review check_a7757cac9279_43 e = seen check_a7757cac9279_43 ↔
    e.scope check_a7757cac9279_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a7757cac9279_43.principal = .yes ∧ e.competent check_a7757cac9279_43.principal check_a7757cac9279_43.act = .yes ∧
    partnerStatus check_a7757cac9279_43 e = .yes ∧ e.recorded check_a7757cac9279_43.act = .yes :=
  seen_iff check_a7757cac9279_43 e
example : tests check_a7757cac9279_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第七条（节选）　宣誓仪式由省监察委员会、省高级人民法院、省人民检察院分别组织。
办理事项与权限核对
-/
def check_eeac87be37d4_7 : Rule :=
  ⟨"宣誓仪式", "省监察委员会、省高级人民法院、省人民检察院", none, "分别组织", false⟩
theorem rule_eeac87be37d4_7 (e : Evidence) :
    review check_eeac87be37d4_7 e = seen check_eeac87be37d4_7 ↔
    e.scope check_eeac87be37d4_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_eeac87be37d4_7.principal = .yes ∧ e.competent check_eeac87be37d4_7.principal check_eeac87be37d4_7.act = .yes ∧
    partnerStatus check_eeac87be37d4_7 e = .yes ∧ e.recorded check_eeac87be37d4_7.act = .yes :=
  seen_iff check_eeac87be37d4_7 e
example : tests check_eeac87be37d4_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十七条（节选）　建设项目施工和地质勘查需要临时使用土地的，由县级以上人民政府自然资源主管部门批准。
办理事项与权限核对
-/
def check_c35184502caf_27 : Rule :=
  ⟨"建设项目施工和地质勘查需要临时使用土地的，", "县级以上人民政府自然资源主管部门", none, "批准", false⟩
theorem rule_c35184502caf_27 (e : Evidence) :
    review check_c35184502caf_27 e = seen check_c35184502caf_27 ↔
    e.scope check_c35184502caf_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c35184502caf_27.principal = .yes ∧ e.competent check_c35184502caf_27.principal check_c35184502caf_27.act = .yes ∧
    partnerStatus check_c35184502caf_27 e = .yes ∧ e.recorded check_c35184502caf_27.act = .yes :=
  seen_iff check_c35184502caf_27 e
example : tests check_c35184502caf_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第七条（节选）　清扫冰雪责任区域未确定或者有争议的，由城市清除冰雪主管部门确定并书面告知。
办理事项与权限核对
-/
def check_b7c3712e1ee0_7 : Rule :=
  ⟨"清扫冰雪责任区域未确定或者有争议的，", "城市清除冰雪主管部门", none, "确定并书面告知", false⟩
theorem rule_b7c3712e1ee0_7 (e : Evidence) :
    review check_b7c3712e1ee0_7 e = seen check_b7c3712e1ee0_7 ↔
    e.scope check_b7c3712e1ee0_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b7c3712e1ee0_7.principal = .yes ∧ e.competent check_b7c3712e1ee0_7.principal check_b7c3712e1ee0_7.act = .yes ∧
    partnerStatus check_b7c3712e1ee0_7 e = .yes ∧ e.recorded check_b7c3712e1ee0_7.act = .yes :=
  seen_iff check_b7c3712e1ee0_7 e
example : tests check_b7c3712e1ee0_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三十二条（节选）　承租人因使用不当或人为损坏公有房产及设备的，由承租人负责修复。
办理事项与权限核对
-/
def check_3cb78e362f64_32 : Rule :=
  ⟨"承租人因使用不当或人为损坏公有房产及设备的，", "承租人", none, "负责修复", false⟩
theorem rule_3cb78e362f64_32 (e : Evidence) :
    review check_3cb78e362f64_32 e = seen check_3cb78e362f64_32 ↔
    e.scope check_3cb78e362f64_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3cb78e362f64_32.principal = .yes ∧ e.competent check_3cb78e362f64_32.principal check_3cb78e362f64_32.act = .yes ∧
    partnerStatus check_3cb78e362f64_32 e = .yes ∧ e.recorded check_3cb78e362f64_32.act = .yes :=
  seen_iff check_3cb78e362f64_32 e
example : tests check_3cb78e362f64_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六十一条（节选）　特定问题调查费用由财政部门予以保障。
办理事项与权限核对
-/
def check_4c1bc09cc0a7_61 : Rule :=
  ⟨"特定问题调查费用", "财政部门", none, "予以保障", false⟩
theorem rule_4c1bc09cc0a7_61 (e : Evidence) :
    review check_4c1bc09cc0a7_61 e = seen check_4c1bc09cc0a7_61 ↔
    e.scope check_4c1bc09cc0a7_61.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4c1bc09cc0a7_61.principal = .yes ∧ e.competent check_4c1bc09cc0a7_61.principal check_4c1bc09cc0a7_61.act = .yes ∧
    partnerStatus check_4c1bc09cc0a7_61 e = .yes ∧ e.recorded check_4c1bc09cc0a7_61.act = .yes :=
  seen_iff check_4c1bc09cc0a7_61 e
example : tests check_4c1bc09cc0a7_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第十条（节选）　民族自治地方结合本地实际情况，编制财政预决算，调剂收支，自行安排使用收入的超收和支出的节余资金，在财力保证不了正常收支平衡时，由上级人民政府财政部门给予补助。
办理事项与权限核对
-/
def check_4304734b002e_10 : Rule :=
  ⟨"民族自治地方结合本地实际情况，编制财政预决算，调剂收支，自行安排使用收入的超收和支出的节余资金，在财力保证不了正常收支平衡时，", "上级人民政府财政部门", none, "给予补助", false⟩
theorem rule_4304734b002e_10 (e : Evidence) :
    review check_4304734b002e_10 e = seen check_4304734b002e_10 ↔
    e.scope check_4304734b002e_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4304734b002e_10.principal = .yes ∧ e.competent check_4304734b002e_10.principal check_4304734b002e_10.act = .yes ∧
    partnerStatus check_4304734b002e_10 e = .yes ∧ e.recorded check_4304734b002e_10.act = .yes :=
  seen_iff check_4304734b002e_10 e
example : tests check_4304734b002e_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第三十六条（节选）　城市防洪工程设施和其他防洪工程建设和维护、管理所需资金，由城市人民政府承担。
办理事项与权限核对
-/
def check_d2e42380659c_36 : Rule :=
  ⟨"城市防洪工程设施和其他防洪工程建设和维护、管理所需资金，", "城市人民政府", none, "承担", false⟩
theorem rule_d2e42380659c_36 (e : Evidence) :
    review check_d2e42380659c_36 e = seen check_d2e42380659c_36 ↔
    e.scope check_d2e42380659c_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d2e42380659c_36.principal = .yes ∧ e.competent check_d2e42380659c_36.principal check_d2e42380659c_36.act = .yes ∧
    partnerStatus check_d2e42380659c_36 e = .yes ∧ e.recorded check_d2e42380659c_36.act = .yes :=
  seen_iff check_d2e42380659c_36 e
example : tests check_d2e42380659c_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第十条（节选）　政府非税收入由法律、法规、规章、国务院及其财政部门和省人民政府及其财政部门规定的单位征收。
办理事项与权限核对
-/
def check_c6a58f4084db_10 : Rule :=
  ⟨"政府非税收入", "法律、法规、规章、国务院及其财政部门和省人民政府及其财政部门", none, "规定的单位征收", false⟩
theorem rule_c6a58f4084db_10 (e : Evidence) :
    review check_c6a58f4084db_10 e = seen check_c6a58f4084db_10 ↔
    e.scope check_c6a58f4084db_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c6a58f4084db_10.principal = .yes ∧ e.competent check_c6a58f4084db_10.principal check_c6a58f4084db_10.act = .yes ∧
    partnerStatus check_c6a58f4084db_10 e = .yes ∧ e.recorded check_c6a58f4084db_10.act = .yes :=
  seen_iff check_c6a58f4084db_10 e
example : tests check_c6a58f4084db_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第五条（节选）　专用航道由专用部门建设、养护和管理，并接受航务管理机构的业务指导和监督。
办理事项与权限核对
-/
def check_05babb19b552_5 : Rule :=
  ⟨"专用航道", "专用部门", none, "建设、养护和管理，并接受航务管理机构的业务指导和监督", false⟩
theorem rule_05babb19b552_5 (e : Evidence) :
    review check_05babb19b552_5 e = seen check_05babb19b552_5 ↔
    e.scope check_05babb19b552_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_05babb19b552_5.principal = .yes ∧ e.competent check_05babb19b552_5.principal check_05babb19b552_5.act = .yes ∧
    partnerStatus check_05babb19b552_5 e = .yes ∧ e.recorded check_05babb19b552_5.act = .yes :=
  seen_iff check_05babb19b552_5 e
example : tests check_05babb19b552_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第二十八条（节选）　高速公路与其他等级公路或者城市道路管理范围的分界，由省交通运输行政主管部门会同有关部门和单位划定，并且在分界点设置分界标志。
会同办理事项与权限核对
-/
def check_41a05fc83c29_28 : Rule :=
  ⟨"高速公路与其他等级公路或者城市道路管理范围的分界，", "省交通运输行政主管部门", some "有关部门和单位", "划定，并且在分界点设置分界标志", false⟩
theorem rule_41a05fc83c29_28 (e : Evidence) :
    review check_41a05fc83c29_28 e = seen check_41a05fc83c29_28 ↔
    e.scope check_41a05fc83c29_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_41a05fc83c29_28.principal = .yes ∧ e.competent check_41a05fc83c29_28.principal check_41a05fc83c29_28.act = .yes ∧
    partnerStatus check_41a05fc83c29_28 e = .yes ∧ e.recorded check_41a05fc83c29_28.act = .yes :=
  seen_iff check_41a05fc83c29_28 e
example : tests check_41a05fc83c29_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
