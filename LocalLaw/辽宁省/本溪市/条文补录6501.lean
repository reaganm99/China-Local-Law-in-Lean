import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第三十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_d80fd827f5dc_34 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规", false, .standing, "市人民代表大会常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_d80fd827f5dc_34 (e : Evidence) :
    review check_d80fd827f5dc_34 e = .matched ↔ confirmed check_d80fd827f5dc_34 e :=
  matched_iff check_d80fd827f5dc_34 e
example : tests check_d80fd827f5dc_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第三十七条（节选）　地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布施行。
明示承办与办理环节
-/
def check_d80fd827f5dc_37 : Rule :=
  ⟨"地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布施行"⟩
theorem rule_d80fd827f5dc_37 (e : Evidence) :
    review check_d80fd827f5dc_37 e = .matched ↔ confirmed check_d80fd827f5dc_37 e :=
  matched_iff check_d80fd827f5dc_37 e
example : tests check_d80fd827f5dc_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第二十三条（节选）　建设单位因工程建设需改装、迁移或者拆除城市公共供水设施的，建设单位应当报经县级以上人民政府城市规划行政主管部门和城市供水行政主管部门批准，并与供水企业签订协议，由供水企业组织实施。
明示承办与办理环节
-/
def check_2e50890532d3_23 : Rule :=
  ⟨"建设单位因工程建设需改装、迁移或者拆除城市公共供水设施的，建设单位应当报经县级以上人民政府城市规划行政主管部门和城市供水行政主管部门批准，并与供水企业签订协议，", false, .organization, "供水企业组织", .operation, "实施"⟩
theorem rule_2e50890532d3_23 (e : Evidence) :
    review check_2e50890532d3_23 e = .matched ↔ confirmed check_2e50890532d3_23 e :=
  matched_iff check_2e50890532d3_23 e
example : tests check_2e50890532d3_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第三十九条（节选）　违反本条例第二十一条规定，未取得道路运输经营许可，擅自从事城市公共交通营运的，由道路运输管理机构责令停止营运，
明示承办与办理环节
-/
def check_85417078c8b3_39 : Rule :=
  ⟨"违反本条例第二十一条规定，未取得道路运输经营许可，擅自从事城市公共交通营运的，", false, .agency, "道路运输管理机构", .order, "责令停止营运"⟩
theorem rule_85417078c8b3_39 (e : Evidence) :
    review check_85417078c8b3_39 e = .matched ↔ confirmed check_85417078c8b3_39 e :=
  matched_iff check_85417078c8b3_39 e
example : tests check_85417078c8b3_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第二十九条（节选）　无人管理或无人主张权利的房屋由房产行政主管部门指定代管。
明示承办与办理环节
-/
def check_20d1ccc376ad_29 : Rule :=
  ⟨"无人管理或无人主张权利的房屋", false, .department, "房产行政主管部门", .decision, "指定代管"⟩
theorem rule_20d1ccc376ad_29 (e : Evidence) :
    review check_20d1ccc376ad_29 e = .matched ↔ confirmed check_20d1ccc376ad_29 e :=
  matched_iff check_20d1ccc376ad_29 e
example : tests check_20d1ccc376ad_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第三十五条（节选）　违反本条例第八条规定，新建、改建、扩建各类建筑物未配建停车场或者配建停车场达不到标准的，由市规划建设行政主管部门责令开发建设单位限期改正；
明示承办与办理环节
-/
def check_e342a16ff523_35 : Rule :=
  ⟨"违反本条例第八条规定，新建、改建、扩建各类建筑物未配建停车场或者配建停车场达不到标准的，", false, .department, "市规划建设行政主管部门", .order, "责令开发建设单位限期改正"⟩
theorem rule_e342a16ff523_35 (e : Evidence) :
    review check_e342a16ff523_35 e = .matched ↔ confirmed check_e342a16ff523_35 e :=
  matched_iff check_e342a16ff523_35 e
example : tests check_e342a16ff523_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第四十七条（节选）　占用土地并进行建设的，由城市规划行政主管部门责令停止建设，
明示承办与办理环节
-/
def check_2665932de1b0_47 : Rule :=
  ⟨"占用土地并进行建设的，", false, .department, "城市规划行政主管部门", .order, "责令停止建设"⟩
theorem rule_2665932de1b0_47 (e : Evidence) :
    review check_2665932de1b0_47 e = .matched ↔ confirmed check_2665932de1b0_47 e :=
  matched_iff check_2665932de1b0_47 e
example : tests check_2665932de1b0_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十二条（节选）　违反本条例第四十二条第二款规定的，由城市规划行政主管部门责令限期报送，
明示承办与办理环节
-/
def check_2665932de1b0_52 : Rule :=
  ⟨"违反本条例第四十二条第二款规定的，", false, .department, "城市规划行政主管部门", .order, "责令限期报送"⟩
theorem rule_2665932de1b0_52 (e : Evidence) :
    review check_2665932de1b0_52 e = .matched ↔ confirmed check_2665932de1b0_52 e :=
  matched_iff check_2665932de1b0_52 e
example : tests check_2665932de1b0_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十七条（节选）　本条例应用中的具体问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_2665932de1b0_57 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_2665932de1b0_57 (e : Evidence) :
    review check_2665932de1b0_57 e = .matched ↔ confirmed check_2665932de1b0_57 e :=
  matched_iff check_2665932de1b0_57 e
example : tests check_2665932de1b0_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第四十七条（节选）　违反本条例规定，职业中介机构扣押劳动者居民身份证等证件的，由人力资源和社会保障行政部门责令限期退还劳动者，
明示承办与办理环节
-/
def check_95bc22e31300_47 : Rule :=
  ⟨"违反本条例规定，职业中介机构扣押劳动者居民身份证等证件的，", false, .department, "人力资源和社会保障行政部门", .order, "责令限期退还劳动者"⟩
theorem rule_95bc22e31300_47 (e : Evidence) :
    review check_95bc22e31300_47 e = .matched ↔ confirmed check_95bc22e31300_47 e :=
  matched_iff check_95bc22e31300_47 e
example : tests check_95bc22e31300_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第四十一条（节选）　违反本条例第十五条规定，利用农村公益性墓地对外经营的，退回经营所得，由民政部门责令管理单位迁出。
明示承办与办理环节
-/
def check_8e4aec44149c_41 : Rule :=
  ⟨"违反本条例第十五条规定，利用农村公益性墓地对外经营的，退回经营所得，", false, .department, "民政部门", .order, "责令管理单位迁出"⟩
theorem rule_8e4aec44149c_41 (e : Evidence) :
    review check_8e4aec44149c_41 e = .matched ↔ confirmed check_8e4aec44149c_41 e :=
  matched_iff check_8e4aec44149c_41 e
example : tests check_8e4aec44149c_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第四十八条（节选）　违反本条例第十六条规定，企业事业单位无排污许可证或者违反排污许可证的规定向水体排放废水、污水，由环境保护行政主管部门责令停止排污、限期补办排污许可证，
明示承办与办理环节
-/
def check_cc71a3922a2c_48 : Rule :=
  ⟨"违反本条例第十六条规定，企业事业单位无排污许可证或者违反排污许可证的规定向水体排放废水、污水，", false, .department, "环境保护行政主管部门", .order, "责令停止排污、限期补办排污许可证"⟩
theorem rule_cc71a3922a2c_48 (e : Evidence) :
    review check_cc71a3922a2c_48 e = .matched ↔ confirmed check_cc71a3922a2c_48 e :=
  matched_iff check_cc71a3922a2c_48 e
example : tests check_cc71a3922a2c_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四十七条（节选）　本条例应用中的具体问题，由市人民政府负责解释。
明示承办与办理环节
-/
def check_01507dc4aa16_47 : Rule :=
  ⟨"本条例应用中的具体问题，", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_01507dc4aa16_47 (e : Evidence) :
    review check_01507dc4aa16_47 e = .matched ↔ confirmed check_01507dc4aa16_47 e :=
  matched_iff check_01507dc4aa16_47 e
example : tests check_01507dc4aa16_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
