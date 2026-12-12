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

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文
第十一条　在湿地内禁止从事下列行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）在湿地内以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动；开展观鸟、科学研究以及科普活动离鸟类过近，影响鸟类正常觅食和繁殖；
（六）向湿地引进和放生外来物种，确需引进的应当进行科学评估，并依法取得批准；
（七）在泥炭沼泽湿地开采泥炭或者擅自开采地下水；将泥炭沼泽湿地蓄水向外排放，因防灾减灾需要的除外；
（八）其他破坏湿地及其生态功能的行为。
分项禁止 · 「在湿地内禁止从事下列行为：」
-/
def check_238ce48a37bd_11 := review .prohibition 8
theorem rule_238ce48a37bd_11 (xs : List Item) :
    check_238ce48a37bd_11 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_238ce48a37bd_11 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_238ce48a37bd_11 (List.replicate 8 .no) = .clear := by decide
example : check_238ce48a37bd_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_238ce48a37bd_11 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文
第二十九条　驾驶人停放机动车应当遵守下列规定：
（一）在允许停放的时段停放；
（二）在停车泊位标线范围内停放，车身及运载货物不得超过停车泊位标线；
（三）按照标识方向或者道路顺行方向停放；
（四）不得占用、堵塞消防车通道，妨碍消防车通行；
（五）服从管理；
（六）法律、法规关于机动车停放的其他规定。
分项义务 · 「驾驶人停放机动车应当遵守下列规定：」
-/
def check_8f469c6285a3_29 := review .obligation 6
theorem rule_8f469c6285a3_29 (xs : List Item) :
    check_8f469c6285a3_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8f469c6285a3_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8f469c6285a3_29 (List.replicate 6 .yes) = .clear := by decide
example : check_8f469c6285a3_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_8f469c6285a3_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文
第二十二条　建设单位与城市绿化行政主管部门进行城市绿化工程建管交接时，应当符合下列条件：
（一）按照设计文件完成全部项目建设；
（二）植物长势良好，成活率达到国家、行业标准和其他强制性规定；
（三）附属设施和建筑小品保持完好；
（四）竣工验收合格，竣工资料齐全，竣工决算已由有关部门审定。
其他城市绿化工程的建管交接条件参照前款规定执行。
分项义务 · 「建设单位与城市绿化行政主管部门进行城市绿化工程建管交接时，应当符合下列条件：」
-/
def check_ef3f9f89286a_22 := review .obligation 4
theorem rule_ef3f9f89286a_22 (xs : List Item) :
    check_ef3f9f89286a_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ef3f9f89286a_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ef3f9f89286a_22 (List.replicate 4 .yes) = .clear := by decide
example : check_ef3f9f89286a_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_ef3f9f89286a_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为,是指遵守宪法和法律、法规，坚持社会主义核心价值体系，符合社会主义道德规范，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_13543cb89a2a_2 : Domain := ⟨"黑龙江省", "佳木斯市", "的文明行为促进工作", false⟩
def check_13543cb89a2a_2 := route domain_13543cb89a2a_2
theorem rule_13543cb89a2a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13543cb89a2a_2 p c fact other = .included ↔ territory domain_13543cb89a2a_2 p c ∧
    fact domain_13543cb89a2a_2.subject = .yes ∧ (domain_13543cb89a2a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13543cb89a2a_2 p c fact other
example : check_13543cb89a2a_2 "黑龙江省" "佳木斯市" (fun _ => .yes) .no = .included := by decide
example : check_13543cb89a2a_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13543cb89a2a_2 "黑龙江省" "佳木斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第四十五条　任何单位和个人在物业管理区域内不得有下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构；
（二）违法搭建建筑物、构筑物，损毁花、草、树木，侵占绿地；
（三）改变住宅外立面，在非承重外墙上开门、窗，擅自开挖、扩建地下室；
（四）损坏或者擅自占用、改动共用部位、共用设施设备，擅自设置烟道、排风、排水管道；
（五）擅自拆改燃气等管道和设施；
（六）侵占、损坏消防设施，占用消防通道，堵塞、封闭疏散通道及安全出口以及在建筑内的共用走道、楼梯间、安全出口处等公共区域停放电动车或者为电动车充电等；
（七）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品；
（八）赌博、利用封建迷信活动危害社会、饲养动物干扰他人正常生活等；
（九）法律、法规和管理规约禁止的其他行为。
有前款所列行为之一的，物业服务企业、业主委员会有权根据物业服务合同，或者依照法律、法规以及管理规约，要求行为人停止侵害、消除危险、排除妨害、赔偿损失；劝阻、制止无效的，物业服务企业、业主委员会应当及时报告有关行政主管部门，有关部门应当依法及时处理，相关业主和物业使用人应当积极予以配合。
分项禁止 · 「任何单位和个人在物业管理区域内不得有下列行为：」
-/
def check_1e496df3e292_45 := review .prohibition 9
theorem rule_1e496df3e292_45 (xs : List Item) :
    check_1e496df3e292_45 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_1e496df3e292_45 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_1e496df3e292_45 (List.replicate 9 .no) = .clear := by decide
example : check_1e496df3e292_45 (List.replicate 9 .unknown) = .pending := by decide
example : check_1e496df3e292_45 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第五十三条　市物业管理行政主管部门履行下列职责：
（一）研究制定物业管理相关政策和物业服务行业规范；
（二）指导和监督县（市）区物业管理行政主管部门物业管理工作；
（三）负责物业服务企业信用管理，开展物业服务企业及其项目负责人的信用信息征集、核查、监管和发布；
（四）负责对住宅专项维修资金的管理进行指导和监督；
（五）负责对物业管理招投标活动进行监管；
（六）负责调处重大物业管理矛盾纠纷；
（七）依法承担的其他职责。
分项义务 · 「市物业管理行政主管部门履行下列职责：」
-/
def check_1e496df3e292_53 := review .obligation 7
theorem rule_1e496df3e292_53 (xs : List Item) :
    check_1e496df3e292_53 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1e496df3e292_53 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1e496df3e292_53 (List.replicate 7 .yes) = .clear := by decide
example : check_1e496df3e292_53 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e496df3e292_53 (List.replicate 6 .no) = .wrongCount := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第五十四条　县（市）区物业管理行政主管部门履行下列职责：
（一）负责物业服务企业的日常指导和监督工作，指导和监督辖区内街道办事处或者乡（镇）人民政府履行物业管理监管职责；
（二）负责物业服务企业及其项目负责人物业管理工作考核、评价和信用信息采集工作；
（三）负责物业管理区域备案、物业承接查验备案、物业服务合同备案和物业服务招投标备案；
（四）负责新建住宅小区物业服务用房验收；
（五）负责调处物业管理矛盾纠纷；
（六）负责受理物业管理方面的行政处罚案件；
（七）依法承担的其他职责。
分项义务 · 「县（市）区物业管理行政主管部门履行下列职责：」
-/
def check_1e496df3e292_54 := review .obligation 7
theorem rule_1e496df3e292_54 (xs : List Item) :
    check_1e496df3e292_54 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1e496df3e292_54 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1e496df3e292_54 (List.replicate 7 .yes) = .clear := by decide
example : check_1e496df3e292_54 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e496df3e292_54 (List.replicate 6 .no) = .wrongCount := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第五十五条　街道办事处或者乡（镇）人民政府应当设置专门机构或者配备专职人员，履行下列职责：
（一）指导和监督业主大会成立和业主委员会选举、备案；
（二）指导和监督业主大会和业主委员会的日常工作；
（三）组织业主表决，聘请专业服务企业或者其他管理人为老旧小区提供服务；
（四）协助县（市）区物业管理行政主管部门做好物业服务企业日常监管、物业承接查验备案、物业项目交接、物业服务企业及其项目负责人信用信息采集等工作；
（五）召集物业管理联席会议、协调解决应急维修等重大物业管理问题和调处物业管理矛盾纠纷；
（六）协调居（村）民委员会、业主委员会和物业服务企业相互之间的关系；
（七）依法承担的其他职责。
居（村）民委员会应当配合街道办事处、乡（镇）人民政府履行前款规定职责。
分项义务 · 「街道办事处或者乡（镇）人民政府应当设置专门机构或者配备专职人员，履行下列职责：」
-/
def check_1e496df3e292_55 := review .obligation 7
theorem rule_1e496df3e292_55 (xs : List Item) :
    check_1e496df3e292_55 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1e496df3e292_55 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1e496df3e292_55 (List.replicate 7 .yes) = .clear := by decide
example : check_1e496df3e292_55 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e496df3e292_55 (List.replicate 6 .no) = .wrongCount := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第五十六条　市、县（市）区各有关部门履行下列职责：
（一）城乡建设部门负责物业管理区域内房屋工程质量验收的监督管理，督促建设单位履行保修义务，及时处理居民有关保修期内房屋工程质量方面的投诉，查处损坏或者擅自改变房屋承重结构、主体结构等违法行为；
（二）城乡规划部门负责查处改变住宅外立面，在非承重外墙开门、窗，擅自开挖、扩建地下室的违法行为；
（三）城市管理部门负责查处私搭乱建，占用和损毁花、草、树木和侵占绿地，私自张贴广告等违法违规行为；
（四）公安部门负责指导物业管理区域内治安防范工作，依法查处住宅小区内影响公共安全、公共秩序的违法行为，对消防、监控安防、车辆停放等开展监督检查；
（五）市场监督部门负责物业管理区域内的电梯、锅炉等特种设备的安全监察工作，查处特种设备安装、改造、维修和使用中的违法行为；负责物业管理区域内物业服务收费的监督管理，依法查处各类价格违法行为；查处在物业管理区域内提供虚假资料取得工商登记或者无照经营等违法行为；
（六）生态环境部门负责物业管理区域内生态环境监督管理，依法查处除建筑施工扬尘污染、城市焚烧沥青塑料垃圾等烟尘和恶臭污染、露天焚烧秸秆落叶等烟尘污染、燃放烟花爆竹污染以外的烟尘污染和具有经营性质的生产加工类噪声扰民等违法行为；
（七）卫生健康部门负责物业管理区域内传染病防治、生活饮用水的监督工作；
（八）人防部门负责物业管理区域内人防工程维护管理的监督检查工作。
分项义务 · 「市、县（市）区各有关部门履行下列职责：」
-/
def check_1e496df3e292_56 := review .obligation 8
theorem rule_1e496df3e292_56 (xs : List Item) :
    check_1e496df3e292_56 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1e496df3e292_56 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1e496df3e292_56 (List.replicate 8 .yes) = .clear := by decide
example : check_1e496df3e292_56 (List.replicate 8 .unknown) = .pending := by decide
example : check_1e496df3e292_56 (List.replicate 7 .no) = .wrongCount := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第二条　本市行政区域内电梯的制造、安装、改造、修理、使用管理、维护保养、检验检测、应急救援和监督管理活动，适用本条例。
本条例所称电梯的具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「本市行政区域内电梯的制造、安装、改造、修理、使用管理、维护保养、检验检测、应急救援和监督管理活动，适用本条例。」
-/
def domain_f9bdb0fbea7b_2 : Domain := ⟨"黑龙江省", "佳木斯市", "电梯的制造、安装、改造、修理、使用管理、维护保养、检验检测、应急救援和监督管理活动", false⟩
def check_f9bdb0fbea7b_2 := route domain_f9bdb0fbea7b_2
theorem rule_f9bdb0fbea7b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9bdb0fbea7b_2 p c fact other = .included ↔ territory domain_f9bdb0fbea7b_2 p c ∧
    fact domain_f9bdb0fbea7b_2.subject = .yes ∧ (domain_f9bdb0fbea7b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9bdb0fbea7b_2 p c fact other
example : check_f9bdb0fbea7b_2 "黑龙江省" "佳木斯市" (fun _ => .yes) .no = .included := by decide
example : check_f9bdb0fbea7b_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9bdb0fbea7b_2 "黑龙江省" "佳木斯市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第九条　项目建设单位应当遵守下列规定：
（一）依法采购符合建设工程设计要求的合格电梯；
（二）电梯机房应当符合电梯安全运行通风要求；
（三）新安装的载人电梯应当配备内置一键式紧急报警装置，紧急报警、接警讯息应当畅通。
分项义务 · 「项目建设单位应当遵守下列规定：」
-/
def check_f9bdb0fbea7b_9 := review .obligation 3
theorem rule_f9bdb0fbea7b_9 (xs : List Item) :
    check_f9bdb0fbea7b_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f9bdb0fbea7b_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f9bdb0fbea7b_9 (List.replicate 3 .yes) = .clear := by decide
example : check_f9bdb0fbea7b_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_f9bdb0fbea7b_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第十九条　电梯维护保养单位应当遵守下列规定：
（一）维护保养单位承接维护保养业务前，应当对电梯状态进行检查，并将检查结果书面告知使用管理单位；
（二）更换的电梯零部件具有产品质量合格证明；
（三）及时排除电梯故障或者事故隐患，暂时难以排除的，应当将解决方案书面通知使用管理单位，并告知使用管理单位故障或隐患排除前不得使用；
（四）法律、法规和安全技术规范规定的其他安全管理义务。
分项义务 · 「电梯维护保养单位应当遵守下列规定：」
-/
def check_f9bdb0fbea7b_19 := review .obligation 4
theorem rule_f9bdb0fbea7b_19 (xs : List Item) :
    check_f9bdb0fbea7b_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f9bdb0fbea7b_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f9bdb0fbea7b_19 (List.replicate 4 .yes) = .clear := by decide
example : check_f9bdb0fbea7b_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_f9bdb0fbea7b_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第二十条　电梯维护保养单位不得实施下列行为：
（一）聘用无维护保养资格人员；
（二）拆除电梯安全保护装置、短接安全回路；
（三）使用报废零部件用于维护保养业务；
（四）采用更改软件程序、变动硬件设施等技术手段设置技术障碍，影响电梯正常运行。
分项禁止 · 「电梯维护保养单位不得实施下列行为：」
-/
def check_f9bdb0fbea7b_20 := review .prohibition 4
theorem rule_f9bdb0fbea7b_20 (xs : List Item) :
    check_f9bdb0fbea7b_20 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f9bdb0fbea7b_20 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f9bdb0fbea7b_20 (List.replicate 4 .no) = .clear := by decide
example : check_f9bdb0fbea7b_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_f9bdb0fbea7b_20 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
