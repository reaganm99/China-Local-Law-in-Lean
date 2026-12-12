import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第二十一条　农贸市场开办者应当履行下列食品安全管理责任：
（一）建立并落实食品安全管理制度，配备专（兼）职食品安全管理人员；
（二）建立食用农产品进货查验制度，查验食用农产品产地证明或者购货凭证、合格证明文件，并留存相关证明复印件不少于六个月；
（三）在农贸市场内设置独立的检测室，配置检测设备和人员，或者委托有资质的检验机构按照要求开展检测；
（四）对无法提供产地证明或者购货凭证、合格证明文件的食用农产品，进行抽样检验或者快速检测，检验或者检测合格后方可入场销售。
数量下限 · 「不少于六个月」
-/
def check_738bdd90df0a_21 := floorMet 6
theorem rule_738bdd90df0a_21 (actual : Nat) : check_738bdd90df0a_21 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_738bdd90df0a_21 5, check_738bdd90df0a_21 6, check_738bdd90df0a_21 7) = (false, true, true) := by decide

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第二十五条　场内经营者应当遵守下列规定：
（一）在农贸市场内固定商位从事经营，不得占道经营、扩摊经营或者流动经营，并遵守功能区划分规定；
（二）按照规定亮照、亮证经营，明码标价，诚信经营；
（三）负责固定商位的环境卫生，保持经营工具、商品干净整洁、摆放整齐；
（四）使用合格的计量器具，不得缺斤少两。
销售食用农产品的场内经营者应当如实记录食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等信息，并保存相关凭证，记录和凭证保存期限不得少于六个月；不得销售不符合国家标准的食用农产品。
数量下限 · 「不得少于六个月」
-/
def check_738bdd90df0a_25 := floorMet 6
theorem rule_738bdd90df0a_25 (actual : Nat) : check_738bdd90df0a_25 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_738bdd90df0a_25 5, check_738bdd90df0a_25 6, check_738bdd90df0a_25 7) = (false, true, true) := by decide

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第三十八条　农贸市场开办者不得擅自终止经营或者暂停经营。确需终止经营的，农贸市场开办者应当提前九十日向县（区）人民政府商务主管部门提交书面报告，同时通知场内经营者，并向社会公布；确需暂停经营的，农贸市场开办者应当提前十五日向县（区）人民政府商务主管部门提交书面报告，同时通知场内经营者，并向社会公布。县（区）人民政府商务主管部门应当将农贸市场终止经营或者暂停经营的情况向同级人民政府市场监督管理部门通报。
农贸市场终止经营的，县（区）人民政府应当依法做好农贸市场承接经营的相关工作。
提前量 · 「提前九十日」
-/
def check_738bdd90df0a_38 := leadDifference 90
theorem rule_738bdd90df0a_38 (actual : Nat) : check_738bdd90df0a_38 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_738bdd90df0a_38 89, check_738bdd90df0a_38 90, check_738bdd90df0a_38 91) = (-1, 0, 1) := by decide

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文
第四条　常务委员会会议必须有常务委员会全体组成人员的过半数出席，才能举行。
常务委员会举行会议的时候，根据需要可以召开全体会议、分组会议或者联组会议。
过半数 · 「过半数」
-/
def check_07f4f70e32f7_4 := moreThanHalf
theorem rule_07f4f70e32f7_4 (total yes : Nat) :
    check_07f4f70e32f7_4 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07f4f70e32f7_4 6 3, check_07f4f70e32f7_4 6 4, check_07f4f70e32f7_4 5 3, check_07f4f70e32f7_4 5 6, check_07f4f70e32f7_4 0 0) =
    (false, true, true, false, false) := by decide

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文
第四十六条　议案的表决由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_07f4f70e32f7_46 := moreThanHalf
theorem rule_07f4f70e32f7_46 (total yes : Nat) :
    check_07f4f70e32f7_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07f4f70e32f7_46 6 3, check_07f4f70e32f7_46 6 4, check_07f4f70e32f7_46 5 3, check_07f4f70e32f7_46 5 6, check_07f4f70e32f7_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文
第二十八条　大力推广新能源汽车，公交、环卫等行业和机关、企业、事业单位应当优先使用新能源汽车，采取直接上牌等措施鼓励个人购买。每年新增或者更新的公交车中新能源和清洁燃料车的比例不低于百分之八十。鼓励燃油出租车每年更换高效尾气净化装置。
比例下限 · 「不低于百分之八十」
-/
def check_ee196aaff2f9_28 := fractionMin 80 100
theorem rule_ee196aaff2f9_28 (total part : Nat) :
    check_ee196aaff2f9_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_ee196aaff2f9_28 100 79, check_ee196aaff2f9_28 100 80, check_ee196aaff2f9_28 100 81, check_ee196aaff2f9_28 0 0, check_ee196aaff2f9_28 100 101) =
    (false, true, true, false, false) := by decide

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文
第二十二条　定时开放的公园，因特殊情况需要变更开放时间的，应当提前三天公示。
公园的开放时间、收费标准以及对老年人、残疾人、军人、儿童、学生等的优惠办法应当在公园入口处或者售票处公示。
提前量 · 「提前三天」
-/
def check_448c2ac7e967_22 := leadDifference 3
theorem rule_448c2ac7e967_22 (actual : Nat) : check_448c2ac7e967_22 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_448c2ac7e967_22 2, check_448c2ac7e967_22 3, check_448c2ac7e967_22 4) = (-1, 0, 1) := by decide

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文
第二十三条　公园收费必须经市、县（区）人民政府批准，未经批准，各类公园一律不得收费。
公园门票收费标准应当按照物价部门的规定执行，门票收入应当提取不低于百分之十比例用于公园的维护和建设。
比例下限 · 「不低于百分之十」
-/
def check_448c2ac7e967_23 := fractionMin 10 100
theorem rule_448c2ac7e967_23 (total part : Nat) :
    check_448c2ac7e967_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_448c2ac7e967_23 100 9, check_448c2ac7e967_23 100 10, check_448c2ac7e967_23 100 11, check_448c2ac7e967_23 0 0, check_448c2ac7e967_23 100 101) =
    (false, true, true, false, false) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第三十三条　重点管理区内携带犬只出户应当遵守下列规定：
（一）为犬只佩戴犬只标识；
（二）用犬绳牵领犬只，避让他人；
（三）在楼道、电梯及其他拥挤场合怀抱犬只或者为犬只佩戴嘴套；
（四）乘坐出租汽车时，应当征得驾驶员同意，并怀抱犬只或者为犬只佩戴嘴套；
（五）制止犬只吠叫和攻击行为；
（六）即时清理犬只排泄物；
（七）不得由未满十六周岁的未成年人单独携带。
用犬绳牵领时，犬只体重不满二十公斤的，应当用长度为两米以下的犬绳；犬只体重二十公斤以上的，应当用长度为1.5米以下的犬绳，并为犬只佩戴嘴套。
单位饲养的危险犬只因免疫、诊疗等原因需要离开饲养场所的，应当将其装入犬笼。
未满周岁 · 「未满十六周岁」
-/
def check_9646b249413f_33 := younger 16
theorem rule_9646b249413f_33 (actual : Nat) : check_9646b249413f_33 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_9646b249413f_33 15, check_9646b249413f_33 16, check_9646b249413f_33 17) = (true, false, false) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第四十五条　违反本条例规定，在重点管理区内对饲养的犬只不进行狂犬病免疫接种的，由动物卫生监督机构责令改正，给予警告；拒不改正的,由动物卫生监督机构代作处理，所需处理费用由违法行为人承担，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_9646b249413f_45 := ceilingMet 100000
theorem rule_9646b249413f_45 (actual : Nat) : check_9646b249413f_45 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_9646b249413f_45 99999, check_9646b249413f_45 100000, check_9646b249413f_45 100001) = (true, true, false) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第十六条　建设单位应当按照规划条件进行建设，不得擅自改变用地性质、容积率等规划条件。因特殊情况需要变更的，应当按照以下程序办理：
（一）建设单位向城乡规划主管部门提出书面申请，说明变更内容和理由，并附修建性详细规划或者建设工程设计方案的总平面图。
（二）城乡规划主管部门对变更申请进行初步审查，变更内容不符合控制性详细规划的，不予批准；变更内容符合控制性详细规划的，应当组织专家对变更的必要性和修建性详细规划或者建设工程设计方案的总平面图的合理性进行论证，专家应当从专家库中随机抽调。
（三）城乡规划主管部门将变更申请和专家论证意见通过在城乡规划公示栏、城乡规划主管部门网站和同级公共资源交易中心网站以及建设用地现场公示等方式，征求利害关系人的意见，公示时间不少于七日，必要时，城乡规划主管部门应当组织听证。
（四）经专家论证、征求利害关系人的意见后，城乡规划主管部门认为确需变更的，应当依法提出变更建议并附论证、公示等相关材料；组织听证的，还应当附听证材料，报经本级人民政府同意后作出批准变更决定。
（五）城乡规划主管部门应当及时将依法变更后的规划条件通报同级国土资源主管部门并公布，同时报上一级城乡规划主管部门备案。
（六）国土资源主管部门应当与建设单位签订国有土地使用权出让变更合同，补收土地出让金。
（七）建设单位应当持国有土地使用权出让变更合同和补交土地出让金的有关材料申请办理规划许可。
数量下限 · 「不少于七日」
-/
def check_452da1ed019b_16 := floorMet 7
theorem rule_452da1ed019b_16 (actual : Nat) : check_452da1ed019b_16 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_452da1ed019b_16 6, check_452da1ed019b_16 7, check_452da1ed019b_16 8) = (false, true, true) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第二十六条　在城市、镇规划区内需要搭建临时建筑物、构筑物或者建设临时道路、交通、管线工程等设施的，建设单位或者个人应当向城乡规划主管部门申请办理建设工程规划许可证。城乡规划主管部门核发建设工程规划许可证时，应当明确临时建设工程使用期限。临时建筑物、构筑物或者其他设施不得超过两层。
临时建设工程使用期限不得超过两年；期满需要延续的，应当在期满三十日前向城乡规划主管部门提出申请，经批准可以延续一次，期限不得超过一年。临时建设工程应当在批准的使用期限届满前自行拆除，逾期不拆除的，由市、县人民政府责成有关部门拆除。
临时建设工程不得办理产权登记手续。
数量上限 · 「不得超过两年」
-/
def check_452da1ed019b_26 := ceilingMet 2
theorem rule_452da1ed019b_26 (actual : Nat) : check_452da1ed019b_26 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_452da1ed019b_26 1, check_452da1ed019b_26 2, check_452da1ed019b_26 3) = (true, true, false) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第四十一条　市、县城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地县级以上人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
前款规定的建设工程无法确定当事人的，市、县城乡规划主管部门可以通过公共媒体以及在建设工程所在地公告，督促建设工程当事人依法接受处理，公告期限不得少于三十日。期限届满仍无法确定当事人的，建设工程所在地县级以上人民政府可以责成有关部门强制拆除，不能拆除的，没收实物。
数量下限 · 「不得少于三十日」
-/
def check_452da1ed019b_41 := floorMet 30
theorem rule_452da1ed019b_41 (actual : Nat) : check_452da1ed019b_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_452da1ed019b_41 29, check_452da1ed019b_41 30, check_452da1ed019b_41 31) = (false, true, true) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第四十三条　违反本条例规定，侵占、损坏环境卫生设施的，责令恢复原状，并处以该设施价值一倍以上二倍以下罚款。
盗窃、损坏环境卫生设施应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_839286ba6fc9_43 := scaledBand 1 2
theorem rule_839286ba6fc9_43 (base paid : Nat) :
    check_839286ba6fc9_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_839286ba6fc9_43 101 100, check_839286ba6fc9_43 101 101, check_839286ba6fc9_43 101 202, check_839286ba6fc9_43 101 203, check_839286ba6fc9_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第二十七条　经批准临时占用或者挖掘城市道路的，应当按照批准的时间、位置、面积和要求占用或者挖掘。需要移动位置、扩大面积的，应当按照本条例第二十六条的规定，提前办理变更审批手续。
临时占用城市道路期满后，占用单位和个人应当及时清理现场，恢复城市道路原状；因特殊情况需要延长占用期限的，应当提前三日按照原审批程序报经批准。
提前量 · 「提前三日」
-/
def check_40c423ded152_27 := leadDifference 3
theorem rule_40c423ded152_27 (actual : Nat) : check_40c423ded152_27 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_40c423ded152_27 2, check_40c423ded152_27 3, check_40c423ded152_27 4) = (-1, 0, 1) := by decide

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文
第十五条　娱乐场所经营单位应当与保安服务企业签订保安服务合同，配备专业保安人员；不得聘用其他人员从事保安工作。
娱乐场所营业面积在200平方米以下的，配备保安人员不得少于2名；营业面积每增加200平方米，相应增加保安人员1名；迪斯科舞厅保安人员按照核定的消费者数量的5%配备。
数量下限 · 「不得少于2名」
-/
def check_5a1376be7a81_15 := floorMet 2
theorem rule_5a1376be7a81_15 (actual : Nat) : check_5a1376be7a81_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5a1376be7a81_15 1, check_5a1376be7a81_15 2, check_5a1376be7a81_15 3) = (false, true, true) := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文
第二十条　市、县（区）人民政府应当向具有本市户籍并居住在本市的居家老年人提供下列基本公共服务：
（一）按照国家基本公共卫生服务要求，为老年人免费提供定期体格检查服务；
（二）为分散特困供养老年人、失独老年人、七十周岁以上享受最低生活保障的老年人、八十周岁以上的失能老年人，按照每人每月不低于二百元的标准提供居家养老服务；
（三）为获得市级以上劳动模范称号、县级以上见义勇为荣誉称号或者因公致残的老年人按照规定提供每人每月不低于二百元的居家养老服务；
（四）为七十周岁以上老年人购买意外伤害保险；
（五）为享受最低生活保障的老年人、特困供养的老年人和符合条件的低收入家庭中的老年人参加城乡居民基本医疗保险所需个人缴费部分提供全额补贴；
（六）对特困供养的老年人，根据其自理能力评估确定的类型和等级，给予相应的护理补贴；
（七）为八十周岁以上老年人发放高龄津贴；
（八）为八十周岁以上老年人免费提供每月不低于二小时的居家养老服务，具体办法由市人民政府民政主管部门会同市财政主管部门制定；
（九）国家、省、市和县（区）规定的其他基本公共服务。
数量下限 · 「不低于二小时」
-/
def check_4883b5fc2504_20 := floorMet 2
theorem rule_4883b5fc2504_20 (actual : Nat) : check_4883b5fc2504_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4883b5fc2504_20 1, check_4883b5fc2504_20 2, check_4883b5fc2504_20 3) = (false, true, true) := by decide

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文
第九条　节能监察可以采取书面监察、现场监察方式。
采取书面监察的，应当将实施监察的依据、内容和时间以书面形式通知被监察单位。被监察单位应当按照要求如实报送能源利用状况报告或者其他相关资料和电子文档。
采取现场监察的，应当提前五个工作日将实施监察的依据、内容和时间以书面形式通知被监察单位，但办理案件、处理投诉举报实施的节能监察除外。
提前量 · 「提前五个工作日」
-/
def check_91690f3dd64b_9 := leadDifference 5
theorem rule_91690f3dd64b_9 (actual : Nat) : check_91690f3dd64b_9 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_91690f3dd64b_9 4, check_91690f3dd64b_9 5, check_91690f3dd64b_9 6) = (-1, 0, 1) := by decide

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文
第十七条　工会劳动法律监督委员会或者基层工会委派工会劳动法律监督员履行职责的，每月不超过5个工作日，并应当提前3日告知其所在单位。
数量上限 · 「不超过5个工作日」
-/
def check_e02a24ca1f51_17 := ceilingMet 5
theorem rule_e02a24ca1f51_17 (actual : Nat) : check_e02a24ca1f51_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_e02a24ca1f51_17 4, check_e02a24ca1f51_17 5, check_e02a24ca1f51_17 6) = (true, true, false) := by decide

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文
第四十一条　违反本条例规定，有下列情形之一的，由市政行政管理部门责令修复或者恢复原状，可以处1000元以下的罚款：
（一）占用城市道路期满或者挖掘城市道路后，不及时清理现场的；
（二）擅自开、改城市道路道口或者擅自改装人行道板的；
（三）在城市道路焚烧物品的；
（四）擅自接通排水管渠或者改动城市排水设施的；
（五）占压、损坏、移动除城市防洪工程设施以外的城市排水设施的；
（六）在排水管渠出水口和排水明渠内设闸憋水或者擅自开启排水井盖取水、排水的；
（七）擅自拆除、迁移、改动城市照明设施的。
有前款第二、四、七项所列情形之一的，如果符合市政规划和技术规范的，可以补办手续。
罚款上限 · 「1000元以下的罚款」
-/
def check_626236e74fa5_41 := ceilingMet 100000
theorem rule_626236e74fa5_41 (actual : Nat) : check_626236e74fa5_41 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_626236e74fa5_41 99999, check_626236e74fa5_41 100000, check_626236e74fa5_41 100001) = (true, true, false) := by decide

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文
第十四条　在殡仪馆保存的遗体，保存期一般不超过7天。丧主或者有关单位要求延长保存期的，应当经殡仪馆同意，但最长不得超过15天。
因办案需要延期保存遗体的，公安司法机关或者有关单位应当在期满前办理延期手续，延期不得超过30天；因特殊情况还需要延长保存期的，应当由地、市以上的公安司法机关或者有关部门出具证明并办理手续，未办理延期手续的，殡葬服务单位可以将遗体火化。
因烈性传染病致死或者已腐烂的遗体，殡葬服务单位应当及时密封接运、消毒、火化。
数量上限 · 「不超过7天」
-/
def check_0929beb286f5_14 := ceilingMet 7
theorem rule_0929beb286f5_14 (actual : Nat) : check_0929beb286f5_14 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_0929beb286f5_14 6, check_0929beb286f5_14 7, check_0929beb286f5_14 8) = (true, true, false) := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第四十五条　公安机关消防机构根据火灾扑救、应急救援的实际需要，向有关部门和单位要求提供相关信息资料的，有关部门和单位应当及时提供。
修建道路、停电、停水、切断通信线路等可能影响灭火、应急救援的，有关部门和单位应当提前二十四小时告知所在地公安机关消防机构；应急抢修的，抢修单位应当即时告知。
提前量 · 「提前二十四小时」
-/
def check_41fd782ea5b0_45 := leadDifference 24
theorem rule_41fd782ea5b0_45 (actual : Nat) : check_41fd782ea5b0_45 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_41fd782ea5b0_45 23, check_41fd782ea5b0_45 24, check_41fd782ea5b0_45 25) = (-1, 0, 1) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第十五条　管道燃气经营企业应当保证稳定、不间断供气，不得无故停止供气，因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时通过在停止供气地段的居民楼道或者公共广告栏等公共场所张贴告示或者通过当地的电视、报纸、电台和其他媒体播发公告等方式通知燃气用户。
因不可抗力或者燃气设施抢修等紧急情况，确需暂停供气或者降低燃气压力的，管道燃气经营企业应当及时通知用户，同时向燃气主管部门报告，并采取不间断抢修措施。
连续停止供气的时间一般不得超过二十四小时。恢复供气时应当事先通知用户。为确保用气安全，在二十二时至次日六时之间不得向居民用户恢复供气。
数量上限 · 「不得超过二十四小时」
-/
def check_dfc427545f59_15 := ceilingMet 24
theorem rule_dfc427545f59_15 (actual : Nat) : check_dfc427545f59_15 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_dfc427545f59_15 23, check_dfc427545f59_15 24, check_dfc427545f59_15 25) = (true, true, false) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第十六条　瓶装燃气经营企业可以设立瓶装燃气服务点。服务点应当符合下列条件：
（一）有合法的经营场所；
（二）建筑物是三层以下的砖混结构；
（三）距影剧院、学校、商场和物资仓库、交通通讯枢纽等重要公共场所和重要设施不得少于二十米；
（四）按规定配备消防器材和防火、防爆设施；
（五）储存的燃气容积总量不得超过0.36立方米；
（六）符合相应的安全管理规定。
瓶装燃气经营企业设立瓶装燃气服务点应当报燃气主管部门备案。燃气主管部门应当将备案信息抄送公安消防机构，并在相关政府网站上公布。
数量下限 · 「不得少于二十米」
-/
def check_dfc427545f59_16 := floorMet 20
theorem rule_dfc427545f59_16 (actual : Nat) : check_dfc427545f59_16 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_dfc427545f59_16 19, check_dfc427545f59_16 20, check_dfc427545f59_16 21) = (false, true, true) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第三十六条　燃气主管部门应当会同城乡规划等有关部门按照以下规定划定燃气设施保护范围，并向社会公布：
（一）低压管道的管壁外缘两侧不小于0.5米范围内的区域；
（二）中压管道的管壁外缘两侧不小于一米范围内的区域；
（三）次高压管道的管壁外缘两侧不小于二米范围内的区域；
（四）高压管道的管壁外缘两侧不小于五米范围内的区域；
（五）总储量二百立方米以下的燃气储配站周边不少于五十米内的区域；
（六）总储量二百立方米以上的燃气储配站周边不少于七十米内的区域；
（七）阀门井（室）、调压装置、计量装置、阴极保护装置等管道附属设施外壁不少于一米范围内的区域。
数量下限 · 「不少于五十米」
-/
def check_dfc427545f59_36 := floorMet 50
theorem rule_dfc427545f59_36 (actual : Nat) : check_dfc427545f59_36 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_dfc427545f59_36 49, check_dfc427545f59_36 50, check_dfc427545f59_36 51) = (false, true, true) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第二十二条　驾驶电动自行车应当年满十六周岁，且无法律、法规规定的妨碍安全驾驶的身体缺陷、疾病。
年满周岁 · 「年满十六周岁」
-/
def check_fc47150c1b83_22 := floorMet 16
theorem rule_fc47150c1b83_22 (actual : Nat) : check_fc47150c1b83_22 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_fc47150c1b83_22 15, check_fc47150c1b83_22 16, check_fc47150c1b83_22 17) = (false, true, true) := by decide

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文
第十二条　鼓励企事业单位增加科学技术研究开发经费的投入。企业的科学技术研究开发经费按照国家有关规定计入成本费用。
企业每年用于科学技术研究开发的经费占当年销售收入的比例，高新技术企业销售收入五千万元以下的不低于百分之六，销售收入五千万元至二亿元的不低于百分之四，销售收入二亿元以上的不低于百分之三；其他企业不低于百分之一，其中大型企业或者企业集团不低于百分之三。
创新型企业研究开发经费投入占主营业务收入的比例应当符合下列规定：
（一）上年度主营业务收入二亿元以下的，不低于百分之三；
（二）上年度主营业务收入二亿元以上的，不低于百分之二。
比例下限 · 「不低于百分之六」
-/
def check_6314b74d9d4b_12 := fractionMin 6 100
theorem rule_6314b74d9d4b_12 (total part : Nat) :
    check_6314b74d9d4b_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 6 * total - 100 * part = 0 :=
  fraction_min_gap 6 100 total part
example : (check_6314b74d9d4b_12 100 5, check_6314b74d9d4b_12 100 6, check_6314b74d9d4b_12 100 7, check_6314b74d9d4b_12 0 0, check_6314b74d9d4b_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文
第三十一条　企业、事业单位应当接纳职业学校和职业培训机构的学生实习和教师实践，并对上岗实习的学生给予必要的指导和适当的劳动报酬。
用人单位应当建立学生实习健康安全保障制度，提供符合国家规定的劳动安全卫生条件和必要的劳动防护用品，不得安排未满十八周岁的学生从事有毒、有害、过重、超时等实习实训劳动。
未满周岁 · 「未满十八周岁」
-/
def check_d4e08f31507b_31 := younger 18
theorem rule_d4e08f31507b_31 (actual : Nat) : check_d4e08f31507b_31 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_d4e08f31507b_31 17, check_d4e08f31507b_31 18, check_d4e08f31507b_31 19) = (true, false, false) := by decide

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文
第六条　市人民政府外事主管部门报请市人民政府通过政府网站向社会公示荣誉市民建议名单，公示期不得少于五个工作日。
公示期满无异议或者异议不成立的，报请市人民政府常务会议审议。
数量下限 · 「不得少于五个工作日」
-/
def check_84a2604601ac_6 := floorMet 5
theorem rule_84a2604601ac_6 (actual : Nat) : check_84a2604601ac_6 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_84a2604601ac_6 4, check_84a2604601ac_6 5, check_84a2604601ac_6 6) = (false, true, true) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第五十三条　违反本条例规定，施工单位未经批准或者未按照批准要求占用城市道路设置围挡，以及批准期限届满后未及时清理现场、恢复城市道路原状的，由市政工程主管部门或者其他有关主管部门责令限期改正，并处两万元以下罚款；拒不改正的，由有关部门依法列入经营异常名录或者严重违法企业名单，并在政府采购、工程招投标、国有土地出让、授予荣誉称号等方面依法予以限制或者禁入。
罚款上限 · 「两万元以下罚款」
-/
def check_28c96519ed73_53 := ceilingMet 2000000
theorem rule_28c96519ed73_53 (actual : Nat) : check_28c96519ed73_53 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_28c96519ed73_53 1999999, check_28c96519ed73_53 2000000, check_28c96519ed73_53 2000001) = (true, true, false) := by decide

end LocalLaw.Supplement
