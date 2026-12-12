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

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文
第三十三条　市人民代表大会及其常务委员会表决通过的地方性法规，应当自通过之日起三十日内由常务委员会报请省人民代表大会常务委员会批准，未经批准，不得施行。
日数余量 · 「自通过之日起三十日内」
-/
def check_5754e60f6ea6_33 := remaining .day 30
theorem rule_5754e60f6ea6_33 (used : Nat) :
    (∃ r : Int, check_5754e60f6ea6_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5754e60f6ea6_33 .day 29, check_5754e60f6ea6_33 .day 30, check_5754e60f6ea6_33 .day 31, check_5754e60f6ea6_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文
第三十四条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由市人民代表大会常务委员会发布公告予以公布，并在《常德日报》上刊登公告和地方性法规全文。公告中应当载明该地方性法规的制定机关、通过和施行日期，并注明批准机关和批准时间。
地方性法规公布后，应当在《常德市人民代表大会常务委员会公报》和常德人大网上全文刊登。在公报上刊登的地方性法规文本为标准文本。地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由常务委员会发布公告予以公布。
地方性法规发布公告予以公布之日起十五日内，常务委员会应当将有关地方性法规标准文本和公告内容书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_5754e60f6ea6_34 := remaining .day 30
theorem rule_5754e60f6ea6_34 (used : Nat) :
    (∃ r : Int, check_5754e60f6ea6_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5754e60f6ea6_34 .day 29, check_5754e60f6ea6_34 .day 30, check_5754e60f6ea6_34 .day 31, check_5754e60f6ea6_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文
第三十八条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过后，由常务委员会发布公告予以公布，并自通过之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自通过之日起三十日内」
-/
def check_5754e60f6ea6_38 := remaining .day 30
theorem rule_5754e60f6ea6_38 (used : Nat) :
    (∃ r : Int, check_5754e60f6ea6_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5754e60f6ea6_38 .day 29, check_5754e60f6ea6_38 .day 30, check_5754e60f6ea6_38 .day 31, check_5754e60f6ea6_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文
第五十条　新制定的地方性法规通过后，法规实施机关应当制定法规实施工作方案，保障法规全面、正确、有效实施。
地方性法规要求法规实施机关对专门事项作出配套规定的，法规实施机关应当自该法规实施之日起一年内作出规定，并报常务委员会备案。未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
新制定的地方性法规实施满二年的，法规实施机关应当自期满之日起六十日内向常务委员会报告法规实施情况。
日数余量 · 「自期满之日起六十日内」
-/
def check_5754e60f6ea6_50 := remaining .day 60
theorem rule_5754e60f6ea6_50 (used : Nat) :
    (∃ r : Int, check_5754e60f6ea6_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5754e60f6ea6_50 .day 59, check_5754e60f6ea6_50 .day 60, check_5754e60f6ea6_50 .day 61, check_5754e60f6ea6_50 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文
第三条　物业管理委员会组成人员应当包括居（村）民委员会工作人员、业主代表等，成员总数为五至十三人的单数，其中业主代表不得少于成员总数的二分之一。物业管理委员会主任应当由居（村）民委员会工作人员担任。
物业管理委员会中的单位代表人选由单位推荐产生。业主代表人选由街道办事处、乡镇人民政府通过听取业主意见、召开座谈会等方式，在自愿参加的业主中推荐产生。鼓励业主中的党员在物业管理委员会中担任职务。
物业管理委员会自业主委员会产生之日起自动解散，任期一般不超过二年。期满仍未推动成立业主大会并选举产生业主委员会的，街道办事处、乡镇人民政府应当在三十日内重新组建物业管理委员会。
街道办事处、乡镇人民政府应当加强对物业管理委员会的监督，组织业主进行定期评议。评议不合格的，应当及时重新组建或者更换相关成员。
日数余量 · 「三十日内」
-/
def check_205aa8142ac2_3 := remaining .day 30
theorem rule_205aa8142ac2_3 (used : Nat) :
    (∃ r : Int, check_205aa8142ac2_3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_205aa8142ac2_3 .day 29, check_205aa8142ac2_3 .day 30, check_205aa8142ac2_3 .day 31, check_205aa8142ac2_3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文
第十一条　物业服务企业不得有下列行为：
（一）未按照法律、法规规定公示公开、更新相关信息的；
（二）物业服务合同终止后，拒绝办理移交手续，或者拒绝退出物业服务区域的；
（三）采取停止供水、供电、供气、供热以及停运电梯、限制业主或者业主车辆进出小区等方式催缴物业服务费的；
（四）违反法律、法规规定或者侵害业主合法权益的其他行为。
物业服务企业有前款第一项、第二项、第三项情形的，由住房和城乡建设部门责令其限期改正；逾期不改正的，由城市管理部门予以通报，并处罚款。其中，违反前款第一项规定的，处一千元以上五千元以下罚款；违反前款第二项规定的，处一万元以上十万元以下罚款；违反前款第三项规定的，处二千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_205aa8142ac2_11 := inBand 100000 500000
theorem rule_205aa8142ac2_11 (fen : Nat) :
    check_205aa8142ac2_11 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_205aa8142ac2_11 99999, check_205aa8142ac2_11 100000, check_205aa8142ac2_11 500000, check_205aa8142ac2_11 500001) =
    (false, true, true, false) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第六条　幼犬出生三个月后的三十日内，养犬人、犬只经营者应当为犬只接种狂犬病疫苗。首次免疫接种后，应当按照疫苗注明的免疫有效期定期加强免疫。
犬只免疫接种机构应当如实记录包括疫苗品种、接种日期、免疫有效期、接种人员等免疫接种信息，发放犬只免疫证明，将免疫接种信息及时报送公安机关、农业农村部门，并于犬只免疫有效期满十五日前，提示养犬人、犬只经营者及时为犬只加强接种狂犬病疫苗。
日数余量 · 「三十日内」
-/
def check_eb20ec0ccf3c_6 := remaining .day 30
theorem rule_eb20ec0ccf3c_6 (used : Nat) :
    (∃ r : Int, check_eb20ec0ccf3c_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eb20ec0ccf3c_6 .day 29, check_eb20ec0ccf3c_6 .day 30, check_eb20ec0ccf3c_6 .day 31, check_eb20ec0ccf3c_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第八条　严格管理区内饲养犬只的，应当向公安机关申请办理养犬许可登记。申请办理养犬许可登记，应当具备下列条件：
（一）申请人具有完全民事行为能力；
（二）持有有效的犬只免疫证明；
（三）饲养品种、数量符合本条例要求；
（四）申请人在严格管理区有住所；
（五）法律、法规规定的其他条件。
全部条件 · 「申请办理养犬许可登记，应当具备下列条件：」
-/
def check_eb20ec0ccf3c_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_eb20ec0ccf3c_8 (x1 x2 x3 x4 x5 : Bool) :
    check_eb20ec0ccf3c_8 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_eb20ec0ccf3c_8, and_assoc]
example : (check_eb20ec0ccf3c_8 true true true true true, check_eb20ec0ccf3c_8 true true true true false, check_eb20ec0ccf3c_8 false true true true true) =
    (true, false, false) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第九条　养犬人申请养犬许可登记，应当登录公安机关养犬管理平台，上传相关信息。符合条件的，公安机关予以许可登记，发放养犬许可登记证和犬牌，植入电子芯片或者录入生物识别信息；不符合条件的，不予许可登记并说明理由，告知养犬人自行处置犬只或者送交犬只收容救助场所。
养犬许可登记信息变更的，养犬人应当在十五日内依法向公安机关申请变更登记。
犬牌遗失、损毁的，养犬人应当及时向原登记机关申请补发。
犬只免疫有效期满未接种的，由公安机关注销养犬许可登记。
日数余量 · 「十五日内」
-/
def check_eb20ec0ccf3c_9 := remaining .day 15
theorem rule_eb20ec0ccf3c_9 (used : Nat) :
    (∃ r : Int, check_eb20ec0ccf3c_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eb20ec0ccf3c_9 .day 14, check_eb20ec0ccf3c_9 .day 15, check_eb20ec0ccf3c_9 .day 16, check_eb20ec0ccf3c_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第十一条　养犬人饲养犬只，不得有下列行为：
（一）放任犬只影响交通安全和交通秩序；
（二）放任犬只损毁公共设施、破坏市容环境卫生；
（三）占用楼道等住宅公共区域饲养犬只；
（四）遗弃、虐待犬只；
（五）法律、法规、规章规定的其他禁止行为。
禁止行为 · 「养犬人饲养犬只，不得有下列行为：」
-/
def check_eb20ec0ccf3c_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eb20ec0ccf3c_11 (x1 x2 x3 x4 x5 : Bool) :
    check_eb20ec0ccf3c_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eb20ec0ccf3c_11, and_assoc]
example : (check_eb20ec0ccf3c_11 false false false false false, check_eb20ec0ccf3c_11 false false false false true, check_eb20ec0ccf3c_11 true false false false false) =
    (false, true, true) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第十六条　违反本条例规定，未经公安机关许可登记在严格管理区饲养犬只的，由公安机关责令限期改正，给予警告；逾期不改正的，没收犬只，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eb20ec0ccf3c_16 := inBand 50000 200000
theorem rule_eb20ec0ccf3c_16 (fen : Nat) :
    check_eb20ec0ccf3c_16 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eb20ec0ccf3c_16 49999, check_eb20ec0ccf3c_16 50000, check_eb20ec0ccf3c_16 200000, check_eb20ec0ccf3c_16 200001) =
    (false, true, true, false) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第二十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_eb20ec0ccf3c_22 := reached 20220101
theorem rule_eb20ec0ccf3c_22 (d : Nat) (h : check_eb20ec0ccf3c_22 d) (later : Nat) (le : d ≤ later) :
    check_eb20ec0ccf3c_22 later := reached_later h le
example : ¬ check_eb20ec0ccf3c_22 20211231 ∧ check_eb20ec0ccf3c_22 20220101 := by
  unfold check_eb20ec0ccf3c_22 reached
  decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文
第九条　编制村庄规划应当充分尊重村民意愿。村庄规划在报送上一级人民政府审批前，应当召开村民会议或者村民代表会议，并经到会人员的过半数同意。其中，村民会议应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加；村民代表会议应当有三分之二以上的组成人员参加。
经批准的村庄规划应当自批准之日起二十个工作日内由乡镇人民政府公开。村民委员会应当对已经公开的村庄规划予以公示。
工作日数余量 · 「自批准之日起二十个工作日内」
-/
def check_b4cd5f3e43f3_9 := remaining .workday 20
theorem rule_b4cd5f3e43f3_9 (used : Nat) :
    (∃ r : Int, check_b4cd5f3e43f3_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_b4cd5f3e43f3_9 .workday 19, check_b4cd5f3e43f3_9 .workday 20, check_b4cd5f3e43f3_9 .workday 21, check_b4cd5f3e43f3_9 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文
第十五条　农村村民申请建设住房有下列情形之一的，不得批准：
（一）不符合村庄规划的；
（二）不符合一户一宅规定的；
（三）原住房被征收，已得到安置、补偿的；
（四）申请的宅基地权属有争议的；
（五）法律、法规、规章规定不予批准的其他情形。
任一情形 · 「农村村民申请建设住房有下列情形之一的，不得批准：」
-/
def check_b4cd5f3e43f3_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b4cd5f3e43f3_15 (x1 x2 x3 x4 x5 : Bool) :
    check_b4cd5f3e43f3_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b4cd5f3e43f3_15, and_assoc]
example : (check_b4cd5f3e43f3_15 false false false false false, check_b4cd5f3e43f3_15 false false false false true, check_b4cd5f3e43f3_15 true false false false false) =
    (false, true, true) := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文
第二十二条　农村村民住房建设施工前，应当向乡镇人民政府提出现场定位放线申请。乡镇人民政府应当自收到申请之日起五个工作日内，按照农村宅基地批准书和乡村建设规划许可证要求，组织现场定位放线，核定用地位置和面积。
未经定位放线的，不得开工建设。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_b4cd5f3e43f3_22 := remaining .workday 5
theorem rule_b4cd5f3e43f3_22 (used : Nat) :
    (∃ r : Int, check_b4cd5f3e43f3_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b4cd5f3e43f3_22 .workday 4, check_b4cd5f3e43f3_22 .workday 5, check_b4cd5f3e43f3_22 .workday 6, check_b4cd5f3e43f3_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文
第三十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_b4cd5f3e43f3_37 := reached 20210101
theorem rule_b4cd5f3e43f3_37 (d : Nat) (h : check_b4cd5f3e43f3_37 d) (later : Nat) (le : d ≤ later) :
    check_b4cd5f3e43f3_37 later := reached_later h le
example : ¬ check_b4cd5f3e43f3_37 20201231 ∧ check_b4cd5f3e43f3_37 20210101 := by
  unfold check_b4cd5f3e43f3_37 reached
  decide

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文
第二十七条　在城市蓝线范围内，违反本条例规定，露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。从事水上餐饮经营活动的，由生态环境部门会同水行政、交通运输、市场监督管理部门责令停业；拒不停业的，没收餐饮经营设施工具，可以并处二万元以上十万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_9be2a5f6bec0_27 := inBand 50000 500000
theorem rule_9be2a5f6bec0_27 (fen : Nat) :
    check_9be2a5f6bec0_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9be2a5f6bec0_27 49999, check_9be2a5f6bec0_27 50000, check_9be2a5f6bec0_27 500000, check_9be2a5f6bec0_27 500001) =
    (false, true, true, false) := by decide

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文
第二十八条　在城市蓝线范围内，违反本条例规定，养殖珍珠，从事网箱、投饵、施肥等养殖经营活动的，由农业农村部门责令停止违法行为、采取补救措施；造成水体污染的，由生态环境部门处五百元以上五千元以下的罚款；情节较重的，处五千元以上五万元以下的罚款。
在城市蓝线范围内的饮用水水源保护区从事前款规定的活动的，由生态环境部门按照《中华人民共和国生态环境法典》等有关法律法规进行处罚。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_9be2a5f6bec0_28 := inBand 50000 500000
theorem rule_9be2a5f6bec0_28 (fen : Nat) :
    check_9be2a5f6bec0_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9be2a5f6bec0_28 49999, check_9be2a5f6bec0_28 50000, check_9be2a5f6bec0_28 500000, check_9be2a5f6bec0_28 500001) =
    (false, true, true, false) := by decide

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
原文
第十条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_7474dc42e152_10 := reached 20231101
theorem rule_7474dc42e152_10 (d : Nat) (h : check_7474dc42e152_10 d) (later : Nat) (le : d ≤ later) :
    check_7474dc42e152_10 later := reached_later h le
example : ¬ check_7474dc42e152_10 20231031 ∧ check_7474dc42e152_10 20231101 := by
  unfold check_7474dc42e152_10 reached
  decide

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文
第十八条　负有文明行为促进管理职责的单位及其工作人员有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予处分：
（一）对有关设施、场所疏于规划、建设、管理和维护，致使供给严重不足、设施严重残缺或者丧失功能的；
（二）未依法实施监督管理的；
（三）推进本辖区、本行业、本单位文明行为促进工作明显不力的；
（四）其他不履行或者不正确履行职责的行为。
任一情形 · 「负有文明行为促进管理职责的单位及其工作人员有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予处分：」
-/
def check_4abf8979d4ce_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4abf8979d4ce_18 (x1 x2 x3 x4 : Bool) :
    check_4abf8979d4ce_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4abf8979d4ce_18, and_assoc]
example : (check_4abf8979d4ce_18 false false false false, check_4abf8979d4ce_18 false false false true, check_4abf8979d4ce_18 true false false false) =
    (false, true, true) := by decide

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文
第十九条　违反本条例第十条第二款规定，餐饮服务经营者未配备公筷公勺的，或者违反第三款规定，直接与食品接触的餐饮服务人员未按规定佩戴口罩、手套的，由市场监督管理部门责令改正；拒不改正的，对个体餐饮服务经营者处二百元以上一千元以下罚款，对餐饮服务类法人或者其他组织的经营者处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_4abf8979d4ce_19 := inBand 20000 100000
theorem rule_4abf8979d4ce_19 (fen : Nat) :
    check_4abf8979d4ce_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4abf8979d4ce_19 19999, check_4abf8979d4ce_19 20000, check_4abf8979d4ce_19 100000, check_4abf8979d4ce_19 100001) =
    (false, true, true, false) := by decide

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文
第二十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_4abf8979d4ce_25 := reached 20220101
theorem rule_4abf8979d4ce_25 (d : Nat) (h : check_4abf8979d4ce_25 d) (later : Nat) (le : d ≤ later) :
    check_4abf8979d4ce_25 later := reached_later h le
example : ¬ check_4abf8979d4ce_25 20211231 ∧ check_4abf8979d4ce_25 20220101 := by
  unfold check_4abf8979d4ce_25 reached
  decide

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文
第三十条　违反本条例第十五条规定未分类投放生活垃圾的，由城市管理部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_b9067eec8956_30 := inBand 5000000 50000000
theorem rule_b9067eec8956_30 (fen : Nat) :
    check_b9067eec8956_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b9067eec8956_30 4999999, check_b9067eec8956_30 5000000, check_b9067eec8956_30 50000000, check_b9067eec8956_30 50000001) =
    (false, true, true, false) := by decide

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文
第十九条　违反本条例规定，有下列情形之一的，对主管人员和直接责任人员，依法给予处分：
（一）未按照规定设置界标和保护设施的；
（二）未履行河（湖）长管理责任，造成环境污染事故的；
（三）未依法履行监督管理责任，造成环境污染事故的；
（四）侵占、挪用保护资金的；
（五）其他玩忽职守、徇私舞弊、滥用职权的。
任一情形 · 「违反本条例规定，有下列情形之一的，对主管人员和直接责任人员，依法给予处分：」
-/
def check_721238442bfd_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_721238442bfd_19 (x1 x2 x3 x4 x5 : Bool) :
    check_721238442bfd_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_721238442bfd_19, and_assoc]
example : (check_721238442bfd_19 false false false false false, check_721238442bfd_19 false false false false true, check_721238442bfd_19 true false false false false) =
    (false, true, true) := by decide

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文
第五条　饮用水水源二级保护区内禁止下列行为：
（一）经营餐饮业；
（二）网箱、拦网养殖；
（三）法律、法规、规章禁止的其他行为。
禁止行为 · 「饮用水水源二级保护区内禁止下列行为：」
-/
def check_e5d9c831fa02_5 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e5d9c831fa02_5 (x1 x2 x3 : Bool) :
    check_e5d9c831fa02_5 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e5d9c831fa02_5, and_assoc]
example : (check_e5d9c831fa02_5 false false false, check_e5d9c831fa02_5 false false true, check_e5d9c831fa02_5 true false false) =
    (false, true, true) := by decide

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文
第六条　饮用水水源一级保护区内，除第五条规定的禁止行为外，还禁止下列行为：
（一）停泊与保护水源无关的船舶；
（二）旅游、游泳、垂钓；
（三）清洗车辆、洗涤衣物；
（四）法律、法规、规章禁止的其他行为。
禁止行为 · 「饮用水水源一级保护区内，除第五条规定的禁止行为外，还禁止下列行为：」
-/
def check_e5d9c831fa02_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e5d9c831fa02_6 (x1 x2 x3 x4 : Bool) :
    check_e5d9c831fa02_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e5d9c831fa02_6, and_assoc]
example : (check_e5d9c831fa02_6 false false false false, check_e5d9c831fa02_6 false false false true, check_e5d9c831fa02_6 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
