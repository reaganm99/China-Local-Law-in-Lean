import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第三十四条（节选）　禁止在苏州国家历史文化名城内从事下列活动：（一）擅自占用园林绿地、河道水巷、传统街巷、道路设施等；（二）在古建筑、古树名木等保护对象上实施刻划、涂污等破坏行为；（三）擅自设置户外广告；（四）擅自设置、移动、涂改或者损毁保护标志；（五）擅自拆除不可移动文物；（六）其他对保护对象可能造成破坏性影响的活动。
按项核对明列禁止
-/
def check_f0485f73fb01_34 : Rule :=
  ⟨"禁止在苏州国家历史文化名城内从事下列活动：", .ban, ["擅自占用园林绿地、河道水巷、传统街巷、道路设施等", "在古建筑、古树名木等保护对象上实施刻划、涂污等破坏行为", "擅自设置户外广告", "擅自设置、移动、涂改或者损毁保护标志", "擅自拆除不可移动文物", "其他对保护对象可能造成破坏性影响的活动"]⟩
theorem rule_f0485f73fb01_34 (i : Nat) (e : Evidence) :
    review check_f0485f73fb01_34 i e = positive check_f0485f73fb01_34.mode ↔
    e.scope check_f0485f73fb01_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0485f73fb01_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0485f73fb01_34 i e
example : tests check_f0485f73fb01_34 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第五条（节选）　代表可以就下列事项提出议案：（一）保证宪法、法律、行政法规、省和本市地方性法规，上级人民代表大会及其常务委员会决议、决定在本市行政区域内遵守和执行的事项；（二）制定、修改、废止或者解释本市地方性法规的事项；（三）应当由市人民代表大会作出决议、决定的重大事项；（四）市人民代表大会对市人民代表大会常务委员会（以下简称常务委员会）、市人民政府、市监察委员会、市中级人民法院和市人民检察院工作实施监督的事项；（五）属于市人民代表大会职权范围内的其他事项。
按项核对可选方式
-/
def check_7041f0cb600a_5 : Rule :=
  ⟨"代表可以就下列事项提出议案：", .option, ["保证宪法、法律、行政法规、省和本市地方性法规，上级人民代表大会及其常务委员会决议、决定在本市行政区域内遵守和执行的事项", "制定、修改、废止或者解释本市地方性法规的事项", "应当由市人民代表大会作出决议、决定的重大事项", "市人民代表大会对市人民代表大会常务委员会（以下简称常务委员会）、市人民政府、市监察委员会、市中级人民法院和市人民检察院工作实施监督的事项", "属于市人民代表大会职权范围内的其他事项"]⟩
theorem rule_7041f0cb600a_5 (i : Nat) (e : Evidence) :
    review check_7041f0cb600a_5 i e = positive check_7041f0cb600a_5.mode ↔
    e.scope check_7041f0cb600a_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7041f0cb600a_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7041f0cb600a_5 i e
example : tests check_7041f0cb600a_5 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第十八条（节选）　对代表议案的审议或者研究意见可以提出下列处理建议：（一）将代表议案列入下次市人民代表大会会议议程；（二）将代表议案涉及事项交有关机关、组织办理；（三）将代表议案涉及事项列入常务委员会相关工作规划、计划，或者作为常务委员会工作参考。
按项核对可选方式
-/
def check_7041f0cb600a_18 : Rule :=
  ⟨"对代表议案的审议或者研究意见可以提出下列处理建议：", .option, ["将代表议案列入下次市人民代表大会会议议程", "将代表议案涉及事项交有关机关、组织办理", "将代表议案涉及事项列入常务委员会相关工作规划、计划，或者作为常务委员会工作参考"]⟩
theorem rule_7041f0cb600a_18 (i : Nat) (e : Evidence) :
    review check_7041f0cb600a_18 i e = positive check_7041f0cb600a_18.mode ↔
    e.scope check_7041f0cb600a_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7041f0cb600a_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7041f0cb600a_18 i e
example : tests check_7041f0cb600a_18 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三十九条（节选）　现场查验物业二十日前，建设单位应当向物业服务企业移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）设施设备的安装、使用和维护、保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）物业服务所必需的其他资料。
按项核对办理要求
-/
def check_fe2ad679a073_39 : Rule :=
  ⟨"现场查验物业二十日前，建设单位应当向物业服务企业移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "设施设备的安装、使用和维护、保养等技术资料", "物业质量保修文件和物业使用说明文件", "物业服务所必需的其他资料"]⟩
theorem rule_fe2ad679a073_39 (i : Nat) (e : Evidence) :
    review check_fe2ad679a073_39 i e = positive check_fe2ad679a073_39.mode ↔
    e.scope check_fe2ad679a073_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe2ad679a073_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fe2ad679a073_39 i e
example : tests check_fe2ad679a073_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第五十五条（节选）　业主大会成立前，需要利用共有部分进行经营的，应当在前期物业服务合同或者临时管理规约中约定下列事项：（一）可以开展经营的场地范围；（二）电梯、电梯外大堂等部位设置广告的标准及要求；（三）不同类型、区域的场地有偿利用的最低收费标准；（四）公共收益的财务管理要求；（五）相关的合同、会计凭证的建档保管、公示及查询办法；（六）公共收益收支情况的定期公示与审计办法；（七）对可能影响业主公共利益的经营性活动的禁止性要求。
按项核对办理要求
-/
def check_fe2ad679a073_55 : Rule :=
  ⟨"业主大会成立前，需要利用共有部分进行经营的，应当在前期物业服务合同或者临时管理规约中约定下列事项：", .duty, ["可以开展经营的场地范围", "电梯、电梯外大堂等部位设置广告的标准及要求", "不同类型、区域的场地有偿利用的最低收费标准", "公共收益的财务管理要求", "相关的合同、会计凭证的建档保管、公示及查询办法", "公共收益收支情况的定期公示与审计办法", "对可能影响业主公共利益的经营性活动的禁止性要求"]⟩
theorem rule_fe2ad679a073_55 (i : Nat) (e : Evidence) :
    review check_fe2ad679a073_55 i e = positive check_fe2ad679a073_55.mode ↔
    e.scope check_fe2ad679a073_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe2ad679a073_55 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fe2ad679a073_55 i e
example : tests check_fe2ad679a073_55 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十三条（节选）　市容环卫责任人按照下列规定确定：（一）居住区（含住宅区、集中或者零散居住区等）实行物业管理的由业主委托的物业服务企业负责，自行管理的由业主负责，其他由镇人民政府、街道办事处负责；（二）道路、桥梁、隧道、地下通道、公共广场、公共绿地、公共厕所等公共场地，以及开发区（园区）、风景名胜区的公共场地，由管理单位负责；（三）河道、湖泊等水域及其岸线由使用单位、管理单位负责；（四）地铁、轻轨、有轨电车、车站、码头、停车场、公交首末站，文化、体育、娱乐、游览等公共场所，以及商店、超市、集贸市场、展览展销场馆、金融服务网点、宾馆酒店等经营场所，由经营者、管理者负责；（五）建设项目施工现场由施工单位负责，尚未开工的建设项目用地由建设单位负责；（六）机关、团体、企业事业单位的办公、生产经营场所由本单位负责。
按项核对办理规定
-/
def check_de15729894bf_13 : Rule :=
  ⟨"市容环卫责任人按照下列规定确定：", .standard, ["居住区（含住宅区、集中或者零散居住区等）实行物业管理的由业主委托的物业服务企业负责，自行管理的由业主负责，其他由镇人民政府、街道办事处负责", "道路、桥梁、隧道、地下通道、公共广场、公共绿地、公共厕所等公共场地，以及开发区（园区）、风景名胜区的公共场地，由管理单位负责", "河道、湖泊等水域及其岸线由使用单位、管理单位负责", "地铁、轻轨、有轨电车、车站、码头、停车场、公交首末站，文化、体育、娱乐、游览等公共场所，以及商店、超市、集贸市场、展览展销场馆、金融服务网点、宾馆酒店等经营场所，由经营者、管理者负责", "建设项目施工现场由施工单位负责，尚未开工的建设项目用地由建设单位负责", "机关、团体、企业事业单位的办公、生产经营场所由本单位负责"]⟩
theorem rule_de15729894bf_13 (i : Nat) (e : Evidence) :
    review check_de15729894bf_13 i e = positive check_de15729894bf_13.mode ↔
    e.scope check_de15729894bf_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de15729894bf_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_de15729894bf_13 i e
example : tests check_de15729894bf_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第十四条（节选）　在一定期限内，有下列情形之一的，行政检查可以合并进行：（一）同一行政执法系统对同一检查对象实施多层级检查的；（二）不同行政执法机关对同一检查对象实施多项检查，并且检查内容可以合并完成的；（三）可以合并进行的其他情形。
按项核对择一事由
-/
def check_e1b40d7d1d8a_14 : Rule :=
  ⟨"在一定期限内，有下列情形之一的，行政检查可以合并进行：", .trigger, ["同一行政执法系统对同一检查对象实施多层级检查的", "不同行政执法机关对同一检查对象实施多项检查，并且检查内容可以合并完成的", "可以合并进行的其他情形"]⟩
theorem rule_e1b40d7d1d8a_14 (i : Nat) (e : Evidence) :
    review check_e1b40d7d1d8a_14 i e = positive check_e1b40d7d1d8a_14.mode ↔
    e.scope check_e1b40d7d1d8a_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e1b40d7d1d8a_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e1b40d7d1d8a_14 i e
example : tests check_e1b40d7d1d8a_14 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第四十七条（节选）　各类地下管线的走向、位置、埋深应当综合规划，符合相关技术规范，并按照下列规定实施：（一）沿道路建设管线，走向应当平行于规划道路中心线，避免干扰交叉；（二）在已建城市主干道路或者广场、步行街下埋设地下管线的，优先采用非开放式挖掘技术；（三）具备条件的，同类管线应当合并建设，架空线路应当埋入地下；（四）新建管线让已建管线，临时管线让永久管线，小管道让大管道，压力管道让重力管道，可弯曲的管道让不宜弯曲的管道；（五）建设非金属管线应当同步敷设金属带标识。
按项核对办理要求
-/
def check_8cac99031325_47 : Rule :=
  ⟨"各类地下管线的走向、位置、埋深应当综合规划，符合相关技术规范，并按照下列规定实施：", .duty, ["沿道路建设管线，走向应当平行于规划道路中心线，避免干扰交叉", "在已建城市主干道路或者广场、步行街下埋设地下管线的，优先采用非开放式挖掘技术", "具备条件的，同类管线应当合并建设，架空线路应当埋入地下", "新建管线让已建管线，临时管线让永久管线，小管道让大管道，压力管道让重力管道，可弯曲的管道让不宜弯曲的管道", "建设非金属管线应当同步敷设金属带标识"]⟩
theorem rule_8cac99031325_47 (i : Nat) (e : Evidence) :
    review check_8cac99031325_47 i e = positive check_8cac99031325_47.mode ↔
    e.scope check_8cac99031325_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cac99031325_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8cac99031325_47 i e
example : tests check_8cac99031325_47 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第三十条（节选）　自然资源和规划、住房和城乡建设、城市管理等部门和公共场所管理单位应当按照各自职责，规划、建设、配备下列设施设备并加强维护更新：（一）社会主义核心价值观主题景观、文明行为引导标识和公益广告宣传设施；（二）盲道、坡道、残疾人停车位、盲人过街声响提示装置等无障碍设施；（三）公共厕所、垃圾分类设施及规范标识；（四）爱心座椅、轮椅、母婴室、自动体外除颤仪等便民设施设备；（五）其他与文明行为促进工作相关的设施设备。
按项核对办理要求
-/
def check_92cac1c3cecb_30 : Rule :=
  ⟨"自然资源和规划、住房和城乡建设、城市管理等部门和公共场所管理单位应当按照各自职责，规划、建设、配备下列设施设备并加强维护更新：", .duty, ["社会主义核心价值观主题景观、文明行为引导标识和公益广告宣传设施", "盲道、坡道、残疾人停车位、盲人过街声响提示装置等无障碍设施", "公共厕所、垃圾分类设施及规范标识", "爱心座椅、轮椅、母婴室、自动体外除颤仪等便民设施设备", "其他与文明行为促进工作相关的设施设备"]⟩
theorem rule_92cac1c3cecb_30 (i : Nat) (e : Evidence) :
    review check_92cac1c3cecb_30 i e = positive check_92cac1c3cecb_30.mode ↔
    e.scope check_92cac1c3cecb_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92cac1c3cecb_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_92cac1c3cecb_30 i e
example : tests check_92cac1c3cecb_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第十七条（节选）　单位撤销、终止、合并、分立的，其档案应当按照下列规定移交：（一）机关事业单位向综合档案馆移交；（二）市直属国有企业向市工商业档案管理机构移交；（三）县级市（区）直属国有（集体）企业向企业主管单位或者档案行政管理部门指定的档案机构移交；（四）中外合资、中外合作经营企业由原中方合资、合作者保存，或者向档案行政管理部门指定的档案机构移交;（五）其他单位向档案行政管理部门指定的档案机构移交。
按项核对办理要求
-/
def check_3bcc3d766935_17 : Rule :=
  ⟨"单位撤销、终止、合并、分立的，其档案应当按照下列规定移交：", .duty, ["机关事业单位向综合档案馆移交", "市直属国有企业向市工商业档案管理机构移交", "县级市（区）直属国有（集体）企业向企业主管单位或者档案行政管理部门指定的档案机构移交", "中外合资、中外合作经营企业由原中方合资、合作者保存，或者向档案行政管理部门指定的档案机构移交", "其他单位向档案行政管理部门指定的档案机构移交"]⟩
theorem rule_3bcc3d766935_17 (i : Nat) (e : Evidence) :
    review check_3bcc3d766935_17 i e = positive check_3bcc3d766935_17.mode ↔
    e.scope check_3bcc3d766935_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bcc3d766935_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bcc3d766935_17 i e
example : tests check_3bcc3d766935_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
