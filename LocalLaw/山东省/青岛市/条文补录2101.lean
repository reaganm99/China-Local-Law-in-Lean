import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十九条（节选）　在粮食、生猪等重要农副产品的市场收购价持续降低且降幅较大时，市、区（市）人民政府可以采取扩大收储、临时性价格补贴、制定保护性价格政策等措施，稳定市场价格。
许可条件与方式
-/
def check_236e3f1c5b66_19 : Rule := ⟨.may, some "在粮食、生猪等重要农副产品的市场收购价持续降低且降幅较大时", some "市、区（市）人民政府", .method "采取扩大收储、临时性价格补贴、制定保护性价格政策等措施", "稳定市场价格"⟩
theorem rule_236e3f1c5b66_19 (e : Evidence) :
    review check_236e3f1c5b66_19 e = .allowed ↔ established check_236e3f1c5b66_19 e :=
  established_iff check_236e3f1c5b66_19 e
example : tests check_236e3f1c5b66_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第二十八条（节选）　价格主管部门可以利用社会力量，组织成立价格监测专家咨询机构，为价格走势及分析预测提供咨询意见。
许可条件与完整事项
-/
def check_daec50664faf_28 : Rule := ⟨.may, none, some "价格主管部门", .none, "利用社会力量，组织成立价格监测专家咨询机构，为价格走势及分析预测提供咨询意见"⟩
theorem rule_daec50664faf_28 (e : Evidence) :
    review check_daec50664faf_28 e = .allowed ↔ established check_daec50664faf_28 e :=
  established_iff check_daec50664faf_28 e
example : tests check_daec50664faf_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文节选
第十条（节选）　经义务植树行政主管部门批准，单位可以采用提供车辆机具、种苗等形式组织实施义务植树。
许可条件与完整事项
-/
def check_b79f90264988_10 : Rule := ⟨.may, some "经义务植树行政主管部门批准", some "单位", .none, "采用提供车辆机具、种苗等形式组织实施义务植树"⟩
theorem rule_b79f90264988_10 (e : Evidence) :
    review check_b79f90264988_10 e = .allowed ↔ established check_b79f90264988_10 e :=
  established_iff check_b79f90264988_10 e
example : tests check_b79f90264988_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第十五条（节选）　居民可以将超过限养数量又无法自行处置的犬只，送交犬只收留所。
许可条件与完整事项
-/
def check_6c7afb5ef876_15 : Rule := ⟨.may, none, some "居民", .none, "将超过限养数量又无法自行处置的犬只，送交犬只收留所"⟩
theorem rule_6c7afb5ef876_15 (e : Evidence) :
    review check_6c7afb5ef876_15 e = .allowed ↔ established check_6c7afb5ef876_15 e :=
  established_iff check_6c7afb5ef876_15 e
example : tests check_6c7afb5ef876_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十九条（节选）　具备条件的，可以为社区内的老年人提供居家养老服务。
许可条件与完整事项
-/
def check_ad080f2d3d6f_19 : Rule := ⟨.may, some "具备条件的", none, .none, "为社区内的老年人提供居家养老服务"⟩
theorem rule_ad080f2d3d6f_19 (e : Evidence) :
    review check_ad080f2d3d6f_19 e = .allowed ↔ established check_ad080f2d3d6f_19 e :=
  established_iff check_ad080f2d3d6f_19 e
example : tests check_ad080f2d3d6f_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第七条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_031b63057dbd_7 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_031b63057dbd_7 (e : Evidence) :
    review check_031b63057dbd_7 e = .allowed ↔ established check_031b63057dbd_7 e :=
  established_iff check_031b63057dbd_7 e
example : tests check_031b63057dbd_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第二十九条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_031b63057dbd_29 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_031b63057dbd_29 (e : Evidence) :
    review check_031b63057dbd_29 e = .allowed ↔ established check_031b63057dbd_29 e :=
  established_iff check_031b63057dbd_29 e
example : tests check_031b63057dbd_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第三十七条（节选）　市人民政府、市中级人民法院、市人民检察院、青岛海事法院、市人民代表大会各专门委员会以及各区（市）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_031b63057dbd_37 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、青岛海事法院、市人民代表大会各专门委员会以及各区（市）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_031b63057dbd_37 (e : Evidence) :
    review check_031b63057dbd_37 e = .allowed ↔ established check_031b63057dbd_37 e :=
  established_iff check_031b63057dbd_37 e
example : tests check_031b63057dbd_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第十九条（节选）　市古树名木管理部门可以依据本办法制定有关规定,报市人民政府批准后执行。
许可条件与完整事项
-/
def check_1a04b8594d5d_19 : Rule := ⟨.may, none, some "市古树名木管理部门", .none, "依据本办法制定有关规定,报市人民政府批准后执行"⟩
theorem rule_1a04b8594d5d_19 (e : Evidence) :
    review check_1a04b8594d5d_19 e = .allowed ↔ established check_1a04b8594d5d_19 e :=
  established_iff check_1a04b8594d5d_19 e
example : tests check_1a04b8594d5d_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第三十一条（节选）　政府以及相关部门可以根据工作需要，依法通过购买服务方式委托行业组织承担相关服务事项。
许可条件与依据
-/
def check_6334d38d8d0a_31 : Rule := ⟨.may, none, some "政府以及相关部门", .basis "根据工作需要", "依法通过购买服务方式委托行业组织承担相关服务事项"⟩
theorem rule_6334d38d8d0a_31 (e : Evidence) :
    review check_6334d38d8d0a_31 e = .allowed ↔ established check_6334d38d8d0a_31 e :=
  established_iff check_6334d38d8d0a_31 e
example : tests check_6334d38d8d0a_31 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第十七条（节选）　房屋征收范围内的社区居民委员会可以组织被征收人、公有房屋承租人代表组成房屋征收监督组织，向房屋征收部门反映有关房屋征收的意见、建议，监督房屋征收活动。
许可条件与完整事项
-/
def check_a5073362bb07_17 : Rule := ⟨.may, none, some "房屋征收范围内的社区居民委员会", .none, "组织被征收人、公有房屋承租人代表组成房屋征收监督组织，向房屋征收部门反映有关房屋征收的意见、建议，监督房屋征收活动"⟩
theorem rule_a5073362bb07_17 (e : Evidence) :
    review check_a5073362bb07_17 e = .allowed ↔ established check_a5073362bb07_17 e :=
  established_iff check_a5073362bb07_17 e
example : tests check_a5073362bb07_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第四十六条（节选）　排水主管部门可以委托排水监测机构对排水户排入排水设施的污水水质、水量进行监测，并建立排水监测档案。
许可条件与完整事项
-/
def check_4b3429cc2146_46 : Rule := ⟨.may, none, some "排水主管部门", .none, "委托排水监测机构对排水户排入排水设施的污水水质、水量进行监测，并建立排水监测档案"⟩
theorem rule_4b3429cc2146_46 (e : Evidence) :
    review check_4b3429cc2146_46 e = .allowed ↔ established check_4b3429cc2146_46 e :=
  established_iff check_4b3429cc2146_46 e
example : tests check_4b3429cc2146_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第二十条（节选）　区（市）人民政府根据本行政区域实施义务教育的需要，可以与民办学校签订协议，委托其承担部分义务教育任务，并根据接受义务教育学生的数量和当地实施义务教育的公办学校的生均教育经费标准，拨付相应的教育经费。
许可条件与完整事项
-/
def check_05729b110018_20 : Rule := ⟨.may, some "区（市）人民政府根据本行政区域实施义务教育的需要", none, .none, "与民办学校签订协议，委托其承担部分义务教育任务，并根据接受义务教育学生的数量和当地实施义务教育的公办学校的生均教育经费标准，拨付相应的教育经费"⟩
theorem rule_05729b110018_20 (e : Evidence) :
    review check_05729b110018_20 e = .allowed ↔ established check_05729b110018_20 e :=
  established_iff check_05729b110018_20 e
example : tests check_05729b110018_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第七条（节选）　审计机关有权对预算管理、国有资产管理使用、政府性基金缴纳使用、纳税人和扣缴义务人缴纳税款等与财政收支有关以及本级人民政府交办的特定事项，进行专项审计调查。
行使条件与完整事项
-/
def check_f4da8b1917eb_7 : Rule := ⟨.right, none, some "审计机关", .none, "对预算管理、国有资产管理使用、政府性基金缴纳使用、纳税人和扣缴义务人缴纳税款等与财政收支有关以及本级人民政府交办的特定事项，进行专项审计调查"⟩
theorem rule_f4da8b1917eb_7 (e : Evidence) :
    review check_f4da8b1917eb_7 e = .entitled ↔ established check_f4da8b1917eb_7 e :=
  established_iff check_f4da8b1917eb_7 e
example : tests check_f4da8b1917eb_7 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三十六条（节选）　审计机关进行审计时，有权就审计事项的有关问题向有关单位和个人进行调查，并取得有关证明材料。
行使条件与完整事项
-/
def check_f4da8b1917eb_36 : Rule := ⟨.right, some "审计机关进行审计时", none, .none, "就审计事项的有关问题向有关单位和个人进行调查，并取得有关证明材料"⟩
theorem rule_f4da8b1917eb_36 (e : Evidence) :
    review check_f4da8b1917eb_36 e = .entitled ↔ established check_f4da8b1917eb_36 e :=
  established_iff check_f4da8b1917eb_36 e
example : tests check_f4da8b1917eb_36 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三十九条（节选）　未设置符合标准的数据接口的,审计机关有权要求被审计单位及时将数据转换成能够读取的格式输出。
行使条件与完整事项
-/
def check_f4da8b1917eb_39 : Rule := ⟨.right, none, some "未设置符合标准的数据接口的,审计机关", .none, "要求被审计单位及时将数据转换成能够读取的格式输出"⟩
theorem rule_f4da8b1917eb_39 (e : Evidence) :
    review check_f4da8b1917eb_39 e = .entitled ↔ established check_f4da8b1917eb_39 e :=
  established_iff check_f4da8b1917eb_39 e
example : tests check_f4da8b1917eb_39 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第四十二条（节选）　风景区管理机构可以根据旅游安全需要，采取机动车辆行驶限制措施并向社会公布。
许可条件与依据
-/
def check_2825c2053589_42 : Rule := ⟨.may, none, some "风景区管理机构", .basis "根据旅游安全需要", "采取机动车辆行驶限制措施并向社会公布"⟩
theorem rule_2825c2053589_42 (e : Evidence) :
    review check_2825c2053589_42 e = .allowed ↔ established check_2825c2053589_42 e :=
  established_iff check_2825c2053589_42 e
example : tests check_2825c2053589_42 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十七条（节选）　志愿服务组织、志愿者可以根据志愿服务对象的实际需要,经志愿服务对象同意,为其提供相应的志愿服务。
许可条件与完整事项
-/
def check_7c01f934b1eb_17 : Rule := ⟨.may, none, some "志愿服务组织、志愿者", .none, "根据志愿服务对象的实际需要,经志愿服务对象同意,为其提供相应的志愿服务"⟩
theorem rule_7c01f934b1eb_17 (e : Evidence) :
    review check_7c01f934b1eb_17 e = .allowed ↔ established check_7c01f934b1eb_17 e :=
  established_iff check_7c01f934b1eb_17 e
example : tests check_7c01f934b1eb_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第二十条（节选）　有关部门因公共安全需要，可以委托鉴定单位对房屋进行安全鉴定。
许可条件与完整事项
-/
def check_967f3f687f43_20 : Rule := ⟨.may, some "有关部门因公共安全需要", none, .none, "委托鉴定单位对房屋进行安全鉴定"⟩
theorem rule_967f3f687f43_20 (e : Evidence) :
    review check_967f3f687f43_20 e = .allowed ↔ established check_967f3f687f43_20 e :=
  established_iff check_967f3f687f43_20 e
example : tests check_967f3f687f43_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三十四条（节选）　因突发气象灾害严重危及运营安全的，城市公共汽车、轨道交通、海上客运船舶等公共交通工具驾驶人员和车站、港口（码头）、地下空间管理人员可以先行采取停止运行、疏散人员等紧急安全防护措施，并及时向所在单位、主管部门报告。
许可条件与完整事项
-/
def check_b8060134f688_34 : Rule := ⟨.may, some "因突发气象灾害严重危及运营安全的", some "城市公共汽车、轨道交通、海上客运船舶等公共交通工具驾驶人员和车站、港口（码头）、地下空间管理人员", .none, "先行采取停止运行、疏散人员等紧急安全防护措施，并及时向所在单位、主管部门报告"⟩
theorem rule_b8060134f688_34 (e : Evidence) :
    review check_b8060134f688_34 e = .allowed ↔ established check_b8060134f688_34 e :=
  established_iff check_b8060134f688_34 e
example : tests check_b8060134f688_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十五条（节选）　物业服务人、业主委员会可以根据物业服务合同约定，组织全体业主对物业服务质量进行评价，并做好评价结果的运用。
许可条件与完整事项
-/
def check_8eaa158c8689_55 : Rule := ⟨.may, none, some "物业服务人、业主委员会", .none, "根据物业服务合同约定，组织全体业主对物业服务质量进行评价，并做好评价结果的运用"⟩
theorem rule_8eaa158c8689_55 (e : Evidence) :
    review check_8eaa158c8689_55 e = .allowed ↔ established check_8eaa158c8689_55 e :=
  established_iff check_8eaa158c8689_55 e
example : tests check_8eaa158c8689_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第三十条（节选）　种业主管部门可以通过政府购买服务等方式，委托科研院所、高等院校、种业智库、种业科技服务机构等开展规划研究、市场分析、产业定位、技术指导等工作。
许可条件与方式
-/
def check_1136f1144e33_30 : Rule := ⟨.may, none, some "种业主管部门", .method "通过政府购买服务等方式", "委托科研院所、高等院校、种业智库、种业科技服务机构等开展规划研究、市场分析、产业定位、技术指导等工作"⟩
theorem rule_1136f1144e33_30 (e : Evidence) :
    review check_1136f1144e33_30 e = .allowed ↔ established check_1136f1144e33_30 e :=
  established_iff check_1136f1144e33_30 e
example : tests check_1136f1144e33_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十条（节选）　区（市）人民政府可以根据实际情况，合理确定财政投入，加强对基础研究的支持。
许可条件与依据
-/
def check_ab0717cf7995_10 : Rule := ⟨.may, none, some "区（市）人民政府", .basis "根据实际情况", "合理确定财政投入，加强对基础研究的支持"⟩
theorem rule_ab0717cf7995_10 (e : Evidence) :
    review check_ab0717cf7995_10 e = .allowed ↔ established check_ab0717cf7995_10 e :=
  established_iff check_ab0717cf7995_10 e
example : tests check_ab0717cf7995_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第四十三条（节选）　市、区（市）人民政府可以采取政府购买服务等形式，鼓励和支持职业学校、职业培训机构开展多形式的职业培训。
许可条件与方式
-/
def check_7b4a8b7eb0a5_43 : Rule := ⟨.may, none, some "市、区（市）人民政府", .method "采取政府购买服务等形式", "鼓励和支持职业学校、职业培训机构开展多形式的职业培训"⟩
theorem rule_7b4a8b7eb0a5_43 (e : Evidence) :
    review check_7b4a8b7eb0a5_43 e = .allowed ↔ established check_7b4a8b7eb0a5_43 e :=
  established_iff check_7b4a8b7eb0a5_43 e
example : tests check_7b4a8b7eb0a5_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十七条（节选）　根据实际需要，可以设置隔离防护设施。
许可条件与完整事项
-/
def check_018cd44129b4_17 : Rule := ⟨.may, some "根据实际需要", none, .none, "设置隔离防护设施"⟩
theorem rule_018cd44129b4_17 (e : Evidence) :
    review check_018cd44129b4_17 e = .allowed ↔ established check_018cd44129b4_17 e :=
  established_iff check_018cd44129b4_17 e
example : tests check_018cd44129b4_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
