import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第五条（节选）　立法活动中有下列情形的，听证机构可以举行听证会：（一）与公民、法人和其他组织重大利益相关的；（二）依法设定行政许可、行政强制措施或者行政处罚罚款数额较大的；（三）对制定、修改或者废止地方性法规的必要性有较大争议的；（四）在常务委员会会议审议中有重大分歧意见的；（五）其他需要举行听证会的。
连续编号分项核对·列举事项的分项归属
-/
def check_159bd244cdb1_5 : Rule :=
  ⟨"立法活动中有下列情形的，听证机构可以举行听证会：", .candidate, ["与公民、法人和其他组织重大利益相关的", "依法设定行政许可、行政强制措施或者行政处罚罚款数额较大的", "对制定、修改或者废止地方性法规的必要性有较大争议的", "在常务委员会会议审议中有重大分歧意见的", "其他需要举行听证会的"]⟩
theorem rule_159bd244cdb1_5 (e : Evidence) :
    confirmed check_159bd244cdb1_5 e = true ↔ e.sameCase = true ∧ e.common check_159bd244cdb1_5.head = .yes ∧
      (∃ s ∈ check_159bd244cdb1_5.items, matched check_159bd244cdb1_5 e s = true) ∧
      (requiresAll check_159bd244cdb1_5.mode = true → ∀ s ∈ check_159bd244cdb1_5.items, accounted check_159bd244cdb1_5 e s = true) :=
  confirmed_iff check_159bd244cdb1_5 e
set_option maxRecDepth 4096 in
example : tests check_159bd244cdb1_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第十三条（节选）　本市行政区域内的下列单位及其在职职工应当缴存住房公积金：（一）国家机关、事业单位；（二）国有企业、外商投资企业、城镇集体企业、城镇私营企业及其他城镇企业；（三）民办非企业单位；（四）社会团体。
连续编号分项核对·列举事项的分项归属
-/
def check_1d3b17c1168b_13 : Rule :=
  ⟨"本市行政区域内的下列单位及其在职职工应当缴存住房公积金：", .candidate, ["国家机关、事业单位", "国有企业、外商投资企业、城镇集体企业、城镇私营企业及其他城镇企业", "民办非企业单位", "社会团体"]⟩
theorem rule_1d3b17c1168b_13 (e : Evidence) :
    confirmed check_1d3b17c1168b_13 e = true ↔ e.sameCase = true ∧ e.common check_1d3b17c1168b_13.head = .yes ∧
      (∃ s ∈ check_1d3b17c1168b_13.items, matched check_1d3b17c1168b_13 e s = true) ∧
      (requiresAll check_1d3b17c1168b_13.mode = true → ∀ s ∈ check_1d3b17c1168b_13.items, accounted check_1d3b17c1168b_13 e s = true) :=
  confirmed_iff check_1d3b17c1168b_13 e
set_option maxRecDepth 4096 in
example : tests check_1d3b17c1168b_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第十二条（节选）　采取下列措施盘活利用宅基地：（一）鼓励农村集体经济组织及其成员充分利用闲置宅基地和闲置住宅；（二）鼓励进城落户的村民依法自愿有偿退出宅基地；（三）督促集中安置、异地新建住宅的村民及时退回原宅基地；（四）依法可以盘活利用宅基地的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_3b7e8ad42dc8_12 : Rule :=
  ⟨"采取下列措施盘活利用宅基地：", .candidate, ["鼓励农村集体经济组织及其成员充分利用闲置宅基地和闲置住宅", "鼓励进城落户的村民依法自愿有偿退出宅基地", "督促集中安置、异地新建住宅的村民及时退回原宅基地", "依法可以盘活利用宅基地的其他情形"]⟩
theorem rule_3b7e8ad42dc8_12 (e : Evidence) :
    confirmed check_3b7e8ad42dc8_12 e = true ↔ e.sameCase = true ∧ e.common check_3b7e8ad42dc8_12.head = .yes ∧
      (∃ s ∈ check_3b7e8ad42dc8_12.items, matched check_3b7e8ad42dc8_12 e s = true) ∧
      (requiresAll check_3b7e8ad42dc8_12.mode = true → ∀ s ∈ check_3b7e8ad42dc8_12.items, accounted check_3b7e8ad42dc8_12 e s = true) :=
  confirmed_iff check_3b7e8ad42dc8_12 e
set_option maxRecDepth 4096 in
example : tests check_3b7e8ad42dc8_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第三十八条（节选）　农业农村、自然资源和规划、住房和城乡建设主管部门和乡镇人民政府履行村民住宅建设监督检查职责时，有权在职责范围内采取下列措施：（一）要求被检查的村民提供住宅建设审批文件和资料，进行查阅或者予以复制；（二）要求被检查的村民、建筑工匠或者建筑施工企业就住宅建设的有关问题作出说明；（三）进入被检查村民非法占用的土地现场进行勘测；（四）责令违法建设住宅的村民、建筑工匠或者建筑施工企业停止违法建设行为；（五）责令村民履行承诺，自行拆除旧住宅。
连续编号分项核对·列举事项的分项归属
-/
def check_3b7e8ad42dc8_38 : Rule :=
  ⟨"农业农村、自然资源和规划、住房和城乡建设主管部门和乡镇人民政府履行村民住宅建设监督检查职责时，有权在职责范围内采取下列措施：", .candidate, ["要求被检查的村民提供住宅建设审批文件和资料，进行查阅或者予以复制", "要求被检查的村民、建筑工匠或者建筑施工企业就住宅建设的有关问题作出说明", "进入被检查村民非法占用的土地现场进行勘测", "责令违法建设住宅的村民、建筑工匠或者建筑施工企业停止违法建设行为", "责令村民履行承诺，自行拆除旧住宅"]⟩
theorem rule_3b7e8ad42dc8_38 (e : Evidence) :
    confirmed check_3b7e8ad42dc8_38 e = true ↔ e.sameCase = true ∧ e.common check_3b7e8ad42dc8_38.head = .yes ∧
      (∃ s ∈ check_3b7e8ad42dc8_38.items, matched check_3b7e8ad42dc8_38 e s = true) ∧
      (requiresAll check_3b7e8ad42dc8_38.mode = true → ∀ s ∈ check_3b7e8ad42dc8_38.items, accounted check_3b7e8ad42dc8_38 e s = true) :=
  confirmed_iff check_3b7e8ad42dc8_38 e
set_option maxRecDepth 4096 in
example : tests check_3b7e8ad42dc8_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十二条（节选）　国家举办的中小学校、幼儿园的建设资金，按照下列渠道筹措：（一）市、县（市）人民政府的财政拨款；（二）依法征收的教育费附加；（三）社会组织和个人的捐资；（四）开发建设单位纳入综合开发计划的建设资金；（五）法律、法规规定的其他渠道筹措的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_d68ae3c5c176_12 : Rule :=
  ⟨"国家举办的中小学校、幼儿园的建设资金，按照下列渠道筹措：", .candidate, ["市、县（市）人民政府的财政拨款", "依法征收的教育费附加", "社会组织和个人的捐资", "开发建设单位纳入综合开发计划的建设资金", "法律、法规规定的其他渠道筹措的资金"]⟩
theorem rule_d68ae3c5c176_12 (e : Evidence) :
    confirmed check_d68ae3c5c176_12 e = true ↔ e.sameCase = true ∧ e.common check_d68ae3c5c176_12.head = .yes ∧
      (∃ s ∈ check_d68ae3c5c176_12.items, matched check_d68ae3c5c176_12 e s = true) ∧
      (requiresAll check_d68ae3c5c176_12.mode = true → ∀ s ∈ check_d68ae3c5c176_12.items, accounted check_d68ae3c5c176_12 e s = true) :=
  confirmed_iff check_d68ae3c5c176_12 e
set_option maxRecDepth 4096 in
example : tests check_d68ae3c5c176_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第十九条（节选）　禁止机动车排放检验机构通过下列方式，伪造机动车排放检验结果或者出具虚假排放检验报告：（一）为未经检验或者检验不合格的机动车出具检验合格证明；（二）用其他机动车代替检验；（三）篡改或者伪造检验数据和结果；（四）擅自减少检验项目或者降低检验标准。
连续编号分项核对·列举禁令的行为命中
-/
def check_007f4facfc71_19 : Rule :=
  ⟨"禁止机动车排放检验机构通过下列方式，伪造机动车排放检验结果或者出具虚假排放检验报告：", .prohibited, ["为未经检验或者检验不合格的机动车出具检验合格证明", "用其他机动车代替检验", "篡改或者伪造检验数据和结果", "擅自减少检验项目或者降低检验标准"]⟩
theorem rule_007f4facfc71_19 (e : Evidence) :
    confirmed check_007f4facfc71_19 e = true ↔ e.sameCase = true ∧ e.common check_007f4facfc71_19.head = .yes ∧
      (∃ s ∈ check_007f4facfc71_19.items, matched check_007f4facfc71_19 e s = true) ∧
      (requiresAll check_007f4facfc71_19.mode = true → ∀ s ∈ check_007f4facfc71_19.items, accounted check_007f4facfc71_19 e s = true) :=
  confirmed_iff check_007f4facfc71_19 e
set_option maxRecDepth 4096 in
example : tests check_007f4facfc71_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第十六条（节选）　燃气经营企业应当建立健全用户服务制度，规范服务行为，并遵守下列规定：（一）与用户签订供用气合同，明确双方的权利与义务；（二）建立健全用户信息系统，完善用户档案；（三）销售燃气符合国家和省、市价格管理有关规定，并执行法定的价格干预措施、紧急措施；（四）在业务受理场所公示业务流程、服务项目、服务承诺、作业标准、收费标准和服务受理、投诉电话等内容；向社会公布服务受理及投诉电话；（五）不得要求用户购买其指定的产品或者接受其提供的服务；（六）对供应范围内的燃气用户进行技术指导；（七）法律、法规关于燃气经营企业用户服务的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_a17f0c8551a5_16 : Rule :=
  ⟨"燃气经营企业应当建立健全用户服务制度，规范服务行为，并遵守下列规定：", .duty, ["与用户签订供用气合同，明确双方的权利与义务", "建立健全用户信息系统，完善用户档案", "销售燃气符合国家和省、市价格管理有关规定，并执行法定的价格干预措施、紧急措施", "在业务受理场所公示业务流程、服务项目、服务承诺、作业标准、收费标准和服务受理、投诉电话等内容；向社会公布服务受理及投诉电话", "不得要求用户购买其指定的产品或者接受其提供的服务", "对供应范围内的燃气用户进行技术指导", "法律、法规关于燃气经营企业用户服务的其他规定"]⟩
theorem rule_a17f0c8551a5_16 (e : Evidence) :
    confirmed check_a17f0c8551a5_16 e = true ↔ e.sameCase = true ∧ e.common check_a17f0c8551a5_16.head = .yes ∧
      (∃ s ∈ check_a17f0c8551a5_16.items, matched check_a17f0c8551a5_16 e s = true) ∧
      (requiresAll check_a17f0c8551a5_16.mode = true → ∀ s ∈ check_a17f0c8551a5_16.items, accounted check_a17f0c8551a5_16 e s = true) :=
  confirmed_iff check_a17f0c8551a5_16 e
set_option maxRecDepth 4096 in
example : tests check_a17f0c8551a5_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第十七条（节选）　瓶装燃气经营企业除遵守本条例第十五条、第十六条的规定外，还应当遵守以下规定：（一）向用户提供符合规定的气瓶、气质以及气量；不得违规向餐饮企业配送工业丙烷、醇基燃料、生物质燃油等工业燃料；（二）按照规定涂敷气瓶颜色标志，并按照国家有关规定，将气瓶送检验机构进行检验；（三）充装的气瓶应当经检验合格，且未超过报废期限；（四）按照有关标准和规范充装、存放、运送气瓶，如实记录气瓶进出站时间；（五）建立健全气瓶充装、储运、销售、检验等环节的安全信息追溯系统；（六）不得向地下室、半地下室或者高层民用建筑供应瓶装燃气。
连续编号分项核对·逐项要求的履行记录
-/
def check_a17f0c8551a5_17 : Rule :=
  ⟨"瓶装燃气经营企业除遵守本条例第十五条、第十六条的规定外，还应当遵守以下规定：", .duty, ["向用户提供符合规定的气瓶、气质以及气量；不得违规向餐饮企业配送工业丙烷、醇基燃料、生物质燃油等工业燃料", "按照规定涂敷气瓶颜色标志，并按照国家有关规定，将气瓶送检验机构进行检验", "充装的气瓶应当经检验合格，且未超过报废期限", "按照有关标准和规范充装、存放、运送气瓶，如实记录气瓶进出站时间", "建立健全气瓶充装、储运、销售、检验等环节的安全信息追溯系统", "不得向地下室、半地下室或者高层民用建筑供应瓶装燃气"]⟩
theorem rule_a17f0c8551a5_17 (e : Evidence) :
    confirmed check_a17f0c8551a5_17 e = true ↔ e.sameCase = true ∧ e.common check_a17f0c8551a5_17.head = .yes ∧
      (∃ s ∈ check_a17f0c8551a5_17.items, matched check_a17f0c8551a5_17 e s = true) ∧
      (requiresAll check_a17f0c8551a5_17.mode = true → ∀ s ∈ check_a17f0c8551a5_17.items, accounted check_a17f0c8551a5_17 e s = true) :=
  confirmed_iff check_a17f0c8551a5_17 e
set_option maxRecDepth 4096 in
example : tests check_a17f0c8551a5_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第八条（节选）　接受备案机关审查发现规范性文件有下列问题之一的，应当依法作出撤销或者限期修改的决定：（一）与法律、法规、规章相抵触的；（二）越权设定行政处罚、行政强制、行政审批和行政收费的；（三）不符合法定程序的。
连续编号分项核对·择一事由的触发
-/
def check_ad31adc68c0c_8 : Rule :=
  ⟨"接受备案机关审查发现规范性文件有下列问题之一的，应当依法作出撤销或者限期修改的决定：", .reason, ["与法律、法规、规章相抵触的", "越权设定行政处罚、行政强制、行政审批和行政收费的", "不符合法定程序的"]⟩
theorem rule_ad31adc68c0c_8 (e : Evidence) :
    confirmed check_ad31adc68c0c_8 e = true ↔ e.sameCase = true ∧ e.common check_ad31adc68c0c_8.head = .yes ∧
      (∃ s ∈ check_ad31adc68c0c_8.items, matched check_ad31adc68c0c_8 e s = true) ∧
      (requiresAll check_ad31adc68c0c_8.mode = true → ∀ s ∈ check_ad31adc68c0c_8.items, accounted check_ad31adc68c0c_8 e s = true) :=
  confirmed_iff check_ad31adc68c0c_8 e
set_option maxRecDepth 4096 in
example : tests check_ad31adc68c0c_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
