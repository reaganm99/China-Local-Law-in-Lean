import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二条（节选）　文娱、体育活动，正常的宗教活动，传统的民间习俗活动，不适用本办法。
排除适用与事项核对
-/
def check_8fdd60fcc0de_2 : Rule :=
  ⟨none, "文娱、体育活动，正常的宗教活动，传统的民间习俗活动", .exclude, "本办法", false⟩
theorem rule_8fdd60fcc0de_2 (e : Evidence) :
    review check_8fdd60fcc0de_2 e = expected check_8fdd60fcc0de_2 ↔ applies check_8fdd60fcc0de_2 e :=
  conclusion_iff check_8fdd60fcc0de_2 e
example : tests check_8fdd60fcc0de_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二条（节选）　中原农谷的发展促进及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_1fe9cc259ca2_2 : Rule :=
  ⟨none, "中原农谷的发展促进及其相关活动", .direct, "本条例", false⟩
theorem rule_1fe9cc259ca2_2 (e : Evidence) :
    review check_1fe9cc259ca2_2 e = expected check_1fe9cc259ca2_2 ↔ applies check_1fe9cc259ca2_2 e :=
  conclusion_iff check_1fe9cc259ca2_2 e
example : tests check_1fe9cc259ca2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第十条（节选）　各省辖市、县（市、区）人大常委会可参照本办法执行。
可选参照与事项核对
-/
def check_8d91c0076f87_10 : Rule :=
  ⟨none, "各省辖市、县（市、区）人大常委会", .optional, "本办法执行", false⟩
theorem rule_8d91c0076f87_10 (e : Evidence) :
    review check_8d91c0076f87_10 e = expected check_8d91c0076f87_10 ↔ applies check_8d91c0076f87_10 e :=
  conclusion_iff check_8d91c0076f87_10 e
example : tests check_8d91c0076f87_10 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第三十七条（节选）　实行企业化管理的事业单位签订集体合同，参照本条例执行。
参照执行与事项核对
-/
def check_7badb2e6bccf_37 : Rule :=
  ⟨none, "实行企业化管理的事业单位签订集体合同", .byReference, "本条例执行", false⟩
theorem rule_7badb2e6bccf_37 (e : Evidence) :
    review check_7badb2e6bccf_37 e = expected check_7badb2e6bccf_37 ↔ applies check_7badb2e6bccf_37 e :=
  conclusion_iff check_7badb2e6bccf_37 e
example : tests check_7badb2e6bccf_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第二条（节选）　南湾水库饮用水水源的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_396681e8ad0c_2 : Rule :=
  ⟨none, "南湾水库饮用水水源的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_396681e8ad0c_2 (e : Evidence) :
    review check_396681e8ad0c_2 e = expected check_396681e8ad0c_2 ↔ applies check_396681e8ad0c_2 e :=
  conclusion_iff check_396681e8ad0c_2 e
example : tests check_396681e8ad0c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第二条（节选）　在本省行政区域内从事农业机械科研、生产、经营、推广、使用、教育培训和监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_479d8f8e07ee_2 : Rule :=
  ⟨some "在本省行政区域内", "从事农业机械科研、生产、经营、推广、使用、教育培训和监督管理等活动", .direct, "本条例", false⟩
theorem rule_479d8f8e07ee_2 (e : Evidence) :
    review check_479d8f8e07ee_2 e = expected check_479d8f8e07ee_2 ↔ applies check_479d8f8e07ee_2 e :=
  conclusion_iff check_479d8f8e07ee_2 e
example : tests check_479d8f8e07ee_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十一条（节选）　省人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_8f72b9c1c125_61 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_8f72b9c1c125_61 (e : Evidence) :
    review check_8f72b9c1c125_61 e = expected check_8f72b9c1c125_61 ↔ applies check_8f72b9c1c125_61 e :=
  conclusion_iff check_8f72b9c1c125_61 e
example : tests check_8f72b9c1c125_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第四十三条（节选）　在城市规划区外国有土地上从事房地产开发经营，实施房地产开发经营监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_05959a896a9e_43 : Rule :=
  ⟨none, "在城市规划区外国有土地上从事房地产开发经营，实施房地产开发经营监督管理", .byReference, "本条例执行", false⟩
theorem rule_05959a896a9e_43 (e : Evidence) :
    review check_05959a896a9e_43 e = expected check_05959a896a9e_43 ↔ applies check_05959a896a9e_43 e :=
  conclusion_iff check_05959a896a9e_43 e
example : tests check_05959a896a9e_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十五条（节选）　城镇以外用于建设的国有土地使用权的出让、转让、终止，参照本规定执行。
参照执行与事项核对
-/
def check_169e13b00238_55 : Rule :=
  ⟨none, "城镇以外用于建设的国有土地使用权的出让、转让、终止", .byReference, "本规定执行", false⟩
theorem rule_169e13b00238_55 (e : Evidence) :
    review check_169e13b00238_55 e = expected check_169e13b00238_55 ↔ applies check_169e13b00238_55 e :=
  conclusion_iff check_169e13b00238_55 e
example : tests check_169e13b00238_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二条（节选）　本省行政区域内城镇排水与污水处理的规划、建设、管理，城镇排水与污水处理设施的使用、运营、维护与保护，以及城镇内涝防治等活动，适用本条例。
直接适用与事项核对
-/
def check_3cca5c803ff5_2 : Rule :=
  ⟨some "本省行政区域内", "城镇排水与污水处理的规划、建设、管理，城镇排水与污水处理设施的使用、运营、维护与保护，以及城镇内涝防治等活动", .direct, "本条例", false⟩
theorem rule_3cca5c803ff5_2 (e : Evidence) :
    review check_3cca5c803ff5_2 e = expected check_3cca5c803ff5_2 ↔ applies check_3cca5c803ff5_2 e :=
  conclusion_iff check_3cca5c803ff5_2 e
example : tests check_3cca5c803ff5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第五十三条（节选）　城镇排水与污水处理设施延伸到农村地区和工矿区的建设、维护、保护及其相关监督管理活动，参照本条例执行。
参照执行与事项核对
-/
def check_3cca5c803ff5_53 : Rule :=
  ⟨none, "城镇排水与污水处理设施延伸到农村地区和工矿区的建设、维护、保护及其相关监督管理活动", .byReference, "本条例执行", false⟩
theorem rule_3cca5c803ff5_53 (e : Evidence) :
    review check_3cca5c803ff5_53 e = expected check_3cca5c803ff5_53 ↔ applies check_3cca5c803ff5_53 e :=
  conclusion_iff check_3cca5c803ff5_53 e
example : tests check_3cca5c803ff5_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第二条（节选）　本条例适用于安阳殷墟的保护、管理、研究、利用及相关活动。
直接适用与事项核对
-/
def check_76fb7f13717f_2 : Rule :=
  ⟨none, "安阳殷墟的保护、管理、研究、利用及相关活动", .direct, "本条例", false⟩
theorem rule_76fb7f13717f_2 (e : Evidence) :
    review check_76fb7f13717f_2 e = expected check_76fb7f13717f_2 ↔ applies check_76fb7f13717f_2 e :=
  conclusion_iff check_76fb7f13717f_2 e
example : tests check_76fb7f13717f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第二条（节选）　台湾同胞在本省行政区域内投资适用本办法。
直接适用与事项核对
-/
def check_2ff30bc3e53e_2 : Rule :=
  ⟨none, "台湾同胞在本省行政区域内投资", .direct, "本办法", false⟩
theorem rule_2ff30bc3e53e_2 (e : Evidence) :
    review check_2ff30bc3e53e_2 e = expected check_2ff30bc3e53e_2 ↔ applies check_2ff30bc3e53e_2 e :=
  conclusion_iff check_2ff30bc3e53e_2 e
example : tests check_2ff30bc3e53e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第七十七条（节选）　未设镇建制的独立工矿区、农场参照本办法执行。
参照执行与事项核对
-/
def check_dfa23be1148e_77 : Rule :=
  ⟨none, "未设镇建制的独立工矿区、农场", .byReference, "本办法执行", false⟩
theorem rule_dfa23be1148e_77 (e : Evidence) :
    review check_dfa23be1148e_77 e = expected check_dfa23be1148e_77 ↔ applies check_dfa23be1148e_77 e :=
  conclusion_iff check_dfa23be1148e_77 e
example : tests check_dfa23be1148e_77 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第四十四条（节选）　县、乡、民族乡、镇以及开发区等设立居民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_d2dd28b37cc8_44 : Rule :=
  ⟨none, "县、乡、民族乡、镇以及开发区等设立居民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_d2dd28b37cc8_44 (e : Evidence) :
    review check_d2dd28b37cc8_44 e = expected check_d2dd28b37cc8_44 ↔ applies check_d2dd28b37cc8_44 e :=
  conclusion_iff check_d2dd28b37cc8_44 e
example : tests check_d2dd28b37cc8_44 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十八条（节选）　香港、澳门特别行政区居民和外籍华人居住在本省的眷属，可以参照本办法执行。
可选参照与事项核对
-/
def check_89606e9ec8ea_28 : Rule :=
  ⟨none, "香港、澳门特别行政区居民和外籍华人居住在本省的眷属", .optional, "本办法执行", false⟩
theorem rule_89606e9ec8ea_28 (e : Evidence) :
    review check_89606e9ec8ea_28 e = expected check_89606e9ec8ea_28 ↔ applies check_89606e9ec8ea_28 e :=
  conclusion_iff check_89606e9ec8ea_28 e
example : tests check_89606e9ec8ea_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第二条（节选）　本办法适用于本省各级各类学校和其他教育机构中专门从事教育教学工作的教师。
直接适用与事项核对
-/
def check_4b1068a9293d_2 : Rule :=
  ⟨none, "本省各级各类学校和其他教育机构中专门从事教育教学工作的教师", .direct, "本办法", false⟩
theorem rule_4b1068a9293d_2 (e : Evidence) :
    review check_4b1068a9293d_2 e = expected check_4b1068a9293d_2 ↔ applies check_4b1068a9293d_2 e :=
  conclusion_iff check_4b1068a9293d_2 e
example : tests check_4b1068a9293d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第五十五条（节选）　不设区的市、市辖区、街道以及开发区等设立村民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_d0c5150030bb_55 : Rule :=
  ⟨none, "不设区的市、市辖区、街道以及开发区等设立村民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_d0c5150030bb_55 (e : Evidence) :
    review check_d0c5150030bb_55 e = expected check_d0c5150030bb_55 ↔ applies check_d0c5150030bb_55 e :=
  conclusion_iff check_d0c5150030bb_55 e
example : tests check_d0c5150030bb_55 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二条（节选）　在本省行政区域内国家管理的水事事项，不适用本办法。
排除适用与事项核对
-/
def check_3241d34b8d9a_2 : Rule :=
  ⟨some "在本省行政区域内", "国家管理的水事事项", .exclude, "本办法", false⟩
theorem rule_3241d34b8d9a_2 (e : Evidence) :
    review check_3241d34b8d9a_2 e = expected check_3241d34b8d9a_2 ↔ applies check_3241d34b8d9a_2 e :=
  conclusion_iff check_3241d34b8d9a_2 e
example : tests check_3241d34b8d9a_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第三条（节选）　本条例适用于开封城墙及其保护范围、建设控制地带的保护管理。
直接适用与事项核对
-/
def check_56719b7be624_3 : Rule :=
  ⟨none, "开封城墙及其保护范围、建设控制地带的保护管理", .direct, "本条例", false⟩
theorem rule_56719b7be624_3 (e : Evidence) :
    review check_56719b7be624_3 e = expected check_56719b7be624_3 ↔ applies check_56719b7be624_3 e :=
  conclusion_iff check_56719b7be624_3 e
example : tests check_56719b7be624_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二条（节选）　本条例适用于本省政府非税收入的征收管理、资金管理、票据管理和监督检查。
直接适用与事项核对
-/
def check_f9862573d194_2 : Rule :=
  ⟨none, "本省政府非税收入的征收管理、资金管理、票据管理和监督检查", .direct, "本条例", false⟩
theorem rule_f9862573d194_2 (e : Evidence) :
    review check_f9862573d194_2 e = expected check_f9862573d194_2 ↔ applies check_f9862573d194_2 e :=
  conclusion_iff check_f9862573d194_2 e
example : tests check_f9862573d194_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第二条（节选）　寄养寄读、探亲访友、出差、就医、旅游的人员不适用本条例。
排除适用与事项核对
-/
def check_97a24fc89460_2 : Rule :=
  ⟨none, "寄养寄读、探亲访友、出差、就医、旅游的人员", .exclude, "本条例", false⟩
theorem rule_97a24fc89460_2 (e : Evidence) :
    review check_97a24fc89460_2 e = expected check_97a24fc89460_2 ↔ applies check_97a24fc89460_2 e :=
  conclusion_iff check_97a24fc89460_2 e
example : tests check_97a24fc89460_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第三十九条（节选）　与机关办公、后勤保障直接相关的公益一类事业单位参照本条例执行。
参照执行与事项核对
-/
def check_adac27b83a11_39 : Rule :=
  ⟨none, "与机关办公、后勤保障直接相关的公益一类事业单位", .byReference, "本条例执行", false⟩
theorem rule_adac27b83a11_39 (e : Evidence) :
    review check_adac27b83a11_39 e = expected check_adac27b83a11_39 ↔ applies check_adac27b83a11_39 e :=
  conclusion_iff check_adac27b83a11_39 e
example : tests check_adac27b83a11_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第二条（节选）　在本省行政区域内属于国家管理的水文事项不适用本条例。
排除适用与事项核对
-/
def check_458597ad7836_2 : Rule :=
  ⟨some "在本省行政区域内", "属于国家管理的水文事项", .exclude, "本条例", false⟩
theorem rule_458597ad7836_2 (e : Evidence) :
    review check_458597ad7836_2 e = expected check_458597ad7836_2 ↔ applies check_458597ad7836_2 e :=
  conclusion_iff check_458597ad7836_2 e
example : tests check_458597ad7836_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第二条（节选）　本省行政区域内燃气的规划与发展、经营与服务、使用与燃气燃烧器具管理、设施保护、安全与应急处置以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_1132a22bf4fd_2 : Rule :=
  ⟨some "本省行政区域内", "燃气的规划与发展、经营与服务、使用与燃气燃烧器具管理、设施保护、安全与应急处置以及相关管理活动", .direct, "本条例", false⟩
theorem rule_1132a22bf4fd_2 (e : Evidence) :
    review check_1132a22bf4fd_2 e = expected check_1132a22bf4fd_2 ↔ applies check_1132a22bf4fd_2 e :=
  conclusion_iff check_1132a22bf4fd_2 e
example : tests check_1132a22bf4fd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二条（节选）　河南省科学院的组织体系、创新发展、保障促进，与中原科技城、国家技术转移郑州中心融合发展，以及与高等院校、科研院所、企业、各级人民政府等的合作，适用本条例。
直接适用与事项核对
-/
def check_beedab703199_2 : Rule :=
  ⟨none, "河南省科学院的组织体系、创新发展、保障促进，与中原科技城、国家技术转移郑州中心融合发展，以及与高等院校、科研院所、企业、各级人民政府等的合作", .direct, "本条例", false⟩
theorem rule_beedab703199_2 (e : Evidence) :
    review check_beedab703199_2 e = expected check_beedab703199_2 ↔ applies check_beedab703199_2 e :=
  conclusion_iff check_beedab703199_2 e
example : tests check_beedab703199_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第四十四条（节选）　民用建筑以外的其他类型建筑进行绿色建筑的建设或者改造，参照本条例执行。
参照执行与事项核对
-/
def check_9e22f5844bb1_44 : Rule :=
  ⟨none, "民用建筑以外的其他类型建筑进行绿色建筑的建设或者改造", .byReference, "本条例执行", false⟩
theorem rule_9e22f5844bb1_44 (e : Evidence) :
    review check_9e22f5844bb1_44 e = expected check_9e22f5844bb1_44 ↔ applies check_9e22f5844bb1_44 e :=
  conclusion_iff check_9e22f5844bb1_44 e
example : tests check_9e22f5844bb1_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第十七条（节选）　县级人大常委会在各类开发区、实验区、产业园区等设立的工作委员会参照本条例执行。
参照执行与事项核对
-/
def check_b24ce65ddeb5_17 : Rule :=
  ⟨none, "县级人大常委会在各类开发区、实验区、产业园区等设立的工作委员会", .byReference, "本条例执行", false⟩
theorem rule_b24ce65ddeb5_17 (e : Evidence) :
    review check_b24ce65ddeb5_17 e = expected check_b24ce65ddeb5_17 ↔ applies check_b24ce65ddeb5_17 e :=
  conclusion_iff check_b24ce65ddeb5_17 e
example : tests check_b24ce65ddeb5_17 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第四十条（节选）　曲剧、越调等其他河南地方戏曲剧种的保护传承发展，参照本条例执行。
参照执行与事项核对
-/
def check_53b46cfad359_40 : Rule :=
  ⟨none, "曲剧、越调等其他河南地方戏曲剧种的保护传承发展", .byReference, "本条例执行", false⟩
theorem rule_53b46cfad359_40 (e : Evidence) :
    review check_53b46cfad359_40 e = expected check_53b46cfad359_40 ↔ applies check_53b46cfad359_40 e :=
  conclusion_iff check_53b46cfad359_40 e
example : tests check_53b46cfad359_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第五十二条（节选）　用人单位在农村的采矿场、加工厂、砖瓦窑场等企业使用外来务工人员的，适用本条例的有关规定。
直接适用与事项核对
-/
def check_22cf6d0080c0_52 : Rule :=
  ⟨none, "用人单位在农村的采矿场、加工厂、砖瓦窑场等企业使用外来务工人员的", .direct, "本条例的有关规定", true⟩
theorem rule_22cf6d0080c0_52 (e : Evidence) :
    review check_22cf6d0080c0_52 e = expected check_22cf6d0080c0_52 ↔ applies check_22cf6d0080c0_52 e :=
  conclusion_iff check_22cf6d0080c0_52 e
example : tests check_22cf6d0080c0_52 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第五十四条（节选）　乡、镇人民代表大会的预算审查监督工作参照本条例执行。
参照执行与事项核对
-/
def check_cf2a0aa1c7dd_54 : Rule :=
  ⟨none, "乡、镇人民代表大会的预算审查监督工作", .byReference, "本条例执行", false⟩
theorem rule_cf2a0aa1c7dd_54 (e : Evidence) :
    review check_cf2a0aa1c7dd_54 e = expected check_cf2a0aa1c7dd_54 ↔ applies check_cf2a0aa1c7dd_54 e :=
  conclusion_iff check_cf2a0aa1c7dd_54 e
example : tests check_cf2a0aa1c7dd_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二条（节选）　本省境内的黄河河道（包括黄河干流河道、沁河干流河道、滩区、滞洪区）及其工程、设施的管理、保护与利用，适用本条例。
直接适用与事项核对
-/
def check_af5bc69ebd3e_2 : Rule :=
  ⟨none, "本省境内的黄河河道（包括黄河干流河道、沁河干流河道、滩区、滞洪区）及其工程、设施的管理、保护与利用", .direct, "本条例", false⟩
theorem rule_af5bc69ebd3e_2 (e : Evidence) :
    review check_af5bc69ebd3e_2 e = expected check_af5bc69ebd3e_2 ↔ applies check_af5bc69ebd3e_2 e :=
  conclusion_iff check_af5bc69ebd3e_2 e
example : tests check_af5bc69ebd3e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二条（节选）　郑洛新国家自主创新示范区的规划、建设、服务、管理，适用本条例。
直接适用与事项核对
-/
def check_031ee4911312_2 : Rule :=
  ⟨none, "郑洛新国家自主创新示范区的规划、建设、服务、管理", .direct, "本条例", false⟩
theorem rule_031ee4911312_2 (e : Evidence) :
    review check_031ee4911312_2 e = expected check_031ee4911312_2 ↔ applies check_031ee4911312_2 e :=
  conclusion_iff check_031ee4911312_2 e
example : tests check_031ee4911312_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六十七条（节选）　辐射区、辐射点参照本条例执行。
参照执行与事项核对
-/
def check_031ee4911312_67 : Rule :=
  ⟨none, "辐射区、辐射点", .byReference, "本条例执行", false⟩
theorem rule_031ee4911312_67 (e : Evidence) :
    review check_031ee4911312_67 e = expected check_031ee4911312_67 ↔ applies check_031ee4911312_67 e :=
  conclusion_iff check_031ee4911312_67 e
example : tests check_031ee4911312_67 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
