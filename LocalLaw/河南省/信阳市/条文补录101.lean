import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第十五条　传统村落保护发展规划由县级人民政府报上级人民政府审批。保护发展规划报批前，应当经村民小组会议、村民会议或者村民代表会议同意，并由县级人民政府依法公告，公告时间不少于三十日。保护发展规划批准前，由县级人民政府报请市人民政府组织市住房城乡建设、城乡规划、文化、国土资源、环境保护、水利和林业等部门进行审查。
数量下限 · 「不少于三十日」
-/
def check_ef7065c37e97_15 := floorMet 30
theorem rule_ef7065c37e97_15 (actual : Nat) : check_ef7065c37e97_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ef7065c37e97_15 29, check_ef7065c37e97_15 30, check_ef7065c37e97_15 31) = (false, true, true) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第三十一条　住宅小区出现弃管状态时，街道办事处、乡镇人民政府应当及时确定应急物业服务人，提供垃圾清运、电梯运行、水电保障等应急物业服务，维持业主基本生活需求。
提供应急物业服务的，街道办事处、乡镇人民政府应当将服务事项、服务期限、服务费用等相关内容在物业管理区域内显著位置公示。应急物业服务期限不超过一年。服务费用由全体业主共同承担。
应急物业服务期间，街道办事处、乡镇人民政府应当指导业主共同决定物业管理方式；选聘新物业服务人的，应当协调新物业服务人和应急物业服务人做好交接，避免对业主生活造成影响。
数量上限 · 「不超过一年」
-/
def check_f56bef3f9b7c_31 := ceilingMet 1
theorem rule_f56bef3f9b7c_31 (actual : Nat) : check_f56bef3f9b7c_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f56bef3f9b7c_31 0, check_f56bef3f9b7c_31 1, check_f56bef3f9b7c_31 2) = (true, true, false) := by decide

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文
第十五条　使用信阳毛尖防伪溯源专用标识的生产经营者应当建立和完善信阳毛尖茶交易和信阳毛尖防伪溯源专用标识使用台账。台账的保存期限不得少于二年，法律、法规另有规定的，从其规定。
数量下限 · 「不得少于二年」
-/
def check_c7aa218003b2_15 := floorMet 2
theorem rule_c7aa218003b2_15 (actual : Nat) : check_c7aa218003b2_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c7aa218003b2_15 1, check_c7aa218003b2_15 2, check_c7aa218003b2_15 3) = (false, true, true) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第四十六条　违反本条例第三十三条第一款规定的，责令限期改正，处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_e96b4b3ef705_46 := ceilingMet 300000
theorem rule_e96b4b3ef705_46 (actual : Nat) : check_e96b4b3ef705_46 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_e96b4b3ef705_46 299999, check_e96b4b3ef705_46 300000, check_e96b4b3ef705_46 300001) = (true, true, false) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第十二条　城市规划应当按照下列规定预留绿化用地：
（一）城市绿地率不低于百分之四十；
（二）新建居住区在三百米半径内应当规划预留至少一处二千平方米以上的公园绿地用地，五百米半径内应当规划预留至少一处五千平方米以上的公园绿地用地，二千米半径内应当规划预留至少一处十万平方米以上的综合公园用地；
（三）土地收储少于五亩的城市用地优先用于公园绿地及其配套设施建设。
比例下限 · 「不低于百分之四十」
-/
def check_413eaeab29a8_12 := fractionMin 40 100
theorem rule_413eaeab29a8_12 (total part : Nat) :
    check_413eaeab29a8_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_413eaeab29a8_12 100 39, check_413eaeab29a8_12 100 40, check_413eaeab29a8_12 100 41, check_413eaeab29a8_12 0 0, check_413eaeab29a8_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第十三条　建设工程项目绿地指标按照下列规定执行：
（一）居住用地绿地率不低于百分之三十；
（二）公共管理与公共服务用地绿地率不低于百分之三十五；
（三）商业服务业用地绿地率不低于百分之二十五；
（四）城市道路红线宽度大于四十五米的，绿地率不低于百分之二十五；红线宽度三十米以上四十五米以下的，绿地率不低于百分之二十；红线宽度十五米以上不足三十米的，绿地率不低于百分之十五；
（五）城市内河两侧设置沿河绿化带，绿化带控制宽度不低于三十米；老城区段有现状建筑的，绿化带控制宽度不低于十米。
前款第一项至第三项所列建设工程项目属于城市更新的，其绿地率指标可以降低，但降低幅度不得超过五个百分点。前款第四项所列城市道路属于山地城市、城市更新等特殊情况的，城市道路红线宽度四十五米以上的，绿地率不低于百分之十五；城市道路红线宽度十五米以上不足四十五米的，绿地率不低于百分之十。
数量下限 · 「不低于三十米」
-/
def check_413eaeab29a8_13 := floorMet 30
theorem rule_413eaeab29a8_13 (actual : Nat) : check_413eaeab29a8_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_413eaeab29a8_13 29, check_413eaeab29a8_13 30, check_413eaeab29a8_13 31) = (false, true, true) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第二十八条　更换城市主次干道行道树的，由城市绿化行政主管部门按照下列程序进行：
（一）提出实施方案，实施方案中应当明确对原有行道树妥善移植的内容；
（二）组织专家论证会对更换的必要性和可行性进行论证评估；
（三）采取听证会、公示等形式征求社会公众意见，公示期不得少于三十日；
（四）提请同级人民政府常务会议审议通过，并报同级人民代表大会常务委员会备案。
数量下限 · 「不得少于三十日」
-/
def check_413eaeab29a8_28 := floorMet 30
theorem rule_413eaeab29a8_28 (actual : Nat) : check_413eaeab29a8_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_413eaeab29a8_28 29, check_413eaeab29a8_28 30, check_413eaeab29a8_28 31) = (false, true, true) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第三十五条　违反本条例第二十六条第一款规定，擅自砍伐、移植的，由城市绿化行政主管部门责令停止侵害，处树木评估价值一倍以上三倍以下罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_413eaeab29a8_35 := scaledBand 1 3
theorem rule_413eaeab29a8_35 (base paid : Nat) :
    check_413eaeab29a8_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_413eaeab29a8_35 101 100, check_413eaeab29a8_35 101 101, check_413eaeab29a8_35 101 303, check_413eaeab29a8_35 101 304, check_413eaeab29a8_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文
第十一条　向大气排放污染物的企事业单位和其他生产经营者配套建设的大气污染防治设施，应当与生产设施同步正常使用。因设备检修、更新等原因需要停止使用的，应当提前五个工作日向所在地生态环境主管部门报告；因突发故障等原因不能正常使用的，应当采取停产限产等措施，防止或者减轻危害，并在二十四小时以内向所在地生态环境主管部门报告。
提前量 · 「提前五个工作日」
-/
def check_ea33ca1693db_11 := leadDifference 5
theorem rule_ea33ca1693db_11 (actual : Nat) : check_ea33ca1693db_11 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_ea33ca1693db_11 4, check_ea33ca1693db_11 5, check_ea33ca1693db_11 6) = (-1, 0, 1) := by decide

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文
第二十一条　民宿经营者应当按照规定安装治安管理信息采集传输设备；在出入口、前台、通道等公共区域安装视频监控设备，确保设备正常运行，视频监控资料保存期限不少于三十日。
民宿经营者应当依法保护消费者个人隐私和信息安全，不得在客房等私人区域安装监控设备，不得传播、出售、泄露、删改消费者信息或者视频监控资料。
数量下限 · 「不少于三十日」
-/
def check_ab519164291f_21 := floorMet 30
theorem rule_ab519164291f_21 (actual : Nat) : check_ab519164291f_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ab519164291f_21 29, check_ab519164291f_21 30, check_ab519164291f_21 31) = (false, true, true) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第二十一条　禁止伪造、涂改、买卖、抵押、出租、出借或者以其他方式非法转让河道采砂许可证。
河道采砂许可证有效期不超过一年。河道采砂许可证有效期满或者已达到许可开采量的，河道采砂许可证自行失效，采砂人应当立即终止采砂活动。
数量上限 · 「不超过一年」
-/
def check_2438e3e147ed_21 := ceilingMet 1
theorem rule_2438e3e147ed_21 (actual : Nat) : check_2438e3e147ed_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_2438e3e147ed_21 0, check_2438e3e147ed_21 1, check_2438e3e147ed_21 2) = (true, true, false) := by decide

end LocalLaw.Supplement
