import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第二十三条（节选）　职工基本养老保险个人账户基金由下列各项构成：（一）职工个人缴费的全部；（二）用人单位缴纳的基本养老保险费按规定划入部分；（三）利息和个人账户基金投资运营部分的收益；（四）其他应当计入的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_4f0a86bc985c_23 : Rule :=
  ⟨"职工基本养老保险个人账户基金由下列各项构成：", .candidate, ["职工个人缴费的全部", "用人单位缴纳的基本养老保险费按规定划入部分", "利息和个人账户基金投资运营部分的收益", "其他应当计入的资金"]⟩
theorem rule_4f0a86bc985c_23 (e : Evidence) :
    confirmed check_4f0a86bc985c_23 e = true ↔ e.sameCase = true ∧ e.common check_4f0a86bc985c_23.head = .yes ∧
      (∃ s ∈ check_4f0a86bc985c_23.items, matched check_4f0a86bc985c_23 e s = true) ∧
      (requiresAll check_4f0a86bc985c_23.mode = true → ∀ s ∈ check_4f0a86bc985c_23.items, accounted check_4f0a86bc985c_23 e s = true) :=
  confirmed_iff check_4f0a86bc985c_23 e
set_option maxRecDepth 4096 in
example : tests check_4f0a86bc985c_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十八条（节选）　市、县（市）、区人力资源社会保障行政部门对下列事项实施监督检查：（一）用人单位招工备案情况；（二）用人单位劳动合同签订情况；（三）用人单位职工名册；（四）用人单位工时制度和工作时间记录台账；（五）用人单位工资发放和社会保险费缴纳情况；（六）人力资源中介服务活动；（七）法律、法规规定的其他劳动用工事项。
连续编号分项核对·列举事项的分项归属
-/
def check_2dff372d98cb_38 : Rule :=
  ⟨"市、县（市）、区人力资源社会保障行政部门对下列事项实施监督检查：", .candidate, ["用人单位招工备案情况", "用人单位劳动合同签订情况", "用人单位职工名册", "用人单位工时制度和工作时间记录台账", "用人单位工资发放和社会保险费缴纳情况", "人力资源中介服务活动", "法律、法规规定的其他劳动用工事项"]⟩
theorem rule_2dff372d98cb_38 (e : Evidence) :
    confirmed check_2dff372d98cb_38 e = true ↔ e.sameCase = true ∧ e.common check_2dff372d98cb_38.head = .yes ∧
      (∃ s ∈ check_2dff372d98cb_38.items, matched check_2dff372d98cb_38 e s = true) ∧
      (requiresAll check_2dff372d98cb_38.mode = true → ∀ s ∈ check_2dff372d98cb_38.items, accounted check_2dff372d98cb_38 e s = true) :=
  confirmed_iff check_2dff372d98cb_38 e
set_option maxRecDepth 4096 in
example : tests check_2dff372d98cb_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第七十三条（节选）　本条所指尚可采取改正措施消除对规划实施的影响的情形，须同时满足以下条件：（一）符合城乡规划确定的规划建设用地范围，且不影响近期建设规划和控制性详细规划实施；（二）不危害公共卫生、公共安全，不影响基础设施和公共服务设施正常运行；（三）不违反城乡规划确定的自然与历史文化资源保护要求；（四）不违反规划强制性内容和标准；（五）改正后符合城乡规划。
连续编号分项核对·列举事项的分项归属
-/
def check_61601bbe5521_73 : Rule :=
  ⟨"本条所指尚可采取改正措施消除对规划实施的影响的情形，须同时满足以下条件：", .candidate, ["符合城乡规划确定的规划建设用地范围，且不影响近期建设规划和控制性详细规划实施", "不危害公共卫生、公共安全，不影响基础设施和公共服务设施正常运行", "不违反城乡规划确定的自然与历史文化资源保护要求", "不违反规划强制性内容和标准", "改正后符合城乡规划"]⟩
theorem rule_61601bbe5521_73 (e : Evidence) :
    confirmed check_61601bbe5521_73 e = true ↔ e.sameCase = true ∧ e.common check_61601bbe5521_73.head = .yes ∧
      (∃ s ∈ check_61601bbe5521_73.items, matched check_61601bbe5521_73 e s = true) ∧
      (requiresAll check_61601bbe5521_73.mode = true → ∀ s ∈ check_61601bbe5521_73.items, accounted check_61601bbe5521_73 e s = true) :=
  confirmed_iff check_61601bbe5521_73 e
set_option maxRecDepth 4096 in
example : tests check_61601bbe5521_73 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十八条（节选）　使用城市公共供水的住宅物业区域内供水设施由业主和城市公共供水企业管理，其管理维护责任按下列规定划分：（一）注册水表在建筑物外的，注册水表以上供水设施及实行一户一表计量的注册水表表井由城市公共供水企业统一管理、养护维修、更新改造、安排使用；注册水表以下供水设施及未实行一户一表计量的注册水表表井由业主负责管理、维护；（二）注册水表在建筑物内的，建筑物外墙皮1.5米外供水设施由城市公共供水企业统一管理、养护维修、更新改造、安排使用；建筑物外墙皮1.5米内供水设施由业主共同负责管理、维护。
连续编号分项核对·列举事项的分项归属
-/
def check_9ce0e58db64b_18 : Rule :=
  ⟨"使用城市公共供水的住宅物业区域内供水设施由业主和城市公共供水企业管理，其管理维护责任按下列规定划分：", .candidate, ["注册水表在建筑物外的，注册水表以上供水设施及实行一户一表计量的注册水表表井由城市公共供水企业统一管理、养护维修、更新改造、安排使用；注册水表以下供水设施及未实行一户一表计量的注册水表表井由业主负责管理、维护", "注册水表在建筑物内的，建筑物外墙皮1.5米外供水设施由城市公共供水企业统一管理、养护维修、更新改造、安排使用；建筑物外墙皮1.5米内供水设施由业主共同负责管理、维护"]⟩
theorem rule_9ce0e58db64b_18 (e : Evidence) :
    confirmed check_9ce0e58db64b_18 e = true ↔ e.sameCase = true ∧ e.common check_9ce0e58db64b_18.head = .yes ∧
      (∃ s ∈ check_9ce0e58db64b_18.items, matched check_9ce0e58db64b_18 e s = true) ∧
      (requiresAll check_9ce0e58db64b_18.mode = true → ∀ s ∈ check_9ce0e58db64b_18.items, accounted check_9ce0e58db64b_18 e s = true) :=
  confirmed_iff check_9ce0e58db64b_18 e
set_option maxRecDepth 4096 in
example : tests check_9ce0e58db64b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十五条（节选）　绿地和绿地外树木的养护责任按照下列规定确定：（一）居住区以外的公园绿地、防护绿地、道路绿地及行道树，由市、县（市）、区城市园林绿化行政主管部门或者同级人民政府指定的部门负责；（二）单位附属绿地和树木、单位管界内的防护绿地，由该单位负责；（三）居住区内绿地，已实行物业管理的，由业主或者其委托的物业服务企业负责；未实行物业管理的，由其所在地的乡（镇）人民政府、街道办事处负责，县（市）、区财政应当给予适当补助；（四）临街单位、居住区、门店负责其门前自建绿化的养护。
连续编号分项核对·列举事项的分项归属
-/
def check_69f5f8104f3f_25 : Rule :=
  ⟨"绿地和绿地外树木的养护责任按照下列规定确定：", .candidate, ["居住区以外的公园绿地、防护绿地、道路绿地及行道树，由市、县（市）、区城市园林绿化行政主管部门或者同级人民政府指定的部门负责", "单位附属绿地和树木、单位管界内的防护绿地，由该单位负责", "居住区内绿地，已实行物业管理的，由业主或者其委托的物业服务企业负责；未实行物业管理的，由其所在地的乡（镇）人民政府、街道办事处负责，县（市）、区财政应当给予适当补助", "临街单位、居住区、门店负责其门前自建绿化的养护"]⟩
theorem rule_69f5f8104f3f_25 (e : Evidence) :
    confirmed check_69f5f8104f3f_25 e = true ↔ e.sameCase = true ∧ e.common check_69f5f8104f3f_25.head = .yes ∧
      (∃ s ∈ check_69f5f8104f3f_25.items, matched check_69f5f8104f3f_25 e s = true) ∧
      (requiresAll check_69f5f8104f3f_25.mode = true → ∀ s ∈ check_69f5f8104f3f_25.items, accounted check_69f5f8104f3f_25 e s = true) :=
  confirmed_iff check_69f5f8104f3f_25 e
set_option maxRecDepth 4096 in
example : tests check_69f5f8104f3f_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第四十条（节选）　砍伐、移植树木的审批权限按照下列规定执行：（一）在市区公园绿地（不含居住区内的公园绿地）、防护绿地及公共道路范围内的，由市城市园林绿化行政主管部门审批；（二）在市区单位、居住区内的，由区城市园林绿化行政主管部门审查同意，报市城市园林绿化行政主管部门审批；（三）在县（市）、上街区范围内的，由县（市）、上街区城市园林绿化行政主管部门审批；（四）移植古树名木的，应当按照国家有关规定执行。
连续编号分项核对·列举事项的分项归属
-/
def check_69f5f8104f3f_40 : Rule :=
  ⟨"砍伐、移植树木的审批权限按照下列规定执行：", .candidate, ["在市区公园绿地（不含居住区内的公园绿地）、防护绿地及公共道路范围内的，由市城市园林绿化行政主管部门审批", "在市区单位、居住区内的，由区城市园林绿化行政主管部门审查同意，报市城市园林绿化行政主管部门审批", "在县（市）、上街区范围内的，由县（市）、上街区城市园林绿化行政主管部门审批", "移植古树名木的，应当按照国家有关规定执行"]⟩
theorem rule_69f5f8104f3f_40 (e : Evidence) :
    confirmed check_69f5f8104f3f_40 e = true ↔ e.sameCase = true ∧ e.common check_69f5f8104f3f_40.head = .yes ∧
      (∃ s ∈ check_69f5f8104f3f_40.items, matched check_69f5f8104f3f_40 e s = true) ∧
      (requiresAll check_69f5f8104f3f_40.mode = true → ∀ s ∈ check_69f5f8104f3f_40.items, accounted check_69f5f8104f3f_40 e s = true) :=
  confirmed_iff check_69f5f8104f3f_40 e
set_option maxRecDepth 4096 in
example : tests check_69f5f8104f3f_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十三条（节选）　下列房地产不得设定抵押：（一）权属有争议的房地产；（二）用于教育、医疗等公共福利性质的房地产；（三）列入文物保护的建筑物和有重要纪念意义的建筑物；（四）司法机关、行政机关依法查封、扣押或以其他形式限制转移的房地产；（五）房地产开发企业对已经预售出的房地产；（六）在依法公告拆迁范围内的房地产；（七）已出租的公有住宅房屋；（八）占用或应分摊的国有土地使用权已设定抵押的在建房地产工程及建成的建筑物；（九）法律、法规规定不得抵押的其他房地产。
连续编号分项核对·列举禁令的行为命中
-/
def check_1f60d6f30c91_23 : Rule :=
  ⟨"下列房地产不得设定抵押：", .prohibited, ["权属有争议的房地产", "用于教育、医疗等公共福利性质的房地产", "列入文物保护的建筑物和有重要纪念意义的建筑物", "司法机关、行政机关依法查封、扣押或以其他形式限制转移的房地产", "房地产开发企业对已经预售出的房地产", "在依法公告拆迁范围内的房地产", "已出租的公有住宅房屋", "占用或应分摊的国有土地使用权已设定抵押的在建房地产工程及建成的建筑物", "法律、法规规定不得抵押的其他房地产"]⟩
theorem rule_1f60d6f30c91_23 (e : Evidence) :
    confirmed check_1f60d6f30c91_23 e = true ↔ e.sameCase = true ∧ e.common check_1f60d6f30c91_23.head = .yes ∧
      (∃ s ∈ check_1f60d6f30c91_23.items, matched check_1f60d6f30c91_23 e s = true) ∧
      (requiresAll check_1f60d6f30c91_23.mode = true → ∀ s ∈ check_1f60d6f30c91_23.items, accounted check_1f60d6f30c91_23 e s = true) :=
  confirmed_iff check_1f60d6f30c91_23 e
set_option maxRecDepth 4096 in
example : tests check_1f60d6f30c91_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第七条（节选）　市、县（市）、区有关部门和单位应当按照下列规定做好家庭教育促进工作：（一）精神文明建设工作机构将家庭教育工作纳入群众性精神文明创建活动和未成年人思想道德建设工作测评体系，在文明创建活动中，将家庭教育工作作为重要指标；（二）民政部门负责督促婚姻登记、收养登记、儿童福利、未成年人救助保护等机构开展家庭教育指导服务活动；（三）卫生健康部门负责组织协调相关部门共同做好三岁以下婴幼儿照护服务、医疗保健等机构的家庭教育指导管理工作。
连续编号分项核对·列举事项的分项归属
-/
def check_b447e5185fd3_7 : Rule :=
  ⟨"市、县（市）、区有关部门和单位应当按照下列规定做好家庭教育促进工作：", .candidate, ["精神文明建设工作机构将家庭教育工作纳入群众性精神文明创建活动和未成年人思想道德建设工作测评体系，在文明创建活动中，将家庭教育工作作为重要指标", "民政部门负责督促婚姻登记、收养登记、儿童福利、未成年人救助保护等机构开展家庭教育指导服务活动", "卫生健康部门负责组织协调相关部门共同做好三岁以下婴幼儿照护服务、医疗保健等机构的家庭教育指导管理工作"]⟩
theorem rule_b447e5185fd3_7 (e : Evidence) :
    confirmed check_b447e5185fd3_7 e = true ↔ e.sameCase = true ∧ e.common check_b447e5185fd3_7.head = .yes ∧
      (∃ s ∈ check_b447e5185fd3_7.items, matched check_b447e5185fd3_7 e s = true) ∧
      (requiresAll check_b447e5185fd3_7.mode = true → ∀ s ∈ check_b447e5185fd3_7.items, accounted check_b447e5185fd3_7 e s = true) :=
  confirmed_iff check_b447e5185fd3_7 e
set_option maxRecDepth 4096 in
example : tests check_b447e5185fd3_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第十八条（节选）　客运出租汽车除应符合公安部门对机动车辆的统一规定外，还应符合下列规定：（一）符合市人民政府规定的车型和使用年限；（二）车容整洁，车内卫生，设施完好；（三）车身外侧喷涂统一标准的企业名称、编号；（四）安装统一的营运标志牌；（五）车内设置防劫持装置；（六）在车身或车内明显部位贴挂租价标准、喷涂监督电话号码；（七）在车顶中央前部设置出租标志灯；（八）车内安装经法定检定机构检定合格的里程计价器和空车显示标志；（九）车内安装符合要求的通讯设备；（十）车窗不得为有色玻璃或粘贴太阳膜；（十一）车内张贴机动车污染物排放检测合格标志；（十二）客运出租汽车行业要求的其他规定。
连续编号分项核对·列举事项的分项归属
-/
def check_ab3eb89e0c19_18 : Rule :=
  ⟨"客运出租汽车除应符合公安部门对机动车辆的统一规定外，还应符合下列规定：", .candidate, ["符合市人民政府规定的车型和使用年限", "车容整洁，车内卫生，设施完好", "车身外侧喷涂统一标准的企业名称、编号", "安装统一的营运标志牌", "车内设置防劫持装置", "在车身或车内明显部位贴挂租价标准、喷涂监督电话号码", "在车顶中央前部设置出租标志灯", "车内安装经法定检定机构检定合格的里程计价器和空车显示标志", "车内安装符合要求的通讯设备", "车窗不得为有色玻璃或粘贴太阳膜", "车内张贴机动车污染物排放检测合格标志", "客运出租汽车行业要求的其他规定"]⟩
theorem rule_ab3eb89e0c19_18 (e : Evidence) :
    confirmed check_ab3eb89e0c19_18 e = true ↔ e.sameCase = true ∧ e.common check_ab3eb89e0c19_18.head = .yes ∧
      (∃ s ∈ check_ab3eb89e0c19_18.items, matched check_ab3eb89e0c19_18 e s = true) ∧
      (requiresAll check_ab3eb89e0c19_18.mode = true → ∀ s ∈ check_ab3eb89e0c19_18.items, accounted check_ab3eb89e0c19_18 e s = true) :=
  confirmed_iff check_ab3eb89e0c19_18 e
set_option maxRecDepth 4096 in
example : tests check_ab3eb89e0c19_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第十五条（节选）　禁止在嵩山历史建筑保护范围和建设控制地带内进行下列建设行为：（一）修建风格、高度、体量、色调等与文物及其环境不相协调的建筑物、构筑物；（二）安装产生强烈震动可能危及文物安全或污染文物及其环境的设施；（三）进行产生强烈震动可能危及文物安全的作业；（四）其他可能有损文物历史风貌或文物安全的工程建设行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_77057484193a_15 : Rule :=
  ⟨"禁止在嵩山历史建筑保护范围和建设控制地带内进行下列建设行为：", .prohibited, ["修建风格、高度、体量、色调等与文物及其环境不相协调的建筑物、构筑物", "安装产生强烈震动可能危及文物安全或污染文物及其环境的设施", "进行产生强烈震动可能危及文物安全的作业", "其他可能有损文物历史风貌或文物安全的工程建设行为"]⟩
theorem rule_77057484193a_15 (e : Evidence) :
    confirmed check_77057484193a_15 e = true ↔ e.sameCase = true ∧ e.common check_77057484193a_15.head = .yes ∧
      (∃ s ∈ check_77057484193a_15.items, matched check_77057484193a_15 e s = true) ∧
      (requiresAll check_77057484193a_15.mode = true → ∀ s ∈ check_77057484193a_15.items, accounted check_77057484193a_15 e s = true) :=
  confirmed_iff check_77057484193a_15 e
set_option maxRecDepth 4096 in
example : tests check_77057484193a_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第二条（节选）　本条例所称市政工程设施是指下列设施：（一）城市道路设施，包括城市道路规划红线范围内的车行道、人行道、路肩、路坡、路边沟、街头空地和广场、公共停车场等设施及其附属构筑物；（二）城市桥涵设施，包括河道桥梁、涵洞、立体交叉桥、过街人行桥、地下人行通道及其附属构筑物；（三）城市排水设施，包括公用的排水管道、明沟、暗渠、进水井、检查井、排水泵站、污水处理设施及其附属建筑物、构筑物；（四）城市防洪设施，包括河道、泄洪道、明渠、堤岸、河坝、闸门以及堤防安全保护范围内的附属设施；（五）城市道路照明设施，包括公共道路、广场、桥涵、河道、公共绿地等处的路灯及其附属设施。
连续编号分项核对·列举事项的分项归属
-/
def check_dacd27a390c5_2 : Rule :=
  ⟨"本条例所称市政工程设施是指下列设施：", .candidate, ["城市道路设施，包括城市道路规划红线范围内的车行道、人行道、路肩、路坡、路边沟、街头空地和广场、公共停车场等设施及其附属构筑物", "城市桥涵设施，包括河道桥梁、涵洞、立体交叉桥、过街人行桥、地下人行通道及其附属构筑物", "城市排水设施，包括公用的排水管道、明沟、暗渠、进水井、检查井、排水泵站、污水处理设施及其附属建筑物、构筑物", "城市防洪设施，包括河道、泄洪道、明渠、堤岸、河坝、闸门以及堤防安全保护范围内的附属设施", "城市道路照明设施，包括公共道路、广场、桥涵、河道、公共绿地等处的路灯及其附属设施"]⟩
theorem rule_dacd27a390c5_2 (e : Evidence) :
    confirmed check_dacd27a390c5_2 e = true ↔ e.sameCase = true ∧ e.common check_dacd27a390c5_2.head = .yes ∧
      (∃ s ∈ check_dacd27a390c5_2.items, matched check_dacd27a390c5_2 e s = true) ∧
      (requiresAll check_dacd27a390c5_2.mode = true → ∀ s ∈ check_dacd27a390c5_2.items, accounted check_dacd27a390c5_2 e s = true) :=
  confirmed_iff check_dacd27a390c5_2 e
set_option maxRecDepth 4096 in
example : tests check_dacd27a390c5_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第十三条（节选）　下列范围批准临时占用须严格控制：（一）车行道；（二）主、次干道的人行道和其他宽度不足三米的人行道；（三）广场、主次干道交叉口和铁路道口周围各五十米范围内；（四）公交车站周围十米范围内；（五）消防栓、测量标志、进水井、检查井、路灯线杆以及闸阀设施周围三米范围内。
连续编号分项核对·列举事项的分项归属
-/
def check_dacd27a390c5_13 : Rule :=
  ⟨"下列范围批准临时占用须严格控制：", .candidate, ["车行道", "主、次干道的人行道和其他宽度不足三米的人行道", "广场、主次干道交叉口和铁路道口周围各五十米范围内", "公交车站周围十米范围内", "消防栓、测量标志、进水井、检查井、路灯线杆以及闸阀设施周围三米范围内"]⟩
theorem rule_dacd27a390c5_13 (e : Evidence) :
    confirmed check_dacd27a390c5_13 e = true ↔ e.sameCase = true ∧ e.common check_dacd27a390c5_13.head = .yes ∧
      (∃ s ∈ check_dacd27a390c5_13.items, matched check_dacd27a390c5_13 e s = true) ∧
      (requiresAll check_dacd27a390c5_13.mode = true → ∀ s ∈ check_dacd27a390c5_13.items, accounted check_dacd27a390c5_13 e s = true) :=
  confirmed_iff check_dacd27a390c5_13 e
set_option maxRecDepth 4096 in
example : tests check_dacd27a390c5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第二十七条（节选）　施工人员享有下列权利：（一）接受安全生产、消防教育和培训；（二）知晓施工作业的危险和危害；（三）对施工作业的安全问题提出改进建议、批评、举报和投诉；（四）职业卫生与安全健康保障；（五）拒绝违章指挥和强令冒险作业；（六）在施工中发现有危及人身安全的紧急情况时，立即停止作业或者在采取必要的应急措施后撤离危险区域；（七）其他依法享有的权利。
连续编号分项核对·列举事项的分项归属
-/
def check_679eae8673c3_27 : Rule :=
  ⟨"施工人员享有下列权利：", .candidate, ["接受安全生产、消防教育和培训", "知晓施工作业的危险和危害", "对施工作业的安全问题提出改进建议、批评、举报和投诉", "职业卫生与安全健康保障", "拒绝违章指挥和强令冒险作业", "在施工中发现有危及人身安全的紧急情况时，立即停止作业或者在采取必要的应急措施后撤离危险区域", "其他依法享有的权利"]⟩
theorem rule_679eae8673c3_27 (e : Evidence) :
    confirmed check_679eae8673c3_27 e = true ↔ e.sameCase = true ∧ e.common check_679eae8673c3_27.head = .yes ∧
      (∃ s ∈ check_679eae8673c3_27.items, matched check_679eae8673c3_27 e s = true) ∧
      (requiresAll check_679eae8673c3_27.mode = true → ∀ s ∈ check_679eae8673c3_27.items, accounted check_679eae8673c3_27 e s = true) :=
  confirmed_iff check_679eae8673c3_27 e
set_option maxRecDepth 4096 in
example : tests check_679eae8673c3_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第五十条（节选）　本条例中下列用语的含义：（一）建筑主体，是指建筑实体的结构构造，包括屋盖、楼盖、梁、柱、支撑、墙体、连接接点和基础等；（二）承重结构，是指房屋的承重墙、梁、柱、楼板、基础结构或者剪力墙等构件；（三）建筑幕墙，是指由玻璃、石材等板材与支承结构体系组成的、相对于主体结构有一定位移能力或者自身有一定变形能力、不承担主体结构所受作用的围护墙体；（四）危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证安全的房屋。
连续编号分项核对·列举事项的分项归属
-/
def check_46296775661d_50 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["建筑主体，是指建筑实体的结构构造，包括屋盖、楼盖、梁、柱、支撑、墙体、连接接点和基础等", "承重结构，是指房屋的承重墙、梁、柱、楼板、基础结构或者剪力墙等构件", "建筑幕墙，是指由玻璃、石材等板材与支承结构体系组成的、相对于主体结构有一定位移能力或者自身有一定变形能力、不承担主体结构所受作用的围护墙体", "危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证安全的房屋"]⟩
theorem rule_46296775661d_50 (e : Evidence) :
    confirmed check_46296775661d_50 e = true ↔ e.sameCase = true ∧ e.common check_46296775661d_50.head = .yes ∧
      (∃ s ∈ check_46296775661d_50.items, matched check_46296775661d_50 e s = true) ∧
      (requiresAll check_46296775661d_50.mode = true → ∀ s ∈ check_46296775661d_50.items, accounted check_46296775661d_50 e s = true) :=
  confirmed_iff check_46296775661d_50 e
set_option maxRecDepth 4096 in
example : tests check_46296775661d_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第十三条（节选）　公民应当爱护环境，自觉践行下列行为：（一）增强环境保护意识，履行环境保护义务，参与生态文明建设，保护大气、水、土壤等环境；（二）减少废气、废水、固体废弃物等污染物排放，按照有关规定对垃圾分类投放；（三）不得露天焚烧秸秆、落叶、枯草等产生烟尘污染的物质；（四）不得在公共设施上涂写、刻画；（五）不得损坏园林绿化及其设施；（六）不得在禁止吸烟的场所吸烟；（七）不得随地吐痰、便溺；（八）不得乱扔果皮（核）、烟蒂、包装纸（袋、盒）、饮料罐（瓶、盒）、口香糖渣、废电池、动物尸体等废弃物。
连续编号分项核对·列举事项的分项归属
-/
def check_e743afd45c70_13 : Rule :=
  ⟨"公民应当爱护环境，自觉践行下列行为：", .candidate, ["增强环境保护意识，履行环境保护义务，参与生态文明建设，保护大气、水、土壤等环境", "减少废气、废水、固体废弃物等污染物排放，按照有关规定对垃圾分类投放", "不得露天焚烧秸秆、落叶、枯草等产生烟尘污染的物质", "不得在公共设施上涂写、刻画", "不得损坏园林绿化及其设施", "不得在禁止吸烟的场所吸烟", "不得随地吐痰、便溺", "不得乱扔果皮（核）、烟蒂、包装纸（袋、盒）、饮料罐（瓶、盒）、口香糖渣、废电池、动物尸体等废弃物"]⟩
theorem rule_e743afd45c70_13 (e : Evidence) :
    confirmed check_e743afd45c70_13 e = true ↔ e.sameCase = true ∧ e.common check_e743afd45c70_13.head = .yes ∧
      (∃ s ∈ check_e743afd45c70_13.items, matched check_e743afd45c70_13 e s = true) ∧
      (requiresAll check_e743afd45c70_13.mode = true → ∀ s ∈ check_e743afd45c70_13.items, accounted check_e743afd45c70_13 e s = true) :=
  confirmed_iff check_e743afd45c70_13 e
set_option maxRecDepth 4096 in
example : tests check_e743afd45c70_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十六条（节选）　市、县（市、区）人民政府有关部门和单位应当按照下列规定加强文明行为促进工作：（一）各有关部门和单位应当健全并落实普法责任制，加强文明行为宣传教育，推进法治教育和道德教育相结合，促进法治和德治相辅相成；（二）文化、广播电视等主管部门应当加强公共文化服务，规划、引导公共文化产品创作、推广、宣传，依法查处文化市场生产经营违法行为，规范文化市场秩序；（三）教育行政主管部门、教育机构应当将文明行为教育纳入教育、教学内容，提升师生文明素养；（四）旅游行政主管部门应当加强旅游监督检查，倡导健康、文明、环保旅游方式，规范旅游经营者、旅游从业人员的经营服务行为，依法查处虚假宣传、强制消费等行为，维护正常旅游秩序；（五）民政部门应当加强志愿服务、流浪乞讨人员救助管理，推进婚俗和殡葬改革，倡导文明新风，制止和纠正不文明行为，依法查处违法行为；（六）城市管理、城乡建设、住房保障与房地产管理、生态环境、园林绿化、水务、林业等行政主管部门，应当对损害市容环境、市政基础设施、规划建设、生态环境、城乡园林绿化等不文明行为加强监管，及时劝阻、有效制止，依法查处违法行为；（七）公安机关、交通运输行政主管部门等应当加强交通管理和文明出行宣传，及时制止交通不文明行为，查处交通违法行为；（八）卫生行政主管部门、医疗卫生机构应当加强文明行医、文明就医宣传，加强医护人员职业道德建设，优化服务流程，改善医疗服务，加强医患沟通，维护公平有序就医环境；（九）市场监督管理等行政主管部门应当加强工作协调配合，及时处理投诉、举报，制止不文明经营行为，依法查处欺诈消费者等违法经营行为；（十）互联网信息管理机构应当加强网络文明建设，完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，协助公安机关查处网络信息传播违法行为。
连续编号分项核对·列举事项的分项归属
-/
def check_e743afd45c70_36 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门和单位应当按照下列规定加强文明行为促进工作：", .candidate, ["各有关部门和单位应当健全并落实普法责任制，加强文明行为宣传教育，推进法治教育和道德教育相结合，促进法治和德治相辅相成", "文化、广播电视等主管部门应当加强公共文化服务，规划、引导公共文化产品创作、推广、宣传，依法查处文化市场生产经营违法行为，规范文化市场秩序", "教育行政主管部门、教育机构应当将文明行为教育纳入教育、教学内容，提升师生文明素养", "旅游行政主管部门应当加强旅游监督检查，倡导健康、文明、环保旅游方式，规范旅游经营者、旅游从业人员的经营服务行为，依法查处虚假宣传、强制消费等行为，维护正常旅游秩序", "民政部门应当加强志愿服务、流浪乞讨人员救助管理，推进婚俗和殡葬改革，倡导文明新风，制止和纠正不文明行为，依法查处违法行为", "城市管理、城乡建设、住房保障与房地产管理、生态环境、园林绿化、水务、林业等行政主管部门，应当对损害市容环境、市政基础设施、规划建设、生态环境、城乡园林绿化等不文明行为加强监管，及时劝阻、有效制止，依法查处违法行为", "公安机关、交通运输行政主管部门等应当加强交通管理和文明出行宣传，及时制止交通不文明行为，查处交通违法行为", "卫生行政主管部门、医疗卫生机构应当加强文明行医、文明就医宣传，加强医护人员职业道德建设，优化服务流程，改善医疗服务，加强医患沟通，维护公平有序就医环境", "市场监督管理等行政主管部门应当加强工作协调配合，及时处理投诉、举报，制止不文明经营行为，依法查处欺诈消费者等违法经营行为", "互联网信息管理机构应当加强网络文明建设，完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，协助公安机关查处网络信息传播违法行为"]⟩
theorem rule_e743afd45c70_36 (e : Evidence) :
    confirmed check_e743afd45c70_36 e = true ↔ e.sameCase = true ∧ e.common check_e743afd45c70_36.head = .yes ∧
      (∃ s ∈ check_e743afd45c70_36.items, matched check_e743afd45c70_36 e s = true) ∧
      (requiresAll check_e743afd45c70_36.mode = true → ∀ s ∈ check_e743afd45c70_36.items, accounted check_e743afd45c70_36 e s = true) :=
  confirmed_iff check_e743afd45c70_36 e
set_option maxRecDepth 4096 in
example : tests check_e743afd45c70_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五十三条（节选）　申请确认土地权属的单位和个人，应当按下列规定向市、县（市）人民政府土地管理部门交验有关资料：（一）单位申请的，应当交验接收、没收、征收、划拨土地的有关资料、房屋所有权证、上级有关部门调拨房地产的资料等；（二）个人申请的，应当交验土地权属证件、房屋所有权证及其他有关用地的证明材料；（三）土地权属手续灭失的，应当交验详细写明土地权属来源及变更经过的书面材料和当地乡（镇）人民政府、街道办事处或有关主管部门的证明材料；（四）土地权属有争议的，双方已签订过协议或者已经人民政府处理、人民法院判决的，应当交验协议书、处理决定书或判决书等资料。
连续编号分项核对·列举事项的分项归属
-/
def check_3a24525bf72e_53 : Rule :=
  ⟨"申请确认土地权属的单位和个人，应当按下列规定向市、县（市）人民政府土地管理部门交验有关资料：", .candidate, ["单位申请的，应当交验接收、没收、征收、划拨土地的有关资料、房屋所有权证、上级有关部门调拨房地产的资料等", "个人申请的，应当交验土地权属证件、房屋所有权证及其他有关用地的证明材料", "土地权属手续灭失的，应当交验详细写明土地权属来源及变更经过的书面材料和当地乡（镇）人民政府、街道办事处或有关主管部门的证明材料", "土地权属有争议的，双方已签订过协议或者已经人民政府处理、人民法院判决的，应当交验协议书、处理决定书或判决书等资料"]⟩
theorem rule_3a24525bf72e_53 (e : Evidence) :
    confirmed check_3a24525bf72e_53 e = true ↔ e.sameCase = true ∧ e.common check_3a24525bf72e_53.head = .yes ∧
      (∃ s ∈ check_3a24525bf72e_53.items, matched check_3a24525bf72e_53 e s = true) ∧
      (requiresAll check_3a24525bf72e_53.mode = true → ∀ s ∈ check_3a24525bf72e_53.items, accounted check_3a24525bf72e_53 e s = true) :=
  confirmed_iff check_3a24525bf72e_53 e
set_option maxRecDepth 4096 in
example : tests check_3a24525bf72e_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第九条（节选）　科普工作的内容：（一）介绍当代科学技术发展动向、前景、问题和对策等方面的知识，以及当代科学技术的新思想、新理论、新方法、新成果；（二）推广先进适用的新技术、新工艺、新材料、新产品；（三）普及有关计划生育、环境保护、资源合理开发利用和抵御自然灾害等方面的科学知识；（四）普及有关卫生、保健、婚姻、殡葬、商品使用等日常生活中的科学知识，倡导科学、文明、健康的生活方式；（五）宣传科学方法，介绍运用唯物辩证法和现代科技手段解决实际问题的知识；（六）普及科学思想，介绍科学对人类社会发展的引导和促进作用，树立正确的科学价值观和科学技术是第一生产力的观念；（七）其他有关内容。
连续编号分项核对·列举事项的分项归属
-/
def check_0ed205d25778_9 : Rule :=
  ⟨"科普工作的内容：", .candidate, ["介绍当代科学技术发展动向、前景、问题和对策等方面的知识，以及当代科学技术的新思想、新理论、新方法、新成果", "推广先进适用的新技术、新工艺、新材料、新产品", "普及有关计划生育、环境保护、资源合理开发利用和抵御自然灾害等方面的科学知识", "普及有关卫生、保健、婚姻、殡葬、商品使用等日常生活中的科学知识，倡导科学、文明、健康的生活方式", "宣传科学方法，介绍运用唯物辩证法和现代科技手段解决实际问题的知识", "普及科学思想，介绍科学对人类社会发展的引导和促进作用，树立正确的科学价值观和科学技术是第一生产力的观念", "其他有关内容"]⟩
theorem rule_0ed205d25778_9 (e : Evidence) :
    confirmed check_0ed205d25778_9 e = true ↔ e.sameCase = true ∧ e.common check_0ed205d25778_9.head = .yes ∧
      (∃ s ∈ check_0ed205d25778_9.items, matched check_0ed205d25778_9 e s = true) ∧
      (requiresAll check_0ed205d25778_9.mode = true → ∀ s ∈ check_0ed205d25778_9.items, accounted check_0ed205d25778_9 e s = true) :=
  confirmed_iff check_0ed205d25778_9 e
set_option maxRecDepth 4096 in
example : tests check_0ed205d25778_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第二十六条（节选）　下列新建工程，应当配套建设中水设施：（一）建筑面积在二万平方米以上且设计日用水量在三百立方米以上的宾馆、饭店、公寓、综合性服务楼等建筑；（二）建筑面积在三万平方米以上且设计日用水量在四百立方米以上的机关、科研单位、大专院校、医疗机构和大型综合性文化、体育场所；（三）建筑面积在五万平方米以上且设计日用水量在一千立方米以上的住宅小区。
连续编号分项核对·列举事项的分项归属
-/
def check_93431f97273a_26 : Rule :=
  ⟨"下列新建工程，应当配套建设中水设施：", .candidate, ["建筑面积在二万平方米以上且设计日用水量在三百立方米以上的宾馆、饭店、公寓、综合性服务楼等建筑", "建筑面积在三万平方米以上且设计日用水量在四百立方米以上的机关、科研单位、大专院校、医疗机构和大型综合性文化、体育场所", "建筑面积在五万平方米以上且设计日用水量在一千立方米以上的住宅小区"]⟩
theorem rule_93431f97273a_26 (e : Evidence) :
    confirmed check_93431f97273a_26 e = true ↔ e.sameCase = true ∧ e.common check_93431f97273a_26.head = .yes ∧
      (∃ s ∈ check_93431f97273a_26.items, matched check_93431f97273a_26 e s = true) ∧
      (requiresAll check_93431f97273a_26.mode = true → ∀ s ∈ check_93431f97273a_26.items, accounted check_93431f97273a_26 e s = true) :=
  confirmed_iff check_93431f97273a_26 e
set_option maxRecDepth 4096 in
example : tests check_93431f97273a_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第二十六条（节选）　在下列地点禁止举行集会，禁止游行、示威队伍停留：（一）交叉路口、铁路道口、桥梁、隧道；（二）电车、汽车停车站，消防队门前、医院门前；（三）商业繁华路段。
连续编号分项核对·列举禁令的行为命中
-/
def check_7acf1d803c0b_26 : Rule :=
  ⟨"在下列地点禁止举行集会，禁止游行、示威队伍停留：", .prohibited, ["交叉路口、铁路道口、桥梁、隧道", "电车、汽车停车站，消防队门前、医院门前", "商业繁华路段"]⟩
theorem rule_7acf1d803c0b_26 (e : Evidence) :
    confirmed check_7acf1d803c0b_26 e = true ↔ e.sameCase = true ∧ e.common check_7acf1d803c0b_26.head = .yes ∧
      (∃ s ∈ check_7acf1d803c0b_26.items, matched check_7acf1d803c0b_26 e s = true) ∧
      (requiresAll check_7acf1d803c0b_26.mode = true → ∀ s ∈ check_7acf1d803c0b_26.items, accounted check_7acf1d803c0b_26 e s = true) :=
  confirmed_iff check_7acf1d803c0b_26 e
set_option maxRecDepth 4096 in
example : tests check_7acf1d803c0b_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第三十一条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应予以制止：（一）未依法申请或者申请未获得许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_7acf1d803c0b_31 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应予以制止：", .reason, ["未依法申请或者申请未获得许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_7acf1d803c0b_31 (e : Evidence) :
    confirmed check_7acf1d803c0b_31 e = true ↔ e.sameCase = true ∧ e.common check_7acf1d803c0b_31.head = .yes ∧
      (∃ s ∈ check_7acf1d803c0b_31.items, matched check_7acf1d803c0b_31 e s = true) ∧
      (requiresAll check_7acf1d803c0b_31.mode = true → ∀ s ∈ check_7acf1d803c0b_31.items, accounted check_7acf1d803c0b_31 e s = true) :=
  confirmed_iff check_7acf1d803c0b_31 e
set_option maxRecDepth 4096 in
example : tests check_7acf1d803c0b_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第十八条（节选）　检察机关和监察、审计等部门在预防职务犯罪工作中，可以依法采取下列监督措施：（一）要求有关单位和人员就预防职务犯罪工作涉及的问题作出解释和说明，如实提供有关资料；（二）责令有关单位和人员停止违反法律、法规、规章和行政纪律的行为；（三）建议有关单位暂停违反法律、法规的人员执行职务。
连续编号分项核对·列举事项的分项归属
-/
def check_16219c7d61df_18 : Rule :=
  ⟨"检察机关和监察、审计等部门在预防职务犯罪工作中，可以依法采取下列监督措施：", .candidate, ["要求有关单位和人员就预防职务犯罪工作涉及的问题作出解释和说明，如实提供有关资料", "责令有关单位和人员停止违反法律、法规、规章和行政纪律的行为", "建议有关单位暂停违反法律、法规的人员执行职务"]⟩
theorem rule_16219c7d61df_18 (e : Evidence) :
    confirmed check_16219c7d61df_18 e = true ↔ e.sameCase = true ∧ e.common check_16219c7d61df_18.head = .yes ∧
      (∃ s ∈ check_16219c7d61df_18.items, matched check_16219c7d61df_18 e s = true) ∧
      (requiresAll check_16219c7d61df_18.mode = true → ∀ s ∈ check_16219c7d61df_18.items, accounted check_16219c7d61df_18 e s = true) :=
  confirmed_iff check_16219c7d61df_18 e
set_option maxRecDepth 4096 in
example : tests check_16219c7d61df_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十一条（节选）　网格化平台应当全面归集下列网格化服务管理事项信息：（一）网格员巡查走访发现的矛盾纠纷、安全隐患、民意诉求、意见建议；（二）群众通过各类政务服务热线、手机应用软件、微信小程序、媒体平台、群众服务窗口等渠道反映的社会治理事项；（三）公安、城市管理、市场监管、网信等部门在履职中发现的需网格协同处置的事项；（四）上级交办、跨区域移送的社会治理事项；（五）企业事业单位、社会组织在专属网格内发现的安全生产、经营隐患等事项；（六）其他与群众生产生活密切相关的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a143e5bd4fff_31 : Rule :=
  ⟨"网格化平台应当全面归集下列网格化服务管理事项信息：", .candidate, ["网格员巡查走访发现的矛盾纠纷、安全隐患、民意诉求、意见建议", "群众通过各类政务服务热线、手机应用软件、微信小程序、媒体平台、群众服务窗口等渠道反映的社会治理事项", "公安、城市管理、市场监管、网信等部门在履职中发现的需网格协同处置的事项", "上级交办、跨区域移送的社会治理事项", "企业事业单位、社会组织在专属网格内发现的安全生产、经营隐患等事项", "其他与群众生产生活密切相关的事项"]⟩
theorem rule_a143e5bd4fff_31 (e : Evidence) :
    confirmed check_a143e5bd4fff_31 e = true ↔ e.sameCase = true ∧ e.common check_a143e5bd4fff_31.head = .yes ∧
      (∃ s ∈ check_a143e5bd4fff_31.items, matched check_a143e5bd4fff_31 e s = true) ∧
      (requiresAll check_a143e5bd4fff_31.mode = true → ∀ s ∈ check_a143e5bd4fff_31.items, accounted check_a143e5bd4fff_31 e s = true) :=
  confirmed_iff check_a143e5bd4fff_31 e
set_option maxRecDepth 4096 in
example : tests check_a143e5bd4fff_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
