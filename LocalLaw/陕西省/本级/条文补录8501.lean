import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第三十二条（节选）　国务院公布的在陕西省境内的其他革命遗址的保护管理，参照本条例规定执行。
参照执行与事项核对
-/
def check_da67c7d32c61_32 : Rule :=
  ⟨none, "国务院公布的在陕西省境内的其他革命遗址的保护管理", .byReference, "本条例规定执行", false⟩
theorem rule_da67c7d32c61_32 (e : Evidence) :
    review check_da67c7d32c61_32 e = expected check_da67c7d32c61_32 ↔ applies check_da67c7d32c61_32 e :=
  conclusion_iff check_da67c7d32c61_32 e
example : tests check_da67c7d32c61_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第二条（节选）　本条例适用于本省企业、事业单位中的在职专业技术人员。
直接适用与事项核对
-/
def check_83f1a18ed8b6_2 : Rule :=
  ⟨none, "本省企业、事业单位中的在职专业技术人员", .direct, "本条例", false⟩
theorem rule_83f1a18ed8b6_2 (e : Evidence) :
    review check_83f1a18ed8b6_2 e = expected check_83f1a18ed8b6_2 ↔ applies check_83f1a18ed8b6_2 e :=
  conclusion_iff check_83f1a18ed8b6_2 e
example : tests check_83f1a18ed8b6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第二条（节选）　本条例适用于在本省行政区域内从事生产、经营活动的个体工商户和私营企业。
直接适用与事项核对
-/
def check_2b3f3302ce0d_2 : Rule :=
  ⟨some "在本省行政区域内", "从事生产、经营活动的个体工商户和私营企业", .direct, "本条例", false⟩
theorem rule_2b3f3302ce0d_2 (e : Evidence) :
    review check_2b3f3302ce0d_2 e = expected check_2b3f3302ce0d_2 ↔ applies check_2b3f3302ce0d_2 e :=
  conclusion_iff check_2b3f3302ce0d_2 e
example : tests check_2b3f3302ce0d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二条（节选）　本省境内中小学的校园校产、教学环境、教学秩序和教师学生人身安全的保护，适用本条例。
直接适用与事项核对
-/
def check_4ad3348aae31_2 : Rule :=
  ⟨none, "本省境内中小学的校园校产、教学环境、教学秩序和教师学生人身安全的保护", .direct, "本条例", false⟩
theorem rule_4ad3348aae31_2 (e : Evidence) :
    review check_4ad3348aae31_2 e = expected check_4ad3348aae31_2 ↔ applies check_4ad3348aae31_2 e :=
  conclusion_iff check_4ad3348aae31_2 e
example : tests check_4ad3348aae31_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十八条（节选）　职业中学、盲聋哑学校和幼儿园的保护参照本条例执行。
参照执行与事项核对
-/
def check_4ad3348aae31_28 : Rule :=
  ⟨none, "职业中学、盲聋哑学校和幼儿园的保护", .byReference, "本条例执行", false⟩
theorem rule_4ad3348aae31_28 (e : Evidence) :
    review check_4ad3348aae31_28 e = expected check_4ad3348aae31_28 ↔ applies check_4ad3348aae31_28 e :=
  conclusion_iff check_4ad3348aae31_28 e
example : tests check_4ad3348aae31_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第三条（节选）　省人民代表大会常务委员会任免省人民代表大会常务委员会、省人民代表大会专门委员会、省人民政府、省监察委员会和省高级人民法院、省人民检察院有关人员，适用本办法。
直接适用与事项核对
-/
def check_c57462ae784f_3 : Rule :=
  ⟨none, "省人民代表大会常务委员会任免省人民代表大会常务委员会、省人民代表大会专门委员会、省人民政府、省监察委员会和省高级人民法院、省人民检察院有关人员", .direct, "本办法", false⟩
theorem rule_c57462ae784f_3 (e : Evidence) :
    review check_c57462ae784f_3 e = expected check_c57462ae784f_3 ↔ applies check_c57462ae784f_3 e :=
  conclusion_iff check_c57462ae784f_3 e
example : tests check_c57462ae784f_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第二条（节选）　省人民代表大会常务委员会讨论、决定本省行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设以及关系改革发展稳定大局、群众切身利益和社会普遍关注的重大事项，适用本规定。
直接适用与事项核对
-/
def check_27f331869016_2 : Rule :=
  ⟨none, "省人民代表大会常务委员会讨论、决定本省行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设以及关系改革发展稳定大局、群众切身利益和社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_27f331869016_2 (e : Evidence) :
    review check_27f331869016_2 e = expected check_27f331869016_2 ↔ applies check_27f331869016_2 e :=
  conclusion_iff check_27f331869016_2 e
example : tests check_27f331869016_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第十七条（节选）　本省设区的市、县（市、区）人民代表大会常务委员会讨论、决定重大事项，可参照本规定执行。
可选参照与事项核对
-/
def check_27f331869016_17 : Rule :=
  ⟨none, "本省设区的市、县（市、区）人民代表大会常务委员会讨论、决定重大事项", .optional, "本规定执行", false⟩
theorem rule_27f331869016_17 (e : Evidence) :
    review check_27f331869016_17 e = expected check_27f331869016_17 ↔ applies check_27f331869016_17 e :=
  conclusion_iff check_27f331869016_17 e
example : tests check_27f331869016_17 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第四十四条（节选）　本省国家机关、事业单位、社会团体和与之建立劳动合同关系的劳动者,民办非企业单位和与之形成劳动关系的劳动者,其有关工资支付事项,参照本条例执行。
参照执行与事项核对
-/
def check_0abbfd823baa_44 : Rule :=
  ⟨none, "本省国家机关、事业单位、社会团体和与之建立劳动合同关系的劳动者,民办非企业单位和与之形成劳动关系的劳动者,其有关工资支付事项,", .byReference, "本条例执行", false⟩
theorem rule_0abbfd823baa_44 (e : Evidence) :
    review check_0abbfd823baa_44 e = expected check_0abbfd823baa_44 ↔ applies check_0abbfd823baa_44 e :=
  conclusion_iff check_0abbfd823baa_44 e
example : tests check_0abbfd823baa_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第五十三条（节选）　民办非企业单位、实行企业化管理的事业单位等开展工资集体协商，可以参照本条例执行。
可选参照与事项核对
-/
def check_99a20e2e8c05_53 : Rule :=
  ⟨none, "民办非企业单位、实行企业化管理的事业单位等开展工资集体协商", .optional, "本条例执行", false⟩
theorem rule_99a20e2e8c05_53 (e : Evidence) :
    review check_99a20e2e8c05_53 e = expected check_99a20e2e8c05_53 ↔ applies check_99a20e2e8c05_53 e :=
  conclusion_iff check_99a20e2e8c05_53 e
example : tests check_99a20e2e8c05_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第三十二条（节选）　实行企业化管理的事业单位与职工一方进行集体协商、签订集体合同，以及签订行业性、区域性集体合同，参照本条例执行。
参照执行与事项核对
-/
def check_2ad3164c83ee_32 : Rule :=
  ⟨none, "实行企业化管理的事业单位与职工一方进行集体协商、签订集体合同，以及签订行业性、区域性集体合同", .byReference, "本条例执行", false⟩
theorem rule_2ad3164c83ee_32 (e : Evidence) :
    review check_2ad3164c83ee_32 e = expected check_2ad3164c83ee_32 ↔ applies check_2ad3164c83ee_32 e :=
  conclusion_iff check_2ad3164c83ee_32 e
example : tests check_2ad3164c83ee_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十九条（节选）　企业或者其他单位建设、养护、管理专为或者主要为本企业或者本单位提供运输服务的专用公路，不适用本条例。
排除适用与事项核对
-/
def check_d932bb9df816_69 : Rule :=
  ⟨none, "企业或者其他单位建设、养护、管理专为或者主要为本企业或者本单位提供运输服务的专用公路", .exclude, "本条例", false⟩
theorem rule_d932bb9df816_69 (e : Evidence) :
    review check_d932bb9df816_69 e = expected check_d932bb9df816_69 ↔ applies check_d932bb9df816_69 e :=
  conclusion_iff check_d932bb9df816_69 e
example : tests check_d932bb9df816_69 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第二条（节选）　华山风景名胜区的规划、建设、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_c4b4f35d218b_2 : Rule :=
  ⟨none, "华山风景名胜区的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_c4b4f35d218b_2 (e : Evidence) :
    review check_c4b4f35d218b_2 e = expected check_c4b4f35d218b_2 ↔ applies check_c4b4f35d218b_2 e :=
  conclusion_iff check_c4b4f35d218b_2 e
example : tests check_c4b4f35d218b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第五十二条（节选）　在诉讼活动外，司法鉴定机构和司法鉴定人开展法医类鉴定、物证类鉴定、声像资料鉴定、环境损害鉴定，以及国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项的活动，参照本条例执行。
参照执行与事项核对
-/
def check_081fce7e2528_52 : Rule :=
  ⟨none, "在诉讼活动外，司法鉴定机构和司法鉴定人开展法医类鉴定、物证类鉴定、声像资料鉴定、环境损害鉴定，以及国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项的活动", .byReference, "本条例执行", false⟩
theorem rule_081fce7e2528_52 (e : Evidence) :
    review check_081fce7e2528_52 e = expected check_081fce7e2528_52 ↔ applies check_081fce7e2528_52 e :=
  conclusion_iff check_081fce7e2528_52 e
example : tests check_081fce7e2528_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第五十二条（节选）　乡镇人民代表大会监督乡镇人民政府国有资产管理情况的，可以参照本条例执行。
可选参照与事项核对
-/
def check_b507347d699a_52 : Rule :=
  ⟨none, "乡镇人民代表大会监督乡镇人民政府国有资产管理情况的", .optional, "本条例执行", false⟩
theorem rule_b507347d699a_52 (e : Evidence) :
    review check_b507347d699a_52 e = expected check_b507347d699a_52 ↔ applies check_b507347d699a_52 e :=
  conclusion_iff check_b507347d699a_52 e
example : tests check_b507347d699a_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二条（节选）　本省国家建设项目的审计监督工作，适用本条例。
直接适用与事项核对
-/
def check_17f1625481ff_2 : Rule :=
  ⟨none, "本省国家建设项目的审计监督工作", .direct, "本条例", false⟩
theorem rule_17f1625481ff_2 (e : Evidence) :
    review check_17f1625481ff_2 e = expected check_17f1625481ff_2 ↔ applies check_17f1625481ff_2 e :=
  conclusion_iff check_17f1625481ff_2 e
example : tests check_17f1625481ff_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五十八条（节选）　省人民代表大会及其常务委员会作出的法规性决定，适用本条例有关规定。
直接适用与事项核对
-/
def check_83bf6fcfef56_58 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例有关规定", true⟩
theorem rule_83bf6fcfef56_58 (e : Evidence) :
    review check_83bf6fcfef56_58 e = expected check_83bf6fcfef56_58 ↔ applies check_83bf6fcfef56_58 e :=
  conclusion_iff check_83bf6fcfef56_58 e
example : tests check_83bf6fcfef56_58 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二条（节选）　本条例适用于本省城市规划区内公共空间的规划、建设、使用和管理。
直接适用与事项核对
-/
def check_36bb073df22f_2 : Rule :=
  ⟨some "本省城市规划区内", "公共空间的规划、建设、使用和管理", .direct, "本条例", false⟩
theorem rule_36bb073df22f_2 (e : Evidence) :
    review check_36bb073df22f_2 e = expected check_36bb073df22f_2 ↔ applies check_36bb073df22f_2 e :=
  conclusion_iff check_36bb073df22f_2 e
example : tests check_36bb073df22f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四十八条（节选）　县人民政府所在地的镇、重点镇公共空间的规划、建设、使用和管理活动，参照本条例执行。
参照执行与事项核对
-/
def check_36bb073df22f_48 : Rule :=
  ⟨none, "县人民政府所在地的镇、重点镇公共空间的规划、建设、使用和管理活动", .byReference, "本条例执行", false⟩
theorem rule_36bb073df22f_48 (e : Evidence) :
    review check_36bb073df22f_48 e = expected check_36bb073df22f_48 ↔ applies check_36bb073df22f_48 e :=
  conclusion_iff check_36bb073df22f_48 e
example : tests check_36bb073df22f_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二条（节选）　本条例适用于本省城市规划区内地下管线的规划、建设、维护、保护以及监督管理。
直接适用与事项核对
-/
def check_9243aba48f93_2 : Rule :=
  ⟨some "本省城市规划区内", "地下管线的规划、建设、维护、保护以及监督管理", .direct, "本条例", false⟩
theorem rule_9243aba48f93_2 (e : Evidence) :
    review check_9243aba48f93_2 e = expected check_9243aba48f93_2 ↔ applies check_9243aba48f93_2 e :=
  conclusion_iff check_9243aba48f93_2 e
example : tests check_9243aba48f93_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第二条（节选）　本条例适用于市、县（区）人民政府所在地的城市建成区和开发区、科技园区、工矿区及其他实行城市化管理的地区。
直接适用与事项核对
-/
def check_2e08932e9c88_2 : Rule :=
  ⟨none, "市、县（区）人民政府所在地的城市建成区和开发区、科技园区、工矿区及其他实行城市化管理的地区", .direct, "本条例", false⟩
theorem rule_2e08932e9c88_2 (e : Evidence) :
    review check_2e08932e9c88_2 e = expected check_2e08932e9c88_2 ↔ applies check_2e08932e9c88_2 e :=
  conclusion_iff check_2e08932e9c88_2 e
example : tests check_2e08932e9c88_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四十七条（节选）　乡镇市政公用设施的管理参照本条例执行。
参照执行与事项核对
-/
def check_791e915abcf8_47 : Rule :=
  ⟨none, "乡镇市政公用设施的管理", .byReference, "本条例执行", false⟩
theorem rule_791e915abcf8_47 (e : Evidence) :
    review check_791e915abcf8_47 e = expected check_791e915abcf8_47 ↔ applies check_791e915abcf8_47 e :=
  conclusion_iff check_791e915abcf8_47 e
example : tests check_791e915abcf8_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第二条（节选）　本条例适用于本省城镇规划区范围内绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_71781dd3b785_2 : Rule :=
  ⟨none, "本省城镇规划区范围内绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_71781dd3b785_2 (e : Evidence) :
    review check_71781dd3b785_2 e = expected check_71781dd3b785_2 ↔ applies check_71781dd3b785_2 e :=
  conclusion_iff check_71781dd3b785_2 e
example : tests check_71781dd3b785_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二条（节选）　户籍在本省的公民在本省行政区域外见义勇为的，其奖励和保护参照本条例执行。
参照执行与事项核对
-/
def check_4ca281ff9f8d_2 : Rule :=
  ⟨none, "户籍在本省的公民在本省行政区域外见义勇为的，其奖励和保护", .byReference, "本条例执行", false⟩
theorem rule_4ca281ff9f8d_2 (e : Evidence) :
    review check_4ca281ff9f8d_2 e = expected check_4ca281ff9f8d_2 ↔ applies check_4ca281ff9f8d_2 e :=
  conclusion_iff check_4ca281ff9f8d_2 e
example : tests check_4ca281ff9f8d_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第三十六条（节选）　对见义勇为群体的奖励和保护参照本条例执行。
参照执行与事项核对
-/
def check_4ca281ff9f8d_36 : Rule :=
  ⟨none, "对见义勇为群体的奖励和保护", .byReference, "本条例执行", false⟩
theorem rule_4ca281ff9f8d_36 (e : Evidence) :
    review check_4ca281ff9f8d_36 e = expected check_4ca281ff9f8d_36 ↔ applies check_4ca281ff9f8d_36 e :=
  conclusion_iff check_4ca281ff9f8d_36 e
example : tests check_4ca281ff9f8d_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第五十五条（节选）　国有农场、林场、牧场、渔场等企业中实行承包租赁经营、从事农业生产经营或者服务的职工，兴办农民专业合作社适用本办法。
直接适用与事项核对
-/
def check_b9076149f48b_55 : Rule :=
  ⟨none, "国有农场、林场、牧场、渔场等企业中实行承包租赁经营、从事农业生产经营或者服务的职工，兴办农民专业合作社", .direct, "本办法", false⟩
theorem rule_b9076149f48b_55 (e : Evidence) :
    review check_b9076149f48b_55 e = expected check_b9076149f48b_55 ↔ applies check_b9076149f48b_55 e :=
  conclusion_iff check_b9076149f48b_55 e
example : tests check_b9076149f48b_55 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第二条（节选）　本省各级人民代表大会常务委员会行使监督职权的程序适用本办法。
直接适用与事项核对
-/
def check_221747cf4789_2 : Rule :=
  ⟨none, "本省各级人民代表大会常务委员会行使监督职权的程序", .direct, "本办法", false⟩
theorem rule_221747cf4789_2 (e : Evidence) :
    review check_221747cf4789_2 e = expected check_221747cf4789_2 ↔ applies check_221747cf4789_2 e :=
  conclusion_iff check_221747cf4789_2 e
example : tests check_221747cf4789_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第三条（节选）　国家通用语言文字在本省行政区域内的使用、管理和监督，适用本办法。
直接适用与事项核对
-/
def check_c41f018e438d_3 : Rule :=
  ⟨none, "国家通用语言文字在本省行政区域内的使用、管理和监督", .direct, "本办法", false⟩
theorem rule_c41f018e438d_3 (e : Evidence) :
    review check_c41f018e438d_3 e = expected check_c41f018e438d_3 ↔ applies check_c41f018e438d_3 e :=
  conclusion_iff check_c41f018e438d_3 e
example : tests check_c41f018e438d_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二条（节选）　自然人、法人和其他组织在本省行政区域内开展慈善活动以及与慈善有关的活动，适用本办法。
直接适用与事项核对
-/
def check_ede803ddb212_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本省行政区域内开展慈善活动以及与慈善有关的活动", .direct, "本办法", false⟩
theorem rule_ede803ddb212_2 (e : Evidence) :
    review check_ede803ddb212_2 e = expected check_ede803ddb212_2 ↔ applies check_ede803ddb212_2 e :=
  conclusion_iff check_ede803ddb212_2 e
example : tests check_ede803ddb212_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第四十五条（节选）　城市街道办事处所辖的村，适用本办法。
直接适用与事项核对
-/
def check_30bb1f1dd100_45 : Rule :=
  ⟨none, "城市街道办事处所辖的村", .direct, "本办法", false⟩
theorem rule_30bb1f1dd100_45 (e : Evidence) :
    review check_30bb1f1dd100_45 e = expected check_30bb1f1dd100_45 ↔ applies check_30bb1f1dd100_45 e :=
  conclusion_iff check_30bb1f1dd100_45 e
example : tests check_30bb1f1dd100_45 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第二条（节选）　本省促进民营经济发展工作，适用本办法。
直接适用与事项核对
-/
def check_5824505e4a11_2 : Rule :=
  ⟨none, "本省促进民营经济发展工作", .direct, "本办法", false⟩
theorem rule_5824505e4a11_2 (e : Evidence) :
    review check_5824505e4a11_2 e = expected check_5824505e4a11_2 ↔ applies check_5824505e4a11_2 e :=
  conclusion_iff check_5824505e4a11_2 e
example : tests check_5824505e4a11_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第二条（节选）　本省延安革命旧址的保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_d3a5f625d69f_2 : Rule :=
  ⟨none, "本省延安革命旧址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_d3a5f625d69f_2 (e : Evidence) :
    review check_d3a5f625d69f_2 e = expected check_d3a5f625d69f_2 ↔ applies check_d3a5f625d69f_2 e :=
  conclusion_iff check_d3a5f625d69f_2 e
example : tests check_d3a5f625d69f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十九条（节选）　本省行政区域内其他革命旧址的保护、管理和利用，参照本条例规定执行。
参照执行与事项核对
-/
def check_d3a5f625d69f_39 : Rule :=
  ⟨some "本省行政区域内", "其他革命旧址的保护、管理和利用", .byReference, "本条例规定执行", false⟩
theorem rule_d3a5f625d69f_39 (e : Evidence) :
    review check_d3a5f625d69f_39 e = expected check_d3a5f625d69f_39 ↔ applies check_d3a5f625d69f_39 e :=
  conclusion_iff check_d3a5f625d69f_39 e
example : tests check_d3a5f625d69f_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二条（节选）　本条例适用于在本省行政区域内开展或者发起的志愿服务活动。
直接适用与事项核对
-/
def check_9a8640773da2_2 : Rule :=
  ⟨some "在本省行政区域内", "开展或者发起的志愿服务活动", .direct, "本条例", false⟩
theorem rule_9a8640773da2_2 (e : Evidence) :
    review check_9a8640773da2_2 e = expected check_9a8640773da2_2 ↔ applies check_9a8640773da2_2 e :=
  conclusion_iff check_9a8640773da2_2 e
example : tests check_9a8640773da2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第三十八条（节选）　各级机关直属的公益一类事业单位运行保障工作参照本条例执行。
参照执行与事项核对
-/
def check_c400b3f14503_38 : Rule :=
  ⟨none, "各级机关直属的公益一类事业单位运行保障工作", .byReference, "本条例执行", false⟩
theorem rule_c400b3f14503_38 (e : Evidence) :
    review check_c400b3f14503_38 e = expected check_c400b3f14503_38 ↔ applies check_c400b3f14503_38 e :=
  conclusion_iff check_c400b3f14503_38 e
example : tests check_c400b3f14503_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第四十六条（节选）　〔援用规定〕城市街道办事处所辖的村，适用本办法。
直接适用与事项核对
-/
def check_9aa1d2537adf_46 : Rule :=
  ⟨none, "〔援用规定〕城市街道办事处所辖的村", .direct, "本办法", false⟩
theorem rule_9aa1d2537adf_46 (e : Evidence) :
    review check_9aa1d2537adf_46 e = expected check_9aa1d2537adf_46 ↔ applies check_9aa1d2537adf_46 e :=
  conclusion_iff check_9aa1d2537adf_46 e
example : tests check_9aa1d2537adf_46 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第二十三条（节选）　设区的市和街道的民生实事项目的征集提出、审议票决（荐）、实施监督等工作，参照本规定执行。
参照执行与事项核对
-/
def check_5eb254539494_23 : Rule :=
  ⟨none, "设区的市和街道的民生实事项目的征集提出、审议票决（荐）、实施监督等工作", .byReference, "本规定执行", false⟩
theorem rule_5eb254539494_23 (e : Evidence) :
    review check_5eb254539494_23 e = expected check_5eb254539494_23 ↔ applies check_5eb254539494_23 e :=
  conclusion_iff check_5eb254539494_23 e
example : tests check_5eb254539494_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第四十三条（节选）　拖拉机、农用车，以行驶证核定的总质量为限定标准，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_11747e6df200_43 : Rule :=
  ⟨none, "拖拉机、农用车，以行驶证核定的总质量为限定标准", .byReference, "本条例的有关规定执行", true⟩
theorem rule_11747e6df200_43 (e : Evidence) :
    review check_11747e6df200_43 e = expected check_11747e6df200_43 ↔ applies check_11747e6df200_43 e :=
  conclusion_iff check_11747e6df200_43 e
example : tests check_11747e6df200_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第八十二条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_79513a30ca8f_82 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_79513a30ca8f_82 (e : Evidence) :
    review check_79513a30ca8f_82 e = expected check_79513a30ca8f_82 ↔ applies check_79513a30ca8f_82 e :=
  conclusion_iff check_79513a30ca8f_82 e
example : tests check_79513a30ca8f_82 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第二十六条（节选）　本省生态环境主管部门和其他有关部门所属环境监测机构，开展生态环境监测的，参照本规定执行。
参照执行与事项核对
-/
def check_459b02bc5b9d_26 : Rule :=
  ⟨none, "本省生态环境主管部门和其他有关部门所属环境监测机构，开展生态环境监测的", .byReference, "本规定执行", false⟩
theorem rule_459b02bc5b9d_26 (e : Evidence) :
    review check_459b02bc5b9d_26 e = expected check_459b02bc5b9d_26 ↔ applies check_459b02bc5b9d_26 e :=
  conclusion_iff check_459b02bc5b9d_26 e
example : tests check_459b02bc5b9d_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第三条（节选）　本条例适用于石峁遗址保护区划内的文物保护、考古发掘、科学研究、展示利用、参观游览和生产建设等活动。
直接适用与事项核对
-/
def check_e26d9d33de57_3 : Rule :=
  ⟨none, "石峁遗址保护区划内的文物保护、考古发掘、科学研究、展示利用、参观游览和生产建设等活动", .direct, "本条例", false⟩
theorem rule_e26d9d33de57_3 (e : Evidence) :
    review check_e26d9d33de57_3 e = expected check_e26d9d33de57_3 ↔ applies check_e26d9d33de57_3 e :=
  conclusion_iff check_e26d9d33de57_3 e
example : tests check_e26d9d33de57_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第六十四条（节选）　地下水资源的勘查，适用本条例。
直接适用与事项核对
-/
def check_eca64a133a9b_64 : Rule :=
  ⟨none, "地下水资源的勘查", .direct, "本条例", false⟩
theorem rule_eca64a133a9b_64 (e : Evidence) :
    review check_eca64a133a9b_64 e = expected check_eca64a133a9b_64 ↔ applies check_eca64a133a9b_64 e :=
  conclusion_iff check_eca64a133a9b_64 e
example : tests check_eca64a133a9b_64 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第二条（节选）　秦始皇陵保护区域内的文物保护和旅游开发、参观游览、生产生活及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_b8971c3d0208_2 : Rule :=
  ⟨none, "秦始皇陵保护区域内的文物保护和旅游开发、参观游览、生产生活及其监督管理活动", .direct, "本条例", false⟩
theorem rule_b8971c3d0208_2 (e : Evidence) :
    review check_b8971c3d0208_2 e = expected check_b8971c3d0208_2 ↔ applies check_b8971c3d0208_2 e :=
  conclusion_iff check_b8971c3d0208_2 e
example : tests check_b8971c3d0208_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第四十四条（节选）　本省行政区域内其他地方剧种的保护传承发展，参照本条例执行。
参照执行与事项核对
-/
def check_e4bf013a2fbe_44 : Rule :=
  ⟨some "本省行政区域内", "其他地方剧种的保护传承发展", .byReference, "本条例执行", false⟩
theorem rule_e4bf013a2fbe_44 (e : Evidence) :
    review check_e4bf013a2fbe_44 e = expected check_e4bf013a2fbe_44 ↔ applies check_e4bf013a2fbe_44 e :=
  conclusion_iff check_e4bf013a2fbe_44 e
example : tests check_e4bf013a2fbe_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第二条（节选）　本省行政区域节约用水及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_d0ebfe740a93_2 : Rule :=
  ⟨none, "本省行政区域节约用水及其监督管理活动", .direct, "本条例", false⟩
theorem rule_d0ebfe740a93_2 (e : Evidence) :
    review check_d0ebfe740a93_2 e = expected check_d0ebfe740a93_2 ↔ applies check_d0ebfe740a93_2 e :=
  conclusion_iff check_d0ebfe740a93_2 e
example : tests check_d0ebfe740a93_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第四十七条（节选）　审判机关、检察机关和司法行政机关辅警的招聘、使用、保障、管理和监督等工作，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_e4fbd3fe73ca_47 : Rule :=
  ⟨none, "审判机关、检察机关和司法行政机关辅警的招聘、使用、保障、管理和监督等工作", .byReference, "本条例有关规定执行", true⟩
theorem rule_e4fbd3fe73ca_47 (e : Evidence) :
    review check_e4fbd3fe73ca_47 e = expected check_e4fbd3fe73ca_47 ↔ applies check_e4fbd3fe73ca_47 e :=
  conclusion_iff check_e4fbd3fe73ca_47 e
example : tests check_e4fbd3fe73ca_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第三条（节选）　黄帝陵的保护、管理和文化传承利用等活动适用本条例。
直接适用与事项核对
-/
def check_8a1329c7f4f4_3 : Rule :=
  ⟨none, "黄帝陵的保护、管理和文化传承利用等活动", .direct, "本条例", false⟩
theorem rule_8a1329c7f4f4_3 (e : Evidence) :
    review check_8a1329c7f4f4_3 e = expected check_8a1329c7f4f4_3 ↔ applies check_8a1329c7f4f4_3 e :=
  conclusion_iff check_8a1329c7f4f4_3 e
example : tests check_8a1329c7f4f4_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
