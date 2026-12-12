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

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文
第十二条　申报传统村落，应当提交下列材料：
（一）村落的基本情况；
（二）村落的历史沿革、地方特色、历史文化价值的说明；
（三）传统格局和历史风貌的现状、文献资料；
（四）传统建（构）筑物、文物古迹清单及详细影像资料；
（五）非物质文化遗产项目情况说明；
（六）拟保护范围、保护目标；
（七）已采取的保护措施；
（八）其他需要提供的材料。
分项义务 · 「申报传统村落，应当提交下列材料：」
-/
def check_d2db3588535e_12 := review .obligation 8
theorem rule_d2db3588535e_12 (xs : List Item) :
    check_d2db3588535e_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d2db3588535e_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d2db3588535e_12 (List.replicate 8 .yes) = .clear := by decide
example : check_d2db3588535e_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_d2db3588535e_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文
第二十一条　市场开办者应当履行下列职责：
（一）与市场经营者签订商位租赁协议，明确双方权利义务，并建立市场经营者信息档案；
（二）建立经营秩序、环境保护、市容卫生、食品安全、公共安全、信用分类等管理制度，配备相应的食品安全、治安保卫、环境卫生等工作人员；
（三）按照产品种类合理设置交易区，悬挂分区标识，实行生熟、干湿分区销售；
（四）在市场显著位置公示市场开办者及管理人员基本信息、服务项目及收费标准、市场管理制度、食品安全信息、投诉举报电话等；
（五）设置公用计量器具，并定期检定合格；
（六）查验并留存食用农产品的合格证明、购货凭证等，对无合格证明或者购货凭证的食用农产品进行抽样检验或者快速检测合格后方可入场销售；
（七）设置食品从业人员健康检查、食品安全培训、不合格产品处置台账；
（八）保持通道畅通，劝阻制止占用公共区域经营、违规停放车辆等行为；
（九）保持农贸市场环境卫生整洁，设置符合标准的垃圾分类收集容器，及时清除污水、垃圾和废弃物，定期清掏污水管网，对农贸市场公共厕所进行保洁；
（十）设置鼠、蚊、蝇、蟑螂等病媒生物预防控制设施，确保市场病媒生物密度控制在国家规定的范围内；
（十一）配置符合消防技术标准和规范的消防设施、器材，设置消防安全标志标识，安装符合技术标准的视频监控等安防设备并确保正常运行，制定公共安全应急救援预案，定期开展应急培训演练和安全隐患排查，及时处置消除安全隐患；
（十二）法律、法规规定的其他职责。
分项义务 · 「市场开办者应当履行下列职责：」
-/
def check_f239a5ad7142_21 := review .obligation 12
theorem rule_f239a5ad7142_21 (xs : List Item) :
    check_f239a5ad7142_21 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_f239a5ad7142_21 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_f239a5ad7142_21 (List.replicate 12 .yes) = .clear := by decide
example : check_f239a5ad7142_21 (List.replicate 12 .unknown) = .pending := by decide
example : check_f239a5ad7142_21 (List.replicate 11 .no) = .wrongCount := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文
第二十二条　市场经营者应当遵守下列规定：
（一）亮证亮照经营，自产自销区农民除外；
（二）在规定时间进入市场指定地点或者区域经营，禁止占用市场公共区域经营或者流动经营；
（三）遵守食用农产品等进货查验记录制度，提供合格证明、购货凭证等单据，配合食用农产品等检测工作；
（四）使用合格计量器具，并按照规定明码标价；
（五）配备与所销售的食品的品种、数量相适应的销售和贮存场所，与有毒、有害场所以及其他污染源保持安全距离，保证食品质量安全所需的温度、湿度和环境等特殊要求；
（六）经营直接入口食品或者无需清洗直接加工的散装食品，设置并规范使用防尘、防蝇、防鼠设施，从业人员持有有效健康证，穿戴符合卫生标准；
（七）承担经营场所环境卫生管理义务，保持经营工具、商品干净整洁、摆放整齐，不得乱扔垃圾和杂物、乱倒污水；
（八）遵守安全生产管理规定，不得损坏消防设施、视频安防监控设备等，禁止明火作业、私拉乱接电线或者违规经营、储存、使用易燃易爆物品等行为，配合开展应急培训演练、安全隐患排查处置工作；
（九）法律、法规的其他规定。
分项义务 · 「市场经营者应当遵守下列规定：」
-/
def check_f239a5ad7142_22 := review .obligation 9
theorem rule_f239a5ad7142_22 (xs : List Item) :
    check_f239a5ad7142_22 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f239a5ad7142_22 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f239a5ad7142_22 (List.replicate 9 .yes) = .clear := by decide
example : check_f239a5ad7142_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_f239a5ad7142_22 (List.replicate 8 .no) = .wrongCount := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第十七条　设置道路临时停车泊位应当遵守下列规定：
（一）不得影响行人、车辆安全通行；
（二）符合区域道路停车总量控制要求；
（三）按照国家标准划设道路临时停车泊位标志和标线，对停车泊位进行编码；
（四）与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应；
（五）符合国家道路临时停车泊位施划规范的其他要求。
公安机关交通管理部门应当定期对设置道路临时停车泊位的路段进行评估，并根据评估结果，优化调整道路临时停车泊位。
分项义务 · 「设置道路临时停车泊位应当遵守下列规定：」
-/
def check_845971afebf1_17 := review .obligation 5
theorem rule_845971afebf1_17 (xs : List Item) :
    check_845971afebf1_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_845971afebf1_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_845971afebf1_17 (List.replicate 5 .yes) = .clear := by decide
example : check_845971afebf1_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_845971afebf1_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第二十五条　有下列情形之一的，不得收取停车服务费：
（一）在执行政府定价、政府指导价的机场、汽车站等交通枢纽的停车场停车时长不足十五分钟的；在执行政府定价、政府指导价的其他停车场停车时长不足三十分钟的；
（二）军车、警车、消防车、救护车、救灾抢险车、行政执法车等执行任务的；
（三）残疾人在公共停车场停放车辆的；
（四）在市、县级人民政府批准的免费时段和场所停放的；
（五）法律、法规规定的其他情形。
鼓励实行市场调节价的停车场对停车时长不足三十分钟的车辆免收停车服务费。
列举情形之一 · 「有下列情形之一的，不得收取停车服务费：」
-/
def check_845971afebf1_25 := review .alternative 5
theorem rule_845971afebf1_25 (xs : List Item) :
    check_845971afebf1_25 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_845971afebf1_25 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_845971afebf1_25 (List.replicate 5 .no) = .clear := by decide
example : check_845971afebf1_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_845971afebf1_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第二十七条　公共停车场经营者应当遵守下列规定：
（一）在停车场入口显著位置公示停车场名称、营业执照、备案证明、收费标准、停车泊位信息和监督电话等内容；
（二）制定经营服务、车辆停放、安全保卫、消防、防汛等制度和突发事件应急预案；
（三）维护停车秩序，保持停车场内通道畅通；
（四）按照规定标准收取停车服务费；
（五）按照核定的停车泊位停放车辆，不得超额停车，无正当理由不得拒绝提供停车服务；
（六）按照规定妥善保管车辆出入登记、视频监控等记录；
（七）法律、法规规定的其他事项。
分项义务 · 「公共停车场经营者应当遵守下列规定：」
-/
def check_845971afebf1_27 := review .obligation 7
theorem rule_845971afebf1_27 (xs : List Item) :
    check_845971afebf1_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_845971afebf1_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_845971afebf1_27 (List.replicate 7 .yes) = .clear := by decide
example : check_845971afebf1_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_845971afebf1_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第三十三条　道路临时停车泊位经营者应当履行下列职责：
（一）设置标志牌，公布管理单位信息、收费标准、停车泊位数量、停放时段、停放方向、停放车辆类型和监督投诉电话；
（二）制定、落实停车秩序巡查和监管制度；
（三）按照规定标准收取停车服务费；
（四）通过技术手段实现智能化管理；
（五）保持设施正常运行，并妥善保管车辆出入登记、视频或者图片等记录；
（六）法律、法规规定的其他事项。
分项义务 · 「道路临时停车泊位经营者应当履行下列职责：」
-/
def check_845971afebf1_33 := review .obligation 6
theorem rule_845971afebf1_33 (xs : List Item) :
    check_845971afebf1_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_845971afebf1_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_845971afebf1_33 (List.replicate 6 .yes) = .clear := by decide
example : check_845971afebf1_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_845971afebf1_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第三十四条　停车泊位使用者应当遵守下列规定：
（一）接受停车场管理人员的指挥调度，按照场内交通标志、标线有序停放车辆，不得占用或者堵塞人行道、应急通道、消防通道等；
（二）合理使用场内设施设备，不得破坏停车场相关设施设备；
（三）非残疾人专用车辆不得占用残疾人专用停车泊位；
（四）非充电需要，不得占用配备有充电设备的公共泊位；
（五）按照公示的收费标准支付停车服务费；
（六）法律、法规规定的其他事项。
分项义务 · 「停车泊位使用者应当遵守下列规定：」
-/
def check_845971afebf1_34 := review .obligation 6
theorem rule_845971afebf1_34 (xs : List Item) :
    check_845971afebf1_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_845971afebf1_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_845971afebf1_34 (List.replicate 6 .yes) = .clear := by decide
example : check_845971afebf1_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_845971afebf1_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第三十五条　驾驶员、乘务员应当遵守下列规定：
（一）服从管理，持证上岗，文明、安全行车；
（二）按照规定报清线路名称、车辆开往方向和停靠站点；
（三）按照运营班次、时间准时发车，在规定的区域停靠，不得滞站、甩站、拒载、甩客、强行揽客；
（四）保持车辆整洁、卫生，维护乘车秩序，为老、幼、病、残、孕以及其他需要帮助的乘客提供必要的帮助；
（五）及时处置突发事件，保护乘客安全，不得先于乘客弃车逃离；
（六）协助有关部门查处违法犯罪行为；
（七）法律、法规的其他规定。
分项义务 · 「驾驶员、乘务员应当遵守下列规定：」
-/
def check_a1349aab887a_35 := review .obligation 7
theorem rule_a1349aab887a_35 (xs : List Item) :
    check_a1349aab887a_35 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a1349aab887a_35 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a1349aab887a_35 (List.replicate 7 .yes) = .clear := by decide
example : check_a1349aab887a_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_a1349aab887a_35 (List.replicate 6 .no) = .wrongCount := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文
第六条　市、县级人民政府住房城乡建设主管部门负责本辖区物业管理活动的指导和监督管理，履行下列职责：
（一）制定物业管理相关政策措施；
（二）管理物业信用信息平台；
（三）组织街道办事处（乡镇人民政府）、居（村）民委员会、业主委员会及物业服务人等开展培训；
（四）指导、监督物业服务行业组织开展行业自律；
（五）宣传物业管理相关法律法规、政策；
（六）依法对建筑物及其附属设施维修资金的使用进行指导和监督管理；
（七）法律、法规规定的其他职责。
分项义务 · 「市、县级人民政府住房城乡建设主管部门负责本辖区物业管理活动的指导和监督管理，履行下列职责：」
-/
def check_098003c0081d_6 := review .obligation 7
theorem rule_098003c0081d_6 (xs : List Item) :
    check_098003c0081d_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_098003c0081d_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_098003c0081d_6 (List.replicate 7 .yes) = .clear := by decide
example : check_098003c0081d_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_098003c0081d_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文
第二十二条　业主委员会及其成员不得有下列行为：
（一）阻挠、抗拒业主大会或者业主依法行使权利，拒不执行业主共同决定事项；
（二）擅自决定续聘、选聘、解聘物业服务人；
（三）擅自决定业主共有部分经营管理使用、建筑物及其附属设施的维修资金筹集使用、业主共有资金的管理使用等重大事项；
（四）挪用、侵占物业共有部分、共用设施设备等业主共有财产或者擅自改变物业共有部分、共用设施设备的性质和用途；
（五）抬高、虚增、截留由业主支付的建筑物及其附属设施的维修资金、电梯检测维修费用以及业主共同支付的其他费用；
（六）明示暗示物业服务人减免物业费、停车费或者其他应当由其个人支付的费用，索取或者收受建设单位、物业服务人或者其他利害关系人的不正当利益；
（七）转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（八）擅自使用业主大会、业主委员会印章；
（九）打击、报复、诽谤、陷害有关投诉举报人；
（十）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（十一）违反法律、法规规定或者侵害业主合法权益的其他行为。
有前款行为的，业主、利害关系人有权向街道办事处（乡镇人民政府）及有关部门举报，有关部门应当依法处理。
分项禁止 · 「业主委员会及其成员不得有下列行为：」
-/
def check_098003c0081d_22 := review .prohibition 11
theorem rule_098003c0081d_22 (xs : List Item) :
    check_098003c0081d_22 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_098003c0081d_22 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_098003c0081d_22 (List.replicate 11 .no) = .clear := by decide
example : check_098003c0081d_22 (List.replicate 11 .unknown) = .pending := by decide
example : check_098003c0081d_22 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第二十条　集中式地表水饮用水水源二级保护区内，除遵守本条例第十九条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建排放污染物的建设项目；已建成的排放污染物的建设项目，由市、县级人民政府责令限期拆除或者关闭；
（二）禁止从事经营性取土和采石（砂）等活动；
（三）禁止围水造田；
（四）禁止使用农药；禁止丢弃农药、农药包装物或者清洗施药器械；限制使用化肥；
（五）禁止修建墓地；
（六）禁止丢弃及掩埋动物尸体；
（七）禁止设置畜禽养殖场、养殖小区；
（八）禁止从事网箱养殖、施肥养鱼、超标准养殖、投放暂存鱼、电鱼、炸鱼、毒鱼等污染饮用水水体的活动；
（九）从事旅游等活动的，应当按照规定采取措施，防止污染饮用水水体；
（十）道路、桥梁、码头及其他可能威胁饮用水水源安全的设施或者装置，应当设置独立的污染物收集、排放和处理系统及隔离设施。
分项义务 · 「集中式地表水饮用水水源二级保护区内，除遵守本条例第十九条规定外，还应当遵守下列规定：」
-/
def check_2e4ec1da35e5_20 := review .obligation 10
theorem rule_2e4ec1da35e5_20 (xs : List Item) :
    check_2e4ec1da35e5_20 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_2e4ec1da35e5_20 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_20 (List.replicate 10 .yes) = .clear := by decide
example : check_2e4ec1da35e5_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_20 (List.replicate 9 .no) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第二十一条　集中式地表水饮用水水源一级保护区内，除遵守本条例第十九条和第二十条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；已建成的与供水设施和保护水源无关的建设项目，由县级以上地方人民政府责令拆除或者关闭；
（二）禁止使用化肥；
（三）禁止与保护水源无关的船舶停靠、装卸；
（四）禁止在水体清洗机动车辆；
（五）禁止从事餐饮、旅游、游泳、垂钓或者其他可能污染水体的活动。
分项义务 · 「集中式地表水饮用水水源一级保护区内，除遵守本条例第十九条和第二十条规定外，还应当遵守下列规定：」
-/
def check_2e4ec1da35e5_21 := review .obligation 5
theorem rule_2e4ec1da35e5_21 (xs : List Item) :
    check_2e4ec1da35e5_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2e4ec1da35e5_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_21 (List.replicate 5 .yes) = .clear := by decide
example : check_2e4ec1da35e5_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第二十四条　市、县级人民政府生态环境主管部门应当履行下列职责：
（一）对辖区内集中式饮用水水源污染防治实施统一监督管理，组织协调有关部门开展保护区的污染防治；
（二）会同水行政等部门制定保护区环境保护和污染防治规划，经同级人民政府批准后组织实施；
（三）组织对保护区的水环境质量进行监测和评估，定期发布集中式饮用水水源环境质量监测信息；
（四）对保护区内影响水质的污染物排放行为及突发环境事件进行污染监测分析及调查处理；
（五）集中式饮用水水源受到污染可能威胁供水安全时，责令有关单位或者个人采取停止或者减少排放污染物等措施；
（六）法律、法规规定的其他保护管理职责。
分项义务 · 「市、县级人民政府生态环境主管部门应当履行下列职责：」
-/
def check_2e4ec1da35e5_24 := review .obligation 6
theorem rule_2e4ec1da35e5_24 (xs : List Item) :
    check_2e4ec1da35e5_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2e4ec1da35e5_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_24 (List.replicate 6 .yes) = .clear := by decide
example : check_2e4ec1da35e5_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第二十五条　市、县级人民政府水行政主管部门应当履行下列职责：
（一）合理配置水资源，协调做好集中式饮用水水源宏观调控工作；枯水季节或者重大旱情等造成水量不能满足取水要求的，应当优先保证生活用水；
（二）负责取水许可制度的组织实施和监督管理，配合相关部门完成饮用水水源保护区的划定、调整、撤销等工作；
（三）集中式饮用水水源地水土保持；
（四）保护区河道管理范围内违法违规建筑物、构筑物的依法查处；
（五）保护区内河道监管、清淤、垃圾清除及水库库区水源地垃圾清漂监督管理；
（六）集中式湖库型饮用水水源地的日常管理与保护；
（七）法律、法规规定的其他保护管理职责。
分项义务 · 「市、县级人民政府水行政主管部门应当履行下列职责：」
-/
def check_2e4ec1da35e5_25 := review .obligation 7
theorem rule_2e4ec1da35e5_25 (xs : List Item) :
    check_2e4ec1da35e5_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2e4ec1da35e5_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_25 (List.replicate 7 .yes) = .clear := by decide
example : check_2e4ec1da35e5_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第二十六条　市、县级人民政府农业农村和林业主管部门应当履行下列职责：
（一）组织、指导和监督保护区内的农业生产活动，鼓励发展绿色农业，支持有机农业，规划建设环水有机农业带，对符合条件的区域，大力推行退耕还林还草；
（二）保护区内渔业活动和水产养殖的监督管理，电鱼、毒鱼、炸鱼等违法活动的查处；
（三）防止农药、化肥、农膜、畜禽粪便等污染饮用水水源；
（四）保护区及其上游区域水源涵养林、自然植被、湿地的建设和管理；
（五）法律、法规规定的其他保护管理职责。
分项义务 · 「市、县级人民政府农业农村和林业主管部门应当履行下列职责：」
-/
def check_2e4ec1da35e5_26 := review .obligation 5
theorem rule_2e4ec1da35e5_26 (xs : List Item) :
    check_2e4ec1da35e5_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2e4ec1da35e5_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_26 (List.replicate 5 .yes) = .clear := by decide
example : check_2e4ec1da35e5_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第二十八条　市、县级人民政府卫生健康主管部门应当履行下列职责：
（一）配合有关部门做好饮用水水源突发事故预防和应急处理工作；
（二）法律、法规规定的其他保护管理职责。
分项义务 · 「市、县级人民政府卫生健康主管部门应当履行下列职责：」
-/
def check_2e4ec1da35e5_28 := review .obligation 2
theorem rule_2e4ec1da35e5_28 (xs : List Item) :
    check_2e4ec1da35e5_28 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_2e4ec1da35e5_28 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_28 (List.replicate 2 .yes) = .clear := by decide
example : check_2e4ec1da35e5_28 (List.replicate 2 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_28 (List.replicate 1 .no) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第二十九条　市、县级人民政府交通运输主管部门应当履行下列职责：
（一）保护区公路建设弃土监督管理，交通建设中的生态修复；
（二）保护区内交通穿越路段防撞护栏、事故导流槽、应急池等设施的建设管理；
（三）保护区内装载危险化学品、危险废物船舶的安全管理；
（四）船舶排放油类、生活污水、生活垃圾等污染物的监督管理；
（五）法律、法规规定的其他保护管理职责。
分项义务 · 「市、县级人民政府交通运输主管部门应当履行下列职责：」
-/
def check_2e4ec1da35e5_29 := review .obligation 5
theorem rule_2e4ec1da35e5_29 (xs : List Item) :
    check_2e4ec1da35e5_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2e4ec1da35e5_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_29 (List.replicate 5 .yes) = .clear := by decide
example : check_2e4ec1da35e5_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第三十条　市、县级人民政府公安机关应当履行下列职责：
（一）在保护区内划定禁止装载危险化学品、危险废物的车辆通行的区域，设置禁行、绕行和限速标志，加强对装载危险化学品、危险废物车辆的道路交通安全管理；
（二）配合相关部门开展保护区内电鱼、毒鱼、炸鱼等违法活动的查处；
（三）法律、法规规定的其他保护管理职责。
分项义务 · 「市、县级人民政府公安机关应当履行下列职责：」
-/
def check_2e4ec1da35e5_30 := review .obligation 3
theorem rule_2e4ec1da35e5_30 (xs : List Item) :
    check_2e4ec1da35e5_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2e4ec1da35e5_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_30 (List.replicate 3 .yes) = .clear := by decide
example : check_2e4ec1da35e5_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第三十一条　市、县级人民政府司法行政、新闻出版主管部门应当履行下列职责：
（一）饮用水水源保护法律法规的普及；
（二）组织、引导新闻媒体加强饮用水水源保护法律、法规和科学知识的宣传；
（三）法律、法规规定的其他保护管理职责。
分项义务 · 「市、县级人民政府司法行政、新闻出版主管部门应当履行下列职责：」
-/
def check_2e4ec1da35e5_31 := review .obligation 3
theorem rule_2e4ec1da35e5_31 (xs : List Item) :
    check_2e4ec1da35e5_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2e4ec1da35e5_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2e4ec1da35e5_31 (List.replicate 3 .yes) = .clear := by decide
example : check_2e4ec1da35e5_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_2e4ec1da35e5_31 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement
