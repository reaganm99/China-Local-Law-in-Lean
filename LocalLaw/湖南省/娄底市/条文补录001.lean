import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文
第三十五条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由市人民代表大会常务委员会发布公告予以公布，并在《娄底日报》上刊登公告和地方性法规全文。公告中应当载明该地方性法规的制定机关、通过和施行日期，并注明批准机关和批准时间。
地方性法规公布后，应当在《娄底市人民代表大会常务委员会公报》和娄底人大网上全文刊登。在公报上刊登的地方性法规文本为标准文本。地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由市人民代表大会常务委员会发布公告予以公布。
地方性法规自公布之日起十日内，市人民代表大会常务委员会应当将有关地方性法规标准文本和公告等书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_c7b1e84ae1de_35 := remaining .day 30
theorem rule_c7b1e84ae1de_35 (used : Nat) :
    (∃ r : Int, check_c7b1e84ae1de_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c7b1e84ae1de_35 .day 29, check_c7b1e84ae1de_35 .day 30, check_c7b1e84ae1de_35 .day 31, check_c7b1e84ae1de_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文
第三十八条　法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过。法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_c7b1e84ae1de_38 := remaining .day 30
theorem rule_c7b1e84ae1de_38 (used : Nat) :
    (∃ r : Int, check_c7b1e84ae1de_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c7b1e84ae1de_38 .day 29, check_c7b1e84ae1de_38 .day 30, check_c7b1e84ae1de_38 .day 31, check_c7b1e84ae1de_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文
第五十一条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_c7b1e84ae1de_51 := reached 20200501
theorem rule_c7b1e84ae1de_51 (d : Nat) (h : check_c7b1e84ae1de_51 d) (later : Nat) (le : d ≤ later) :
    check_c7b1e84ae1de_51 later := reached_later h le
example : ¬ check_c7b1e84ae1de_51 20200430 ∧ check_c7b1e84ae1de_51 20200501 := by
  unfold check_c7b1e84ae1de_51 reached
  decide

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文
第二十一条　在仙女寨区域内禁止从事下列行为：
（一）开山、采石、采砂、开矿、取土、开窑、开荒等破坏植被或者地形地貌的活动；
（二）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（三）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（四）燃放许愿灯、孔明灯等带有明火的空中飘移物，燃放烟花爆竹，在森林防火区野外生火、烧薪炭、烧香点烛；
（五）使用剧毒、高毒、高残留的农药；
（六）在允许露天烧烤的范围外露天烧烤食品或者为露天烧烤食品提供场地；
（七）猎捕野生动物，采集国家和本省保护的野生植物；
（八）未经批准引进、释放或者丢弃外来物种；
（九）损毁界碑、界桩、标志、标牌等公共设施；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在仙女寨区域内禁止从事下列行为：」
-/
def check_4f09f67f024d_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4f09f67f024d_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4f09f67f024d_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4f09f67f024d_21, and_assoc]
example : (check_4f09f67f024d_21 false false false false false false false false false false, check_4f09f67f024d_21 false false false false false false false false false true, check_4f09f67f024d_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文
第二十五条　违反本条例第十一条第一款第一项至第三项，第十二条第一款规定，在仙女寨区域内从事违法建设活动的，由娄星区人民政府自然资源或者其他有关部门责令停止违法行为，限期拆除违法建筑物、构筑物或者其他设施，恢复原状，可以处建设工程造价百分之十以下的罚款。
违反本条例第十一条第一款第四项规定，在仙女寨区域内建设畜禽养殖场、养殖小区的，由娄底市人民政府生态环境部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报娄底市人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_4f09f67f024d_25 := inBand 3000000 10000000
theorem rule_4f09f67f024d_25 (fen : Nat) :
    check_4f09f67f024d_25 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_4f09f67f024d_25 2999999, check_4f09f67f024d_25 3000000, check_4f09f67f024d_25 10000000, check_4f09f67f024d_25 10000001) =
    (false, true, true, false) := by decide

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文
第二十八条　违反本条例第二十一条有关规定的，由相关部门分别实施下列处罚：
（一）开山、采石、采砂、开矿、取土、开窑、开荒等破坏植被或者地形地貌的，依法赔偿损失，由娄星区人民政府自然资源或者其他有关部门责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，对单位可以并处五万元以上三十万元以下的罚款，对个人可以并处二千元以上一万元以下的罚款；
（二）焚烧塑料、皮革、垃圾、橡胶、沥青、油毡等产生有毒有害烟尘或者恶臭气体物质的，由娄底市人民政府生态环境部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款；
（三）随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由仙女寨区域管理机构责令停止违法行为，限期改正，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款；
（四）燃放许愿灯、孔明灯等带有明火的空中飘移物，燃放烟花爆竹的，依照《中华人民共和国治安管理处罚法》、国务院《烟花爆竹安全管理条例》等法律、法规的规定处罚；在森林防火区野外生火、烧薪炭、烧香点烛的，由娄星区人民政府林业部门责令停止违法行为，给予警告，对单位并处一万元以上五万元以下的罚款，对个人并处二百元以上三千元以下的罚款；
（五）使用剧毒、高毒、高残留农药的，依照《中华人民共和国大气污染防治法》、国务院《农药管理条例》等法律、法规的规定处罚；
（六）在允许露天烧烤的范围外露天烧烤食品或者为露天烧烤食品提供场地的，由仙女寨区域管理机构责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下的罚款。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def check_4f09f67f024d_28 := inBand 5000000 30000000
theorem rule_4f09f67f024d_28 (fen : Nat) :
    check_4f09f67f024d_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_4f09f67f024d_28 4999999, check_4f09f67f024d_28 5000000, check_4f09f67f024d_28 30000000, check_4f09f67f024d_28 30000001) =
    (false, true, true, false) := by decide

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文
第三十条　仙女寨区域管理机构、仙女寨区域所在地乡镇人民政府和县级以上人民政府及其部门工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反仙女寨区域规划审批建设活动；
（二）侵占、截留、挪用生态补偿等资金；
（三）对仙女寨区域内的违法行为不及时查处或者查处不力；
（四）法律、法规规定的其他情形。
任一情形 · 「仙女寨区域管理机构、仙女寨区域所在地乡镇人民政府和县级以上人民政府及其部门工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4f09f67f024d_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4f09f67f024d_30 (x1 x2 x3 x4 : Bool) :
    check_4f09f67f024d_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4f09f67f024d_30, and_assoc]
example : (check_4f09f67f024d_30 false false false false, check_4f09f67f024d_30 false false false true, check_4f09f67f024d_30 true false false false) =
    (false, true, true) := by decide

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文
第十三条　本规定自2024年2月1日起施行。
施行日 · 「本规定自2024年2月1日起施行。」
-/
def check_ef897582b37c_13 := reached 20240201
theorem rule_ef897582b37c_13 (d : Nat) (h : check_ef897582b37c_13 d) (later : Nat) (le : d ≤ later) :
    check_ef897582b37c_13 later := reached_later h le
example : ¬ check_ef897582b37c_13 20240131 ∧ check_ef897582b37c_13 20240201 := by
  unfold check_ef897582b37c_13 reached
  decide

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文
第九条　实行农村垃圾清理责任制度：
（一）承包地、承包水域、宅基地，承包者、经营者、使用者为责任人；
（二）村范围内的村组公路、人行道、河流、沟渠等公共区域，村民委员会为责任人；
（三）集市、农贸市场，管理者、经营者为责任人；
（四）旅游、餐饮、娱乐、商场等经营场所，管理者、经营者为责任人；
（五）公园、广场、公共绿地等公共场所，管理者为责任人；
（六）村范围内的机关、企事业单位、社会团体以及其他组织的工作、生产经营场所，该单位为责任人；
（七）节庆、文体、喜庆和丧葬等活动产生的垃圾，活动组织者、实施者为责任人；
（八）施工场所，建设业主、施工人为责任人。
按照第一款规定不能确定责任人的，由所在地乡镇人民政府或者村民委员会确定。
任何单位和个人都应当依法在指定的地点分类投放生活垃圾。违反规定，未在指定的地点分类投放生活垃圾的，由县级以上人民政府农业农村部门或者由其委托的乡镇人民政府责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处二百元以下的罚款。
禁止将已经分类投放的生活垃圾混合收集、运输，禁止不按规定利用、处置生活垃圾。违反规定的，由县级以上人民政府农业农村部门或者由其委托的乡镇人民政府责令改正；情节严重的，对单位处五千元以上二万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_27f368b6d440_9 := inBand 5000000 50000000
theorem rule_27f368b6d440_9 (fen : Nat) :
    check_27f368b6d440_9 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_27f368b6d440_9 4999999, check_27f368b6d440_9 5000000, check_27f368b6d440_9 50000000, check_27f368b6d440_9 50000001) =
    (false, true, true, false) := by decide

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文
第十一条　破损的房屋，所有权人、使用人或者管理人等房屋使用安全责任人应当依法进行维修。经依法鉴定存在危险的房屋，房屋使用安全责任人应当按照规定及时采取加固、拆除等安全处置措施，未及时采取措施，危及公共安全的，房屋所在地乡镇人民政府应当立即组织采取应急处置措施；房屋使用安全责任人应当立即停止使用并组织人员撤离。
违反第一款规定，危险房屋的使用安全责任人未及时采取加固、拆除等安全处置措施，危及公共安全的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，由县级以上人民政府住房城乡建设主管部门组织采取必要的措施消除危险，对单位处五万元以上十万元以下的罚款，对个人处三千元以上一万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_27f368b6d440_11 := inBand 5000000 10000000
theorem rule_27f368b6d440_11 (fen : Nat) :
    check_27f368b6d440_11 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_27f368b6d440_11 4999999, check_27f368b6d440_11 5000000, check_27f368b6d440_11 10000000, check_27f368b6d440_11 10000001) =
    (false, true, true, false) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文
第十四条　村民委员会收到申请后，应当及时安排人员到现场查看，征求拟建住房相邻权利人和集体土地所有者意见，并将申请理由、拟用地位置和面积、拟建层数和建筑面积等情况公示七日。符合条件的，村民委员会应当自公示期满之日起五日内签署意见，报送乡（镇）人民政府审批；不符合条件的，村民委员会应当书面说明理由。
申请人对村民委员会不予同意的意见不服的，可以自收到意见之日起十日内向乡（镇）人民政府申请复核，乡（镇）人民政府应当自收到村民复核申请之日起十个工作日内予以书面答复。
日数余量 · 「自公示期满之日起五日内」
-/
def check_a48e59a5e5f7_14 := remaining .day 5
theorem rule_a48e59a5e5f7_14 (used : Nat) :
    (∃ r : Int, check_a48e59a5e5f7_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a48e59a5e5f7_14 .day 4, check_a48e59a5e5f7_14 .day 5, check_a48e59a5e5f7_14 .day 6, check_a48e59a5e5f7_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文
第十五条　乡（镇）人民政府收到村民委员会报送的申请材料后，应当及时安排人员到现场核查，并自收到申请材料之日起十五个工作日内依法作出审批决定。经审查符合条件的，核发乡村建设规划许可和农村宅基地批准文件；不符合条件的，作出不予批准决定，并书面说明理由。申请人对不予批准决定不服的，可以依法申请行政复议或者提起行政诉讼。
宅基地占用农用地的，应当依法办理农用地转用审批手续。
乡（镇）人民政府应当确定一个窗口或者机构受理农村住房建设申请。
工作日数余量 · 「自收到申请材料之日起十五个工作日内」
-/
def check_a48e59a5e5f7_15 := remaining .workday 15
theorem rule_a48e59a5e5f7_15 (used : Nat) :
    (∃ r : Int, check_a48e59a5e5f7_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a48e59a5e5f7_15 .workday 14, check_a48e59a5e5f7_15 .workday 15, check_a48e59a5e5f7_15 .workday 16, check_a48e59a5e5f7_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文
第十七条　村民申请建设住房，有下列情形之一的，不予批准：
（一）不是本集体经济组织成员的；
（二）不符合村庄规划，或者不符合划定的住房建设用地范围要求的；
（三）不符合宅基地选址要求、用地面积标准的；
（四）不符合一户一宅规定的；
（五）原有房屋出售、出租、赠与他人或者改作生产经营用途的；
（六）原有住房被征收或者因扶贫搬迁等原因已经按照有关规定予以安置的；
（七）已经另行立户，但分户前的宅基地面积超过标准，且超过的面积达到新立户宅基地面积标准的；
（八）所申请的宅基地存在权属争议的；
（九）有违法建设农村住房行为尚未处理结案的；
（十）法律、法规规定不予批准的其他情形。
任一情形 · 「村民申请建设住房，有下列情形之一的，不予批准：」
-/
def check_a48e59a5e5f7_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_a48e59a5e5f7_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_a48e59a5e5f7_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_a48e59a5e5f7_17, and_assoc]
example : (check_a48e59a5e5f7_17 false false false false false false false false false false, check_a48e59a5e5f7_17 false false false false false false false false false true, check_a48e59a5e5f7_17 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文
第二十四条　住房竣工后，村民应当申请乡（镇）人民政府对住房用地、规划实施等情况进行核实。
乡（镇）人民政府应当自收到申请之日起五个工作日内，安排人员到现场核实。核实合格的，出具核实意见；核实不合格的，依法予以处理。
建房村民收到核实意见后，应当组织竣工验收。验收不合格的，不得入住。
建房村民应当在竣工验收合格后，持建设住房的批准文件和用地、规划实施核实意见等材料申请办理不动产登记。属于异地新建住房的，应当一并办理原有宅基地使用权注销登记。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_a48e59a5e5f7_24 := remaining .workday 5
theorem rule_a48e59a5e5f7_24 (used : Nat) :
    (∃ r : Int, check_a48e59a5e5f7_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a48e59a5e5f7_24 .workday 4, check_a48e59a5e5f7_24 .workday 5, check_a48e59a5e5f7_24 .workday 6, check_a48e59a5e5f7_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文
第三十一条　违反本条例规定，有下列情形之一的，依法追究相关人员责任：
（一）未按照规定编制或者修改村庄规划的；
（二）未按照规定的条件和程序办理审批手续的；
（三）未按照规定开展定位放线和用地、规划实施情况核实的；
（四）对农村住房建设违法行为巡查不到位、报告不及时、制止查处不力的；
（五）其他玩忽职守、滥用职权、徇私舞弊的情形。
任一情形 · 「违反本条例规定，有下列情形之一的，依法追究相关人员责任：」
-/
def check_a48e59a5e5f7_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a48e59a5e5f7_31 (x1 x2 x3 x4 x5 : Bool) :
    check_a48e59a5e5f7_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a48e59a5e5f7_31, and_assoc]
example : (check_a48e59a5e5f7_31 false false false false false, check_a48e59a5e5f7_31 false false false false true, check_a48e59a5e5f7_31 true false false false false) =
    (false, true, true) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文
第三十三条　违反本条例规定，农村建筑工匠或者建筑施工企业有下列情形之一的，由县（市、区）人民政府住房城乡建设主管部门或者其委托的乡（镇）人民政府责令改正；情节严重的，处两千元以上一万元以下的罚款；造成损失的，依法赔偿损失：
（一）未按照定位放线位置、设计图纸、施工技术标准和操作规程施工的；
（二）偷工减料或者使用不合格的建筑材料、建筑构（配）件和设备的。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def check_a48e59a5e5f7_33 := inBand 200000 1000000
theorem rule_a48e59a5e5f7_33 (fen : Nat) :
    check_a48e59a5e5f7_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a48e59a5e5f7_33 199999, check_a48e59a5e5f7_33 200000, check_a48e59a5e5f7_33 1000000, check_a48e59a5e5f7_33 1000001) =
    (false, true, true, false) := by decide

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文
第三十二条　违反本条例第十条第一项、第二项，第十一条、第十二条、第十三条规定，在森林公园内从事违法建设活动的，由新化县人民政府林业主管部门责令改正，有违法所得的没收违法所得；造成森林风景资源破坏的，限期进行生态修复，并处生态修复所需费用两倍以上五倍以下的罚款。
违反本条例第十条第三项规定的，由娄底市人民政府生态环境主管部门或者其有关派出机构责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并由新化县人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_61a10b6a14ea_32 := inBand 3000000 10000000
theorem rule_61a10b6a14ea_32 (fen : Nat) :
    check_61a10b6a14ea_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_61a10b6a14ea_32 2999999, check_61a10b6a14ea_32 3000000, check_61a10b6a14ea_32 10000000, check_61a10b6a14ea_32 10000001) =
    (false, true, true, false) := by decide

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文
第三十三条　违反本条例第十六条第一项至三项规定的，由新化县人民政府林业主管部门责令改正，有违法所得的没收违法所得；造成森林风景资源破坏的，限期进行生态修复，并处生态修复所需费用两倍以上五倍以下的罚款。
违反本条例第十六条第九项至第十二项规定的，由森林公园管理机构责令改正；拒不改正的，处一百元以上五百元以下的罚款；造成损失的，依法赔偿损失。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_61a10b6a14ea_33 := inBand 10000 50000
theorem rule_61a10b6a14ea_33 (fen : Nat) :
    check_61a10b6a14ea_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_61a10b6a14ea_33 9999, check_61a10b6a14ea_33 10000, check_61a10b6a14ea_33 50000, check_61a10b6a14ea_33 50001) =
    (false, true, true, false) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文
第三十八条　违反本条例第二十二条第一款规定，在禁止养殖区域内建设畜禽养殖场、养殖小区的，由市人民政府生态环境主管部门或者其有关派出机构责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报孙水河流域县级以上人民政府责令拆除或者关闭。
违反本条例第三十条第一款第二项规定，在饮用水水源保护区建设畜禽养殖场、养殖小区的，由市人民政府生态环境主管部门或者其有关派出机构责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_eda45f650239_38 := inBand 3000000 10000000
theorem rule_eda45f650239_38 (fen : Nat) :
    check_eda45f650239_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_eda45f650239_38 2999999, check_eda45f650239_38 3000000, check_eda45f650239_38 10000000, check_eda45f650239_38 10000001) =
    (false, true, true, false) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文
第三十九条　违反本条例第二十六条第一项、第二项、第三项、第四项、第五项规定，有下列情形之一的，由市人民政府生态环境主管部门或者其有关派出机构责令停止违法行为，采取治理措施消除污染，处以罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者向河流、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物；
（二）在水体清洗装贮过油类或者有毒有害污染物的车辆、容器；
（三）违反国家有关规定或者标准，向水体排放含热废水或者含病原体的污水；
（四）向水体排放油类、酸液、碱液；
（五）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下。
有前款第二项、第三项情形之一的，处二万元以上二十万元以下的罚款；有前款第一项、第四项情形之一的，处十万元以上一百万元以下的罚款；有前款第五项情形的，处二十万元以上二百万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_eda45f650239_39 := inBand 2000000 20000000
theorem rule_eda45f650239_39 (fen : Nat) :
    check_eda45f650239_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_eda45f650239_39 1999999, check_eda45f650239_39 2000000, check_eda45f650239_39 20000000, check_eda45f650239_39 20000001) =
    (false, true, true, false) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文
第四十三条　违反本条例第二十八条第二款规定，在孙水河干流或者白马水库管理范围内采砂的，由孙水河流域县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_eda45f650239_43 := inBand 20000000 200000000
theorem rule_eda45f650239_43 (fen : Nat) :
    check_eda45f650239_43 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_eda45f650239_43 19999999, check_eda45f650239_43 20000000, check_eda45f650239_43 200000000, check_eda45f650239_43 200000001) =
    (false, true, true, false) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文
第四十四条　违反本条例第三十条第一款第一项规定，在孙水河流域饮用水水源保护区内设置排污口的，由孙水河流域县级以上人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由市人民政府生态环境主管部门或者其有关派出机构处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
违反本条例第三十一条、第三十二条第一款第一项规定，在孙水河流域饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目，或者在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的，由市人民政府生态环境主管部门或者其有关派出机构责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_eda45f650239_44 := inBand 50000000 100000000
theorem rule_eda45f650239_44 (fen : Nat) :
    check_eda45f650239_44 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_eda45f650239_44 49999999, check_eda45f650239_44 50000000, check_eda45f650239_44 100000000, check_eda45f650239_44 100000001) =
    (false, true, true, false) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文
第四十六条　违反本条例第三十二条第一款第二项规定，在孙水河流域饮用水水源一级保护区内进行网箱养殖、拦网养殖、投饵养殖，组织旅游、游泳、垂钓、水上运动或者其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门或者其有关派出机构责令停止违法行为，处二万元以上十万元以下罚款；个人在孙水河流域饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染水体的活动的，由市人民政府生态环境主管部门或者其有关派出机构责令停止违法行为，可以处二百元以上五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_eda45f650239_46 := inBand 2000000 10000000
theorem rule_eda45f650239_46 (fen : Nat) :
    check_eda45f650239_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_eda45f650239_46 1999999, check_eda45f650239_46 2000000, check_eda45f650239_46 10000000, check_eda45f650239_46 10000001) =
    (false, true, true, false) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文
第四十七条　孙水河流域乡镇以上人民政府、有关主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）不依法作出行政许可的；
（二）不履行污染物排放总量削减、控制职责，或者不依法责令拆除、关闭应当拆除、关闭的设施、项目的；
（三）不履行水质监测职责或者发布虚假监测信息的；
（四）不履行排污口管理职责的；
（五）不履行取水总量控制和水资源调度职责的；
（六）不履行本条例规定的其他职责的。
任一情形 · 「孙水河流域乡镇以上人民政府、有关主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_eda45f650239_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_eda45f650239_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_eda45f650239_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_eda45f650239_47, and_assoc]
example : (check_eda45f650239_47 false false false false false false, check_eda45f650239_47 false false false false false true, check_eda45f650239_47 true false false false false false) =
    (false, true, true) := by decide

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文
第七条　有下列情形之一的，禁止设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志、通信设施、雷电防护装置使用的；
（三）利用行道树或者损毁绿地的；
（四）在人员密集场所遮挡门窗等影响逃生、灭火救援的；
（五）妨碍生产或者人民生活，损害市容市貌的；
（六）利用危险、违法建（构）筑物或者设置后可能危及建（构）筑物和其他设施安全的；
（七）在国家机关、文物保护单位、风景名胜区等的建筑控制地带，或者市、县（市、区）人民政府禁止设置户外广告的区域设置的；
（八）法律、法规、规章、强制性国家标准禁止设置的其他情形。
任一情形 · 「有下列情形之一的，禁止设置户外广告：」
-/
def check_e8a57e1c866d_7 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e8a57e1c866d_7 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e8a57e1c866d_7 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e8a57e1c866d_7, and_assoc]
example : (check_e8a57e1c866d_7 false false false false false false false false, check_e8a57e1c866d_7 false false false false false false false true, check_e8a57e1c866d_7 true false false false false false false false) =
    (false, true, true) := by decide

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文
第八条　有下列情形之一的，禁止设置户外招牌：
（一）在建（构）筑物合法用地范围以外的；
（二）利用危险、违法建（构）筑物或者设置后可能危及建（构）筑物和其他设施安全的；
（三）影响市政公用设施、交通安全设施、交通标志、消防设施、消防安全标志、通信设施正常使用的；
（四）法律、法规、规章、强制性国家标准禁止设置的其他情形。
任一情形 · 「有下列情形之一的，禁止设置户外招牌：」
-/
def check_e8a57e1c866d_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e8a57e1c866d_8 (x1 x2 x3 x4 : Bool) :
    check_e8a57e1c866d_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e8a57e1c866d_8, and_assoc]
example : (check_e8a57e1c866d_8 false false false false, check_e8a57e1c866d_8 false false false true, check_e8a57e1c866d_8 true false false false) =
    (false, true, true) := by decide

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文
第十三条　违反本规定第六条第一款，设置非大型户外广告和招牌不符合城市容貌标准或者设置规范的，由城市管理部门责令设置人限期改正或者自行拆除；逾期未改正或者未拆除的，依法强制拆除，处一千元以上五千元以下的罚款。
违反本规定第九条，设置人未经许可或者未按照许可的要求设置大型户外广告的，由城市管理部门责令限期改正或者自行拆除；逾期未改正或者未拆除的，依法强制拆除，按照设置面积每平方米五百元的标准处以罚款，罚款金额最高不超过五万元。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_e8a57e1c866d_13 := inBand 100000 500000
theorem rule_e8a57e1c866d_13 (fen : Nat) :
    check_e8a57e1c866d_13 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e8a57e1c866d_13 99999, check_e8a57e1c866d_13 100000, check_e8a57e1c866d_13 500000, check_e8a57e1c866d_13 500001) =
    (false, true, true, false) := by decide

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文
第二十六条　违反本条例第七条第十一项规定，有下列行为之一的，由公安机关责令改正，给予警告；拒不改正的，处一百元以上二百元以下的罚款：
（一）在城市、县城建成区携带犬只出户，未牵引犬绳的;
（二）携带除导盲犬以外的犬只搭乘公共交通工具或者进入机关办公区、医院、学校、体育馆、图书馆、博物馆、影剧院、候车室、餐馆、宾馆、商场的。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_b0d5e4261d63_26 := inBand 10000 20000
theorem rule_b0d5e4261d63_26 (fen : Nat) :
    check_b0d5e4261d63_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b0d5e4261d63_26 9999, check_b0d5e4261d63_26 10000, check_b0d5e4261d63_26 20000, check_b0d5e4261d63_26 20001) =
    (false, true, true, false) := by decide

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文
第二十七条　违反本条例第八条第八项规定，在公共交通工具、室内公共场所吸烟的，由市人民政府确定的行政执法部门责令改正，处五十元罚款；拒不改正的，处二百元罚款。
违反本条例第二十二条第一款规定，公共交通工具和室内公共场所的经营者或者管理者对吸烟行为未予劝阻的，由市人民政府确定的行政执法部门责令改正，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_b0d5e4261d63_27 := inBand 50000 100000
theorem rule_b0d5e4261d63_27 (fen : Nat) :
    check_b0d5e4261d63_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b0d5e4261d63_27 49999, check_b0d5e4261d63_27 50000, check_b0d5e4261d63_27 100000, check_b0d5e4261d63_27 100001) =
    (false, true, true, false) := by decide

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文
第三十二条　本条例自2021年11月20日起施行。
施行日 · 「本条例自2021年11月20日起施行。」
-/
def check_b0d5e4261d63_32 := reached 20211120
theorem rule_b0d5e4261d63_32 (d : Nat) (h : check_b0d5e4261d63_32 d) (later : Nat) (le : d ≤ later) :
    check_b0d5e4261d63_32 later := reached_later h le
example : ¬ check_b0d5e4261d63_32 20211119 ∧ check_b0d5e4261d63_32 20211120 := by
  unfold check_b0d5e4261d63_32 reached
  decide

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文
第六条　道路临时停车泊位的施划应当遵循严格控制和减量化的原则，与区域停车设施供求状况、车辆通行条件和道路承载能力相适应，不得影响车辆、行人通行和其他市政设施正常使用。
人行道内的临时停车泊位由城市管理部门依法施划和撤除，车行道内的临时停车泊位由公安机关交通管理部门依法施划和撤除。其他任何单位和个人不得擅自设置、撤除道路临时停车泊位或者在道路临时停车泊位设置地桩、地锁等障碍。城市管理部门和公安机关交通管理部门应当定期组织对施划的道路临时停车泊位进行评估、调整。
商业街区、住宅区等区域无法满足停车需求时，其周边道路具备夜间安全停车条件的，城市管理部门、公安机关交通管理部门可以按照职责权限，设置限时段使用的道路临时停车泊位，公示免费停车时段、违法停放处理等内容。
违反第二款规定，擅自设置、撤除道路临时停车泊位或者在道路临时停车泊位设置地桩、地锁等障碍的，由城市管理部门和公安机关交通管理部门按照职责权限，责令限期改正；逾期不改正的，处每个停车泊位五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_a03aa7bff4ff_6 := inBand 50000 100000
theorem rule_a03aa7bff4ff_6 (fen : Nat) :
    check_a03aa7bff4ff_6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_a03aa7bff4ff_6 49999, check_a03aa7bff4ff_6 50000, check_a03aa7bff4ff_6 100000, check_a03aa7bff4ff_6 100001) =
    (false, true, true, false) := by decide

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文
第九条　公共停车场经营者应当遵守下列规定：
（一）在公共停车场出入口显著位置标明停车场名称、收费依据、收费标准、准停车型、监督投诉电话等内容；
（二）制定和公布车辆停放、安全保卫、消防、防涝等管理制度；
（三）配置照明、消防、监控等设施，确保正常使用，规范设置停车标识、标线，并保持标识、标线清晰完整；
（四）对进出车辆进行登记，妥善保管车辆进出信息，信息保存期不得少于6个月；
（五）按照公示标准收费，并出具合法有效的收费凭证；
（六）不得擅自改变停车场用途；
（七）法律法规关于停车设施管理的其他规定。
违反第一款第一项至第四项规定的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上一千元以下罚款，其中违反价格、消防管理规定的，由市场监管部门、消防救援机构分别依照价格、消防有关法律法规规定处罚。
违反第一款第五项、第六项规定的，由市场监管部门、自然资源和规划部门分别依照价格、城乡规划有关法律法规规定处罚。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_a03aa7bff4ff_9 := inBand 50000 100000
theorem rule_a03aa7bff4ff_9 (fen : Nat) :
    check_a03aa7bff4ff_9 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_a03aa7bff4ff_9 49999, check_a03aa7bff4ff_9 50000, check_a03aa7bff4ff_9 100000, check_a03aa7bff4ff_9 100001) =
    (false, true, true, false) := by decide

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文
第十六条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_a03aa7bff4ff_16 := reached 20230801
theorem rule_a03aa7bff4ff_16 (d : Nat) (h : check_a03aa7bff4ff_16 d) (later : Nat) (le : d ≤ later) :
    check_a03aa7bff4ff_16 later := reached_later h le
example : ¬ check_a03aa7bff4ff_16 20230731 ∧ check_a03aa7bff4ff_16 20230801 := by
  unfold check_a03aa7bff4ff_16 reached
  decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第二十八条　在湄江风景名胜区内禁止从事下列行为：
（一）开山、采石、开矿、掘坑、填塘、开窑、围垦、开荒、采砂、取土、修坟立碑、毁损溶洞资源等破坏景观、植被和地形地貌的活动；
（二）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物；
（三）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（四）使用电鱼、毒鱼、炸鱼等禁用方法或者迷魂阵、扳罾等禁用渔具捕捞；
（五）砍伐、损毁或者移植古树名木、珍稀植物；
（六）在禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地；在禁止的区域内进行汽车穿越等活动；
（七）燃放许愿灯、孔明灯等带有明火的空中飘移物，在禁火区内吸烟、生火、烧薪炭、烧香点烛、燃放烟花爆竹；
（八）损毁界碑、界桩、标志、标牌等公共设施；
（九）进入未开发或者未开放区域进行游览、探险等活动；
（十）攀折、钉栓树木，损坏花草、绿地；
（十一）在景物或者设施上刻划、涂污；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「在湄江风景名胜区内禁止从事下列行为：」
-/
def check_b65071f4cc50_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_b65071f4cc50_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_b65071f4cc50_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_b65071f4cc50_28, and_assoc]
example : (check_b65071f4cc50_28 false false false false false false false false false false false false, check_b65071f4cc50_28 false false false false false false false false false false false true, check_b65071f4cc50_28 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第三十七条　违反本条例第十六条第一款第二项、第三项规定，在湄江风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施或者建设造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、化肥、石棉、水泥、玻璃、钢铁、火电、酿造、制药和其他污染环境的企业的，由湄江风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_b65071f4cc50_37 := inBand 50000000 100000000
theorem rule_b65071f4cc50_37 (fen : Nat) :
    check_b65071f4cc50_37 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_b65071f4cc50_37 49999999, check_b65071f4cc50_37 50000000, check_b65071f4cc50_37 100000000, check_b65071f4cc50_37 100000001) =
    (false, true, true, false) := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第三十九条　违反本条例第十八条第一款规定，在湄江风景名胜区内从事禁止范围以外的建设活动，未经湄江风景名胜区管理机构审核的，由湄江风景名胜区管理机构责令停止建设、限期拆除，对个人处二万元以上五万元以下的罚款，对单位处二十万元以上五十万元以下的罚款。
违反本条例第十八条第三款规定，建设单位、施工单位或者个人在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由湄江风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，对个人处一千元以上一万元以下的罚款，对单位处二万元以上十万元以下的罚款；逾期未恢复原状或者采取有效措施的，由湄江风景名胜区管理机构责令停止施工。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_b65071f4cc50_39 := inBand 2000000 5000000
theorem rule_b65071f4cc50_39 (fen : Nat) :
    check_b65071f4cc50_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_b65071f4cc50_39 1999999, check_b65071f4cc50_39 2000000, check_b65071f4cc50_39 5000000, check_b65071f4cc50_39 5000001) =
    (false, true, true, false) := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第四十条　违反本条例第二十七条规定，未经湄江风景名胜区管理机构审核，在湄江风景名胜区内进行下列活动的，由湄江风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处罚款：
（一）设置、张贴商业广告，拍摄电影电视，举办大型游乐、节庆、演艺、攀岩等活动，以围、填、堵、截等方式改变水资源、水环境自然状态的，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款；
（二）拓碑、刻石以及从事其他影响生态和景观的活动的，并处一千元以上一万元以下的罚款；情节严重的，并处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b65071f4cc50_40 := inBand 5000000 10000000
theorem rule_b65071f4cc50_40 (fen : Nat) :
    check_b65071f4cc50_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b65071f4cc50_40 4999999, check_b65071f4cc50_40 5000000, check_b65071f4cc50_40 10000000, check_b65071f4cc50_40 10000001) =
    (false, true, true, false) := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第四十一条　违反本条例第二十八条有关规定的，由湄江风景名胜区管理机构分别实施下列处罚：
（一）开山、采石、开矿、掘坑、填塘、开窑、围垦等破坏景观、植被和地形地貌的活动的，责令停止违法行为、限期恢复原状，没收违法所得，并处五十万元以上七十万元以下的罚款；情节特别严重的，并处七十万元以上一百万元以下的罚款；
（二）个人进行开荒、采砂、取土、修坟立碑、毁损溶洞资源等破坏景观、植被和地形地貌的活动的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款；
（三）在禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款；
（四）在禁止的区域内进行汽车穿越的，责令停止违法行为，处一千元以上一万元以下的罚款；
（五）进入未开发或者未开放区域进行游览、探险等活动的，责令改正，对景区造成破坏的，处一百元以上五百元以下的罚款；
（六）攀折、钉栓树木，损坏花草、绿地的，责令停止违法行为，恢复原状或者赔偿损失，可以处一百元以上五百元以下的罚款。
罚款区间 · 「五十万元以上七十万元以下的罚款」
-/
def check_b65071f4cc50_41 := inBand 50000000 70000000
theorem rule_b65071f4cc50_41 (fen : Nat) :
    check_b65071f4cc50_41 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 20000000 :=
  offset_iff 50000000 70000000 fen (by decide)
example : (check_b65071f4cc50_41 49999999, check_b65071f4cc50_41 50000000, check_b65071f4cc50_41 70000000, check_b65071f4cc50_41 70000001) =
    (false, true, true, false) := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第四十二条　违反本条例第二十九条规定，有下列行为之一的，由湄江风景名胜区管理机构责令停止违法行为，处罚款：
（一）在非指定区域放牧，对景区造成破坏的，可以处三百元以上一万元以下的罚款；
（二）在饮用水水源保护区内垂钓、游泳的，可以处五百元以下的罚款；
（三）携带犬类等可能威胁他人人身安全的动物，拒不改正的，处二百元以上五百元以下的罚款。
任一情形 · 「违反本条例第二十九条规定，有下列行为之一的，由湄江风景名胜区管理机构责令停止违法行为，处罚款：」
-/
def check_b65071f4cc50_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b65071f4cc50_42 (x1 x2 x3 : Bool) :
    check_b65071f4cc50_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b65071f4cc50_42, and_assoc]
example : (check_b65071f4cc50_42 false false false, check_b65071f4cc50_42 false false true, check_b65071f4cc50_42 true false false) =
    (false, true, true) := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第四十三条　涟源市人民政府有关部门或者乡镇人民政府有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）批准湄江风景名胜区内禁止建设活动的；
（二）擅自批准应经湄江风景名胜区管理机构审核的行政审批事项的；
（三）未依法履行监督检查职责或者发现违法行为不依法处置的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「涟源市人民政府有关部门或者乡镇人民政府有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b65071f4cc50_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b65071f4cc50_43 (x1 x2 x3 x4 : Bool) :
    check_b65071f4cc50_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b65071f4cc50_43, and_assoc]
example : (check_b65071f4cc50_43 false false false false, check_b65071f4cc50_43 false false false true, check_b65071f4cc50_43 true false false false) =
    (false, true, true) := by decide

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
原文
第九条　本规定自2025年6月1日起施行。
施行日 · 「本规定自2025年6月1日起施行。」
-/
def check_45a106cf7647_9 := reached 20250601
theorem rule_45a106cf7647_9 (d : Nat) (h : check_45a106cf7647_9 d) (later : Nat) (le : d ≤ later) :
    check_45a106cf7647_9 later := reached_later h le
example : ¬ check_45a106cf7647_9 20250531 ∧ check_45a106cf7647_9 20250601 := by
  unfold check_45a106cf7647_9 reached
  decide

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文
第四十五条　有关国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行水污染物排放总量削减、控制职责，或者不依法责令拆除、关闭违法设施的；
（二）不履行排污口的管理监测职责或者发布虚假监测信息的；
（三）对公民、法人和其他组织的投诉、举报，不依法受理、处理的；
（四）不履行本条例规定的其他职责，玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「有关国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_38abec50d712_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_38abec50d712_45 (x1 x2 x3 x4 : Bool) :
    check_38abec50d712_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_38abec50d712_45, and_assoc]
example : (check_38abec50d712_45 false false false false, check_38abec50d712_45 false false false true, check_38abec50d712_45 true false false false) =
    (false, true, true) := by decide

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文
第四十八条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_38abec50d712_48 := reached 20220301
theorem rule_38abec50d712_48 (d : Nat) (h : check_38abec50d712_48 d) (later : Nat) (le : d ≤ later) :
    check_38abec50d712_48 later := reached_later h le
example : ¬ check_38abec50d712_48 20220228 ∧ check_38abec50d712_48 20220301 := by
  unfold check_38abec50d712_48 reached
  decide

end LocalLaw.Supplement
