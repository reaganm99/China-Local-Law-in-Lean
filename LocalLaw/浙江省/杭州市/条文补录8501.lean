import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第二条（节选）　本市城镇开发边界以外的乡村建设活动及其管理，适用本条例。
直接适用与事项核对
-/
def check_b5495c42a799_2 : Rule :=
  ⟨none, "本市城镇开发边界以外的乡村建设活动及其管理", .direct, "本条例", false⟩
theorem rule_b5495c42a799_2 (e : Evidence) :
    review check_b5495c42a799_2 e = expected check_b5495c42a799_2 ↔ applies check_b5495c42a799_2 e :=
  conclusion_iff check_b5495c42a799_2 e
example : tests check_b5495c42a799_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第二条（节选）　杭州市行政区域范围内的人民调解工作适用本条例。
直接适用与事项核对
-/
def check_dffff1f9936f_2 : Rule :=
  ⟨none, "杭州市行政区域范围内的人民调解工作", .direct, "本条例", false⟩
theorem rule_dffff1f9936f_2 (e : Evidence) :
    review check_dffff1f9936f_2 e = expected check_dffff1f9936f_2 ↔ applies check_dffff1f9936f_2 e :=
  conclusion_iff check_dffff1f9936f_2 e
example : tests check_dffff1f9936f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第五十一条（节选）　法人之间、其他社会组织之间以及它们相互之间涉及民事权利义务争议的各种纠纷可参照本条例执行。
可选参照与事项核对
-/
def check_dffff1f9936f_51 : Rule :=
  ⟨none, "法人之间、其他社会组织之间以及它们相互之间涉及民事权利义务争议的各种纠纷", .optional, "本条例执行", false⟩
theorem rule_dffff1f9936f_51 (e : Evidence) :
    review check_dffff1f9936f_51 e = expected check_dffff1f9936f_51 ↔ applies check_dffff1f9936f_51 e :=
  conclusion_iff check_dffff1f9936f_51 e
example : tests check_dffff1f9936f_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第二条（节选）　杭州市行政区域内的公共场所控制吸烟监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_7fbaf7880c02_2 : Rule :=
  ⟨none, "杭州市行政区域内的公共场所控制吸烟监督管理活动", .direct, "本条例", false⟩
theorem rule_7fbaf7880c02_2 (e : Evidence) :
    review check_7fbaf7880c02_2 e = expected check_7fbaf7880c02_2 ↔ applies check_7fbaf7880c02_2 e :=
  conclusion_iff check_7fbaf7880c02_2 e
example : tests check_7fbaf7880c02_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二条（节选）　本规定适用于杭州市行政区域内的土地保护、开发、利用和管理。
直接适用与事项核对
-/
def check_05bb26118c4f_2 : Rule :=
  ⟨none, "杭州市行政区域内的土地保护、开发、利用和管理", .direct, "本规定", false⟩
theorem rule_05bb26118c4f_2 (e : Evidence) :
    review check_05bb26118c4f_2 e = expected check_05bb26118c4f_2 ↔ applies check_05bb26118c4f_2 e :=
  conclusion_iff check_05bb26118c4f_2 e
example : tests check_05bb26118c4f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第二条（节选）　本办法适用于杭州市行政区域内地名的命名、更名、使用、标志设置及其相关的管理活动。
直接适用与事项核对
-/
def check_de0b118bafec_2 : Rule :=
  ⟨none, "杭州市行政区域内地名的命名、更名、使用、标志设置及其相关的管理活动", .direct, "本办法", false⟩
theorem rule_de0b118bafec_2 (e : Evidence) :
    review check_de0b118bafec_2 e = expected check_de0b118bafec_2 ↔ applies check_de0b118bafec_2 e :=
  conclusion_iff check_de0b118bafec_2 e
example : tests check_de0b118bafec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第二条（节选）　本条例适用于杭州市市区范围内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_1b4dd39acc1e_2 : Rule :=
  ⟨none, "杭州市市区范围内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_1b4dd39acc1e_2 (e : Evidence) :
    review check_1b4dd39acc1e_2 e = expected check_1b4dd39acc1e_2 ↔ applies check_1b4dd39acc1e_2 e :=
  conclusion_iff check_1b4dd39acc1e_2 e
example : tests check_1b4dd39acc1e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第二条（节选）　影剧院、音乐厅、公园、娱乐场所等在其日常业务范围内举办的活动，不适用本规定。
排除适用与事项核对
-/
def check_0c25d030c634_2 : Rule :=
  ⟨none, "影剧院、音乐厅、公园、娱乐场所等在其日常业务范围内举办的活动", .exclude, "本规定", false⟩
theorem rule_0c25d030c634_2 (e : Evidence) :
    review check_0c25d030c634_2 e = expected check_0c25d030c634_2 ↔ applies check_0c25d030c634_2 e :=
  conclusion_iff check_0c25d030c634_2 e
example : tests check_0c25d030c634_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第二条（节选）　本市市区范围内市政公用事业特许经营及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_e7856c8760e3_2 : Rule :=
  ⟨some "本市市区范围内", "市政公用事业特许经营及其监督管理", .direct, "本条例", false⟩
theorem rule_e7856c8760e3_2 (e : Evidence) :
    review check_e7856c8760e3_2 e = expected check_e7856c8760e3_2 ↔ applies check_e7856c8760e3_2 e :=
  conclusion_iff check_e7856c8760e3_2 e
example : tests check_e7856c8760e3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第四十三条（节选）　未作约定的，适用本条例。
直接适用与事项核对
-/
def check_e7856c8760e3_43 : Rule :=
  ⟨none, "未作约定的", .direct, "本条例", false⟩
theorem rule_e7856c8760e3_43 (e : Evidence) :
    review check_e7856c8760e3_43 e = expected check_e7856c8760e3_43 ↔ applies check_e7856c8760e3_43 e :=
  conclusion_iff check_e7856c8760e3_43 e
example : tests check_e7856c8760e3_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第二条（节选）　本条例适用于本市市区内的市政设施管理。
直接适用与事项核对
-/
def check_8afb9d0ad596_2 : Rule :=
  ⟨some "本市市区内", "的市政设施管理", .direct, "本条例", false⟩
theorem rule_8afb9d0ad596_2 (e : Evidence) :
    review check_8afb9d0ad596_2 e = expected check_8afb9d0ad596_2 ↔ applies check_8afb9d0ad596_2 e :=
  conclusion_iff check_8afb9d0ad596_2 e
example : tests check_8afb9d0ad596_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第三十一条（节选）　乡（镇）非农建设使用集体所有土地涉及房屋及其附属物补偿的，参照本条例执行。
参照执行与事项核对
-/
def check_ba0a3112b7a6_31 : Rule :=
  ⟨none, "乡（镇）非农建设使用集体所有土地涉及房屋及其附属物补偿的", .byReference, "本条例执行", false⟩
theorem rule_ba0a3112b7a6_31 (e : Evidence) :
    review check_ba0a3112b7a6_31 e = expected check_ba0a3112b7a6_31 ↔ applies check_ba0a3112b7a6_31 e :=
  conclusion_iff check_ba0a3112b7a6_31 e
example : tests check_ba0a3112b7a6_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第三十三条（节选）　杭州市所辖各县（市）征地房屋补偿，可以参照本条例执行。
可选参照与事项核对
-/
def check_ba0a3112b7a6_33 : Rule :=
  ⟨none, "杭州市所辖各县（市）征地房屋补偿", .optional, "本条例执行", false⟩
theorem rule_ba0a3112b7a6_33 (e : Evidence) :
    review check_ba0a3112b7a6_33 e = expected check_ba0a3112b7a6_33 ↔ applies check_ba0a3112b7a6_33 e :=
  conclusion_iff check_ba0a3112b7a6_33 e
example : tests check_ba0a3112b7a6_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第二条（节选）　本条例适用于本市各类志愿服务组织、志愿者及其志愿服务活动。
直接适用与事项核对
-/
def check_1798c800d825_2 : Rule :=
  ⟨none, "本市各类志愿服务组织、志愿者及其志愿服务活动", .direct, "本条例", false⟩
theorem rule_1798c800d825_2 (e : Evidence) :
    review check_1798c800d825_2 e = expected check_1798c800d825_2 ↔ applies check_1798c800d825_2 e :=
  conclusion_iff check_1798c800d825_2 e
example : tests check_1798c800d825_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第二条（节选）　自然人、法人和非法人组织在本市行政区域内开展慈善活动以及与慈善有关的活动，适用本条例。
直接适用与事项核对
-/
def check_c8125479719f_2 : Rule :=
  ⟨none, "自然人、法人和非法人组织在本市行政区域内开展慈善活动以及与慈善有关的活动", .direct, "本条例", false⟩
theorem rule_c8125479719f_2 (e : Evidence) :
    review check_c8125479719f_2 e = expected check_c8125479719f_2 ↔ applies check_c8125479719f_2 e :=
  conclusion_iff check_c8125479719f_2 e
example : tests check_c8125479719f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第二条（节选）　本市市区范围内城市建成区的户外广告设施和招牌、指示牌管理适用本条例。
直接适用与事项核对
-/
def check_614877fca674_2 : Rule :=
  ⟨some "本市市区范围内", "城市建成区的户外广告设施和招牌、指示牌管理", .direct, "本条例", false⟩
theorem rule_614877fca674_2 (e : Evidence) :
    review check_614877fca674_2 e = expected check_614877fca674_2 ↔ applies check_614877fca674_2 e :=
  conclusion_iff check_614877fca674_2 e
example : tests check_614877fca674_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第四十三条（节选）　各县（市）城市建成区的户外广告设施和招牌、指示牌管理可以参照本条例执行。
可选参照与事项核对
-/
def check_614877fca674_43 : Rule :=
  ⟨none, "各县（市）城市建成区的户外广告设施和招牌、指示牌管理", .optional, "本条例执行", false⟩
theorem rule_614877fca674_43 (e : Evidence) :
    review check_614877fca674_43 e = expected check_614877fca674_43 ↔ applies check_614877fca674_43 e :=
  conclusion_iff check_614877fca674_43 e
example : tests check_614877fca674_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第四十四条（节选）　区、县（市）政府投资项目的管理，参照本条例执行。
参照执行与事项核对
-/
def check_97a4c46834ed_44 : Rule :=
  ⟨none, "区、县（市）政府投资项目的管理", .byReference, "本条例执行", false⟩
theorem rule_97a4c46834ed_44 (e : Evidence) :
    review check_97a4c46834ed_44 e = expected check_97a4c46834ed_44 ↔ applies check_97a4c46834ed_44 e :=
  conclusion_iff check_97a4c46834ed_44 e
example : tests check_97a4c46834ed_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第二十八条（节选）　公益一类事业单位运行资产的管理，参照本规定执行。
参照执行与事项核对
-/
def check_12d462e179fe_28 : Rule :=
  ⟨none, "公益一类事业单位运行资产的管理", .byReference, "本规定执行", false⟩
theorem rule_12d462e179fe_28 (e : Evidence) :
    review check_12d462e179fe_28 e = expected check_12d462e179fe_28 ↔ applies check_12d462e179fe_28 e :=
  conclusion_iff check_12d462e179fe_28 e
example : tests check_12d462e179fe_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第三条（节选）　本条例适用于杭州市行政区域内的法律援助工作。
直接适用与事项核对
-/
def check_d8f27f9cc890_3 : Rule :=
  ⟨none, "杭州市行政区域内的法律援助工作", .direct, "本条例", false⟩
theorem rule_d8f27f9cc890_3 (e : Evidence) :
    review check_d8f27f9cc890_3 e = expected check_d8f27f9cc890_3 ↔ applies check_d8f27f9cc890_3 e :=
  conclusion_iff check_d8f27f9cc890_3 e
example : tests check_d8f27f9cc890_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第二十九条（节选）　各县（市）的流动人口服务管理，可以参照本规定执行。
可选参照与事项核对
-/
def check_d2bfdacd0b66_29 : Rule :=
  ⟨none, "各县（市）的流动人口服务管理", .optional, "本规定执行", false⟩
theorem rule_d2bfdacd0b66_29 (e : Evidence) :
    review check_d2bfdacd0b66_29 e = expected check_d2bfdacd0b66_29 ↔ applies check_d2bfdacd0b66_29 e :=
  conclusion_iff check_d2bfdacd0b66_29 e
example : tests check_d2bfdacd0b66_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第二条（节选）　淳安特别生态功能区的规划、保护、发展以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_a1529ebaba4b_2 : Rule :=
  ⟨none, "淳安特别生态功能区的规划、保护、发展以及相关管理活动", .direct, "本条例", false⟩
theorem rule_a1529ebaba4b_2 (e : Evidence) :
    review check_a1529ebaba4b_2 e = expected check_a1529ebaba4b_2 ↔ applies check_a1529ebaba4b_2 e :=
  conclusion_iff check_a1529ebaba4b_2 e
example : tests check_a1529ebaba4b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第二条（节选）　千岛湖配水供水工程的建设、工程设施的运行和维护、水质保障、水量调配供应及其相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_85b8c9d86de7_2 : Rule :=
  ⟨none, "千岛湖配水供水工程的建设、工程设施的运行和维护、水质保障、水量调配供应及其相关管理活动", .direct, "本条例", false⟩
theorem rule_85b8c9d86de7_2 (e : Evidence) :
    review check_85b8c9d86de7_2 e = expected check_85b8c9d86de7_2 ↔ applies check_85b8c9d86de7_2 e :=
  conclusion_iff check_85b8c9d86de7_2 e
example : tests check_85b8c9d86de7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第二条（节选）　湘湖度假区的保护、建设以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_88206e577cde_2 : Rule :=
  ⟨none, "湘湖度假区的保护、建设以及相关管理活动", .direct, "本条例", false⟩
theorem rule_88206e577cde_2 (e : Evidence) :
    review check_88206e577cde_2 e = expected check_88206e577cde_2 ↔ applies check_88206e577cde_2 e :=
  conclusion_iff check_88206e577cde_2 e
example : tests check_88206e577cde_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二条（节选）　本条例适用于西湖水域及其沿岸的保护和管理。
直接适用与事项核对
-/
def check_e397102dc86f_2 : Rule :=
  ⟨none, "西湖水域及其沿岸的保护和管理", .direct, "本条例", false⟩
theorem rule_e397102dc86f_2 (e : Evidence) :
    review check_e397102dc86f_2 e = expected check_e397102dc86f_2 ↔ applies check_e397102dc86f_2 e :=
  conclusion_iff check_e397102dc86f_2 e
example : tests check_e397102dc86f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第二条（节选）　杭州老字号的认定、传承、发展以及相关的管理活动，适用本条例。
直接适用与事项核对
-/
def check_c161619ed6b6_2 : Rule :=
  ⟨none, "杭州老字号的认定、传承、发展以及相关的管理活动", .direct, "本条例", false⟩
theorem rule_c161619ed6b6_2 (e : Evidence) :
    review check_c161619ed6b6_2 e = expected check_c161619ed6b6_2 ↔ applies check_c161619ed6b6_2 e :=
  conclusion_iff check_c161619ed6b6_2 e
example : tests check_c161619ed6b6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第三十六条（节选）　本市行政区域内的中华老字号、浙江老字号的传承、发展可以参照本条例的规定执行。
可选参照与事项核对
-/
def check_c161619ed6b6_36 : Rule :=
  ⟨some "本市行政区域内", "的中华老字号、浙江老字号的传承、发展", .optional, "本条例的规定执行", false⟩
theorem rule_c161619ed6b6_36 (e : Evidence) :
    review check_c161619ed6b6_36 e = expected check_c161619ed6b6_36 ↔ applies check_c161619ed6b6_36 e :=
  conclusion_iff check_c161619ed6b6_36 e
example : tests check_c161619ed6b6_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第二条（节选）　钱塘新区的规划、建设、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_00a0a3d1088b_2 : Rule :=
  ⟨none, "钱塘新区的规划、建设、管理等活动", .direct, "本条例", false⟩
theorem rule_00a0a3d1088b_2 (e : Evidence) :
    review check_00a0a3d1088b_2 e = expected check_00a0a3d1088b_2 ↔ applies check_00a0a3d1088b_2 e :=
  conclusion_iff check_00a0a3d1088b_2 e
example : tests check_00a0a3d1088b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二条（节选）　市人民政府根据高新技术产业发展需要划定的特定区域，其科技创新、产业发展和服务保障等相关活动，参照本条例执行。
参照执行与事项核对
-/
def check_d85438399aa2_2 : Rule :=
  ⟨none, "市人民政府根据高新技术产业发展需要划定的特定区域，其科技创新、产业发展和服务保障等相关活动", .byReference, "本条例执行", false⟩
theorem rule_d85438399aa2_2 (e : Evidence) :
    review check_d85438399aa2_2 e = expected check_d85438399aa2_2 ↔ applies check_d85438399aa2_2 e :=
  conclusion_iff check_d85438399aa2_2 e
example : tests check_d85438399aa2_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
