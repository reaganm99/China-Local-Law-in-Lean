import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文
第五十一条　违反本条例第二十五条第二款规定，超出资质许可范围，从事水晶检验检测活动的，由市场监督管理部门责令限期改正，没收违法所得，并处一万元以上十万元以下罚款；情节严重的，由发证机关吊销资质许可证。
违反本条例第二十五条第三款规定，未取得资质许可，擅自从事水晶检验检测活动的，由市场监督管理部门责令限期改正，没收违法所得，并处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819b697220019b7366edf40b65 := inBand 1000000 10000000
theorem rule_ff8081819b697220019b7366edf40b65 (fen : Nat) :
    fine_ff8081819b697220019b7366edf40b65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819b697220019b7366edf40b65 999999, fine_ff8081819b697220019b7366edf40b65 1000000, fine_ff8081819b697220019b7366edf40b65 10000000, fine_ff8081819b697220019b7366edf40b65 10000001) =
    (false, true, true, false) := by decide

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文
第二十八条　违反本条例第二十一条第二项规定，在公共区域打场晒粮、晾晒物品，或者乱堆粪便、柴草、杂物的，由乡（镇）人民政府责令限期改正；逾期拒不改正的，对单位处一百元以上一千元以下罚款，对个人处二十元以上一百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8080816fbc57c1016fc0f07b62064c := inBand 10000 100000
theorem rule_ff8080816fbc57c1016fc0f07b62064c (fen : Nat) :
    fine_ff8080816fbc57c1016fc0f07b62064c fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8080816fbc57c1016fc0f07b62064c 9999, fine_ff8080816fbc57c1016fc0f07b62064c 10000, fine_ff8080816fbc57c1016fc0f07b62064c 100000, fine_ff8080816fbc57c1016fc0f07b62064c 100001) =
    (false, true, true, false) := by decide

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文
第二十四条　优化市场主体登记办理流程，除依法需要实质审查、前置许可或者涉及金融许可外，开办企业应当在一个工作日内办结。对非关键性申请材料存在错漏但已承诺按期补正的，登记机关可以容缺登记。
推进“一业一证”改革，实施将一个行业多个许可证加载到一张载明相关行政许可信息的行业综合执业证制度，实现准入后“一证准营”。市场主体需要单项许可证的，有关部门应当予以提供。
实施跨县（区）“一照多址”改革，属于同一县（区）登记机关管辖的，可以在营业执照上加载新设立住所（经营场所）的地址，免于分支机构登记。
期限余量 · 「一个工作日内」
-/
def left_ff808181927f0e7b01967bdc0bdc4c6e := remaining .workday 1
theorem rule_ff808181927f0e7b01967bdc0bdc4c6e (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01967bdc0bdc4c6e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f0e7b01967bdc0bdc4c6e .workday 0, left_ff808181927f0e7b01967bdc0bdc4c6e .workday 1, left_ff808181927f0e7b01967bdc0bdc4c6e .workday 2, left_ff808181927f0e7b01967bdc0bdc4c6e .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第十二条　本市实行养犬登记制度。养犬人应当自取得犬只狂犬病免疫证明之日起十日内，向公安机关申请办理养犬登记。
本条例施行前已经饲养的犬只，养犬人应当持犬只狂犬病免疫证明，在本条例施行后三十日内办理养犬登记。
期限余量 · 「自取得犬只狂犬病免疫证明之日起十日内」
-/
def left_ff808181927f12760192b31b0c51193b := remaining .day 10
theorem rule_ff808181927f12760192b31b0c51193b (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192b31b0c51193b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f12760192b31b0c51193b .day 9, left_ff808181927f12760192b31b0c51193b .day 10, left_ff808181927f12760192b31b0c51193b .day 11, left_ff808181927f12760192b31b0c51193b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文
第五十九条　养老机构违反本条例第三十二条规定，配备专业技术人员的执业资格不符合规定，或者歧视、侮辱、虐待、遗弃老年人的，由民政行政主管部门责令改正，给予警告；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80808176d5cbce0176d68c996c0279 := inBand 1000000 3000000
theorem rule_ff80808176d5cbce0176d68c996c0279 (fen : Nat) :
    fine_ff80808176d5cbce0176d68c996c0279 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808176d5cbce0176d68c996c0279 999999, fine_ff80808176d5cbce0176d68c996c0279 1000000, fine_ff80808176d5cbce0176d68c996c0279 3000000, fine_ff80808176d5cbce0176d68c996c0279 3000001) =
    (false, true, true, false) := by decide

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文
第二十八条　违反本条例第二十一条第七项规定，场内经营者拒绝在指定的地点或者区域从事经营活动的，由市场监督管理部门责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081817a9a330e017a9da764c00bca := inBand 10000 50000
theorem rule_ff8081817a9a330e017a9da764c00bca (fen : Nat) :
    fine_ff8081817a9a330e017a9da764c00bca fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817a9a330e017a9da764c00bca 9999, fine_ff8081817a9a330e017a9da764c00bca 10000, fine_ff8081817a9a330e017a9da764c00bca 50000, fine_ff8081817a9a330e017a9da764c00bca 50001) =
    (false, true, true, false) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文
第六十四条　地方性法规自市人民代表大会或者常务委员会会议审议通过之日起十五日内报请省人民代表大会常务委员会批准。
期限余量 · 「自市人民代表大会或者常务委员会会议审议通过之日起十五日内」
-/
def left_ff8081818f19d70e018f61d209345a2b := remaining .day 15
theorem rule_ff8081818f19d70e018f61d209345a2b (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f61d209345a2b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d70e018f61d209345a2b .day 14, left_ff8081818f19d70e018f61d209345a2b .day 15, left_ff8081818f19d70e018f61d209345a2b .day 16, left_ff8081818f19d70e018f61d209345a2b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文
第四十六条　违反本条例第二十五条第一款规定，擅自超出门窗、外墙进行店外占道经营、作业或者展示商品的，由市容环卫管理部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819ff54a6401a08510fe8011db := inBand 10000 100000
theorem rule_ff8081819ff54a6401a08510fe8011db (fen : Nat) :
    fine_ff8081819ff54a6401a08510fe8011db fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a08510fe8011db 9999, fine_ff8081819ff54a6401a08510fe8011db 10000, fine_ff8081819ff54a6401a08510fe8011db 100000, fine_ff8081819ff54a6401a08510fe8011db 100001) =
    (false, true, true, false) := by decide

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文
第三十七条　违反本条例第十一条第七项规定，电动自行车驾驶人员、乘坐人员未按照规定佩戴安全头盔的，由公安机关交通管理部门处以警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff80818182ee3a4d0182f192fc1e0626 := inBand 2000 5000
theorem rule_ff80818182ee3a4d0182f192fc1e0626 (fen : Nat) :
    fine_ff80818182ee3a4d0182f192fc1e0626 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff80818182ee3a4d0182f192fc1e0626 1999, fine_ff80818182ee3a4d0182f192fc1e0626 2000, fine_ff80818182ee3a4d0182f192fc1e0626 5000, fine_ff80818182ee3a4d0182f192fc1e0626 5001) =
    (false, true, true, false) := by decide

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文
第五十一条　旅游经营者违反本条例第三十六条第一项规定，在景区、机场、车站、码头等公共场所及其周边强拉硬拽或者以尾随、阻拦、反复纠缠等方式招揽旅游者乘车、住宿或者推销其他服务项目，构成违反治安管理行为的，由公安机关依法予以处罚。
旅游经营者违反本条例第三十六条第三项规定，无正当理由拒绝预订客房的旅游者入住或者随意提高客房价格的，由市场监督管理部门责令改正，没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808081752b7d430175df9739ae11d8 := inBand 100000 500000
theorem rule_ff808081752b7d430175df9739ae11d8 (fen : Nat) :
    fine_ff808081752b7d430175df9739ae11d8 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808081752b7d430175df9739ae11d8 99999, fine_ff808081752b7d430175df9739ae11d8 100000, fine_ff808081752b7d430175df9739ae11d8 500000, fine_ff808081752b7d430175df9739ae11d8 500001) =
    (false, true, true, false) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文
第二十八条　市、县（区）海洋行政主管部门及其执法人员在履行监督检查职责时，有权采取下列措施：
（一）进入无居民海岛进行现场检查或者勘查；
（二）要求被检查单位或者个人提供与海岛利用有关的文件和资料；
（三）要求被检查单位或者个人就海岛利用的有关问题作出说明。
市、县（区）海洋行政主管部门在监督检查中，发现违法行为应当由其他部门依法处理的，应当及时移送有关部门处理。因特殊困难不能及时移送的，应当自执法人员抵岸之日起五日内完成移送工作。
期限余量 · 「自执法人员抵岸之日起五日内」
-/
def left_2c90e5ba6a291d8f016cad1f8b444221 := remaining .day 5
theorem rule_2c90e5ba6a291d8f016cad1f8b444221 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016cad1f8b444221 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_2c90e5ba6a291d8f016cad1f8b444221 .day 4, left_2c90e5ba6a291d8f016cad1f8b444221 .day 5, left_2c90e5ba6a291d8f016cad1f8b444221 .day 6, left_2c90e5ba6a291d8f016cad1f8b444221 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文
第三十八条　违反本条例第二十六条规定设置排污口的，由环境保护行政主管部门责令关闭，并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0167dff9fb1943cc := inBand 2000000 10000000
theorem rule_2c90e5bb65c68cfd0167dff9fb1943cc (fen : Nat) :
    fine_2c90e5bb65c68cfd0167dff9fb1943cc fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167dff9fb1943cc 1999999, fine_2c90e5bb65c68cfd0167dff9fb1943cc 2000000, fine_2c90e5bb65c68cfd0167dff9fb1943cc 10000000, fine_2c90e5bb65c68cfd0167dff9fb1943cc 10000001) =
    (false, true, true, false) := by decide

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文
第四十四条　出租人违反本条例第二十二条第二款规定，未设置具有联动响应功能的逃生警报装置的，由消防救援机构责令限期改正；逾期不改正的，对出租人处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f0e7b01941b869f206874 := inBand 100000 500000
theorem rule_ff808181927f0e7b01941b869f206874 (fen : Nat) :
    fine_ff808181927f0e7b01941b869f206874 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f0e7b01941b869f206874 99999, fine_ff808181927f0e7b01941b869f206874 100000, fine_ff808181927f0e7b01941b869f206874 500000, fine_ff808181927f0e7b01941b869f206874 500001) =
    (false, true, true, false) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文
第四十一条　违反本条例第二十五条第二款、第二十七条第一款规定，擅自占用或者改变滨海湿地用途的，由有关主管部门责令限期恢复原状，处以非法占用或者改变用途湿地每平方米一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_4028abcc612777930161282b389e6e2f := inBand 10000 20000
theorem rule_4028abcc612777930161282b389e6e2f (fen : Nat) :
    fine_4028abcc612777930161282b389e6e2f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_4028abcc612777930161282b389e6e2f 9999, fine_4028abcc612777930161282b389e6e2f 10000, fine_4028abcc612777930161282b389e6e2f 20000, fine_4028abcc612777930161282b389e6e2f 20001) =
    (false, true, true, false) := by decide

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文
第三十六条　有下列行为之一的，由市、县（区）卫生健康部门予以取缔，没收违法所得，可以并处一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）血站、医疗机构出售无偿献血的血液的；
（三）非法组织他人出卖血液的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b01941b8171356847 := inBand 1000000 10000000
theorem rule_ff808181927f0e7b01941b8171356847 (fen : Nat) :
    fine_ff808181927f0e7b01941b8171356847 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b01941b8171356847 999999, fine_ff808181927f0e7b01941b8171356847 1000000, fine_ff808181927f0e7b01941b8171356847 10000000, fine_ff808181927f0e7b01941b8171356847 10000001) =
    (false, true, true, false) := by decide

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文
第四十条　管理责任人违反本条例第十八条第一款第二项规定，未规范设置分类投放点，配置分类收集容器的，由环境卫生主管部门责令改正；拒不改正的，处以一千元以上一万元以下罚款。
管理责任人违反本条例第十八条第一款第四项规定，将已分类的生活垃圾混合归集的，由环境卫生主管部门责令改正；拒不改正的，处以一千元以上一万元以下罚款。
管理责任人违反本条例第十八条第一款第六项规定，将已分类的生活垃圾移交给无相应条件的单位收集、运输的，由环境卫生主管部门责令改正；拒不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a0851184c811e7 := inBand 200000 2000000
theorem rule_ff8081819ff54a6401a0851184c811e7 (fen : Nat) :
    fine_ff8081819ff54a6401a0851184c811e7 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0851184c811e7 199999, fine_ff8081819ff54a6401a0851184c811e7 200000, fine_ff8081819ff54a6401a0851184c811e7 2000000, fine_ff8081819ff54a6401a0851184c811e7 2000001) =
    (false, true, true, false) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第二十五条　电梯检验、检测机构应当在收到检验、检测申请后五个工作日内，与申请人约定现场检验、检测时间，按期实施检验、检测，并在检验、检测工作完成后十个工作日内出具检验、检测报告。
电梯经检验、检测不符合安全技术规范要求的，应当出具检验、检测意见通知书，提出整改项目和整改期限；逾期未整改的，自整改期限届满之日起七个工作日内出具检验、检测不合格报告，并书面报告特种设备安全监督管理部门。
电梯检验、检测机构应当在检验、检测报告完成后五个工作日内，将相关信息录入电梯安全监督信息化管理系统，并保证检验、检测数据真实有效。
期限余量 · 「自整改期限届满之日起七个工作日内」
-/
def left_ff80808172b5fee80172f902c17f1c67 := remaining .workday 7
theorem rule_ff80808172b5fee80172f902c17f1c67 (used : Nat) :
    (∃ r : Int, left_ff80808172b5fee80172f902c17f1c67 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808172b5fee80172f902c17f1c67 .workday 6, left_ff80808172b5fee80172f902c17f1c67 .workday 7, left_ff80808172b5fee80172f902c17f1c67 .workday 8, left_ff80808172b5fee80172f902c17f1c67 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文
第二十三条　违反本条例第二十条规定，在核定公布为文物保护单位的石刻保护范围内的下列行为，按照下列规定予以处罚：
（一）损毁、移动、破坏视频监控、管线等石刻保护设备、设施的，由文物行政主管部门给予警告，可以并处一千元以下罚款；
（二）燃放烟花爆竹、焚烧香烛纸钱的，由文物行政主管部门给予警告，可以并处二百元以下罚款；
（三）从事烧烤、野炊、露营等活动，乱拉、乱搭电线电缆的，由文物行政主管部门给予警告，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081817e00906b017e0a9d47c527cd := inBand 20000 100000
theorem rule_ff8081817e00906b017e0a9d47c527cd (fen : Nat) :
    fine_ff8081817e00906b017e0a9d47c527cd fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081817e00906b017e0a9d47c527cd 19999, fine_ff8081817e00906b017e0a9d47c527cd 20000, fine_ff8081817e00906b017e0a9d47c527cd 100000, fine_ff8081817e00906b017e0a9d47c527cd 100001) =
    (false, true, true, false) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第四十八条　违反本条例规定，在集中式饮用水水源保护区水域内取土、采砂的，由水行政主管部门处二十万元以上五十万元以下罚款，并没收其采砂船舶、机具等非法采砂工具和违法所得。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167dfe246e543ac := inBand 20000000 50000000
theorem rule_2c90e5bb65c68cfd0167dfe246e543ac (fen : Nat) :
    fine_2c90e5bb65c68cfd0167dfe246e543ac fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167dfe246e543ac 19999999, fine_2c90e5bb65c68cfd0167dfe246e543ac 20000000, fine_2c90e5bb65c68cfd0167dfe246e543ac 50000000, fine_2c90e5bb65c68cfd0167dfe246e543ac 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
