import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第十九条（节选）　村民申请建设住宅，有下列情形之一的，不予批准:（一）不是本集体经济组织成员的（乡镇或者县级人民政府组织集中建设住宅的除外）；（二）不符合乡镇国土空间规划（土地利用总体规划）、村庄规划的；
按引导语核对前两项的归属
-/
def check_3b7e8ad42dc8_19 : Rule :=
  ⟨"村民申请建设住宅，有下列情形之一的，不予批准", .member, "不是本集体经济组织成员的（乡镇或者县级人民政府组织集中建设住宅的除外）", "不符合乡镇国土空间规划（土地利用总体规划）、村庄规划的"⟩
theorem rule_3b7e8ad42dc8_19 (e : Evidence) (i : Position) :
    review check_3b7e8ad42dc8_19 e i = .listed ↔
    e.applies check_3b7e8ad42dc8_19 i (words check_3b7e8ad42dc8_19 i) = .yes ∧
    e.fact check_3b7e8ad42dc8_19 i (words check_3b7e8ad42dc8_19 i) = .yes :=
  positive_iff check_3b7e8ad42dc8_19 e i
example : tests check_3b7e8ad42dc8_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第四十条（节选）　有下列事迹之一者，按照国家、省的有关规定给予表彰、奖励：（一）市容环境卫生工作成绩突出的；（二）建设、维护和管理公共环境卫生设施效果显著的；
按引导语核对前两项的归属
-/
def check_010ccf4d1ae8_40 : Rule :=
  ⟨"有下列事迹之一者，按照国家、省的有关规定给予表彰、奖励", .member, "市容环境卫生工作成绩突出的", "建设、维护和管理公共环境卫生设施效果显著的"⟩
theorem rule_010ccf4d1ae8_40 (e : Evidence) (i : Position) :
    review check_010ccf4d1ae8_40 e i = .listed ↔
    e.applies check_010ccf4d1ae8_40 i (words check_010ccf4d1ae8_40 i) = .yes ∧
    e.fact check_010ccf4d1ae8_40 i (words check_010ccf4d1ae8_40 i) = .yes :=
  positive_iff check_010ccf4d1ae8_40 e i
example : tests check_010ccf4d1ae8_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第三十一条（节选）　城市桥梁隧道管理机构违反本条例规定，有下列行为之一的，由市建设行政主管部门责令改正；情节严重的，由有关部门对直接负责的主管人员和其他直接责任人给予行政处分；构成犯罪的，依法追究刑事责任：（一）不按规定对城市桥梁、隧道养护工作实施监督检查的；（二）未编制城市桥梁、隧道养护中长期规划和年度计划的；
按引导语核对前两项的归属
-/
def check_96d06283357f_31 : Rule :=
  ⟨"城市桥梁隧道管理机构违反本条例规定，有下列行为之一的，由市建设行政主管部门责令改正；情节严重的，由有关部门对直接负责的主管人员和其他直接责任人给予行政处分；构成犯罪的，依法追究刑事责任", .member, "不按规定对城市桥梁、隧道养护工作实施监督检查的", "未编制城市桥梁、隧道养护中长期规划和年度计划的"⟩
theorem rule_96d06283357f_31 (e : Evidence) (i : Position) :
    review check_96d06283357f_31 e i = .listed ↔
    e.applies check_96d06283357f_31 i (words check_96d06283357f_31 i) = .yes ∧
    e.fact check_96d06283357f_31 i (words check_96d06283357f_31 i) = .yes :=
  positive_iff check_96d06283357f_31 e i
example : tests check_96d06283357f_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二十一条（节选）　市人民政府民政部门应当建立和完善慈善信息网络系统，建立统一的公益慈善信息平台，及时发布下列信息，但依法应当保密的除外：（一）募捐机构的信息；（二）募捐活动信息；
按引导语核对前两项的归属
-/
def check_34afc8529bbb_21 : Rule :=
  ⟨"市人民政府民政部门应当建立和完善慈善信息网络系统，建立统一的公益慈善信息平台，及时发布下列信息，但依法应当保密的除外", .member, "募捐机构的信息", "募捐活动信息"⟩
theorem rule_34afc8529bbb_21 (e : Evidence) (i : Position) :
    review check_34afc8529bbb_21 e i = .listed ↔
    e.applies check_34afc8529bbb_21 i (words check_34afc8529bbb_21 i) = .yes ∧
    e.fact check_34afc8529bbb_21 i (words check_34afc8529bbb_21 i) = .yes :=
  positive_iff check_34afc8529bbb_21 e i
example : tests check_34afc8529bbb_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第十一条（节选）　一级保护区内应当遵守以下规定:（一）禁止新建、扩建与供水设施和保护水源无关的建设项目；（二）禁止向小溪河和水库水体排放污水、废液；
按引导语核对前两项的归属
-/
def check_d35091af297d_11 : Rule :=
  ⟨"一级保护区内应当遵守以下规定", .member, "禁止新建、扩建与供水设施和保护水源无关的建设项目", "禁止向小溪河和水库水体排放污水、废液"⟩
theorem rule_d35091af297d_11 (e : Evidence) (i : Position) :
    review check_d35091af297d_11 e i = .listed ↔
    e.applies check_d35091af297d_11 i (words check_d35091af297d_11 i) = .yes ∧
    e.fact check_d35091af297d_11 i (words check_d35091af297d_11 i) = .yes :=
  positive_iff check_d35091af297d_11 e i
example : tests check_d35091af297d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第十六条（节选）　沩山风景名胜区管理机构应当会同宁乡市国土、林业、旅游、文物等行政主管部门，对风景名胜区内下列人文景观资源和自然景观资源建立档案、加强监测、制定专项保护措施：（一）炭河里遗址、密印寺、张南轩墓（含张浚墓）、何叔衡故居、谢觉哉故居、惠同廊桥、状元易祓墓、裴休墓、毛公桥、何南薰墓、田冲兰花屋场等人文景观资源。（二）沩山峡谷、香榧林、青羊湖、千佛洞、小龙潭、城大林场、城墙大山、三关门、百叶坡大峡谷、峡溪峡谷、大沩秋色林、千年银杏等自然景观资源。
按引导语核对前两项的归属
-/
def check_169b04385274_16 : Rule :=
  ⟨"沩山风景名胜区管理机构应当会同宁乡市国土、林业、旅游、文物等行政主管部门，对风景名胜区内下列人文景观资源和自然景观资源建立档案、加强监测、制定专项保护措施", .member, "炭河里遗址、密印寺、张南轩墓（含张浚墓）、何叔衡故居、谢觉哉故居、惠同廊桥、状元易祓墓、裴休墓、毛公桥、何南薰墓、田冲兰花屋场等人文景观资源", "沩山峡谷、香榧林、青羊湖、千佛洞、小龙潭、城大林场、城墙大山、三关门、百叶坡大峡谷、峡溪峡谷、大沩秋色林、千年银杏等自然景观资源"⟩
theorem rule_169b04385274_16 (e : Evidence) (i : Position) :
    review check_169b04385274_16 e i = .listed ↔
    e.applies check_169b04385274_16 i (words check_169b04385274_16 i) = .yes ∧
    e.fact check_169b04385274_16 i (words check_169b04385274_16 i) = .yes :=
  positive_iff check_169b04385274_16 e i
example : tests check_169b04385274_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第二十七条（节选）　在沩山风景名胜区内进行下列活动，应当经沩山风景名胜区管理机构审核后，依照有关法律、法规的规定报有关行政主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐、演艺、拍摄电影电视等活动；
按引导语核对前两项的归属
-/
def check_169b04385274_27 : Rule :=
  ⟨"在沩山风景名胜区内进行下列活动，应当经沩山风景名胜区管理机构审核后，依照有关法律、法规的规定报有关行政主管部门批准", .member, "设置、张贴商业广告", "举办大型游乐、演艺、拍摄电影电视等活动"⟩
theorem rule_169b04385274_27 (e : Evidence) (i : Position) :
    review check_169b04385274_27 e i = .listed ↔
    e.applies check_169b04385274_27 i (words check_169b04385274_27 i) = .yes ∧
    e.fact check_169b04385274_27 i (words check_169b04385274_27 i) = .yes :=
  positive_iff check_169b04385274_27 e i
example : tests check_169b04385274_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第三十八条（节选）　轨道交通运营单位应当提供下列服务，保障乘客合法权益：（一）保持车站和列车内的无障碍设施功能完好，为有需要的乘客提供无障碍乘车服务；（二）车厢内为老、弱、病、残、孕等乘客设置爱心专座；
按引导语核对前两项义务
-/
def check_22e2bec29548_38 : Rule :=
  ⟨"轨道交通运营单位应当提供下列服务，保障乘客合法权益", .must, "保持车站和列车内的无障碍设施功能完好，为有需要的乘客提供无障碍乘车服务", "车厢内为老、弱、病、残、孕等乘客设置爱心专座"⟩
theorem rule_22e2bec29548_38 (e : Evidence) (i : Position) :
    review check_22e2bec29548_38 e i = .fulfilled ↔
    e.applies check_22e2bec29548_38 i (words check_22e2bec29548_38 i) = .yes ∧
    e.fact check_22e2bec29548_38 i (words check_22e2bec29548_38 i) = .yes :=
  positive_iff check_22e2bec29548_38 e i
example : tests check_22e2bec29548_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
