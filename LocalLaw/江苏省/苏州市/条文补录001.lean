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

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文
第二十条　游人应当文明游园，禁止下列行为：
（一）刻划、涂抹和其他损坏园林建筑和设施；
（二）移动或者损坏家具、字画、摆件等陈设品；
（三）损害园林内花草树木；
（四）携带枪支弹药、易燃易爆品及其他危险品；
（五）法律、法规禁止的其他行为。
禁止行为 · 「游人应当文明游园，禁止下列行为：」
-/
def check_86ca08137400_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_86ca08137400_20 (x1 x2 x3 x4 x5 : Bool) :
    check_86ca08137400_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_86ca08137400_20, and_assoc]
example : (check_86ca08137400_20 false false false false false, check_86ca08137400_20 false false false false true, check_86ca08137400_20 true false false false false) =
    (false, true, true) := by decide

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文
第四十三条　违反本条例第三十一条第二款规定，传统民居保护责任人未按照传统民居形制导则和图集对传统民居进行修缮、翻建、改建或者扩建，造成传统民居的高度、体量、外观形象、色彩等传统风貌破坏的，由姑苏区有关行政执法部门责令限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处以五万元以上十万元以下罚款，对个人处以一万元以上五万元以下罚款；造成他人财产损失的，依法承担民事责任。
违反本条例第三十一条第三款规定，故意损毁传统民居，或者具备维护和修缮能力的传统民居保护责任人未履行保护责任造成传统民居损毁、坍塌的，由姑苏区有关行政执法部门责令限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处以二十万元以上五十万元以下罚款，对个人处以十万元以上二十万元以下罚款；造成他人财产损失的，依法承担民事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f0485f73fb01_43 := inBand 5000000 10000000
theorem rule_f0485f73fb01_43 (fen : Nat) :
    check_f0485f73fb01_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f0485f73fb01_43 4999999, check_f0485f73fb01_43 5000000, check_f0485f73fb01_43 10000000, check_f0485f73fb01_43 10000001) =
    (false, true, true, false) := by decide

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文
第四十四条　违反本条例第三十四条第一款第四项规定，擅自设置、移动、涂改或者损毁保护标志的，由姑苏区有关行政执法部门责令限期改正；逾期不改正的，对单位处以一万元以上五万元以下罚款，对个人处以一千元以上一万元以下罚款。
违反本条例第三十四条第二款规定，在历史城区露天烧烤食品的，由姑苏区有关行政执法部门责令改正，没收烧烤工具和违法所得，并处以五百元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f0485f73fb01_44 := inBand 1000000 5000000
theorem rule_f0485f73fb01_44 (fen : Nat) :
    check_f0485f73fb01_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f0485f73fb01_44 999999, check_f0485f73fb01_44 1000000, check_f0485f73fb01_44 5000000, check_f0485f73fb01_44 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文
第三十八条　本条例自2005年1月1日起施行。
施行日 · 「本条例自2005年1月1日起施行。」
-/
def check_a34320c337fa_38 := reached 20050101
theorem rule_a34320c337fa_38 (d : Nat) (h : check_a34320c337fa_38 d) (later : Nat) (le : d ≤ later) :
    check_a34320c337fa_38 later := reached_later h le
example : ¬ check_a34320c337fa_38 20041231 ∧ check_a34320c337fa_38 20050101 := by
  unfold check_a34320c337fa_38 reached
  decide

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文
第四十五条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_fc0418839e1d_45 := reached 20260501
theorem rule_fc0418839e1d_45 (d : Nat) (h : check_fc0418839e1d_45 d) (later : Nat) (le : d ≤ later) :
    check_fc0418839e1d_45 later := reached_later h le
example : ¬ check_fc0418839e1d_45 20260430 ∧ check_fc0418839e1d_45 20260501 := by
  unfold check_fc0418839e1d_45 reached
  decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第十三条　村庄规划批准后三十日内，镇人民政府应当通过县级市（区）人民政府网站和村公告栏将村庄规划向社会公布。
镇人民政府、村民委员会应当为村民和有关利害关系人查询村庄规划内容提供便利。
日数余量 · 「三十日内」
-/
def check_c2dd2bc45fb5_13 := remaining .day 30
theorem rule_c2dd2bc45fb5_13 (used : Nat) :
    (∃ r : Int, check_c2dd2bc45fb5_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c2dd2bc45fb5_13 .day 29, check_c2dd2bc45fb5_13 .day 30, check_c2dd2bc45fb5_13 .day 31, check_c2dd2bc45fb5_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第三十八条　村民委员会应当在收到村民建房申请之日起二十个工作日内，对相关材料进行核实，并由村民小组会议或者村民代表会议集体讨论。讨论通过的，应当及时将建房村民家庭成员人数、用地位置、拟建房层数、高度、面积、设计图等相关信息在村内进行公示，公示期限不少于十日；讨论未通过的，应当及时书面告知申请人。
公示结束无异议的，村民委员会应当在公示结束之日起五日内签署意见，报镇人民政府；有异议的，村民委员会应当及时协调处理，异议不成立的，及时签署意见后，报镇人民政府。
工作日数余量 · 「二十个工作日内」
-/
def check_c2dd2bc45fb5_38 := remaining .workday 20
theorem rule_c2dd2bc45fb5_38 (used : Nat) :
    (∃ r : Int, check_c2dd2bc45fb5_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c2dd2bc45fb5_38 .workday 19, check_c2dd2bc45fb5_38 .workday 20, check_c2dd2bc45fb5_38 .workday 21, check_c2dd2bc45fb5_38 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第三十九条　建房申请材料齐全的，镇人民政府应当自收到材料之日起二十个工作日内对宅基地申请材料进行审核，符合条件的，核发宅基地批准文件；不符合条件的，应当出具不予核发的书面意见并说明理由。
镇人民政府应当将有关乡村建设规划许可的申请材料自收到之日起十个工作日内送自然资源和规划部门，自然资源和规划部门应当自收到材料之日起二十个工作日内进行审核，符合条件的核发乡村建设规划许可证；不符合条件的，应当出具不予核发的书面意见并说明理由。自然资源和规划部门可以按照国家和省有关规定委托镇人民政府核发农村住房的乡村建设规划许可证。
镇人民政府应当设立便民服务窗口，受理、发放农村住房建设有关材料。
镇人民政府应当通过县级市（区）人民政府网站、镇级政务大厅、村级服务平台等渠道，公开农村住房建设的申请条件、申请材料目录、审批程序、审批时限等，公示征求意见，公布审批结果。
工作日数余量 · 「自收到之日起十个工作日内」
-/
def check_c2dd2bc45fb5_39 := remaining .workday 10
theorem rule_c2dd2bc45fb5_39 (used : Nat) :
    (∃ r : Int, check_c2dd2bc45fb5_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c2dd2bc45fb5_39 .workday 9, check_c2dd2bc45fb5_39 .workday 10, check_c2dd2bc45fb5_39 .workday 11, check_c2dd2bc45fb5_39 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第四十一条　农村住房建设开工前，村民向镇人民政府提出开工查验，镇人民政府应当在五个工作日内组织到现场进行开工查验，实地丈量批放宅基地，确定建房位置。
工作日数余量 · 「五个工作日内」
-/
def check_c2dd2bc45fb5_41 := remaining .workday 5
theorem rule_c2dd2bc45fb5_41 (used : Nat) :
    (∃ r : Int, check_c2dd2bc45fb5_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c2dd2bc45fb5_41 .workday 4, check_c2dd2bc45fb5_41 .workday 5, check_c2dd2bc45fb5_41 .workday 6, check_c2dd2bc45fb5_41 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第五十六条　违反本条例第十九条第二款规定，损坏公共绿化及其附属设施的，由绿化管理部门责令停止侵害，可以处以损失费一倍以上五倍以下罚款，并依法承担民事赔偿责任；损失轻微难以计算的，可以处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c2dd2bc45fb5_56 := inBand 5000 20000
theorem rule_c2dd2bc45fb5_56 (fen : Nat) :
    check_c2dd2bc45fb5_56 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c2dd2bc45fb5_56 4999, check_c2dd2bc45fb5_56 5000, check_c2dd2bc45fb5_56 20000, check_c2dd2bc45fb5_56 20001) =
    (false, true, true, false) := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第五十七条　违反本条例第二十二条第二款规定，擅自占用农村公路以外的乡村道路、公共场所堆放物品的，由城市管理部门责令限期改正；逾期未改正的，对单位处以一千元以上五千元以下罚款，对个人处以二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c2dd2bc45fb5_57 := inBand 100000 500000
theorem rule_c2dd2bc45fb5_57 (fen : Nat) :
    check_c2dd2bc45fb5_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c2dd2bc45fb5_57 99999, check_c2dd2bc45fb5_57 100000, check_c2dd2bc45fb5_57 500000, check_c2dd2bc45fb5_57 500001) =
    (false, true, true, false) := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第五十八条　违反本条例第四十二条第一款规定，建房村民委托不具有相应资质的建筑施工单位或者不具备相应技能的乡村建设工匠施工的，由住房和城乡建设部门责令停工、限期改正；逾期未改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c2dd2bc45fb5_58 := inBand 100000 1000000
theorem rule_c2dd2bc45fb5_58 (fen : Nat) :
    check_c2dd2bc45fb5_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c2dd2bc45fb5_58 99999, check_c2dd2bc45fb5_58 100000, check_c2dd2bc45fb5_58 1000000, check_c2dd2bc45fb5_58 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第六十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_c2dd2bc45fb5_62 := reached 20240501
theorem rule_c2dd2bc45fb5_62 (d : Nat) (h : check_c2dd2bc45fb5_62 d) (later : Nat) (le : d ≤ later) :
    check_c2dd2bc45fb5_62 later := reached_later h le
example : ¬ check_c2dd2bc45fb5_62 20240430 ∧ check_c2dd2bc45fb5_62 20240501 := by
  unfold check_c2dd2bc45fb5_62 reached
  decide

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文
第六十一条　本条例自2026年12月1日起施行。
施行日 · 「本条例自2026年12月1日起施行。」
-/
def check_0bcad175eeac_61 := reached 20261201
theorem rule_0bcad175eeac_61 (d : Nat) (h : check_0bcad175eeac_61 d) (later : Nat) (le : d ≤ later) :
    check_0bcad175eeac_61 later := reached_later h le
example : ¬ check_0bcad175eeac_61 20261130 ∧ check_0bcad175eeac_61 20261201 := by
  unfold check_0bcad175eeac_61 reached
  decide

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文
第二十七条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_7041f0cb600a_27 := reached 20260701
theorem rule_7041f0cb600a_27 (d : Nat) (h : check_7041f0cb600a_27 d) (later : Nat) (le : d ≤ later) :
    check_7041f0cb600a_27 later := reached_later h le
example : ¬ check_7041f0cb600a_27 20260630 ∧ check_7041f0cb600a_27 20260701 := by
  unfold check_7041f0cb600a_27 reached
  decide

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文
第十八条　本规定自2007年7月1日起施行。
施行日 · 「本规定自2007年7月1日起施行。」
-/
def check_b3983d5759e7_18 := reached 20070701
theorem rule_b3983d5759e7_18 (d : Nat) (h : check_b3983d5759e7_18 d) (later : Nat) (le : d ≤ later) :
    check_b3983d5759e7_18 later := reached_later h le
example : ¬ check_b3983d5759e7_18 20070630 ∧ check_b3983d5759e7_18 20070701 := by
  unfold check_b3983d5759e7_18 reached
  decide

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文
第二十七条　协调推进人才发展体制机制改革和政策创新，健全人才引进、培养、使用、评价、流动、激励机制，引导社会力量主动参与人才资源开发，加快构建具有吸引力和国际竞争力的人才制度体系。
实施更加开放、更加便利的人才引进政策，持续拓宽招才引智渠道，为高层次人才提供资格认定、待遇落实、创业服务、生活优享等一站式服务，配套打造高水平国际人才社区。
本市为外籍高层次人才出入境通关、停留居留和工作学习生活提供便利。支持设立外国人工作、居留单一窗口，通过单一窗口办理工作许可和居留许可的，应当在七个工作日内一次办结。构建外国人才用人单位诚信机制，对列入诚信名录的，在办理外国人才来华工作许可时享受相关便捷服务。
工作日数余量 · 「七个工作日内」
-/
def check_2395f509a9ed_27 := remaining .workday 7
theorem rule_2395f509a9ed_27 (used : Nat) :
    (∃ r : Int, check_2395f509a9ed_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_2395f509a9ed_27 .workday 6, check_2395f509a9ed_27 .workday 7, check_2395f509a9ed_27 .workday 8, check_2395f509a9ed_27 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文
第三十七条　有关部门应当在政府门户网站公布依法确需保留的证明事项清单，列明设定依据、索要单位、开具单位、办理指南等。新证明事项实施或者原有证明事项取消之日起七个工作日内，有关部门应当完成清单更新。
按照国家和省有关规定，全面推行证明事项和涉企经营许可事项告知承诺制度。有关部门应当科学编制告知承诺工作流程和办事指南，并在本部门对外服务场所或者政务服务中心以及相关网站进行公布，方便申请人浏览、查阅、索取或者下载。
有关部门应当在国家和省规定的期限内，对承诺人的承诺履行情况进行核查。在核查或者日常监管中发现故意隐瞒真实情况，提供虚假承诺的，有关部门应当依法终止办理、责令限期整改、撤销行政决定或者予以行政处罚，并按照规定纳入信用记录。构成犯罪的，依法移送司法机关。
工作日数余量 · 「七个工作日内」
-/
def check_2395f509a9ed_37 := remaining .workday 7
theorem rule_2395f509a9ed_37 (used : Nat) :
    (∃ r : Int, check_2395f509a9ed_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_2395f509a9ed_37 .workday 6, check_2395f509a9ed_37 .workday 7, check_2395f509a9ed_37 .workday 8, check_2395f509a9ed_37 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文
第五十六条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_5960372a926a_56 := reached 20251001
theorem rule_5960372a926a_56 (d : Nat) (h : check_5960372a926a_56 d) (later : Nat) (le : d ≤ later) :
    check_5960372a926a_56 later := reached_later h le
example : ¬ check_5960372a926a_56 20250930 ∧ check_5960372a926a_56 20251001 := by
  unfold check_5960372a926a_56 reached
  decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第十二条　符合《江苏省物业管理条例》规定成立业主大会条件的，建设单位应当在一年内向镇人民政府（街道办事处）提出筹备业主大会的书面申请，协助业主大会筹备工作；十人以上的业主公开联名可以向镇人民政府（街道办事处）提出筹备业主大会的书面申请。镇人民政府（街道办事处）应当在收到书面申请后核实情况，并在六十日内组织成立首次业主大会筹备组。
符合成立业主大会条件满一年，且未收到建设单位或者十人以上的业主公开联名提出筹备业主大会书面申请的，镇人民政府（街道办事处）可以根据物业管理区域实际情况，组织成立首次业主大会筹备组。
日数余量 · 「六十日内」
-/
def check_fe2ad679a073_12 := remaining .day 60
theorem rule_fe2ad679a073_12 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_fe2ad679a073_12 .day 59, check_fe2ad679a073_12 .day 60, check_fe2ad679a073_12 .day 61, check_fe2ad679a073_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第十三条　首次业主大会筹备组由本物业管理区域内履行业主义务、热心公益事业、责任心强、具有一定组织能力的业主和建设单位、镇人民政府（街道办事处）、社区（村）党组织、居（村）民委员会等派员组成。筹备组中的业主成员由镇人民政府（街道办事处）组织业主推荐产生。建设单位未派员参加筹备组的，不影响筹备组的成立。物业服务企业应当协助业主大会筹备工作。
筹备组人数应当为五至十一人的单数，其中业主成员应当不少于筹备组人数的百分之六十。筹备组组长由镇人民政府（街道办事处）指定人员担任。筹备组应当自成立之日起七日内，将成员名单在物业管理区域内显著位置进行公示。业主对筹备组成员有异议的，由镇人民政府（街道办事处）协调、解决。
日数余量 · 「自成立之日起七日内」
-/
def check_fe2ad679a073_13 := remaining .day 7
theorem rule_fe2ad679a073_13 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fe2ad679a073_13 .day 6, check_fe2ad679a073_13 .day 7, check_fe2ad679a073_13 .day 8, check_fe2ad679a073_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第十五条　首次业主大会筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）拟订业主大会议事规则、业主委员会工作规则、管理规约草案；
（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（四）提出首届业主委员会成员候选人条件、名单和选举办法；
（五）依法确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在物业管理区域内显著位置公告，并书面通知全体业主。业主对业主身份和投票权数等提出异议的，筹备组应当予以复核并告知异议人复核结果。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。
首次业主大会会议应当通过业主大会议事规则、业主委员会工作规则、管理规约，选举产生业主委员会成员和候补成员。
首次业主大会会议依法选举产生业主委员会之日起，筹备组自行解散；选举产生的业主委员会成员人数低于业主大会议事规则规定人数下限时，应当决定补选；决定补选的，筹备组工作期限延长九十日，期满自行解散。
日数余量 · 「自成立之日起九十日内」
-/
def check_fe2ad679a073_15 := remaining .day 90
theorem rule_fe2ad679a073_15 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_fe2ad679a073_15 .day 89, check_fe2ad679a073_15 .day 90, check_fe2ad679a073_15 .day 91, check_fe2ad679a073_15 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第十六条　业主大会会议分为定期会议和临时会议，由业主委员会负责召集。定期会议应当按照业主大会议事规则的规定召开。
有下列情形之一的，业主委员会应当在十五日内召集临时会议：
（一）经专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上业主联名书面提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
业主提议召开业主大会临时会议的，应当提交书面建议、联系方式和物业权属证明。业主委员会应当核实提议人的业主身份。不符合要求的，其提议无效。
业主委员会逾期不组织召开业主大会会议的，业主可以向镇人民政府（街道办事处）提出召开。镇人民政府（街道办事处）应当督促业主委员会限期组织召开业主大会会议；期满后仍未组织召开的，镇人民政府（街道办事处）可以应业主要求组织召开。
日数余量 · 「十五日内」
-/
def check_fe2ad679a073_16 := remaining .day 15
theorem rule_fe2ad679a073_16 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fe2ad679a073_16 .day 14, check_fe2ad679a073_16 .day 15, check_fe2ad679a073_16 .day 16, check_fe2ad679a073_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第二十二条　业主委员会应当自选举产生之日起三十日内，持下列材料向镇人民政府（街道办事处）备案：
（一）业主委员会备案申请书；
（二）业主委员会成员名单；
（三）业主大会议事规则和管理规约；
（四）业主大会会议记录；
（五）其他应当提供的材料。
业主委员会应当对以上报送材料的真实性负责。
材料齐全的，镇人民政府（街道办事处）应当在十五日内出具书面备案回执。镇人民政府（街道办事处）应当将备案的相关材料抄送县级市（区）物业管理行政主管部门、居（村）民委员会。经备案的业主委员会，其选举产生之日为成立日期。业主委员会凭备案回执申请刻制印章，开立银行账户并将印章式样和银行账号书面报告镇人民政府（街道办事处）。
备案的有关事项发生变更的，业主委员会应当在三十日内书面报告镇人民政府（街道办事处）。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_fe2ad679a073_22 := remaining .day 30
theorem rule_fe2ad679a073_22 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fe2ad679a073_22 .day 29, check_fe2ad679a073_22 .day 30, check_fe2ad679a073_22 .day 31, check_fe2ad679a073_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第二十六条　有下列情形之一的，业主委员会成员资格自行终止：
（一）不再是本物业管理区域业主的；
（二）丧失民事行为能力的；
（三）以书面形式向业主大会或者业主委员会提出辞职的；
（四）法律、法规和业主大会议事规则、管理规约规定的其他情形。
任一情形 · 「有下列情形之一的，业主委员会成员资格自行终止：」
-/
def check_fe2ad679a073_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fe2ad679a073_26 (x1 x2 x3 x4 : Bool) :
    check_fe2ad679a073_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fe2ad679a073_26, and_assoc]
example : (check_fe2ad679a073_26 false false false false, check_fe2ad679a073_26 false false false true, check_fe2ad679a073_26 true false false false) =
    (false, true, true) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第二十八条　新一届业主委员会依法成立后，上一届业主委员会应当在十日内将其使用和保管的所有文件、财物、印章移交新一届业主委员会，并做好其他交接工作。
对不按时移交的，镇人民政府（街道办事处）应当责令其限期移交；拒不移交的，所在地的公安机关应当协助移交。
业主委员会成员资格终止或者被罢免的，应当在三日内将其使用、保管的文件、印章以及其他属于全体业主所有的财物移交业主委员会。
日数余量 · 「十日内」
-/
def check_fe2ad679a073_28 := remaining .day 10
theorem rule_fe2ad679a073_28 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fe2ad679a073_28 .day 9, check_fe2ad679a073_28 .day 10, check_fe2ad679a073_28 .day 11, check_fe2ad679a073_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第四十条　物业服务企业应当自物业交接后三十日内，持下列文件向物业所在地的县级市（区）物业管理行政主管部门办理备案手续：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验记录；
（六）交接记录；
（七）其他与承接查验有关的文件。
物业服务企业应当在备案后将物业承接查验情况，在物业管理区域内显著位置公告。
县级市（区）物业管理行政主管部门应当将承接查验备案材料抄送镇人民政府（街道办事处）。
日数余量 · 「三十日内」
-/
def check_fe2ad679a073_40 := remaining .day 30
theorem rule_fe2ad679a073_40 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fe2ad679a073_40 .day 29, check_fe2ad679a073_40 .day 30, check_fe2ad679a073_40 .day 31, check_fe2ad679a073_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第四十一条　物业服务企业应当将承接查验有关的文件、资料和记录建立档案，并妥善保管。
物业承接查验档案属于全体业主所有。前期物业服务合同终止，业主大会选聘新的物业服务人的，被解聘的物业服务企业应当在前期物业服务合同终止之日起十日内，在业主委员会的监督确认下，向被选聘的物业服务人移交物业承接查验档案，或者向业主委员会移交。
日数余量 · 「十日内」
-/
def check_fe2ad679a073_41 := remaining .day 10
theorem rule_fe2ad679a073_41 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fe2ad679a073_41 .day 9, check_fe2ad679a073_41 .day 10, check_fe2ad679a073_41 .day 11, check_fe2ad679a073_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第五十九条　物业服务合同终止的，原物业服务人应当按照约定期限退出物业管理区域，没有约定期限的应当在物业服务合同终止之日起十五日内退出物业管理区域，配合新物业服务人做好交接工作并向业主委员会、决定自行管理的业主或者其指定的人履行下列交接义务：
（一）移交占用的共有部分、由前期物业管理开办费购买的物业办公设备等固定资产；
（二）移交承接查验相关资料；
（三）移交物业服务期间形成的物业和设施设备使用、维护、保养、定期检验等技术资料，运行、维护、保养记录；
（四）移交公共收益的结余；
（五）采用酬金制计费方式的，移交物业服务资金结余以及用物业服务资金购置的财物；
（六）结清其他预收、代收和预付、代付的有关费用；
（七）法律、法规规定和物业服务合同约定的其他事项。
原物业服务人违反前款规定的，不得请求业主支付物业服务合同终止后的物业费；造成业主损失的，应当赔偿损失。
物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人应当继续处理物业服务事项，维持正常的物业管理秩序，并可以请求业主支付该期间的物业费。
物业所在地的县级市（区）物业管理行政主管部门、镇人民政府（街道办事处）应当加强对物业服务人交接工作的监管。
日数余量 · 「十五日内」
-/
def check_fe2ad679a073_59 := remaining .day 15
theorem rule_fe2ad679a073_59 (used : Nat) :
    (∃ r : Int, check_fe2ad679a073_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fe2ad679a073_59 .day 14, check_fe2ad679a073_59 .day 15, check_fe2ad679a073_59 .day 16, check_fe2ad679a073_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第八十条　业主委员会成员有下列行为之一的，由县级市（区）物业管理行政主管部门予以处罚：
（一）违反本条例第二十五条第一款第二项至第五项规定的，责令限期改正；逾期不改正的，给予警告或者通报批评，可以并处一千元以上三千元以下罚款。
（二）违反本条例第二十五条第一款第六项规定，挪用、侵占住宅专项维修资金、公共收益等业主共有财产的，责令退还，给予警告，没收违法所得，可以并处挪用、侵占金额二倍以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_fe2ad679a073_80 := inBand 100000 300000
theorem rule_fe2ad679a073_80 (fen : Nat) :
    check_fe2ad679a073_80 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_fe2ad679a073_80 99999, check_fe2ad679a073_80 100000, check_fe2ad679a073_80 300000, check_fe2ad679a073_80 300001) =
    (false, true, true, false) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第八十一条　建设单位、物业服务人有下列情形之一的，由县级市（区）物业管理行政主管部门予以处罚：
（一）违反本条例第十四条第一款规定，建设单位未按照规定报送文件资料的，责令限期改正；逾期不改正的，处以三千元以上三万元以下罚款。
（二）违反本条例第十四条第二款规定，建设单位不承担首次业主大会筹备费用的，责令限期改正；逾期不改正的，处以五千元以上五万元以下罚款。
（三）违反本条例第三十七条规定，建设单位提供的物业服务用房不符合规定要求的，责令限期改正；逾期不改正的，处以十万元以上五十万元以下罚款。
（四）违反本条例第四十六条规定，物业服务人擅自退出造成严重后果或者被解聘的物业服务人拒不退出物业管理区域的，责令限期改正；逾期不改正的，处以五万元以上二十万元以下罚款。
（五）违反本条例第四十六条规定，物业服务人挪用、侵占住宅专项维修资金、公共收益等业主共有财产的，责令其退还，给予警告，没收违法所得，可以并处挪用、侵占金额二倍以下的罚款；构成犯罪的，依法追究刑事责任。
（六）违反本条例第五十二条规定，建设单位未对共用部位、共用设施设备单独配置水、电等计量器具的，责令限期改正；逾期不改正的，处以二万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_fe2ad679a073_81 := inBand 300000 3000000
theorem rule_fe2ad679a073_81 (fen : Nat) :
    check_fe2ad679a073_81 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_fe2ad679a073_81 299999, check_fe2ad679a073_81 300000, check_fe2ad679a073_81 3000000, check_fe2ad679a073_81 3000001) =
    (false, true, true, false) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第三十条　有下列情形之一的，经营者应当按照交通运输主管部门的统一调度，及时组织车辆、人员进行疏运：
（一）应急救援；
（二）主要客运集散点供车严重不足；
（三）举行重大社会活动；
（四）其他需要应急疏运的情形。
任一情形 · 「有下列情形之一的，经营者应当按照交通运输主管部门的统一调度，及时组织车辆、人员进行疏运：」
-/
def check_b348a4d7de94_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b348a4d7de94_30 (x1 x2 x3 x4 : Bool) :
    check_b348a4d7de94_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b348a4d7de94_30, and_assoc]
example : (check_b348a4d7de94_30 false false false false, check_b348a4d7de94_30 false false false true, check_b348a4d7de94_30 true false false false) =
    (false, true, true) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第五十一条　交通运输主管部门和经营者应当分别建立投诉受理制度，接受公众的投诉，并在三十日内调查处理完毕，将处理结果告知投诉人。交通运输主管部门应当定期核查投诉处理情况。
日数余量 · 「三十日内」
-/
def check_b348a4d7de94_51 := remaining .day 30
theorem rule_b348a4d7de94_51 (used : Nat) :
    (∃ r : Int, check_b348a4d7de94_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b348a4d7de94_51 .day 29, check_b348a4d7de94_51 .day 30, check_b348a4d7de94_51 .day 31, check_b348a4d7de94_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第五十三条　违反本条例第十七条第二款、第三款规定，擅自迁移、拆除、侵占、关闭公共汽车客运服务设施，或者毁坏、污损、覆盖公共汽车客运服务设施的，由交通运输主管部门责令限期改正，对损坏的设施依法赔偿，并对个人处以二百元以上一千元以下的罚款，对单位处以五百元以上五千元以下的罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b348a4d7de94_53 := inBand 20000 100000
theorem rule_b348a4d7de94_53 (fen : Nat) :
    check_b348a4d7de94_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b348a4d7de94_53 19999, check_b348a4d7de94_53 20000, check_b348a4d7de94_53 100000, check_b348a4d7de94_53 100001) =
    (false, true, true, false) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第五十五条　违反本条例第三十一条第一款规定，经营者的运营车辆不符合技术规范或者服务设施设置要求的，由交通运输主管部门责令限期改正；逾期不改正的，处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_b348a4d7de94_55 := inBand 50000 500000
theorem rule_b348a4d7de94_55 (fen : Nat) :
    check_b348a4d7de94_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b348a4d7de94_55 49999, check_b348a4d7de94_55 50000, check_b348a4d7de94_55 500000, check_b348a4d7de94_55 500001) =
    (false, true, true, false) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第五十七条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_b348a4d7de94_57 := reached 20231201
theorem rule_b348a4d7de94_57 (d : Nat) (h : check_b348a4d7de94_57 d) (later : Nat) (le : d ≤ later) :
    check_b348a4d7de94_57 later := reached_later h le
example : ¬ check_b348a4d7de94_57 20231130 ∧ check_b348a4d7de94_57 20231201 := by
  unfold check_b348a4d7de94_57 reached
  decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文
第三十八条　违反本条例第二十一条第二款规定，施工单位未设置施工标志和安全设施或者未及时清理场地的，由公路管理机构责令限期改正，可以处以三百元以上三千元以下的罚款。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def check_730129860432_38 := inBand 30000 300000
theorem rule_730129860432_38 (fen : Nat) :
    check_730129860432_38 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_730129860432_38 29999, check_730129860432_38 30000, check_730129860432_38 300000, check_730129860432_38 300001) =
    (false, true, true, false) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文
第三十九条　违反本条例第二十三条第三款规定的，由公路管理机构责令限期改正，可以处以三千元以上三万元以下的罚款。
违反本条例第二十三条第四款规定的，由公路管理机构责令限期拆除；逾期未拆除的，由公路管理机构拆除，所需费用由设置者承担，并可以处以二千元以上二万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_730129860432_39 := inBand 300000 3000000
theorem rule_730129860432_39 (fen : Nat) :
    check_730129860432_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_730129860432_39 299999, check_730129860432_39 300000, check_730129860432_39 3000000, check_730129860432_39 3000001) =
    (false, true, true, false) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第十七条　养犬登记证的有效期为一年。期满需要继续养犬的，在有效期届满前三十日内，养犬人应当在犬只免疫后凭动物诊疗机构或者镇、街道动物防疫机构出具的动物狂犬病免疫证明和养犬登记证，办理养犬延续手续。
养犬人变更住所地、护卫场所的，应当在变更之日前三十日内依照本条例规定申请办理养犬变更登记。
犬只死亡、转让他人或者送交收容的，养犬人应当在三十日内办理养犬登记注销手续。犬只受让人应当依照本条例规定申请养犬登记，取得养犬登记证。
犬只被没收的，公安机关应当及时注销养犬登记。
养犬登记证、犬牌、电子标识遗失或者损毁的，养犬人应当在十五日内申请补发、补植。
日数余量 · 「十五日内」
-/
def check_62377885dc7e_17 := remaining .day 15
theorem rule_62377885dc7e_17 (used : Nat) :
    (∃ r : Int, check_62377885dc7e_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_62377885dc7e_17 .day 14, check_62377885dc7e_17 .day 15, check_62377885dc7e_17 .day 16, check_62377885dc7e_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第二十三条　养犬人不得遗弃犬只。任何人不得虐待犬只。
养犬重点管理区域内个人饲养的犬只生育幼犬的，养犬人应当将超过限养数量的犬只依法送交符合本条例规定条件的个人、单位饲养或者送交犬只收容所。
放弃饲养犬只或者因不符合条件无法办理养犬登记的，养犬人应当在十日内将犬只依法送交符合本条例规定条件的个人、单位饲养或者送交犬只收容所。
鼓励养犬人对饲养的犬只实施绝育措施。
日数余量 · 「十日内」
-/
def check_62377885dc7e_23 := remaining .day 10
theorem rule_62377885dc7e_23 (used : Nat) :
    (∃ r : Int, check_62377885dc7e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_62377885dc7e_23 .day 9, check_62377885dc7e_23 .day 10, check_62377885dc7e_23 .day 11, check_62377885dc7e_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第二十七条　被收容的依法登记的走失犬只，公安机关应当及时通知养犬人认领，养犬人应当自收到通知之日起三日内凭养犬登记证到犬只收容所认领。
逾期不认领的走失犬只、无主犬只、养犬人送交的犬只和因养犬人违反本条例规定被没收的犬只，经检疫合格的，可以由符合本条例规定条件的个人或者单位在七日内领养。无人领养的，由犬只收容所按照有关规定处理。
日数余量 · 「自收到通知之日起三日内」
-/
def check_62377885dc7e_27 := remaining .day 3
theorem rule_62377885dc7e_27 (used : Nat) :
    (∃ r : Int, check_62377885dc7e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_62377885dc7e_27 .day 2, check_62377885dc7e_27 .day 3, check_62377885dc7e_27 .day 4, check_62377885dc7e_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第三十一条　违反本条例第十条规定，未对犬龄满三个月或者免疫间隔期满的犬只进行动物狂犬病免疫的，由农业农村部门责令限期改正，可以处以一百元以上一千元以下罚款；逾期不改正的，处以一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构代为进行动物狂犬病免疫，所需费用由养犬人承担。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_62377885dc7e_31 := inBand 10000 100000
theorem rule_62377885dc7e_31 (fen : Nat) :
    check_62377885dc7e_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_62377885dc7e_31 9999, check_62377885dc7e_31 10000, check_62377885dc7e_31 100000, check_62377885dc7e_31 100001) =
    (false, true, true, false) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第三十二条　违反本条例第十一条第一款规定，养犬未经登记的，由公安机关责令养犬人在三个工作日内改正；逾期不改正的，对单位处以二千元以上一万元以下罚款，对个人处以三百元以上二千元以下罚款，并没收犬只。
违反本条例第十七条第一款、第二款规定，未办理养犬延续、变更手续的，由公安机关责令养犬人在三个工作日内补办手续；逾期不补办的，对单位处以五百元以上二千元以下罚款，对个人处以一百元以上五百元以下罚款，并没收犬只，注销养犬登记。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_62377885dc7e_32 := inBand 200000 1000000
theorem rule_62377885dc7e_32 (fen : Nat) :
    check_62377885dc7e_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_62377885dc7e_32 199999, check_62377885dc7e_32 200000, check_62377885dc7e_32 1000000, check_62377885dc7e_32 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第三十三条　违反本条例第十三条第一款规定，个人饲养大型犬只、烈性犬只的，由公安机关责令养犬人在十日内妥善处置，处以五百元以上五千元以下罚款；逾期不处置的，没收犬只。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_62377885dc7e_33 := inBand 50000 500000
theorem rule_62377885dc7e_33 (fen : Nat) :
    check_62377885dc7e_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_62377885dc7e_33 49999, check_62377885dc7e_33 50000, check_62377885dc7e_33 500000, check_62377885dc7e_33 500001) =
    (false, true, true, false) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第三十四条　违反本条例第十九条第二款规定，养犬人未采取有效措施制止犬吠干扰他人正常生活的，由公安机关给予警告；警告后仍不改正的，处以二百元以上五百元以下罚款；罚款后仍不改正的，没收犬只，注销养犬登记，对养犬人二年内不予办理养犬登记。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_62377885dc7e_34 := inBand 20000 50000
theorem rule_62377885dc7e_34 (fen : Nat) :
    check_62377885dc7e_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_62377885dc7e_34 19999, check_62377885dc7e_34 20000, check_62377885dc7e_34 50000, check_62377885dc7e_34 50001) =
    (false, true, true, false) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第三十五条　养犬人有下列行为之一的，由公安机关责令改正，对单位处以五百元以上二千元以下罚款，对个人处以五十元以上五百元以下罚款：
（一）违反本条例第二十条第一款第一项至四项、第二款规定携带犬只外出的；
（二）违反本条例第二十一条第一款、第三款规定携带犬只进入公共场所或者乘坐公共交通工具的；
（三）违反本条例第二十一条第二款规定，经劝阻无效仍然携带犬只进入经营者、管理者决定禁止进入或者附条件进入场所的。
违反本条例第二十条第一款第五项规定，携带犬只外出未即时清除粪便的，由城市管理部门责令纠正违法行为，采取补救措施，可以对养犬人处以二十元以上二百元以下罚款。
违反本条例第二十一条第四款规定，携带犬只进入河道等水体的，由水行政主管部门责令改正，可以对个人处以警告或者五十元以上五百元以下罚款，对单位处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_62377885dc7e_35 := inBand 50000 200000
theorem rule_62377885dc7e_35 (fen : Nat) :
    check_62377885dc7e_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_62377885dc7e_35 49999, check_62377885dc7e_35 50000, check_62377885dc7e_35 200000, check_62377885dc7e_35 200001) =
    (false, true, true, false) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第三十六条　养犬人未依照本条例规定有效约束犬只，致使犬只伤害他人二次以上或者一次伤害二人以上的，由公安机关没收犬只，注销养犬登记，并对养犬人处以一千元以上三千元以下罚款，五年内不予办理养犬登记。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_62377885dc7e_36 := inBand 100000 300000
theorem rule_62377885dc7e_36 (fen : Nat) :
    check_62377885dc7e_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_62377885dc7e_36 99999, check_62377885dc7e_36 100000, check_62377885dc7e_36 300000, check_62377885dc7e_36 300001) =
    (false, true, true, false) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第三十八条　违反本条例第二十九条第三款规定，向个人销售大型犬只、烈性犬只的，由市场监督管理部门责令改正，处以五千元以上二万元以下罚款。
违反本条例第二十九条第五款规定，经营犬只干扰他人正常生活的，由公安机关责令改正，处以五百元以上二千元以下罚款。
违反本条例第二十九条第五款规定，经营犬只污染环境的，由城市管理部门责令改正，可以处以五十元以上二百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_62377885dc7e_38 := inBand 500000 2000000
theorem rule_62377885dc7e_38 (fen : Nat) :
    check_62377885dc7e_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_62377885dc7e_38 499999, check_62377885dc7e_38 500000, check_62377885dc7e_38 2000000, check_62377885dc7e_38 2000001) =
    (false, true, true, false) := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文
第十四条　船舶航行、停泊和作业时，不得有下列行为：
（一）遮挡、污损、涂改船名和船籍港等船舶标识；
（二）利用非载客船从事载客活动；
（三）不具备夜航条件的船舶夜间航行；
（四）船员酒后从事航行、作业活动；
（五）快速艇作全速回转或者大舵角转向等危险操作；
（六）在狭窄弯曲航道、桥梁、船闸引航道等水域停泊；
（七）农用自备船改变用途或者在船舶证件载明的水域外航行。
禁止行为 · 「船舶航行、停泊和作业时，不得有下列行为：」
-/
def check_633b3e8c3d07_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_633b3e8c3d07_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_633b3e8c3d07_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_633b3e8c3d07_14, and_assoc]
example : (check_633b3e8c3d07_14 false false false false false false false, check_633b3e8c3d07_14 false false false false false false true, check_633b3e8c3d07_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文
第四十一条　违反本条例第十条第二款规定，船舶紧急停泊时未沿本船右舷一侧依次停泊，影响其他船舶航路的，由地方海事管理机构责令限期改正，可以处以一千元以上二千元以下罚款；造成航道堵塞的，处以二千元以上一万元以下罚款，并可以对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月的处罚。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_633b3e8c3d07_41 := inBand 100000 200000
theorem rule_633b3e8c3d07_41 (fen : Nat) :
    check_633b3e8c3d07_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_633b3e8c3d07_41 99999, check_633b3e8c3d07_41 100000, check_633b3e8c3d07_41 200000, check_633b3e8c3d07_41 200001) =
    (false, true, true, false) := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文
第四十二条　违反本条例规定，有下列情形之一的，由地方海事管理机构责令限期改正，可以处以五百元以上一千元以下罚款；情节严重的，处以一千元以上三千元以下罚款：
（一）违反第十一条规定，船舶、浮动设施上从事临水作业的人员未穿着救生衣的；
（二）违反第二十四条规定，水上旅游经营单位未设置标志或者隔离设施，在不符合客运安全条件的码头安排上下客，或者敞开舱室旅游船艇上的船员未督促游客穿着救生衣的；
（三）违反第二十五条第三款规定，尚未列入船舶登记范围内的旅游船艇从事水上旅客运输、旅游、娱乐活动不符合有关要求的；
（四）违反第二十八条第三款规定，游艇俱乐部等专业服务单位未遵守有关安全管理规定的；
（五）违反第三十三条第二款规定，船舶在航道内进行捕捞或者擅自打捞作业的。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_633b3e8c3d07_42 := inBand 50000 100000
theorem rule_633b3e8c3d07_42 (fen : Nat) :
    check_633b3e8c3d07_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_633b3e8c3d07_42 49999, check_633b3e8c3d07_42 50000, check_633b3e8c3d07_42 100000, check_633b3e8c3d07_42 100001) =
    (false, true, true, false) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文
第十条　有下列情形之一的房屋，不得出租用于居住：
（一）属于违法建筑的；
（二）擅自改变房屋用途的；
（三）经依法鉴定属于危险房屋不能用于居住的；
（四）不符合安全、防灾等工程建设强制性标准的；
（五）与生产、储存、经营场所设置在同一建筑物内，不符合消防安全技术标准的；
（六）法律、法规规定不得出租用于居住的其他情形。
任一情形 · 「有下列情形之一的房屋，不得出租用于居住：」
-/
def check_04ff206d1311_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_04ff206d1311_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_04ff206d1311_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_04ff206d1311_10, and_assoc]
example : (check_04ff206d1311_10 false false false false false false, check_04ff206d1311_10 false false false false false true, check_04ff206d1311_10 true false false false false false) =
    (false, true, true) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文
第十四条　出租人、承租人应当按照规定，自房屋租赁合同签订、变更、终止后三十日内，到住房城乡建设部门办理住房租赁备案，或者通过房屋租赁信息服务与监管平台办理住房租赁备案。
日数余量 · 「三十日内」
-/
def check_04ff206d1311_14 := remaining .day 30
theorem rule_04ff206d1311_14 (used : Nat) :
    (∃ r : Int, check_04ff206d1311_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_04ff206d1311_14 .day 29, check_04ff206d1311_14 .day 30, check_04ff206d1311_14 .day 31, check_04ff206d1311_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文
第二十五条　违反本条例第十条第一项、第四项规定的，对涉及国有土地上的房屋的出租人，由住房城乡建设部门责令改正，对没有违法所得的，处以一千元以上五千元以下罚款；对有违法所得的，处以违法所得一倍以上三倍以下，但不超过三万元罚款。
违反本条例第十条第三项规定的，对涉及国有土地上的房屋的出租人，由住房城乡建设部门责令改正，没收违法所得，并处以五百元以上二千元以下罚款。造成人身、财产损害的，依法承担赔偿责任。
违反本条例第十条第一项、第三项、第四项规定的，对涉及集体土地上的房屋的出租人，由房屋所在地镇人民政府或者县级市（区）人民政府确定的部门依照本条第一款、第二款的规定处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_04ff206d1311_25 := inBand 100000 500000
theorem rule_04ff206d1311_25 (fen : Nat) :
    check_04ff206d1311_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_04ff206d1311_25 99999, check_04ff206d1311_25 100000, check_04ff206d1311_25 500000, check_04ff206d1311_25 500001) =
    (false, true, true, false) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文
第二十六条　违反本条例第十一条、第十二条规定的，对涉及国有土地上的房屋的出租人，由住房城乡建设部门责令限期改正；逾期不改正的，处以五千元以上三万元以下罚款。
违反本条例第十一条、第十二条规定的，对涉及集体土地上的房屋的出租人，由房屋所在地镇人民政府或者县级市（区）人民政府确定的部门依照前款规定处罚。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_04ff206d1311_26 := inBand 500000 3000000
theorem rule_04ff206d1311_26 (fen : Nat) :
    check_04ff206d1311_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_04ff206d1311_26 499999, check_04ff206d1311_26 500000, check_04ff206d1311_26 3000000, check_04ff206d1311_26 3000001) =
    (false, true, true, false) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第十八条　常务委员会应当在每届第一年度制定立法规划，在每年第四季度制定下一年度的立法计划，根据需要制定专项立法计划。
立法规划和立法计划由常务委员会主任会议（以下简称主任会议）通过，印发常务委员会会议，并向社会公布。
立法规划应当在每届市人民代表大会第一年度、年度立法计划应当在上一年十二月三十一日前、专项立法计划应当在通过之日起十日内，以书面形式报省人民代表大会常务委员会。
立法计划在执行中因情况变化需要调整的，由法制工作委员会提出，经主任会议决定，印发常务委员会会议，并向省人民代表大会常务委员会书面报告。
日数余量 · 「十日内」
-/
def check_7b2fa61a8f39_18 := remaining .day 10
theorem rule_7b2fa61a8f39_18 (used : Nat) :
    (∃ r : Int, check_7b2fa61a8f39_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7b2fa61a8f39_18 .day 9, check_7b2fa61a8f39_18 .day 10, check_7b2fa61a8f39_18 .day 11, check_7b2fa61a8f39_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第五十三条　地方性法规通过之日起十五日内，常务委员会应当将报请批准地方性法规的书面报告、地方性法规文本及其说明和有关资料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_7b2fa61a8f39_53 := remaining .day 15
theorem rule_7b2fa61a8f39_53 (used : Nat) :
    (∃ r : Int, check_7b2fa61a8f39_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7b2fa61a8f39_53 .day 14, check_7b2fa61a8f39_53 .day 15, check_7b2fa61a8f39_53 .day 16, check_7b2fa61a8f39_53 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第五十四条　经省人民代表大会常务委员会批准的地方性法规，由常务委员会发布公告予以公布。公告应当载明该地方性法规的制定机关和通过日期、批准机关和批准时间、施行日期。
常务委员会公告和地方性法规文本，应当自批准之日起二十日内在《苏州日报》上全文公布。
常务委员会公告，地方性法规文本以及草案的说明、审议或者审查意见的报告、审议结果报告，报请批准的地方性法规说明等应当在常务委员会公报、苏州人大网上刊载。在常务委员会公报上刊载的地方性法规文本为标准文本。
日数余量 · 「自批准之日起二十日内」
-/
def check_7b2fa61a8f39_54 := remaining .day 20
theorem rule_7b2fa61a8f39_54 (used : Nat) :
    (∃ r : Int, check_7b2fa61a8f39_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_7b2fa61a8f39_54 .day 19, check_7b2fa61a8f39_54 .day 20, check_7b2fa61a8f39_54 .day 21, check_7b2fa61a8f39_54 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第五十七条　公民、法人或者其他组织可以向常务委员会书面提出地方性法规解释要求或者建议。
法制工作委员会应当会同有关的专门委员会、常务委员会工作机构对收到的地方性法规解释要求或者建议进行审查。经审查，认为符合本条例第五十六条第一款规定确实需要进行解释的，研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议通过；不符合本条例第五十六条第一款规定的，提出不予解释的意见，报主任会议同意并作出书面答复。
地方性法规解释自通过之日起十五日内，由常务委员会在《苏州日报》、苏州人大网等媒体上发布公告予以公布，并自公布之日起三十日内报送省人民代表大会常务委员会备案。
常务委员会对地方性法规的解释，同地方性法规具有同等效力。
日数余量 · 「自通过之日起十五日内」
-/
def check_7b2fa61a8f39_57 := remaining .day 15
theorem rule_7b2fa61a8f39_57 (used : Nat) :
    (∃ r : Int, check_7b2fa61a8f39_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7b2fa61a8f39_57 .day 14, check_7b2fa61a8f39_57 .day 15, check_7b2fa61a8f39_57 .day 16, check_7b2fa61a8f39_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第五十八条　实施地方性法规的主管机关在对地方性法规具体应用问题作出解释前，应当征求法制工作委员会和有关的专门委员会、常务委员会工作机构的意见。
实施地方性法规的主管机关对具体应用问题的解释，应当自作出解释之日起十五日内，在《苏州日报》等媒体上公布，并报送常务委员会备案。
越权解释或者解释不适当的，经主任会议同意，由常务委员会办公室通知作出解释的机关予以改变或者撤销。
日数余量 · 「自作出解释之日起十五日内」
-/
def check_7b2fa61a8f39_58 := remaining .day 15
theorem rule_7b2fa61a8f39_58 (used : Nat) :
    (∃ r : Int, check_7b2fa61a8f39_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7b2fa61a8f39_58 .day 14, check_7b2fa61a8f39_58 .day 15, check_7b2fa61a8f39_58 .day 16, check_7b2fa61a8f39_58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文
第九条　鼓励单位和个人参与古城墙保护。任何单位和个人有权劝阻、举报损坏古城墙或者其他违反本条例规定的行为。
单位和个人有下列行为之一，贡献突出的，由市、姑苏区人民政府给予表彰、奖励：
（一）捐资、捐赠；
（二）搜集、上交、捐献古城墙墙砖、碑刻等文物；
（三）进行有关古城墙保护的科学、技术研究；
（四）有效制止破坏古城墙的违法行为；
（五）其他保护古城墙的行为。
任一情形 · 「单位和个人有下列行为之一，贡献突出的，由市、姑苏区人民政府给予表彰、奖励：」
-/
def check_1c723a84d3c9_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1c723a84d3c9_9 (x1 x2 x3 x4 x5 : Bool) :
    check_1c723a84d3c9_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1c723a84d3c9_9, and_assoc]
example : (check_1c723a84d3c9_9 false false false false false, check_1c723a84d3c9_9 false false false false true, check_1c723a84d3c9_9 true false false false false) =
    (false, true, true) := by decide

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文
第十二条　古城墙保护范围内禁止下列行为：
（一）建设与古城墙保护无关的建（构）筑物；
（二）从事可能影响古城墙安全的施工、爆破、钻探、挖掘、堆载作业；
（三）在古城墙和保护标志上刻划、涂画、张贴；
（四）倾倒垃圾、污水；
（五）擅自在古城墙墙体上打桩、挂线、凿孔；
（六）在古城墙取砖（石）、取土；
（七）储存、使用易燃易爆物品；
（八）其他危害古城墙安全、风貌、环境的行为。
禁止行为 · 「古城墙保护范围内禁止下列行为：」
-/
def check_1c723a84d3c9_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1c723a84d3c9_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1c723a84d3c9_12 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1c723a84d3c9_12, and_assoc]
example : (check_1c723a84d3c9_12 false false false false false false false false, check_1c723a84d3c9_12 false false false false false false false true, check_1c723a84d3c9_12 true false false false false false false false) =
    (false, true, true) := by decide

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文
第十六条　姑苏区人民政府应当加强古城墙的绿化管理工作，可以建设与古城墙环境风貌相协调的绿地景观，但古城墙保护范围和建设控制地带内不得种植危害古城墙安全的植物。
现有自然生长的植物影响古城墙安全的，由保护管理责任人负责清除。
古城墙保护范围和建设控制地带内已经种植的树木危害古城墙安全的，经园林和绿化部门批准后，由保护管理责任人进行砍伐或者移植；出现树木危及公民人身、古城墙安全等紧急情势时，保护管理责任人需要立即砍伐或者移植的，可先行处理，但应当于事后二个工作日内向园林和绿化部门书面报告。
工作日数余量 · 「二个工作日内」
-/
def check_1c723a84d3c9_16 := remaining .workday 2
theorem rule_1c723a84d3c9_16 (used : Nat) :
    (∃ r : Int, check_1c723a84d3c9_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_1c723a84d3c9_16 .workday 1, check_1c723a84d3c9_16 .workday 2, check_1c723a84d3c9_16 .workday 3, check_1c723a84d3c9_16 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文
第二十条　有下列行为之一，尚不构成犯罪的，分别由自然资源和规划、文物、公安、城市管理、海关等有关部门依照有关法律、法规的规定给予处罚：
（一）损毁依照本条例第三条第二款规定设立的古建筑保护标志的；
（二）违反本条例第十条第三款规定，未经批准在古建筑风貌协调保护区或者古建筑比较集中的区域内进行建设的；
（三）违反本条例第十一条第一款规定，擅自迁移或者拆除古建筑的；
（四）违反本条例第十六条规定，在古建筑内外乱搭建或者堆放易燃易爆物品，在古建筑及其设施上刻划、涂污，或者走私、盗窃古建筑构件和附着物的。
任一情形 · 「有下列行为之一，尚不构成犯罪的，分别由自然资源和规划、文物、公安、城市管理、海关等有关部门依照有关法律、法规的规定给予处罚：」
-/
def check_f7da12695197_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f7da12695197_20 (x1 x2 x3 x4 : Bool) :
    check_f7da12695197_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f7da12695197_20, and_assoc]
example : (check_f7da12695197_20 false false false false, check_f7da12695197_20 false false false true, check_f7da12695197_20 true false false false) =
    (false, true, true) := by decide

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文
第三条　本条例所称古村落，是指历史久远、文物和古建筑丰富、具有地域文化特色、能较完整体现传统风貌的自然村落。
本条例所称的古村落应当同时具备下列条件：
（一）村落主体形成于1911年以前，能较完整体现一定时期的历史风貌；
（二）村落内河道水系、地貌遗迹、街巷空间、格局形态等保存基本完整；
（三）文物古迹比较丰富且较为集中；
（四）拥有非物质文化遗产。
全部条件 · 「本条例所称的古村落应当同时具备下列条件：」
-/
def check_4b4dd3722bfd_3 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_4b4dd3722bfd_3 (x1 x2 x3 x4 : Bool) :
    check_4b4dd3722bfd_3 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_4b4dd3722bfd_3, and_assoc]
example : (check_4b4dd3722bfd_3 true true true true, check_4b4dd3722bfd_3 true true true false, check_4b4dd3722bfd_3 false true true true) =
    (true, false, false) := by decide

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文
第三十一条　违反本条例规定，有下列行为之一的，由规划、文化、建设等部门或者镇人民政府依照有关法律、法规的规定追究法律责任：
（一）在古村落重点保护区内新建、扩建与古村落保护无关的建（构）筑物的；
（二）擅自在古村落重点保护区内翻建、改建、修缮房屋，装饰、装修建（构）筑物，设置标识、临街广告等的；
（三）擅自在古村落风貌协调区内新建、翻建、改建、扩建房屋，或者房屋色调、体量、高度、形式等不符合整体风貌要求的；
（四）擅自移建零星古建筑的；
（五）破坏古村落的其他行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由规划、文化、建设等部门或者镇人民政府依照有关法律、法规的规定追究法律责任：」
-/
def check_4b4dd3722bfd_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4b4dd3722bfd_31 (x1 x2 x3 x4 x5 : Bool) :
    check_4b4dd3722bfd_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4b4dd3722bfd_31, and_assoc]
example : (check_4b4dd3722bfd_31 false false false false false, check_4b4dd3722bfd_31 false false false false true, check_4b4dd3722bfd_31 true false false false false) =
    (false, true, true) := by decide

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文
第十三条　任何单位和个人不得擅自移植古树名木。因特殊情况确需移植古树名木的，应当经市古树名木主管部门审核同意，报市人民政府批准。
因特殊情况需要对古树名木截干、切根的，应当经古树名木主管部门批准。
古树名木主管部门应当在收到移植或者截干、切根申请之日起十五日内，将处理意见答复申请人。
日数余量 · 「十五日内」
-/
def check_1df5fb211bee_13 := remaining .day 15
theorem rule_1df5fb211bee_13 (used : Nat) :
    (∃ r : Int, check_1df5fb211bee_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1df5fb211bee_13 .day 14, check_1df5fb211bee_13 .day 15, check_1df5fb211bee_13 .day 16, check_1df5fb211bee_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文
第十五条　禁止下列损害古树名木的行为：
（一）砍伐古树名木；
（二）攀树折枝，剥损树皮，借用树干做支撑物，倚树搭棚；
（三）在树上缠绕绳索、挂物、钉钉、刻划；
（四）在树冠垂直投影外五米范围内挖坑取土、动用明火、排放烟气、堆放危害树木生长的物料、新建建筑物或者构筑物、倾倒有害的废水废渣；
（五）栽植缠绕树体的藤本植物；
（六）其他损害行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_1df5fb211bee_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1df5fb211bee_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1df5fb211bee_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1df5fb211bee_15, and_assoc]
example : (check_1df5fb211bee_15 false false false false false false, check_1df5fb211bee_15 false false false false false true, check_1df5fb211bee_15 true false false false false false) =
    (false, true, true) := by decide

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文
第十七条　有下列行为之一的，由古树名木主管部门予以处罚：
（一）违反本条例第八条规定，未按照技术规范养护、管理古树名木的，责令其改正。发现古树名木受害或者长势衰弱不及时报告造成古树名木损伤的，每株处以二百元以上一千元以下罚款；造成古树名木死亡的，每株处以二千元以上二万元以下罚款。
（二）违反本条例第十一条规定，未经确认死亡擅自处理古树名木的，每株处以二千元以上一万元以下罚款。
（三）违反本条例第十三条第一款规定，未经批准移植古树名木的，责令原地补植树木，并每株处以五千元以上一万元以下罚款；造成古树名木死亡的，处以损失费二倍以上三倍以下罚款。
（四）违反本条例第十二条第二款、第三款，第十三条第二款，第十四条，第十五条第（二）项、第（三）项、第（四）项、第（五）项、第（六）项规定的，责令改正，并对损伤古树名木较轻的，每株处以二百元以上一千元以下罚款；损伤古树名木较重的，处以损失费一倍以上二倍以下罚款；造成死亡的，处以损失费二倍以上三倍以下罚款。
（五）违反本条例第十五条第（一）项规定，砍伐古树名木的，责令原地补植树木，并处以损失费三倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1df5fb211bee_17 := inBand 200000 2000000
theorem rule_1df5fb211bee_17 (fen : Nat) :
    check_1df5fb211bee_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1df5fb211bee_17 199999, check_1df5fb211bee_17 200000, check_1df5fb211bee_17 2000000, check_1df5fb211bee_17 2000001) =
    (false, true, true, false) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文
第十条　地名命名、更名，应当按照下列审批程序办理：
（一）自然地理实体、居民地、城镇道路地名，以及高层建筑物或者综合性大型建筑群地名，由有关镇人民政府（街道办事处）或者相关单位向县级市（区）地名主管部门提出申请，经市、县级市（区）地名主管部门审核后，报市、县级市人民政府审批；
（二）行政区域地名，按照国务院和省、市人民政府规定的程序办理；
（三）设施、纪念地和旅游地地名，按照隶属关系，由交通、水利、园林等专业主管部门征得所在地地名主管部门同意后确认。城镇范围内的桥梁、隧道地名，按照第（一）项规定办理；
（四）门牌号地名，由建设单位或者自建房屋产权人向所在地公安部门申请办理。
前款规定中县级市负责审批的地名，应当自批准之日起十日内报市地名主管部门备案。
住宅区、城镇道路、高层建筑物或者综合性大型建筑群需命名的，应当在规划设计的同时办理地名报批手续。
日数余量 · 「自批准之日起十日内」
-/
def check_6990b51241d3_10 := remaining .day 10
theorem rule_6990b51241d3_10 (used : Nat) :
    (∃ r : Int, check_6990b51241d3_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6990b51241d3_10 .day 9, check_6990b51241d3_10 .day 10, check_6990b51241d3_10 .day 11, check_6990b51241d3_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文
第二十一条　新建住宅区、城镇道路、设施、高层建筑物或者综合性大型建筑群等地名标志应当在交付使用前设置完成。
其他地名标志应当自地名公布之日起六十日内设置完成。
日数余量 · 「自地名公布之日起六十日内」
-/
def check_6990b51241d3_21 := remaining .day 60
theorem rule_6990b51241d3_21 (used : Nat) :
    (∃ r : Int, check_6990b51241d3_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6990b51241d3_21 .day 59, check_6990b51241d3_21 .day 60, check_6990b51241d3_21 .day 61, check_6990b51241d3_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文
第二十三条　地名主管部门应当会同有关部门对地名标志设置、管理情况进行监督检查，发现有下列情形之一的，应当通知设置单位、管理单位在三十日内进行维护或者更新：
（一）地名标志未使用标准地名或者材质、规格、形式不符合国家标准的；
（二）已更名的地名，地名标志未更改的；
（三）地名标志污损、字迹不清或者残缺不全的；
（四）设置位置不当或者缺漏的。
任一情形 · 「地名主管部门应当会同有关部门对地名标志设置、管理情况进行监督检查，发现有下列情形之一的，应当通知设置单位、管理单位在三十日内进行维护或者更新：」
-/
def check_6990b51241d3_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6990b51241d3_23 (x1 x2 x3 x4 : Bool) :
    check_6990b51241d3_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6990b51241d3_23, and_assoc]
example : (check_6990b51241d3_23 false false false false, check_6990b51241d3_23 false false false true, check_6990b51241d3_23 true false false false) =
    (false, true, true) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文
第三十四条　违反本条例第十六条第三款规定，公开宣传、使用未经批准的地名的，由地名主管部门责令停止使用、限期改正；逾期不改正的，处以二千元以上一万元以下罚款，情节严重的，处以一万元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6990b51241d3_34 := inBand 200000 1000000
theorem rule_6990b51241d3_34 (fen : Nat) :
    check_6990b51241d3_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6990b51241d3_34 199999, check_6990b51241d3_34 200000, check_6990b51241d3_34 1000000, check_6990b51241d3_34 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文
第三十五条　违反本条例第二十条第三款、第二十一条、第二十三条规定，设置单位、管理单位未按照规定设置、维护、更新地名标志的，由地名主管部门责令限期改正；逾期不改的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6990b51241d3_35 := inBand 200000 1000000
theorem rule_6990b51241d3_35 (fen : Nat) :
    check_6990b51241d3_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6990b51241d3_35 199999, check_6990b51241d3_35 200000, check_6990b51241d3_35 1000000, check_6990b51241d3_35 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文
第三十六条　违反本条例第二十二条第三款规定，擅自移动或者拆除地名标志的，由地名主管部门责令限期恢复原状；不能恢复原状的，责令行为人赔偿损失，并处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6990b51241d3_36 := inBand 100000 500000
theorem rule_6990b51241d3_36 (fen : Nat) :
    check_6990b51241d3_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6990b51241d3_36 99999, check_6990b51241d3_36 100000, check_6990b51241d3_36 500000, check_6990b51241d3_36 500001) =
    (false, true, true, false) := by decide

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文
第三十二条　单位和个人应当自觉维护环境卫生，禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟头、口香糖、饮料罐、塑料袋等；
（三）乱倒污水、粪便，乱弃动物尸体；
（四）在景观区域内划定的禁止水域垂钓、捕鱼、游泳；
（五）在他人停放的车辆上擅自插放、散发、张贴宣传品；
（六）法律、法规规定的其他影响环境卫生的行为。
禁止行为 · 「单位和个人应当自觉维护环境卫生，禁止下列影响公共场所环境卫生的行为：」
-/
def check_de15729894bf_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_de15729894bf_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_de15729894bf_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_de15729894bf_32, and_assoc]
example : (check_de15729894bf_32 false false false false false false, check_de15729894bf_32 false false false false false true, check_de15729894bf_32 true false false false false false) =
    (false, true, true) := by decide

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文
第四十六条　违反本条例第十八条规定，在主要街道两侧和重点地区的临河建筑物的屋顶、阳台和窗外堆放、吊挂、晾晒有碍市容的物品的，由城市管理行政主管部门责令限期改正、采取补救措施；逾期不改正的，给予警告，并可以对单位处以二百元以上二千元以下罚款，对个人处以五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_de15729894bf_46 := inBand 20000 200000
theorem rule_de15729894bf_46 (fen : Nat) :
    check_de15729894bf_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_de15729894bf_46 19999, check_de15729894bf_46 20000, check_de15729894bf_46 200000, check_de15729894bf_46 200001) =
    (false, true, true, false) := by decide

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文
第四十八条　违反本条例第二十五条第二款规定，户外广告设施设置期满，所有人或者管理人未拆除并恢复设置载体原状的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_de15729894bf_48 := inBand 20000 200000
theorem rule_de15729894bf_48 (fen : Nat) :
    check_de15729894bf_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_de15729894bf_48 19999, check_de15729894bf_48 20000, check_de15729894bf_48 200000, check_de15729894bf_48 200001) =
    (false, true, true, false) := by decide

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文
第四十九条　违反本条例第三十二条规定，有下列行为之一的，按照以下规定处理：
（一）在景观区域内划定的禁止水域垂钓、捕鱼、游泳的，由城市管理行政主管部门责令改正，可以给予警告，并可以处以二十元以上二百元以下罚款；
（二）在他人停放的车辆上擅自插放、散发、张贴宣传品的，由城市管理行政主管部门责令改正，对个人处以五十元以上二百元以下罚款，对单位处以五百元以上一千元以下罚款。
任一情形 · 「违反本条例第三十二条规定，有下列行为之一的，按照以下规定处理：」
-/
def check_de15729894bf_49 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_de15729894bf_49 (x1 x2 : Bool) :
    check_de15729894bf_49 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_de15729894bf_49]
example : (check_de15729894bf_49 false false, check_de15729894bf_49 false true, check_de15729894bf_49 true false) =
    (false, true, true) := by decide

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文
第五十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_de15729894bf_53 := reached 20240501
theorem rule_de15729894bf_53 (d : Nat) (h : check_de15729894bf_53 d) (later : Nat) (le : d ≤ later) :
    check_de15729894bf_53 later := reached_later h le
example : ¬ check_de15729894bf_53 20240430 ∧ check_de15729894bf_53 20240501 := by
  unfold check_de15729894bf_53 reached
  decide

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文
第四十九条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_58fa8103b34b_49 := reached 20250601
theorem rule_58fa8103b34b_49 (d : Nat) (h : check_58fa8103b34b_49 d) (later : Nat) (le : d ≤ later) :
    check_58fa8103b34b_49 later := reached_later h le
example : ¬ check_58fa8103b34b_49 20250531 ∧ check_58fa8103b34b_49 20250601 := by
  unfold check_58fa8103b34b_49 reached
  decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文
第二十九条　城市中的树木，不论其所有权归属，任何单位和个人不得擅自砍伐、移植。
有下列情形之一，无法通过修剪树木等方式消除影响、威胁，确需移植树木的，应当经城市绿化行政主管部门批准：
（一）影响城市建设和管理；
（二）影响居民采光、通风和居住安全；
（三）对人身、交通、管线等安全构成威胁；
（四）其他符合法定条件的情形。
有下列情形之一，确需砍伐的，应当经城市绿化行政主管部门批准，并按照规定补植树木或者采取其他补救措施：
（一）树木发生病虫害无法挽救或者自然枯死；
（二）树木需要移植但不具备移植条件或者无移植价值；
（三）其他符合法定条件的情形。
因不可抗力致使树木危及人身、交通、管线等安全的，应当及时移植或者砍伐，排除安全隐患，并在三个工作日内报县级市（区）城市绿化行政主管部门备案。
工作日数余量 · 「三个工作日内」
-/
def check_9df9532956e3_29 := remaining .workday 3
theorem rule_9df9532956e3_29 (used : Nat) :
    (∃ r : Int, check_9df9532956e3_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9df9532956e3_29 .workday 2, check_9df9532956e3_29 .workday 3, check_9df9532956e3_29 .workday 4, check_9df9532956e3_29 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文
第三十八条　违反本条例第二十九条第一款规定，擅自砍伐、移植城市树木的，由城市绿化行政主管部门责令停止侵害，采取补救措施，可以处损失费一倍以上五倍以下的罚款；造成损失的，依法承担赔偿责任；应当给予治安处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
违反本条例第三十一条规定，损坏城市绿化及其附属设施的，由城市绿化行政主管部门责令停止侵害，可以处损失费一倍以上五倍以下的罚款；造成损失的，依法承担赔偿责任；未造成损失或者损失轻微难以计算的，可以处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_9df9532956e3_38 := inBand 5000 20000
theorem rule_9df9532956e3_38 (fen : Nat) :
    check_9df9532956e3_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9df9532956e3_38 4999, check_9df9532956e3_38 5000, check_9df9532956e3_38 20000, check_9df9532956e3_38 20001) =
    (false, true, true, false) := by decide

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文
第四十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_e1b40d7d1d8a_42 := reached 20250701
theorem rule_e1b40d7d1d8a_42 (d : Nat) (h : check_e1b40d7d1d8a_42 d) (later : Nat) (le : d ≤ later) :
    check_e1b40d7d1d8a_42 later := reached_later h le
example : ¬ check_e1b40d7d1d8a_42 20250630 ∧ check_e1b40d7d1d8a_42 20250701 := by
  unfold check_e1b40d7d1d8a_42 reached
  decide

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文
第三十九条　违反本条例第二十二条规定，损坏、擅自移动或者拆除大运河文化遗产保护标识、界桩，或者大运河国家文化公园标识的，由市、区文化广电和旅游（文物）部门责令限期改正；逾期不改正的，对单位处以一万元以上五万元以下罚款，对个人处以一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f080900bd144_39 := inBand 1000000 5000000
theorem rule_f080900bd144_39 (fen : Nat) :
    check_f080900bd144_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f080900bd144_39 999999, check_f080900bd144_39 1000000, check_f080900bd144_39 5000000, check_f080900bd144_39 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文
第二十六条　开展安全生产管理咨询、教育培训和安全评价、认证、检测、检验等服务的安全生产技术服务机构，应当按照国家规定配备注册安全工程师。
安全生产技术服务机构不得有下列行为：
（一）出具失实、虚假的安全评价、认证、检测、检验报告；
（二）提供虚假信息、资料，出具虚假证明等材料；
（三）法律、法规禁止的其他行为。
禁止行为 · 「安全生产技术服务机构不得有下列行为：」
-/
def check_a9176b608e05_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a9176b608e05_26 (x1 x2 x3 : Bool) :
    check_a9176b608e05_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a9176b608e05_26, and_assoc]
example : (check_a9176b608e05_26 false false false, check_a9176b608e05_26 false false true, check_a9176b608e05_26 true false false) =
    (false, true, true) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文
第三十四条　本市各级人民政府和负有安全生产监督管理职责的部门，以及开发区、工业园区、港区、风景区等功能区的管理机构应当规范安全生产检查，健全完善跨领域、跨层级、跨部门的安全生产联合检查工作机制，合理确定安全生产检查比例和频次，避免多头检查、重复检查。
有下列情形之一的，安全生产检查可以合并进行：
（一）同一行政执法机关对同一检查对象实施多项检查的；
（二）同一行政执法系统对同一检查对象实施多层级检查的；
（三）不同行政执法机关需要对同一检查对象进行多项检查的；
（四）可能导致多头检查、重复检查的其他情形。
任一情形 · 「有下列情形之一的，安全生产检查可以合并进行：」
-/
def check_a9176b608e05_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a9176b608e05_34 (x1 x2 x3 x4 : Bool) :
    check_a9176b608e05_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a9176b608e05_34, and_assoc]
example : (check_a9176b608e05_34 false false false false, check_a9176b608e05_34 false false false true, check_a9176b608e05_34 true false false false) =
    (false, true, true) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文
第四十四条　未造成人员死亡、重伤且直接经济损失不足一百万元的一般生产安全事故，由生产经营单位组织调查。生产经营单位应当自事故调查处理完成后十个工作日内，将事故调查报告、调查处理意见和整改措施落实情况等报送事故发生地县级市（区）人民政府及其负有安全生产监督管理职责的部门。
下列一般生产安全事故由事故发生地县级市（区）人民政府组织调查，也可以授权或者委托本级应急管理部门会同有关部门组织事故调查组进行调查：
（一）一次死亡不足三人的生产安全事故；
（二）一次重伤（含急性工业中毒）不足十人的生产安全事故；
（三）直接经济损失一百万元以上不足一千万元的生产安全事故。
下列生产安全事故由市人民政府组织调查，也可以授权或者委托市应急管理部门会同有关部门组织事故调查组进行调查：
（一）较大生产安全事故；
（二）由市级行政管理部门办理施工许可的建设工程发生的一般生产安全事故；
（三）本市行政区域内发生的具有较大影响的一般生产安全事故；
（四）市人民政府认为有必要调查的县级市（区）人民政府负责调查的一般生产安全事故。
发生重大事故、特别重大事故的，应当按照法律、法规的规定进行调查。
工作日数余量 · 「十个工作日内」
-/
def check_a9176b608e05_44 := remaining .workday 10
theorem rule_a9176b608e05_44 (used : Nat) :
    (∃ r : Int, check_a9176b608e05_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a9176b608e05_44 .workday 9, check_a9176b608e05_44 .workday 10, check_a9176b608e05_44 .workday 11, check_a9176b608e05_44 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文
第五十条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_a9176b608e05_50 := reached 20250601
theorem rule_a9176b608e05_50 (d : Nat) (h : check_a9176b608e05_50 d) (later : Nat) (le : d ≤ later) :
    check_a9176b608e05_50 later := reached_later h le
example : ¬ check_a9176b608e05_50 20250531 ∧ check_a9176b608e05_50 20250601 := by
  unfold check_a9176b608e05_50 reached
  decide

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文
第十四条　在地下文物埋藏区保护范围和建设控制地带内进行建设，建设单位或者个人应当向省文物行政主管部门或者其委托的市文物行政主管部门申请组织考古调查、勘探。
考古专业单位应当在考古调查、勘探结束后的七日内出具考古调查、勘探报告，三十日内将结项报告和出土文物清单报文物行政主管部门。
有关行政管理部门在审批建设项目前，应当事先征得文物行政主管部门的同意。
日数余量 · 「七日内」
-/
def check_2e2051e25932_14 := remaining .day 7
theorem rule_2e2051e25932_14 (used : Nat) :
    (∃ r : Int, check_2e2051e25932_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2e2051e25932_14 .day 6, check_2e2051e25932_14 .day 7, check_2e2051e25932_14 .day 8, check_2e2051e25932_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文
第二十六条　违反本办法第十九条第一款规定，国有文物收藏单位未经批准擅自处理不再收藏的文物的，由文物行政主管部门责令改正，可以处五千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2e2051e25932_26 := inBand 500000 1000000
theorem rule_2e2051e25932_26 (fen : Nat) :
    check_2e2051e25932_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2e2051e25932_26 499999, check_2e2051e25932_26 500000, check_2e2051e25932_26 1000000, check_2e2051e25932_26 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第十二条　持有巡游车车辆经营权的企业和自然人有下列情形之一的，交通运输部门可以收回其取得的车辆经营权：
（一）经营权期限届满且未申请续期；
（二）违反经营协议符合收回条件；
（三）无正当理由超过一百八十日不投入运营或者运营后连续一百八十日以上停运；
（四）法律、法规规定的其他情形。
任一情形 · 「持有巡游车车辆经营权的企业和自然人有下列情形之一的，交通运输部门可以收回其取得的车辆经营权：」
-/
def check_b777bb285ffe_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b777bb285ffe_12 (x1 x2 x3 x4 : Bool) :
    check_b777bb285ffe_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b777bb285ffe_12, and_assoc]
example : (check_b777bb285ffe_12 false false false false, check_b777bb285ffe_12 false false false true, check_b777bb285ffe_12 true false false false) =
    (false, true, true) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第十六条　申请巡游车、网约车从业资格证的驾驶员，应当具备下列条件：
（一）无暴力犯罪、交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录；
（二）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历，最近连续三个记分周期内没有记满十二分记录；
（三）申请之日前三年内无被吊销客运出租汽车驾驶员从业资格证的记录；
（四）年龄未超过六十五周岁；
（五）客运出租汽车驾驶员从业资格考核合格；
（六）法律、法规、部门规章规定的其他条件。
全部条件 · 「申请巡游车、网约车从业资格证的驾驶员，应当具备下列条件：」
-/
def check_b777bb285ffe_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_b777bb285ffe_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b777bb285ffe_16 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_b777bb285ffe_16, and_assoc]
example : (check_b777bb285ffe_16 true true true true true true, check_b777bb285ffe_16 true true true true true false, check_b777bb285ffe_16 false true true true true true) =
    (true, false, false) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第二十五条　乘客有下列情形之一的，驾驶员有权拒绝或者终止服务：
（一）携带易燃、易爆、有毒危险品或者违禁品以及其他危害公共安全的物品乘车；
（二）侮辱、殴打驾驶员或者抢夺方向盘等侵害驾驶员合法权益或者妨碍驾驶安全；
（三）强迫驾驶员违反道路交通安全法律、法规规定。
任一情形 · 「乘客有下列情形之一的，驾驶员有权拒绝或者终止服务：」
-/
def check_b777bb285ffe_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b777bb285ffe_25 (x1 x2 x3 : Bool) :
    check_b777bb285ffe_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b777bb285ffe_25, and_assoc]
example : (check_b777bb285ffe_25 false false false, check_b777bb285ffe_25 false false true, check_b777bb285ffe_25 true false false) =
    (false, true, true) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第四十一条　违反本条例第三十六条第一款规定，客运出租汽车驾驶员在火车站、汽车客运站、公共交通枢纽等客流集散地载客时，未到指定区域载客的，由交通运输部门责令改正，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b777bb285ffe_41 := inBand 20000 50000
theorem rule_b777bb285ffe_41 (fen : Nat) :
    check_b777bb285ffe_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b777bb285ffe_41 19999, check_b777bb285ffe_41 20000, check_b777bb285ffe_41 50000, check_b777bb285ffe_41 50001) =
    (false, true, true, false) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第四十五条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_b777bb285ffe_45 := reached 20260701
theorem rule_b777bb285ffe_45 (d : Nat) (h : check_b777bb285ffe_45 d) (later : Nat) (le : d ≤ later) :
    check_b777bb285ffe_45 later := reached_later h le
example : ¬ check_b777bb285ffe_45 20260630 ∧ check_b777bb285ffe_45 20260701 := by
  unfold check_b777bb285ffe_45 reached
  decide

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文
第二十四条　违反本条例第十二条第五款规定，未经批准擅自拆除或者改变居家养老服务设施用途的，由民政部门责令限期改正；逾期不改正的，责令退还建设补贴和有关费用，并处以五万元以上五十万元以下罚款，情节严重的处以五十万元以上一百万元以下罚款；造成损失的，依法承担民事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1eea07e43284_24 := inBand 5000000 50000000
theorem rule_1eea07e43284_24 (fen : Nat) :
    check_1eea07e43284_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1eea07e43284_24 4999999, check_1eea07e43284_24 5000000, check_1eea07e43284_24 50000000, check_1eea07e43284_24 50000001) =
    (false, true, true, false) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第十七条　在城市道路管理范围内，禁止下列行为：
（一）堆放易燃易爆、有毒、放射性、刺激性气味、易于飞扬的物品或者废弃物；
（二）封堵或者占用广场和市政留用空地建造永久性建（构）筑物；
（三）损毁或者擅自移动窨井盖、边井盖、平侧石、地下管线的地面标志物等设施；
（四）直接在城市道路上搅拌水泥沙浆、混凝土及其他拌合物；
（五）在路面埋设地锚，进行焊接、切割、破碎金属和抛卸重物、焚烧物品等；
（六）擅自在人行道、广场、街头空地上开设车行坡道或者开辟进出通道；
（七）擅自在人行道、广场、街头空地上停放、冲洗机动车，随意停放非机动车；
（八）通行履带车、铁轮车，擅自通行其他对道路有直接损害的车辆；
（九）擅自设置广告设施；
（十）其他侵占、损害、污染城市道路的行为。
禁止行为 · 「在城市道路管理范围内，禁止下列行为：」
-/
def check_8cac99031325_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8cac99031325_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8cac99031325_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8cac99031325_17, and_assoc]
example : (check_8cac99031325_17 false false false false false false false false false false, check_8cac99031325_17 false false false false false false false false false true, check_8cac99031325_17 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第三十九条　禁止下列损害城市照明设施的行为：
（一）擅自迁移、拆除、停用、改动城市照明设施；
（二）擅自利用城市照明设施设置、张贴、悬挂宣传品和广告；
（三）擅自在城市照明设施上架设线缆、设置其他设施或者接用电源；
（四）擅自在城市照明设施周围挖坑取土、堆放物品、修建建（构）筑物；
（五）其他损害城市照明设施的行为。
禁止行为 · 「禁止下列损害城市照明设施的行为：」
-/
def check_8cac99031325_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8cac99031325_39 (x1 x2 x3 x4 x5 : Bool) :
    check_8cac99031325_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8cac99031325_39, and_assoc]
example : (check_8cac99031325_39 false false false false false, check_8cac99031325_39 false false false false true, check_8cac99031325_39 true false false false false) =
    (false, true, true) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第四十二条　需要迁移、拆除城市照明设施的，应当经市政设施行政主管部门批准后，由城市照明设施所有人或者管理人负责实施，所需费用由申请人承担。
因抢险救灾等紧急情况需要迁移、拆除城市照明设施的，应当及时告知市政设施行政主管部门，并在一个工作日内补办审批手续。
工作日数余量 · 「一个工作日内」
-/
def check_8cac99031325_42 := remaining .workday 1
theorem rule_8cac99031325_42 (used : Nat) :
    (∃ r : Int, check_8cac99031325_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_8cac99031325_42 .workday 0, check_8cac99031325_42 .workday 1, check_8cac99031325_42 .workday 2, check_8cac99031325_42 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第四十六条　设置各类地下管线的，应当经规划、市政设施等行政主管部门批准。
地下管线突发故障，急需挖掘城市道路抢修的，可以先行施工，同时向市政设施行政主管部门、公安机关交通管理部门报告，并在一个工作日内补办审批手续。
工作日数余量 · 「一个工作日内」
-/
def check_8cac99031325_46 := remaining .workday 1
theorem rule_8cac99031325_46 (used : Nat) :
    (∃ r : Int, check_8cac99031325_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_8cac99031325_46 .workday 0, check_8cac99031325_46 .workday 1, check_8cac99031325_46 .workday 2, check_8cac99031325_46 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第五十条　违反本条例第十七条、第二十七条、第三十九条规定的，由市政设施行政主管部门责令限期改正，并按照下列规定处罚：
（一）情节轻微，或者造成一千元以下损失的，处以二百元以上一千元以下罚款；
（二）情节一般，或者造成一千元以上五千元以下损失的，处以一千元以上一万元以下罚款；
（三）情节严重，或者造成五千元以上损失的，处以一万元以上五万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8cac99031325_50 := inBand 20000 100000
theorem rule_8cac99031325_50 (fen : Nat) :
    check_8cac99031325_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8cac99031325_50 19999, check_8cac99031325_50 20000, check_8cac99031325_50 100000, check_8cac99031325_50 100001) =
    (false, true, true, false) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第五十一条　违反本条例第十八条、第十九条、第二十条、第二十一条第一款、第二十二条、第二十三条、第二十六条第一款、第二十八条、第四十八条规定的，由市政设施行政主管部门责令限期改正，处以二千元以上一万元以下罚款；情节严重的，处以一万元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8cac99031325_51 := inBand 200000 1000000
theorem rule_8cac99031325_51 (fen : Nat) :
    check_8cac99031325_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8cac99031325_51 199999, check_8cac99031325_51 200000, check_8cac99031325_51 1000000, check_8cac99031325_51 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第五十三条　违反本条例第四十条、第四十二条、第四十六条规定的，由市政设施行政主管部门责令限期改正，处以五百元以上五千元以下罚款；情节严重的，处以五千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_8cac99031325_53 := inBand 50000 500000
theorem rule_8cac99031325_53 (fen : Nat) :
    check_8cac99031325_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8cac99031325_53 49999, check_8cac99031325_53 50000, check_8cac99031325_53 500000, check_8cac99031325_53 500001) =
    (false, true, true, false) := by decide

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文
第二十五条　本条例自2002年3月1日起施行。
施行日 · 「本条例自2002年3月1日起施行。」
-/
def check_36d476ebea05_25 := reached 20020301
theorem rule_36d476ebea05_25 (d : Nat) (h : check_36d476ebea05_25 d) (later : Nat) (le : d ≤ later) :
    check_36d476ebea05_25 later := reached_later h le
example : ¬ check_36d476ebea05_25 20020228 ∧ check_36d476ebea05_25 20020301 := by
  unfold check_36d476ebea05_25 reached
  decide

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文
第三十一条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_e5161a844eab_31 := reached 20240901
theorem rule_e5161a844eab_31 (d : Nat) (h : check_e5161a844eab_31 d) (later : Nat) (le : d ≤ later) :
    check_e5161a844eab_31 later := reached_later h le
example : ¬ check_e5161a844eab_31 20240831 ∧ check_e5161a844eab_31 20240901 := by
  unfold check_e5161a844eab_31 reached
  decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文
第三十二条　房屋安全鉴定机构应当与委托人签订房屋安全鉴定协议，并在协议约定的时间内出具鉴定文书。没有约定或者约定不明确的，应当在接受委托之日起二十个工作日内出具鉴定文书。
房屋安全鉴定的程序、方法和鉴定文书的制作，应当符合国家、行业的标准和规范，客观、真实反映房屋安全状况。
房屋安全鉴定机构出具的鉴定文书，是认定房屋安全状况的依据。
房屋安全鉴定机构及其鉴定人员对其出具的鉴定文书负责。
经鉴定为危险房屋的，房屋安全鉴定机构应当在向委托人出具危险房屋鉴定文书的同时报告县级市（区）住房城乡建设部门。
工作日数余量 · 「二十个工作日内」
-/
def check_5d58f81c4c83_32 := remaining .workday 20
theorem rule_5d58f81c4c83_32 (used : Nat) :
    (∃ r : Int, check_5d58f81c4c83_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_5d58f81c4c83_32 .workday 19, check_5d58f81c4c83_32 .workday 20, check_5d58f81c4c83_32 .workday 21, check_5d58f81c4c83_32 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文
第四十二条　违反本条例第十五条规定的，由县级市（区）住房城乡建设部门责令停止违法行为，采取措施排除危害，处以一万元以上十万元以下罚款；情节严重的，处以十万元以上二十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5d58f81c4c83_42 := inBand 1000000 10000000
theorem rule_5d58f81c4c83_42 (fen : Nat) :
    check_5d58f81c4c83_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5d58f81c4c83_42 999999, check_5d58f81c4c83_42 1000000, check_5d58f81c4c83_42 10000000, check_5d58f81c4c83_42 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文
第四十三条　违反本条例第十六条第一款、第十七条第二款规定的，由县级市（区）住房城乡建设部门责令限期改正，处以一万元以上五万元以下罚款；情节严重的，处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5d58f81c4c83_43 := inBand 1000000 5000000
theorem rule_5d58f81c4c83_43 (fen : Nat) :
    check_5d58f81c4c83_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5d58f81c4c83_43 999999, check_5d58f81c4c83_43 1000000, check_5d58f81c4c83_43 5000000, check_5d58f81c4c83_43 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文
第四十四条　违反本条例第二十九条第一款第一项、第三项至七项，第三十条，或者第三十一条第二款规定，拒不委托鉴定的，由县级市（区）住房城乡建设部门责令限期改正；逾期不改正的，处以一万元以上十万元以下罚款；造成严重后果的，处以十万元以上三十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5d58f81c4c83_44 := inBand 1000000 10000000
theorem rule_5d58f81c4c83_44 (fen : Nat) :
    check_5d58f81c4c83_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5d58f81c4c83_44 999999, check_5d58f81c4c83_44 1000000, check_5d58f81c4c83_44 10000000, check_5d58f81c4c83_44 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文
第十二条　因工程建设需要拆除、改动公共排水设施的，建设单位应当制定拆除、改动方案，报排水行政主管部门审核同意后实施，并承担重建、改建和采取临时措施的费用。
排水行政主管部门应当在收到拆除、改动方案后十个工作日内出具书面审核意见。
工作日数余量 · 「十个工作日内」
-/
def check_6104692c48a8_12 := remaining .workday 10
theorem rule_6104692c48a8_12 (used : Nat) :
    (∃ r : Int, check_6104692c48a8_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6104692c48a8_12 .workday 9, check_6104692c48a8_12 .workday 10, check_6104692c48a8_12 .workday 11, check_6104692c48a8_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文
第二十六条　违反本条例第九条第四款规定，新建、改建住宅，建设单位未在住宅阳台（露台）设置污水管道的，由住房和城乡建设部门责令限期改正；逾期不改正的，处以十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_6104692c48a8_26 := inBand 10000000 20000000
theorem rule_6104692c48a8_26 (fen : Nat) :
    check_6104692c48a8_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_6104692c48a8_26 9999999, check_6104692c48a8_26 10000000, check_6104692c48a8_26 20000000, check_6104692c48a8_26 20000001) =
    (false, true, true, false) := by decide

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文
第九条　督学应当具备下列条件：
（一）坚持党的基本路线，热爱教育事业，具有良好的思想品德，办事公道，廉洁自律；
（二）熟悉教育法律、法规，有较高的教育理论水平；
（三）具有大学本科及以上学历或者具备高级专业技术职务；
（四）从事教育教学、教育科研、教育行政或者其他与教育相关的管理工作十年以上；
（五）经本级人民政府考核合格。
全部条件 · 「督学应当具备下列条件：」
-/
def check_841d0bc83b42_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_841d0bc83b42_9 (x1 x2 x3 x4 x5 : Bool) :
    check_841d0bc83b42_9 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_841d0bc83b42_9, and_assoc]
example : (check_841d0bc83b42_9 true true true true true, check_841d0bc83b42_9 true true true true false, check_841d0bc83b42_9 false true true true true) =
    (true, false, false) := by decide

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文
第四十一条　违反本条例第二十四条第二款规定，景区向未提供旅游行程单的旅游团队出售团队门票的，由旅游行政主管部门处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9154d71e5356_41 := inBand 1000000 5000000
theorem rule_9154d71e5356_41 (fen : Nat) :
    check_9154d71e5356_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9154d71e5356_41 999999, check_9154d71e5356_41 1000000, check_9154d71e5356_41 5000000, check_9154d71e5356_41 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文
第四十三条　违反本条例第二十八条规定，未取得旅行社业务经营许可从事旅游经营业务的，由旅游行政主管部门责令改正，没收违法所得，并处以一万元以上十万元以下罚款；违法所得十万元以上的，并处以违法所得一倍以上五倍以下罚款；对有关责任人员，处以二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9154d71e5356_43 := inBand 1000000 10000000
theorem rule_9154d71e5356_43 (fen : Nat) :
    check_9154d71e5356_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9154d71e5356_43 999999, check_9154d71e5356_43 1000000, check_9154d71e5356_43 10000000, check_9154d71e5356_43 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文
第四十四条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_e722230d3549_44 := reached 20231201
theorem rule_e722230d3549_44 (d : Nat) (h : check_e722230d3549_44 d) (later : Nat) (le : d ≤ later) :
    check_e722230d3549_44 later := reached_later h le
example : ¬ check_e722230d3549_44 20231130 ∧ check_e722230d3549_44 20231201 := by
  unfold check_e722230d3549_44 reached
  decide

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文
第二十七条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_00c0b51e63f3_27 := reached 20240901
theorem rule_00c0b51e63f3_27 (d : Nat) (h : check_00c0b51e63f3_27 d) (later : Nat) (le : d ≤ later) :
    check_00c0b51e63f3_27 later := reached_later h le
example : ¬ check_00c0b51e63f3_27 20240831 ∧ check_00c0b51e63f3_27 20240901 := by
  unfold check_00c0b51e63f3_27 reached
  decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第三十六条　公安机关消防机构、公安派出所应当对单位和个人遵守消防法律、法规的情况依法进行监督检查，及时查处消防安全违法行为。
公安机关消防机构、公安派出所应当向社会公布消防安全违法行为监督举报、投诉电话。接到消防安全违法行为举报、投诉后，应当受理、登记，并按照下列规定进行实地核查：
（一）对举报或者投诉占用、堵塞、封闭疏散通道、安全出口或者其他妨碍安全疏散行为，以及损坏、擅自停用消防设施器材的，应当在接到举报、投诉后二十四小时内进行核查；
（二）对举报、投诉本款第一项以外的消防安全违法行为，应当在接到举报或者投诉之日起三个工作日内进行核查。
核查后，对消防安全违法行为应当依法处理。处理情况应当及时告知举报、投诉人；无法告知的，应当在受理登记中注明。对实名举报、投诉重大消防安全违法行为且查证属实的，应当予以奖励。
工作日数余量 · 「三个工作日内」
-/
def check_cc9c866624d6_36 := remaining .workday 3
theorem rule_cc9c866624d6_36 (used : Nat) :
    (∃ r : Int, check_cc9c866624d6_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_cc9c866624d6_36 .workday 2, check_cc9c866624d6_36 .workday 3, check_cc9c866624d6_36 .workday 4, check_cc9c866624d6_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第四十一条　违反本条例第十六条第一款规定，施工单位未按照建设工程施工现场消防安全技术规范的要求，明确施工现场消防安全责任人和消防安全管理人员，落实消防安全管理责任的，由公安机关消防机构责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_cc9c866624d6_41 := inBand 200000 2000000
theorem rule_cc9c866624d6_41 (fen : Nat) :
    check_cc9c866624d6_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_cc9c866624d6_41 199999, check_cc9c866624d6_41 200000, check_cc9c866624d6_41 2000000, check_cc9c866624d6_41 2000001) =
    (false, true, true, false) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第四十二条　违反本条例第十八条第一款规定，建设单位未按照规定设置消防设施、器材、消防车通道、消防车扑救作业场地等消防安全标识、标牌的，由公安机关消防机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_cc9c866624d6_42 := inBand 100000 500000
theorem rule_cc9c866624d6_42 (fen : Nat) :
    check_cc9c866624d6_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cc9c866624d6_42 99999, check_cc9c866624d6_42 100000, check_cc9c866624d6_42 500000, check_cc9c866624d6_42 500001) =
    (false, true, true, false) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第四十三条　违反本条例第十九条第一款规定，住宅建筑的共用消防设施在保修期内需要维修、更新或者改造，物业服务企业未书面告知建设单位的，由公安机关消防机构责令改正，并可处警告或者二百元以上五百元以下罚款。建设单位未及时组织维修、更新或者改造的，由公安机关消防机构责令限期改正；逾期不改正的，处十万元以上二十万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_cc9c866624d6_43 := inBand 20000 50000
theorem rule_cc9c866624d6_43 (fen : Nat) :
    check_cc9c866624d6_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_cc9c866624d6_43 19999, check_cc9c866624d6_43 20000, check_cc9c866624d6_43 50000, check_cc9c866624d6_43 50001) =
    (false, true, true, false) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第四十四条　违反本条例第二十五条第一款规定，人员密集场所的用餐区放置、直接使用瓶装燃气的，由公安机关消防机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反本条例第二十五条第二款规定，对人员密集场所内的厨房排油烟设施、集烟罩等设备未按照规定进行检查、清洗的，由公安机关消防机构责令改正，处警告或者一千元以上五千元以下罚款；造成火灾的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_cc9c866624d6_44 := inBand 1000000 3000000
theorem rule_cc9c866624d6_44 (fen : Nat) :
    check_cc9c866624d6_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cc9c866624d6_44 999999, check_cc9c866624d6_44 1000000, check_cc9c866624d6_44 3000000, check_cc9c866624d6_44 3000001) =
    (false, true, true, false) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第四十五条　违反本条例第二十六条第四款规定，在轨道交通车站设置影响消防安全的商业等设施的，由公安机关消防机构责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_cc9c866624d6_45 := inBand 500000 5000000
theorem rule_cc9c866624d6_45 (fen : Nat) :
    check_cc9c866624d6_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cc9c866624d6_45 499999, check_cc9c866624d6_45 500000, check_cc9c866624d6_45 5000000, check_cc9c866624d6_45 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第四十六条　违反本条例第二十七条第一款规定，占用、堵塞、封闭消防车通道、消防车扑救作业场地的，由公安机关消防机构责令改正，对单位处五千元以上五万元以下罚款；对个人处警告或者五百元以下罚款。
违反本条例第二十七条第二款规定，管理单位对占用、堵塞、封闭消防车通道、消防车扑救作业场地的行为未予劝阻，或者劝阻无效未及时向公安机关消防机构、公安派出所报告的，由公安机关消防机构处警告；情节严重的，处五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_cc9c866624d6_46 := inBand 500000 5000000
theorem rule_cc9c866624d6_46 (fen : Nat) :
    check_cc9c866624d6_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cc9c866624d6_46 499999, check_cc9c866624d6_46 500000, check_cc9c866624d6_46 5000000, check_cc9c866624d6_46 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第四十七条　违反本条例第二十八条第二款规定，在本市行政区域内无固定经营场所销售、燃放孔明灯等产生明火且不可控制的空中飘移物的，由城市管理执法部门予以没收，并处五十元罚款；情节严重的，处一百元以上五百元以下罚款。在固定经营场所销售孔明灯等产生明火且不可控制的空中飘移物的，由工商行政管理部门予以没收，并处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_cc9c866624d6_47 := inBand 10000 50000
theorem rule_cc9c866624d6_47 (fen : Nat) :
    check_cc9c866624d6_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_cc9c866624d6_47 9999, check_cc9c866624d6_47 10000, check_cc9c866624d6_47 50000, check_cc9c866624d6_47 50001) =
    (false, true, true, false) := by decide

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文
第十八条　本市严格控制占用湿地。
重要湿地的占用，按照国家和省的有关规定执行。
禁止占用市级一般湿地、县级一般湿地，市级以上重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目以及无法避让且符合县级以上国土空间规划的线性基础设施，或者县级重大项目占用县级一般湿地的除外。涉及自然保护区、风景名胜区、饮用水水源保护区等区域，有关法律、法规和国家、省另有规定的，从其规定。
建设项目规划选址、选线应当避让湿地，无法避让的应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。
有关部门办理建设项目规划选址、选线审批或者核准手续时，涉及市级一般湿地、县级一般湿地的，应当按照管理权限征求林业部门意见。林业部门应当在十个工作日内出具相关意见。
工作日数余量 · 「十个工作日内」
-/
def check_e1a12cb1528a_18 := remaining .workday 10
theorem rule_e1a12cb1528a_18 (used : Nat) :
    (∃ r : Int, check_e1a12cb1528a_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e1a12cb1528a_18 .workday 9, check_e1a12cb1528a_18 .workday 10, check_e1a12cb1528a_18 .workday 11, check_e1a12cb1528a_18 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文
第三十五条　违反本条例第十七条第二款规定，擅自移动湿地保护标志的，由林业部门责令限期改正，处五百元以上二千元以下罚款；破坏湿地保护标志的，由林业部门责令限期改正，处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e1a12cb1528a_35 := inBand 50000 200000
theorem rule_e1a12cb1528a_35 (fen : Nat) :
    check_e1a12cb1528a_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e1a12cb1528a_35 49999, check_e1a12cb1528a_35 50000, check_e1a12cb1528a_35 200000, check_e1a12cb1528a_35 200001) =
    (false, true, true, false) := by decide

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文
第三十九条　本条例自2026年2月2日起施行。
施行日 · 「本条例自2026年2月2日起施行。」
-/
def check_e1a12cb1528a_39 := reached 20260202
theorem rule_e1a12cb1528a_39 (d : Nat) (h : check_e1a12cb1528a_39 d) (later : Nat) (le : d ≤ later) :
    check_e1a12cb1528a_39 later := reached_later h le
example : ¬ check_e1a12cb1528a_39 20260201 ∧ check_e1a12cb1528a_39 20260202 := by
  unfold check_e1a12cb1528a_39 reached
  decide

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文
第三十三条　有下列情形之一的，由市和县级市（区）人民政府和红十字会给予表彰、奖励：
（一）献血累计一千毫升以上或者捐献造血干细胞的个人；
（二）超额完成年度献血计划的单位；
（三）在献血宣传、教育、动员、组织工作中成绩显著的单位和个人；
（四）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
（五）在献血、采血、供血和用血管理工作中做出显著成绩的单位和个人；
（六）其他对献血事业做出特殊贡献的单位和个人。
任一情形 · 「有下列情形之一的，由市和县级市（区）人民政府和红十字会给予表彰、奖励：」
-/
def check_c99da1dd989b_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c99da1dd989b_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c99da1dd989b_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c99da1dd989b_33, and_assoc]
example : (check_c99da1dd989b_33 false false false false false false, check_c99da1dd989b_33 false false false false false true, check_c99da1dd989b_33 true false false false false false) =
    (false, true, true) := by decide

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文
第十五条　市人民政府承担的生态补偿资金，由市财政部门通过区财政部门转拨镇人民政府（街道办事处）。县级市（区）承担的生态补偿资金，由县级市（区）财政部门直接拨付镇人民政府（街道办事处）。
镇人民政府（街道办事处）应当将拨付给村（居）民委员会的生态补偿资金在到帐后十五日内转拨，不得截留、挪用、滞留。
其他组织的生态补偿资金，由县级市（区）财政部门直接拨付。
日数余量 · 「十五日内」
-/
def check_e4caa582a66f_15 := remaining .day 15
theorem rule_e4caa582a66f_15 (used : Nat) :
    (∃ r : Int, check_e4caa582a66f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e4caa582a66f_15 .day 14, check_e4caa582a66f_15 .day 15, check_e4caa582a66f_15 .day 16, check_e4caa582a66f_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文
第四十九条　生活垃圾分类投放管理责任人违反本条例第十八条第一款规定，未按照生活垃圾分类收集容器的类别、标识、规格要求合理配置生活垃圾分类收集容器的，由环境卫生主管部门责令改正；拒不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_bf401be61809_49 := inBand 100000 1000000
theorem rule_bf401be61809_49 (fen : Nat) :
    check_bf401be61809_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bf401be61809_49 99999, check_bf401be61809_49 100000, check_bf401be61809_49 1000000, check_bf401be61809_49 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文
第五十条　生活垃圾分类投放管理责任人违反本条例第十九条第一款第六项规定，将已分类的生活垃圾交由不符合要求的单位收集、运输的，由环境卫生主管部门处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_bf401be61809_50 := inBand 200000 2000000
theorem rule_bf401be61809_50 (fen : Nat) :
    check_bf401be61809_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_bf401be61809_50 199999, check_bf401be61809_50 200000, check_bf401be61809_50 2000000, check_bf401be61809_50 2000001) =
    (false, true, true, false) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文
第五十一条　违反本条例第二十一条第一款规定，未在指定的地点分类投放生活垃圾的，由环境卫生主管部门批评教育、责令改正；情节严重的，对单位处以五万元以上五十万元以下罚款、对个人处以五十元以上二百元以下罚款。
违反本条例第二十一条第五款规定，将建筑装修垃圾、绿化作业垃圾投放至生活垃圾收集容器内的，由环境卫生主管部门对单位处以五百元以上五千元以下罚款、对个人处以二百元以上一千元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_bf401be61809_51 := inBand 5000000 50000000
theorem rule_bf401be61809_51 (fen : Nat) :
    check_bf401be61809_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_bf401be61809_51 4999999, check_bf401be61809_51 5000000, check_bf401be61809_51 50000000, check_bf401be61809_51 50000001) =
    (false, true, true, false) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文
第五十三条　生活垃圾收集、运输单位违反本条例第二十四条规定，有下列情形之一的，由环境卫生主管部门处以五千元以上三万元以下罚款：
（一）未保持运输工具功能完好、标识明显、外观整洁的；
（二）未及时将生活垃圾运送至集中收集设施或者符合规定的中转、处置场所的；
（三）未建立台账，记录生活垃圾来源、种类、数量、去向的。
任一情形 · 「生活垃圾收集、运输单位违反本条例第二十四条规定，有下列情形之一的，由环境卫生主管部门处以五千元以上三万元以下罚款：」
-/
def check_bf401be61809_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf401be61809_53 (x1 x2 x3 : Bool) :
    check_bf401be61809_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf401be61809_53, and_assoc]
example : (check_bf401be61809_53 false false false, check_bf401be61809_53 false false true, check_bf401be61809_53 true false false) =
    (false, true, true) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第二十五条　开展电梯维护保养业务的单位，应当依法取得相应许可，在本市设置固定的办公场所，配备相应资格作业人员，并在首次开展电梯维护保养业务前，报告市特种设备安全监督管理部门。有关信息发生变更的，应当在变更之日起十日内，报告市特种设备安全监督管理部门。
电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。鼓励电梯使用单位优先委托电梯制造单位，或者经特种设备安全监督管理部门组织第三方评估工作质量较好的依法取得相应许可的单位实施维护保养。推行公众聚集场所电梯由电梯制造单位实施维护保养。
特种设备安全监督管理部门应当加强对维护保养单位的管理和指导。
日数余量 · 「十日内」
-/
def check_e4260a4354b5_25 := remaining .day 10
theorem rule_e4260a4354b5_25 (used : Nat) :
    (∃ r : Int, check_e4260a4354b5_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e4260a4354b5_25 .day 9, check_e4260a4354b5_25 .day 10, check_e4260a4354b5_25 .day 11, check_e4260a4354b5_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第二十七条　电梯维护保养单位发现有下列情形之一的，应当告知电梯使用单位停止使用电梯，配合使用单位采取有效的安全措施，并向特种设备安全监督管理部门报告：
（一）电梯存在严重事故隐患的；
（二）使用未经检验、检测或者检验、检测不合格电梯的；
（三）使用已经报停、注销使用登记证书电梯的；
（四）违法进行电梯改造、修理的；
（五）法律、法规以及安全技术规范禁止使用的情形。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当告知电梯使用单位停止使用电梯，配合使用单位采取有效的安全措施，并向特种设备安全监督管理部门报告：」
-/
def check_e4260a4354b5_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e4260a4354b5_27 (x1 x2 x3 x4 x5 : Bool) :
    check_e4260a4354b5_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e4260a4354b5_27, and_assoc]
example : (check_e4260a4354b5_27 false false false false false, check_e4260a4354b5_27 false false false false true, check_e4260a4354b5_27 true false false false false) =
    (false, true, true) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第三十一条　电梯有下列情形之一的，电梯使用单位或者电梯所有权人可以委托电梯检验、检测机构开展安全评估，并根据评估报告确定电梯是否继续使用或者对电梯进行修理、改造或者更新：
（一）整机投入使用满十五年的；
（二）因故障导致人员死亡或者严重人身伤害的；
（三）故障频发，影响正常使用的；
（四）因人为因素造成电梯严重损坏的；
（五）因受水灾、火灾、地震、雷击等灾害影响电梯安全运行的。
电梯使用单位应当将评估结论在电梯出入口处的显著位置公示。
受委托的电梯检验、检测机构应当在安全评估工作完成后五个工作日内，向特种设备安全监督管理部门报送安全评估报告，并将安全评估报告保存至少五年。
电梯安全评估规程由市特种设备安全监督管理部门制定。
工作日数余量 · 「五个工作日内」
-/
def check_e4260a4354b5_31 := remaining .workday 5
theorem rule_e4260a4354b5_31 (used : Nat) :
    (∃ r : Int, check_e4260a4354b5_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e4260a4354b5_31 .workday 4, check_e4260a4354b5_31 .workday 5, check_e4260a4354b5_31 .workday 6, check_e4260a4354b5_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第三十八条　特种设备安全监督管理部门应当建立电梯事故公示制度。
事故调查处理结束之日起三十日内向社会公布电梯事故发生情况，内容包括事故发生主要原因，发生事故的电梯编号、时间、地点，以及对事故发生负有责任的电梯使用单位、制造单位、维护保养单位等。
日数余量 · 「三十日内」
-/
def check_e4260a4354b5_38 := remaining .day 30
theorem rule_e4260a4354b5_38 (used : Nat) :
    (∃ r : Int, check_e4260a4354b5_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e4260a4354b5_38 .day 29, check_e4260a4354b5_38 .day 30, check_e4260a4354b5_38 .day 31, check_e4260a4354b5_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第四十条　违反本条例第十三条规定，建设单位选择的乘客电梯，未配备远程监测装置，设置双回路供电或者配置应急救援备用电源，或者未对新建的公众聚集场所、住宅的乘客电梯配备视频监控设施的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e4260a4354b5_40 := inBand 2000000 10000000
theorem rule_e4260a4354b5_40 (fen : Nat) :
    check_e4260a4354b5_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e4260a4354b5_40 1999999, check_e4260a4354b5_40 2000000, check_e4260a4354b5_40 10000000, check_e4260a4354b5_40 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第四十一条　违反本条例第十七条第二款规定，受委托的单位转委托或者变相转委托电梯安装、修理、改造业务，或者违反第二十六条第一款第十项规定，电梯维护保养单位将其承揽的业务转包或者以授权、委托、挂靠等方式变相转包的，由特种设备安全监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e4260a4354b5_41 := inBand 1000000 10000000
theorem rule_e4260a4354b5_41 (fen : Nat) :
    check_e4260a4354b5_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e4260a4354b5_41 999999, check_e4260a4354b5_41 1000000, check_e4260a4354b5_41 10000000, check_e4260a4354b5_41 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第四十二条　违反本条例第二十条第六项规定，电梯使用单位未确保电梯应急照明、紧急报警、通话、视频监控等装置有效的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e4260a4354b5_42 := inBand 1000000 3000000
theorem rule_e4260a4354b5_42 (fen : Nat) :
    check_e4260a4354b5_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e4260a4354b5_42 999999, check_e4260a4354b5_42 1000000, check_e4260a4354b5_42 3000000, check_e4260a4354b5_42 3000001) =
    (false, true, true, false) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第四十三条　违反本条例第二十四条第一款第八项规定，携带电动自行车或者其蓄电池进入乘客电梯，拒不听从劝阻的，由消防救援机构处二百元以上一千元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人人身、财产损害的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e4260a4354b5_43 := inBand 20000 100000
theorem rule_e4260a4354b5_43 (fen : Nat) :
    check_e4260a4354b5_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e4260a4354b5_43 19999, check_e4260a4354b5_43 20000, check_e4260a4354b5_43 100000, check_e4260a4354b5_43 100001) =
    (false, true, true, false) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第四十四条　违反本条例第二十五条第一款规定，电梯维护保养单位未在本市设置固定的办公场所、未配备相应资格作业人员，或者违反第二十六条第一款第九项规定，采用技术手段限制电梯安全正常使用的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e4260a4354b5_44 := inBand 1000000 5000000
theorem rule_e4260a4354b5_44 (fen : Nat) :
    check_e4260a4354b5_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e4260a4354b5_44 999999, check_e4260a4354b5_44 1000000, check_e4260a4354b5_44 5000000, check_e4260a4354b5_44 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文
第九条　非法开山采石的，由自然资源和规划主管部门责令立即停止开采，没收违法所得，并处以违法所得百分之五十以下罚款，违法所得无法计算的，处以五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
超越规定的范围开山采石的，由自然资源和规划主管部门责令改正，没收违法所得，并处以违法所得百分之三十以下罚款，违法所得无法计算的，处以一万元以上三万元以下罚款；拒不改正的，依法吊销采矿许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c9844a72defe_9 := inBand 5000000 10000000
theorem rule_c9844a72defe_9 (fen : Nat) :
    check_c9844a72defe_9 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c9844a72defe_9 4999999, check_c9844a72defe_9 5000000, check_c9844a72defe_9 10000000, check_c9844a72defe_9 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文
第十条　违反本条例第七条第一项规定，开山采石企业或者宕口未在规定的期限内关闭的，由市、县级市（区）人民政府责令关闭，没收违法所得，并处以三万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第七条第二项、第三项规定，开山采石企业进行破坏性开采，或者未进行清理性开采的，由自然资源和规划主管部门责令改正，没收违法所得，并处以违法所得百分之三十以下罚款，违法所得无法计算的，处以一万元以上三万元以下罚款；拒不改正的，依法吊销采矿许可证。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_c9844a72defe_10 := inBand 3000000 5000000
theorem rule_c9844a72defe_10 (fen : Nat) :
    check_c9844a72defe_10 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_c9844a72defe_10 2999999, check_c9844a72defe_10 3000000, check_c9844a72defe_10 5000000, check_c9844a72defe_10 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文
第十七条　违反本条例第四条第一款规定，在禁止燃放烟花爆竹的区域、地点燃放烟花爆竹的，由公安机关责令停止燃放，处以一百元以上二百元以下罚款；情节严重的，处以二百元以上五百元以下罚款。
违反本条例第五条第一款规定，在重污染天气预警期间燃放烟花爆竹的，由公安机关责令停止燃放，处以二百元以上五百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_0e1e336e9ed1_17 := inBand 10000 20000
theorem rule_0e1e336e9ed1_17 (fen : Nat) :
    check_0e1e336e9ed1_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0e1e336e9ed1_17 9999, check_0e1e336e9ed1_17 10000, check_0e1e336e9ed1_17 20000, check_0e1e336e9ed1_17 20001) =
    (false, true, true, false) := by decide

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文
第十九条　违反本条例第十三条规定，在禁止燃放烟花爆竹区域内的酒店、宾馆经营者未履行告知、劝阻或者报告义务，并在其市容环境卫生责任区内发生燃放烟花爆竹行为的，由公安机关对酒店、宾馆经营者处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_0e1e336e9ed1_19 := inBand 20000 50000
theorem rule_0e1e336e9ed1_19 (fen : Nat) :
    check_0e1e336e9ed1_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_0e1e336e9ed1_19 19999, check_0e1e336e9ed1_19 20000, check_0e1e336e9ed1_19 50000, check_0e1e336e9ed1_19 50001) =
    (false, true, true, false) := by decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文
第十一条　节约用水管理机构根据本行政区域年度用水计划、行业用水定额和用水需求，核定下达计划用水单位用水计划，定期公布和考核。
计划用水单位因建设、生产、经营等需要增加用水计划的，应当向节约用水管理机构提出书面申请，节约用水管理机构应当在收到申请之日起十个工作日内予以书面答复。
具有下列情形之一的，不得增加用水计划：
（一）内部管网泄漏，未及时采取有效措施的；
（二）用水单耗、重复利用率等主要用水指标未达到行业标准的；
（三）使用国家明令淘汰的用水器具的；
（四）法律、法规规定的其他不得增加用水计划的情形。
任一情形 · 「具有下列情形之一的，不得增加用水计划：」
-/
def check_768ada05973f_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_768ada05973f_11 (x1 x2 x3 x4 : Bool) :
    check_768ada05973f_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_768ada05973f_11, and_assoc]
example : (check_768ada05973f_11 false false false false, check_768ada05973f_11 false false false true, check_768ada05973f_11 true false false false) =
    (false, true, true) := by decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文
第十四条　水行政主管部门应当建立健全用水统计制度，督促节约用水管理机构、供水企业和计划用水单位建立供水和用水数据传输系统与共享数据库。
供水企业应当在每个抄表周期结束后的五日内，向节约用水管理机构报送用水单位的实际用水量，在考核周期结束后的三十日内报送居民生活用水户阶梯式水费征收清单。
计划用水单位应当建立健全用水原始记录档案和台账，并在每季度结束后的十日内向节约用水管理机构报送上一季度的用水报表，每年一月三十一日前报送上一年度的用水情况报告。
日数余量 · 「五日内」
-/
def check_768ada05973f_14 := remaining .day 5
theorem rule_768ada05973f_14 (used : Nat) :
    (∃ r : Int, check_768ada05973f_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_768ada05973f_14 .day 4, check_768ada05973f_14 .day 5, check_768ada05973f_14 .day 6, check_768ada05973f_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文
第四十条　禁止下列危害轨道交通设施、设备安全的行为：
（一）损坏轨道、路基、高架、桥梁、车站、隧道、车辆基地、车辆、变电所、护栏护网等设施；
（二）损坏、盗用、侵入或者干扰机电设备、电缆、通信系统、信号系统、自动售检票系统、视频监控设施设备等；
（三）损坏、遮盖安全警示标志、控制保护区标志；
（四）擅自在高架、桥梁上搭设电线或者其他承力绳索，设置附着物；
（五）擅自移动、拆除、改造或者搬迁轨道交通设施；
（六）其他危害轨道交通设施、设备安全的行为。
禁止行为 · 「禁止下列危害轨道交通设施、设备安全的行为：」
-/
def check_b805f67a0e0e_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b805f67a0e0e_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b805f67a0e0e_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b805f67a0e0e_40, and_assoc]
example : (check_b805f67a0e0e_40 false false false false false false, check_b805f67a0e0e_40 false false false false false true, check_b805f67a0e0e_40 true false false false false false) =
    (false, true, true) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文
第四十一条　禁止下列危害轨道交通运营安全的行为：
（一）非法拦截列车；
（二）擅自进入轨道、隧道、高架、车辆驾驶室或者其他有禁止进入标志的区域；
（三）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用应急或者安全装置；
（四）在轨道上放置、丢弃障碍物，向列车以及其他设施投掷物品；
（五）攀爬或者翻越围墙、栏杆、闸机、安全门等；
（六）在运行的自动扶梯、自动人行道上逆行、玩耍、打闹；
（七）阻碍屏蔽门、安全门、列车车门开关或者强行上下车；
（八）在轨道交通地面线路或者高架线路两侧，修建影响司机瞭望的建筑物、设施或者种植影响司机瞭望以及可能危及轨道交通设施、设备与行车安全的植物；
（九）在地面线路或者高架线路沿线放风筝、使用飞行器等干扰供电接触网的行为；
（十）其他危害轨道交通运营安全的行为。
禁止行为 · 「禁止下列危害轨道交通运营安全的行为：」
-/
def check_b805f67a0e0e_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_b805f67a0e0e_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_b805f67a0e0e_41 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_b805f67a0e0e_41, and_assoc]
example : (check_b805f67a0e0e_41 false false false false false false false false false false, check_b805f67a0e0e_41 false false false false false false false false false true, check_b805f67a0e0e_41 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文
第五十二条　轨道交通经营单位有下列行为之一的，由交通运输主管部门责令改正，可以处以二千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款：
（一）违反本条例第十八条第三款规定，未设置控制保护区标志的；
（二）违反本条例第二十六条规定，未提供信息服务的；
（三）违反本条例第三十二条第一款规定，未向交通运输主管部门报告的；
（四）违反本条例第三十三条第一款、第二款规定，未建立投诉受理制度或者未依法处理乘客投诉的；
（五）违反本条例第三十六条第一款第四项规定，未按照要求维护、保养和定期检查轨道交通设施、设备的；
（六）违反本条例第四十五条第三款规定，停止运营未报告，或者停止运营未向社会公告的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b805f67a0e0e_52 := inBand 200000 1000000
theorem rule_b805f67a0e0e_52 (fen : Nat) :
    check_b805f67a0e0e_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b805f67a0e0e_52 199999, check_b805f67a0e0e_52 200000, check_b805f67a0e0e_52 1000000, check_b805f67a0e0e_52 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文
第五十三条　违反本条例第二十二条第三款、第四款规定，建设单位或者作业单位未制定轨道交通设施保护方案并经轨道交通经营单位同意、未落实保护措施、拒绝轨道交通经营单位进行安全监控或者对发现的问题未及时进行整改的，由住房和城乡建设主管部门责令改正，可以对建设单位或者作业单位处以二万元以上十万元以下罚款；情节严重的，处以十万元以上五十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b805f67a0e0e_53 := inBand 2000000 10000000
theorem rule_b805f67a0e0e_53 (fen : Nat) :
    check_b805f67a0e0e_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b805f67a0e0e_53 1999999, check_b805f67a0e0e_53 2000000, check_b805f67a0e0e_53 10000000, check_b805f67a0e0e_53 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文
第五十五条　违反本条例第三十条第一项、第二项或者第三项规定的，由轨道交通经营单位责令改正，可以对单位处以二百元以上一千元以下罚款，对个人处以二十元以上一百元以下罚款。
违反本条例第三十条第四项、第五项、第六项、第七项、第八项或者第九项规定的，由轨道交通经营单位责令改正，可以处以警告或者二十元以上五十元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b805f67a0e0e_55 := inBand 20000 100000
theorem rule_b805f67a0e0e_55 (fen : Nat) :
    check_b805f67a0e0e_55 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b805f67a0e0e_55 19999, check_b805f67a0e0e_55 20000, check_b805f67a0e0e_55 100000, check_b805f67a0e0e_55 100001) =
    (false, true, true, false) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第四十九条　违反本条例规定，有下列情形之一的，由公安机关交通管理部门处以五十元罚款：
（一）驾驶非机动车进入城市快速路或者禁止通行区域的；
（二）在车行道上乞讨、兜售物品、散发宣传品的；
（三）同方向直行车辆放行时，有左转延长待转区的，左转弯车辆未依次进入待转区等待的。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关交通管理部门处以五十元罚款：」
-/
def check_8c99fac24514_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8c99fac24514_49 (x1 x2 x3 : Bool) :
    check_8c99fac24514_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8c99fac24514_49, and_assoc]
example : (check_8c99fac24514_49 false false false, check_8c99fac24514_49 false false true, check_8c99fac24514_49 true false false) =
    (false, true, true) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第五十条　违反本条例规定，有下列情形之一的，由公安机关交通管理部门处以一百元罚款：
（一）汽车车窗使用镜面反光遮阳膜的；
（二）在汽车外车身放置、粘贴影响交通安全的物品的；
（三）除遇有雨雾等恶劣气象条件外，夜间有路灯照明时，汽车使用远光灯的。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关交通管理部门处以一百元罚款：」
-/
def check_8c99fac24514_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8c99fac24514_50 (x1 x2 x3 : Bool) :
    check_8c99fac24514_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8c99fac24514_50, and_assoc]
example : (check_8c99fac24514_50 false false false, check_8c99fac24514_50 false false true, check_8c99fac24514_50 true false false) =
    (false, true, true) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第五十二条　违反本条例规定，在城市快速路上，有下列行为之一的，由公安机关交通管理部门处以二百元罚款：
（一）停车、上下人员、装卸货物或者检修车辆的；
（二）驾驶非清障救援车辆拖曳故障车、事故车的；
（三）清障救援车辆在执行任务时，未按照规定使用标志灯具和危险报警闪光灯，或者未设置必要的安全警戒区的。
违反本条例规定，驾驶机动车在道路上追逐竞驶的，由公安机关交通管理部门处以五百元以上二千元以下罚款。
违反本条例规定，工程机械、单位内部使用的机具上道路行驶的，由公安机关交通管理部门责令改正，处以二百元罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8c99fac24514_52 := inBand 50000 200000
theorem rule_8c99fac24514_52 (fen : Nat) :
    check_8c99fac24514_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8c99fac24514_52 49999, check_8c99fac24514_52 50000, check_8c99fac24514_52 200000, check_8c99fac24514_52 200001) =
    (false, true, true, false) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第五十三条　使用摩托车、非机动车（经批准的人力客运三轮车除外）从事经营性客运活动的，由公安机关交通管理部门对驾驶人处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8c99fac24514_53 := inBand 20000 100000
theorem rule_8c99fac24514_53 (fen : Nat) :
    check_8c99fac24514_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8c99fac24514_53 19999, check_8c99fac24514_53 20000, check_8c99fac24514_53 100000, check_8c99fac24514_53 100001) =
    (false, true, true, false) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第五十四条　违反本条例规定，由他人替代记分的，由公安机关交通管理部门处以五百元以上二千元以下罚款；替代他人记分的，由公安机关交通管理部门处以一千元以上五千元以下罚款；介绍替代记分的，由公安机关交通管理部门处以二千元以上一万元以下罚款。替代他人记分或者介绍替代记分有违法所得的，没收违法所得。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8c99fac24514_54 := inBand 50000 200000
theorem rule_8c99fac24514_54 (fen : Nat) :
    check_8c99fac24514_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8c99fac24514_54 49999, check_8c99fac24514_54 50000, check_8c99fac24514_54 200000, check_8c99fac24514_54 200001) =
    (false, true, true, false) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文
第三十五条　违反本条例规定，客货运输、运输辅助业经营者有下列情形之一的，由道路运输管理机构责令改正，处以一千元以上三千元以下的罚款：
（一）客运车辆、危险货物运输车辆、货运出租汽车、教练车未按照规定安装监控设施、设备的；
（二）客运车辆、货运出租汽车、教练车未按照规定设置标识，或者在车厢内外喷涂、张贴、设置不符合规定的标志、标识的；
（三）客运车辆未按照规定悬挂营运标志牌的；
（四）危险货物运输车辆未按照规定设置或者悬挂标志灯、牌的。
任一情形 · 「违反本条例规定，客货运输、运输辅助业经营者有下列情形之一的，由道路运输管理机构责令改正，处以一千元以上三千元以下的罚款：」
-/
def check_03489d847355_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_03489d847355_35 (x1 x2 x3 x4 : Bool) :
    check_03489d847355_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_03489d847355_35, and_assoc]
example : (check_03489d847355_35 false false false false, check_03489d847355_35 false false false true, check_03489d847355_35 true false false false) =
    (false, true, true) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文
第三十六条　违反本条例规定，客运经营者从事包车客运活动，起始地和目的地均不在车籍所在地，或者单程包车回程载客未备案的，由道路运输管理机构责令改正，处以一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_03489d847355_36 := inBand 100000 300000
theorem rule_03489d847355_36 (fen : Nat) :
    check_03489d847355_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_03489d847355_36 99999, check_03489d847355_36 100000, check_03489d847355_36 300000, check_03489d847355_36 300001) =
    (false, true, true, false) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文
第三十七条　违反本条例规定，道路运输从业人员在考核周期内记分考核不合格的，道路运输管理机构可以根据情节轻重，依法暂扣、吊销其从业资格证件。
客货运输从业人员未携带从业资格证件的，由道路运输管理机构责令改正，处以二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_03489d847355_37 := inBand 2000 20000
theorem rule_03489d847355_37 (fen : Nat) :
    check_03489d847355_37 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_03489d847355_37 1999, check_03489d847355_37 2000, check_03489d847355_37 20000, check_03489d847355_37 20001) =
    (false, true, true, false) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文
第三十八条　违反本条例规定，有下列情形之一的，由道路运输管理机构责令改正，处以三千元以上一万元以下的罚款：
（一）机动车维修经营者擅自为车辆喷涂或者改装客运出租、货运出租、教练车标识、设备的；
（二）道路危险货物运输经营者符合危险货物运输类别、项别的许可，但使用无相应道路运输证件的车辆运输危险货物的；
（三）机动车驾驶员培训经营者、汽车租赁经营者使用无道路运输证件的车辆从事经营活动的。
违反本条例规定，机动车驾驶培训经营者、汽车租赁经营者未按照规定对车辆进行维护和检测的，处以一千元以上三千元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_03489d847355_38 := inBand 300000 1000000
theorem rule_03489d847355_38 (fen : Nat) :
    check_03489d847355_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_03489d847355_38 299999, check_03489d847355_38 300000, check_03489d847355_38 1000000, check_03489d847355_38 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文
第三十九条　违反本条例规定，机动车驾驶员培训经营者有下列情形之一的，由道路运输管理机构责令改正，处以三千元以上一万元以下的罚款；情节严重的，由道路运输管理机构责令限期整改，整改后仍不合格的，由原许可机关吊销其机动车驾驶员培训许可证件：
（一）未在核定的教学场地开展教学活动、未建立学时预约制度或者未提供计时培训计时收费、先培训后付费服务模式的；
（二）教练员未按照规定使用教练车和随车电子教学设备，或者未完成规定的培训内容和学时的。
教练员违反本条例第二十七条第二款规定的，由道路运输管理机构责令改正，处以一千元以上三千元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_03489d847355_39 := inBand 300000 1000000
theorem rule_03489d847355_39 (fen : Nat) :
    check_03489d847355_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_03489d847355_39 299999, check_03489d847355_39 300000, check_03489d847355_39 1000000, check_03489d847355_39 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文
第四十条　道路运输管理机构对客货运输、运输辅助业经营者实施监督检查时，发现经营者不符合开业条件仍从事经营活动的，应当责令限期整改；逾期不整改或者整改后仍达不到开业条件的，处以二千元以上一万元以下的罚款，并可以吊销其道路运输经营许可证件、道路运输证件。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_03489d847355_40 := inBand 200000 1000000
theorem rule_03489d847355_40 (fen : Nat) :
    check_03489d847355_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_03489d847355_40 199999, check_03489d847355_40 200000, check_03489d847355_40 1000000, check_03489d847355_40 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文
第四十一条　违反本条例规定，汽车租赁经营者非法转让、出租道路运输经营许可证件、道路运输证件的，由县级以上道路运输管理机构责令停止违法行为，收缴有关证件，处以二千元以上一万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_03489d847355_41 := inBand 200000 1000000
theorem rule_03489d847355_41 (fen : Nat) :
    check_03489d847355_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_03489d847355_41 199999, check_03489d847355_41 200000, check_03489d847355_41 1000000, check_03489d847355_41 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第二十二条　三级保护区内禁止下列行为：
（一）建设化工、制革、制药、造纸、电镀（含线路板蚀刻）、印染、酿造、冶炼、石油炼制、化学品贮存和危险废物贮存、处置、利用项目；
（二）在距离二级保护区一千米内增设排污口；
（三）在保护区内水体中清洗装贮油类或者有毒有害污染物的车辆、容器、船舶和非道路移动机械；
（四）法律、法规禁止的其他行为。
禁止行为 · 「三级保护区内禁止下列行为：」
-/
def check_82c769c05924_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_82c769c05924_22 (x1 x2 x3 x4 : Bool) :
    check_82c769c05924_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_82c769c05924_22, and_assoc]
example : (check_82c769c05924_22 false false false false, check_82c769c05924_22 false false false true, check_82c769c05924_22 true false false false) =
    (false, true, true) := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第三十四条　违反本条例第二十二条第三项规定，在保护区内水体中清洗装贮油类或者有毒有害污染物的非道路移动机械的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_82c769c05924_34 := inBand 2000000 20000000
theorem rule_82c769c05924_34 (fen : Nat) :
    check_82c769c05924_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_82c769c05924_34 1999999, check_82c769c05924_34 2000000, check_82c769c05924_34 20000000, check_82c769c05924_34 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
