import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文
第十一条　违反本规定第八条第二款规定，在会仙湿地公园内从事水上游览经营活动的载客工具，不按照规定的游览路线、时间和停靠点游览、停靠的，由湿地公园管理机构责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181862ee02d01863a5b59533c3a := inBand 10000 50000
theorem rule_ff808181862ee02d01863a5b59533c3a (fen : Nat) :
    fine_ff808181862ee02d01863a5b59533c3a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181862ee02d01863a5b59533c3a 9999, fine_ff808181862ee02d01863a5b59533c3a 10000, fine_ff808181862ee02d01863a5b59533c3a 50000, fine_ff808181862ee02d01863a5b59533c3a 50001) =
    (false, true, true, false) := by decide

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文
第十条　养犬人应当履行犬只定期免疫接种狂犬病疫苗义务，对犬只实施免疫接种。养犬人自养犬之日起十五日内或者犬只自出生满九十日应当接受狂犬病免疫接种。狂犬病免疫按照疫苗免疫程序进行。
鼓励养犬人投保犬只责任保险。
期限余量 · 「自养犬之日起十五日内」
-/
def left_ff808181813cacea01814820aac43a6e := remaining .day 15
theorem rule_ff808181813cacea01814820aac43a6e (used : Nat) :
    (∃ r : Int, left_ff808181813cacea01814820aac43a6e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181813cacea01814820aac43a6e .day 14, left_ff808181813cacea01814820aac43a6e .day 15, left_ff808181813cacea01814820aac43a6e .day 16, left_ff808181813cacea01814820aac43a6e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文
第二十九条　违反本条例第十五条第二款规定，在落水洞、脚洞自建提水设施的，在桂林喀斯特世界自然遗产地内的由桂林喀斯特世界自然遗产地管理机构责令停止违法行为，没收提水设施和违法所得，并可以处二千元以上二万元以下罚款；在其他喀斯特景观资源保护区的由自然资源行政主管部门责令停止违法行为，没收提水设施和违法所得，并可以处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081817ddb1774017df0fb7bfe2a92 := inBand 200000 2000000
theorem rule_ff8081817ddb1774017df0fb7bfe2a92 (fen : Nat) :
    fine_ff8081817ddb1774017df0fb7bfe2a92 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081817ddb1774017df0fb7bfe2a92 199999, fine_ff8081817ddb1774017df0fb7bfe2a92 200000, fine_ff8081817ddb1774017df0fb7bfe2a92 2000000, fine_ff8081817ddb1774017df0fb7bfe2a92 2000001) =
    (false, true, true, false) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文
第四十八条　市人民代表大会及其常务委员会通过的地方性法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准地方性法规的具体工作，由常务委员会法制工作委员会负责办理。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff80818199e72c4f019a2563fe3c7502 := remaining .day 30
theorem rule_ff80818199e72c4f019a2563fe3c7502 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a2563fe3c7502 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72c4f019a2563fe3c7502 .day 29, left_ff80818199e72c4f019a2563fe3c7502 .day 30, left_ff80818199e72c4f019a2563fe3c7502 .day 31, left_ff80818199e72c4f019a2563fe3c7502 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文
第二十三条　房屋所有权人、管理人、使用人违反本条例第十二条的规定，擅自改变房屋使用性质的，由城乡规划主管部门责令其限期改正，恢复原用途；逾期不改正的，可以处每日每平方米十元以上一百元以下的罚款，直至改正为止。
罚款区间 · 「十元以上一百元以下的罚款」
-/
def fine_ff808081752b7d430176abf1c6033687 := inBand 1000 10000
theorem rule_ff808081752b7d430176abf1c6033687 (fen : Nat) :
    fine_ff808081752b7d430176abf1c6033687 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 9000 :=
  offset_iff 1000 10000 fen (by decide)
example : (fine_ff808081752b7d430176abf1c6033687 999, fine_ff808081752b7d430176abf1c6033687 1000, fine_ff808081752b7d430176abf1c6033687 10000, fine_ff808081752b7d430176abf1c6033687 10001) =
    (false, true, true, false) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文
第五十二条　违反本条例第三十条规定，未及时清理宠物粪便的，由市容环境卫生行政主管部门责令改正，处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_2c90e5bb6200722a01638aad0ce04bde := inBand 2000 20000
theorem rule_2c90e5bb6200722a01638aad0ce04bde (fen : Nat) :
    fine_2c90e5bb6200722a01638aad0ce04bde fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_2c90e5bb6200722a01638aad0ce04bde 1999, fine_2c90e5bb6200722a01638aad0ce04bde 2000, fine_2c90e5bb6200722a01638aad0ce04bde 20000, fine_2c90e5bb6200722a01638aad0ce04bde 20001) =
    (false, true, true, false) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文
第三十七条　违反本条例第二十六条规定，损害城市绿化的，由城市绿化行政主管部门责令停止侵害，处二百元以上二千元以下罚款。造成损失的，应当承担赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80818179b2b3250179d0f2f5a41e3c := inBand 20000 200000
theorem rule_ff80818179b2b3250179d0f2f5a41e3c (fen : Nat) :
    fine_ff80818179b2b3250179d0f2f5a41e3c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818179b2b3250179d0f2f5a41e3c 19999, fine_ff80818179b2b3250179d0f2f5a41e3c 20000, fine_ff80818179b2b3250179d0f2f5a41e3c 200000, fine_ff80818179b2b3250179d0f2f5a41e3c 200001) =
    (false, true, true, false) := by decide

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文
第四十一条　违反本条例第二十三条规定，景区景点经营者实施影响旅游者游览体验行为的，由旅游主管部门责令改正，处二千元以上二万元以下罚款；情节严重的，并可以责令停业整顿一个月至三个月。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80818199e72d6e019a255263835e17 := inBand 200000 2000000
theorem rule_ff80818199e72d6e019a255263835e17 (fen : Nat) :
    fine_ff80818199e72d6e019a255263835e17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818199e72d6e019a255263835e17 199999, fine_ff80818199e72d6e019a255263835e17 200000, fine_ff80818199e72d6e019a255263835e17 2000000, fine_ff80818199e72d6e019a255263835e17 2000001) =
    (false, true, true, false) := by decide

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文
第十一条　机动车所有人或者非道路移动机械所有人、使用人对排放检验机构的检验结果有异议的，可以在收到检验报告之日起五个工作日内向所在地生态环境主管部门申请复核，生态环境主管部门应当自收到申请复核之日起十五个工作日内会同相关部门对检验是否符合国家和自治区规定的排放检验技术规范进行调查处理并予以答复。
期限余量 · 「自收到申请复核之日起十五个工作日内」
-/
def left_ff808081752b7d430175d0ad846306e1 := remaining .workday 15
theorem rule_ff808081752b7d430175d0ad846306e1 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430175d0ad846306e1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808081752b7d430175d0ad846306e1 .workday 14, left_ff808081752b7d430175d0ad846306e1 .workday 15, left_ff808081752b7d430175d0ad846306e1 .workday 16, left_ff808081752b7d430175d0ad846306e1 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文
第十条　违反第八条第一款第一项规定，搭建影响自然景观的平台等设施的，由漓江风景名胜区管理机构责令停止违法行为、限期恢复原状，并处二百元以上二千元以下罚款。
违反第八条第一款第二项规定，驾驶、停放机动车的，由水行政主管部门或者漓江风景名胜区管理机构责令停止违法行为，给予警告，可以并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181927f127601943ed0a7515e4d := inBand 10000 100000
theorem rule_ff808181927f127601943ed0a7515e4d (fen : Nat) :
    fine_ff808181927f127601943ed0a7515e4d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181927f127601943ed0a7515e4d 9999, fine_ff808181927f127601943ed0a7515e4d 10000, fine_ff808181927f127601943ed0a7515e4d 100000, fine_ff808181927f127601943ed0a7515e4d 100001) =
    (false, true, true, false) := by decide

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文
第二十九条　违反本条例第十五条第五项规定，擅自移动或者破坏界桩、提示和安全警示等标识标牌的，由漓江风景名胜区管理机构责令恢复原状或者采取其他补救措施，可以处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff80808172b5fee80172faaffc241d6b := inBand 100000 300000
theorem rule_ff80808172b5fee80172faaffc241d6b (fen : Nat) :
    fine_ff80808172b5fee80172faaffc241d6b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff80808172b5fee80172faaffc241d6b 99999, fine_ff80808172b5fee80172faaffc241d6b 100000, fine_ff80808172b5fee80172faaffc241d6b 300000, fine_ff80808172b5fee80172faaffc241d6b 300001) =
    (false, true, true, false) := by decide

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文
第三十七条　违反本条例第二十八条第一款规定，擅自对灵渠建设控制地带内的山体进行爆破，尚不构成犯罪的，由文物行政主管部门责令改正；造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081817ddb134a017df0ee84ab2cfe := inBand 5000000 50000000
theorem rule_ff8081817ddb134a017df0ee84ab2cfe (fen : Nat) :
    fine_ff8081817ddb134a017df0ee84ab2cfe fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817ddb134a017df0ee84ab2cfe 4999999, fine_ff8081817ddb134a017df0ee84ab2cfe 5000000, fine_ff8081817ddb134a017df0ee84ab2cfe 50000000, fine_ff8081817ddb134a017df0ee84ab2cfe 50000001) =
    (false, true, true, false) := by decide

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文
第三十九条　有下列行为之一的，由石刻所在地的市、县级人民政府文物行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下罚款：
（一）违反本条例第十二条规定，擅自在保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；
（二）违反本条例第十三条规定，在建设控制地带内进行建设工程，其工程设计方案未经文物行政主管部门同意及城乡建设规划主管部门批准，对石刻及周边环境的历史风貌造成破坏的。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_4028abcc6127779301612824f4e2674c := inBand 5000000 50000000
theorem rule_4028abcc6127779301612824f4e2674c (fen : Nat) :
    fine_4028abcc6127779301612824f4e2674c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_4028abcc6127779301612824f4e2674c 4999999, fine_4028abcc6127779301612824f4e2674c 5000000, fine_4028abcc6127779301612824f4e2674c 50000000, fine_4028abcc6127779301612824f4e2674c 50000001) =
    (false, true, true, false) := by decide

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文
第十九条　违反本条例第八条第一项规定，运输建筑垃圾单位、出售预拌混凝土单位为没有建设工程规划许可证或者乡村建设规划许可证的建设项目提供服务的，由城乡规划主管部门处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff80808172b5f6e30172cc47e2540d05 := inBand 500000 3000000
theorem rule_ff80808172b5f6e30172cc47e2540d05 (fen : Nat) :
    fine_ff80808172b5f6e30172cc47e2540d05 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff80808172b5f6e30172cc47e2540d05 499999, fine_ff80808172b5f6e30172cc47e2540d05 500000, fine_ff80808172b5f6e30172cc47e2540d05 3000000, fine_ff80808172b5f6e30172cc47e2540d05 3000001) =
    (false, true, true, false) := by decide

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文
第十八条　违反本条例第十三条规定，在禁止燃放烟花爆竹的区域或者地点为他人提供烟花爆竹燃放服务的，由公安机关责令改正，对提供燃放服务者处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_2c90e5bb6a291f86016ade63ace70ed1 := inBand 50000 200000
theorem rule_2c90e5bb6a291f86016ade63ace70ed1 (fen : Nat) :
    fine_2c90e5bb6a291f86016ade63ace70ed1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_2c90e5bb6a291f86016ade63ace70ed1 49999, fine_2c90e5bb6a291f86016ade63ace70ed1 50000, fine_2c90e5bb6a291f86016ade63ace70ed1 200000, fine_2c90e5bb6a291f86016ade63ace70ed1 200001) =
    (false, true, true, false) := by decide

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文
第十六条　违反本规定第十条第一项规定，在青狮潭水库饮用水水源一级保护区内驶入、停靠与水质监测和保护、防汛、抢险救灾或者水利工程管理需要无关的船舶、快艇、橡皮艇、冲锋舟、排筏等水上交通运输工具的，由库区管理机构责令驶离并给予警告；拒不驶离的，处二千元以上二万元以下罚款。
违反本规定第十条第二项规定，在青狮潭水库饮用水水源一级保护区内组织进行捕捞的，由渔业行政主管部门没收渔获物和违法所得，并处三万元以上十万元以下罚款。个人在青狮潭饮用水水源一级保护区内捕捞的，由渔业行政主管部门没收渔获物和违法所得，可以处一千元以下的罚款。
违反本规定第十条第三项和第四项规定，在青狮潭水库饮用水水源二级保护区内使用放网或者建造渔床、"迷魂阵"等切断鱼、虾、蟹洄游通道的方式进行捕捞的，在青狮潭水库饮用水水源二级保护区内擅自使用灯光诱捕、拖网等方法进行捕捞的，由渔业行政主管部门没收渔获物和违法所得，并处二千元以上一万元以下罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
违反本规定第十条第五项规定，在水库消落区种植农作物的，由库区管理机构责令停止违法行为，恢复原状；拒不改正的，没收违法所得，按照种植面积，可以对个人处每平方米二元以下罚款、对单位处每平方米十元以下罚款。
违反本规定第十条第六项规定，在水库消落区驶入车辆、野炊、露营的，由库区管理机构责令停止违法行为；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff808181862ee2eb01863ab490ce55d7 := inBand 3000000 10000000
theorem rule_ff808181862ee2eb01863ab490ce55d7 (fen : Nat) :
    fine_ff808181862ee2eb01863ab490ce55d7 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181862ee2eb01863ab490ce55d7 2999999, fine_ff808181862ee2eb01863ab490ce55d7 3000000, fine_ff808181862ee2eb01863ab490ce55d7 10000000, fine_ff808181862ee2eb01863ab490ce55d7 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
