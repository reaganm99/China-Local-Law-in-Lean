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

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文
第八条　本市推行企业开办全程网上办理。申请人可以通过“企业开办一窗通”网上服务平台申办营业执照、印章刻制、涉税办理、医保登记、社保登记、住房公积金登记、银行预约开户等业务。企业开办申请网上办理的，全部业务应当在一个工作日内办结。
市、县（区）人民政府应当建立市场主体迁移服务协调机制，简化市场主体跨区域迁移的涉税、涉费等事项办理程序，不得对市场主体跨区域经营或者迁移设置障碍。
工作日数余量 · 「一个工作日内」
-/
def check_23826127f011_8 := remaining .workday 1
theorem rule_23826127f011_8 (used : Nat) :
    (∃ r : Int, check_23826127f011_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_23826127f011_8 .workday 0, check_23826127f011_8 .workday 1, check_23826127f011_8 .workday 2, check_23826127f011_8 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文
第四十五条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_23826127f011_45 := reached 20251101
theorem rule_23826127f011_45 (d : Nat) (h : check_23826127f011_45 d) (later : Nat) (le : d ≤ later) :
    check_23826127f011_45 later := reached_later h le
example : ¬ check_23826127f011_45 20251031 ∧ check_23826127f011_45 20251101 := by
  unfold check_23826127f011_45 reached
  decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文
第五十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_0bd4a23a317b_57 := reached 20260101
theorem rule_0bd4a23a317b_57 (d : Nat) (h : check_0bd4a23a317b_57 d) (later : Nat) (le : d ≤ later) :
    check_0bd4a23a317b_57 later := reached_later h le
example : ¬ check_0bd4a23a317b_57 20251231 ∧ check_0bd4a23a317b_57 20260101 := by
  unfold check_0bd4a23a317b_57 reached
  decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第七条　养犬人应当依法养犬、文明养犬，不得损害社会公共利益和他人的合法权益。
任何单位和个人对于违反本条例的行为，有权进行监督、举报和投诉。
养犬管理相关职能部门应当公布受理举报、投诉的电话、信箱、电子邮箱，接到举报、投诉后应当登记，及时处理，并在十个工作日内将处理情况告知举报人、投诉人。
工作日数余量 · 「十个工作日内」
-/
def check_9ef7b94ca5c5_7 := remaining .workday 10
theorem rule_9ef7b94ca5c5_7 (used : Nat) :
    (∃ r : Int, check_9ef7b94ca5c5_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9ef7b94ca5c5_7 .workday 9, check_9ef7b94ca5c5_7 .workday 10, check_9ef7b94ca5c5_7 .workday 11, check_9ef7b94ca5c5_7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第十条　养犬实行狂犬病免疫制度。养犬人应当在犬只出生满三个月后十五日内或者免疫间隔期满前，将犬只送至畜牧兽医主管部门公布的犬只免疫网点接受狂犬病免疫接种。
日数余量 · 「十五日内」
-/
def check_9ef7b94ca5c5_10 := remaining .day 15
theorem rule_9ef7b94ca5c5_10 (used : Nat) :
    (∃ r : Int, check_9ef7b94ca5c5_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9ef7b94ca5c5_10 .day 14, check_9ef7b94ca5c5_10 .day 15, check_9ef7b94ca5c5_10 .day 16, check_9ef7b94ca5c5_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第十五条　公安机关或者其委托的其他行政机关受理养犬人申请，经审查合格的，予以登记，并发放养犬登记证和电子标识牌;对审查不合格的，不予登记，书面说明理由，并告知申请人十日内将犬只自行处置或者送到犬只收容救助留检场所。
养犬登记证、电子标识牌毁损、遗失的，养犬人应当在十五日内补办。
禁止伪造、涂改、冒用、转让、买卖养犬登记证件、标识。
日数余量 · 「十五日内」
-/
def check_9ef7b94ca5c5_15 := remaining .day 15
theorem rule_9ef7b94ca5c5_15 (used : Nat) :
    (∃ r : Int, check_9ef7b94ca5c5_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9ef7b94ca5c5_15 .day 14, check_9ef7b94ca5c5_15 .day 15, check_9ef7b94ca5c5_15 .day 16, check_9ef7b94ca5c5_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第十七条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，持养犬登记证及相关材料向公安机关或者其委托的其他行政机关申请办理变更或者注销登记:
（一）养犬地、养犬人变更的;
（二）犬只死亡、失踪的;
（三）放弃饲养并将犬只送交犬只收容救助留检场所或者重点管理区外饲养的。
养犬人未按照规定办理注销登记或者登记期满未按照规定签注的，由原登记机关注销养犬登记证。
日数余量 · 「自相关事项发生之日起十五日内」
-/
def check_9ef7b94ca5c5_17 := remaining .day 15
theorem rule_9ef7b94ca5c5_17 (used : Nat) :
    (∃ r : Int, check_9ef7b94ca5c5_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9ef7b94ca5c5_17 .day 14, check_9ef7b94ca5c5_17 .day 15, check_9ef7b94ca5c5_17 .day 16, check_9ef7b94ca5c5_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第十八条　养犬应当遵守下列规定:
（一）重点管理区内，个人饲养的犬只应当在住所内饲养，不得侵占楼道、绿地等住宅小区物业共用部位；单位饲养的犬只应当圈养或者拴养。一般管理区内，烈性犬、大型犬应当圈养或者拴养。
（二）犬只吠叫干扰他人正常生活时，应当采取使用止吠器等有效措施即时制止。
（三）不得虐待、遗弃犬只。养犬人放弃饲养的，应当自行处置或者将犬只送到收容救助留检场所；犬只繁殖的新生幼犬，养犬人应当在六十日内自行处置或者将犬只送到收容救助留检场所。
（四）不得组织、参与斗犬活动。
（五）不得放任、驱使犬只恐吓、伤害他人。
（六）法律、法规的其他规定。
日数余量 · 「六十日内」
-/
def check_9ef7b94ca5c5_18 := remaining .day 60
theorem rule_9ef7b94ca5c5_18 (used : Nat) :
    (∃ r : Int, check_9ef7b94ca5c5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_9ef7b94ca5c5_18 .day 59, check_9ef7b94ca5c5_18 .day 60, check_9ef7b94ca5c5_18 .day 61, check_9ef7b94ca5c5_18 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第三十四条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理:
（一）在本条例第二十一条第一款第一项至五项所列区域饲养犬只或者携犬进入的，责令改正或者限期改正;拒不改正或者逾期未改正的，没收犬只，并处每只五百元罚款。
（二）在重点管理区未经登记饲养犬只的，责令限期改正;逾期未改正的，没收犬只，并处每只二百元罚款。
（三）在重点管理区饲养、繁殖、经营烈性犬和列入禁养名录的大型犬的，责令限期改正，处每只一千元罚款;逾期未改正的，没收犬只。
（四）在重点管理区放任犬只自行出户的，责令改正，处每只二百元罚款。
（五）在一般管理区对烈性犬、大型犬不进行圈养或者拴养的，责令改正，处每只五百元罚款。
（六）虐待犬只情节严重的，没收犬只，并处二百元以上五百元以下罚款;遗弃犬只的，处五百元罚款。
（七）在重点管理区携犬出户未佩戴电子标识牌，未用犬绳(链)牵引，进入电梯间未采取预防犬只伤人措施的，责令改正;拒不改正的，可以扣押犬只，处五十元罚款。
犬吠干扰他人正常生活、放任犬只恐吓他人或者驱使犬只伤害他人的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚;犬只对他人造成损害的，养犬人应当依法承担相应的民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9ef7b94ca5c5_34 := inBand 20000 50000
theorem rule_9ef7b94ca5c5_34 (fen : Nat) :
    check_9ef7b94ca5c5_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9ef7b94ca5c5_34 19999, check_9ef7b94ca5c5_34 20000, check_9ef7b94ca5c5_34 50000, check_9ef7b94ca5c5_34 50001) =
    (false, true, true, false) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第三十五条　违反本条例规定，有下列行为之一的，由城市管理行政执法机关按照下列规定处理:
（一）侵占楼道、绿地等住宅小区物业共用部位养犬的，给予警告，责令限期改正;逾期未改正的，处五百元以上二千元以下罚款。
（二）携犬出户不即时清理犬粪的，责令改正，处十元以上五十元以下罚款。
（三）在本条例第二十一条第一款第六项所列区域饲养犬只或者携犬进入的，责令改正或者限期改正;拒不改正或者逾期未改正的，没收犬只，并处每只五百元罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9ef7b94ca5c5_35 := inBand 50000 200000
theorem rule_9ef7b94ca5c5_35 (fen : Nat) :
    check_9ef7b94ca5c5_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9ef7b94ca5c5_35 49999, check_9ef7b94ca5c5_35 50000, check_9ef7b94ca5c5_35 200000, check_9ef7b94ca5c5_35 200001) =
    (false, true, true, false) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第三十六条　违反本条例规定，从事犬只经营、诊疗活动的单位和个人未依法做好免疫、消毒等动物疫病防治工作的，由动物卫生监督机构责令改正，给予警告;拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9ef7b94ca5c5_36 := inBand 50000 100000
theorem rule_9ef7b94ca5c5_36 (fen : Nat) :
    check_9ef7b94ca5c5_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9ef7b94ca5c5_36 49999, check_9ef7b94ca5c5_36 50000, check_9ef7b94ca5c5_36 100000, check_9ef7b94ca5c5_36 100001) =
    (false, true, true, false) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第四十二条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_9ef7b94ca5c5_42 := reached 20180501
theorem rule_9ef7b94ca5c5_42 (d : Nat) (h : check_9ef7b94ca5c5_42 d) (later : Nat) (le : d ≤ later) :
    check_9ef7b94ca5c5_42 later := reached_later h le
example : ¬ check_9ef7b94ca5c5_42 20180430 ∧ check_9ef7b94ca5c5_42 20180501 := by
  unfold check_9ef7b94ca5c5_42 reached
  decide

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文
第三十六条　违反本条例第十八条第三款规定，企业事业单位无许可证从事收集、贮存、利用、处置危险废物经营活动的，由生态环境主管部门责令改正，没收违法所得，对收集、贮存危险废物经营活动并处二十万元以上一百万元以下的罚款，对利用、处置危险废物经营活动并处一百万元以上五百万元以下的罚款，报经有批准权的人民政府批准，责令停业、关闭；对法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员，处十万元以上一百万元以下的罚款。
企业事业单位未按照许可证规定从事收集、贮存、利用、处置危险废物经营活动的，由生态环境主管部门责令改正，没收违法所得，限制生产、停产整治，对收集、贮存危险废物经营活动并处十万元以上五十万元以下的罚款，对利用、处置危险废物经营活动并处五十万元以上二百万元以下的罚款；对法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员，处五万元以上五十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭，由发证机关吊销许可证。
其他生产经营者有前两款违法情形的，由生态环境主管部门责令改正，没收违法所得，并处二万元以上十万元以下的罚款；情节严重的，并处十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_5c5dc70739f4_36 := inBand 20000000 100000000
theorem rule_5c5dc70739f4_36 (fen : Nat) :
    check_5c5dc70739f4_36 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_5c5dc70739f4_36 19999999, check_5c5dc70739f4_36 20000000, check_5c5dc70739f4_36 100000000, check_5c5dc70739f4_36 100000001) =
    (false, true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第十六条　城乡规划报送审批前，规划组织编制机关应当将城乡规划草案予以公告，并采取论证会、听证会等方式征求专家和公众的意见。公告时间不得少于三十日。公告的场所和时间应当提前三日在政府网站、报纸等媒体发布。
规划组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
规划组织编制机关应当在城乡规划获得批准后三十日内，向社会公布规划的主要内容和图纸。
日数余量 · 「三十日内」
-/
def check_4a91a1a6dd0d_16 := remaining .day 30
theorem rule_4a91a1a6dd0d_16 (used : Nat) :
    (∃ r : Int, check_4a91a1a6dd0d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4a91a1a6dd0d_16 .day 29, check_4a91a1a6dd0d_16 .day 30, check_4a91a1a6dd0d_16 .day 31, check_4a91a1a6dd0d_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第三十六条　城乡规划主管部门在作出建设项目规划许可决定前，应当在规划展示场所和部门网站或者建设工程现场，对拟作出的规划许可有关内容进行公告。公告时间不得少于七日。
城乡规划主管部门应当自作出规划许可决定之日起十五日内，将许可有关内容在规划展示场所和部门网站进行公布。
建设工程开工前，建设单位或者个人应当按照要求在建设工程现场设置建设工程规划公示牌，公开规划许可有关内容，并在建设工程竣工验收前，保持公示牌及其内容的完整。但村民住宅和法律、法规规定不需要公布的建设项目除外。
日数余量 · 「自作出规划许可决定之日起十五日内」
-/
def check_4a91a1a6dd0d_36 := remaining .day 15
theorem rule_4a91a1a6dd0d_36 (used : Nat) :
    (∃ r : Int, check_4a91a1a6dd0d_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4a91a1a6dd0d_36 .day 14, check_4a91a1a6dd0d_36 .day 15, check_4a91a1a6dd0d_36 .day 16, check_4a91a1a6dd0d_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第四十九条　建设单位或者个人违反本条例第三十一条第二款规定，管线、地下工程覆土前未进行竣工测量的，由城乡规划主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4a91a1a6dd0d_49 := inBand 5000000 10000000
theorem rule_4a91a1a6dd0d_49 (fen : Nat) :
    check_4a91a1a6dd0d_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4a91a1a6dd0d_49 4999999, check_4a91a1a6dd0d_49 5000000, check_4a91a1a6dd0d_49 10000000, check_4a91a1a6dd0d_49 10000001) =
    (false, true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第五十条　建设单位或者个人出租、转让、抵押临时建设的，由城市管理执法部门责令停止违法行为，限期改正；逾期不改正的，按建筑面积处以每平方米四百元以上五百元以下罚款。
罚款区间 · 「四百元以上五百元以下罚款」
-/
def check_4a91a1a6dd0d_50 := inBand 40000 50000
theorem rule_4a91a1a6dd0d_50 (fen : Nat) :
    check_4a91a1a6dd0d_50 fen = true ↔ 40000 ≤ fen ∧ fen - 40000 ≤ 10000 :=
  offset_iff 40000 50000 fen (by decide)
example : (check_4a91a1a6dd0d_50 39999, check_4a91a1a6dd0d_50 40000, check_4a91a1a6dd0d_50 50000, check_4a91a1a6dd0d_50 50001) =
    (false, true, true, false) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第十三条　 
新建住宅小区内供水设施设备的建设按照《山东省物业管理条例》的规定执行。城市供水行政主管部门应当按照国家、省有关要求，对新建住宅小区内供水设施设备的建设提出技术要求，并对施工过程进行监督。城市供水专业经营单位应当及时开展供水设施隐蔽前、水压试验时等主要阶段的检查验收。
住宅项目竣工后，建设单位在组织综合验收时，应当通知城市供水专业经营单位参加。综合验收合格之日起三十日内，建设单位应当与城市供水专业经营单位办理供水设施设备接收管理手续。
日数余量 · 「三十日内」
-/
def check_b2664fadfd5f_13 := remaining .day 30
theorem rule_b2664fadfd5f_13 (used : Nat) :
    (∃ r : Int, check_b2664fadfd5f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b2664fadfd5f_13 .day 29, check_b2664fadfd5f_13 .day 30, check_b2664fadfd5f_13 .day 31, check_b2664fadfd5f_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第二十条　禁止下列损害城市供水设施、危害城市供水安全的行为：
（一）在城市公共供水设施安全保护范围内，从事开挖、取土和修建建筑物、构筑物等活动；
（二）在城市供水设施安全保护范围内，进行爆破作业、存放易燃易爆物品、倾倒腐蚀性及有毒有害物质；
（三）在城市供水设施安全保护范围内，建设化粪池或者污水井（池）等；
（四）将输送不同水质的管网与饮用水供水管网系统直接连接；
（五）将产生或者使用有毒有害物质的生产用水管网与城市公共供水管网系统直接连接；
（六）擅自拆除、移动、遮挡保护标志或者启闭城市供水设施；
（七）掩埋、圈占城市公共供水设施；
（八）其他损害城市供水设施或者危害城市供水安全的行为。
禁止行为 · 「禁止下列损害城市供水设施、危害城市供水安全的行为：」
-/
def check_b2664fadfd5f_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b2664fadfd5f_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b2664fadfd5f_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b2664fadfd5f_20, and_assoc]
example : (check_b2664fadfd5f_20 false false false false false false false false, check_b2664fadfd5f_20 false false false false false false false true, check_b2664fadfd5f_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第二十三条　城市供水专业经营单位应当建立供水管线信息系统，并将新建、改建、扩建、废弃的供水管线信息及时报送城建档案管理机构。城建档案管理机构应当将供水管线信息纳入地下管线综合管理信息系统。
城市供水专业经营单位因办理管线选址及规划手续需要地下管线综合管理信息的，城建档案管理机构应当在七个工作日内无偿提供。
工作日数余量 · 「七个工作日内」
-/
def check_b2664fadfd5f_23 := remaining .workday 7
theorem rule_b2664fadfd5f_23 (used : Nat) :
    (∃ r : Int, check_b2664fadfd5f_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b2664fadfd5f_23 .workday 6, check_b2664fadfd5f_23 .workday 7, check_b2664fadfd5f_23 .workday 8, check_b2664fadfd5f_23 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第四十八条　违反本条例规定，城市供水专业经营单位有下列行为之一的，由城市供水行政主管部门责令停止违法行为或者限期改正，按照下列规定给予处罚；对负有直接责任的主管人员和其他直接责任人员，可以依法给予处分：
（一）供水水压不符合国家规定标准的，处五万元以上十万元以下的罚款；
（二）擅自停止供水或者未履行停水通知义务的，处一万元以上五万元以下的罚款；
（三）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的，处一万元以上五万元以下的罚款；
（四）未按照规定对供水设施清洗、消毒的，处一万元以上五万元以下的罚款。
有前款第一项、第二项、第三项行为之一，情节严重的，报经有批准权的人民政府批准，可以责令停业整顿。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b2664fadfd5f_48 := inBand 5000000 10000000
theorem rule_b2664fadfd5f_48 (fen : Nat) :
    check_b2664fadfd5f_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b2664fadfd5f_48 4999999, check_b2664fadfd5f_48 5000000, check_b2664fadfd5f_48 10000000, check_b2664fadfd5f_48 10000001) =
    (false, true, true, false) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第四十九条　违反本条例规定，在城市公共供水设施安全保护范围内，从事开挖、取土或者修建建筑物、构筑物等活动的，由城市供水行政主管部门责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_b2664fadfd5f_49 := inBand 500000 2000000
theorem rule_b2664fadfd5f_49 (fen : Nat) :
    check_b2664fadfd5f_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b2664fadfd5f_49 499999, check_b2664fadfd5f_49 500000, check_b2664fadfd5f_49 2000000, check_b2664fadfd5f_49 2000001) =
    (false, true, true, false) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第五十条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正，处五万元以上十万元以下的罚款：
（一）将产生或者使用有毒有害物质的生产用水管网与城市公共供水管网系统直接连接的；
（二）在城市供水设施安全保护范围内建设化粪池或者污水井（池）的。
有前款第一项行为，情节严重的，报经有批准权的人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b2664fadfd5f_50 := inBand 5000000 10000000
theorem rule_b2664fadfd5f_50 (fen : Nat) :
    check_b2664fadfd5f_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b2664fadfd5f_50 4999999, check_b2664fadfd5f_50 5000000, check_b2664fadfd5f_50 10000000, check_b2664fadfd5f_50 10000001) =
    (false, true, true, false) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第五十一条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正，可以处五千元以上二万元以下的罚款：
（一）擅自拆除、移动、遮挡保护标志或者启闭城市供水设施的；
（二）掩埋、圈占城市公共供水设施的；
（三）转供城市供水或者擅自改变用水类别的。
转供城市供水，情节严重的，报经有批准权的人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_b2664fadfd5f_51 := inBand 500000 2000000
theorem rule_b2664fadfd5f_51 (fen : Nat) :
    check_b2664fadfd5f_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b2664fadfd5f_51 499999, check_b2664fadfd5f_51 500000, check_b2664fadfd5f_51 2000000, check_b2664fadfd5f_51 2000001) =
    (false, true, true, false) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第五十二条　违反本条例规定，将输送不同水质的管网与饮用水供水管网系统直接连接的，由城市供水行政主管部门责令改正，对单位处一万元以上五万元以下的罚款，对个人处一千元以上五千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b2664fadfd5f_52 := inBand 1000000 5000000
theorem rule_b2664fadfd5f_52 (fen : Nat) :
    check_b2664fadfd5f_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b2664fadfd5f_52 999999, check_b2664fadfd5f_52 1000000, check_b2664fadfd5f_52 5000000, check_b2664fadfd5f_52 5000001) =
    (false, true, true, false) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第五十六条　本条例自 2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_b2664fadfd5f_56 := reached 20201001
theorem rule_b2664fadfd5f_56 (d : Nat) (h : check_b2664fadfd5f_56 d) (later : Nat) (le : d ≤ later) :
    check_b2664fadfd5f_56 later := reached_later h le
example : ¬ check_b2664fadfd5f_56 20200930 ∧ check_b2664fadfd5f_56 20201001 := by
  unfold check_b2664fadfd5f_56 reached
  decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文
第二十六条　城镇道路两侧不符合城市容貌标准的供电线杆，通信线杆、塔基、基站等设施，供电、通信等单位应当及时改造，废弃设施应当自改造完成之日起三十日内拆除。
日数余量 · 「自改造完成之日起三十日内」
-/
def check_3d281de1720f_26 := remaining .day 30
theorem rule_3d281de1720f_26 (used : Nat) :
    (∃ r : Int, check_3d281de1720f_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3d281de1720f_26 .day 29, check_3d281de1720f_26 .day 30, check_3d281de1720f_26 .day 31, check_3d281de1720f_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文
第三十四条　任何单位和个人不得有下列行为：
（一）侵占、毁坏公共绿地种植农作物、毁绿硬化、堆放物品、改建车位等；
（二）擅自利用灯杆、电力线杆、交通指示牌等城镇道路附属设施设置宣传条幅；
（三）在道路两侧、交通路口发放、放置经营性广告、宣传品；
（四）擅自在建（构）筑物的外墙、楼道或者公共设施、路面、线杆、树木等处张贴、涂写、刻画；
（五）在城市水域内设置放置渔网、渔箱；
（六）在城镇道路两侧的护栏、线杆、树木、绿篱等处吊挂杂物或者晾晒衣物；
（七）其他破坏城镇容貌的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_3d281de1720f_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3d281de1720f_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3d281de1720f_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3d281de1720f_34, and_assoc]
example : (check_3d281de1720f_34 false false false false false false false, check_3d281de1720f_34 false false false false false false true, check_3d281de1720f_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文
第四十六条　有下列行为之一的，由城镇容貌和环境卫生主管部门责令其纠正违法行为、采取补救措施，并按照下列规定处理：
（一）城镇容貌和环境卫生责任区的责任人未按照本条例第十三条的规定履行城镇容貌和环境卫生责任的，对单位处五百元以上五千元以下的罚款，对个人处一百元以上二百元以下的罚款；
（二）在城镇道路两侧建筑物的顶部、阳台外、门窗外堆放、吊挂或者晾晒有碍城镇容貌的物品，或者在建筑物外立面设置相关设施、敷设管线不符合城市容貌标准要求的，处五十元以上二百元以下罚款；
（三）临街商铺擅自超出门窗、外墙进行店外占道经营、作业、展示商品或者摆放物品的，可以处二百元以上二千元以下罚款；
（四）设置户外广告牌、门店招牌、标语牌、画廊、橱窗、显示屏幕等户外设施违反本条例第二十七条第二款规定的，可以处五百元以上五千元以下罚款；
（五）擅自在建（构）筑物外墙、楼道、公共设施、路面、线杆、树木等处张贴、涂写、刻画的，处一百元以上一千元以下罚款。
任一情形 · 「有下列行为之一的，由城镇容貌和环境卫生主管部门责令其纠正违法行为、采取补救措施，并按照下列规定处理：」
-/
def check_3d281de1720f_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3d281de1720f_46 (x1 x2 x3 x4 x5 : Bool) :
    check_3d281de1720f_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3d281de1720f_46, and_assoc]
example : (check_3d281de1720f_46 false false false false false, check_3d281de1720f_46 false false false false true, check_3d281de1720f_46 true false false false false) =
    (false, true, true) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文
第四十七条　有下列行为之一的，由城镇容貌和环境卫生主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可以按以下规定处理：
（一）擅自在道路两侧、广场、公园以及其他公共场地堆放物料的，处五百元以上五千元以下罚款；
（二）擅自利用城镇道路附属设施设置宣传条幅的，处二百元以上二千元以下罚款。
任一情形 · 「有下列行为之一的，由城镇容貌和环境卫生主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可以按以下规定处理：」
-/
def check_3d281de1720f_47 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3d281de1720f_47 (x1 x2 : Bool) :
    check_3d281de1720f_47 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3d281de1720f_47]
example : (check_3d281de1720f_47 false false, check_3d281de1720f_47 false true, check_3d281de1720f_47 true false) =
    (false, true, true) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文
第四十九条　违反本条例第三十七条第一款规定，在城市建成区内饲养家畜家禽、食用鸽的，以及饲养信鸽影响城镇容貌和环境卫生的，由城镇容貌和环境卫生主管部门责令其限期处理或者予以没收，并可以按照每只（头）处五十元以上二百元以下罚款，但罚款最高不超过二千元。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3d281de1720f_49 := inBand 5000 20000
theorem rule_3d281de1720f_49 (fen : Nat) :
    check_3d281de1720f_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3d281de1720f_49 4999, check_3d281de1720f_49 5000, check_3d281de1720f_49 20000, check_3d281de1720f_49 20001) =
    (false, true, true, false) := by decide

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文
第四十五条　违反本条例规定，生产、使用和储存挥发性有机溶剂的工业企业在计划开工和维修、检修、停工过程中，未按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制的，由生态环境主管部门责令改正，处二万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款；拒不改正的，责令停产整治或者停业整治。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_68710c08cc61_45 := inBand 2000000 5000000
theorem rule_68710c08cc61_45 (fen : Nat) :
    check_68710c08cc61_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_68710c08cc61_45 1999999, check_68710c08cc61_45 2000000, check_68710c08cc61_45 5000000, check_68710c08cc61_45 5000001) =
    (false, true, true, false) := by decide

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文
第四十六条　违反本条例规定，石油勘探、开发、储运单位有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）对石油开发作业产生的套管气（伴生气）及其他可燃性气体未进行回收、处理或者综合利用；
（二）在联合站、接转站、计量站、注水站、钻井废液处理站、作业废液处理站未采取地面管线防渗漏、防溢流等措施；
（三）油气集输过程未采用密闭集输工艺、未安装套管气回收装置；
（四）原油储罐未设置浮顶罐或者采取其他措施减少油气无组织排放；
（五）油泥砂贮存设施未采取防风、防渗、防雨、防晒措施。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_68710c08cc61_46 := inBand 2000000 20000000
theorem rule_68710c08cc61_46 (fen : Nat) :
    check_68710c08cc61_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_68710c08cc61_46 1999999, check_68710c08cc61_46 2000000, check_68710c08cc61_46 20000000, check_68710c08cc61_46 20000001) =
    (false, true, true, false) := by decide

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文
第四十九条　违反本条例规定，在城市建成区内人口密集区域未密闭或者未使用烟气处理装置加热沥青的，由城市管理主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_68710c08cc61_49 := inBand 1000000 10000000
theorem rule_68710c08cc61_49 (fen : Nat) :
    check_68710c08cc61_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_68710c08cc61_49 999999, check_68710c08cc61_49 1000000, check_68710c08cc61_49 10000000, check_68710c08cc61_49 10000001) =
    (false, true, true, false) := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文
第三十一条　在下列时段或者有下列情形之一的，休闲船舶不得出海航行：
（一）日落后至次日日出前；
（二）能见度低于一千米；
（三）海上风力达到蒲福风级五级以上，或者超过船舶检验机构核准的抗风浪等级；
（四）其他严重影响休闲船舶航行安全的恶劣天气或者海况。
任一情形 · 「在下列时段或者有下列情形之一的，休闲船舶不得出海航行：」
-/
def check_2e3bed6c48d0_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2e3bed6c48d0_31 (x1 x2 x3 x4 : Bool) :
    check_2e3bed6c48d0_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2e3bed6c48d0_31, and_assoc]
example : (check_2e3bed6c48d0_31 false false false false, check_2e3bed6c48d0_31 false false false true, check_2e3bed6c48d0_31 true false false false) =
    (false, true, true) := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文
第四十八条　违反本条例第十七条的规定，在港内锚地、港池内从事养殖、种植、捕捞等有碍航行安全的作业或者活动的，由海事管理机构责令限期改正；逾期不改正的，强制拆除养殖、种植、捕捞设施，拆除费用由违法行为人承担；可以处一万元以下罚款。在安全作业区、港外锚地内从事上述作业或者活动的，由海事管理机构责令限期改正；情节严重的，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_2e3bed6c48d0_48 := inBand 3000000 10000000
theorem rule_2e3bed6c48d0_48 (fen : Nat) :
    check_2e3bed6c48d0_48 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2e3bed6c48d0_48 2999999, check_2e3bed6c48d0_48 3000000, check_2e3bed6c48d0_48 10000000, check_2e3bed6c48d0_48 10000001) =
    (false, true, true, false) := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文
第五十条　违反本条例第三十八条的规定，船舶未按照船舶检验证书核定的要求载运货物、人员的，由海事管理机构责令改正，对违法船舶的所有人、经营人或者管理人处二万元以上二十万元以下的罚款，对船长、责任船员处二千元以上二万元以下的罚款，暂扣船员适任证书三个月至十二个月；情节严重的，吊销船长、责任船员的船员适任证书。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_2e3bed6c48d0_50 := inBand 2000000 20000000
theorem rule_2e3bed6c48d0_50 (fen : Nat) :
    check_2e3bed6c48d0_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2e3bed6c48d0_50 1999999, check_2e3bed6c48d0_50 2000000, check_2e3bed6c48d0_50 20000000, check_2e3bed6c48d0_50 20000001) =
    (false, true, true, false) := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文
第五十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_2e3bed6c48d0_55 := reached 20240301
theorem rule_2e3bed6c48d0_55 (d : Nat) (h : check_2e3bed6c48d0_55 d) (later : Nat) (le : d ≤ later) :
    check_2e3bed6c48d0_55 later := reached_later h le
example : ¬ check_2e3bed6c48d0_55 20240229 ∧ check_2e3bed6c48d0_55 20240301 := by
  unfold check_2e3bed6c48d0_55 reached
  decide

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文
第三十七条　违反本条例规定，限制他人正常通行、亲近海洋活动的，由海洋主管部门责令改正；拒不改正的，对单位处二千元以上二万元以下的罚款，对个人处二百元以上二千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_1613ce2759a8_37 := inBand 200000 2000000
theorem rule_1613ce2759a8_37 (fen : Nat) :
    check_1613ce2759a8_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1613ce2759a8_37 199999, check_1613ce2759a8_37 200000, check_1613ce2759a8_37 2000000, check_1613ce2759a8_37 2000001) =
    (false, true, true, false) := by decide

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文
第三十七条　违反本条例规定，开（围）垦、填埋自然湿地的，由市、县（区）林业等有关主管部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下罚款；破坏国家重要湿地的，并按照破坏湿地面积，处每平方米一千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_68bcc2768834_37 := inBand 50000 500000
theorem rule_68bcc2768834_37 (fen : Nat) :
    check_68bcc2768834_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_68bcc2768834_37 49999, check_68bcc2768834_37 50000, check_68bcc2768834_37 500000, check_68bcc2768834_37 500001) =
    (false, true, true, false) := by decide

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文
第四十条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_68bcc2768834_40 := reached 20251101
theorem rule_68bcc2768834_40 (d : Nat) (h : check_68bcc2768834_40 d) (later : Nat) (le : d ≤ later) :
    check_68bcc2768834_40 later := reached_later h le
example : ¬ check_68bcc2768834_40 20251031 ∧ check_68bcc2768834_40 20251101 := by
  unfold check_68bcc2768834_40 reached
  decide

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文
第四十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_43baf589ed49_42 := reached 20240301
theorem rule_43baf589ed49_42 (d : Nat) (h : check_43baf589ed49_42 d) (later : Nat) (le : d ≤ later) :
    check_43baf589ed49_42 later := reached_later h le
example : ¬ check_43baf589ed49_42 20240229 ∧ check_43baf589ed49_42 20240301 := by
  unfold check_43baf589ed49_42 reached
  decide

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文
第三十六条　违反本条例第十七条规定，未在指定的地点分类投放生活垃圾的，由生活垃圾分类管理主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_6c99f1471f73_36 := inBand 5000000 50000000
theorem rule_6c99f1471f73_36 (fen : Nat) :
    check_6c99f1471f73_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6c99f1471f73_36 4999999, check_6c99f1471f73_36 5000000, check_6c99f1471f73_36 50000000, check_6c99f1471f73_36 50000001) =
    (false, true, true, false) := by decide

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文
第三十八条　生活垃圾收集、运输单位违反本条例第二十一条第二项规定，将已经分类的生活垃圾混装混运的，由生活垃圾分类管理主管部门责令改正；情节严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_6c99f1471f73_38 := inBand 5000000 50000000
theorem rule_6c99f1471f73_38 (fen : Nat) :
    check_6c99f1471f73_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6c99f1471f73_38 4999999, check_6c99f1471f73_38 5000000, check_6c99f1471f73_38 50000000, check_6c99f1471f73_38 50000001) =
    (false, true, true, false) := by decide

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文
第十二条　担任网格员，应当符合下列条件：
（一）拥护中国共产党领导，遵守法律、法规，品行端正；
（二）年满十八周岁的中华人民共和国公民；
（三）具有符合岗位要求的文化程度和工作能力；
（四）具备履行职责的身体条件；
（五）其他应当具备的条件。
全部条件 · 「担任网格员，应当符合下列条件：」
-/
def check_cec95c5852a0_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_cec95c5852a0_12 (x1 x2 x3 x4 x5 : Bool) :
    check_cec95c5852a0_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_cec95c5852a0_12, and_assoc]
example : (check_cec95c5852a0_12 true true true true true, check_cec95c5852a0_12 true true true true false, check_cec95c5852a0_12 false true true true true) =
    (true, false, false) := by decide

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_cec95c5852a0_30 := reached 20230101
theorem rule_cec95c5852a0_30 (d : Nat) (h : check_cec95c5852a0_30 d) (later : Nat) (le : d ≤ later) :
    check_cec95c5852a0_30 later := reached_later h le
example : ¬ check_cec95c5852a0_30 20221231 ∧ check_cec95c5852a0_30 20230101 := by
  unfold check_cec95c5852a0_30 reached
  decide

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文
第二十八条　本办法自2023年4月1日起施行。
施行日 · 「本办法自2023年4月1日起施行。」
-/
def check_106482520aac_28 := reached 20230401
theorem rule_106482520aac_28 (d : Nat) (h : check_106482520aac_28 d) (later : Nat) (le : d ≤ later) :
    check_106482520aac_28 later := reached_later h le
example : ¬ check_106482520aac_28 20230331 ∧ check_106482520aac_28 20230401 := by
  unfold check_106482520aac_28 reached
  decide

end LocalLaw.Supplement
