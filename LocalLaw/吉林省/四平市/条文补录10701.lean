import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第十三条（节选）　新建住房应当配套建设卫生厕所。
主语或事项与履行记录
-/
def check_89e75b2d1ba3_13 : Rule :=
  ⟨"新建住房", .subject, "应当配套建设卫生厕所"⟩
theorem rule_89e75b2d1ba3_13 (e : Evidence) :
    review check_89e75b2d1ba3_13 e = .supports ↔ e.scope check_89e75b2d1ba3_13.lead = .yes ∧
      e.subject check_89e75b2d1ba3_13.lead = .yes ∧ frameMatches check_89e75b2d1ba3_13 e = .yes ∧ e.excepted = .no ∧
      found check_89e75b2d1ba3_13 e true = true ∧ found check_89e75b2d1ba3_13 e false = false :=
  support_iff check_89e75b2d1ba3_13 e
example : tests check_89e75b2d1ba3_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十二条（节选）　起草法规草案，应当就法规调整范围、涉及主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、与有关法律法规的衔接等问题进行调研和论证，征求人大代表、相关部门、基层单位、行政相对人和有关专家的意见。
主语或事项与履行记录
-/
def check_3315e9bdf69c_12 : Rule :=
  ⟨"起草法规草案，", .subject, "应当就法规调整范围、涉及主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、与有关法律法规的衔接等问题进行调研和论证，征求人大代表、相关部门、基层单位、行政相对人和有关专家的意见"⟩
theorem rule_3315e9bdf69c_12 (e : Evidence) :
    review check_3315e9bdf69c_12 e = .supports ↔ e.scope check_3315e9bdf69c_12.lead = .yes ∧
      e.subject check_3315e9bdf69c_12.lead = .yes ∧ frameMatches check_3315e9bdf69c_12 e = .yes ∧ e.excepted = .no ∧
      found check_3315e9bdf69c_12 e true = true ∧ found check_3315e9bdf69c_12 e false = false :=
  support_iff check_3315e9bdf69c_12 e
example : tests check_3315e9bdf69c_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十条（节选）　新建、改建、扩建城市道路，应当依据城市供热专项规划、详细规划同时设计和敷设供热管线。
主语或事项与履行记录
-/
def check_efd72403a056_10 : Rule :=
  ⟨"新建、改建、扩建城市道路，", .subject, "应当依据城市供热专项规划、详细规划同时设计和敷设供热管线"⟩
theorem rule_efd72403a056_10 (e : Evidence) :
    review check_efd72403a056_10 e = .supports ↔ e.scope check_efd72403a056_10.lead = .yes ∧
      e.subject check_efd72403a056_10.lead = .yes ∧ frameMatches check_efd72403a056_10 e = .yes ∧ e.excepted = .no ∧
      found check_efd72403a056_10 e true = true ∧ found check_efd72403a056_10 e false = false :=
  support_iff check_efd72403a056_10 e
example : tests check_efd72403a056_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十八条（节选）　新建住宅商品房供热设施保修期首个供热期应当正常用热，热费由房屋开发单位统一缴纳。
主语或事项与履行记录
-/
def check_efd72403a056_18 : Rule :=
  ⟨"新建住宅商品房供热设施保修期首个供热期", .subject, "应当正常用热，热费由房屋开发单位统一缴纳"⟩
theorem rule_efd72403a056_18 (e : Evidence) :
    review check_efd72403a056_18 e = .supports ↔ e.scope check_efd72403a056_18.lead = .yes ∧
      e.subject check_efd72403a056_18.lead = .yes ∧ frameMatches check_efd72403a056_18 e = .yes ∧ e.excepted = .no ∧
      found check_efd72403a056_18 e true = true ∧ found check_efd72403a056_18 e false = false :=
  support_iff check_efd72403a056_18 e
example : tests check_efd72403a056_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第六条（节选）　举行文化、体育、娱乐、庆典、集会等活动的组织者应当即时清扫活动中撒落的气球、花卉、碎屑、宣传单等，保证活动后场地整洁。
主语或事项与履行记录
-/
def check_9322af48ef0a_6 : Rule :=
  ⟨"举行文化、体育、娱乐、庆典、集会等活动的组织者", .subject, "应当即时清扫活动中撒落的气球、花卉、碎屑、宣传单等，保证活动后场地整洁"⟩
theorem rule_9322af48ef0a_6 (e : Evidence) :
    review check_9322af48ef0a_6 e = .supports ↔ e.scope check_9322af48ef0a_6.lead = .yes ∧
      e.subject check_9322af48ef0a_6.lead = .yes ∧ frameMatches check_9322af48ef0a_6 e = .yes ∧ e.excepted = .no ∧
      found check_9322af48ef0a_6 e true = true ∧ found check_9322af48ef0a_6 e false = false :=
  support_iff check_9322af48ef0a_6 e
example : tests check_9322af48ef0a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第八条（节选）　公民是自己健康的第一责任人，应当树立和践行健康管理理念，主动学习健康知识，掌握健康技能，养成良好的个人卫生习惯，提高健康素养，加强健康管理。
主语或事项与履行记录
-/
def check_c2289e226f3f_8 : Rule :=
  ⟨"公民是自己健康的第一责任人，", .subject, "应当树立和践行健康管理理念，主动学习健康知识，掌握健康技能，养成良好的个人卫生习惯，提高健康素养，加强健康管理"⟩
theorem rule_c2289e226f3f_8 (e : Evidence) :
    review check_c2289e226f3f_8 e = .supports ↔ e.scope check_c2289e226f3f_8.lead = .yes ∧
      e.subject check_c2289e226f3f_8.lead = .yes ∧ frameMatches check_c2289e226f3f_8 e = .yes ∧ e.excepted = .no ∧
      found check_c2289e226f3f_8 e true = true ∧ found check_c2289e226f3f_8 e false = false :=
  support_iff check_c2289e226f3f_8 e
example : tests check_c2289e226f3f_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第十七条（节选）　本条例的统一实施及有关政府层级协同保护的规定由市人民政府生态环境主管部门牵头负责，市、县（市）区人民政府水利、农业农村、林业、住建、自然资源等有关部门应当在各自职责范围内予以支持配合。
主语或事项与履行记录
-/
def check_de4a95e35f95_17 : Rule :=
  ⟨"本条例的统一实施及有关政府层级协同保护的规定由市人民政府生态环境主管部门牵头负责，市、县（市）区人民政府水利、农业农村、林业、住建、自然资源等有关部门", .subject, "应当在各自职责范围内予以支持配合"⟩
theorem rule_de4a95e35f95_17 (e : Evidence) :
    review check_de4a95e35f95_17 e = .supports ↔ e.scope check_de4a95e35f95_17.lead = .yes ∧
      e.subject check_de4a95e35f95_17.lead = .yes ∧ frameMatches check_de4a95e35f95_17 e = .yes ∧ e.excepted = .no ∧
      found check_de4a95e35f95_17 e true = true ∧ found check_de4a95e35f95_17 e false = false :=
  support_iff check_de4a95e35f95_17 e
example : tests check_de4a95e35f95_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第十条（节选）　农村集体经济组织、村民委员会和村民小组应当依法发包农村土地，监督承包方依照承包合同约定的用途合理利用和保护黑土地，制止承包方损害黑土地等行为。
主语或事项与履行记录
-/
def check_fb7463be5e37_10 : Rule :=
  ⟨"农村集体经济组织、村民委员会和村民小组", .subject, "应当依法发包农村土地，监督承包方依照承包合同约定的用途合理利用和保护黑土地，制止承包方损害黑土地等行为"⟩
theorem rule_fb7463be5e37_10 (e : Evidence) :
    review check_fb7463be5e37_10 e = .supports ↔ e.scope check_fb7463be5e37_10.lead = .yes ∧
      e.subject check_fb7463be5e37_10.lead = .yes ∧ frameMatches check_fb7463be5e37_10 e = .yes ∧ e.excepted = .no ∧
      found check_fb7463be5e37_10 e true = true ∧ found check_fb7463be5e37_10 e false = false :=
  support_iff check_fb7463be5e37_10 e
example : tests check_fb7463be5e37_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
