import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第二十条（节选）　市、区人民建议征集办公室会同相关督查部门定期开展人民建议联合督办，
会同机构与办理环节
-/
def check_0235666387e4_20 : Rule :=
  ⟨"市、区人民建议征集办公室", "相关督查部门", "定期开展人民建议联合督办", false⟩
theorem rule_0235666387e4_20 (e : Evidence) :
    review check_0235666387e4_20 e = .matched ↔ confirmed check_0235666387e4_20 e :=
  matched_iff check_0235666387e4_20 e
example : tests check_0235666387e4_20 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第六条（节选）　市经济信息化行政管理部门会同市发展改革、商务等行政管理部门编制本市电子商务发展规划，
会同机构与办理环节
-/
def check_22cbefb63cac_6 : Rule :=
  ⟨"市经济信息化行政管理部门", "市发展改革、商务等行政管理部门", "编制本市电子商务发展规划", false⟩
theorem rule_22cbefb63cac_6 (e : Evidence) :
    review check_22cbefb63cac_6 e = .matched ↔ confirmed check_22cbefb63cac_6 e :=
  matched_iff check_22cbefb63cac_6 e
example : tests check_22cbefb63cac_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第十九条（节选）　地方金融部门会同有关部门推动邮轮经济发展金融支持，
会同机构与办理环节
-/
def check_233745c2c5d5_19 : Rule :=
  ⟨"地方金融部门", "有关部门", "推动邮轮经济发展金融支持", false⟩
theorem rule_233745c2c5d5_19 (e : Evidence) :
    review check_233745c2c5d5_19 e = .matched ↔ confirmed check_233745c2c5d5_19 e :=
  matched_iff check_233745c2c5d5_19 e
example : tests check_233745c2c5d5_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十八条（节选）　市地方金融监管、发展改革部门会同相关部门建立绿色金融服务平台，
会同机构与办理环节
-/
def check_0805a830aefd_48 : Rule :=
  ⟨"市地方金融监管、发展改革部门", "相关部门", "建立绿色金融服务平台", false⟩
theorem rule_0805a830aefd_48 (e : Evidence) :
    review check_0805a830aefd_48 e = .matched ↔ confirmed check_0805a830aefd_48 e :=
  matched_iff check_0805a830aefd_48 e
example : tests check_0805a830aefd_48 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第三十七条（节选）　具体管理规定由市生态环境部门会同有关部门另行制定。
会同机构与办理环节
-/
def check_8b94bdea824c_37 : Rule :=
  ⟨"具体管理规定由市生态环境部门", "有关部门", "另行制定", false⟩
theorem rule_8b94bdea824c_37 (e : Evidence) :
    review check_8b94bdea824c_37 e = .matched ↔ confirmed check_8b94bdea824c_37 e :=
  matched_iff check_8b94bdea824c_37 e
example : tests check_8b94bdea824c_37 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十六条（节选）　中心城控制性详细规划和新城、新市镇控制性详细规划由区人民政府会同市规划行政管理部门组织编制，
会同机构与办理环节
-/
def check_f9563f9fdfd6_16 : Rule :=
  ⟨"中心城控制性详细规划和新城、新市镇控制性详细规划由区人民政府", "市规划行政管理部门", "组织编制", false⟩
theorem rule_f9563f9fdfd6_16 (e : Evidence) :
    review check_f9563f9fdfd6_16 e = .matched ↔ confirmed check_f9563f9fdfd6_16 e :=
  matched_iff check_f9563f9fdfd6_16 e
example : tests check_f9563f9fdfd6_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第十五条（节选）　具体办法由市人事部门会同市教育行政部门制定。
会同机构与办理环节
-/
def check_338df1f281c2_15 : Rule :=
  ⟨"具体办法由市人事部门", "市教育行政部门", "制定", false⟩
theorem rule_338df1f281c2_15 (e : Evidence) :
    review check_338df1f281c2_15 e = .matched ↔ confirmed check_338df1f281c2_15 e :=
  matched_iff check_338df1f281c2_15 e
example : tests check_338df1f281c2_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第十七条（节选）　市交通部门会同市发展改革、规划资源、水务（海洋）等部门统筹推进港口和机场设施建设，
会同机构与办理环节
-/
def check_508530a13f21_17 : Rule :=
  ⟨"市交通部门", "市发展改革、规划资源、水务（海洋）等部门", "统筹推进港口和机场设施建设", false⟩
theorem rule_508530a13f21_17 (e : Evidence) :
    review check_508530a13f21_17 e = .matched ↔ confirmed check_508530a13f21_17 e :=
  matched_iff check_508530a13f21_17 e
example : tests check_508530a13f21_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十一条（节选）　市商务部门会同相关部门推动国家外贸转型升级示范基地建设，
会同机构与办理环节
-/
def check_3fad0a1087d9_11 : Rule :=
  ⟨"市商务部门", "相关部门", "推动国家外贸转型升级示范基地建设", false⟩
theorem rule_3fad0a1087d9_11 (e : Evidence) :
    review check_3fad0a1087d9_11 e = .matched ↔ confirmed check_3fad0a1087d9_11 e :=
  matched_iff check_3fad0a1087d9_11 e
example : tests check_3fad0a1087d9_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十七条（节选）　市商务部门会同相关部门完善贸易型总部政策，
会同机构与办理环节
-/
def check_3fad0a1087d9_37 : Rule :=
  ⟨"市商务部门", "相关部门", "完善贸易型总部政策", false⟩
theorem rule_3fad0a1087d9_37 (e : Evidence) :
    review check_3fad0a1087d9_37 e = .matched ↔ confirmed check_3fad0a1087d9_37 e :=
  matched_iff check_3fad0a1087d9_37 e
example : tests check_3fad0a1087d9_37 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第九条（节选）　旅游行政管理部门会同相关行政管理部门建立待开发的旅游建设项目库，
会同机构与办理环节
-/
def check_e522a675232f_9 : Rule :=
  ⟨"旅游行政管理部门", "相关行政管理部门", "建立待开发的旅游建设项目库", false⟩
theorem rule_e522a675232f_9 (e : Evidence) :
    review check_e522a675232f_9 e = .matched ↔ confirmed check_e522a675232f_9 e :=
  matched_iff check_e522a675232f_9 e
example : tests check_e522a675232f_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十五条（节选）　市旅游行政管理部门会同相关部门对本市范围内的旅游资源进行普查、评估，
会同机构与办理环节
-/
def check_e522a675232f_35 : Rule :=
  ⟨"市旅游行政管理部门", "相关部门", "对本市范围内的旅游资源进行普查、评估", false⟩
theorem rule_e522a675232f_35 (e : Evidence) :
    review check_e522a675232f_35 e = .matched ↔ confirmed check_e522a675232f_35 e :=
  matched_iff check_e522a675232f_35 e
example : tests check_e522a675232f_35 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第八条（节选）　市测绘管理部门会同市有关部门编制本市基础测绘和其他重大测绘项目规划，
会同机构与办理环节
-/
def check_8babb139263a_8 : Rule :=
  ⟨"市测绘管理部门", "市有关部门", "编制本市基础测绘和其他重大测绘项目规划", false⟩
theorem rule_8babb139263a_8 (e : Evidence) :
    review check_8babb139263a_8 e = .matched ↔ confirmed check_8babb139263a_8 e :=
  matched_iff check_8babb139263a_8 e
example : tests check_8babb139263a_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第九条（节选）　市测绘管理部门会同有关行政主管部门编制本市地籍测绘规划，
会同机构与办理环节
-/
def check_8babb139263a_9 : Rule :=
  ⟨"市测绘管理部门", "有关行政主管部门", "编制本市地籍测绘规划", false⟩
theorem rule_8babb139263a_9 (e : Evidence) :
    review check_8babb139263a_9 e = .matched ↔ confirmed check_8babb139263a_9 e :=
  matched_iff check_8babb139263a_9 e
example : tests check_8babb139263a_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第九条（节选）　本市航道规划由市交通行政管理部门会同相关部门编制，
会同机构与办理环节
-/
def check_3b2b686147cd_9 : Rule :=
  ⟨"本市航道规划由市交通行政管理部门", "相关部门", "编制", false⟩
theorem rule_3b2b686147cd_9 (e : Evidence) :
    review check_3b2b686147cd_9 e = .matched ↔ confirmed check_3b2b686147cd_9 e :=
  matched_iff check_3b2b686147cd_9 e
example : tests check_3b2b686147cd_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十五条（节选）　市经济信息化、通信管理、广播电视等部门会同市规划资源等部门组织编制信息基础设施专项规划，
会同机构与办理环节
-/
def check_61edc11408c6_55 : Rule :=
  ⟨"市经济信息化、通信管理、广播电视等部门", "市规划资源等部门", "组织编制信息基础设施专项规划", false⟩
theorem rule_61edc11408c6_55 (e : Evidence) :
    review check_61edc11408c6_55 e = .matched ↔ confirmed check_61edc11408c6_55 e :=
  matched_iff check_61edc11408c6_55 e
example : tests check_61edc11408c6_55 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
