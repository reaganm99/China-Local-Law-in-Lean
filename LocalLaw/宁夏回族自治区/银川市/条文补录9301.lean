import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第八条（节选）　城乡建设应当按照下列原则规划中小学校、幼儿园用地：（一）每一万居住人口区域内设立十二个班级规模的幼儿园一所；（二）每一万居住人口区域内设立二十四个班级规模的小学一所；（三）每二万居住人口区域内设立三十六个班级规模的中学一所。
按项核对办理要求
-/
def check_913ff38b5243_8 : Rule :=
  ⟨"城乡建设应当按照下列原则规划中小学校、幼儿园用地：", .duty, ["每一万居住人口区域内设立十二个班级规模的幼儿园一所", "每一万居住人口区域内设立二十四个班级规模的小学一所", "每二万居住人口区域内设立三十六个班级规模的中学一所"]⟩
theorem rule_913ff38b5243_8 (i : Nat) (e : Evidence) :
    review check_913ff38b5243_8 i e = positive check_913ff38b5243_8.mode ↔
    e.scope check_913ff38b5243_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_913ff38b5243_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_913ff38b5243_8 i e
example : tests check_913ff38b5243_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第四条（节选）　下列重大事项，应当提请市人大常委会审议，并作出相应的决议、决定：（一）保证宪法、法律、法规和上级人民代表大会及其常务委员会、本级人民代表大会的决议、决定在本行政区域执行的重大措施；（二）推进依法治市、建设法治银川，促进民族团结和维护社会稳定等加强社会主义民主法治建设的重大决策部署；（三）本市重大改革措施、重大民生工程、重大项目建设、城镇建设等；（四）本市国民经济和社会发展中长期规划的调整，年度计划的部分变更；（五）城市总体规划、城镇体系规划和土地利用总体规划的编制、实施、修订和调整情况；（六）市本级财政预算（含债务）的调整方案和决算草案；（七）经依法批准后，决定同外国城市和地区缔结友好关系；（八）授予本市地方荣誉称号；（九）法律法规规定或者市人大常委会认为需要作出决议、决定的其他事项。
按项核对办理要求
-/
def check_65b9e3a65d68_4 : Rule :=
  ⟨"下列重大事项，应当提请市人大常委会审议，并作出相应的决议、决定：", .duty, ["保证宪法、法律、法规和上级人民代表大会及其常务委员会、本级人民代表大会的决议、决定在本行政区域执行的重大措施", "推进依法治市、建设法治银川，促进民族团结和维护社会稳定等加强社会主义民主法治建设的重大决策部署", "本市重大改革措施、重大民生工程、重大项目建设、城镇建设等", "本市国民经济和社会发展中长期规划的调整，年度计划的部分变更", "城市总体规划、城镇体系规划和土地利用总体规划的编制、实施、修订和调整情况", "市本级财政预算（含债务）的调整方案和决算草案", "经依法批准后，决定同外国城市和地区缔结友好关系", "授予本市地方荣誉称号", "法律法规规定或者市人大常委会认为需要作出决议、决定的其他事项"]⟩
theorem rule_65b9e3a65d68_4 (i : Nat) (e : Evidence) :
    review check_65b9e3a65d68_4 i e = positive check_65b9e3a65d68_4.mode ↔
    e.scope check_65b9e3a65d68_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65b9e3a65d68_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65b9e3a65d68_4 i e
example : tests check_65b9e3a65d68_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第二十三条（节选）　全民健身设施的管理责任单位按照下列规定确定：（一）政府建设的公共体育设施和国家机关内部的体育设施，由政府及其有关部门明确或者指定的单位负责管理和维护；（二）社会力量投资开办的公共体育设施、经营性体育设施、企业事业单位和其他组织内部的体育设施，由产权人负责管理和维护；（三）捐赠的体育设施，由受捐赠单位负责管理和维护。
按项核对办理规定
-/
def check_4e84499d2e10_23 : Rule :=
  ⟨"全民健身设施的管理责任单位按照下列规定确定：", .standard, ["政府建设的公共体育设施和国家机关内部的体育设施，由政府及其有关部门明确或者指定的单位负责管理和维护", "社会力量投资开办的公共体育设施、经营性体育设施、企业事业单位和其他组织内部的体育设施，由产权人负责管理和维护", "捐赠的体育设施，由受捐赠单位负责管理和维护"]⟩
theorem rule_4e84499d2e10_23 (i : Nat) (e : Evidence) :
    review check_4e84499d2e10_23 i e = positive check_4e84499d2e10_23.mode ↔
    e.scope check_4e84499d2e10_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4e84499d2e10_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4e84499d2e10_23 i e
example : tests check_4e84499d2e10_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第八条（节选）　历史文化名城保护对象包括以下内容：（一）历史城区；（二）历史文化街区；（三）不可移动文物；（四）长城文化遗址；（五）秦渠、汉渠、汉延渠、唐徕渠等古灌溉渠系；（六）历史建筑；（七）传统村落；（八）古树名木；（九）历史地名；（十）非物质文化遗产；（十一）法律、法规规定的其他保护对象。
按项核对列明范围
-/
def check_c0619fd4103b_8 : Rule :=
  ⟨"历史文化名城保护对象包括以下内容：", .includeItem, ["历史城区", "历史文化街区", "不可移动文物", "长城文化遗址", "秦渠、汉渠、汉延渠、唐徕渠等古灌溉渠系", "历史建筑", "传统村落", "古树名木", "历史地名", "非物质文化遗产", "法律、法规规定的其他保护对象"]⟩
theorem rule_c0619fd4103b_8 (i : Nat) (e : Evidence) :
    review check_c0619fd4103b_8 i e = positive check_c0619fd4103b_8.mode ↔
    e.scope check_c0619fd4103b_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0619fd4103b_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0619fd4103b_8 i e
example : tests check_c0619fd4103b_8 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十三条（节选）　城市供水企业和用户应当按照以下规定负责供水设施的维修养护：（一）单位用户注册水表以前部分由城市供水企业负责维修养护，注册水表及注册水表以后部分由单位用户负责维修养护；（二）住宅小区以住宅楼单元为注册水表的，表井、注册水表及注册水表以前部分由城市供水企业负责维修养护，注册水表以后部分由单元用户共同负责维修养护；（三）分户设立注册水表的，注册水表及注册水表以前部分由城市供水企业负责维修养护，注册水表以后部分由用户负责维修养护。
按项核对办理要求
-/
def check_148f56f02fb0_13 : Rule :=
  ⟨"城市供水企业和用户应当按照以下规定负责供水设施的维修养护：", .duty, ["单位用户注册水表以前部分由城市供水企业负责维修养护，注册水表及注册水表以后部分由单位用户负责维修养护", "住宅小区以住宅楼单元为注册水表的，表井、注册水表及注册水表以前部分由城市供水企业负责维修养护，注册水表以后部分由单元用户共同负责维修养护", "分户设立注册水表的，注册水表及注册水表以前部分由城市供水企业负责维修养护，注册水表以后部分由用户负责维修养护"]⟩
theorem rule_148f56f02fb0_13 (i : Nat) (e : Evidence) :
    review check_148f56f02fb0_13 i e = positive check_148f56f02fb0_13.mode ↔
    e.scope check_148f56f02fb0_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_148f56f02fb0_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_148f56f02fb0_13 i e
example : tests check_148f56f02fb0_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十七条（节选）　城市更新一般按照下列程序实施：（一）确定城市更新实施主体；（二）编制城市更新项目实施方案；（三）城市更新项目实施方案审查；（四）城市更新项目实施方案审定；（五）城市更新项目实施；（六）法律、法规及本条例规定的其他程序。
按项核对办理规定
-/
def check_919a965d6b6f_17 : Rule :=
  ⟨"城市更新一般按照下列程序实施：", .standard, ["确定城市更新实施主体", "编制城市更新项目实施方案", "城市更新项目实施方案审查", "城市更新项目实施方案审定", "城市更新项目实施", "法律、法规及本条例规定的其他程序"]⟩
theorem rule_919a965d6b6f_17 (i : Nat) (e : Evidence) :
    review check_919a965d6b6f_17 i e = positive check_919a965d6b6f_17.mode ↔
    e.scope check_919a965d6b6f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_919a965d6b6f_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_919a965d6b6f_17 i e
example : tests check_919a965d6b6f_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十一条（节选）　任何单位和个人除不得实施《宁夏回族自治区城市绿化管理条例》规定的损害城市绿化和设施的行为以外，还不得实施以下行为：（一）损坏、擅自拆除绿篱、花坛或者铲除草坪；（二）擅自在绿地内用火、烧烤；（三）驾驶车辆碾压绿地或者在绿地内停放车辆。
按项核对明列禁止
-/
def check_9a474c6cf8a8_11 : Rule :=
  ⟨"任何单位和个人除不得实施《宁夏回族自治区城市绿化管理条例》规定的损害城市绿化和设施的行为以外，还不得实施以下行为：", .ban, ["损坏、擅自拆除绿篱、花坛或者铲除草坪", "擅自在绿地内用火、烧烤", "驾驶车辆碾压绿地或者在绿地内停放车辆"]⟩
theorem rule_9a474c6cf8a8_11 (i : Nat) (e : Evidence) :
    review check_9a474c6cf8a8_11 i e = positive check_9a474c6cf8a8_11.mode ↔
    e.scope check_9a474c6cf8a8_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a474c6cf8a8_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9a474c6cf8a8_11 i e
example : tests check_9a474c6cf8a8_11 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十二条（节选）　因建设确需砍伐的，按照下列规定办理审批手续：（一）一处一次砍伐乔木五十株以下或者灌木二十丛以下的，由市、县（市）城市绿化行政主管部门审批；（二）一处一次砍伐乔木超过五十株或者灌木超过二十丛的，由市、县（市）城市绿化行政主管部门审核，报本级人民政府审批。
按项核对办理规定
-/
def check_9a474c6cf8a8_12 : Rule :=
  ⟨"因建设确需砍伐的，按照下列规定办理审批手续：", .standard, ["一处一次砍伐乔木五十株以下或者灌木二十丛以下的，由市、县（市）城市绿化行政主管部门审批", "一处一次砍伐乔木超过五十株或者灌木超过二十丛的，由市、县（市）城市绿化行政主管部门审核，报本级人民政府审批"]⟩
theorem rule_9a474c6cf8a8_12 (i : Nat) (e : Evidence) :
    review check_9a474c6cf8a8_12 i e = positive check_9a474c6cf8a8_12.mode ↔
    e.scope check_9a474c6cf8a8_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a474c6cf8a8_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9a474c6cf8a8_12 i e
example : tests check_9a474c6cf8a8_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十三条（节选）　市、县（市）区人民政府及有关行政主管部门应当科学规划、合理布局和建设下列公共服务设施：（一）公共交通站台、站点配套设施、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、道路照明、停车泊位等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）商场、超市、农贸市场、集贸市场等生活设施；（五）公共厕所、垃圾筒、垃圾存放清运站、污水收集处理站（厂）等环卫设施；（六）体育场（馆）、图书馆、影剧院等公共文化设施；（七）公园、广场等休闲娱乐设施；（八）居住小区、街道、楼宇、门牌等地名指示设施；（九）广告栏、宣传栏等广告宣传设施；（十）其他与文明行为促进工作有关的设施。
按项核对办理要求
-/
def check_c8cd96b0ebe2_23 : Rule :=
  ⟨"市、县（市）区人民政府及有关行政主管部门应当科学规划、合理布局和建设下列公共服务设施：", .duty, ["公共交通站台、站点配套设施、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、道路照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍设施", "商场、超市、农贸市场、集贸市场等生活设施", "公共厕所、垃圾筒、垃圾存放清运站、污水收集处理站（厂）等环卫设施", "体育场（馆）、图书馆、影剧院等公共文化设施", "公园、广场等休闲娱乐设施", "居住小区、街道、楼宇、门牌等地名指示设施", "广告栏、宣传栏等广告宣传设施", "其他与文明行为促进工作有关的设施"]⟩
theorem rule_c8cd96b0ebe2_23 (i : Nat) (e : Evidence) :
    review check_c8cd96b0ebe2_23 i e = positive check_c8cd96b0ebe2_23.mode ↔
    e.scope check_c8cd96b0ebe2_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8cd96b0ebe2_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8cd96b0ebe2_23 i e
example : tests check_c8cd96b0ebe2_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十六条（节选）　海绵城市设施应当按照下列规定确定运行维护主体：（一）政府投资项目的海绵城市设施，由项目管理部门或者其委托的其他主体负责运行维护；（二）社会投资项目的海绵城市设施，由项目所有权人或者其委托的其他主体负责运行维护；（三）政府与社会资本合作投资项目的海绵城市设施，按照合同约定确定运行维护主体。
按项核对办理要求
-/
def check_3d73bede9706_16 : Rule :=
  ⟨"海绵城市设施应当按照下列规定确定运行维护主体：", .duty, ["政府投资项目的海绵城市设施，由项目管理部门或者其委托的其他主体负责运行维护", "社会投资项目的海绵城市设施，由项目所有权人或者其委托的其他主体负责运行维护", "政府与社会资本合作投资项目的海绵城市设施，按照合同约定确定运行维护主体"]⟩
theorem rule_3d73bede9706_16 (i : Nat) (e : Evidence) :
    review check_3d73bede9706_16 i e = positive check_3d73bede9706_16.mode ↔
    e.scope check_3d73bede9706_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d73bede9706_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d73bede9706_16 i e
example : tests check_3d73bede9706_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第八条（节选）　建设单位应当按照下列标准为新建物业配置物业服务用房，并向市物业主管部门备案：（一）建筑面积在五万平方米以内的，按照不低于建筑总面积的千分之四配置，最少不低于一百二十平方米；（二）建筑面积超过五万平方米的，除按照五万平方米的千分之四配置外，超过部分按照不低于千分之二的标准配置；（三）住宅（含商住）项目物业服务用房应当位于地面以上一至二层；（四）物业服务用房应当具备基本装修和水、暖、电、采光、通风等设施，可直接投入使用。
按项核对办理要求
-/
def check_c722dd296872_8 : Rule :=
  ⟨"建设单位应当按照下列标准为新建物业配置物业服务用房，并向市物业主管部门备案：", .duty, ["建筑面积在五万平方米以内的，按照不低于建筑总面积的千分之四配置，最少不低于一百二十平方米", "建筑面积超过五万平方米的，除按照五万平方米的千分之四配置外，超过部分按照不低于千分之二的标准配置", "住宅（含商住）项目物业服务用房应当位于地面以上一至二层", "物业服务用房应当具备基本装修和水、暖、电、采光、通风等设施，可直接投入使用"]⟩
theorem rule_c722dd296872_8 (i : Nat) (e : Evidence) :
    review check_c722dd296872_8 i e = positive check_c722dd296872_8.mode ↔
    e.scope check_c722dd296872_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c722dd296872_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c722dd296872_8 i e
example : tests check_c722dd296872_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第三十四条（节选）　业主委员会除履行国务院《物业管理条例》《宁夏回族自治区物业管理条例》规定的职责外，还可以履行下列职责：（一）拟订物业共用部位、共用设施设备、共有部分收益的管理、使用和分配方案，经业主大会同意后组织实施；（二）根据业主大会的授权，代表全体业主参加因物业管理活动发生的诉讼。
按项核对明列职责
-/
def check_c722dd296872_34 : Rule :=
  ⟨"业主委员会除履行国务院《物业管理条例》《宁夏回族自治区物业管理条例》规定的职责外，还可以履行下列职责：", .role, ["拟订物业共用部位、共用设施设备、共有部分收益的管理、使用和分配方案，经业主大会同意后组织实施", "根据业主大会的授权，代表全体业主参加因物业管理活动发生的诉讼"]⟩
theorem rule_c722dd296872_34 (i : Nat) (e : Evidence) :
    review check_c722dd296872_34 i e = positive check_c722dd296872_34.mode ↔
    e.scope check_c722dd296872_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c722dd296872_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c722dd296872_34 i e
example : tests check_c722dd296872_34 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十七条（节选）　市、县(区)人民代表大会常务委员会及乡(镇)人民代表大会对本级人民政府实行行政执法责任制的情况按下列规定实施监督：(一)听取和审议关于实行行政执法责任制工作的报告；(二)依法组织开展执法检查和视察；(三)对有关行政政执法案件办结情况进行调查；(四)依法提出询问和质询；(五)对人大常委会任命的国家机关工作人员进行述职评议或者考核；(六)法律、法规规定的其他监督方式。
按项核对办理规定
-/
def check_2ce60144cea6_27 : Rule :=
  ⟨"市、县(区)人民代表大会常务委员会及乡(镇)人民代表大会对本级人民政府实行行政执法责任制的情况按下列规定实施监督：", .standard, ["听取和审议关于实行行政执法责任制工作的报告", "依法组织开展执法检查和视察", "对有关行政政执法案件办结情况进行调查", "依法提出询问和质询", "对人大常委会任命的国家机关工作人员进行述职评议或者考核", "法律、法规规定的其他监督方式"]⟩
theorem rule_2ce60144cea6_27 (i : Nat) (e : Evidence) :
    review check_2ce60144cea6_27 i e = positive check_2ce60144cea6_27.mode ↔
    e.scope check_2ce60144cea6_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ce60144cea6_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ce60144cea6_27 i e
example : tests check_2ce60144cea6_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第十六条（节选）　青年志愿者享有以下权利：(一)参加青年志愿者组织的各种活动，接受有关教育、培训；(二)请求青年志愿者组织帮助解决在志愿活动中遇到的实际困难和问题；(三)获得从事志愿服务工作所需的物质和安全保障；(四)对青年志愿者组织的工作提出建议、批评和进行监督；(五)有困难时优先得到青年志愿者组织的帮助和服务；(六)自愿退出青年志愿者组织。
按项核对权利行使
-/
def check_c05034812ede_16 : Rule :=
  ⟨"青年志愿者享有以下权利：", .right, ["参加青年志愿者组织的各种活动，接受有关教育、培训", "请求青年志愿者组织帮助解决在志愿活动中遇到的实际困难和问题", "获得从事志愿服务工作所需的物质和安全保障", "对青年志愿者组织的工作提出建议、批评和进行监督", "有困难时优先得到青年志愿者组织的帮助和服务", "自愿退出青年志愿者组织"]⟩
theorem rule_c05034812ede_16 (i : Nat) (e : Evidence) :
    review check_c05034812ede_16 i e = positive check_c05034812ede_16.mode ↔
    e.scope check_c05034812ede_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c05034812ede_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c05034812ede_16 i e
example : tests check_c05034812ede_16 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
