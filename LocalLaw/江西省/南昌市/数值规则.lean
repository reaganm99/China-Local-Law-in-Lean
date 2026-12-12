import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第五十四条　违反本条例第二十条规定，农贸市场开办者未对场内经营者占道经营、扩摊经营或者流动经营的行为予以劝阻的，由市、县（区）人民政府市场监督管理部门处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081817f3b1c84017f43a1ea4300c8 := inBand 50000 100000
theorem rule_ff8081817f3b1c84017f43a1ea4300c8 (fen : Nat) :
    fine_ff8081817f3b1c84017f43a1ea4300c8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081817f3b1c84017f43a1ea4300c8 49999, fine_ff8081817f3b1c84017f43a1ea4300c8 50000, fine_ff8081817f3b1c84017f43a1ea4300c8 100000, fine_ff8081817f3b1c84017f43a1ea4300c8 100001) =
    (false, true, true, false) := by decide

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第十条　备案审查工作机构可以将接收、登记的审查要求、审查建议函告制定机关或者有关单位。制定机关或者有关单位应当自收到之日起三十日内提出书面意见。备案审查工作机构应当将意见分送相关专工委，相关专工委应当自分送之日起三十日内向备案审查工作机构提出书面意见。
期限余量 · 「自分送之日起三十日内」
-/
def left_ff80818199e72d6e019a44afd4e361d3 := remaining .day 30
theorem rule_ff80818199e72d6e019a44afd4e361d3 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a44afd4e361d3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72d6e019a44afd4e361d3 .day 29, left_ff80818199e72d6e019a44afd4e361d3 .day 30, left_ff80818199e72d6e019a44afd4e361d3 .day 31, left_ff80818199e72d6e019a44afd4e361d3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文
第四十七条　常务委员会会议审议通过的决议、决定，由常务委员会通过新闻媒体在会后3日内发布公告。
常务委员会会议审议通过的法规案，经江西省人民代表大会常务委员会批准后发布公告。
期限余量 · 「3日内」
-/
def left_4028abcc6127779301612876abe03498 := remaining .day 3
theorem rule_4028abcc6127779301612876abe03498 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612876abe03498 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612876abe03498 .day 2, left_4028abcc6127779301612876abe03498 .day 3, left_4028abcc6127779301612876abe03498 .day 4, left_4028abcc6127779301612876abe03498 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文
第五十八条　违反本条例第五十一条规定，温室气体重点排放单位拒不提交年度温室气体排放报告的，由市生态环境主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081736bb19d017452bd8863109a := inBand 1000000 3000000
theorem rule_ff808081736bb19d017452bd8863109a (fen : Nat) :
    fine_ff808081736bb19d017452bd8863109a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081736bb19d017452bd8863109a 999999, fine_ff808081736bb19d017452bd8863109a 1000000, fine_ff808081736bb19d017452bd8863109a 3000000, fine_ff808081736bb19d017452bd8863109a 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第十三条　单位应当自每月发放职工工资之日起5日内，按照在管理中心登记的职工人数和缴存额将单位缴存的和为职工代缴的住房公积金汇缴到住房公积金专户内。
期限余量 · 「自每月发放职工工资之日起5日内」
-/
def left_4028abcc61277793016128155b025615 := remaining .day 5
theorem rule_4028abcc61277793016128155b025615 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128155b025615 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016128155b025615 .day 4, left_4028abcc61277793016128155b025615 .day 5, left_4028abcc61277793016128155b025615 .day 6, left_4028abcc61277793016128155b025615 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文
第二十九条　公园经营管理单位违反本条例规定，有下列行为之一的，由园林行政主管部门责令改正，处一百元以上五百元以下罚款：
对公园内古树名木、文物古迹以及珍稀、濒危动植物未设置相应的保护设施的；
（二）未按照规定设置和维护导游牌、服务指示牌、游客须知、警示牌等设施的。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808081736bb19d017452f535d41104 := inBand 10000 50000
theorem rule_ff808081736bb19d017452f535d41104 (fen : Nat) :
    fine_ff808081736bb19d017452f535d41104 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081736bb19d017452f535d41104 9999, fine_ff808081736bb19d017452f535d41104 10000, fine_ff808081736bb19d017452f535d41104 50000, fine_ff808081736bb19d017452f535d41104 50001) =
    (false, true, true, false) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第三十八条　犬只收容场所应当允许单位和个人按照规定领养无主、弃养、没收的犬只。自接收犬只之日起六十日内无人领养的，由犬只收容场所处理。
期限余量 · 「自接收犬只之日起六十日内」
-/
def left_4028abcc6127779301612818df2759a4 := remaining .day 60
theorem rule_4028abcc6127779301612818df2759a4 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612818df2759a4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612818df2759a4 .day 59, left_4028abcc6127779301612818df2759a4 .day 60, left_4028abcc6127779301612818df2759a4 .day 61, left_4028abcc6127779301612818df2759a4 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文
第三十一条　违反本条例规定，损毁或者擅自移动保护标志的，由进贤县水行政主管部门责令恢复原状，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_4028abcc6127779301612874bd9932a7 := inBand 20000 50000
theorem rule_4028abcc6127779301612874bd9932a7 (fen : Nat) :
    fine_4028abcc6127779301612874bd9932a7 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc6127779301612874bd9932a7 19999, fine_4028abcc6127779301612874bd9932a7 20000, fine_4028abcc6127779301612874bd9932a7 50000, fine_4028abcc6127779301612874bd9932a7 50001) =
    (false, true, true, false) := by decide

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文
第四十一条　违反本条例第三十条第一款第三项规定，设置户外广告、招牌等外部设施不符合保护规划的，由城市管理行政执法部门责令限期改正或者恢复原状；逾期不改正的，对单位处一万元以上三万元以下罚款，对个人处五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5b96214c5010162f61ace3125b8 := inBand 1000000 3000000
theorem rule_2c90e5b96214c5010162f61ace3125b8 (fen : Nat) :
    fine_2c90e5b96214c5010162f61ace3125b8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b96214c5010162f61ace3125b8 999999, fine_2c90e5b96214c5010162f61ace3125b8 1000000, fine_2c90e5b96214c5010162f61ace3125b8 3000000, fine_2c90e5b96214c5010162f61ace3125b8 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
原文
第二十四条　违反本条例规定，建设单位未向城建档案馆移交建设工程档案的，由城建档案主管部门责令限期改正，处一万元以上十万元以下罚款；对建设单位直接负责的主管人员和其他直接责任人员处该单位罚款数额百分之五以上百分之十以下罚款；逾期未改正的，依法记入建设单位不良行为信用记录。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016b0169498714a3 := inBand 1000000 10000000
theorem rule_2c90e5ba6a291d8f016b0169498714a3 (fen : Nat) :
    fine_2c90e5ba6a291d8f016b0169498714a3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016b0169498714a3 999999, fine_2c90e5ba6a291d8f016b0169498714a3 1000000, fine_2c90e5ba6a291d8f016b0169498714a3 10000000, fine_2c90e5ba6a291d8f016b0169498714a3 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第十四条　在城市、镇规划区内，以出让方式取得国有土地使用权的建设项目，建设单位应当持建设项目的批准、核准或者备案文件和国有土地使用权出让合同，向城乡规划主管部门领取建设用地规划许可证。
城乡规划主管部门应当自受理之日起三个工作日内核发建设用地规划许可证。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_4028abcc6127779301612817503457e4 := remaining .workday 3
theorem rule_4028abcc6127779301612817503457e4 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817503457e4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612817503457e4 .workday 2, left_4028abcc6127779301612817503457e4 .workday 3, left_4028abcc6127779301612817503457e4 .workday 4, left_4028abcc6127779301612817503457e4 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第二十八条　城市公共供水企业应当定期抄表，按照贸易结算水表计量数向用户计收水费，并及时向用户提供缴费通知单。
用户对交纳水费有异议的，可以向城市公共供水企业提出异议，城市公共供水企业应当自接到异议之日起5个工作日内进行核实并书面答复用户，逾期未作答复的，视为异议成立。用户对城市公共供水企业的答复仍有异议的，可以自接到答复之日起5个工作日内向城市供水和节约用水主管部门申请确认，城市供水和节约用水主管部门应当自接到确认申请之日起5个工作日内予以确认并书面告知城市公共供水企业及用户。
因贸易结算水表发生故障等原因造成无法抄表的，城市公共供水企业应当通知用户并及时排除故障，并按照前3个月平均用水量计收水费。
用户用水量按照不同的用水类别分别装表计量。因技术等客观原因无法分别装表计量的，由城市公共供水企业与用户根据用水总量协商确定不同类别用水量，按照不同类别水价分别计收水费。如果协商不一致，可以提请城市供水和节约用水主管部门根据实际情况，合理确定各类用水比例。
期限余量 · 「自接到异议之日起5个工作日内」
-/
def left_4028abcc61277793016128752765330e := remaining .workday 5
theorem rule_4028abcc61277793016128752765330e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128752765330e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016128752765330e .workday 4, left_4028abcc61277793016128752765330e .workday 5, left_4028abcc61277793016128752765330e .workday 6, left_4028abcc61277793016128752765330e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文
第三十七条　违反本条例规定，涂改、伪造、转借《线路经营权证书》的，予以没收，并处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_4028abcc612777930161287acadc3749 := inBand 100000 500000
theorem rule_4028abcc612777930161287acadc3749 (fen : Nat) :
    fine_4028abcc612777930161287acadc3749 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161287acadc3749 99999, fine_4028abcc612777930161287acadc3749 100000, fine_4028abcc612777930161287acadc3749 500000, fine_4028abcc612777930161287acadc3749 500001) =
    (false, true, true, false) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第二十条　市人民政府市容环境卫生主管部门依照本条例第十一条、第十二条规定行使批准权或者审查权，应当自接到申报之日起一日内作出批准、同意或者不批准、不同意的决定；依照本条例第十九条规定行使审查权，应当自接到申报之日起三日内作出同意或者不同意的决定。逾期不作出决定的，视为批准或者同意。
期限余量 · 「自接到申报之日起一日内」
-/
def left_ff808081736bb19d01744deaa3e00ce1 := remaining .day 1
theorem rule_ff808081736bb19d01744deaa3e00ce1 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01744deaa3e00ce1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (left_ff808081736bb19d01744deaa3e00ce1 .day 0, left_ff808081736bb19d01744deaa3e00ce1 .day 1, left_ff808081736bb19d01744deaa3e00ce1 .day 2, left_ff808081736bb19d01744deaa3e00ce1 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第十四条　区城市管理主管部门应当自受理申请之日起七个工作日内作出决定，符合条件的，核发建筑垃圾处置证；不符合条件的，不予核发建筑垃圾处置证，并书面告知理由。
许可事项发生变化的，被许可人应当持相关证明材料，向许可机关申请办理变更手续；符合条件的，许可机关应当予以办理。
区城市管理主管部门核发建筑垃圾处置证后，应当向投入运输的车辆配发运输单。运输单应当载明工程项目名称、施工地址、运输车辆车牌号、运输时间、运输路线、建筑垃圾消纳场或者综合利用场地名称等事项。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_4028abcc612777930161281bb7065ce2 := remaining .workday 7
theorem rule_4028abcc612777930161281bb7065ce2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281bb7065ce2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc612777930161281bb7065ce2 .workday 6, left_4028abcc612777930161281bb7065ce2 .workday 7, left_4028abcc612777930161281bb7065ce2 .workday 8, left_4028abcc612777930161281bb7065ce2 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文
第十条　当事人提交的材料符合本条例第八条规定的，住房和城乡建设主管部门应当自受理之日起三个工作日内开具房屋租赁登记备案证明。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_ff8081819150458d0191690962063142 := remaining .workday 3
theorem rule_ff8081819150458d0191690962063142 (used : Nat) :
    (∃ r : Int, left_ff8081819150458d0191690962063142 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819150458d0191690962063142 .workday 2, left_ff8081819150458d0191690962063142 .workday 3, left_ff8081819150458d0191690962063142 .workday 4, left_ff8081819150458d0191690962063142 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文
第十四条　市、县（区）水行政主管部门审批水土保持方案，应当自收到水土保持方案之日起20日内，作出同意或者不同意的书面答复；逾期未答复的，视为同意；不同意的，应当说明理由。
经批准的水土保持方案未经原审批机关同意，不得变更；建设单位或者个人应当按照批准的水土保持方案进行设计、施工。
未提交水土保持方案的建设项目，环保、发展和改革、国土资源部门不得办理有关手续。
期限余量 · 「自收到水土保持方案之日起20日内」
-/
def left_4028abcc612777930161281a67ac5b61 := remaining .day 20
theorem rule_4028abcc612777930161281a67ac5b61 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281a67ac5b61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161281a67ac5b61 .day 19, left_4028abcc612777930161281a67ac5b61 .day 20, left_4028abcc612777930161281a67ac5b61 .day 21, left_4028abcc612777930161281a67ac5b61 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文
第五十一条　城市管理行政执法部门与其他城市管理有关部门应当建立信息共享制度和执法联动机制。
城市管理行政执法部门调查取证时，需要有关部门提供专业意见的，有关部门应当自收到书面通知之日起五个工作日内出具书面意见。
城市管理有关部门发现违法行为属于其他部门查处职责的，应当及时告知或者移送其他部门查处。
期限余量 · 「自收到书面通知之日起五个工作日内」
-/
def left_4028abcc612777930161280935c84b1e := remaining .workday 5
theorem rule_4028abcc612777930161280935c84b1e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280935c84b1e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161280935c84b1e .workday 4, left_4028abcc612777930161280935c84b1e .workday 5, left_4028abcc612777930161280935c84b1e .workday 6, left_4028abcc612777930161280935c84b1e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文
第四十一条　违反本规定，有下列情形之一的，由城市绿化主管部门给予处罚：
（一）经批准临时占用绿地、风景湖泊、风景林地造成损失的，应当负赔偿责任；不按时归还的，除责令限期归还、恢复原状外，并可按每日每平方米10元以上20元以下处以罚款。
（二）擅自占用绿地、风景湖泊、风景林地的，责令限期退还、恢复原状，并可按每日每平方米10元以上20元以下处以罚款，造成损失的，应当负赔偿责任。
（三）违反本规定第三十条的，责令停止侵害，并可对个人处10元以上50元以下的罚款，对单位处100元以上1000元以下的罚款，造成损失的，应当负赔偿责任。
（四）擅自砍伐、移植和非正常修剪树木的，责令停止侵害，造成损失的，应当赔偿损失；擅自砍伐、移植树木的，处赔偿费2倍以上5倍以下罚款，造成树木死亡的，责令补植5倍的树木；未经同意擅自非正常修剪树枝的，可以并处赔偿费2倍以下罚款；砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的，并处赔偿费7倍以上10倍以下的罚款。
（五）其他损毁公共绿地和绿化设施的，按实际价值予以赔偿，并按赔偿费的2倍处以罚款。
对违反前款规定的直接责任人或者单位负责人，可由其所在单位或者上级主管机关给予行政处分。
上述行为违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》进行处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「100元以上1000元以下的罚款」
-/
def fine_4028abcc612777930161286d07612b66 := inBand 10000 100000
theorem rule_4028abcc612777930161286d07612b66 (fen : Nat) :
    fine_4028abcc612777930161286d07612b66 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_4028abcc612777930161286d07612b66 9999, fine_4028abcc612777930161286d07612b66 10000, fine_4028abcc612777930161286d07612b66 100000, fine_4028abcc612777930161286d07612b66 100001) =
    (false, true, true, false) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第五十条　违反本条例规定，擅自在桥梁、隧道安全保护区域内从事河道疏浚、挖掘、打桩、地下管道顶进、爆破、基坑开挖等作业的，由城市道路主管部门责令改正，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc6127779301612874b8e932a2 := inBand 1000000 3000000
theorem rule_4028abcc6127779301612874b8e932a2 (fen : Nat) :
    fine_4028abcc6127779301612874b8e932a2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612874b8e932a2 999999, fine_4028abcc6127779301612874b8e932a2 1000000, fine_4028abcc6127779301612874b8e932a2 3000000, fine_4028abcc6127779301612874b8e932a2 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文
第五十条　违反本条例规定，破坏、侵占、毁损堤防、护岸、水闸、泵站、排水渠系等城市防洪工程设施和水文、通信设施以及防汛备用的器材、物料的，由水主管部门责令停止违法行为，采取补救措施，可以处5000元以上5万元以下的罚款；造成损坏的，依法承担民事责任；违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_4028abcc6127779301612873a805319e := inBand 500000 5000000
theorem rule_4028abcc6127779301612873a805319e (fen : Nat) :
    fine_4028abcc6127779301612873a805319e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612873a805319e 499999, fine_4028abcc6127779301612873a805319e 500000, fine_4028abcc6127779301612873a805319e 5000000, fine_4028abcc6127779301612873a805319e 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文
第十九条　娱乐场所领取营业执照后，应当在15日内向所在地县（区）公安机关治安部门备案。县（区）公安机关治安部门受理备案后，应当在5日内将备案资料通报娱乐场所所在辖区公安派出所。
娱乐场所备案项目包括：
（一）名称；
（二）经营地址、面积、范围；
（三）地理位置图和内部结构平面示意图；
（四）法定代表人和主要负责人姓名、身份证号码、联系方式；
（五）与保安服务企业签订的保安服务合同及保安人员配备情况；
（六）核定的消费者数量；
（七）娱乐经营许可证号、营业执照号及登记日期。
除符合前款要求外，歌舞娱乐场所备案时，应当提供监控设备安装部位平面图及检测验收报告；设有电子游戏机的游艺娱乐场所备案时，应当提供电子游戏机机型及数量情况。
娱乐场所备案时，应当提供娱乐经营许可证、营业执照及消防、卫生、环保等部门批准文件的复印件。
娱乐场所备案项目发生变更的，应当自变更之日起15日内向原备案公安机关备案。
期限余量 · 「自变更之日起15日内」
-/
def left_4028abcc612777930161287a138836ea := remaining .day 15
theorem rule_4028abcc612777930161287a138836ea (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287a138836ea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161287a138836ea .day 14, left_4028abcc612777930161287a138836ea .day 15, left_4028abcc612777930161287a138836ea .day 16, left_4028abcc612777930161287a138836ea .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文
第三十八条　违反本条例第十一条规定，危险物品的生产、经营、储存单位以及矿山、建筑施工单位的主要负责人和安全生产管理人员未按照规定经考核合格的，责令限期改正；逾期未改正的，责令停产停业整顿，可以并处3000元以上2万元以下罚款。
罚款区间 · 「3000元以上2万元以下罚款」
-/
def fine_4028abcc612777930161287369a6315f := inBand 300000 2000000
theorem rule_4028abcc612777930161287369a6315f (fen : Nat) :
    fine_4028abcc612777930161287369a6315f fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (fine_4028abcc612777930161287369a6315f 299999, fine_4028abcc612777930161287369a6315f 300000, fine_4028abcc612777930161287369a6315f 2000000, fine_4028abcc612777930161287369a6315f 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文
第十三条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内向同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内作出决定，并书面通知申请人和作出不许可决定的主管机关。人民政府作出的决定，主管机关和集会、游行、示威负责人必须遵照执行。
经人民政府复议许可的集会、游行、示威，其负责人应到主管机关办理有关手续。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc612777930161286775d5262e := remaining .day 3
theorem rule_4028abcc612777930161286775d5262e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286775d5262e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161286775d5262e .day 2, left_4028abcc612777930161286775d5262e .day 3, left_4028abcc612777930161286775d5262e .day 4, left_4028abcc612777930161286775d5262e .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文
第四十三条　违反本条例第十三条规定，擅自改变居家养老服务设施用途的，由县（区）人民政府民政主管部门责令限期改正，逾期不改正的，责令退赔补贴资金和有关费用，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8080816fbc57c10170f0b27dce526f := inBand 10000000 50000000
theorem rule_ff8080816fbc57c10170f0b27dce526f (fen : Nat) :
    fine_ff8080816fbc57c10170f0b27dce526f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8080816fbc57c10170f0b27dce526f 9999999, fine_ff8080816fbc57c10170f0b27dce526f 10000000, fine_ff8080816fbc57c10170f0b27dce526f 50000000, fine_ff8080816fbc57c10170f0b27dce526f 50000001) =
    (false, true, true, false) := by decide

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文
第二十二条　被监察单位的整改期限不超过六个月。确需延长整改期限的，被监察单位应当在期限届满前十个工作日内向工业节能主管部门提出延期申请，工业节能主管部门应当自收到申请之日起五个工作日内做出决定，延期不得超过六个月。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_4028abcc6127779301612817555157e8 := remaining .workday 5
theorem rule_4028abcc6127779301612817555157e8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817555157e8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612817555157e8 .workday 4, left_4028abcc6127779301612817555157e8 .workday 5, left_4028abcc6127779301612817555157e8 .workday 6, left_4028abcc6127779301612817555157e8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文
第二十条　接到报告或者举报投诉后，工会劳动法律监督委员会或者基层工会应当在10个工作日内提出办理意见。
工会劳动法律监督委员会或者基层工会认为情况复杂的，可以提请上一级工会劳动法律监督委员会办理。
期限余量 · 「10个工作日内」
-/
def left_4028abcc61277793016128156477561f := remaining .workday 10
theorem rule_4028abcc61277793016128156477561f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128156477561f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016128156477561f .workday 9, left_4028abcc61277793016128156477561f .workday 10, left_4028abcc61277793016128156477561f .workday 11, left_4028abcc61277793016128156477561f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第二十二条　依法批准开工报告的建设工程，建设单位应当自开工报告批准之日起十五日内，将保证工程安全的具体措施的资料报送建设主管部门备案。
期限余量 · 「自开工报告批准之日起十五日内」
-/
def left_ff808081736ba742017452fb47350e44 := remaining .day 15
theorem rule_ff808081736ba742017452fb47350e44 (used : Nat) :
    (∃ r : Int, left_ff808081736ba742017452fb47350e44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736ba742017452fb47350e44 .day 14, left_ff808081736ba742017452fb47350e44 .day 15, left_ff808081736ba742017452fb47350e44 .day 16, left_ff808081736ba742017452fb47350e44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文
第二十九条　区（县）人民政府房产主管部门应当自收到房屋安全鉴定报告或者相关信息之日起三日内，向房屋使用安全责任人发出督促解除危险通知书，提出对危险房屋的处理意见和解除危险期限。督促解除危险通知书提出立即停止使用意见的，区（县）人民政府房产主管部门应当立即提请本级人民政府采取应急处置措施。
房屋使用安全责任人是危险房屋治理的责任主体，应当按照督促解除危险通知书提出的处理意见和解除危险期限，对危险房屋采取维修加固、拆除等解除危险措施。督促解除危险通知书提出立即停止使用意见的，房屋使用安全责任人应当及时撤离或者组织人员撤离。危及公共安全的，房屋使用安全责任人还应当及时设置明显的警示标志；对暂不能解除危险的，应当采取有效的安全防护措施。
区（县）人民政府房产主管部门应当跟踪督促、指导、协调房屋使用安全责任人采取解除危险措施，其他有关部门和街道办事处、镇（乡）人民政府应当予以协助。
期限余量 · 「自收到房屋安全鉴定报告或者相关信息之日起三日内」
-/
def left_ff808081777d0c940177dd5a99d1626d := remaining .day 3
theorem rule_ff808081777d0c940177dd5a99d1626d (used : Nat) :
    (∃ r : Int, left_ff808081777d0c940177dd5a99d1626d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081777d0c940177dd5a99d1626d .day 2, left_ff808081777d0c940177dd5a99d1626d .day 3, left_ff808081777d0c940177dd5a99d1626d .day 4, left_ff808081777d0c940177dd5a99d1626d .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文
第三十八条　违反本条例规定，拒绝接收、安置退出现役的军人的，由市或者县、区人民政府责令限期改正；拒不改正的，处一万元以上三万元以下罚款，并对单位直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128756498334d := inBand 1000000 3000000
theorem rule_4028abcc61277793016128756498334d (fen : Nat) :
    fine_4028abcc61277793016128756498334d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128756498334d 999999, fine_4028abcc61277793016128756498334d 1000000, fine_4028abcc61277793016128756498334d 3000000, fine_4028abcc61277793016128756498334d 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文
第二十一条　预缴专项资金的建设单位，在工程竣工备案之日起三十日内，凭工程决算书以及购进散装水泥、预拌混凝土和预拌砂浆的原始凭证等资料，向市或者县散装水泥管理机构申请办理专项资金的清算手续。
市、县散装水泥管理机构应当自受理建设单位返退预缴专项资金申请之日起十个工作日内，对材料进行初审。对初审不符合返退条件的，应当立即书面告知建设单位；对初审符合返退条件的，经财政主管部门核实后，应当在二十个工作日内返退专项资金，不得拖延返退时间。
未按照规定使用散装水泥、预拌混凝土和预拌砂浆的，不予返退专项资金。
期限余量 · 「自受理建设单位返退预缴专项资金申请之日起十个工作日内」
-/
def left_4028abcc6127779301612817e6a85886 := remaining .workday 10
theorem rule_4028abcc6127779301612817e6a85886 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817e6a85886 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612817e6a85886 .workday 9, left_4028abcc6127779301612817e6a85886 .workday 10, left_4028abcc6127779301612817e6a85886 .workday 11, left_4028abcc6127779301612817e6a85886 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文
第四十二条　违反本条例规定，在重点江河、湖泊、水库使用饲料、肥料和药物进行水产养殖的，由农业主管部门责令停止违法行为；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612818db53599f := inBand 1000000 5000000
theorem rule_4028abcc6127779301612818db53599f (fen : Nat) :
    fine_4028abcc6127779301612818db53599f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612818db53599f 999999, fine_4028abcc6127779301612818db53599f 1000000, fine_4028abcc6127779301612818db53599f 5000000, fine_4028abcc6127779301612818db53599f 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第五十一条　违反本条例规定，在禁止使用瓶装燃气的场所使用瓶装燃气的，由公安机关消防机构责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_4028abcc612777930161281b11205c25 := inBand 200000 2000000
theorem rule_4028abcc612777930161281b11205c25 (fen : Nat) :
    fine_4028abcc612777930161281b11205c25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161281b11205c25 199999, fine_4028abcc612777930161281b11205c25 200000, fine_4028abcc612777930161281b11205c25 2000000, fine_4028abcc612777930161281b11205c25 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文
第二十四条　本条例施行前在建或者已经建成的涉及国家安全事项建设项目，未经国家安全机关审查批准的，建设单位或者产权人、使用人应当自接到市国家安全机关通知之日起六十日内，向市国家安全机关办理备案手续，对需要落实安全防范措施的，应当按照国家安全机关的要求予以落实。
期限余量 · 「自接到市国家安全机关通知之日起六十日内」
-/
def left_4028abcc6127779301612817ebab588b := remaining .day 60
theorem rule_4028abcc6127779301612817ebab588b (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817ebab588b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612817ebab588b .day 59, left_4028abcc6127779301612817ebab588b .day 60, left_4028abcc6127779301612817ebab588b .day 61, left_4028abcc6127779301612817ebab588b .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第十一条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况报燃气主管部门备案；未经竣工验收合格的不得使用。
建设单位取得备案批复后，应当按照规定向城建档案管理机构移交建设工程档案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_4028abcc612777930161287d57553886 := remaining .day 15
theorem rule_4028abcc612777930161287d57553886 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287d57553886 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161287d57553886 .day 14, left_4028abcc612777930161287d57553886 .day 15, left_4028abcc612777930161287d57553886 .day 16, left_4028abcc612777930161287d57553886 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第十四条　电动自行车所有人应当自购车之日起三十日内，向公安机关交通管理部门申请办理登记，现场交验车辆并提交下列材料：
（一）身份证或者统一社会信用代码证等合法有效的身份证明；
（二）购车发票或者车辆其他合法来历的证明；
（三）车辆产品合格证。
公安机关交通管理部门对符合条件的电动自行车，应当当场予以登记，并发放电动自行车登记证和号牌；对不符合条件的，不予登记并说明理由。
期限余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def left_ff8081818c24df58018ce864f71c3fa2 := remaining .day 30
theorem rule_ff8081818c24df58018ce864f71c3fa2 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018ce864f71c3fa2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24df58018ce864f71c3fa2 .day 29, left_ff8081818c24df58018ce864f71c3fa2 .day 30, left_ff8081818c24df58018ce864f71c3fa2 .day 31, left_ff8081818c24df58018ce864f71c3fa2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文
第十四条　违反本规定，未经许可举办焰火晚会以及其他大型焰火燃放活动，或者违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161281955d75a2c := inBand 1000000 5000000
theorem rule_4028abcc612777930161281955d75a2c (fen : Nat) :
    fine_4028abcc612777930161281955d75a2c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161281955d75a2c 999999, fine_4028abcc612777930161281955d75a2c 1000000, fine_4028abcc612777930161281955d75a2c 5000000, fine_4028abcc612777930161281955d75a2c 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文
第二十五条　违反本条例规定，有下列行为之一的，由粉煤灰综合利用主管部门或者其委托的粉煤灰综合利用管理机构按照下列规定予以处罚：
（一）在规定期限内未完成更新改造粉煤灰综合利用设施的，责令限期改正，并处一万元以上五万元以下罚款；拒不更新改造粉煤灰综合利用设施的，责令限期改正，并处五万元以上十万元以下罚款。
（二）粉煤灰排放单位排放的原状粉煤灰自排放之日起一年内未全部利用的，责令限期利用；逾期不利用的部分，按照每吨二十元处以罚款。
（三）本单位不利用又阻碍其他单位、个人利用粉煤灰的，责令限期改正；拒不改正的，处一万元以上三万元以下罚款。
（四）对有条件使用粉煤灰或者粉煤灰制品的建设工程项目，设计单位没有按照审查批复的初步设计将粉煤灰或者粉煤灰制品的利用纳入设计文件的，责令改正，并按照工程项目设计费的百分之十至百分之三十处以罚款。
（五）施工单位未按照设计文件使用粉煤灰或者粉煤灰制品的，责令改正，并处三万元以上十万元以下罚款。
（六）拒报、谎报排灰量或者多报用灰量的，责令改正，并按照拒报、谎报的排灰量或者多报的用灰量处每吨三元的罚款。
（七）不给或者少给装运补助费的，责令补给装运补助费，并按照实际装运量处每吨六元的罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161286b2a2729ad := inBand 1000000 3000000
theorem rule_4028abcc612777930161286b2a2729ad (fen : Nat) :
    fine_4028abcc612777930161286b2a2729ad fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161286b2a2729ad 999999, fine_4028abcc612777930161286b2a2729ad 1000000, fine_4028abcc612777930161286b2a2729ad 3000000, fine_4028abcc612777930161286b2a2729ad 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文
第四十三条　违反本条例规定，采取支付生源组织费的形式组织生源的，由教育行政部门或者劳动行政部门责令限期改正，并可以处1万元以上5万元以下罚款；情节严重的，责令停止招生。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_4028abcc6127779301612817defc587c := inBand 1000000 5000000
theorem rule_4028abcc6127779301612817defc587c (fen : Nat) :
    fine_4028abcc6127779301612817defc587c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612817defc587c 999999, fine_4028abcc6127779301612817defc587c 1000000, fine_4028abcc6127779301612817defc587c 5000000, fine_4028abcc6127779301612817defc587c 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文
第十条　单位或者个人应当在见义勇为行为发生之日起90日内，向行为发生地的县（区）社会治安综合治理委员会书面申报见义勇为行为，有特殊情况的可以延长申报时间。
期限余量 · 「90日内」
-/
def left_4028abcc612777930161281a7dd45b79 := remaining .day 90
theorem rule_4028abcc612777930161281a7dd45b79 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281a7dd45b79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc612777930161281a7dd45b79 .day 89, left_4028abcc612777930161281a7dd45b79 .day 90, left_4028abcc612777930161281a7dd45b79 .day 91, left_4028abcc612777930161281a7dd45b79 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第三十七条　市交通运输主管部门和轨道交通经营单位应当建立投诉受理制度，受理乘客投诉。
轨道交通经营单位应当自受理投诉之日起十个工作日内作出答复。轨道交通经营单位未答复或者乘客对答复有异议的，乘客可以向市交通运输主管部门投诉或者申诉，市交通运输主管部门应当自受理乘客投诉或者申诉之日起十个工作日内作出答复。
期限余量 · 「自受理乘客投诉或者申诉之日起十个工作日内」
-/
def left_4028abcc6127779301612817ef815890 := remaining .workday 10
theorem rule_4028abcc6127779301612817ef815890 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817ef815890 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612817ef815890 .workday 9, left_4028abcc6127779301612817ef815890 .workday 10, left_4028abcc6127779301612817ef815890 .workday 11, left_4028abcc6127779301612817ef815890 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文
第二十条　违反本条例规定，有下列行为之一的，由市城市管理主管部门或者其依法委托的管理机构予以处罚：
（一）违反本条例第十一条规定，造成对施工场地周围水体、植被、地貌污染、损坏的，或者施工结束后不及时清理场地、恢复原貌的，责令限期改正、恢复原貌，并处200元以上2000元以下罚款；
（二）违反本条例第十三条第（二）项规定，侵占、损坏围墙、护栏或者其他公共设施的，责令改正，恢复原状，可以并处300元以上3000元以下罚款；
（三）违反本条例第十三条第（三）项规定，设置洗车场、加油站的，责令拆除，并处500元以上5000元以下罚款；
（四）在保护区内耕种农作物、烧荒、放牧的，责令停止违法行为、恢复原状，并处50元以上500元以下罚款；
（五）在保护区内未经管理机构同意或者不按照指定地点从事经营活动的，责令停止经营，并处20元以上50元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def fine_4028abcc6127779301612873ad2f31a3 := inBand 20000 200000
theorem rule_4028abcc6127779301612873ad2f31a3 (fen : Nat) :
    fine_4028abcc6127779301612873ad2f31a3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_4028abcc6127779301612873ad2f31a3 19999, fine_4028abcc6127779301612873ad2f31a3 20000, fine_4028abcc6127779301612873ad2f31a3 200000, fine_4028abcc6127779301612873ad2f31a3 200001) =
    (false, true, true, false) := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文
第二十条　市、县人民政府应当自饮用水水源保护区、准保护区批准之日起二十日内向社会公布。
期限余量 · 「自饮用水水源保护区、准保护区批准之日起二十日内」
-/
def left_ff8081818d170bdb018d2fa2c2ff0f43 := remaining .day 20
theorem rule_ff8081818d170bdb018d2fa2c2ff0f43 (used : Nat) :
    (∃ r : Int, left_ff8081818d170bdb018d2fa2c2ff0f43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818d170bdb018d2fa2c2ff0f43 .day 19, left_ff8081818d170bdb018d2fa2c2ff0f43 .day 20, left_ff8081818d170bdb018d2fa2c2ff0f43 .day 21, left_ff8081818d170bdb018d2fa2c2ff0f43 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
