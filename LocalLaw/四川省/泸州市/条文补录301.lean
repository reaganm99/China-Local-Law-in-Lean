import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第六条　市人民政府设立的历史文化名城保护委员会（以下简称"保护委员会"），由市人民政府及其相关部门、县（区）人民政府的主要负责人组成，其产生、任期和议事规则，由市人民政府制定。
保护委员会应当履行下列职责：
（一）统筹、协调和监督全市的历史风貌建筑保护工作；
（二）审议历史风貌建筑保护名录及其相关保护规划，并督促落实；
（三）推动历史风貌建筑保护工作中重大政策措施的实施；
（四）研究和解决与历史风貌建筑保护有关的其他重大事项。
保护委员会的日常工作，由市人民政府住房城乡建设主管部门承担。
分项义务 · 「保护委员会应当履行下列职责：」
-/
def check_05671ee0ffd9_6 := review .obligation 4
theorem rule_05671ee0ffd9_6 (xs : List Item) :
    check_05671ee0ffd9_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_05671ee0ffd9_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_05671ee0ffd9_6 (List.replicate 4 .yes) = .clear := by decide
example : check_05671ee0ffd9_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_05671ee0ffd9_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第三十条　历史文化街区保护规划应当包括下列内容：
（一）评估历史文化价值、特点和存在的问题；
（二）确定保护原则和保护内容；
（三）确定保护范围，包括核心保护范围和建设控制地带界限，制定相应的保护控制措施；
（四）提出保护范围内建(构)筑物和环境要素的分类保护整治要求；
（五）提出延续继承和弘扬传统文化、保护非物质文化遗产的内容和规划措施；
（六）提出改善交通等基础设施、公共服务设施、居住环境的规划方案；
（七）提出规划实施保障措施。
分项义务 · 「历史文化街区保护规划应当包括下列内容：」
-/
def check_05671ee0ffd9_30 := review .obligation 7
theorem rule_05671ee0ffd9_30 (xs : List Item) :
    check_05671ee0ffd9_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_05671ee0ffd9_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_05671ee0ffd9_30 (List.replicate 7 .yes) = .clear := by decide
example : check_05671ee0ffd9_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_05671ee0ffd9_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第四十五条　市、县（区）人民政府住房城乡建设主管部门应当会同同级城乡规划和文物主管部门建立历史风貌建筑保护档案。保护档案应当包括下列内容：
（一）普查获取的资料；
（二）有关保护对象的文化艺术特征、历史特征、历史沿革、历史事件、名人轶事和技术资料等；
（三）使用现状和权属变化情况；
（四）保护图则、保护规划；
（五）设计、测绘信息资料；
（六）修缮、装饰装修、迁移、拆除过程中形成的文字、图纸、图片和影像等资料；
（七）其他需要保存的资料。
分项义务 · 「保护档案应当包括下列内容：」
-/
def check_05671ee0ffd9_45 := review .obligation 7
theorem rule_05671ee0ffd9_45 (xs : List Item) :
    check_05671ee0ffd9_45 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_05671ee0ffd9_45 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_05671ee0ffd9_45 (List.replicate 7 .yes) = .clear := by decide
example : check_05671ee0ffd9_45 (List.replicate 7 .unknown) = .pending := by decide
example : check_05671ee0ffd9_45 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第三十四条　在公共秩序方面，公民应当遵守下列规范：
（一）言行举止文明，衣着得体；
（二）在需要安静的场所保持安静；
（三）等候服务时依次排队，有序礼让；
（四）乘坐电梯先出后进，上下楼梯靠右侧通行；
（五）就诊或者探视时，遵守医疗机构各项诊疗服务制度，尊重和配合医护人员工作；
（六）突发事件发生时，服从指挥，配合各项应急处置措施；
（七）其他应当遵守的公共场所规范。
分项义务 · 「在公共秩序方面，公民应当遵守下列规范：」
-/
def check_7271edafc76c_34 := review .obligation 7
theorem rule_7271edafc76c_34 (xs : List Item) :
    check_7271edafc76c_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7271edafc76c_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7271edafc76c_34 (List.replicate 7 .yes) = .clear := by decide
example : check_7271edafc76c_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_7271edafc76c_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第三十五条　在公共卫生方面，公民应当遵守下列规范：
（一）不随地吐痰、便溺；
（二）不乱扔烟蒂、果皮纸屑等废弃物；
（三）不在道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品；
（四）保持公共厕所卫生，文明如厕；
（五）不在禁烟区域吸烟，在非禁烟区域吸烟时应当合理避开他人；
（六）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（七）其他应当遵守的公共卫生规范。
分项义务 · 「在公共卫生方面，公民应当遵守下列规范：」
-/
def check_7271edafc76c_35 := review .obligation 7
theorem rule_7271edafc76c_35 (xs : List Item) :
    check_7271edafc76c_35 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7271edafc76c_35 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7271edafc76c_35 (List.replicate 7 .yes) = .clear := by decide
example : check_7271edafc76c_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_7271edafc76c_35 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第三十六条　在生态文明方面，公民应当遵守下列规范：
（一）节约资源，减少生活垃圾，按照规定进行垃圾分类；
（二）不向江、河、湖泊等水体倾倒排泄物、污染物和废弃物；
（三）积极参加植树造林，自觉保护山体和森林资源；
（四）不非法伤害、捕捉、猎杀、买卖和食用野生动物，不非法买卖、使用野生动物制品；
（五）其他应当遵守的环境保护规范。
分项义务 · 「在生态文明方面，公民应当遵守下列规范：」
-/
def check_7271edafc76c_36 := review .obligation 5
theorem rule_7271edafc76c_36 (xs : List Item) :
    check_7271edafc76c_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7271edafc76c_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7271edafc76c_36 (List.replicate 5 .yes) = .clear := by decide
example : check_7271edafc76c_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_7271edafc76c_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第三十七条　在网络文明方面，公民应当遵守下列规范：
（一）不从事侵犯他人名誉、隐私、知识产权和其他合法权益的活动；
（二）拒绝有害身心健康的网络作品和产品；
（三）摒弃低俗和具有迷信、淫秽、暴力等内容的信息；
（四）不传播虚假信息或者其他未经证实的信息；
（五）其他应当遵守的网络管理规范。
分项义务 · 「在网络文明方面，公民应当遵守下列规范：」
-/
def check_7271edafc76c_37 := review .obligation 5
theorem rule_7271edafc76c_37 (xs : List Item) :
    check_7271edafc76c_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7271edafc76c_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7271edafc76c_37 (List.replicate 5 .yes) = .clear := by decide
example : check_7271edafc76c_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_7271edafc76c_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第三十八条　在社区文明方面，公民应当遵守下列规范：
（一）不占用共有楼梯间、楼道、巷道存放物品和堆放垃圾；
（二）不在城镇住宅区内饲养家禽家畜，不占用公共区域种植蔬果和晾晒衣物；
（三）不占用疏散通道、安全出口、公共绿地等公共区域停放车辆；
（四）饲养宠物应当避免伤害、惊扰他人，不虐待和遗弃宠物；
（五）不从建筑物内向外抛掷物品；
（六）进行装饰装修或者从事文化、娱乐、健身和经营等活动的，采取有效措施，避免干扰他人正常生活和工作；
（七）其他应当遵守的社区管理规范。
分项义务 · 「在社区文明方面，公民应当遵守下列规范：」
-/
def check_7271edafc76c_38 := review .obligation 7
theorem rule_7271edafc76c_38 (xs : List Item) :
    check_7271edafc76c_38 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7271edafc76c_38 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7271edafc76c_38 (List.replicate 7 .yes) = .clear := by decide
example : check_7271edafc76c_38 (List.replicate 7 .unknown) = .pending := by decide
example : check_7271edafc76c_38 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第三十九条　在文明养犬方面，公民应当遵守下列规范：
（一）未经批准，不在限养区饲养烈性犬只；
（二）主动将犬只送动物防疫机构注射狂犬病疫苗，取得犬只免疫证明；
（三）不携带犬只乘坐公共交通工具和进入明示禁止犬只进入的公共场所；
（四）携犬只出户的，由完全民事行为能力人使用牵引绳牵引，并主动避让路人，及时清除犬只粪便；
（五）携犬只乘坐电梯或者出入人员密集场所，采取为犬只配戴嘴套、将犬只装入犬袋犬笼等安全防范措施；
（六）其他应当遵守的养犬管理规范。
执行公务的军警犬、盲人携带的导盲犬和肢残人士携带的互助犬依照相关法律法规执行。
分项义务 · 「在文明养犬方面，公民应当遵守下列规范：」
-/
def check_7271edafc76c_39 := review .obligation 6
theorem rule_7271edafc76c_39 (xs : List Item) :
    check_7271edafc76c_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7271edafc76c_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7271edafc76c_39 (List.replicate 6 .yes) = .clear := by decide
example : check_7271edafc76c_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_7271edafc76c_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第四十一条　在文明旅游方面，公民应当遵守下列规范：
（一）尊重当地风俗习惯；
（二）遵守景区景点秩序，服从管理；
（三）爱护文物古迹；
（四）爱护景区景点公共设施、花草树木，维护景区环境；
（五）其他应当遵守的文明旅游规范。
分项义务 · 「在文明旅游方面，公民应当遵守下列规范：」
-/
def check_7271edafc76c_41 := review .obligation 5
theorem rule_7271edafc76c_41 (xs : List Item) :
    check_7271edafc76c_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7271edafc76c_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7271edafc76c_41 (List.replicate 5 .yes) = .clear := by decide
example : check_7271edafc76c_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_7271edafc76c_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第三十一条　街道办事处（乡镇人民政府）履行下列职责：
（一）组织、指导、协调本辖区内业主大会的设立、业主委员会选举、换届，办理相关备案手续；
（二）指导、督促业主大会、业主委员会、物业服务人依法履行职责；
（三）接受业主申请，依法组建物业管理委员会；
（四）调解处理物业管理纠纷，协调社区建设与物业管理的关系；
（五）实施应急物业服务机制，确定应急物业服务人；
（六）指导、监督业主大会、业主委员会组织实施物业服务招投标活动；
（七）指导和监督物业管理项目的移交；
（八）协调和监督老旧小区、散居楼栋等物业管理；
（九）法律、法规规定的与物业管理活动相关的其他职责。
街道办事处（乡镇人民政府）应当建立物业管理联席会议制度。联席会议由街道办事处（乡镇人民政府）召集，住房城乡建设、公安、民政、城市管理等部门和居（村）民委员会、人民调解组织、业主委员会、物业服务人、专业经营单位等各方代表参加，具体解决物业管理及其监督管理活动中的相关问题。
未产生业主委员会或者业主委员会不履行职责的，紧急情况下，居（村）民委员会应当根据业主的要求代为提出申请使用维修资金。
分项义务 · 「街道办事处（乡镇人民政府）履行下列职责：」
-/
def check_a28ed77b1bf1_31 := review .obligation 9
theorem rule_a28ed77b1bf1_31 (xs : List Item) :
    check_a28ed77b1bf1_31 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a28ed77b1bf1_31 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a28ed77b1bf1_31 (List.replicate 9 .yes) = .clear := by decide
example : check_a28ed77b1bf1_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_a28ed77b1bf1_31 (List.replicate 8 .no) = .wrongCount := by decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第十二条　单位、家庭和个人在投放生活垃圾时应当遵守下列规定：
（一）可回收物应当投放至可回收物收集容器、收集点，或者交售给再生资源回收站点、回收经营者；
（二）有害垃圾应当按照标识分类投放至有害垃圾收集容器，或者送至有害垃圾回收点；
（三）厨余垃圾应当先沥出水分，再投放至厨余垃圾收集容器；
（四）其他垃圾应当投放至指定的其他垃圾收集容器。
废弃家具、电器电子产品等体积大、整体性强，或者需要拆分再处理的大件生活垃圾，应当投放至指定地点，或者预约再生资源回收企业、生活垃圾分类服务单位等上门回收。
分项义务 · 「单位、家庭和个人在投放生活垃圾时应当遵守下列规定：」
-/
def check_9ddc0d9a03f8_12 := review .obligation 4
theorem rule_9ddc0d9a03f8_12 (xs : List Item) :
    check_9ddc0d9a03f8_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ddc0d9a03f8_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ddc0d9a03f8_12 (List.replicate 4 .yes) = .clear := by decide
example : check_9ddc0d9a03f8_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ddc0d9a03f8_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第十九条　生活垃圾分类收集、运输单位应当遵守下列规定：
（一）根据生活垃圾的种类、数量、作业时间等要求，配备相应的运输车辆、安全设备和作业人员；
（二）运输车辆应当喷涂分类标识，在运输过程中保持密闭、整洁，不得丢弃、遗撒生活垃圾；
（三）为运输车辆安装定位和监控系统，并与生活垃圾分类管理信息平台联网；
（四）按照规定的时间、频次、路线和要求分类收集、运输生活垃圾，不得混合收集、运输已分类的生活垃圾；
（五）公开联系电话，建立管理台账，记录生活垃圾来源、种类、数量、去向等情况，并定期向县（区）人民政府环境卫生主管部门报告；
（六）制定应急预案并报县（区）人民政府环境卫生主管部门备案。
分类收集、运输单位发现生活垃圾不符合分类要求的，应当向管理责任人提出；拒不改正的，向县（区）人民政府环境卫生主管部门报告。
分项义务 · 「生活垃圾分类收集、运输单位应当遵守下列规定：」
-/
def check_9ddc0d9a03f8_19 := review .obligation 6
theorem rule_9ddc0d9a03f8_19 (xs : List Item) :
    check_9ddc0d9a03f8_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9ddc0d9a03f8_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9ddc0d9a03f8_19 (List.replicate 6 .yes) = .clear := by decide
example : check_9ddc0d9a03f8_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_9ddc0d9a03f8_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第二十二条　生活垃圾分类处理单位应当遵守下列规定：
（一）根据生活垃圾的种类、数量、作业时间等要求，配备相应的处理设施设备、安全设备和作业人员，对接收的已分类的生活垃圾进行分类处理；
（二）安装生活垃圾处理计量系统，与生活垃圾分类管理信息平台联网；
（三）建立管理台账，记录每日接收、处理生活垃圾的种类、数量，以及资源化利用产品质量检验报告、出厂销售流向等情况，并按照要求向县（区）人民政府环境卫生主管部门报送台账信息；
（四）不得擅自停业、歇业；
（五）定期向社会公开排放的主要污染物名称、排放方式、排放浓度和总量，以及生活垃圾处理设施的运行情况等；
（六）遵守安全生产管理相关法律法规，安全处理已分类的生活垃圾，制定应急预案并向县（区）人民政府环境卫生主管部门备案；
（七）执行其他操作规程和行业规范。
分项义务 · 「生活垃圾分类处理单位应当遵守下列规定：」
-/
def check_9ddc0d9a03f8_22 := review .obligation 7
theorem rule_9ddc0d9a03f8_22 (xs : List Item) :
    check_9ddc0d9a03f8_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9ddc0d9a03f8_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9ddc0d9a03f8_22 (List.replicate 7 .yes) = .clear := by decide
example : check_9ddc0d9a03f8_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_9ddc0d9a03f8_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文
第二十九条　技艺代表人具有下列情形之一的，应当退出名录：
（一）丧失传承能力，难以履行传承义务的；
（二）损害“技艺代表人”自身名誉，造成不良社会影响的；
（三）其他应当退出的情形。
有前款第二项规定情形的，由市人民政府取消其技艺代表人资格。
列举情形之一 · 「技艺代表人具有下列情形之一的，应当退出名录：」
-/
def check_98c468a8704c_29 := review .alternative 3
theorem rule_98c468a8704c_29 (xs : List Item) :
    check_98c468a8704c_29 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_98c468a8704c_29 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_98c468a8704c_29 (List.replicate 3 .no) = .clear := by decide
example : check_98c468a8704c_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_98c468a8704c_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第十四条　公民、法人和其他组织不得实施下列行为：
（一）违法在建（构）筑物加层、开挖地下室、在外墙开门开窗、在公共区域搭建建（构）筑物等；
（二）承接违法建设项目施工，向违法建设提供水、电、气等接驳；
（三）利用违法建构（筑）物获取利益；
（四）其他违法建设行为。
分项禁止 · 「公民、法人和其他组织不得实施下列行为：」
-/
def check_c33ddbb2cd12_14 := review .prohibition 4
theorem rule_c33ddbb2cd12_14 (xs : List Item) :
    check_c33ddbb2cd12_14 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c33ddbb2cd12_14 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c33ddbb2cd12_14 (List.replicate 4 .no) = .clear := by decide
example : check_c33ddbb2cd12_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_c33ddbb2cd12_14 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
