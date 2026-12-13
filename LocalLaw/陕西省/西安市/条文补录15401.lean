import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第二十四条（节选）　西安城墙的保护和维修经费，从下列渠道列支：（一）国家、省文物行政部门划拨的专项资金；（二）市人民政府在城市建设资金中安排的专项经费；（三）西安城墙的经营性收入；（四）设立的西安城墙保护基金。
连续编号分项核对·列举事项的分项归属
-/
def check_277ff1d04d15_24 : Rule :=
  ⟨"西安城墙的保护和维修经费，从下列渠道列支：", .candidate, ["国家、省文物行政部门划拨的专项资金", "市人民政府在城市建设资金中安排的专项经费", "西安城墙的经营性收入", "设立的西安城墙保护基金"]⟩
theorem rule_277ff1d04d15_24 (e : Evidence) :
    confirmed check_277ff1d04d15_24 e = true ↔ e.sameCase = true ∧ e.common check_277ff1d04d15_24.head = .yes ∧
      (∃ s ∈ check_277ff1d04d15_24.items, matched check_277ff1d04d15_24 e s = true) ∧
      (requiresAll check_277ff1d04d15_24.mode = true → ∀ s ∈ check_277ff1d04d15_24.items, accounted check_277ff1d04d15_24 e s = true) :=
  confirmed_iff check_277ff1d04d15_24 e
set_option maxRecDepth 4096 in
example : tests check_277ff1d04d15_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第十二条（节选）　分中心、管理部履行下列基本授权范围内的职责：（一）执行、完成住房公积金的归集和使用计划；（二）记载职工住房公积金的缴存、提取、贷款等情况；（三）审核住房公积金的提取和转移；（四）受理职工个人住房委托贷款的申请，负责贷款审核和贷后管理；（五）负责住房公积金的催建和催缴；（六）办理住房公积金的对账和查询；（七）提供住房公积金政策咨询；（八）承办管理中心授权的其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_aa3fb0c3dd9d_12 : Rule :=
  ⟨"分中心、管理部履行下列基本授权范围内的职责：", .role, ["执行、完成住房公积金的归集和使用计划", "记载职工住房公积金的缴存、提取、贷款等情况", "审核住房公积金的提取和转移", "受理职工个人住房委托贷款的申请，负责贷款审核和贷后管理", "负责住房公积金的催建和催缴", "办理住房公积金的对账和查询", "提供住房公积金政策咨询", "承办管理中心授权的其他事项"]⟩
theorem rule_aa3fb0c3dd9d_12 (e : Evidence) :
    confirmed check_aa3fb0c3dd9d_12 e = true ↔ e.sameCase = true ∧ e.common check_aa3fb0c3dd9d_12.head = .yes ∧
      (∃ s ∈ check_aa3fb0c3dd9d_12.items, matched check_aa3fb0c3dd9d_12 e s = true) ∧
      (requiresAll check_aa3fb0c3dd9d_12.mode = true → ∀ s ∈ check_aa3fb0c3dd9d_12.items, accounted check_aa3fb0c3dd9d_12 e s = true) :=
  confirmed_iff check_aa3fb0c3dd9d_12 e
set_option maxRecDepth 4096 in
example : tests check_aa3fb0c3dd9d_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第五十六条（节选）　公共汽车客运相关部门应当按照下列规定，履行监督管理职责：（一）发展改革部门负责公共汽车客运服务设施建设项目的审批，协调公共汽车客运的能源供应等事项；（二）资源规划主管部门按照公共汽车客运发展规划，做好公交场站及其他服务设施建设用地的保障工作；（三）公安机关及其交通管理部门依法查处扰乱公共汽车运营秩序、危害公共汽车客运安全的行为；科学设置公交专用车道、优先通行标志和信号装置；（四）住房建设行政主管部门按照公共汽车客运发展规划，制定年度公共汽车客运服务设施建设实施计划；（五）应急管理部门依法负责公共汽车客运安全生产工作的综合监督管理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_deb1de553f84_56 : Rule :=
  ⟨"公共汽车客运相关部门应当按照下列规定，履行监督管理职责：", .role, ["发展改革部门负责公共汽车客运服务设施建设项目的审批，协调公共汽车客运的能源供应等事项", "资源规划主管部门按照公共汽车客运发展规划，做好公交场站及其他服务设施建设用地的保障工作", "公安机关及其交通管理部门依法查处扰乱公共汽车运营秩序、危害公共汽车客运安全的行为；科学设置公交专用车道、优先通行标志和信号装置", "住房建设行政主管部门按照公共汽车客运发展规划，制定年度公共汽车客运服务设施建设实施计划", "应急管理部门依法负责公共汽车客运安全生产工作的综合监督管理"]⟩
theorem rule_deb1de553f84_56 (e : Evidence) :
    confirmed check_deb1de553f84_56 e = true ↔ e.sameCase = true ∧ e.common check_deb1de553f84_56.head = .yes ∧
      (∃ s ∈ check_deb1de553f84_56.items, matched check_deb1de553f84_56 e s = true) ∧
      (requiresAll check_deb1de553f84_56.mode = true → ∀ s ∈ check_deb1de553f84_56.items, accounted check_deb1de553f84_56 e s = true) :=
  confirmed_iff check_deb1de553f84_56 e
set_option maxRecDepth 4096 in
example : tests check_deb1de553f84_56 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第十二条（节选）　古树名木的保护按照下列规定确定养护责任人：（一）机关、团体、学校、部队、企业、事业单位和风景名胜区、公园、林场、寺庙等单位用地范围内的古树名木，由所在单位负责养护；（二）铁路、公路、水库和河道用地范围内的古树名木，分别由铁路、公路和水务管理部门负责养护；（三）城市道路、公共绿地范围内的古树名木，由城市管理部门委托的绿化养护单位负责养护；（四）居民小区内的古树名木，由业主委员会委托的物业管理企业负责养护；未实行物业管理的，由社区管理机构指定专人负责养护；（五）农村集体土地范围内的古树名木，由所在地的村民委员会或者村民小组负责养护；承包土地上的古树名木，由土地承包人负责养护；（六）私人庭院内个人所有的古树名木，由所有人负责养护。
连续编号分项核对·列举事项的分项归属
-/
def check_61d81efdf0f2_12 : Rule :=
  ⟨"古树名木的保护按照下列规定确定养护责任人：", .candidate, ["机关、团体、学校、部队、企业、事业单位和风景名胜区、公园、林场、寺庙等单位用地范围内的古树名木，由所在单位负责养护", "铁路、公路、水库和河道用地范围内的古树名木，分别由铁路、公路和水务管理部门负责养护", "城市道路、公共绿地范围内的古树名木，由城市管理部门委托的绿化养护单位负责养护", "居民小区内的古树名木，由业主委员会委托的物业管理企业负责养护；未实行物业管理的，由社区管理机构指定专人负责养护", "农村集体土地范围内的古树名木，由所在地的村民委员会或者村民小组负责养护；承包土地上的古树名木，由土地承包人负责养护", "私人庭院内个人所有的古树名木，由所有人负责养护"]⟩
theorem rule_61d81efdf0f2_12 (e : Evidence) :
    confirmed check_61d81efdf0f2_12 e = true ↔ e.sameCase = true ∧ e.common check_61d81efdf0f2_12.head = .yes ∧
      (∃ s ∈ check_61d81efdf0f2_12.items, matched check_61d81efdf0f2_12 e s = true) ∧
      (requiresAll check_61d81efdf0f2_12.mode = true → ∀ s ∈ check_61d81efdf0f2_12.items, accounted check_61d81efdf0f2_12 e s = true) :=
  confirmed_iff check_61d81efdf0f2_12 e
set_option maxRecDepth 4096 in
example : tests check_61d81efdf0f2_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第十一条（节选）　建设工程档案包括：（一）市政基础设施工程档案，含城市道路、广场、停车场、桥梁、涵洞、隧道、排水、照明、污水处理工程档案及有关现状图；（二）城市公用设施工程档案，含城市水源地、给水管网、再生水利用、燃气、集中供热工程档案及有关现状图；（三）电力、电信工程档案，含电厂建设、供电设施系统、通讯管线、电信设施等工程档案及有关现状图；（四）交通基础设施工程档案，含加油站、加气站、充电站、公共交通场站、长途客运场站、铁路运输站台、集装箱运输场站、国道和高速公路城市段、轨道交通、索道、缆车工程档案及有关现状图；（五）工业与民用建筑工程档案，含工厂、城镇住宅、商业、机关、学校、社会公益事业及其他公共建筑工程档案；（六）园林建设、风景名胜工程档案，含城市绿地、公园、动物园、植物园、游乐园、专类园、风景名胜区、古树名木保护和标志性设施、雕塑工程档案；（七）市容环境卫生工程档案，含公厕、垃圾压缩站、垃圾填埋场及其他重要环境卫生设施工程档案；（八）水利水电工程档案，含水利枢纽、堤防、引水、除险加固、农村人畜饮水工程及水利水电工程附属工程档案；（九）村镇建设工程档案，含建制镇、集镇、中心村的基础设施、公共设施及农村新居工程档案；（十）防洪、抗震和人防工程档案。
连续编号分项核对·列举事项的分项归属
-/
def check_9c186aef0df5_11 : Rule :=
  ⟨"建设工程档案包括：", .candidate, ["市政基础设施工程档案，含城市道路、广场、停车场、桥梁、涵洞、隧道、排水、照明、污水处理工程档案及有关现状图", "城市公用设施工程档案，含城市水源地、给水管网、再生水利用、燃气、集中供热工程档案及有关现状图", "电力、电信工程档案，含电厂建设、供电设施系统、通讯管线、电信设施等工程档案及有关现状图", "交通基础设施工程档案，含加油站、加气站、充电站、公共交通场站、长途客运场站、铁路运输站台、集装箱运输场站、国道和高速公路城市段、轨道交通、索道、缆车工程档案及有关现状图", "工业与民用建筑工程档案，含工厂、城镇住宅、商业、机关、学校、社会公益事业及其他公共建筑工程档案", "园林建设、风景名胜工程档案，含城市绿地、公园、动物园、植物园、游乐园、专类园、风景名胜区、古树名木保护和标志性设施、雕塑工程档案", "市容环境卫生工程档案，含公厕、垃圾压缩站、垃圾填埋场及其他重要环境卫生设施工程档案", "水利水电工程档案，含水利枢纽、堤防、引水、除险加固、农村人畜饮水工程及水利水电工程附属工程档案", "村镇建设工程档案，含建制镇、集镇、中心村的基础设施、公共设施及农村新居工程档案", "防洪、抗震和人防工程档案"]⟩
theorem rule_9c186aef0df5_11 (e : Evidence) :
    confirmed check_9c186aef0df5_11 e = true ↔ e.sameCase = true ∧ e.common check_9c186aef0df5_11.head = .yes ∧
      (∃ s ∈ check_9c186aef0df5_11.items, matched check_9c186aef0df5_11 e s = true) ∧
      (requiresAll check_9c186aef0df5_11.mode = true → ∀ s ∈ check_9c186aef0df5_11.items, accounted check_9c186aef0df5_11 e s = true) :=
  confirmed_iff check_9c186aef0df5_11 e
set_option maxRecDepth 4096 in
example : tests check_9c186aef0df5_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第十三条（节选）　建设基础资料档案包括：（一）城乡历史沿革、历史文化遗迹、地名、各项建设和设施发展史等文件材料；（二）规划、建设、市政公用、城市管理、文物、交通、水务、人防、城改、公安、广播电视、电力、电信、秦岭保护、轨道交通等相关部门及开发区管理委员会形成的具有长期保存价值的有关城乡建设的业务管理和业务技术文件材料；（三）有关城乡建设的规范性文件、计划、统计和设计、施工技术规程规范及标准图等文件材料；（四）城乡建设重要科研成果及获奖项目档案材料。
连续编号分项核对·列举事项的分项归属
-/
def check_9c186aef0df5_13 : Rule :=
  ⟨"建设基础资料档案包括：", .candidate, ["城乡历史沿革、历史文化遗迹、地名、各项建设和设施发展史等文件材料", "规划、建设、市政公用、城市管理、文物、交通、水务、人防、城改、公安、广播电视、电力、电信、秦岭保护、轨道交通等相关部门及开发区管理委员会形成的具有长期保存价值的有关城乡建设的业务管理和业务技术文件材料", "有关城乡建设的规范性文件、计划、统计和设计、施工技术规程规范及标准图等文件材料", "城乡建设重要科研成果及获奖项目档案材料"]⟩
theorem rule_9c186aef0df5_13 (e : Evidence) :
    confirmed check_9c186aef0df5_13 e = true ↔ e.sameCase = true ∧ e.common check_9c186aef0df5_13.head = .yes ∧
      (∃ s ∈ check_9c186aef0df5_13.items, matched check_9c186aef0df5_13 e s = true) ∧
      (requiresAll check_9c186aef0df5_13.mode = true → ∀ s ∈ check_9c186aef0df5_13.items, accounted check_9c186aef0df5_13 e s = true) :=
  confirmed_iff check_9c186aef0df5_13 e
set_option maxRecDepth 4096 in
example : tests check_9c186aef0df5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第二十三条（节选）　城市供水设施的管理维护责任按以下规定划分：（一）从水厂出水口至城市公共供水企业与用户贸易结算水表的设施，由城市公共供水企业负责；（二）城市公共供水企业与用户贸易结算水表之后的供水管道及其设施，由产权人或者其委托的单位负责；（三）二次供水设施由其产权人或者其委托的单位负责；（四）自建供水设施由产权单位负责；（五）供水企业和用户对供水设施产权和管理责任另有约定的，从其约定。
连续编号分项核对·列举事项的分项归属
-/
def check_ae05c865e4a8_23 : Rule :=
  ⟨"城市供水设施的管理维护责任按以下规定划分：", .candidate, ["从水厂出水口至城市公共供水企业与用户贸易结算水表的设施，由城市公共供水企业负责", "城市公共供水企业与用户贸易结算水表之后的供水管道及其设施，由产权人或者其委托的单位负责", "二次供水设施由其产权人或者其委托的单位负责", "自建供水设施由产权单位负责", "供水企业和用户对供水设施产权和管理责任另有约定的，从其约定"]⟩
theorem rule_ae05c865e4a8_23 (e : Evidence) :
    confirmed check_ae05c865e4a8_23 e = true ↔ e.sameCase = true ∧ e.common check_ae05c865e4a8_23.head = .yes ∧
      (∃ s ∈ check_ae05c865e4a8_23.items, matched check_ae05c865e4a8_23 e s = true) ∧
      (requiresAll check_ae05c865e4a8_23.mode = true → ∀ s ∈ check_ae05c865e4a8_23.items, accounted check_ae05c865e4a8_23 e s = true) :=
  confirmed_iff check_ae05c865e4a8_23 e
set_option maxRecDepth 4096 in
example : tests check_ae05c865e4a8_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三十一条（节选）　再生水供水管网到达区域内，在再生水水质符合用水标准的前提下，下列用水应当使用再生水：（一）造林育苗、城市绿化用水；（二）道路冲洒、车辆清洗、建筑施工、消防、冲厕等城市杂用水；（三）水源空调用水；（四）冷却、洗涤、锅炉等工业用水；（五）城市水景观、人工湖泊等环境用水。
连续编号分项核对·列举事项的分项归属
-/
def check_c71cad8116bb_31 : Rule :=
  ⟨"再生水供水管网到达区域内，在再生水水质符合用水标准的前提下，下列用水应当使用再生水：", .candidate, ["造林育苗、城市绿化用水", "道路冲洒、车辆清洗、建筑施工、消防、冲厕等城市杂用水", "水源空调用水", "冷却、洗涤、锅炉等工业用水", "城市水景观、人工湖泊等环境用水"]⟩
theorem rule_c71cad8116bb_31 (e : Evidence) :
    confirmed check_c71cad8116bb_31 e = true ↔ e.sameCase = true ∧ e.common check_c71cad8116bb_31.head = .yes ∧
      (∃ s ∈ check_c71cad8116bb_31.items, matched check_c71cad8116bb_31 e s = true) ∧
      (requiresAll check_c71cad8116bb_31.mode = true → ∀ s ∈ check_c71cad8116bb_31.items, accounted check_c71cad8116bb_31 e s = true) :=
  confirmed_iff check_c71cad8116bb_31 e
set_option maxRecDepth 4096 in
example : tests check_c71cad8116bb_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第十条（节选）　城管执法部门具有下列执法职责：（一）依据城市市容和环境卫生管理方面法律、法规、规章的规定，查处违反城市市容和环境卫生管理规定的行为；（二）依据城乡规划和建筑市场管理方面法律、法规、规章的规定，查处未经批准擅自修建临街建筑物、构筑物等行为及建筑施工中影响市容环境的行为，配合资源规划主管部门拆除违法建筑；（三）依据园林绿化管理方面法律、法规、规章的规定，查处违反城市园林绿化管理规定的行为；（四）依据环境保护管理方面法律、法规、规章的规定，查处临街商业门点产生的音响噪声污染、社会生活噪声污染、城市饮食服务业超标排污、排烟及烧烤摊点未使用清洁燃料以及清运建筑垃圾造成污染的行为；（五）依据工商行政管理方面法律、法规、规章的规定，查处无证商贩摆摊设点、非法占道经营的行为；（六）依据公安交通管理方面法律、法规、规章的规定，查处擅自在人行道违法停放机动车辆的行为；（七）依据户外广告设置管理方面法律、法规、规章的规定，查处违反城市户外广告设置管理规定的行为；（八）法律、法规规定和国务院或者省人民政府决定由城管执法部门集中行使的其他行政执法职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_48651fa8bb4e_10 : Rule :=
  ⟨"城管执法部门具有下列执法职责：", .role, ["依据城市市容和环境卫生管理方面法律、法规、规章的规定，查处违反城市市容和环境卫生管理规定的行为", "依据城乡规划和建筑市场管理方面法律、法规、规章的规定，查处未经批准擅自修建临街建筑物、构筑物等行为及建筑施工中影响市容环境的行为，配合资源规划主管部门拆除违法建筑", "依据园林绿化管理方面法律、法规、规章的规定，查处违反城市园林绿化管理规定的行为", "依据环境保护管理方面法律、法规、规章的规定，查处临街商业门点产生的音响噪声污染、社会生活噪声污染、城市饮食服务业超标排污、排烟及烧烤摊点未使用清洁燃料以及清运建筑垃圾造成污染的行为", "依据工商行政管理方面法律、法规、规章的规定，查处无证商贩摆摊设点、非法占道经营的行为", "依据公安交通管理方面法律、法规、规章的规定，查处擅自在人行道违法停放机动车辆的行为", "依据户外广告设置管理方面法律、法规、规章的规定，查处违反城市户外广告设置管理规定的行为", "法律、法规规定和国务院或者省人民政府决定由城管执法部门集中行使的其他行政执法职责"]⟩
theorem rule_48651fa8bb4e_10 (e : Evidence) :
    confirmed check_48651fa8bb4e_10 e = true ↔ e.sameCase = true ∧ e.common check_48651fa8bb4e_10.head = .yes ∧
      (∃ s ∈ check_48651fa8bb4e_10.items, matched check_48651fa8bb4e_10 e s = true) ∧
      (requiresAll check_48651fa8bb4e_10.mode = true → ∀ s ∈ check_48651fa8bb4e_10.items, accounted check_48651fa8bb4e_10 e s = true) :=
  confirmed_iff check_48651fa8bb4e_10 e
set_option maxRecDepth 4096 in
example : tests check_48651fa8bb4e_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第十一条（节选）　资源规划、城管部门应当根据城市绿地系统规划，对下列区域划定城市绿线，并向社会公布，接受公众监督：（一）现有的和规划的公园绿地、生产绿地、防护绿地、附属绿地、其他绿地；（二）城市规划区域内的河岸、湖畔、山坡及道路两侧等城市景观生态控制区域；（三）城市规划区内的风景名胜及古树名木保护范围等；（四）其他对城市生态和景观产生积极作用的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_b6800c02fabb_11 : Rule :=
  ⟨"资源规划、城管部门应当根据城市绿地系统规划，对下列区域划定城市绿线，并向社会公布，接受公众监督：", .candidate, ["现有的和规划的公园绿地、生产绿地、防护绿地、附属绿地、其他绿地", "城市规划区域内的河岸、湖畔、山坡及道路两侧等城市景观生态控制区域", "城市规划区内的风景名胜及古树名木保护范围等", "其他对城市生态和景观产生积极作用的区域"]⟩
theorem rule_b6800c02fabb_11 (e : Evidence) :
    confirmed check_b6800c02fabb_11 e = true ↔ e.sameCase = true ∧ e.common check_b6800c02fabb_11.head = .yes ∧
      (∃ s ∈ check_b6800c02fabb_11.items, matched check_b6800c02fabb_11 e s = true) ∧
      (requiresAll check_b6800c02fabb_11.mode = true → ∀ s ∈ check_b6800c02fabb_11.items, accounted check_b6800c02fabb_11 e s = true) :=
  confirmed_iff check_b6800c02fabb_11 e
set_option maxRecDepth 4096 in
example : tests check_b6800c02fabb_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第二十四条（节选）　城市绿地按照下列分工负责养护管理：（一）使用市、区县政府财政性资金建设的城市绿地，由城市管理部门负责；（二）铁路、公路、机场、河道管理范围内的防护绿地，分别由管理单位负责；（三）单位附属绿地由该单位负责；（四）生产绿地由经营单位负责；（五）居住区绿地由业主或者其委托的物业服务企业负责；（六）其他城市绿地由产权人或者管理人负责。
连续编号分项核对·列举事项的分项归属
-/
def check_b6800c02fabb_24 : Rule :=
  ⟨"城市绿地按照下列分工负责养护管理：", .candidate, ["使用市、区县政府财政性资金建设的城市绿地，由城市管理部门负责", "铁路、公路、机场、河道管理范围内的防护绿地，分别由管理单位负责", "单位附属绿地由该单位负责", "生产绿地由经营单位负责", "居住区绿地由业主或者其委托的物业服务企业负责", "其他城市绿地由产权人或者管理人负责"]⟩
theorem rule_b6800c02fabb_24 (e : Evidence) :
    confirmed check_b6800c02fabb_24 e = true ↔ e.sameCase = true ∧ e.common check_b6800c02fabb_24.head = .yes ∧
      (∃ s ∈ check_b6800c02fabb_24.items, matched check_b6800c02fabb_24 e s = true) ∧
      (requiresAll check_b6800c02fabb_24.mode = true → ∀ s ∈ check_b6800c02fabb_24.items, accounted check_b6800c02fabb_24 e s = true) :=
  confirmed_iff check_b6800c02fabb_24 e
set_option maxRecDepth 4096 in
example : tests check_b6800c02fabb_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第二十六条（节选）　本条例所称保护区是指城市轨道交通线路控制保护的范围，分为重点保护区、控制保护区，其范围分别为：（一）地下车站与区间隧道结构外边线外侧十米内为重点保护区，十米至五十米内为控制保护区；（二）地面车站和地面线路、高架车站和高架线路结构外边线外侧五米内为重点保护区，五米至三十米内为控制保护区；（三）出入口、风亭、冷却塔、集中供冷站、主变电站、控制中心、地面站房等建筑物、构筑物外边线和车辆段（停车场）用地范围外侧三米内为重点保护区，三米至十米内为控制保护区；（四）城市轨道交通过河隧道、桥梁结构外边线两侧各二十米内为重点保护区，二十米至一百米范围内为控制保护区。
连续编号分项核对·列举事项的分项归属
-/
def check_8b2372de0ece_26 : Rule :=
  ⟨"本条例所称保护区是指城市轨道交通线路控制保护的范围，分为重点保护区、控制保护区，其范围分别为：", .candidate, ["地下车站与区间隧道结构外边线外侧十米内为重点保护区，十米至五十米内为控制保护区", "地面车站和地面线路、高架车站和高架线路结构外边线外侧五米内为重点保护区，五米至三十米内为控制保护区", "出入口、风亭、冷却塔、集中供冷站、主变电站、控制中心、地面站房等建筑物、构筑物外边线和车辆段（停车场）用地范围外侧三米内为重点保护区，三米至十米内为控制保护区", "城市轨道交通过河隧道、桥梁结构外边线两侧各二十米内为重点保护区，二十米至一百米范围内为控制保护区"]⟩
theorem rule_8b2372de0ece_26 (e : Evidence) :
    confirmed check_8b2372de0ece_26 e = true ↔ e.sameCase = true ∧ e.common check_8b2372de0ece_26.head = .yes ∧
      (∃ s ∈ check_8b2372de0ece_26.items, matched check_8b2372de0ece_26 e s = true) ∧
      (requiresAll check_8b2372de0ece_26.mode = true → ∀ s ∈ check_8b2372de0ece_26.items, accounted check_8b2372de0ece_26 e s = true) :=
  confirmed_iff check_8b2372de0ece_26 e
set_option maxRecDepth 4096 in
example : tests check_8b2372de0ece_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十六条（节选）　企业有下列行为的，企业工会或者上一级工会应当分别情况协商处理、提请政府有关部门处理或者提请司法机关依法处理：（一）阻挠、限制职工依法参加和组织工会的；（二）阻挠上级工会派员帮助和指导职工组建工会的；（三）对参加或者组织工会的职工进行威胁、打击报复，导致职工不能参加或者组织工会的；（四）阻挠、限制、干涉工会组织依法开展活动的；（五）拒不向工会提供必要的房屋、设施和活动场所的；（六）擅自解除担任工会主席、副主席的企业职工劳动关系的；（七）不按规定拨缴工会经费或者擅自挪用工会经费的；（八）不按规定支付工会工作人员工资、奖金及各种补贴的；（九）拒不接受工会提出纠正侵犯职工人身权利和其他民主权利意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_8c883f548e4a_36 : Rule :=
  ⟨"企业有下列行为的，企业工会或者上一级工会应当分别情况协商处理、提请政府有关部门处理或者提请司法机关依法处理：", .candidate, ["阻挠、限制职工依法参加和组织工会的", "阻挠上级工会派员帮助和指导职工组建工会的", "对参加或者组织工会的职工进行威胁、打击报复，导致职工不能参加或者组织工会的", "阻挠、限制、干涉工会组织依法开展活动的", "拒不向工会提供必要的房屋、设施和活动场所的", "擅自解除担任工会主席、副主席的企业职工劳动关系的", "不按规定拨缴工会经费或者擅自挪用工会经费的", "不按规定支付工会工作人员工资、奖金及各种补贴的", "拒不接受工会提出纠正侵犯职工人身权利和其他民主权利意见的"]⟩
theorem rule_8c883f548e4a_36 (e : Evidence) :
    confirmed check_8c883f548e4a_36 e = true ↔ e.sameCase = true ∧ e.common check_8c883f548e4a_36.head = .yes ∧
      (∃ s ∈ check_8c883f548e4a_36.items, matched check_8c883f548e4a_36 e s = true) ∧
      (requiresAll check_8c883f548e4a_36.mode = true → ∀ s ∈ check_8c883f548e4a_36.items, accounted check_8c883f548e4a_36 e s = true) :=
  confirmed_iff check_8c883f548e4a_36 e
set_option maxRecDepth 4096 in
example : tests check_8c883f548e4a_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第二十八条（节选）　市人民政府应当对下列活动予以资金支持：（一）工业企业节能技术改造；（二）工业节能新技术、新工艺、新装备和新产品的研发推广；（三）工业节能和绿色制造示范项目；（四）按照有关规定应当予以支持的其他工业节能活动。
连续编号分项核对·列举事项的分项归属
-/
def check_a705fd01a9b7_28 : Rule :=
  ⟨"市人民政府应当对下列活动予以资金支持：", .candidate, ["工业企业节能技术改造", "工业节能新技术、新工艺、新装备和新产品的研发推广", "工业节能和绿色制造示范项目", "按照有关规定应当予以支持的其他工业节能活动"]⟩
theorem rule_a705fd01a9b7_28 (e : Evidence) :
    confirmed check_a705fd01a9b7_28 e = true ↔ e.sameCase = true ∧ e.common check_a705fd01a9b7_28.head = .yes ∧
      (∃ s ∈ check_a705fd01a9b7_28.items, matched check_a705fd01a9b7_28 e s = true) ∧
      (requiresAll check_a705fd01a9b7_28.mode = true → ∀ s ∈ check_a705fd01a9b7_28.items, accounted check_a705fd01a9b7_28 e s = true) :=
  confirmed_iff check_a705fd01a9b7_28 e
set_option maxRecDepth 4096 in
example : tests check_a705fd01a9b7_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十三条（节选）　下列建设工程的勘察、设计，经批准，可以直接发包：（一）涉及国家安全、国家秘密、抢险救灾或者属于利用扶贫资金实行以工代赈、需要使用农民工等特殊情况，不适宜招标发包的；（二）主要工艺、技术采用不可替代的专利或者专有技术，或者其建筑艺术造型有特殊要求的；（三）采购人依法能够自行勘察、设计的；（四）已通过招标方式选定的特许经营项目投资人依法能够自行勘察、设计的；（五）技术复杂或者专业性强，能够满足条件的勘察、设计单位少于三家，不能形成有效竞争的；（六）已建成项目需要改建、扩建或者技术改造，由其他单位进行设计影响项目功能配套性的；（七）国家规定的其他特殊情形。
连续编号分项核对·列举事项的分项归属
-/
def check_09679902a487_13 : Rule :=
  ⟨"下列建设工程的勘察、设计，经批准，可以直接发包：", .candidate, ["涉及国家安全、国家秘密、抢险救灾或者属于利用扶贫资金实行以工代赈、需要使用农民工等特殊情况，不适宜招标发包的", "主要工艺、技术采用不可替代的专利或者专有技术，或者其建筑艺术造型有特殊要求的", "采购人依法能够自行勘察、设计的", "已通过招标方式选定的特许经营项目投资人依法能够自行勘察、设计的", "技术复杂或者专业性强，能够满足条件的勘察、设计单位少于三家，不能形成有效竞争的", "已建成项目需要改建、扩建或者技术改造，由其他单位进行设计影响项目功能配套性的", "国家规定的其他特殊情形"]⟩
theorem rule_09679902a487_13 (e : Evidence) :
    confirmed check_09679902a487_13 e = true ↔ e.sameCase = true ∧ e.common check_09679902a487_13.head = .yes ∧
      (∃ s ∈ check_09679902a487_13.items, matched check_09679902a487_13 e s = true) ∧
      (requiresAll check_09679902a487_13.mode = true → ∀ s ∈ check_09679902a487_13.items, accounted check_09679902a487_13 e s = true) :=
  confirmed_iff check_09679902a487_13 e
set_option maxRecDepth 4096 in
example : tests check_09679902a487_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十二条（节选）　编制建设工程勘察文件、设计文件，应当以下列规定为依据：（一）城乡规划；（二）工程建设强制性标准；（三）国家规定的建设工程勘察、设计深度要求；（四）法律法规规定的其他条件。
连续编号分项核对·列举事项的分项归属
-/
def check_09679902a487_22 : Rule :=
  ⟨"编制建设工程勘察文件、设计文件，应当以下列规定为依据：", .candidate, ["城乡规划", "工程建设强制性标准", "国家规定的建设工程勘察、设计深度要求", "法律法规规定的其他条件"]⟩
theorem rule_09679902a487_22 (e : Evidence) :
    confirmed check_09679902a487_22 e = true ↔ e.sameCase = true ∧ e.common check_09679902a487_22.head = .yes ∧
      (∃ s ∈ check_09679902a487_22.items, matched check_09679902a487_22 e s = true) ∧
      (requiresAll check_09679902a487_22.mode = true → ∀ s ∈ check_09679902a487_22.items, accounted check_09679902a487_22 e s = true) :=
  confirmed_iff check_09679902a487_22 e
set_option maxRecDepth 4096 in
example : tests check_09679902a487_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第四十条（节选）　城市建成区内的裸露土地，按照下列规定确定责任人进行绿化，不具备绿化条件的，应当实施硬化或者覆盖：（一）单位范围内的，由所在单位负责；（二）居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地镇人民政府、街道办事处负责；（三）市政道路、公共绿地、河道范围内的，由产权管理单位负责；（四）储备土地的，由土地储备管理机构负责；（五）空闲土地的，由土地使用权人负责；（六）其他区域的，所在地镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_725e4391ea74_40 : Rule :=
  ⟨"城市建成区内的裸露土地，按照下列规定确定责任人进行绿化，不具备绿化条件的，应当实施硬化或者覆盖：", .candidate, ["单位范围内的，由所在单位负责", "居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地镇人民政府、街道办事处负责", "市政道路、公共绿地、河道范围内的，由产权管理单位负责", "储备土地的，由土地储备管理机构负责", "空闲土地的，由土地使用权人负责", "其他区域的，所在地镇人民政府、街道办事处负责"]⟩
theorem rule_725e4391ea74_40 (e : Evidence) :
    confirmed check_725e4391ea74_40 e = true ↔ e.sameCase = true ∧ e.common check_725e4391ea74_40.head = .yes ∧
      (∃ s ∈ check_725e4391ea74_40.items, matched check_725e4391ea74_40 e s = true) ∧
      (requiresAll check_725e4391ea74_40.mode = true → ∀ s ∈ check_725e4391ea74_40.items, accounted check_725e4391ea74_40 e s = true) :=
  confirmed_iff check_725e4391ea74_40 e
set_option maxRecDepth 4096 in
example : tests check_725e4391ea74_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第十条（节选）　公民应当文明健康生活，倡导下列行为：（一）文明用餐，合理消费，不铺张浪费；（二）低碳生活，节约水、电、气等公共资源；（三）绿色出行，提倡乘坐、使用公共交通工具；（四）文明如厕，保持公厕卫生，爱护公厕设施；（五）节俭办理婚丧嫁娶等事宜；（六）文明祭奠、绿色祭扫。
连续编号分项核对·列举事项的分项归属
-/
def check_b941546247ee_10 : Rule :=
  ⟨"公民应当文明健康生活，倡导下列行为：", .candidate, ["文明用餐，合理消费，不铺张浪费", "低碳生活，节约水、电、气等公共资源", "绿色出行，提倡乘坐、使用公共交通工具", "文明如厕，保持公厕卫生，爱护公厕设施", "节俭办理婚丧嫁娶等事宜", "文明祭奠、绿色祭扫"]⟩
theorem rule_b941546247ee_10 (e : Evidence) :
    confirmed check_b941546247ee_10 e = true ↔ e.sameCase = true ∧ e.common check_b941546247ee_10.head = .yes ∧
      (∃ s ∈ check_b941546247ee_10.items, matched check_b941546247ee_10 e s = true) ∧
      (requiresAll check_b941546247ee_10.mode = true → ∀ s ∈ check_b941546247ee_10.items, accounted check_b941546247ee_10 e s = true) :=
  confirmed_iff check_b941546247ee_10 e
set_option maxRecDepth 4096 in
example : tests check_b941546247ee_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第六十条（节选）　本条例中下列用语的含义：（一）非道路移动机械，是指以压燃式、点燃式发动机或者以新能源为动力的移动机械和可运输工业设备，包括工程机械、农业机械、林业机械、材料装卸机械、机场地勤设备等；（二）排气污染控制装置，是指为防治机动车和非道路移动机械排气污染而安装的曲轴箱强制通风、机动车排气净化、燃油和燃气蒸发控制等装置。
连续编号分项核对·列举事项的分项归属
-/
def check_ae33cec9d551_60 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["非道路移动机械，是指以压燃式、点燃式发动机或者以新能源为动力的移动机械和可运输工业设备，包括工程机械、农业机械、林业机械、材料装卸机械、机场地勤设备等", "排气污染控制装置，是指为防治机动车和非道路移动机械排气污染而安装的曲轴箱强制通风、机动车排气净化、燃油和燃气蒸发控制等装置"]⟩
theorem rule_ae33cec9d551_60 (e : Evidence) :
    confirmed check_ae33cec9d551_60 e = true ↔ e.sameCase = true ∧ e.common check_ae33cec9d551_60.head = .yes ∧
      (∃ s ∈ check_ae33cec9d551_60.items, matched check_ae33cec9d551_60 e s = true) ∧
      (requiresAll check_ae33cec9d551_60.mode = true → ∀ s ∈ check_ae33cec9d551_60.items, accounted check_ae33cec9d551_60 e s = true) :=
  confirmed_iff check_ae33cec9d551_60 e
set_option maxRecDepth 4096 in
example : tests check_ae33cec9d551_60 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第十五条（节选）　市、区县综合档案馆负责接收下列档案：（一）本级国家机关形成的重要档案资料；（二）本级政党机构和社会团体形成的档案资料；（三）本级政府部门已公开的现行文件；（四）镇人民政府和街道办事处形成的档案；（五）本级具有代表性的企业事业单位形成的重要档案资料；（六）其他具有重大影响或者重要凭证作用的档案资料。
连续编号分项核对·列举事项的分项归属
-/
def check_99e3e5a0c876_15 : Rule :=
  ⟨"市、区县综合档案馆负责接收下列档案：", .candidate, ["本级国家机关形成的重要档案资料", "本级政党机构和社会团体形成的档案资料", "本级政府部门已公开的现行文件", "镇人民政府和街道办事处形成的档案", "本级具有代表性的企业事业单位形成的重要档案资料", "其他具有重大影响或者重要凭证作用的档案资料"]⟩
theorem rule_99e3e5a0c876_15 (e : Evidence) :
    confirmed check_99e3e5a0c876_15 e = true ↔ e.sameCase = true ∧ e.common check_99e3e5a0c876_15.head = .yes ∧
      (∃ s ∈ check_99e3e5a0c876_15.items, matched check_99e3e5a0c876_15 e s = true) ∧
      (requiresAll check_99e3e5a0c876_15.mode = true → ∀ s ∈ check_99e3e5a0c876_15.items, accounted check_99e3e5a0c876_15 e s = true) :=
  confirmed_iff check_99e3e5a0c876_15 e
set_option maxRecDepth 4096 in
example : tests check_99e3e5a0c876_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第二十五条（节选）　因保管条件恶劣，可能导致档案不安全的，应当采取以下措施：（一）属于国家所有，已列入档案机构移交范围的，向有关档案馆提前移交；未列入移交范围的，可由有关档案馆代管；（二）属于非国有企业、社会服务机构等单位和个人形成的档案，对国家和社会具有重要保存价值或者应当保密的，档案所有者应当妥善保管。
连续编号分项核对·逐项要求的履行记录
-/
def check_99e3e5a0c876_25 : Rule :=
  ⟨"因保管条件恶劣，可能导致档案不安全的，应当采取以下措施：", .duty, ["属于国家所有，已列入档案机构移交范围的，向有关档案馆提前移交；未列入移交范围的，可由有关档案馆代管", "属于非国有企业、社会服务机构等单位和个人形成的档案，对国家和社会具有重要保存价值或者应当保密的，档案所有者应当妥善保管"]⟩
theorem rule_99e3e5a0c876_25 (e : Evidence) :
    confirmed check_99e3e5a0c876_25 e = true ↔ e.sameCase = true ∧ e.common check_99e3e5a0c876_25.head = .yes ∧
      (∃ s ∈ check_99e3e5a0c876_25.items, matched check_99e3e5a0c876_25 e s = true) ∧
      (requiresAll check_99e3e5a0c876_25.mode = true → ∀ s ∈ check_99e3e5a0c876_25.items, accounted check_99e3e5a0c876_25 e s = true) :=
  confirmed_iff check_99e3e5a0c876_25 e
set_option maxRecDepth 4096 in
example : tests check_99e3e5a0c876_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第十条（节选）　市、区县人民政府及开发区管理委员会应当安排民用建筑节能资金用于下列活动或者补助：（一）财政投资的既有民用建筑的节能改造；（二）编制民用建筑节能规划、制定技术标准、规范规程、图集等；（三）民用建筑能耗监测、控制、测评及审计；（四）既有民用建筑规模及能耗普查和统计；（五）建筑节能工作的宣传、培训；（六）非财政投资的既有民用建筑的节能改造补助；（七）建筑节能新技术、新工艺、新材料、新设备研发的补助；（八）绿色建筑示范项目的补助；（九）可再生能源示范项目的补助；（十）农村新型墙体材料示范的居住建筑的补助；（十一）建筑节能预制装配式混凝土工业化基地建设的补助；（十二）与民用建筑节能发展有关的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_954c46650cc6_10 : Rule :=
  ⟨"市、区县人民政府及开发区管理委员会应当安排民用建筑节能资金用于下列活动或者补助：", .candidate, ["财政投资的既有民用建筑的节能改造", "编制民用建筑节能规划、制定技术标准、规范规程、图集等", "民用建筑能耗监测、控制、测评及审计", "既有民用建筑规模及能耗普查和统计", "建筑节能工作的宣传、培训", "非财政投资的既有民用建筑的节能改造补助", "建筑节能新技术、新工艺、新材料、新设备研发的补助", "绿色建筑示范项目的补助", "可再生能源示范项目的补助", "农村新型墙体材料示范的居住建筑的补助", "建筑节能预制装配式混凝土工业化基地建设的补助", "与民用建筑节能发展有关的其他活动"]⟩
theorem rule_954c46650cc6_10 (e : Evidence) :
    confirmed check_954c46650cc6_10 e = true ↔ e.sameCase = true ∧ e.common check_954c46650cc6_10.head = .yes ∧
      (∃ s ∈ check_954c46650cc6_10.items, matched check_954c46650cc6_10 e s = true) ∧
      (requiresAll check_954c46650cc6_10.mode = true → ∀ s ∈ check_954c46650cc6_10.items, accounted check_954c46650cc6_10 e s = true) :=
  confirmed_iff check_954c46650cc6_10 e
set_option maxRecDepth 4096 in
example : tests check_954c46650cc6_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第十八条（节选）　申请燃气经营许可证的企业，应当向燃气行政主管部门提交以下材料，并对其真实性、合法性、有效性负责：（一）燃气经营许可申请书；（二）燃气气质检测报告，与气源供应企业签订的供用气合同书；（三）燃气设施建设工程竣工验收合格情况；（四）主要负责人、安全生产管理人员以及运行、维护和抢修等人员的专业培训考核合格情况；（五）固定的经营场所的产权或者租赁情况；（六）企业工商登记和资本结构情况的说明；（七）完善的安全管理制度和健全的经营方案；（八）法律法规规定的其他材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_4e370f67cd8c_18 : Rule :=
  ⟨"申请燃气经营许可证的企业，应当向燃气行政主管部门提交以下材料，并对其真实性、合法性、有效性负责：", .duty, ["燃气经营许可申请书", "燃气气质检测报告，与气源供应企业签订的供用气合同书", "燃气设施建设工程竣工验收合格情况", "主要负责人、安全生产管理人员以及运行、维护和抢修等人员的专业培训考核合格情况", "固定的经营场所的产权或者租赁情况", "企业工商登记和资本结构情况的说明", "完善的安全管理制度和健全的经营方案", "法律法规规定的其他材料"]⟩
theorem rule_4e370f67cd8c_18 (e : Evidence) :
    confirmed check_4e370f67cd8c_18 e = true ↔ e.sameCase = true ∧ e.common check_4e370f67cd8c_18.head = .yes ∧
      (∃ s ∈ check_4e370f67cd8c_18.items, matched check_4e370f67cd8c_18 e s = true) ∧
      (requiresAll check_4e370f67cd8c_18.mode = true → ∀ s ∈ check_4e370f67cd8c_18.items, accounted check_4e370f67cd8c_18 e s = true) :=
  confirmed_iff check_4e370f67cd8c_18 e
set_option maxRecDepth 4096 in
example : tests check_4e370f67cd8c_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第四十四条（节选）　划分物业管理区域应当考虑共用设施设备、建筑物规模、社区建设等因素，根据相对独立、便于管理的原则，按照下列情况进行具体划分：（一）按照物业项目建设用地规划许可证确定的红线图范围划定；（二）物业主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域，但其主要配套设施设备和相关场地能够分割并独立使用的，可以划分为不同的物业管理区域；（三）已经实施物业管理的区域，其主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域；其主要配套设施设备和相关场地能够分割并独立使用的，经业主大会同意后可以划分为不同的物业管理区域；（四）不同物业管理区域地理上自然相连的，业主未入住前，经各自建设单位同意，并已向物业买受人明示，或者业主入住后，经各自的业主大会同意后，可以合并为一个物业管理区域。
连续编号分项核对·列举事项的分项归属
-/
def check_299bd6a0a564_44 : Rule :=
  ⟨"划分物业管理区域应当考虑共用设施设备、建筑物规模、社区建设等因素，根据相对独立、便于管理的原则，按照下列情况进行具体划分：", .candidate, ["按照物业项目建设用地规划许可证确定的红线图范围划定", "物业主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域，但其主要配套设施设备和相关场地能够分割并独立使用的，可以划分为不同的物业管理区域", "已经实施物业管理的区域，其主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域；其主要配套设施设备和相关场地能够分割并独立使用的，经业主大会同意后可以划分为不同的物业管理区域", "不同物业管理区域地理上自然相连的，业主未入住前，经各自建设单位同意，并已向物业买受人明示，或者业主入住后，经各自的业主大会同意后，可以合并为一个物业管理区域"]⟩
theorem rule_299bd6a0a564_44 (e : Evidence) :
    confirmed check_299bd6a0a564_44 e = true ↔ e.sameCase = true ∧ e.common check_299bd6a0a564_44.head = .yes ∧
      (∃ s ∈ check_299bd6a0a564_44.items, matched check_299bd6a0a564_44 e s = true) ∧
      (requiresAll check_299bd6a0a564_44.mode = true → ∀ s ∈ check_299bd6a0a564_44.items, accounted check_299bd6a0a564_44 e s = true) :=
  confirmed_iff check_299bd6a0a564_44 e
set_option maxRecDepth 4096 in
example : tests check_299bd6a0a564_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百一十四条（节选）　本条例中有关用语的含义：（一）物业，是指房屋及其配套的设施设备和相关场地；（二）物业使用人，是指物业的承租人和实际使用物业的其他人；（三）专业经营设施设备，是指变（配）电、二次供水、燃气调压、热交换站等设施设备及相关管线。
连续编号分项核对·列举事项的分项归属
-/
def check_299bd6a0a564_114 : Rule :=
  ⟨"本条例中有关用语的含义：", .candidate, ["物业，是指房屋及其配套的设施设备和相关场地", "物业使用人，是指物业的承租人和实际使用物业的其他人", "专业经营设施设备，是指变（配）电、二次供水、燃气调压、热交换站等设施设备及相关管线"]⟩
theorem rule_299bd6a0a564_114 (e : Evidence) :
    confirmed check_299bd6a0a564_114 e = true ↔ e.sameCase = true ∧ e.common check_299bd6a0a564_114.head = .yes ∧
      (∃ s ∈ check_299bd6a0a564_114.items, matched check_299bd6a0a564_114 e s = true) ∧
      (requiresAll check_299bd6a0a564_114.mode = true → ∀ s ∈ check_299bd6a0a564_114.items, accounted check_299bd6a0a564_114 e s = true) :=
  confirmed_iff check_299bd6a0a564_114 e
set_option maxRecDepth 4096 in
example : tests check_299bd6a0a564_114 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第二十六条（节选）　产生生活垃圾的单位、家庭和个人是生活垃圾分类投放的责任主体，应当按照下列规定投放生活垃圾：（一）按照规定的时间、地点、种类投放；（二）可回收物投入相应的收集容器或者交售给再生资源回收经营者；（三）家庭厨余垃圾沥干投放，餐饮经营者产生的厨余垃圾投放至专用垃圾收集容器；（四）有害垃圾中的灯管、水银产品等易碎或者含有液体的，采取防止破损或者渗漏的措施后投放；（五）家具、电器等体积大、整体性强或者需要拆分再处理的垃圾，预约再生资源回收经营者回收或者投放至指定地点；（六）禁止将建筑垃圾、工业固体废物、危险废物等混入生活垃圾进行投放。
连续编号分项核对·列举事项的分项归属
-/
def check_bd90f033091b_26 : Rule :=
  ⟨"产生生活垃圾的单位、家庭和个人是生活垃圾分类投放的责任主体，应当按照下列规定投放生活垃圾：", .candidate, ["按照规定的时间、地点、种类投放", "可回收物投入相应的收集容器或者交售给再生资源回收经营者", "家庭厨余垃圾沥干投放，餐饮经营者产生的厨余垃圾投放至专用垃圾收集容器", "有害垃圾中的灯管、水银产品等易碎或者含有液体的，采取防止破损或者渗漏的措施后投放", "家具、电器等体积大、整体性强或者需要拆分再处理的垃圾，预约再生资源回收经营者回收或者投放至指定地点", "禁止将建筑垃圾、工业固体废物、危险废物等混入生活垃圾进行投放"]⟩
theorem rule_bd90f033091b_26 (e : Evidence) :
    confirmed check_bd90f033091b_26 e = true ↔ e.sameCase = true ∧ e.common check_bd90f033091b_26.head = .yes ∧
      (∃ s ∈ check_bd90f033091b_26.items, matched check_bd90f033091b_26 e s = true) ∧
      (requiresAll check_bd90f033091b_26.mode = true → ∀ s ∈ check_bd90f033091b_26.items, accounted check_bd90f033091b_26 e s = true) :=
  confirmed_iff check_bd90f033091b_26 e
set_option maxRecDepth 4096 in
example : tests check_bd90f033091b_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十三条（节选）　秦岭范围下列区域，除国土空间规划确定的城镇开发边界范围外，应当划为核心保护区：（一）海拔2000米以上区域，秦岭山系主梁两侧各1000米以内、主要支脉两侧各500米以内的区域；（二）国家公园、自然保护区的核心保护区，世界遗产；（三）饮用水水源一级保护区；（四）自然保护区一般控制区中珍稀濒危野生动物栖息地与其他重要生态功能区集中连片，需要整体性、系统性保护的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_d3c2dd0ec7f5_33 : Rule :=
  ⟨"秦岭范围下列区域，除国土空间规划确定的城镇开发边界范围外，应当划为核心保护区：", .candidate, ["海拔2000米以上区域，秦岭山系主梁两侧各1000米以内、主要支脉两侧各500米以内的区域", "国家公园、自然保护区的核心保护区，世界遗产", "饮用水水源一级保护区", "自然保护区一般控制区中珍稀濒危野生动物栖息地与其他重要生态功能区集中连片，需要整体性、系统性保护的区域"]⟩
theorem rule_d3c2dd0ec7f5_33 (e : Evidence) :
    confirmed check_d3c2dd0ec7f5_33 e = true ↔ e.sameCase = true ∧ e.common check_d3c2dd0ec7f5_33.head = .yes ∧
      (∃ s ∈ check_d3c2dd0ec7f5_33.items, matched check_d3c2dd0ec7f5_33 e s = true) ∧
      (requiresAll check_d3c2dd0ec7f5_33.mode = true → ∀ s ∈ check_d3c2dd0ec7f5_33.items, accounted check_d3c2dd0ec7f5_33 e s = true) :=
  confirmed_iff check_d3c2dd0ec7f5_33 e
set_option maxRecDepth 4096 in
example : tests check_d3c2dd0ec7f5_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第二十八条（节选）　禁止携带犬只进入下列区域：（一）机关办公区、医院、学校、幼儿园；（二）文物保护单位、博物馆、图书馆、体育场馆、文化娱乐场所；（三）餐饮场所、商场、宾馆；（四）公共汽车、城市轨道交通、出租车小汽车及候车场所；（五）城市广场、公园、城市主要交通干道、步行街区；（六）其他明示禁止携带犬只进入的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_763c0c26e42b_28 : Rule :=
  ⟨"禁止携带犬只进入下列区域：", .prohibited, ["机关办公区、医院、学校、幼儿园", "文物保护单位、博物馆、图书馆、体育场馆、文化娱乐场所", "餐饮场所、商场、宾馆", "公共汽车、城市轨道交通、出租车小汽车及候车场所", "城市广场、公园、城市主要交通干道、步行街区", "其他明示禁止携带犬只进入的区域"]⟩
theorem rule_763c0c26e42b_28 (e : Evidence) :
    confirmed check_763c0c26e42b_28 e = true ↔ e.sameCase = true ∧ e.common check_763c0c26e42b_28.head = .yes ∧
      (∃ s ∈ check_763c0c26e42b_28.items, matched check_763c0c26e42b_28 e s = true) ∧
      (requiresAll check_763c0c26e42b_28.mode = true → ∀ s ∈ check_763c0c26e42b_28.items, accounted check_763c0c26e42b_28 e s = true) :=
  confirmed_iff check_763c0c26e42b_28 e
set_option maxRecDepth 4096 in
example : tests check_763c0c26e42b_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第六十六条（节选）　集中供热相关部门应当按照下列规定，履行监督管理职责：（一）发展改革部门负责集中供热工程的项目审批，协调集中供热的能源供应等事项；（二）资源规划主管部门负责确定热源厂（站）及供热管网线位，做好热源厂（站）及其他供热设施建设用地的保障工作；（三）住房建设行政主管部门负责民用建筑供热管网、散热设备等供热设施的竣工验收备案，负责供热设施管理单位有关集中供热工作的监督管理；（四）生态环境主管部门负责供热企业排放的污染物类别、浓度指标等事项的监督管理；（五）应急管理部门依法负责供热安全生产工作的综合监督管理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_e4c0864c3966_66 : Rule :=
  ⟨"集中供热相关部门应当按照下列规定，履行监督管理职责：", .role, ["发展改革部门负责集中供热工程的项目审批，协调集中供热的能源供应等事项", "资源规划主管部门负责确定热源厂（站）及供热管网线位，做好热源厂（站）及其他供热设施建设用地的保障工作", "住房建设行政主管部门负责民用建筑供热管网、散热设备等供热设施的竣工验收备案，负责供热设施管理单位有关集中供热工作的监督管理", "生态环境主管部门负责供热企业排放的污染物类别、浓度指标等事项的监督管理", "应急管理部门依法负责供热安全生产工作的综合监督管理"]⟩
theorem rule_e4c0864c3966_66 (e : Evidence) :
    confirmed check_e4c0864c3966_66 e = true ↔ e.sameCase = true ∧ e.common check_e4c0864c3966_66.head = .yes ∧
      (∃ s ∈ check_e4c0864c3966_66.items, matched check_e4c0864c3966_66 e s = true) ∧
      (requiresAll check_e4c0864c3966_66.mode = true → ∀ s ∈ check_e4c0864c3966_66.items, accounted check_e4c0864c3966_66 e s = true) :=
  confirmed_iff check_e4c0864c3966_66 e
set_option maxRecDepth 4096 in
example : tests check_e4c0864c3966_66 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第七十九条（节选）　本条例下列用语的含义：（一）供热企业，是指从事供热生产经营的企业，包括拥有一定规模的稳定热源并直接向用户供热的企业和外购热源向用户供热的企业；（二）用户，是指有偿使用供热企业提供的热能的单位和个人；（三）供热设施，包括共用供热设施和室内供热设施。
连续编号分项核对·列举事项的分项归属
-/
def check_e4c0864c3966_79 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["供热企业，是指从事供热生产经营的企业，包括拥有一定规模的稳定热源并直接向用户供热的企业和外购热源向用户供热的企业", "用户，是指有偿使用供热企业提供的热能的单位和个人", "供热设施，包括共用供热设施和室内供热设施"]⟩
theorem rule_e4c0864c3966_79 (e : Evidence) :
    confirmed check_e4c0864c3966_79 e = true ↔ e.sameCase = true ∧ e.common check_e4c0864c3966_79.head = .yes ∧
      (∃ s ∈ check_e4c0864c3966_79.items, matched check_e4c0864c3966_79 e s = true) ∧
      (requiresAll check_e4c0864c3966_79.mode = true → ∀ s ∈ check_e4c0864c3966_79.items, accounted check_e4c0864c3966_79 e s = true) :=
  confirmed_iff check_e4c0864c3966_79 e
set_option maxRecDepth 4096 in
example : tests check_e4c0864c3966_79 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
