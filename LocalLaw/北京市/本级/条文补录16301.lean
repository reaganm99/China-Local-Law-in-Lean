import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十九条（节选）　在历史文化街区、名镇、名村和传统村落的保护范围内，禁止从事下列对保护对象可能造成破坏性影响的活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_dfbd274d6aa0_39 : Rule :=
  ⟨"在历史文化街区、名镇、名村和传统村落的保护范围内，禁止从事下列对保护对象可能造成破坏性影响的活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_dfbd274d6aa0_39 (e : Evidence) (i : Position) :
    review check_dfbd274d6aa0_39 e i = .prohibited ↔
    e.applies check_dfbd274d6aa0_39 i (words check_dfbd274d6aa0_39 i) = .yes ∧
    e.fact check_dfbd274d6aa0_39 i (words check_dfbd274d6aa0_39 i) = .yes :=
  positive_iff check_dfbd274d6aa0_39 e i
example : tests check_dfbd274d6aa0_39 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第七十六条（节选）　本条例中下列用语的含义是：（一）三山五园是对北京西北郊以清代皇家园林为代表的各历史时期文化遗产的统称。三山指香山、玉泉山、万寿山，五园指静宜园、静明园、颐和园、圆明园、畅春园。（二）历史建筑，是指具有一定保护价值，能够反映历史风貌和地方特色，尚未公布为文物保护单位且尚未登记为不可移动文物的建筑物、构筑物。
按引导语核对前两项的归属
-/
def check_dfbd274d6aa0_76 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "三山五园是对北京西北郊以清代皇家园林为代表的各历史时期文化遗产的统称。三山指香山、玉泉山、万寿山，五园指静宜园、静明园、颐和园、圆明园、畅春园", "历史建筑，是指具有一定保护价值，能够反映历史风貌和地方特色，尚未公布为文物保护单位且尚未登记为不可移动文物的建筑物、构筑物"⟩
theorem rule_dfbd274d6aa0_76 (e : Evidence) (i : Position) :
    review check_dfbd274d6aa0_76 e i = .listed ↔
    e.applies check_dfbd274d6aa0_76 i (words check_dfbd274d6aa0_76 i) = .yes ∧
    e.fact check_dfbd274d6aa0_76 i (words check_dfbd274d6aa0_76 i) = .yes :=
  positive_iff check_dfbd274d6aa0_76 e i
example : tests check_dfbd274d6aa0_76 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第六十一条（节选）　城市副中心应当按照统一规划、统一政策、统一标准、统一管控的要求，健全协同机制，完善政策措施，与北三县共同建设京津冀区域协同发展示范区：（一）推进基础设施互联互通，创新交通运营管理方式，加强轨道交通连接，提高通勤效率，完善一体化道路系统；（二）共同构建新型城乡格局，完善发展组团功能，培育特色小城镇，推进美丽乡村建设；
按引导语核对前两项的归属
-/
def check_a6bfe7439702_61 : Rule :=
  ⟨"城市副中心应当按照统一规划、统一政策、统一标准、统一管控的要求，健全协同机制，完善政策措施，与北三县共同建设京津冀区域协同发展示范区", .member, "推进基础设施互联互通，创新交通运营管理方式，加强轨道交通连接，提高通勤效率，完善一体化道路系统", "共同构建新型城乡格局，完善发展组团功能，培育特色小城镇，推进美丽乡村建设"⟩
theorem rule_a6bfe7439702_61 (e : Evidence) (i : Position) :
    review check_a6bfe7439702_61 e i = .listed ↔
    e.applies check_a6bfe7439702_61 i (words check_a6bfe7439702_61 i) = .yes ∧
    e.fact check_a6bfe7439702_61 i (words check_a6bfe7439702_61 i) = .yes :=
  positive_iff check_a6bfe7439702_61 e i
example : tests check_a6bfe7439702_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第六十四条（节选）　本条例中下列用语的含义是：（一）“一带、一轴、多组团”，是《北京城市总体规划（2016年－2035年）》、《北京城市副中心控制性详细规划（街区层面）（2016年－2035年）》提出的城市空间结构目标要求。“一带”是以大运河为骨架，构建城市水绿空间格局，形成一条蓝绿交织的生态文明带；“一轴”是沿六环路形成的创新发展轴；“多组团”是指依托水网、绿网、路网，形成的12个民生共享组团和36个美丽家园（街区）。（二）“一带、一轴、两环、一心”，是《北京城市副中心控制性详细规划（街区层面）（2016年－2035年）》提出的绿色空间格局目标要求。
按引导语核对前两项的归属
-/
def check_a6bfe7439702_64 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "“一带、一轴、多组团”，是《北京城市总体规划（2016年－2035年）》、《北京城市副中心控制性详细规划（街区层面）（2016年－2035年）》提出的城市空间结构目标要求。“一带”是以大运河为骨架，构建城市水绿空间格局，形成一条蓝绿交织的生态文明带；“一轴”是沿六环路形成的创新发展轴；“多组团”是指依托水网、绿网、路网，形成的12个民生共享组团和36个美丽家园（街区）", "“一带、一轴、两环、一心”，是《北京城市副中心控制性详细规划（街区层面）（2016年－2035年）》提出的绿色空间格局目标要求"⟩
theorem rule_a6bfe7439702_64 (e : Evidence) (i : Position) :
    review check_a6bfe7439702_64 e i = .listed ↔
    e.applies check_a6bfe7439702_64 i (words check_a6bfe7439702_64 i) = .yes ∧
    e.fact check_a6bfe7439702_64 i (words check_a6bfe7439702_64 i) = .yes :=
  positive_iff check_a6bfe7439702_64 e i
example : tests check_a6bfe7439702_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第六条（节选）　市人大常委会任免本市国家行政机关下列人员：（一）在市人民代表大会闭会期间，根据市长的提请，在市长缺位时根据市人大常委会主任会议的提请，决定个别副市长的任免。（二）根据市长的提请，决定市人民政府秘书长和市人民政府组成部门的局长、主任的任免，报国务院备案。
按引导语核对前两项的归属
-/
def check_95b0e28bf0f0_6 : Rule :=
  ⟨"市人大常委会任免本市国家行政机关下列人员", .member, "在市人民代表大会闭会期间，根据市长的提请，在市长缺位时根据市人大常委会主任会议的提请，决定个别副市长的任免", "根据市长的提请，决定市人民政府秘书长和市人民政府组成部门的局长、主任的任免，报国务院备案"⟩
theorem rule_95b0e28bf0f0_6 (e : Evidence) (i : Position) :
    review check_95b0e28bf0f0_6 e i = .listed ↔
    e.applies check_95b0e28bf0f0_6 i (words check_95b0e28bf0f0_6 i) = .yes ∧
    e.fact check_95b0e28bf0f0_6 i (words check_95b0e28bf0f0_6 i) = .yes :=
  positive_iff check_95b0e28bf0f0_6 e i
example : tests check_95b0e28bf0f0_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十条（节选）　在市人民代表大会闭会期间，市人大常委会推选和决定下列代理人选：（一）市人大常委会主任因为健康情况不能工作或者缺位的时候，根据市人大常委会主任会议的提请，在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止。（二）市长因故不能担任职务的时候，根据市人大常委会主任会议的提请，从副市长中决定代理的人选。
按引导语核对前两项的归属
-/
def check_95b0e28bf0f0_10 : Rule :=
  ⟨"在市人民代表大会闭会期间，市人大常委会推选和决定下列代理人选", .member, "市人大常委会主任因为健康情况不能工作或者缺位的时候，根据市人大常委会主任会议的提请，在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止", "市长因故不能担任职务的时候，根据市人大常委会主任会议的提请，从副市长中决定代理的人选"⟩
theorem rule_95b0e28bf0f0_10 (e : Evidence) (i : Position) :
    review check_95b0e28bf0f0_10 e i = .listed ↔
    e.applies check_95b0e28bf0f0_10 i (words check_95b0e28bf0f0_10 i) = .yes ∧
    e.fact check_95b0e28bf0f0_10 i (words check_95b0e28bf0f0_10 i) = .yes :=
  positive_iff check_95b0e28bf0f0_10 e i
example : tests check_95b0e28bf0f0_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第十六条（节选）　信访人在信访活动中依法享有下列权利：（一）了解信访工作制度和信访事项的处理程序；（二）要求信访工作人员提供与其信访请求有关的咨询服务；
按引导语核对前两项的归属
-/
def check_dc11849470fc_16 : Rule :=
  ⟨"信访人在信访活动中依法享有下列权利", .member, "了解信访工作制度和信访事项的处理程序", "要求信访工作人员提供与其信访请求有关的咨询服务"⟩
theorem rule_dc11849470fc_16 (e : Evidence) (i : Position) :
    review check_dc11849470fc_16 e i = .listed ↔
    e.applies check_dc11849470fc_16 i (words check_dc11849470fc_16 i) = .yes ∧
    e.fact check_dc11849470fc_16 i (words check_dc11849470fc_16 i) = .yes :=
  positive_iff check_dc11849470fc_16 e i
example : tests check_dc11849470fc_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二十二条（节选）　信访工作人员在信访工作中，应当遵守下列规定：（一）文明接待，尊重信访人，不得刁难和歧视信访人。对依法不予受理的信访请求，应当告知信访人并做好解释、疏导工作；（二）按照信访工作的处理程序，依法及时处理信访事项，不得置之不理、敷衍塞责、推诿拖延。对不属于本机关受理的信访请求，应当告知信访人向有权处理的国家机关提出；
按引导语核对前两项的归属
-/
def check_dc11849470fc_22 : Rule :=
  ⟨"信访工作人员在信访工作中，应当遵守下列规定", .member, "文明接待，尊重信访人，不得刁难和歧视信访人。对依法不予受理的信访请求，应当告知信访人并做好解释、疏导工作", "按照信访工作的处理程序，依法及时处理信访事项，不得置之不理、敷衍塞责、推诿拖延。对不属于本机关受理的信访请求，应当告知信访人向有权处理的国家机关提出"⟩
theorem rule_dc11849470fc_22 (e : Evidence) (i : Position) :
    review check_dc11849470fc_22 e i = .listed ↔
    e.applies check_dc11849470fc_22 i (words check_dc11849470fc_22 i) = .yes ∧
    e.fact check_dc11849470fc_22 i (words check_dc11849470fc_22 i) = .yes :=
  positive_iff check_dc11849470fc_22 e i
example : tests check_dc11849470fc_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三十二条（节选）　下列信访请求不予受理：（一）对依照法律程序正在审理之中的案件提出的信访请求；（二）经过行政机关复核，信访人仍然以同一事实和理由提出的信访请求；
按引导语核对前两项的归属
-/
def check_dc11849470fc_32 : Rule :=
  ⟨"下列信访请求不予受理", .member, "对依照法律程序正在审理之中的案件提出的信访请求", "经过行政机关复核，信访人仍然以同一事实和理由提出的信访请求"⟩
theorem rule_dc11849470fc_32 (e : Evidence) (i : Position) :
    review check_dc11849470fc_32 e i = .listed ↔
    e.applies check_dc11849470fc_32 i (words check_dc11849470fc_32 i) = .yes ∧
    e.fact check_dc11849470fc_32 i (words check_dc11849470fc_32 i) = .yes :=
  positive_iff check_dc11849470fc_32 e i
example : tests check_dc11849470fc_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第七十六条（节选）　本条例下列用语的含义：（一）失能老年人，是指因年老、疾病、伤残等原因，导致人体的某些功能部分或者全部丧失，从而正常的活动能力受到限制或者缺失的老年人，包括失智老年人。（二）农村五保对象中的老年人，是指村民中无劳动能力、无生活来源且无法定赡养、扶养义务人，或者其法定赡养、扶养义务人无赡养、扶养能力的老年人。
按引导语核对前两项的归属
-/
def check_a5d1e412c3da_76 : Rule :=
  ⟨"本条例下列用语的含义", .member, "失能老年人，是指因年老、疾病、伤残等原因，导致人体的某些功能部分或者全部丧失，从而正常的活动能力受到限制或者缺失的老年人，包括失智老年人", "农村五保对象中的老年人，是指村民中无劳动能力、无生活来源且无法定赡养、扶养义务人，或者其法定赡养、扶养义务人无赡养、扶养能力的老年人"⟩
theorem rule_a5d1e412c3da_76 (e : Evidence) (i : Position) :
    review check_a5d1e412c3da_76 e i = .listed ↔
    e.applies check_a5d1e412c3da_76 i (words check_a5d1e412c3da_76 i) = .yes ∧
    e.fact check_a5d1e412c3da_76 i (words check_a5d1e412c3da_76 i) = .yes :=
  positive_iff check_a5d1e412c3da_76 e i
example : tests check_a5d1e412c3da_76 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第十条（节选）　申请经营出租汽车的单位和个人应当按照下列规定办理申报审批手续：（一）到工商行政管理机关办理名称预先核准登记。（二）持有关证明向市交通行政主管部门提出书面申请，市交通行政主管部门自接到申请书之日起30天内作出审批决定。合格的，发给经营许可证件。
按引导语核对前两项的归属
-/
def check_c78ade3f8e20_10 : Rule :=
  ⟨"申请经营出租汽车的单位和个人应当按照下列规定办理申报审批手续", .member, "到工商行政管理机关办理名称预先核准登记", "持有关证明向市交通行政主管部门提出书面申请，市交通行政主管部门自接到申请书之日起30天内作出审批决定。合格的，发给经营许可证件"⟩
theorem rule_c78ade3f8e20_10 (e : Evidence) (i : Position) :
    review check_c78ade3f8e20_10 e i = .listed ↔
    e.applies check_c78ade3f8e20_10 i (words check_c78ade3f8e20_10 i) = .yes ∧
    e.fact check_c78ade3f8e20_10 i (words check_c78ade3f8e20_10 i) = .yes :=
  positive_iff check_c78ade3f8e20_10 e i
example : tests check_c78ade3f8e20_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第三十七条（节选）　司法鉴定人或者司法鉴定机构有下列情形之一的，由市司法行政部门给予停止从事司法鉴定业务3个月以上1年以下的处罚；情节严重的，撤销登记：（一）因严重不负责任给当事人合法权益造成重大损失的；（二）提供虚假证明文件或者采取其他欺诈手段，骗取登记的；
按引导语核对前两项的归属
-/
def check_366595abd7c7_37 : Rule :=
  ⟨"司法鉴定人或者司法鉴定机构有下列情形之一的，由市司法行政部门给予停止从事司法鉴定业务3个月以上1年以下的处罚；情节严重的，撤销登记", .member, "因严重不负责任给当事人合法权益造成重大损失的", "提供虚假证明文件或者采取其他欺诈手段，骗取登记的"⟩
theorem rule_366595abd7c7_37 (e : Evidence) (i : Position) :
    review check_366595abd7c7_37 e i = .listed ↔
    e.applies check_366595abd7c7_37 i (words check_366595abd7c7_37 i) = .yes ∧
    e.fact check_366595abd7c7_37 i (words check_366595abd7c7_37 i) = .yes :=
  positive_iff check_366595abd7c7_37 e i
example : tests check_366595abd7c7_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十八条（节选）　公共场所外语标识不得含有下列内容：（一）危害国家安全、尊严、荣誉或者利益的；（二）破坏民族团结或者侵犯民族风俗习惯的；
按引导语核对前两项禁止事项
-/
def check_e7e0c051a5c6_18 : Rule :=
  ⟨"公共场所外语标识不得含有下列内容", .ban, "危害国家安全、尊严、荣誉或者利益的", "破坏民族团结或者侵犯民族风俗习惯的"⟩
theorem rule_e7e0c051a5c6_18 (e : Evidence) (i : Position) :
    review check_e7e0c051a5c6_18 e i = .prohibited ↔
    e.applies check_e7e0c051a5c6_18 i (words check_e7e0c051a5c6_18 i) = .yes ∧
    e.fact check_e7e0c051a5c6_18 i (words check_e7e0c051a5c6_18 i) = .yes :=
  positive_iff check_e7e0c051a5c6_18 e i
example : tests check_e7e0c051a5c6_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第三十六条（节选）　有下列情形之一，按照国家和本市规定需要进行土壤污染状况调查的，土地使用权人应当在土地使用权收回、转让前完成；不涉及土地使用权收回、转让的，土地使用权人应当在规划指标确定前完成：（一）用途变更为住宅、公共管理与公共服务用地的；（二）本条例第二十三条、第二十四条第二款、第二十六条规定的行业企业生产经营用地，用途变更或者土地使用权收回、转让的；
按引导语核对前两项的归属
-/
def check_d51425112e1d_36 : Rule :=
  ⟨"有下列情形之一，按照国家和本市规定需要进行土壤污染状况调查的，土地使用权人应当在土地使用权收回、转让前完成；不涉及土地使用权收回、转让的，土地使用权人应当在规划指标确定前完成", .member, "用途变更为住宅、公共管理与公共服务用地的", "本条例第二十三条、第二十四条第二款、第二十六条规定的行业企业生产经营用地，用途变更或者土地使用权收回、转让的"⟩
theorem rule_d51425112e1d_36 (e : Evidence) (i : Position) :
    review check_d51425112e1d_36 e i = .listed ↔
    e.applies check_d51425112e1d_36 i (words check_d51425112e1d_36 i) = .yes ∧
    e.fact check_d51425112e1d_36 i (words check_d51425112e1d_36 i) = .yes :=
  positive_iff check_d51425112e1d_36 e i
example : tests check_d51425112e1d_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第八条（节选）　大型活动承办者应当履行下列安全职责：（一）进行安全风险预测或者委托专业评估机构进行安全风险评估，制定安全工作方案和处置突发事件应急预案并组织训练；（二）建立并落实安全责任制度，明确安全措施、岗位安全职责；
按引导语核对前两项义务
-/
def check_6975d7e377d9_8 : Rule :=
  ⟨"大型活动承办者应当履行下列安全职责", .must, "进行安全风险预测或者委托专业评估机构进行安全风险评估，制定安全工作方案和处置突发事件应急预案并组织训练", "建立并落实安全责任制度，明确安全措施、岗位安全职责"⟩
theorem rule_6975d7e377d9_8 (e : Evidence) (i : Position) :
    review check_6975d7e377d9_8 e i = .fulfilled ↔
    e.applies check_6975d7e377d9_8 i (words check_6975d7e377d9_8 i) = .yes ∧
    e.fact check_6975d7e377d9_8 i (words check_6975d7e377d9_8 i) = .yes :=
  positive_iff check_6975d7e377d9_8 e i
example : tests check_6975d7e377d9_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第十条（节选）　大型活动场所管理者应当履行下列安全职责：（一）保证大型活动场所、设施符合国家和本市建筑、消防、卫生等安全标准，并向承办者提供场所人员核定容量、安全通道、出入口以及供电系统等涉及场所使用安全的资料、证明；（二）根据安全要求设立安全缓进通道、安全出入口和安全通道，设置明显的引导指示标志，并保证畅通；
按引导语核对前两项义务
-/
def check_6975d7e377d9_10 : Rule :=
  ⟨"大型活动场所管理者应当履行下列安全职责", .must, "保证大型活动场所、设施符合国家和本市建筑、消防、卫生等安全标准，并向承办者提供场所人员核定容量、安全通道、出入口以及供电系统等涉及场所使用安全的资料、证明", "根据安全要求设立安全缓进通道、安全出入口和安全通道，设置明显的引导指示标志，并保证畅通"⟩
theorem rule_6975d7e377d9_10 (e : Evidence) (i : Position) :
    review check_6975d7e377d9_10 e i = .fulfilled ↔
    e.applies check_6975d7e377d9_10 i (words check_6975d7e377d9_10 i) = .yes ∧
    e.fact check_6975d7e377d9_10 i (words check_6975d7e377d9_10 i) = .yes :=
  positive_iff check_6975d7e377d9_10 e i
example : tests check_6975d7e377d9_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第三十四条（节选）　有下列行为之一的，由市或者区档案行政管理部门、有关主管部门对直接负责的主管人员或者其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）损毁、丢失属于国家所有的档案的；（二）擅自提供、抄录、公布、销毁属于国家所有的档案的；
按引导语核对前两项的归属
-/
def check_0a6927abf77a_34 : Rule :=
  ⟨"有下列行为之一的，由市或者区档案行政管理部门、有关主管部门对直接负责的主管人员或者其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "损毁、丢失属于国家所有的档案的", "擅自提供、抄录、公布、销毁属于国家所有的档案的"⟩
theorem rule_0a6927abf77a_34 (e : Evidence) (i : Position) :
    review check_0a6927abf77a_34 e i = .listed ↔
    e.applies check_0a6927abf77a_34 i (words check_0a6927abf77a_34 i) = .yes ∧
    e.fact check_0a6927abf77a_34 i (words check_0a6927abf77a_34 i) = .yes :=
  positive_iff check_0a6927abf77a_34 e i
example : tests check_0a6927abf77a_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第十三条（节选）　设立民办学校按照以下权限审批：（一）设立实施本科以上高等学历教育的民办学校，按照有关规定报国务院教育行政部门审批；（二）设立实施专科教育的民办高等职业学校，由市人民政府审批，报国务院教育行政部门备案；
按引导语核对前两项的归属
-/
def check_637859406bb9_13 : Rule :=
  ⟨"设立民办学校按照以下权限审批", .member, "设立实施本科以上高等学历教育的民办学校，按照有关规定报国务院教育行政部门审批", "设立实施专科教育的民办高等职业学校，由市人民政府审批，报国务院教育行政部门备案"⟩
theorem rule_637859406bb9_13 (e : Evidence) (i : Position) :
    review check_637859406bb9_13 e i = .listed ↔
    e.applies check_637859406bb9_13 i (words check_637859406bb9_13 i) = .yes ∧
    e.fact check_637859406bb9_13 i (words check_637859406bb9_13 i) = .yes :=
  positive_iff check_637859406bb9_13 e i
example : tests check_637859406bb9_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第十四条（节选）　经营者提供商品或者服务有下列欺诈行为之一的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的一倍：（一）雇佣他人进行欺骗性的销售诱导的；（二）作虚假的现场演示和说明的；
按引导语核对前两项的归属
-/
def check_6a7f1ac0321c_14 : Rule :=
  ⟨"经营者提供商品或者服务有下列欺诈行为之一的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的一倍", .member, "雇佣他人进行欺骗性的销售诱导的", "作虚假的现场演示和说明的"⟩
theorem rule_6a7f1ac0321c_14 (e : Evidence) (i : Position) :
    review check_6a7f1ac0321c_14 e i = .listed ↔
    e.applies check_6a7f1ac0321c_14 i (words check_6a7f1ac0321c_14 i) = .yes ∧
    e.fact check_6a7f1ac0321c_14 i (words check_6a7f1ac0321c_14 i) = .yes :=
  positive_iff check_6a7f1ac0321c_14 e i
example : tests check_6a7f1ac0321c_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十八条（节选）　获悉发生或者可能发生突发事件信息的行政机关，按照本办法第三十七条规定报送信息，并遵守下列规定：（一）突发事件信息的报送，应当做到及时、客观、真实和准确，不得迟报、谎报、瞒报、漏报，涉及国家秘密的，应当遵守国家有关保密规定；（二）对较大、重大和特别重大突发事件信息，应当立即报告；
按引导语核对前两项的归属
-/
def check_c747a087ce4a_38 : Rule :=
  ⟨"获悉发生或者可能发生突发事件信息的行政机关，按照本办法第三十七条规定报送信息，并遵守下列规定", .member, "突发事件信息的报送，应当做到及时、客观、真实和准确，不得迟报、谎报、瞒报、漏报，涉及国家秘密的，应当遵守国家有关保密规定", "对较大、重大和特别重大突发事件信息，应当立即报告"⟩
theorem rule_c747a087ce4a_38 (e : Evidence) (i : Position) :
    review check_c747a087ce4a_38 e i = .listed ↔
    e.applies check_c747a087ce4a_38 i (words check_c747a087ce4a_38 i) = .yes ∧
    e.fact check_c747a087ce4a_38 i (words check_c747a087ce4a_38 i) = .yes :=
  positive_iff check_c747a087ce4a_38 e i
example : tests check_c747a087ce4a_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第七条（节选）　本市红十字会除履行《中华人民共和国红十字会法》规定的职责外，履行下列职责：（一）宣传、贯彻《中华人民共和国红十字会法》和本办法。（二）依据红十字会章程吸收会员，发展组织。
按引导语核对前两项义务
-/
def check_660db7bdec4b_7 : Rule :=
  ⟨"本市红十字会除履行《中华人民共和国红十字会法》规定的职责外，履行下列职责", .must, "宣传、贯彻《中华人民共和国红十字会法》和本办法", "依据红十字会章程吸收会员，发展组织"⟩
theorem rule_660db7bdec4b_7 (e : Evidence) (i : Position) :
    review check_660db7bdec4b_7 e i = .fulfilled ↔
    e.applies check_660db7bdec4b_7 i (words check_660db7bdec4b_7 i) = .yes ∧
    e.fact check_660db7bdec4b_7 i (words check_660db7bdec4b_7 i) = .yes :=
  positive_iff check_660db7bdec4b_7 e i
example : tests check_660db7bdec4b_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第十一条（节选）　红十字会经费的主要来源：（一）红十字会会员按照规定缴纳的会费；（二）接受国内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_660db7bdec4b_11 : Rule :=
  ⟨"红十字会经费的主要来源", .member, "红十字会会员按照规定缴纳的会费", "接受国内外组织和个人捐赠的款物"⟩
theorem rule_660db7bdec4b_11 (e : Evidence) (i : Position) :
    review check_660db7bdec4b_11 e i = .listed ↔
    e.applies check_660db7bdec4b_11 i (words check_660db7bdec4b_11 i) = .yes ∧
    e.fact check_660db7bdec4b_11 i (words check_660db7bdec4b_11 i) = .yes :=
  positive_iff check_660db7bdec4b_11 e i
example : tests check_660db7bdec4b_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第三十四条（节选）　车辆、行人应当各行其道，并遵守下列规定：（一）在同方向划有二条以上机动车道的道路上，货运汽车、摩托车、拖拉机、低速载货汽车、三轮汽车、轮式自行机械，在慢速车道行驶；大客车不得在快速车道行驶，但超越前方车辆时除外；（二）在设有主路、辅路的道路上，拖拉机、低速载货汽车、三轮汽车、轮式自行机械和摩托车，只准在辅路行驶；
按引导语核对前两项的归属
-/
def check_b63be49b9f98_34 : Rule :=
  ⟨"车辆、行人应当各行其道，并遵守下列规定", .member, "在同方向划有二条以上机动车道的道路上，货运汽车、摩托车、拖拉机、低速载货汽车、三轮汽车、轮式自行机械，在慢速车道行驶；大客车不得在快速车道行驶，但超越前方车辆时除外", "在设有主路、辅路的道路上，拖拉机、低速载货汽车、三轮汽车、轮式自行机械和摩托车，只准在辅路行驶"⟩
theorem rule_b63be49b9f98_34 (e : Evidence) (i : Position) :
    review check_b63be49b9f98_34 e i = .listed ↔
    e.applies check_b63be49b9f98_34 i (words check_b63be49b9f98_34 i) = .yes ∧
    e.fact check_b63be49b9f98_34 i (words check_b63be49b9f98_34 i) = .yes :=
  positive_iff check_b63be49b9f98_34 e i
example : tests check_b63be49b9f98_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第五十五条（节选）　驾驶非机动车应当遵守下列规定：（一）在非机动车道内顺向行驶。在没有划设非机动车道的道路上，自行车、电动自行车应当在距离道路右侧边缘线向左1.5米的范围内行驶，人力三轮车、残疾人机动轮椅车应当在距离道路右侧边缘线向左2.2米的范围内行驶，畜力车应当在距离道路右侧边缘线向左2.6米的范围内行驶；（二）不得进入高速公路、城市快速路或者其他封闭的机动车专用道；
按引导语核对前两项的归属
-/
def check_b63be49b9f98_55 : Rule :=
  ⟨"驾驶非机动车应当遵守下列规定", .member, "在非机动车道内顺向行驶。在没有划设非机动车道的道路上，自行车、电动自行车应当在距离道路右侧边缘线向左1.5米的范围内行驶，人力三轮车、残疾人机动轮椅车应当在距离道路右侧边缘线向左2.2米的范围内行驶，畜力车应当在距离道路右侧边缘线向左2.6米的范围内行驶", "不得进入高速公路、城市快速路或者其他封闭的机动车专用道"⟩
theorem rule_b63be49b9f98_55 (e : Evidence) (i : Position) :
    review check_b63be49b9f98_55 e i = .listed ↔
    e.applies check_b63be49b9f98_55 i (words check_b63be49b9f98_55 i) = .yes ∧
    e.fact check_b63be49b9f98_55 i (words check_b63be49b9f98_55 i) = .yes :=
  positive_iff check_b63be49b9f98_55 e i
example : tests check_b63be49b9f98_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第九十八条（节选）　驾驶机动车有下列情形之一的，处200元罚款：（一）逆向行驶的；（二）违反规定在专用车道内行驶的；
按引导语核对前两项的归属
-/
def check_b63be49b9f98_98 : Rule :=
  ⟨"驾驶机动车有下列情形之一的，处200元罚款", .member, "逆向行驶的", "违反规定在专用车道内行驶的"⟩
theorem rule_b63be49b9f98_98 (e : Evidence) (i : Position) :
    review check_b63be49b9f98_98 e i = .listed ↔
    e.applies check_b63be49b9f98_98 i (words check_b63be49b9f98_98 i) = .yes ∧
    e.fact check_b63be49b9f98_98 i (words check_b63be49b9f98_98 i) = .yes :=
  positive_iff check_b63be49b9f98_98 e i
example : tests check_b63be49b9f98_98 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十九条（节选）　有服兵役义务的公民违反本条例有下列行为之一的，由区、县人民政府责令限期改正；逾期不改的，由区、县人民政府强制其履行兵役义务，并可以处年优待金标准1至3倍罚款：（一）拒绝、逃避兵役登记和体格检查的；（二）应征公民拒绝、逃避征集的。
按引导语核对前两项的归属
-/
def check_c8e0383d6045_39 : Rule :=
  ⟨"有服兵役义务的公民违反本条例有下列行为之一的，由区、县人民政府责令限期改正；逾期不改的，由区、县人民政府强制其履行兵役义务，并可以处年优待金标准1至3倍罚款", .member, "拒绝、逃避兵役登记和体格检查的", "应征公民拒绝、逃避征集的"⟩
theorem rule_c8e0383d6045_39 (e : Evidence) (i : Position) :
    review check_c8e0383d6045_39 e i = .listed ↔
    e.applies check_c8e0383d6045_39 i (words check_c8e0383d6045_39 i) = .yes ∧
    e.fact check_c8e0383d6045_39 i (words check_c8e0383d6045_39 i) = .yes :=
  positive_iff check_c8e0383d6045_39 e i
example : tests check_c8e0383d6045_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第十六条（节选）　下列区域禁止设置商业户外广告设施：（一）天安门广场以及广场东、西两侧、中南海以及故宫周边；（二）长安街及其延长线东起国贸桥东端西至新兴桥西端道路两侧；
按引导语核对前两项禁止事项
-/
def check_a7be32fafc73_16 : Rule :=
  ⟨"下列区域禁止设置商业户外广告设施", .ban, "天安门广场以及广场东、西两侧、中南海以及故宫周边", "长安街及其延长线东起国贸桥东端西至新兴桥西端道路两侧"⟩
theorem rule_a7be32fafc73_16 (e : Evidence) (i : Position) :
    review check_a7be32fafc73_16 e i = .prohibited ↔
    e.applies check_a7be32fafc73_16 i (words check_a7be32fafc73_16 i) = .yes ∧
    e.fact check_a7be32fafc73_16 i (words check_a7be32fafc73_16 i) = .yes :=
  positive_iff check_a7be32fafc73_16 e i
example : tests check_a7be32fafc73_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第三十一条（节选）　中标人的投标应当符合下列条件之一：（一）能够最大限度地满足招标文件中规定的各项综合评价标准；（二）能够满足招标文件的实质性要求，并且经评审的投标价格最低；但是投标价格低于成本的除外。
按引导语核对前两项的归属
-/
def check_2acedd4bc502_31 : Rule :=
  ⟨"中标人的投标应当符合下列条件之一", .member, "能够最大限度地满足招标文件中规定的各项综合评价标准", "能够满足招标文件的实质性要求，并且经评审的投标价格最低；但是投标价格低于成本的除外"⟩
theorem rule_2acedd4bc502_31 (e : Evidence) (i : Position) :
    review check_2acedd4bc502_31 e i = .listed ↔
    e.applies check_2acedd4bc502_31 i (words check_2acedd4bc502_31 i) = .yes ∧
    e.fact check_2acedd4bc502_31 i (words check_2acedd4bc502_31 i) = .yes :=
  positive_iff check_2acedd4bc502_31 e i
example : tests check_2acedd4bc502_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第二十八条（节选）　在公共场所秩序方面，重点治理下列不文明行为：（一）从建筑物中抛掷物品；（二）在街道、广场、公园等公共场所娱乐、健身时使用音响设备产生噪声，干扰周围生活环境；
按引导语核对前两项的归属
-/
def check_f169fc7964b5_28 : Rule :=
  ⟨"在公共场所秩序方面，重点治理下列不文明行为", .member, "从建筑物中抛掷物品", "在街道、广场、公园等公共场所娱乐、健身时使用音响设备产生噪声，干扰周围生活环境"⟩
theorem rule_f169fc7964b5_28 (e : Evidence) (i : Position) :
    review check_f169fc7964b5_28 e i = .listed ↔
    e.applies check_f169fc7964b5_28 i (words check_f169fc7964b5_28 i) = .yes ∧
    e.fact check_f169fc7964b5_28 i (words check_f169fc7964b5_28 i) = .yes :=
  positive_iff check_f169fc7964b5_28 e i
example : tests check_f169fc7964b5_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十条（节选）　在社区生活方面，重点治理下列不文明行为：（一）在楼道等公共区域堆放杂物；（二）遛犬不牵引，犬便不清理；
按引导语核对前两项的归属
-/
def check_f169fc7964b5_30 : Rule :=
  ⟨"在社区生活方面，重点治理下列不文明行为", .member, "在楼道等公共区域堆放杂物", "遛犬不牵引，犬便不清理"⟩
theorem rule_f169fc7964b5_30 (e : Evidence) (i : Position) :
    review check_f169fc7964b5_30 e i = .listed ↔
    e.applies check_f169fc7964b5_30 i (words check_f169fc7964b5_30 i) = .yes ∧
    e.fact check_f169fc7964b5_30 i (words check_f169fc7964b5_30 i) = .yes :=
  positive_iff check_f169fc7964b5_30 e i
example : tests check_f169fc7964b5_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第十四条（节选）　无障碍设施管理责任人应当加强对无障碍设施的日常巡查，履行下列维护管理责任，确保无障碍设施正常使用：（一）设置符合国家标准的无障碍标识，保证标识位置醒目、内容清晰、规范，指明无障碍设施的走向以及具体位置；（二）定期对无障碍设施进行维护和保养；
按引导语核对前两项的归属
-/
def check_79c697495497_14 : Rule :=
  ⟨"无障碍设施管理责任人应当加强对无障碍设施的日常巡查，履行下列维护管理责任，确保无障碍设施正常使用", .member, "设置符合国家标准的无障碍标识，保证标识位置醒目、内容清晰、规范，指明无障碍设施的走向以及具体位置", "定期对无障碍设施进行维护和保养"⟩
theorem rule_79c697495497_14 (e : Evidence) (i : Position) :
    review check_79c697495497_14 e i = .listed ↔
    e.applies check_79c697495497_14 i (words check_79c697495497_14 i) = .yes ∧
    e.fact check_79c697495497_14 i (words check_79c697495497_14 i) = .yes :=
  positive_iff check_79c697495497_14 e i
example : tests check_79c697495497_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第九条（节选）　公民对下列需要代理的事项，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）请求国家赔偿的；（二）请求给予社会保险待遇或者最低生活保障待遇的；
按引导语核对前两项的归属
-/
def check_6e07009da71d_9 : Rule :=
  ⟨"公民对下列需要代理的事项，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助", .member, "请求国家赔偿的", "请求给予社会保险待遇或者最低生活保障待遇的"⟩
theorem rule_6e07009da71d_9 (e : Evidence) (i : Position) :
    review check_6e07009da71d_9 e i = .listed ↔
    e.applies check_6e07009da71d_9 i (words check_6e07009da71d_9 i) = .yes ∧
    e.fact check_6e07009da71d_9 i (words check_6e07009da71d_9 i) = .yes :=
  positive_iff check_6e07009da71d_9 e i
example : tests check_6e07009da71d_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第二十二条（节选）　因下列情形之一不能提供法律援助的，法律援助机构应当向申请人说明：（一）申请事项不属于人民法院或者其他非诉讼事务处理机构受理范围的；（二）申请相对人不明确的；
按引导语核对前两项的归属
-/
def check_6e07009da71d_22 : Rule :=
  ⟨"因下列情形之一不能提供法律援助的，法律援助机构应当向申请人说明", .member, "申请事项不属于人民法院或者其他非诉讼事务处理机构受理范围的", "申请相对人不明确的"⟩
theorem rule_6e07009da71d_22 (e : Evidence) (i : Position) :
    review check_6e07009da71d_22 e i = .listed ↔
    e.applies check_6e07009da71d_22 i (words check_6e07009da71d_22 i) = .yes ∧
    e.fact check_6e07009da71d_22 i (words check_6e07009da71d_22 i) = .yes :=
  positive_iff check_6e07009da71d_22 e i
example : tests check_6e07009da71d_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第三十五条（节选）　测量标志受国家保护，禁止下列有损测量标志安全和使测量标志失去使用效能的行为：（一）损毁或者擅自移动地下或者地上的永久性测量标志以及使用中的临时性测量标志的；（二）在测量标志占地范围内烧荒、耕作、取土、挖沙或者侵占永久性测量标志用地的；
按引导语核对前两项的归属
-/
def check_c48ba73bd3a9_35 : Rule :=
  ⟨"测量标志受国家保护，禁止下列有损测量标志安全和使测量标志失去使用效能的行为", .member, "损毁或者擅自移动地下或者地上的永久性测量标志以及使用中的临时性测量标志的", "在测量标志占地范围内烧荒、耕作、取土、挖沙或者侵占永久性测量标志用地的"⟩
theorem rule_c48ba73bd3a9_35 (e : Evidence) (i : Position) :
    review check_c48ba73bd3a9_35 e i = .listed ↔
    e.applies check_c48ba73bd3a9_35 i (words check_c48ba73bd3a9_35 i) = .yes ∧
    e.fact check_c48ba73bd3a9_35 i (words check_c48ba73bd3a9_35 i) = .yes :=
  positive_iff check_c48ba73bd3a9_35 e i
example : tests check_c48ba73bd3a9_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第二十三条（节选）　燃气供应企业应当建立健全用户服务制度，规范服务行为，并遵守下列规定：（一）与用户签订供用气合同，明确双方的权利与义务；（二）建立健全用户服务信息系统，完善用户服务档案；
按引导语核对前两项义务
-/
def check_5f15951357a5_23 : Rule :=
  ⟨"燃气供应企业应当建立健全用户服务制度，规范服务行为，并遵守下列规定", .must, "与用户签订供用气合同，明确双方的权利与义务", "建立健全用户服务信息系统，完善用户服务档案"⟩
theorem rule_5f15951357a5_23 (e : Evidence) (i : Position) :
    review check_5f15951357a5_23 e i = .fulfilled ↔
    e.applies check_5f15951357a5_23 i (words check_5f15951357a5_23 i) = .yes ∧
    e.fact check_5f15951357a5_23 i (words check_5f15951357a5_23 i) = .yes :=
  positive_iff check_5f15951357a5_23 e i
example : tests check_5f15951357a5_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第七十一条（节选）　本条例中有关用语的含义：（一）燃气是指用于生产、生活的天然气、液化石油气等气体燃料的总称。（二）燃气设施是指燃气储配站、门站、气化站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、用户专有部分和专有部分以外的燃气设施等。
按引导语核对前两项的归属
-/
def check_5f15951357a5_71 : Rule :=
  ⟨"本条例中有关用语的含义", .member, "燃气是指用于生产、生活的天然气、液化石油气等气体燃料的总称", "燃气设施是指燃气储配站、门站、气化站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、用户专有部分和专有部分以外的燃气设施等"⟩
theorem rule_5f15951357a5_71 (e : Evidence) (i : Position) :
    review check_5f15951357a5_71 e i = .listed ↔
    e.applies check_5f15951357a5_71 i (words check_5f15951357a5_71 i) = .yes ∧
    e.fact check_5f15951357a5_71 i (words check_5f15951357a5_71 i) = .yes :=
  positive_iff check_5f15951357a5_71 e i
example : tests check_5f15951357a5_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二十六条（节选）　物业管理区域内的以下部分属于业主共有：（一）道路、绿地，但是属于城市公共道路、城市公共绿地或者明示属于私人所有的除外；（二）占用业主共有的道路或者其他场地用于停放汽车的车位；
按引导语核对前两项的归属
-/
def check_f6387d871123_26 : Rule :=
  ⟨"物业管理区域内的以下部分属于业主共有", .member, "道路、绿地，但是属于城市公共道路、城市公共绿地或者明示属于私人所有的除外", "占用业主共有的道路或者其他场地用于停放汽车的车位"⟩
theorem rule_f6387d871123_26 (e : Evidence) (i : Position) :
    review check_f6387d871123_26 e i = .listed ↔
    e.applies check_f6387d871123_26 i (words check_f6387d871123_26 i) = .yes ∧
    e.fact check_f6387d871123_26 i (words check_f6387d871123_26 i) = .yes :=
  positive_iff check_f6387d871123_26 e i
example : tests check_f6387d871123_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第六十五条（节选）　物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定：（一）提供物业服务符合国家和本市规定的标准、规范；（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_f6387d871123_65 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定", .member, "提供物业服务符合国家和本市规定的标准、规范", "及时向业主、物业使用人告知安全、合理使用物业的注意事项"⟩
theorem rule_f6387d871123_65 (e : Evidence) (i : Position) :
    review check_f6387d871123_65 e i = .listed ↔
    e.applies check_f6387d871123_65 i (words check_f6387d871123_65 i) = .yes ∧
    e.fact check_f6387d871123_65 i (words check_f6387d871123_65 i) = .yes :=
  positive_iff check_f6387d871123_65 e i
example : tests check_f6387d871123_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十六条（节选）　维修、更新和改造共用部位、共用设施设备，需要使用专项维修资金的，应当按照下列规定分摊：（一）商品住宅之间或者商品住宅和非住宅之间共用部位、共用设施设备的维修、更新和改造费用，由相关业主按照各自专有物业建筑面积比例分摊。（二）售后公房之间共用部位、共用设施设备的维修、更新和改造费用，由相关业主和售房单位按照所交存专项维修资金的比例分摊；其中，应当由业主承担的，再由相关业主按照各自专有物业建筑面积的比例分摊。
按引导语核对前两项的归属
-/
def check_f6387d871123_86 : Rule :=
  ⟨"维修、更新和改造共用部位、共用设施设备，需要使用专项维修资金的，应当按照下列规定分摊", .member, "商品住宅之间或者商品住宅和非住宅之间共用部位、共用设施设备的维修、更新和改造费用，由相关业主按照各自专有物业建筑面积比例分摊", "售后公房之间共用部位、共用设施设备的维修、更新和改造费用，由相关业主和售房单位按照所交存专项维修资金的比例分摊；其中，应当由业主承担的，再由相关业主按照各自专有物业建筑面积的比例分摊"⟩
theorem rule_f6387d871123_86 (e : Evidence) (i : Position) :
    review check_f6387d871123_86 e i = .listed ↔
    e.applies check_f6387d871123_86 i (words check_f6387d871123_86 i) = .yes ∧
    e.fact check_f6387d871123_86 i (words check_f6387d871123_86 i) = .yes :=
  positive_iff check_f6387d871123_86 e i
example : tests check_f6387d871123_86 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第五十四条（节选）　本条例下列用语的含义：（一）房山区、昌平区的山区，包括房山区的周口店镇、大石窝镇、张坊镇、十渡镇、河北镇、韩村河镇、青龙湖镇、佛子庄乡、南窖乡、大安山乡、史家营乡、霞云岭乡和蒲洼乡，昌平区的南口镇、兴寿镇、流村镇、崔村镇、阳坊镇、延寿镇和十三陵镇。（二）生态保护红线是指由政府依法划定的具有重要水源涵养、生物多样性维护、水土保持、防风固沙等功能的生态功能重要区域，水土流失、土地沙化等生态敏感脆弱区域，及其他经评估目前虽然不能确定但具有潜在重要生态价值的区域。
按引导语核对前两项的归属
-/
def check_3c0366df0d92_54 : Rule :=
  ⟨"本条例下列用语的含义", .member, "房山区、昌平区的山区，包括房山区的周口店镇、大石窝镇、张坊镇、十渡镇、河北镇、韩村河镇、青龙湖镇、佛子庄乡、南窖乡、大安山乡、史家营乡、霞云岭乡和蒲洼乡，昌平区的南口镇、兴寿镇、流村镇、崔村镇、阳坊镇、延寿镇和十三陵镇", "生态保护红线是指由政府依法划定的具有重要水源涵养、生物多样性维护、水土保持、防风固沙等功能的生态功能重要区域，水土流失、土地沙化等生态敏感脆弱区域，及其他经评估目前虽然不能确定但具有潜在重要生态价值的区域"⟩
theorem rule_3c0366df0d92_54 (e : Evidence) (i : Position) :
    review check_3c0366df0d92_54 e i = .listed ↔
    e.applies check_3c0366df0d92_54 i (words check_3c0366df0d92_54 i) = .yes ∧
    e.fact check_3c0366df0d92_54 i (words check_3c0366df0d92_54 i) = .yes :=
  positive_iff check_3c0366df0d92_54 e i
example : tests check_3c0366df0d92_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三十一条（节选）　从事种子生产经营的，应当依法取得种子生产经营许可证，但有下列情形之一的除外：（一）仅从事非主要农作物种子或者非主要林木种子生产；（二）农民个人自繁自用剩余的常规种子在当地集贸市场上出售、串换；
按引导语核对前两项的归属
-/
def check_ea7d5f1b9db0_31 : Rule :=
  ⟨"从事种子生产经营的，应当依法取得种子生产经营许可证，但有下列情形之一的除外", .member, "仅从事非主要农作物种子或者非主要林木种子生产", "农民个人自繁自用剩余的常规种子在当地集贸市场上出售、串换"⟩
theorem rule_ea7d5f1b9db0_31 (e : Evidence) (i : Position) :
    review check_ea7d5f1b9db0_31 e i = .listed ↔
    e.applies check_ea7d5f1b9db0_31 i (words check_ea7d5f1b9db0_31 i) = .yes ∧
    e.fact check_ea7d5f1b9db0_31 i (words check_ea7d5f1b9db0_31 i) = .yes :=
  positive_iff check_ea7d5f1b9db0_31 e i
example : tests check_ea7d5f1b9db0_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十二条（节选）　居民委员会、村民委员会应当在基层党组织的领导下，做好下列工作：（一）按照人民政府统一指挥部署，动员、组织居民、村民和物业服务人、相关生产经营单位开展群防群治；（二）按照要求做好居民、村民的信息告知、宣传教育和健康提示；
按引导语核对前两项义务
-/
def check_d0d3c410d074_42 : Rule :=
  ⟨"居民委员会、村民委员会应当在基层党组织的领导下，做好下列工作", .must, "按照人民政府统一指挥部署，动员、组织居民、村民和物业服务人、相关生产经营单位开展群防群治", "按照要求做好居民、村民的信息告知、宣传教育和健康提示"⟩
theorem rule_d0d3c410d074_42 (e : Evidence) (i : Position) :
    review check_d0d3c410d074_42 e i = .fulfilled ↔
    e.applies check_d0d3c410d074_42 i (words check_d0d3c410d074_42 i) = .yes ∧
    e.fact check_d0d3c410d074_42 i (words check_d0d3c410d074_42 i) = .yes :=
  positive_iff check_d0d3c410d074_42 e i
example : tests check_d0d3c410d074_42 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第五十二条（节选）　违反本条例的规定，有下列行为之一，给精神疾病患者的人身、财产造成损害的，应当依法承担民事责任；构成犯罪的，依法追究刑事责任：（一）歧视、侮辱精神疾病患者及其家庭成员，虐待、遗弃精神疾病患者的；（二）监护人未履行职责的；
按引导语核对前两项的归属
-/
def check_20a816d10e6c_52 : Rule :=
  ⟨"违反本条例的规定，有下列行为之一，给精神疾病患者的人身、财产造成损害的，应当依法承担民事责任；构成犯罪的，依法追究刑事责任", .member, "歧视、侮辱精神疾病患者及其家庭成员，虐待、遗弃精神疾病患者的", "监护人未履行职责的"⟩
theorem rule_20a816d10e6c_52 (e : Evidence) (i : Position) :
    review check_20a816d10e6c_52 e i = .listed ↔
    e.applies check_20a816d10e6c_52 i (words check_20a816d10e6c_52 i) = .yes ∧
    e.fact check_20a816d10e6c_52 i (words check_20a816d10e6c_52 i) = .yes :=
  positive_iff check_20a816d10e6c_52 e i
example : tests check_20a816d10e6c_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第七十条（节选）　本条例有关用语的含义：（一）供水单位，是指从事城乡公共供水、自建设施供水的企业、组织。（二）再生水，是指对通过污水管网收集的城乡一定区域范围内的污水进行净化处理，达到特定水质标准可实现循环利用的水。
按引导语核对前两项的归属
-/
def check_a06122e15e49_70 : Rule :=
  ⟨"本条例有关用语的含义", .member, "供水单位，是指从事城乡公共供水、自建设施供水的企业、组织", "再生水，是指对通过污水管网收集的城乡一定区域范围内的污水进行净化处理，达到特定水质标准可实现循环利用的水"⟩
theorem rule_a06122e15e49_70 (e : Evidence) (i : Position) :
    review check_a06122e15e49_70 e i = .listed ↔
    e.applies check_a06122e15e49_70 i (words check_a06122e15e49_70 i) = .yes ∧
    e.fact check_a06122e15e49_70 i (words check_a06122e15e49_70 i) = .yes :=
  positive_iff check_a06122e15e49_70 e i
example : tests check_a06122e15e49_70 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第四十三条（节选）　禁止下列危害轨道交通运营安全的行为：（一）擅自进入轨道、隧道等高度危险活动区域；（二）擅自进入控制室、车辆驾驶室等非公共区域；
按引导语核对前两项禁止事项
-/
def check_74c873796ae2_43 : Rule :=
  ⟨"禁止下列危害轨道交通运营安全的行为", .ban, "擅自进入轨道、隧道等高度危险活动区域", "擅自进入控制室、车辆驾驶室等非公共区域"⟩
theorem rule_74c873796ae2_43 (e : Evidence) (i : Position) :
    review check_74c873796ae2_43 e i = .prohibited ↔
    e.applies check_74c873796ae2_43 i (words check_74c873796ae2_43 i) = .yes ∧
    e.fact check_74c873796ae2_43 i (words check_74c873796ae2_43 i) = .yes :=
  positive_iff check_74c873796ae2_43 e i
example : tests check_74c873796ae2_43 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第五十二条（节选）　市交通、安全生产、公安机关和其他对运营安全负有职责的行政主管部门，其直接负责的主管人员和其他直接责任人员有下列行为之一的，依法给予警告、记过或者记大过处分；情节较重的，给予降级或者撤职处分；情节严重的，给予开除处分；构成犯罪的，依法追究刑事责任：（一）违反本条例规定实施规划、设计、建设等行政许可的；（二）违反本条例规定未有效保障试运行、试运营时间的；
按引导语核对前两项的归属
-/
def check_74c873796ae2_52 : Rule :=
  ⟨"市交通、安全生产、公安机关和其他对运营安全负有职责的行政主管部门，其直接负责的主管人员和其他直接责任人员有下列行为之一的，依法给予警告、记过或者记大过处分；情节较重的，给予降级或者撤职处分；情节严重的，给予开除处分；构成犯罪的，依法追究刑事责任", .member, "违反本条例规定实施规划、设计、建设等行政许可的", "违反本条例规定未有效保障试运行、试运营时间的"⟩
theorem rule_74c873796ae2_52 (e : Evidence) (i : Position) :
    review check_74c873796ae2_52 e i = .listed ↔
    e.applies check_74c873796ae2_52 i (words check_74c873796ae2_52 i) = .yes ∧
    e.fact check_74c873796ae2_52 i (words check_74c873796ae2_52 i) = .yes :=
  positive_iff check_74c873796ae2_52 e i
example : tests check_74c873796ae2_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第三十五条（节选）　道路运输服务经营者应当遵守下列服务规范：（一）道路运输货运代理经营者，根据国家和本市相关规定，为委托人提供代理服务；受理的业务交由具有合法资格的货运经营者承运；（二）机动车综合性能检测机构，按照国家和本市相关标准进行检测；
按引导语核对前两项义务
-/
def check_80728dd05c7f_35 : Rule :=
  ⟨"道路运输服务经营者应当遵守下列服务规范", .must, "道路运输货运代理经营者，根据国家和本市相关规定，为委托人提供代理服务；受理的业务交由具有合法资格的货运经营者承运", "机动车综合性能检测机构，按照国家和本市相关标准进行检测"⟩
theorem rule_80728dd05c7f_35 (e : Evidence) (i : Position) :
    review check_80728dd05c7f_35 e i = .fulfilled ↔
    e.applies check_80728dd05c7f_35 i (words check_80728dd05c7f_35 i) = .yes ∧
    e.fact check_80728dd05c7f_35 i (words check_80728dd05c7f_35 i) = .yes :=
  positive_iff check_80728dd05c7f_35 e i
example : tests check_80728dd05c7f_35 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第四十条（节选）　道路运输经营者应当遵守下列安全规定：（一）制定有效的安全生产措施。定期研究安全生产工作，并对措施执行情况进行检查；（二）建立从业人员的安全生产教育和培训制度。未经安全生产教育和培训合格的从业人员，不得上岗作业；
按引导语核对前两项的归属
-/
def check_80728dd05c7f_40 : Rule :=
  ⟨"道路运输经营者应当遵守下列安全规定", .member, "制定有效的安全生产措施。定期研究安全生产工作，并对措施执行情况进行检查", "建立从业人员的安全生产教育和培训制度。未经安全生产教育和培训合格的从业人员，不得上岗作业"⟩
theorem rule_80728dd05c7f_40 (e : Evidence) (i : Position) :
    review check_80728dd05c7f_40 e i = .listed ↔
    e.applies check_80728dd05c7f_40 i (words check_80728dd05c7f_40 i) = .yes ∧
    e.fact check_80728dd05c7f_40 i (words check_80728dd05c7f_40 i) = .yes :=
  positive_iff check_80728dd05c7f_40 e i
example : tests check_80728dd05c7f_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第六十六条（节选）　道路运输从业人员有下列不具备安全条件情形之一的，由发放从业资格证件的道路运输管理机构吊销其从业资格证件：（一）道路客货运输驾驶员、道路危险货物运输从业人员身体健康状况不符合有关机动车驾驶和相关从业要求且没有主动申请注销从业资格的；（二）道路客货运输驾驶员、道路危险货物运输驾驶员发生重大以上交通事故，且负主要责任的；
按引导语核对前两项的归属
-/
def check_80728dd05c7f_66 : Rule :=
  ⟨"道路运输从业人员有下列不具备安全条件情形之一的，由发放从业资格证件的道路运输管理机构吊销其从业资格证件", .member, "道路客货运输驾驶员、道路危险货物运输从业人员身体健康状况不符合有关机动车驾驶和相关从业要求且没有主动申请注销从业资格的", "道路客货运输驾驶员、道路危险货物运输驾驶员发生重大以上交通事故，且负主要责任的"⟩
theorem rule_80728dd05c7f_66 (e : Evidence) (i : Position) :
    review check_80728dd05c7f_66 e i = .listed ↔
    e.applies check_80728dd05c7f_66 i (words check_80728dd05c7f_66 i) = .yes ∧
    e.fact check_80728dd05c7f_66 i (words check_80728dd05c7f_66 i) = .yes :=
  positive_iff check_80728dd05c7f_66 e i
example : tests check_80728dd05c7f_66 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第三十三条（节选）　集体协商双方的协商代表在协商前应当进行下列准备工作：（一）拟定集体协商议题。集体协商的议题可由提出协商的一方起草，也可由双方指派的代表共同起草；（二）协商确定集体协商的时间、地点；
按引导语核对前两项的归属
-/
def check_6c4a53bd9021_33 : Rule :=
  ⟨"集体协商双方的协商代表在协商前应当进行下列准备工作", .member, "拟定集体协商议题。集体协商的议题可由提出协商的一方起草，也可由双方指派的代表共同起草", "协商确定集体协商的时间、地点"⟩
theorem rule_6c4a53bd9021_33 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_33 e i = .listed ↔
    e.applies check_6c4a53bd9021_33 i (words check_6c4a53bd9021_33 i) = .yes ∧
    e.fact check_6c4a53bd9021_33 i (words check_6c4a53bd9021_33 i) = .yes :=
  positive_iff check_6c4a53bd9021_33 e i
example : tests check_6c4a53bd9021_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
