import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第六十五条　违反本条例第三十五条第一款、第四十七条第二款规定，未按照规定交通线路通行的，驶入林业生产专用道路、防火通道以及无道路区域的，由林业和草原主管部门责令改正，给予警告，对个人处五百元以下罚款，对单位处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817cbadfae017ccb346a045380 := inBand 500000 5000000
theorem rule_ff8081817cbadfae017ccb346a045380 (fen : Nat) :
    fine_ff8081817cbadfae017ccb346a045380 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817cbadfae017ccb346a045380 499999, fine_ff8081817cbadfae017ccb346a045380 500000, fine_ff8081817cbadfae017ccb346a045380 5000000, fine_ff8081817cbadfae017ccb346a045380 5000001) =
    (false, true, true, false) := by decide

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文
第三十二条　违反本条例第二十六条第三项、第五项、第六项、第七项、第九项规定的，由承德避暑山庄及周围寺庙保护管理机构责令其停止违法活动，可以并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819014ec3f01902e72c94264e4 := inBand 10000 100000
theorem rule_ff8081819014ec3f01902e72c94264e4 (fen : Nat) :
    fine_ff8081819014ec3f01902e72c94264e4 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819014ec3f01902e72c94264e4 9999, fine_ff8081819014ec3f01902e72c94264e4 10000, fine_ff8081819014ec3f01902e72c94264e4 100000, fine_ff8081819014ec3f01902e72c94264e4 100001) =
    (false, true, true, false) := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第三十一条　管理专利工作的部门发现或者接受举报、投诉发现涉嫌假冒专利行为的，应当自发现之日起五个工作日内或者收到举报、投诉之日起十个工作日内立案，同时指定两名以上执法人员查处该案件。
期限余量 · 「自发现之日起五个工作日内」
-/
def left_ff80818199e72d6e019a0490b0847087 := remaining .workday 5
theorem rule_ff80818199e72d6e019a0490b0847087 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a0490b0847087 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818199e72d6e019a0490b0847087 .workday 4, left_ff80818199e72d6e019a0490b0847087 .workday 5, left_ff80818199e72d6e019a0490b0847087 .workday 6, left_ff80818199e72d6e019a0490b0847087 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文
第四十七条　经考核取得医师资格的中医医师超出注册的执业范围从事医疗活动的，由县级以上人民政府中医药主管部门责令暂停六个月以上一年以下执业活动，并处一万元以上三万元以下罚款；情节严重的，依法吊销执业证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f0e7b0193d2536f903d06 := inBand 1000000 3000000
theorem rule_ff808181927f0e7b0193d2536f903d06 (fen : Nat) :
    fine_ff808181927f0e7b0193d2536f903d06 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b0193d2536f903d06 999999, fine_ff808181927f0e7b0193d2536f903d06 1000000, fine_ff808181927f0e7b0193d2536f903d06 3000000, fine_ff808181927f0e7b0193d2536f903d06 3000001) =
    (false, true, true, false) := by decide

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文
第四十条　违反本条例规定，在乡村饮用水水源保护区内设置排污口，由县级以上人民政府责令限期拆除，处以十万元以上五十万元以下的罚款;逾期不拆除的，强制拆除，所需费用由违法者承担，处以五十万元以上一百万元以下的罚款，并可以责令停产整治。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_ff8081817b96962b017b9f1bf9db1096 := inBand 50000000 100000000
theorem rule_ff8081817b96962b017b9f1bf9db1096 (fen : Nat) :
    fine_ff8081817b96962b017b9f1bf9db1096 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff8081817b96962b017b9f1bf9db1096 49999999, fine_ff8081817b96962b017b9f1bf9db1096 50000000, fine_ff8081817b96962b017b9f1bf9db1096 100000000, fine_ff8081817b96962b017b9f1bf9db1096 100000001) =
    (false, true, true, false) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第二十九条　经营性人力资源服务机构设立分支机构的，应当自市场主体登记办理完毕之日起十五日内，书面报告分支机构所在地县级以上人民政府人力资源社会保障主管部门。
期限余量 · 「自市场主体登记办理完毕之日起十五日内」
-/
def left_ff8081818364d903018407fa1c9b754f := remaining .day 15
theorem rule_ff8081818364d903018407fa1c9b754f (used : Nat) :
    (∃ r : Int, left_ff8081818364d903018407fa1c9b754f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818364d903018407fa1c9b754f .day 14, left_ff8081818364d903018407fa1c9b754f .day 15, left_ff8081818364d903018407fa1c9b754f .day 16, left_ff8081818364d903018407fa1c9b754f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文
第十五条　代表在省人民代表大会会议期间提出的建议、批评和意见，自闭会之日起十个工作日内集中交办，由省人大常委会代表工作机构会同省委办公厅、省人民政府办公厅、省监察委办公厅、省高级人民法院办公室、省人民检察院办公室，以及其他机关、组织具体落实。闭会期间的代表建议、批评和意见，由省人大常委会代表工作机构及时交办。
省人大常委会组成人员联系代表过程中提出和转交的建议、批评和意见，省人大常委会代表工作机构应当及时交由有关机关、组织研究办理。
期限余量 · 「自闭会之日起十个工作日内」
-/
def left_ff808081752b7d4301762636778853a6 := remaining .workday 10
theorem rule_ff808081752b7d4301762636778853a6 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301762636778853a6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081752b7d4301762636778853a6 .workday 9, left_ff808081752b7d4301762636778853a6 .workday 10, left_ff808081752b7d4301762636778853a6 .workday 11, left_ff808081752b7d4301762636778853a6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文
第三十条　建设单位未按照本规定实现扬尘污染物达标排放的，由监督管理部门责令改正，处一万元以上三万元以下罚款；情节较重的，处三万元以上十万元以下罚款；拒不改正的，责令其停工整治。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5b9688824190168a754f2ad08de := inBand 1000000 3000000
theorem rule_2c90e5b9688824190168a754f2ad08de (fen : Nat) :
    fine_2c90e5b9688824190168a754f2ad08de fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b9688824190168a754f2ad08de 999999, fine_2c90e5b9688824190168a754f2ad08de 1000000, fine_2c90e5b9688824190168a754f2ad08de 3000000, fine_2c90e5b9688824190168a754f2ad08de 3000001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文
第十条　行政机关对检察机关提出的诉前检察建议，应当在收到检察建议书之日起两个月内整改，并书面回复办理情况。必要时可以商请检察机关开展联合调查和检查。
行政机关分阶段采取整改措施的，应当将每一阶段整改情况及时书面回复。出现国家利益或者社会公共利益损害继续扩大等紧急情形的，应当在十五日内书面回复。行政机关书面回复的，应当附相关证明材料。
对已经履行职责或者不属于违法行使职权、行政不作为的，应当及时向检察机关提供资料并说明情况。
期限余量 · 「十五日内」
-/
def left_ff8080816ea248e7016ea6ea1b972095 := remaining .day 15
theorem rule_ff8080816ea248e7016ea6ea1b972095 (used : Nat) :
    (∃ r : Int, left_ff8080816ea248e7016ea6ea1b972095 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816ea248e7016ea6ea1b972095 .day 14, left_ff8080816ea248e7016ea6ea1b972095 .day 15, left_ff8080816ea248e7016ea6ea1b972095 .day 16, left_ff8080816ea248e7016ea6ea1b972095 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文
第六条　船舶排放大气污染物不得超过国家规定的排放标准。
禁止船舶在港内使用焚烧炉。
违反本条第二款规定的，由海事管理机构责令改正，处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0196cec933d6c := inBand 300000 3000000
theorem rule_ff8081819ff54a6401a0196cec933d6c (fen : Nat) :
    fine_ff8081819ff54a6401a0196cec933d6c fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0196cec933d6c 299999, fine_ff8081819ff54a6401a0196cec933d6c 300000, fine_ff8081819ff54a6401a0196cec933d6c 3000000, fine_ff8081819ff54a6401a0196cec933d6c 3000001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文
第三十三条　违反本规定，餐饮经营者诱导消费者超量点餐的，或者设置最低消费的，由市场监督管理等负有厉行节约、反对餐饮浪费职责的部门责令改正；拒不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808081752b7d4301756e24879d3f88 := inBand 100000 1000000
theorem rule_ff808081752b7d4301756e24879d3f88 (fen : Nat) :
    fine_ff808081752b7d4301756e24879d3f88 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d4301756e24879d3f88 99999, fine_ff808081752b7d4301756e24879d3f88 100000, fine_ff808081752b7d4301756e24879d3f88 1000000, fine_ff808081752b7d4301756e24879d3f88 1000001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文
第十九条　司法机关制定的下列文件，应当自印发之日起三十日内报送常务委员会：
（一）实施司法体制改革的方案；
（二）对全省司法机关进行业务指导的文件；
（三）管理和考核司法人员的文件；
（四）其他需要报送的文件。
期限余量 · 「自印发之日起三十日内」
-/
def left_ff80818188d322d50188fc0cdf341793 := remaining .day 30
theorem rule_ff80818188d322d50188fc0cdf341793 (used : Nat) :
    (∃ r : Int, left_ff80818188d322d50188fc0cdf341793 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818188d322d50188fc0cdf341793 .day 29, left_ff80818188d322d50188fc0cdf341793 .day 30, left_ff80818188d322d50188fc0cdf341793 .day 31, left_ff80818188d322d50188fc0cdf341793 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文
第四十三条　常务委员会会议通过的地方性法规及公告，应当于通过后十五日内，由省主要新闻媒体予以公布；通过的决议、决定和人事任免事项，应当于通过的当日或者次日，由省主要新闻媒体予以公布。
期限余量 · 「十五日内」
-/
def left_2c90e5ba6200715a0164e9a943ab087a := remaining .day 15
theorem rule_2c90e5ba6200715a0164e9a943ab087a (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a0164e9a943ab087a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba6200715a0164e9a943ab087a .day 14, left_2c90e5ba6200715a0164e9a943ab087a .day 15, left_2c90e5ba6200715a0164e9a943ab087a .day 16, left_2c90e5ba6200715a0164e9a943ab087a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文
第九条　人民防空工程的所属关系变更的，应当自变更之日起30日内，办理人民防空工程所属关系和档案移交手续。
除人民防空主管部门管理的人民防空工程外，其他人民防空工程的所属关系变更的，应当报当地人民防空主管部门备案。
期限余量 · 「自变更之日起30日内」
-/
def left_4028abcc61277793016127f5d3053611 := remaining .day 30
theorem rule_4028abcc61277793016127f5d3053611 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f5d3053611 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f5d3053611 .day 29, left_4028abcc61277793016127f5d3053611 .day 30, left_4028abcc61277793016127f5d3053611 .day 31, left_4028abcc61277793016127f5d3053611 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文
第二十五条　违反本条例第九条规定的，由县级以上人民政府价格主管部门责令改正；限期退还多收的费用，期限届满没有退还的，予以没收；并处违法所得一倍以上三倍以下罚款。没有违法所得的，处50万元以下的罚款；情节较重的处50万元以上150万元以下的罚款；情节严重的处150万元以上300万元以下的罚款。
罚款区间 · 「150万元以上300万元以下的罚款」
-/
def fine_4028abcc6127779301612874e80132d0 := inBand 150000000 300000000
theorem rule_4028abcc6127779301612874e80132d0 (fen : Nat) :
    fine_4028abcc6127779301612874e80132d0 fen = true ↔ 150000000 ≤ fen ∧ fen - 150000000 ≤ 150000000 :=
  offset_iff 150000000 300000000 fen (by decide)
example : (fine_4028abcc6127779301612874e80132d0 149999999, fine_4028abcc6127779301612874e80132d0 150000000, fine_4028abcc6127779301612874e80132d0 300000000, fine_4028abcc6127779301612874e80132d0 300000001) =
    (false, true, true, false) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文
第四十条　企业职工可以对企（厂）务公开内容进行监督评议，提出意见建议，企业相关责任人应当在三十日内给予答复或者说明，对需要整改的事项应当采取措施及时整改。
期限余量 · 「三十日内」
-/
def left_ff808181927f0e7b0193d2530cfc3cf7 := remaining .day 30
theorem rule_ff808181927f0e7b0193d2530cfc3cf7 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193d2530cfc3cf7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0193d2530cfc3cf7 .day 29, left_ff808181927f0e7b0193d2530cfc3cf7 .day 30, left_ff808181927f0e7b0193d2530cfc3cf7 .day 31, left_ff808181927f0e7b0193d2530cfc3cf7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第二十五条　集体协商应当自一方将集体协商要约书送达对方之日起六十日内完成。根据实际情况，经双方协商同意可以适当缩短或者延长，但延长时间最长不超过三十日。
期限余量 · 「自一方将集体协商要约书送达对方之日起六十日内」
-/
def left_ff80808172b5f24f0172c57610620833 := remaining .day 60
theorem rule_ff80808172b5f24f0172c57610620833 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f0172c57610620833 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80808172b5f24f0172c57610620833 .day 59, left_ff80808172b5f24f0172c57610620833 .day 60, left_ff80808172b5f24f0172c57610620833 .day 61, left_ff80808172b5f24f0172c57610620833 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文
第十八条　申请人只需要按照办事指南提交一套申请材料。行政审批部门、承担行政审批的行业主管部门已在线收取申请材料或者通过信息共享能够获取规范化电子材料的,不得要求申请人重复提交纸质材料。
申请材料齐全、符合法定形式的,行政审批部门、承担行政审批的行业主管部门应当予以受理并出具书面凭证。申请材料存在可以当场更正的错误的，应当允许申请人当场更正。申请材料不齐全或者不符合法定形式的,应当当场书面告知申请人需要补正的全部内容；不能当场告知的，应当在五个工作日内一次性书面告知；逾期不告知的,自收到申请材料之日起即为受理。
期限余量 · 「五个工作日内」
-/
def left_ff8081818364d9030184080f289875cf := remaining .workday 5
theorem rule_ff8081818364d9030184080f289875cf (used : Nat) :
    (∃ r : Int, left_ff8081818364d9030184080f289875cf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818364d9030184080f289875cf .workday 4, left_ff8081818364d9030184080f289875cf .workday 5, left_ff8081818364d9030184080f289875cf .workday 6, left_ff8081818364d9030184080f289875cf .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文
第三十一条　供热企业违反本规定，未取得供热经营许可证从事供热经营活动的，由县级以上人民政府供热主管部门责令停止违法行为，没收违法所得，并处十万元以上五十万元以下的罚款；擅自伪造、变造、买卖、出租、出借供热经营许可证的，由县级以上人民政府供热主管部门责令停止违法行为，没收违法所得，并处五万元以上二十万元以下的罚款；情节严重的，吊销供热经营许可证。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081818364d903018407f33d977529 := inBand 5000000 20000000
theorem rule_ff8081818364d903018407f33d977529 (fen : Nat) :
    fine_ff8081818364d903018407f33d977529 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081818364d903018407f33d977529 4999999, fine_ff8081818364d903018407f33d977529 5000000, fine_ff8081818364d903018407f33d977529 20000000, fine_ff8081818364d903018407f33d977529 20000001) =
    (false, true, true, false) := by decide

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文
第十九条　水泥生产建设项目、预拌砂浆生产建设项目竣工后，其建设单位应当自竣工之日起三十日内向当地人民政府散装水泥行政主管部门备案。
期限余量 · 「自竣工之日起三十日内」
-/
def left_4028abcc61277793016127ff33ce4071 := remaining .day 30
theorem rule_4028abcc61277793016127ff33ce4071 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ff33ce4071 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ff33ce4071 .day 29, left_4028abcc61277793016127ff33ce4071 .day 30, left_4028abcc61277793016127ff33ce4071 .day 31, left_4028abcc61277793016127ff33ce4071 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文
第五十条　对完成、转化科技成果作出重要贡献人员的奖励和报酬支付期限，应当在科技成果完成单位的有关奖励制度中规定或者与相关人员签订的协议中约定。法律、法规另有规定的，从其规定。
科技成果完成单位未规定、也未与科技人员约定奖励和报酬的支付期限时，以转让、许可等方式转化科技成果取得现金收入的，科技成果完成单位应当在现金到账之日起六十日内完成对成果完成人和重要贡献人员的现金奖励。以作价入股方式转化科技成果取得股权的，应当在股权登记或变更时，完成对成果完成人或重要贡献人员的股权奖励。
期限余量 · 「六十日内」
-/
def left_4028abcc612777930161281cba2c5ded := remaining .day 60
theorem rule_4028abcc612777930161281cba2c5ded (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281cba2c5ded .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161281cba2c5ded .day 59, left_4028abcc612777930161281cba2c5ded .day 60, left_4028abcc612777930161281cba2c5ded .day 61, left_4028abcc612777930161281cba2c5ded .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文
第三十八条　违反本条例规定，监理单位未将绿色建筑等级要求实施情况纳入监理范围的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff80808174681d4a01746b79aba60bb6 := inBand 10000000 30000000
theorem rule_ff80808174681d4a01746b79aba60bb6 (fen : Nat) :
    fine_ff80808174681d4a01746b79aba60bb6 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff80808174681d4a01746b79aba60bb6 9999999, fine_ff80808174681d4a01746b79aba60bb6 10000000, fine_ff80808174681d4a01746b79aba60bb6 30000000, fine_ff80808174681d4a01746b79aba60bb6 30000001) =
    (false, true, true, false) := by decide

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文
第五十八条　网络运营者违反本条例规定，有下列行为之一的，由有关主管部门责令改正；拒不改正或者情节严重的，处五万元以上五十万元以下罚款，对直接负责的主管人员和其他直接责任人员，处一万元以上十万元以下罚款：
(一)不按照有关部门的要求对法律、行政法规禁止发布或者传输的信息,采取停止传输、消除等处置措施的；
(二)拒绝、阻碍有关部门依法实施的监督检查的；
(三)拒不向公安机关、国家安全机关提供技术支持和协助的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80808177e75f88017906dd66495b23 := inBand 1000000 10000000
theorem rule_ff80808177e75f88017906dd66495b23 (fen : Nat) :
    fine_ff80808177e75f88017906dd66495b23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808177e75f88017906dd66495b23 999999, fine_ff80808177e75f88017906dd66495b23 1000000, fine_ff80808177e75f88017906dd66495b23 10000000, fine_ff80808177e75f88017906dd66495b23 10000001) =
    (false, true, true, false) := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文
第六十六条　违反本条例规定，养老服务机构有下列行为之一的，由县级以上人民政府民政部门责令限期改正，给予警告；情节严重的，处一万元以上三万元以下的罚款。
未按照规定开展评估活动的；
人员资格不符合规定的；
未按照规定的标准提供服务的；
利用养老服务设施开展与养老服务宗旨无关的活动的；
未依照本条例规定预防和处置突发事件的；
歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益行为的；
向负责监督检查的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的；
法律、法规规定的其他违法行为。
违反本条例规定，养老服务机构的经营者侵害老年人合法权益的，依法依规惩处，并按照有关规定对相关责任人实施行业禁入措施。养老服务机构的工作人员侵害老年人合法权益，构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081817a388fca017a6004bab12666 := inBand 1000000 3000000
theorem rule_ff8081817a388fca017a6004bab12666 (fen : Nat) :
    fine_ff8081817a388fca017a6004bab12666 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817a388fca017a6004bab12666 999999, fine_ff8081817a388fca017a6004bab12666 1000000, fine_ff8081817a388fca017a6004bab12666 3000000, fine_ff8081817a388fca017a6004bab12666 3000001) =
    (false, true, true, false) := by decide

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文
第四十五条　违反本条例第三十四条规定的，由县（市、区）人民政府农业机械安全监理机构责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081817cbadfae017ccb152a794ff4 := inBand 10000 50000
theorem rule_ff8081817cbadfae017ccb152a794ff4 (fen : Nat) :
    fine_ff8081817cbadfae017ccb152a794ff4 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817cbadfae017ccb152a794ff4 9999, fine_ff8081817cbadfae017ccb152a794ff4 10000, fine_ff8081817cbadfae017ccb152a794ff4 50000, fine_ff8081817cbadfae017ccb152a794ff4 50001) =
    (false, true, true, false) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第十三条　以家庭承包方式承包土地的，颁发土地承包经营权证或者林权证等证书，应当按照下列程序办理：
（一）由发包方自土地承包合同生效之日起三十日内，向乡、镇人民政府报送土地承包方案、土地承包合同等材料；
（二）乡、镇人民政府自收到发包方报送的材料之日起十五日内，完成初审工作，对符合规定的，予以登记造册，并向县级人民政府农业、林业等农村土地承包管理部门提出颁发土地承包经营权证或者林权证等证书的书面申请；
（三）县级人民政府农业、林业等农村土地承包管理部门自收到乡、镇人民政府申报材料之日起六十日内完成审核，对符合条件的，编制登记簿，报县级人民政府。县级人民政府自收到审核材料之日起十日内，颁发土地承包经营权证或者林权证等证书。
期限余量 · 「自土地承包合同生效之日起三十日内」
-/
def left_4028abcc612777930161281a90cd5b91 := remaining .day 30
theorem rule_4028abcc612777930161281a90cd5b91 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281a90cd5b91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161281a90cd5b91 .day 29, left_4028abcc612777930161281a90cd5b91 .day 30, left_4028abcc612777930161281a90cd5b91 .day 31, left_4028abcc612777930161281a90cd5b91 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文
第二十八条　农村集体经济组织的成员有权对本组织集体资产经营管理情况提出询问，农村集体经济组织有关负责人应当在十日内作出答复。
期限余量 · 「十日内」
-/
def left_4028abcc6127779301612869a565283b := remaining .day 10
theorem rule_4028abcc6127779301612869a565283b (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612869a565283b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612869a565283b .day 9, left_4028abcc6127779301612869a565283b .day 10, left_4028abcc6127779301612869a565283b .day 11, left_4028abcc6127779301612869a565283b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文
第二十六条　县（市、区）工商行政管理部门应当为农民合作社登记提供指导和帮助。自农民合作社登记之日起二十日内，将登记信息向社会公布。
农民合作社办理工商登记、税务登记、机构代码证等免收工本费。
期限余量 · 「自农民合作社登记之日起二十日内」
-/
def left_4028abcc61277793016128193a2b5a0d := remaining .day 20
theorem rule_4028abcc61277793016128193a2b5a0d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128193a2b5a0d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128193a2b5a0d .day 19, left_4028abcc61277793016128193a2b5a0d .day 20, left_4028abcc61277793016128193a2b5a0d .day 21, left_4028abcc61277793016128193a2b5a0d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文
第六十一条　用人单位未向农民工提供符合国家标准或者行业标准的劳动防护用品和劳动防护设施的，由县级以上人民政府安全生产监督管理部门责令限期改正；逾期不改正的，责令停产停业整顿，可以并处五万元以下罚款。
用人单位未对从事接触职业病危害作业的农民工进行职业健康检查的，由县级以上人民政府安全生产监督管理部门责令限期改正，给予警告，可以并处五万元以上十万元以下罚款。
用人单位违反劳动安全生产规定造成农民工伤害事故的，由县级以上人民政府安全生产监督管理部门依法处罚。
用人单位未按时足额缴纳社会保险费的，依照《中华人民共和国社会保险法》的有关规定追究法律责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181927f12760193d2517b883bcc := inBand 5000000 10000000
theorem rule_ff808181927f12760193d2517b883bcc (fen : Nat) :
    fine_ff808181927f12760193d2517b883bcc fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f12760193d2517b883bcc 4999999, fine_ff808181927f12760193d2517b883bcc 5000000, fine_ff808181927f12760193d2517b883bcc 10000000, fine_ff808181927f12760193d2517b883bcc 10000001) =
    (false, true, true, false) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文
第五十四条　违反本条例规定，接收未经指定通道通过道路运输进入本省的动物的，由县级以上人民政府农业农村主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f12760193afb7d867548b := inBand 1000000 5000000
theorem rule_ff808181927f12760193afb7d867548b (fen : Nat) :
    fine_ff808181927f12760193afb7d867548b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f12760193afb7d867548b 999999, fine_ff808181927f12760193afb7d867548b 1000000, fine_ff808181927f12760193afb7d867548b 5000000, fine_ff808181927f12760193afb7d867548b 5000001) =
    (false, true, true, false) := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第十九条　劳动和社会保障行政部门对立案查处的案件，应当自立案之日起三十日内结案；特别复杂的案件，经上级劳动和社会保障行政部门批准，可以延长三十日。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc612777930161287697f93483 := remaining .day 30
theorem rule_4028abcc612777930161287697f93483 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287697f93483 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161287697f93483 .day 29, left_4028abcc612777930161287697f93483 .day 30, left_4028abcc612777930161287697f93483 .day 31, left_4028abcc612777930161287697f93483 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第三十二条　医调委应当自调解申请受理之日起三十个工作日内完成调解。需要进行医疗损害鉴定的，鉴定时间不计入调解期限。因特殊情况需要延长调解期限的，医调委和医患双方可以约定延长调解期限。超过调解期限未达成调解协议的，视为调解不成。
期限余量 · 「自调解申请受理之日起三十个工作日内」
-/
def left_ff808181806420f3018068f4a8980e02 := remaining .workday 30
theorem rule_ff808181806420f3018068f4a8980e02 (used : Nat) :
    (∃ r : Int, left_ff808181806420f3018068f4a8980e02 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff808181806420f3018068f4a8980e02 .workday 29, left_ff808181806420f3018068f4a8980e02 .workday 30, left_ff808181806420f3018068f4a8980e02 .workday 31, left_ff808181806420f3018068f4a8980e02 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文
第四十四条　违反本条例规定，有下列行为之一的，由配套工程所在地县级以上人民政府确定的监督管理部门责令停止违法行为，采取补救措施，并按照下列规定处罚；构成犯罪的，依法追究刑事责任：
（一）在明渠段游泳、垂钓、滑冰、洗涤、放生的，处二百元以上五百元以下罚款；放生外来物种的，按照国家有关法律法规予以处罚；
（二）破坏安全隔离设施、擅自进入隔离区域的，处二百元以上五百元以下罚款；
（三）妨碍、阻碍配套工程运行机构进行日常巡查、检查、监测、维护和检修等作业活动的，处二百元以上一千元以下罚款；
（四）移动、覆盖、涂改、损毁标志物的，处二百元以上二千元以下罚款；
（五）在管道、暗涵上方地面及其边线两侧向外延伸各五米范围内，种植根系深达管道、暗涵埋设部位的植物的，处二百元以上一千元以下罚款；新建、扩建超过荷载标准的建筑物、构筑物，堆放超过荷载标准的重物，行驶超过荷载标准的车辆的，处二千元以上五千元以下罚款；
（六）损毁、堵塞截污导流工程，造成严重后果或者不采取补救措施的，处五千元以上一万元以下罚款；
（七）在配套工程保护范围内爆破、打井、采矿、取土、采石、采砂、钻探、挖塘、挖沟等，影响工程运行，危害工程安全、供水安全的，处一万元以上五万元以下罚款；
（八）侵占、损毁或者擅自使用、操作专用输电线路、专用通信线路以及水文水质监测、水量计量、工程控制、堤防护岸、闸门等设施的，处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a0196f5bb13d84 := inBand 200000 500000
theorem rule_ff8081819ff54a6401a0196f5bb13d84 (fen : Nat) :
    fine_ff8081819ff54a6401a0196f5bb13d84 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a0196f5bb13d84 199999, fine_ff8081819ff54a6401a0196f5bb13d84 200000, fine_ff8081819ff54a6401a0196f5bb13d84 500000, fine_ff8081819ff54a6401a0196f5bb13d84 500001) =
    (false, true, true, false) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第二十条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff80808177e75f88017906f83c1e5c02 := remaining .day 3
theorem rule_ff80808177e75f88017906f83c1e5c02 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017906f83c1e5c02 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80808177e75f88017906f83c1e5c02 .day 2, left_ff80808177e75f88017906f83c1e5c02 .day 3, left_ff80808177e75f88017906f83c1e5c02 .day 4, left_ff80808177e75f88017906f83c1e5c02 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十五条　经营者违反本条例第二十二条第（一）、（二）、（三）、（四）项规定的，可处一万元以上五万元以下罚款；违反第（五）、（六）、（七）项规定的，可处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818e750aac018ebc8ac39f6835 := inBand 1000000 5000000
theorem rule_ff8081818e750aac018ebc8ac39f6835 (fen : Nat) :
    fine_ff8081818e750aac018ebc8ac39f6835 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818e750aac018ebc8ac39f6835 999999, fine_ff8081818e750aac018ebc8ac39f6835 1000000, fine_ff8081818e750aac018ebc8ac39f6835 5000000, fine_ff8081818e750aac018ebc8ac39f6835 5000001) =
    (false, true, true, false) := by decide

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文
第六十条　违反本条例规定，节能灯、电池的生产销售者拒绝回收废旧节能灯、废旧电池的，由县级以上人民政府有关主管部门责令改正；拒不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff808181a144173201a1536146163842 := inBand 300000 1000000
theorem rule_ff808181a144173201a1536146163842 (fen : Nat) :
    fine_ff808181a144173201a1536146163842 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff808181a144173201a1536146163842 299999, fine_ff808181a144173201a1536146163842 300000, fine_ff808181a144173201a1536146163842 1000000, fine_ff808181a144173201a1536146163842 1000001) =
    (false, true, true, false) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文
第三十一条　制定机关根据书面审查意见修改或者废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人民代表大会常务委员会书面报告有关情况。
制定机关应当将修改或者废止规范性文件的决定、修改后的规范性文件，依照本条例的规定报送备案。
期限余量 · 「自规范性文件修改或者废止之日起三十日内」
-/
def left_ff808181927f0e7b0192adaa21b95f6d := remaining .day 30
theorem rule_ff808181927f0e7b0192adaa21b95f6d (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192adaa21b95f6d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0192adaa21b95f6d .day 29, left_ff808181927f0e7b0192adaa21b95f6d .day 30, left_ff808181927f0e7b0192adaa21b95f6d .day 31, left_ff808181927f0e7b0192adaa21b95f6d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文
第十五条　系统成员变更名称、地址等事项的，应当自变更之日起三十日内向省人民政府技术监督部门备案。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff808181927f09310193d24fd04a1dbb := remaining .day 30
theorem rule_ff808181927f09310193d24fd04a1dbb (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193d24fd04a1dbb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f09310193d24fd04a1dbb .day 29, left_ff808181927f09310193d24fd04a1dbb .day 30, left_ff808181927f09310193d24fd04a1dbb .day 31, left_ff808181927f09310193d24fd04a1dbb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文
第六十七条　违反本条例规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由环境卫生主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff808181a1440cda01a1535edfb1349b := inBand 10000000 100000000
theorem rule_ff808181a1440cda01a1535edfb1349b (fen : Nat) :
    fine_ff808181a1440cda01a1535edfb1349b fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181a1440cda01a1535edfb1349b 9999999, fine_ff808181a1440cda01a1535edfb1349b 10000000, fine_ff808181a1440cda01a1535edfb1349b 100000000, fine_ff808181a1440cda01a1535edfb1349b 100000001) =
    (false, true, true, false) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文
第五十六条　违反本条例规定，在山体崩塌、滑坡危险区、泥石流隐患区内从事采矿、爆破、削坡、堆放渣石、引排水等可能引发地质灾害活动的，由县级以上人民政府有关部门责令停止违法行为，没收违法所得，对个人处三万元以上五万元以下罚款，对单位处十万元以上二十万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161281add3b5bea := inBand 3000000 5000000
theorem rule_4028abcc612777930161281add3b5bea (fen : Nat) :
    fine_4028abcc612777930161281add3b5bea fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161281add3b5bea 2999999, fine_4028abcc612777930161281add3b5bea 3000000, fine_4028abcc612777930161281add3b5bea 5000000, fine_4028abcc612777930161281add3b5bea 5000001) =
    (false, true, true, false) := by decide

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文
第四十一条　省人民政府制定的重大经济政策规范性文件应当自公布之日起三十日内，报送省人民代表大会常务委员会备案。
省人民政府有关部门制定并依法公开的经济政策规范性文件，应当自公布之日起十五日内，报送省人民代表大会财政经济委员会。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181a1440bbc01a152199a9f255c := remaining .day 30
theorem rule_ff808181a1440bbc01a152199a9f255c (used : Nat) :
    (∃ r : Int, left_ff808181a1440bbc01a152199a9f255c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181a1440bbc01a152199a9f255c .day 29, left_ff808181a1440bbc01a152199a9f255c .day 30, left_ff808181a1440bbc01a152199a9f255c .day 31, left_ff808181a1440bbc01a152199a9f255c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第五十九条　确认土地所有权和使用权应当进行界址认定。与土地权属界线相邻的土地所有权人、使用权人，应当按照自然资源主管部门下达的指界通知书要求参加指界。对土地权属界线没有异议的，应当在界址表上签字或者盖章。
对无正当理由不参加指界的，由自然资源主管部门根据有关地籍资料、现状界址及当事人指认，划定土地权属界线，并将土地权属界线认定书以书面形式送达或者公告送达的方式通知相邻利害关系人。
对土地权属界线认定书有异议的，可以自送达之日起十五日内提出划界复核申请。划界复核的费用由申请人承担。
期限余量 · 「自送达之日起十五日内」
-/
def left_ff80818180641f88018068eead877c31 := remaining .day 15
theorem rule_ff80818180641f88018068eead877c31 (used : Nat) :
    (∃ r : Int, left_ff80818180641f88018068eead877c31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818180641f88018068eead877c31 .day 14, left_ff80818180641f88018068eead877c31 .day 15, left_ff80818180641f88018068eead877c31 .day 16, left_ff80818180641f88018068eead877c31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文
第七十七条　违反本条例规定，将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于土地复垦的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff808181a1440bbc01a1535f49f2335b := inBand 10000000 100000000
theorem rule_ff808181a1440bbc01a1535f49f2335b (fen : Nat) :
    fine_ff808181a1440bbc01a1535f49f2335b fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181a1440bbc01a1535f49f2335b 9999999, fine_ff808181a1440bbc01a1535f49f2335b 10000000, fine_ff808181a1440bbc01a1535f49f2335b 100000000, fine_ff808181a1440bbc01a1535f49f2335b 100000001) =
    (false, true, true, false) := by decide

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文
第四十二条　县级以上人民政府水行政主管部门应当加强取水井管理，建立信息管理系统，严格落实取水井登记、建档、认证和监督管理制度。
依法需要关停、报废或者未建成已经停工的取水井，产权单位或者个人应当在停止取水或者停工之日起三十日内向省人民政府水行政主管部门申请注销取水许可证或者废止取水申请批准文件，并在取水井所在地县级人民政府水行政主管部门的监督下实施封闭。
期限余量 · 「三十日内」
-/
def left_ff808181a1440cda01a15360dec634b6 := remaining .day 30
theorem rule_ff808181a1440cda01a15360dec634b6 (used : Nat) :
    (∃ r : Int, left_ff808181a1440cda01a15360dec634b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181a1440cda01a15360dec634b6 .day 29, left_ff808181a1440cda01a15360dec634b6 .day 30, left_ff808181a1440cda01a15360dec634b6 .day 31, left_ff808181a1440cda01a15360dec634b6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第六十条　对报请批准的地方性法规、自治条例和单行条例，一般经一次常务委员会会议审查即交付表决。
报请批准的地方性法规、自治条例和单行条例及其审查意见的报告，经常务委员会会议审查后，由法制委员会、民族侨务外事委员会分别提出批准或者不予批准的决定草案，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
省人民代表大会常务委员会对报请批准的地方性法规、自治条例和单行条例作出的批准或者不予批准的决定，应当自作出批准或者不予批准决定之日起七日内书面通知报请机关。
期限余量 · 「自作出批准或者不予批准决定之日起七日内」
-/
def left_ff80818189b5c330018a02bed3e73934 := remaining .day 7
theorem rule_ff80818189b5c330018a02bed3e73934 (used : Nat) :
    (∃ r : Int, left_ff80818189b5c330018a02bed3e73934 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818189b5c330018a02bed3e73934 .day 6, left_ff80818189b5c330018a02bed3e73934 .day 7, left_ff80818189b5c330018a02bed3e73934 .day 8, left_ff80818189b5c330018a02bed3e73934 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第四十三条　地方金融组织违反本条例有关规定的，地方金融监管机构可以对负有直接责任的董事、监事、高级管理人员和其他直接责任人员给予警告，并处十万元以上二十万元以下的罚款；情节严重的，给予警告，并处二十万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_2c90e5b9617a3e490161881c53770190 := inBand 20000000 50000000
theorem rule_2c90e5b9617a3e490161881c53770190 (fen : Nat) :
    fine_2c90e5b9617a3e490161881c53770190 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_2c90e5b9617a3e490161881c53770190 19999999, fine_2c90e5b9617a3e490161881c53770190 20000000, fine_2c90e5b9617a3e490161881c53770190 50000000, fine_2c90e5b9617a3e490161881c53770190 50000001) =
    (false, true, true, false) := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文
第二十一条　新建地方铁路和专用铁路经竣工验收合格后，应当向省铁路管理机构申请地方铁路临时运输营业许可。省铁路管理机构应当自受理申请之日起二十日内核发临时运输营业许可证。
临时运输营业许可证有效期为一年，地方铁路运输企业应当在有效期届满三十日前向省铁路管理机构申请地方铁路运输营业许可。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc612777930161286835b826e7 := remaining .day 20
theorem rule_4028abcc612777930161286835b826e7 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286835b826e7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161286835b826e7 .day 19, left_4028abcc612777930161286835b826e7 .day 20, left_4028abcc612777930161286835b826e7 .day 21, left_4028abcc612777930161286835b826e7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文
第十四条　省人民政府地质矿产行政主管部门应当自接到申请人办理地热资源探矿权或者地热资源采矿权申请材料之日起四十日内审查完毕。对符合法定条件和标准的，颁发地热资源勘查许可证或者地热资源采矿许可证；对不符合法定条件和标准的，应当向申请人书面说明理由。
期限余量 · 「自接到申请人办理地热资源探矿权或者地热资源采矿权申请材料之日起四十日内」
-/
def left_4028abcc61277793016127fa1e773ae3 := remaining .day 40
theorem rule_4028abcc61277793016127fa1e773ae3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fa1e773ae3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (left_4028abcc61277793016127fa1e773ae3 .day 39, left_4028abcc61277793016127fa1e773ae3 .day 40, left_4028abcc61277793016127fa1e773ae3 .day 41, left_4028abcc61277793016127fa1e773ae3 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第九条　地质勘查单位变更名称、地址、法定代表人或者业务范围的，应当自批准之日起三十日内持有关批准文件，向原核发地质勘查资格证书的部门申请办理变更登记手续。
期限余量 · 「自批准之日起三十日内」
-/
def left_4028abcc6127779301612873b2be31a8 := remaining .day 30
theorem rule_4028abcc6127779301612873b2be31a8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612873b2be31a8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612873b2be31a8 .day 29, left_4028abcc6127779301612873b2be31a8 .day 30, left_4028abcc6127779301612873b2be31a8 .day 31, left_4028abcc6127779301612873b2be31a8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文
第十一条　对依法由省人民政府地震工作主管部门审定的建设工程地震安全性评价报告，应当自收到评价报告之日起15日内完成审定工作，确定建设工程的抗震设防要求。
期限余量 · 「自收到评价报告之日起15日内」
-/
def left_ff80818188d322d50188fc0cde65178b := remaining .day 15
theorem rule_ff80818188d322d50188fc0cde65178b (used : Nat) :
    (∃ r : Int, left_ff80818188d322d50188fc0cde65178b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188d322d50188fc0cde65178b .day 14, left_ff80818188d322d50188fc0cde65178b .day 15, left_ff80818188d322d50188fc0cde65178b .day 16, left_ff80818188d322d50188fc0cde65178b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文
第六十一条　违反本条例规定，未在指定的地点分类投放生活垃圾的，由生活垃圾管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181a1440cda01a153600f8d34aa := inBand 5000000 50000000
theorem rule_ff808181a1440cda01a153600f8d34aa (fen : Nat) :
    fine_ff808181a1440cda01a153600f8d34aa fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181a1440cda01a153600f8d34aa 4999999, fine_ff808181a1440cda01a153600f8d34aa 5000000, fine_ff808181a1440cda01a153600f8d34aa 50000000, fine_ff808181a1440cda01a153600f8d34aa 50000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文
第六十二条　临时建设工程规划许可证的使用期限不得超过二年。确实需要延长使用期限的，应当在有效期届满之日三十日前，向批准机关申请延续手续，经批准可以延续一次，但延长期限不得超过二年。
临时建设工程建设规划许可证使用期限届满，或者因城乡规划建设需要，原批准机关通知提前终止的，建设单位应当自届满之日或者接到通知之日起十五日内自行拆除临时建设并清理场地。
期限余量 · 「自届满之日或者接到通知之日起十五日内」
-/
def left_4028abcc612777930161287fc04839bd := remaining .day 15
theorem rule_4028abcc612777930161287fc04839bd (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287fc04839bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161287fc04839bd .day 14, left_4028abcc612777930161287fc04839bd .day 15, left_4028abcc612777930161287fc04839bd .day 16, left_4028abcc612777930161287fc04839bd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第五十五条　违反本条例规定，擅自移动、覆盖、涂改、拆除、损毁地下管线的安全警示标志的，由县级以上人民政府城市地下管线行业主管部门责令限期改正，恢复原状。拒不改正的，处五千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_4028abcc6127779301612804a9974648 := inBand 500000 1000000
theorem rule_4028abcc6127779301612804a9974648 (fen : Nat) :
    fine_4028abcc6127779301612804a9974648 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612804a9974648 499999, fine_4028abcc6127779301612804a9974648 500000, fine_4028abcc6127779301612804a9974648 1000000, fine_4028abcc6127779301612804a9974648 1000001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第十九条　设置大型户外广告，应当向市容和环境卫生行政主管部门提出书面申请，并提供广告设置的位置、规格、色彩及效果图等资料。市容和环境卫生行政主管部门应当自接到申请之日起十个工作日内做出书面答复。经市容和环境卫生行政主管部门同意的，依照有关规定办理审批手续。大型户外广告的界定，由设区的市人民政府规定。
未经市容和环境卫生行政主管部门同意，擅自设置大型户外广告的，责令限期拆除，处以五千元以上一万元以下罚款。未按照市容和环境卫生行政主管部门批准内容设置的，责令改正。
期限余量 · 「自接到申请之日起十个工作日内」
-/
def left_ff8081819ff54a6401a0196e30833d7f := remaining .workday 10
theorem rule_ff8081819ff54a6401a0196e30833d7f (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0196e30833d7f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819ff54a6401a0196e30833d7f .workday 9, left_ff8081819ff54a6401a0196e30833d7f .workday 10, left_ff8081819ff54a6401a0196e30833d7f .workday 11, left_ff8081819ff54a6401a0196e30833d7f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文
第二十七条　违反本条例规定，破坏或者擅自改变基本农田保护标志的，由县级以上人民政府土地行政主管部门或者农业行政主管部门责令恢复原状或者赔偿损失，可处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_4028abcc6127779301612877f96d35e6 := inBand 50000 100000
theorem rule_4028abcc6127779301612877f96d35e6 (fen : Nat) :
    fine_4028abcc6127779301612877f96d35e6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc6127779301612877f96d35e6 49999, fine_4028abcc6127779301612877f96d35e6 50000, fine_4028abcc6127779301612877f96d35e6 100000, fine_4028abcc6127779301612877f96d35e6 100001) =
    (false, true, true, false) := by decide

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文
第六十条　违反本条例规定，涂污、损坏、擅自移动或者拆除大运河物质文化遗产保护标志、界桩的，由公安机关、文物主管部门给予警告，责令改正；拒不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181806420f3018068ec40920322 := inBand 100000 1000000
theorem rule_ff808181806420f3018068ec40920322 (fen : Nat) :
    fine_ff808181806420f3018068ec40920322 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181806420f3018068ec40920322 99999, fine_ff808181806420f3018068ec40920322 100000, fine_ff808181806420f3018068ec40920322 1000000, fine_ff808181806420f3018068ec40920322 1000001) =
    (false, true, true, false) := by decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文
第十五条　公示期满没有异议或者经审查异议不成立的，县（市、区）综治机构应当以书面形式作出确认决定；不予确认的，应当自作出不予确认决定之日起三日内向申报人作出书面说明。
期限余量 · 「自作出不予确认决定之日起三日内」
-/
def left_4028abcc61277793016128189a3a5954 := remaining .day 3
theorem rule_4028abcc61277793016128189a3a5954 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128189a3a5954 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016128189a3a5954 .day 2, left_4028abcc61277793016128189a3a5954 .day 3, left_4028abcc61277793016128189a3a5954 .day 4, left_4028abcc61277793016128189a3a5954 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文
第五十条　妇女联合会接到侵害妇女合法权益投诉的，应当及时受理，并有权要求和协助有关部门或者单位调查处理。有关部门或者单位应当依法查处，并在六十日内予以反馈。
违反前款规定，有关部门或者单位不予查处和反馈的，妇女联合会有权建议上级主管部门或者责任人所在单位对直接负责的主管人员和其他直接责任人员给予行政处分。
期限余量 · 「六十日内」
-/
def left_4028abcc61277793016128300b617394 := remaining .day 60
theorem rule_4028abcc61277793016128300b617394 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128300b617394 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016128300b617394 .day 59, left_4028abcc61277793016128300b617394 .day 60, left_4028abcc61277793016128300b617394 .day 61, left_4028abcc61277793016128300b617394 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第八十八条　违反本条例规定，矿山、金属冶炼或者用于生产、储存、装卸危险物品的建设项目竣工后，未按照要求安排试运行的，责令停产停业整顿，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081818e750aac018ecc5bf240255e := inBand 5000000 10000000
theorem rule_ff8081818e750aac018ecc5bf240255e (fen : Nat) :
    fine_ff8081818e750aac018ecc5bf240255e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818e750aac018ecc5bf240255e 4999999, fine_ff8081818e750aac018ecc5bf240255e 5000000, fine_ff8081818e750aac018ecc5bf240255e 10000000, fine_ff8081818e750aac018ecc5bf240255e 10000001) =
    (false, true, true, false) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第十四条　省宗教团体拟依法设立宗教院校的，应当向省宗教事务部门提出申请，省宗教事务部门应当自收到申请之日起三十日内提出意见，报国家宗教事务部门审批。
宗教院校变更校址、校名、隶属关系、培养目标、学制、办学规模等以及合并、分设和终止，应当按照前款规定的程序办理。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8081817e9b236f017ea50d7a430125 := remaining .day 30
theorem rule_ff8081817e9b236f017ea50d7a430125 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b236f017ea50d7a430125 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e9b236f017ea50d7a430125 .day 29, left_ff8081817e9b236f017ea50d7a430125 .day 30, left_ff8081817e9b236f017ea50d7a430125 .day 31, left_ff8081817e9b236f017ea50d7a430125 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文
第三十条　城市新建民用建筑，违反国家和本办法规定，不修建或者少修建防空地下室的，由县级以上人民政府人民防空主管部门对当事人给予警告，责令限期修建；逾期不修建的，应当按照应建防空地下室建筑面积和规定标准缴纳易地建设费，并可以按下列规定处以罚款：
（一）应建未建面积不到500平方米的，处3万元以下罚款；
（二）应建未建面积在500平方米以上不到1000平方米的，处3万元以上5万元以下罚款；
（三）应建未建面积在1000平方米以上的，处5万元以上10万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def fine_ff8081818180a12d01818a9a55cf64db := inBand 3000000 5000000
theorem rule_ff8081818180a12d01818a9a55cf64db (fen : Nat) :
    fine_ff8081818180a12d01818a9a55cf64db fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081818180a12d01818a9a55cf64db 2999999, fine_ff8081818180a12d01818a9a55cf64db 3000000, fine_ff8081818180a12d01818a9a55cf64db 5000000, fine_ff8081818180a12d01818a9a55cf64db 5000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第七十条　常务委员会组成人员的审议意见以及本级人民政府、人民法院、人民检察院对组成人员审议意见的研究处理情况、执行决议情况的报告，在相关主任会议或常务委员会会议审议结束后十五日内予以公布。
期限余量 · 「十五日内」
-/
def left_ff8081817f3b2e8d017f4edd866c5710 := remaining .day 15
theorem rule_ff8081817f3b2e8d017f4edd866c5710 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b2e8d017f4edd866c5710 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817f3b2e8d017f4edd866c5710 .day 14, left_ff8081817f3b2e8d017f4edd866c5710 .day 15, left_ff8081817f3b2e8d017f4edd866c5710 .day 16, left_ff8081817f3b2e8d017f4edd866c5710 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文
第三十三条　用人单位招用劳动者应当与其订立书面劳动合同，并自用工之日起30日内为劳动者办理就业登记手续。用人单位与劳动者终止或者解除劳动关系的，应当在终止或者解除劳动关系后15日内为劳动者办理失业登记手续。
期限余量 · 「自用工之日起30日内」
-/
def left_4028abcc61277793016128093f6b4b28 := remaining .day 30
theorem rule_4028abcc61277793016128093f6b4b28 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128093f6b4b28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128093f6b4b28 .day 29, left_4028abcc61277793016128093f6b4b28 .day 30, left_4028abcc61277793016128093f6b4b28 .day 31, left_4028abcc61277793016128093f6b4b28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第三十四条　企业、事业单位、社会组织制定、修改涉及职工切身利益的规章制度，或者决定涉及职工切身利益的重大事项时，应当有工会代表参加。
工会有权对有关工资、福利、劳动安全卫生、工作时间、休息休假、女职工保护和社会保险等事项提出建议，用人单位应当自收到建议之日起十五日内以书面形式予以答复。
期限余量 · 「自收到建议之日起十五日内」
-/
def left_ff808181927f0e7b0193b8ac132c75cd := remaining .day 15
theorem rule_ff808181927f0e7b0193b8ac132c75cd (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b8ac132c75cd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0193b8ac132c75cd .day 14, left_ff808181927f0e7b0193b8ac132c75cd .day 15, left_ff808181927f0e7b0193b8ac132c75cd .day 16, left_ff808181927f0e7b0193b8ac132c75cd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第三十八条　招标人和中标人应当自中标通知书发出之日起三十日内，按照中标通知书指定的时间、地点，并根据招标文件和中标人的投标文件签订书面合同。在订立合同时，招标人和中标人都不得向对方提出招标文件以外的要求，不得再行订立背离合同实质性内容的其他协议。
期限余量 · 「自中标通知书发出之日起三十日内」
-/
def left_ff808181907351a50190fdbe6c395c00 := remaining .day 30
theorem rule_ff808181907351a50190fdbe6c395c00 (used : Nat) :
    (∃ r : Int, left_ff808181907351a50190fdbe6c395c00 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181907351a50190fdbe6c395c00 .day 29, left_ff808181907351a50190fdbe6c395c00 .day 30, left_ff808181907351a50190fdbe6c395c00 .day 31, left_ff808181907351a50190fdbe6c395c00 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文
第四十四条　文物商店销售的文物，在销售前应当经省人民政府文物行政主管部门审核。省人民政府文物行政主管部门应当自收到文物商店申请之日起十日内完成审核工作，并以书面形式答复申请人。
拍卖企业拍卖的文物，在拍卖前应当经省人民政府文物行政主管部门审核，并报国务院文物行政主管部门备案。
文物商店购买、销售文物和拍卖企业拍卖文物，应当依照国家有关规定作出记录，并在三个月内将记录报原审核的文物行政主管部门备案。
期限余量 · 「自收到文物商店申请之日起十日内」
-/
def left_ff8081817cbadfae017ccb1d393150b6 := remaining .day 10
theorem rule_ff8081817cbadfae017ccb1d393150b6 (used : Nat) :
    (∃ r : Int, left_ff8081817cbadfae017ccb1d393150b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817cbadfae017ccb1d393150b6 .day 9, left_ff8081817cbadfae017ccb1d393150b6 .day 10, left_ff8081817cbadfae017ccb1d393150b6 .day 11, left_ff8081817cbadfae017ccb1d393150b6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文
第五条　上级国家机关所作的决议、决定、命令和指示，如有不适合自治县实际情况的，自治县的自治机关可以报经该上级国家机关批准，变通执行或者停止执行；该上级国家机关应当在收到报告之日起六十日内给予答复。
期限余量 · 「六十日内」
-/
def left_4028abcc6127779301612877441d3535 := remaining .day 60
theorem rule_4028abcc6127779301612877441d3535 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612877441d3535 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612877441d3535 .day 59, left_4028abcc6127779301612877441d3535 .day 60, left_4028abcc6127779301612877441d3535 .day 61, left_4028abcc6127779301612877441d3535 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文
第二十四条　违反本办法第十五条第二款规定的，由县级以上人民政府气象主管机构按照权限责令改正，给予警告，可以并处五千元以上三万元以下的罚款；情节严重的，处以三万元以上十万元以下的罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff8081818c24df58018ca4f9c95f5147 := inBand 3000000 10000000
theorem rule_ff8081818c24df58018ca4f9c95f5147 (fen : Nat) :
    fine_ff8081818c24df58018ca4f9c95f5147 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081818c24df58018ca4f9c95f5147 2999999, fine_ff8081818c24df58018ca4f9c95f5147 3000000, fine_ff8081818c24df58018ca4f9c95f5147 10000000, fine_ff8081818c24df58018ca4f9c95f5147 10000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文
第二十五条　违反本办法规定有下列行为之一的，由劳动行政主管部门按照下述规定处理：
（一）矿山建设工程与安全有关的设施的设计审查和竣工验收，未经劳动行政主管部门参加或者经审查、验收不符合矿山安全规程和行业技术规范，矿山企业主管部门擅自批准设计或者批准投入生产的，提请县级以上人民政府决定该项批准无效；
（二）擅自修改、变更已经批准的矿山建设工程设计文件涉及安全设施的，责令改正，并处一万元以上五万元以下罚款；
（三）矿山建设工程施工单位未取得安全资格证书施工的，以及矿山建设单位与未取得矿山建设工程施工安全资格证书的单位签订施工合同施工的，责令停止施工，并分别处一万元以上五万元以下罚款；
（四）矿长未取得矿长安全技术资格证书上岗或者特种作业人员未取得操作资格证书上岗作业的，责令限期改正，逾期不改的，对矿山企业处以五千元以上二万元以下罚款，并提请县级以上人民政府决定责令停产，调整配备合格人员后，方可恢复生产；
（五）矿山企业收到《矿山安全监督指令书》后，逾期不整改的，处五千元以上五万元以下罚款；
（六）矿山企业作业环境不符合国家或者行业安全标准的，责令限期改正，逾期不改的，处五千元以上五万元以下罚款。
对有上述行为之一的主管人员和直接责任人员，视情节轻重，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc612777930161286e65292ca5 := inBand 500000 2000000
theorem rule_4028abcc612777930161286e65292ca5 (fen : Nat) :
    fine_4028abcc612777930161286e65292ca5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc612777930161286e65292ca5 499999, fine_4028abcc612777930161286e65292ca5 500000, fine_4028abcc612777930161286e65292ca5 2000000, fine_4028abcc612777930161286e65292ca5 2000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第十三条　公安机关交通管理部门实行办理车辆牌证时限公开承诺制。对申请材料齐全、符合法定形式的，应当在一个工作日内办理完毕；申请材料不齐全或者不符合法定形式的，应当当场一次告知申请人需补正的全部内容。
期限余量 · 「一个工作日内」
-/
def left_ff8081817cbadfae017ccb171a485044 := remaining .workday 1
theorem rule_ff8081817cbadfae017ccb171a485044 (used : Nat) :
    (∃ r : Int, left_ff8081817cbadfae017ccb171a485044 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081817cbadfae017ccb171a485044 .workday 0, left_ff8081817cbadfae017ccb171a485044 .workday 1, left_ff8081817cbadfae017ccb171a485044 .workday 2, left_ff8081817cbadfae017ccb171a485044 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文
第四十五条　违反本办法第二十条的规定，未经人民政府水行政主管部门对其工程建设方案审查同意或者未按照审查批准的位置、界限施工，在河道、湖泊管理范围内从事工程设施建设活动的，责令停止违法行为，补办审查同意或者审查批准手续；工程设施建设严重影响防洪的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由建设单位承担；影响行洪但尚可采取补救措施的，责令限期采取补救措施，可以处一万元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081818c24da9e018ca90ab26f0360 := inBand 1000000 3000000
theorem rule_ff8081818c24da9e018ca90ab26f0360 (fen : Nat) :
    fine_ff8081818c24da9e018ca90ab26f0360 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c24da9e018ca90ab26f0360 999999, fine_ff8081818c24da9e018ca90ab26f0360 1000000, fine_ff8081818c24da9e018ca90ab26f0360 3000000, fine_ff8081818c24da9e018ca90ab26f0360 3000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文
第二十条　当事人对公安机关依照本办法的规定给予的拘留处罚不服的，可以自接到处罚决定通知之日起五日内，向上一级公安机关提出申诉，上一级公安机关应当自接到申诉之日起五日内作出裁决。对上一级公安机关裁决不服的，可以自接到裁决通知之日起五日内，向人民法院提起诉讼。
期限余量 · 「自接到处罚决定通知之日起五日内」
-/
def left_ff8081818e750aac018ebc9bff53693b := remaining .day 5
theorem rule_ff8081818e750aac018ebc9bff53693b (used : Nat) :
    (∃ r : Int, left_ff8081818e750aac018ebc9bff53693b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818e750aac018ebc9bff53693b .day 4, left_ff8081818e750aac018ebc9bff53693b .day 5, left_ff8081818e750aac018ebc9bff53693b .day 6, left_ff8081818e750aac018ebc9bff53693b .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文
第二十二条　违反本条例第十八条规定的，由县级以上人民政府林业主管部门或者其委托的林业工作机构按照下列规定处理：
（一）在封育区放牧或者散放牲畜的，责令其停止违法行为。拒不改正的，可按每只（头）牲畜处以三十元以上一百元以下罚款；致使植被受到破坏的，责令限期恢复植被，造成损失的，依法承担赔偿责任。致使森林、林木受到毁坏的，依法赔偿损失；补种毁坏株数一倍以上三倍以下的树木。拒不补种树木或者补种不符合国家有关规定的，由县级以上人民政府林业主管部门组织代为补种，所需费用由违法者支付；
（二）森林防火期未经批准擅自野外用火的，依照森林法律、法规的规定进行处罚；
（三）在封育区擅自砍柴、割草、采挖树木和其他植物以及毁林开垦、采石、采砂、取土的，依照森林法律、法规的规定进行处罚；
（四）在封育区非法猎捕野生动物的，依照野生动物保护法律、法规的规定进行处罚；
（五）擅自移动或者毁坏封山育林标牌、界桩及其他封山育林设施的，责令其限期恢复原状；逾期不恢复原状的，可处以二百元以上五百元以下罚款。
罚款区间 · 「三十元以上一百元以下罚款」
-/
def fine_4028abcc6127779301612877c48b35b8 := inBand 3000 10000
theorem rule_4028abcc6127779301612877c48b35b8 (fen : Nat) :
    fine_4028abcc6127779301612877c48b35b8 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 7000 :=
  offset_iff 3000 10000 fen (by decide)
example : (fine_4028abcc6127779301612877c48b35b8 2999, fine_4028abcc6127779301612877c48b35b8 3000, fine_4028abcc6127779301612877c48b35b8 10000, fine_4028abcc6127779301612877c48b35b8 10001) =
    (false, true, true, false) := by decide

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文
第二十七条　违反本条例第十二条第二款规定，未按照标准配套建设养老服务设施的，由住房城乡建设部门责令限期修建，并处应建面积所需费用总额的罚款。
擅自改变政府投资或者资助建设、配置的养老服务设施用途的，由民政部门责令限期改正；逾期不改正的，责令退赔补贴资金和有关费用，并处五万元以上十五万元以下的罚款，情节严重的处十五万元以上三十万元以下的罚款；造成损失的，依法承担民事责任。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def fine_4028abcc612777930161280578ce471b := inBand 5000000 15000000
theorem rule_4028abcc612777930161280578ce471b (fen : Nat) :
    fine_4028abcc612777930161280578ce471b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (fine_4028abcc612777930161280578ce471b 4999999, fine_4028abcc612777930161280578ce471b 5000000, fine_4028abcc612777930161280578ce471b 15000000, fine_4028abcc612777930161280578ce471b 15000001) =
    (false, true, true, false) := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第二十条　用人单位应当在收到《工会劳动法律监督意见书》之日起十五日内，向发出意见书的工会作出书面答复，说明情况和改正措施。
期限余量 · 「十五日内」
-/
def left_2c90e5ba681ce0d401688344f182191d := remaining .day 15
theorem rule_2c90e5ba681ce0d401688344f182191d (used : Nat) :
    (∃ r : Int, left_2c90e5ba681ce0d401688344f182191d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba681ce0d401688344f182191d .day 14, left_2c90e5ba681ce0d401688344f182191d .day 15, left_2c90e5ba681ce0d401688344f182191d .day 16, left_2c90e5ba681ce0d401688344f182191d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第十九条　招标人和中标人应当自中标通知书发出之日起三十日内，依法签订书面合同，并按照合同的约定履行义务。
期限余量 · 「自中标通知书发出之日起三十日内」
-/
def left_ff8081818c24e05b018ca4f7cb1d7f69 := remaining .day 30
theorem rule_ff8081818c24e05b018ca4f7cb1d7f69 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca4f7cb1d7f69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24e05b018ca4f7cb1d7f69 .day 29, left_ff8081818c24e05b018ca4f7cb1d7f69 .day 30, left_ff8081818c24e05b018ca4f7cb1d7f69 .day 31, left_ff8081818c24e05b018ca4f7cb1d7f69 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文
第四十八条　有服兵役义务的公民拒绝、逃避兵役登记的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府依法强制其兵役登记，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819150415e019168964d953303 := inBand 200000 1000000
theorem rule_ff8081819150415e019168964d953303 (fen : Nat) :
    fine_ff8081819150415e019168964d953303 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819150415e019168964d953303 199999, fine_ff8081819150415e019168964d953303 200000, fine_ff8081819150415e019168964d953303 1000000, fine_ff8081819150415e019168964d953303 1000001) =
    (false, true, true, false) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第五十二条　律师有下列行为之一的，由设区的市人民政府司法行政部门给予警告，可以处四千元以上一万元以下的罚款；有违法所得的，没收违法所得；情节严重的，给予停止执业三个月以上六个月以下的处罚：
（一）私自接受委托、收取费用，接受委托人财物或者其他利益的；
（二）利用提供法律服务的便利牟取当事人争议的权益的；
（三）泄露商业秘密或者个人隐私的。
罚款区间 · 「四千元以上一万元以下的罚款」
-/
def fine_2c90e5bb617a3f0f016188127ab3015f := inBand 400000 1000000
theorem rule_2c90e5bb617a3f0f016188127ab3015f (fen : Nat) :
    fine_2c90e5bb617a3f0f016188127ab3015f fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 600000 :=
  offset_iff 400000 1000000 fen (by decide)
example : (fine_2c90e5bb617a3f0f016188127ab3015f 399999, fine_2c90e5bb617a3f0f016188127ab3015f 400000, fine_2c90e5bb617a3f0f016188127ab3015f 1000000, fine_2c90e5bb617a3f0f016188127ab3015f 1000001) =
    (false, true, true, false) := by decide

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文
第十七条　技术合同认定登记机构应当自受理认定登记申请之日起十日内做出是否予以认定登记的决定。对符合登记条件的予以登记，核定其技术性收入数额，并发给技术合同认定登记证明；对非技术合同或者不符合登记条件的技术合同不予登记，并以书面形式告知当事人。
期限余量 · 「自受理认定登记申请之日起十日内」
-/
def left_ff8081817cbadfae017ccb0541834ea7 := remaining .day 10
theorem rule_ff8081817cbadfae017ccb0541834ea7 (used : Nat) :
    (∃ r : Int, left_ff8081817cbadfae017ccb0541834ea7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817cbadfae017ccb0541834ea7 .day 9, left_ff8081817cbadfae017ccb0541834ea7 .day 10, left_ff8081817cbadfae017ccb0541834ea7 .day 11, left_ff8081817cbadfae017ccb0541834ea7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文
第四十四条　违反本条例规定，从建筑物、构筑物内向城市公共管理空间抛掷物品的，由城市管理或者县级以上人民政府确定的其他行政主管部门责令改正，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5b96a292396016bc0f3c8ae2d54 := inBand 5000 20000
theorem rule_2c90e5b96a292396016bc0f3c8ae2d54 (fen : Nat) :
    fine_2c90e5b96a292396016bc0f3c8ae2d54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5b96a292396016bc0f3c8ae2d54 4999, fine_2c90e5b96a292396016bc0f3c8ae2d54 5000, fine_2c90e5b96a292396016bc0f3c8ae2d54 20000, fine_2c90e5b96a292396016bc0f3c8ae2d54 20001) =
    (false, true, true, false) := by decide

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文
第三十条　新闻单位发表新闻失实的，应当自发现之日起七日内予以更正。新闻期刊刊登的新闻失实的，在下一期予以更正。
发表更正的版次、节目，应当与发表失实新闻的版次、节目一致。
期限余量 · 「自发现之日起七日内」
-/
def left_4028abcc61277793016128754da53334 := remaining .day 7
theorem rule_4028abcc61277793016128754da53334 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128754da53334 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016128754da53334 .day 6, left_4028abcc61277793016128754da53334 .day 7, left_4028abcc61277793016128754da53334 .day 8, left_4028abcc61277793016128754da53334 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文
第五十一条　违反本条例规定，诱导、欺骗、纠缠、强迫或者变相强迫旅游者购买商品、接受服务的，由工商行政管理部门处五千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款。
旅行社或者导游有前款行为的，依照有关法律、法规的规定予以处罚。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_4028abcc612777930161281edc3b603e := inBand 1000000 2000000
theorem rule_4028abcc612777930161281edc3b603e (fen : Nat) :
    fine_4028abcc612777930161281edc3b603e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc612777930161281edc3b603e 999999, fine_4028abcc612777930161281edc3b603e 1000000, fine_4028abcc612777930161281edc3b603e 2000000, fine_4028abcc612777930161281edc3b603e 2000001) =
    (false, true, true, false) := by decide

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文
第四十条　违反本条例规定，客运经营者、货运经营者擅自改装已取得车辆营运证的车辆的，由县级以上交通运输主管部门责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff808181a1440cda01a153607f7e34b2 := inBand 500000 2000000
theorem rule_ff808181a1440cda01a153607f7e34b2 (fen : Nat) :
    fine_ff808181a1440cda01a153607f7e34b2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181a1440cda01a153607f7e34b2 499999, fine_ff808181a1440cda01a153607f7e34b2 500000, fine_ff808181a1440cda01a153607f7e34b2 2000000, fine_ff808181a1440cda01a153607f7e34b2 2000001) =
    (false, true, true, false) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文
第十四条　村民选举委员会应当在选举日的二十日前张榜公布选民名单。
村民对公布的选民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉。村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。村民选举委员会应当在选举日前给选民发放《选民证》。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff80808174681d4a01746b99e5520bf8 := remaining .day 5
theorem rule_ff80808174681d4a01746b99e5520bf8 (used : Nat) :
    (∃ r : Int, left_ff80808174681d4a01746b99e5520bf8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808174681d4a01746b99e5520bf8 .day 4, left_ff80808174681d4a01746b99e5520bf8 .day 5, left_ff80808174681d4a01746b99e5520bf8 .day 6, left_ff80808174681d4a01746b99e5520bf8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文
第二十五条　在村镇规划区内新建、改建、扩建企业、公共设施和公益事业等建设项目，建设单位或者个人开工前必须经乡级人民政府同意，向县级以上人民政府建设行政主管部门申请办理开工许可证。由县级以上人民政府建设行政主管部门或由其委托的乡级人民政府现场定位、验线。
县级人民政府建设行政主管部门应当在收到开工申请手续之日起三十日内予以批复。
建设单位或者个人自取得开工许可证之日起六个月内未开工、又未办理延期手续的，开工许可证自行失效。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161286931df27d0 := remaining .day 30
theorem rule_4028abcc612777930161286931df27d0 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286931df27d0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161286931df27d0 .day 29, left_4028abcc612777930161286931df27d0 .day 30, left_4028abcc612777930161286931df27d0 .day 31, left_4028abcc612777930161286931df27d0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文
第四十四条　复议机关应当在接到复议申请之日起六十日内作出复议决定。当事人对复议决定不服的，可以在接到复议决定之日起十五日内向人民法院起诉。复议机关逾期不作出复议决定的，当事人可以在复议期满之日起十五日内向人民法院起诉。
当事人逾期不申请复议也不向人民法院起诉，又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
期限余量 · 「六十日内」
-/
def left_ff8081818e750883018ebc8d4ae15564 := remaining .day 60
theorem rule_ff8081818e750883018ebc8d4ae15564 (used : Nat) :
    (∃ r : Int, left_ff8081818e750883018ebc8d4ae15564 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818e750883018ebc8d4ae15564 .day 59, left_ff8081818e750883018ebc8d4ae15564 .day 60, left_ff8081818e750883018ebc8d4ae15564 .day 61, left_ff8081818e750883018ebc8d4ae15564 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文
第二十七条　当事人对医疗保健机构出具的婚前医学检查、遗传病诊断、产前诊断结果有异议的，可以自接到检查或者诊断结果之日起十五日内，向所在地鉴定委员会申请医学技术鉴定。鉴定委员会在接到当事人鉴定申请之日起三十日内，作出医学技术鉴定结论，将鉴定结论通知书及时送达当事人。当事人对鉴定结论有异议的，可以在接到通知书之日起十五日内，向上一级鉴定委员会申请复核。
省级鉴定为最终鉴定。
期限余量 · 「自接到检查或者诊断结果之日起十五日内」
-/
def left_ff80818199e72aa4019a13ffdfd63bec := remaining .day 15
theorem rule_ff80818199e72aa4019a13ffdfd63bec (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a13ffdfd63bec .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818199e72aa4019a13ffdfd63bec .day 14, left_ff80818199e72aa4019a13ffdfd63bec .day 15, left_ff80818199e72aa4019a13ffdfd63bec .day 16, left_ff80818199e72aa4019a13ffdfd63bec .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文
第九条　编制城市详细规划、镇详细规划，应当按照民用建筑节能的要求，确定建筑的布局、形状和朝向，并预留利用可再生能源的空间。
城乡规划主管部门依法对民用建筑进行规划审查，应当就设计方案是否符合民用建筑节能标准征求同级建设主管部门的意见，建设主管部门应当自收到征求意见材料之日起10日内提出意见。征求意见的时间不计算在规划许可期限内。
对不符合民用建筑节能标准的，不得颁发建设工程规划许可证。
期限余量 · 「自收到征求意见材料之日起10日内」
-/
def left_4028abcc6127779301612819e60d5ad3 := remaining .day 10
theorem rule_4028abcc6127779301612819e60d5ad3 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612819e60d5ad3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612819e60d5ad3 .day 9, left_4028abcc6127779301612819e60d5ad3 .day 10, left_4028abcc6127779301612819e60d5ad3 .day 11, left_4028abcc6127779301612819e60d5ad3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第三十条　违反本规定第二十一条规定，物业服务企业未按要求开展巡查，或者未对违法行为劝阻、制止、报告的，由县级人民政府住房城乡建设主管部门或者县级人民政府指定的部门责令改正，可以处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def fine_ff8081818d170bdb018d5eb8ca8332ad := inBand 50000 300000
theorem rule_ff8081818d170bdb018d5eb8ca8332ad (fen : Nat) :
    fine_ff8081818d170bdb018d5eb8ca8332ad fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081818d170bdb018d5eb8ca8332ad 49999, fine_ff8081818d170bdb018d5eb8ca8332ad 50000, fine_ff8081818d170bdb018d5eb8ca8332ad 300000, fine_ff8081818d170bdb018d5eb8ca8332ad 300001) =
    (false, true, true, false) := by decide

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文
第三十六条　运输机场运营人、公共航空运输企业和有关驻场单位应当做好旅客和货物运输的服务保障，建立服务投诉受理制度，规范投诉受理程序，公布投诉受理单位和投诉方式。受理单位应当及时处理旅客和货主的投诉，并自受理之日起十个工作日内作出书面答复。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_ff8081819cf9f588019d90620eff6800 := remaining .workday 10
theorem rule_ff8081819cf9f588019d90620eff6800 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f588019d90620eff6800 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819cf9f588019d90620eff6800 .workday 9, left_ff8081819cf9f588019d90620eff6800 .workday 10, left_ff8081819cf9f588019d90620eff6800 .workday 11, left_ff8081819cf9f588019d90620eff6800 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文
第十六条　地方金融管理部门应当加强与中国人民银行派出机构、国家金融监督管理部门派出机构的联系，支持银行业金融机构以应收账款、仓单、股权、知识产权等权利为民营经济组织提供质押贷款。
中小企业以应收账款申请担保融资，机关、事业单位、大型企业为付款方的，应当自被要求确认之日起三十日内确认债权债务关系。
期限余量 · 「自被要求确认之日起三十日内」
-/
def left_ff8081819aedd63e019b0221c5ce0ef9 := remaining .day 30
theorem rule_ff8081819aedd63e019b0221c5ce0ef9 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b0221c5ce0ef9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd63e019b0221c5ce0ef9 .day 29, left_ff8081819aedd63e019b0221c5ce0ef9 .day 30, left_ff8081819aedd63e019b0221c5ce0ef9 .day 31, left_ff8081819aedd63e019b0221c5ce0ef9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文
第三十六条　违反本条例规定，境外组织和个人未经气象主管机构会同有关部门批准，擅自设立气候资源探测站（点）的，由省、设区的市人民政府气象主管机构责令停止违法行为和限期改正，逾期不改正的，可以撤销其气候资源探测站（点），并处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff8081818c24df58018ca4f86c7b5130 := inBand 10000000 30000000
theorem rule_ff8081818c24df58018ca4f86c7b5130 (fen : Nat) :
    fine_ff8081818c24df58018ca4f86c7b5130 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081818c24df58018ca4f86c7b5130 9999999, fine_ff8081818c24df58018ca4f86c7b5130 10000000, fine_ff8081818c24df58018ca4f86c7b5130 30000000, fine_ff8081818c24df58018ca4f86c7b5130 30000001) =
    (false, true, true, false) := by decide

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文
第四十一条　违反本条例规定，篡改、伪造、泄露或者非法获取气象数据的，由有关气象主管机构按照权限责令改正，给予警告，可以并处三万元以上五万元以下的罚款；拒不改正，情节严重的，处五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_ff8081819ff54ab8019ff8c8079a0ced := inBand 3000000 5000000
theorem rule_ff8081819ff54ab8019ff8c8079a0ced (fen : Nat) :
    fine_ff8081819ff54ab8019ff8c8079a0ced fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab8019ff8c8079a0ced 2999999, fine_ff8081819ff54ab8019ff8c8079a0ced 3000000, fine_ff8081819ff54ab8019ff8c8079a0ced 5000000, fine_ff8081819ff54ab8019ff8c8079a0ced 5000001) =
    (false, true, true, false) := by decide

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文
第四十六条　违反本条例规定，侵占、损毁或者未经批准擅自移动气象灾害监测设施，由县级以上人民政府气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不恢复原状或者采取其他补救措施的，由气象主管机构依法申请人民法院强制执行，并对违法单位处一万元以上五万元以下罚款，对违法个人处一百元以上一千元以下罚款；造成损失的，依法承担赔偿责任；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818c24da9e018ca4f907b56990 := inBand 1000000 5000000
theorem rule_ff8081818c24da9e018ca4f907b56990 (fen : Nat) :
    fine_ff8081818c24da9e018ca4f907b56990 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818c24da9e018ca4f907b56990 999999, fine_ff8081818c24da9e018ca4f907b56990 1000000, fine_ff8081818c24da9e018ca4f907b56990 5000000, fine_ff8081818c24da9e018ca4f907b56990 5000001) =
    (false, true, true, false) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第四十四条　违反本条例第二十五条规定的，责令其纠正违法行为，赔偿损失，采取补救措施，可以并处三百元以上五万元以下的罚款。
罚款区间 · 「三百元以上五万元以下的罚款」
-/
def fine_ff8081819014efb401902e789e6f10ae := inBand 30000 5000000
theorem rule_ff8081819014efb401902e789e6f10ae (fen : Nat) :
    fine_ff8081819014efb401902e789e6f10ae fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 4970000 :=
  offset_iff 30000 5000000 fen (by decide)
example : (fine_ff8081819014efb401902e789e6f10ae 29999, fine_ff8081819014efb401902e789e6f10ae 30000, fine_ff8081819014efb401902e789e6f10ae 5000000, fine_ff8081819014efb401902e789e6f10ae 5000001) =
    (false, true, true, false) := by decide

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文
第三十一条　违反本条例第十五条第二款、第三款规定的，由省人民政府水行政主管部门或者经授权的水文机构责令改正，没收违法所得，并处以三千元以上一万元以下罚款；同时，视其情节轻重，由所在单位或者上级主管部门
给予当事人或者有关负责人相应的行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff8081818c24e05b018ca4fa21957f87 := inBand 300000 1000000
theorem rule_ff8081818c24e05b018ca4fa21957f87 (fen : Nat) :
    fine_ff8081818c24e05b018ca4fa21957f87 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081818c24e05b018ca4fa21957f87 299999, fine_ff8081818c24e05b018ca4fa21957f87 300000, fine_ff8081818c24e05b018ca4fa21957f87 1000000, fine_ff8081818c24e05b018ca4fa21957f87 1000001) =
    (false, true, true, false) := by decide

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文
第六十四条　违反本条例规定，毁损、擅自移动饮用水水源保护区护栏围网、地理界标和警示标志的，由生态环境主管部门、水行政主管部门按照各自职责责令停止违法行为，恢复原状，可以处三千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181a1440cda01a1535da5d13488 := inBand 1000000 3000000
theorem rule_ff808181a1440cda01a1535da5d13488 (fen : Nat) :
    fine_ff808181a1440cda01a1535da5d13488 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181a1440cda01a1535da5d13488 999999, fine_ff808181a1440cda01a1535da5d13488 1000000, fine_ff808181a1440cda01a1535da5d13488 3000000, fine_ff808181a1440cda01a1535da5d13488 3000001) =
    (false, true, true, false) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第二十六条　出海生产作业人员违反本条例规定，未申请领取、未随船携带或者涂改、伪造、冒用、出借《出海船民证》的，由公安边防机关予以警告或者处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_4028abcc61277793016127fe34e53f53 := inBand 20000 100000
theorem rule_4028abcc61277793016127fe34e53f53 (fen : Nat) :
    fine_4028abcc61277793016127fe34e53f53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc61277793016127fe34e53f53 19999, fine_4028abcc61277793016127fe34e53f53 20000, fine_4028abcc61277793016127fe34e53f53 100000, fine_4028abcc61277793016127fe34e53f53 100001) =
    (false, true, true, false) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第三十八条　法律援助案件办理结束后，法律援助人员应当及时向法律援助机构报告，并自结案之日起三十日内向法律援助机构提交结案归档材料。
期限余量 · 「自结案之日起三十日内」
-/
def left_ff808181927f0e7b0193afbae2a35968 := remaining .day 30
theorem rule_ff808181927f0e7b0193afbae2a35968 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193afbae2a35968 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0193afbae2a35968 .day 29, left_ff808181927f0e7b0193afbae2a35968 .day 30, left_ff808181927f0e7b0193afbae2a35968 .day 31, left_ff808181927f0e7b0193afbae2a35968 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文
第二十一条　测绘项目完成后，项目出资人或者承担国家投资的测绘项目的单位应当依照国家有关规定向省人民政府自然资源主管部门汇交成果资料。基础测绘项目，由测绘单位汇交成果副本；国家投资的非基础测绘项目，由测绘单位汇交成果目录；其他非基础测绘项目，由测绘项目的出资人汇交成果目录。
省人民政府自然资源主管部门可以委托设区的市人民政府自然资源主管部门负责本行政区域的成果汇交工作。设区的市人民政府自然资源主管部门在接到汇交的成果资料后，应当出具成果汇交凭证，并自收到汇交的成果资料之日起十个工作日内移送市级测绘成果保管单位暂存。
设区的市人民政府自然资源主管部门应当每半年将接收的成果资料进行汇总并统一汇交省人民政府自然资源主管部门，省人民政府自然资源主管部门应当在接到汇交的成果资料后十个工作日内移送省级测绘成果保管单位。
省人民政府自然资源主管部门应当定期编制全省测绘成果目录，并向社会公布。
期限余量 · 「自收到汇交的成果资料之日起十个工作日内」
-/
def left_ff808181927f12760193b8a6efbe7243 := remaining .workday 10
theorem rule_ff808181927f12760193b8a6efbe7243 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193b8a6efbe7243 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f12760193b8a6efbe7243 .workday 9, left_ff808181927f12760193b8a6efbe7243 .workday 10, left_ff808181927f12760193b8a6efbe7243 .workday 11, left_ff808181927f12760193b8a6efbe7243 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文
第十三条　海洋功能区划和海域使用规划经批准后，海洋行政主管部门应当自批准之日起二十个工作日内向社会公布。涉及国家秘密的部分除外。
期限余量 · 「自批准之日起二十个工作日内」
-/
def left_ff80808174681d4a01746c5cf4530c54 := remaining .workday 20
theorem rule_ff80808174681d4a01746c5cf4530c54 (used : Nat) :
    (∃ r : Int, left_ff80808174681d4a01746c5cf4530c54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808174681d4a01746c5cf4530c54 .workday 19, left_ff80808174681d4a01746c5cf4530c54 .workday 20, left_ff80808174681d4a01746c5cf4530c54 .workday 21, left_ff80808174681d4a01746c5cf4530c54 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第五十七条　消费者权益保护委员会接到投诉后，应当在七个工作日内受理，对不属于受理范围的，应当作出不受理决定并说明理由。决定受理的，应当自受理之日起六十日内调解完毕；到期没有调解完毕，双方同意继续调解的，可以延长三十日。
期限余量 · 「自受理之日起六十日内」
-/
def left_4028abcc612777930161288b88a9422a := remaining .day 60
theorem rule_4028abcc612777930161288b88a9422a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288b88a9422a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161288b88a9422a .day 59, left_4028abcc612777930161288b88a9422a .day 60, left_4028abcc612777930161288b88a9422a .day 61, left_4028abcc612777930161288b88a9422a .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第八十一条　责令停产停业对经济和社会生活影响较大的，由住房和城乡建设主管部门或者应急管理部门书面报请本级人民政府，本级人民政府自接报之日起七日内作出决定。
期限余量 · 「自接报之日起七日内」
-/
def left_ff808181927f12760192ad9f7bde0401 := remaining .day 7
theorem rule_ff808181927f12760192ad9f7bde0401 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192ad9f7bde0401 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f12760192ad9f7bde0401 .day 6, left_ff808181927f12760192ad9f7bde0401 .day 7, left_ff808181927f12760192ad9f7bde0401 .day 8, left_ff808181927f12760192ad9f7bde0401 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第三十条　价格主管部门应当自受理复核之日起六十日内作出复核决定；另有约定的，在约定期限内作出复核决定。
期限余量 · 「自受理复核之日起六十日内」
-/
def left_ff8081819150415e01915918609e13bc := remaining .day 60
theorem rule_ff8081819150415e01915918609e13bc (used : Nat) :
    (∃ r : Int, left_ff8081819150415e01915918609e13bc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819150415e01915918609e13bc .day 59, left_ff8081819150415e01915918609e13bc .day 60, left_ff8081819150415e01915918609e13bc .day 61, left_ff8081819150415e01915918609e13bc .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文
第十七条　违反本条例规定的，由县级以上人民政府民族事务行政主管部门按下列规定给予行政处罚。造成严重影响的，由其所在单位或有关部门给予主要当事人行政处分；构成犯罪的，依法追究刑事责任。
（一）违反本条例第六条规定的，责令限期改正；逾期不改的，吊销清真食品准营证，收回清真标识牌。
（二）违反本条例第七条规定的，责令停业，吊销清真食品准营证，收回清真标识牌，并处以三千元以上五千元以下罚款。
（三）违反本条例第十条、第十二条、第十四条第一款规定的，责令限期改正；逾期不改的，处以五十元以上二百元以下罚款。
（四）违反本条例第九条第二款、第十四条第二款规定的，没收非法所得，情节较轻的，处以一千元以上三千元以下罚款；情节严重的处三千元以上一万元以下罚款。
（五）违反本条例第八条第二款规定，未取得清真食品准营证而生产经营清真食品的，责令限期改正，并处以二千元以上五千元以下罚款。
（六）违反本条例第十一条规定的，责令限期停业整顿，并处以五千元以上一万元以下罚款；逾期不改的，吊销清真食品准营证，收回清真标识牌。
（七）违反本条例第十五条规定的，责令限期改正；逾期不改的，处以五百元以上一千元以下罚款。
（八）生产经营清真食品的单位和个人未按有清真饮食习惯少数民族的风俗屠宰加工清真牛羊肉、禽肉的，责令限期停业整顿，没收非法所得，并处以一千元以上五千元以下罚款；逾期不改的，吊销清真食品准营证，收回清真标识牌。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_4028abcc6127779301612859af5a1911 := inBand 100000 300000
theorem rule_4028abcc6127779301612859af5a1911 (fen : Nat) :
    fine_4028abcc6127779301612859af5a1911 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc6127779301612859af5a1911 99999, fine_4028abcc6127779301612859af5a1911 100000, fine_4028abcc6127779301612859af5a1911 300000, fine_4028abcc6127779301612859af5a1911 300001) =
    (false, true, true, false) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第五十九条　违反本条例第四十六条规定，使用国家禁用或者淘汰的饲料、饲料添加剂的，责令改正，可以并处一万元以上五万元以下罚款，其产品不得销售。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161287750323542 := inBand 1000000 5000000
theorem rule_4028abcc612777930161287750323542 (fen : Nat) :
    fine_4028abcc612777930161287750323542 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161287750323542 999999, fine_4028abcc612777930161287750323542 1000000, fine_4028abcc612777930161287750323542 5000000, fine_4028abcc612777930161287750323542 5000001) =
    (false, true, true, false) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第六十三条　违反本条例规定，在渔业港口内弃置废旧船舶的，由县级以上人民政府渔业行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818189b5c330018a02c632183965 := inBand 1000000 5000000
theorem rule_ff80818189b5c330018a02c632183965 (fen : Nat) :
    fine_ff80818189b5c330018a02c632183965 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818189b5c330018a02c632183965 999999, fine_ff80818189b5c330018a02c632183965 1000000, fine_ff80818189b5c330018a02c632183965 5000000, fine_ff80818189b5c330018a02c632183965 5000001) =
    (false, true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第三十八条　港口所在地设区的市人民政府港口行政管理部门应当自受理港口经营许可申请之日起二十个工作日内作出许可或者不予许可的决定。准予许可的，核发港口经营许可证；不予许可的，应当书面通知申请人并说明理由。
期限余量 · 「自受理港口经营许可申请之日起二十个工作日内」
-/
def left_ff8081819ff54a64019ff8c45bf311be := remaining .workday 20
theorem rule_ff8081819ff54a64019ff8c45bf311be (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a64019ff8c45bf311be .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819ff54a64019ff8c45bf311be .workday 19, left_ff8081819ff54a64019ff8c45bf311be .workday 20, left_ff8081819ff54a64019ff8c45bf311be .workday 21, left_ff8081819ff54a64019ff8c45bf311be .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文
第五十一条　违反本条例规定，船舶运输易产生扬尘物料未采取防尘措施的，由海事管理机构责令改正，处两千元以上二万元以下的罚款。
罚款区间 · 「两千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0196dbe1f233f := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a0196dbe1f233f (fen : Nat) :
    fine_ff8081819ff54ab801a0196dbe1f233f fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0196dbe1f233f 199999, fine_ff8081819ff54ab801a0196dbe1f233f 200000, fine_ff8081819ff54ab801a0196dbe1f233f 2000000, fine_ff8081819ff54ab801a0196dbe1f233f 2000001) =
    (false, true, true, false) := by decide

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文
第五十二条　违反本条例规定，擅自移动或者破坏湿地保护标志的，由县级人民政府林业草原等有关部门按照职责分工责令停止违法行为，限期改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54ab801a0197069392362 := inBand 50000 200000
theorem rule_ff8081819ff54ab801a0197069392362 (fen : Nat) :
    fine_ff8081819ff54ab801a0197069392362 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a0197069392362 49999, fine_ff8081819ff54ab801a0197069392362 50000, fine_ff8081819ff54ab801a0197069392362 200000, fine_ff8081819ff54ab801a0197069392362 200001) =
    (false, true, true, false) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第四十条　燃气用户有权就燃气收费、服务等事项向燃气经营者进行查询，燃气经营者应当自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向县级以上人民政府市场监督管理部门、燃气管理部门以及其他有关部门进行投诉举报。有关部门应当建立投诉举报制度，设置网络投诉平台，公开投诉举报电话、电子邮箱等，受理燃气用户有关投诉举报，并自收到投诉举报之日起十五个工作日内予以查处；涉及燃气安全的，应当立即处理。处理结果应当及时反馈投诉举报人。
期限余量 · 「自收到投诉举报之日起十五个工作日内」
-/
def left_ff8080816fbc57c1016fc239c8000af1 := remaining .workday 15
theorem rule_ff8080816fbc57c1016fc239c8000af1 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fc239c8000af1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8080816fbc57c1016fc239c8000af1 .workday 14, left_ff8080816fbc57c1016fc239c8000af1 .workday 15, left_ff8080816fbc57c1016fc239c8000af1 .workday 16, left_ff8080816fbc57c1016fc239c8000af1 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文
第三十一条　违反本条例有下列行为之一的单位和个人，由县级以上人民政府主管爱国卫生工作的行政部门给予处罚：
（一）室内外卫生达不到标准的单位，责令其限期改正。逾期不改正的，给予警告，并可处以一百元以上一千元以下罚款；
（二）在禁止吸烟的公共场所吸烟，经劝阻不改正的，处以十元罚款；
（三）禁止吸烟场所的所在单位未按规定要求开展禁止吸烟活动的，责令其限期改正。逾期不改正的，给予警告，并可处以五十元以上五百元以下罚款；
（四）不按规定参加杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物活动或者病媒生物密度超出国家规定标准的单位，责令其限期改正。逾期不改正的，给予警告，并可处以一百元以上二千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081817f3b9178017f4ecca2232484 := inBand 10000 100000
theorem rule_ff8081817f3b9178017f4ecca2232484 (fen : Nat) :
    fine_ff8081817f3b9178017f4ecca2232484 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081817f3b9178017f4ecca2232484 9999, fine_ff8081817f3b9178017f4ecca2232484 10000, fine_ff8081817f3b9178017f4ecca2232484 100000, fine_ff8081817f3b9178017f4ecca2232484 100001) =
    (false, true, true, false) := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文
第四十六条　伪造、变造、买卖、出租、出借或者使用伪造、变造的无偿献血证书的，由设区的市、县（市、区）人民政府卫生健康主管部门没收该证件，并处五百元以上五千元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff80818198a7eafa0198e93ba7a93127 := inBand 50000 500000
theorem rule_ff80818198a7eafa0198e93ba7a93127 (fen : Nat) :
    fine_ff80818198a7eafa0198e93ba7a93127 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80818198a7eafa0198e93ba7a93127 49999, fine_ff80818198a7eafa0198e93ba7a93127 50000, fine_ff80818198a7eafa0198e93ba7a93127 500000, fine_ff80818198a7eafa0198e93ba7a93127 500001) =
    (false, true, true, false) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第七十八条　违反本条例规定，大气污染物排放重点企业不执行重污染天气应急减排措施的，由生态环境主管部门责令改正；拒不改正的，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff8080817282cc93017291e9b4bf09f0 := inBand 10000000 50000000
theorem rule_ff8080817282cc93017291e9b4bf09f0 (fen : Nat) :
    fine_ff8080817282cc93017291e9b4bf09f0 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8080817282cc93017291e9b4bf09f0 9999999, fine_ff8080817282cc93017291e9b4bf09f0 10000000, fine_ff8080817282cc93017291e9b4bf09f0 50000000, fine_ff8080817282cc93017291e9b4bf09f0 50000001) =
    (false, true, true, false) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文
第三十一条　违反本条例第十八条第一款规定，未按照有关安全技术规程设置安全技术防范设施和警示标识的，由省电信主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_4028abcc612777930161281a64555b5d := inBand 500000 1000000
theorem rule_4028abcc612777930161281a64555b5d (fen : Nat) :
    fine_4028abcc612777930161281a64555b5d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc612777930161281a64555b5d 499999, fine_4028abcc612777930161281a64555b5d 500000, fine_4028abcc612777930161281a64555b5d 1000000, fine_4028abcc612777930161281a64555b5d 1000001) =
    (false, true, true, false) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第四十七条　电力用户对供电企业中断供电有异议的，可以向县级以上人民政府电力管理等部门或者12345政务服务便民热线投诉，有关部门应当依法处理。
电力用户对供电质量、计量装置的记录、电价执行、电费收取等有异议的，有权向供电企业查询，供电企业应当自受理之日起五个工作日内答复。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff80818198a7ecd40198e93ccb064f43 := remaining .workday 5
theorem rule_ff80818198a7ecd40198e93ccb064f43 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198e93ccb064f43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818198a7ecd40198e93ccb064f43 .workday 4, left_ff80818198a7ecd40198e93ccb064f43 .workday 5, left_ff80818198a7ecd40198e93ccb064f43 .workday 6, left_ff80818198a7ecd40198e93ccb064f43 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第十四条　电动自行车所有人应当自购车之日起三十日内到设区的市、县（市）公安机关交通管理部门申请登记，登记前需要临时上路行驶的，驾驶人应当持有电动自行车来历合法合规证明。电动自行车未经登记和取得号牌不得上路行驶。
期限余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def left_ff8081817e008eb5017e0539caae0e09 := remaining .day 30
theorem rule_ff8081817e008eb5017e0539caae0e09 (used : Nat) :
    (∃ r : Int, left_ff8081817e008eb5017e0539caae0e09 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e008eb5017e0539caae0e09 .day 29, left_ff8081817e008eb5017e0539caae0e09 .day 30, left_ff8081817e008eb5017e0539caae0e09 .day 31, left_ff8081817e008eb5017e0539caae0e09 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第十五条　畜禽定点屠宰厂（点）歇业、停业预计超过三十日的，应当自歇业、停业之日起十日内向县级人民政府农业农村主管部门报告。
畜禽定点屠宰厂（点）歇业、停业超过一百八十日的，县级人民政府农业农村主管部门应当向设区的市人民政府农业农村主管部门报告；拟重新开业的，设区的市人民政府农业农村主管部门应当在五个工作日内对定点屠宰厂（点）是否符合本条例规定的条件进行审核并提出意见。
期限余量 · 「自歇业、停业之日起十日内」
-/
def left_ff8081818b287dfc018b45e0a7900cf8 := remaining .day 10
theorem rule_ff8081818b287dfc018b45e0a7900cf8 (used : Nat) :
    (∃ r : Int, left_ff8081818b287dfc018b45e0a7900cf8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818b287dfc018b45e0a7900cf8 .day 9, left_ff8081818b287dfc018b45e0a7900cf8 .day 10, left_ff8081818b287dfc018b45e0a7900cf8 .day 11, left_ff8081818b287dfc018b45e0a7900cf8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文
第四十四条　社会信用信息工作主管部门应当在收到异议申请之日起两个工作日内，进行信息比对。
社会信用信息平台记载的信息与信息提供单位提供的信息不一致的，社会信用信息工作主管部门应当在收到异议申请之日起七个工作日内予以更正，并通知信用主体。
社会信用信息平台记载的信息与信息提供单位提供的信息一致的，社会信用信息工作主管部门应当通知信息提供单位进行核查，信息提供单位自收到核查通知之日起十五个工作日内回复核查结果，核查需要进行检验、检测、检疫、鉴定和专家评审的，所需时间不计算在规定的期限内。社会信用信息工作主管部门应当自收到核查结果七个工作日内将处理结果告知信用主体。信用主体对处理结果有异议的，可以向人民法院提起行政诉讼。
期限余量 · 「自收到核查通知之日起十五个工作日内」
-/
def left_ff8081818c24e05b018ca4f971187f7e := remaining .workday 15
theorem rule_ff8081818c24e05b018ca4f971187f7e (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca4f971187f7e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081818c24e05b018ca4f971187f7e .workday 14, left_ff8081818c24e05b018ca4f971187f7e .workday 15, left_ff8081818c24e05b018ca4f971187f7e .workday 16, left_ff8081818c24e05b018ca4f971187f7e .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第三十七条　社区戒毒人员应当自收到责令社区戒毒决定书之日起十五日内到社区戒毒执行地乡镇人民政府、街道办事处报到，无正当理由逾期不报到的，视为拒绝接受社区戒毒。
期限余量 · 「自收到责令社区戒毒决定书之日起十五日内」
-/
def left_ff8080816fbc57c1016fc22c2bbc0acf := remaining .day 15
theorem rule_ff8080816fbc57c1016fc22c2bbc0acf (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fc22c2bbc0acf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816fbc57c1016fc22c2bbc0acf .day 14, left_ff8080816fbc57c1016fc22c2bbc0acf .day 15, left_ff8080816fbc57c1016fc22c2bbc0acf .day 16, left_ff8080816fbc57c1016fc22c2bbc0acf .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文
第八十二条　违反本条例规定，水产原种场、良种场和苗种场将可育的水产杂交种用作亲本繁育的，由县级以上人民政府渔业主管部门责令改正，没收违法所得，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819e48b493019eca1396963bee := inBand 500000 2000000
theorem rule_ff8081819e48b493019eca1396963bee (fen : Nat) :
    fine_ff8081819e48b493019eca1396963bee fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819e48b493019eca1396963bee 499999, fine_ff8081819e48b493019eca1396963bee 500000, fine_ff8081819e48b493019eca1396963bee 2000000, fine_ff8081819e48b493019eca1396963bee 2000001) =
    (false, true, true, false) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第十条　租赁房屋治安管理实行信息登记制度。租赁房屋的，出租人或者房屋租赁中介机构应当向公安机关或者其委托的机构报送租赁房屋及其所有居住人的信息。
出租人应当自房屋租赁合同签订之日起三个工作日内报送。
租赁房屋信息登记内容发生变化、续租或者租赁终止的，出租人应当在三个工作日内报送相关信息。
出租人委托他人管理租赁房屋的，应当书面明确报送租赁房屋信息的主体；未明确的，由受托人报送。
通过房屋租赁中介机构租赁房屋的，由房屋租赁中介机构在签订房屋租赁合同之日起三个工作日内报送。
期限余量 · 「自房屋租赁合同签订之日起三个工作日内」
-/
def left_ff8080816ecb2302016eda66cde260f7 := remaining .workday 3
theorem rule_ff8080816ecb2302016eda66cde260f7 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016eda66cde260f7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8080816ecb2302016eda66cde260f7 .workday 2, left_ff8080816ecb2302016eda66cde260f7 .workday 3, left_ff8080816ecb2302016eda66cde260f7 .workday 4, left_ff8080816ecb2302016eda66cde260f7 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文
第三十四条　接受终身教育培训的公民在终身教育活动中合法权益受到损害的，可以向终身教育培训机构或者其行政主管部门投诉。接到投诉后，终身教育培训机构或者有关行政主管部门应当在三十日内作出处理，并将处理情况答复投诉人。
期限余量 · 「三十日内」
-/
def left_ff8080816f21a161016f26bfa3fa0ba0 := remaining .day 30
theorem rule_ff8080816f21a161016f26bfa3fa0ba0 (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f26bfa3fa0ba0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816f21a161016f26bfa3fa0ba0 .day 29, left_ff8080816f21a161016f26bfa3fa0ba0 .day 30, left_ff8080816f21a161016f26bfa3fa0ba0 .day 31, left_ff8080816f21a161016f26bfa3fa0ba0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文
第十一条　地方统计调查项目由县级以上人民政府统计机构和有关部门分别制定或者共同制定，按照相关法律法规的有关规定报送审批。
审批机关应当依法作出审批决定，并自批准之日起五个工作日内通过政府网站向社会公布，涉及国家秘密的统计调查项目除外。
期限余量 · 「自批准之日起五个工作日内」
-/
def left_ff80818198a7eafa0198e93c6839312f := remaining .workday 5
theorem rule_ff80818198a7eafa0198e93c6839312f (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198e93c6839312f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818198a7eafa0198e93c6839312f .workday 4, left_ff80818198a7eafa0198e93c6839312f .workday 5, left_ff80818198a7eafa0198e93c6839312f .workday 6, left_ff80818198a7eafa0198e93c6839312f .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第六十二条　违反本条例规定，建设单位或者产权单位未按照要求进行临时绿化的，由城市绿化行政主管部门责令限期改正；逾期不改正的，按照临时绿化面积处每平方米一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_4028abcc612777930161282b164f6e0d := inBand 10000 20000
theorem rule_4028abcc612777930161282b164f6e0d (fen : Nat) :
    fine_4028abcc612777930161282b164f6e0d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_4028abcc612777930161282b164f6e0d 9999, fine_4028abcc612777930161282b164f6e0d 10000, fine_4028abcc612777930161282b164f6e0d 20000, fine_4028abcc612777930161282b164f6e0d 20001) =
    (false, true, true, false) := by decide

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文
第七十条　违反本条例规定，计划用水单位有下列情形之一的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，处五千元以上二万元以下罚款；情节严重的，吊销取水许可证：
（一）未按规定申报年度计划用水量的；
（二）未取得用水计划擅自取用水的；
（三）虚报、瞒报、伪造、篡改用水原始记录和统计台账的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a0196d50dc3d76 := inBand 500000 2000000
theorem rule_ff8081819ff54a6401a0196d50dc3d76 (fen : Nat) :
    fine_ff8081819ff54a6401a0196d50dc3d76 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0196d50dc3d76 499999, fine_ff8081819ff54a6401a0196d50dc3d76 500000, fine_ff8081819ff54a6401a0196d50dc3d76 2000000, fine_ff8081819ff54a6401a0196d50dc3d76 2000001) =
    (false, true, true, false) := by decide

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文
第五十九条　违反本条例规定，被监察单位无正当理由拒绝节能监察的，由县级以上人民政府节能主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161288df21a444e := inBand 1000000 3000000
theorem rule_4028abcc612777930161288df21a444e (fen : Nat) :
    fine_4028abcc612777930161288df21a444e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161288df21a444e 999999, fine_4028abcc612777930161288df21a444e 1000000, fine_4028abcc612777930161288df21a444e 3000000, fine_4028abcc612777930161288df21a444e 3000001) =
    (false, true, true, false) := by decide

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文
第二十一条　被监督机关应当自收到《行政执法监督通知书》之日起三十日内整改落实，并向行政执法监督机关报送整改落实情况。
被监督机关对《行政执法监督通知书》有异议的，可以自收到《行政执法监督通知书》之日起十五日内，向行政执法监督机关申请复查，行政执法监督机关应当自收到申请之日起十五日内予以复查并答复。
期限余量 · 「自收到《行政执法监督通知书》之日起三十日内」
-/
def left_2c90e5b96a292396016bc106f8142d74 := remaining .day 30
theorem rule_2c90e5b96a292396016bc106f8142d74 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016bc106f8142d74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96a292396016bc106f8142d74 .day 29, left_2c90e5b96a292396016bc106f8142d74 .day 30, left_2c90e5b96a292396016bc106f8142d74 .day 31, left_2c90e5b96a292396016bc106f8142d74 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第十七条　计量检定机构应当自接到受检计量器具之日起十五日内完成检定工作；特殊情况需延长时间的，由检定机构与送检单位协商确定。对送检的计量器具应当妥善保管，不得损坏。
期限余量 · 「自接到受检计量器具之日起十五日内」
-/
def left_ff808181907351a50190fdca026d5c3d := remaining .day 15
theorem rule_ff808181907351a50190fdca026d5c3d (used : Nat) :
    (∃ r : Int, left_ff808181907351a50190fdca026d5c3d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181907351a50190fdca026d5c3d .day 14, left_ff808181907351a50190fdca026d5c3d .day 15, left_ff808181907351a50190fdca026d5c3d .day 16, left_ff808181907351a50190fdca026d5c3d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十九条　违反本条例规定，汽车租赁经营者和承租人使用租赁车辆从事或者变相从事其他客运经营活动的，由县级以上人民政府交通运输主管部门责令限期改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081818c24df58018ca4f74c135125 := inBand 1000000 3000000
theorem rule_ff8081818c24df58018ca4f74c135125 (fen : Nat) :
    fine_ff8081818c24df58018ca4f74c135125 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c24df58018ca4f74c135125 999999, fine_ff8081818c24df58018ca4f74c135125 1000000, fine_ff8081818c24df58018ca4f74c135125 3000000, fine_ff8081818c24df58018ca4f74c135125 3000001) =
    (false, true, true, false) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第四十八条　邮政企业、快递企业应当向社会公布其快件查询、损失赔偿、投诉处理等服务事项。对于用户的投诉，应当自接到投诉之日起七日内予以处理并答复用户。
用户对处理结果不满意的，可以向邮政管理部门申诉，邮政管理部门应当自接到申诉之日起三十日内予以答复。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff8081819014e99a01902ef2369400f7 := remaining .day 7
theorem rule_ff8081819014e99a01902ef2369400f7 (used : Nat) :
    (∃ r : Int, left_ff8081819014e99a01902ef2369400f7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819014e99a01902ef2369400f7 .day 6, left_ff8081819014e99a01902ef2369400f7 .day 7, left_ff8081819014e99a01902ef2369400f7 .day 8, left_ff8081819014e99a01902ef2369400f7 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文
第十八条　稽察特派员应当自项目稽察结束之日起的10个工作日内向稽察特派员办公室提交稽察报告。
被稽察单位存在违法行为的，稽察特派员应当同时提出整改和处理意见，报稽察特派员办公室审定并下达整改通知书；对重大问题的整改和处理意见，由稽察特派员办公室报省人民政府批准。
期限余量 · 「10个工作日内」
-/
def left_4028abcc612777930161280f6c254fd4 := remaining .workday 10
theorem rule_4028abcc612777930161280f6c254fd4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280f6c254fd4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161280f6c254fd4 .workday 9, left_4028abcc612777930161280f6c254fd4 .workday 10, left_4028abcc612777930161280f6c254fd4 .workday 11, left_4028abcc612777930161280f6c254fd4 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文
第二十六条　对错案和执法过错责任人作出处理决定后，应在十日内将处理决定书面通知本人。
错案和执法过错责任人对处理决定不服的，可依照法律和有关规定向原处理机关申请复查，复查决定应在一个月内作出。错案和执法过错责任人有权向原处理机关的上一级机关提出申诉。
复查和申诉期间，不停止处理决定的执行。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016127f8ff8939a6 := remaining .day 10
theorem rule_4028abcc61277793016127f8ff8939a6 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f8ff8939a6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127f8ff8939a6 .day 9, left_4028abcc61277793016127f8ff8939a6 .day 10, left_4028abcc61277793016127f8ff8939a6 .day 11, left_4028abcc61277793016127f8ff8939a6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文
第五十八条　违反本条例规定，有下列情形之一的，由县级以上人民政府文物主管部门责令改正，造成严重后果的，处十万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书：
（一）在禁止工程建设的长城点段的保护范围内进行工程建设的；
（二）在长城保护范围或者建设控制地带内进行工程建设，未依法报批的；
（三）因工程建设拆除、穿越、迁移长城的，或者未采取本条例规定的方式进行工程建设的。
在长城保护范围内或者建设控制地带内建设污染长城及其环境的设施的，或者对已有的污染长城及其环境的设施未在规定的期限内完成治理的，由县级以上人民政府生态环境主管部门依照有关法律、法规的规定给予处罚。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff80808177e75f88017906ef5bf75ba7 := inBand 10000000 50000000
theorem rule_ff80808177e75f88017906ef5bf75ba7 (fen : Nat) :
    fine_ff80808177e75f88017906ef5bf75ba7 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80808177e75f88017906ef5bf75ba7 9999999, fine_ff80808177e75f88017906ef5bf75ba7 10000000, fine_ff80808177e75f88017906ef5bf75ba7 50000000, fine_ff80808177e75f88017906ef5bf75ba7 50000001) =
    (false, true, true, false) := by decide

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文
第五十三条　违反本条例规定，侵占、损毁、拆除或者擅自移动地震监测设施保护标志、地震观测环境保护标志及地震应急避难场所标志的，由县级以上人民政府地震工作主管部门责令改正，恢复原状；情节严重的，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80808174686e4f01746c5735ed0179 := inBand 200000 1000000
theorem rule_ff80808174686e4f01746c5735ed0179 (fen : Nat) :
    fine_ff80808174686e4f01746c5735ed0179 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808174686e4f01746c5735ed0179 199999, fine_ff80808174686e4f01746c5735ed0179 200000, fine_ff80808174686e4f01746c5735ed0179 1000000, fine_ff80808174686e4f01746c5735ed0179 1000001) =
    (false, true, true, false) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文
第四十八条　违反本条例规定，非煤矿山建设工程的设计文件未按照有关要求备案的，由非煤矿山所在地县级以上人民政府自然资源主管部门责令停止建设、限期整改；拒不停止建设或者限期整改不到位的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff80808172b5f6e301730e4a20a228e3 := inBand 5000000 20000000
theorem rule_ff80808172b5f6e301730e4a20a228e3 (fen : Nat) :
    fine_ff80808172b5f6e301730e4a20a228e3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff80808172b5f6e301730e4a20a228e3 4999999, fine_ff80808172b5f6e301730e4a20a228e3 5000000, fine_ff80808172b5f6e301730e4a20a228e3 20000000, fine_ff80808172b5f6e301730e4a20a228e3 20000001) =
    (false, true, true, false) := by decide

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文
第十五条　公民、法人或者其他组织对拟列入非物质文化遗产代表性项目名录的项目有异议的，可以在公示期内向县级以上人民政府文化主管部门提出书面意见。县级以上人民政府文化主管部门经调查情况属实的，应当终止对该项目的认定，将有关情况以书面形式告知异议人；情况不属实的，应当自收到书面意见之日起二十日内以书面形式告知异议人，并说明理由。
期限余量 · 「自收到书面意见之日起二十日内」
-/
def left_4028abcc61277793016127fc0d133d03 := remaining .day 20
theorem rule_4028abcc61277793016127fc0d133d03 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fc0d133d03 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127fc0d133d03 .day 19, left_4028abcc61277793016127fc0d133d03 .day 20, left_4028abcc61277793016127fc0d133d03 .day 21, left_4028abcc61277793016127fc0d133d03 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文
第十二条　县级以上人民政府作出的关于预算的决定、命令，应当报本级人民代表大会常务委员会。
县级以上人民政府财政部门制定的重大财政政策文件应当自出台之日起十五日内送本级人大常委会预算工作机构。
期限余量 · 「自出台之日起十五日内」
-/
def left_ff8081819014ec3f01902e6aee97648a := remaining .day 15
theorem rule_ff8081819014ec3f01902e6aee97648a (used : Nat) :
    (∃ r : Int, left_ff8081819014ec3f01902e6aee97648a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819014ec3f01902e6aee97648a .day 14, left_ff8081819014ec3f01902e6aee97648a .day 15, left_ff8081819014ec3f01902e6aee97648a .day 16, left_ff8081819014ec3f01902e6aee97648a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文
第三十六条　违反本条例规定，在未经批准的区域使用“风景名胜区”字样的，由县级以上人民政府风景名胜区主管部门责令改正；拒不改正的，处以五千元以上两万元以下的罚款。
罚款区间 · 「五千元以上两万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0196c080626bc := inBand 500000 2000000
theorem rule_ff8081819ff541ea01a0196c080626bc (fen : Nat) :
    fine_ff8081819ff541ea01a0196c080626bc fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0196c080626bc 499999, fine_ff8081819ff541ea01a0196c080626bc 500000, fine_ff8081819ff541ea01a0196c080626bc 2000000, fine_ff8081819ff541ea01a0196c080626bc 2000001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第六十一条　违反本条例第二十五条规定，由县级以上人民政府市场监管理部门责令改正；拒不改正的，对小作坊处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8081819aedd63e019b1feee02144a2 := inBand 100000 300000
theorem rule_ff8081819aedd63e019b1feee02144a2 (fen : Nat) :
    fine_ff8081819aedd63e019b1feee02144a2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819aedd63e019b1feee02144a2 99999, fine_ff8081819aedd63e019b1feee02144a2 100000, fine_ff8081819aedd63e019b1feee02144a2 300000, fine_ff8081819aedd63e019b1feee02144a2 300001) =
    (false, true, true, false) := by decide

/- 《河北省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0
原文
第七条　餐饮服务从业人员未佩戴口罩或者未规范佩戴口罩的，由县级人民政府市场监督管理部门责令改正，拒不改正的，处十元以上五十元以下罚款；餐饮服务提供者未尽到管理责任，其从业人员被累计处罚三人次以上的，由县级人民政府市场监督管理部门予以通报批评并处一千元以上二千元以下罚款。
餐饮服务提供者未按照规定为其从业人员免费提供符合国家、行业等相关标准的口罩的，由县级人民政府市场监督管理部门责令改正，拒不改正的，予以通报批评并处一千元以上二千元以下罚款。
县级人民政府市场监督管理部门根据工作需要，可以依法委托乡镇人民政府、街道办事处实施本条第一款、第二款规定的行政处罚。
罚款区间 · 「十元以上五十元以下罚款」
-/
def fine_ff8081818180929401818a94ad265fc0 := inBand 1000 5000
theorem rule_ff8081818180929401818a94ad265fc0 (fen : Nat) :
    fine_ff8081818180929401818a94ad265fc0 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (fine_ff8081818180929401818a94ad265fc0 999, fine_ff8081818180929401818a94ad265fc0 1000, fine_ff8081818180929401818a94ad265fc0 5000, fine_ff8081818180929401818a94ad265fc0 5001) =
    (false, true, true, false) := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第三十八条　违反本条例第十三条规定，在轨道快线路堤坡脚、路堑坡顶或者桥梁外侧起向外各二百米范围内新开采地下水的，由轨道快线沿线县级以上人民政府有关部门责令停止违法行为，限期封闭取水工程、恢复原状；逾期未改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819e48b493019ebae11d4105fa := inBand 5000000 10000000
theorem rule_ff8081819e48b493019ebae11d4105fa (fen : Nat) :
    fine_ff8081819e48b493019ebae11d4105fa fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819e48b493019ebae11d4105fa 4999999, fine_ff8081819e48b493019ebae11d4105fa 5000000, fine_ff8081819e48b493019ebae11d4105fa 10000000, fine_ff8081819e48b493019ebae11d4105fa 10000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第九十五条　建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由县级以上人民政府有关部门或者流域管理机构依据职权，责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff80808177e75f8801786d00301a22d5 := inBand 5000000 10000000
theorem rule_ff80808177e75f8801786d00301a22d5 (fen : Nat) :
    fine_ff80808177e75f8801786d00301a22d5 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80808177e75f8801786d00301a22d5 4999999, fine_ff80808177e75f8801786d00301a22d5 5000000, fine_ff80808177e75f8801786d00301a22d5 10000000, fine_ff80808177e75f8801786d00301a22d5 10000001) =
    (false, true, true, false) := by decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文
第六十六条　违反本条例规定，在自然保护区修筑围堤围埝的，由县级以上人民政府有关部门责令停止违法行为，限期拆除有关设施；拒不停止违法行为的，处五万元以上十万元以下的罚款，并依法予以拆除。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0196a20933d41 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a0196a20933d41 (fen : Nat) :
    fine_ff8081819ff54a6401a0196a20933d41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0196a20933d41 4999999, fine_ff8081819ff54a6401a0196a20933d41 5000000, fine_ff8081819ff54a6401a0196a20933d41 10000000, fine_ff8081819ff54a6401a0196a20933d41 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
