import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第七条　流动人口应当按照国家和本条例规定，向居住地公安派出所或者受公安机关委托的服务管理机构申报居住登记。
流动人口申报居住登记，应当提交有效身份证件或者身份证明；不能提交有效身份证件或者身份证明的，应当配合公安机关采集与其身份相关的信息。
未满十六周岁的未成年人，由其监护人申报居住登记。行动不便的老年人、残疾人等，可以由其近亲属代为申报居住登记；代为申报的，应当提供委托人、代办人的有效身份证件或者身份证明。
未满周岁 · 「未满十六周岁」
-/
def check_cd41d87a21bb_7 := younger 16
theorem rule_cd41d87a21bb_7 (actual : Nat) : check_cd41d87a21bb_7 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_cd41d87a21bb_7 15, check_cd41d87a21bb_7 16, check_cd41d87a21bb_7 17) = (true, false, false) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第三十六条　流动人口通过提供虚假材料等欺骗手段取得《浙江省居住证》的，由公安机关给予警告，收缴证件，处二百元以下的罚款。其骗领情况记入流动人口综合信息平台。
罚款上限 · 「二百元以下的罚款」
-/
def check_cd41d87a21bb_36 := ceilingMet 20000
theorem rule_cd41d87a21bb_36 (actual : Nat) : check_cd41d87a21bb_36 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_cd41d87a21bb_36 19999, check_cd41d87a21bb_36 20000, check_cd41d87a21bb_36 20001) = (true, true, false) := by decide

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文
第十五条　在保障海塘安全及其防潮（洪）主体功能的前提下，海塘建设项目可以融合建设通行道路、健身绿道、景观绿化、文化展示、观景休闲等设施。
海塘建设项目报送审批或者核准前，建设单位应当将融合建设方案通过报纸、网站或者公告栏等渠道公开征求意见。公示的时间不得少于十日。建设单位应当充分考虑公众的意见，并在报送审批或者核准的材料中附具意见采纳情况及理由。
利用塘身兼作等级公路的，不得危及海塘的安全和正常运行，建设质量应当同时符合公路工程技术标准，并由交通运输主管部门设置相应的交通安全设施和公路标志、标线，组织做好公路的日常养护工作。
数量下限 · 「不得少于十日」
-/
def check_6ee22d207577_15 := floorMet 10
theorem rule_6ee22d207577_15 (actual : Nat) : check_6ee22d207577_15 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_6ee22d207577_15 9, check_6ee22d207577_15 10, check_6ee22d207577_15 11) = (false, true, true) := by decide

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文
第五十七条　沿海设区的市、县（市、区）人民政府应当加强海上安全生产工作领导，建立海洋商业船舶、海洋渔业船舶防碰撞管控体系，加大安全救助信息系统、浙江海上智控平台的保障力度，推动海洋渔业船舶全域全量管理。
大型渔业船舶应当按照省有关规定，提升更新安全救助信息系统终端设备，并保证设备的正常运行。渔业船舶提升更新安全救助信息系统终端设备的，可以享受所在地人民政府规定的相关支持政策。
大型渔业船舶未按规定使用提升更新后的安全救助信息系统终端设备的，由海洋渔业主管部门责令限期改正；逾期不改正的，处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_b83d6c81f783_57 := ceilingMet 500000
theorem rule_b83d6c81f783_57 (actual : Nat) : check_b83d6c81f783_57 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_b83d6c81f783_57 499999, check_b83d6c81f783_57 500000, check_b83d6c81f783_57 500001) = (true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第十四条　消防安全重点单位应当按照消防安全标准实行规范化管理，除履行消防法规定的职责外，还应当履行下列消防安全职责：
（一）落实岗位消防安全责任，定期开展防火检查；
（二）将每日防火巡查记录存档，存档期限不得少于一年；
（三）立即消除巡查、检查发现的火灾隐患；确实不能立即消除的，应当制定整改方案，明确整改时限和措施。
消防安全重点单位应当按照规定组织开展消防安全评估，消防安全评估发现的问题，消防安全重点单位应当及时整改。
消防安全重点单位应当按照消防救援机构的要求，及时将本单位基本情况、消防安全制度、消防设施和器材配置、消防设施维护保养、防火巡查检查、消防控制室值班、培训演练等情况，录入消防管理系统。
消防安全评估办法由省应急管理部门会同有关部门制定，报省人民政府批准后施行。
数量下限 · 「不得少于一年」
-/
def check_3c86310b273e_14 := floorMet 1
theorem rule_3c86310b273e_14 (actual : Nat) : check_3c86310b273e_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3c86310b273e_14 0, check_3c86310b273e_14 1, check_3c86310b273e_14 2) = (false, true, true) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第三十六条　自动消防系统应当由具有相应资质的单位安装，并由符合国家规定条件的单位每年至少进行一次全面检测，检测报告存档期限不得少于三年。
消防控制室实行二十四小时双人值班制度；与消防远程监控系统联网的，可以实行单人值班。值班操作人员应当持消防职业资格证上岗，掌握火警处置及启动消防设施设备的程序和方法，确保及时发现并准确处理火灾和故障报警。
数量下限 · 「不得少于三年」
-/
def check_3c86310b273e_36 := floorMet 3
theorem rule_3c86310b273e_36 (actual : Nat) : check_3c86310b273e_36 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_3c86310b273e_36 2, check_3c86310b273e_36 3, check_3c86310b273e_36 4) = (false, true, true) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第四十九条　违反本条例第十九条第一款规定，从事捕捞作业的单位和个人不按规定缴纳渔业资源增殖保护费的，责令限期缴纳；逾期不缴纳的，从滞纳之日起按日加收滞纳款千分之二的滞纳金；情节严重的，处滞纳款一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_1ff1733f35b3_49 := scaledBand 1 5
theorem rule_1ff1733f35b3_49 (base paid : Nat) :
    check_1ff1733f35b3_49 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1ff1733f35b3_49 101 100, check_1ff1733f35b3_49 101 101, check_1ff1733f35b3_49 101 505, check_1ff1733f35b3_49 101 506, check_1ff1733f35b3_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第五十二条　违反本条例第二十二条规定，渔业船舶所有者或者经营者、船长未履行安全生产责任的，责令改正，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_1ff1733f35b3_52 := ceilingMet 5000000
theorem rule_1ff1733f35b3_52 (actual : Nat) : check_1ff1733f35b3_52 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1ff1733f35b3_52 4999999, check_1ff1733f35b3_52 5000000, check_1ff1733f35b3_52 5000001) = (true, true, false) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第五十三条　违反本条例第二十八条第二款规定，渔业生产者在开放性渔业水域使用畜禽排泄物、有机肥或者化肥肥水养鱼的，责令改正，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_1ff1733f35b3_53 := ceilingMet 5000000
theorem rule_1ff1733f35b3_53 (actual : Nat) : check_1ff1733f35b3_53 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1ff1733f35b3_53 4999999, check_1ff1733f35b3_53 5000000, check_1ff1733f35b3_53 5000001) = (true, true, false) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第五十六条　违反本条例第三十五条规定，在公告规定的期限和区域内采捕水产品的，责令停止违法行为，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_1ff1733f35b3_56 := ceilingMet 5000000
theorem rule_1ff1733f35b3_56 (actual : Nat) : check_1ff1733f35b3_56 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1ff1733f35b3_56 4999999, check_1ff1733f35b3_56 5000000, check_1ff1733f35b3_56 5000001) = (true, true, false) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第六十条　违反本条例第四十二条第一款规定，使用国家和省规定的禁用渔具或者不符合规格标准的渔具的，没收渔获物、违法所得和渔具，处五万元以下罚款；情节严重的，吊销捕捞许可证。
违反本条例第四十二条第一款规定，制造、维修、销售国家和省规定的禁用渔具或者不符合规格标准的渔具的，没收渔具和违法所得，处一万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_1ff1733f35b3_60 := ceilingMet 5000000
theorem rule_1ff1733f35b3_60 (actual : Nat) : check_1ff1733f35b3_60 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1ff1733f35b3_60 4999999, check_1ff1733f35b3_60 5000000, check_1ff1733f35b3_60 5000001) = (true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第十二条　使用港口深水岸线建设港口设施的，按照国家有关规定办理。
使用港口非深水岸线或者因工程建设等需要临时使用港口岸线建设港口设施的，应当向所在地港口主管部门提出书面申请。具体的条件、期限、审批层级等事项，由省交通运输、海洋经济主管部门会同发展改革等部门规定，报省人民政府批准后实施。
批准临时使用港口岸线的，应当对临时使用期限、范围、功能、是否允许建设永久性建筑物（构筑物）、期限届满后设施的处理以及相应责任予以明确。
临时使用港口岸线的期限一般不得超过三年。使用期限届满确需延续的，可以在使用期限届满前三十日内申请办理延续手续。
数量上限 · 「不得超过三年」
-/
def check_8c2858cb0fb8_12 := ceilingMet 3
theorem rule_8c2858cb0fb8_12 (actual : Nat) : check_8c2858cb0fb8_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8c2858cb0fb8_12 2, check_8c2858cb0fb8_12 3, check_8c2858cb0fb8_12 4) = (true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第二十七条　港口旅客运输服务经营人停业或者歇业的，应当提前六十日报告所在地港口主管部门。港口主管部门应当采取相应的措施，避免或者减少因停业、歇业对公众、公共利益造成的损害。
前款规定以外的港口经营人停业或者歇业的，应当提前三十日告知所在地港口主管部门。
提前量 · 「提前六十日」
-/
def check_8c2858cb0fb8_27 := leadDifference 60
theorem rule_8c2858cb0fb8_27 (actual : Nat) : check_8c2858cb0fb8_27 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_8c2858cb0fb8_27 59, check_8c2858cb0fb8_27 60, check_8c2858cb0fb8_27 61) = (-1, 0, 1) := by decide

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文
第二条　本条例适用于在本省行政区域内从事湿地保护、利用、修复及相关管理活动。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。湿地类型包括浅海水域、沿海滩涂、红树林地、河流水面、湖泊水面、水库水面、坑塘水面、沟渠、内陆滩涂、森林沼泽、灌丛沼泽、沼泽地、沼泽草地等。
江河、湖泊、海域等的湿地保护、利用及相关管理活动，同时适用水资源管理、防洪、水污染防治、海洋环境保护、渔业、海域使用管理等有关法律、法规的规定。
数量上限 · 「不超过六米」
-/
def check_bb778b941e24_2 := ceilingMet 6
theorem rule_bb778b941e24_2 (actual : Nat) : check_bb778b941e24_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_bb778b941e24_2 5, check_bb778b941e24_2 6, check_bb778b941e24_2 7) = (true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第十六条　市、县人民政府或者其委托的燃气主管部门应当与取得管道燃气特许经营权的企业签订特许经营协议，并在协议签订后由燃气主管部门颁发管道燃气经营许可证。
管道燃气特许经营协议一般应当包括下列内容：
（一）特许经营内容、区域及期限；
（二）产品质量标准、计量标准和服务规范；
（三）确定和调整燃气价格及其他收费标准的方法与原则；
（四）安全生产要求和保障措施；
（五）设施的权属与处置权限；
（六）设施维护、更新改造以及设施移交时的质量标准；
（七）特许经营权的变更、转让和终止；
（八）履约担保；
（九）违约责任及争议解决方式；
（十）应当约定的其他事项。
管道燃气特许经营协议应当对管网建设计划及管道燃气经营企业承担的普遍服务义务作出约定。
管道燃气特许经营的期限应当根据项目的经营规模、经营方式、投资回报周期等因素确定，但最长不得超过三十年。
数量上限 · 「最长不得超过三十年」
-/
def check_f8c3d578aea2_16 := ceilingMet 30
theorem rule_f8c3d578aea2_16 (actual : Nat) : check_f8c3d578aea2_16 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_f8c3d578aea2_16 29, check_f8c3d578aea2_16 30, check_f8c3d578aea2_16 31) = (true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第二十四条　管道燃气经营企业因燃气工程施工、设施检修等情况，确需降压或者暂停供气的，应当提前四十八小时予以公告；因不可抗力或者燃气设施抢修等紧急情况，确需降压或者停气的，应当及时告知燃气用户，并按照规定向燃气主管部门报告；恢复供气应当事先通知燃气用户。
提前量 · 「提前四十八小时」
-/
def check_f8c3d578aea2_24 := leadDifference 48
theorem rule_f8c3d578aea2_24 (actual : Nat) : check_f8c3d578aea2_24 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_f8c3d578aea2_24 47, check_f8c3d578aea2_24 48, check_f8c3d578aea2_24 49) = (-1, 0, 1) := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第十三条　省、设区的市生活垃圾管理部门会同有关部门，根据国家、省有关规定和要求，结合本地区人口、地域、生活垃圾产生量、处理目标等情况，组织编制本地区生活垃圾治理专项规划，报本级人民政府批准。
生活垃圾治理专项规划应当符合国土空间规划，明确生活垃圾分类投放、分类收集、分类运输、分类处理设施以及再生资源回收网点、集中分拣中心、交易市场的布局、规模和标准。
编制生活垃圾治理专项规划，应当采取座谈会、论证会、听证会等方式，听取专家和公众的意见。规划草案应当向社会公示，公示时间不少于二十日。
数量下限 · 「不少于二十日」
-/
def check_8356279fe0f8_13 := floorMet 20
theorem rule_8356279fe0f8_13 (actual : Nat) : check_8356279fe0f8_13 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_8356279fe0f8_13 19, check_8356279fe0f8_13 20, check_8356279fe0f8_13 21) = (false, true, true) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文
第三十七条　编制有序用电方案应当符合下列规定：
（一）采用先错峰、后避峰、再限电的顺序；
（二）确保城乡居民生活用电，医院、学校、军事、金融、交通运输站（场）、农业生产、广播电视、国家机关、大型数据中心等重要单位或者领域用电，以及公共场所的安全保障用电；
（三）重点限制有列入国家淘汰类或者限制类产品（工艺、技术）、单位产品能耗高于能耗限额标准、高耗低效等企业用电以及景观照明用电。
有序用电方案报送审批前，电力管理部门应当将方案草案予以公示，征求用户意见。公示的时间不少于七日。
数量下限 · 「不少于七日」
-/
def check_db3c70e51283_37 := floorMet 7
theorem rule_db3c70e51283_37 (actual : Nat) : check_db3c70e51283_37 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_db3c70e51283_37 6, check_db3c70e51283_37 7, check_db3c70e51283_37 8) = (false, true, true) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文
第四十七条　发生供电故障的，供电企业应当迅速处理，及时恢复正常供电。供电企业工作人员到达现场抢修的期限，自接到报修起，城镇建成区内不得超过一小时，交通不便的山区、海岛地区不得超过四小时，其他区域不得超过两小时。因天气、交通等特殊原因无法在规定期限内到达现场的，应当及时向用户说明原因。
数量上限 · 「不得超过一小时」
-/
def check_db3c70e51283_47 := ceilingMet 1
theorem rule_db3c70e51283_47 (actual : Nat) : check_db3c70e51283_47 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_db3c70e51283_47 0, check_db3c70e51283_47 1, check_db3c70e51283_47 2) = (true, true, false) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第十五条　管道埋设施工需要临时占用土地的，管道企业应当根据土地权属与有关自然资源或者林业主管部门、农村集体经济组织、村民委员会签订临时用地合同，并依法办理临时用地手续。国有土地有土地使用权人的，临时用地合同由管道企业与土地使用权人签订。
临时用地合同应当包括下列内容：
（一）临时占用土地补偿及补偿对象；
（二）拆除、搬迁地上建筑物（含构筑物，下同）造成损失的补偿及补偿对象；
（三）采伐、迁移地上种植物、养殖物造成损失的补偿及补偿对象；
（四）改变种植、养殖方式造成损失的补偿及补偿对象；
（五）临时用地期限，该期限一般不超过两年；
（六）土地复垦质量要求；
（七）双方认为需要约定的其他内容。
管道路由线位放样后，在临时用地范围内新增建筑物或者新增种植物、养殖物以及改变种植、养殖方式的部分，不予补偿。
数量上限 · 「不超过两年」
-/
def check_2076f8be197a_15 := ceilingMet 2
theorem rule_2076f8be197a_15 (actual : Nat) : check_2076f8be197a_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2076f8be197a_15 1, check_2076f8be197a_15 2, check_2076f8be197a_15 3) = (true, true, false) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第二十九条　施工单位进行下列施工作业，应当向管道所在地县级以上人民政府发展改革（能源）主管部门提出申请:
（一）穿跨越管道的施工作业；
（二）在管道线路中心线两侧各五米至五十米以及本条例第五十条第一项所列管道附属设施周边一百米地域范围内，新建、改建、扩建铁路、公路、河渠，架设电力线路，埋设地下电缆、光缆，设置安全接地体、避雷接地体；
（三）在管道线路中心线两侧各二百米以及本条例第五十条第一项所列管道附属设施周边五百米地域范围内，进行爆破、地震法勘探或者工程挖掘、工程钻探、采矿。
县级以上人民政府发展改革（能源）主管部门接到申请后，应当组织施工单位与管道企业协商确定施工作业方案，并签订安全防护协议；协商不成的，县级以上人民政府发展改革（能源）主管部门应当组织进行安全评审，作出是否批准作业的决定。
因本条第一款规定的施工作业或者其他原因，需要减少油气输送量或者停止通油通气的，管道企业应当将作业时间和受影响区域提前四十八小时向社会公告。
提前量 · 「提前四十八小时」
-/
def check_2076f8be197a_29 := leadDifference 48
theorem rule_2076f8be197a_29 (actual : Nat) : check_2076f8be197a_29 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_2076f8be197a_29 47, check_2076f8be197a_29 48, check_2076f8be197a_29 49) = (-1, 0, 1) := by decide

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文
第三十八条　违反本条例第二十六条、第二十八条规定的，由县级以上地质矿产主管部门按规定权限责令限期改正；逾期不改正的，处以一万元以下的罚款；情节严重的，由原登记发证机关吊销许可证。
罚款上限 · 「一万元以下的罚款」
-/
def check_92bb65534183_38 := ceilingMet 1000000
theorem rule_92bb65534183_38 (actual : Nat) : check_92bb65534183_38 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_92bb65534183_38 999999, check_92bb65534183_38 1000000, check_92bb65534183_38 1000001) = (true, true, false) := by decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文
第五十四条　违反本条例规定，采取虚报、隐瞒、伪造等手段，骗取补助资金或者社会养老服务补贴的，由民政部门责令退回非法获取的补助资金或者社会养老服务补贴，可以处非法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_cc537830a43c_54 := scaledBand 1 3
theorem rule_cc537830a43c_54 (base paid : Nat) :
    check_cc537830a43c_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_cc537830a43c_54 101 100, check_cc537830a43c_54 101 101, check_cc537830a43c_54 101 303, check_cc537830a43c_54 101 304, check_cc537830a43c_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文
第十四条　对无劳动能力、无生活来源且无法定赡养、抚养、扶养义务人，或者其法定赡养、抚养、扶养义务人无赡养、抚养、扶养能力的老年人、残疾人以及未满十六周岁的未成年人，按照国家和省的有关规定给予特困人员供养。
特困人员供养标准，由县级以上人民政府确定、公布。
特困人员供养应当与老年人保障、残疾人保障、困境儿童分类保障等制度相衔接。
未满周岁 · 「未满十六周岁」
-/
def check_f99aa438d81a_14 := younger 16
theorem rule_f99aa438d81a_14 (actual : Nat) : check_f99aa438d81a_14 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_f99aa438d81a_14 15, check_f99aa438d81a_14 16, check_f99aa438d81a_14 17) = (true, false, false) := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第十条　企业、民办非企业单位等每月按照全部职工工资总额的一定比例缴纳基本养老保险费。国家机关、事业单位和社会团体每月按照参保人员工资总额的一定比例缴纳基本养老保险费。
用人单位的缴费比例一般不得超过百分之二十。具体比例按照国家和省人民政府规定的权限确定。
用人单位缴纳的基本养老保险费按照规定列支。
比例上限 · 「不得超过百分之二十」
-/
def check_e81b1a594a42_10 := fractionMax 20 100
theorem rule_e81b1a594a42_10 (total part : Nat) :
    check_e81b1a594a42_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 20 * total = 0 :=
  fraction_max_excess 20 100 total part
example : (check_e81b1a594a42_10 100 19, check_e81b1a594a42_10 100 20, check_e81b1a594a42_10 100 21, check_e81b1a594a42_10 0 0, check_e81b1a594a42_10 100 101) =
    (true, true, false, false, false) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第三十条　因工程建设施工等需要修建便桥等临时跨航道建筑物的，建设单位应当事先征得所在地航道主管部门同意。航道主管部门应当对其通航标准和技术规范、使用期限、恢复保证措施以及相应的责任予以明确。
临时跨航道建筑物许可的有效期不得超过两年。有效期届满的，建设单位应当及时拆除。因工程建设尚未竣工等原因需要延期使用的，建设单位应当在有效期届满三十日前向原审批机关申请延期。
数量上限 · 「不得超过两年」
-/
def check_ca370df2a79b_30 := ceilingMet 2
theorem rule_ca370df2a79b_30 (actual : Nat) : check_ca370df2a79b_30 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ca370df2a79b_30 1, check_ca370df2a79b_30 2, check_ca370df2a79b_30 3) = (true, true, false) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第三十五条　通航建筑物的运行应当服从航道主管部门的管理。航道主管部门应当加强监督检查，定期对通航建筑物运行情况进行考评。
通航建筑物的运行调度方案和定期检修停航方案应当经航道主管部门同意。涉及规划等级为一级至四级的内河航道或者沿海五百吨级以上航道的，由省交通运输主管部门审核；涉及其他航道的，由设区的市航道主管部门审核。停航检修的，应当提前三十日向社会公告。
通航建筑物的运行时间应当与船舶通行需求相适应。不属于全天候运行的通航建筑物应当建立应急延时运行机制。
通航建筑物满足设计运行条件的，应当实施通闸运行。通闸运行条件调整的，运行单位应当组织通闸安全专项论证。
提前量 · 「提前三十日」
-/
def check_ca370df2a79b_35 := leadDifference 30
theorem rule_ca370df2a79b_35 (actual : Nat) : check_ca370df2a79b_35 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_ca370df2a79b_35 29, check_ca370df2a79b_35 30, check_ca370df2a79b_35 31) = (-1, 0, 1) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第八条　班车客运经营者应当按照核定的班车客运线路从事客运经营活动，提供的服务质量应当符合承诺标准。
班车客运经营者应当在核定的经营期限内向公众提供连续的运输服务，不得转让客运班线营运权，不得擅自暂停或者终止班线营运；需要暂停或者终止班线营运的，应当提前三十日报经原许可机关同意。原许可机关同意暂停或者终止班线营运的，应当依法安排其他经营者从事班线营运或者提前向公众公告终止班线营运。
班车客运经营者不得途中甩客、站外揽客。
提前量 · 「提前三十日」
-/
def check_d5b278273081_8 := leadDifference 30
theorem rule_d5b278273081_8 (actual : Nat) : check_d5b278273081_8 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_d5b278273081_8 29, check_d5b278273081_8 30, check_d5b278273081_8 31) = (-1, 0, 1) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第十九条　2022年10月1日以后市、县人民政府授予的巡游出租车营运权，其营运权期限不超过六年。授予巡游出租车营运权不得收取使用费。
2022年10月1日以后投入营运的巡游出租车，其最长行驶里程不超过九十万公里；市、县人民政府应当根据其确定的车辆最长行驶里程和当地巡游出租车年平均行驶里程数，确定车辆最长使用年限，但最长不超过八年。
在充电设施等条件具备的地区，巡游出租车应当主要采用新能源车型。
数量上限 · 「不超过六年」
-/
def check_d5b278273081_19 := ceilingMet 6
theorem rule_d5b278273081_19 (actual : Nat) : check_d5b278273081_19 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d5b278273081_19 5, check_d5b278273081_19 6, check_d5b278273081_19 7) = (true, true, false) := by decide

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文
第十七条　违反本条例规定，有关法律、法规已有行政处罚规定的，从其规定。
在鉴湖水域保护范围内违反规定从事种菱、种草、网箱养鱼、河蚌育珠或者畜禽养殖等活动的，由环境保护部门责令限期改正；逾期不改正的，强制拆除、清除，所需费用由违法者承担，并处一万元以下的罚款。
造成鉴湖水域污染的单位和个人，必须依法承担排除危害、赔偿损失等民事责任。
罚款上限 · 「一万元以下的罚款」
-/
def check_d16b582efcd8_17 := ceilingMet 1000000
theorem rule_d16b582efcd8_17 (actual : Nat) : check_d16b582efcd8_17 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_d16b582efcd8_17 999999, check_d16b582efcd8_17 1000000, check_d16b582efcd8_17 1000001) = (true, true, false) := by decide

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文
第二十条　违反本条例规定，未按照要求编制洪水影响评价报告或者洪水影响评价报告未经审查批准开工建设的，由县级以上人民政府水行政主管部门责令限期改正；逾期不改正的，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_8361e885f9b8_20 := ceilingMet 5000000
theorem rule_8361e885f9b8_20 (actual : Nat) : check_8361e885f9b8_20 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_8361e885f9b8_20 4999999, check_8361e885f9b8_20 5000000, check_8361e885f9b8_20 5000001) = (true, true, false) := by decide

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文
第四十条　违反本条例第二十二条规定，未征得铁路运输企业同意或者未签订安全协议，在铁路线路安全保护区内从事相关活动，或者违反保证铁路安全的国家标准、行业标准和施工安全规范，影响铁路运输安全的，由铁路监督管理机构责令改正，可以处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_e87d283d2616_40 := ceilingMet 10000000
theorem rule_e87d283d2616_40 (actual : Nat) : check_e87d283d2616_40 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_e87d283d2616_40 9999999, check_e87d283d2616_40 10000000, check_e87d283d2616_40 10000001) = (true, true, false) := by decide

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文
第四十三条　违反本条例第二十九条第一款规定，在铁路路基保护区内堆放超过质量限值的重载物品的，由铁路监督管理机构责令改正，可以处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_e87d283d2616_43 := ceilingMet 10000000
theorem rule_e87d283d2616_43 (actual : Nat) : check_e87d283d2616_43 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_e87d283d2616_43 9999999, check_e87d283d2616_43 10000000, check_e87d283d2616_43 10000001) = (true, true, false) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第十条　参加集体协商的每方代表人数不得少于三人，规模以上企业参加集体协商的每方代表人数不得少于五人，用人单位一方的协商代表不得多于劳动者一方的协商代表，并各自确定一名首席代表。
已经建立工会的用人单位，劳动者一方的首席代表由工会负责人担任，其他协商代表由职工代表大会或者职工大会选举产生。尚未建立工会的用人单位，劳动者一方协商代表在地方工会或者产业工会指导下由职工民主推举产生，并经用人单位职工代表大会全体代表过半数同意或者全体职工过半数同意，首席代表从参加协商的劳动者代表中推举产生。女性、残疾人劳动者较多的用人单位，劳动者一方的协商代表中应当有相应比例的女性、残疾人代表。
用人单位一方协商代表由本单位法定代表人选派，首席代表由本单位法定代表人或者主要负责人担任。
集体协商双方首席代表可以书面委托本单位以外的专业人员作为本方协商代表，但受委托的人数不得超过本方代表的三分之一。
集体协商代表不得兼任用人单位一方代表和劳动者一方代表。
数量下限 · 「不得少于三人」
-/
def check_b368bf21137f_10 := floorMet 3
theorem rule_b368bf21137f_10 (actual : Nat) : check_b368bf21137f_10 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_b368bf21137f_10 2, check_b368bf21137f_10 3, check_b368bf21137f_10 4) = (false, true, true) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第十条　风景名胜区内的土地、森林等自然资源和房屋等财产的所有权人、使用权人的合法权益受法律保护。因设立风景名胜区，对有关资源、财产的所有权人、使用权人造成损失的，应当依法给予补偿。
县级以上人民政府申请设立风景名胜区前，应当与拟设立的风景名胜区内的土地、森林等自然资源和房屋等财产的所有权人、使用权人进行充分协商，并将风景名胜区设立方案向社会公告，征求专家和公众意见。公告期限不得少于三十日。
设立风景名胜区的申请材料中，应当附具与有关资源、财产的所有权人、使用权人协商的内容和结果，以及专家和公众意见的采纳情况、理由。
数量下限 · 「不得少于三十日」
-/
def check_5e3d94522811_10 := floorMet 30
theorem rule_5e3d94522811_10 (actual : Nat) : check_5e3d94522811_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5e3d94522811_10 29, check_5e3d94522811_10 30, check_5e3d94522811_10 31) = (false, true, true) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第五十三条　违反本条例第十六条第二款规定，风景名胜区规划编制单位违反国家和省有关标准、规范编制风景名胜区规划的，由所在地城市、县人民政府城乡规划主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低资质等级或者吊销资质证书。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_5e3d94522811_53 := scaledBand 1 2
theorem rule_5e3d94522811_53 (base paid : Nat) :
    check_5e3d94522811_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_5e3d94522811_53 101 100, check_5e3d94522811_53 101 101, check_5e3d94522811_53 101 202, check_5e3d94522811_53 101 203, check_5e3d94522811_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文
第十八条　省食品安全追溯系统中追溯食品相关记录和凭证保存期限不得少于追溯食品保质期满后六个月，没有明确保质期的，保存期限不得少于两年；追溯食用农产品相关记录和凭证保存期限不得少于六个月。
数量下限 · 「不得少于两年」
-/
def check_d3d79a263e8a_18 := floorMet 2
theorem rule_d3d79a263e8a_18 (actual : Nat) : check_d3d79a263e8a_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d3d79a263e8a_18 1, check_d3d79a263e8a_18 2, check_d3d79a263e8a_18 3) = (false, true, true) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第十九条　企业因生产经营需要，可以以非公开方式向合格投资者进行定向债券融资，按照约定的期限和方式偿还本息。每期定向债券融资的合格投资者不得超过二百人。
数量上限 · 「不得超过二百人」
-/
def check_4dca232a2ed6_19 := ceilingMet 200
theorem rule_4dca232a2ed6_19 (actual : Nat) : check_4dca232a2ed6_19 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_4dca232a2ed6_19 199, check_4dca232a2ed6_19 200, check_4dca232a2ed6_19 201) = (true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第二十条　企业进行定向债券融资的，应当符合下列要求：
（一）在温州市行政区域区内注册登记，具有法人资格；
（二）经营状况良好，有支付融资本息能力；
（三）融资后资产负债率不得高于百分之七十；
（四）融资期限在一年以上；
（五）温州市人民政府规定的其他要求。
比例上限 · 「不得高于百分之七十」
-/
def check_4dca232a2ed6_20 := fractionMax 70 100
theorem rule_4dca232a2ed6_20 (total part : Nat) :
    check_4dca232a2ed6_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 70 * total = 0 :=
  fraction_max_excess 70 100 total part
example : (check_4dca232a2ed6_20 100 69, check_4dca232a2ed6_20 100 70, check_4dca232a2ed6_20 100 71, check_4dca232a2ed6_20 0 0, check_4dca232a2ed6_20 100 101) =
    (true, true, false, false, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第二十一条　民间资金管理企业可以以非公开方式向合格投资者募集定向集合资金，对特定的生产经营项目进行投资。每期定向集合资金的合格投资者不得超过二百人。
定向集合资金的投资方式可以由投资相关各方约定。定向集合资金的合格投资者按照募集合同的约定享受权益、承担风险。
数量上限 · 「不得超过二百人」
-/
def check_4dca232a2ed6_21 := ceilingMet 200
theorem rule_4dca232a2ed6_21 (actual : Nat) : check_4dca232a2ed6_21 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_4dca232a2ed6_21 199, check_4dca232a2ed6_21 200, check_4dca232a2ed6_21 201) = (true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第二十三条　民间资金管理企业募集的资金总额不得超过其净资产的八倍，并应当由温州市行政区域内具备国家规定条件的金融机构托管。
除募集合同另有约定外，民间资金管理企业在其募集的每期资金中的出资比例不得低于百分之十。
定向集合资金应当用于募集时确定的生产经营项目。项目闲置资金经持有三分之二以上该期定向集合资金份额的合格投资者同意，可以用于温州市行政区域内不超过六个月的短期民间借贷；但是数额不得超过该期定向集合资金总额的百分之三十。
数量上限 · 「不超过六个月」
-/
def check_4dca232a2ed6_23 := ceilingMet 6
theorem rule_4dca232a2ed6_23 (actual : Nat) : check_4dca232a2ed6_23 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_4dca232a2ed6_23 5, check_4dca232a2ed6_23 6, check_4dca232a2ed6_23 7) = (true, true, false) := by decide

end LocalLaw.Supplement
