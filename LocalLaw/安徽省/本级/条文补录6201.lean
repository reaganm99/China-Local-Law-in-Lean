import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第十六条（节选）　栽培、整修或者其他作业留下的渣土、枝叶等，管理者或者作业者应当及时清除。
履行时间限定核对
-/
def check_1c86b9f9bc44_16 : Rule :=
  ⟨"栽培、整修或者其他作业留下的渣土、枝叶等，管理者或者作业者应当", "清除", .timely, none⟩
theorem rule_1c86b9f9bc44_16 (e : Evidence) :
    review check_1c86b9f9bc44_16 e = .met ↔ fulfilled check_1c86b9f9bc44_16 e :=
  met_iff check_1c86b9f9bc44_16 e
example : tests check_1c86b9f9bc44_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第三十八条（节选）　城市人民政府及其市容环境卫生行政主管部门制定或者修改的城市市容和环境卫生标准及各项规定，应当及时公布。
履行时间限定核对
-/
def check_1c86b9f9bc44_38 : Rule :=
  ⟨"城市人民政府及其市容环境卫生行政主管部门制定或者修改的城市市容和环境卫生标准及各项规定，应当", "公布", .timely, none⟩
theorem rule_1c86b9f9bc44_38 (e : Evidence) :
    review check_1c86b9f9bc44_38 e = .met ↔ fulfilled check_1c86b9f9bc44_38 e :=
  met_iff check_1c86b9f9bc44_38 e
example : tests check_1c86b9f9bc44_38 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第四十七条（节选）　使用土地的单位，应当优先为被征地农民提供就业岗位。
履行方式限定核对
-/
def check_f70dffa541a2_47 : Rule :=
  ⟨"使用土地的单位，应当", "为被征地农民提供就业岗位", .priority, none⟩
theorem rule_f70dffa541a2_47 (e : Evidence) :
    review check_f70dffa541a2_47 e = .met ↔ fulfilled check_f70dffa541a2_47 e :=
  met_iff check_f70dffa541a2_47 e
example : tests check_f70dffa541a2_47 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第十七条（节选）　捐赠人有权查询、复制其捐赠财产管理使用的有关资料，红十字会应当及时主动向捐赠人反馈有关情况。
履行时间限定核对
-/
def check_91d7f8d04b25_17 : Rule :=
  ⟨"捐赠人有权查询、复制其捐赠财产管理使用的有关资料，红十字会应当", "主动向捐赠人反馈有关情况", .timely, none⟩
theorem rule_91d7f8d04b25_17 (e : Evidence) :
    review check_91d7f8d04b25_17 e = .met ↔ fulfilled check_91d7f8d04b25_17 e :=
  met_iff check_91d7f8d04b25_17 e
example : tests check_91d7f8d04b25_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第二十二条（节选）　桥梁等跨航道新建建筑物、构筑物投入使用，替代原有不符合通航要求的建筑物、构筑物功能后，原有建筑物、构筑物应当及时拆除，
履行时间限定核对
-/
def check_b3248b2e4633_22 : Rule :=
  ⟨"桥梁等跨航道新建建筑物、构筑物投入使用，替代原有不符合通航要求的建筑物、构筑物功能后，原有建筑物、构筑物应当", "拆除", .timely, none⟩
theorem rule_b3248b2e4633_22 (e : Evidence) :
    review check_b3248b2e4633_22 e = .met ↔ fulfilled check_b3248b2e4633_22 e :=
  met_iff check_b3248b2e4633_22 e
example : tests check_b3248b2e4633_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第十三条（节选）　各级人民代表大会和县级以上人民代表大会常务委员会选举或者决定任命的国家工作人员，以及各级人民政府、人民法院、人民检察院任命的国家工作人员,就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_2c3c4f340eb3_13 : Rule :=
  ⟨"各级人民代表大会和县级以上人民代表大会常务委员会选举或者决定任命的国家工作人员，以及各级人民政府、人民法院、人民检察院任命的国家工作人员,就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_2c3c4f340eb3_13 (e : Evidence) :
    review check_2c3c4f340eb3_13 e = .met ↔ fulfilled check_2c3c4f340eb3_13 e :=
  met_iff check_2c3c4f340eb3_13 e
example : tests check_2c3c4f340eb3_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第十八条（节选）　机关、事业单位、社会团体、公共场所管理单位以及国有企业应当优先采购、使用可循环利用、资源化利用的办公用品，
履行方式限定核对
-/
def check_10eb88f5813f_18 : Rule :=
  ⟨"机关、事业单位、社会团体、公共场所管理单位以及国有企业应当", "采购、使用可循环利用、资源化利用的办公用品", .priority, none⟩
theorem rule_10eb88f5813f_18 (e : Evidence) :
    review check_10eb88f5813f_18 e = .met ↔ fulfilled check_10eb88f5813f_18 e :=
  met_iff check_10eb88f5813f_18 e
example : tests check_10eb88f5813f_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第三十条（节选）　当地人民政府应当优先将其列为重点扶持对象，
履行方式限定核对
-/
def check_8719fa7cbd7e_30 : Rule :=
  ⟨"当地人民政府应当", "将其列为重点扶持对象", .priority, none⟩
theorem rule_8719fa7cbd7e_30 (e : Evidence) :
    review check_8719fa7cbd7e_30 e = .met ↔ fulfilled check_8719fa7cbd7e_30 e :=
  met_iff check_8719fa7cbd7e_30 e
example : tests check_8719fa7cbd7e_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十条（节选）　因见义勇为牺牲、致残人员的子女接受学前教育的，公办幼儿园应当优先接收；
履行方式限定核对
-/
def check_24a5bc6495e9_30 : Rule :=
  ⟨"因见义勇为牺牲、致残人员的子女接受学前教育的，公办幼儿园应当", "接收", .priority, none⟩
theorem rule_24a5bc6495e9_30 (e : Evidence) :
    review check_24a5bc6495e9_30 e = .met ↔ fulfilled check_24a5bc6495e9_30 e :=
  met_iff check_24a5bc6495e9_30 e
example : tests check_24a5bc6495e9_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十一条（节选）　对符合农村危房改造条件的见义勇为人员家庭，应当优先安排。
履行方式限定核对
-/
def check_24a5bc6495e9_31 : Rule :=
  ⟨"对符合农村危房改造条件的见义勇为人员家庭，应当", "安排", .priority, none⟩
theorem rule_24a5bc6495e9_31 (e : Evidence) :
    review check_24a5bc6495e9_31 e = .met ↔ fulfilled check_24a5bc6495e9_31 e :=
  met_iff check_24a5bc6495e9_31 e
example : tests check_24a5bc6495e9_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十四条（节选）　所有权人或者管理人拒绝或者怠于处置的，铁路运输企业应当及时向铁路沿线县级人民政府报告，
履行时间限定核对
-/
def check_312269b9ddcc_24 : Rule :=
  ⟨"所有权人或者管理人拒绝或者怠于处置的，铁路运输企业应当", "向铁路沿线县级人民政府报告", .timely, none⟩
theorem rule_312269b9ddcc_24 (e : Evidence) :
    review check_312269b9ddcc_24 e = .met ↔ fulfilled check_312269b9ddcc_24 e :=
  met_iff check_312269b9ddcc_24 e
example : tests check_312269b9ddcc_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第十六条（节选）　集体协商会议内容应当如实记录，
履行方式限定核对
-/
def check_cd8f31594cfb_16 : Rule :=
  ⟨"集体协商会议内容应当", "记录", .truthful, none⟩
theorem rule_cd8f31594cfb_16 (e : Evidence) :
    review check_cd8f31594cfb_16 e = .met ↔ fulfilled check_cd8f31594cfb_16 e :=
  met_iff check_cd8f31594cfb_16 e
example : tests check_cd8f31594cfb_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第十五条（节选）　各级财政部门应当及时向本级人民代表大会财政经济委员会或者预算委员会，
履行时间限定核对
-/
def check_b59635758246_15 : Rule :=
  ⟨"各级财政部门应当", "向本级人民代表大会财政经济委员会或者预算委员会", .timely, none⟩
theorem rule_b59635758246_15 (e : Evidence) :
    review check_b59635758246_15 e = .met ↔ fulfilled check_b59635758246_15 e :=
  met_iff check_b59635758246_15 e
example : tests check_b59635758246_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
