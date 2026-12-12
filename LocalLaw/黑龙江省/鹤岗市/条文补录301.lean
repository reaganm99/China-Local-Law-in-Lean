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

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第六十七条　适用地方性法规时，应当遵循下列原则：
（一）下位法与上位法规定不一致的，适用上位法的规定；
（二）特别规定与一般规定不一致的，适用特别规定；
（三）新的规定与旧的规定不一致的，适用新的规定；
（四）不溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定除外。
分项义务 · 「适用地方性法规时，应当遵循下列原则：」
-/
def check_b2cfa1cf6481_67 := review .obligation 4
theorem rule_b2cfa1cf6481_67 (xs : List Item) :
    check_b2cfa1cf6481_67 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b2cfa1cf6481_67 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b2cfa1cf6481_67 (List.replicate 4 .yes) = .clear := by decide
example : check_b2cfa1cf6481_67 (List.replicate 4 .unknown) = .pending := by decide
example : check_b2cfa1cf6481_67 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文
第十六条　公园广场管理机构应当履行下列职责：
（一）建立健全公园广场各项管理制度；
（二）保持公园广场设备设施、绿化景观和容貌良好；
（三）管理公园广场内健身、娱乐等活动；
（四）引导公众参与公园广场保护和管理活动；
（五）维护正常游览秩序，制止破坏公园广场设施、景观的行为；
（六）制定突发事件应急预案；
（七）建立公园广场档案并依法予以妥善保管；
（八）公园广场行政主管部门规定的其他职责。
分项义务 · 「公园广场管理机构应当履行下列职责：」
-/
def check_2908e4d3bf54_16 := review .obligation 8
theorem rule_2908e4d3bf54_16 (xs : List Item) :
    check_2908e4d3bf54_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2908e4d3bf54_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2908e4d3bf54_16 (List.replicate 8 .yes) = .clear := by decide
example : check_2908e4d3bf54_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_2908e4d3bf54_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文
第二十九条　在公园广场内应当遵守下列规定：
（一）不得在非开放时间进入公园广场，不得在非指定区域打陀螺、甩鞭子、轮滑、滑冰、踢球、骑行、烧烤、游泳、垂钓、宿营和放飞孔明灯、风筝等空飘物；
（二）不得携带易燃易爆及其他危险品进入公园广场，不得焚烧枯枝落叶、燃烧物品；
（三）不得赤膊、随地吐痰、便溺和乱扔果皮果核、纸屑、烟蒂、口香糖及其他物品；
（四）不得擅自散发宣传品，不得在地面、树木及各类设施上喷涂、刻画和张贴；
（五）不得洗晒衣物、贩卖物品、拾荒行乞和进行丧葬等活动；
（六）不得攀爬、损坏园林建筑、雕塑，不得损坏、移动座椅、牌示、照明、安全、保洁等设施；
（七）不得损毁草坪、花卉、树木；
（八）不得捕捞、捕捉、恐吓、投打和伤害动物；
（九）未经公园广场管理机构允许，不得放生、投喂动物或者种植植物；
（十）不得从事其他违反法律、法规和公序良俗的活动。
分项义务 · 「在公园广场内应当遵守下列规定：」
-/
def check_2908e4d3bf54_29 := review .obligation 10
theorem rule_2908e4d3bf54_29 (xs : List Item) :
    check_2908e4d3bf54_29 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_2908e4d3bf54_29 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_2908e4d3bf54_29 (List.replicate 10 .yes) = .clear := by decide
example : check_2908e4d3bf54_29 (List.replicate 10 .unknown) = .pending := by decide
example : check_2908e4d3bf54_29 (List.replicate 9 .no) = .wrongCount := by decide

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文
第十一条　在湿地内禁止从事下列行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）在湿地内以水鸟为保护对象的自然保护地及其他重要栖息地内从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动；开展观鸟、科学研究以及科普活动距离鸟类过近，影响鸟类正常觅食和繁殖；
（六）向湿地引进和放生外来物种，确需引进的应当进行科学评估，并依法取得批准；
（七）开采泥炭或者擅自开采地下水；将湿地蓄水向外排放，因防灾减灾需要的除外；
（八）其他破坏湿地及其生态功能的行为。
分项禁止 · 「在湿地内禁止从事下列行为：」
-/
def check_8b0888674abe_11 := review .prohibition 8
theorem rule_8b0888674abe_11 (xs : List Item) :
    check_8b0888674abe_11 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_8b0888674abe_11 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_8b0888674abe_11 (List.replicate 8 .no) = .clear := by decide
example : check_8b0888674abe_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_8b0888674abe_11 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第三十六条　以划拨方式取得国有土地使用权的建设项目，在依法报送有关部门批准或者核准前，向市、县城乡规划主管部门申请核发选址意见书时，应当提交下列材料：
(一)建设项目选址申请书；
(二)符合规划审批要求且能够反映拟建项目用地位置以及周围空间关系的规定比例尺的现状地形图；
(三)建设项目土地权属证明文件。
市政管线工程项目还应当提供拟建工程示意图并由相关主管部门出具意见。
分项义务 · 「以划拨方式取得国有土地使用权的建设项目，在依法报送有关部门批准或者核准前，向市、县城乡规划主管部门申请核发选址意见书时，应当提交下列材料：」
-/
def check_f83da281729f_36 := review .obligation 3
theorem rule_f83da281729f_36 (xs : List Item) :
    check_f83da281729f_36 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f83da281729f_36 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f83da281729f_36 (List.replicate 3 .yes) = .clear := by decide
example : check_f83da281729f_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_f83da281729f_36 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第三十七条　以出让方式取得国有土地使用权的建设项目，向市、县城乡规划主管部门领取建设用地规划许可证时，应当提交下列材料：
(一)建设项目用地规划许可申请书；
(二)建设项目批准、核准、备案文件；
(三)国有土地使用权出让合同。
以划拨方式取得国有土地使用权的建设项目，建设单位向市、县城乡规划主管部门申请建设用地规划许可证时，应当提供前款第一项、第二项规定的材料。
因转让国有土地使用权等原因，致使建设主体名称变更的，建设单位或者个人应当持国有土地使用权转让合同，变更后的建设项目批准、核准、备案文件，原建设用地规划许可证，向城乡规划主管部门申请换发建设用地规划许可证。
转让国有土地使用权不得变更规划条件。
分项义务 · 「以出让方式取得国有土地使用权的建设项目，向市、县城乡规划主管部门领取建设用地规划许可证时，应当提交下列材料：」
-/
def check_f83da281729f_37 := review .obligation 3
theorem rule_f83da281729f_37 (xs : List Item) :
    check_f83da281729f_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f83da281729f_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f83da281729f_37 (List.replicate 3 .yes) = .clear := by decide
example : check_f83da281729f_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_f83da281729f_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第四十条　建设单位或者个人申请办理建设工程规划许可证，应当提交下列材料：
(一)建设工程规划许可申请书；
(二)使用土地的有关权属证明文件；
(三)建设工程设计方案；
(四)法律、法规、规章规定的其他材料。
重要地块和重要建筑物的建设，还应当提交经城乡规划委员会审查通过的建设工程设计方案；需要编制修建性详细规划的建设项目，还应当提交修建性详细规划。属于原有建筑物改建、扩建的，还应当提供房屋产权证明。
在已建成的城市道路上进行结构改造、维修的项目以及地下管线建设项目，应当提供本条第一款第一项、第三项规定的材料。
分项义务 · 「建设单位或者个人申请办理建设工程规划许可证，应当提交下列材料：」
-/
def check_f83da281729f_40 := review .obligation 4
theorem rule_f83da281729f_40 (xs : List Item) :
    check_f83da281729f_40 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f83da281729f_40 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f83da281729f_40 (List.replicate 4 .yes) = .clear := by decide
example : check_f83da281729f_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_f83da281729f_40 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文
第二条　本市行政区域内城市供热用热以及相关管理活动，适用本规定。
地域和事项 · 「本市行政区域内城市供热用热以及相关管理活动，适用本规定。」
-/
def domain_1231b0edbeaa_2 : Domain := ⟨"黑龙江省", "鹤岗市", "城市供热用热以及相关管理活动", false⟩
def check_1231b0edbeaa_2 := route domain_1231b0edbeaa_2
theorem rule_1231b0edbeaa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1231b0edbeaa_2 p c fact other = .included ↔ territory domain_1231b0edbeaa_2 p c ∧
    fact domain_1231b0edbeaa_2.subject = .yes ∧ (domain_1231b0edbeaa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1231b0edbeaa_2 p c fact other
example : check_1231b0edbeaa_2 "黑龙江省" "鹤岗市" (fun _ => .yes) .no = .included := by decide
example : check_1231b0edbeaa_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1231b0edbeaa_2 "黑龙江省" "鹤岗市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文
第十七条　城市公厕应当确定专人管理、维护，公厕环境应当符合下列要求：
（一）保持卫生整洁，无卫生死角；
（二）及时清理地面、厕位、纸篓；
（三）标牌净、地面净、厕位净、墙壁净、门窗净、周边净；
（四）无堵塞污物、无地面积水、无积尘蛛网、无蚊蝇、无异味；
（五）清洁工具、物品摆放有序；
（六）城市公厕管理的其他要求。
若遇公共卫生紧急情况，城市公厕管理单位应当配合人民政府做好应急处置工作。
分项义务 · 「城市公厕应当确定专人管理、维护，公厕环境应当符合下列要求：」
-/
def check_1f9db7944e8a_17 := review .obligation 6
theorem rule_1f9db7944e8a_17 (xs : List Item) :
    check_1f9db7944e8a_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1f9db7944e8a_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1f9db7944e8a_17 (List.replicate 6 .yes) = .clear := by decide
example : check_1f9db7944e8a_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_1f9db7944e8a_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文
第二条　本市行政区域内城镇居民住宅区的消防安全管理，适用本条例。
本条例所称居民住宅区，是指供城镇居民居住使用的建筑及配套的设施、设备所在的区域和相关场地。
地域和事项 · 「本市行政区域内城镇居民住宅区的消防安全管理，适用本条例。」
-/
def domain_c95a34ffa890_2 : Domain := ⟨"黑龙江省", "鹤岗市", "城镇居民住宅区的消防安全管理", false⟩
def check_c95a34ffa890_2 := route domain_c95a34ffa890_2
theorem rule_c95a34ffa890_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c95a34ffa890_2 p c fact other = .included ↔ territory domain_c95a34ffa890_2 p c ∧
    fact domain_c95a34ffa890_2.subject = .yes ∧ (domain_c95a34ffa890_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c95a34ffa890_2 p c fact other
example : check_c95a34ffa890_2 "黑龙江省" "鹤岗市" (fun _ => .yes) .no = .included := by decide
example : check_c95a34ffa890_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c95a34ffa890_2 "黑龙江省" "鹤岗市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文
第二十一条　为加强对居民住宅区内电动车消防安全管理，任何单位和个人不得实施下列行为：
（一）在建筑物的公共门厅、共用走廊、楼梯间、疏散通道、安全出口等公共区域，消防车通道及其两侧影响通行的区域，国家规定禁止电动车停放、充电的室内区域停放、充电；
（二）违反用电安全要求私拉电线和插座为电动车充电；
（三）携带电动车或者其蓄电池进入电梯轿厢；
（四）法律、法规规定的其他影响居民住宅区消防安全的行为。
分项禁止 · 「为加强对居民住宅区内电动车消防安全管理，任何单位和个人不得实施下列行为：」
-/
def check_c95a34ffa890_21 := review .prohibition 4
theorem rule_c95a34ffa890_21 (xs : List Item) :
    check_c95a34ffa890_21 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c95a34ffa890_21 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c95a34ffa890_21 (List.replicate 4 .no) = .clear := by decide
example : check_c95a34ffa890_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_c95a34ffa890_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文
第十四条　装饰装修垃圾管理责任人应当履行下列职责：
（一）明确管理责任区内装饰装修垃圾投放规范，按照建筑垃圾暂存设施、场所设置规范设置装饰装修垃圾暂存设施、场所，督促装饰装修垃圾产生单位和个人按照规范投放；
（二）劝阻、制止违法投放行为，对不听劝阻的，及时报告县（区）市容环境卫生主管部门；
（三）按照随产随清的原则及时联系经依法核准的运输单位清运，并将相关信息告知县（区）市容环境卫生主管部门。
分项义务 · 「装饰装修垃圾管理责任人应当履行下列职责：」
-/
def check_2c926536c027_14 := review .obligation 3
theorem rule_2c926536c027_14 (xs : List Item) :
    check_2c926536c027_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2c926536c027_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2c926536c027_14 (List.replicate 3 .yes) = .clear := by decide
example : check_2c926536c027_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_2c926536c027_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文
第十五条　装饰装修垃圾产生单位和个人应当遵守下列规定：
（一）在装饰装修前将装修时间、地点、规模等信息告知管理责任人；
（二）将装饰装修垃圾袋装收集，及时交由经依法核准的运输单位运送或者堆放到管理责任人确定的暂存设施、场所；
（三）不得将装饰装修垃圾混入生活垃圾；
（四）法律法规的其他规定。
县（区）市容环境卫生主管部门和乡镇人民政府、街道办事处应当对装饰装修垃圾产生单位和个人投放、清运装饰装修垃圾给予指导、服务和监督。
分项义务 · 「装饰装修垃圾产生单位和个人应当遵守下列规定：」
-/
def check_2c926536c027_15 := review .obligation 4
theorem rule_2c926536c027_15 (xs : List Item) :
    check_2c926536c027_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2c926536c027_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2c926536c027_15 (List.replicate 4 .yes) = .clear := by decide
example : check_2c926536c027_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_2c926536c027_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文
第二条　本条例适用于本市行政区域内河道（包括江河、湖泊、水库库区、人工水道）的治理、保护、利用及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内河道（包括江河、湖泊、水库库区、人工水道）的治理、保护、利用及其相关活动。」
-/
def domain_b1c99735ff53_2 : Domain := ⟨"黑龙江省", "鹤岗市", "河道（包括江河、湖泊、水库库区、人工水道）的治理、保护、利用及其相关活动", false⟩
def check_b1c99735ff53_2 := route domain_b1c99735ff53_2
theorem rule_b1c99735ff53_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1c99735ff53_2 p c fact other = .included ↔ territory domain_b1c99735ff53_2 p c ∧
    fact domain_b1c99735ff53_2.subject = .yes ∧ (domain_b1c99735ff53_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1c99735ff53_2 p c fact other
example : check_b1c99735ff53_2 "黑龙江省" "鹤岗市" (fun _ => .yes) .no = .included := by decide
example : check_b1c99735ff53_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1c99735ff53_2 "黑龙江省" "鹤岗市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文
第二十七条　在河道管理范围内禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物；
（二）修建围堤、阻水渠道、阻水道路；
（三）种植高杆阻水植物和树木（护堤护岸林除外）；
（四）设置拦河渔具；
（五）弃置矿渣、石渣、煤灰、泥土、垃圾等；
（六）堆放、倾倒、掩埋、排放污染水体的物体以及在河道内清洗装贮过油类或者有毒污染物的车辆、容器等；
（七）在山区河道有山体滑坡、崩岸、泥石流等自然灾害或者灾害隐患的河段进行开山采石、采矿、开荒等；
（八）电鱼、炸鱼、毒鱼等；
（九）法律、法规规定的其他禁止行为。
分项禁止 · 「在河道管理范围内禁止下列行为：」
-/
def check_b1c99735ff53_27 := review .prohibition 9
theorem rule_b1c99735ff53_27 (xs : List Item) :
    check_b1c99735ff53_27 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_b1c99735ff53_27 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_b1c99735ff53_27 (List.replicate 9 .no) = .clear := by decide
example : check_b1c99735ff53_27 (List.replicate 9 .unknown) = .pending := by decide
example : check_b1c99735ff53_27 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文
第九条　餐厨垃圾产生单位和其他生产经营者应当遵守下列规定：
（一）不得将餐厨垃圾交由未取得特许经营权的经营性单位收集、运输、处置；
（二）使用专用收集容器存放餐厨垃圾，保持专用收集容器功能完好、干净整洁；
（三）单独收集、密闭存放餐厨垃圾，不得将餐具、玻璃、塑料、废纸等其他垃圾混入餐厨垃圾中；
（四）不得将餐厨垃圾排入湖泊、河道、公共排水设施、公共厕所等地点和其他生活垃圾收集设施中；
（五）法律、法规的其他规定。
分项义务 · 「餐厨垃圾产生单位和其他生产经营者应当遵守下列规定：」
-/
def check_98797d239613_9 := review .obligation 5
theorem rule_98797d239613_9 (xs : List Item) :
    check_98797d239613_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_98797d239613_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_98797d239613_9 (List.replicate 5 .yes) = .clear := by decide
example : check_98797d239613_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_98797d239613_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文
第十条　餐厨垃圾收集、运输单位应当遵守下列规定：
（一）按照收运合同提供专用收集容器供产生餐厨垃圾的单位和其他生产经营者选择使用；
（二）根据收运合同的约定，按时上门收集餐厨垃圾；
（三）餐厨垃圾收集、运输专用车辆应当密闭、整洁，喷涂统一标识；
（四）运输餐厨垃圾应当按照规定的时间和路线行驶，沿途不得滴漏、洒落；
（五）法律、法规的其他规定。
分项义务 · 「餐厨垃圾收集、运输单位应当遵守下列规定：」
-/
def check_98797d239613_10 := review .obligation 5
theorem rule_98797d239613_10 (xs : List Item) :
    check_98797d239613_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_98797d239613_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_98797d239613_10 (List.replicate 5 .yes) = .clear := by decide
example : check_98797d239613_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_98797d239613_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文
第十一条　餐厨垃圾处置单位应当遵守下列规定：
（一）按照国家有关规定和标准配备餐厨垃圾处置设施、设备，并定期维护，保证其正常运行；
（二）对接收的餐厨垃圾准确称重计量并自行集中处置；
（三）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（四）按照要求进行环境影响监测，对餐厨垃圾处置设施的性能和环保指标进行检测评价，并向市容环境卫生行政主管部门报告检测评价结果；
（五）法律、法规的其他规定。
分项义务 · 「餐厨垃圾处置单位应当遵守下列规定：」
-/
def check_98797d239613_11 := review .obligation 5
theorem rule_98797d239613_11 (xs : List Item) :
    check_98797d239613_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_98797d239613_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_98797d239613_11 (List.replicate 5 .yes) = .clear := by decide
example : check_98797d239613_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_98797d239613_11 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
