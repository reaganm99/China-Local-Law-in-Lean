import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十四条（节选）　禁止任何单位和个人进行下列损坏传统建筑的行为：（一）擅自拆除、迁建传统建筑；（二）破坏传统建筑的外观；
按引导语核对前两项禁止事项
-/
def check_eb7ff3bd2059_24 : Rule :=
  ⟨"禁止任何单位和个人进行下列损坏传统建筑的行为", .ban, "擅自拆除、迁建传统建筑", "破坏传统建筑的外观"⟩
theorem rule_eb7ff3bd2059_24 (e : Evidence) (i : Position) :
    review check_eb7ff3bd2059_24 e i = .prohibited ↔
    e.applies check_eb7ff3bd2059_24 i (words check_eb7ff3bd2059_24 i) = .yes ∧
    e.fact check_eb7ff3bd2059_24 i (words check_eb7ff3bd2059_24 i) = .yes :=
  positive_iff check_eb7ff3bd2059_24 e i
example : tests check_eb7ff3bd2059_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第二十八条（节选）　下列场所、区域应当设置明显标识，禁止携犬进入：（一）机关、医疗机构、教育机构、公共服务办事大厅等；（二）图书馆、博物馆、美术馆、文化馆、科技馆、城市展览馆、体育场馆、影剧院、游乐场、封闭式景区等；
按引导语核对前两项的归属
-/
def check_de02767fde9a_28 : Rule :=
  ⟨"下列场所、区域应当设置明显标识，禁止携犬进入", .member, "机关、医疗机构、教育机构、公共服务办事大厅等", "图书馆、博物馆、美术馆、文化馆、科技馆、城市展览馆、体育场馆、影剧院、游乐场、封闭式景区等"⟩
theorem rule_de02767fde9a_28 (e : Evidence) (i : Position) :
    review check_de02767fde9a_28 e i = .listed ↔
    e.applies check_de02767fde9a_28 i (words check_de02767fde9a_28 i) = .yes ∧
    e.fact check_de02767fde9a_28 i (words check_de02767fde9a_28 i) = .yes :=
  positive_iff check_de02767fde9a_28 e i
example : tests check_de02767fde9a_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第四条（节选）　开展城市更新活动，应当遵循下列基本要求：（一）以功能复合、土地和建筑物利用效率提升为重点，合理配置产业服务设施，推进产业用地提质增效；（二）以消除具有重大灾害风险的空间隐患、增强城市生命线系统可靠性、合理提高市政基础设施标准为重点，健全基础设施体系，提高基础设施服务水平；
按引导语核对前两项义务
-/
def check_4464008d9449_4 : Rule :=
  ⟨"开展城市更新活动，应当遵循下列基本要求", .must, "以功能复合、土地和建筑物利用效率提升为重点，合理配置产业服务设施，推进产业用地提质增效", "以消除具有重大灾害风险的空间隐患、增强城市生命线系统可靠性、合理提高市政基础设施标准为重点，健全基础设施体系，提高基础设施服务水平"⟩
theorem rule_4464008d9449_4 (e : Evidence) (i : Position) :
    review check_4464008d9449_4 e i = .fulfilled ↔
    e.applies check_4464008d9449_4 i (words check_4464008d9449_4 i) = .yes ∧
    e.fact check_4464008d9449_4 i (words check_4464008d9449_4 i) = .yes :=
  positive_iff check_4464008d9449_4 e i
example : tests check_4464008d9449_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第二十六条（节选）　城市轨道交通运营单位应当按照下列要求向乘客提供良好乘车环境和乘车服务：（一）保持车辆、售（检）票、电梯、通风、照明等设施完好；（二）建立并落实公共卫生管理制度，保持车站和车厢整洁、卫生；
按引导语核对前两项的归属
-/
def check_b709531ec42e_26 : Rule :=
  ⟨"城市轨道交通运营单位应当按照下列要求向乘客提供良好乘车环境和乘车服务", .member, "保持车辆、售（检）票、电梯、通风、照明等设施完好", "建立并落实公共卫生管理制度，保持车站和车厢整洁、卫生"⟩
theorem rule_b709531ec42e_26 (e : Evidence) (i : Position) :
    review check_b709531ec42e_26 e i = .listed ↔
    e.applies check_b709531ec42e_26 i (words check_b709531ec42e_26 i) = .yes ∧
    e.fact check_b709531ec42e_26 i (words check_b709531ec42e_26 i) = .yes :=
  positive_iff check_b709531ec42e_26 e i
example : tests check_b709531ec42e_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第四十七条（节选）　本条例中下列用语的含义：（一）居家养老服务机构，是指为居家老年人提供服务的法人或者非法人组织。（二）居家养老服务设施，是指为居家老年人提供养老服务的房屋、场地及其附属设施。
按引导语核对前两项的归属
-/
def check_173307afd12c_47 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "居家养老服务机构，是指为居家老年人提供服务的法人或者非法人组织", "居家养老服务设施，是指为居家老年人提供养老服务的房屋、场地及其附属设施"⟩
theorem rule_173307afd12c_47 (e : Evidence) (i : Position) :
    review check_173307afd12c_47 e i = .listed ↔
    e.applies check_173307afd12c_47 i (words check_173307afd12c_47 i) = .yes ∧
    e.fact check_173307afd12c_47 i (words check_173307afd12c_47 i) = .yes :=
  positive_iff check_173307afd12c_47 e i
example : tests check_173307afd12c_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第八条（节选）　公民应当遵守下列公共秩序文明行为规范：（一）遵守公共礼仪，着装整洁得体，言行举止文明，不大声喧哗，咳嗽、打喷嚏遮住口鼻，患有感冒等呼吸系统疾病时正确佩戴口罩；（二）等候服务依次排队，使用电梯先出后进，上下楼梯靠右行走；
按引导语核对前两项义务
-/
def check_25db63ff0069_8 : Rule :=
  ⟨"公民应当遵守下列公共秩序文明行为规范", .must, "遵守公共礼仪，着装整洁得体，言行举止文明，不大声喧哗，咳嗽、打喷嚏遮住口鼻，患有感冒等呼吸系统疾病时正确佩戴口罩", "等候服务依次排队，使用电梯先出后进，上下楼梯靠右行走"⟩
theorem rule_25db63ff0069_8 (e : Evidence) (i : Position) :
    review check_25db63ff0069_8 e i = .fulfilled ↔
    e.applies check_25db63ff0069_8 i (words check_25db63ff0069_8 i) = .yes ∧
    e.fact check_25db63ff0069_8 i (words check_25db63ff0069_8 i) = .yes :=
  positive_iff check_25db63ff0069_8 e i
example : tests check_25db63ff0069_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十条（节选）　公民应当遵守下列公共环境文明行为规范：（一）控制吸烟，不得在机关事业单位、学校、医院、商场、星级宾馆、文化体育场馆的室内公共场所以及电梯、公共交通工具和法律、法规、规章规定的其他禁止吸烟的场所吸烟，相关经营管理单位对吸烟行为应当予以劝阻、制止；（二）绿色消费，节约粮食、水、电等资源，不铺张浪费；
按引导语核对前两项的归属
-/
def check_25db63ff0069_10 : Rule :=
  ⟨"公民应当遵守下列公共环境文明行为规范", .member, "控制吸烟，不得在机关事业单位、学校、医院、商场、星级宾馆、文化体育场馆的室内公共场所以及电梯、公共交通工具和法律、法规、规章规定的其他禁止吸烟的场所吸烟，相关经营管理单位对吸烟行为应当予以劝阻、制止", "绿色消费，节约粮食、水、电等资源，不铺张浪费"⟩
theorem rule_25db63ff0069_10 (e : Evidence) (i : Position) :
    review check_25db63ff0069_10 e i = .listed ↔
    e.applies check_25db63ff0069_10 i (words check_25db63ff0069_10 i) = .yes ∧
    e.fact check_25db63ff0069_10 i (words check_25db63ff0069_10 i) = .yes :=
  positive_iff check_25db63ff0069_10 e i
example : tests check_25db63ff0069_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十七条（节选）　鼓励下列行为：（一）扶老、救孤、助残、济困、赈灾、优抚、助学、医疗救助和关爱特殊群体等慈善公益活动；（二）见义勇为；
按引导语核对前两项的归属
-/
def check_25db63ff0069_17 : Rule :=
  ⟨"鼓励下列行为", .member, "扶老、救孤、助残、济困、赈灾、优抚、助学、医疗救助和关爱特殊群体等慈善公益活动", "见义勇为"⟩
theorem rule_25db63ff0069_17 (e : Evidence) (i : Position) :
    review check_25db63ff0069_17 e i = .listed ↔
    e.applies check_25db63ff0069_17 i (words check_25db63ff0069_17 i) = .yes ∧
    e.fact check_25db63ff0069_17 i (words check_25db63ff0069_17 i) = .yes :=
  positive_iff check_25db63ff0069_17 e i
example : tests check_25db63ff0069_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第三十三条（节选）　物业服务人应当按照物业服务合同的约定提供相应的服务，并遵守下列规定：（一）提供的服务符合国家、省和本市规定的技术标准、规范；（二）及时向业主、非业主使用人告知安全合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_2a6797460486_33 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定提供相应的服务，并遵守下列规定", .member, "提供的服务符合国家、省和本市规定的技术标准、规范", "及时向业主、非业主使用人告知安全合理使用物业的注意事项"⟩
theorem rule_2a6797460486_33 (e : Evidence) (i : Position) :
    review check_2a6797460486_33 e i = .listed ↔
    e.applies check_2a6797460486_33 i (words check_2a6797460486_33 i) = .yes ∧
    e.fact check_2a6797460486_33 i (words check_2a6797460486_33 i) = .yes :=
  positive_iff check_2a6797460486_33 e i
example : tests check_2a6797460486_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第十四条（节选）　电梯管理责任人应当履行下列义务：（一）在电梯轿厢内、出入口等显著位置张贴电梯使用登记标志、定期检验标志、安全注意事项、警示标志、救援电话，并保持内容清晰完整；（二）发现电梯存在故障、安全隐患的，立即采取防止电梯乘用等相应安全措施，及时组织检修；
按引导语核对前两项义务
-/
def check_8fe19cdc3d45_14 : Rule :=
  ⟨"电梯管理责任人应当履行下列义务", .must, "在电梯轿厢内、出入口等显著位置张贴电梯使用登记标志、定期检验标志、安全注意事项、警示标志、救援电话，并保持内容清晰完整", "发现电梯存在故障、安全隐患的，立即采取防止电梯乘用等相应安全措施，及时组织检修"⟩
theorem rule_8fe19cdc3d45_14 (e : Evidence) (i : Position) :
    review check_8fe19cdc3d45_14 e i = .fulfilled ↔
    e.applies check_8fe19cdc3d45_14 i (words check_8fe19cdc3d45_14 i) = .yes ∧
    e.fact check_8fe19cdc3d45_14 i (words check_8fe19cdc3d45_14 i) = .yes :=
  positive_iff check_8fe19cdc3d45_14 e i
example : tests check_8fe19cdc3d45_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
