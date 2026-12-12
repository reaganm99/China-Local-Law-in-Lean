import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文
第二十八条　停放车辆应当遵守下列规定：
（一）在允许停放的时段停放；
（二）在停车泊位内停放；
（三）按照停车种类、停车方向、停车标线有序停放；
（四）在非充电状态下不得占用充电停车位；
（五）不得停放装有易燃、易爆、有毒、有害等危险物品的车辆；
（六）不得占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（七）在免费道路停车泊位持续停车不得超过七十二小时，在免费公共停车场持续停车不得超过二十日；
（八）依法应当遵守的其他规定。
数量上限 · 「不得超过七十二小时」
-/
def check_69a74300a38c_28 := ceilingMet 72
theorem rule_69a74300a38c_28 (actual : Nat) : check_69a74300a38c_28 actual = true ↔ actual - 72 = 0 :=
  ceiling_excess 72 actual
example : (check_69a74300a38c_28 71, check_69a74300a38c_28 72, check_69a74300a38c_28 73) = (true, true, false) := by decide

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文
第三十四条　城市管理部门负责互联网租赁非机动车运营企业的监督管理，对互联网租赁非机动车投放的类型、数量、区域等作出科学评估，指导其经营管理者合理进入市场。
互联网租赁非机动车经营管理者应当加强线上、线下管理和服务，规范用户停放行为，及时整理违规停放车辆，及时回收故障、破损车辆。
运营企业自主退出经营，应当制定退出方案，提前三十日向区（市）城市管理部门提出书面报告，并向社会公告，完成所有投放车辆回收等工作。
提前量 · 「提前三十日」
-/
def check_69a74300a38c_34 := leadDifference 30
theorem rule_69a74300a38c_34 (actual : Nat) : check_69a74300a38c_34 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_69a74300a38c_34 29, check_69a74300a38c_34 30, check_69a74300a38c_34 31) = (-1, 0, 1) := by decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文
第二十三条　镇人民政府、街道办事处应当根据具体情况，确定村道自公路用地外缘起一般不少于三米的范围为建筑控制区，并向社会公告。
禁止在村道建筑控制区内新建、扩建建筑物和构筑物；确需在建筑控制区内埋设管线、电缆等设施的，应当征求村民委员会、居民委员会和镇人民政府、街道办事处的意见。在建筑控制区外修建的建筑物、构筑物以及其他设施不得遮挡公路标志，不得妨碍安全视距。
数量下限 · 「不少于三米」
-/
def check_896bd4a8338d_23 := floorMet 3
theorem rule_896bd4a8338d_23 (actual : Nat) : check_896bd4a8338d_23 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_896bd4a8338d_23 2, check_896bd4a8338d_23 3, check_896bd4a8338d_23 4) = (false, true, true) := by decide

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文
第二十三条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_1a1ff0c24bb8_23 := moreThanHalf
theorem rule_1a1ff0c24bb8_23 (total yes : Nat) :
    check_1a1ff0c24bb8_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1a1ff0c24bb8_23 6 3, check_1a1ff0c24bb8_23 6 4, check_1a1ff0c24bb8_23 5 3, check_1a1ff0c24bb8_23 5 6, check_1a1ff0c24bb8_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文
第四十条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_1a1ff0c24bb8_40 := moreThanHalf
theorem rule_1a1ff0c24bb8_40 (total yes : Nat) :
    check_1a1ff0c24bb8_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1a1ff0c24bb8_40 6 3, check_1a1ff0c24bb8_40 6 4, check_1a1ff0c24bb8_40 5 3, check_1a1ff0c24bb8_40 5 6, check_1a1ff0c24bb8_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文
第五十二条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_1a1ff0c24bb8_52 := moreThanHalf
theorem rule_1a1ff0c24bb8_52 (total yes : Nat) :
    check_1a1ff0c24bb8_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1a1ff0c24bb8_52 6 3, check_1a1ff0c24bb8_52 6 4, check_1a1ff0c24bb8_52 5 3, check_1a1ff0c24bb8_52 5 6, check_1a1ff0c24bb8_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第十三条　新建、改建、扩建工程项目的绿地率，应当符合下列标准：
（一）新建居住区一类居住用地不低于百分之四十，二类居住用地不低于百分之三十五，旧城改建居住区不低于百分之二十五；
（二）行政办公、文化设施、社会福利、娱乐康体、教育科研、医疗卫生、文物古迹、宗教等用地不低于百分之三十五；
（三）体育用地不低于百分之四十；
（四）商业、商务、公用设施营业网点用地不低于百分之二十五，其他服务设施用地不低于百分之二十；
（五）公用设施用地不低于百分之三十；
（六）物流仓储用地不低于百分之十五；
（七）工业用地不超过百分之十五。
第一款第二至五项中，属于旧区改造的，经城乡规划行政主管部门核准，绿地率指标可适当降低，但降幅不得超过百分之五。
城市道路的绿化覆盖率，红线宽度大于四十五米的，不低于百分之二十；三十米至四十五米的，不低于百分之十五；十五米至三十米的，不低于百分之十。
在历史文化街区和传统风貌区内进行建设活动，不得减少原有的绿地面积。
绿地率、绿化覆盖率指标确认（计算）办法由市城市园林绿化行政主管部门会同市城乡规划行政主管部门制定。
比例上限 · 「不超过百分之十五」
-/
def check_51c709f4ad2e_13 := fractionMax 15 100
theorem rule_51c709f4ad2e_13 (total part : Nat) :
    check_51c709f4ad2e_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 15 * total = 0 :=
  fraction_max_excess 15 100 total part
example : (check_51c709f4ad2e_13 100 14, check_51c709f4ad2e_13 100 15, check_51c709f4ad2e_13 100 16, check_51c709f4ad2e_13 0 0, check_51c709f4ad2e_13 100 101) =
    (true, true, false, false, false) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第二十二条　新建、改建、扩建城市主次干道应当建设行道树绿化带，行道树绿化带一般采取下沉式绿化。行道树应当选用法桐、国槐、朴树等高大浓荫的乡土树种，树下种植灌木或者地被植物。
有条件的应当种植双排或者多排行道树，人行道、自行车道绿化覆盖率不低于百分之九十。
行道树的修剪应当突出遮荫功能、景观效果，形成特色风貌。
比例下限 · 「不低于百分之九十」
-/
def check_51c709f4ad2e_22 := fractionMin 90 100
theorem rule_51c709f4ad2e_22 (total part : Nat) :
    check_51c709f4ad2e_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 90 * total - 100 * part = 0 :=
  fraction_min_gap 90 100 total part
example : (check_51c709f4ad2e_22 100 89, check_51c709f4ad2e_22 100 90, check_51c709f4ad2e_22 100 91, check_51c709f4ad2e_22 0 0, check_51c709f4ad2e_22 100 101) =
    (false, true, true, false, false) := by decide

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文
第四十四条　违反本条例第十八条第二款规定，涂污、损毁、擅自移动或者拆除大运河文化遗产保护标志和界桩的，由文化和旅游部门给予警告，可以并处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_fbddfb168f8a_44 := ceilingMet 50000
theorem rule_fbddfb168f8a_44 (actual : Nat) : check_fbddfb168f8a_44 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_fbddfb168f8a_44 49999, check_fbddfb168f8a_44 50000, check_fbddfb168f8a_44 50001) = (true, true, false) := by decide

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文
第三十八条　违反本条例第八条第七项规定的，由卫生健康部门处二十元以下罚款。
罚款上限 · 「二十元以下罚款」
-/
def check_47f0f1481999_38 := ceilingMet 2000
theorem rule_47f0f1481999_38 (actual : Nat) : check_47f0f1481999_38 actual = true ↔ actual - 2000 = 0 :=
  ceiling_excess 2000 actual
example : (check_47f0f1481999_38 1999, check_47f0f1481999_38 2000, check_47f0f1481999_38 2001) = (true, true, false) := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第二十二条　燃气经营企业停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，在九十个工作日前向所在地住房城乡建设部门报告，经批准方可停业、歇业。
因施工、检修等原因需要临时调整管道燃气供气量或者暂停供气的，燃气经营企业应当将影响区域和时间提前四十八小时予以公告或者书面通知燃气用户，并按照有关规定及时恢复正常供气。
因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。因气源短缺需限制用户用气量的，应当优先保障居民生活用气，并将限制供气措施提前通知燃气用户。
提前量 · 「提前四十八小时」
-/
def check_82a418a2be96_22 := leadDifference 48
theorem rule_82a418a2be96_22 (actual : Nat) : check_82a418a2be96_22 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_82a418a2be96_22 47, check_82a418a2be96_22 48, check_82a418a2be96_22 49) = (-1, 0, 1) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第三十条　维护保养单位应当对其维护保养的电梯安全性能负责，并遵守下列规定：
（一）维护保养现场作业人员不得少于二人，维护保养期间应当采取围蔽、警示等安全防护措施，防止意外发生；
（二）在电梯显著位置标示本单位的名称、应急救援电话，公布最近一次维护保养信息；
（三）更换的电梯零部件应当具有产品质量合格证明，属于安全保护装置的，还应当具有型式试验证书；
（四）发现故障或者接到故障通知后，应当及时排除故障。故障暂时难以排除的，应当告知使用单位停用电梯；
（五）发现事故隐患及时告知电梯使用单位，提出处理建议。发现严重事故隐患，及时报告区（市）特种设备安全监督管理部门；
（六）在电梯定期检验前进行一次自行检查，并出具自检报告；
（七）如实记载维护保养和故障处置的情况，建立维护保养和故障处置记录。采取电子化方式记录的，应当有防止事后修改的措施，并至少保存四年；
（八）配备监测监控设施的，应当将监测监控装置与设施纳入维护保养范围；
（九）应急救援服务电话应当保持二十四小时有效应答；
（十）法律法规以及安全技术规范规定的其他义务。
数量下限 · 「不得少于二人」
-/
def check_89b9dfa76827_30 := floorMet 2
theorem rule_89b9dfa76827_30 (actual : Nat) : check_89b9dfa76827_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_89b9dfa76827_30 1, check_89b9dfa76827_30 2, check_89b9dfa76827_30 3) = (false, true, true) := by decide

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文
第四十三条　违反本条例第二十一条规定，擅自建设取水工程的，责令停止违法行为；逾期不拆除或者不封闭的，由水利渔业部门组织拆除或者封闭，所需费用由违法行为人承担，并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_c4070f56d359_43 := ceilingMet 5000000
theorem rule_c4070f56d359_43 (actual : Nat) : check_c4070f56d359_43 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c4070f56d359_43 4999999, check_c4070f56d359_43 5000000, check_c4070f56d359_43 5000001) = (true, true, false) := by decide

end LocalLaw.Supplement
