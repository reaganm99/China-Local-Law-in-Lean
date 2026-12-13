import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第二十三条（节选）　各区县人大常委会讨论、决定重大事项，可以参照本规定执行。
可选参照与事项核对
-/
def check_a7862a613140_23 : Rule :=
  ⟨none, "各区县人大常委会讨论、决定重大事项", .optional, "本规定执行", false⟩
theorem rule_a7862a613140_23 (e : Evidence) :
    review check_a7862a613140_23 e = expected check_a7862a613140_23 ↔ applies check_a7862a613140_23 e :=
  conclusion_iff check_a7862a613140_23 e
example : tests check_a7862a613140_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六十七条（节选）　建立职工代表大会制度或者职工大会制度的事业单位参照本条例执行。
参照执行与事项核对
-/
def check_441b8cf717e2_67 : Rule :=
  ⟨none, "建立职工代表大会制度或者职工大会制度的事业单位", .byReference, "本条例执行", false⟩
theorem rule_441b8cf717e2_67 (e : Evidence) :
    review check_441b8cf717e2_67 e = expected check_441b8cf717e2_67 ↔ applies check_441b8cf717e2_67 e :=
  conclusion_iff check_441b8cf717e2_67 e
example : tests check_441b8cf717e2_67 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第二条（节选）　凡本市行政区域内的乡镇企业适用本规定。
直接适用与事项核对
-/
def check_e36ff1fd41be_2 : Rule :=
  ⟨none, "凡本市行政区域内的乡镇企业", .direct, "本规定", false⟩
theorem rule_e36ff1fd41be_2 (e : Evidence) :
    review check_e36ff1fd41be_2 e = expected check_e36ff1fd41be_2 ↔ applies check_e36ff1fd41be_2 e :=
  conclusion_iff check_e36ff1fd41be_2 e
example : tests check_e36ff1fd41be_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第十四条（节选）　各县（市）及历城区的其他乡镇可参照本规定执行。
可选参照与事项核对
-/
def check_b2e6a5198328_14 : Rule :=
  ⟨none, "各县（市）及历城区的其他乡镇", .optional, "本规定执行", false⟩
theorem rule_b2e6a5198328_14 (e : Evidence) :
    review check_b2e6a5198328_14 e = expected check_b2e6a5198328_14 ↔ applies check_b2e6a5198328_14 e :=
  conclusion_iff check_b2e6a5198328_14 e
example : tests check_b2e6a5198328_14 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第三十二条（节选）　供电、供水、供暖、供气、公共交通等公用事业单位预付卡经营活动及其监督管理，不适用本条例。
排除适用与事项核对
-/
def check_d69e5555fb81_32 : Rule :=
  ⟨none, "供电、供水、供暖、供气、公共交通等公用事业单位预付卡经营活动及其监督管理", .exclude, "本条例", false⟩
theorem rule_d69e5555fb81_32 (e : Evidence) :
    review check_d69e5555fb81_32 e = expected check_d69e5555fb81_32 ↔ applies check_d69e5555fb81_32 e :=
  conclusion_iff check_d69e5555fb81_32 e
example : tests check_d69e5555fb81_32 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二条（节选）　本市行政区域内泉水补给区、汇集出露区和名泉泉池、泉渠及其人文景观的保护适用本条例。
直接适用与事项核对
-/
def check_c423a8a4710f_2 : Rule :=
  ⟨some "本市行政区域内", "泉水补给区、汇集出露区和名泉泉池、泉渠及其人文景观的保护", .direct, "本条例", false⟩
theorem rule_c423a8a4710f_2 (e : Evidence) :
    review check_c423a8a4710f_2 e = expected check_c423a8a4710f_2 ↔ applies check_c423a8a4710f_2 e :=
  conclusion_iff check_c423a8a4710f_2 e
example : tests check_c423a8a4710f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_c6e29f0666d5_67 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_c6e29f0666d5_67 (e : Evidence) :
    review check_c6e29f0666d5_67 e = expected check_c6e29f0666d5_67 ↔ applies check_c6e29f0666d5_67 e :=
  conclusion_iff check_c6e29f0666d5_67 e
example : tests check_c6e29f0666d5_67 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二条（节选）　本办法适用于本市市区内的国办各类中小学校（含职业高中、职业中专、中等专业学校、特殊教育学校）校舍、场地及其周边环境的管理。
直接适用与事项核对
-/
def check_321077a1d650_2 : Rule :=
  ⟨some "本市市区内", "的国办各类中小学校（含职业高中、职业中专、中等专业学校、特殊教育学校）校舍、场地及其周边环境的管理", .direct, "本办法", false⟩
theorem rule_321077a1d650_2 (e : Evidence) :
    review check_321077a1d650_2 e = expected check_321077a1d650_2 ↔ applies check_321077a1d650_2 e :=
  conclusion_iff check_321077a1d650_2 e
example : tests check_321077a1d650_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十七条（节选）　各县（市）国办的中小学校校舍、场地的管理，可以参照本办法执行。
可选参照与事项核对
-/
def check_321077a1d650_27 : Rule :=
  ⟨none, "各县（市）国办的中小学校校舍、场地的管理", .optional, "本办法执行", false⟩
theorem rule_321077a1d650_27 (e : Evidence) :
    review check_321077a1d650_27 e = expected check_321077a1d650_27 ↔ applies check_321077a1d650_27 e :=
  conclusion_iff check_321077a1d650_27 e
example : tests check_321077a1d650_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二条（节选）　本条例适用于本市市区的城市容貌管理及相关活动。
直接适用与事项核对
-/
def check_62465ef20e47_2 : Rule :=
  ⟨none, "本市市区的城市容貌管理及相关活动", .direct, "本条例", false⟩
theorem rule_62465ef20e47_2 (e : Evidence) :
    review check_62465ef20e47_2 e = expected check_62465ef20e47_2 ↔ applies check_62465ef20e47_2 e :=
  conclusion_iff check_62465ef20e47_2 e
example : tests check_62465ef20e47_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第二条（节选）　本条例适用于本市市区内的城市集中供热管理。
直接适用与事项核对
-/
def check_85792f03d51e_2 : Rule :=
  ⟨some "本市市区内", "的城市集中供热管理", .direct, "本条例", false⟩
theorem rule_85792f03d51e_2 (e : Evidence) :
    review check_85792f03d51e_2 e = expected check_85792f03d51e_2 ↔ applies check_85792f03d51e_2 e :=
  conclusion_iff check_85792f03d51e_2 e
example : tests check_85792f03d51e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第五十条（节选）　本市市区内的生活热水供应和集中供冷及县（市）城市集中供热管理参照本条例执行。
参照执行与事项核对
-/
def check_85792f03d51e_50 : Rule :=
  ⟨some "本市市区内", "的生活热水供应和集中供冷及县（市）城市集中供热管理", .byReference, "本条例执行", false⟩
theorem rule_85792f03d51e_50 (e : Evidence) :
    review check_85792f03d51e_50 e = expected check_85792f03d51e_50 ↔ applies check_85792f03d51e_50 e :=
  conclusion_iff check_85792f03d51e_50 e
example : tests check_85792f03d51e_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第二条（节选）　已列入城市更新或者房屋征收范围和计划的既有多层住宅不适用本规定。
排除适用与事项核对
-/
def check_42993a6cb260_2 : Rule :=
  ⟨none, "已列入城市更新或者房屋征收范围和计划的既有多层住宅", .exclude, "本规定", false⟩
theorem rule_42993a6cb260_2 (e : Evidence) :
    review check_42993a6cb260_2 e = expected check_42993a6cb260_2 ↔ applies check_42993a6cb260_2 e :=
  conclusion_iff check_42993a6cb260_2 e
example : tests check_42993a6cb260_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第二十一条（节选）　其他住宅或者非住宅既有建筑增设电梯参照本规定执行。
参照执行与事项核对
-/
def check_42993a6cb260_21 : Rule :=
  ⟨none, "其他住宅或者非住宅既有建筑增设电梯", .byReference, "本规定执行", false⟩
theorem rule_42993a6cb260_21 (e : Evidence) :
    review check_42993a6cb260_21 e = expected check_42993a6cb260_21 ↔ applies check_42993a6cb260_21 e :=
  conclusion_iff check_42993a6cb260_21 e
example : tests check_42993a6cb260_21 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第二十条（节选）　电动摩托车、电动轻便摩托车、电动三轮车的停放、充电等消防安全管理，参照本规定执行。
参照执行与事项核对
-/
def check_34e99ad760b3_20 : Rule :=
  ⟨none, "电动摩托车、电动轻便摩托车、电动三轮车的停放、充电等消防安全管理", .byReference, "本规定执行", false⟩
theorem rule_34e99ad760b3_20 (e : Evidence) :
    review check_34e99ad760b3_20 e = expected check_34e99ad760b3_20 ↔ applies check_34e99ad760b3_20 e :=
  conclusion_iff check_34e99ad760b3_20 e
example : tests check_34e99ad760b3_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第二条（节选）　本市行政审批与监督管理相对分离后，行政审批服务部门与监督管理部门的协同联动工作，适用本规定。
直接适用与事项核对
-/
def check_a9954c042f91_2 : Rule :=
  ⟨none, "本市行政审批与监督管理相对分离后，行政审批服务部门与监督管理部门的协同联动工作", .direct, "本规定", false⟩
theorem rule_a9954c042f91_2 (e : Evidence) :
    review check_a9954c042f91_2 e = expected check_a9954c042f91_2 ↔ applies check_a9954c042f91_2 e :=
  conclusion_iff check_a9954c042f91_2 e
example : tests check_a9954c042f91_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第二十二条（节选）　实施相对集中行政许可权之外的行政审批事项，其行政审批与监督管理的协同联动，参照本规定执行。
参照执行与事项核对
-/
def check_a9954c042f91_22 : Rule :=
  ⟨none, "实施相对集中行政许可权之外的行政审批事项，其行政审批与监督管理的协同联动", .byReference, "本规定执行", false⟩
theorem rule_a9954c042f91_22 (e : Evidence) :
    review check_a9954c042f91_22 e = expected check_a9954c042f91_22 ↔ applies check_a9954c042f91_22 e :=
  conclusion_iff check_a9954c042f91_22 e
example : tests check_a9954c042f91_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十九条（节选）　其他领域的钢结构应用促进应当参照本条例执行。
参照执行与事项核对
-/
def check_f3f9f3acdb3d_19 : Rule :=
  ⟨none, "其他领域的钢结构应用促进", .byReference, "本条例执行", false⟩
theorem rule_f3f9f3acdb3d_19 (e : Evidence) :
    review check_f3f9f3acdb3d_19 e = expected check_f3f9f3acdb3d_19 ↔ applies check_f3f9f3acdb3d_19 e :=
  conclusion_iff check_f3f9f3acdb3d_19 e
example : tests check_f3f9f3acdb3d_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
