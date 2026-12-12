import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据审议的意见进行修改，提出审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_85032ca7f8cb_15 := moreThanHalf
theorem rule_85032ca7f8cb_15 (total yes : Nat) :
    check_85032ca7f8cb_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_85032ca7f8cb_15 6 3, check_85032ca7f8cb_15 6 4, check_85032ca7f8cb_15 5 3, check_85032ca7f8cb_15 5 6, check_85032ca7f8cb_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文
第二十七条　法规草案修改稿经市人民代表大会常务委员会分组会议或者全体会议审议后，由法制委员会修改后提出法规草案表决稿，由主任会议提交常务委员会全体会议表决，由常务委员会全体组成人员过半数通过。
在法规案提交常务委员会全体会议表决前，对个别争议较大的重要条款，经主任会议决定，可以提请常务委员会会议先对该条款单独表决，再对法规案进行表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_85032ca7f8cb_27 := moreThanHalf
theorem rule_85032ca7f8cb_27 (total yes : Nat) :
    check_85032ca7f8cb_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_85032ca7f8cb_27 6 3, check_85032ca7f8cb_27 6 4, check_85032ca7f8cb_27 5 3, check_85032ca7f8cb_27 5 6, check_85032ca7f8cb_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文
第三十四条　法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_85032ca7f8cb_34 := moreThanHalf
theorem rule_85032ca7f8cb_34 (total yes : Nat) :
    check_85032ca7f8cb_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_85032ca7f8cb_34 6 3, check_85032ca7f8cb_34 6 4, check_85032ca7f8cb_34 5 3, check_85032ca7f8cb_34 5 6, check_85032ca7f8cb_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文
第二十九条　市、县（市）区人民政府有关部门依法对企业进行检查，应当事先拟定检查计划，并在实施检查二十个工作日前报同级人民政府监察机关备案。
有关部门应当建立检查批准制度，实施检查时应当经有关部门负责人签字批准；对同一市场主体的检查一年不得超过一次，上下级部门对同一市场主体不得重复检查。法律、法规或者规章另有规定的除外。
数量上限 · 「不得超过一次」
-/
def check_ff2f8f34ec24_29 := ceilingMet 1
theorem rule_ff2f8f34ec24_29 (actual : Nat) : check_ff2f8f34ec24_29 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_ff2f8f34ec24_29 0, check_ff2f8f34ec24_29 1, check_ff2f8f34ec24_29 2) = (true, true, false) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第八条　物业管理区域的划分和调整应当充分考虑共用设施设备、建筑物规模、社区建设、方便管理、降低成本等因素，保持相对稳定。
居民委员会、村民委员会、业主委员会或者住宅小区五分之一以上业主联名，可以向县（市）区物业管理部门申请调整物业管理区域。县（市）区物业管理部门应当会同街道办事处或者乡镇人民政府，决定是否需要调整。确需调整的，应当由拟合并或者拟划分所涉原区域范围内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
比例下限 · 「五分之一以上」
-/
def check_acefd529c497_8 := fractionMin 1 5
theorem rule_acefd529c497_8 (total part : Nat) :
    check_acefd529c497_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_acefd529c497_8 5 0, check_acefd529c497_8 5 1, check_acefd529c497_8 5 2, check_acefd529c497_8 0 0, check_acefd529c497_8 5 6) =
    (false, true, true, false, false) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第十二条　业主委员会成员候选人，通过业主自荐或者联名推荐，居民委员会、村民委员会推荐的方式产生，街道办事处、乡镇人民政府应当加强指导和监督。
业主大会会议筹备组、业主委员会换届工作小组的业主代表成为业主委员会成员候选人后，不再担任筹备组、换届工作小组成员。
业主委员会成员候选人名单应当在物业管理区域显著位置公示，公示时间不少于五个工作日。
数量下限 · 「不少于五个工作日」
-/
def check_acefd529c497_12 := floorMet 5
theorem rule_acefd529c497_12 (actual : Nat) : check_acefd529c497_12 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_acefd529c497_12 4, check_acefd529c497_12 5, check_acefd529c497_12 6) = (false, true, true) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第十九条　物业管理区域有下列情形之一的，街道办事处、乡镇人民政府应当组织成立物业管理委员会：
（一）老旧小区不具备成立业主大会条件的；
（二）具备成立业主大会条件，但确有困难未成立的；
（三）业主大会成立后，未能选举产生业主委员会的。
物业管理委员会可以由街道办事处、乡镇人民政府、居民委员会、村民委员会、公安派出所、建设单位、业主代表等七至十一人单数组成，其中业主代表不少于二分之一。
物业管理委员会负责人由街道办事处、乡镇人民政府确定。业主委员会选举产生后，物业管理委员会自行解散。
物业管理委员会暂时代行业主委员会职责，组织业主决定物业管理事项，推动业主大会、业主委员会成立。物业管理委员会任期一般不超过三年。
数量上限 · 「不超过三年」
-/
def check_acefd529c497_19 := ceilingMet 3
theorem rule_acefd529c497_19 (actual : Nat) : check_acefd529c497_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_acefd529c497_19 2, check_acefd529c497_19 3, check_acefd529c497_19 4) = (true, true, false) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第三十二条　违反本条例第九条规定，未明示人力资源服务许可证、监督电话的，由劳动行政主管部门责令限期改正，并可处以一千元以下的罚款；未明示收费标准的，由劳动行政主管部门责令限期改正，并提请价格行政部门依据相关规定处罚；未明示营业执照的，由劳动行政主管部门责令限期改正，并提请工商行政管理部门依据相关规定处罚。
罚款上限 · 「一千元以下的罚款」
-/
def check_6b6e6808be09_32 := ceilingMet 100000
theorem rule_6b6e6808be09_32 (actual : Nat) : check_6b6e6808be09_32 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_6b6e6808be09_32 99999, check_6b6e6808be09_32 100000, check_6b6e6808be09_32 100001) = (true, true, false) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第三十三条　违反本条例第十条规定，未建立服务台账，或者虽建立服务台账但未记录服务对象、服务过程、服务结果和收费情况的，由劳动行政主管部门责令改正，并可处以一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_6b6e6808be09_33 := ceilingMet 100000
theorem rule_6b6e6808be09_33 (actual : Nat) : check_6b6e6808be09_33 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_6b6e6808be09_33 99999, check_6b6e6808be09_33 100000, check_6b6e6808be09_33 100001) = (true, true, false) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第三十四条　违反本条例第十一条规定，职业中介机构在职业中介服务不成功后未向劳动者退还所收取的中介服务费的，由劳动行政主管部门责令改正，并可处以一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_6b6e6808be09_34 := ceilingMet 100000
theorem rule_6b6e6808be09_34 (actual : Nat) : check_6b6e6808be09_34 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_6b6e6808be09_34 99999, check_6b6e6808be09_34 100000, check_6b6e6808be09_34 100001) = (true, true, false) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第三十六条　违反本条例第十二条第五项规定，介绍未满十六周岁的未成年人就业的，由劳动行政主管部门按照每介绍一人处五千元罚款的标准给予处罚，并由劳动行政主管部门吊销其人力资源服务许可证。
未满周岁 · 「未满十六周岁」
-/
def check_6b6e6808be09_36 := younger 16
theorem rule_6b6e6808be09_36 (actual : Nat) : check_6b6e6808be09_36 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_6b6e6808be09_36 15, check_6b6e6808be09_36 16, check_6b6e6808be09_36 17) = (true, false, false) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第三十九条　违反本条例第十二条规定，有下列行为之一的，由劳动行政主管部门责令改正；没有违法所得的，可处以一万元以下的罚款；有违法所得的，可处以不超过违法所得三倍的罚款，但最高不得超过三万元；情节严重的，提请工商行政管理部门依法吊销营业执照；对当事人造成损害的，应当承担赔偿责任：
（一）发布的就业信息中包含歧视性内容；
（二）为无合法身份证件的劳动者提供职业中介服务；
（三）介绍劳动者从事法律、法规禁止从事的职业；
（四）以暴力、胁迫、欺诈等方式进行职业中介活动；
（五）超出核准的业务范围经营。
罚款上限 · 「一万元以下的罚款」
-/
def check_6b6e6808be09_39 := ceilingMet 1000000
theorem rule_6b6e6808be09_39 (actual : Nat) : check_6b6e6808be09_39 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_6b6e6808be09_39 999999, check_6b6e6808be09_39 1000000, check_6b6e6808be09_39 1000001) = (true, true, false) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第四十一条　用人单位违反本条例第十六条第四项规定，非法招用未满十六周岁的未成年人的，由劳动行政主管部门按照每使用一人每月处五千元罚款的标准予以处罚。劳动行政主管部门并应当责令用人单位限期将其送回原居住地交其父母或者其他监护人，所需交通和食宿费用由用人单位承担。
未满周岁 · 「未满十六周岁」
-/
def check_6b6e6808be09_41 := younger 16
theorem rule_6b6e6808be09_41 (actual : Nat) : check_6b6e6808be09_41 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_6b6e6808be09_41 15, check_6b6e6808be09_41 16, check_6b6e6808be09_41 17) = (true, false, false) := by decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文
第八条　在中考、高考等特殊期间，市、县（市）区生态环境等噪声污染防治监督管理部门应当对可能产生噪声影响的时间和区域作出限制性规定，并提前七日向社会公告。
提前量 · 「提前七日」
-/
def check_c18dfeedc321_8 := leadDifference 7
theorem rule_c18dfeedc321_8 (actual : Nat) : check_c18dfeedc321_8 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_c18dfeedc321_8 6, check_c18dfeedc321_8 7, check_c18dfeedc321_8 8) = (-1, 0, 1) := by decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文
第十九条　噪声敏感建筑物集中区域内，不得在午间、夜间进行产生噪声污染的建筑施工作业，但抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外。
因特殊需要必须连续施工作业的，施工单位应当取得城乡建设、生态环境或者其他有关部门的证明，并提前两日公告附近居民。
经城市管理、公安机关交通管理部门批准，建筑施工工地在夜间进行渣土、泥浆等建筑垃圾装载、运输作业的，施工单位应当于施工前两日公告附近居民。
提前量 · 「提前两日」
-/
def check_c18dfeedc321_19 := leadDifference 2
theorem rule_c18dfeedc321_19 (actual : Nat) : check_c18dfeedc321_19 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_c18dfeedc321_19 1, check_c18dfeedc321_19 2, check_c18dfeedc321_19 3) = (-1, 0, 1) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第四十五条　取得选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证后未达到以下要求的，选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证自行失效：
（一）选址意见书自取得之日起满一年，建设工程未获得有关部门批准或者核准的；
（二）建设用地规划许可证自核发之日起满一年，建设单位未取得建设用地批准手续的；
（三）建设工程规划许可证自核发之日起一年内，建设项目未依法取得施工许可证的；
（四）建设单位或者个人自取得乡村建设规划许可证之日起满一年未申请办理用地审批手续或者开工建设的。
选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证确需延期的，应当在期限届满三十日前向发证机关提出申请，经批准可以延期一次，延期期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_17f0adbb0342_45 := ceilingMet 6
theorem rule_17f0adbb0342_45 (actual : Nat) : check_17f0adbb0342_45 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_17f0adbb0342_45 5, check_17f0adbb0342_45 6, check_17f0adbb0342_45 7) = (true, true, false) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第五十八条　城乡规划编制、设计、勘测单位有下列行为之一的，由城乡规划主管部门或者城市管理部门责令限期改正，分别处以合同约定的城乡规划编制费、建设工程设计或者测量费一倍以上二倍以下的罚款：
（一）未依法取得资质证书或者超越资质等级许可的范围承揽城乡规划编制工作、建设工程设计方案编制工作或者建设工程测量工作的；
（二）违反国家、省、市有关标准、规范、规定编制城乡规划、建设工程设计方案或者进行建设工程测量的；
（三）采取修改地形图和标注虚假尺寸等手段编制城乡规划、建设工程设计方案或者进行建设工程测量的；
（四）提供虚假城乡规划编制成果、建设工程设计方案或者建设工程测量成果的；
（五）违反规划条件编制建设工程设计方案的；
（六）设计图纸内容与标明的技术指标不符的。
上述行为情节严重的，由城乡规划主管部门或者城市管理部门责令停业整顿，提请原发证机关降低资质等级或者吊销其资质证书并记入不良信用档案、予以公示；造成损失的，依法承担相应赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_17f0adbb0342_58 := scaledBand 1 2
theorem rule_17f0adbb0342_58 (base paid : Nat) :
    check_17f0adbb0342_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_17f0adbb0342_58 101 100, check_17f0adbb0342_58 101 101, check_17f0adbb0342_58 101 202, check_17f0adbb0342_58 101 203, check_17f0adbb0342_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文
第十三条　城市各类建设项目，应当配套安排相应的绿化用地，其绿地率为：
（一）居住区不低于百分之四十。
（二）新建的城市主干道不低于百分之三十，次干道不低于百分之二十五；改建、扩建的主次干道不低于百分之二十。
（三）机关团体、文化娱乐、教育体育、卫生、科研院所等单位一般不低于百分之三十五。
（四）商业、金融、交通枢纽、市政公用设施等单位，一般不低于百分之二十；有大气、噪声污染的厂矿企业单位不低于百分之三十；产生有毒有害气体及污染的工厂，应当按照国家规定设立防护林带。
（五）铁路、高速公路、河道两侧及水工程周围应当按照国家规定配套建设防护林带。
属于旧城区改造的，绿地率一般不低于前款规定标准的五个百分点。
比例下限 · 「不低于百分之四十」
-/
def check_b01603cd0151_13 := fractionMin 40 100
theorem rule_b01603cd0151_13 (total part : Nat) :
    check_b01603cd0151_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_b01603cd0151_13 100 39, check_b01603cd0151_13 100 40, check_b01603cd0151_13 100 41, check_b01603cd0151_13 0 0, check_b01603cd0151_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文
第十六条　城市道路应当栽植行道树。行道树应当选择适宜的树种，主干道行道树胸径不得小于十二厘米，其他道路行道树胸径不得小于八厘米。人行道的乔木覆盖率不得低于百分之七十。
行道树栽植应当符合行车视线、行车净空和行人通行的要求。
道路红线外两侧零星空地，由道路建设单位同步实施绿化。
城市高压电线下适宜绿化的空地，应当按照规范要求实施绿化。
比例下限 · 「不得低于百分之七十」
-/
def check_b01603cd0151_16 := fractionMin 70 100
theorem rule_b01603cd0151_16 (total part : Nat) :
    check_b01603cd0151_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_b01603cd0151_16 100 69, check_b01603cd0151_16 100 70, check_b01603cd0151_16 100 71, check_b01603cd0151_16 0 0, check_b01603cd0151_16 100 101) =
    (false, true, true, false, false) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文
第十七条　绿化工程项目，乔木和灌木的覆盖率应当占绿地总面积的百分之七十以上，其中乔木覆盖率不得低于百分之五十。
比例下限 · 「不得低于百分之五十」
-/
def check_b01603cd0151_17 := fractionMin 50 100
theorem rule_b01603cd0151_17 (total part : Nat) :
    check_b01603cd0151_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_b01603cd0151_17 100 49, check_b01603cd0151_17 100 50, check_b01603cd0151_17 100 51, check_b01603cd0151_17 0 0, check_b01603cd0151_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文
第十七条　因特殊原因导致城市供水不足时，市城乡建设行政主管部门在报请市人民政府批准后，可以对部分用水单位采取限制供水措施，确保居民生活用水。采取限制供水措施时，应当提前五日发出通告。
提前量 · 「提前五日」
-/
def check_218386b4a27e_17 := leadDifference 5
theorem rule_218386b4a27e_17 (actual : Nat) : check_218386b4a27e_17 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_218386b4a27e_17 4, check_218386b4a27e_17 5, check_218386b4a27e_17 6) = (-1, 0, 1) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文
第二十条　建设工程施工需要临时使用基本农田的，应当报市、县土地行政主管部门批准，并依法支付临时用地补偿费。临时占用基本农田不足半年的，按半年予以补偿；超过半年不足一年的，按一年予以补偿；超过一年不足两年的，按两年予以补偿。基本农田年补偿金额按照其前三年平均年产值计算。
临时使用土地期限不得超过两年。临时用地者应当自临时用地期满之日起六个月内恢复种植条件。恢复种植条件期间应当按照前款规定予以补偿。
数量上限 · 「不得超过两年」
-/
def check_3f953737490f_20 := ceilingMet 2
theorem rule_3f953737490f_20 (actual : Nat) : check_3f953737490f_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_3f953737490f_20 1, check_3f953737490f_20 2, check_3f953737490f_20 3) = (true, true, false) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文
第三十三条　未经批准或者采取欺骗手段骗取批准，非法占用基本农田的，由县级以上土地行政主管部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的建筑物和其他设施，恢复土地原状，可以处非法占用土地每平方米30元以下的罚款。
超过批准数量占用基本农田的，超出的部分按前款规定予以处罚。
罚款上限 · 「30元以下的罚款」
-/
def check_3f953737490f_33 := ceilingMet 3000
theorem rule_3f953737490f_33 (actual : Nat) : check_3f953737490f_33 actual = true ↔ actual - 3000 = 0 :=
  ceiling_excess 3000 actual
example : (check_3f953737490f_33 2999, check_3f953737490f_33 3000, check_3f953737490f_33 3001) = (true, true, false) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文
第三十六条　违反本条例第十六条的规定，在基本农田保护区内建窑、建房、建坟、挖砂、采石、取土和堆放固体废弃物，毁坏种植条件的，由县级以上土地行政主管部门责令限期纠正、治理，处占用基本农田耕地开垦费一倍以上两倍以下的罚款。
倍数罚款 · 「一倍以上两倍以下的罚款」
-/
def check_3f953737490f_36 := scaledBand 1 2
theorem rule_3f953737490f_36 (base paid : Nat) :
    check_3f953737490f_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_3f953737490f_36 101 100, check_3f953737490f_36 101 101, check_3f953737490f_36 101 202, check_3f953737490f_36 101 203, check_3f953737490f_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文
第三十七条　破坏或擅自改变基本农田保护区标志的，由县级以上土地或农业行政主管部门责令恢复原状，可以处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_3f953737490f_37 := ceilingMet 100000
theorem rule_3f953737490f_37 (actual : Nat) : check_3f953737490f_37 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_3f953737490f_37 99999, check_3f953737490f_37 100000, check_3f953737490f_37 100001) = (true, true, false) := by decide

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文
第二十五条　违反本条例第十条规定的，责令停止违法行为,限期拆除违法建筑、清除障碍或者采取其他补救措施;逾期不拆除、不清障的,强行拆除、清障,所需费用由违法单位或者个人承担,并处以五万元以下的罚款;有违法所得的,没收违法所得。
罚款上限 · 「五万元以下的罚款」
-/
def check_5f508ca6ec35_25 := ceilingMet 5000000
theorem rule_5f508ca6ec35_25 (actual : Nat) : check_5f508ca6ec35_25 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_5f508ca6ec35_25 4999999, check_5f508ca6ec35_25 5000000, check_5f508ca6ec35_25 5000001) = (true, true, false) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文
第二十六条　修建道路以及停电、停水、切断通信线路有可能影响消防救援机构灭火救援的，有关单位应当提前二十四小时通知消防救援机构。
提前量 · 「提前二十四小时」
-/
def check_d236f17a97c9_26 := leadDifference 24
theorem rule_d236f17a97c9_26 (actual : Nat) : check_d236f17a97c9_26 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_d236f17a97c9_26 23, check_d236f17a97c9_26 24, check_d236f17a97c9_26 25) = (-1, 0, 1) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文
第三十条　建筑消防设施应当每年至少进行一次全面检测，确保完好有效，检测记录应当完整准确并存档；按照国家规定设有消防控制室的，实行二十四小时值班制度，每班不少于两人，并持证上岗。
数量下限 · 「不少于两人」
-/
def check_d236f17a97c9_30 := floorMet 2
theorem rule_d236f17a97c9_30 (actual : Nat) : check_d236f17a97c9_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d236f17a97c9_30 1, check_d236f17a97c9_30 2, check_d236f17a97c9_30 3) = (false, true, true) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文
第五十五条　违反本条例第三十四条第二款规定，在不具备安全条件的建筑物地下空间内使用或者存储液化石油气的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处以十万元以下的罚款，对个人可以处以一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「十万元以下的罚款」
-/
def check_d236f17a97c9_55 := ceilingMet 10000000
theorem rule_d236f17a97c9_55 (actual : Nat) : check_d236f17a97c9_55 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_d236f17a97c9_55 9999999, check_d236f17a97c9_55 10000000, check_d236f17a97c9_55 10000001) = (true, true, false) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文
第五十六条　违反本条例第五十一条第三款规定，未经消防救援机构同意进入火灾现场、移动火灾现场物品、清理灾后现场的，由消防救援机构责令停止违法行为，并处以五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_d236f17a97c9_56 := ceilingMet 50000
theorem rule_d236f17a97c9_56 (actual : Nat) : check_d236f17a97c9_56 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_d236f17a97c9_56 49999, check_d236f17a97c9_56 50000, check_d236f17a97c9_56 50001) = (true, true, false) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文
第十九条　管道燃气经营企业除遵守本条例第十八条规定外，还应当遵守下列规定：
（一）与用户签订供用气合同，建立用户档案；
（二）除突发事件外，因停气、降压作业而影响用户用气的，应当将停气、降压作业起止时间和影响范围提前四十八小时通知用户并公告；有关作业结束后应当及时恢复供气，并提前通知用户；
（三）按照有关规定对燃气设施进行定期检修维护，保证管道畅通；
（四）建立燃气管道巡查制度，配备专业人员对燃气管道进行日常巡查，发现危及管道安全的情形，应当及时消除；
（五）对老旧燃气管道定期开展评估，并将评估结果作为改造升级的依据；
（六）法律、法规规定的其他事项。
提前量 · 「提前四十八小时」
-/
def check_4025f028eb97_19 := leadDifference 48
theorem rule_4025f028eb97_19 (actual : Nat) : check_4025f028eb97_19 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_4025f028eb97_19 47, check_4025f028eb97_19 48, check_4025f028eb97_19 49) = (-1, 0, 1) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文
第二十条　瓶装液化石油气经营企业除遵守本条例第十八条规定外，还应当遵守下列规定：
（一）与用户签订供用气合同，建立用户档案；
（二）实行实名制销售和配送经营；
（三）开展配送业务的车辆，应当符合危险货物运输车辆有关规定和国家有关技术标准；
（四）配送车辆应当设置统一的瓶装液化石油气经营企业标识，并应当悬挂或者喷涂符合国家标准要求的警示标志；
（五）配送车辆应当安装卫星定位装置，并确保正常使用；
（六）在配送服务时期对用户存放和使用燃气的安全条件进行检查维护，且每年不得少于一次；
（七）瓶装液化石油气在充装、配送、使用等环节的信息，能够通过电子标签进行识别和追溯；
（八）瓶装液化石油气的充装净含量和残液量符合国家标准；
（九）不得在室外经销瓶装液化石油气；
（十）不得向超过检验期限或者检验不合格的钢瓶充装液化石油气；
（十一）钢瓶之间不得倒灌液化石油气；
（十二）不得使用槽车、贮罐直接向钢瓶灌装液化石油气；
（十三）法律、法规规定的其他事项。
瓶装液化石油气充装单位不得将移动式压力容器内的气体直接对气瓶进行倒装或者将气瓶内的气体直接对其他气瓶进行倒装。
数量下限 · 「不得少于一次」
-/
def check_4025f028eb97_20 := floorMet 1
theorem rule_4025f028eb97_20 (actual : Nat) : check_4025f028eb97_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4025f028eb97_20 0, check_4025f028eb97_20 1, check_4025f028eb97_20 2) = (false, true, true) := by decide

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文
第二十九条　违反本条例规定，进行未经批准的统计调查，擅自制发统计调查表，擅自公布统计资料的，由统计行政主管部门给予通报批评并限期改正；利用统计调查损害社会公共利益或者进行欺诈活动的，由统计行政主管部门责令改正，没收违法所得，并可处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以三万元以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_5a98621ecafb_29 := scaledBand 1 3
theorem rule_5a98621ecafb_29 (base paid : Nat) :
    check_5a98621ecafb_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5a98621ecafb_29 101 100, check_5a98621ecafb_29 101 101, check_5a98621ecafb_29 101 303, check_5a98621ecafb_29 101 304, check_5a98621ecafb_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文
第五十三条　违反本条例第十四条第一款第一项、第二项规定，擅自改变机动车已登记的结构、构造的，处以五百元以下罚款；擅自改变非机动车已登记的结构、构造，改动、拆除电动自行车限速装置，或者对人力三轮车、自行车加装动力装置的，处以五十元罚款。有上述行为的，由公安机关交通管理部门责令立即改正，并可以扣留车辆至违法状态消除。
违反本条例第十四条第一款第三项、第四项规定，伪造、变造或者使用伪造、变造以及使用其他非机动车、非标准车的号牌、非机动车登记证、临时通行标志或者临时通行证的，由公安机关交通管理部门予以收缴，并对非机动车的违法行为处以五十元罚款，对非标准车的违法行为处以二百元罚款。
违反本条例第十四条第一款第五项、第六项规定，驾驶设置有电子广告装置或者其他影响安全驾驶标识的机动车在道路上行驶、加装射灯的，由公安机关交通管理部门责令改正，并处以二百元罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_c8b59d605363_53 := ceilingMet 50000
theorem rule_c8b59d605363_53 (actual : Nat) : check_c8b59d605363_53 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_c8b59d605363_53 49999, check_c8b59d605363_53 50000, check_c8b59d605363_53 50001) = (true, true, false) := by decide

end LocalLaw.Supplement
