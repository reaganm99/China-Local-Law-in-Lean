import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文
第二十七条　违反本条例第十七条第一款规定，擅自在已建成的景区内从事摆摊设点、照相摄影、游艺娱乐等经营活动，扰乱景区管理秩序的，由岳麓山风景名胜区管理机构责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a06017026a37e5 := inBand 100000 500000
theorem rule_ff8081819ff54a6401a06017026a37e5 (fen : Nat) :
    fine_ff8081819ff54a6401a06017026a37e5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a06017026a37e5 99999, fine_ff8081819ff54a6401a06017026a37e5 100000, fine_ff8081819ff54a6401a06017026a37e5 500000, fine_ff8081819ff54a6401a06017026a37e5 500001) =
    (false, true, true, false) := by decide

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文
第四十二条　常务委员会作出的地方性法规解释，应当自公布之日起三十日内报省人民代表大会常务委员会备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff8081819cf9f396019dad87bed31c67 := remaining .day 30
theorem rule_ff8081819cf9f396019dad87bed31c67 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f396019dad87bed31c67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819cf9f396019dad87bed31c67 .day 29, left_ff8081819cf9f396019dad87bed31c67 .day 30, left_ff8081819cf9f396019dad87bed31c67 .day 31, left_ff8081819cf9f396019dad87bed31c67 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第十六条　单位应当自设立之日起30日内，持单位营业执照或者设立单位的批准（登记）文件、组织机构代码证、基本存款账户开户许可证、经办人身份证到管理中心和受委托银行分别办理住房公积金缴存登记、职工住房公积金账户设立手续。
期限余量 · 「自设立之日起30日内」
-/
def left_4028abcc612777930161282049af61dc := remaining .day 30
theorem rule_4028abcc612777930161282049af61dc (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282049af61dc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282049af61dc .day 29, left_4028abcc612777930161282049af61dc .day 30, left_4028abcc612777930161282049af61dc .day 31, left_4028abcc612777930161282049af61dc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文
第八条　申请集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc612777930161287fff3c39e3 := remaining .day 3
theorem rule_4028abcc612777930161287fff3c39e3 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287fff3c39e3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161287fff3c39e3 .day 2, left_4028abcc612777930161287fff3c39e3 .day 3, left_4028abcc612777930161287fff3c39e3 .day 4, left_4028abcc612777930161287fff3c39e3 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第五十二条　本条例实施前已饲养的超出限养数量的犬只，由养犬人自本条例施行之日起九十日内自行处理。
期限余量 · 「自本条例施行之日起九十日内」
-/
def left_ff8081817d2837d2017d3099876314bc := remaining .day 90
theorem rule_ff8081817d2837d2017d3099876314bc (used : Nat) :
    (∃ r : Int, left_ff8081817d2837d2017d3099876314bc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817d2837d2017d3099876314bc .day 89, left_ff8081817d2837d2017d3099876314bc .day 90, left_ff8081817d2837d2017d3099876314bc .day 91, left_ff8081817d2837d2017d3099876314bc .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文
第十八条　乡镇人民政府应当自收到村民委员会报送的材料之日起5个工作日内，安排人员到现场核查，并对申请材料及相关情况等进行审查。
经审查符合申请条件的，乡镇人民政府应当在5个工作日内核发乡村建设规划许可证和农村宅基地批准书；不予批准的，应当在5个工作日内书面说明理由，并告知相应的救济途径。
涉及农用地转用或者占用林地的，应当依法办理审批手续。
期限余量 · 「自收到村民委员会报送的材料之日起5个工作日内」
-/
def left_ff80808176f4df370176f97348ae045a := remaining .workday 5
theorem rule_ff80808176f4df370176f97348ae045a (used : Nat) :
    (∃ r : Int, left_ff80808176f4df370176f97348ae045a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80808176f4df370176f97348ae045a .workday 4, left_ff80808176f4df370176f97348ae045a .workday 5, left_ff80808176f4df370176f97348ae045a .workday 6, left_ff80808176f4df370176f97348ae045a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文
第三十九条　违反本条例规定，擅自移动、拆除、损毁历史文化街区（村镇）、历史建筑保护标志和历史遗址（迹）纪念标志的，由建设行政管理部门责令恢复原状，并可处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_4028abcc6127779301612821af82637c := inBand 20000 50000
theorem rule_4028abcc6127779301612821af82637c (fen : Nat) :
    fine_4028abcc6127779301612821af82637c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc6127779301612821af82637c 19999, fine_4028abcc6127779301612821af82637c 20000, fine_4028abcc6127779301612821af82637c 50000, fine_4028abcc6127779301612821af82637c 50001) =
    (false, true, true, false) := by decide

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文
第二十八条　建设单位未按规定向城市建设档案馆移交档案的,由建设行政主管部门责令限期改正;逾期未改正的,处一万元以上五万元以下罚款;情节严重的,处五万元以上十万元以下罚款,并记入建设行为不良信用记录;对单位直接负责的主管人员和其他直接责任人员,处单位罚款额百分之十的罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161281eed8f6051 := inBand 1000000 5000000
theorem rule_4028abcc612777930161281eed8f6051 (fen : Nat) :
    fine_4028abcc612777930161281eed8f6051 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161281eed8f6051 999999, fine_4028abcc612777930161281eed8f6051 1000000, fine_4028abcc612777930161281eed8f6051 5000000, fine_4028abcc612777930161281eed8f6051 5000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文
第二十七条　城市供水企业应当与用户签订供用水合同，明确双方的权利义务。
城市供水企业应当定期抄表计量；用户应当按照国家有关规定和合同约定及时交付水费。对城市居民用户，实行一户一结算水表，由供水企业与用户直接结算。
用户不同性质的用水应当分别装表计量。未分别装表计量的，城市供水企业应当通知用户限期安装分类水表。逾期未分别装表计量的，从高适用水价。
因结算水表发生故障无法抄表计量的，故障期间内按照用户前十二个月平均用水量计收水费，城市供水企业应当自发现故障或者受理用户故障申报之日起三日内排除故障。
用户因故要求停止供水的，应当及时到城市供水企业办理拆表销户手续。需要变更用户的，应当由变更后的用户与城市供水企业另行签订供水合同。
期限余量 · 「自发现故障或者受理用户故障申报之日起三日内」
-/
def left_ff8081819ff541ea01a0a45045ff6d3c := remaining .day 3
theorem rule_ff8081819ff541ea01a0a45045ff6d3c (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0a45045ff6d3c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819ff541ea01a0a45045ff6d3c .day 2, left_ff8081819ff541ea01a0a45045ff6d3c .day 3, left_ff8081819ff541ea01a0a45045ff6d3c .day 4, left_ff8081819ff541ea01a0a45045ff6d3c .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第五十九条　有下列行为之一的，由公共客运管理机构责令改正，并处500元以上3000元以下罚款；造成损失的，依法承担赔偿责任：
（一）损坏城市公共客运设施的；
（二）擅自迁移、拆除、改建、占用城市公共客运设施的；
（三）擅自在城市公共客运站场安全保护范围内修建建筑物、构筑物或者进行其他妨碍城市公共客运活动的。
罚款区间 · 「500元以上3000元以下罚款」
-/
def fine_4028abcc612777930161281d8efa5ed6 := inBand 50000 300000
theorem rule_4028abcc612777930161281d8efa5ed6 (fen : Nat) :
    fine_4028abcc612777930161281d8efa5ed6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc612777930161281d8efa5ed6 49999, fine_4028abcc612777930161281d8efa5ed6 50000, fine_4028abcc612777930161281d8efa5ed6 300000, fine_4028abcc612777930161281d8efa5ed6 300001) =
    (false, true, true, false) := by decide

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文
第二十三条　建设单位或者管线产权单位未按规定向市城市建设档案馆移交地下管线工程档案的，由市建设行政管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款；对单位直接负责的主管人员和其他直接责任人员，处单位罚款数额百分之五以上百分之十以下的罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612821b28b6380 := inBand 1000000 10000000
theorem rule_4028abcc6127779301612821b28b6380 (fen : Nat) :
    fine_4028abcc6127779301612821b28b6380 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612821b28b6380 999999, fine_4028abcc6127779301612821b28b6380 1000000, fine_4028abcc6127779301612821b28b6380 10000000, fine_4028abcc6127779301612821b28b6380 10000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文
第四十六条　违反本条例第三十八条规定，未提供施工安全保护方案的，由市城乡建设主管部门责令限期改正；逾期未改正的，责令停止相关活动，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb2448ea7a6b := inBand 5000000 10000000
theorem rule_ff8080816eb1afb8016ebb2448ea7a6b (fen : Nat) :
    fine_ff8080816eb1afb8016ebb2448ea7a6b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb2448ea7a6b 4999999, fine_ff8080816eb1afb8016ebb2448ea7a6b 5000000, fine_ff8080816eb1afb8016ebb2448ea7a6b 10000000, fine_ff8080816eb1afb8016ebb2448ea7a6b 10000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第四十四条　违反本办法第二十一条第一款规定的，由市、县（市）市容环境卫生行政管理部门责令其停止违法行为，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff8081819ff541ea01a0a44f780b6d20 := inBand 5000 50000
theorem rule_ff8081819ff541ea01a0a44f780b6d20 (fen : Nat) :
    fine_ff8081819ff541ea01a0a44f780b6d20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a0a44f780b6d20 4999, fine_ff8081819ff541ea01a0a44f780b6d20 5000, fine_ff8081819ff541ea01a0a44f780b6d20 50000, fine_ff8081819ff541ea01a0a44f780b6d20 50001) =
    (false, true, true, false) := by decide

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文
第二十七条　违反本条例第十八条第二、三款规定，城市桥梁、隧道养护人未按规定进行安全检测评估的，由城市桥梁隧道管理机构责令改正；逾期未改正的，处10000元以上20000元以下罚款。
罚款区间 · 「10000元以上20000元以下罚款」
-/
def fine_4028abcc612777930161281f86b760fe := inBand 1000000 2000000
theorem rule_4028abcc612777930161281f86b760fe (fen : Nat) :
    fine_4028abcc612777930161281f86b760fe fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc612777930161281f86b760fe 999999, fine_4028abcc612777930161281f86b760fe 1000000, fine_4028abcc612777930161281f86b760fe 2000000, fine_4028abcc612777930161281f86b760fe 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文
第三十六条　城市管理部门调查取证时，需要相关行政管理部门就专业和技术问题作出解释或者提供专业意见的，相关行政管理部门应当自收到协助函件之日起七个工作日内出具书面意见；案情复杂需要延期的，应当以书面形式向城市管理部门说明理由并明确答复期限。相关行政管理部门出具书面意见前需要城市管理部门补充资料的，应当在收到协助函件之日起二个工作日内告知城市管理部门，补充资料所用时间不计入答复期限。
期限余量 · 「自收到协助函件之日起七个工作日内」
-/
def left_ff8081819e48b3aa019ef24be88718da := remaining .workday 7
theorem rule_ff8081819e48b3aa019ef24be88718da (used : Nat) :
    (∃ r : Int, left_ff8081819e48b3aa019ef24be88718da .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819e48b3aa019ef24be88718da .workday 6, left_ff8081819e48b3aa019ef24be88718da .workday 7, left_ff8081819e48b3aa019ef24be88718da .workday 8, left_ff8081819e48b3aa019ef24be88718da .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文
第四十七条　有本条例第四十一条第一项行为的，依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
有本条例第四十一条第二项行为的，由城市绿化行政主管部门责令改正，处以五十元以上二百元以下的罚款；情节严重的，处以二百元以上一千元以下的罚款；造成损失的，应当依法赔偿。
有本条例第四十一条第三项至第七项行为的，由城市绿化行政主管部门责令改正，并处以五百元以上三千元以下的罚款；情节严重的，处以三千元以上一万元以下的罚款；造成损失的，应当依法赔偿。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebb2965a67b85 := inBand 300000 1000000
theorem rule_ff8080816eb1afb8016ebb2965a67b85 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb2965a67b85 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb2965a67b85 299999, fine_ff8080816eb1afb8016ebb2965a67b85 300000, fine_ff8080816eb1afb8016ebb2965a67b85 1000000, fine_ff8080816eb1afb8016ebb2965a67b85 1000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文
第十九条　电动车驾驶人有下列行为之一的，由公安机关交通管理部门暂时扣留车辆并处五十元以上二百元以下罚款，依法处罚后退还车辆：
（一）驾驶加装有固定遮阳遮雨装置、电瓶等妨碍交通安全通行装置的电动车上道路行驶的；
（二）驾驶未悬挂编号牌的电动车上道路行驶的；
（三）使用伪造、变造或者使用其他电动车编号牌、行车证的；
（四）驾驶电动车搭乘未达到六周岁、超过十二周岁或者身高超过一百五十五厘米人员的；
（五）电动车驾驶人醉酒驾驶的。
驾驶人有前款第一项行为的，由公安机关交通管理部门强制拆除非法装置，并予以收缴；有前款第三项行为的，由公安机关交通管理部门依法收缴伪造的电动车编号牌、行车证；有前款第五项行为的，由公安机关交通管理部门约束至酒醒。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb1eff917939 := inBand 5000 20000
theorem rule_ff8080816eb1afb8016ebb1eff917939 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb1eff917939 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb1eff917939 4999, fine_ff8080816eb1afb8016ebb1eff917939 5000, fine_ff8080816eb1afb8016ebb1eff917939 20000, fine_ff8080816eb1afb8016ebb1eff917939 20001) =
    (false, true, true, false) := by decide

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文
第三十四条　违反本条例第十六条第六项规定，互联网车辆租赁运营企业向社会投放共享交通工具未有效履行管理职责，影响道路交通秩序的，由城市管理综合执法机关责令改正，可以处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081817d283644017d3085a35c13fd := inBand 200000 500000
theorem rule_ff8081817d283644017d3085a35c13fd (fen : Nat) :
    fine_ff8081817d283644017d3085a35c13fd fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081817d283644017d3085a35c13fd 199999, fine_ff8081817d283644017d3085a35c13fd 200000, fine_ff8081817d283644017d3085a35c13fd 500000, fine_ff8081817d283644017d3085a35c13fd 500001) =
    (false, true, true, false) := by decide

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文
第三十一条　违反本条例第十五条规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门处警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a0a447ec2b5f5c := inBand 2000 20000
theorem rule_ff8081819ff54ab801a0a447ec2b5f5c (fen : Nat) :
    fine_ff8081819ff54ab801a0a447ec2b5f5c fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a0a447ec2b5f5c 1999, fine_ff8081819ff54ab801a0a447ec2b5f5c 2000, fine_ff8081819ff54ab801a0a447ec2b5f5c 20000, fine_ff8081819ff54ab801a0a447ec2b5f5c 20001) =
    (false, true, true, false) := by decide

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文
第二十四条　逝者的遗体，除公安等司法机关或者医疗卫生机构检验、鉴定需要外，应当自运至殡仪馆后七日内火化。要求保存遗体延期火化的，延期所产生的费用由要求延期者承担。
正常死亡、身份确认的逝者遗体，丧事承办人或者遗体移交单位在规定期限内无正当理由拒不签署同意火化确认书的，殡仪馆经书面告知三十日或者公告六十日后，可以凭死亡证明，按相关礼仪和程序火化遗体，并留存相关影像资料。
非正常死亡、身份确认的逝者遗体，公安等司法机关没有书面通知殡仪馆保留遗体，或者其通知的遗体保留期限已经届满，丧事承办人无正当理由拒不签署同意火化确认书或者无法联系到丧事承办人的，殡仪馆可以在书面告知公安等司法机关后，按前款规定火化遗体。
不能确认身份的逝者遗体，殡仪馆可以凭死亡证明、移交遗体的公安机关同意火化确认书，按相关礼仪和程序火化遗体，并留存相关影像资料。
期限余量 · 「七日内」
-/
def left_ff8081817e008eb5017e0f93ccfa3ad4 := remaining .day 7
theorem rule_ff8081817e008eb5017e0f93ccfa3ad4 (used : Nat) :
    (∃ r : Int, left_ff8081817e008eb5017e0f93ccfa3ad4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817e008eb5017e0f93ccfa3ad4 .day 6, left_ff8081817e008eb5017e0f93ccfa3ad4 .day 7, left_ff8081817e008eb5017e0f93ccfa3ad4 .day 8, left_ff8081817e008eb5017e0f93ccfa3ad4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文
第四十三条　违反本条例第二十七条规定，破坏、擅自挪动水功能区标志的，由生态环境行政主管部门责令停止违法行为，可以处警告或者五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181857bbb7601858635c7791a26 := inBand 50000 200000
theorem rule_ff808181857bbb7601858635c7791a26 (fen : Nat) :
    fine_ff808181857bbb7601858635c7791a26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181857bbb7601858635c7791a26 49999, fine_ff808181857bbb7601858635c7791a26 50000, fine_ff808181857bbb7601858635c7791a26 200000, fine_ff808181857bbb7601858635c7791a26 200001) =
    (false, true, true, false) := by decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文
第三十九条　违反本条例第二十八条的规定，施工单位或者个人在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由沩山风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下的罚款；逾期未恢复原状或者采取有效措施的，由沩山风景名胜区管理机构责令停止施工。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0a44eb5536d15 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a0a44eb5536d15 (fen : Nat) :
    fine_ff8081819ff541ea01a0a44eb5536d15 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0a44eb5536d15 1999999, fine_ff8081819ff541ea01a0a44eb5536d15 2000000, fine_ff8081819ff541ea01a0a44eb5536d15 10000000, fine_ff8081819ff541ea01a0a44eb5536d15 10000001) =
    (false, true, true, false) := by decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文
第四十四条　违反本条例第三十五条第一款规定，在长沙市湘江库区的洲滩上开展经营性餐饮活动污染水体的，由生态环境主管部门依法处罚。
违反本条例第三十五条第三款规定，垃圾未集中转岸处理的，由市容环境卫生行政管理部门责令洲滩日常管理主体或者开发建设主体限期改正，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a0a447eb8a5f55 := inBand 200000 500000
theorem rule_ff8081819ff54ab801a0a447eb8a5f55 (fen : Nat) :
    fine_ff8081819ff54ab801a0a447eb8a5f55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a0a447eb8a5f55 199999, fine_ff8081819ff54ab801a0a447eb8a5f55 200000, fine_ff8081819ff54ab801a0a447eb8a5f55 500000, fine_ff8081819ff54ab801a0a447eb8a5f55 500001) =
    (false, true, true, false) := by decide

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文
第二十五条　违反本条例第二十条第六项规定，涂改、移动、掩埋、损毁、破坏湿地保护标志、设施及监测设施设备的，由林业管理部门责令停止违法行为并限期恢复原状，处五百元以上三千元以下罚款；情节严重的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff80808172b5f24f0172c03d52c305ad := inBand 300000 3000000
theorem rule_ff80808172b5f24f0172c03d52c305ad (fen : Nat) :
    fine_ff80808172b5f24f0172c03d52c305ad fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80808172b5f24f0172c03d52c305ad 299999, fine_ff80808172b5f24f0172c03d52c305ad 300000, fine_ff80808172b5f24f0172c03d52c305ad 3000000, fine_ff80808172b5f24f0172c03d52c305ad 3000001) =
    (false, true, true, false) := by decide

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文
第三十一条　违反本条例规定，在开采中不依照本条例规定装表计量的，由宁乡市水行政主管部门责令限期改正，并依法处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0a447ed554f9f := inBand 500000 2000000
theorem rule_ff8081819ff54a6401a0a447ed554f9f (fen : Nat) :
    fine_ff8081819ff54a6401a0a447ed554f9f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0a447ed554f9f 499999, fine_ff8081819ff54a6401a0a447ed554f9f 500000, fine_ff8081819ff54a6401a0a447ed554f9f 2000000, fine_ff8081819ff54a6401a0a447ed554f9f 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文
第三十五条　违反本条例第十九条规定，擅自在炭河里遗址保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，由文化行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb11a1dd776b := inBand 5000000 50000000
theorem rule_ff8080816eb1afb8016ebb11a1dd776b (fen : Nat) :
    fine_ff8080816eb1afb8016ebb11a1dd776b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb11a1dd776b 4999999, fine_ff8080816eb1afb8016ebb11a1dd776b 5000000, fine_ff8080816eb1afb8016ebb11a1dd776b 50000000, fine_ff8080816eb1afb8016ebb11a1dd776b 50000001) =
    (false, true, true, false) := by decide

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文
第四十五条　生产企业违反本条例第十九条规定，未按照规定应用烟花爆竹流向管理信息系统的，由应急管理部门责令改正，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081817b826c87017b86dcfe4208db := inBand 500000 3000000
theorem rule_ff8081817b826c87017b86dcfe4208db (fen : Nat) :
    fine_ff8081817b826c87017b86dcfe4208db fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081817b826c87017b86dcfe4208db 499999, fine_ff8081817b826c87017b86dcfe4208db 500000, fine_ff8081817b826c87017b86dcfe4208db 3000000, fine_ff8081817b826c87017b86dcfe4208db 3000001) =
    (false, true, true, false) := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文
第二十八条　燃气用户有权就燃气收费、服务等事项向燃气经营企业进行查询，燃气经营企业应当自收到查询申请之日起五个工作日内予以答复。
期限余量 · 「自收到查询申请之日起五个工作日内」
-/
def left_ff8081818d736e08018de4af7c1f1205 := remaining .workday 5
theorem rule_ff8081818d736e08018de4af7c1f1205 (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018de4af7c1f1205 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818d736e08018de4af7c1f1205 .workday 4, left_ff8081818d736e08018de4af7c1f1205 .workday 5, left_ff8081818d736e08018de4af7c1f1205 .workday 6, left_ff8081818d736e08018de4af7c1f1205 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文
第五十九条　违反本条例第三十四条规定，生活垃圾处理单位不执行行业规范和操作规程的，由环境卫生行政主管部门责令改正，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a0a44f0c256d1d := inBand 500000 2000000
theorem rule_ff8081819ff541ea01a0a44f0c256d1d (fen : Nat) :
    fine_ff8081819ff541ea01a0a44f0c256d1d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0a44f0c256d1d 499999, fine_ff8081819ff541ea01a0a44f0c256d1d 500000, fine_ff8081819ff541ea01a0a44f0c256d1d 2000000, fine_ff8081819ff541ea01a0a44f0c256d1d 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文
第十四条　知识产权主管部门依法受理专利侵权纠纷当事人的请求，对专利侵权纠纷进行行政裁决。
知识产权主管部门进行专利侵权纠纷行政裁决，应当自立案之日起九十日内结案；情况复杂的，经本部门负责人批准，可以延长三十日，并将延长期限告知申请人；对于事实清楚、法律适用明晰的专利侵权纠纷，应当自立案之日起四十五日内结案。
知识产权主管部门应当及时作出专利侵权纠纷行政裁决，制作行政裁决书并送达当事人。
期限余量 · 「自立案之日起九十日内」
-/
def left_ff8081818c24df58018cfcd34ba95530 := remaining .day 90
theorem rule_ff8081818c24df58018cfcd34ba95530 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018cfcd34ba95530 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081818c24df58018cfcd34ba95530 .day 89, left_ff8081818c24df58018cfcd34ba95530 .day 90, left_ff8081818c24df58018cfcd34ba95530 .day 91, left_ff8081818c24df58018cfcd34ba95530 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文
第十条　市、县（市、区）人民政府应当建立行政执法举报投诉制度，公布举报投诉电话。对举报投诉案件，受理机关应当及时组织查处或者依法交有关机关查处；审查发现举报投诉案件涉及的具体行政行为有错误的，应当主动改正。
受理机关应当自受理举报投诉案件之日起三十日内，将查处情况答复举报投诉人；案情复杂的，可以适当延长时间，但不得超过九十日。
举报投诉人要求保密的，受理机关应当为其保密。被举报投诉机关及其工作人员，不得打击和报复举报投诉的当事人。
期限余量 · 「自受理举报投诉案件之日起三十日内」
-/
def left_4028abcc6127779301612815ff6656cc := remaining .day 30
theorem rule_4028abcc6127779301612815ff6656cc (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612815ff6656cc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612815ff6656cc .day 29, left_4028abcc6127779301612815ff6656cc .day 30, left_4028abcc6127779301612815ff6656cc .day 31, left_4028abcc6127779301612815ff6656cc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文
第三十二条　违反本条例第十条、第十三条、第十九条第二款规定的，由卫生行政主管部门责令改正；拒不改正或者情节严重的，对单位处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128267dc76907 := inBand 1000000 3000000
theorem rule_4028abcc61277793016128267dc76907 (fen : Nat) :
    fine_4028abcc61277793016128267dc76907 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128267dc76907 999999, fine_4028abcc61277793016128267dc76907 1000000, fine_4028abcc61277793016128267dc76907 3000000, fine_4028abcc61277793016128267dc76907 3000001) =
    (false, true, true, false) := by decide

/- 《长沙市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
原文
第九条　违反本规定第五条规定，在禁止场所新建、改建、扩建产生油烟的餐饮服务项目的，由城市管理部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
违反本规定第八条第一款规定，未按照要求安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由城市管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
对排放油烟的餐饮业经营者的违法行为依法不予处罚的，城市管理部门应当对当事人进行教育。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0a447ec3a5f5e := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a0a447ec3a5f5e (fen : Nat) :
    fine_ff8081819ff54ab801a0a447ec3a5f5e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0a447ec3a5f5e 999999, fine_ff8081819ff54ab801a0a447ec3a5f5e 1000000, fine_ff8081819ff54ab801a0a447ec3a5f5e 10000000, fine_ff8081819ff54ab801a0a447ec3a5f5e 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
