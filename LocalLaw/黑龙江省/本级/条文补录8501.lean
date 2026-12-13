import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三十七条（节选）　市、县（区）人民代表大会专门委员会可以参照本条例有关规定执行。
可选参照与事项核对
-/
def check_0637f9d1bc83_37 : Rule :=
  ⟨none, "市、县（区）人民代表大会专门委员会", .optional, "本条例有关规定执行", true⟩
theorem rule_0637f9d1bc83_37 (e : Evidence) :
    review check_0637f9d1bc83_37 e = expected check_0637f9d1bc83_37 ↔ applies check_0637f9d1bc83_37 e :=
  conclusion_iff check_0637f9d1bc83_37 e
example : tests check_0637f9d1bc83_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .unused, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一百零六条（节选）　省人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例。
直接适用与事项核对
-/
def check_56ec4f7d4708_106 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例", false⟩
theorem rule_56ec4f7d4708_106 (e : Evidence) :
    review check_56ec4f7d4708_106 e = expected check_56ec4f7d4708_106 ↔ applies check_56ec4f7d4708_106 e :=
  conclusion_iff check_56ec4f7d4708_106 e
example : tests check_56ec4f7d4708_106 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二条（节选）　省人大常委会任免、决定任免、批准任免、决定代理、决定接受辞职、撤职等人事任免事项，均适用本条例。
直接适用与事项核对
-/
def check_95416d903dba_2 : Rule :=
  ⟨none, "省人大常委会任免、决定任免、批准任免、决定代理、决定接受辞职、撤职等人事任免事项", .direct, "本条例", false⟩
theorem rule_95416d903dba_2 (e : Evidence) :
    review check_95416d903dba_2 e = expected check_95416d903dba_2 ↔ applies check_95416d903dba_2 e :=
  conclusion_iff check_95416d903dba_2 e
example : tests check_95416d903dba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第十六条（节选）　民办非企业单位的公开管理活动，参照本条例的规定执行。
参照执行与事项核对
-/
def check_ee18577bbcff_16 : Rule :=
  ⟨none, "民办非企业单位的公开管理活动", .byReference, "本条例的规定执行", false⟩
theorem rule_ee18577bbcff_16 (e : Evidence) :
    review check_ee18577bbcff_16 e = expected check_ee18577bbcff_16 ↔ applies check_ee18577bbcff_16 e :=
  conclusion_iff check_ee18577bbcff_16 e
example : tests check_ee18577bbcff_16 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第三十三条（节选）　民办非企业单位建立职工代表大会制度参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_6093593b1cdf_33 : Rule :=
  ⟨none, "民办非企业单位建立职工代表大会制度", .byReference, "本条例的有关规定执行", true⟩
theorem rule_6093593b1cdf_33 (e : Evidence) :
    review check_6093593b1cdf_33 e = expected check_6093593b1cdf_33 ↔ applies check_6093593b1cdf_33 e :=
  conclusion_iff check_6093593b1cdf_33 e
example : tests check_6093593b1cdf_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第八十五条（节选）　非住宅物业管理，参照本条例执行。
参照执行与事项核对
-/
def check_e2ed5c52b1e0_85 : Rule :=
  ⟨none, "非住宅物业管理", .byReference, "本条例执行", false⟩
theorem rule_e2ed5c52b1e0_85 (e : Evidence) :
    review check_e2ed5c52b1e0_85 e = expected check_e2ed5c52b1e0_85 ↔ applies check_e2ed5c52b1e0_85 e :=
  conclusion_iff check_e2ed5c52b1e0_85 e
example : tests check_e2ed5c52b1e0_85 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第四十九条（节选）　本省行政区域内审判机关、检察机关和司法行政部门辅警的招聘使用、权益保障、管理监督等参照本条例执行。
参照执行与事项核对
-/
def check_1c05df9149d2_49 : Rule :=
  ⟨some "本省行政区域内", "审判机关、检察机关和司法行政部门辅警的招聘使用、权益保障、管理监督等", .byReference, "本条例执行", false⟩
theorem rule_1c05df9149d2_49 (e : Evidence) :
    review check_1c05df9149d2_49 e = expected check_1c05df9149d2_49 ↔ applies check_1c05df9149d2_49 e :=
  conclusion_iff check_1c05df9149d2_49 e
example : tests check_1c05df9149d2_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第三十一条（节选）　农业生产经营主体委托第三方机构开展的农产品气候品质评价，不适用本条例。
排除适用与事项核对
-/
def check_d1fd2b37119a_31 : Rule :=
  ⟨none, "农业生产经营主体委托第三方机构开展的农产品气候品质评价", .exclude, "本条例", false⟩
theorem rule_d1fd2b37119a_31 (e : Evidence) :
    review check_d1fd2b37119a_31 e = expected check_d1fd2b37119a_31 ↔ applies check_d1fd2b37119a_31 e :=
  conclusion_iff check_d1fd2b37119a_31 e
example : tests check_d1fd2b37119a_31 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第二条（节选）　政府及其所属部门以及经营者以外的其他组织和个人，其行为妨碍公平竞争的，也适用本条例。
直接适用与事项核对
-/
def check_edfff2d48ad5_2 : Rule :=
  ⟨none, "政府及其所属部门以及经营者以外的其他组织和个人，其行为妨碍公平竞争的", .direct, "本条例", false⟩
theorem rule_edfff2d48ad5_2 (e : Evidence) :
    review check_edfff2d48ad5_2 e = expected check_edfff2d48ad5_2 ↔ applies check_edfff2d48ad5_2 e :=
  conclusion_iff check_edfff2d48ad5_2 e
example : tests check_edfff2d48ad5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第四十七条（节选）　鉴定机构接受仲裁机构、行政执法机关等委托进行的鉴定，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_a7757cac9279_47 : Rule :=
  ⟨none, "鉴定机构接受仲裁机构、行政执法机关等委托进行的鉴定", .byReference, "本条例有关规定执行", true⟩
theorem rule_a7757cac9279_47 (e : Evidence) :
    review check_a7757cac9279_47 e = expected check_a7757cac9279_47 ↔ applies check_a7757cac9279_47 e :=
  conclusion_iff check_a7757cac9279_47 e
example : tests check_a7757cac9279_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第二条（节选）　人大常委会讨论决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中带有根本性、全局性和长远性的重大事项，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项，适用本规定。
直接适用与事项核对
-/
def check_bfd7338bf585_2 : Rule :=
  ⟨none, "人大常委会讨论决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中带有根本性、全局性和长远性的重大事项，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_bfd7338bf585_2 (e : Evidence) :
    review check_bfd7338bf585_2 e = expected check_bfd7338bf585_2 ↔ applies check_bfd7338bf585_2 e :=
  conclusion_iff check_bfd7338bf585_2 e
example : tests check_bfd7338bf585_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第二十二条（节选）　农民购买直接用于农业生产的生产资料，与经营者订立含有格式条款的合同，参照本条例执行。
参照执行与事项核对
-/
def check_89e90b813dbc_22 : Rule :=
  ⟨none, "农民购买直接用于农业生产的生产资料，与经营者订立含有格式条款的合同", .byReference, "本条例执行", false⟩
theorem rule_89e90b813dbc_22 (e : Evidence) :
    review check_89e90b813dbc_22 e = expected check_89e90b813dbc_22 ↔ applies check_89e90b813dbc_22 e :=
  conclusion_iff check_89e90b813dbc_22 e
example : tests check_89e90b813dbc_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二条（节选）　本条例适用于新区的规划和土地利用、产业促进、开放合作、生态宜居、政务服务、人才服务、法治保障等活动。
直接适用与事项核对
-/
def check_f25e31399f35_2 : Rule :=
  ⟨none, "新区的规划和土地利用、产业促进、开放合作、生态宜居、政务服务、人才服务、法治保障等活动", .direct, "本条例", false⟩
theorem rule_f25e31399f35_2 (e : Evidence) :
    review check_f25e31399f35_2 e = expected check_f25e31399f35_2 ↔ applies check_f25e31399f35_2 e :=
  conclusion_iff check_f25e31399f35_2 e
example : tests check_f25e31399f35_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第四十七条（节选）　县级人民政府所在地以外的建制镇的市容和环境卫生管理工作，参照本条例执行。
参照执行与事项核对
-/
def check_0de4efdd2590_47 : Rule :=
  ⟨none, "县级人民政府所在地以外的建制镇的市容和环境卫生管理工作", .byReference, "本条例执行", false⟩
theorem rule_0de4efdd2590_47 (e : Evidence) :
    review check_0de4efdd2590_47 e = expected check_0de4efdd2590_47 ↔ applies check_0de4efdd2590_47 e :=
  conclusion_iff check_0de4efdd2590_47 e
example : tests check_0de4efdd2590_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第三十条（节选）　在城市规划区以外的国有土地范围内从事房地产开发活动，实施房地产开发管理，参照本条例执行。
参照执行与事项核对
-/
def check_cd1a5c8936f2_30 : Rule :=
  ⟨none, "在城市规划区以外的国有土地范围内从事房地产开发活动，实施房地产开发管理", .byReference, "本条例执行", false⟩
theorem rule_cd1a5c8936f2_30 (e : Evidence) :
    review check_cd1a5c8936f2_30 e = expected check_cd1a5c8936f2_30 ↔ applies check_cd1a5c8936f2_30 e :=
  conclusion_iff check_cd1a5c8936f2_30 e
example : tests check_cd1a5c8936f2_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第二条（节选）　本省城市规划区内的清除冰雪活动，适用本条例。
直接适用与事项核对
-/
def check_b7c3712e1ee0_2 : Rule :=
  ⟨some "本省城市规划区内", "的清除冰雪活动", .direct, "本条例", false⟩
theorem rule_b7c3712e1ee0_2 (e : Evidence) :
    review check_b7c3712e1ee0_2 e = expected check_b7c3712e1ee0_2 ↔ applies check_b7c3712e1ee0_2 e :=
  conclusion_iff check_b7c3712e1ee0_2 e
example : tests check_b7c3712e1ee0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第二十六条（节选）　其他建制镇的清除冰雪工作，参照本条例执行。
参照执行与事项核对
-/
def check_b7c3712e1ee0_26 : Rule :=
  ⟨none, "其他建制镇的清除冰雪工作", .byReference, "本条例执行", false⟩
theorem rule_b7c3712e1ee0_26 (e : Evidence) :
    review check_b7c3712e1ee0_26 e = expected check_b7c3712e1ee0_26 ↔ applies check_b7c3712e1ee0_26 e :=
  conclusion_iff check_b7c3712e1ee0_26 e
example : tests check_b7c3712e1ee0_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二条（节选）　本条例适用于本省城市、建制镇公有房产的管理。
直接适用与事项核对
-/
def check_3cb78e362f64_2 : Rule :=
  ⟨none, "本省城市、建制镇公有房产的管理", .direct, "本条例", false⟩
theorem rule_3cb78e362f64_2 (e : Evidence) :
    review check_3cb78e362f64_2 e = expected check_3cb78e362f64_2 ↔ applies check_3cb78e362f64_2 e :=
  conclusion_iff check_3cb78e362f64_2 e
example : tests check_3cb78e362f64_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四十四条（节选）　乡和非建制镇公有房产的管理，可参照本条例执行。
可选参照与事项核对
-/
def check_3cb78e362f64_44 : Rule :=
  ⟨none, "乡和非建制镇公有房产的管理", .optional, "本条例执行", false⟩
theorem rule_3cb78e362f64_44 (e : Evidence) :
    review check_3cb78e362f64_44 e = expected check_3cb78e362f64_44 ↔ applies check_3cb78e362f64_44 e :=
  conclusion_iff check_3cb78e362f64_44 e
example : tests check_3cb78e362f64_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第五十五条（节选）　沼气、秸秆气用于城镇燃气经营，以及农村的燃气管理，参照本条例执行。
参照执行与事项核对
-/
def check_0a5e361c8c30_55 : Rule :=
  ⟨none, "沼气、秸秆气用于城镇燃气经营，以及农村的燃气管理", .byReference, "本条例执行", false⟩
theorem rule_0a5e361c8c30_55 (e : Evidence) :
    review check_0a5e361c8c30_55 e = expected check_0a5e361c8c30_55 ↔ applies check_0a5e361c8c30_55 e :=
  conclusion_iff check_0a5e361c8c30_55 e
example : tests check_0a5e361c8c30_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第二条（节选）　本省政府非税收入的立项、征收、资金、票据的管理和服务监督适用本条例。
直接适用与事项核对
-/
def check_c6a58f4084db_2 : Rule :=
  ⟨none, "本省政府非税收入的立项、征收、资金、票据的管理和服务监督", .direct, "本条例", false⟩
theorem rule_c6a58f4084db_2 (e : Evidence) :
    review check_c6a58f4084db_2 e = expected check_c6a58f4084db_2 ↔ applies check_c6a58f4084db_2 e :=
  conclusion_iff check_c6a58f4084db_2 e
example : tests check_c6a58f4084db_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二条（节选）　本条例适用于本省辖区内森林火灾的预防和扑救。
直接适用与事项核对
-/
def check_ca5fde6b4452_2 : Rule :=
  ⟨some "本省辖区内", "森林火灾的预防和扑救", .direct, "本条例", false⟩
theorem rule_ca5fde6b4452_2 (e : Evidence) :
    review check_ca5fde6b4452_2 e = expected check_ca5fde6b4452_2 ↔ applies check_ca5fde6b4452_2 e :=
  conclusion_iff check_ca5fde6b4452_2 e
example : tests check_ca5fde6b4452_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二条（节选）　本条例适用于全省范围内的水库、闸坝、堤防、机电排灌站、水轮泵站、水电站、机电井、引水、灌溉、排水、蓄滞洪区和河道整治等水利工程及其附属设施。
直接适用与事项核对
-/
def check_8db6c6f9919e_2 : Rule :=
  ⟨none, "全省范围内的水库、闸坝、堤防、机电排灌站、水轮泵站、水电站、机电井、引水、灌溉、排水、蓄滞洪区和河道整治等水利工程及其附属设施", .direct, "本条例", false⟩
theorem rule_8db6c6f9919e_2 (e : Evidence) :
    review check_8db6c6f9919e_2 e = expected check_8db6c6f9919e_2 ↔ applies check_8db6c6f9919e_2 e :=
  conclusion_iff check_8db6c6f9919e_2 e
example : tests check_8db6c6f9919e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二条（节选）　本省辖区内的国家机关、企业、事业单位、人民团体、社会团体和其他组织以及公民个人，通过调解、行政裁决、行政复议、公证、仲裁、诉讼等途径，解决当事人矛盾纠纷适用本条例。
直接适用与事项核对
-/
def check_982cf178c284_2 : Rule :=
  ⟨some "本省辖区内", "的国家机关、企业、事业单位、人民团体、社会团体和其他组织以及公民个人，通过调解、行政裁决、行政复议、公证、仲裁、诉讼等途径，解决当事人矛盾纠纷", .direct, "本条例", false⟩
theorem rule_982cf178c284_2 (e : Evidence) :
    review check_982cf178c284_2 e = expected check_982cf178c284_2 ↔ applies check_982cf178c284_2 e :=
  conclusion_iff check_982cf178c284_2 e
example : tests check_982cf178c284_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第二条（节选）　本条例适用于本省的航道、航道设施以及与通航有关的设施的建设、养护和管理以及相关事务。
直接适用与事项核对
-/
def check_05babb19b552_2 : Rule :=
  ⟨none, "本省的航道、航道设施以及与通航有关的设施的建设、养护和管理以及相关事务", .direct, "本条例", false⟩
theorem rule_05babb19b552_2 (e : Evidence) :
    review check_05babb19b552_2 e = expected check_05babb19b552_2 ↔ applies check_05babb19b552_2 e :=
  conclusion_iff check_05babb19b552_2 e
example : tests check_05babb19b552_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第二条（节选）　本省辖区内的邮政业规划、设施建设、邮政服务、快递业务、邮政市场监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_1189bf0ba1b8_2 : Rule :=
  ⟨some "本省辖区内", "的邮政业规划、设施建设、邮政服务、快递业务、邮政市场监督管理活动", .direct, "本条例", false⟩
theorem rule_1189bf0ba1b8_2 (e : Evidence) :
    review check_1189bf0ba1b8_2 e = expected check_1189bf0ba1b8_2 ↔ applies check_1189bf0ba1b8_2 e :=
  conclusion_iff check_1189bf0ba1b8_2 e
example : tests check_1189bf0ba1b8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
