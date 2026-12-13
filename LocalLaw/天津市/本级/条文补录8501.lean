import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第三条（节选）　在本市企业、事业单位专业技术岗位和管理岗位工作的人员的继续教育，适用本条例。
直接适用与事项核对
-/
def check_3045d1dfb912_3 : Rule :=
  ⟨none, "在本市企业、事业单位专业技术岗位和管理岗位工作的人员的继续教育", .direct, "本条例", false⟩
theorem rule_3045d1dfb912_3 (e : Evidence) :
    review check_3045d1dfb912_3 e = expected check_3045d1dfb912_3 ↔ applies check_3045d1dfb912_3 e :=
  conclusion_iff check_3045d1dfb912_3 e
example : tests check_3045d1dfb912_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二条（节选）　本条例适用于在本市行政区域内开展人才培养、开发、引进、流动、使用、评价、激励、服务、保障等工作。
直接适用与事项核对
-/
def check_78f151ec4977_2 : Rule :=
  ⟨some "在本市行政区域内", "开展人才培养、开发、引进、流动、使用、评价、激励、服务、保障等工作", .direct, "本条例", false⟩
theorem rule_78f151ec4977_2 (e : Evidence) :
    review check_78f151ec4977_2 e = expected check_78f151ec4977_2 ↔ applies check_78f151ec4977_2 e :=
  conclusion_iff check_78f151ec4977_2 e
example : tests check_78f151ec4977_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三十七条（节选）　区人大常委会开展执法检查工作，可以参照本办法执行。
可选参照与事项核对
-/
def check_9b878f7b56ad_37 : Rule :=
  ⟨none, "区人大常委会开展执法检查工作", .optional, "本办法执行", false⟩
theorem rule_9b878f7b56ad_37 (e : Evidence) :
    review check_9b878f7b56ad_37 e = expected check_9b878f7b56ad_37 ↔ applies check_9b878f7b56ad_37 e :=
  conclusion_iff check_9b878f7b56ad_37 e
example : tests check_9b878f7b56ad_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第二条（节选）　本规定适用于市人大常委会讨论、决定本市经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、战略性、长远性，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项。
直接适用与事项核对
-/
def check_d4c2df3fc5cd_2 : Rule :=
  ⟨none, "市人大常委会讨论、决定本市经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、战略性、长远性，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_d4c2df3fc5cd_2 (e : Evidence) :
    review check_d4c2df3fc5cd_2 e = expected check_d4c2df3fc5cd_2 ↔ applies check_d4c2df3fc5cd_2 e :=
  conclusion_iff check_d4c2df3fc5cd_2 e
example : tests check_d4c2df3fc5cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第二十三条（节选）　事业单位职工民主管理可以参照本条例执行。
可选参照与事项核对
-/
def check_4b0d181c5d4e_23 : Rule :=
  ⟨none, "事业单位职工民主管理", .optional, "本条例执行", false⟩
theorem rule_4b0d181c5d4e_23 (e : Evidence) :
    review check_4b0d181c5d4e_23 e = expected check_4b0d181c5d4e_23 ↔ applies check_4b0d181c5d4e_23 e :=
  conclusion_iff check_4b0d181c5d4e_23 e
example : tests check_4b0d181c5d4e_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第二条（节选）　本市为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业等科技成果转化及相关活动，适用本条例。
直接适用与事项核对
-/
def check_6fa23c517bf7_2 : Rule :=
  ⟨none, "本市为提高生产力水平而对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业等科技成果转化及相关活动", .direct, "本条例", false⟩
theorem rule_6fa23c517bf7_2 (e : Evidence) :
    review check_6fa23c517bf7_2 e = expected check_6fa23c517bf7_2 ↔ applies check_6fa23c517bf7_2 e :=
  conclusion_iff check_6fa23c517bf7_2 e
example : tests check_6fa23c517bf7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二条（节选）　本条例适用于本市保障和促进公共文化服务以及提供公共文化服务的活动。
直接适用与事项核对
-/
def check_41fc1e2ce7db_2 : Rule :=
  ⟨none, "本市保障和促进公共文化服务以及提供公共文化服务的活动", .direct, "本条例", false⟩
theorem rule_41fc1e2ce7db_2 (e : Evidence) :
    review check_41fc1e2ce7db_2 e = expected check_41fc1e2ce7db_2 ↔ applies check_41fc1e2ce7db_2 e :=
  conclusion_iff check_41fc1e2ce7db_2 e
example : tests check_41fc1e2ce7db_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二条（节选）　本条例适用于村级集体经济组织的集体资产管理。
直接适用与事项核对
-/
def check_3983896a840e_2 : Rule :=
  ⟨none, "村级集体经济组织的集体资产管理", .direct, "本条例", false⟩
theorem rule_3983896a840e_2 (e : Evidence) :
    review check_3983896a840e_2 e = expected check_3983896a840e_2 ↔ applies check_3983896a840e_2 e :=
  conclusion_iff check_3983896a840e_2 e
example : tests check_3983896a840e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二十八条（节选）　乡、镇的集体资产管理参照本条例执行。
参照执行与事项核对
-/
def check_3983896a840e_28 : Rule :=
  ⟨none, "乡、镇的集体资产管理", .byReference, "本条例执行", false⟩
theorem rule_3983896a840e_28 (e : Evidence) :
    review check_3983896a840e_28 e = expected check_3983896a840e_28 ↔ applies check_3983896a840e_28 e :=
  conclusion_iff check_3983896a840e_28 e
example : tests check_3983896a840e_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第二条（节选）　本条例适用于本市农民教育培训及其相关管理活动。
直接适用与事项核对
-/
def check_4cf63227d35b_2 : Rule :=
  ⟨none, "本市农民教育培训及其相关管理活动", .direct, "本条例", false⟩
theorem rule_4cf63227d35b_2 (e : Evidence) :
    review check_4cf63227d35b_2 e = expected check_4cf63227d35b_2 ↔ applies check_4cf63227d35b_2 e :=
  conclusion_iff check_4cf63227d35b_2 e
example : tests check_4cf63227d35b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二条（节选）　已经出售交付使用的商品房再上市的交易活动，不适用本条例。
排除适用与事项核对
-/
def check_9e9379235293_2 : Rule :=
  ⟨none, "已经出售交付使用的商品房再上市的交易活动", .exclude, "本条例", false⟩
theorem rule_9e9379235293_2 (e : Evidence) :
    review check_9e9379235293_2 e = expected check_9e9379235293_2 ↔ applies check_9e9379235293_2 e :=
  conclusion_iff check_9e9379235293_2 e
example : tests check_9e9379235293_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_2f5eb3d9452c_66 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_2f5eb3d9452c_66 (e : Evidence) :
    review check_2f5eb3d9452c_66 e = expected check_2f5eb3d9452c_66 ↔ applies check_2f5eb3d9452c_66 e :=
  conclusion_iff check_2f5eb3d9452c_66 e
example : tests check_2f5eb3d9452c_66 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第三十四条（节选）　保护区内其他农业生产用地的保护和管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_b05ff8383ac8_34 : Rule :=
  ⟨none, "保护区内其他农业生产用地的保护和管理", .optional, "本条例执行", false⟩
theorem rule_b05ff8383ac8_34 (e : Evidence) :
    review check_b05ff8383ac8_34 e = expected check_b05ff8383ac8_34 ↔ applies check_b05ff8383ac8_34 e :=
  conclusion_iff check_b05ff8383ac8_34 e
example : tests check_b05ff8383ac8_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第二十九条（节选）　本市行政区域内的城镇个体经济组织及其雇工参加失业保险的，参照本条例执行。
参照执行与事项核对
-/
def check_e62550966361_29 : Rule :=
  ⟨some "本市行政区域内", "的城镇个体经济组织及其雇工参加失业保险的", .byReference, "本条例执行", false⟩
theorem rule_e62550966361_29 (e : Evidence) :
    review check_e62550966361_29 e = expected check_e62550966361_29 ↔ applies check_e62550966361_29 e :=
  conclusion_iff check_e62550966361_29 e
example : tests check_e62550966361_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第二十五条（节选）　在本市工作、居住的华侨，其合法权益的保护可参照本办法执行。
可选参照与事项核对
-/
def check_c74f1b2cd4e7_25 : Rule :=
  ⟨none, "在本市工作、居住的华侨，其合法权益的保护", .optional, "本办法执行", false⟩
theorem rule_c74f1b2cd4e7_25 (e : Evidence) :
    review check_c74f1b2cd4e7_25 e = expected check_c74f1b2cd4e7_25 ↔ applies check_c74f1b2cd4e7_25 e :=
  conclusion_iff check_c74f1b2cd4e7_25 e
example : tests check_c74f1b2cd4e7_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二条（节选）　在本市行政区域内居住的由国家认定的汉族以外的各民族的合法权益保障，适用本规定。
直接适用与事项核对
-/
def check_ff8bfe264e50_2 : Rule :=
  ⟨some "在本市行政区域内", "居住的由国家认定的汉族以外的各民族的合法权益保障", .direct, "本规定", false⟩
theorem rule_ff8bfe264e50_2 (e : Evidence) :
    review check_ff8bfe264e50_2 e = expected check_ff8bfe264e50_2 ↔ applies check_ff8bfe264e50_2 e :=
  conclusion_iff check_ff8bfe264e50_2 e
example : tests check_ff8bfe264e50_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二条（节选）　本条例适用于在本市开展或者发起的志愿服务以及与志愿服务有关的活动。
直接适用与事项核对
-/
def check_b53dc4842997_2 : Rule :=
  ⟨none, "在本市开展或者发起的志愿服务以及与志愿服务有关的活动", .direct, "本条例", false⟩
theorem rule_b53dc4842997_2 (e : Evidence) :
    review check_b53dc4842997_2 e = expected check_b53dc4842997_2 ↔ applies check_b53dc4842997_2 e :=
  conclusion_iff check_b53dc4842997_2 e
example : tests check_b53dc4842997_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第二条（节选）　无地上建筑物的土地使用权出让、转让，不适用本条例。
排除适用与事项核对
-/
def check_fd2c5a07b0f7_2 : Rule :=
  ⟨none, "无地上建筑物的土地使用权出让、转让", .exclude, "本条例", false⟩
theorem rule_fd2c5a07b0f7_2 (e : Evidence) :
    review check_fd2c5a07b0f7_2 e = expected check_fd2c5a07b0f7_2 ↔ applies check_fd2c5a07b0f7_2 e :=
  conclusion_iff check_fd2c5a07b0f7_2 e
example : tests check_fd2c5a07b0f7_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二条（节选）　本条例适用于本市推进天津北方国际航运枢纽建设工作。
直接适用与事项核对
-/
def check_72f30b0c0fa3_2 : Rule :=
  ⟨none, "本市推进天津北方国际航运枢纽建设工作", .direct, "本条例", false⟩
theorem rule_72f30b0c0fa3_2 (e : Evidence) :
    review check_72f30b0c0fa3_2 e = expected check_72f30b0c0fa3_2 ↔ applies check_72f30b0c0fa3_2 e :=
  conclusion_iff check_72f30b0c0fa3_2 e
example : tests check_72f30b0c0fa3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第二条（节选）　市级政府投资管理适用本条例。
直接适用与事项核对
-/
def check_b1a2fea0e82d_2 : Rule :=
  ⟨none, "市级政府投资管理", .direct, "本条例", false⟩
theorem rule_b1a2fea0e82d_2 (e : Evidence) :
    review check_b1a2fea0e82d_2 e = expected check_b1a2fea0e82d_2 ↔ applies check_b1a2fea0e82d_2 e :=
  conclusion_iff check_b1a2fea0e82d_2 e
example : tests check_b1a2fea0e82d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第五十五条（节选）　区级政府投资管理参照本条例执行。
参照执行与事项核对
-/
def check_b1a2fea0e82d_55 : Rule :=
  ⟨none, "区级政府投资管理", .byReference, "本条例执行", false⟩
theorem rule_b1a2fea0e82d_55 (e : Evidence) :
    review check_b1a2fea0e82d_55 e = expected check_b1a2fea0e82d_55 ↔ applies check_b1a2fea0e82d_55 e :=
  conclusion_iff check_b1a2fea0e82d_55 e
example : tests check_b1a2fea0e82d_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第二条（节选）　国家机构以外的社会组织或者个人，利用非国家财政性经费，在本市行政区域内面向社会举办学校及其他教育机构的活动，适用本条例。
直接适用与事项核对
-/
def check_34d0618c519f_2 : Rule :=
  ⟨none, "国家机构以外的社会组织或者个人，利用非国家财政性经费，在本市行政区域内面向社会举办学校及其他教育机构的活动", .direct, "本条例", false⟩
theorem rule_34d0618c519f_2 (e : Evidence) :
    review check_34d0618c519f_2 e = expected check_34d0618c519f_2 ↔ applies check_34d0618c519f_2 e :=
  conclusion_iff check_34d0618c519f_2 e
example : tests check_34d0618c519f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第六十条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_25aa9dd86caf_60 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_25aa9dd86caf_60 (e : Evidence) :
    review check_25aa9dd86caf_60 e = expected check_25aa9dd86caf_60 ↔ applies check_25aa9dd86caf_60 e :=
  conclusion_iff check_25aa9dd86caf_60 e
example : tests check_25aa9dd86caf_60 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第七十四条（节选）　业主自行管理物业、委托其他管理人管理物业和原有住宅区实施物业管理的，可以参照本条例执行。
可选参照与事项核对
-/
def check_d020bc3e5b24_74 : Rule :=
  ⟨none, "业主自行管理物业、委托其他管理人管理物业和原有住宅区实施物业管理的", .optional, "本条例执行", false⟩
theorem rule_d020bc3e5b24_74 (e : Evidence) :
    review check_d020bc3e5b24_74 e = expected check_d020bc3e5b24_74 ↔ applies check_d020bc3e5b24_74 e :=
  conclusion_iff check_d020bc3e5b24_74 e
example : tests check_d020bc3e5b24_74 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二条（节选）　本条例适用于本市行政区域和管辖海域内的生态环境保护及其监督管理活动。
直接适用与事项核对
-/
def check_bff3b40f8659_2 : Rule :=
  ⟨none, "本市行政区域和管辖海域内的生态环境保护及其监督管理活动", .direct, "本条例", false⟩
theorem rule_bff3b40f8659_2 (e : Evidence) :
    review check_bff3b40f8659_2 e = expected check_bff3b40f8659_2 ↔ applies check_bff3b40f8659_2 e :=
  conclusion_iff check_bff3b40f8659_2 e
example : tests check_bff3b40f8659_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第三条（节选）　本条例适用于在本市实施见义勇为行为人员的奖励和保护及其相关工作。
直接适用与事项核对
-/
def check_43572fc1f7f1_3 : Rule :=
  ⟨none, "在本市实施见义勇为行为人员的奖励和保护及其相关工作", .direct, "本条例", false⟩
theorem rule_43572fc1f7f1_3 (e : Evidence) :
    review check_43572fc1f7f1_3 e = expected check_43572fc1f7f1_3 ↔ applies check_43572fc1f7f1_3 e :=
  conclusion_iff check_43572fc1f7f1_3 e
example : tests check_43572fc1f7f1_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第六十三条（节选）　出租车客运和公共汽车客运不适用本条例。
排除适用与事项核对
-/
def check_b31ded5f9ff3_63 : Rule :=
  ⟨none, "出租车客运和公共汽车客运", .exclude, "本条例", false⟩
theorem rule_b31ded5f9ff3_63 (e : Evidence) :
    review check_b31ded5f9ff3_63 e = expected check_b31ded5f9ff3_63 ↔ applies check_b31ded5f9ff3_63 e :=
  conclusion_iff check_b31ded5f9ff3_63 e
example : tests check_b31ded5f9ff3_63 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二条（节选）　本条例适用于市、区人民代表大会及其常务委员会，以及乡镇人民代表大会审查和批准预算、预算调整方案、决算，监督预算执行的相关活动。
直接适用与事项核对
-/
def check_83d7a4b95db2_2 : Rule :=
  ⟨none, "市、区人民代表大会及其常务委员会，以及乡镇人民代表大会审查和批准预算、预算调整方案、决算，监督预算执行的相关活动", .direct, "本条例", false⟩
theorem rule_83d7a4b95db2_2 (e : Evidence) :
    review check_83d7a4b95db2_2 e = expected check_83d7a4b95db2_2 ↔ applies check_83d7a4b95db2_2 e :=
  conclusion_iff check_83d7a4b95db2_2 e
example : tests check_83d7a4b95db2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二条（节选）　天津港口的规划、建设、维护、经营、服务、管理及其相关活动，以及促进港产城融合发展，适用本条例。
直接适用与事项核对
-/
def check_82fe368a224f_2 : Rule :=
  ⟨none, "天津港口的规划、建设、维护、经营、服务、管理及其相关活动，以及促进港产城融合发展", .direct, "本条例", false⟩
theorem rule_82fe368a224f_2 (e : Evidence) :
    review check_82fe368a224f_2 e = expected check_82fe368a224f_2 ↔ applies check_82fe368a224f_2 e :=
  conclusion_iff check_82fe368a224f_2 e
example : tests check_82fe368a224f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
