import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第五十二条　违反本条例第二十三条规定，偷工减料、偷换材料或者谎报用工用料的，处以五万元以下罚款；情节严重的，停业整顿。
罚款上限 · 「五万元以下罚款」
-/
def check_04601ef9c3f2_52 := ceilingMet 5000000
theorem rule_04601ef9c3f2_52 (actual : Nat) : check_04601ef9c3f2_52 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_04601ef9c3f2_52 4999999, check_04601ef9c3f2_52 5000000, check_04601ef9c3f2_52 5000001) = (true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第五十三条　违反本条例第二十六条规定，强制、误导消费者购买商品或者接受服务的，可以根据情节处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_04601ef9c3f2_53 := ceilingMet 1000000
theorem rule_04601ef9c3f2_53 (actual : Nat) : check_04601ef9c3f2_53 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_04601ef9c3f2_53 999999, check_04601ef9c3f2_53 1000000, check_04601ef9c3f2_53 1000001) = (true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第五十四条　违反本条例第二十七条、第二十九条规定，进行价格欺诈或者不按国家规定收取费用的，没收违法所得、处以二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_04601ef9c3f2_54 := ceilingMet 2000000
theorem rule_04601ef9c3f2_54 (actual : Nat) : check_04601ef9c3f2_54 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_04601ef9c3f2_54 1999999, check_04601ef9c3f2_54 2000000, check_04601ef9c3f2_54 2000001) = (true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第五十五条　违反本条例第三十条规定的，予以警告、没收违法所得、没收非法财物、处以二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_04601ef9c3f2_55 := ceilingMet 2000000
theorem rule_04601ef9c3f2_55 (actual : Nat) : check_04601ef9c3f2_55 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_04601ef9c3f2_55 1999999, check_04601ef9c3f2_55 2000000, check_04601ef9c3f2_55 2000001) = (true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第五十六条　违反本条例第三十一条第一项规定的，予以警告、没收违法所得、处以违法所得一倍以上五倍以下罚款，没有违法所得的，处以一万元以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_04601ef9c3f2_56 := scaledBand 1 5
theorem rule_04601ef9c3f2_56 (base paid : Nat) :
    check_04601ef9c3f2_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_04601ef9c3f2_56 101 100, check_04601ef9c3f2_56 101 101, check_04601ef9c3f2_56 101 505, check_04601ef9c3f2_56 101 506, check_04601ef9c3f2_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第三十五条　配备火灾自动报警系统和需要联动控制消防设备的建筑应当设置消防控制室。
设有消防控制室的单位应当安排专人二十四小时值班，每班不少于两人；通过城市消防远程监控系统，实现远程操作消防控制室所有控制功能的，可以单人值班。
值班人员应当取得相应等级的消防职业资格证书，掌握火警处置以及启动消防设施的方法，确保及时发现并准确处理火灾和故障报警。
数量下限 · 「不少于两人」
-/
def check_e044c29a15fc_35 := floorMet 2
theorem rule_e044c29a15fc_35 (actual : Nat) : check_e044c29a15fc_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e044c29a15fc_35 1, check_e044c29a15fc_35 2, check_e044c29a15fc_35 3) = (false, true, true) := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文
第十八条　建设项目确需临时占用湿地的，用地单位或者个人应当按照有关法律、法规的规定办理相关手续，临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_9640681e89ec_18 := ceilingMet 2
theorem rule_9640681e89ec_18 (actual : Nat) : check_9640681e89ec_18 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9640681e89ec_18 1, check_9640681e89ec_18 2, check_9640681e89ec_18 3) = (true, true, false) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文
第二十六条　  烟草专卖行政执法人员在进行执法检查时不得少于两人，并应出示国务院烟草专卖行政主管部门颁发的检查证件；未出示有效证件的，当事人有权拒绝配合。
数量下限 · 「不得少于两人」
-/
def check_a833291cc530_26 := floorMet 2
theorem rule_a833291cc530_26 (actual : Nat) : check_a833291cc530_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a833291cc530_26 1, check_a833291cc530_26 2, check_a833291cc530_26 3) = (false, true, true) := by decide

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文
第三十条　违反第二十条规定，在禁止吸烟区内吸烟的，由所在地爱卫会办公室或相关职能部门责令改正，拒不改正的，处五十元以下罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_bd80839530a4_30 := ceilingMet 5000
theorem rule_bd80839530a4_30 (actual : Nat) : check_bd80839530a4_30 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_bd80839530a4_30 4999, check_bd80839530a4_30 5000, check_bd80839530a4_30 5001) = (true, true, false) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第六十六条　物业服务合同期限届满前九十日，业主委员会应当组织召开业主大会会议，对续聘或者选聘物业服务企业的方案进行表决，并在物业服务合同期限届满前六十日将决定书面告知物业服务企业。业主大会决定续聘的，业主委员会应当在物业服务合同期限届满前三十日与物业服务企业续签物业服务合同；业主大会决定选聘新的物业服务企业的，原物业服务企业应当在新的物业服务企业接管之前，继续处理物业服务事项，并配合新选聘的物业服务企业接管。
物业服务企业决定不再续签物业服务合同的，应当在物业服务合同期限届满前九十日书面告知业主委员会；没有业主委员会的，应当在合同期限届满前九十日公告，并书面告知物业所在地街道办事处、乡（镇）人民政府、居（村）民委员会。
物业服务合同期限届满，业主大会没有作出选聘或者续聘决定，物业服务企业按照原合同约定继续提供服务的，原物业服务合同继续有效，但是服务期限为不定期。当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
提前量 · 「提前六十日」
-/
def check_53b44a05d5c7_66 := leadDifference 60
theorem rule_53b44a05d5c7_66 (actual : Nat) : check_53b44a05d5c7_66 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_53b44a05d5c7_66 59, check_53b44a05d5c7_66 60, check_53b44a05d5c7_66 61) = (-1, 0, 1) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第六十七条　物业服务企业退出物业管理区域，业主、业主大会未选聘出新的物业服务企业，也未约定业主自行管理或者其他管理人管理的，由全体业主在街道办事处、乡（镇）人民政府指导下共同承担管理责任。
经业主委员会或者百分之二十以上业主申请，居（村）民委员会可以在街道办事处、乡（镇）人民政府委托下，组织提供应急管理。应急管理内容仅限于环境卫生、垃圾清运、电梯运行、消防安全等维持业主基本生活服务事项，相关费用由全体业主承担。应急管理期限一般不超过六个月。
应急管理实施前，街道办事处、乡（镇）人民政府应当将服务内容、服务期限、服务费用等相关内容予以公告。
数量上限 · 「不超过六个月」
-/
def check_53b44a05d5c7_67 := ceilingMet 6
theorem rule_53b44a05d5c7_67 (actual : Nat) : check_53b44a05d5c7_67 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_53b44a05d5c7_67 5, check_53b44a05d5c7_67 6, check_53b44a05d5c7_67 7) = (true, true, false) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第七十七条　物业管理区域内规划用于停放机动车的车位（库），应当首先满足业主的需要。
建设单位依法出售车位（库），应当进行公告，不得出售给业主以外的单位或者个人。公告之日起六个月内，属住宅配套车位（库）的，每户业主只能购买一个车位（库），公告之日起满六个月有多余车位（库）的，可以向其他业主出售，每户业主总计购买住宅配套车位（库）不得超过二个；属非住宅配套车位（库）的，每户业主购买的车位（库）数量的比例，不得超过持有房屋面积占总非住宅建筑物面积的比例。经人民法院生效法律文书或者仲裁裁决确认将建设单位的车位（库）权属登记给业主以外的单位或者个人的，其车位（库）的出售、租赁应当首先满足业主的需要。
建设单位应当公开未出售或者未附赠的车位（库），业主要求承租的，建设单位不得拒绝。
车位（库）有空余的，经公示后，可以临时出租给业主以外的单位或者个人，每次租期不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_53b44a05d5c7_77 := ceilingMet 6
theorem rule_53b44a05d5c7_77 (actual : Nat) : check_53b44a05d5c7_77 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_53b44a05d5c7_77 5, check_53b44a05d5c7_77 6, check_53b44a05d5c7_77 7) = (true, true, false) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第十二条　特种设备销售单位应当遵守下列规定：
（一）销售的特种设备符合安全技术规范以及相关标准的要求，并向购买人提供完整的出厂资料；
（二）建立特种设备检查验收和销售记录制度，记录保存时间不得低于特种设备的使用期限，无使用期限的不得少于十年；
（三）不得销售未取得许可生产的特种设备，未经检验或者检验不合格的特种设备，国家明令淘汰或者已经报废的特种设备；
（四）法律、法规的其他规定。
数量下限 · 「不得少于十年」
-/
def check_27101f8a98b3_12 := floorMet 10
theorem rule_27101f8a98b3_12 (actual : Nat) : check_27101f8a98b3_12 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_27101f8a98b3_12 9, check_27101f8a98b3_12 10, check_27101f8a98b3_12 11) = (false, true, true) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第四十条　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，开展监控、自动监测，并与生态环境主管部门的监控设备联网，保证自动监测设备正常运行和自动监测数据的真实、完整、有效，按照规定保存原始记录，保存时间不得低于五年。
自动监测设备取得的数据经生态环境主管部门核实后，可以作为实施生态环境保护监督管理的依据。
数量下限 · 「不得低于五年」
-/
def check_35b3ceb95a12_40 := floorMet 5
theorem rule_35b3ceb95a12_40 (actual : Nat) : check_35b3ceb95a12_40 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_35b3ceb95a12_40 4, check_35b3ceb95a12_40 5, check_35b3ceb95a12_40 6) = (false, true, true) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第三十七条　生活垃圾集中转运设施的运营管理单位应当遵守下列规定：
（一）按照规定分类接收、规范存放、分类转运生活垃圾；
（二）厨余垃圾和其他垃圾应当密闭存放，存放时间不得超过二十四小时；
（三）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的污染物；
（四）制定应急预案，并报市城市管理主管部门备案；
（五）执行其他操作规程和行业规范。
农村生活垃圾集中转运设施的运营管理单位可以根据生活垃圾类别和收运量适当延长存放时间。
数量上限 · 「不得超过二十四小时」
-/
def check_087a2ec4ec71_37 := ceilingMet 24
theorem rule_087a2ec4ec71_37 (actual : Nat) : check_087a2ec4ec71_37 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_087a2ec4ec71_37 23, check_087a2ec4ec71_37 24, check_087a2ec4ec71_37 25) = (true, true, false) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第五十七条　违反本条例规定，不缴纳或者少缴纳生活垃圾处理费的，由城市管理主管部门责令限期缴纳；逾期未缴纳的，处应当缴纳的生活垃圾处理费一倍以上三倍以下的罚款，但对单位罚款最高不超过三万元，对个人罚款最高不超过一千元。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_087a2ec4ec71_57 := scaledBand 1 3
theorem rule_087a2ec4ec71_57 (base paid : Nat) :
    check_087a2ec4ec71_57 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_087a2ec4ec71_57 101 100, check_087a2ec4ec71_57 101 101, check_087a2ec4ec71_57 101 303, check_087a2ec4ec71_57 101 304, check_087a2ec4ec71_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第十六条　增值电信业务经营许可证有效期满需继续经营的，应当在期限届满前六十日内续办经营许可证；终止经营的，应当提前九十日向市电信主管部门报告，并按国家有关规定做好善后工作。
提前量 · 「提前九十日」
-/
def check_e02e0e62e5fa_16 := leadDifference 90
theorem rule_e02e0e62e5fa_16 (actual : Nat) : check_e02e0e62e5fa_16 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_e02e0e62e5fa_16 89, check_e02e0e62e5fa_16 90, check_e02e0e62e5fa_16 91) = (-1, 0, 1) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第二十八条　采矿许可证的有效期按照矿山建设规模分类确定：大型矿山不得超过三十年；中型矿山不得超过二十年；小型矿山不得超过十年。
采矿许可证有效期届满自行失效。采矿权人需要延续开采的，应当在采矿许可证有效期届满的三十日前申请办理延续手续。
数量上限 · 「不得超过三十年」
-/
def check_6a8481b08d26_28 := ceilingMet 30
theorem rule_6a8481b08d26_28 (actual : Nat) : check_6a8481b08d26_28 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_6a8481b08d26_28 29, check_6a8481b08d26_28 30, check_6a8481b08d26_28 31) = (true, true, false) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第五十四条　未取得勘查许可证擅自进行勘查工作的，超越批准的勘查区块范围进行勘查的，由规划自然资源主管部门责令停止违法行为，予以警告，可以并处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_6a8481b08d26_54 := ceilingMet 10000000
theorem rule_6a8481b08d26_54 (actual : Nat) : check_6a8481b08d26_54 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_6a8481b08d26_54 9999999, check_6a8481b08d26_54 10000000, check_6a8481b08d26_54 10000001) = (true, true, false) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第五十七条　应当编制矿山地质环境保护与土地复垦方案而未编制的，或者扩大开采规模、变更矿区范围、开采方式、开采矿种等改变矿产资源开发利用方案，未重新编制矿山地质环境保护与土地复垦方案并经原审批机关批准的，由规划自然资源主管部门责令限期改正；逾期不改正的，处三万元以下的罚款，不受理其申请新的采矿许可证或者申请采矿许可证延续、变更、注销。
罚款上限 · 「三万元以下的罚款」
-/
def check_6a8481b08d26_57 := ceilingMet 3000000
theorem rule_6a8481b08d26_57 (actual : Nat) : check_6a8481b08d26_57 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_6a8481b08d26_57 2999999, check_6a8481b08d26_57 3000000, check_6a8481b08d26_57 3000001) = (true, true, false) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第五十八条　采矿权人未按照矿山地质环境保护与土地复垦方案实施的，或者在矿山被批准关闭、闭坑前未完成治理恢复的，由规划自然资源主管部门责令限期改正；逾期不改正的，处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_6a8481b08d26_58 := ceilingMet 3000000
theorem rule_6a8481b08d26_58 (actual : Nat) : check_6a8481b08d26_58 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_6a8481b08d26_58 2999999, check_6a8481b08d26_58 3000000, check_6a8481b08d26_58 3000001) = (true, true, false) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第六十条　从事矿产资源勘查开采技术服务的单位和个人，未按照规定向规划自然资源主管部门如实报告有关情况、提供有关资料或者拒绝接受监督检查的，由规划自然资源主管部门责令限期改正；逾期不改正的，处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_6a8481b08d26_60 := ceilingMet 5000000
theorem rule_6a8481b08d26_60 (actual : Nat) : check_6a8481b08d26_60 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_6a8481b08d26_60 4999999, check_6a8481b08d26_60 5000000, check_6a8481b08d26_60 5000001) = (true, true, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第二十五条　邮政企业、快递企业应当建立并执行收寄验视制度，发现邮寄和快递的物品内夹带毒品的，应当按照国家有关规定处理；对寄件人交寄的平常邮件以外的邮件、快件，应当提示寄件人如实、完整填写寄递详情单。邮政企业、快递企业应当留存验视记录和寄递详情单不少于六个月。
物流企业应当如实记录托运人、提货人的姓名、地址、联系方式和托运货物的名称、数量等信息，加强货物交运前的检查工作，防止夹带、运输毒品。货物托运、提取的单据应当留存不少于三个月。
邮政、快递、物流企业发现邮寄、夹带、运输毒品、毒品原植物及其种子、幼苗的，或者非法寄递、托运易制毒化学品的，应当及时向公安机关或者有关主管部门报告并协助检查。
数量下限 · 「不少于六个月」
-/
def check_ed1e06f43f4a_25 := floorMet 6
theorem rule_ed1e06f43f4a_25 (actual : Nat) : check_ed1e06f43f4a_25 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_ed1e06f43f4a_25 5, check_ed1e06f43f4a_25 6, check_ed1e06f43f4a_25 7) = (false, true, true) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第三十九条　吸毒成瘾严重的下列人员，可以不适用强制隔离戒毒，但是，有第三十八条第一款规定情形的除外：
（一）因吸毒被公安机关初次查获，有固定住所和稳定的生活来源，具备家庭监护条件的人员；
（二）不满十六周岁的未成年人；
（三）已满十六周岁不满十八周岁的在校学生；
（四）六十周岁以上人员；
（五）因残疾或者患有严重疾病，生活不能自理的人员；
（六）系生活不能自理人的唯一抚养人、扶养人或者赡养人。
未满周岁 · 「不满十六周岁」
-/
def check_ed1e06f43f4a_39 := younger 16
theorem rule_ed1e06f43f4a_39 (actual : Nat) : check_ed1e06f43f4a_39 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_ed1e06f43f4a_39 15, check_ed1e06f43f4a_39 16, check_ed1e06f43f4a_39 17) = (true, false, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第四十条　怀孕或者正在哺乳自己不满一周岁婴儿的妇女吸毒成瘾的，不适用强制隔离戒毒。
未满周岁 · 「不满一周岁」
-/
def check_ed1e06f43f4a_40 := younger 1
theorem rule_ed1e06f43f4a_40 (actual : Nat) : check_ed1e06f43f4a_40 actual = true ↔ 0 < 1 - actual :=
  younger_gap 1 actual
example : (check_ed1e06f43f4a_40 0, check_ed1e06f43f4a_40 1, check_ed1e06f43f4a_40 2) = (true, false, false) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第四十三条　对于被解除强制隔离戒毒的人员，强制隔离戒毒决定机关可以责令其接受不超过三年的社区康复。社区康复参照法律、法规关于社区戒毒的规定实施。
数量上限 · 「不超过三年」
-/
def check_ed1e06f43f4a_43 := ceilingMet 3
theorem rule_ed1e06f43f4a_43 (actual : Nat) : check_ed1e06f43f4a_43 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_ed1e06f43f4a_43 2, check_ed1e06f43f4a_43 3, check_ed1e06f43f4a_43 4) = (true, true, false) := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文
第六十六条　违反本条例第二十四条第三款规定，单位或者个人擅自移动、拆除应急避难场所设施设备或者标志标识的，由配备设施设备或者设置标志标识的有关部门责令限期改正；逾期未改正的，对单位处五万元以下罚款，对个人处一千元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_423c1931157d_66 := ceilingMet 5000000
theorem rule_423c1931157d_66 (actual : Nat) : check_423c1931157d_66 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_423c1931157d_66 4999999, check_423c1931157d_66 5000000, check_423c1931157d_66 5000001) = (true, true, false) := by decide

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文
第二十三条　市、区县（自治县）留存的福利彩票公益金应当按照不低于百分之五十的比例用于养老事业发展，其使用情况应当向社会公开，并接受监督。
鼓励农村集体经济组织安排一定比例的集体经济收入用于养老事业发展。
比例下限 · 「不低于百分之五十」
-/
def check_829fc067c267_23 := fractionMin 50 100
theorem rule_829fc067c267_23 (total part : Nat) :
    check_829fc067c267_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_829fc067c267_23 100 49, check_829fc067c267_23 100 50, check_829fc067c267_23 100 51, check_829fc067c267_23 0 0, check_829fc067c267_23 100 101) =
    (false, true, true, false, false) := by decide

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文
第三十条　老年人是独生子女父母的，患病住院治疗且需要二级以上护理时，用人单位应当支持其子女进行护理照料，并给予每年累计不超过十天的护理时间，护理期间工资福利待遇不变。
数量上限 · 「不超过十天」
-/
def check_829fc067c267_30 := ceilingMet 10
theorem rule_829fc067c267_30 (actual : Nat) : check_829fc067c267_30 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_829fc067c267_30 9, check_829fc067c267_30 10, check_829fc067c267_30 11) = (true, true, false) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第十三条　  职工提前三十日以书面形式通知用人单位，可以解除劳动合同。职工在试用期内提前三日通知用人单位，可以解除劳动合同。
用人单位有下列情形之一的，职工可以解除劳动合同：
（一）未按照劳动合同约定提供劳动保护或者劳动条件的；
（二）未及时足额支付劳动报酬的；
（三）未依法为职工缴纳社会保险费的；
（四）用人单位的规章制度违反法律、法规的规定，损害劳动者权益的；
（五）因《中华人民共和国劳动合同法》第二十六条第一款规定的情形致使劳动合同无效的；
（六）法律、行政法规规定职工可以解除劳动合同的其他情形。
用人单位以暴力、威胁或者非法限制人身自由的手段强迫职工劳动的，或者用人单位违章指挥、强令冒险作业危及职工人身安全的，职工可以立即解除劳动合同，不需事先告知用人单位。
提前量 · 「提前三日」
-/
def check_a8a6f7291199_13 := leadDifference 3
theorem rule_a8a6f7291199_13 (actual : Nat) : check_a8a6f7291199_13 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_a8a6f7291199_13 2, check_a8a6f7291199_13 3, check_a8a6f7291199_13 4) = (-1, 0, 1) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第十六条　  用人单位应当以法定货币形式按期足额支付职工工资，不得克扣和无故拖欠职工工资。
因不可抗力原因，用人单位确实无法按期足额支付职工工资时，可以延期或者部分发放职工工资，但应当向职工说明原因，并应当在不可抗力消除后及时补发。
用人单位因生产经营困难，需延期支付工资的，应当在约定工资支付日五日前，征得职工本人或者本单位工会书面同意，延期一个月以上的，还应当提请职工（代表）大会同意，但最长不得超过两个月。
在建设、交通、矿山等领域推行工资保证金制度，工资保证金的使用、管理办法由市政府相关主管部门制定。
数量上限 · 「最长不得超过两个月」
-/
def check_a8a6f7291199_16 := ceilingMet 2
theorem rule_a8a6f7291199_16 (actual : Nat) : check_a8a6f7291199_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a8a6f7291199_16 1, check_a8a6f7291199_16 2, check_a8a6f7291199_16 3) = (true, true, false) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第十七条　  用人单位应当保证职工享有国家规定的节假日和周休息日，年休假、探亲假、婚丧假、计划生育假等带薪假期，以及劳动合同、集体合同约定的其它假期。
用人单位安排职工在法定休假日、周休息日工作或者延长工作时间，应当在不违背国家规定的前提下，坚持职工自愿和不损害职工身体健康的原则。确因生产经营需要，或特殊原因需要延长工作时间的，延长工作时间每日不得超过三小时，但是每月不得超过三十六小时。
违反国家规定强迫职工加班加点，职工可以拒绝，用人单位不得因此扣发职工工资和解除与职工的劳动关系。
用人单位安排职工在法定休假日工作或者延长工作时间，应当按照规定发放加班加点工资；安排职工在周休息日工作的，应当按照规定安排相应的补休，确实不能安排补休的，应当按照规定发放加班工资。
数量上限 · 「不得超过三小时」
-/
def check_a8a6f7291199_17 := ceilingMet 3
theorem rule_a8a6f7291199_17 (actual : Nat) : check_a8a6f7291199_17 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a8a6f7291199_17 2, check_a8a6f7291199_17 3, check_a8a6f7291199_17 4) = (true, true, false) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第三十条　  有下列情形之一的，视为用工单位与被派遣职工直接建立劳动关系：
（一）在非临时性、辅助性、替代性岗位使用被派遣职工的；
（二）使用未与劳务派遣单位签订劳动合同的被派遣职工的；
（三）临时性岗位使用的被派遣职工存续时间超过两年以上的；
（四）使用合同期满的被派遣职工逾期未续签劳动合同的；
（五）用人单位或者其所属单位出资或者合伙设立的劳务派遣单位，向本单位或者所属单位派遣职工的；
（六）其他违反法律法规有关劳务派遣的禁止性规定行为的。
前款第一项所称临时性岗位是指存续时间不超过一年的工作岗位；辅助性岗位是指为用工单位主营业务提供服务的工作单位；替代性岗位是指用工单位的直接用工因休假、培训、服役、工伤等情况不能提供劳动而暂时由被派遣职工代替的工作岗位。
数量上限 · 「不超过一年」
-/
def check_a8a6f7291199_30 := ceilingMet 1
theorem rule_a8a6f7291199_30 (actual : Nat) : check_a8a6f7291199_30 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_a8a6f7291199_30 0, check_a8a6f7291199_30 1, check_a8a6f7291199_30 2) = (true, true, false) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第五十五条　  用人单位不按照规定进行集体协商或者拒不如实提供协商所需的有关情况和资料，由人力资源和社会保障行政部门责令限期改正；拒不改正的，提请县级以上人民政府决定停业整顿，并处以一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_a8a6f7291199_55 := ceilingMet 1000000
theorem rule_a8a6f7291199_55 (actual : Nat) : check_a8a6f7291199_55 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_a8a6f7291199_55 999999, check_a8a6f7291199_55 1000000, check_a8a6f7291199_55 1000001) = (true, true, false) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第五十七条　  用人单位及其管理人员侵犯职工人身权利的，按照以下规定处理；给职工造成人身伤害或者经济损失的，应当依法承担赔偿责任：
（一）对直接负责的主管人员和直接责任人员由公安部门依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任；
（二）对用人单位由人力资源和社会保障行政部门处以二万元以下的罚款，情节严重的，由人力资源和社会保障行政部门提请县级以上人民政府决定停业整顿；
（三）对扣留职工居民身份证、居住证、毕业证、职业资格证书等证件的，由人力社保行政部门责令用人单位退还；拒不退还的，由公安机关强制退还，并由人力社保行政部门、公安机关依法处理。
罚款上限 · 「二万元以下的罚款」
-/
def check_a8a6f7291199_57 := ceilingMet 2000000
theorem rule_a8a6f7291199_57 (actual : Nat) : check_a8a6f7291199_57 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_a8a6f7291199_57 1999999, check_a8a6f7291199_57 2000000, check_a8a6f7291199_57 2000001) = (true, true, false) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第十八条　起草规范性文件应当公开征求意见，但依照法律、法规和国家有关规定不公开征求意见的除外。
制定机关可以通过座谈会、论证会、听证会、书面调研、实地走访等多种方式以及门户网站、公告栏、基层立法联系点等平台载体，广泛征求有关国家机关、社会组织、企业事业单位和公民的意见建议，保障人民群众通过多种途径和形式有序参与规范性文件征求意见活动。
规范性文件公开征求意见的期限一般不少于七个工作日，属于重大决策事项以及与市场主体生产经营活动密切相关的规范性文件，公开征求意见的期限一般不少于三十日。因情况紧急等需要缩短期限的，公开征求意见时应当予以说明。
数量下限 · 「不少于七个工作日」
-/
def check_4b078fa4f571_18 := floorMet 7
theorem rule_4b078fa4f571_18 (actual : Nat) : check_4b078fa4f571_18 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_4b078fa4f571_18 6, check_4b078fa4f571_18 7, check_4b078fa4f571_18 8) = (false, true, true) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第二十一条　规范性文件在提请制定机关集体讨论决定前，应当由合法性审查机构开展合法性审查并提出审查意见。合法性审查的期限一般不少于五个工作日，一般不超过十五个工作日。制定机关不得以征求意见、会签以及邀请合法性审查机构参加集体讨论等方式代替合法性审查。
对规范性文件开展合法性审查，重点审查下列内容：
（一）制定机关是否有权制定规范性文件；
（二）制定机关是否在职权范围内制定规范性文件；
（三）规范性文件的内容是否符合法律、法规等的规定；
（四）制定规范性文件是否符合法定程序；
（五）需要审查的其他内容。
数量下限 · 「不少于五个工作日」
-/
def check_4b078fa4f571_21 := floorMet 5
theorem rule_4b078fa4f571_21 (actual : Nat) : check_4b078fa4f571_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_4b078fa4f571_21 4, check_4b078fa4f571_21 5, check_4b078fa4f571_21 6) = (false, true, true) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第二十七条　制定机关可以结合实际情况对规范性文件确定有效期限。暂行、试行的规范性文件的有效期限一般不超过五年。已明确有效期限的规范性文件，有效期限届满而未按照有关规定决定延期适用的，自动失效。
制定机关应当建立健全规范性文件效力状态监控以及失效提醒机制。
数量上限 · 「不超过五年」
-/
def check_4b078fa4f571_27 := ceilingMet 5
theorem rule_4b078fa4f571_27 (actual : Nat) : check_4b078fa4f571_27 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_4b078fa4f571_27 4, check_4b078fa4f571_27 5, check_4b078fa4f571_27 6) = (true, true, false) := by decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文
第十六条　公安机关计算机安全监察人员履行职责时，应不少于二人并出示执法身份证件。
数量下限 · 「不少于二人」
-/
def check_8424cf1e4166_16 := floorMet 2
theorem rule_8424cf1e4166_16 (actual : Nat) : check_8424cf1e4166_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8424cf1e4166_16 1, check_8424cf1e4166_16 2, check_8424cf1e4166_16 3) = (false, true, true) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文
第四十条　计量检定机构违反本条例规定的，按以下规定处罚：
（一）违反本条例第十七条规定的，责令改正，没收检定、校准、测试、测量费，并处该费用一倍以上五倍以下的罚款，可对直接负责的主管人员和其他直接责任人员处以一千元以下的罚款；
（二）使用未取得合格证书的计量标准器具进行计量检定、校准、测试、测量的，责令改正，没收检定、校准、测试、测量费，并处该费用三倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_450c84cac489_40 := scaledBand 1 5
theorem rule_450c84cac489_40 (base paid : Nat) :
    check_450c84cac489_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_450c84cac489_40 101 100, check_450c84cac489_40 101 101, check_450c84cac489_40 101 505, check_450c84cac489_40 101 506, check_450c84cac489_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文
第四十三条　违反本条例规定无销售额、违法所得，或者销售额、违法所得无法计算以及拒不提供真实账目的，可根据情节轻重处以五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_450c84cac489_43 := ceilingMet 5000000
theorem rule_450c84cac489_43 (actual : Nat) : check_450c84cac489_43 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_450c84cac489_43 4999999, check_450c84cac489_43 5000000, check_450c84cac489_43 5000001) = (true, true, false) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第六十四条　违反本条例第四十七条规定，有下列情形之一，由市交通运输主管部门责令相关单位和个人限期改正、消除影响；逾期未改正的，可以对个人处五千元以下的罚款，对单位处三万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）使用高架线路桥下的空间可能危害运营安全的；
（二）地面、高架线路沿线建（构）筑物或者植物妨碍行车瞭望、侵入限界的。
罚款上限 · 「五千元以下的罚款」
-/
def check_ffbbccced29c_64 := ceilingMet 500000
theorem rule_ffbbccced29c_64 (actual : Nat) : check_ffbbccced29c_64 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_ffbbccced29c_64 499999, check_ffbbccced29c_64 500000, check_ffbbccced29c_64 500001) = (true, true, false) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第六十五条　违反本条例第四十八条、第四十九条规定，运营单位有权予以制止，并由市交通运输主管部门责令改正，可以对个人处五千元以下的罚款，对单位处三万元以下的罚款；违反治安管理规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五千元以下的罚款」
-/
def check_ffbbccced29c_65 := ceilingMet 500000
theorem rule_ffbbccced29c_65 (actual : Nat) : check_ffbbccced29c_65 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_ffbbccced29c_65 499999, check_ffbbccced29c_65 500000, check_ffbbccced29c_65 500001) = (true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第九条　机动车经公安机关交通管理部门登记并领取机动车行驶证后，方可上道路行驶。尚未登记的机动车需要上道路临时移动的，应当取得临时通行牌证。临时通行牌证有效期不得超过三十日；确需延期的，经市公安机关交通管理部门批准，可延长三十日。
取得本市核发的行驶证的机动车，应到公安机关交通管理部门领取交通信息卡，上道路行驶时应随车携带。
机动车交通信息卡不得转借、冒用；遗失、损坏的，应当到公安机关交通管理部门补领或者换领。
数量上限 · 「不得超过三十日」
-/
def check_01e10a361e8c_9 := ceilingMet 30
theorem rule_01e10a361e8c_9 (actual : Nat) : check_01e10a361e8c_9 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_01e10a361e8c_9 29, check_01e10a361e8c_9 30, check_01e10a361e8c_9 31) = (true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第四十二条　机动车载物的载质量、装载长度、宽度、高度应当符合法律、行政法规的规定，确保附载作业人员安全。在城市道路上，核定载质量零点六吨以下的小型货车,附载作业人员不得超过一人；其他小型货车附载作业人员不得超过三人。
自卸货车不得附载作业人员。
数量上限 · 「不得超过一人」
-/
def check_01e10a361e8c_42 := ceilingMet 1
theorem rule_01e10a361e8c_42 (actual : Nat) : check_01e10a361e8c_42 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_01e10a361e8c_42 0, check_01e10a361e8c_42 1, check_01e10a361e8c_42 2) = (true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第六十七条　机动车与非机动车驾驶人、行人之间发生交通事故，由保险公司在机动车第三者责任强制保险责任限额范围内予以赔偿；不足的部分，机动车一方按照下列规定承担赔偿责任：
（一）机动车一方没有过错的，机动车一方承担不超过百分之十的赔偿责任；
（二）非机动车驾驶人、行人的过错在交通事故中起主要作用的，机动车一方承担百分之四十至百分之五十的赔偿责任；
（三）非机动车驾驶人、行人与机动车一方的过错在交通事故中作用相当的，机动车一方承担百分之六十至百分之七十的赔偿责任；
（四）非机动车驾驶人、行人的过错在交通事故中起次要作用的，机动车一方承担百分之八十至百分之九十的赔偿责任；
（五）非机动车驾驶人、行人无过错的，机动车一方承担百分之百的赔偿责任。
比例上限 · 「不超过百分之十」
-/
def check_01e10a361e8c_67 := fractionMax 10 100
theorem rule_01e10a361e8c_67 (total part : Nat) :
    check_01e10a361e8c_67 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 10 * total = 0 :=
  fraction_max_excess 10 100 total part
example : (check_01e10a361e8c_67 100 9, check_01e10a361e8c_67 100 10, check_01e10a361e8c_67 100 11, check_01e10a361e8c_67 0 0, check_01e10a361e8c_67 100 101) =
    (true, true, false, false, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第七十六条　对城市非机动车和行人的道路交通安全违法行为，公安机关交通管理部门可以委托交通协管组织实施警告。
对乡道和村道上发生的下列道路交通安全违法行为，由公安机关交通管理部门委托乡镇交通安全管理机构予以制止和纠正。有第一项至第四项的违法行为的，由乡镇交通安全管理机构给予警告或者处以一百元以下的罚款；有第五项至第十项的违法行为的，由乡镇交通安全管理机构处以二百元以下的罚款：
（一）摩托车违反载人规定或者驾驶人不戴安全头盔的；
（二）驾驶机动车违反禁止驶入标志的；
（三）驾驶机动车违反停车规定，不听劝阻，造成交通堵塞的；
（四）擅自在道路上堆放物品，影响车辆通行和安全的；
（五）无有效机动车驾驶证驾驶机动车的；
（六）机动车未悬挂号牌或者无行驶证的；
（七）货运车辆、拖拉机违反规定载物危及交通安全或者违反规定载人的；
（八）客运车辆违反载人规定的；
（九）上道路行驶的机动车未按规定检验的；
（十）擅自挖掘道路的。
受委托执法组织的执法人员应当取得相应的行政执法资格，并持证上岗，依法履行职责。
公安机关交通管理部门应当对受委托执法的组织及其人员进行业务培训、指导和监督。
罚款上限 · 「一百元以下的罚款」
-/
def check_01e10a361e8c_76 := ceilingMet 10000
theorem rule_01e10a361e8c_76 (actual : Nat) : check_01e10a361e8c_76 actual = true ↔ actual - 10000 = 0 :=
  ceiling_excess 10000 actual
example : (check_01e10a361e8c_76 9999, check_01e10a361e8c_76 10000, check_01e10a361e8c_76 10001) = (true, true, false) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第二十四条　提供邮政普遍服务的邮政营业场所在城市每周的营业时间应当不少于六天，投递邮件每天至少一次；在乡、镇人民政府所在地每周的营业时间应当不少于五天，投递邮件每周至少五次；在农村地区每周营业时间应当不少于三天，投递邮件每周至少三次。
在乡、镇人民政府所在地及农村地区赶集日应当进行邮政普遍服务营业。
数量下限 · 「不少于六天」
-/
def check_579a902cfc87_24 := floorMet 6
theorem rule_579a902cfc87_24 (actual : Nat) : check_579a902cfc87_24 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_579a902cfc87_24 5, check_579a902cfc87_24 6, check_579a902cfc87_24 7) = (false, true, true) := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第十七条　人工繁育国家重点保护野生动物的，应当经市野生动物保护主管部门批准，取得人工繁育许可证，国家另有规定的除外。
人工繁育有重要生态、科学、社会价值的陆生野生动物和市重点保护野生动物的，应当向区县（自治县）野生动物保护主管部门备案。
人工繁育野生动物应当具备与其繁育目的、种类、发展规模相适应的场所、设施、技术，符合有关技术标准和防疫要求。
终止人工繁育活动的，应当提前六十日向原批准或者备案部门报送野生动物处置方案，妥善处置野生动物。
人工繁育野生动物应当使用人工繁育子代种源，建立物种系谱、繁育档案和个体数据。因物种保护目的确需采用野外种源的，应当遵守有关猎捕野生动物法律法规的规定。
提前量 · 「提前六十日」
-/
def check_697194218e5e_17 := leadDifference 60
theorem rule_697194218e5e_17 (actual : Nat) : check_697194218e5e_17 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_697194218e5e_17 59, check_697194218e5e_17 60, check_697194218e5e_17 61) = (-1, 0, 1) := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第二十四条　违反本规定，破坏野生动物巢、穴、洞、产卵场、索饵场、越冬场和迁徙洄游通道，或者在野生动物重要栖息地投放有毒有害药物的，由野生动物保护主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期未恢复原状或者未采取其他补救措施的，处以恢复原状所需费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_697194218e5e_24 := scaledBand 1 3
theorem rule_697194218e5e_24 (base paid : Nat) :
    check_697194218e5e_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_697194218e5e_24 101 100, check_697194218e5e_24 101 101, check_697194218e5e_24 101 303, check_697194218e5e_24 101 304, check_697194218e5e_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文
第四十九条　违反本条例第十九条规定，在铁路线路安全保护区内实施危害铁路安全行为的，由铁路安全监管部门责令改正，对单位可以处五万元以下罚款，对个人可以处二千元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_a86ce9b2de09_49 := ceilingMet 5000000
theorem rule_a86ce9b2de09_49 (actual : Nat) : check_a86ce9b2de09_49 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a86ce9b2de09_49 4999999, check_a86ce9b2de09_49 5000000, check_a86ce9b2de09_49 5000001) = (true, true, false) := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文
第五十条　违反本条例的第二十条规定，未经铁路运输企业同意或者未签订安全管理协议，在铁路线路安全保护区内实施危害铁路安全行为的，由铁路安全监管部门责令改正，可以处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_a86ce9b2de09_50 := ceilingMet 10000000
theorem rule_a86ce9b2de09_50 (actual : Nat) : check_a86ce9b2de09_50 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_a86ce9b2de09_50 9999999, check_a86ce9b2de09_50 10000000, check_a86ce9b2de09_50 10000001) = (true, true, false) := by decide

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文
第三十条　长江防护林营造后，需要封山护林的，由区县（自治县）人民政府发布公告，实行封山护林。封山护林的时间不得少于三年。\
区县（自治县）、乡（镇）人民政府应在长江防护林营造后建立管护组织，制定管护制度，落实管护人员和经费。\
长江防护林的标志和护林碑牌，任何人不得损坏。
数量下限 · 「不得少于三年」
-/
def check_57f5748c07d4_30 := floorMet 3
theorem rule_57f5748c07d4_30 (actual : Nat) : check_57f5748c07d4_30 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_57f5748c07d4_30 2, check_57f5748c07d4_30 3, check_57f5748c07d4_30 4) = (false, true, true) := by decide

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文
第三十九条　违反本条例第三十一条规定，擅自在防护林内进行采石、采砂、取土或者其他行为，致使森林、林木受到毁坏的，依法赔偿损失；由林业主管部门责令立即停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下罚款。构成犯罪的，
依法追究刑事责任。
拒不补种树木或者补种不符合国家有关规定的，由林业主管部门代为补种，所需费用由违法者支付。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_57f5748c07d4_39 := scaledBand 1 5
theorem rule_57f5748c07d4_39 (base paid : Nat) :
    check_57f5748c07d4_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_57f5748c07d4_39 101 100, check_57f5748c07d4_39 101 101, check_57f5748c07d4_39 101 505, check_57f5748c07d4_39 101 506, check_57f5748c07d4_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第二十二条　集体协商会议应当形成会议纪要，由双方首席代表签字。
集体协商形成一致意见，一方要求签订集体合同的，另一方不得拒绝或者拖延。
协商未形成一致意见的，经双方同意可以中止协商。中止的期限一般不超过三十日，双方另有约定的除外。
数量上限 · 「不超过三十日」
-/
def check_eb6d09f35f2d_22 := ceilingMet 30
theorem rule_eb6d09f35f2d_22 (actual : Nat) : check_eb6d09f35f2d_22 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_eb6d09f35f2d_22 29, check_eb6d09f35f2d_22 30, check_eb6d09f35f2d_22 31) = (true, true, false) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第二十六条　经双方协商代表协商一致的集体合同草案，应当提交职工（代表）大会审议。
职工（代表）大会审议集体合同草案，应当有三分之二以上职工（代表）出席，且须经全体职工（代表）半数以上同意，集体合同草案方获通过。未获通过的集体合同草案，可以由双方协商代表重新协商修改后，再次提交职工（代表）大会审议。
比例下限 · 「半数以上」
-/
def check_eb6d09f35f2d_26 := fractionMin 1 2
theorem rule_eb6d09f35f2d_26 (total part : Nat) :
    check_eb6d09f35f2d_26 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_eb6d09f35f2d_26 2 0, check_eb6d09f35f2d_26 2 1, check_eb6d09f35f2d_26 2 2, check_eb6d09f35f2d_26 0 0, check_eb6d09f35f2d_26 2 3) =
    (false, true, true, false, false) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第四十四条　区域性、行业性集体合同草案应当提交本区域、本行业职工代表大会审议通过。尚未建立区域、行业职工代表大会的，集体合同草案应当得到本区域、本行业内半数以上职工的同意。
双方首席代表应当在通过的区域性、行业性集体合同文本上签字。
比例下限 · 「半数以上」
-/
def check_eb6d09f35f2d_44 := fractionMin 1 2
theorem rule_eb6d09f35f2d_44 (total part : Nat) :
    check_eb6d09f35f2d_44 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_eb6d09f35f2d_44 2 0, check_eb6d09f35f2d_44 2 1, check_eb6d09f35f2d_44 2 2, check_eb6d09f35f2d_44 0 0, check_eb6d09f35f2d_44 2 3) =
    (false, true, true, false, false) := by decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文
第十四条　文化主管部门收到申请或者推荐材料后，应当组织专家评审小组和专家评审委员会，对拟列入非物质文化遗产代表性项目名录的非物质文化遗产项目进行初评和审议。
组成专家评审小组和专家评审委员会的成员不得少于五名，专家评审小组的成员不得同时担任专家评审委员会的成员。
初评意见应当经专家评审小组成员过半数通过。专家评审委员会对初评意见进行审议，提出审议意见。
评审工作应当遵循公开、公平、公正的原则。
专家评审办法由市人民政府另行制定。
数量下限 · 「不得少于五名」
-/
def check_004e049e1fa0_14 := floorMet 5
theorem rule_004e049e1fa0_14 (actual : Nat) : check_004e049e1fa0_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_004e049e1fa0_14 4, check_004e049e1fa0_14 5, check_004e049e1fa0_14 6) = (false, true, true) := by decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文
第十五条　文化主管部门应当将经过专家审议通过的拟列入非物质文化遗产代表性项目名录的代表性项目予以公示，征求公众意见，公示时间不得少于二十日。
公示期内，任何单位和个人可以向文化主管部门提出书面异议。文化主管部门应当对异议进行审核，必要时另行组织专家评审委员会再次审议。
公示期满后，文化主管部门应当根据专家评审委员会的审议意见和公示结果，拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布。
数量下限 · 「不得少于二十日」
-/
def check_004e049e1fa0_15 := floorMet 20
theorem rule_004e049e1fa0_15 (actual : Nat) : check_004e049e1fa0_15 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_004e049e1fa0_15 19, check_004e049e1fa0_15 20, check_004e049e1fa0_15 21) = (false, true, true) := by decide

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文
第四十四条　社区矫正机构应当对接受社区矫正的未成年人进行教育、感化、挽救，履行下列职责：
（一）针对未成年人的年龄、心理特点、发育需要、成长经历、犯罪原因、家庭监护教育条件等情况，采取有益其身心健康发展的监督管理措施，开展思想、法治、道德教育和心理辅导；
（二）为未成年人确定矫正小组，并吸收熟悉未成年人特点，具有法律、教育或者心理等专业知识的人员参加；
（三）对未完成义务教育的未成年人，通知并配合教育行政部门为其完成义务教育提供条件；
（四）对年满十六周岁且有就业意愿的未成年人，协调有关部门和单位为其提供职业技能培训，给予就业指导和帮助；
（五）督促未成年人的父母或者其他监护人履行监护职责，承担抚养、管教等义务；
（六）采取跟踪帮教等有利于未成年人融入社会生活的必要措施。
未成年社区矫正对象的父母或者其他监护人、学校、村（居）民委员会等，应当协助做好社区矫正工作。
年满周岁 · 「年满十六周岁」
-/
def check_da9d7d22325c_44 := floorMet 16
theorem rule_da9d7d22325c_44 (actual : Nat) : check_da9d7d22325c_44 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_da9d7d22325c_44 15, check_da9d7d22325c_44 16, check_da9d7d22325c_44 17) = (false, true, true) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第十五条　食品小作坊应当建立进货查验记录制度。食品小作坊采购食品、食品添加剂、食品相关产品，应当查验供货者的许可证和产品合格证明，如实记录食品、食品添加剂、食品相关产品的名称、规格、数量、生产日期（生产批号）、保质期、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证。
记录和凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_979be1d2888f_15 := floorMet 2
theorem rule_979be1d2888f_15 (actual : Nat) : check_979be1d2888f_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_979be1d2888f_15 1, check_979be1d2888f_15 2, check_979be1d2888f_15 3) = (false, true, true) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第三十条　食品摊贩采购食品、食品添加剂、食品相关产品，应当查验供货者的许可证和产品合格证明。
采购的食品、食品添加剂、食品相关产品的票据凭证，保存期限不得少于六个月。
数量下限 · 「不得少于六个月」
-/
def check_979be1d2888f_30 := floorMet 6
theorem rule_979be1d2888f_30 (actual : Nat) : check_979be1d2888f_30 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_979be1d2888f_30 5, check_979be1d2888f_30 6, check_979be1d2888f_30 7) = (false, true, true) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第四十五条　违反本条例规定，食品小作坊未取得登记证从事食品生产经营活动的，由所在地区县（自治县）食品药品监督管理部门没收违法所得和违法生产经营的食品以及用于违法生产的工具、设备、原料等物品，违法生产经营的食品货值金额不足一万元的，并处五千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款。
明知从事前款规定的违法行为，仍为其提供生产经营场所或者其他条件的，由所在地区县（自治县）食品药品监督管理部门责令停止违法行为，没收违法所得，并处五千元以上三万元以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_979be1d2888f_45 := scaledBand 3 5
theorem rule_979be1d2888f_45 (base paid : Nat) :
    check_979be1d2888f_45 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_979be1d2888f_45 101 302, check_979be1d2888f_45 101 303, check_979be1d2888f_45 101 505, check_979be1d2888f_45 101 506, check_979be1d2888f_45 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
