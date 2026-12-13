import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四十条（节选）　工资集体协商和签订工资协议发生的争议包括：（一）对协商代表资格的争议；（二）对劳动报酬、工作时间等劳动标准的争议；（三）对工资集体协商和工资协议签订程序的争议；（四）在工资集体协商和工资协议签订过程中发生的其他争议。
连续编号分项核对·列举事项的分项归属
-/
def check_6678eb062d16_40 : Rule :=
  ⟨"工资集体协商和签订工资协议发生的争议包括：", .candidate, ["对协商代表资格的争议", "对劳动报酬、工作时间等劳动标准的争议", "对工资集体协商和工资协议签订程序的争议", "在工资集体协商和工资协议签订过程中发生的其他争议"]⟩
theorem rule_6678eb062d16_40 (e : Evidence) :
    confirmed check_6678eb062d16_40 e = true ↔ e.sameCase = true ∧ e.common check_6678eb062d16_40.head = .yes ∧
      (∃ s ∈ check_6678eb062d16_40.items, matched check_6678eb062d16_40 e s = true) ∧
      (requiresAll check_6678eb062d16_40.mode = true → ∀ s ∈ check_6678eb062d16_40.items, accounted check_6678eb062d16_40 e s = true) :=
  confirmed_iff check_6678eb062d16_40 e
set_option maxRecDepth 4096 in
example : tests check_6678eb062d16_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第十八条（节选）　从事公共汽车经营的企业，应当具备下列条件，并依法取得道路运输经营许可证：（一）具有企业法人资格；（二）有符合营运要求的车辆、设施、资金；（三）有与营运业务相适应的驾驶人员、管理人员和其他专业人员；（四）有完善的经营方案、健全的安全管理制度和服务质量保障措施；（五）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_2d1b19d5a5cd_18 : Rule :=
  ⟨"从事公共汽车经营的企业，应当具备下列条件，并依法取得道路运输经营许可证：", .duty, ["具有企业法人资格", "有符合营运要求的车辆、设施、资金", "有与营运业务相适应的驾驶人员、管理人员和其他专业人员", "有完善的经营方案、健全的安全管理制度和服务质量保障措施", "法律、法规规定的其他条件"]⟩
theorem rule_2d1b19d5a5cd_18 (e : Evidence) :
    confirmed check_2d1b19d5a5cd_18 e = true ↔ e.sameCase = true ∧ e.common check_2d1b19d5a5cd_18.head = .yes ∧
      (∃ s ∈ check_2d1b19d5a5cd_18.items, matched check_2d1b19d5a5cd_18 e s = true) ∧
      (requiresAll check_2d1b19d5a5cd_18.mode = true → ∀ s ∈ check_2d1b19d5a5cd_18.items, accounted check_2d1b19d5a5cd_18 e s = true) :=
  confirmed_iff check_2d1b19d5a5cd_18 e
set_option maxRecDepth 4096 in
example : tests check_2d1b19d5a5cd_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第十三条（节选）　客运出租汽车驾驶员应当具备下列条件，并申请领取运输管理机构核发的出租汽车驾驶员资格证：（一）年龄在六十周岁以下，初中毕业以上文化程度，身体健康；（二）有相应的机动车驾驶证；（三）有三年以上驾龄，并安全行车，无重大以上交通责任事故记录；（四）经出租汽车运营业务考试合格；（五）被吊销出租汽车驾驶员资格证的驾驶员，从吊销之日起已经满五年。
连续编号分项核对·列举事项的分项归属
-/
def check_75b813b18933_13 : Rule :=
  ⟨"客运出租汽车驾驶员应当具备下列条件，并申请领取运输管理机构核发的出租汽车驾驶员资格证：", .candidate, ["年龄在六十周岁以下，初中毕业以上文化程度，身体健康", "有相应的机动车驾驶证", "有三年以上驾龄，并安全行车，无重大以上交通责任事故记录", "经出租汽车运营业务考试合格", "被吊销出租汽车驾驶员资格证的驾驶员，从吊销之日起已经满五年"]⟩
theorem rule_75b813b18933_13 (e : Evidence) :
    confirmed check_75b813b18933_13 e = true ↔ e.sameCase = true ∧ e.common check_75b813b18933_13.head = .yes ∧
      (∃ s ∈ check_75b813b18933_13.items, matched check_75b813b18933_13 e s = true) ∧
      (requiresAll check_75b813b18933_13.mode = true → ∀ s ∈ check_75b813b18933_13.items, accounted check_75b813b18933_13 e s = true) :=
  confirmed_iff check_75b813b18933_13 e
set_option maxRecDepth 4096 in
example : tests check_75b813b18933_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第六条（节选）　人大常委会对司法机关的以下工作实施监督：（一）遵守和执行宪法、法律、法规和上级以及本级人民代表大会及其常务委员会的决议、决定情况；（二）制定和发布规范性文件的情况；（三）办理本级人民代表大会及其常务委员会交办的议案和建议、批评、意见的情况；（四）依法办案，惩处违法犯罪，保护公民、法人和其他组织合法权益的情况；（五）实行执法责任制和错案责任追究制的情况；（六）由本级人民代表大会及其常务委员会选举产生或者任命的司法机关工作人员履行职责的情况；（七）办理公民、法人和其他组织申诉、控告、检举的情况；（八）依法应当由人大常委会监督的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1a3fe46da0c2_6 : Rule :=
  ⟨"人大常委会对司法机关的以下工作实施监督：", .candidate, ["遵守和执行宪法、法律、法规和上级以及本级人民代表大会及其常务委员会的决议、决定情况", "制定和发布规范性文件的情况", "办理本级人民代表大会及其常务委员会交办的议案和建议、批评、意见的情况", "依法办案，惩处违法犯罪，保护公民、法人和其他组织合法权益的情况", "实行执法责任制和错案责任追究制的情况", "由本级人民代表大会及其常务委员会选举产生或者任命的司法机关工作人员履行职责的情况", "办理公民、法人和其他组织申诉、控告、检举的情况", "依法应当由人大常委会监督的其他事项"]⟩
theorem rule_1a3fe46da0c2_6 (e : Evidence) :
    confirmed check_1a3fe46da0c2_6 e = true ↔ e.sameCase = true ∧ e.common check_1a3fe46da0c2_6.head = .yes ∧
      (∃ s ∈ check_1a3fe46da0c2_6.items, matched check_1a3fe46da0c2_6 e s = true) ∧
      (requiresAll check_1a3fe46da0c2_6.mode = true → ∀ s ∈ check_1a3fe46da0c2_6.items, accounted check_1a3fe46da0c2_6 e s = true) :=
  confirmed_iff check_1a3fe46da0c2_6 e
set_option maxRecDepth 4096 in
example : tests check_1a3fe46da0c2_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十八条（节选）　对于下列案件，司法机关应当及时向同级人大常委会报告：（一）对本级人大代表采取限制人身自由措施或者进行刑事审判，依法应当报告的案件；（二）由本级人民代表大会及其常务委员会选举产生或者任命的国家工作人员的犯罪案件；（三）人大常委会认为应当报告的案件。
连续编号分项核对·列举事项的分项归属
-/
def check_1a3fe46da0c2_18 : Rule :=
  ⟨"对于下列案件，司法机关应当及时向同级人大常委会报告：", .candidate, ["对本级人大代表采取限制人身自由措施或者进行刑事审判，依法应当报告的案件", "由本级人民代表大会及其常务委员会选举产生或者任命的国家工作人员的犯罪案件", "人大常委会认为应当报告的案件"]⟩
theorem rule_1a3fe46da0c2_18 (e : Evidence) :
    confirmed check_1a3fe46da0c2_18 e = true ↔ e.sameCase = true ∧ e.common check_1a3fe46da0c2_18.head = .yes ∧
      (∃ s ∈ check_1a3fe46da0c2_18.items, matched check_1a3fe46da0c2_18 e s = true) ∧
      (requiresAll check_1a3fe46da0c2_18.mode = true → ∀ s ∈ check_1a3fe46da0c2_18.items, accounted check_1a3fe46da0c2_18 e s = true) :=
  confirmed_iff check_1a3fe46da0c2_18 e
set_option maxRecDepth 4096 in
example : tests check_1a3fe46da0c2_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十条（节选）　大厦、大楼和城、中心等大型建筑物（群）的通名按照省有关规定和下列规范命名：（一）高度、建筑面积符合规定标准的大型建筑物可以称为大厦，其他大型建筑物称为大楼、商厦；（二）占地面积符合规定标准并具有商业、商务办公、居住、金融或者娱乐等多功能的封闭或者半封闭式大型建筑群可以称为城；（三）占地面积、建筑面积符合规定标准并具有某一特定主导功能的非居住用途的大型建筑物（群）可以称为中心。
连续编号分项核对·列举事项的分项归属
-/
def check_38bfce2b8504_10 : Rule :=
  ⟨"大厦、大楼和城、中心等大型建筑物（群）的通名按照省有关规定和下列规范命名：", .candidate, ["高度、建筑面积符合规定标准的大型建筑物可以称为大厦，其他大型建筑物称为大楼、商厦", "占地面积符合规定标准并具有商业、商务办公、居住、金融或者娱乐等多功能的封闭或者半封闭式大型建筑群可以称为城", "占地面积、建筑面积符合规定标准并具有某一特定主导功能的非居住用途的大型建筑物（群）可以称为中心"]⟩
theorem rule_38bfce2b8504_10 (e : Evidence) :
    confirmed check_38bfce2b8504_10 e = true ↔ e.sameCase = true ∧ e.common check_38bfce2b8504_10.head = .yes ∧
      (∃ s ∈ check_38bfce2b8504_10.items, matched check_38bfce2b8504_10 e s = true) ∧
      (requiresAll check_38bfce2b8504_10.mode = true → ∀ s ∈ check_38bfce2b8504_10.items, accounted check_38bfce2b8504_10 e s = true) :=
  confirmed_iff check_38bfce2b8504_10 e
set_option maxRecDepth 4096 in
example : tests check_38bfce2b8504_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第十一条（节选）　下列区域和重要建筑物、构筑物需要设置景观照明设施的，由市、县级市城市照明主管部门会同财政等部门，根据城市照明专项规划提出意见，报本级人民政府确定并公布：（一）城市主要道路、主要桥梁、景观河道以及两侧重要建筑物、构筑物；（二）重要公园、风景名胜区以及周边重要建筑物、构筑物；（三）机场、车站、港口、高速公路出入口以及周边重要建筑物、构筑物。
连续编号分项核对·列举事项的分项归属
-/
def check_40e31bcb6950_11 : Rule :=
  ⟨"下列区域和重要建筑物、构筑物需要设置景观照明设施的，由市、县级市城市照明主管部门会同财政等部门，根据城市照明专项规划提出意见，报本级人民政府确定并公布：", .candidate, ["城市主要道路、主要桥梁、景观河道以及两侧重要建筑物、构筑物", "重要公园、风景名胜区以及周边重要建筑物、构筑物", "机场、车站、港口、高速公路出入口以及周边重要建筑物、构筑物"]⟩
theorem rule_40e31bcb6950_11 (e : Evidence) :
    confirmed check_40e31bcb6950_11 e = true ↔ e.sameCase = true ∧ e.common check_40e31bcb6950_11.head = .yes ∧
      (∃ s ∈ check_40e31bcb6950_11.items, matched check_40e31bcb6950_11 e s = true) ∧
      (requiresAll check_40e31bcb6950_11.mode = true → ∀ s ∈ check_40e31bcb6950_11.items, accounted check_40e31bcb6950_11 e s = true) :=
  confirmed_iff check_40e31bcb6950_11 e
set_option maxRecDepth 4096 in
example : tests check_40e31bcb6950_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第二十九条（节选）　任何单位和个人不得有下列损坏城市绿化及其设施的行为：（一）在城市绿化规划范围内非法开山采石、毁林种植、围湖造田、放牧狩猎、建坟立碑；（二）掘挖、损毁、偷盗花木，或者损毁树木支架、花箱、绿化护栏等绿化设施；（三）在树木上钉钉或者擅自缠绕绳索、架设电线电缆和照明设施；（四）在绿地内擅自采花摘果、采折种条、挖采中草药及野生种苗；（五）在绿地内堆放杂物或者擅自搭建建筑物、构筑物，围圈树木、立杆竖牌、设置广告设施；（六）擅自在城市公共绿地范围内开设商业、服务摊点；（七）向城市绿地内倾倒生活垃圾、建筑垃圾、有害废水等废弃物；（八）擅自在绿地内举办展览、宣传、演出、影视剧拍摄、商业摄影活动；（九）其他损坏城市绿化及其配套设施的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_de93a6ce8d7a_29 : Rule :=
  ⟨"任何单位和个人不得有下列损坏城市绿化及其设施的行为：", .prohibited, ["在城市绿化规划范围内非法开山采石、毁林种植、围湖造田、放牧狩猎、建坟立碑", "掘挖、损毁、偷盗花木，或者损毁树木支架、花箱、绿化护栏等绿化设施", "在树木上钉钉或者擅自缠绕绳索、架设电线电缆和照明设施", "在绿地内擅自采花摘果、采折种条、挖采中草药及野生种苗", "在绿地内堆放杂物或者擅自搭建建筑物、构筑物，围圈树木、立杆竖牌、设置广告设施", "擅自在城市公共绿地范围内开设商业、服务摊点", "向城市绿地内倾倒生活垃圾、建筑垃圾、有害废水等废弃物", "擅自在绿地内举办展览、宣传、演出、影视剧拍摄、商业摄影活动", "其他损坏城市绿化及其配套设施的行为"]⟩
theorem rule_de93a6ce8d7a_29 (e : Evidence) :
    confirmed check_de93a6ce8d7a_29 e = true ↔ e.sameCase = true ∧ e.common check_de93a6ce8d7a_29.head = .yes ∧
      (∃ s ∈ check_de93a6ce8d7a_29.items, matched check_de93a6ce8d7a_29 e s = true) ∧
      (requiresAll check_de93a6ce8d7a_29.mode = true → ∀ s ∈ check_de93a6ce8d7a_29.items, accounted check_de93a6ce8d7a_29 e s = true) :=
  confirmed_iff check_de93a6ce8d7a_29 e
set_option maxRecDepth 4096 in
example : tests check_de93a6ce8d7a_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五条（节选）　公安机关承担见义勇为人员奖励和保护工作的下列职责：（一）受理见义勇为人员的举荐、申报，进行调查、核实和确认；（二）协调落实见义勇为人员的奖励和保护措施；（三）协调处理见义勇为人员权益保护的投诉、举报；（四）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_58f8394d5e5b_5 : Rule :=
  ⟨"公安机关承担见义勇为人员奖励和保护工作的下列职责：", .role, ["受理见义勇为人员的举荐、申报，进行调查、核实和确认", "协调落实见义勇为人员的奖励和保护措施", "协调处理见义勇为人员权益保护的投诉、举报", "法律、法规规定的其他职责"]⟩
theorem rule_58f8394d5e5b_5 (e : Evidence) :
    confirmed check_58f8394d5e5b_5 e = true ↔ e.sameCase = true ∧ e.common check_58f8394d5e5b_5.head = .yes ∧
      (∃ s ∈ check_58f8394d5e5b_5.items, matched check_58f8394d5e5b_5 e s = true) ∧
      (requiresAll check_58f8394d5e5b_5.mode = true → ∀ s ∈ check_58f8394d5e5b_5.items, accounted check_58f8394d5e5b_5 e s = true) :=
  confirmed_iff check_58f8394d5e5b_5 e
set_option maxRecDepth 4096 in
example : tests check_58f8394d5e5b_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第七条（节选）　依法设立的见义勇为基金会应当按照相关法律、法规和章程规定，在公安机关的业务指导下，做好见义勇为人员奖励和保护的下列工作：（一）褒扬奖励见义勇为人员；（二）保护见义勇为人员相关权益；（三）慰问见义勇为伤残人员和死亡人员遗属等；（四）帮扶生活困难的见义勇为人员家庭；（五）宣传见义勇为；（六）基金会章程规定的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_58f8394d5e5b_7 : Rule :=
  ⟨"依法设立的见义勇为基金会应当按照相关法律、法规和章程规定，在公安机关的业务指导下，做好见义勇为人员奖励和保护的下列工作：", .candidate, ["褒扬奖励见义勇为人员", "保护见义勇为人员相关权益", "慰问见义勇为伤残人员和死亡人员遗属等", "帮扶生活困难的见义勇为人员家庭", "宣传见义勇为", "基金会章程规定的其他工作"]⟩
theorem rule_58f8394d5e5b_7 (e : Evidence) :
    confirmed check_58f8394d5e5b_7 e = true ↔ e.sameCase = true ∧ e.common check_58f8394d5e5b_7.head = .yes ∧
      (∃ s ∈ check_58f8394d5e5b_7.items, matched check_58f8394d5e5b_7 e s = true) ∧
      (requiresAll check_58f8394d5e5b_7.mode = true → ∀ s ∈ check_58f8394d5e5b_7.items, accounted check_58f8394d5e5b_7 e s = true) :=
  confirmed_iff check_58f8394d5e5b_7 e
set_option maxRecDepth 4096 in
example : tests check_58f8394d5e5b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十四条（节选）　民政、财政、人力资源和社会保障等部门应当按照下列规定，对见义勇为死亡人员的遗属给予抚恤或者补助：（一）属于烈士的，按照《烈士褒扬条例》给予相应待遇；（二）属于因公牺牲情形的，按照《军人抚恤优待条例》给予相应抚恤；（三）属于视同工伤情形的，按照《工伤保险条例》给予一次性工亡补助金，同时按照规定由当地财政部门安排、民政部门发放遗属特别补助金。
连续编号分项核对·列举事项的分项归属
-/
def check_58f8394d5e5b_34 : Rule :=
  ⟨"民政、财政、人力资源和社会保障等部门应当按照下列规定，对见义勇为死亡人员的遗属给予抚恤或者补助：", .candidate, ["属于烈士的，按照《烈士褒扬条例》给予相应待遇", "属于因公牺牲情形的，按照《军人抚恤优待条例》给予相应抚恤", "属于视同工伤情形的，按照《工伤保险条例》给予一次性工亡补助金，同时按照规定由当地财政部门安排、民政部门发放遗属特别补助金"]⟩
theorem rule_58f8394d5e5b_34 (e : Evidence) :
    confirmed check_58f8394d5e5b_34 e = true ↔ e.sameCase = true ∧ e.common check_58f8394d5e5b_34.head = .yes ∧
      (∃ s ∈ check_58f8394d5e5b_34.items, matched check_58f8394d5e5b_34 e s = true) ∧
      (requiresAll check_58f8394d5e5b_34.mode = true → ∀ s ∈ check_58f8394d5e5b_34.items, accounted check_58f8394d5e5b_34 e s = true) :=
  confirmed_iff check_58f8394d5e5b_34 e
set_option maxRecDepth 4096 in
example : tests check_58f8394d5e5b_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十一条（节选）　见义勇为基金用于下列事项：（一）见义勇为人员的奖励、抚恤和慰问；（二）见义勇为死亡人员遗属和伤残人员的生活困难补助；（三）见义勇为人员的医疗、保险费用补贴；（四）见义勇为人员伤残等级评定、劳动能力鉴定；（五）见义勇为宣传；（六）按照规定可以支付的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_58f8394d5e5b_51 : Rule :=
  ⟨"见义勇为基金用于下列事项：", .candidate, ["见义勇为人员的奖励、抚恤和慰问", "见义勇为死亡人员遗属和伤残人员的生活困难补助", "见义勇为人员的医疗、保险费用补贴", "见义勇为人员伤残等级评定、劳动能力鉴定", "见义勇为宣传", "按照规定可以支付的其他事项"]⟩
theorem rule_58f8394d5e5b_51 (e : Evidence) :
    confirmed check_58f8394d5e5b_51 e = true ↔ e.sameCase = true ∧ e.common check_58f8394d5e5b_51.head = .yes ∧
      (∃ s ∈ check_58f8394d5e5b_51.items, matched check_58f8394d5e5b_51 e s = true) ∧
      (requiresAll check_58f8394d5e5b_51.mode = true → ∀ s ∈ check_58f8394d5e5b_51.items, accounted check_58f8394d5e5b_51 e s = true) :=
  confirmed_iff check_58f8394d5e5b_51 e
set_option maxRecDepth 4096 in
example : tests check_58f8394d5e5b_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第九条（节选）　对在下列方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励：（一）改善安全生产条件；（二）防止和减少生产安全事故；（三）参加抢险救护；（四）研究和推广安全生产科学技术与先进管理经验；（五）依法应当予以表彰、奖励的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_3f1138a69e6d_9 : Rule :=
  ⟨"对在下列方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励：", .candidate, ["改善安全生产条件", "防止和减少生产安全事故", "参加抢险救护", "研究和推广安全生产科学技术与先进管理经验", "依法应当予以表彰、奖励的其他情形"]⟩
theorem rule_3f1138a69e6d_9 (e : Evidence) :
    confirmed check_3f1138a69e6d_9 e = true ↔ e.sameCase = true ∧ e.common check_3f1138a69e6d_9.head = .yes ∧
      (∃ s ∈ check_3f1138a69e6d_9.items, matched check_3f1138a69e6d_9 e s = true) ∧
      (requiresAll check_3f1138a69e6d_9.mode = true → ∀ s ∈ check_3f1138a69e6d_9.items, accounted check_3f1138a69e6d_9 e s = true) :=
  confirmed_iff check_3f1138a69e6d_9 e
set_option maxRecDepth 4096 in
example : tests check_3f1138a69e6d_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第三十条（节选）　生产经营单位从业人员享有下列与安全生产相关的权利：（一）与生产经营单位依法签订劳动合同，载明有关保障劳动安全、防止职业危害、参加工伤保险等事项；（二）享有工作所需的符合国家标准或者行业标准的安全工作环境、设施和劳动防护用品；（三）参加安全生产教育和培训，掌握工作岗位所必需的安全生产技能；（四）了解作业场所、工作岗位存在的危险因素、防范措施以及事故应急措施；（五）对本单位安全生产提出建议，对存在的问题提出批评、检举和控告；（六）发现直接危及人身安全的紧急情况，停止作业或者采取可能的应急措施后撤离作业现场；（七）拒绝违章指挥或者强令冒险作业；（八）因生产安全事故受到伤害的，除依法享有工伤保险待遇外，依照有关法律可以获得其他民事赔偿的，有权提出赔偿要求；（九）因接触职业危害因素接受符合国家有关规定的职业健康检查；（十）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_3f1138a69e6d_30 : Rule :=
  ⟨"生产经营单位从业人员享有下列与安全生产相关的权利：", .candidate, ["与生产经营单位依法签订劳动合同，载明有关保障劳动安全、防止职业危害、参加工伤保险等事项", "享有工作所需的符合国家标准或者行业标准的安全工作环境、设施和劳动防护用品", "参加安全生产教育和培训，掌握工作岗位所必需的安全生产技能", "了解作业场所、工作岗位存在的危险因素、防范措施以及事故应急措施", "对本单位安全生产提出建议，对存在的问题提出批评、检举和控告", "发现直接危及人身安全的紧急情况，停止作业或者采取可能的应急措施后撤离作业现场", "拒绝违章指挥或者强令冒险作业", "因生产安全事故受到伤害的，除依法享有工伤保险待遇外，依照有关法律可以获得其他民事赔偿的，有权提出赔偿要求", "因接触职业危害因素接受符合国家有关规定的职业健康检查", "法律、法规规定的其他权利"]⟩
theorem rule_3f1138a69e6d_30 (e : Evidence) :
    confirmed check_3f1138a69e6d_30 e = true ↔ e.sameCase = true ∧ e.common check_3f1138a69e6d_30.head = .yes ∧
      (∃ s ∈ check_3f1138a69e6d_30.items, matched check_3f1138a69e6d_30 e s = true) ∧
      (requiresAll check_3f1138a69e6d_30.mode = true → ∀ s ∈ check_3f1138a69e6d_30.items, accounted check_3f1138a69e6d_30 e s = true) :=
  confirmed_iff check_3f1138a69e6d_30 e
set_option maxRecDepth 4096 in
example : tests check_3f1138a69e6d_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第七十四条（节选）　生产安全事故发生单位按照下列情形确定：（一）生产安全事故造成本单位人员伤亡或者直接经济损失的，本单位是事故发生单位；（二）生产安全事故造成非本单位人员伤亡或者直接经济损失的，负责生产管理和指挥的单位是事故发生单位；（三）承包单位发生生产安全事故的，以承包单位与发包单位履行安全生产管理职责的情况确定事故发生单位；（四）其他单位对生产安全事故发生负有责任的，负有责任的单位是事故发生单位。
连续编号分项核对·列举事项的分项归属
-/
def check_3f1138a69e6d_74 : Rule :=
  ⟨"生产安全事故发生单位按照下列情形确定：", .candidate, ["生产安全事故造成本单位人员伤亡或者直接经济损失的，本单位是事故发生单位", "生产安全事故造成非本单位人员伤亡或者直接经济损失的，负责生产管理和指挥的单位是事故发生单位", "承包单位发生生产安全事故的，以承包单位与发包单位履行安全生产管理职责的情况确定事故发生单位", "其他单位对生产安全事故发生负有责任的，负有责任的单位是事故发生单位"]⟩
theorem rule_3f1138a69e6d_74 (e : Evidence) :
    confirmed check_3f1138a69e6d_74 e = true ↔ e.sameCase = true ∧ e.common check_3f1138a69e6d_74.head = .yes ∧
      (∃ s ∈ check_3f1138a69e6d_74.items, matched check_3f1138a69e6d_74 e s = true) ∧
      (requiresAll check_3f1138a69e6d_74.mode = true → ∀ s ∈ check_3f1138a69e6d_74.items, accounted check_3f1138a69e6d_74 e s = true) :=
  confirmed_iff check_3f1138a69e6d_74 e
set_option maxRecDepth 4096 in
example : tests check_3f1138a69e6d_74 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第十一条（节选）　工会依法对用人单位遵守劳动法律、法规的下列情况进行监督：（一）遵守集体合同和工资集体协议的情况；（二）遵守国家有关订立、履行、变更、解除、终止和续订劳动合同规定的情况；（三）遵守工资支付形式和发放时间、加班工资、最低工资标准等有关工资报酬规定的情况；（四）遵守工作时间、休息休假规定的情况；（五）遵守劳动保护、劳动安全、卫生和工作环境，职工伤亡事故和职业病防治以及危害处理规定的情况；（六）遵守劳动者养老、医疗、工伤、失业、生育等社会保险以及住房公积金和福利待遇规定的情况；（七）遵守女职工、未成年工和残疾职工保护规定的情况；（八）遵守劳动者平等就业规定的情况；（九）遵守职业、技能培训和考核规定的情况；（十）遵守劳动法律、法规其他规定的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_1537a836cdbf_11 : Rule :=
  ⟨"工会依法对用人单位遵守劳动法律、法规的下列情况进行监督：", .candidate, ["遵守集体合同和工资集体协议的情况", "遵守国家有关订立、履行、变更、解除、终止和续订劳动合同规定的情况", "遵守工资支付形式和发放时间、加班工资、最低工资标准等有关工资报酬规定的情况", "遵守工作时间、休息休假规定的情况", "遵守劳动保护、劳动安全、卫生和工作环境，职工伤亡事故和职业病防治以及危害处理规定的情况", "遵守劳动者养老、医疗、工伤、失业、生育等社会保险以及住房公积金和福利待遇规定的情况", "遵守女职工、未成年工和残疾职工保护规定的情况", "遵守劳动者平等就业规定的情况", "遵守职业、技能培训和考核规定的情况", "遵守劳动法律、法规其他规定的情况"]⟩
theorem rule_1537a836cdbf_11 (e : Evidence) :
    confirmed check_1537a836cdbf_11 e = true ↔ e.sameCase = true ∧ e.common check_1537a836cdbf_11.head = .yes ∧
      (∃ s ∈ check_1537a836cdbf_11.items, matched check_1537a836cdbf_11 e s = true) ∧
      (requiresAll check_1537a836cdbf_11.mode = true → ∀ s ∈ check_1537a836cdbf_11.items, accounted check_1537a836cdbf_11 e s = true) :=
  confirmed_iff check_1537a836cdbf_11 e
set_option maxRecDepth 4096 in
example : tests check_1537a836cdbf_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第十二条（节选）　对本级人民政府有关部门和下级人民政府的教育督导，包括下列事项：（一）贯彻执行党和国家的教育方针政策、法律、法规和重大决策部署，落实教育优先发展、高质量发展和依法治理情况；（二）坚持以人民为中心发展教育，制定和实施教育发展规划，统筹推进教育公平、教育质量提升和各级各类教育协调发展情况；（三）强化学前教育、特殊教育普惠发展，义务教育优质均衡发展，普通高中教育多样化发展，职业教育、高等教育、继续教育协同创新发展情况；（四）落实立德树人根本任务，树立正确的教育政绩观，推进新时代教育评价改革，纠正片面追求升学率倾向情况；（五）重视学校思想政治教育，加强共青团和少先队工作，坚持教育与生产劳动、社会实践相结合的情况；（六）重视学生身心健康发展，健全学校、家庭、社会协同育人机制情况；（七）教师队伍建设以及教师待遇保障等情况；（八）教育经费的投入、管理与使用以及保障、改善办学条件，完善覆盖全学段学生资助体系等情况；（九）落实减轻义务教育阶段学生作业负担和校外培训负担情况；（十）社会关注的教育热点难点问题解决情况、重大教育突发事件处置情况以及风险防控体系建设情况；（十一）法律、法规和国家教育政策规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a851c0dc8868_12 : Rule :=
  ⟨"对本级人民政府有关部门和下级人民政府的教育督导，包括下列事项：", .candidate, ["贯彻执行党和国家的教育方针政策、法律、法规和重大决策部署，落实教育优先发展、高质量发展和依法治理情况", "坚持以人民为中心发展教育，制定和实施教育发展规划，统筹推进教育公平、教育质量提升和各级各类教育协调发展情况", "强化学前教育、特殊教育普惠发展，义务教育优质均衡发展，普通高中教育多样化发展，职业教育、高等教育、继续教育协同创新发展情况", "落实立德树人根本任务，树立正确的教育政绩观，推进新时代教育评价改革，纠正片面追求升学率倾向情况", "重视学校思想政治教育，加强共青团和少先队工作，坚持教育与生产劳动、社会实践相结合的情况", "重视学生身心健康发展，健全学校、家庭、社会协同育人机制情况", "教师队伍建设以及教师待遇保障等情况", "教育经费的投入、管理与使用以及保障、改善办学条件，完善覆盖全学段学生资助体系等情况", "落实减轻义务教育阶段学生作业负担和校外培训负担情况", "社会关注的教育热点难点问题解决情况、重大教育突发事件处置情况以及风险防控体系建设情况", "法律、法规和国家教育政策规定的其他事项"]⟩
theorem rule_a851c0dc8868_12 (e : Evidence) :
    confirmed check_a851c0dc8868_12 e = true ↔ e.sameCase = true ∧ e.common check_a851c0dc8868_12.head = .yes ∧
      (∃ s ∈ check_a851c0dc8868_12.items, matched check_a851c0dc8868_12 e s = true) ∧
      (requiresAll check_a851c0dc8868_12.mode = true → ∀ s ∈ check_a851c0dc8868_12.items, accounted check_a851c0dc8868_12 e s = true) :=
  confirmed_iff check_a851c0dc8868_12 e
set_option maxRecDepth 4096 in
example : tests check_a851c0dc8868_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第十条（节选）　举报人享有下列权利：（一）举报人的姓名、工作单位、家庭地址以及举报行为和内容有受到严格保密的权利；（二）因举报受到打击报复的，有提出控告的权利；（三）举报有功人员有得到奖励的权利；（四）使用真实姓名举报的，有要求反馈处理情况的权利；（五）对受理举报的工作人员有申请回避的权利。
连续编号分项核对·列举事项的分项归属
-/
def check_814abf84965b_10 : Rule :=
  ⟨"举报人享有下列权利：", .candidate, ["举报人的姓名、工作单位、家庭地址以及举报行为和内容有受到严格保密的权利", "因举报受到打击报复的，有提出控告的权利", "举报有功人员有得到奖励的权利", "使用真实姓名举报的，有要求反馈处理情况的权利", "对受理举报的工作人员有申请回避的权利"]⟩
theorem rule_814abf84965b_10 (e : Evidence) :
    confirmed check_814abf84965b_10 e = true ↔ e.sameCase = true ∧ e.common check_814abf84965b_10.head = .yes ∧
      (∃ s ∈ check_814abf84965b_10.items, matched check_814abf84965b_10 e s = true) ∧
      (requiresAll check_814abf84965b_10.mode = true → ∀ s ∈ check_814abf84965b_10.items, accounted check_814abf84965b_10 e s = true) :=
  confirmed_iff check_814abf84965b_10 e
set_option maxRecDepth 4096 in
example : tests check_814abf84965b_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第二十七条（节选）　按照供用气合同约定，有下列不符合安全用气条件的，燃气经营企业不得供气：（一）燃气储存或者用气场所不符合安全用气条件的；（二）燃气燃烧器具或者燃气用具连接管、气瓶调压器等配件不符合安全用气条件的；（三）应当安装燃气泄漏安全保护装置而未安装或者已经安装但不能正常工作的。
连续编号分项核对·列举禁令的行为命中
-/
def check_4034f05c8b82_27 : Rule :=
  ⟨"按照供用气合同约定，有下列不符合安全用气条件的，燃气经营企业不得供气：", .prohibited, ["燃气储存或者用气场所不符合安全用气条件的", "燃气燃烧器具或者燃气用具连接管、气瓶调压器等配件不符合安全用气条件的", "应当安装燃气泄漏安全保护装置而未安装或者已经安装但不能正常工作的"]⟩
theorem rule_4034f05c8b82_27 (e : Evidence) :
    confirmed check_4034f05c8b82_27 e = true ↔ e.sameCase = true ∧ e.common check_4034f05c8b82_27.head = .yes ∧
      (∃ s ∈ check_4034f05c8b82_27.items, matched check_4034f05c8b82_27 e s = true) ∧
      (requiresAll check_4034f05c8b82_27.mode = true → ∀ s ∈ check_4034f05c8b82_27.items, accounted check_4034f05c8b82_27 e s = true) :=
  confirmed_iff check_4034f05c8b82_27 e
set_option maxRecDepth 4096 in
example : tests check_4034f05c8b82_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
