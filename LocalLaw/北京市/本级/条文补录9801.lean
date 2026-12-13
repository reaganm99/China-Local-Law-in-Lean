import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第六十一条（节选）　为发挥创新资源优势，推进体制机制创新，集中力量重点突破，带动示范区整体发展，根据自主创新资源分布状况，在示范区设立核心区，具体范围由市人民政府确定。
办理事项与权限核对
-/
def check_735b9808b856_61 : Rule :=
  ⟨"为发挥创新资源优势，推进体制机制创新，集中力量重点突破，带动示范区整体发展，根据自主创新资源分布状况，在示范区设立核心区，具体范围", "市人民政府", none, "确定", false⟩
theorem rule_735b9808b856_61 (e : Evidence) :
    review check_735b9808b856_61 e = seen check_735b9808b856_61 ↔
    e.scope check_735b9808b856_61.context = .yes ∧ e.linked = .yes ∧
    e.actor check_735b9808b856_61.principal = .yes ∧ e.competent check_735b9808b856_61.principal check_735b9808b856_61.act = .yes ∧
    partnerStatus check_735b9808b856_61 e = .yes ∧ e.recorded check_735b9808b856_61.act = .yes :=
  seen_iff check_735b9808b856_61 e
example : tests check_735b9808b856_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十一条（节选）　对确属必要且不可避让的轨道交通、道路、市政配套设施等基础设施，由城市副中心管理委员会按照规定程序建设管理。
办理事项与权限核对
-/
def check_a6bfe7439702_21 : Rule :=
  ⟨"对确属必要且不可避让的轨道交通、道路、市政配套设施等基础设施，", "城市副中心管理委员会", none, "按照规定程序建设管理", false⟩
theorem rule_a6bfe7439702_21 (e : Evidence) :
    review check_a6bfe7439702_21 e = seen check_a6bfe7439702_21 ↔
    e.scope check_a6bfe7439702_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a6bfe7439702_21.principal = .yes ∧ e.competent check_a6bfe7439702_21.principal check_a6bfe7439702_21.act = .yes ∧
    partnerStatus check_a6bfe7439702_21 e = .yes ∧ e.recorded check_a6bfe7439702_21.act = .yes :=
  seen_iff check_a6bfe7439702_21 e
example : tests check_a6bfe7439702_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五十四条（节选）　常务委员会立法规划、年度工作要点和立法计划、监督计划、代表工作计划，由主任会议通过并向社会公布。
办理事项与权限核对
-/
def check_69b9fa6a7fff_54 : Rule :=
  ⟨"常务委员会立法规划、年度工作要点和立法计划、监督计划、代表工作计划，", "主任会议", none, "通过并向社会公布", false⟩
theorem rule_69b9fa6a7fff_54 (e : Evidence) :
    review check_69b9fa6a7fff_54 e = seen check_69b9fa6a7fff_54 ↔
    e.scope check_69b9fa6a7fff_54.context = .yes ∧ e.linked = .yes ∧
    e.actor check_69b9fa6a7fff_54.principal = .yes ∧ e.competent check_69b9fa6a7fff_54.principal check_69b9fa6a7fff_54.act = .yes ∧
    partnerStatus check_69b9fa6a7fff_54 e = .yes ∧ e.recorded check_69b9fa6a7fff_54.act = .yes :=
  seen_iff check_69b9fa6a7fff_54 e
example : tests check_69b9fa6a7fff_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十条（节选）　列入会议议程的法规案，市人民代表大会全体会议听取提案人的说明后，由各代表团进行审议。
办理事项与权限核对
-/
def check_0c0e9e376f6f_30 : Rule :=
  ⟨"列入会议议程的法规案，市人民代表大会全体会议听取提案人的说明后，", "各代表团", none, "进行审议", false⟩
theorem rule_0c0e9e376f6f_30 (e : Evidence) :
    review check_0c0e9e376f6f_30 e = seen check_0c0e9e376f6f_30 ↔
    e.scope check_0c0e9e376f6f_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0c0e9e376f6f_30.principal = .yes ∧ e.competent check_0c0e9e376f6f_30.principal check_0c0e9e376f6f_30.act = .yes ∧
    partnerStatus check_0c0e9e376f6f_30 e = .yes ∧ e.recorded check_0c0e9e376f6f_30.act = .yes :=
  seen_iff check_0c0e9e376f6f_30 e
example : tests check_0c0e9e376f6f_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十六条（节选）　易地建设费的收费标准由市价格主管部门会同市财政主管部门制定。
会同办理事项与权限核对
-/
def check_233cc09763ac_16 : Rule :=
  ⟨"易地建设费的收费标准", "市价格主管部门", some "市财政主管部门", "制定", false⟩
theorem rule_233cc09763ac_16 (e : Evidence) :
    review check_233cc09763ac_16 e = seen check_233cc09763ac_16 ↔
    e.scope check_233cc09763ac_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_233cc09763ac_16.principal = .yes ∧ e.competent check_233cc09763ac_16.principal check_233cc09763ac_16.act = .yes ∧
    partnerStatus check_233cc09763ac_16 e = .yes ∧ e.recorded check_233cc09763ac_16.act = .yes :=
  seen_iff check_233cc09763ac_16 e
example : tests check_233cc09763ac_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第六条（节选）　市场化养老服务是指完全由市场主体按照优质优价、充分竞争原则提供的养老服务。
办理事项与权限核对
-/
def check_a5d1e412c3da_6 : Rule :=
  ⟨"市场化养老服务是指完全", "市场主体", none, "按照优质优价、充分竞争原则提供的养老服务", false⟩
theorem rule_a5d1e412c3da_6 (e : Evidence) :
    review check_a5d1e412c3da_6 e = seen check_a5d1e412c3da_6 ↔
    e.scope check_a5d1e412c3da_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a5d1e412c3da_6.principal = .yes ∧ e.competent check_a5d1e412c3da_6.principal check_a5d1e412c3da_6.act = .yes ∧
    partnerStatus check_a5d1e412c3da_6 e = .yes ∧ e.recorded check_a5d1e412c3da_6.act = .yes :=
  seen_iff check_a5d1e412c3da_6 e
example : tests check_a5d1e412c3da_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第十六条（节选）　古树名木保护措施与其他文物保护单位的保护措施相关时，由园林绿化部门和文物行政主管部门共同制定保护措施。
办理事项与权限核对
-/
def check_f821c3e47422_16 : Rule :=
  ⟨"古树名木保护措施与其他文物保护单位的保护措施相关时，", "园林绿化部门和文物行政主管部门", none, "共同制定保护措施", false⟩
theorem rule_f821c3e47422_16 (e : Evidence) :
    review check_f821c3e47422_16 e = seen check_f821c3e47422_16 ↔
    e.scope check_f821c3e47422_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f821c3e47422_16.principal = .yes ∧ e.competent check_f821c3e47422_16.principal check_f821c3e47422_16.act = .yes ∧
    partnerStatus check_f821c3e47422_16 e = .yes ∧ e.recorded check_f821c3e47422_16.act = .yes :=
  seen_iff check_f821c3e47422_16 e
example : tests check_f821c3e47422_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第十六条（节选）　基本农田开发建设基金的征收标准和办法，由市人民政府制定。
办理事项与权限核对
-/
def check_afff081e271e_16 : Rule :=
  ⟨"基本农田开发建设基金的征收标准和办法，", "市人民政府", none, "制定", false⟩
theorem rule_afff081e271e_16 (e : Evidence) :
    review check_afff081e271e_16 e = seen check_afff081e271e_16 ↔
    e.scope check_afff081e271e_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_afff081e271e_16.principal = .yes ∧ e.competent check_afff081e271e_16.principal check_afff081e271e_16.act = .yes ∧
    partnerStatus check_afff081e271e_16 e = .yes ∧ e.recorded check_afff081e271e_16.act = .yes :=
  seen_iff check_afff081e271e_16 e
example : tests check_afff081e271e_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第六条（节选）　名誉会长和名誉副会长由同级红十字会理事会聘请。
办理事项与权限核对
-/
def check_660db7bdec4b_6 : Rule :=
  ⟨"名誉会长和名誉副会长", "同级红十字会理事会", none, "聘请", false⟩
theorem rule_660db7bdec4b_6 (e : Evidence) :
    review check_660db7bdec4b_6 e = seen check_660db7bdec4b_6 ↔
    e.scope check_660db7bdec4b_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_660db7bdec4b_6.principal = .yes ∧ e.competent check_660db7bdec4b_6.principal check_660db7bdec4b_6.act = .yes ∧
    partnerStatus check_660db7bdec4b_6 e = .yes ∧ e.recorded check_660db7bdec4b_6.act = .yes :=
  seen_iff check_660db7bdec4b_6 e
example : tests check_660db7bdec4b_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第五十六条（节选）　对户外广告设施、牌匾标识和标语宣传品依法实施强制拆除或者代履行拆除的，所需费用由户外广告设施、牌匾标识和标语宣传品的所有人承担。
办理事项与权限核对
-/
def check_a7be32fafc73_56 : Rule :=
  ⟨"对户外广告设施、牌匾标识和标语宣传品依法实施强制拆除或者代履行拆除的，所需费用", "户外广告设施、牌匾标识和标语宣传品的所有人", none, "承担", false⟩
theorem rule_a7be32fafc73_56 (e : Evidence) :
    review check_a7be32fafc73_56 e = seen check_a7be32fafc73_56 ↔
    e.scope check_a7be32fafc73_56.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a7be32fafc73_56.principal = .yes ∧ e.competent check_a7be32fafc73_56.principal check_a7be32fafc73_56.act = .yes ∧
    partnerStatus check_a7be32fafc73_56 e = .yes ∧ e.recorded check_a7be32fafc73_56.act = .yes :=
  seen_iff check_a7be32fafc73_56 e
example : tests check_a7be32fafc73_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第十一条（节选）　派单目录由市政务服务部门会同有关单位制定，并动态调整。
会同办理事项与权限核对
-/
def check_d0b8878945dc_11 : Rule :=
  ⟨"派单目录", "市政务服务部门", some "有关单位", "制定，并动态调整", false⟩
theorem rule_d0b8878945dc_11 (e : Evidence) :
    review check_d0b8878945dc_11 e = seen check_d0b8878945dc_11 ↔
    e.scope check_d0b8878945dc_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d0b8878945dc_11.principal = .yes ∧ e.competent check_d0b8878945dc_11.principal check_d0b8878945dc_11.act = .yes ∧
    partnerStatus check_d0b8878945dc_11 e = .yes ∧ e.recorded check_d0b8878945dc_11.act = .yes :=
  seen_iff check_d0b8878945dc_11 e
example : tests check_d0b8878945dc_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第六十一条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_f169fc7964b5_61 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_f169fc7964b5_61 (e : Evidence) :
    review check_f169fc7964b5_61 e = seen check_f169fc7964b5_61 ↔
    e.scope check_f169fc7964b5_61.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f169fc7964b5_61.principal = .yes ∧ e.competent check_f169fc7964b5_61.principal check_f169fc7964b5_61.act = .yes ∧
    partnerStatus check_f169fc7964b5_61 e = .yes ∧ e.recorded check_f169fc7964b5_61.act = .yes :=
  seen_iff check_f169fc7964b5_61 e
example : tests check_f169fc7964b5_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第十一条（节选）　自备动力系统的飞行玩具和空飘物的管理办法，由市人民政府根据实际需要制定。
办理事项与权限核对
-/
def check_af87a787019d_11 : Rule :=
  ⟨"自备动力系统的飞行玩具和空飘物的管理办法，", "市人民政府", none, "根据实际需要制定", false⟩
theorem rule_af87a787019d_11 (e : Evidence) :
    review check_af87a787019d_11 e = seen check_af87a787019d_11 ↔
    e.scope check_af87a787019d_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_af87a787019d_11.principal = .yes ∧ e.competent check_af87a787019d_11.principal check_af87a787019d_11.act = .yes ∧
    partnerStatus check_af87a787019d_11 e = .yes ∧ e.recorded check_af87a787019d_11.act = .yes :=
  seen_iff check_af87a787019d_11 e
example : tests check_af87a787019d_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第二十七条（节选）　负有停车管理职责的公职人员，在停车管理中不依法履行职责，由监察机关依法予以处置。
办理事项与权限核对
-/
def check_68a446d89fc1_27 : Rule :=
  ⟨"负有停车管理职责的公职人员，在停车管理中不依法履行职责，", "监察机关", none, "依法予以处置", false⟩
theorem rule_68a446d89fc1_27 (e : Evidence) :
    review check_68a446d89fc1_27 e = seen check_68a446d89fc1_27 ↔
    e.scope check_68a446d89fc1_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_68a446d89fc1_27.principal = .yes ∧ e.competent check_68a446d89fc1_27.principal check_68a446d89fc1_27.act = .yes ∧
    partnerStatus check_68a446d89fc1_27 e = .yes ∧ e.recorded check_68a446d89fc1_27.act = .yes :=
  seen_iff check_68a446d89fc1_27 e
example : tests check_68a446d89fc1_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十三条（节选）　心理咨询机构及其从业人员的执业规范，由市卫生、劳动和社会保障、人事等行政部门共同制定。
办理事项与权限核对
-/
def check_20a816d10e6c_23 : Rule :=
  ⟨"心理咨询机构及其从业人员的执业规范，", "市卫生、劳动和社会保障、人事等行政部门", none, "共同制定", false⟩
theorem rule_20a816d10e6c_23 (e : Evidence) :
    review check_20a816d10e6c_23 e = seen check_20a816d10e6c_23 ↔
    e.scope check_20a816d10e6c_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_20a816d10e6c_23.principal = .yes ∧ e.competent check_20a816d10e6c_23.principal check_20a816d10e6c_23.act = .yes ∧
    partnerStatus check_20a816d10e6c_23 e = .yes ∧ e.recorded check_20a816d10e6c_23.act = .yes :=
  seen_iff check_20a816d10e6c_23 e
example : tests check_20a816d10e6c_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
