import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文
第十二条　被授予专利权的单位在专利权的有效期限内，每年应当从实施该项发明或者实用新型专利所得利润纳税后提取不低于百分之五，或者从实施该项外观设计专利所得利润纳税后提取不低于百分之二，作为报酬给付发明人或者设计人，也可以参照上述比例，一次性给付发明人或者设计人。
被授予专利权的单位转让或者许可他人实施其专利的，应当从该项专利转让费或者专利实施许可费纳税后提取不低于百分之二十，作为发明人或者设计人的报酬。
被授予专利权的单位以专利权作价入股的，应当从该专利股份中提取不低于百分之二十，作为发明人、设计人的股份，或者将该股份折价给付发明人、设计人。
本条规定的报酬和提取的股份，单位与发明人或者设计人另有约定的，从其约定。
比例下限 · 「不低于百分之五」
-/
def check_459260f1d5f9_12 := fractionMin 5 100
theorem rule_459260f1d5f9_12 (total part : Nat) :
    check_459260f1d5f9_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_459260f1d5f9_12 100 4, check_459260f1d5f9_12 100 5, check_459260f1d5f9_12 100 6, check_459260f1d5f9_12 0 0, check_459260f1d5f9_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第八条　企业方和职工方应当各自确定协商代表开展工资集体协商。双方协商代表为三至十名，规模以上企业参加工资集体协商的每方代表人数不得少于五人，企业方协商代表不得多于职工方协商代表，并各自确定一名首席代表。
企业负责人不得担任职工方协商代表；工会工作人员不得担任企业方协商代表。双方协商代表不得兼任。
女性、残疾人职工较多的企业，职工方协商代表中应当有相当比例的女性、残疾人代表。
数量下限 · 「不得少于五人」
-/
def check_724d51797d69_8 := floorMet 5
theorem rule_724d51797d69_8 (actual : Nat) : check_724d51797d69_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_724d51797d69_8 4, check_724d51797d69_8 5, check_724d51797d69_8 6) = (false, true, true) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第九条　已经建立工会的企业，职工方首席代表由工会负责人担任，其他协商代表由职工代表大会或者职工大会选举产生。尚未建立工会的企业，职工方协商代表在地方工会和产业工会指导下由职工民主推举产生，并得到过半数职工的同意，首席代表由职工方协商代表推举产生。企业方首席代表由法定代表人或者主要负责人担任，其他协商代表由企业法定代表人确定。
双方首席代表可以书面委托本企业、本区域、本行业以外的专业人员作为本方协商代表，但受委托的人数不得超过本方代表的三分之一。
过半数 · 「过半数」
-/
def check_724d51797d69_9 := moreThanHalf
theorem rule_724d51797d69_9 (total yes : Nat) :
    check_724d51797d69_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_724d51797d69_9 6 3, check_724d51797d69_9 6 4, check_724d51797d69_9 5 3, check_724d51797d69_9 5 6, check_724d51797d69_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第十九条　双方协商达成一致的，应当形成工资集体协议草案，由双方首席代表签字。协商未达成一致的，可以中止协商，并商定下次协商的时间、地点等内容，中止期限累计不得超过六十日。
数量上限 · 「不得超过六十日」
-/
def check_724d51797d69_19 := ceilingMet 60
theorem rule_724d51797d69_19 (actual : Nat) : check_724d51797d69_19 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_724d51797d69_19 59, check_724d51797d69_19 60, check_724d51797d69_19 61) = (true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第十三条　物业管理区域内规划用于停放机动车的车位、车库应当首先满足业主的需要。建设单位不得将车位、车库出售给业主以外的单位和个人。车位、车库始终优先满足业主的需要后仍有空余的，可以临时出租给业主以外的单位和个人，租赁合同期限不得超过一年。
建设单位应当向全体业主公布车位、车库的处分情况，并与业主协商处分空置的车位、车库。业主要求承租空置的车位、车库的，建设单位不得以只售不租为由拒绝出租，不得擅自提高收费标准。
规划用于停放机动车的车位、车库，应当预留电动汽车充电设施安装条件。
数量上限 · 「不得超过一年」
-/
def check_b4d71d310d83_13 := ceilingMet 1
theorem rule_b4d71d310d83_13 (actual : Nat) : check_b4d71d310d83_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b4d71d310d83_13 0, check_b4d71d310d83_13 1, check_b4d71d310d83_13 2) = (true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第三十一条　筹备组或者换届选举小组应当按照规定制定业主委员会成员候选人产生办法，在社区党组织的协助下，对被推荐人的资格进行审查，确认候选人名单。
确认的候选人名单、住址，应当在物业管理区域内公共信息宣传栏等显著位置公示，公示期不少于十日。
业主、物业使用人对候选人名单有异议的，由筹备组或者换届选举小组进行核实，并公开答复。异议人对答复不满意的，由镇（乡）人民政府、街道办事处调查处理。候选人名单调整的，应当重新公示。
数量下限 · 「不少于十日」
-/
def check_b4d71d310d83_31 := floorMet 10
theorem rule_b4d71d310d83_31 (actual : Nat) : check_b4d71d310d83_31 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_b4d71d310d83_31 9, check_b4d71d310d83_31 10, check_b4d71d310d83_31 11) = (false, true, true) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第八十三条　物业管理区域突发缺管、失管事件且影响业主、物业使用人正常生活的，镇（乡）人民政府、街道办事处应当组织实施应急物业服务或者指定应急物业服务单位，提供垃圾清运、电梯运行、安全保卫、交通管理等维持物业管理区域基本生活秩序的应急物业服务。
应急物业服务期限一般不超过六个月。因物业服务企业造成应急状态的，物业服务企业应当依法承担责任。未聘请物业服务企业的，由全体业主共同承担应急物业服务费用。
数量上限 · 「不超过六个月」
-/
def check_b4d71d310d83_83 := ceilingMet 6
theorem rule_b4d71d310d83_83 (actual : Nat) : check_b4d71d310d83_83 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_b4d71d310d83_83 5, check_b4d71d310d83_83 6, check_b4d71d310d83_83 7) = (true, true, false) := by decide

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文
第二十条　除特殊教育学校以外的公办中小学校的体育设施，应当向公众开放。其中，非寄宿制公办中小学校体育设施开放时间为双休日、寒暑假、法定节假日每天不少于八小时，其他时间每天不少于二小时且应当安排在教学时间之外；寄宿制公办中小学校体育设施实行寒暑假开放，开放时间可以参照非寄宿制中小学校体育设施的开放时间。开放时间应当向社会公布。
公办高等院校应当创造条件，利用寒暑假等非教学时间向公众开放体育设施。
鼓励民办学校的体育设施向公众开放。
学校体育设施应当免费开放，确有服务成本开支的，可以参照公共体育设施的收费标准，收取必要的费用，所收费用应当专项用于体育设施的维护、保养，不得挪作他用。
学校开放体育设施可以通过引入社会力量参与管理，也可以采取与所在辖区镇（乡）人民政府、街道办事处共建、共享的方式，优先面向辖区内居民有序开放。
市和区县（市）人民政府应当对向公众开放体育设施的学校提供经费保障，并为其办理相关责任保险。区县（市）教育主管部门应当将本行政区域内向公众开放体育设施的学校名录向社会公布，接受公众监督。
学校体育设施开放和管理的具体办法由市人民政府另行制定。
数量下限 · 「不少于八小时」
-/
def check_9278970dc434_20 := floorMet 8
theorem rule_9278970dc434_20 (actual : Nat) : check_9278970dc434_20 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_9278970dc434_20 7, check_9278970dc434_20 8, check_9278970dc434_20 9) = (false, true, true) := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文
第十条　辅警应当同时具备下列条件：
（一）具有中华人民共和国国籍；
（二）拥护中国共产党领导，拥护中华人民共和国宪法，遵守法律、法规，品行端正；
（三）年满十八周岁；
（四）具有大学专科以上学历；
（五）具有履行职责所需的身体素质和工作能力；
（六）法律、法规规定的其他条件。
具有武术、排爆、突击等特殊技能或者信息技术等专业特长的人员以及退役军人、见义勇为先进分子应聘辅警的，可以适当放宽学历、年龄等条件，但相关条件应当在编制招聘计划时予以明确。
年满周岁 · 「年满十八周岁」
-/
def check_8a100655474b_10 := floorMet 18
theorem rule_8a100655474b_10 (actual : Nat) : check_8a100655474b_10 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_8a100655474b_10 17, check_8a100655474b_10 18, check_8a100655474b_10 19) = (false, true, true) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第十五条　重点管理区内，个人接收临时寄养犬只，应当具有完全民事行为能力并在固定居住场所独户居住，且寄养犬只已办理准养登记。犬只寄养数量不得超过一只，寄养时间不得超过三十日。
重点管理区内准养犬只繁殖幼犬的，养犬人应当自幼犬出生之日起三个月内将超过限养数量的犬只自行处理或者送至犬只收容留检场所。
鼓励养犬人对饲养的犬只实施绝育。
数量上限 · 「不得超过三十日」
-/
def check_7b35da58f37a_15 := ceilingMet 30
theorem rule_7b35da58f37a_15 (actual : Nat) : check_7b35da58f37a_15 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_7b35da58f37a_15 29, check_7b35da58f37a_15 30, check_7b35da58f37a_15 31) = (true, true, false) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第二十二条　重点管理区内携犬出户，应当遵守下列规范：
（一）由完全民事行为能力人以犬链有效管控犬只，大型犬的犬链长度不得超过一点五米，其他犬只的犬链长度不得超过两米；
（二）为大型犬佩戴嘴套；
（三）在电梯或者楼梯等狭小空间，采取收紧犬链或者怀抱犬只等方式主动避让他人；
（四）即时清理犬只排泄物。
除盲人携带导盲犬或者重度肢体残疾人携带扶助犬外，一般管理区内的犬只不得进入重点管理区。一般管理区内，携烈性犬出户应当遵守前款第一项规定，为犬只佩戴嘴套，并主动避让他人。
数量上限 · 「不得超过两米」
-/
def check_7b35da58f37a_22 := ceilingMet 2
theorem rule_7b35da58f37a_22 (actual : Nat) : check_7b35da58f37a_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_7b35da58f37a_22 1, check_7b35da58f37a_22 2, check_7b35da58f37a_22 3) = (true, true, false) := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文
第八条　各类农村绿化规划和建设应当达到下列标准：
（一）山地绿化：宜林山地绿化率在百分之九十五以上；火烧迹地、采伐迹地、病虫害防治迹地等在一年内绿化；坡度二十五度以上的坡耕地全部退耕还林；交通要道两侧宜林山地的森林郁闭度在零点六以上；
（二）平原农田绿化：农田林网控制率在百分之九十以上；
（三）公路、铁路绿化：高速公路沿线绿化带宽度每侧为二十米以上；铁路、新建的国道公路沿线绿化带宽度每侧为十五至二十米，有条件的地区加宽到二十米以上；省道和改建、扩建的国道公路沿线绿化带宽度每侧为五至十米，有条件的地区加宽到十米以上；县道、乡道公路沿线绿化带宽度每侧为三至五米，有条件的地区加宽到五米以上；但公路沿线是耕地的，公路用地范围以外每侧绿化宽度不超过五米，其中县道乡道公路不超过三米；
（四）公墓区绿化：绿化覆盖率在百分之三十以上；
（五）主要河道、海塘绿化：根据防洪安全要求和地形状况设置绿化带的位置、宽度及选择适宜的植物类型，有条件的河道、堤防、海塘背水侧绿化带宽度为五至十米；
（六）集镇绿化：绿化覆盖率在百分之三十五以上；
（七）村庄绿化：绿化覆盖率在百分之三十以上，村庄周围应留足绿化用地，营造生态公益林；
（八）新建基本建设项目的绿地面积占总用地面积的比例不低于百分之三十，扩建、改建的基本建设项目的绿地面积不低于百分之二十；
（九）生态公益林：不低于林业用地总面积的百分之四十。
数量上限 · 「不超过五米」
-/
def check_c6b6ef9adba5_8 := ceilingMet 5
theorem rule_c6b6ef9adba5_8 (actual : Nat) : check_c6b6ef9adba5_8 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_c6b6ef9adba5_8 4, check_c6b6ef9adba5_8 5, check_c6b6ef9adba5_8 6) = (true, true, false) := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文
第二十八条　违反本条例第十一条规定，绿化建设未经过绿化设计审查或者未按照绿化设计方案进行施工的，由县级以上林业行政主管部门责令限期改正或者采取其他补救措施，并可对绿化建设单位处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_c6b6ef9adba5_28 := ceilingMet 500000
theorem rule_c6b6ef9adba5_28 (actual : Nat) : check_c6b6ef9adba5_28 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_c6b6ef9adba5_28 499999, check_c6b6ef9adba5_28 500000, check_c6b6ef9adba5_28 500001) = (true, true, false) := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文
第二十九条　绿化责任单位未按照绿化责任通知书的要求完成绿化任务的，由县级以上林业行政主管部门责令限期完成，逾期仍未完成的，可处未完成的绿化任务所需费用一倍以上二倍以下的罚款；对直接负责的主管人员和其他直接责任人员，由所在单位或者上一级主管部门给予行政处分。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_c6b6ef9adba5_29 := scaledBand 1 2
theorem rule_c6b6ef9adba5_29 (base paid : Nat) :
    check_c6b6ef9adba5_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c6b6ef9adba5_29 101 100, check_c6b6ef9adba5_29 101 101, check_c6b6ef9adba5_29 101 202, check_c6b6ef9adba5_29 101 203, check_c6b6ef9adba5_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文
第三十二条　违反本条例第二十二条第二款规定，损伤、砍伐、挖掘古树名木和珍稀濒危植物的，由县级以上林业行政主管部门追缴树木或其变卖所得，并处树木价值五倍以上十倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_c6b6ef9adba5_32 := scaledBand 5 10
theorem rule_c6b6ef9adba5_32 (base paid : Nat) :
    check_c6b6ef9adba5_32 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_c6b6ef9adba5_32 101 504, check_c6b6ef9adba5_32 101 505, check_c6b6ef9adba5_32 101 1010, check_c6b6ef9adba5_32 101 1011, check_c6b6ef9adba5_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文
第三十三条　违反本条例第二十三条规定，造成林木损坏的，依法赔偿损失，由县级以上林业行政主管部门责令补种损毁株数一倍以上三倍以下的树木，并可以处损毁树木价值一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_c6b6ef9adba5_33 := scaledBand 1 2
theorem rule_c6b6ef9adba5_33 (base paid : Nat) :
    check_c6b6ef9adba5_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c6b6ef9adba5_33 101 100, check_c6b6ef9adba5_33 101 101, check_c6b6ef9adba5_33 101 202, check_c6b6ef9adba5_33 101 203, check_c6b6ef9adba5_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文
第三十四条　未经批准，从事本条例第二十四条所列行为的，由县级以上林业行政主管部门责令停止违法行为，追缴违法所得及实物，并对违法单位及个人处以树木价值三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_c6b6ef9adba5_34 := scaledBand 3 5
theorem rule_c6b6ef9adba5_34 (base paid : Nat) :
    check_c6b6ef9adba5_34 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_c6b6ef9adba5_34 101 302, check_c6b6ef9adba5_34 101 303, check_c6b6ef9adba5_34 101 505, check_c6b6ef9adba5_34 101 506, check_c6b6ef9adba5_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第四十二条　违反本条例第二十条第一款第二项规定的，由住房和城乡建设部门责令限期改正，对没有违法所得的，可以处五千元以下罚款；对有违法所得的，可以处违法所得一倍以上三倍以下，但不超过三万元罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_51ede8742c23_42 := ceilingMet 500000
theorem rule_51ede8742c23_42 (actual : Nat) : check_51ede8742c23_42 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_51ede8742c23_42 499999, check_51ede8742c23_42 500000, check_51ede8742c23_42 500001) = (true, true, false) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第二十一条　出租汽车配备服务监督卡，接受乘客监督。营运服务监督卡应当载明车辆牌号、经营者名称或姓名、驾驶员姓名、从业资格证号码、经营区域等内容，在车内规定位置公示。
每辆出租汽车配备驾驶员不得超过三人。出租汽车经营者应当持驾驶员的从业资格证到出租汽车管理机构领取服务监督卡。驾驶员所驾出租汽车车辆牌号应当与服务监督卡所记载的车辆牌号相符。
数量上限 · 「不得超过三人」
-/
def check_3235b669d0ec_21 := ceilingMet 3
theorem rule_3235b669d0ec_21 (actual : Nat) : check_3235b669d0ec_21 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_3235b669d0ec_21 2, check_3235b669d0ec_21 3, check_3235b669d0ec_21 4) = (true, true, false) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文
第二十七条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ff1c158752a9_27 := moreThanHalf
theorem rule_ff1c158752a9_27 (total yes : Nat) :
    check_ff1c158752a9_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff1c158752a9_27 6 3, check_ff1c158752a9_27 6 4, check_ff1c158752a9_27 5 3, check_ff1c158752a9_27 5 6, check_ff1c158752a9_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文
第四十条　地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当及时将地方性法规草案及其说明发送市人民代表大会代表，各区县（市）人民代表大会常务委员会，有关机关、组织、基层立法联系点和专家、学者等征求意见。
地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将地方性法规草案及其说明通过宁波人大网向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的地方性法规案，可以将地方性法规草案或者草案修改稿在《宁波日报》等新闻媒体上公布，征求意见。
数量下限 · 「不少于二十日」
-/
def check_ff1c158752a9_40 := floorMet 20
theorem rule_ff1c158752a9_40 (actual : Nat) : check_ff1c158752a9_40 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_ff1c158752a9_40 19, check_ff1c158752a9_40 20, check_ff1c158752a9_40 21) = (false, true, true) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文
第四十五条　地方性法规草案修改稿或者地方性法规草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
常务委员会组成人员五人以上联名或者市人民代表大会各专门委员会，可以提议将个别意见分歧较大的重要条款提请常务委员会会议单独表决，由主任会议决定是否提请单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_ff1c158752a9_45 := moreThanHalf
theorem rule_ff1c158752a9_45 (total yes : Nat) :
    check_ff1c158752a9_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff1c158752a9_45 6 3, check_ff1c158752a9_45 6 4, check_ff1c158752a9_45 5 3, check_ff1c158752a9_45 5 6, check_ff1c158752a9_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文
第六十一条　市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义，或者地方性法规制定后出现新的情况，需要明确适用地方性法规依据的，由常务委员会解释。
市人民政府、市中级人民法院、市人民检察院、宁波海事法院、市人民代表大会各专门委员会和各区县（市）人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
法制委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会公布，及时在市人民代表大会常务委员会公报和宁波人大网以及《宁波日报》上刊载。
市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_ff1c158752a9_61 := moreThanHalf
theorem rule_ff1c158752a9_61 (total yes : Nat) :
    check_ff1c158752a9_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff1c158752a9_61 6 3, check_ff1c158752a9_61 6 4, check_ff1c158752a9_61 5 3, check_ff1c158752a9_61 5 6, check_ff1c158752a9_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文
第二十条　医疗机构、患方应当结合医疗纠纷实际情况，依照下列规定进行处置：
（一）在医患双方在场的情况下，依照有关规定共同对现场实物和相关病历资料进行封存和启封；
（二）就引发纠纷的医疗活动，由医疗机构组织专家会诊或者讨论，并将会诊或者讨论的意见告知患方；
（三）医疗机构应当告知患方解决医疗纠纷的途径和程序，并答复患方的咨询和疑问；
（四）患者在医疗机构内死亡的，医疗机构应当告知其亲属按规定将尸体移放太平间或者殡仪馆,尸体存放时间一般不得超过十四日；不能确定死因或者医患双方对死因有异议的，应当告知其亲属可按规定进行尸检；
（五）配合卫生健康主管部门、公安机关、医疗纠纷人民调解委员会、保险机构等做好调查取证工作；
（六）医疗纠纷处置完毕后，医疗机构应当及时向卫生健康主管部门报告处理结果。
数量上限 · 「不得超过十四日」
-/
def check_50d1ce11ad48_20 := ceilingMet 14
theorem rule_50d1ce11ad48_20 (actual : Nat) : check_50d1ce11ad48_20 actual = true ↔ actual - 14 = 0 :=
  ceiling_excess 14 actual
example : (check_50d1ce11ad48_20 13, check_50d1ce11ad48_20 14, check_50d1ce11ad48_20 15) = (true, true, false) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文
第二十五条　医疗机构和患方协商解决医疗纠纷的，应当在专用接待场所进行，不得影响正常医疗工作秩序。由双方各自确定不超过五名代表参加。
协商确定赔付金额应当以事实为依据,防止畸高或者畸低。对分歧较大或者索赔数额较高的医疗纠纷,鼓励医患双方通过人民调解的途径解决。
医患双方协商一致的，应当签署书面和解协议书。
数量上限 · 「不超过五名」
-/
def check_50d1ce11ad48_25 := ceilingMet 5
theorem rule_50d1ce11ad48_25 (actual : Nat) : check_50d1ce11ad48_25 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_50d1ce11ad48_25 4, check_50d1ce11ad48_25 5, check_50d1ce11ad48_25 6) = (true, true, false) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第十九条　国土空间规划的编制应当通过论证会、听证会、座谈会等形式，广泛征求有关部门、专家和公众的意见。国土空间规划报送审批前，组织编制机关应当依法将国土空间规划草案予以公示，公示的时间不得少于三十日。
经依法批准的国土空间规划，应当及时通过固定场所或者公共媒体向社会公布，法律、法规规定不得公开的除外。
市、县（市）总体规划获得批准后，应当报本级人民代表大会常务委员会备案。
数量下限 · 「不得少于三十日」
-/
def check_b3a1bd18e58b_19 := floorMet 30
theorem rule_b3a1bd18e58b_19 (actual : Nat) : check_b3a1bd18e58b_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b3a1bd18e58b_19 29, check_b3a1bd18e58b_19 30, check_b3a1bd18e58b_19 31) = (false, true, true) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第四十二条　因建设项目施工或者地质勘查需要临时使用土地的，由市、县（市）自然资源和规划主管部门依法批准。临时建设用地占用耕地的，建设单位应当编制土地复垦方案。
临时用地期限一般不得超过两年，临时用地期限届满，因建设项目尚未竣工或者地质勘查尚未完成，确需延期使用临时用地的，应当在期限届满前三十日内向原审批机关申请延期。
临时使用期届满未延续的，建设单位应当进行生态环境修复或者按照土地复垦方案对耕地进行恢复。
数量上限 · 「不得超过两年」
-/
def check_b3a1bd18e58b_42 := ceilingMet 2
theorem rule_b3a1bd18e58b_42 (actual : Nat) : check_b3a1bd18e58b_42 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_b3a1bd18e58b_42 1, check_b3a1bd18e58b_42 2, check_b3a1bd18e58b_42 3) = (true, true, false) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第四十九条　土地使用权人需要进行临时建设的，应当取得自然资源和规划主管部门核发的临时建设工程规划许可证，但建设项目用地范围内因施工需要进行的临时建设和已取得临时建设用地规划许可证的临时建设除外。临时建设工程不符合国土空间规划的强制性内容或者影响详细规划、近期建设规划实施以及交通、市容、安全等的，不得批准。
临时建设工程规划许可证应当载明用途、位置、建筑面积、建筑高度和期限。临时建筑不得超过两层，高度不得超过八米，确因公共利益需要的除外。
临时建设工程规划许可证的有效期不得超过两年。有效期届满确需延期的，可以在有效期届满前三十日内向原核发机关申请延期，每次延长期限不得超过一年。临时使用期届满未延续的，建设单位应当立即拆除临时建设工程。属于建设主体工程配套建设的，应当在主体工程申请规划验收之前拆除。
临时建筑不得改变临时建设工程规划许可证确定的内容，不得办理不动产权属证书，不得转让、抵押。
数量上限 · 「不得超过八米」
-/
def check_b3a1bd18e58b_49 := ceilingMet 8
theorem rule_b3a1bd18e58b_49 (actual : Nat) : check_b3a1bd18e58b_49 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_b3a1bd18e58b_49 7, check_b3a1bd18e58b_49 8, check_b3a1bd18e58b_49 9) = (true, true, false) := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文
第十七条　因公共排水设施维护或者检修需要采取控制排水量、调整排水时间或者暂停排水等应急措施的，排水设施维护运营单位应当提前二十四小时通知相关排水单位；相关排水单位应当按照通知要求执行，不得强行排放；维护、检修作业完成后，排水设施维护运营单位应当及时通知相关排水单位恢复排水。
因采取前款应急措施可能对生产、生活环境造成严重影响的，公共排水设施维护运营单位应当及时向排水主管部门报告，按照应急预案的要求采取相应措施，并事先通过新闻媒体发布公告。
提前量 · 「提前二十四小时」
-/
def check_6ce645655e0c_17 := leadDifference 24
theorem rule_6ce645655e0c_17 (actual : Nat) : check_6ce645655e0c_17 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_6ce645655e0c_17 23, check_6ce645655e0c_17 24, check_6ce645655e0c_17 25) = (-1, 0, 1) := by decide

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文
第十八条　实施主体应当将项目实施方案报送住房和城乡建设部门，并附具物业权利人协商情况和利害关系人意见征求以及采纳情况。住房和城乡建设部门应当将项目实施方案以现场公告等便于公众知晓的方式进行公示，公示期限不少于十日。
住房和城乡建设部门应当会同发展和改革、财政、自然资源和规划、文广旅游等部门对项目实施方案进行联合审查和认定。涉及公共安全、公共利益或者重大复杂的城市更新项目，住房和城乡建设部门应当组织专家对项目实施方案进行论证。涉及土地并宗或者分宗、土地用途变更、国有土地使用权出让、容积率奖励等方面内容的，应当由本级人民政府审定。
实施主体根据审查、论证等意见，对项目实施方案进行优化完善后，组织开展更新活动并依照有关法律法规规定办理审批手续。
数量下限 · 「不少于十日」
-/
def check_f29068d5e79f_18 := floorMet 10
theorem rule_f29068d5e79f_18 (actual : Nat) : check_f29068d5e79f_18 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_f29068d5e79f_18 9, check_f29068d5e79f_18 10, check_f29068d5e79f_18 11) = (false, true, true) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第七条　城市绿化的规划指标，按照下列规定执行：
（一）绿化覆盖率不低于百分之四十五；
（二）绿地率不低于百分之三十八；
（三）人均公园绿地面积不低于十二平方米。
比例下限 · 「不低于百分之四十五」
-/
def check_ff74d3ef57ae_7 := fractionMin 45 100
theorem rule_ff74d3ef57ae_7 (total part : Nat) :
    check_ff74d3ef57ae_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 45 * total - 100 * part = 0 :=
  fraction_min_gap 45 100 total part
example : (check_ff74d3ef57ae_7 100 44, check_ff74d3ef57ae_7 100 45, check_ff74d3ef57ae_7 100 46, check_ff74d3ef57ae_7 0 0, check_ff74d3ef57ae_7 100 101) =
    (false, true, true, false, false) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第八条　公园绿地建设，应当按照下列绿化指标进行控制：
（一）综合公园、社区公园、带状公园，应当以植物造景为主，乔、灌木垂直投影面积比例不低于绿地面积的百分之七十，绿地率不低于百分之七十；
（二）街旁绿地的绿地率不低于百分之六十五；
（三）专类公园的绿地率应当符合国家规定的公园设计规范。
比例下限 · 「不低于百分之七十」
-/
def check_ff74d3ef57ae_8 := fractionMin 70 100
theorem rule_ff74d3ef57ae_8 (total part : Nat) :
    check_ff74d3ef57ae_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_ff74d3ef57ae_8 100 69, check_ff74d3ef57ae_8 100 70, check_ff74d3ef57ae_8 100 71, check_ff74d3ef57ae_8 0 0, check_ff74d3ef57ae_8 100 101) =
    (false, true, true, false, false) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第九条　生产绿地应当适应城市绿化建设的需要，其用地面积占城市建成区总面积的比率应当不低于百分之二。
比例下限 · 「不低于百分之二」
-/
def check_ff74d3ef57ae_9 := fractionMin 2 100
theorem rule_ff74d3ef57ae_9 (total part : Nat) :
    check_ff74d3ef57ae_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 100 * part = 0 :=
  fraction_min_gap 2 100 total part
example : (check_ff74d3ef57ae_9 100 1, check_ff74d3ef57ae_9 100 2, check_ff74d3ef57ae_9 100 3, check_ff74d3ef57ae_9 0 0, check_ff74d3ef57ae_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第十一条　附属绿地的绿地率应当按照下列绿化指标进行控制：
（一）居住用地的绿地率不低于百分之三十；居住区人均公园绿地面积分别达到以下标准：组团不少于人均零点五平方米，小区（含组团）不少于人均一平方米，居住区（含小区与组团）不少于人均一点五平方米；
（二）公共管理和公共服务用地、商业服务业设施用地的绿地率不低于百分之三十五；
（三）工业用地、物流仓储用地的绿地率不超过百分之二十；工业园区附属绿地总面积不得低于工业园区用地总面积的百分之二十，工业园区内各项目的具体绿地比例，可以按照规定范围内绿地面积整体平衡原则，因地制宜确定相应建设项目地块的绿地率，并在控制性详细规划中明确；
（四）城市道路和城市交通设施用地的绿地率不低于百分之二十，其中新建城市主干道用地的绿地率不低于百分之二十五；
（五）公用设施的绿地率不低于百分之三十，其中垃圾中转站、污水处理厂等对环境容易产生污染的市政公用设施不低于百分之三十五；
（六）广场用地的绿地率不低于百分之三十五；
（七）特殊用地的绿地率按照国家有关规定执行。
属于旧城改造区的，除前款第三项、第六项以外的绿地率可以降低五个百分点。属于兼容多种用地性质的附属绿地的绿地率，按照不同用途的计算容积率面积的比例测算。
法律、法规和国家、省对附属绿地的绿地率另有规定的，从其规定。
比例上限 · 「不超过百分之二十」
-/
def check_ff74d3ef57ae_11 := fractionMax 20 100
theorem rule_ff74d3ef57ae_11 (total part : Nat) :
    check_ff74d3ef57ae_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 20 * total = 0 :=
  fraction_max_excess 20 100 total part
example : (check_ff74d3ef57ae_11 100 19, check_ff74d3ef57ae_11 100 20, check_ff74d3ef57ae_11 100 21, check_ff74d3ef57ae_11 0 0, check_ff74d3ef57ae_11 100 101) =
    (true, true, false, false, false) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第十二条　建设工程项目推行平台或者屋顶绿化、建（构）筑垂直绿化等立体绿化。
新建机关、事业单位和文化、体育、教育等公共服务设施，其建筑适宜采取屋顶绿化的，应当实施屋顶绿化。城市高架道路、轨道交通等市政公用设施适宜采取垂直绿化的，应当实施垂直绿化。\
除居住用地项目外，本条例第十一条第一款规定的建设工程项目实施立体绿化的，可以按照规定比例折算绿地面积，抵扣附属绿地规划指标，但工业、物流仓储、商业服务业类建设工程项目抵扣的绿地面积不得超过绿地率的百分之三十，其他建设工程项目的抵扣面积不得超过百分之十五。
立体绿化折算绿地面积的具体办法，由市人民政府根据国家、省有关立体绿化技术规范和本市推行立体绿化的实际情况另行制定。
比例上限 · 「不得超过百分之十五」
-/
def check_ff74d3ef57ae_12 := fractionMax 15 100
theorem rule_ff74d3ef57ae_12 (total part : Nat) :
    check_ff74d3ef57ae_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 15 * total = 0 :=
  fraction_max_excess 15 100 total part
example : (check_ff74d3ef57ae_12 100 14, check_ff74d3ef57ae_12 100 15, check_ff74d3ef57ae_12 100 16, check_ff74d3ef57ae_12 0 0, check_ff74d3ef57ae_12 100 101) =
    (true, true, false, false, false) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第三十条　因工程建设等特殊原因，确需临时占用城市绿地的，应当经城市绿化行政主管部门同意并向社会公布，按照有关法律法规的规定办理临时占用手续，并限期恢复原状。其中造成政府投资建设的城市绿地损失的，应当按照规定缴纳城市绿化补偿费；造成其他城市绿地损失的，应当依法承担赔偿责任。
临时占用城市绿地的时间不得超过二年。确需延长的，应当在期满前三十日内申请办理延长手续，延长时间不得超过一年。法律、法规另有规定的，从其规定。
临时占用城市绿地期满后，临时占用人应当按照规定的时间恢复城市绿地原状，并移交养护管理责任人。绿地恢复不得低于临时占用前绿地标准，且应当与周围绿化环境相协调。
数量上限 · 「不得超过二年」
-/
def check_ff74d3ef57ae_30 := ceilingMet 2
theorem rule_ff74d3ef57ae_30 (actual : Nat) : check_ff74d3ef57ae_30 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ff74d3ef57ae_30 1, check_ff74d3ef57ae_30 2, check_ff74d3ef57ae_30 3) = (true, true, false) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第二十三条　本市实行燃煤消费总量控制,原煤消费总量不得超过2011年水平。
市和县（市、区）人民政府应当采取措施，改进能源结构，推广清洁能源的使用，逐步削减燃煤消费总量。
发展和改革、经济和信息化部门负责优化工业产业结构、控制燃煤消费总量和淘汰落后产能工作。市发展和改革主管部门应当会同相关部门制定新能源和清洁能源利用发展规划，加快推广新能源和清洁能源利用。市经济和信息化主管部门应当根据经济发展状况和大气环境质量要求，确定燃煤消费总量削减目标和控制措施，报市人民政府批准后组织实施。
新建、改建、扩建燃煤项目应当满足本市燃煤消费总量削减要求，并按照规定实行燃煤减量替代。
数量上限 · 「不得超过2011年」
-/
def check_32273f68a95a_23 := ceilingMet 2011
theorem rule_32273f68a95a_23 (actual : Nat) : check_32273f68a95a_23 actual = true ↔ actual - 2011 = 0 :=
  ceiling_excess 2011 actual
example : (check_32273f68a95a_23 2010, check_32273f68a95a_23 2011, check_32273f68a95a_23 2012) = (true, true, false) := by decide

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文
第十条　学校应当建立健全校园安全制度，每学期应当进行不少于两次的安全检查;教育和其他有关行政部门应当按照各自职责定期对学校及周边环境进行安全检查;各级人民政府应当每学期不少于一次组织有关行政部门对学校周边环境进行联合检查。
对检查中发现的问题或安全隐患应当及时解决。
数量下限 · 「不少于两次」
-/
def check_d0bbd11e06a9_10 := floorMet 2
theorem rule_d0bbd11e06a9_10 (actual : Nat) : check_d0bbd11e06a9_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d0bbd11e06a9_10 1, check_d0bbd11e06a9_10 2, check_d0bbd11e06a9_10 3) = (false, true, true) := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文
第二十二条　市和区县（市）人民政府应当调整养老服务财政支出结构，向具有本市户籍并居住在本市的居家老年人提供下列居家养老服务项目：
（一）为享受国家定期抚恤补助优抚对象、获得县级以上见义勇为荣誉称号以及计划生育特殊家庭、最低生活保障家庭、最低生活保障边缘家庭中的重度失能失智、中度失能失智的老年人提供免费居家养老服务，其中重度失能失智老年人每人每月不少于四十五小时，中度失能失智老年人每人每月不少于三十小时；
（二）为八十周岁以上老年人以及计划生育特殊家庭、最低生活保障家庭、最低生活保障边缘家庭中的老年人购买意外伤害保险；
（三）为八十周岁以上老年人以及患有重度慢性疾病老年人的家庭免费安装应急呼叫设施，提供紧急援助信息服务；
（四）为八十周岁以上老年人以及计划生育特殊家庭中七十周岁以上老年人，每人每月提供一定时间的免费居家养老服务，具体实施办法由市人民政府另行制定；
（五）国家、省和市规定的其他居家养老服务项目。
前款规定的服务项目与市和区县（市）已有的护理补贴项目适用就高、不重复原则，也可以由服务对象自愿选择。
数量下限 · 「不少于四十五小时」
-/
def check_ee6df81f37b6_22 := floorMet 45
theorem rule_ee6df81f37b6_22 (actual : Nat) : check_ee6df81f37b6_22 actual = true ↔ 45 - actual = 0 :=
  floor_gap 45 actual
example : (check_ee6df81f37b6_22 44, check_ee6df81f37b6_22 45, check_ee6df81f37b6_22 46) = (false, true, true) := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文
第四十三条　违反本条例规定，采取虚报、隐瞒、伪造等手段，骗取补助资金或者居家养老服务补贴的，由民政部门责令退回非法获取的补助资金或者居家养老服务补贴，可以处非法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_ee6df81f37b6_43 := scaledBand 1 3
theorem rule_ee6df81f37b6_43 (base paid : Nat) :
    check_ee6df81f37b6_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ee6df81f37b6_43 101 100, check_ee6df81f37b6_43 101 101, check_ee6df81f37b6_43 101 303, check_ee6df81f37b6_43 101 304, check_ee6df81f37b6_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第三十五条　户外广告设施设置期限应当符合户外广告设施设置规划和设置技术规范的要求。
电子显示装置和其他造价较高的户外广告设施的设置期限不超过六年，其他户外广告设施设置期限不超过三年。期满后申请继续保留的，应当依照规定重新办理审批手续。
本条例实施前经依法批准设置的户外广告设施，不存在法律、法规和规章规定的禁止设置户外广告设施的情形的，可以保留至设置许可期满；期满后申请继续保留的，应当依照本条例规定重新办理审批手续。
数量上限 · 「不超过六年」
-/
def check_df9634484fae_35 := ceilingMet 6
theorem rule_df9634484fae_35 (actual : Nat) : check_df9634484fae_35 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_df9634484fae_35 5, check_df9634484fae_35 6, check_df9634484fae_35 7) = (true, true, false) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文
第二十四条　因工程建设需要占用、挖掘城市道路，或者跨越、穿越城市道路架设、增设管线设施，应当事先征得市政设施主管部门同意；影响交通安全的，还应当征得公安机关交通管理部门同意。
占用城市道路的期限不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_d9814042bbfa_24 := ceilingMet 3
theorem rule_d9814042bbfa_24 (actual : Nat) : check_d9814042bbfa_24 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d9814042bbfa_24 2, check_d9814042bbfa_24 3, check_d9814042bbfa_24 4) = (true, true, false) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文
第四十八条　违反本条例第二十一条第二款规定，自行使用开放式场地的产权人或者管理人不按照市政设施标准养护、维修，且影响规划设置功能的，由市政设施主管部门责令限期改正；逾期不改正的，处二万元以下罚款；经催告仍不履行，其后果已经或者将危害交通安全的，可以代为修复，或者委托没有利害关系的第三人代为修复，所需费用由产权人或者管理人承担。
罚款上限 · 「二万元以下罚款」
-/
def check_d9814042bbfa_48 := ceilingMet 2000000
theorem rule_d9814042bbfa_48 (actual : Nat) : check_d9814042bbfa_48 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_d9814042bbfa_48 1999999, check_d9814042bbfa_48 2000000, check_d9814042bbfa_48 2000001) = (true, true, false) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第八条　符合《中华人民共和国土地管理法》第四十五条规定的情形，确需征收集体所有土地的，市、区（县、市）人民政府应当在拟征收土地所在的镇（乡）、街道和村、村民小组范围内以张贴和其他便于公众知晓的方式发布征收土地预公告，并按照规定向社会公开。
征收土地预公告应当包括征收范围、征收目的、开展土地现状调查安排、暂停办理事项等内容。预公告时间不得少于十个工作日。
数量下限 · 「不得少于十个工作日」
-/
def check_1c9aab94460e_8 := floorMet 10
theorem rule_1c9aab94460e_8 (actual : Nat) : check_1c9aab94460e_8 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1c9aab94460e_8 9, check_1c9aab94460e_8 10, check_1c9aab94460e_8 11) = (false, true, true) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第九条　征收土地预公告发布后，拟征收土地范围内暂停办理下列事项：
（一）审批宅基地和其他建设用地；
（二）审批新建、改建、扩建房屋及其附属设施；
（三）审批改变房屋、土地用途。
市、区（县、市）人民政府应当将暂停办理事项书面通知有关部门、镇（乡）人民政府、街道办事处。
暂停办理相关事项的期限一般为预公告发布之日起十二个月。因特殊情况需要延长期限的，市、区（县、市）人民政府应当在期满前一个月内作出延期决定并公告，延长期限最长不得超过十二个月。
数量上限 · 「最长不得超过十二个月」
-/
def check_1c9aab94460e_9 := ceilingMet 12
theorem rule_1c9aab94460e_9 (actual : Nat) : check_1c9aab94460e_9 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_1c9aab94460e_9 11, check_1c9aab94460e_9 12, check_1c9aab94460e_9 13) = (true, true, false) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第十二条　市、区（县、市）人民政府应当依据社会稳定风险评估结果，结合现状调查情况，拟定征地房屋补偿安置方案，纳入征地补偿安置方案，并按照规定发布征地补偿安置公告。公告时间不得少于三十日。
市、区（县、市）人民政府应当在拟征收土地所在的镇（乡）、街道和村、村民小组范围内以张贴和其他便于公众知晓的方式发布征地补偿安置公告，并按照规定向社会公开。
公告期内，被补偿人对拟定的征地房屋补偿安置方案有意见、建议的，有权向市、区（县、市）人民政府提出。市、区（县、市）人民政府根据意见、建议情况，认为确有必要的，可以组织听证。超过半数的被补偿人认为拟定的征地房屋补偿安置方案不符合法律、法规等规定的，市、区（县、市）人民政府应当组织听证。
征地房屋补偿安置方案的内容，包括房屋补偿范围、安置对象、补偿方式和标准、安置用房或者迁建安置用地安排、过渡方式和期限、补助奖励情形以及标准等。
数量下限 · 「不得少于三十日」
-/
def check_1c9aab94460e_12 := floorMet 30
theorem rule_1c9aab94460e_12 (actual : Nat) : check_1c9aab94460e_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1c9aab94460e_12 29, check_1c9aab94460e_12 30, check_1c9aab94460e_12 31) = (false, true, true) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第二十四条　市、区（县、市）人民政府应当根据相关规定，结合现状调查和认定结果以及被补偿人提交的材料，确定被征地房屋合法建筑面积、安置人口、计户安置等征地房屋补偿信息，并在拟征收土地所在的镇（乡）、街道和村、村民小组范围内予以公示，公示时间不少于十日。
对确定的被征地房屋合法建筑面积、安置人口、计户安置存在争议的，由市、区（县、市）人民政府组织自然资源和规划、农业农村、住房和城乡建设等部门以及镇（乡）人民政府、街道办事处进行调查、认定和处理，并予以公示。
数量下限 · 「不少于十日」
-/
def check_1c9aab94460e_24 := floorMet 10
theorem rule_1c9aab94460e_24 (actual : Nat) : check_1c9aab94460e_24 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1c9aab94460e_24 9, check_1c9aab94460e_24 10, check_1c9aab94460e_24 11) = (false, true, true) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第三十七条　因选择提供安置房或者迁建安置方式，造成被补偿人临时过渡安置的，应当在征地房屋补偿安置协议中约定过渡方式和过渡期限，并向被补偿人提供临时过渡用房或者临时安置费。
选择提供安置房方式的，过渡期限自被补偿人搬迁之月起至安置房交付之月，最长不超过三十六个月。其中，采取期房安置的，应当尽量缩短安置过渡期限。选择迁建安置方式的，过渡期限自被补偿人搬迁之月起至迁建安置用地交付之月，最长不超过十二个月。
未能在协议约定的过渡期限内提供安置房或者迁建安置用地的，除继续提供临时过渡用房或者临时安置费外，还应当自逾期之月起另行支付一倍的临时安置费。
数量上限 · 「不超过三十六个月」
-/
def check_1c9aab94460e_37 := ceilingMet 36
theorem rule_1c9aab94460e_37 (actual : Nat) : check_1c9aab94460e_37 actual = true ↔ actual - 36 = 0 :=
  ceiling_excess 36 actual
example : (check_1c9aab94460e_37 35, check_1c9aab94460e_37 36, check_1c9aab94460e_37 37) = (true, true, false) := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第二十七条　违反本条例第二十一条规定，危害文物保护点安全，尚不严重的，由县级以上文物行政部门责令停止违法行为，限期改正，并可处二百元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处理。
罚款上限 · 「二百元以下罚款」
-/
def check_d78dbc6c625a_27 := ceilingMet 20000
theorem rule_d78dbc6c625a_27 (actual : Nat) : check_d78dbc6c625a_27 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_d78dbc6c625a_27 19999, check_d78dbc6c625a_27 20000, check_d78dbc6c625a_27 20001) = (true, true, false) := by decide

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文
第六条　高考、中考期间，禁止在考场周围进行产生噪声的建筑施工作业。
高考、中考期间，在噪声敏感建筑物集中区域，禁止在二十时至次日八时进行产生噪声的建筑施工作业。
市或者县（市）人民政府应当对高考、中考期间禁止施工作业的具体日期、区域作出规定，并提前七日向社会公告。
在此期间遇有抢修、抢险施工作业的，应当采取有效噪声防护措施，降低噪声。
提前量 · 「提前七日」
-/
def check_ded307e0fa1f_6 := leadDifference 7
theorem rule_ded307e0fa1f_6 (actual : Nat) : check_ded307e0fa1f_6 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_ded307e0fa1f_6 6, check_ded307e0fa1f_6 7, check_ded307e0fa1f_6 8) = (-1, 0, 1) := by decide

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文
第二十五条　依托国家自然资源或者文化资源投资兴建的旅游景区门票实行政府定价或者政府指导价；其他旅游景区门票实行市场调节价。在旅游景区内不能引入竞争的交通运输服务项目（包括索道、电梯、观光车、游船等）的价格，实行政府定价或者政府指导价。
价格主管部门在制定或者调整旅游景区门票价格时，应当征求同级旅游主管部门和社会公众的意见，实行政府定价或者政府指导价的旅游景区门票价格调整应当提前六个月向社会公布。
禁止向旅游者强行出售联票、套票；禁止旅游景区内的索道、观光车、游船、停车场等配套服务设施的费用与门票捆绑销售。
提前量 · 「提前六个月」
-/
def check_3973bc4a6843_25 := leadDifference 6
theorem rule_3973bc4a6843_25 (actual : Nat) : check_3973bc4a6843_25 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_3973bc4a6843_25 5, check_3973bc4a6843_25 6, check_3973bc4a6843_25 7) = (-1, 0, 1) := by decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文
第八条　遗体需要在殡仪馆保存的，应当办理手续，保存期限一般不超过7天，保存费由申请人支付。
超过遗体保存期限未办理延期手续的，经县级以上殡葬管理机构批准，殡仪馆可以在告知丧户后实施火化。遗体火化后超过60天，丧户不领取骨灰、支付火化等费用的，殡仪馆可以按无名遗体的骨灰处理。
高度腐烂的遗体应当立即火化；患传染病死亡的遗体，应当按照《中华人民共和国传染病防治法》的有关规定进行处理。
数量上限 · 「不超过7天」
-/
def check_75aea8d96bfc_8 := ceilingMet 7
theorem rule_75aea8d96bfc_8 (actual : Nat) : check_75aea8d96bfc_8 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_75aea8d96bfc_8 6, check_75aea8d96bfc_8 7, check_75aea8d96bfc_8 8) = (true, true, false) := by decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文
第二十五条　在河道管理范围内，因工程建设施工需要临时筑坝围堰、开挖堤坝、修建阻水便道便桥和管道临时穿越堤坝的，应当依法报经水行政主管部门审查批准。经审查，相关活动不妨碍防洪度汛安全的，应当予以批准并确定使用期限。使用期限不得超过两年。
施工单位应当承担施工期间、施工范围内河道的防洪安全责任，保证防洪排涝和通航安全，并保障水质。
施工围堰或者临时阻水设施影响防洪安全时，施工单位应当立即清除或者采取其他补救措施。施工结束后或者使用期限届满前，施工单位应当及时清理现场，并清除施工围堰等临时施工设施，恢复河道原状。
数量上限 · 「不得超过两年」
-/
def check_4b613b7f200e_25 := ceilingMet 2
theorem rule_4b613b7f200e_25 (actual : Nat) : check_4b613b7f200e_25 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_4b613b7f200e_25 1, check_4b613b7f200e_25 2, check_4b613b7f200e_25 3) = (true, true, false) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第四十一条　管道燃气用户应当按照供用气合同的约定支付燃气费用。逾期未支付的，应当按照约定支付违约金。
用户在接到经营者催告单三十日后仍不支付燃气费用和违约金的，经营者可以按照国家规定的程序中止供气。
经营者中止供气，应当分别提前三日和十日以上书面通知非居民用户和居民用户。用户支付了燃气费用和违约金后，经营者应当在十二小时内恢复供气。
提前量 · 「提前三日」
-/
def check_96e9ff15fea7_41 := leadDifference 3
theorem rule_96e9ff15fea7_41 (actual : Nat) : check_96e9ff15fea7_41 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_96e9ff15fea7_41 2, check_96e9ff15fea7_41 3, check_96e9ff15fea7_41 4) = (-1, 0, 1) := by decide

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文
第三十条　违反本条例第二十六条规定，骗取医疗临床用血相关费用的，由卫生健康主管部门追回违法所得，并处违法所得一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_34e2718ac47e_30 := scaledBand 1 5
theorem rule_34e2718ac47e_30 (base paid : Nat) :
    check_34e2718ac47e_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_34e2718ac47e_30 101 100, check_34e2718ac47e_30 101 101, check_34e2718ac47e_30 101 505, check_34e2718ac47e_30 101 506, check_34e2718ac47e_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文
第二十二条　在城市噪声敏感建筑物集中区域内，禁止在夜间二十二时至次日六时进行产生环境噪声污染的建筑施工作业，但抢修、抢险作业和因生产工艺要求或者特殊需要必须进行连续作业的除外。
因生产工艺要求或者特殊需要确需连续作业的，施工单位应当取得所在地行业主管部门会同环境保护主管部门共同出具的证明。证明应当载明证明单位、夜间施工的时限以及投诉举报方式等内容，并在施工现场周边醒目位置提前公示。
在中考、高考期间，市和区县（市）人民政府应当对产生环境噪声污染的建筑施工作业、装修活动时间和区域作出限制性规定，并提前七日向社会公告。
提前量 · 「提前七日」
-/
def check_2acdb610d04e_22 := leadDifference 7
theorem rule_2acdb610d04e_22 (actual : Nat) : check_2acdb610d04e_22 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_2acdb610d04e_22 6, check_2acdb610d04e_22 7, check_2acdb610d04e_22 8) = (-1, 0, 1) := by decide

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文
第九条　职业院校应当建立学生和教师到企业实习、实践制度。职业院校在校学生应当到企业或者生产服务岗位参加上岗实习，实习时间根据专业人才培养方案确定，其中顶岗实习一般为六个月，且工作时间每日不得超过八小时、每周不得超过四十小时。专业课教师到企业或者生产服务岗位实践每两年不少于两个月。
职业院校应当加强对实习学生和实践教师的职业道德教育和安全教育，为实习学生统一办理意外伤害保险，并指派指导教师。
实习学生和实践教师应当遵守企业规章制度和劳动纪律，保守企业商业秘密。
职业院校应当与企业、学生签订三方协议，就学生实习时间、地点、岗位、劳动安全和保护、责任保险等方面作出约定，保障学生的合法权益。
数量上限 · 「不得超过八小时」
-/
def check_e16403980e23_9 := ceilingMet 8
theorem rule_e16403980e23_9 (actual : Nat) : check_e16403980e23_9 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_e16403980e23_9 7, check_e16403980e23_9 8, check_e16403980e23_9 9) = (true, true, false) := by decide

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文
第三十六条　违反本条例第十八条第一款规定的，由水行政主管部门责令停止违法行为，排除障碍、恢复原状或者采取其他补救措施，并可处五万元以下的罚款。
违反本条例第十八条第二款规定，擅自填堵原有河道沟叉、贮水湖塘洼地和废除原有防洪围堤的，责令其停止违法行为，限期恢复原状或者采取其他补救措施。
罚款上限 · 「五万元以下的罚款」
-/
def check_80df588a594a_36 := ceilingMet 5000000
theorem rule_80df588a594a_36 (actual : Nat) : check_80df588a594a_36 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_80df588a594a_36 4999999, check_80df588a594a_36 5000000, check_80df588a594a_36 5000001) = (true, true, false) := by decide

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文
第三十七条　违反本条例第十九条规定，影响行洪防潮或河口整治的，由水行政主管部门责令停止违法行为、限期拆除违法设施、恢复原状，并可处五万元以下的罚款；造成损失的，责令赔偿损失。
罚款上限 · 「五万元以下的罚款」
-/
def check_80df588a594a_37 := ceilingMet 5000000
theorem rule_80df588a594a_37 (actual : Nat) : check_80df588a594a_37 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_80df588a594a_37 4999999, check_80df588a594a_37 5000000, check_80df588a594a_37 5000001) = (true, true, false) := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第三十三条　违反本条例第十一条规定，从事经营性拼装、改装非机动车或者销售拼装、改装非机动车的，由市场监督管理部门责令改正，没收违法所得，并处违法所得一倍以上五倍以下罚款；情节严重的，处五倍以上十倍以下罚款。构成违反产品质量管理行为的,依照《中华人民共和国产品质量法》等有关法律、法规规定处理。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_019cb12078a6_33 := scaledBand 1 5
theorem rule_019cb12078a6_33 (base paid : Nat) :
    check_019cb12078a6_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_019cb12078a6_33 101 100, check_019cb12078a6_33 101 101, check_019cb12078a6_33 101 505, check_019cb12078a6_33 101 506, check_019cb12078a6_33 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
