import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文
第十六条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_465b776b4f52_16 := moreThanHalf
theorem rule_465b776b4f52_16 (total yes : Nat) :
    check_465b776b4f52_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_465b776b4f52_16 6 3, check_465b776b4f52_16 6 4, check_465b776b4f52_16 5 3, check_465b776b4f52_16 5 6, check_465b776b4f52_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文
第三十二条　法规草案修改稿经常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_465b776b4f52_32 := moreThanHalf
theorem rule_465b776b4f52_32 (total yes : Nat) :
    check_465b776b4f52_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_465b776b4f52_32 6 3, check_465b776b4f52_32 6 4, check_465b776b4f52_32 5 3, check_465b776b4f52_32 5 6, check_465b776b4f52_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文
第三十六条　常务委员会法制工作委员会会同有关的专门委员会拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_465b776b4f52_36 := moreThanHalf
theorem rule_465b776b4f52_36 (total yes : Nat) :
    check_465b776b4f52_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_465b776b4f52_36 6 3, check_465b776b4f52_36 6 4, check_465b776b4f52_36 5 3, check_465b776b4f52_36 5 6, check_465b776b4f52_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《湘潭市促进科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc
原文
第七条　鼓励高等院校、研究开发机构等单位提取一定比例的科技成果转化收益，按约定优先原则，按照国家和省有关规定，以现金、股权或期权等方式对完成、转化职务科技成果做出重要贡献的人员依法给予奖励和报酬。
政府设立的高等院校、研究开发机构及其他组织可以规定或者与科技人员约定从科技成果转让净收入或者许可净收入中、科技成果形成的股份或者出资比例中提取不低于百分之八十的比例作为对完成、转化职务科技成果的重要贡献人员的奖励。可以与承担科技成果转化的管理人员、中介服务人员和其他从事科技成果转化人员约定或者规定从科技成果转让、许可净收入中提取不低于百分之五的比例获得奖励。
比例下限 · 「不低于百分之八十」
-/
def check_a38f84906b29_7 := fractionMin 80 100
theorem rule_a38f84906b29_7 (total part : Nat) :
    check_a38f84906b29_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_a38f84906b29_7 100 79, check_a38f84906b29_7 100 80, check_a38f84906b29_7 100 81, check_a38f84906b29_7 0 0, check_a38f84906b29_7 100 101) =
    (false, true, true, false, false) := by decide

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文
第十八条　预先保护对象符合历史建筑或者历史文化街区标准的，由住房和城乡建设行政主管部门按照相关规定进行申报。
任何单位和个人不得损坏、拆除预先保护对象。因预先保护对有关单位或者个人的合法权益造成损害的，县(市、区)人民政府应当给予补偿。
预先保护期限为县(市、区)人民政府发出预先保护通知之日起最长不超过六个月，逾期则预先保护自行失效。
数量上限 · 「不超过六个月」
-/
def check_082a4fa46c50_18 := ceilingMet 6
theorem rule_082a4fa46c50_18 (actual : Nat) : check_082a4fa46c50_18 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_082a4fa46c50_18 5, check_082a4fa46c50_18 6, check_082a4fa46c50_18 7) = (true, true, false) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文
第十三条　市、县(市)城市绿化行政主管部门应当根据本地气候、土壤等自然条件，编制树种规划。编制树种规划时，应当向社会公开征求意见，并组织专家进行论证。
城市绿化应当以乡土树种为主，通过乔、灌、草、花等植物科学合理配置，营造各种类型的植物群落和以乔灌木为主体的绿地景观。
城市绿化工程项目所配置的乡土乔木树种的比例应当占该项目绿地乔木树种总量的百分之七十以上;乔灌木覆盖率应当占绿地总面积的百分之七十以上，其中乔木覆盖率不低于百分之五十。
比例下限 · 「不低于百分之五十」
-/
def check_5ac078019551_13 := fractionMin 50 100
theorem rule_5ac078019551_13 (total part : Nat) :
    check_5ac078019551_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_5ac078019551_13 100 49, check_5ac078019551_13 100 50, check_5ac078019551_13 100 51, check_5ac078019551_13 0 0, check_5ac078019551_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文
第十七条　工程建设项目应当按照规定的绿地率安排配套绿化建设资金，并在工程建设项目投资中统一安排，由建设单位专项使用。
城市新建、改建、扩建工程项目，因特殊条件限制配套绿化用地面积达不到规定标准的，经城市绿化行政主管部门审定后，建设单位应当将所缺面积的绿化补偿费交由城市绿化行政主管部门安排异地绿化建设。
城市新建、扩建、改建工程项目和开发住宅小区项目的配套绿化工程应当与主体工程同时设计、同时施工，在主体工程建成后的第一个绿化季节内完成。
配套绿化工程的保修养护期不少于一年。保修养护期满，城市绿化行政主管部门应当监督做好工程移交和工程质量综合评价，综合评价结果纳入城市绿化市场主体信用记录。
数量下限 · 「不少于一年」
-/
def check_5ac078019551_17 := floorMet 1
theorem rule_5ac078019551_17 (actual : Nat) : check_5ac078019551_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_5ac078019551_17 0, check_5ac078019551_17 1, check_5ac078019551_17 2) = (false, true, true) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文
第二十条　公园绿地规划建设应当符合居民出行三百米见绿、五百米见园的要求，公园绿地服务半径覆盖率不低于百分之九十。
城市建成区公园绿地服务半径不达标的区域，五千平方米以下不具备规划建设条件的零星地块优先规划用于城市绿化。
已建成公园绿地的地下空间不得进行商业开发。严格控制公园周边可能影响其景观和功能的建设项目。
比例下限 · 「不低于百分之九十」
-/
def check_5ac078019551_20 := fractionMin 90 100
theorem rule_5ac078019551_20 (total part : Nat) :
    check_5ac078019551_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 90 * total - 100 * part = 0 :=
  fraction_min_gap 90 100 total part
example : (check_5ac078019551_20 100 89, check_5ac078019551_20 100 90, check_5ac078019551_20 100 91, check_5ac078019551_20 0 0, check_5ac078019551_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文
第二十二条　城市水体岸线自然化率不低于百分之八十。
城市江河、湖泊等水体应当按照城市绿地系统规划的要求建设防护林带绿地。
比例下限 · 「不低于百分之八十」
-/
def check_5ac078019551_22 := fractionMin 80 100
theorem rule_5ac078019551_22 (total part : Nat) :
    check_5ac078019551_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_5ac078019551_22 100 79, check_5ac078019551_22 100 80, check_5ac078019551_22 100 81, check_5ac078019551_22 0 0, check_5ac078019551_22 100 101) =
    (false, true, true, false, false) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文
第二十六条　因工程建设或者其他特殊原因需要临时占用绿地的，应当经城市绿化行政主管部门同意后，依法办理其他审批手续，占用期满后，应当及时恢复原状，并按照有关规定给予绿地所有者相应补偿。
临时占用城市绿地期限一般不超过六个月，因特殊原因确需延长的，应当提前一个月办理延期手续，延长期限不得超过六个月。
建设单位应当在被占绿地四周明显位置公示占用单位、事由、期限和批准单位、时间及恢复措施等相关信息。
数量上限 · 「不超过六个月」
-/
def check_5ac078019551_26 := ceilingMet 6
theorem rule_5ac078019551_26 (actual : Nat) : check_5ac078019551_26 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5ac078019551_26 5, check_5ac078019551_26 6, check_5ac078019551_26 7) = (true, true, false) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文
第二十七条　建设单位应当如实公示住宅项目配套绿地比例、绿地面积，不得将用地范围外的其他绿地或者临时性绿地作为其配套绿地对外进行虚假宣传。
确需改变居住区绿地使用性质的，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意，并进行公示后报城市绿化行政主管部门审批。公示期不得少于七日。
数量下限 · 「不得少于七日」
-/
def check_5ac078019551_27 := floorMet 7
theorem rule_5ac078019551_27 (actual : Nat) : check_5ac078019551_27 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_5ac078019551_27 6, check_5ac078019551_27 7, check_5ac078019551_27 8) = (false, true, true) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文
第二十八条　禁止随意更换城市行道树。
更换城市主次干道行道树树种的，应当按照下列程序进行：
(一)道路绿化工程实施单位提出实施方案，实施方案中应当明确对原有行道树妥善移植的内容;
(二)城市绿化行政主管部门组织专家论证会对更换的必要性和可行性进行论证评估;
(三)城市绿化行政主管部门采取市民听证会、公示等形式征求公众意见，向社会公示期不得少于三十日;
(四)市、县(市)人民政府常务会议审议通过，并报同级人民代表大会常务委员会备案。
数量下限 · 「不得少于三十日」
-/
def check_5ac078019551_28 := floorMet 30
theorem rule_5ac078019551_28 (actual : Nat) : check_5ac078019551_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5ac078019551_28 29, check_5ac078019551_28 30, check_5ac078019551_28 31) = (false, true, true) := by decide

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文
第十条　有下列情形之一的，免收机动车停放服务费用：
（一）在价格主管部门明确的免费时段停放的车辆；
（二）进入国家机关、社会团体及其他公益、公用企事业单位办理业务的车辆；
（三）执行任务的军、警车辆和消防车、有标识的行政执法车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车；
（四）残疾人持有本人残疾人证、驾驶证和车辆行驶证停放在公共停车场、道路临时停车泊位的车辆；
（五）进入住宅小区不超过一小时和业主搬家的车辆；
（六）除独立专业机械立体停车楼外，在公共停车场、道路临时停车泊位停放三十分钟以内的车辆；
（七）法律法规规定其他应当免收车辆停放服务费的车辆。
鼓励国家机关、社会团体及其他公益、公用企事业单位的专用停车场在非工作时段向社会开放；具备条件的，其外设的开放式停车场应当供机动车免费停放。
数量上限 · 「不超过一小时」
-/
def check_64764830dd78_10 := ceilingMet 1
theorem rule_64764830dd78_10 (actual : Nat) : check_64764830dd78_10 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_64764830dd78_10 0, check_64764830dd78_10 1, check_64764830dd78_10 2) = (true, true, false) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第十一条　村庄规划由乡（镇）人民政府组织编制，报县（市、区）人民政府批准。
乡（镇）人民政府在村庄规划编制过程中应当采取座谈会、听证会、论证会等形式听取专家和公众的意见，并依法将村庄规划草案予以公示。公示的时间不得少于三十日。
村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论，乡（镇）人民政府在报送审批的材料中应当附具讨论意见清单、意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_ff5879871bbb_11 := floorMet 30
theorem rule_ff5879871bbb_11 (actual : Nat) : check_ff5879871bbb_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ff5879871bbb_11 29, check_ff5879871bbb_11 30, check_ff5879871bbb_11 31) = (false, true, true) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第二十九条　村民申请宅基地，按照以下程序办理：
（一）向所在村民小组提出宅基地和建房书面申请。村民小组收到申请后，提交村民小组会议讨论，并将申请理由、拟用地位置和面积、拟建房层高和面积、是否符合"一户一宅"等情况在本小组范围内公示，公示时间不得少于五个工作日；
（二）公示无异议或者异议不成立的，村民小组将村民申请、村民小组会议记录等材料交村民委员会审查。重点审查提交的材料是否真实有效、拟用地建房是否符合村庄规划、是否征求用地建房相邻权利人意见等；
（三）经村民委员会审查后，向乡（镇）人民政府提出申请并报送使用宅基地的用地申请书、建设用地审批表、户口簿（不含分户证明）、集体经济组织或者村民小组的书面意见等有关材料；
（四）乡（镇）人民政府对符合要求的申请，在十五个工作日内进行审批，核发农村宅基地批准书。
涉及占用农用地的，依照有关法律规定办理审批手续。
乡（镇）人民政府应当整合村民建房规划许可和用地审批服务流程，推行"一站式服务"，建立"联审、联批、联办、综合执法"工作机制。
数量下限 · 「不得少于五个工作日」
-/
def check_ff5879871bbb_29 := floorMet 5
theorem rule_ff5879871bbb_29 (actual : Nat) : check_ff5879871bbb_29 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_ff5879871bbb_29 4, check_ff5879871bbb_29 5, check_ff5879871bbb_29 6) = (false, true, true) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第三十条　鼓励村民盘活利用闲置住宅，通过自主经营、合作经营、委托经营等方式，依法依规发展农家乐、民宿、乡村旅游等。城镇居民、工商资本等租赁农房居住或者开展经营的，租赁期限最长不得超过二十年。合同到期后，双方可以另行约定。
在尊重村民意愿并符合村庄规划的前提下，鼓励村集体经济组织积极稳妥开展闲置宅基地整治，整治出的土地优先用于满足村民新增宅基地需求、村庄建设和乡村产业发展。
数量上限 · 「最长不得超过二十年」
-/
def check_ff5879871bbb_30 := ceilingMet 20
theorem rule_ff5879871bbb_30 (actual : Nat) : check_ff5879871bbb_30 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_ff5879871bbb_30 19, check_ff5879871bbb_30 20, check_ff5879871bbb_30 21) = (true, true, false) := by decide

end LocalLaw.Supplement
