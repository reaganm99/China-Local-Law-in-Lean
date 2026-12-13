import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第三十四条（节选）　发生下列紧急情形之一，需要立即对住宅物业共用部分、共用设施设备进行应急维修、更新和改造，业主大会或者业主委员会可以依法申请使用建筑物及其附属设施的维修资金：（一）屋面、外墙防水损坏造成渗漏的；（二）电梯故障危及人身安全的；
按引导语核对前两项的归属
-/
def check_2af68e9d832a_34 : Rule :=
  ⟨"发生下列紧急情形之一，需要立即对住宅物业共用部分、共用设施设备进行应急维修、更新和改造，业主大会或者业主委员会可以依法申请使用建筑物及其附属设施的维修资金", .member, "屋面、外墙防水损坏造成渗漏的", "电梯故障危及人身安全的"⟩
theorem rule_2af68e9d832a_34 (e : Evidence) (i : Position) :
    review check_2af68e9d832a_34 e i = .listed ↔
    e.applies check_2af68e9d832a_34 i (words check_2af68e9d832a_34 i) = .yes ∧
    e.fact check_2af68e9d832a_34 i (words check_2af68e9d832a_34 i) = .yes :=
  positive_iff check_2af68e9d832a_34 e i
example : tests check_2af68e9d832a_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第四十七条（节选）　物业管理区域内禁止下列行为：（一）违法搭建建筑物、构筑物，擅自改变房屋外观；（二）损坏或者擅自改变房屋承重结构、主体结构，擅自改变门窗位置，超荷载存放物品；
按引导语核对前两项禁止事项
-/
def check_2af68e9d832a_47 : Rule :=
  ⟨"物业管理区域内禁止下列行为", .ban, "违法搭建建筑物、构筑物，擅自改变房屋外观", "损坏或者擅自改变房屋承重结构、主体结构，擅自改变门窗位置，超荷载存放物品"⟩
theorem rule_2af68e9d832a_47 (e : Evidence) (i : Position) :
    review check_2af68e9d832a_47 e i = .prohibited ↔
    e.applies check_2af68e9d832a_47 i (words check_2af68e9d832a_47 i) = .yes ∧
    e.fact check_2af68e9d832a_47 i (words check_2af68e9d832a_47 i) = .yes :=
  positive_iff check_2af68e9d832a_47 e i
example : tests check_2af68e9d832a_47 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第十三条（节选）　建设工程的施工单位应当配备施工现场建筑垃圾管理人员，采取污染防治措施，按照下列规定加强施工现场管理：（一）按照分类方案分类收集、堆放建筑垃圾。（二）工程渣土等建筑垃圾、建筑土方应当及时清运；在场内堆存的，应当采用密闭式防尘网遮盖，落实防尘、防渗、防滑坡等措施；工程渣土等建筑垃圾应当进行资源化处理。
按引导语核对前两项的归属
-/
def check_3024b1473153_13 : Rule :=
  ⟨"建设工程的施工单位应当配备施工现场建筑垃圾管理人员，采取污染防治措施，按照下列规定加强施工现场管理", .member, "按照分类方案分类收集、堆放建筑垃圾", "工程渣土等建筑垃圾、建筑土方应当及时清运；在场内堆存的，应当采用密闭式防尘网遮盖，落实防尘、防渗、防滑坡等措施；工程渣土等建筑垃圾应当进行资源化处理"⟩
theorem rule_3024b1473153_13 (e : Evidence) (i : Position) :
    review check_3024b1473153_13 e i = .listed ↔
    e.applies check_3024b1473153_13 i (words check_3024b1473153_13 i) = .yes ∧
    e.fact check_3024b1473153_13 i (words check_3024b1473153_13 i) = .yes :=
  positive_iff check_3024b1473153_13 e i
example : tests check_3024b1473153_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第三十六条（节选）　公共停车场、经营性专用停车场的经营管理者应当遵守下列服务规定：（一）在停车场出入口显著位置设置公示牌，公示停车场名称、车位数量、开放时间、责任人和联系电话以及监督电话等信息，免费公共停车场设置免费停放标志；（二）制定经营服务、车辆停放、设施设备维护、环境卫生等管理制度；
按引导语核对前两项义务
-/
def check_ce0b4a0c23b1_36 : Rule :=
  ⟨"公共停车场、经营性专用停车场的经营管理者应当遵守下列服务规定", .must, "在停车场出入口显著位置设置公示牌，公示停车场名称、车位数量、开放时间、责任人和联系电话以及监督电话等信息，免费公共停车场设置免费停放标志", "制定经营服务、车辆停放、设施设备维护、环境卫生等管理制度"⟩
theorem rule_ce0b4a0c23b1_36 (e : Evidence) (i : Position) :
    review check_ce0b4a0c23b1_36 e i = .fulfilled ↔
    e.applies check_ce0b4a0c23b1_36 i (words check_ce0b4a0c23b1_36 i) = .yes ∧
    e.fact check_ce0b4a0c23b1_36 i (words check_ce0b4a0c23b1_36 i) = .yes :=
  positive_iff check_ce0b4a0c23b1_36 e i
example : tests check_ce0b4a0c23b1_36 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第八条（节选）　村民委员会、居民委员会应当履行下列消防工作职责：（一）建立健全消防安全制度，确定消防安全管理人；（二）协助镇人民政府、街道办事处或者有关部门开展相关消防工作；
按引导语核对前两项义务
-/
def check_499aab650e6e_8 : Rule :=
  ⟨"村民委员会、居民委员会应当履行下列消防工作职责", .must, "建立健全消防安全制度，确定消防安全管理人", "协助镇人民政府、街道办事处或者有关部门开展相关消防工作"⟩
theorem rule_499aab650e6e_8 (e : Evidence) (i : Position) :
    review check_499aab650e6e_8 e i = .fulfilled ↔
    e.applies check_499aab650e6e_8 i (words check_499aab650e6e_8 i) = .yes ∧
    e.fact check_499aab650e6e_8 i (words check_499aab650e6e_8 i) = .yes :=
  positive_iff check_499aab650e6e_8 e i
example : tests check_499aab650e6e_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二十一条（节选）　人员密集场所在施工、维修期间动火作业的，应当遵守下列消防安全规定：（一）按照单位动火作业管理制度，严格履行动火审批手续，并经单位消防安全责任人或者消防安全管理人批准；（二）明确动火作业区域，并与其他区域进行有效的防火分隔；
按引导语核对前两项义务
-/
def check_499aab650e6e_21 : Rule :=
  ⟨"人员密集场所在施工、维修期间动火作业的，应当遵守下列消防安全规定", .must, "按照单位动火作业管理制度，严格履行动火审批手续，并经单位消防安全责任人或者消防安全管理人批准", "明确动火作业区域，并与其他区域进行有效的防火分隔"⟩
theorem rule_499aab650e6e_21 (e : Evidence) (i : Position) :
    review check_499aab650e6e_21 e i = .fulfilled ↔
    e.applies check_499aab650e6e_21 i (words check_499aab650e6e_21 i) = .yes ∧
    e.fact check_499aab650e6e_21 i (words check_499aab650e6e_21 i) = .yes :=
  positive_iff check_499aab650e6e_21 e i
example : tests check_499aab650e6e_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第二十八条（节选）　市场监督管理（知识产权）部门应当会同司法行政、商务、外事、侨务、金融监督管理等部门以及归国华侨联合会等单位，采取下列措施推进海外知识产权保护：（一）及时发布动态信息、风险预警和典型案例；（二）为全市外向型企业提供风险防控、纠纷应对等培训服务；
按引导语核对前两项义务
-/
def check_6d630212b1b1_28 : Rule :=
  ⟨"市场监督管理（知识产权）部门应当会同司法行政、商务、外事、侨务、金融监督管理等部门以及归国华侨联合会等单位，采取下列措施推进海外知识产权保护", .must, "及时发布动态信息、风险预警和典型案例", "为全市外向型企业提供风险防控、纠纷应对等培训服务"⟩
theorem rule_6d630212b1b1_28 (e : Evidence) (i : Position) :
    review check_6d630212b1b1_28 e i = .fulfilled ↔
    e.applies check_6d630212b1b1_28 i (words check_6d630212b1b1_28 i) = .yes ∧
    e.fact check_6d630212b1b1_28 i (words check_6d630212b1b1_28 i) = .yes :=
  positive_iff check_6d630212b1b1_28 e i
example : tests check_6d630212b1b1_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第三十四条（节选）　轨道交通经营单位应当提供下列服务，保障乘客权利：（一）车站和列车内的无障碍设施保持功能完好，工作人员为需要的乘客提供无障碍乘车服务；（二）车厢内为老、弱、病、残、孕和携带婴幼儿的乘客设置爱心专座；
按引导语核对前两项义务
-/
def check_512384e65fdf_34 : Rule :=
  ⟨"轨道交通经营单位应当提供下列服务，保障乘客权利", .must, "车站和列车内的无障碍设施保持功能完好，工作人员为需要的乘客提供无障碍乘车服务", "车厢内为老、弱、病、残、孕和携带婴幼儿的乘客设置爱心专座"⟩
theorem rule_512384e65fdf_34 (e : Evidence) (i : Position) :
    review check_512384e65fdf_34 e i = .fulfilled ↔
    e.applies check_512384e65fdf_34 i (words check_512384e65fdf_34 i) = .yes ∧
    e.fact check_512384e65fdf_34 i (words check_512384e65fdf_34 i) = .yes :=
  positive_iff check_512384e65fdf_34 e i
example : tests check_512384e65fdf_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
