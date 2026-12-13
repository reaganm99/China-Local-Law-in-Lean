import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第七条（节选）　公安机关的职责：（一）办理《养犬登记证》；（二）查处无证养犬、违法携犬外出、纵犬伤人、犬吠扰民等违法行为；（三）负责犬只留检所的管理；（四）建立养犬信息化管理体系；（五）收容被遗弃和无主的犬只。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_989a2c6474d8_7 : Rule :=
  ⟨"公安机关的职责：", .role, ["办理《养犬登记证》", "查处无证养犬、违法携犬外出、纵犬伤人、犬吠扰民等违法行为", "负责犬只留检所的管理", "建立养犬信息化管理体系", "收容被遗弃和无主的犬只"]⟩
theorem rule_989a2c6474d8_7 (e : Evidence) :
    confirmed check_989a2c6474d8_7 e = true ↔ e.sameCase = true ∧ e.common check_989a2c6474d8_7.head = .yes ∧
      (∃ s ∈ check_989a2c6474d8_7.items, matched check_989a2c6474d8_7 e s = true) ∧
      (requiresAll check_989a2c6474d8_7.mode = true → ∀ s ∈ check_989a2c6474d8_7.items, accounted check_989a2c6474d8_7 e s = true) :=
  confirmed_iff check_989a2c6474d8_7 e
set_option maxRecDepth 4096 in
example : tests check_989a2c6474d8_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第十条（节选）　工商行政管理部门的职责：（一）办理犬只交易市场登记注册；（二）办理犬只经营登记注册；（三）建立犬只交易市场信息管理系统；（四）规范犬只交易市场，查处非法交易行为，取缔非法交易场所，没收非法交易的犬只。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_989a2c6474d8_10 : Rule :=
  ⟨"工商行政管理部门的职责：", .role, ["办理犬只交易市场登记注册", "办理犬只经营登记注册", "建立犬只交易市场信息管理系统", "规范犬只交易市场，查处非法交易行为，取缔非法交易场所，没收非法交易的犬只"]⟩
theorem rule_989a2c6474d8_10 (e : Evidence) :
    confirmed check_989a2c6474d8_10 e = true ↔ e.sameCase = true ∧ e.common check_989a2c6474d8_10.head = .yes ∧
      (∃ s ∈ check_989a2c6474d8_10.items, matched check_989a2c6474d8_10 e s = true) ∧
      (requiresAll check_989a2c6474d8_10.mode = true → ∀ s ∈ check_989a2c6474d8_10.items, accounted check_989a2c6474d8_10 e s = true) :=
  confirmed_iff check_989a2c6474d8_10 e
set_option maxRecDepth 4096 in
example : tests check_989a2c6474d8_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第二十三条（节选）　禁止携犬进入下列场所：（一）机关、团体、企业、事业单位的办公区、生产区；（二）医院诊疗区、学校教学区、学生集体宿舍区、幼儿园及其他少年儿童活动场所；（三）商场、宾馆、餐饮场所；（四）风景名胜区、市区公园、城市公共绿地等公共场所；（五）影剧院、博物馆、图书馆、展览馆、体育场（馆）、歌舞厅、游乐场等公众文化娱乐场所；（六）宗教活动场所；（七）其他设有禁令标识的场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_989a2c6474d8_23 : Rule :=
  ⟨"禁止携犬进入下列场所：", .prohibited, ["机关、团体、企业、事业单位的办公区、生产区", "医院诊疗区、学校教学区、学生集体宿舍区、幼儿园及其他少年儿童活动场所", "商场、宾馆、餐饮场所", "风景名胜区、市区公园、城市公共绿地等公共场所", "影剧院、博物馆、图书馆、展览馆、体育场（馆）、歌舞厅、游乐场等公众文化娱乐场所", "宗教活动场所", "其他设有禁令标识的场所"]⟩
theorem rule_989a2c6474d8_23 (e : Evidence) :
    confirmed check_989a2c6474d8_23 e = true ↔ e.sameCase = true ∧ e.common check_989a2c6474d8_23.head = .yes ∧
      (∃ s ∈ check_989a2c6474d8_23.items, matched check_989a2c6474d8_23 e s = true) ∧
      (requiresAll check_989a2c6474d8_23.mode = true → ∀ s ∈ check_989a2c6474d8_23.items, accounted check_989a2c6474d8_23 e s = true) :=
  confirmed_iff check_989a2c6474d8_23 e
set_option maxRecDepth 4096 in
example : tests check_989a2c6474d8_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第三十七条（节选）　鼓励城镇污水处理再生利用，下列情形应当优先使用再生水：（一）城乡绿化、环境卫生、车辆冲洗、建筑施工等用水的；（二）冷却、洗涤等工业生产用水的；（三）湿地、观赏性景观等环境用水的；（四）单位、住宅小区适宜使用再生水的；（五）适宜农、林灌溉用水的；（六）其他适宜使用再生水的。
连续编号分项核对·列举事项的分项归属
-/
def check_b731d81dfe0d_37 : Rule :=
  ⟨"鼓励城镇污水处理再生利用，下列情形应当优先使用再生水：", .candidate, ["城乡绿化、环境卫生、车辆冲洗、建筑施工等用水的", "冷却、洗涤等工业生产用水的", "湿地、观赏性景观等环境用水的", "单位、住宅小区适宜使用再生水的", "适宜农、林灌溉用水的", "其他适宜使用再生水的"]⟩
theorem rule_b731d81dfe0d_37 (e : Evidence) :
    confirmed check_b731d81dfe0d_37 e = true ↔ e.sameCase = true ∧ e.common check_b731d81dfe0d_37.head = .yes ∧
      (∃ s ∈ check_b731d81dfe0d_37.items, matched check_b731d81dfe0d_37 e s = true) ∧
      (requiresAll check_b731d81dfe0d_37.mode = true → ∀ s ∈ check_b731d81dfe0d_37.items, accounted check_b731d81dfe0d_37 e s = true) :=
  confirmed_iff check_b731d81dfe0d_37 e
set_option maxRecDepth 4096 in
example : tests check_b731d81dfe0d_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第八条（节选）　工会依法维护劳动者的合法权益，有权对用人单位执行劳动法律、法规的下列情况进行监督：（一）劳动者就业权利保障的情况；（二）订立、履行、变更、解除、终止劳动合同的情况；（三）履行集体合同的情况；（四）工作时间、休息休假的情况；（五）支付工资报酬的情况；（六）劳动保护、劳动安全卫生、职工伤亡事故和职业危害处理的情况；（七）女职工、未成年工特殊保护的情况；（八）职业培训和职业技能考核的情况；（九）社会保险、福利待遇的情况；（十）落实职工民主管理权和监督权的情况；（十一）有关执行劳动法律、法规的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_34dc228e38ec_8 : Rule :=
  ⟨"工会依法维护劳动者的合法权益，有权对用人单位执行劳动法律、法规的下列情况进行监督：", .candidate, ["劳动者就业权利保障的情况", "订立、履行、变更、解除、终止劳动合同的情况", "履行集体合同的情况", "工作时间、休息休假的情况", "支付工资报酬的情况", "劳动保护、劳动安全卫生、职工伤亡事故和职业危害处理的情况", "女职工、未成年工特殊保护的情况", "职业培训和职业技能考核的情况", "社会保险、福利待遇的情况", "落实职工民主管理权和监督权的情况", "有关执行劳动法律、法规的其他情况"]⟩
theorem rule_34dc228e38ec_8 (e : Evidence) :
    confirmed check_34dc228e38ec_8 e = true ↔ e.sameCase = true ∧ e.common check_34dc228e38ec_8.head = .yes ∧
      (∃ s ∈ check_34dc228e38ec_8.items, matched check_34dc228e38ec_8 e s = true) ∧
      (requiresAll check_34dc228e38ec_8.mode = true → ∀ s ∈ check_34dc228e38ec_8.items, accounted check_34dc228e38ec_8 e s = true) :=
  confirmed_iff check_34dc228e38ec_8 e
set_option maxRecDepth 4096 in
example : tests check_34dc228e38ec_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第七条（节选）　鼓励下列文明行为：（一）爱护公共环境、公共设施，自觉维护公共卫生，开展垃圾分类，爱护城市公园、广场、公共绿地内种植的花草树木；（二）遵守公共秩序，公共场所着装整洁，言行文明，购买商品或者等候服务时依次排队，使用电梯先出后进，参加文艺表演、体育比赛、展览会等公共活动服从现场管理；（三）文明出行，乘坐城乡公共交通工具自觉排队上下车，先下后上，主动为需要帮助者让座，爱护公共交通设施；驾驶车辆礼让行人，车辆停放规范有序，发生交通意外时及时救助伤者和需要帮助的人员，友好协商解决交通纠纷；骑行非机动车注意避让行人，共享单车有序停放在指定区域；（四）文明旅游，爱护景区环境和设施，保护名胜古迹、珍贵文物、古树名木和其他重要历史文化遗产，尊重当地风俗习惯、文化传统；（五）文明就医，遵循医学规律，配合诊疗，维护正常的医疗秩序，通过正当途径处理医疗纠纷；（六）文明施工，科学规范管理施工现场，维护市容环境卫生，避免对周边正常生产生活的影响；（七）文明经商，诚信经营，文明服务，履行约定和法定义务，确保商品和服务质量，保护消费者合法权益；（八）文明上网，提倡积极健康的网络文化，遵守社会公德，尊重他人合法权利，不信谣、不传谣、不造谣；（九）家庭文明，尊敬长辈，夫妻和睦，关爱未成年人健康成长，培养和传承良好家风；（十）社区文明，邻里之间团结互助，和睦共处，不干扰他人正常生活，维护公共空间，爱护公共设施，文明处理矛盾纠纷，在规定区域有序停车；（十一）校园文明，坚持立德树人，培养学生文明行为，开展形式多样的校园文化活动，培育优良校风、教风、学风和健康向上的校园文化；（十二）乡风文明，参与美丽乡村建设，倡导文明健康、积极向上的生活方式，移风易俗，摒弃陋习，婚事、丧事从简，文明祭扫；（十三）保护山水林田湖草生态环境，维护河道、湖泊、水库干净整洁，参加滇池保护、义务植树、护林防火、养绿护绿等活动；（十四）尊崇英雄烈士、尊敬道德模范，机关、团体、乡村、社区、学校、企业事业单位根据实际情况，组织开展纪念学习活动。
连续编号分项核对·列举事项的分项归属
-/
def check_7299504fe63b_7 : Rule :=
  ⟨"鼓励下列文明行为：", .candidate, ["爱护公共环境、公共设施，自觉维护公共卫生，开展垃圾分类，爱护城市公园、广场、公共绿地内种植的花草树木", "遵守公共秩序，公共场所着装整洁，言行文明，购买商品或者等候服务时依次排队，使用电梯先出后进，参加文艺表演、体育比赛、展览会等公共活动服从现场管理", "文明出行，乘坐城乡公共交通工具自觉排队上下车，先下后上，主动为需要帮助者让座，爱护公共交通设施；驾驶车辆礼让行人，车辆停放规范有序，发生交通意外时及时救助伤者和需要帮助的人员，友好协商解决交通纠纷；骑行非机动车注意避让行人，共享单车有序停放在指定区域", "文明旅游，爱护景区环境和设施，保护名胜古迹、珍贵文物、古树名木和其他重要历史文化遗产，尊重当地风俗习惯、文化传统", "文明就医，遵循医学规律，配合诊疗，维护正常的医疗秩序，通过正当途径处理医疗纠纷", "文明施工，科学规范管理施工现场，维护市容环境卫生，避免对周边正常生产生活的影响", "文明经商，诚信经营，文明服务，履行约定和法定义务，确保商品和服务质量，保护消费者合法权益", "文明上网，提倡积极健康的网络文化，遵守社会公德，尊重他人合法权利，不信谣、不传谣、不造谣", "家庭文明，尊敬长辈，夫妻和睦，关爱未成年人健康成长，培养和传承良好家风", "社区文明，邻里之间团结互助，和睦共处，不干扰他人正常生活，维护公共空间，爱护公共设施，文明处理矛盾纠纷，在规定区域有序停车", "校园文明，坚持立德树人，培养学生文明行为，开展形式多样的校园文化活动，培育优良校风、教风、学风和健康向上的校园文化", "乡风文明，参与美丽乡村建设，倡导文明健康、积极向上的生活方式，移风易俗，摒弃陋习，婚事、丧事从简，文明祭扫", "保护山水林田湖草生态环境，维护河道、湖泊、水库干净整洁，参加滇池保护、义务植树、护林防火、养绿护绿等活动", "尊崇英雄烈士、尊敬道德模范，机关、团体、乡村、社区、学校、企业事业单位根据实际情况，组织开展纪念学习活动"]⟩
theorem rule_7299504fe63b_7 (e : Evidence) :
    confirmed check_7299504fe63b_7 e = true ↔ e.sameCase = true ∧ e.common check_7299504fe63b_7.head = .yes ∧
      (∃ s ∈ check_7299504fe63b_7.items, matched check_7299504fe63b_7 e s = true) ∧
      (requiresAll check_7299504fe63b_7.mode = true → ∀ s ∈ check_7299504fe63b_7.items, accounted check_7299504fe63b_7 e s = true) :=
  confirmed_iff check_7299504fe63b_7 e
set_option maxRecDepth 4096 in
example : tests check_7299504fe63b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第十七条（节选）　旅游经营者应当接受旅游行政主管部门及其旅游监察机构的监督管理，遵守下列规定：（一）建立健全旅游服务质量管理机制，加强对旅游从业人员的法制教育、职业道德教育和职业技能培训；（二）制定旅游者安全保护制度和应急预案；（三）以书面或者电子填报等方式如实向旅游行政主管部门及其旅游监察机构提供旅游经营情况、从业人员信息、团队信息、财务报表等相关资料；（四）通过网络宣传和经营旅行社业务的，应当向市旅游行政主管部门备案；（五）通过网络销售的旅行社产品应当载明包价旅游合同规定的内容。
连续编号分项核对·逐项要求的履行记录
-/
def check_16951e37d460_17 : Rule :=
  ⟨"旅游经营者应当接受旅游行政主管部门及其旅游监察机构的监督管理，遵守下列规定：", .duty, ["建立健全旅游服务质量管理机制，加强对旅游从业人员的法制教育、职业道德教育和职业技能培训", "制定旅游者安全保护制度和应急预案", "以书面或者电子填报等方式如实向旅游行政主管部门及其旅游监察机构提供旅游经营情况、从业人员信息、团队信息、财务报表等相关资料", "通过网络宣传和经营旅行社业务的，应当向市旅游行政主管部门备案", "通过网络销售的旅行社产品应当载明包价旅游合同规定的内容"]⟩
theorem rule_16951e37d460_17 (e : Evidence) :
    confirmed check_16951e37d460_17 e = true ↔ e.sameCase = true ∧ e.common check_16951e37d460_17.head = .yes ∧
      (∃ s ∈ check_16951e37d460_17.items, matched check_16951e37d460_17 e s = true) ∧
      (requiresAll check_16951e37d460_17.mode = true → ∀ s ∈ check_16951e37d460_17.items, accounted check_16951e37d460_17 e s = true) :=
  confirmed_iff check_16951e37d460_17 e
set_option maxRecDepth 4096 in
example : tests check_16951e37d460_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第十五条（节选）　申领《云南省居住证》，应当向辖区公安派出所或者流动人口服务管理中心（站）提交下列材料：（一）本人的居民身份证、相片；（二）就业、居住或者就读等证明材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_3ea0235e0099_15 : Rule :=
  ⟨"申领《云南省居住证》，应当向辖区公安派出所或者流动人口服务管理中心（站）提交下列材料：", .duty, ["本人的居民身份证、相片", "就业、居住或者就读等证明材料"]⟩
theorem rule_3ea0235e0099_15 (e : Evidence) :
    confirmed check_3ea0235e0099_15 e = true ↔ e.sameCase = true ∧ e.common check_3ea0235e0099_15.head = .yes ∧
      (∃ s ∈ check_3ea0235e0099_15.items, matched check_3ea0235e0099_15 e s = true) ∧
      (requiresAll check_3ea0235e0099_15.mode = true → ∀ s ∈ check_3ea0235e0099_15.items, accounted check_3ea0235e0099_15 e s = true) :=
  confirmed_iff check_3ea0235e0099_15 e
set_option maxRecDepth 4096 in
example : tests check_3ea0235e0099_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第十六条（节选）　流动人口凭《云南省居住证》除享有国家和省规定的公共服务和权益外，还享有以下公共服务和权益：（一）各类投资创业优惠政策；（二）与当地居民同等的公共文化设施、场馆使用待遇；（三）参加工会的权利；（四）办理公共交通乘车优待手续；（五）持证人为残疾人或者同住直系亲属为残疾人的，可以按照国家、本省和本市有关规定享受残疾人社会团体提供的残疾人康复治疗、教育培训、就业帮助等权益；（六）申办住房贷款，在本市缴存住房公积金的，享受住房公积金政策待遇；（七）依照居住地人民政府规定申请公共租赁住房；（八）在本市办理婚姻登记的，申请免费婚前健康检查；（九）申请职业技能培训补贴和职业技能鉴定补贴；（十）参加科技发明、创新成果申报，按照规定申请科技人才计划资助、科技项目资助或者专利补助基金；（十一）申请基本殡葬服务补贴；（十二）其他公共服务和合法权益。
连续编号分项核对·列举事项的分项归属
-/
def check_3ea0235e0099_16 : Rule :=
  ⟨"流动人口凭《云南省居住证》除享有国家和省规定的公共服务和权益外，还享有以下公共服务和权益：", .candidate, ["各类投资创业优惠政策", "与当地居民同等的公共文化设施、场馆使用待遇", "参加工会的权利", "办理公共交通乘车优待手续", "持证人为残疾人或者同住直系亲属为残疾人的，可以按照国家、本省和本市有关规定享受残疾人社会团体提供的残疾人康复治疗、教育培训、就业帮助等权益", "申办住房贷款，在本市缴存住房公积金的，享受住房公积金政策待遇", "依照居住地人民政府规定申请公共租赁住房", "在本市办理婚姻登记的，申请免费婚前健康检查", "申请职业技能培训补贴和职业技能鉴定补贴", "参加科技发明、创新成果申报，按照规定申请科技人才计划资助、科技项目资助或者专利补助基金", "申请基本殡葬服务补贴", "其他公共服务和合法权益"]⟩
theorem rule_3ea0235e0099_16 (e : Evidence) :
    confirmed check_3ea0235e0099_16 e = true ↔ e.sameCase = true ∧ e.common check_3ea0235e0099_16.head = .yes ∧
      (∃ s ∈ check_3ea0235e0099_16.items, matched check_3ea0235e0099_16 e s = true) ∧
      (requiresAll check_3ea0235e0099_16.mode = true → ∀ s ∈ check_3ea0235e0099_16.items, accounted check_3ea0235e0099_16 e s = true) :=
  confirmed_iff check_3ea0235e0099_16 e
set_option maxRecDepth 4096 in
example : tests check_3ea0235e0099_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第十条（节选）　公安派出所应当履行下列消防职责：（一）实施消防监督检查，督促整改火灾隐患，责令改正消防违法行为，开展消防安全宣传教育；（二）督促、指导辖区单位、村（居）民委员会建立落实消防安全制度；（三）组织扑救辖区初起火灾，维护火灾现场秩序；（四）法律、法规规定的其他消防职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_30b2145e9465_10 : Rule :=
  ⟨"公安派出所应当履行下列消防职责：", .role, ["实施消防监督检查，督促整改火灾隐患，责令改正消防违法行为，开展消防安全宣传教育", "督促、指导辖区单位、村（居）民委员会建立落实消防安全制度", "组织扑救辖区初起火灾，维护火灾现场秩序", "法律、法规规定的其他消防职责"]⟩
theorem rule_30b2145e9465_10 (e : Evidence) :
    confirmed check_30b2145e9465_10 e = true ↔ e.sameCase = true ∧ e.common check_30b2145e9465_10.head = .yes ∧
      (∃ s ∈ check_30b2145e9465_10.items, matched check_30b2145e9465_10 e s = true) ∧
      (requiresAll check_30b2145e9465_10.mode = true → ∀ s ∈ check_30b2145e9465_10.items, accounted check_30b2145e9465_10 e s = true) :=
  confirmed_iff check_30b2145e9465_10 e
set_option maxRecDepth 4096 in
example : tests check_30b2145e9465_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十三条（节选）　消防救援机构、住房和城乡建设主管部门按照各自职权发布下列信息：（一）建设、设计、施工、监理单位违反国家消防技术标准要求的；（二）存在火灾隐患的；（三）使用不合格的消防产品、国家明令淘汰的消防产品和防火性能不符合消防安全要求的建筑材料的；（四）消防技术服务机构、执业人员不具备资质、资格，擅自从事消防技术服务或者出具虚假、失实文件的；（五）火灾事故及调查处理情况；（六）消防安全违法行为的行政处罚情况。
连续编号分项核对·列举事项的分项归属
-/
def check_30b2145e9465_33 : Rule :=
  ⟨"消防救援机构、住房和城乡建设主管部门按照各自职权发布下列信息：", .candidate, ["建设、设计、施工、监理单位违反国家消防技术标准要求的", "存在火灾隐患的", "使用不合格的消防产品、国家明令淘汰的消防产品和防火性能不符合消防安全要求的建筑材料的", "消防技术服务机构、执业人员不具备资质、资格，擅自从事消防技术服务或者出具虚假、失实文件的", "火灾事故及调查处理情况", "消防安全违法行为的行政处罚情况"]⟩
theorem rule_30b2145e9465_33 (e : Evidence) :
    confirmed check_30b2145e9465_33 e = true ↔ e.sameCase = true ∧ e.common check_30b2145e9465_33.head = .yes ∧
      (∃ s ∈ check_30b2145e9465_33.items, matched check_30b2145e9465_33 e s = true) ∧
      (requiresAll check_30b2145e9465_33.mode = true → ∀ s ∈ check_30b2145e9465_33.items, accounted check_30b2145e9465_33 e s = true) :=
  confirmed_iff check_30b2145e9465_33 e
set_option maxRecDepth 4096 in
example : tests check_30b2145e9465_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第三十一条（节选）　下列人员应当经过培训，并由燃气管理部门组织考核合格后方可上岗：（一）燃气经营者的主要负责人、安全生产管理人员，以及运行、维护、抢修、抄表等岗位人员；（二）燃气器具销售、安装、维修人员；（三）燃气供应站（点）的操作人员；（四）使用燃气的公共用户、工业用户的主要管理人员、操作人员。
连续编号分项核对·列举事项的分项归属
-/
def check_e1db376a4822_31 : Rule :=
  ⟨"下列人员应当经过培训，并由燃气管理部门组织考核合格后方可上岗：", .candidate, ["燃气经营者的主要负责人、安全生产管理人员，以及运行、维护、抢修、抄表等岗位人员", "燃气器具销售、安装、维修人员", "燃气供应站（点）的操作人员", "使用燃气的公共用户、工业用户的主要管理人员、操作人员"]⟩
theorem rule_e1db376a4822_31 (e : Evidence) :
    confirmed check_e1db376a4822_31 e = true ↔ e.sameCase = true ∧ e.common check_e1db376a4822_31.head = .yes ∧
      (∃ s ∈ check_e1db376a4822_31.items, matched check_e1db376a4822_31 e s = true) ∧
      (requiresAll check_e1db376a4822_31.mode = true → ∀ s ∈ check_e1db376a4822_31.items, accounted check_e1db376a4822_31 e s = true) :=
  confirmed_iff check_e1db376a4822_31 e
set_option maxRecDepth 4096 in
example : tests check_e1db376a4822_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处履行以下属地管理职责：（一）指导业主大会、业主委员会的组建和换届改选，办理相关备案手续；（二）指导监督业主大会、业主委员会的日常运作，对业主大会筹备组成员、业主委员会委员和业主委员会换届改选小组成员进行培训；（三）指导物业管理委员会相关工作；（四）参加物业承接查验，指导辖区内物业管理项目的移交和接管工作；（五）对物业管理区域内的物业服务实施日常检查，指导物业服务人履行法定义务；（六）建立物业管理纠纷调解和投诉、举报处理机制，调解物业管理纠纷，处理物业管理相关投诉和举报；（七）突发事件应对期间，负责落实各项应急措施，指导物业服务人开展相应级别的应对工作，并给予物资和资金支持；（八）对暂不具备实施专业化物业管理条件的住宅物业，组织实施社区居民委员会托管、社会组织代管或者居民自管；（九）法律、法规、规章规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d9b6de488bcc_9 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处履行以下属地管理职责：", .role, ["指导业主大会、业主委员会的组建和换届改选，办理相关备案手续", "指导监督业主大会、业主委员会的日常运作，对业主大会筹备组成员、业主委员会委员和业主委员会换届改选小组成员进行培训", "指导物业管理委员会相关工作", "参加物业承接查验，指导辖区内物业管理项目的移交和接管工作", "对物业管理区域内的物业服务实施日常检查，指导物业服务人履行法定义务", "建立物业管理纠纷调解和投诉、举报处理机制，调解物业管理纠纷，处理物业管理相关投诉和举报", "突发事件应对期间，负责落实各项应急措施，指导物业服务人开展相应级别的应对工作，并给予物资和资金支持", "对暂不具备实施专业化物业管理条件的住宅物业，组织实施社区居民委员会托管、社会组织代管或者居民自管", "法律、法规、规章规定的其他职责"]⟩
theorem rule_d9b6de488bcc_9 (e : Evidence) :
    confirmed check_d9b6de488bcc_9 e = true ↔ e.sameCase = true ∧ e.common check_d9b6de488bcc_9.head = .yes ∧
      (∃ s ∈ check_d9b6de488bcc_9.items, matched check_d9b6de488bcc_9 e s = true) ∧
      (requiresAll check_d9b6de488bcc_9.mode = true → ∀ s ∈ check_d9b6de488bcc_9.items, accounted check_d9b6de488bcc_9 e s = true) :=
  confirmed_iff check_d9b6de488bcc_9 e
set_option maxRecDepth 4096 in
example : tests check_d9b6de488bcc_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第二十四条（节选）　本条例下列用语的含义是：（一）旅馆业是指经营接待旅客住宿的宾馆、饭店、酒店、旅馆、旅社、旅店、招待所、客栈、度假村、山庄、疗养院、接待站，以及提供住宿服务的洗浴场所、按摩场所、会所等；（二）开锁服务业是指经营以专业人员对锁具进行技术操作，解除锁具闭锁状态的服务行业；（三）网约房是指通过电子商务平台发布房源、预订并完成交易，按日或按小时提供住宿服务的城乡居民房屋以及提供住宿服务的其他场所；（四）营业性歌舞游艺场所是指夜总会、歌厅、舞厅、电子游戏室、提供歌舞娱乐的酒吧等；（五）营业性休闲服务场所是指影剧院、棋牌室、酒吧等；（六）营业性康体服务场所是指不提供住宿的洗浴、足疗、按摩、养生等场所。
连续编号分项核对·列举事项的分项归属
-/
def check_d2131391aadc_24 : Rule :=
  ⟨"本条例下列用语的含义是：", .candidate, ["旅馆业是指经营接待旅客住宿的宾馆、饭店、酒店、旅馆、旅社、旅店、招待所、客栈、度假村、山庄、疗养院、接待站，以及提供住宿服务的洗浴场所、按摩场所、会所等", "开锁服务业是指经营以专业人员对锁具进行技术操作，解除锁具闭锁状态的服务行业", "网约房是指通过电子商务平台发布房源、预订并完成交易，按日或按小时提供住宿服务的城乡居民房屋以及提供住宿服务的其他场所", "营业性歌舞游艺场所是指夜总会、歌厅、舞厅、电子游戏室、提供歌舞娱乐的酒吧等", "营业性休闲服务场所是指影剧院、棋牌室、酒吧等", "营业性康体服务场所是指不提供住宿的洗浴、足疗、按摩、养生等场所"]⟩
theorem rule_d2131391aadc_24 (e : Evidence) :
    confirmed check_d2131391aadc_24 e = true ↔ e.sameCase = true ∧ e.common check_d2131391aadc_24.head = .yes ∧
      (∃ s ∈ check_d2131391aadc_24.items, matched check_d2131391aadc_24 e s = true) ∧
      (requiresAll check_d2131391aadc_24.mode = true → ∀ s ∈ check_d2131391aadc_24.items, accounted check_d2131391aadc_24 e s = true) :=
  confirmed_iff check_d2131391aadc_24 e
set_option maxRecDepth 4096 in
example : tests check_d2131391aadc_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三十一条（节选）　老年人持居民身份证或者老年优待证等有效证件享受下列公共服务优惠或者优待：（一）免费进入国有单位经营、管理的公园、旅游景区（点），优惠进入非国有单位经营、管理的公园、旅游景区（点）；（二）免费进入公共的图书馆、文化馆、群艺馆、博物馆、美术馆、科技馆、档案馆、纪念馆等设施。
连续编号分项核对·列举事项的分项归属
-/
def check_5e3c948f57b0_31 : Rule :=
  ⟨"老年人持居民身份证或者老年优待证等有效证件享受下列公共服务优惠或者优待：", .candidate, ["免费进入国有单位经营、管理的公园、旅游景区（点），优惠进入非国有单位经营、管理的公园、旅游景区（点）", "免费进入公共的图书馆、文化馆、群艺馆、博物馆、美术馆、科技馆、档案馆、纪念馆等设施"]⟩
theorem rule_5e3c948f57b0_31 (e : Evidence) :
    confirmed check_5e3c948f57b0_31 e = true ↔ e.sameCase = true ∧ e.common check_5e3c948f57b0_31.head = .yes ∧
      (∃ s ∈ check_5e3c948f57b0_31.items, matched check_5e3c948f57b0_31 e s = true) ∧
      (requiresAll check_5e3c948f57b0_31.mode = true → ∀ s ∈ check_5e3c948f57b0_31.items, accounted check_5e3c948f57b0_31 e s = true) :=
  confirmed_iff check_5e3c948f57b0_31 e
set_option maxRecDepth 4096 in
example : tests check_5e3c948f57b0_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三十五条（节选）　市、县（市、区）人民政府采取下列措施，为老年人提供安全、便利、舒适、宜居的环境：（一）将养老服务设施用地纳入国土空间规划和年度计划并优先安排，合理控制地价；（二）将符合规划、环保等要求的闲置公益性用地，优先调整为养老服务设施用地；（三）制定城区、居住（小）区配套建设养老服务设施的政策，与住宅同步规划、同步建设、同步验收、同步交付使用。
连续编号分项核对·列举事项的分项归属
-/
def check_5e3c948f57b0_35 : Rule :=
  ⟨"市、县（市、区）人民政府采取下列措施，为老年人提供安全、便利、舒适、宜居的环境：", .candidate, ["将养老服务设施用地纳入国土空间规划和年度计划并优先安排，合理控制地价", "将符合规划、环保等要求的闲置公益性用地，优先调整为养老服务设施用地", "制定城区、居住（小）区配套建设养老服务设施的政策，与住宅同步规划、同步建设、同步验收、同步交付使用"]⟩
theorem rule_5e3c948f57b0_35 (e : Evidence) :
    confirmed check_5e3c948f57b0_35 e = true ↔ e.sameCase = true ∧ e.common check_5e3c948f57b0_35.head = .yes ∧
      (∃ s ∈ check_5e3c948f57b0_35.items, matched check_5e3c948f57b0_35 e s = true) ∧
      (requiresAll check_5e3c948f57b0_35.mode = true → ∀ s ∈ check_5e3c948f57b0_35.items, accounted check_5e3c948f57b0_35 e s = true) :=
  confirmed_iff check_5e3c948f57b0_35 e
set_option maxRecDepth 4096 in
example : tests check_5e3c948f57b0_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十条（节选）　市、县（市、区）人民政府的节能专项资金主要用于以下方面：（一）节能技术和产品的研发、示范和推广；（二）节能技术改造和技术升级；（三）淘汰落后的耗能产品、设备和生产工艺；（四）重点节能工程的实施；（五）新能源和可再生能源利用；（六）节能统计、监测、评估、监察，能源审计、能效对标、节能管理服务体系能力建设；（七）节能宣传、培训、奖励；（八）节能工作的其他用途。
连续编号分项核对·列举事项的分项归属
-/
def check_961704906fb9_30 : Rule :=
  ⟨"市、县（市、区）人民政府的节能专项资金主要用于以下方面：", .candidate, ["节能技术和产品的研发、示范和推广", "节能技术改造和技术升级", "淘汰落后的耗能产品、设备和生产工艺", "重点节能工程的实施", "新能源和可再生能源利用", "节能统计、监测、评估、监察，能源审计、能效对标、节能管理服务体系能力建设", "节能宣传、培训、奖励", "节能工作的其他用途"]⟩
theorem rule_961704906fb9_30 (e : Evidence) :
    confirmed check_961704906fb9_30 e = true ↔ e.sameCase = true ∧ e.common check_961704906fb9_30.head = .yes ∧
      (∃ s ∈ check_961704906fb9_30.items, matched check_961704906fb9_30 e s = true) ∧
      (requiresAll check_961704906fb9_30.mode = true → ∀ s ∈ check_961704906fb9_30.items, accounted check_961704906fb9_30 e s = true) :=
  confirmed_iff check_961704906fb9_30 e
set_option maxRecDepth 4096 in
example : tests check_961704906fb9_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十四条（节选）　符合下列条件的单位和个人，可以向文化行政主管部门申报非物质文化遗产保护传承基地：（一）在非物质文化遗产代表性项目保护工作中发挥重要作用、有突出成绩；（二）有代表性传承人开展传习授徒活动，培养后继人才；（三）定期开展传承教学、宣传展示、交流研讨等活动；（四）有专职或者兼职管理人员；（五）有必要的经费和场所保障。
连续编号分项核对·列举事项的分项归属
-/
def check_7574ffbe1e09_24 : Rule :=
  ⟨"符合下列条件的单位和个人，可以向文化行政主管部门申报非物质文化遗产保护传承基地：", .candidate, ["在非物质文化遗产代表性项目保护工作中发挥重要作用、有突出成绩", "有代表性传承人开展传习授徒活动，培养后继人才", "定期开展传承教学、宣传展示、交流研讨等活动", "有专职或者兼职管理人员", "有必要的经费和场所保障"]⟩
theorem rule_7574ffbe1e09_24 (e : Evidence) :
    confirmed check_7574ffbe1e09_24 e = true ↔ e.sameCase = true ∧ e.common check_7574ffbe1e09_24.head = .yes ∧
      (∃ s ∈ check_7574ffbe1e09_24.items, matched check_7574ffbe1e09_24 e s = true) ∧
      (requiresAll check_7574ffbe1e09_24.mode = true → ∀ s ∈ check_7574ffbe1e09_24.items, accounted check_7574ffbe1e09_24 e s = true) :=
  confirmed_iff check_7574ffbe1e09_24 e
set_option maxRecDepth 4096 in
example : tests check_7574ffbe1e09_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第十条（节选）　预防职务犯罪工作的重点是：（一）行政审批和行政执法活动；（二）公安、检察、审判、刑罚执行机关的执法、司法活动；（三）国家工作人员的招聘、录用、调动和选拔任用；（四）公共投资项目的规划和建设；（五）招商引资、招标投标、土地出让、征地拆迁、产权交易、政府采购；（六）滇池治理等生态环境的保护和国土资源开发；（七）财政资金的使用和管理；（八）国有企业的经营、重组、改制、上市和破产；（九）银行、保险、证券等金融机构的经营管理；（十）社会保障、劳动就业、安全生产、教育、医疗、卫生、食品药品监管等涉及民生的工作。
连续编号分项核对·列举事项的分项归属
-/
def check_42ecadf79dfa_10 : Rule :=
  ⟨"预防职务犯罪工作的重点是：", .candidate, ["行政审批和行政执法活动", "公安、检察、审判、刑罚执行机关的执法、司法活动", "国家工作人员的招聘、录用、调动和选拔任用", "公共投资项目的规划和建设", "招商引资、招标投标、土地出让、征地拆迁、产权交易、政府采购", "滇池治理等生态环境的保护和国土资源开发", "财政资金的使用和管理", "国有企业的经营、重组、改制、上市和破产", "银行、保险、证券等金融机构的经营管理", "社会保障、劳动就业、安全生产、教育、医疗、卫生、食品药品监管等涉及民生的工作"]⟩
theorem rule_42ecadf79dfa_10 (e : Evidence) :
    confirmed check_42ecadf79dfa_10 e = true ↔ e.sameCase = true ∧ e.common check_42ecadf79dfa_10.head = .yes ∧
      (∃ s ∈ check_42ecadf79dfa_10.items, matched check_42ecadf79dfa_10 e s = true) ∧
      (requiresAll check_42ecadf79dfa_10.mode = true → ∀ s ∈ check_42ecadf79dfa_10.items, accounted check_42ecadf79dfa_10 e s = true) :=
  confirmed_iff check_42ecadf79dfa_10 e
set_option maxRecDepth 4096 in
example : tests check_42ecadf79dfa_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第十九条（节选）　检察机关、监察机关、审计机关开展预防职务犯罪工作，依法采取下列措施：（一）要求有关单位和人员如实、及时地提供与预防职务犯罪事项有关的文件、资料、财务账目，进行查阅或者复制；（二）要求有关单位和人员就预防职务犯罪事项所涉及的问题作出解释和说明；（三）责令有关单位和人员停止违反法律、法规和行政纪律的行为；（四）建议有关机关对有违反法律、法规或者严重违反行政纪律嫌疑的人员暂停其执行职务。
连续编号分项核对·列举事项的分项归属
-/
def check_42ecadf79dfa_19 : Rule :=
  ⟨"检察机关、监察机关、审计机关开展预防职务犯罪工作，依法采取下列措施：", .candidate, ["要求有关单位和人员如实、及时地提供与预防职务犯罪事项有关的文件、资料、财务账目，进行查阅或者复制", "要求有关单位和人员就预防职务犯罪事项所涉及的问题作出解释和说明", "责令有关单位和人员停止违反法律、法规和行政纪律的行为", "建议有关机关对有违反法律、法规或者严重违反行政纪律嫌疑的人员暂停其执行职务"]⟩
theorem rule_42ecadf79dfa_19 (e : Evidence) :
    confirmed check_42ecadf79dfa_19 e = true ↔ e.sameCase = true ∧ e.common check_42ecadf79dfa_19.head = .yes ∧
      (∃ s ∈ check_42ecadf79dfa_19.items, matched check_42ecadf79dfa_19 e s = true) ∧
      (requiresAll check_42ecadf79dfa_19.mode = true → ∀ s ∈ check_42ecadf79dfa_19.items, accounted check_42ecadf79dfa_19 e s = true) :=
  confirmed_iff check_42ecadf79dfa_19 e
set_option maxRecDepth 4096 in
example : tests check_42ecadf79dfa_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十三条（节选）　鼓励在度假区投资开发和经营下列项目：（一）旅游资源综合利用项目；（二）旅游产品及相关配套项目；（三）旅游度假、康体健身、休闲娱乐及相关项目；（四）金融、商贸、教育、医疗卫生等项目；（五）文化产业项目；（六）总部经济项目；（七）其他符合度假区产业发展规划及生态环境保护的项目。
连续编号分项核对·列举事项的分项归属
-/
def check_673143c14a88_13 : Rule :=
  ⟨"鼓励在度假区投资开发和经营下列项目：", .candidate, ["旅游资源综合利用项目", "旅游产品及相关配套项目", "旅游度假、康体健身、休闲娱乐及相关项目", "金融、商贸、教育、医疗卫生等项目", "文化产业项目", "总部经济项目", "其他符合度假区产业发展规划及生态环境保护的项目"]⟩
theorem rule_673143c14a88_13 (e : Evidence) :
    confirmed check_673143c14a88_13 e = true ↔ e.sameCase = true ∧ e.common check_673143c14a88_13.head = .yes ∧
      (∃ s ∈ check_673143c14a88_13.items, matched check_673143c14a88_13 e s = true) ∧
      (requiresAll check_673143c14a88_13.mode = true → ∀ s ∈ check_673143c14a88_13.items, accounted check_673143c14a88_13 e s = true) :=
  confirmed_iff check_673143c14a88_13 e
set_option maxRecDepth 4096 in
example : tests check_673143c14a88_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十五条（节选）　鼓励在经开区兴办下列产业或者项目：（一）节能环保、信息技术、生物、高端装备制造、新能源、新材料等战略性新兴产业，文化创意产业和其他高新技术产业；（二）出口加工业、现代制造业和升级改造的传统产业；（三）金融、法律、会计、评估、咨询、保险等生产性服务业及现代物流业；（四）其他符合经开区产业布局和产业导向的商业、教育、文化、卫生、体育等项目。
连续编号分项核对·列举事项的分项归属
-/
def check_757eb7f43d28_15 : Rule :=
  ⟨"鼓励在经开区兴办下列产业或者项目：", .candidate, ["节能环保、信息技术、生物、高端装备制造、新能源、新材料等战略性新兴产业，文化创意产业和其他高新技术产业", "出口加工业、现代制造业和升级改造的传统产业", "金融、法律、会计、评估、咨询、保险等生产性服务业及现代物流业", "其他符合经开区产业布局和产业导向的商业、教育、文化、卫生、体育等项目"]⟩
theorem rule_757eb7f43d28_15 (e : Evidence) :
    confirmed check_757eb7f43d28_15 e = true ↔ e.sameCase = true ∧ e.common check_757eb7f43d28_15.head = .yes ∧
      (∃ s ∈ check_757eb7f43d28_15.items, matched check_757eb7f43d28_15 e s = true) ∧
      (requiresAll check_757eb7f43d28_15.mode = true → ∀ s ∈ check_757eb7f43d28_15.items, accounted check_757eb7f43d28_15 e s = true) :=
  confirmed_iff check_757eb7f43d28_15 e
set_option maxRecDepth 4096 in
example : tests check_757eb7f43d28_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
