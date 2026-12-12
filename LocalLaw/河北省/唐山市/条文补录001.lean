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

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文
第二十四条　承办单位应当在签收诉求工单后主动与诉求人对接。对咨询类服务工单，承办单位应当在交办后两个工作日内办结和答复诉求人，同时反馈至派发诉求工单的12345热线；对求助、投诉、举报、建议等非咨询类服务工单，应当在交办后五个工作日内办结并答复诉求人，同时反馈至派发诉求工单的12345热线；对交办时另有具体时限要求的服务工单，按照时限要求进行处理和答复。涉及多部门、跨区域办理的，由牵头承办单位汇总各方意见统一答复诉求人。
确因情况复杂不能按时办结的，承办单位应当在时限届满前提出延期申请并说明理由，经派发诉求工单的12345热线工作机构审核同意后方可延期，并将阶段性工作进展和延期情况告知诉求人。
工作日数余量 · 「两个工作日内」
-/
def check_1880feb9a82f_24 := remaining .workday 2
theorem rule_1880feb9a82f_24 (used : Nat) :
    (∃ r : Int, check_1880feb9a82f_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_1880feb9a82f_24 .workday 1, check_1880feb9a82f_24 .workday 2, check_1880feb9a82f_24 .workday 3, check_1880feb9a82f_24 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文
第五十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_1880feb9a82f_51 := reached 20260101
theorem rule_1880feb9a82f_51 (d : Nat) (h : check_1880feb9a82f_51 d) (later : Nat) (le : d ≤ later) :
    check_1880feb9a82f_51 later := reached_later h le
example : ¬ check_1880feb9a82f_51 20251231 ∧ check_1880feb9a82f_51 20260101 := by
  unfold check_1880feb9a82f_51 reached
  decide

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文
第三十七条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_138f7bc1137a_37 := reached 20241101
theorem rule_138f7bc1137a_37 (d : Nat) (h : check_138f7bc1137a_37 d) (later : Nat) (le : d ≤ later) :
    check_138f7bc1137a_37 later := reached_later h le
example : ¬ check_138f7bc1137a_37 20241031 ∧ check_138f7bc1137a_37 20241101 := by
  unfold check_138f7bc1137a_37 reached
  decide

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文
第二十九条　本规定自2025年3月1日起施行。
施行日 · 「本规定自2025年3月1日起施行。」
-/
def check_e0e297951f33_29 := reached 20250301
theorem rule_e0e297951f33_29 (d : Nat) (h : check_e0e297951f33_29 d) (later : Nat) (le : d ≤ later) :
    check_e0e297951f33_29 later := reached_later h le
example : ¬ check_e0e297951f33_29 20250228 ∧ check_e0e297951f33_29 20250301 := by
  unfold check_e0e297951f33_29 reached
  decide

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文
第二十九条　市、县（市）区人民政府及其有关主管部门应当加强对各类科技项目的专项资金和配套资金的使用情况进行监督和检查，确保专款专用，依法合理使用。对于弄虚作假、截留、挪用专项资金等违反财经纪律的行为，对单位处以截留、挪用资金额百分之十到百分之三十的罚款，对主要和直接责任人员处以三千元以上五万元以下的罚款；涉嫌犯罪的，移交司法机关处理。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def check_e5b6c16f48c5_29 := inBand 300000 5000000
theorem rule_e5b6c16f48c5_29 (fen : Nat) :
    check_e5b6c16f48c5_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_e5b6c16f48c5_29 299999, check_e5b6c16f48c5_29 300000, check_e5b6c16f48c5_29 5000000, check_e5b6c16f48c5_29 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第五十六条　旅游经营者违反第三十八条规定，未按照规定采取安全保护预防措施或者未对可能出现的危险情况予以警示的，由旅游主管部门或者有关部门予以警告，责令限期改正；逾期不改的，处五千元以上二万元以下罚款。对危及旅游者人身安全的情况未采取必要的处置措施并及时报告的，处二万元以上十万元以下罚款；情节严重的，责令停业整顿一个月以上三个月以下或者吊销相关经营许可证明文件。
旅游经营从业人员、导游人员违反第三十八条第三款、第四款规定，对危及旅游者人身、财产安全的情况未进行说明或者未明确警示的，由旅游主管部门予以警告，责令限期改正；逾期不改的，处五百元以上四千元以下罚款。对危及旅游者人身安全的情况未采取必要的处置措施并及时报告的，处四千元以上二万元以下罚款；情节严重的，吊销导游证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7d91180beef9_56 := inBand 500000 2000000
theorem rule_7d91180beef9_56 (fen : Nat) :
    check_7d91180beef9_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7d91180beef9_56 499999, check_7d91180beef9_56 500000, check_7d91180beef9_56 2000000, check_7d91180beef9_56 2000001) =
    (false, true, true, false) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第五十八条　旅行社违反第四十一条第一款规定，不与旅游者签订合同的，由旅游主管部门责令改正，处二万元以上十万元以下的罚款；情节严重的，责令停业整顿一个月至三个月。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_7d91180beef9_58 := inBand 2000000 10000000
theorem rule_7d91180beef9_58 (fen : Nat) :
    check_7d91180beef9_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7d91180beef9_58 1999999, check_7d91180beef9_58 2000000, check_7d91180beef9_58 10000000, check_7d91180beef9_58 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第五十九条　旅行社违反第四十二条第一款、第二款规定，未投保旅行社责任险或者租用无合法运营资质的旅游车辆（船只）的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7d91180beef9_59 := inBand 500000 5000000
theorem rule_7d91180beef9_59 (fen : Nat) :
    check_7d91180beef9_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7d91180beef9_59 499999, check_7d91180beef9_59 500000, check_7d91180beef9_59 5000000, check_7d91180beef9_59 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第六十条　违反第四十三条第二款规定，导游人员未佩戴导游证上岗的，由旅游主管部门责令改正；拒不改正的，处五百元以下罚款；未经委派私自进行导游活动的，处一千元以上三万元以下罚款；有违法所得的，并处没收违法所得；情节严重的，由发证机关吊销导游证。
违反第四十三条第三款规定，未取得导游资格进行导游活动的，由旅游主管部门责令改正，对当事人处一千元以上一万元以下罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_7d91180beef9_60 := inBand 100000 3000000
theorem rule_7d91180beef9_60 (fen : Nat) :
    check_7d91180beef9_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_7d91180beef9_60 99999, check_7d91180beef9_60 100000, check_7d91180beef9_60 3000000, check_7d91180beef9_60 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文
第三十五条　本条例自2006年7月1日起施行。
施行日 · 「本条例自2006年7月1日起施行。」
-/
def check_3a09da08384f_35 := reached 20060701
theorem rule_3a09da08384f_35 (d : Nat) (h : check_3a09da08384f_35 d) (later : Nat) (le : d ≤ later) :
    check_3a09da08384f_35 later := reached_later h le
example : ¬ check_3a09da08384f_35 20060630 ∧ check_3a09da08384f_35 20060701 := by
  unfold check_3a09da08384f_35 reached
  decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第八条　本市养犬实行狂犬病强制免疫制度。犬只未经免疫，不得饲养。
农业农村部门应当按照便民、利民原则确定辖区内符合规定条件的动物诊疗机构或者基层防疫组织为狂犬病免疫点，开展犬只狂犬病免疫接种工作，并向社会公布。
养犬人应当在犬只出生满三个月后十五日内或者免疫间隔期满前，携带犬只到县级以上农业农村部门确定的狂犬病免疫点进行狂犬病疫苗接种，取得市农业农村部门监制的犬只狂犬病免疫证明，免疫一年一次。
日数余量 · 「十五日内」
-/
def check_95c68c1d4b17_8 := remaining .day 15
theorem rule_95c68c1d4b17_8 (used : Nat) :
    (∃ r : Int, check_95c68c1d4b17_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_95c68c1d4b17_8 .day 14, check_95c68c1d4b17_8 .day 15, check_95c68c1d4b17_8 .day 16, check_95c68c1d4b17_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第十条　重点管理区内，实行养犬登记和年检制度。养犬人应当自取得犬只狂犬病免疫证明之日起十五日内，向公安机关申请办理养犬登记手续，领取养犬登记证和犬牌。未经登记，任何单位和个人不得饲养犬龄超过四个月的犬只。养犬登记证有效期为一年，养犬人应当在养犬登记证有效期届满前三十日内，凭有效的犬只免疫证明和养犬登记证办理年检手续。
居民每户只准饲养一只犬，禁止饲养烈性犬、大型犬。准养犬只产幼犬的，养犬人应当在三个月内妥善处理。
机关、医院（动物医院除外）、学校、幼儿园，以及单位集体宿舍区禁止饲养犬只。
前款以外的其他单位一般不得饲养犬只，确因工作或者护卫需要必须养犬的，应当安排专人管理，有犬笼、犬舍或者围墙等圈养设施以及养犬标志，护卫场所在住宅楼、商住楼、办公楼以外。单位准养犬只的品种和数量由所在地县级公安机关根据实际需要审核批准。
烈性犬的品种和大型犬的体高标准，由市公安机关会同市农业农村部门确定，并向社会公布。
外地犬只及重点管理区以外犬只在重点管理区逗留时间超过一个月的，携犬人应当按照本条例的规定办理养犬登记手续。
日数余量 · 「自取得犬只狂犬病免疫证明之日起十五日内」
-/
def check_95c68c1d4b17_10 := remaining .day 15
theorem rule_95c68c1d4b17_10 (used : Nat) :
    (∃ r : Int, check_95c68c1d4b17_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_95c68c1d4b17_10 .day 14, check_95c68c1d4b17_10 .day 15, check_95c68c1d4b17_10 .day 16, check_95c68c1d4b17_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第十一条　重点管理区内，养犬人应当符合下列条件：
（一）养犬个人具有本市常住户口或者居住证件，养犬单位具有合法手续和单位负责人的合法身份证明；
（二）养犬个人具有完全民事行为能力，养犬单位应当建立健全相关安全管理制度和措施并安排专人管理犬只；
（三）在禁止养犬区域以外，有固定的独自占有或者独自使用的住宅、场地。
全部条件 · 「重点管理区内，养犬人应当符合下列条件：」
-/
def check_95c68c1d4b17_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_95c68c1d4b17_11 (x1 x2 x3 : Bool) :
    check_95c68c1d4b17_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_95c68c1d4b17_11, and_assoc]
example : (check_95c68c1d4b17_11 true true true, check_95c68c1d4b17_11 true true false, check_95c68c1d4b17_11 false true true) =
    (true, false, false) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第十三条　养犬登记应当遵循高效、便民原则。公安机关应当利用在线服务平台或者合理设置养犬登记办理地点，也可以会同农业农村部门实行免疫、登记的一站式服务，为办理养犬登记、年检、变更、注销等手续提供便利。对符合本条例规定条件的，公安机关应当在三个工作日内予以审核并及时发放养犬登记证和犬牌；不予登记的，应当及时反馈理由。
需要进一步核实或者有其他特殊情况的，经公安机关负责人同意，可以延长五个工作日办理审核手续，并向养犬人反馈理由。
养犬登记证和犬牌由市人民政府指定的机构统一规格。犬牌的内容应当便于查找犬主。
工作日数余量 · 「三个工作日内」
-/
def check_95c68c1d4b17_13 := remaining .workday 3
theorem rule_95c68c1d4b17_13 (used : Nat) :
    (∃ r : Int, check_95c68c1d4b17_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_95c68c1d4b17_13 .workday 2, check_95c68c1d4b17_13 .workday 3, check_95c68c1d4b17_13 .workday 4, check_95c68c1d4b17_13 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第十六条　重点管理区内，养犬人有下列情形之一的，应当办理变更、注销手续：
（一）养犬人的姓名、地址、联系方式变更的，应当自变更之日起三十日内办理变更登记；
（二）饲养的犬只出售或者赠与他人的，原养犬人、买受人或者受赠人应当在三十日内办理变更登记；
（三）饲养的犬只死亡的，养犬人应当自犬只死亡之日起十五日内办理注销登记；
（四）养犬人放弃所饲养犬只的，应当将犬只送交犬只留置场所，并在送交之日起十五日内办理注销登记。
养犬登记证、犬牌遗失或者损毁的，养犬人应当自遗失或者损毁之日起十五日内申请补发。
日数余量 · 「自变更之日起三十日内」
-/
def check_95c68c1d4b17_16 := remaining .day 30
theorem rule_95c68c1d4b17_16 (used : Nat) :
    (∃ r : Int, check_95c68c1d4b17_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_95c68c1d4b17_16 .day 29, check_95c68c1d4b17_16 .day 30, check_95c68c1d4b17_16 .day 31, check_95c68c1d4b17_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第三十一条　公安机关应当设立犬只留置场所，负责收容、留检和处理无主犬、流浪犬、伤人犬、疑似患有狂犬病犬以及没收的犬只，接收超养犬、弃养犬、死亡犬，对犬尸进行无害化处理。公安机关也可以通过购买服务等方式委托符合要求的单位或者个人设立犬只留置场所。
犬只留置场所应当符合相关动物防疫条件，建立完善的防疫消毒、病犬隔离、狂犬病强制免疫、病死犬只无害化处理等制度，防止疫病传播。
公安机关应当自流浪犬只被收容之日起七日内通过养犬管理信息系统等平台发布犬只认领公告，通知养犬人在五日内认领；被收容的依法登记的走失犬只，公安机关应当及时通知养犬人认领。养犬人认领犬只的，应当依法承担犬只在收容期间所发生的饲养、免疫、诊疗等相应费用；逾期无人认领的，按无主犬处理。
公安机关应当建立犬只领养制度，对犬只留置场所的没收犬和无主犬、弃养犬等犬只，经检疫合格的，可以由符合本条例规定条件的单位或者个人领养；无人领养或者检疫不合格的，由公安机关按照有关规定处理。
日数余量 · 「自流浪犬只被收容之日起七日内」
-/
def check_95c68c1d4b17_31 := remaining .day 7
theorem rule_95c68c1d4b17_31 (used : Nat) :
    (∃ r : Int, check_95c68c1d4b17_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_95c68c1d4b17_31 .day 6, check_95c68c1d4b17_31 .day 7, check_95c68c1d4b17_31 .day 8, check_95c68c1d4b17_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第三十五条　对有下列行为之一的，由公安机关予以处罚：
（一）违反第十条规定，饲养犬只超过规定数量的，或者重点管理区内饲养烈性犬、大型犬（依法登记的单位除外）的，没收非法犬只。
（二）违反第十条规定，未登记、无养犬登记证和犬牌的，责令五日内补办手续，可以并处五百元以上一千元以下罚款；逾期未办理的，没收犬只。
（三）违反本条例规定，不按照规定的要求和时间年检的，或者违反第十六条第二款规定不及时申请补发养犬登记证、犬牌的，予以警告，责令限期改正；逾期不改的，没收犬只，吊销养犬登记证。
（四）违反第十六条第一款第一项、第二项、第三项规定，不按照要求办理变更、注销手续的，予以警告,责令限期补办手续;逾期不补办的，处一百元以上五百元以下罚款。
（五）违反第十八条第一款规定，伪造、变造、买卖养犬登记证、犬牌的，予以收缴，没收违法所得，并依照《中华人民共和国治安管理处罚法》的有关规定予以处罚；冒用养犬登记证、犬牌的，予以收缴，责令五日内补办手续，可以并处五百元以上一千元以下罚款；逾期未办理的，没收犬只。
（六）违反第二十二条第九项规定，犬吠扰民不采取有效措施予以制止的，予以警告，责令为犬戴嘴套；多次违反规定的，处二百元以上五百元以下罚款，可以没收犬只并吊销养犬登记证。
（七）违反第二十二条第十二项规定，遗弃犬只的，责令改正，拒不改正的按照每只处五百元罚款；虐待犬只的，予以警告，责令改正，拒不改正的处二百元以上五百元以下罚款。
（八）违反第二十四条规定，从事犬只养殖、交易、寄养、训练等经营活动没有依法备案的，予以警告，责令限期整改。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_95c68c1d4b17_35 := inBand 10000 50000
theorem rule_95c68c1d4b17_35 (fen : Nat) :
    check_95c68c1d4b17_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_95c68c1d4b17_35 9999, check_95c68c1d4b17_35 10000, check_95c68c1d4b17_35 50000, check_95c68c1d4b17_35 50001) =
    (false, true, true, false) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第三十八条　养犬人违反第二十二条规定的，基层组织工作人员、物业服务人、公共场所管理人员或者利害关系人有权提出警告和进行劝阻。对不听劝阻的，由综合执法部门或者公安机关、农业农村部门依照各自的职权范围予以相应处罚。
（一）违反第一项、第二项规定，携犬强行进入禁止犬只进入的区域或者强行搭乘公共交通工具的，由公安机关处五十元以上二百元以下罚款。
（二）违反第三项规定随意丢弃犬尸的，由公安机关处一千元以上二千元以下罚款；随意弃置病死犬只的，由农业农村部门责令改正，处三千元以上三万元以下罚款；随意弃置染疫犬尸的，由农业农村部门责令限期处理；逾期不处理的，由农业农村部门委托有关单位代为处理，所需费用由违法行为人承担，处五千元以上五万元以下罚款。
（三）违反第四项规定携犬乘坐电梯的，由公安机关予以警告，责令改正；再次违反规定的，处五十元以上二百元以下罚款；多次违反规定的，处二百元以上五百元以下罚款；屡教不改的，可以没收犬只并吊销养犬登记证。
（四）违反第五项规定，重点管理区内养犬人不及时清理犬只在公共场所产生的粪便等遗弃物的，由综合执法部门予以警告，责令改正，可以并处五十元罚款；再次违反规定的，处一百元以上二百元以下罚款；多次违反规定的，可以由公安机关没收犬只并吊销养犬登记证。
（五）违反第六项规定，重点管理区内携犬出户不束犬绳（链）或未挂犬牌的，或者遛犬时不避让他人的，由公安机关予以警告，责令改正，可以并处五十元罚款；再次违反规定的，处一百元以上二百元以下罚款；多次违反规定或者造成不良影响的，可以没收犬只并吊销养犬登记证。
（六）违反第七项、第八项规定，在公共区域或者公共部位养犬的，或者养犬单位不按照规定饲养烈性犬、大型犬的，或者不按照规定要求携带烈性犬、大型犬外出的，由公安机关予以警告，责令改正；再次违反规定的，处五百元以上一千元以下罚款；屡教不改的，可以没收犬只并吊销养犬登记证。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_95c68c1d4b17_38 := inBand 100000 200000
theorem rule_95c68c1d4b17_38 (fen : Nat) :
    check_95c68c1d4b17_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_95c68c1d4b17_38 99999, check_95c68c1d4b17_38 100000, check_95c68c1d4b17_38 200000, check_95c68c1d4b17_38 200001) =
    (false, true, true, false) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第四十条　违反本条例规定，单位或者个人饲养的犬只伤害他人的，由公安机关予以警告，对个人并处一千元以上二千元以下罚款，对单位并处三千元以上五千元以下罚款；犬只两次以上伤害他人或者一次伤害两人以上的，或者有其他严重情节的，由公安机关没收犬只并吊销养犬登记证，对个人并处三千元以上五千元以下罚款，对单位并处五千元以上一万元以下罚款。
犬只伤人后，养犬人未立即将被伤害人送至医疗机构就医的，或者不先行垫付全部医疗费用的，由公安机关没收犬只并吊销养犬登记证，对个人可以并处三千元以上五千元以下罚款，对单位可以并处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_95c68c1d4b17_40 := inBand 100000 200000
theorem rule_95c68c1d4b17_40 (fen : Nat) :
    check_95c68c1d4b17_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_95c68c1d4b17_40 99999, check_95c68c1d4b17_40 100000, check_95c68c1d4b17_40 200000, check_95c68c1d4b17_40 200001) =
    (false, true, true, false) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第四十一条　违反第三十二条规定的，由农业农村部门或者市场监督、卫生健康部门或者公安机关依照各自的职权范围没收狂犬和被狂犬咬伤、咬死的畜禽及其产品，无害化处理费用由违法行为人承担，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_95c68c1d4b17_41 := inBand 500000 5000000
theorem rule_95c68c1d4b17_41 (fen : Nat) :
    check_95c68c1d4b17_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_95c68c1d4b17_41 499999, check_95c68c1d4b17_41 500000, check_95c68c1d4b17_41 5000000, check_95c68c1d4b17_41 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文
第三十二条　在农村公路及其用地范围内禁止下列行为：
（一）设置线杆、铁塔、变压器等永久性设施；
（二）车辆超限行驶；
（三）涂改、移动或者损毁公路界碑、护拦等公路附属设施；
（四）挖砂、取土，倾倒垃圾等废弃物，以及未经同意或者未按照公路工程技术标准的要求修建桥梁、渡槽或者架设、埋设管线、电缆等设施的；
（五）车辆运件拖地行驶；
（六）进行集市贸易，设置棚屋、摊点等临时性设施；
（七）堆放物料，打场、晒粮或者碾压煤渣、铁皮、秸秆等物品；
（八）养殖、放牧、引水、排水、烧窑、制坯、沤肥，焚烧秸秆，种植农作物，或者利用公路附属设施和树木悬挂物体、拉钢筋、拴系牲畜等；
（九）其他影响公路、公路用地正常使用的行为。
禁止行为 · 「在农村公路及其用地范围内禁止下列行为：」
-/
def check_ac3e881e7463_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_ac3e881e7463_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_ac3e881e7463_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_ac3e881e7463_32, and_assoc]
example : (check_ac3e881e7463_32 false false false false false false false false false, check_ac3e881e7463_32 false false false false false false false false true, check_ac3e881e7463_32 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文
第十七条　农村集体经济组织的下列事项必须经其成员会议或者成员代表会议表决半数以上通过：
（一）年度财务预算和决算；
（二）集体资产经营方式的确定和变更；
（三）年度收益分配方案；
（四）较大投资项目和重要资产的购置、处置；
（五）以集体资产提供担保；
（六）其他重要事项。
前款事项涉及集体资产所有权取得、变更、丧失的，应当在农村集体经济组织成员会议或者成员代表会议通过之日起三十日内向乡（镇）人民政府备案。
日数余量 · 「三十日内」
-/
def check_0ddfff664a6d_17 := remaining .day 30
theorem rule_0ddfff664a6d_17 (used : Nat) :
    (∃ r : Int, check_0ddfff664a6d_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ddfff664a6d_17 .day 29, check_0ddfff664a6d_17 .day 30, check_0ddfff664a6d_17 .day 31, check_0ddfff664a6d_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文
第二十一条　农村集体资产有下列情形之一的，农村集体经济组织应当委托具有相应资质的资产评估机构进行资产评估：
（一）实行承包、租赁、参股、联营、合资和合作经营的；
（二）资产权属变更的；
（三）所属企业出现兼并、分立和破产清算的；
（四）以集体资产提供担保的；
（五）其他需要进行资产评估的。
任一情形 · 「农村集体资产有下列情形之一的，农村集体经济组织应当委托具有相应资质的资产评估机构进行资产评估：」
-/
def check_0ddfff664a6d_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0ddfff664a6d_21 (x1 x2 x3 x4 x5 : Bool) :
    check_0ddfff664a6d_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0ddfff664a6d_21, and_assoc]
example : (check_0ddfff664a6d_21 false false false false false, check_0ddfff664a6d_21 false false false false true, check_0ddfff664a6d_21 true false false false false) =
    (false, true, true) := by decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文
第二十六条　农村集体经济组织负责人和财会人员离任，应当在十五日内办理资产、账目和财务移交手续，并保证账簿、凭证和档案的完整。
民主监督小组协助县级农经管理部门或者乡（镇）人民政府对离任人员经办的财务工作进行审计。财会人员离任时，应当在民主监督小组的监督下办清交接手续。
日数余量 · 「十五日内」
-/
def check_0ddfff664a6d_26 := remaining .day 15
theorem rule_0ddfff664a6d_26 (used : Nat) :
    (∃ r : Int, check_0ddfff664a6d_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0ddfff664a6d_26 .day 14, check_0ddfff664a6d_26 .day 15, check_0ddfff664a6d_26 .day 16, check_0ddfff664a6d_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文
第三十四条　农村集体经济组织的成员有权对本组织集体资产的经营管理情况提出询问，农村集体经济组织有关负责人应当在十日内作出答复。
日数余量 · 「十日内」
-/
def check_0ddfff664a6d_34 := remaining .day 10
theorem rule_0ddfff664a6d_34 (used : Nat) :
    (∃ r : Int, check_0ddfff664a6d_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0ddfff664a6d_34 .day 9, check_0ddfff664a6d_34 .day 10, check_0ddfff664a6d_34 .day 11, check_0ddfff664a6d_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第十条　承担巡游车行政审批职责的部门应当自受理申请之日起二十日内，作出准予或者不予行政许可的决定。作出准予行政许可决定的，核发道路运输经营许可证。
巡游车经营企业应当自取得道路运输经营许可证之日起十五日内，与所在地人民政府交通运输主管部门签订经营权使用协议，并自协议签订之日起一百八十日内向市场投放车辆。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_339beb2e424b_10 := remaining .day 20
theorem rule_339beb2e424b_10 (used : Nat) :
    (∃ r : Int, check_339beb2e424b_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_339beb2e424b_10 .day 19, check_339beb2e424b_10 .day 20, check_339beb2e424b_10 .day 21, check_339beb2e424b_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第十一条　巡游车的经营权期限届满不再经营的，巡游车经营企业、服务企业应当到所在地原审批部门办理退出经营手续，交回巡游车经营许可证件，相关经营车辆应当变更车体颜色并交回专用标志、计价器等专用设施。
巡游车的经营权期限届满继续经营的，巡游车经营企业、服务企业应当在有效期届满六十日前向原审批部门提出申请；原审批部门应当自受理申请之日起二十日内依法作出是否准予延续的决定。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_339beb2e424b_11 := remaining .day 20
theorem rule_339beb2e424b_11 (used : Nat) :
    (∃ r : Int, check_339beb2e424b_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_339beb2e424b_11 .day 19, check_339beb2e424b_11 .day 20, check_339beb2e424b_11 .day 21, check_339beb2e424b_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第十二条　巡游车经营者有下列情形之一的，原审批部门应当按照有关规定收回巡游车经营权和道路运输经营许可证、道路运输证：
（一）取得经营权后无正当理由超过一百八十日不投入符合要求的车辆运营，或者运营后无正当理由连续一百八十日以上停运的；
（二）经营过程中出现重大服务质量问题、重大安全生产责任事故、严重违法经营行为或者服务质量信誉考核不合格等情形的；
（三）经营期限届满未申请延续或者未被准予延续的；
（四）法律、法规和部门规章规定的其他情形。
任一情形 · 「巡游车经营者有下列情形之一的，原审批部门应当按照有关规定收回巡游车经营权和道路运输经营许可证、道路运输证：」
-/
def check_339beb2e424b_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_339beb2e424b_12 (x1 x2 x3 x4 : Bool) :
    check_339beb2e424b_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_339beb2e424b_12, and_assoc]
example : (check_339beb2e424b_12 false false false false, check_339beb2e424b_12 false false false true, check_339beb2e424b_12 true false false false) =
    (false, true, true) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第十八条　市交通运输主管部门应当自受理申请之日起二十日内，作出准予或者不予行政许可的决定。二十日内不能作出决定的，经实施机关负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。作出准予行政许可决定的，核发网络预约出租汽车经营许可证。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_339beb2e424b_18 := remaining .day 20
theorem rule_339beb2e424b_18 (used : Nat) :
    (∃ r : Int, check_339beb2e424b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_339beb2e424b_18 .day 19, check_339beb2e424b_18 .day 20, check_339beb2e424b_18 .day 21, check_339beb2e424b_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第十九条　网络预约出租汽车经营许可证期限为四年。期限届满需要继续经营的，网约车平台公司应当在有效期届满三十日前向原审批部门提出申请，原审批部门应当自受理申请之日起二十日内依法作出是否准予延续的决定。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_339beb2e424b_19 := remaining .day 20
theorem rule_339beb2e424b_19 (used : Nat) :
    (∃ r : Int, check_339beb2e424b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_339beb2e424b_19 .day 19, check_339beb2e424b_19 .day 20, check_339beb2e424b_19 .day 21, check_339beb2e424b_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第四十二条　市、县级人民政府交通运输主管部门应当建立健全乘客投诉、举报处理制度，受理乘客投诉举报后，应当及时调查处理并在十日内办结；情况复杂的，应当在三十日内办结；应当由其他部门或者单位处理的，及时移送。
日数余量 · 「三十日内」
-/
def check_339beb2e424b_42 := remaining .day 30
theorem rule_339beb2e424b_42 (used : Nat) :
    (∃ r : Int, check_339beb2e424b_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_339beb2e424b_42 .day 29, check_339beb2e424b_42 .day 30, check_339beb2e424b_42 .day 31, check_339beb2e424b_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第四十五条　网约车聚合平台不履行核验登记义务、接入未取得交通运输主管部门许可的网约车平台公司的，由交通运输主管部门责令限期改正；逾期不改正的，处以二万元以上十万元以下的罚款；情节严重的，责令停业整顿，并处十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_339beb2e424b_45 := inBand 2000000 10000000
theorem rule_339beb2e424b_45 (fen : Nat) :
    check_339beb2e424b_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_339beb2e424b_45 1999999, check_339beb2e424b_45 2000000, check_339beb2e424b_45 10000000, check_339beb2e424b_45 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第四十六条　出租汽车驾驶员有下列行为的，由市、县级交通运输主管部门责令改正，处以二百元以上五百元以下的罚款：
（一）途中甩客或者故意绕道行驶；
（二）不按照规定使用出租汽车相关设备；
（三）不按照规定使用文明用语，车容车貌不符合要求；
（四）未经乘客同意搭载其他乘客；
（五）不按照规定出具相应车费票据；
（六）对举报、投诉其服务质量或者对其服务作出不满意评价的乘客实施报复；
（七）网约车驾驶员未经约车人或者乘客同意，无正当理由未按照承诺到达约定地点提供预约服务；
（八）巡游车驾驶员不按照规定使用计程计价设备、违规收费，或者网约车驾驶员违规收费；
（九）巡游车驾驶员在机场、车站、码头、旅游景区、旅游集散地等公共场所不服从调度私自揽客；
（十）巡游车驾驶员无正当理由拒绝载客，或者网约车驾驶员违反规定巡游揽客。
出租汽车驾驶员违反规定的，由出租汽车经营者加强继续教育；情节严重的，市、县级交通运输主管部门应当对其延期注册。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_339beb2e424b_46 := inBand 20000 50000
theorem rule_339beb2e424b_46 (fen : Nat) :
    check_339beb2e424b_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_339beb2e424b_46 19999, check_339beb2e424b_46 20000, check_339beb2e424b_46 50000, check_339beb2e424b_46 50001) =
    (false, true, true, false) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第四十八条　对在非巡游车上使用巡游车车体颜色、专用标志、计价器的，由市、县级人民政府交通运输主管部门责令限期改正，没收相关专用标志、计价器，并处三千元以上一万元以下的罚款。
出租汽车驾驶员在驾驶中有拨打接听手持电话或者观看视频等妨碍安全驾驶行为的，由公安机关交通管理部门处以警告或者五十元罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_339beb2e424b_48 := inBand 300000 1000000
theorem rule_339beb2e424b_48 (fen : Nat) :
    check_339beb2e424b_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_339beb2e424b_48 299999, check_339beb2e424b_48 300000, check_339beb2e424b_48 1000000, check_339beb2e424b_48 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文
第十一条　地名命名、更名后，由地名批准机关自批准之日起十五日内按照下列规定报送备案：
（一）市、县级人民政府批准的地名报送上一级人民政府备案，备案材料径送上一级人民政府民政部门；
（二）市、县级人民政府民政部门批准的地名报送上一级人民政府民政部门备案；
（三）其他有关部门批准的地名报送同级人民政府民政部门备案。
地名批准机关在报送备案时，通过国家地名信息库填写地名备案登记表，并提交备案材料的扫描件或者其他数字化格式文档。
日数余量 · 「自批准之日起十五日内」
-/
def check_314aa3062457_11 := remaining .day 15
theorem rule_314aa3062457_11 (used : Nat) :
    (∃ r : Int, check_314aa3062457_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_314aa3062457_11 .day 14, check_314aa3062457_11 .day 15, check_314aa3062457_11 .day 16, check_314aa3062457_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文
第二十四条　违反本条例第十四条规定，未使用或者未规范使用标准地名的，由市、县级人民政府民政部门或者其他有关部门责令限期改正；逾期不改正的，对违法单位通报批评，并通知有关主管部门依法处理；对违法单位的法定代表人或者主要负责人、直接负责的主管人员和其他直接责任人员，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_314aa3062457_24 := inBand 200000 1000000
theorem rule_314aa3062457_24 (fen : Nat) :
    check_314aa3062457_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_314aa3062457_24 199999, check_314aa3062457_24 200000, check_314aa3062457_24 1000000, check_314aa3062457_24 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文
第二十五条　擅自设置、拆除、移动、涂改、遮挡、损毁地名标志的，由地名标志设置和管理部门责令改正，并对责任人员处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_314aa3062457_25 := inBand 100000 500000
theorem rule_314aa3062457_25 (fen : Nat) :
    check_314aa3062457_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_314aa3062457_25 99999, check_314aa3062457_25 100000, check_314aa3062457_25 500000, check_314aa3062457_25 500001) =
    (false, true, true, false) := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文
第二十七条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_314aa3062457_27 := reached 20260901
theorem rule_314aa3062457_27 (d : Nat) (h : check_314aa3062457_27 d) (later : Nat) (le : d ≤ later) :
    check_314aa3062457_27 later := reached_later h le
example : ¬ check_314aa3062457_27 20260831 ∧ check_314aa3062457_27 20260901 := by
  unfold check_314aa3062457_27 reached
  decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第四十六条　经批准的本市法规，应当自批准之日起十五日内由常委会发布公告予以公布，并在常委会公报、唐山人大网和本市行政区域发行的报纸上刊登。在常委会公报上刊登的法规文本为标准文本。
公告由常委会主任或者由其授权的秘书长签发，公告应当载明该法规的制定及批准机关、通过及批准日期、施行日期、批准决定、文本及说明。被修改的法规，应当公布新的法规文本。法规应当明确规定施行日期，新制定的法规或者修改内容比较多的法规，公布的施行时间应当包含实施准备时间，一般为三个月；修改内容比较少的法规或者废止的法规，可以自公布之日起施行。
法规标题的题注应当载明制定及批准机关、通过日期、施行日期。经过修改的法规，应当依次载明修改及批准机关、修改日期、施行日期。法规修改前没有明确施行日期的，在公布新的法规文本或者编印法规汇编时应当依次注明修改前后的施行日期。
日数余量 · 「自批准之日起十五日内」
-/
def check_f42f8f9dbd44_46 := remaining .day 15
theorem rule_f42f8f9dbd44_46 (used : Nat) :
    (∃ r : Int, check_f42f8f9dbd44_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f42f8f9dbd44_46 .day 14, check_f42f8f9dbd44_46 .day 15, check_f42f8f9dbd44_46 .day 16, check_f42f8f9dbd44_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第五十三条　法规规定明确要求市政府或者有关部门对专门事项作出配套的具体规定的，市政府或者有关部门应当自法规施行之日起一年内作出规定、依法公布，并在公布后的三十日内报常委会备案。法规对配套的具体规定制定期限另有规定的，从其规定。
市政府或者有关部门未能在期限内作出配套的具体规定的，应当向主任会议报告并说明情况。
日数余量 · 「三十日内」
-/
def check_f42f8f9dbd44_53 := remaining .day 30
theorem rule_f42f8f9dbd44_53 (used : Nat) :
    (∃ r : Int, check_f42f8f9dbd44_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f42f8f9dbd44_53 .day 29, check_f42f8f9dbd44_53 .day 30, check_f42f8f9dbd44_53 .day 31, check_f42f8f9dbd44_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第五十七条　有下列情形之一的，应当进行本市地方性法规、政府规章清理：
（一）全国人大常委会、国务院、省人大常委会、省政府明确要求进行清理的；
（二）制定、修改或者废止法律、行政法规、省地方性法规、省政府规章，需要修改或者废止有关地方性法规、政府规章的；
（三）因经济社会发展、重大政策调整，地方性法规、政府规章存在明显不适应情形的；
（四）地方性法规之间、政府规章之间对同一事项规定不一致或者不协调的；
（五）其他原因需要进行清理的。
任一情形 · 「有下列情形之一的，应当进行本市地方性法规、政府规章清理：」
-/
def check_f42f8f9dbd44_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f42f8f9dbd44_57 (x1 x2 x3 x4 x5 : Bool) :
    check_f42f8f9dbd44_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f42f8f9dbd44_57, and_assoc]
example : (check_f42f8f9dbd44_57 false false false false false, check_f42f8f9dbd44_57 false false false false true, check_f42f8f9dbd44_57 true false false false false) =
    (false, true, true) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第四十七条　变更规划条件有下列情形之一的，市、县（市）人民政府城乡规划主管部门不得批准：
（一）不符合控制性详细规划的；
（二）不符合乡规划、村庄规划的；
（三）国家规定不得改变规划条件的其他情形。
任一情形 · 「变更规划条件有下列情形之一的，市、县（市）人民政府城乡规划主管部门不得批准：」
-/
def check_67ab0d795a1d_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_67ab0d795a1d_47 (x1 x2 x3 : Bool) :
    check_67ab0d795a1d_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_67ab0d795a1d_47, and_assoc]
example : (check_67ab0d795a1d_47 false false false, check_67ab0d795a1d_47 false false true, check_67ab0d795a1d_47 true false false) =
    (false, true, true) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第四十八条　以出让方式取得国有土地使用权的建设项目，建设单位或者个人向市、县（市）人民政府城乡规划主管部门领取建设用地规划许可证，应当提交下列材料：
（一）建设用地规划许可申请；
（二）建设项目批准或者核准、备案文件；
（三）国有建设用地使用权出让合同；
（四）标示拟用地范围的一比一千或者一比五百现状地形图；
（五）法律、法规规定的其他材料。
经审查符合要求的，城乡规划主管部门应当自受理之日起二十个工作日内核发建设用地规划许可证。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_67ab0d795a1d_48 := remaining .workday 20
theorem rule_67ab0d795a1d_48 (used : Nat) :
    (∃ r : Int, check_67ab0d795a1d_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_67ab0d795a1d_48 .workday 19, check_67ab0d795a1d_48 .workday 20, check_67ab0d795a1d_48 .workday 21, check_67ab0d795a1d_48 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第四十九条　以划拨方式提供国有土地使用权的建设项目，建设单位向市、县（市）人民政府城乡规划主管部门申请办理建设用地规划许可证，应当提交下列材料：
（一）建设用地规划许可申请；
（二）建设项目批准或者核准、备案文件；
（三）建设项目选址意见书；
（四）标示拟用地范围的一比一千或者一比五百现状地形图；
（五）法律、法规规定的其他材料。
城乡规划主管部门应当现场踏勘，核实建设用地位置和界限。经审查符合要求的，应当自受理之日起二十个工作日内核发建设用地规划许可证，并附具规划条件及有关技术规定要求。
市、县（市）人民政府土地主管部门应当及时将划拨土地的情况向本级人民政府城乡规划主管部门通报。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_67ab0d795a1d_49 := remaining .workday 20
theorem rule_67ab0d795a1d_49 (used : Nat) :
    (∃ r : Int, check_67ab0d795a1d_49 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_67ab0d795a1d_49 .workday 19, check_67ab0d795a1d_49 .workday 20, check_67ab0d795a1d_49 .workday 21, check_67ab0d795a1d_49 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第五十四条　在城市、镇规划区内进行建筑工程建设，申请办理建设工程规划许可证，建设单位或者个人应当提交下列材料：
（一）建设工程规划许可申请；
（二）使用土地有关证明文件；
（三）经审查的建筑工程设计方案或者修建性详细规划；
（四）法律、法规规定的其他材料。
对相关手续齐全、符合规划条件及相关规范要求的，市、县（市）人民政府城乡规划主管部门、省人民政府授权的镇人民政府应当自受理之日起二十个工作日内核发建设工程规划许可证。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_67ab0d795a1d_54 := remaining .workday 20
theorem rule_67ab0d795a1d_54 (used : Nat) :
    (∃ r : Int, check_67ab0d795a1d_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_67ab0d795a1d_54 .workday 19, check_67ab0d795a1d_54 .workday 20, check_67ab0d795a1d_54 .workday 21, check_67ab0d795a1d_54 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第五十五条　在城市、镇规划区内进行市政工程建设，申请办理建设工程规划许可证，建设单位应当提交下列材料：
（一）项目批准、核准、备案文件；
（二）市政工程设计方案；
（三）法律、法规规定的其他材料。
对相关手续齐全，符合规划条件及相关规范要求的，市、县（市）人民政府城乡规划主管部门、省人民政府授权的镇人民政府应当自受理之日起二十个工作日内核发建设工程规划许可证。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_67ab0d795a1d_55 := remaining .workday 20
theorem rule_67ab0d795a1d_55 (used : Nat) :
    (∃ r : Int, check_67ab0d795a1d_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_67ab0d795a1d_55 .workday 19, check_67ab0d795a1d_55 .workday 20, check_67ab0d795a1d_55 .workday 21, check_67ab0d795a1d_55 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第五十六条　在乡、村庄规划区内兴办企业、公益事业，建设乡村公共设施、集中村民住宅等工程，按照下列规定办理乡村建设规划许可证：
（一）申请人持项目占用土地权属村庄的村民委员会意见，市、县（市）人民政府土地主管部门的土地预审意见、拟建位置的地形图或者范围图，向占用土地所在镇、乡人民政府申请乡村建设规划条件。镇、乡人民政府在十个工作日内提出初步意见，报市、县（市）人民政府城乡规划主管部门。市、县（市）人民政府城乡规划主管部门在十个工作日内提出建设用地位置、允许建设范围、建筑高度等乡村建设规划条件。
（二）申请人持项目批准或者核准、备案文件、占用土地权属证明文件、市或者县（市）人民政府土地主管部门的土地预审意见、本村村民会议或者村民代表会议同意建设的意见、建设工程设计方案等相关材料，向占用土地所在镇或者乡人民政府提交乡村建设规划许可申请。
（三）镇、乡人民政府自受理申请之日起十个工作日内，依据乡村建设规划条件，提出初审意见，报市或者县（市）人民政府城乡规划主管部门审查。
（四）市、县（市）人民政府城乡规划主管部门自收到初审意见之日起十五个工作日内，对符合城乡规划的核发乡村建设规划许可证。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_67ab0d795a1d_56 := remaining .workday 10
theorem rule_67ab0d795a1d_56 (used : Nat) :
    (∃ r : Int, check_67ab0d795a1d_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_67ab0d795a1d_56 .workday 9, check_67ab0d795a1d_56 .workday 10, check_67ab0d795a1d_56 .workday 11, check_67ab0d795a1d_56 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第五十七条　村民在乡、村庄规划区内集体土地上，申请新宅基地建设住宅的，按照下列规定办理乡村建设规划许可证：
（一）申请人持本村村民身份证明和户口本、占用土地权属证明文件、宅院总平面图、本村村民委员会同意的意见等有关材料，向新宅基地所在镇、乡人民政府提交乡村建设规划许可申请。其中，二层（含二层）以上的住宅，还应当提供有相应资质的设计单位设计的总平面图。
（二）镇、乡人民政府自受理之日起十个工作日内，提出初审意见，报市、县（市）人民政府城乡规划主管部门审查。
（三）市、县（市）人民政府城乡规划主管部门自收到初审意见之日起十五个工作日内，对符合城乡规划的核发乡村建设规划许可证。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_67ab0d795a1d_57 := remaining .workday 10
theorem rule_67ab0d795a1d_57 (used : Nat) :
    (∃ r : Int, check_67ab0d795a1d_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_67ab0d795a1d_57 .workday 9, check_67ab0d795a1d_57 .workday 10, check_67ab0d795a1d_57 .workday 11, check_67ab0d795a1d_57 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第六十条　市、县（市）人民政府城乡规划主管部门或者镇、乡人民政府应当自核发建设工程规划许可证、乡村建设规划许可证之日起十个工作日内，在网站、报刊等媒体公布规划许可有关内容。
属于住宅建筑的，建设单位应当在房屋预售、销售场所公布规划条件、建设工程规划许可证、经审定的修建性详细规划和建设工程设计方案的总平面图。规划条件应当明确出让地块的位置、范围和面积，使用性质，容积率、建筑密度、建筑高度、建筑退让、绿地率、出入口方位、停车泊位，必须配置的公共服务设施和市政基础设施，地下空间开发利用等规划要求，同步建设的公共服务设施和市政基础设施的建设时序。公布期限截止于建设项目通过规划条件核实之日。
工作日数余量 · 「自核发建设工程规划许可证、乡村建设规划许可证之日起十个工作日内」
-/
def check_67ab0d795a1d_60 := remaining .workday 10
theorem rule_67ab0d795a1d_60 (used : Nat) :
    (∃ r : Int, check_67ab0d795a1d_60 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_67ab0d795a1d_60 .workday 9, check_67ab0d795a1d_60 .workday 10, check_67ab0d795a1d_60 .workday 11, check_67ab0d795a1d_60 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第六十五条　在城市、镇规划区内进行临时建设，建设单位应当持临时建设工程规划许可申请、使用土地的有关证明文件、工程设计方案图，法律、法规规定的其他材料，向市、县（市）人民政府城乡规划主管部门申请核发临时建设工程规划许可证。市、县（市）人民政府城乡规划主管部门应当在二十个工作日内作出是否同意的决定。
工作日数余量 · 「二十个工作日内」
-/
def check_67ab0d795a1d_65 := remaining .workday 20
theorem rule_67ab0d795a1d_65 (used : Nat) :
    (∃ r : Int, check_67ab0d795a1d_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_67ab0d795a1d_65 .workday 19, check_67ab0d795a1d_65 .workday 20, check_67ab0d795a1d_65 .workday 21, check_67ab0d795a1d_65 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第六十六条　有下列情形之一的，市、县（市）人民政府城乡规划主管部门不得办理临时建设工程规划许可证：
（一）历史文化街区核心保护范围内的；
（二）影响近期建设规划实施的；
（三）影响道路交通、公共安全、市容等公共利益的；
（四）侵占绿地、水面、广场、公共停车场等公共活动场地的；
（五）侵占电力、通信、人防、地震观测、气象观测、防洪保护区域或者压占城市地下管线的；
（六）侵占军事用地的；
（七）法律、法规禁止的其他情形。
任一情形 · 「有下列情形之一的，市、县（市）人民政府城乡规划主管部门不得办理临时建设工程规划许可证：」
-/
def check_67ab0d795a1d_66 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_67ab0d795a1d_66 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_67ab0d795a1d_66 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_67ab0d795a1d_66, and_assoc]
example : (check_67ab0d795a1d_66 false false false false false false false, check_67ab0d795a1d_66 false false false false false false true, check_67ab0d795a1d_66 true false false false false false false) =
    (false, true, true) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第二十条　总表收费的居民住宅小区，向供水单位移交供水设施的，应当符合下列条件：
（一）供水设施移交申请书；
（二）结清水费，并移交收费台账等基础资料；
（三）供水设施技术图纸等相关资料齐全；
（四）供水设施完好，符合国家规定的标准；
（五）一户一表、水表出户、计量到户。
全部条件 · 「总表收费的居民住宅小区，向供水单位移交供水设施的，应当符合下列条件：」
-/
def check_8f7c494d0a49_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8f7c494d0a49_20 (x1 x2 x3 x4 x5 : Bool) :
    check_8f7c494d0a49_20 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8f7c494d0a49_20, and_assoc]
example : (check_8f7c494d0a49_20 true true true true true, check_8f7c494d0a49_20 true true true true false, check_8f7c494d0a49_20 false true true true true) =
    (true, false, false) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第二十一条　城市供水实行特许经营制度。供水单位从事供水经营，应当具备下列条件：
（一）依法取得企业法人资格、取水许可、生活饮用水卫生许可、供水特许经营权；
（二）有符合国家标准的取水、制水、输配水设施；
（三）供水水质符合国家生活饮用水卫生标准；
（四）有合格的从业人员；
（五）有与供应规模相适应的应急处理能力；
（六）有保证安全、稳定供水的规章制度；
（七）法律、法规规定的其他条件。
全部条件 · 「供水单位从事供水经营，应当具备下列条件：」
-/
def check_8f7c494d0a49_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_8f7c494d0a49_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8f7c494d0a49_21 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_8f7c494d0a49_21, and_assoc]
example : (check_8f7c494d0a49_21 true true true true true true true, check_8f7c494d0a49_21 true true true true true true false, check_8f7c494d0a49_21 false true true true true true true) =
    (true, false, false) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第二十二条　供水单位应当遵守下列规定：
（一）实行计划用水管理，保障供水不间断供应，不得擅自停水；
（二）在供水管道、输水管线及其附属设施的安全保护范围内设置警示标志，定期巡视，保障供水安全；按照国家规定设置供水管网测压点，做好水压监测，保证供水管网压力符合规定的标准；
（三）设立用户服务中心，全面负责供水经营与服务等各方面的业务受理。用户服务中心应当建立首问负责、限时办结等制度，公开业务受理范围、办事程序、受理时限、服务承诺、投诉电话以及收费标准等服务内容；不予受理的业务应当明确告知不予受理的理由；
（四）设置供水服务热线，二十四小时接受用户咨询、求助及投诉。受理用户咨询与投诉后应当在两小时内作出答复，并在五个工作日内处理完毕；在处理期限内不能解决的，应当向用户说明原因，提出处理方案，并在承诺时限内处理完毕；
（五）主动接受社会各界监督。建立健全义务监督员制度，每年通过发放调查问卷、召开座谈会等形式征求用户的意见和建议。
工作日数余量 · 「五个工作日内」
-/
def check_8f7c494d0a49_22 := remaining .workday 5
theorem rule_8f7c494d0a49_22 (used : Nat) :
    (∃ r : Int, check_8f7c494d0a49_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8f7c494d0a49_22 .workday 4, check_8f7c494d0a49_22 .workday 5, check_8f7c494d0a49_22 .workday 6, check_8f7c494d0a49_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第三十条　供水单位应当与用户签订供水用水合同。供水用水合同的示范文本由城市供水主管部门会同市场监督管理部门制定公布。
用户应当按照合同约定及水价标准和计量数值按时交纳水费，不得拖欠和拒付。无正当理由不交纳水费的，供水单位及时催交；用户应当自接到水费催交通知之日起十五日内交纳水费，逾期拒不交纳的供水单位可以按照合同约定采取措施；用户足额补交欠费及恢复用水所发生的费用后，供水单位应当在四小时内恢复供水。
用户中止用水超过一年不办理相关手续的，供水单位可以按照自动销户处理。
日数余量 · 「自接到水费催交通知之日起十五日内」
-/
def check_8f7c494d0a49_30 := remaining .day 15
theorem rule_8f7c494d0a49_30 (used : Nat) :
    (∃ r : Int, check_8f7c494d0a49_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8f7c494d0a49_30 .day 14, check_8f7c494d0a49_30 .day 15, check_8f7c494d0a49_30 .day 16, check_8f7c494d0a49_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第五十条　供水单位违反本条例第九条第二款、第十一条、第二十二条、第二十四条、第三十四条规定的，由城市供水或者卫生健康行政主管部门按照各自职责，责令限期改正，逾期不改正的，可处以一万元以上三万元以下罚款；情节严重的，可处以三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8f7c494d0a49_50 := inBand 1000000 3000000
theorem rule_8f7c494d0a49_50 (fen : Nat) :
    check_8f7c494d0a49_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8f7c494d0a49_50 999999, check_8f7c494d0a49_50 1000000, check_8f7c494d0a49_50 3000000, check_8f7c494d0a49_50 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第五十三条　建设单位违反本条例第十九条第一项规定，未按照一户一表、水表出户、计量到户的要求进行设计和施工的，由城市供水主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下的罚款。
建设单位、设计单位、施工单位违反本条例第十九条第二项或者第二十六条第五款规定，供水工程或者节水设施使用国家和省明令禁用或者淘汰的不合格材料或者用水器具的，由城市供水、住房和城乡建设等主管部门依照《建设工程质量管理条例》等有关法律法规的规定予以处罚。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_8f7c494d0a49_53 := inBand 3000000 10000000
theorem rule_8f7c494d0a49_53 (fen : Nat) :
    check_8f7c494d0a49_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_8f7c494d0a49_53 2999999, check_8f7c494d0a49_53 3000000, check_8f7c494d0a49_53 10000000, check_8f7c494d0a49_53 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第五十四条　单位和个人违反本条例第二十八条第一项、第二项、第三项、第四项规定的，由城市供水主管部门责令限期改正，并可处以三万元以上五万元以下罚款；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任。
违反第五项规定的，由城市供水主管部门予以制止，给予批评教育或者警告；造成损失的，责令恢复原状或者赔偿损失，可处一百元以上二百元以下的罚款；情节较重的，处以二百元以上五百元以下的罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_8f7c494d0a49_54 := inBand 3000000 5000000
theorem rule_8f7c494d0a49_54 (fen : Nat) :
    check_8f7c494d0a49_54 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_8f7c494d0a49_54 2999999, check_8f7c494d0a49_54 3000000, check_8f7c494d0a49_54 5000000, check_8f7c494d0a49_54 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第五十五条　单位和个人违反本条例第二十九条第一项、第二项规定的，由城市供水主管部门责令限期改正，并可处以五千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
违反第三项、第八项、第九项规定的，由城市供水主管部门责令限期改正，并可处一千元以上三千元以下的罚款。
违反第四项规定的，由城市供水主管部门责令限期改正，并可处以三千元以上一万元以下罚款；情节较重的，处以一万元以上三万元以下罚款。
违反第五项规定的，由城市供水主管部门责令改正，补交水费，并可处以三千元以上一万元以下罚款；情节较重的，处以一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
违反第六项规定的，由城市供水主管部门责令限期改正，并可处以三千元以上一万元以下罚款；情节较重的，处以一万元以上三万元以下罚款；情节严重的，处以三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
违反第七项规定的，由城市供水行政主管部门责令限期改正，并可处以五千元以上一万元以下罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_8f7c494d0a49_55 := inBand 100000 300000
theorem rule_8f7c494d0a49_55 (fen : Nat) :
    check_8f7c494d0a49_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_8f7c494d0a49_55 99999, check_8f7c494d0a49_55 100000, check_8f7c494d0a49_55 300000, check_8f7c494d0a49_55 300001) =
    (false, true, true, false) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第五十六条　单位和个人违反本条例第三十七条第三款规定的，由城管综合执法部门责令限期改正，对单位处以五千元以上一万五千元以下罚款；情节严重的，处以二万元以上五万元以下罚款；对个人处以警告或者二百元以上五百元以下罚款；经责令改正拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_8f7c494d0a49_56 := inBand 2000000 5000000
theorem rule_8f7c494d0a49_56 (fen : Nat) :
    check_8f7c494d0a49_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_8f7c494d0a49_56 1999999, check_8f7c494d0a49_56 2000000, check_8f7c494d0a49_56 5000000, check_8f7c494d0a49_56 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第五十八条　二次供水设施维护单位违反本条例四十七条、第四十八条、第四十九条规定的，由城市供水或者卫生健康行政主管部门按照各自职责，责令限期改正，并处罚款；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任：
（一）未定期对各类储水设施清洗消毒的，处以三万元罚款；
（二）清洗消毒三日前未在供水区域内发布公告的，处以三千元罚款；
（三）未将水质检测情况在显著位置向用户进行公示的，处以五千元以上一万元以下罚款；
（四）从事清洗消毒的工作人员和管理人员，没有经过卫生知识培训的，或者没有取得健康证明上岗的，处以一万元以上三万元以下罚款；情节较重的，处以三万元以上五万元以下罚款；
（五）水质受到污染没有及时向有关管理部门报告的，处以五千元以上一万元以下罚款；
（六）水质受到污染没有消除污染或者没有经过检验合格即恢复供水的，处以三万元罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8f7c494d0a49_58 := inBand 1000000 3000000
theorem rule_8f7c494d0a49_58 (fen : Nat) :
    check_8f7c494d0a49_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8f7c494d0a49_58 999999, check_8f7c494d0a49_58 1000000, check_8f7c494d0a49_58 3000000, check_8f7c494d0a49_58 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第十二条　城市建筑物、构筑物或者其他设施、场所的所有权人是城市市容和环境卫生责任人。所有权人、使用人、管理人之间约定管理责任的，从其约定。
城市市容和环境卫生责任人负有下列责任：
（一）保持按照规定设置的设施整洁、完好；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、渣土、杂草，无污渍及其他废弃物；
（三）按照规定向城市市容和环境卫生主管部门申报垃圾产量；
（四）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱拉线缆、乱设地桩地锁等行为；
（五）遇降雪天气，及时清扫和铲除积雪；
（六）保持绿地植物正常生长、无缺株短苗、无黄土裸露，无明显病虫害、无垃圾杂物；
（七）协助维护责任区内市容和环境卫生相关秩序。
城市市容和环境卫生责任人对责任区范围内的积雪应当及时清除和铲除，违反规定的，责令改正；拒不改正的，处以五十元以上二百元以下罚款。对责任区内的垃圾、粪便应当及时清运，并依照城市市容和环境卫生主管部门规定的时间、地点、方式倾倒，违反规定随意倾倒、抛撒、堆放垃圾、粪便、污水的，责令改正，对单位处以五万元以上五十万元以下罚款，对个人处以一百元以上五百元以下罚款。
责任人对责任区内违反市容和环境卫生管理规定的行为应当予以制止并向有关部门报告。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_2c9bd2872cb0_12 := inBand 5000 20000
theorem rule_2c9bd2872cb0_12 (fen : Nat) :
    check_2c9bd2872cb0_12 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2c9bd2872cb0_12 4999, check_2c9bd2872cb0_12 5000, check_2c9bd2872cb0_12 20000, check_2c9bd2872cb0_12 20001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第十三条　城区公共场所、建筑物、构筑物和各种设施应当保持完好、整洁、美观。
任何单位和个人不得擅自在公共场所、城市建筑物、构筑物及其他载体上悬挂、张贴宣传品、广告。经城市市容和环境卫生主管部门批准的户外宣传活动，期满后应当及时撤除。违反规定的，责令改正；拒不改正的，每处处以一百元以上五百元以下罚款。
禁止在城市建筑物、构筑物、地面或其他载体上涂写、刻画、喷涂或者擅自悬挂、张贴标语及宣传品、小广告。违反规定的，责令改正，可以处警告；不能清除或者采取其他补救措施的，对具体行为实施者处以五十元以上二百元以下罚款；对组织者没收非法财物和违法所得，处以二万元以上五万元以下罚款。
标语、宣传品和广告的内容违反公安、市场监督管理、卫生健康等方面法律、法规规定的，由相关部门依法处理。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2c9bd2872cb0_13 := inBand 10000 50000
theorem rule_2c9bd2872cb0_13 (fen : Nat) :
    check_2c9bd2872cb0_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2c9bd2872cb0_13 9999, check_2c9bd2872cb0_13 10000, check_2c9bd2872cb0_13 50000, check_2c9bd2872cb0_13 50001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第十四条　在城区设置各类户外广告（含电子显示屏，下同）及牌匾标识，应当符合城市户外广告专项规划，与周边环境相适应，兼顾昼夜景观。
设置大型户外广告应当由行政审批部门批准；设置中、小型户外广告应当经城市市容和环境卫生主管部门审查同意。未经行政审批部门批准或者城市市容和环境卫生主管部门同意，擅自设置户外广告或者户外广告设置的位置、形式、规格等内容不符合要求，影响市容的，责令限期清理、拆除或者采取其他补救措施；逾期未改正的，对设置大型户外广告的处以五千元以上一万元以下罚款，对设置中型户外广告的处以二千元以上五千元以下罚款，对设置小型户外广告的处以一千元以上二千元以下罚款。
户外广告规格的界定，按照国家关于城市容貌标准的相关规定执行。
牌匾标识设置的位置、规格、样式应当报经城市市容和环境卫生主管部门同意。经营场所或者单位设置的牌匾标识、招牌数量应当符合国家关于城市户外广告和招牌设施技术标准的相关规定。未经城市市容和环境卫生主管部门同意，擅自设置或者更改设置位置、设计规格、样式的，责令限期清理、拆除或者采取其他补救措施；逾期未改正的，处以一千元以上二千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2c9bd2872cb0_14 := inBand 500000 1000000
theorem rule_2c9bd2872cb0_14 (fen : Nat) :
    check_2c9bd2872cb0_14 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2c9bd2872cb0_14 499999, check_2c9bd2872cb0_14 500000, check_2c9bd2872cb0_14 1000000, check_2c9bd2872cb0_14 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第二十条　施工作业应当符合下列规定：
（一）在作业范围内采取封闭或者符合规范的硬质围挡等措施；因施工安全、公共利益或者工艺要求等特殊原因无法封闭的，应当设置警示标志并采取其他有效防护措施；
（二）临街施工现场周围设置安全护栏和围蔽设施，围挡设施外保持整洁，无垃圾、杂物和积土；
（三）围蔽设施设置期限应当与工程施工合同约定工期一致，并在显著位置予以公示。工程施工周期调整的，建设单位应当同步更新公示；
（四）围蔽设施应当按照最小面积、最短时限、最优位置、最适时机原则，并根据工程进展，及时动态调整缩小占地面积和设置期限；
（五）施工现场应当设置密闭式生活垃圾收集设施和临时性公共厕所；
（六）进出施工现场的建筑垃圾运输车辆应当按照城市建筑垃圾处置核准文件上确定的时间和路线行驶；
（七）委托有资质的运输单位及时清运垃圾和粪便，保证垃圾、粪便的正常清运和下水道的畅通，并符合安全标准；
（八）开工前，向城市市容和环境卫生主管部门申报生活垃圾、建筑垃圾产量、收集方式和清运时间；
（九）回填土密闭苫盖，堆积高度不得超过地面三米；
（十）拆除建筑物、构筑物应当采取防尘降尘降噪措施；
（十一）施工出入口和施工现场道路进行硬化，设置车辆清洗装置和震动设施并及时维修，维持良好运行；
（十二）驶离施工现场的车辆应当进行车体、轮胎等清洗，保持清洁，并符合散体运输车辆相关要求；
（十三）施工排水应当符合相关规定，不得外泄污染路面；
（十四）停工场地物品摆放有序，并符合安全标准；
（十五）工程竣工后及时拆除相关设施，清理和平整场地；
（十六）施工占用城市道路的，不得影响车辆、行人正常通行。
违反第一项、第十三项至第十六项规定的，责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款。违反第二项、第九项至第十二项规定的，责令改正，处以一万元以上十万元以下罚款；拒不改正的，责令停工整治。违反第三项至第六项规定的，责令改正。违反第七项、第八项规定的，责令改正，处以十万元以上一百万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2c9bd2872cb0_20 := inBand 100000 500000
theorem rule_2c9bd2872cb0_20 (fen : Nat) :
    check_2c9bd2872cb0_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2c9bd2872cb0_20 99999, check_2c9bd2872cb0_20 100000, check_2c9bd2872cb0_20 500000, check_2c9bd2872cb0_20 500001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第二十二条　园林绿化部门、责任单位或者个人应当保障临街树木、绿篱、花坛、草坪的整洁、美观，及时清除废弃物；违反规定的，责令限期清除；逾期未清除的，处以每平方米十元以上五十元以下罚款。
公园、广场管理单位应当维护市民游园安全和秩序。除老、幼、病、残者专用的非机动车和自行车外，其他车辆不得擅自进入公园广场，违反规定的，责令改正。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_2c9bd2872cb0_22 := inBand 1000 5000
theorem rule_2c9bd2872cb0_22 (fen : Nat) :
    check_2c9bd2872cb0_22 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_2c9bd2872cb0_22 999, check_2c9bd2872cb0_22 1000, check_2c9bd2872cb0_22 5000, check_2c9bd2872cb0_22 5001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第二十三条　城市内运输散体、流体的交通运输工具应当采取密闭、包扎、覆盖或者其他有效措施，防止物料遗撒、泄漏；其中运输渣土、矿石等易扬尘散体物料的，应当使用符合密闭要求的专用运输工具，并确保运输途中密闭装置处于有效闭合状态。
交通运输工具造成泄漏、遗撒的，责令限期清除，对污染责任人按照污染面积每平方米处以十元以上五十元以下罚款；泄漏、遗撒物已经或者将危害交通安全、造成环境污染，污染责任人自身无力清除或者经催告仍不履行的，城市市容和环境卫生主管部门可以代为清除或者委托没有利害关系的专业单位代为清除，所需费用由污染责任人承担。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_2c9bd2872cb0_23 := inBand 1000 5000
theorem rule_2c9bd2872cb0_23 (fen : Nat) :
    check_2c9bd2872cb0_23 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_2c9bd2872cb0_23 999, check_2c9bd2872cb0_23 1000, check_2c9bd2872cb0_23 5000, check_2c9bd2872cb0_23 5001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第二十八条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、食品包装袋等废弃物；
（三）乱丢电池、荧光灯管、电子显示屏等有毒、有害物品；
（四）焚烧树叶、垃圾或者其他产生烟尘污染的物质；
（五）占道加工、制作、修理等活动；
（六）在城市道路、广场等公共场所散发商品广告、商业宣传类物品，导致广告等物品随意丢弃或者可能影响市容环境卫生的行为；
（七）在街巷和居住区的公共区域从事商业性屠宰家畜家禽和加工肉类、水产品等活动；
（八）在当地人民政府明令禁止的区域、时段内露天烧烤食品或者为露天烧烤食品提供场地；
（九）其他影响环境卫生的行为。
违反前款第一项、第二项规定的，责令改正、采取补救措施，可以处警告，并处以二十元以上五十元以下罚款。违反前款第三项规定的，由城市市容和环境卫生主管部门、生态环境主管部门按照国家有关法律、法规规定处理。违反前款第四项规定的，责令改正，可以处五百元以上二千元以下罚款。违反前款第五项、第六项规定的，责令改正，拒不改正的，处以二百元以上一千元以下罚款。违反前款第七项规定的，责令改正，处以五百元以上二千元以下罚款。违反前款第八项规定的，责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_2c9bd2872cb0_28 := inBand 2000 5000
theorem rule_2c9bd2872cb0_28 (fen : Nat) :
    check_2c9bd2872cb0_28 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_2c9bd2872cb0_28 1999, check_2c9bd2872cb0_28 2000, check_2c9bd2872cb0_28 5000, check_2c9bd2872cb0_28 5001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第三十三条　城市生活垃圾实行集中处理和综合利用。城市生活垃圾的处理实行收费制度，产生生活垃圾的单位和个人应当依照有关规定缴纳城市生活垃圾处理费。
未按照规定缴纳生活垃圾处理费的单位和个人，责令限期改正；逾期不改正的，对单位可处以应缴纳生活垃圾处理费三倍以下且不超过三万元罚款；对个人可处以应缴纳生活垃圾处理费三倍以下且不超过一千元罚款。
未经批准从事城市生活垃圾经营性清扫、收集、运输、处置的企业，责令停止违法行为，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_2c9bd2872cb0_33 := inBand 500000 2000000
theorem rule_2c9bd2872cb0_33 (fen : Nat) :
    check_2c9bd2872cb0_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2c9bd2872cb0_33 499999, check_2c9bd2872cb0_33 500000, check_2c9bd2872cb0_33 2000000, check_2c9bd2872cb0_33 2000001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第三十四条　从事车辆清洗、修理以及废品收购和废弃物收集、运输作业，不按照规定操作，致使污水外流或者废弃物向外散落的，责令改正，对单位处以一千元以上三千元以下罚款，对个人处以五十元以上二百元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_2c9bd2872cb0_34 := inBand 100000 300000
theorem rule_2c9bd2872cb0_34 (fen : Nat) :
    check_2c9bd2872cb0_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_2c9bd2872cb0_34 99999, check_2c9bd2872cb0_34 100000, check_2c9bd2872cb0_34 300000, check_2c9bd2872cb0_34 300001) =
    (false, true, true, false) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第三十五条　城市市容和环境卫生专业规划确定的城市市容和环境卫生设施用地，任何单位和个人不得擅自变更。确需变更的，应当报原审批机关批准。
改建、扩建项目涉及公共环境卫生设施迁移、拆改的，应当先建后拆，满足原有服务区域环境卫生设施需要。
未经批准擅自拆除、迁移、改建、停用环境卫生设施或者改变环境卫生设施用途的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，情节严重的，处以五千元以上一万元以下罚款；擅自拆除、迁移、改建、停用垃圾转运站、公共厕所、作业点的，责令限期重建或者补建，并由有关部门按照相关法律、法规予以处罚。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2c9bd2872cb0_35 := inBand 500000 1000000
theorem rule_2c9bd2872cb0_35 (fen : Nat) :
    check_2c9bd2872cb0_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2c9bd2872cb0_35 499999, check_2c9bd2872cb0_35 500000, check_2c9bd2872cb0_35 1000000, check_2c9bd2872cb0_35 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第二十条　任何单位或者个人不得擅自砍伐树木。确需砍伐的，应当经属地行政审批部门按照规定程序批准后方可进行。行政审批部门应当在作出决定之日起三日内，将许可决定书及相关材料抄送城市绿化行政主管部门。
日数余量 · 「三日内」
-/
def check_5a6112abb562_20 := remaining .day 3
theorem rule_5a6112abb562_20 (used : Nat) :
    (∃ r : Int, check_5a6112abb562_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5a6112abb562_20 .day 2, check_5a6112abb562_20 .day 3, check_5a6112abb562_20 .day 4, check_5a6112abb562_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第二十二条　城市树木遮挡交通信号灯及指示牌、影响管线安全使用时，城市公安交通管理部门和管线管理单位应当向树木养护管理单位提出申请，由树木的养护管理单位按照兼顾树木的正常生长和管线安全使用的原则，限期修剪、处理，所需费用由申请单位承担。
因自然灾害等突发事件致使树木危及管线、建筑物或者其他设施的安全使用时，有关部门可先行修剪、扶正或者砍伐，并在五个工作日内向当地人民政府城市绿化行政主管部门报告。
工作日数余量 · 「五个工作日内」
-/
def check_5a6112abb562_22 := remaining .workday 5
theorem rule_5a6112abb562_22 (used : Nat) :
    (∃ r : Int, check_5a6112abb562_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5a6112abb562_22 .workday 4, check_5a6112abb562_22 .workday 5, check_5a6112abb562_22 .workday 6, check_5a6112abb562_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第三十五条　违反本条例第十三条规定，建设单位或者产权单位未按照要求进行临时绿化的，责令限期改正；逾期不改正的，按照临时绿化面积处每平方米一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_5a6112abb562_35 := inBand 10000 20000
theorem rule_5a6112abb562_35 (fen : Nat) :
    check_5a6112abb562_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_5a6112abb562_35 9999, check_5a6112abb562_35 10000, check_5a6112abb562_35 20000, check_5a6112abb562_35 20001) =
    (false, true, true, false) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第三十六条　违反本条例第十五条规定的，责令限期改正；逾期仍然达不到规定标准的，处每百平方米一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_5a6112abb562_36 := inBand 100000 300000
theorem rule_5a6112abb562_36 (fen : Nat) :
    check_5a6112abb562_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_5a6112abb562_36 99999, check_5a6112abb562_36 100000, check_5a6112abb562_36 300000, check_5a6112abb562_36 300001) =
    (false, true, true, false) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第四十一条　违反本条例第二十五条第一项、第二项规定的，责令停止违法行为，恢复原貌，赔偿损失，并按照下列规定处以罚款：
（一）违反第一项规定的，处所占绿地价值三倍以上五倍以下的罚款；
（二）违反第二项规定的，处五百元以上一千元以下罚款；造成树木死亡的，处树木基准价值五倍以上十倍以下的罚款。
违反本条例第二十五条第三项至第十三项规定的，责令改正；造成损失的，承担赔偿责任；情节轻微的，处以警告；情节较重的，按照下列规定处以罚款：
（一）违反第三项、第八项、第九项、第十项规定的，处三百元以上五百元以下的罚款；
（二）违反第四项规定的，处二百元以上五百元以下的罚款；
（三）违反第五项、第六项、第十一项、第十二项、第十三项规定的，处一百元以上一千元以下的罚款；
（四）违反第七项规定的，处树木基准价值两倍以上五倍以下的罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_5a6112abb562_41 := inBand 50000 100000
theorem rule_5a6112abb562_41 (fen : Nat) :
    check_5a6112abb562_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_5a6112abb562_41 49999, check_5a6112abb562_41 50000, check_5a6112abb562_41 100000, check_5a6112abb562_41 100001) =
    (false, true, true, false) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第四十二条　违反本条例第二十六条规定，擅自移植古树名木的，责令停止违法行为，限期恢复原状；逾期未改的，责令赔偿损失，并处以五千元以上一万元以下的罚款；非法购买古树名木的，没收树木或者其变卖所得，可以并处购买价一倍以上三倍以下的罚款；擅自砍伐古树名木或者擅自移植致使古树名木死亡的，处死亡古树名木价值三倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_5a6112abb562_42 := inBand 500000 1000000
theorem rule_5a6112abb562_42 (fen : Nat) :
    check_5a6112abb562_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5a6112abb562_42 499999, check_5a6112abb562_42 500000, check_5a6112abb562_42 1000000, check_5a6112abb562_42 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第四条　列入名录的重点排污单位和市生态环境主管部门确定的其他排污单位，应当安装、使用大气污染物排放自动监测设备，与生态环境主管部门的监控设备联网。
违反本规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万以下罚款；拒不改正的，责令停产整治；构成犯罪的，依法追究刑事责任：
（一）未按照规定安装、使用大气污染物排放自动监测设备或者未按照规定与生态环境主管部门的监控设备联网，并保证监测设备正常运行的；
（二）自动监测设备因故障不能正常运行，排污单位未按照规定向生态环境主管部门报告的；
（三）自动监测设备因故障不能正常运行，排污单位未按照规定报送人工监测数据的；
（四）侵占、破坏、损毁或者擅自移动、改变、拆除、闲置大气污染物排放自动监测设备的；
（五）篡改、伪造大气污染物自动监测数据的；
（六）未按照规定对所排放的工业废气和有毒有害大气污染物进行监测并保存原始监测记录的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_30e7bc99428b_4 := inBand 2000000 5000000
theorem rule_30e7bc99428b_4 (fen : Nat) :
    check_30e7bc99428b_4 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_30e7bc99428b_4 1999999, check_30e7bc99428b_4 2000000, check_30e7bc99428b_4 5000000, check_30e7bc99428b_4 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第五条　企业事业单位和其他生产经营者向大气排放污染物的，应当按照有关规定设置监测点位和采样监测平台并保持正常使用，接受生态环境主管部门或者其他监督管理部门的监督性监测。
违反本规定，未按照国家规定设置监测点位或者采样监测平台的，由生态环境主管部门或者其他监督管理部门责令限期改正；逾期不改正的，处一万元以上二万元以下罚款；情节较重的，处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_30e7bc99428b_5 := inBand 1000000 2000000
theorem rule_30e7bc99428b_5 (fen : Nat) :
    check_30e7bc99428b_5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_30e7bc99428b_5 999999, check_30e7bc99428b_5 1000000, check_30e7bc99428b_5 2000000, check_30e7bc99428b_5 2000001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第六条　工业生产企业应当加强精细化管理，采取集中收集处理措施，严格控制粉尘和气态污染物的排放，未采取集中收集处理措施，或者未采取密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物排放的，由生态环境主管部门或者其他监督管理部门责令改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下的罚款；拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并责令停产整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_30e7bc99428b_6 := inBand 2000000 5000000
theorem rule_30e7bc99428b_6 (fen : Nat) :
    check_30e7bc99428b_6 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_30e7bc99428b_6 1999999, check_30e7bc99428b_6 2000000, check_30e7bc99428b_6 5000000, check_30e7bc99428b_6 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第八条　机动车所有者或者使用者应当保持排放污染控制装置正常使用，不得拆除、闲置或者擅自更改。
机动车所有者或者使用者在车载排放诊断系统报警后，应当及时对机动车进行维修，确保车辆达到排放标准。
在用机动车应当符合国家机动车排放标准，并定期进行排放污染检测。生态环境主管部门可以在机动车集中停放地，对机动车污染物排放状况进行检查和抽测。
违反第一款规定，由生态环境主管部门责令改正，处五千元罚款；违反第二款规定，机动车所有者或者使用者在车载排放诊断系统报警后，未对机动车进行维修，车辆行驶超过二百公里的，由生态环境主管部门责令改正，处三百元罚款；违反第三款规定，在用机动车排放污染物超过规定排放标准的，由生态环境主管部门责令改正，处三百元以上一千元以下罚款；情节较重的，处一千元以上三千元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_30e7bc99428b_8 := inBand 30000 100000
theorem rule_30e7bc99428b_8 (fen : Nat) :
    check_30e7bc99428b_8 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_30e7bc99428b_8 29999, check_30e7bc99428b_8 30000, check_30e7bc99428b_8 100000, check_30e7bc99428b_8 100001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第十条　生态环境主管部门应当建立网上信息平台，将在本市行政区域内使用的重型柴油车、非道路移动机械的基础信息纳入平台，统一管理并对外公布。
具备条件的在用重型柴油车、重型燃气车应当按照规定安装远程排放管理车载终端并与生态环境主管部门联网。未按照规定安装远程排放管理车载终端的，由生态环境主管部门责令改正，处每辆车五千元的罚款；未按照规定与生态环境主管部门联网并保证车载终端正常运行的，由生态环境主管部门责令改正，对车辆所有者或者使用者处五百元以上二千元以下罚款。
在已划定的禁止使用高排放非道路移动机械区域内（以下简称禁用区）作业的工程机械（含挖掘机、装载机、平地机、铺路机、压路机、叉车等）应当安装尾气排放在线监控装置和电子定位系统并保证正常运行。生态环境主管部门会同住房和城乡建设、城市管理、交通运输、水利、市场监督管理等部门按照职责加强对非道路移动机械大气污染物排放状况的监督管理。对禁用区内工程机械未安装尾气排放在线监控装置和电子定位系统的，由生态环境主管部门责令改正，对工程机械所有者或者使用者处每台次五千元罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_30e7bc99428b_10 := inBand 50000 200000
theorem rule_30e7bc99428b_10 (fen : Nat) :
    check_30e7bc99428b_10 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_30e7bc99428b_10 49999, check_30e7bc99428b_10 50000, check_30e7bc99428b_10 200000, check_30e7bc99428b_10 200001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第十一条　运输渣土、砂石、建筑垃圾等易产生扬尘污染物料的车辆应当密闭并按照规定路线行驶，物料不得沿途散落或者飞扬。
违反本规定，运输渣土、砂石、建筑垃圾等易产生扬尘污染物料的车辆，未采取密闭或者其他措施防止物料遗撒的，在城市道路上，由城市管理综合行政执法部门责令改正，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；拒不改正的，不得上道路行驶。在公路上，由交通运输主管部门按照上述规定予以处罚。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_30e7bc99428b_11 := inBand 200000 500000
theorem rule_30e7bc99428b_11 (fen : Nat) :
    check_30e7bc99428b_11 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_30e7bc99428b_11 199999, check_30e7bc99428b_11 200000, check_30e7bc99428b_11 500000, check_30e7bc99428b_11 500001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第十二条　在城市规划区内或者人口集中地区和其他依法需要特殊保护的区域内，露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的，由县级人民政府确定的监督管理部门或者乡镇人民政府责令改正，对单位处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_30e7bc99428b_12 := inBand 1000000 3000000
theorem rule_30e7bc99428b_12 (fen : Nat) :
    check_30e7bc99428b_12 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_30e7bc99428b_12 999999, check_30e7bc99428b_12 1000000, check_30e7bc99428b_12 3000000, check_30e7bc99428b_12 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第十四条　在城市规划区内或者当地人民政府禁止的其他区域进行露天烧烤食品或者为露天烧烤食品提供场地的，由县级人民政府确定的监督管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上一千五百元以下罚款；情节较重的，并处一千五百元以上五千元以下罚款；情节严重的，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_30e7bc99428b_14 := inBand 500000 2000000
theorem rule_30e7bc99428b_14 (fen : Nat) :
    check_30e7bc99428b_14 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_30e7bc99428b_14 499999, check_30e7bc99428b_14 500000, check_30e7bc99428b_14 2000000, check_30e7bc99428b_14 2000001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第十五条　市、县级人民政府应当根据重污染天气的预警等级，及时启动应急预案，向社会发布重污染天气预警信息和应急响应措施。
大气污染物排放重点企业不执行市、县级人民政府重污染天气应急减排措施的，由生态环境主管部门责令改正；拒不改正的，处十万元以上五十万元以下的罚款。
企业事业单位和个人拒不执行市、县级人民政府责令停产或者限产、停止工地土石方作业和建筑拆除施工等应急措施的，由县级人民政府有关监督管理部门按照各自职责，处一万元以上三万元以下罚款；情节较重的，处三万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。拒不执行机动车停驶规定和禁止燃放烟花爆竹等应急措施的，由公安机关依据有关法律、法规予以处罚。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_30e7bc99428b_15 := inBand 10000000 50000000
theorem rule_30e7bc99428b_15 (fen : Nat) :
    check_30e7bc99428b_15 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_30e7bc99428b_15 9999999, check_30e7bc99428b_15 10000000, check_30e7bc99428b_15 50000000, check_30e7bc99428b_15 50000001) =
    (false, true, true, false) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第十六条　本市实行大气环境质量管控制度。市生态环境主管部门根据本市大气环境质量改善目标，会同相关部门制定按照绩效分级的差别化管控方案，报市人民政府批准后组织实施。各县（市、区）人民政府应当制定本级管控方案，组织生态环境、工业和信息化、住房和城乡建设、公安、交通运输等部门按照各自职责督促工业企业和相关单位落实管控措施。
排污单位拒不执行市、县级人民政府停产、限产等管控措施的，由县级以上人民政府确定的监督管理部门按照各自职责予以查处，责令改正、停止排污或者限制生产、停产整治，并处十万元以上三十万元以下罚款；情节较重的，并处三十万元以上一百万元以下罚款；受到罚款处罚，拒不改正的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_30e7bc99428b_16 := inBand 10000000 30000000
theorem rule_30e7bc99428b_16 (fen : Nat) :
    check_30e7bc99428b_16 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_30e7bc99428b_16 9999999, check_30e7bc99428b_16 10000000, check_30e7bc99428b_16 30000000, check_30e7bc99428b_16 30000001) =
    (false, true, true, false) := by decide

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文
第十九条　工业遗产保护责任人应当设置专门部门或者由专人监测工业遗产的保存状况，保持工业遗产格局、结构、样式和风貌特征，确保核心物项不被破坏。
对于价值较高的工业遗产，工业和信息化主管部门应当与保护责任人签订工业遗产保护协议，明确相关权利与义务。
在工业遗产周边实施建设工程的，应当依法审批并符合工业遗产保护与利用相关规划的要求，不得危害工业遗产的安全和影响工业遗产历史文化风貌。
工业遗产格局、结构、样式和风貌特征出现较大改变的，应当立即向工业和信息化主管部门报告并及时恢复；核心物项发生损毁的，应当立即向工业和信息化主管部门报告并及时修复。恢复或者修复后有关情况应当在三十个工作日内向工业和信息化主管部门报告。
工作日数余量 · 「三十个工作日内」
-/
def check_ea45c1d5c9d0_19 := remaining .workday 30
theorem rule_ea45c1d5c9d0_19 (used : Nat) :
    (∃ r : Int, check_ea45c1d5c9d0_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_ea45c1d5c9d0_19 .workday 29, check_ea45c1d5c9d0_19 .workday 30, check_ea45c1d5c9d0_19 .workday 31, check_ea45c1d5c9d0_19 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文
第三十二条　违反本条例规定，有下列行为之一的，由公安机关或者所在地人民政府工业和信息化主管部门责令改正；逾期不改正的，处五百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款；造成损失的，依法承担赔偿责任：
（一）在工业遗产上涂污、刻划；
（二）擅自移动、拆除、损坏工业遗产的标志、标识和保护设施；
（三）有损工业遗产保护的其他行为。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_ea45c1d5c9d0_32 := inBand 50000 100000
theorem rule_ea45c1d5c9d0_32 (fen : Nat) :
    check_ea45c1d5c9d0_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_ea45c1d5c9d0_32 49999, check_ea45c1d5c9d0_32 50000, check_ea45c1d5c9d0_32 100000, check_ea45c1d5c9d0_32 100001) =
    (false, true, true, false) := by decide

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文
第三十三条　单位和个人违反本条例第十九条第三款规定的，由所在地人民政府工业和信息化主管部门责令改正；拒不改正的，对单位处二万元以上五万元以下的罚款，对个人处二千元以上五千元以下的罚款；情节较重的，对单位处五万元以上十万元以下的罚款，对个人处五千元以上一万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_ea45c1d5c9d0_33 := inBand 2000000 5000000
theorem rule_ea45c1d5c9d0_33 (fen : Nat) :
    check_ea45c1d5c9d0_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_ea45c1d5c9d0_33 1999999, check_ea45c1d5c9d0_33 2000000, check_ea45c1d5c9d0_33 5000000, check_ea45c1d5c9d0_33 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文
第三十六条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_ea45c1d5c9d0_36 := reached 20210101
theorem rule_ea45c1d5c9d0_36 (d : Nat) (h : check_ea45c1d5c9d0_36 d) (later : Nat) (le : d ≤ later) :
    check_ea45c1d5c9d0_36 later := reached_later h le
example : ¬ check_ea45c1d5c9d0_36 20201231 ∧ check_ea45c1d5c9d0_36 20210101 := by
  unfold check_ea45c1d5c9d0_36 reached
  decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第十四条　城市道路范围内禁止下列行为：
（一）擅自占用、挖掘城市道路；
（二）擅自在城市道路上行驶履带车或者超重、超高、超长车辆；
（三）擅自在城市道路上建设建筑物、构筑物；
（四）机动车、畜力车在铺装路面的城市人行道上行驶或者停放；
（五）其他损害、侵占城市道路的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_935e61382b9c_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_935e61382b9c_14 (x1 x2 x3 x4 x5 : Bool) :
    check_935e61382b9c_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_935e61382b9c_14, and_assoc]
example : (check_935e61382b9c_14 false false false false false, check_935e61382b9c_14 false false false false true, check_935e61382b9c_14 true false false false false) =
    (false, true, true) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第二十二条　桥涵管理范围内禁止下列行为：
（一）擅自占用桥涵摆摊设点、堆放物品、停放车辆、施工作业等；
（二）驾驶超重、超高、超长机动车辆以及履带车擅自通行；
（三）擅自利用城市桥涵铺设各种管线及其他设施；
（四）损坏、移动城市桥涵附属设施；
（五）其他侵占、损害城市桥涵的行为。
禁止行为 · 「桥涵管理范围内禁止下列行为：」
-/
def check_935e61382b9c_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_935e61382b9c_22 (x1 x2 x3 x4 x5 : Bool) :
    check_935e61382b9c_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_935e61382b9c_22, and_assoc]
example : (check_935e61382b9c_22 false false false false false, check_935e61382b9c_22 false false false false true, check_935e61382b9c_22 true false false false false) =
    (false, true, true) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第三十二条　禁止下列损害城市排水、防洪设施的行为：
（一）占压、填埋排水、防洪设施；
（二）向排水、防洪设施及起调洪作用的蓄水池塘内倾倒垃圾；
（三）在排水、防洪断面内筑坝、设闸、横穿管线；
（四）在排水、防洪设施用地保护范围内搭棚建房、堆放物料、倾倒垃圾、挖坑取土、种植掩埋；
（五）擅自接管，向城市排水、防洪设施排放污水；
（六）向城市排水、防洪设施排放超标污水；
（七）其他损害、侵占排水、防洪设施的行为。
禁止行为 · 「禁止下列损害城市排水、防洪设施的行为：」
-/
def check_935e61382b9c_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_935e61382b9c_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_935e61382b9c_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_935e61382b9c_32, and_assoc]
example : (check_935e61382b9c_32 false false false false false false false, check_935e61382b9c_32 false false false false false false true, check_935e61382b9c_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第三十四条　城市道路照明设施及其周围禁止下列行为：
（一）擅自拆除、迁移、改动照明设施；
（二）擅自在照明灯杆上架线、接用电源；
（三）其他损害照明设施及有碍维修作业的行为。
禁止行为 · 「城市道路照明设施及其周围禁止下列行为：」
-/
def check_935e61382b9c_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_935e61382b9c_34 (x1 x2 x3 : Bool) :
    check_935e61382b9c_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_935e61382b9c_34, and_assoc]
example : (check_935e61382b9c_34 false false false, check_935e61382b9c_34 false false true, check_935e61382b9c_34 true false false) =
    (false, true, true) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第四十三条　违反本条例第二十七条规定的，由市政工程设施主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；拒不改正的，对单位处以五万元以上十万元以下的罚款，对个人处以一万元以上二万元以下的罚款；造成严重后果的，对单位处以十万元以上三十万元以下的罚款，对个人处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_935e61382b9c_43 := inBand 1000000 2000000
theorem rule_935e61382b9c_43 (fen : Nat) :
    check_935e61382b9c_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_935e61382b9c_43 999999, check_935e61382b9c_43 1000000, check_935e61382b9c_43 2000000, check_935e61382b9c_43 2000001) =
    (false, true, true, false) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第四十四条　违反本条例第三十二条规定损害、侵占城市排水设施的，由市政工程设施主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下的罚款，对个人处二万元以上十万元以下的罚款；造成损失的，应当依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第三十二条规定损害、侵占防洪设施的，依照《中华人民共和国防洪法》有关规定予以处罚。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_935e61382b9c_44 := inBand 10000000 30000000
theorem rule_935e61382b9c_44 (fen : Nat) :
    check_935e61382b9c_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_935e61382b9c_44 9999999, check_935e61382b9c_44 10000000, check_935e61382b9c_44 30000000, check_935e61382b9c_44 30000001) =
    (false, true, true, false) := by decide

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文
第三十七条　本条例自2010年9月15日起施行。
施行日 · 「本条例自2010年9月15日起施行。」
-/
def check_871dc37d252a_37 := reached 20100915
theorem rule_871dc37d252a_37 (d : Nat) (h : check_871dc37d252a_37 d) (later : Nat) (le : d ≤ later) :
    check_871dc37d252a_37 later := reached_later h le
example : ¬ check_871dc37d252a_37 20100914 ∧ check_871dc37d252a_37 20100915 := by
  unfold check_871dc37d252a_37 reached
  decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第十六条　房地产开发企业申请商品房预售许可，应当向房地产主管部门提交下列材料：
（一）营业执照和资质证书；
（二）国有土地不动产权属证书、建设工程规划许可证和建筑工程施工许可证；
（三）按照提供预售的商品房计算，投入开发建设的资金达到工程建设总投资的百分之二十五以上，并已经确定施工进度的相关材料；
（四）地名批准文件；
（五）建筑面积预测绘成果；
（六）商品房预售资金监管协议；
（七）前期物业服务合同；
（八）商品房预售方案，预售方案应当注明预售商品房的位置、面积、竣工交付日期、质量责任承担主体及方式等内容；
（九）申请预售的商品房或者其占用范围内的土地使用权已设立抵押的，提交抵押权人同意预售的书面证明；
（十）法律、法规规定的其他材料。
经审查合格的，房地产主管部门应当在受理后三个工作日内核发商品房预售许可证。
工作日数余量 · 「三个工作日内」
-/
def check_988c0010ec3c_16 := remaining .workday 3
theorem rule_988c0010ec3c_16 (used : Nat) :
    (∃ r : Int, check_988c0010ec3c_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_988c0010ec3c_16 .workday 2, check_988c0010ec3c_16 .workday 3, check_988c0010ec3c_16 .workday 4, check_988c0010ec3c_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第二十一条　房地产开发企业销售商品房，应当自收到全部购房款或者首付款当日，在房地产主管部门网上交易平台签订商品房买卖合同，并在三十日内将书面合同等有关材料报送房地产交易管理机构。
已网签的商品房买卖合同需要变更内容或者解除的，交易双方应当共同到房地产交易管理机构申请办理。
日数余量 · 「三十日内」
-/
def check_988c0010ec3c_21 := remaining .day 30
theorem rule_988c0010ec3c_21 (used : Nat) :
    (∃ r : Int, check_988c0010ec3c_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_988c0010ec3c_21 .day 29, check_988c0010ec3c_21 .day 30, check_988c0010ec3c_21 .day 31, check_988c0010ec3c_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第二十二条　房地产开发企业销售商品房，不得有下列行为：
（一）销售未取得预售许可或者不符合现售条件的商品房；
（二）未解除商品房买卖合同前，将作为合同标的物的商品房再行销售给他人；
（三）捂盘惜售、哄抬房价；
（四）采取返本销售或者变相返本销售的方式销售商品房；
（五）采取售后包租或者变相售后包租的方式销售未竣工的商品房；
（六）委托不符合条件的中介服务机构销售商品房；
（七）法律、法规禁止的其他行为。
禁止行为 · 「房地产开发企业销售商品房，不得有下列行为：」
-/
def check_988c0010ec3c_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_988c0010ec3c_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_988c0010ec3c_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_988c0010ec3c_22, and_assoc]
example : (check_988c0010ec3c_22 false false false false false false false, check_988c0010ec3c_22 false false false false false false true, check_988c0010ec3c_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第三十六条　房屋租赁合同订立后三十日内，房屋租赁当事人应当到房屋所在地房地产主管部门办理登记备案。房地产主管部门应当向租赁当事人开具房屋租赁登记备案证明。
房屋租赁登记备案内容发生变化、续租或者租赁终止的，应当办理相应的备案变更、注销手续。
房屋租赁不得违反国家有关规定和侵害他人的合法权益。
日数余量 · 「三十日内」
-/
def check_988c0010ec3c_36 := remaining .day 30
theorem rule_988c0010ec3c_36 (used : Nat) :
    (∃ r : Int, check_988c0010ec3c_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_988c0010ec3c_36 .day 29, check_988c0010ec3c_36 .day 30, check_988c0010ec3c_36 .day 31, check_988c0010ec3c_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第三十七条　有下列情形之一的房屋不得租赁：
（一）未经批准改变房屋使用性质的；
（二）已被鉴定为危险房屋的；
（三）司法机关、行政机关依法查封或者以其他形式限制房屋出租的；
（四）属于违法建筑的；
（五）法律、法规规定的不得租赁的其他情形。
任一情形 · 「有下列情形之一的房屋不得租赁：」
-/
def check_988c0010ec3c_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_988c0010ec3c_37 (x1 x2 x3 x4 x5 : Bool) :
    check_988c0010ec3c_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_988c0010ec3c_37, and_assoc]
example : (check_988c0010ec3c_37 false false false false false, check_988c0010ec3c_37 false false false false true, check_988c0010ec3c_37 true false false false false) =
    (false, true, true) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第四十三条　房地产中介服务机构应当在取得营业执照之日起三十日内，向从业所在地房地产主管部门报送下列材料：
（一）营业执照、公司章程；
（二）符合规定的专业人员名册和相关劳动合同；
（三）法律、法规规定的其他材料。
通过互联网提供房地产中介服务的机构，还应当提交机构所在地省级通信主管部门网站备案的材料。
日数余量 · 「三十日内」
-/
def check_988c0010ec3c_43 := remaining .day 30
theorem rule_988c0010ec3c_43 (used : Nat) :
    (∃ r : Int, check_988c0010ec3c_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_988c0010ec3c_43 .day 29, check_988c0010ec3c_43 .day 30, check_988c0010ec3c_43 .day 31, check_988c0010ec3c_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第四十七条　房地产中介服务机构和个体工商户及其从业人员不得有下列行为：
（一）捏造散布涨价或者其他虚假价格信息，或者与房地产开发企业串通捂盘惜售、炒卖房号，操纵市场价格；
（二）对交易当事人隐瞒真实的房屋交易信息，低价收进高价卖（租）出房屋赚取差价；
（三）收取未予公示的费用；
（四）托管或者侵占、挪用房地产交易资金；
（五）为禁止交易的房屋提供经纪服务；
（六）发布虚假的或者未经产权人书面委托的房屋信息；
（七）伪造、涂改、出租、出借或者以其他形式非法转让执业资格证书、注册证书；
（八）允许他人以自己的名义从事房地产中介服务业务；
（九）同时在两个以上的房地产中介服务机构执业；
（十）法律、法规禁止的其他行为。
禁止行为 · 「房地产中介服务机构和个体工商户及其从业人员不得有下列行为：」
-/
def check_988c0010ec3c_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_988c0010ec3c_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_988c0010ec3c_47 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_988c0010ec3c_47, and_assoc]
example : (check_988c0010ec3c_47 false false false false false false false false false false, check_988c0010ec3c_47 false false false false false false false false false true, check_988c0010ec3c_47 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第五十一条　违反本条例第十八条、第三十五条、第四十四条规定，未按照要求公示相关内容的，由县级以上人民政府房地产主管部门予以警告，责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_988c0010ec3c_51 := inBand 1000000 3000000
theorem rule_988c0010ec3c_51 (fen : Nat) :
    check_988c0010ec3c_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_988c0010ec3c_51 999999, check_988c0010ec3c_51 1000000, check_988c0010ec3c_51 3000000, check_988c0010ec3c_51 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第五十三条　违反本条例第二十一条规定，房地产开发企业自收到全部购房款或者首付款当日，未在房地产主管部门网上交易平台签订商品房买卖合同，或者未在规定期限内报送书面合同等有关材料的，由县级以上人民政府房地产主管部门予以警告，责令限期改正，并处每套房屋五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_988c0010ec3c_53 := inBand 500000 1000000
theorem rule_988c0010ec3c_53 (fen : Nat) :
    check_988c0010ec3c_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_988c0010ec3c_53 499999, check_988c0010ec3c_53 500000, check_988c0010ec3c_53 1000000, check_988c0010ec3c_53 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第五十四条　违反本条例第二十二条第一项规定，房地产开发企业已取得国有土地使用权，收取预付款或者预订款性质费用的，由县级以上人民政府房地产主管部门责令房地产开发企业停止违法行为，没收违法所得，并处已收取款项百分之一但是不少于一万元的罚款；未取得国有土地使用权的，由县级以上人民政府国土资源主管部门依法处理；涉嫌犯罪的，依法移送司法机关处理。
违反本条例第二十二条第二项规定的，由县级以上人民政府房地产主管部门予以警告，责令限期改正，并处每套房屋三万元的罚款；涉嫌犯罪的，依法移送司法机关处理。
违反本条例第二十二条第三项规定的，由县级以上人民政府价格主管部门依法处理。
违反本条例第二十二条第四项、第五项规定的，由县级以上人民政府房地产主管部门予以警告，责令限期改正，并处每套房屋五千元以上一万元以下的罚款。
违反本条例第二十二条第六项规定的，由县级以上人民政府房地产主管部门予以警告，责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_988c0010ec3c_54 := inBand 500000 1000000
theorem rule_988c0010ec3c_54 (fen : Nat) :
    check_988c0010ec3c_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_988c0010ec3c_54 499999, check_988c0010ec3c_54 500000, check_988c0010ec3c_54 1000000, check_988c0010ec3c_54 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第五十七条　违反本条例第四十七条第一项、第二项、第三项规定，构成价格违法行为的，由县级以上人民政府价格主管部门依法处理。
违反本条例第四十七条第四项、第五项、第六项规定的，由县级以上人民政府房地产主管部门责令限期改正，处以每套房屋五千元以上一万元以下的罚款；逾期未改正的，处以每套房屋一万元以上三万元以下的罚款，对房地产中介服务机构主管人员处以五千元以上一万元以下的罚款；对房地产中介服务机构取消合同网签资格，对房地产中介服务机构及从业人员、个体工商户记入信用档案；涉嫌犯罪的，依法移送司法机关处理。
违反本条例第四十七条第七项、第八项、第九项规定的，由县级以上人民政府房地产主管部门责令限期改正，逾期不改正的，处以五千元以上一万元以下的罚款，记入信用档案；涉嫌犯罪的，依法移送司法机关处理。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_988c0010ec3c_57 := inBand 1000000 3000000
theorem rule_988c0010ec3c_57 (fen : Nat) :
    check_988c0010ec3c_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_988c0010ec3c_57 999999, check_988c0010ec3c_57 1000000, check_988c0010ec3c_57 3000000, check_988c0010ec3c_57 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文
第四十二条　违反本条例第七条第一项规定在禁止吸烟的场所（区域）吸烟的，由卫生健康部门或者其他对禁烟场所（区域）负有管理责任的主管部门责令改正，并处以五十元罚款；情节严重的或者再次违反规定的，处以一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_0630051f09c8_42 := inBand 10000 20000
theorem rule_0630051f09c8_42 (fen : Nat) :
    check_0630051f09c8_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0630051f09c8_42 9999, check_0630051f09c8_42 10000, check_0630051f09c8_42 20000, check_0630051f09c8_42 20001) =
    (false, true, true, false) := by decide

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文
第四十三条　违反本条例第七条第二项至第十项、第二十二条第三款规定有随地吐痰、乱扔杂物、乱贴乱画、乱种乱养、乱堆乱放等行为，损害公共环境、影响市容或者生活秩序的，由城市管理综合执法部门依照《河北省城市市容和环境卫生条例》等有关法律法规的规定予以处罚。
违反本条例第七条第九项规定，造成他人损害的，由侵权人依法承担侵权责任；侵权人难以确定的，公安等机关应当依法及时调查，查清责任人。
违反本条例第七条第十一项规定，不及时清除携带犬只在公共场所产生的粪便等排泄物的，由城市管理综合执法部门予以警告，责令改正，可以并处五十元罚款；不能将排泄物处理干净或者再次违反规定的，处以一百元以上二百元以下的罚款；多次违反规定的，可以暂扣犬只，或者没收犬只，由公安机关吊销养犬登记证。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_0630051f09c8_43 := inBand 10000 20000
theorem rule_0630051f09c8_43 (fen : Nat) :
    check_0630051f09c8_43 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0630051f09c8_43 9999, check_0630051f09c8_43 10000, check_0630051f09c8_43 20000, check_0630051f09c8_43 20001) =
    (false, true, true, false) := by decide

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文
第四十四条　违反本条例第七条第十一项规定，携带犬只（导盲犬、警用犬等特殊用途的除外）出户不束犬链的，遛犬时不注意避让行人或者不采取约束措施且不听劝阻的，由公安机关予以警告，责令改正，可以并处五十元罚款；再次违反规定的，处以一百元以上二百元以下的罚款；多次违反规定的，可以暂扣犬只，或者没收犬只并吊销养犬登记证。
违反本条例第七条第十二项、第十六项至第二十三项、第二十二条第三款规定危害公共安全、扰乱公共秩序或者交通秩序的，由公安机关依照《中华人民共和国治安管理处罚法》《中华人民共和国道路交通安全法》等有关法律法规的规定予以处罚；涉嫌犯罪的，移送司法机关处理。
违反本条例第七条第十三项、第十四项、第十五项规定，制造噪声干扰他人正常生活的，由公安机关予以警告；警告后不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_0630051f09c8_44 := inBand 10000 20000
theorem rule_0630051f09c8_44 (fen : Nat) :
    check_0630051f09c8_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0630051f09c8_44 9999, check_0630051f09c8_44 10000, check_0630051f09c8_44 20000, check_0630051f09c8_44 20001) =
    (false, true, true, false) := by decide

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文
第四十六条　违反本条例第七条第二十五项规定喊站揽客的，由城市管理综合执法、公安、交通运输等相关部门按照各自职责和管辖范围进行管理，责令改正；拒不改正的，处以警告或者五十元以上二百元以下罚款；情节严重的，可以并处二百元以上五百元以下罚款。
违反本条例第二十二条第二款规定，自行车（共享单车）互联网租赁运营公司超量投放或者未及时清理违规停放、存在安全隐患和不能使用的自行车，造成乱摆放问题严重影响市容或者交通安全的，由城市管理综合执法部门、公安机关按照各自职责和管辖范围进行管理，责令限期改正，可以并处一万元以上二万元以下罚款；逾期没有改正的，处以三万元以上五万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_0630051f09c8_46 := inBand 5000 20000
theorem rule_0630051f09c8_46 (fen : Nat) :
    check_0630051f09c8_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_0630051f09c8_46 4999, check_0630051f09c8_46 5000, check_0630051f09c8_46 20000, check_0630051f09c8_46 20001) =
    (false, true, true, false) := by decide

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文
第七条　有下列情形之一的，各有关单位应当及时向档案行政管理部门提供信息：
（一）行政区划的变动；
（二）市、县（市，区）直属单位的设立、变更或者撤销；
（三）列入市、县（市、区）的重点建设项目、重大科学技术研究和技术改造项目；
（四）辖区内举办或者承办的重大活动；
（五）其他应当提供信息的情况。
任一情形 · 「有下列情形之一的，各有关单位应当及时向档案行政管理部门提供信息：」
-/
def check_1ee9238dac74_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1ee9238dac74_7 (x1 x2 x3 x4 x5 : Bool) :
    check_1ee9238dac74_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1ee9238dac74_7, and_assoc]
example : (check_1ee9238dac74_7 false false false false false, check_1ee9238dac74_7 false false false false true, check_1ee9238dac74_7 true false false false false) =
    (false, true, true) := by decide

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文
第二十五条　有下列行为之一的，由市、县（市、区）档案行政管理部门责令限期改正：
（一）档案馆拒绝接收应当予以接收档案的；
（二）对单位档案没有实行统一管理，未按时立卷归档，档案管理混乱的；
（三）不按规定向档案馆移交档案的；
（四）不按规定开放档案的；
（五）聘用无资质证书人员从事档案中介服务的。
任一情形 · 「有下列行为之一的，由市、县（市、区）档案行政管理部门责令限期改正：」
-/
def check_1ee9238dac74_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1ee9238dac74_25 (x1 x2 x3 x4 x5 : Bool) :
    check_1ee9238dac74_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1ee9238dac74_25, and_assoc]
example : (check_1ee9238dac74_25 false false false false false, check_1ee9238dac74_25 false false false false true, check_1ee9238dac74_25 true false false false false) =
    (false, true, true) := by decide

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文
第十七条　为保证水利工程及其附属设施的安全和工程效能的发挥，禁止任何单位和个人从事下列行为：
（一）毁坏堤坝、闸涵、水电站、排灌站、泵站、机井、管道等水利工程及其附属设施；
（二）侵占或者毁坏通讯、报汛线路、台站、供用电设施及水利物资；
（三）在水库库区及行洪区、蓄滞洪区、河流入海口围垦或修建阻水建筑物；
（四）向水库、河道、渠道内倾倒尾矿、采矿毛料及垃圾等物；
（五）向水库、河道、渠道及其他水域排放超标准污水；
（六）在水库、河道等水域炸鱼、设置拦河鱼具、挖筑鱼塘；
（七）在水利工程安全保护范围内放牧、爆破、烧窑、埋坟、采石、采矿、挖沙取土；
（八）在堤（坝）顶、闸桥上行驶履带运输机械或者超过工程承载能力的车辆。
禁止行为 · 「为保证水利工程及其附属设施的安全和工程效能的发挥，禁止任何单位和个人从事下列行为：」
-/
def check_1e9999bb8be1_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1e9999bb8be1_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1e9999bb8be1_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1e9999bb8be1_17, and_assoc]
example : (check_1e9999bb8be1_17 false false false false false false false false, check_1e9999bb8be1_17 false false false false false false false true, check_1e9999bb8be1_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文
第二十四条　违反本办法第八条第一款规定的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状，并可处一万元以上五万元以下罚款；工程设施严重危及水利工程安全影响防洪的，责令限期拆除，逾期不拆除的依法强行拆除，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1e9999bb8be1_24 := inBand 1000000 5000000
theorem rule_1e9999bb8be1_24 (fen : Nat) :
    check_1e9999bb8be1_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1e9999bb8be1_24 999999, check_1e9999bb8be1_24 1000000, check_1e9999bb8be1_24 5000000, check_1e9999bb8be1_24 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文
第二十六条　违反本办法第十七条规定的，由县级以上人民政府水行政主管部门按以下规定进行处罚：
（一）违反第（一）、（二）项规定的，责令其停止违法行为，恢复原状，造成损失的，依法赔偿损失，并可处一千元以上五万元以下罚款；
（二）违反第（三）项规定的，责令其停止违法行为，恢复原状或拆除非法建筑物，并可处一千元以上三万元以下罚款；
（三）违反第（四）项规定的，责令限期清除尾矿及垃圾杂物，并可处一千元以上三万元以下罚款。逾期不清除的，由县级以上人民政府水行政主管部门组织清除，并由违法者承担全部费用；
（四）违反第（六）、（七）项规定的，责令其停止违法行为，造成损失的，依法赔偿损失，并可处三百元以上二万元以下罚款；
（五）违反第（八）项规定的，责令其停止违法行为，造成损失的，依法赔偿损失，并可处五十元以上五百元以下罚款。
罚款区间 · 「一千元以上五万元以下罚款」
-/
def check_1e9999bb8be1_26 := inBand 100000 5000000
theorem rule_1e9999bb8be1_26 (fen : Nat) :
    check_1e9999bb8be1_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_1e9999bb8be1_26 99999, check_1e9999bb8be1_26 100000, check_1e9999bb8be1_26 5000000, check_1e9999bb8be1_26 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文
第二十八条　违反本办法第十八条第（一）项规定的，由县级以上人民政府水行政主管部门责令限期恢复原状，并可处一千元以上二万元以下罚款。逾期不恢复或者达不到标准要求的，由县级以上人民政府水行政主管部门组织恢复，并由违法者承担全部费用。
违反本办法第十八条第（二）、（四）项规定的，责令恢复原状，造成水利工程损失的，依法赔偿损失，并可处五百元以上三千元以下罚款。
违反本办法第十八条第（五）项规定，擅自砍伐林木的，由县级以上人民政府有关行政主管部门依照国家有关规定处罚。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_1e9999bb8be1_28 := inBand 100000 2000000
theorem rule_1e9999bb8be1_28 (fen : Nat) :
    check_1e9999bb8be1_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_1e9999bb8be1_28 99999, check_1e9999bb8be1_28 100000, check_1e9999bb8be1_28 2000000, check_1e9999bb8be1_28 2000001) =
    (false, true, true, false) := by decide

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文
第十四条　本规定自2024年11月9日起施行。
施行日 · 「本规定自2024年11月9日起施行。」
-/
def check_aabb976844c2_14 := reached 20241109
theorem rule_aabb976844c2_14 (d : Nat) (h : check_aabb976844c2_14 d) (later : Nat) (le : d ≤ later) :
    check_aabb976844c2_14 later := reached_later h le
example : ¬ check_aabb976844c2_14 20241108 ∧ check_aabb976844c2_14 20241109 := by
  unfold check_aabb976844c2_14 reached
  decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文
第十四条　因港口设施建设或者其他工程项目建设等需要临时使用港口岸线的，应当向市海洋口岸和港航行政管理部门提出申请，并提交下列材料：
（一）临时使用港口岸线申请书，包括临时使用港口岸线的期限、范围、功能等事项；
（二）工程建设项目的核准或者备案文件；
（三）港口岸线使用方案；
（四）使用期满后的恢复方案。
市海洋口岸和港航行政管理部门受理临时使用港口岸线申请后，应当征求海事管理机构的意见，并在二十个工作日内作出批准或者不予批准的决定。
工作日数余量 · 「二十个工作日内」
-/
def check_931d96bd138a_14 := remaining .workday 20
theorem rule_931d96bd138a_14 (used : Nat) :
    (∃ r : Int, check_931d96bd138a_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_931d96bd138a_14 .workday 19, check_931d96bd138a_14 .workday 20, check_931d96bd138a_14 .workday 21, check_931d96bd138a_14 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文
第二十一条　为船舶提供岸电、燃物料、生活品供应、水上船员接送及船舶污染物（含油污水、残油、洗舱水、生活污水及垃圾）接收、围油栏供应服务等船舶港口服务，以及从事港口设施设备和机械租赁维修业务、港口理货业务的经营者，应当自取得营业执照后三十日内向市海洋口岸和港航行政管理部门备案。
市海洋口岸和港航行政管理部门应当建立备案情况档案和经营者诚信管理制度，及时向社会公布备案信息和诚信经营信息并定期更新。
日数余量 · 「三十日内」
-/
def check_931d96bd138a_21 := remaining .day 30
theorem rule_931d96bd138a_21 (used : Nat) :
    (∃ r : Int, check_931d96bd138a_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_931d96bd138a_21 .day 29, check_931d96bd138a_21 .day 30, check_931d96bd138a_21 .day 31, check_931d96bd138a_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文
第四十二条　违反本条例第十二条规定，工程建设单位或者项目开发单位在港区周边建设工程项目或者开发建设，引起港口岸线及港区水域陆域、通航水域、航道、锚地的水文、地形、地貌变化，从而影响港口总体规划实施的，或者有碍港口建设、生产和安全的，由市海洋口岸和港航行政管理部门或者海事管理机构责令限期改正，并可处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_931d96bd138a_42 := inBand 3000000 5000000
theorem rule_931d96bd138a_42 (fen : Nat) :
    check_931d96bd138a_42 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_931d96bd138a_42 2999999, check_931d96bd138a_42 3000000, check_931d96bd138a_42 5000000, check_931d96bd138a_42 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文
第四十四条　违反本条例第二十条第一款规定，港口经营人未经许可从事港口经营活动或者擅自变更经营范围的，由市海洋口岸和港航行政管理部门责令停止经营，没收违法所得；违法所得不足五万元的，并处五万元以上十万元以下罚款；违法所得五万元以上不足十万元的，并处十万元以上二十万元以下罚款；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款。
违反本条例第二十条第二款规定非法设置的简易码头、装卸船作业点，由所在地县级人民政府组织有关部门依法予以清理。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_931d96bd138a_44 := inBand 5000000 10000000
theorem rule_931d96bd138a_44 (fen : Nat) :
    check_931d96bd138a_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_931d96bd138a_44 4999999, check_931d96bd138a_44 5000000, check_931d96bd138a_44 10000000, check_931d96bd138a_44 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文
第二十八条　单位不按照规定参加灭杀老鼠、苍蝇、蚊子、蟑螂等病媒生物活动或者病媒生物密度超出国家规定标准的，由卫生健康主管部门责令其限期改正；逾期不改正的，给予警告，并可以处一百元以上二千元以下罚款。
罚款区间 · 「一百元以上二千元以下罚款」
-/
def check_7a147b275d23_28 := inBand 10000 200000
theorem rule_7a147b275d23_28 (fen : Nat) :
    check_7a147b275d23_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (check_7a147b275d23_28 9999, check_7a147b275d23_28 10000, check_7a147b275d23_28 200000, check_7a147b275d23_28 200001) =
    (false, true, true, false) := by decide

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文
第三十条　管道直饮水或者现场制售饮用水管理者供应的生活饮用水水质不符合国家有关卫生标准和卫生规范要求的，由卫生健康主管部门和城镇供水主管部门按照各自的职责分工，责令限期改正，予以通报批评；逾期不改正的，对非经营性活动中的违法行为，处以五百元以上一千元以下罚款；对经营性活动中的违法行为，有违法所得的，处以违法所得一倍以上三倍以下最高不超过三万元罚款，没有违法所得或者违法所得无法计算的，处以五千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_7a147b275d23_30 := inBand 50000 100000
theorem rule_7a147b275d23_30 (fen : Nat) :
    check_7a147b275d23_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_7a147b275d23_30 49999, check_7a147b275d23_30 50000, check_7a147b275d23_30 100000, check_7a147b275d23_30 100001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第十四条　招标、投标、开标、评标、中标等程序应当符合法定要求。县级住房城乡建设主管部门应当加强物业服务招标投标监管，重点在物业服务企业人员配置、专业要求等方面加强对招标文件的审核，做到可量化、可考核，依法纠正和查处违法违规行为。建设单位应当在发布招标公告或者发出投标邀请书的十日前以及确定中标人之日起十五日内向物业所在地县级住房城乡建设主管部门分别进行备案。
建设单位应当与物业服务企业签订前期物业服务合同，制定临时管理规约。物业服务企业应当自物业交接后三十日内向物业所在地县级住房城乡建设主管部门备案。县级住房城乡建设主管部门应当自完成备案手续五日内抄送或者通过信息共享等方式告知街道办事处、乡镇人民政府。
日数余量 · 「十五日内」
-/
def check_25c00395baee_14 := remaining .day 15
theorem rule_25c00395baee_14 (used : Nat) :
    (∃ r : Int, check_25c00395baee_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_25c00395baee_14 .day 14, check_25c00395baee_14 .day 15, check_25c00395baee_14 .day 16, check_25c00395baee_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第十九条　建设单位应当在物业交付使用十五日前，与选聘的物业服务企业完成物业共用部位、共用设施设备的承接查验，办理承接查验手续，移交下列资料：
（一）物业管理区域划分相关文件；
（二）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（三）设施设备的安装、使用和维护保养等技术资料；
（四）物业质量保修文件和使用说明文件；
（五）物业服务必需的其他资料。
建设单位应当在物业承接查验协议签订后十日内办理物业交接手续，向物业服务企业移交物业服务用房以及其他物业共用部位、共用设施设备。
日数余量 · 「十日内」
-/
def check_25c00395baee_19 := remaining .day 10
theorem rule_25c00395baee_19 (used : Nat) :
    (∃ r : Int, check_25c00395baee_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_25c00395baee_19 .day 9, check_25c00395baee_19 .day 10, check_25c00395baee_19 .day 11, check_25c00395baee_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第二十九条　符合召开首次业主大会会议条件的，建设单位应当在三十日内书面报告街道办事处、乡镇人民政府或者县级住房城乡建设主管部门；业主可以向街道办事处、乡镇人民政府或者县级住房城乡建设主管部门提出召开业主大会会议的书面申请。县级住房城乡建设主管部门收到书面报告或者申请的，应当在五个工作日内书面通知街道办事处、乡镇人民政府。
业主可以以下列形式提出书面申请：
（一）由不低于三十位业主或者不低于占业主总数百分之五的业主自行提出；
（二）由居民委员会、村民委员会组织达到第一项条件的业主提出。
划分为一个物业管理区域的分期开发的建设项目，先期开发部分符合第二十七条第一款、第二款规定的，可以召开首次业主大会会议。
日数余量 · 「三十日内」
-/
def check_25c00395baee_29 := remaining .day 30
theorem rule_25c00395baee_29 (used : Nat) :
    (∃ r : Int, check_25c00395baee_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_25c00395baee_29 .day 29, check_25c00395baee_29 .day 30, check_25c00395baee_29 .day 31, check_25c00395baee_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第三十条　街道办事处、乡镇人民政府应当自接到报告、申请或者通知之日起六十日内，指导组织成立业主大会筹备组，负责召集首次业主大会会议。住房城乡建设等有关部门和居民委员会、村民委员会应当予以指导和协助。
业主大会筹备组由业主代表、建设单位代表、前期物业服务企业代表、街道办事处或者乡镇人民政府代表、居民委员会或者村民委员会代表组成。筹备组中业主代表的产生，由街道办事处、乡镇人民政府或者居民委员会、村民委员会组织业主推荐。建设单位、前期物业服务企业未派员参加筹备组的，不影响筹备组的成立。
筹备组成员人数应当为单数，其中，业主代表人数不低于筹备组总人数的一半，筹备组组长由街道办事处、乡镇人民政府代表担任。
业主大会筹备组成员名单确定后，应当告知业主，并以书面形式在物业管理区域内公告，公告时间不得少于七日；有条件的，还应当同时采用短信、微信群、公众号、互联网等渠道发布公告。业主对筹备组成员有异议的，由街道办事处、乡镇人民政府协调解决。
筹备组成员成为业主委员会成员候选人的，其筹备组成员资格终止。
日数余量 · 「自接到报告、申请或者通知之日起六十日内」
-/
def check_25c00395baee_30 := remaining .day 60
theorem rule_25c00395baee_30 (used : Nat) :
    (∃ r : Int, check_25c00395baee_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_25c00395baee_30 .day 59, check_25c00395baee_30 .day 60, check_25c00395baee_30 .day 61, check_25c00395baee_30 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第三十二条　筹备组应当自组成之日起九十日内完成筹备工作，组织召开首次业主大会会议。因故九十日内未能召开的，筹备组可以在九十日期满前向街道办事处、乡镇人民政府申请延期。具体延期条件和期限由街道办事处、乡镇人民政府规定。
业主大会会议可以采用集体讨论、书面征求意见、电子通信、互联网等形式，但应当有物业管理区域内专有部分占建筑物总面积过半数的业主且占总人数过半数的业主参加。采用书面征求意见形式的，应当将征求意见书送交每一位业主；无法送达的，应当在物业管理区域内公告。
业主可以采用电子、纸质等多种方式进行投票表决，具体方式由业主大会议事规则规定。
市住房城乡建设主管部门应当建立业主电子投票系统，并免费提供给业主投票使用。
日数余量 · 「自组成之日起九十日内」
-/
def check_25c00395baee_32 := remaining .day 90
theorem rule_25c00395baee_32 (used : Nat) :
    (∃ r : Int, check_25c00395baee_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_25c00395baee_32 .day 89, check_25c00395baee_32 .day 90, check_25c00395baee_32 .day 91, check_25c00395baee_32 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第三十七条　业主委员会应当自选举产生之日起三十日内，持下列材料向物业所在地街道办事处、乡镇人民政府备案：
（一）业主大会设立和业主委员会选举的情况；
（二）业主大会决议；
（三）业主大会审议通过的议事规则、管理规约；
（四）业主大会决定的其他重大事项。
材料齐全的，街道办事处、乡镇人民政府应当当场予以备案，并在七日内将备案材料抄送县级住房城乡建设主管部门。备案内容发生变更的，应当自变更之日起三十日内将变更内容书面报告备案部门。
业主委员会办理备案手续后，可以向公安机关申请刻制业主大会印章和业主委员会印章，并将印章式样报街道办事处、乡镇人民政府备案。业主大会印章应当根据业主大会决定使用，业主委员会印章应当根据业主委员会会议的决定使用。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_25c00395baee_37 := remaining .day 30
theorem rule_25c00395baee_37 (used : Nat) :
    (∃ r : Int, check_25c00395baee_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_25c00395baee_37 .day 29, check_25c00395baee_37 .day 30, check_25c00395baee_37 .day 31, check_25c00395baee_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第四十条　业主委员会成员职务终止或者被罢免的应当在三日内，将其保管的有关财务凭证、业主名册、会议纪要等档案资料、印章及其他属于全体业主所有的财物移交业主委员会。
业主委员会换届或者解散的应当在十日内，移交其保管的有关财务凭证、业主名册、会议纪要等档案资料、印章及其他属于全体业主所有的财物。
业主委员会换届或者解散的，向新一届业主委员会移交；未选举产生新一届业主委员会的，向物业所在地居民委员会、村民委员会或者其下设的物业管理委员会移交，由其暂时代管。未在规定时间内移交的，由物业所在地街道办事处、乡镇人民政府责令其在七日内移交。
日数余量 · 「三日内」
-/
def check_25c00395baee_40 := remaining .day 3
theorem rule_25c00395baee_40 (used : Nat) :
    (∃ r : Int, check_25c00395baee_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_25c00395baee_40 .day 2, check_25c00395baee_40 .day 3, check_25c00395baee_40 .day 4, check_25c00395baee_40 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第四十一条　居民委员会、村民委员会下设的物业管理委员会，推选居民委员会或者村民委员会党组织书记兼任物业管理委员会负责人，成员由居民委员会或者村民委员会、社区社会组织负责人和业主代表、楼门长（网格员）、社区物业管理员、社区辅警、法律工作者、人民调解员等七人以上单数组成，其中业主代表不少于物业管理委员会委员人数的二分之一。
在不具备条件成立业主委员会或者业主委员会不能正常履职的小区，根据居民委员会、村民委员会的安排，在街道办事处、乡镇人民政府的指导监督下，由物业管理委员会代行业主委员会职责。本条例施行之前由居民委员会、村民委员会按照规定履行代行职责的，继续有效。
代行职责的物业管理委员会应当组织业主共同决定物业管理事项，推动符合条件的小区召开业主大会会议，选举产生业主委员会。召开会议和决定物业管理事项应当符合《中华人民共和国民法典》等有关法律、法规的规定。
物业管理委员会应当自新一届业主委员会产生之日起停止履行代行职责，并在十日内移交相关资料和财物。
日数余量 · 「十日内」
-/
def check_25c00395baee_41 := remaining .day 10
theorem rule_25c00395baee_41 (used : Nat) :
    (∃ r : Int, check_25c00395baee_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_25c00395baee_41 .day 9, check_25c00395baee_41 .day 10, check_25c00395baee_41 .day 11, check_25c00395baee_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第四十五条　鼓励业主大会通过招投标的方式选聘物业服务人。住房城乡建设主管部门应当为物业管理招投标当事人提供指导和服务。
业主委员会应当与选聘的物业服务人参照示范文本签订物业服务合同，并自合同签订之日起十日内向全体业主公示。
物业服务人应当自物业服务合同签订之日起十五日内，向物业所在地县级住房城乡建设主管部门、街道办事处、乡镇人民政府备案。
物业服务人指派的物业项目负责人应当在到岗之日起三个工作日内，向物业所在地的居民委员会、村民委员会报到。
日数余量 · 「自合同签订之日起十日内」
-/
def check_25c00395baee_45 := remaining .day 10
theorem rule_25c00395baee_45 (used : Nat) :
    (∃ r : Int, check_25c00395baee_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_25c00395baee_45 .day 9, check_25c00395baee_45 .day 10, check_25c00395baee_45 .day 11, check_25c00395baee_45 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第六十二条　物业服务人应当遵守安全生产、公共卫生、防灾减灾救灾等有关公共安全的法律、法规、规章，制定物业管理区域应急预案，做好安全管理工作。
物业管理区域内有下列情形之一的，物业服务人应当及时启动应急预案，采取应急措施，同时按照规定向街道办事处或者乡镇人民政府、有关部门、专业机构报告，协助做好相关工作：
（一）发生火灾、水患、爆炸或者自然灾害；
（二）发生传染病疫情或者群体性不明原因疾病；
（三）建筑物及其附属设施设备出现安全隐患，严重危及业主、物业使用人及建筑物安全；
（四）物业服务人员撤离物业管理区域，造成物业服务中断，严重影响业主和物业使用人正常生活；
（五）发生群体性事件；
（六）其他可能对业主、物业使用人正常生活造成严重影响的隐患或者事件。
任一情形 · 「物业管理区域内有下列情形之一的，物业服务人应当及时启动应急预案，采取应急措施，同时按照规定向街道办事处或者乡镇人民政府、有关部门、专业机构报告，协助做好相关工作：」
-/
def check_25c00395baee_62 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_25c00395baee_62 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_25c00395baee_62 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_25c00395baee_62, and_assoc]
example : (check_25c00395baee_62 false false false false false false, check_25c00395baee_62 false false false false false true, check_25c00395baee_62 true false false false false false) =
    (false, true, true) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第七十七条　违反本条例第十四条、第四十五条规定，建设单位、物业服务人未按规定办理备案的，由县级住房城乡建设主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_25c00395baee_77 := inBand 500000 1000000
theorem rule_25c00395baee_77 (fen : Nat) :
    check_25c00395baee_77 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_25c00395baee_77 499999, check_25c00395baee_77 500000, check_25c00395baee_77 1000000, check_25c00395baee_77 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第七十八条　违反本条例第十六条规定，在物业管理区域内，建设单位将共用部位、共用设施设备通过出售、附赠或者出租等方式擅自处分的，由市、县级住房城乡建设主管部门责令限期改正，处五万元以上二十万元以下的罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_25c00395baee_78 := inBand 5000000 20000000
theorem rule_25c00395baee_78 (fen : Nat) :
    check_25c00395baee_78 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_25c00395baee_78 4999999, check_25c00395baee_78 5000000, check_25c00395baee_78 20000000, check_25c00395baee_78 20000001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第七十九条　违反本条例第十九条、第五十八条规定，建设单位、物业服务人不移交资料或者移交资料不符合规定的，由市、县级住房城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_25c00395baee_79 := inBand 1000000 10000000
theorem rule_25c00395baee_79 (fen : Nat) :
    check_25c00395baee_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_25c00395baee_79 999999, check_25c00395baee_79 1000000, check_25c00395baee_79 10000000, check_25c00395baee_79 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第八十条　违反本条例第三十一条规定，建设单位未按要求报送筹备首次业主大会会议所需文件资料的，由县级住房城乡建设主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_25c00395baee_80 := inBand 2000000 5000000
theorem rule_25c00395baee_80 (fen : Nat) :
    check_25c00395baee_80 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_25c00395baee_80 1999999, check_25c00395baee_80 2000000, check_25c00395baee_80 5000000, check_25c00395baee_80 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第八十一条　违反本条例第四十六条的规定，采取停止供水、供电、供气、供热或者利用门禁、电梯卡限制业主出入等方式损害业主合法权益的，由县级市场监督管理部门或者住房城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_25c00395baee_81 := inBand 1000000 3000000
theorem rule_25c00395baee_81 (fen : Nat) :
    check_25c00395baee_81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_25c00395baee_81 999999, check_25c00395baee_81 1000000, check_25c00395baee_81 3000000, check_25c00395baee_81 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第八十三条　违反本条例第五十二条规定，物业服务人未按照规定定期如实公示有关信息的，由县级住房城乡建设主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下的罚款。属于违反明码标价规定的，由县级市场监督管理部门按照价格有关法律、法规的规定处罚。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_25c00395baee_83 := inBand 2000000 5000000
theorem rule_25c00395baee_83 (fen : Nat) :
    check_25c00395baee_83 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_25c00395baee_83 1999999, check_25c00395baee_83 2000000, check_25c00395baee_83 5000000, check_25c00395baee_83 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第八十五条　物业服务人违反本条例第五十九条、第六十条规定的，由县级住房城乡建设主管部门责令限期改正；逾期不改正的，予以通报，处一万元以上十万元以下的罚款。物业服务人有违反治安管理行为的，由公安机关依法予以查处。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_25c00395baee_85 := inBand 1000000 10000000
theorem rule_25c00395baee_85 (fen : Nat) :
    check_25c00395baee_85 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_25c00395baee_85 999999, check_25c00395baee_85 1000000, check_25c00395baee_85 10000000, check_25c00395baee_85 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第八十六条　违反本条例第六十四条规定，有下列行为的，由有关主管部门依法予以查处：
（一）违反第一项规定的，由县级自然资源和规划部门责令限期改正；逾期不改正的，对个人处二千元以上一万元以下的罚款，对单位处一万元以上十万元以下的罚款；
（二）违反第二项规定的，由县级人民政府确定的主管部门依法予以查处；
（三）违反第三项至第五项规定的，由县级城市管理综合行政执法部门按照城市绿化、市容环境等有关法律、法规的规定予以查处；
（四）违反第六项至第十项规定的，由县级城市管理综合行政执法、公安、生态环境等部门按照各自职责依法予以查处；
（五）违反第十一项、第十二项规定的，由县级住房城乡建设主管部门按照《建设工程质量管理条例》、《物业管理条例》等有关规定予以查处；
（六）违反第十三项、第十四项规定的，由消防救援机构依法予以查处。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_25c00395baee_86 := inBand 200000 1000000
theorem rule_25c00395baee_86 (fen : Nat) :
    check_25c00395baee_86 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_25c00395baee_86 199999, check_25c00395baee_86 200000, check_25c00395baee_86 1000000, check_25c00395baee_86 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文
第二十九条　排放污染物的企业事业单位和其他生产经营者应当对监测数据的完整性、真实性和准确性负责。企业事业单位和其他生产经营者，或者其委托的生态环境监测机构、从事环境监测设备和污染防治设施维护运营的第三方机构，不得有下列行为：
（一）对污染源监控系统或者对污染源监控系统中存储、处理、传输的数据和应用程序进行删除、修改、增加、干扰，造成污染源监控系统不能正常运行的；
（二）破坏、损毁监控仪器站房、通讯线路、信息采集传输设备、视频设备、电力设备、空调、风机、采样泵及其他监控设施的，以及破坏、损毁监控设施采样管线，破坏、损毁监控仪器、仪表的；
（三）在自动监测点位及附近区域采取稀释、投放药剂以及其他方式干扰监测数据的；
（四）在人工监测过程中篡改、伪造、销毁原始记录，或者故意操纵、干扰、干预监测活动的；
（五）其他篡改、伪造监测数据的行为。
禁止行为 · 「企业事业单位和其他生产经营者，或者其委托的生态环境监测机构、从事环境监测设备和污染防治设施维护运营的第三方机构，不得有下列行为：」
-/
def check_f9474c35c808_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f9474c35c808_29 (x1 x2 x3 x4 x5 : Bool) :
    check_f9474c35c808_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f9474c35c808_29, and_assoc]
example : (check_f9474c35c808_29 false false false false false, check_f9474c35c808_29 false false false false true, check_f9474c35c808_29 true false false false false) =
    (false, true, true) := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文
第五十条　违反本条例第二十九条规定，环境监测机构、环境影响评价机构以及从事环境监测设备和防治污染设施维护、运营的第三方机构，未按照法律、法规和相关技术规范提供有关环境服务活动，或者在有关环境服务活动中弄虚作假的，由生态环境主管部门和其他负有环境保护监督管理职责的部门责令停业整顿，处十万元以上五十万元以下的罚款，并对其主要负责人处一万元以上十万元以下的罚款；情节严重的，移送相关资质认定机构依法撤销其资质认定证书。对造成的环境污染和生态破坏负有责任的，还应当与造成环境污染和生态破坏的其他责任者承担连带责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_f9474c35c808_50 := inBand 10000000 50000000
theorem rule_f9474c35c808_50 (fen : Nat) :
    check_f9474c35c808_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_f9474c35c808_50 9999999, check_f9474c35c808_50 10000000, check_f9474c35c808_50 50000000, check_f9474c35c808_50 50000001) =
    (false, true, true, false) := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文
第五十一条　违反本条例第三十八条规定，在本市使用的非道路移动机械未经信息编码登记或者未如实登记信息的，由生态环境主管部门责令改正；拒不改正的，对使用者处每台五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f9474c35c808_51 := inBand 50000 100000
theorem rule_f9474c35c808_51 (fen : Nat) :
    check_f9474c35c808_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f9474c35c808_51 49999, check_f9474c35c808_51 50000, check_f9474c35c808_51 100000, check_f9474c35c808_51 100001) =
    (false, true, true, false) := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文
第五十四条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_f9474c35c808_54 := reached 20230301
theorem rule_f9474c35c808_54 (d : Nat) (h : check_f9474c35c808_54 d) (later : Nat) (le : d ≤ later) :
    check_f9474c35c808_54 later := reached_later h le
example : ¬ check_f9474c35c808_54 20230228 ∧ check_f9474c35c808_54 20230301 := by
  unfold check_f9474c35c808_54 reached
  decide

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文
第二十六条　公共信用信息提供主体按照本条例第二十五条的规定认定严重失信主体名单，应当以具有法律效力的文书作为认定依据，并遵守下列程序：
（一）作出认定严重失信主体决定前，应当对信用主体发出预警，告知拟作出决定的事由、依据和当事人依法享有的权利；
（二）对信用主体提出异议的，应当自收到异议申请之日起三个工作日内予以标注、核实，并依据相关规定反馈结果。信用主体要求听证的，公共信用信息提供主体应当依法安排听证；
（三）制作认定严重失信主体的决定文书，载明事由、依据、失信惩戒措施提示、移出条件和程序以及救济措施等内容；
（四）将严重失信主体名单归集至公共信用信息平台，记入信用档案。
法人和非法人组织被列入严重失信主体名单的，公共信用信息提供主体应当在负有责任的法定代表人、主要负责人和其他直接负责人的个人信用档案中同步标注。
工作日数余量 · 「自收到异议申请之日起三个工作日内」
-/
def check_a34b40b41280_26 := remaining .workday 3
theorem rule_a34b40b41280_26 (used : Nat) :
    (∃ r : Int, check_a34b40b41280_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a34b40b41280_26 .workday 2, check_a34b40b41280_26 .workday 3, check_a34b40b41280_26 .workday 4, check_a34b40b41280_26 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文
第五十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_a34b40b41280_55 := reached 20240301
theorem rule_a34b40b41280_55 (d : Nat) (h : check_a34b40b41280_55 d) (later : Nat) (le : d ≤ later) :
    check_a34b40b41280_55 later := reached_later h le
example : ¬ check_a34b40b41280_55 20240229 ∧ check_a34b40b41280_55 20240301 := by
  unfold check_a34b40b41280_55 reached
  decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第十五条　企业工资集体协商中职工方协商代表，由工会组织选派，其中一线岗位职工代表不低于三分之一；尚未建立工会的企业，职工方协商代表由职工民主推选产生。
行业、区域工资集体协商中职工方协商代表，由每个企业工会选派一名代表（未建立工会的企业由全体职工推选），在本企业公示三个工作日，职工无异议后上报行业工会或者区域工会。行业工会或者区域工会从中选派正式代表，其余人员可作为列席代表参与正式协商。
职工方协商代表确定后，应当在三个工作日内向企业及行业、区域内各企业的全体职工进行公示。
工作日数余量 · 「三个工作日内」
-/
def check_eebbfd0624f9_15 := remaining .workday 3
theorem rule_eebbfd0624f9_15 (used : Nat) :
    (∃ r : Int, check_eebbfd0624f9_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_eebbfd0624f9_15 .workday 2, check_eebbfd0624f9_15 .workday 3, check_eebbfd0624f9_15 .workday 4, check_eebbfd0624f9_15 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第十八条　协商代表无法履行职责的，应当在十五日内按照本条例第十二条至第十六条的规定委派或者推选出新的协商代表。
日数余量 · 「十五日内」
-/
def check_eebbfd0624f9_18 := remaining .day 15
theorem rule_eebbfd0624f9_18 (used : Nat) :
    (∃ r : Int, check_eebbfd0624f9_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eebbfd0624f9_18 .day 14, check_eebbfd0624f9_18 .day 15, check_eebbfd0624f9_18 .day 16, check_eebbfd0624f9_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第二十三条　协商双方均应当以书面形式向对方提出进行工资集体协商和订立工资集体合同的要求；另一方应当在收到工资集体协商要求之日起十五日内以书面形式作出答复，明确协商时间，无正当理由不得拒绝。
规模以上企业五分之一以上职工，其他企业、行业、区域三分之一以上职工有工资集体协商要求的，工会应当向企业方发出工资集体协商要约，与企业方开展工资集体协商。未建立工会的企业、行业、区域，所在地工会应当向企业方发出工资集体协商要约，进行工资集体协商。
日数余量 · 「十五日内」
-/
def check_eebbfd0624f9_23 := remaining .day 15
theorem rule_eebbfd0624f9_23 (used : Nat) :
    (∃ r : Int, check_eebbfd0624f9_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eebbfd0624f9_23 .day 14, check_eebbfd0624f9_23 .day 15, check_eebbfd0624f9_23 .day 16, check_eebbfd0624f9_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第二十八条　协商双方达成一致意见后，应当在七日内由企业方制作工资集体合同文本草案。如果出现不可预见的情形导致协商无法进行的，可以中止协商，中止期限最长不超过三十日，超过三十日的，应当重新协商。
日数余量 · 「七日内」
-/
def check_eebbfd0624f9_28 := remaining .day 7
theorem rule_eebbfd0624f9_28 (used : Nat) :
    (∃ r : Int, check_eebbfd0624f9_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eebbfd0624f9_28 .day 6, check_eebbfd0624f9_28 .day 7, check_eebbfd0624f9_28 .day 8, check_eebbfd0624f9_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第三十一条　企业方应当在工资集体合同签订后七日内将工资集体合同文本及下列材料按照规定报送人力资源社会保障行政部门，进行合法性审查：
（一）工资集体合同送审表；
（二）协商双方代表名单；
（三）行业、区域工资集体合同覆盖企业名单及认可协议；
（四）职工代表大会或者职工大会通过工资集体合同草案的决议；
（五）人力资源社会保障行政部门要求报送的其他材料。
日数余量 · 「七日内」
-/
def check_eebbfd0624f9_31 := remaining .day 7
theorem rule_eebbfd0624f9_31 (used : Nat) :
    (∃ r : Int, check_eebbfd0624f9_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eebbfd0624f9_31 .day 6, check_eebbfd0624f9_31 .day 7, check_eebbfd0624f9_31 .day 8, check_eebbfd0624f9_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第三十二条　人力资源社会保障行政部门应当自收到工资集体合同文本之日起十五日内审查完毕，如果没有异议，应当及时向协商双方送达审查意见书，工资集体合同即行生效。如果规定期限内协商双方未收到审查意见书，视为已经人力资源社会保障行政部门同意，工资集体合同即行生效。
审查意见书应当包括以下内容：
（一）协商双方的名称、地址；
（二）收到时间；
（三）审查意见和理由；
（四）作出审查意见的时间。
人力资源社会保障行政部门对工资集体合同有异议的，应当在审查意见中注明修改意见，并自收到工资集体合同之日起十五日内将审查意见通知协商双方，工资集体合同不能生效。协商双方应当就修改意见及时协商，对审查意见无异议的，应当经协商一致后修改工资集体合同，并重新报送审查；一方或者双方对审查意见有异议的，可以依法提起行政复议或者行政诉讼。
日数余量 · 「自收到工资集体合同文本之日起十五日内」
-/
def check_eebbfd0624f9_32 := remaining .day 15
theorem rule_eebbfd0624f9_32 (used : Nat) :
    (∃ r : Int, check_eebbfd0624f9_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eebbfd0624f9_32 .day 14, check_eebbfd0624f9_32 .day 15, check_eebbfd0624f9_32 .day 16, check_eebbfd0624f9_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第三十三条　企业方应当在工资集体合同生效后五日内，将合同文本向全体职工公布。行业、区域性工资集体合同所涉及的各企业要将合同文本与企业认可协议一同向职工公布。
企业、行业、区域工会应当同时将工资集体合同正式文本报送上级工会备案。
日数余量 · 「五日内」
-/
def check_eebbfd0624f9_33 := remaining .day 5
theorem rule_eebbfd0624f9_33 (used : Nat) :
    (∃ r : Int, check_eebbfd0624f9_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_eebbfd0624f9_33 .day 4, check_eebbfd0624f9_33 .day 5, check_eebbfd0624f9_33 .day 6, check_eebbfd0624f9_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第三十四条　在工资集体合同有效期限内，有下列情形之一的，双方可以协商变更或者解除工资集体合同：
（一）双方协商一致的；
（二）签订合同所依据的法律、法规、规章和政策修改或者废止的；
（三）因企业生产经营状况发生重大改变或者破产、兼并、解散、不可抗力等原因致使工资集体合同部分或者全部不能履行的；
（四）城镇居民消费价格指数等发生较大变化的；
（五）工资集体合同约定的变更或者解除条件出现的；
（六）法律、法规和规章规定的其他情形。
任一情形 · 「在工资集体合同有效期限内，有下列情形之一的，双方可以协商变更或者解除工资集体合同：」
-/
def check_eebbfd0624f9_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_eebbfd0624f9_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_eebbfd0624f9_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_eebbfd0624f9_34, and_assoc]
example : (check_eebbfd0624f9_34 false false false false false false, check_eebbfd0624f9_34 false false false false false true, check_eebbfd0624f9_34 true false false false false false) =
    (false, true, true) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第四十一条　企业违反本条例规定，有下列情形之一的，由人力资源社会保障部门责令限期整改；逾期不改的，处以五千元以上一万元以下罚款，并将其列为不良信用企业，纳入人力资源社会保障信用体系和公共信用信息共享平台；情节严重，造成职工怠工、停工等群体性事件，产生恶劣社会影响的，处以十万元以上十五万元以下罚款，同时对企业法定代表人或者企业主要负责人处以一万元以上二万元以下罚款，企业三年内不得享受各级政府的奖励和扶持政策：
（一）拒绝协商或者无正当理由未在规定时限内答复对方提出集体协商要约的；
（二）始终以唯一方案或者立场排斥对方合理意见或者主张，造成工资集体合同无法正常签订的；
（三）协商一致，无正当理由未在规定期限内订立工资集体合同或者未在规定期限内续签的；
（四）阻挠上级工会帮助、指导职工开展工资集体协商的；
（五）拒绝提供或者不按时、不如实提供工资集体协商所需资料的；
（六）阻挠监督检查，或者违反本条例规定拒绝协调处理的；
（七）拒绝为协商代表开展协商提供必要工作时间和工作条件的；
（八）不按照规定报送工资集体合同文本及相关审查资料的；
（九）拒不履行或者不完全履行已经生效的工资集体合同的。
列入不良信用企业的，政府及有关部门应当取消其单位、法定代表人或者主要负责人评优评先资格，可以撤销相关先进称号。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_eebbfd0624f9_41 := inBand 500000 1000000
theorem rule_eebbfd0624f9_41 (fen : Nat) :
    check_eebbfd0624f9_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_eebbfd0624f9_41 499999, check_eebbfd0624f9_41 500000, check_eebbfd0624f9_41 1000000, check_eebbfd0624f9_41 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文
第五条　用水单位应当加强节约用水管理，建立健全节约用水责任制，并遵守下列相关规定：
（一）设立节约用水专门机构或者指定专门人员负责节约用水工作；
（二）加强用水设施的日常维护管理；
（三）建立用水记录台账；
（四）开展节约用水宣传；
（五）法律法规的其他规定。
用水单位没有采取适当措施维护用水设施，或者出现跑、冒、滴、漏等现象没有及时采取措施的，由市、县级人民政府有关部门责令限期改正，予以警告；情节严重，造成水资源较大浪费或者其他严重影响的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_70c5c3eef338_5 := inBand 500000 1000000
theorem rule_70c5c3eef338_5 (fen : Nat) :
    check_70c5c3eef338_5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_70c5c3eef338_5 499999, check_70c5c3eef338_5 500000, check_70c5c3eef338_5 1000000, check_70c5c3eef338_5 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文
第九条　公共供水单位应当采用先进的制水技术、工艺和设备，提高制水效率和质量，提高供水管网安全监测和维护管理水平，预防和减少破损事故，严格控制城镇公共供水管网漏损率。超过国家规定漏损率的，漏损水量不得计入供水企业合理损耗水量。
公共供水单位应当按时向同级人民政府水行政主管部门报送公共供水非居民用水单位的用水情况、超定额（计划）累进加价水费收缴情况等数据信息。未按照规定报送的，由市、县级人民政府水行政主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_70c5c3eef338_9 := inBand 500000 1000000
theorem rule_70c5c3eef338_9 (fen : Nat) :
    check_70c5c3eef338_9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_70c5c3eef338_9 499999, check_70c5c3eef338_9 500000, check_70c5c3eef338_9 1000000, check_70c5c3eef338_9 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文
第十一条　工业企业应当建立节约用水管理制度，使用先进节水技术、工艺和设备，降低用水单耗；采取循环用水、综合利用及废水处理回用等措施，提高水的重复利用率，促进工业节水减排。
水的重复利用率未达到国家强制性标准的，应当及时进行技术改造。未及时进行技术改造的，由市、县级人民政府水行政主管部门责令限期改正，处一万元以上十万元以下罚款。
以水为原料生产啤酒、饮料、纯净水等产品的企业，应当采用节水工艺和技术，产水率不得低于国家标准。未采用节水措施或者未将生产后的尾水回收利用的，由市、县级人民政府水行政主管部门责令限期改正，逾期未改正的，处五千元以上二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_70c5c3eef338_11 := inBand 1000000 10000000
theorem rule_70c5c3eef338_11 (fen : Nat) :
    check_70c5c3eef338_11 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_70c5c3eef338_11 999999, check_70c5c3eef338_11 1000000, check_70c5c3eef338_11 10000000, check_70c5c3eef338_11 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文
第十七条　市、县级人民政府应当在规划建设污水处理设施时，同步安排污水处理回用设施与管网系统建设；加强城乡污水集中处理与利用，鼓励使用再生水，提高污水再生利用率。
再生水管网覆盖范围内的生态景观、工业生产、城市绿化、道路喷洒、车辆冲洗、建筑施工、城市杂用等领域应当优先使用再生水。应当优先使用再生水而不使用的，由市、县级人民政府再生水行政主管部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_70c5c3eef338_17 := inBand 1000000 10000000
theorem rule_70c5c3eef338_17 (fen : Nat) :
    check_70c5c3eef338_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_70c5c3eef338_17 999999, check_70c5c3eef338_17 1000000, check_70c5c3eef338_17 10000000, check_70c5c3eef338_17 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第七条　邮政企业停止办理或者限制办理邮政普遍服务，应当向市邮政管理部门提出申请；市邮政管理部门在收到申请之日起二十日内作出批准或者不予批准的决定。
因不可抗力或者其他特殊原因暂时停止办理或者限制办理的，邮政企业应当及时公告，采取相应的补救措施，并在二十四小时内向市邮政管理部门报告。不可抗力或者其他特殊原因消除后，应当立即恢复办理邮政普遍服务业务。
日数余量 · 「二十日内」
-/
def check_6489091798a8_7 := remaining .day 20
theorem rule_6489091798a8_7 (used : Nat) :
    (∃ r : Int, check_6489091798a8_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6489091798a8_7 .day 19, check_6489091798a8_7 .day 20, check_6489091798a8_7 .day 21, check_6489091798a8_7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第十四条　经营快递业务应当依法取得快递业务经营许可；任何单位和个人未经许可，不得经营快递业务。经营快递业务的企业应当在快递业务经营许可范围内依法经营快递业务，不得超越许可的业务范围和地域范围。
经营快递业务的企业设立分公司、营业部等非法人分支机构，凭企业法人快递业务经营许可证（副本）及所附分支机构名录，到分支机构所在地行政审批部门办理注册登记。经营快递业务的企业应当自取得分支机构营业执照之日起二十日内到市邮政管理部门办理备案手续。经营快递业务的企业撤销分支机构或者其分支机构名录记载事项发生变化的，应当到分支机构所在地邮政管理部门办理撤销、变更备案手续。
在乡镇、街道、社区、学校、便利店等设立的快递末端网点，自设立之日起二十日内到市邮政管理部门办理备案手续，无需办理营业执照。
日数余量 · 「自取得分支机构营业执照之日起二十日内」
-/
def check_6489091798a8_14 := remaining .day 20
theorem rule_6489091798a8_14 (used : Nat) :
    (∃ r : Int, check_6489091798a8_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6489091798a8_14 .day 19, check_6489091798a8_14 .day 20, check_6489091798a8_14 .day 21, check_6489091798a8_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第二十八条　邮政企业、快递企业应当建立服务质量监督与投诉制度，对用户的投诉应当及时处理并在七日内予以答复。用户对处理结果不满意的，可以向邮政管理部门申诉。
邮政管理部门依法处理用户对邮政企业、快递企业服务质量提出的申诉，并自接到申诉之日起三十日内作出答复。
邮政企业、快递企业应当配合邮政管理部门的调查处理工作。
日数余量 · 「七日内」
-/
def check_6489091798a8_28 := remaining .day 7
theorem rule_6489091798a8_28 (used : Nat) :
    (∃ r : Int, check_6489091798a8_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6489091798a8_28 .day 6, check_6489091798a8_28 .day 7, check_6489091798a8_28 .day 8, check_6489091798a8_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第三十二条　邮政企业、快递企业违反本条例第十条规定的，由邮政管理部门责令限期改正，可以处五千元以上一万元以下罚款；逾期未改正的，责令停业整顿，并处一万元以上三万元以下罚款；涉嫌犯罪的，移送司法机关依法处理。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_6489091798a8_32 := inBand 500000 1000000
theorem rule_6489091798a8_32 (fen : Nat) :
    check_6489091798a8_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6489091798a8_32 499999, check_6489091798a8_32 500000, check_6489091798a8_32 1000000, check_6489091798a8_32 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第三十三条　邮政企业、快递企业违反本条例第十一条第一款规定，不执行收寄验视制度、违反规定收寄禁止寄递物品或者限制寄递物品的，依照《中华人民共和国邮政法》第七十五条予以处罚。
违反本条例第十一条第二款规定收寄药品的，由邮政管理部门处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_6489091798a8_33 := inBand 500000 1000000
theorem rule_6489091798a8_33 (fen : Nat) :
    check_6489091798a8_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6489091798a8_33 499999, check_6489091798a8_33 500000, check_6489091798a8_33 1000000, check_6489091798a8_33 1000001) =
    (false, true, true, false) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第三十四条　违反本条例第十二条第四项规定的，按照《中华人民共和国个人信息保护法》、《中华人民共和国邮政法》、《快递暂行条例》等有关法律法规的规定执行；违反其他规定的，由邮政管理部门责令限期改正，有违法所得的，没收非法物品和违法所得；逾期未改正的，处一千元以上三千元以下的罚款；情节严重的，处三千元以上一万元以下的罚款，对邮政企业直接负责的主管人员和其他直接责任人员依法追究责任。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_6489091798a8_34 := inBand 100000 300000
theorem rule_6489091798a8_34 (fen : Nat) :
    check_6489091798a8_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_6489091798a8_34 99999, check_6489091798a8_34 100000, check_6489091798a8_34 300000, check_6489091798a8_34 300001) =
    (false, true, true, false) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第三十五条　经营快递业务的企业违反本条例第十四条第二款规定，未办理分支机构备案、撤销、变更手续的，由邮政管理部门责令改正，可以处一万元以下罚款；情节严重的，处一万元以上五万元以下罚款，并可以责令停业整顿。
经营快递业务的企业提交备案材料时隐瞒真实情况、弄虚作假的，由邮政管理部门责令改正，可以处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6489091798a8_35 := inBand 1000000 5000000
theorem rule_6489091798a8_35 (fen : Nat) :
    check_6489091798a8_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6489091798a8_35 999999, check_6489091798a8_35 1000000, check_6489091798a8_35 5000000, check_6489091798a8_35 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
