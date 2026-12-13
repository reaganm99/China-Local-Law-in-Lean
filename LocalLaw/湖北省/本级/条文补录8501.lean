import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二条（节选）　实行企业化管理的事业单位、社会组织及其工会参照本条例执行。
参照执行与事项核对
-/
def check_a5e0560f81e7_2 : Rule :=
  ⟨none, "实行企业化管理的事业单位、社会组织及其工会", .byReference, "本条例执行", false⟩
theorem rule_a5e0560f81e7_2 (e : Evidence) :
    review check_a5e0560f81e7_2 e = expected check_a5e0560f81e7_2 ↔ applies check_a5e0560f81e7_2 e :=
  conclusion_iff check_a5e0560f81e7_2 e
example : tests check_a5e0560f81e7_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第三十四条（节选）　本省行政区域内事业单位和建立职工大会制度的企业的民主管理，参照本条例执行。
参照执行与事项核对
-/
def check_b9e68fa0a43b_34 : Rule :=
  ⟨some "本省行政区域内", "事业单位和建立职工大会制度的企业的民主管理", .byReference, "本条例执行", false⟩
theorem rule_b9e68fa0a43b_34 (e : Evidence) :
    review check_b9e68fa0a43b_34 e = expected check_b9e68fa0a43b_34 ↔ applies check_b9e68fa0a43b_34 e :=
  conclusion_iff check_b9e68fa0a43b_34 e
example : tests check_b9e68fa0a43b_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二条（节选）　本省范围内经济体制、政治体制、文化体制、社会体制、生态文明体制等改革与改革促进工作，适用本条例。
直接适用与事项核对
-/
def check_48e33b1633c8_2 : Rule :=
  ⟨none, "本省范围内经济体制、政治体制、文化体制、社会体制、生态文明体制等改革与改革促进工作", .direct, "本条例", false⟩
theorem rule_48e33b1633c8_2 (e : Evidence) :
    review check_48e33b1633c8_2 e = expected check_48e33b1633c8_2 ↔ applies check_48e33b1633c8_2 e :=
  conclusion_iff check_48e33b1633c8_2 e
example : tests check_48e33b1633c8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第四十条（节选）　赴香港、澳门特别行政区定居人员在本省的合法权益保护可以参照本条例执行。
可选参照与事项核对
-/
def check_e4b29cf23f13_40 : Rule :=
  ⟨none, "赴香港、澳门特别行政区定居人员在本省的合法权益保护", .optional, "本条例执行", false⟩
theorem rule_e4b29cf23f13_40 (e : Evidence) :
    review check_e4b29cf23f13_40 e = expected check_e4b29cf23f13_40 ↔ applies check_e4b29cf23f13_40 e :=
  conclusion_iff check_e4b29cf23f13_40 e
example : tests check_e4b29cf23f13_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第六十条（节选）　在诉讼活动外，司法鉴定机构和司法鉴定人依法开展相关鉴定业务的，参照本条例规定执行。
参照执行与事项核对
-/
def check_8d9affa2c75a_60 : Rule :=
  ⟨none, "在诉讼活动外，司法鉴定机构和司法鉴定人依法开展相关鉴定业务的", .byReference, "本条例规定执行", false⟩
theorem rule_8d9affa2c75a_60 (e : Evidence) :
    review check_8d9affa2c75a_60 e = expected check_8d9affa2c75a_60 ↔ applies check_8d9affa2c75a_60 e :=
  conclusion_iff check_8d9affa2c75a_60 e
example : tests check_8d9affa2c75a_60 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二条（节选）　本省各级人大常委会任免本级人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等国家机关的有关工作人员，适用本条例。
直接适用与事项核对
-/
def check_6d0701d9bc1f_2 : Rule :=
  ⟨none, "本省各级人大常委会任免本级人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等国家机关的有关工作人员", .direct, "本条例", false⟩
theorem rule_6d0701d9bc1f_2 (e : Evidence) :
    review check_6d0701d9bc1f_2 e = expected check_6d0701d9bc1f_2 ↔ applies check_6d0701d9bc1f_2 e :=
  conclusion_iff check_6d0701d9bc1f_2 e
example : tests check_6d0701d9bc1f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第六十三条（节选）　未设乡镇建制的农场、林场、渔场及独立工矿区的居民点，参照本条例执行。
参照执行与事项核对
-/
def check_8182a9dcd187_63 : Rule :=
  ⟨none, "未设乡镇建制的农场、林场、渔场及独立工矿区的居民点", .byReference, "本条例执行", false⟩
theorem rule_8182a9dcd187_63 (e : Evidence) :
    review check_8182a9dcd187_63 e = expected check_8182a9dcd187_63 ↔ applies check_8182a9dcd187_63 e :=
  conclusion_iff check_8182a9dcd187_63 e
example : tests check_8182a9dcd187_63 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二条（节选）　台湾同胞以其在台湾地区或者台湾地区以外设立的公司、企业、其他经济组织或者个人名义来本省投资的，适用本办法。
直接适用与事项核对
-/
def check_fad502b8d07c_2 : Rule :=
  ⟨none, "台湾同胞以其在台湾地区或者台湾地区以外设立的公司、企业、其他经济组织或者个人名义来本省投资的", .direct, "本办法", false⟩
theorem rule_fad502b8d07c_2 (e : Evidence) :
    review check_fad502b8d07c_2 e = expected check_fad502b8d07c_2 ↔ applies check_fad502b8d07c_2 e :=
  conclusion_iff check_fad502b8d07c_2 e
example : tests check_fad502b8d07c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第四十三条（节选）　在城市规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产开发、交易活动以及实施房地产管理，参照本办法执行。
参照执行与事项核对
-/
def check_fda55aeaff0f_43 : Rule :=
  ⟨none, "在城市规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产开发、交易活动以及实施房地产管理", .byReference, "本办法执行", false⟩
theorem rule_fda55aeaff0f_43 (e : Evidence) :
    review check_fda55aeaff0f_43 e = expected check_fda55aeaff0f_43 ↔ applies check_fda55aeaff0f_43 e :=
  conclusion_iff check_fda55aeaff0f_43 e
example : tests check_fda55aeaff0f_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三十八条（节选）　香港、澳门同胞及外籍华人居住在本省的眷属合法权益的保护，参照本办法执行。
参照执行与事项核对
-/
def check_51376753f2ce_38 : Rule :=
  ⟨none, "香港、澳门同胞及外籍华人居住在本省的眷属合法权益的保护", .byReference, "本办法执行", false⟩
theorem rule_51376753f2ce_38 (e : Evidence) :
    review check_51376753f2ce_38 e = expected check_51376753f2ce_38 ↔ applies check_51376753f2ce_38 e :=
  conclusion_iff check_51376753f2ce_38 e
example : tests check_51376753f2ce_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二条（节选）　本办法适用于本省各级各类学校和其他教育机构中专门从事教育教学工作的教师。
直接适用与事项核对
-/
def check_db3efb96d407_2 : Rule :=
  ⟨none, "本省各级各类学校和其他教育机构中专门从事教育教学工作的教师", .direct, "本办法", false⟩
theorem rule_db3efb96d407_2 (e : Evidence) :
    review check_db3efb96d407_2 e = expected check_db3efb96d407_2 ↔ applies check_db3efb96d407_2 e :=
  conclusion_iff check_db3efb96d407_2 e
example : tests check_db3efb96d407_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第四十七条（节选）　城市街道办事处所辖的村，适用本办法。
直接适用与事项核对
-/
def check_d83a689ed2cf_47 : Rule :=
  ⟨none, "城市街道办事处所辖的村", .direct, "本办法", false⟩
theorem rule_d83a689ed2cf_47 (e : Evidence) :
    review check_d83a689ed2cf_47 e = expected check_d83a689ed2cf_47 ↔ applies check_d83a689ed2cf_47 e :=
  conclusion_iff check_d83a689ed2cf_47 e
example : tests check_d83a689ed2cf_47 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第二条（节选）　凡在本省行政区域内的公共道路、露天公共场所和水上举行集会、游行、示威，均适用本办法。
直接适用与事项核对
-/
def check_f5ce9bba9c43_2 : Rule :=
  ⟨some "凡在本省行政区域内", "的公共道路、露天公共场所和水上举行集会、游行、示威", .direct, "本办法", false⟩
theorem rule_f5ce9bba9c43_2 (e : Evidence) :
    review check_f5ce9bba9c43_2 e = expected check_f5ce9bba9c43_2 ↔ applies check_f5ce9bba9c43_2 e :=
  conclusion_iff check_f5ce9bba9c43_2 e
example : tests check_f5ce9bba9c43_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第五十四条（节选）　普通高等学校、婴幼儿照护服务机构、早期教育服务机构、校外托管培训机构等开展未成年人家庭教育服务，参照本条例执行。
参照执行与事项核对
-/
def check_ab603a8d45d2_54 : Rule :=
  ⟨none, "普通高等学校、婴幼儿照护服务机构、早期教育服务机构、校外托管培训机构等开展未成年人家庭教育服务", .byReference, "本条例执行", false⟩
theorem rule_ab603a8d45d2_54 (e : Evidence) :
    review check_ab603a8d45d2_54 e = expected check_ab603a8d45d2_54 ↔ applies check_ab603a8d45d2_54 e :=
  conclusion_iff check_ab603a8d45d2_54 e
example : tests check_ab603a8d45d2_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第四十六条（节选）　本省行政区域内海关特殊监管区域、开发区托管区域可以参照本条例执行。
可选参照与事项核对
-/
def check_6bc1d3a5fdd7_46 : Rule :=
  ⟨some "本省行政区域内", "海关特殊监管区域、开发区托管区域", .optional, "本条例执行", false⟩
theorem rule_6bc1d3a5fdd7_46 (e : Evidence) :
    review check_6bc1d3a5fdd7_46 e = expected check_6bc1d3a5fdd7_46 ↔ applies check_6bc1d3a5fdd7_46 e :=
  conclusion_iff check_6bc1d3a5fdd7_46 e
example : tests check_6bc1d3a5fdd7_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二条（节选）　本条例适用于自然人、法人和非法人组织在本省行政区域内开展的慈善活动以及与慈善有关的活动。
直接适用与事项核对
-/
def check_43035e93b678_2 : Rule :=
  ⟨none, "自然人、法人和非法人组织在本省行政区域内开展的慈善活动以及与慈善有关的活动", .direct, "本条例", false⟩
theorem rule_43035e93b678_2 (e : Evidence) :
    review check_43035e93b678_2 e = expected check_43035e93b678_2 ↔ applies check_43035e93b678_2 e :=
  conclusion_iff check_43035e93b678_2 e
example : tests check_43035e93b678_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第四十条（节选）　补选的具体程序和方法，参照本办法有关规定办理。
参照执行与事项核对
-/
def check_1fce0984abe0_40 : Rule :=
  ⟨none, "补选的具体程序和方法", .byReference, "本办法有关规定办理", true⟩
theorem rule_1fce0984abe0_40 (e : Evidence) :
    review check_1fce0984abe0_40 e = expected check_1fce0984abe0_40 ↔ applies check_1fce0984abe0_40 e :=
  conclusion_iff check_1fce0984abe0_40 e
example : tests check_1fce0984abe0_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第二条（节选）　本条例适用于石家河遗址的文物保护、考古发掘、科学研究、文化传承、展示利用、传播交流等活动。
直接适用与事项核对
-/
def check_a11a0060db5d_2 : Rule :=
  ⟨none, "石家河遗址的文物保护、考古发掘、科学研究、文化传承、展示利用、传播交流等活动", .direct, "本条例", false⟩
theorem rule_a11a0060db5d_2 (e : Evidence) :
    review check_a11a0060db5d_2 e = expected check_a11a0060db5d_2 ↔ applies check_a11a0060db5d_2 e :=
  conclusion_iff check_a11a0060db5d_2 e
example : tests check_a11a0060db5d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第四十一条（节选）　民用建筑以外的其他类型建筑进行绿色建筑的建设或者改造，参照本条例执行。
参照执行与事项核对
-/
def check_eae75f59858a_41 : Rule :=
  ⟨none, "民用建筑以外的其他类型建筑进行绿色建筑的建设或者改造", .byReference, "本条例执行", false⟩
theorem rule_eae75f59858a_41 (e : Evidence) :
    review check_eae75f59858a_41 e = expected check_eae75f59858a_41 ↔ applies check_eae75f59858a_41 e :=
  conclusion_iff check_eae75f59858a_41 e
example : tests check_eae75f59858a_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第四十五条（节选）　执行企业财务、会计制度的事业单位以及事业单位对外投资的全资企业或者控股企业的资产管理，不适用本条例。
排除适用与事项核对
-/
def check_c95021a4b8fc_45 : Rule :=
  ⟨none, "执行企业财务、会计制度的事业单位以及事业单位对外投资的全资企业或者控股企业的资产管理", .exclude, "本条例", false⟩
theorem rule_c95021a4b8fc_45 (e : Evidence) :
    review check_c95021a4b8fc_45 e = expected check_c95021a4b8fc_45 ↔ applies check_c95021a4b8fc_45 e :=
  conclusion_iff check_c95021a4b8fc_45 e
example : tests check_c95021a4b8fc_45 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第五十七条（节选）　专用铁路、铁路专用线的安全管理参照本条例的规定执行。
参照执行与事项核对
-/
def check_de1fa597a792_57 : Rule :=
  ⟨none, "专用铁路、铁路专用线的安全管理", .byReference, "本条例的规定执行", false⟩
theorem rule_de1fa597a792_57 (e : Evidence) :
    review check_de1fa597a792_57 e = expected check_de1fa597a792_57 ↔ applies check_de1fa597a792_57 e :=
  conclusion_iff check_de1fa597a792_57 e
example : tests check_de1fa597a792_57 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第二条（节选）　本条例适用于在本省行政区域内长江干流以及与长江干流相连的通航水域航行、停泊的船舶，以及船舶有关作业活动的污染防治。
直接适用与事项核对
-/
def check_5dcb054b2bcb_2 : Rule :=
  ⟨some "在本省行政区域内", "长江干流以及与长江干流相连的通航水域航行、停泊的船舶，以及船舶有关作业活动的污染防治", .direct, "本条例", false⟩
theorem rule_5dcb054b2bcb_2 (e : Evidence) :
    review check_5dcb054b2bcb_2 e = expected check_5dcb054b2bcb_2 ↔ applies check_5dcb054b2bcb_2 e :=
  conclusion_iff check_5dcb054b2bcb_2 e
example : tests check_5dcb054b2bcb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
