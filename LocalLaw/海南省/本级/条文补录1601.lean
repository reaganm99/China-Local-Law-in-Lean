import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第三十八条（节选）　各级人民政府应当建立城乡居民最低生活保障标准动态增长机制，
建立或设立事项
-/
def check_9227e2f3ffe9_38 : Rule := ⟨.establish, "各级人民政府", "城乡居民最低生活保障标准动态增长机制"⟩
theorem rule_9227e2f3ffe9_38 (e : Evidence) :
    review check_9227e2f3ffe9_38 e = .missing ↔ gap check_9227e2f3ffe9_38 e :=
  gap_iff check_9227e2f3ffe9_38 e
example : tests check_9227e2f3ffe9_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第四十九条（节选）　省人民政府应当建立国际旅游岛建设工作考核评估制度，
建立或设立事项
-/
def check_9227e2f3ffe9_49 : Rule := ⟨.establish, "省人民政府", "国际旅游岛建设工作考核评估制度"⟩
theorem rule_9227e2f3ffe9_49 (e : Evidence) :
    review check_9227e2f3ffe9_49 e = .missing ↔ gap check_9227e2f3ffe9_49 e :=
  gap_iff check_9227e2f3ffe9_49 e
example : tests check_9227e2f3ffe9_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第三条（节选）　省人民政府与流域内市、县、自治县人民政府应当将流域的生态环境保护和资源合理开发利用纳入国民经济与社会发展规划，
纳入或列入事项
-/
def check_d858a1088755_3 : Rule := ⟨.includeIn "国民经济与社会发展规划", "省人民政府与流域内市、县、自治县人民政府", "流域的生态环境保护和资源合理开发利用"⟩
theorem rule_d858a1088755_3 (e : Evidence) :
    review check_d858a1088755_3 e = .missing ↔ gap check_d858a1088755_3 e :=
  gap_iff check_d858a1088755_3 e
example : tests check_d858a1088755_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十八条（节选）　县级以上人民政府劳动行政部门应当将企业民主管理情况纳入劳动保障监察的内容，
纳入或列入事项
-/
def check_3d9a3046d31d_38 : Rule := ⟨.includeIn "劳动保障监察的内容", "县级以上人民政府劳动行政部门", "企业民主管理情况"⟩
theorem rule_3d9a3046d31d_38 (e : Evidence) :
    review check_3d9a3046d31d_38 e = .missing ↔ gap check_3d9a3046d31d_38 e :=
  gap_iff check_3d9a3046d31d_38 e
example : tests check_3d9a3046d31d_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第十六条（节选）　市、县、自治县人民政府应当建立健全特殊困难老年人关爱巡访制度，
建立与健全事项
-/
def check_0fd56186d8c8_16 : Rule := ⟨.both, "市、县、自治县人民政府", "特殊困难老年人关爱巡访制度"⟩
theorem rule_0fd56186d8c8_16 (e : Evidence) :
    review check_0fd56186d8c8_16 e = .missing ↔ gap check_0fd56186d8c8_16 e :=
  gap_iff check_0fd56186d8c8_16 e
example : tests check_0fd56186d8c8_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第四条（节选）　省和市、县、自治县人民政府应当将养老服务业的发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0d894aa28dd8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省和市、县、自治县人民政府", "养老服务业的发展"⟩
theorem rule_0d894aa28dd8_4 (e : Evidence) :
    review check_0d894aa28dd8_4 e = .missing ↔ gap check_0d894aa28dd8_4 e :=
  gap_iff check_0d894aa28dd8_4 e
example : tests check_0d894aa28dd8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第六条（节选）　市、县、自治县人民政府应当将农村敬老院的管理、运转经费纳入财政预算。
纳入或列入事项
-/
def check_0d894aa28dd8_6 : Rule := ⟨.includeIn "财政预算", "市、县、自治县人民政府", "农村敬老院的管理、运转经费"⟩
theorem rule_0d894aa28dd8_6 (e : Evidence) :
    review check_0d894aa28dd8_6 e = .missing ↔ gap check_0d894aa28dd8_6 e :=
  gap_iff check_0d894aa28dd8_6 e
example : tests check_0d894aa28dd8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二十八条（节选）　省人民政府和南繁所在地市、县、自治县人民政府应当将南繁建设和管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d9e6a14006ed_28 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府和南繁所在地市、县、自治县人民政府", "南繁建设和管理"⟩
theorem rule_d9e6a14006ed_28 (e : Evidence) :
    review check_d9e6a14006ed_28 e = .missing ↔ gap check_d9e6a14006ed_28 e :=
  gap_iff check_d9e6a14006ed_28 e
example : tests check_d9e6a14006ed_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第三条（节选）　省人民政府与流域内市、县、自治县人民政府应当将流域内的生态环境保护和资源合理开发利用纳入国民经济与社会发展规划，
纳入或列入事项
-/
def check_85a1932dad39_3 : Rule := ⟨.includeIn "国民经济与社会发展规划", "省人民政府与流域内市、县、自治县人民政府", "流域内的生态环境保护和资源合理开发利用"⟩
theorem rule_85a1932dad39_3 (e : Evidence) :
    review check_85a1932dad39_3 e = .missing ↔ gap check_85a1932dad39_3 e :=
  gap_iff check_85a1932dad39_3 e
example : tests check_85a1932dad39_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第七条（节选）　县级以上人大常委会应当建立健全人大预算审查监督与纪检监察监督、审计监督、财会监督等各类监督的贯通协调机制，
建立与健全事项
-/
def check_3becb9c2f46d_7 : Rule := ⟨.both, "县级以上人大常委会", "人大预算审查监督与纪检监察监督、审计监督、财会监督等各类监督的贯通协调机制"⟩
theorem rule_3becb9c2f46d_7 (e : Evidence) :
    review check_3becb9c2f46d_7 e = .missing ↔ gap check_3becb9c2f46d_7 e :=
  gap_iff check_3becb9c2f46d_7 e
example : tests check_3becb9c2f46d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第四十三条（节选）　县级以上人大常委会应当建立健全备案审查衔接联动机制，
建立与健全事项
-/
def check_df5c3177541b_43 : Rule := ⟨.both, "县级以上人大常委会", "备案审查衔接联动机制"⟩
theorem rule_df5c3177541b_43 (e : Evidence) :
    review check_df5c3177541b_43 e = .missing ↔ gap check_df5c3177541b_43 e :=
  gap_iff check_df5c3177541b_43 e
example : tests check_df5c3177541b_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五十五条（节选）　县级以上人民政府城乡容貌和环境卫生行政主管部门应当建立和完善日常巡查制度，
建立与健全事项
-/
def check_062b51c15ee9_55 : Rule := ⟨.both, "县级以上人民政府城乡容貌和环境卫生行政主管部门", "日常巡查制度"⟩
theorem rule_062b51c15ee9_55 (e : Evidence) :
    review check_062b51c15ee9_55 e = .missing ↔ gap check_062b51c15ee9_55 e :=
  gap_iff check_062b51c15ee9_55 e
example : tests check_062b51c15ee9_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第三十三条（节选）　城镇排水与污水处理主管部门对城市排水设施应当建立经常的管理、养护、维修和疏浚制度，
建立或设立事项
-/
def check_814bb514de71_33 : Rule := ⟨.establish, "城镇排水与污水处理主管部门对城市排水设施", "经常的管理、养护、维修和疏浚制度"⟩
theorem rule_814bb514de71_33 (e : Evidence) :
    review check_814bb514de71_33 e = .missing ↔ gap check_814bb514de71_33 e :=
  gap_iff check_814bb514de71_33 e
example : tests check_814bb514de71_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第三条（节选）　县级以上人民政府应当将义务教育纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ad1ec645f7f7_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "义务教育"⟩
theorem rule_ad1ec645f7f7_3 (e : Evidence) :
    review check_ad1ec645f7f7_3 e = .missing ↔ gap check_ad1ec645f7f7_3 e :=
  gap_iff check_ad1ec645f7f7_3 e
example : tests check_ad1ec645f7f7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第十一条（节选）　县级以上人民政府公安、民政、司法行政、教育等有关部门和人民法院、人民检察院以及妇女联合会，应当将预防和制止家庭暴力纳入业务培训和统计工作，
纳入或列入事项
-/
def check_e7f397a13336_11 : Rule := ⟨.includeIn "业务培训和统计工作", "县级以上人民政府公安、民政、司法行政、教育等有关部门和人民法院、人民检察院以及妇女联合会，", "预防和制止家庭暴力"⟩
theorem rule_e7f397a13336_11 (e : Evidence) :
    review check_e7f397a13336_11 e = .missing ↔ gap check_e7f397a13336_11 e :=
  gap_iff check_e7f397a13336_11 e
example : tests check_e7f397a13336_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十四条（节选）　教师培训机构应当将家庭教育指导内容纳入师资培训计划。
纳入或列入事项
-/
def check_99cf8c9b3150_24 : Rule := ⟨.includeIn "师资培训计划", "教师培训机构", "家庭教育指导内容"⟩
theorem rule_99cf8c9b3150_24 (e : Evidence) :
    review check_99cf8c9b3150_24 e = .missing ↔ gap check_99cf8c9b3150_24 e :=
  gap_iff check_99cf8c9b3150_24 e
example : tests check_99cf8c9b3150_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第十七条（节选）　乡镇、城市街道工会以及产业工会，应当建立劳动争议调解组织，
建立或设立事项
-/
def check_b30070b3e33a_17 : Rule := ⟨.establish, "乡镇、城市街道工会以及产业工会，", "劳动争议调解组织"⟩
theorem rule_b30070b3e33a_17 (e : Evidence) :
    review check_b30070b3e33a_17 e = .missing ↔ gap check_b30070b3e33a_17 e :=
  gap_iff check_b30070b3e33a_17 e
example : tests check_b30070b3e33a_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十二条（节选）　县级以上地方总工会应当建立和完善职工会员关系随劳动关系转移制度。
建立与健全事项
-/
def check_b30070b3e33a_22 : Rule := ⟨.both, "县级以上地方总工会", "职工会员关系随劳动关系转移制度"⟩
theorem rule_b30070b3e33a_22 (e : Evidence) :
    review check_b30070b3e33a_22 e = .missing ↔ gap check_b30070b3e33a_22 e :=
  gap_iff check_b30070b3e33a_22 e
example : tests check_b30070b3e33a_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第三十条（节选）　村民委员会、村务监督委员会、村民小组应当建立村务档案。
建立或设立事项
-/
def check_c0a2890281fb_30 : Rule := ⟨.establish, "村民委员会、村务监督委员会、村民小组", "村务档案"⟩
theorem rule_c0a2890281fb_30 (e : Evidence) :
    review check_c0a2890281fb_30 e = .missing ↔ gap check_c0a2890281fb_30 e :=
  gap_iff check_c0a2890281fb_30 e
example : tests check_c0a2890281fb_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十三条（节选）　车站、码头、机场、医院等场所和公用事业单位，应当设立残疾人优待服务窗口，
建立或设立事项
-/
def check_557cbf929148_23 : Rule := ⟨.establish, "车站、码头、机场、医院等场所和公用事业单位，", "残疾人优待服务窗口"⟩
theorem rule_557cbf929148_23 (e : Evidence) :
    review check_557cbf929148_23 e = .missing ↔ gap check_557cbf929148_23 e :=
  gap_iff check_557cbf929148_23 e
example : tests check_557cbf929148_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二条（节选）　各级人民政府应当将母婴保健事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_f3c812443516_2 : Rule := ⟨.includeIn "国民经济和社会发展计划", "各级人民政府", "母婴保健事业"⟩
theorem rule_f3c812443516_2 (e : Evidence) :
    review check_f3c812443516_2 e = .missing ↔ gap check_f3c812443516_2 e :=
  gap_iff check_f3c812443516_2 e
example : tests check_f3c812443516_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第十五条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_1a0fea2e80a9_15 : Rule := ⟨.compile, "在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，生产建设单位", "水土保持方案"⟩
theorem rule_1a0fea2e80a9_15 (e : Evidence) :
    review check_1a0fea2e80a9_15 e = .missing ↔ gap check_1a0fea2e80a9_15 e :=
  gap_iff check_1a0fea2e80a9_15 e
example : tests check_1a0fea2e80a9_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十四条（节选）　各级政府应当将志愿服务事业经费列入政府年度财政预算，
纳入或列入事项
-/
def check_6f1dcee04ca7_24 : Rule := ⟨.includeIn "政府年度财政预算", "各级政府", "志愿服务事业经费"⟩
theorem rule_6f1dcee04ca7_24 (e : Evidence) :
    review check_6f1dcee04ca7_24 e = .missing ↔ gap check_6f1dcee04ca7_24 e :=
  gap_iff check_6f1dcee04ca7_24 e
example : tests check_6f1dcee04ca7_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第二十五条（节选）　国家机关、企业事业单位、人民团体、社会组织应当将文明行为规范纳入本单位职业规范要求、岗位培训和绩效考核内容，
纳入或列入事项
-/
def check_d75aef215379_25 : Rule := ⟨.includeIn "本单位职业规范要求、岗位培训和绩效考核内容", "国家机关、企业事业单位、人民团体、社会组织", "文明行为规范"⟩
theorem rule_d75aef215379_25 (e : Evidence) :
    review check_d75aef215379_25 e = .missing ↔ gap check_d75aef215379_25 e :=
  gap_iff check_d75aef215379_25 e
example : tests check_d75aef215379_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第十二条（节选）　县级以上人民政府应当将游客运输纳入公共交通系统统一规划、建设和管理，
纳入或列入事项
-/
def check_1b2cdf90fd3b_12 : Rule := ⟨.includeIn "公共交通系统统一规划、建设和管理", "县级以上人民政府", "游客运输"⟩
theorem rule_1b2cdf90fd3b_12 (e : Evidence) :
    review check_1b2cdf90fd3b_12 e = .missing ↔ gap check_1b2cdf90fd3b_12 e :=
  gap_iff check_1b2cdf90fd3b_12 e
example : tests check_1b2cdf90fd3b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第十四条（节选）　学校、幼儿园应当设立家长委员会，
建立或设立事项
-/
def check_211c1696d7b9_14 : Rule := ⟨.establish, "学校、幼儿园", "家长委员会"⟩
theorem rule_211c1696d7b9_14 (e : Evidence) :
    review check_211c1696d7b9_14 e = .missing ↔ gap check_211c1696d7b9_14 e :=
  gap_iff check_211c1696d7b9_14 e
example : tests check_211c1696d7b9_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第十九条（节选）　使用校车的学校、幼儿园应当建立健全校车安全管理制度，
建立与健全事项
-/
def check_211c1696d7b9_19 : Rule := ⟨.both, "使用校车的学校、幼儿园", "校车安全管理制度"⟩
theorem rule_211c1696d7b9_19 (e : Evidence) :
    review check_211c1696d7b9_19 e = .missing ↔ gap check_211c1696d7b9_19 e :=
  gap_iff check_211c1696d7b9_19 e
example : tests check_211c1696d7b9_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第四条（节选）　省人民政府和有关市、县、自治县人民政府应当将松涛水库生态环境保护工作纳入国民经济与社会发展规划。
纳入或列入事项
-/
def check_112288aac7f6_4 : Rule := ⟨.includeIn "国民经济与社会发展规划", "省人民政府和有关市、县、自治县人民政府", "松涛水库生态环境保护工作"⟩
theorem rule_112288aac7f6_4 (e : Evidence) :
    review check_112288aac7f6_4 e = .missing ↔ gap check_112288aac7f6_4 e :=
  gap_iff check_112288aac7f6_4 e
example : tests check_112288aac7f6_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第七条（节选）　市、县（区）、自治县人民政府负有查处职责的机关、乡镇人民政府应当建立查处违法建筑地段责任制和日常巡查制度，
建立或设立事项
-/
def check_6d3e15d1f6f2_7 : Rule := ⟨.establish, "市、县（区）、自治县人民政府负有查处职责的机关、乡镇人民政府", "查处违法建筑地段责任制和日常巡查制度"⟩
theorem rule_6d3e15d1f6f2_7 (e : Evidence) :
    review check_6d3e15d1f6f2_7 e = .missing ↔ gap check_6d3e15d1f6f2_7 e :=
  gap_iff check_6d3e15d1f6f2_7 e
example : tests check_6d3e15d1f6f2_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第十六条（节选）　市、县（区）、自治县人民政府应当建立和完善本行政区域内查处城镇违法建筑的信息共享机制，
建立与健全事项
-/
def check_6d3e15d1f6f2_16 : Rule := ⟨.both, "市、县（区）、自治县人民政府", "本行政区域内查处城镇违法建筑的信息共享机制"⟩
theorem rule_6d3e15d1f6f2_16 (e : Evidence) :
    review check_6d3e15d1f6f2_16 e = .missing ↔ gap check_6d3e15d1f6f2_16 e :=
  gap_iff check_6d3e15d1f6f2_16 e
example : tests check_6d3e15d1f6f2_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第八条（节选）　气象灾害防御工作涉及两个以上行政区域的，有关地方人民政府、有关部门应当建立联合防御制度，
建立或设立事项
-/
def check_8dff7c4621df_8 : Rule := ⟨.establish, "气象灾害防御工作涉及两个以上行政区域的，有关地方人民政府、有关部门", "联合防御制度"⟩
theorem rule_8dff7c4621df_8 (e : Evidence) :
    review check_8dff7c4621df_8 e = .missing ↔ gap check_8dff7c4621df_8 e :=
  gap_iff check_8dff7c4621df_8 e
example : tests check_8dff7c4621df_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第九条（节选）　省和市、县、自治县人民政府应当建立健全水环境生态保护补偿机制，
建立与健全事项
-/
def check_92329498e39f_9 : Rule := ⟨.both, "省和市、县、自治县人民政府", "水环境生态保护补偿机制"⟩
theorem rule_92329498e39f_9 (e : Evidence) :
    review check_92329498e39f_9 e = .missing ↔ gap check_92329498e39f_9 e :=
  gap_iff check_92329498e39f_9 e
example : tests check_92329498e39f_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第十九条（节选）　市、县、自治县人民政府应当制定淘汰落后工艺和设备的实施方案，
制定文件
-/
def check_92329498e39f_19 : Rule := ⟨.formulate, "市、县、自治县人民政府", "淘汰落后工艺和设备的实施方案"⟩
theorem rule_92329498e39f_19 (e : Evidence) :
    review check_92329498e39f_19 e = .missing ↔ gap check_92329498e39f_19 e :=
  gap_iff check_92329498e39f_19 e
example : tests check_92329498e39f_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十四条（节选）　船舶进行散装液体污染危害性货物的过驳作业，应当编制作业方案，
编制文件
-/
def check_92329498e39f_34 : Rule := ⟨.compile, "船舶进行散装液体污染危害性货物的过驳作业，", "作业方案"⟩
theorem rule_92329498e39f_34 (e : Evidence) :
    review check_92329498e39f_34 e = .missing ↔ gap check_92329498e39f_34 e :=
  gap_iff check_92329498e39f_34 e
example : tests check_92329498e39f_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十三条（节选）　省和市县（区）应当建立健全保障河长、湖长履职的相关工作机制。
建立与健全事项
-/
def check_74a952cfd2f9_13 : Rule := ⟨.both, "省和市县（区）", "保障河长、湖长履职的相关工作机制"⟩
theorem rule_74a952cfd2f9_13 (e : Evidence) :
    review check_74a952cfd2f9_13 e = .missing ↔ gap check_74a952cfd2f9_13 e :=
  gap_iff check_74a952cfd2f9_13 e
example : tests check_74a952cfd2f9_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第四条（节选）　省和沿海市、县（区）、自治县人民政府应当将公安边防机关公安业务经费列入财政预算，
纳入或列入事项
-/
def check_6ac0902661c9_4 : Rule := ⟨.includeIn "财政预算", "省和沿海市、县（区）、自治县人民政府", "公安边防机关公安业务经费"⟩
theorem rule_6ac0902661c9_4 (e : Evidence) :
    review check_6ac0902661c9_4 e = .missing ↔ gap check_6ac0902661c9_4 e :=
  gap_iff check_6ac0902661c9_4 e
example : tests check_6ac0902661c9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第九条（节选）　国家机关应当建立单位负责人集体学法制度，
建立或设立事项
-/
def check_5f1c1849c1ef_9 : Rule := ⟨.establish, "国家机关", "单位负责人集体学法制度"⟩
theorem rule_5f1c1849c1ef_9 (e : Evidence) :
    review check_5f1c1849c1ef_9 e = .missing ↔ gap check_5f1c1849c1ef_9 e :=
  gap_iff check_5f1c1849c1ef_9 e
example : tests check_5f1c1849c1ef_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第三十条（节选）　测绘单位应当建立运行有效的质量管理体系，
建立或设立事项
-/
def check_259d9aa9d1dc_30 : Rule := ⟨.establish, "测绘单位", "运行有效的质量管理体系"⟩
theorem rule_259d9aa9d1dc_30 (e : Evidence) :
    review check_259d9aa9d1dc_30 e = .missing ↔ gap check_259d9aa9d1dc_30 e :=
  gap_iff check_259d9aa9d1dc_30 e
example : tests check_259d9aa9d1dc_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十条（节选）　省人民政府和沿海市、县、自治县人民政府应当将依法征收的海洋工程排污费、陆域向海洋排放污染物的排污费纳入财政预算，
纳入或列入事项
-/
def check_cf28889c0d39_10 : Rule := ⟨.includeIn "财政预算", "省人民政府和沿海市、县、自治县人民政府", "依法征收的海洋工程排污费、陆域向海洋排放污染物的排污费"⟩
theorem rule_cf28889c0d39_10 (e : Evidence) :
    review check_cf28889c0d39_10 e = .missing ↔ gap check_cf28889c0d39_10 e :=
  gap_iff check_cf28889c0d39_10 e
example : tests check_cf28889c0d39_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十四条（节选）　沿海石油、化工、造纸及其他可能发生海洋污染事故的单位，应当制定重大污染事故应急预案，
制定文件
-/
def check_cf28889c0d39_14 : Rule := ⟨.formulate, "沿海石油、化工、造纸及其他可能发生海洋污染事故的单位，", "重大污染事故应急预案"⟩
theorem rule_cf28889c0d39_14 (e : Evidence) :
    review check_cf28889c0d39_14 e = .missing ↔ gap check_cf28889c0d39_14 e :=
  gap_iff check_cf28889c0d39_14 e
example : tests check_cf28889c0d39_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十九条（节选）　省人民政府和沿海市、县、自治县人民政府应当建立和完善近岸、港湾、码头等区域固体废弃物、废水集中收集、处理的有偿服务制度。
建立与健全事项
-/
def check_cf28889c0d39_29 : Rule := ⟨.both, "省人民政府和沿海市、县、自治县人民政府", "近岸、港湾、码头等区域固体废弃物、废水集中收集、处理的有偿服务制度"⟩
theorem rule_cf28889c0d39_29 (e : Evidence) :
    review check_cf28889c0d39_29 e = .missing ↔ gap check_cf28889c0d39_29 e :=
  gap_iff check_cf28889c0d39_29 e
example : tests check_cf28889c0d39_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第十条（节选）　开展日常检查应当制定检查计划。
制定文件
-/
def check_ea681ae97780_10 : Rule := ⟨.formulate, "开展日常检查", "检查计划"⟩
theorem rule_ea681ae97780_10 (e : Evidence) :
    review check_ea681ae97780_10 e = .missing ↔ gap check_ea681ae97780_10 e :=
  gap_iff check_ea681ae97780_10 e
example : tests check_ea681ae97780_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第九条（节选）　各单位应当建立、健全卫生制度，
建立与健全事项
-/
def check_1e8dbf9f5a46_9 : Rule := ⟨.both, "各单位", "卫生制度"⟩
theorem rule_1e8dbf9f5a46_9 (e : Evidence) :
    review check_1e8dbf9f5a46_9 e = .missing ↔ gap check_1e8dbf9f5a46_9 e :=
  gap_iff check_1e8dbf9f5a46_9 e
example : tests check_1e8dbf9f5a46_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十四条（节选）　机关、企事业单位、其他组织和村（居）民委员会等应当建立日常的病媒生物预防控制制度，
建立或设立事项
-/
def check_1e8dbf9f5a46_24 : Rule := ⟨.establish, "机关、企事业单位、其他组织和村（居）民委员会等", "日常的病媒生物预防控制制度"⟩
theorem rule_1e8dbf9f5a46_24 (e : Evidence) :
    review check_1e8dbf9f5a46_24 e = .missing ↔ gap check_1e8dbf9f5a46_24 e :=
  gap_iff check_1e8dbf9f5a46_24 e
example : tests check_1e8dbf9f5a46_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十八条（节选）　各级爱卫会应当建立和完善健康教育网络，
建立与健全事项
-/
def check_1e8dbf9f5a46_28 : Rule := ⟨.both, "各级爱卫会", "健康教育网络"⟩
theorem rule_1e8dbf9f5a46_28 (e : Evidence) :
    review check_1e8dbf9f5a46_28 e = .missing ↔ gap check_1e8dbf9f5a46_28 e :=
  gap_iff check_1e8dbf9f5a46_28 e
example : tests check_1e8dbf9f5a46_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第四条（节选）　省和市、县、自治县人民政府应当将生态保护红线纳入本行政区域的国土空间规划，
纳入或列入事项
-/
def check_5b94af03ea2b_4 : Rule := ⟨.includeIn "本行政区域的国土空间规划", "省和市、县、自治县人民政府", "生态保护红线"⟩
theorem rule_5b94af03ea2b_4 (e : Evidence) :
    review check_5b94af03ea2b_4 e = .missing ↔ gap check_5b94af03ea2b_4 e :=
  gap_iff check_5b94af03ea2b_4 e
example : tests check_5b94af03ea2b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第二十三条（节选）　科协应当建立经费收支、财产和捐赠款物管理制度，
建立或设立事项
-/
def check_6ad3129aa173_23 : Rule := ⟨.establish, "科协", "经费收支、财产和捐赠款物管理制度"⟩
theorem rule_6ad3129aa173_23 (e : Evidence) :
    review check_6ad3129aa173_23 e = .missing ↔ gap check_6ad3129aa173_23 e :=
  gap_iff check_6ad3129aa173_23 e
example : tests check_6ad3129aa173_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二十四条（节选）　红十字会应当建立健全财务管理制度，
建立与健全事项
-/
def check_71b23470f524_24 : Rule := ⟨.both, "红十字会", "财务管理制度"⟩
theorem rule_71b23470f524_24 (e : Evidence) :
    review check_71b23470f524_24 e = .missing ↔ gap check_71b23470f524_24 e :=
  gap_iff check_71b23470f524_24 e
example : tests check_71b23470f524_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第四条（节选）　省和红树林资源所在地市、县、自治县人民政府应当将红树林资源保护工作纳入当地国民经济和社会发展规划，
纳入或列入事项
-/
def check_81c924884f23_4 : Rule := ⟨.includeIn "当地国民经济和社会发展规划", "省和红树林资源所在地市、县、自治县人民政府", "红树林资源保护工作"⟩
theorem rule_81c924884f23_4 (e : Evidence) :
    review check_81c924884f23_4 e = .missing ↔ gap check_81c924884f23_4 e :=
  gap_iff check_81c924884f23_4 e
example : tests check_81c924884f23_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二十条（节选）　自然保护区应当设立管理机构，
建立或设立事项
-/
def check_91fccf5c65b4_20 : Rule := ⟨.establish, "自然保护区", "管理机构"⟩
theorem rule_91fccf5c65b4_20 (e : Evidence) :
    review check_91fccf5c65b4_20 e = .missing ↔ gap check_91fccf5c65b4_20 e :=
  gap_iff check_91fccf5c65b4_20 e
example : tests check_91fccf5c65b4_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二十八条（节选）　自然保护区管理机构应当建立巡护责任制和巡护报告制度，
建立或设立事项
-/
def check_91fccf5c65b4_28 : Rule := ⟨.establish, "自然保护区管理机构", "巡护责任制和巡护报告制度"⟩
theorem rule_91fccf5c65b4_28 (e : Evidence) :
    review check_91fccf5c65b4_28 e = .missing ↔ gap check_91fccf5c65b4_28 e :=
  gap_iff check_91fccf5c65b4_28 e
example : tests check_91fccf5c65b4_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十六条（节选）　铁路沿线县级以上人民政府相关主管部门、铁路运输企业应当建立自然灾害预警信息互联互通机制，
建立或设立事项
-/
def check_bdadb3aadfc6_16 : Rule := ⟨.establish, "铁路沿线县级以上人民政府相关主管部门、铁路运输企业", "自然灾害预警信息互联互通机制"⟩
theorem rule_bdadb3aadfc6_16 (e : Evidence) :
    review check_bdadb3aadfc6_16 e = .missing ↔ gap check_bdadb3aadfc6_16 e :=
  gap_iff check_bdadb3aadfc6_16 e
example : tests check_bdadb3aadfc6_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第五条（节选）　本省建立海陆空一体化院前医疗急救服务体系，县级以上人民政府应当完善医疗急救资源配置、院前医疗急救标准和流程，
健全或完善事项
-/
def check_8e86b1c274aa_5 : Rule := ⟨.improve, "本省建立海陆空一体化院前医疗急救服务体系，县级以上人民政府", "医疗急救资源配置、院前医疗急救标准和流程"⟩
theorem rule_8e86b1c274aa_5 (e : Evidence) :
    review check_8e86b1c274aa_5 e = .missing ↔ gap check_8e86b1c274aa_5 e :=
  gap_iff check_8e86b1c274aa_5 e
example : tests check_8e86b1c274aa_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第三条（节选）　县级以上人民政府应当将非物质文化遗产保护工作纳入本级国民经济和社会发展规划；
纳入或列入事项
-/
def check_bd265aa28a01_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "县级以上人民政府", "非物质文化遗产保护工作"⟩
theorem rule_bd265aa28a01_3 (e : Evidence) :
    review check_bd265aa28a01_3 e = .missing ↔ gap check_bd265aa28a01_3 e :=
  gap_iff check_bd265aa28a01_3 e
example : tests check_bd265aa28a01_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第五条（节选）　市、县、自治县人民政府应当建立溺水预警响应机制，
建立或设立事项
-/
def check_9eab14b58129_5 : Rule := ⟨.establish, "市、县、自治县人民政府", "溺水预警响应机制"⟩
theorem rule_9eab14b58129_5 (e : Evidence) :
    review check_9eab14b58129_5 e = .missing ↔ gap check_9eab14b58129_5 e :=
  gap_iff check_9eab14b58129_5 e
example : tests check_9eab14b58129_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第九条（节选）　省和市、县、自治县人民政府应当建立健全饮用水水源生态保护补偿机制，
建立与健全事项
-/
def check_b5843ebd5bd0_9 : Rule := ⟨.both, "省和市、县、自治县人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_b5843ebd5bd0_9 (e : Evidence) :
    review check_b5843ebd5bd0_9 e = .missing ↔ gap check_b5843ebd5bd0_9 e :=
  gap_iff check_b5843ebd5bd0_9 e
example : tests check_b5843ebd5bd0_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
