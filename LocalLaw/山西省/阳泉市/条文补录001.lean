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

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第二十九条　住宅专项维修资金由所在地市、县（区）人民政府住房和城乡建设行政主管部门代为管理的，出现本办法第二十八条所列情形，需要立即实施维修的，按照以下程序办理：
申请人按照本办法第二十五条规定，向所在地市、县（区）人民政府住房和城乡建设行政主管部门申请应急使用住宅专项维修资金；
（二）申请人应当同时在物业区域内的显著位置张贴公告，公告时间不少于三日；
（三）市、县（区）人民政府住房和城乡建设行政主管部门接到申请后，应当立即组织人员进行审核，在接到申请后一个工作日内作出是否同意的决定。审核同意后，按照合同约定向维修单位、施工企业划转一定比例的资金；
（四）涉及电梯、消防设施故障的，申请人应当同时书面报告市场监督管理部门、应急管理部门，由相关管理部门实地查勘确认；
（五）应急维修由申请人组织实施。申请人无法组织实施的，由物业所在地市、县（区）人民政府住房和城乡建设行政主管部门委托街道办事处或者乡（镇）人民政府组织代修；
（六）维修工程竣工后，由申请人或者代修人组织相关人员对维修工程进行验收；
（七）维修工程验收合格后，申请人或者组织代修人应当将应急维修工程验收意见、审价结果、工程实际使用住宅专项维修资金总额及业主分摊费用情况等在物业区域内显著位置进行公告，公告时间不少于十个工作日；
（八）维修工程验收公告后，申请人持验收报告、审价报告等资料向住宅专项维修资金的代管中心，申请拨付应急使用住宅专项维修资金的剩余款项。
工作日数余量 · 「一个工作日内」
-/
def check_28d1f0f418bf_29 := remaining .workday 1
theorem rule_28d1f0f418bf_29 (used : Nat) :
    (∃ r : Int, check_28d1f0f418bf_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_28d1f0f418bf_29 .workday 0, check_28d1f0f418bf_29 .workday 1, check_28d1f0f418bf_29 .workday 2, check_28d1f0f418bf_29 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第四十条　开发建设单位、物业服务企业代收住宅专项维修资金，未在本办法实施之日起六十日内移交的，由市、县（区）人民政府住房和城乡建设行政主管部门责令限期移交；逾期未移交的，处代收金额百分之一以上百分之五以下的罚款；构成犯罪的，依法追究刑事责任。
日数余量 · 「六十日内」
-/
def check_28d1f0f418bf_40 := remaining .day 60
theorem rule_28d1f0f418bf_40 (used : Nat) :
    (∃ r : Int, check_28d1f0f418bf_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_28d1f0f418bf_40 .day 59, check_28d1f0f418bf_40 .day 60, check_28d1f0f418bf_40 .day 61, check_28d1f0f418bf_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文
第二十四条　本办法自2022年5月1日起施行。
施行日 · 「本办法自2022年5月1日起施行。」
-/
def check_853157b2be41_24 := reached 20220501
theorem rule_853157b2be41_24 (d : Nat) (h : check_853157b2be41_24 d) (later : Nat) (le : d ≤ later) :
    check_853157b2be41_24 later := reached_later h le
example : ¬ check_853157b2be41_24 20220430 ∧ check_853157b2be41_24 20220501 := by
  unfold check_853157b2be41_24 reached
  decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文
第六十七条　市人民代表大会及其常务委员会制定的法规，应当在该法规草案第一次审议并作修改后，将修改草案送省人民代表大会常务委员会法制工作委员会征求意见；法规草案表决前，应当送省人民代表大会常务委员会组成人员征求意见，并反馈采纳情况；在法规通过后十五日内，向省人民代表大会常务委员会报请批准。
报请批准法规的书面报告、法规文本及其说明和有关资料的准备工作，由常务委员会办公室负责办理。
日数余量 · 「十五日内」
-/
def check_88a1a68cbcbc_67 := remaining .day 15
theorem rule_88a1a68cbcbc_67 (used : Nat) :
    (∃ r : Int, check_88a1a68cbcbc_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_88a1a68cbcbc_67 .day 14, check_88a1a68cbcbc_67 .day 15, check_88a1a68cbcbc_67 .day 16, check_88a1a68cbcbc_67 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文
第七十二条　经省人民代表大会常务委员会批准的法规和市人民代表大会常务委员会通过的法规解释，应当在市人民代表大会常务委员会主任签署公告后五日内发布公告和法规文本以及草案说明、审议结果的报告等，未经公布的，不具有法律效力。
公布法规的公告，应当载明该法规的制定机关、通过和施行日期；经过批准的法规，公告中还应当载明该法规的批准机关和批准日期。
日数余量 · 「五日内」
-/
def check_88a1a68cbcbc_72 := remaining .day 5
theorem rule_88a1a68cbcbc_72 (used : Nat) :
    (∃ r : Int, check_88a1a68cbcbc_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_88a1a68cbcbc_72 .day 4, check_88a1a68cbcbc_72 .day 5, check_88a1a68cbcbc_72 .day 6, check_88a1a68cbcbc_72 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文
第七十四条　法规要求本市有关组织对专门事项作出配套规定的，有关组织应当自法规施行之日起三个月内作出规定，并在配套规定公布后三十日内报常务委员会备案。
有关组织未能按时作出配套规定的，应当向常务委员会说明情况。
日数余量 · 「三十日内」
-/
def check_88a1a68cbcbc_74 := remaining .day 30
theorem rule_88a1a68cbcbc_74 (used : Nat) :
    (∃ r : Int, check_88a1a68cbcbc_74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_88a1a68cbcbc_74 .day 29, check_88a1a68cbcbc_74 .day 30, check_88a1a68cbcbc_74 .day 31, check_88a1a68cbcbc_74 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文
第十五条　用水单位和个人应当按照规定的计量标准、水价标准和约定按月缴纳水费。
用水单位和个人无正当理由逾期未缴纳水费的，城市供水单位可以向用水单位和个人发出催缴通知。用水单位和个人在接到通知后六十日内仍未缴纳水费的，城市供水单位可以依据供用水合同约定要求其支付违约金。用水单位和个人经催缴仍不缴纳水费及违约金的，城市供水单位可以按照国家规定程序中止供水。中止供水的，应当提前十日通知用水单位和个人。被中止供水的用水单位和个人缴纳水费及违约金后，城市供水单位应当及时恢复供水。
日数余量 · 「六十日内」
-/
def check_f00cbfab531b_15 := remaining .day 60
theorem rule_f00cbfab531b_15 (used : Nat) :
    (∃ r : Int, check_f00cbfab531b_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f00cbfab531b_15 .day 59, check_f00cbfab531b_15 .day 60, check_f00cbfab531b_15 .day 61, check_f00cbfab531b_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文
第三十八条　违反本条例，有下列情形之一的，由城市供水行政主管部门责令停止违法行为，可以并处三千元以上三万元以下罚款；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）无证或者超越资质证书规定的经营范围进行城市供水工程和二次供水设施设计或者施工的；
（二）未按照国家有关技术标准和规范进行城市供水工程的设计或者施工的；
（三）违反城市供水发展规划及其年度建设计划建设城市供水工程的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_f00cbfab531b_38 := inBand 300000 3000000
theorem rule_f00cbfab531b_38 (fen : Nat) :
    check_f00cbfab531b_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_f00cbfab531b_38 299999, check_f00cbfab531b_38 300000, check_f00cbfab531b_38 3000000, check_f00cbfab531b_38 3000001) =
    (false, true, true, false) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文
第三十九条　违反本条例规定，在城市公共供水安全保护范围内进行危害供水设施安全活动的，由城市供水行政主管部门责令限期改正，可以并处三千元以上三万元以下罚款；造成经济损失的，应当依法承担赔偿责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_f00cbfab531b_39 := inBand 300000 3000000
theorem rule_f00cbfab531b_39 (fen : Nat) :
    check_f00cbfab531b_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_f00cbfab531b_39 299999, check_f00cbfab531b_39 300000, check_f00cbfab531b_39 3000000, check_f00cbfab531b_39 3000001) =
    (false, true, true, false) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文
第四十条　违反本条例规定，新建、改建和扩建的工程项目未按照规定配套建设节约用水设施或者节约用水设施经验收没有达到国家规定的要求，擅自投入使用的，由市、县（区）人民政府城市供水行政主管部门责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_f00cbfab531b_40 := inBand 5000000 10000000
theorem rule_f00cbfab531b_40 (fen : Nat) :
    check_f00cbfab531b_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f00cbfab531b_40 4999999, check_f00cbfab531b_40 5000000, check_f00cbfab531b_40 10000000, check_f00cbfab531b_40 10000001) =
    (false, true, true, false) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第三十四条　因救灾、抢险确实需要立即砍伐、移植、修剪树木的，除古树名木外，可以先行处理。但是，在险情排除后的十日内，应当到市、县（区）行政审批服务管理部门补办有关手续。
日数余量 · 「十日内」
-/
def check_6b9dbf899700_34 := remaining .day 10
theorem rule_6b9dbf899700_34 (used : Nat) :
    (∃ r : Int, check_6b9dbf899700_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6b9dbf899700_34 .day 9, check_6b9dbf899700_34 .day 10, check_6b9dbf899700_34 .day 11, check_6b9dbf899700_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第三十七条　禁止破坏绿化及其设施的下列行为：
（一）在公园、广场等公共绿地擅自设置广告牌匾或者建造其他建筑物、构筑物；
（二）毁损绿化设施；
（三）在绿地内停车、堆放物品；
（四）在树木上擅自设置广告牌、标语牌或者牵拉绳索、架设线缆；
（五）在树冠下设置影响树木正常生长的摊点；
（六）就树盖房，以树承重或者围圈树木；
（七）攀折树木，拴、钉、刻、划树木，剥刮树皮；
（八）穿行绿篱，践踏草坪，采摘花草、果实；
（九）在绿地内倾倒污水、废弃物；
（十）在绿地内挖沙、取土、采石；
（十一）其他损坏城市绿化及设施的行为。
禁止行为 · 「禁止破坏绿化及其设施的下列行为：」
-/
def check_6b9dbf899700_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_6b9dbf899700_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_6b9dbf899700_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_6b9dbf899700_37, and_assoc]
example : (check_6b9dbf899700_37 false false false false false false false false false false false, check_6b9dbf899700_37 false false false false false false false false false false true, check_6b9dbf899700_37 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第四十二条　城市绿化行政主管部门应当按照城市绿化管理规范和标准，加强城市绿化工作的监督检查和指导，及时处理城市绿化违法行为的投诉和举报。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理结果告知投诉、举报人。对不属于职责范围内的事项，及时移交有关部门，并将移交情况告知投诉、举报人。
工作日数余量 · 「十个工作日内」
-/
def check_6b9dbf899700_42 := remaining .workday 10
theorem rule_6b9dbf899700_42 (used : Nat) :
    (∃ r : Int, check_6b9dbf899700_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6b9dbf899700_42 .workday 9, check_6b9dbf899700_42 .workday 10, check_6b9dbf899700_42 .workday 11, check_6b9dbf899700_42 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第四十六条　违反本条例规定，暂缓建设用地在六个月内未实施临时绿化的，由城市绿化行政主管部门责令国有土地使用权人限期绿化；逾期未完成绿化的，按照未临时绿化面积，处以每平方米二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_6b9dbf899700_46 := inBand 20000 50000
theorem rule_6b9dbf899700_46 (fen : Nat) :
    check_6b9dbf899700_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_6b9dbf899700_46 19999, check_6b9dbf899700_46 20000, check_6b9dbf899700_46 50000, check_6b9dbf899700_46 50001) =
    (false, true, true, false) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第四十七条　违反本条例规定，擅自占用城市绿化用地的，由城市绿化行政主管部门责令限期退还，恢复原状，并视情节轻重，处以每平方米一百元以上二百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_6b9dbf899700_47 := inBand 10000 20000
theorem rule_6b9dbf899700_47 (fen : Nat) :
    check_6b9dbf899700_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_6b9dbf899700_47 9999, check_6b9dbf899700_47 10000, check_6b9dbf899700_47 20000, check_6b9dbf899700_47 20001) =
    (false, true, true, false) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第五十二条　本条例自2022年1月25日起施行。
施行日 · 「本条例自2022年1月25日起施行。」
-/
def check_6b9dbf899700_52 := reached 20220125
theorem rule_6b9dbf899700_52 (d : Nat) (h : check_6b9dbf899700_52 d) (later : Nat) (le : d ≤ later) :
    check_6b9dbf899700_52 later := reached_later h le
example : ¬ check_6b9dbf899700_52 20220124 ∧ check_6b9dbf899700_52 20220125 := by
  unfold check_6b9dbf899700_52 reached
  decide

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文
第三十五条　饮食服务业的经营者应当使用燃气、电等清洁能源炉灶，安装符合国家排放标准的油烟和异味处理装置，通过专门的油烟通道排放油烟、废气等污染物，不得有下列行为：
（一）使用煤、木材、煤油、柴油等污染环境的燃料；
（二）在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；
（三）在道路、内街、车站、广场、公园等公共场所露天摆设烧烤等产生油烟、废气的摊档，或者为露天烧烤经营活动提供场地；
（四）将油烟、废气排入地下设施。
禁止行为 · 「饮食服务业的经营者应当使用燃气、电等清洁能源炉灶，安装符合国家排放标准的油烟和异味处理装置，通过专门的油烟通道排放油烟、废气等污染物，不得有下列行为：」
-/
def check_e7df511470a1_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e7df511470a1_35 (x1 x2 x3 x4 : Bool) :
    check_e7df511470a1_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e7df511470a1_35, and_assoc]
example : (check_e7df511470a1_35 false false false false, check_e7df511470a1_35 false false false true, check_e7df511470a1_35 true false false false) =
    (false, true, true) := by decide

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文
第四十三条　违反本条例规定，煤矸石未密闭存放、采取有效覆盖措施或者防燃措施的，由市、县（区）人民政府生态环境等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e7df511470a1_43 := inBand 1000000 10000000
theorem rule_e7df511470a1_43 (fen : Nat) :
    check_e7df511470a1_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e7df511470a1_43 999999, check_e7df511470a1_43 1000000, check_e7df511470a1_43 10000000, check_e7df511470a1_43 10000001) =
    (false, true, true, false) := by decide

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文
第四十五条　违反本条例规定，建筑施工、矿产资源开采和加工、物料堆放未依法采取有效措施防治扬尘污染的，或者未依法对裸露地面实施绿化、硬化、遮盖或者铺装的，由市、县（区）人民政府有关监督管理部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e7df511470a1_45 := inBand 1000000 10000000
theorem rule_e7df511470a1_45 (fen : Nat) :
    check_e7df511470a1_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e7df511470a1_45 999999, check_e7df511470a1_45 1000000, check_e7df511470a1_45 10000000, check_e7df511470a1_45 10000001) =
    (false, true, true, false) := by decide

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文
第四十六条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由市、县（区）人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_e7df511470a1_46 := inBand 200000 2000000
theorem rule_e7df511470a1_46 (fen : Nat) :
    check_e7df511470a1_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e7df511470a1_46 199999, check_e7df511470a1_46 200000, check_e7df511470a1_46 2000000, check_e7df511470a1_46 2000001) =
    (false, true, true, false) := by decide

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文
第二十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_ae9c86965c4f_24 := reached 20260101
theorem rule_ae9c86965c4f_24 (d : Nat) (h : check_ae9c86965c4f_24 d) (later : Nat) (le : d ≤ later) :
    check_ae9c86965c4f_24 later := reached_later h le
example : ¬ check_ae9c86965c4f_24 20251231 ∧ check_ae9c86965c4f_24 20260101 := by
  unfold check_ae9c86965c4f_24 reached
  decide

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文
第十四条　智能网联汽车的安全员或者驾驶人应当符合下列条件：
（一）与道路测试、示范应用和示范运营主体签订有劳动合同或者劳务合同；
（二）取得相应准驾车型驾驶证并具有3年以上驾驶经历；
（三）最近连续3个记分周期内没有被记满12分记录；
（四）最近1年内无超速50%以上、超员、超载、违反交通信号灯通行等严重交通违法行为记录；
（五）无饮酒后驾驶或者醉酒驾驶机动车记录，无服用国家管制的精神药品或者麻醉药品记录；
（六）无致人死亡或者重伤且负有责任的交通事故记录；
（七）经道路测试、示范应用和示范运营主体培训合格，熟悉自动驾驶功能测试评价规程、示范应用方案，掌握车辆道路测试、示范应用操作方法，具备紧急状态下应急处置能力；
（八）法律、法规规定的其他条件。
全部条件 · 「智能网联汽车的安全员或者驾驶人应当符合下列条件：」
-/
def check_682d85304e29_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_682d85304e29_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_682d85304e29_14 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_682d85304e29_14, and_assoc]
example : (check_682d85304e29_14 true true true true true true true true, check_682d85304e29_14 true true true true true true true false, check_682d85304e29_14 false true true true true true true true) =
    (true, false, false) := by decide

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文
第三十六条　本办法自2024年1月1日起施行。
施行日 · 「本办法自2024年1月1日起施行。」
-/
def check_682d85304e29_36 := reached 20240101
theorem rule_682d85304e29_36 (d : Nat) (h : check_682d85304e29_36 d) (later : Nat) (le : d ≤ later) :
    check_682d85304e29_36 later := reached_later h le
example : ¬ check_682d85304e29_36 20231231 ∧ check_682d85304e29_36 20240101 := by
  unfold check_682d85304e29_36 reached
  decide

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文
第二十四条　违反本条例规定，非道路移动机械所有人在编码登记中弄虚作假或者伪造、变造、转借非道路移动机械环保标牌的，由生态环境主管部门责令改正，并处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_206f65518703_24 := inBand 200000 500000
theorem rule_206f65518703_24 (fen : Nat) :
    check_206f65518703_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_206f65518703_24 199999, check_206f65518703_24 200000, check_206f65518703_24 500000, check_206f65518703_24 500001) =
    (false, true, true, false) := by decide

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文
第三十二条　容易招致或者孳生病媒生物场所的管理者未按照规定配备病媒生物预防控制设施设备，或者擅自停止使用、拆除病媒生物预防控制设施设备的，由市、县（区）人民政府卫生健康行政主管部门责令限期改正；逾期不改的，给予警告，并处以一千元以上一万元以下罚款；对拒绝监督的，处以一万元以上三万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_3ae52e018cc5_32 := inBand 100000 1000000
theorem rule_3ae52e018cc5_32 (fen : Nat) :
    check_3ae52e018cc5_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3ae52e018cc5_32 99999, check_3ae52e018cc5_32 100000, check_3ae52e018cc5_32 1000000, check_3ae52e018cc5_32 1000001) =
    (false, true, true, false) := by decide

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文
第三十四条　禁止吸烟场所未设置醒目的禁止吸烟标志的，由本条例第二十二条规定的有关行政主管部门按照职责范围责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
个人在禁止吸烟场所和区域吸烟的，由市、县（区）人民政府卫生健康行政主管部门责令改正，拒不改正的，处五十元以上一百元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_3ae52e018cc5_34 := inBand 100000 1000000
theorem rule_3ae52e018cc5_34 (fen : Nat) :
    check_3ae52e018cc5_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3ae52e018cc5_34 99999, check_3ae52e018cc5_34 100000, check_3ae52e018cc5_34 1000000, check_3ae52e018cc5_34 1000001) =
    (false, true, true, false) := by decide

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文
第三十六条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_3ae52e018cc5_36 := reached 20190501
theorem rule_3ae52e018cc5_36 (d : Nat) (h : check_3ae52e018cc5_36 d) (later : Nat) (le : d ≤ later) :
    check_3ae52e018cc5_36 later := reached_later h le
example : ¬ check_3ae52e018cc5_36 20190430 ∧ check_3ae52e018cc5_36 20190501 := by
  unfold check_3ae52e018cc5_36 reached
  decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第十八条　业主委员会会议应当按照业主大会议事规则以及业主大会的决定召开。经三分之一以上的委员提议，可以召开临时会议。业主委员会应当自选举之日起七日内召开首次会议，推选业主委员会主任和副主任。
业主委员会会议由主任或者主任委托的副主任负责召集，应当有过半数的委员出席，作出的决定应当经全体委员半数以上同意。委员不得委托他人出席会议。
日数余量 · 「自选举之日起七日内」
-/
def check_464a96bedbd1_18 := remaining .day 7
theorem rule_464a96bedbd1_18 (used : Nat) :
    (∃ r : Int, check_464a96bedbd1_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_464a96bedbd1_18 .day 6, check_464a96bedbd1_18 .day 7, check_464a96bedbd1_18 .day 8, check_464a96bedbd1_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第十九条　业主大会、业主委员会会议依法作出的决定，对本物业管理区域内的全体业主和物业使用人具有约束力。
业主大会、业主委员会会议的决定应当自作出之日起三日内在物业管理区域内显著位置公告。
业主大会、业主委员会会议作出的决定违反法律、法规的，物业所在地的市、县（区）住房和城乡建设主管部门或者街道办事处、乡（镇）人民政府应当责令限期改正或者撤销其决定，并通告全体业主。
日数余量 · 「自作出之日起三日内」
-/
def check_464a96bedbd1_19 := remaining .day 3
theorem rule_464a96bedbd1_19 (used : Nat) :
    (∃ r : Int, check_464a96bedbd1_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_464a96bedbd1_19 .day 2, check_464a96bedbd1_19 .day 3, check_464a96bedbd1_19 .day 4, check_464a96bedbd1_19 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第二十二条　物业管理委员会是临时机构，代行业主委员会部分职责。有下列情形之一的，街道办事处或者乡（镇）人民政府应当组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，但是确有困难未成立的；
（三）业主大会成立后，未能选举产生业主委员会的。
符合前款条件的，街道办事处或者乡（镇）人民政府应当对拟组建物业管理委员会事项进行公告，自公告之日起三十日内完成组建。
日数余量 · 「自公告之日起三十日内」
-/
def check_464a96bedbd1_22 := remaining .day 30
theorem rule_464a96bedbd1_22 (used : Nat) :
    (∃ r : Int, check_464a96bedbd1_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_464a96bedbd1_22 .day 29, check_464a96bedbd1_22 .day 30, check_464a96bedbd1_22 .day 31, check_464a96bedbd1_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第二十四条　物业管理委员会由居（村）民委员会代表、社区工作者、网格员、业主代表等七人以上单数组成。其中业主代表不少于物业管理委员会成员人数的二分之一。
物业管理委员会主任由居（村）民委员会代表担任，副主任由居（村）民委员会指定一名业主代表担任。物业管理委员会成员名单应当自确定之日起三日内在物业管理区域内显著位置公示，公示期不少于七日。
日数余量 · 「自确定之日起三日内」
-/
def check_464a96bedbd1_24 := remaining .day 3
theorem rule_464a96bedbd1_24 (used : Nat) :
    (∃ r : Int, check_464a96bedbd1_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_464a96bedbd1_24 .day 2, check_464a96bedbd1_24 .day 3, check_464a96bedbd1_24 .day 4, check_464a96bedbd1_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第二十七条　物业管理委员会应当在业主委员会选举产生之日起七日内向业主委员会移交相关资料和财物，移交后自动解散。因物业管理区域调整、房屋灭失等客观原因致使物业管理委员会无法存续的，街道办事处、乡（镇）人民政府应当解散物业管理委员会。
日数余量 · 「七日内」
-/
def check_464a96bedbd1_27 := remaining .day 7
theorem rule_464a96bedbd1_27 (used : Nat) :
    (∃ r : Int, check_464a96bedbd1_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_464a96bedbd1_27 .day 6, check_464a96bedbd1_27 .day 7, check_464a96bedbd1_27 .day 8, check_464a96bedbd1_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第三十一条　建设单位应当与前期物业服务人办理物业承接查验，并移交下列资料：
（一）物业管理区域划分的相关文件；
（二）竣工总平面图、单体建筑、结构、设备的竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（三）设施设备的安装、使用和维护保养等技术资料；
（四）物业质量保修文件和物业使用说明文件；
（五）物业管理必需的其他资料。
物业已投入使用，上述资料未移交的，应当移交；资料不全的，应当补齐。
前期物业服务人应当自物业承接后三十日内，将建设单位移交的资料连同前期物业服务合同等文件报物业所在地的街道办事处或者乡（镇）人民政府备案。
日数余量 · 「三十日内」
-/
def check_464a96bedbd1_31 := remaining .day 30
theorem rule_464a96bedbd1_31 (used : Nat) :
    (∃ r : Int, check_464a96bedbd1_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_464a96bedbd1_31 .day 29, check_464a96bedbd1_31 .day 30, check_464a96bedbd1_31 .day 31, check_464a96bedbd1_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第三十三条　业主委员会或者物业管理委员会应当与物业服务人签订书面物业服务合同。物业服务人应当自合同签订或变更之日起十五日内将合同文本报街道办事处或者乡（镇）人民政府备案。
物业服务合同的内容应当包括服务事项、服务等级、服务费用标准和收取办法、维修资金的使用、服务用房的管理和使用、服务期限、服务交接等。
日数余量 · 「自合同签订或变更之日起十五日内」
-/
def check_464a96bedbd1_33 := remaining .day 15
theorem rule_464a96bedbd1_33 (used : Nat) :
    (∃ r : Int, check_464a96bedbd1_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_464a96bedbd1_33 .day 14, check_464a96bedbd1_33 .day 15, check_464a96bedbd1_33 .day 16, check_464a96bedbd1_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第五十四条　违反本条例规定，建设单位有下列情形之一的，由市、县（区）住房和城乡建设主管部门给予处罚：
（一）在物业管理区域内不按照规定配置必要的物业管理用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款；
（二）未通过招投标方式或者未经批准擅自采用协议方式选聘物业服务人的，责令限期改正，给予警告，可以并处十万元以下的罚款；
（三）不移交有关资料的，责令限期改正；逾期仍不移交有关资料的，给予通报批评，处一万元以上十万元以下的罚款；
（四）擅自处分属于业主的物业共有部分、共用设施设备的所有权或者使用权的，处五万元以上二十万元以下的罚款；给业主造成损失的，依法承担赔偿责任。
任一情形 · 「违反本条例规定，建设单位有下列情形之一的，由市、县（区）住房和城乡建设主管部门给予处罚：」
-/
def check_464a96bedbd1_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_464a96bedbd1_54 (x1 x2 x3 x4 : Bool) :
    check_464a96bedbd1_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_464a96bedbd1_54, and_assoc]
example : (check_464a96bedbd1_54 false false false false, check_464a96bedbd1_54 false false false true, check_464a96bedbd1_54 true false false false) =
    (false, true, true) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第二十条　电动自行车行驶证、号牌灭失、丢失、损毁的，电动自行车所有人应当在三十日内持本人身份证明向公安机关交通管理部门申请补领或者换领。
补领或者换领手续办理完毕前，电动自行车不得上道路行驶。
日数余量 · 「三十日内」
-/
def check_6d4f4192b9b5_20 := remaining .day 30
theorem rule_6d4f4192b9b5_20 (used : Nat) :
    (∃ r : Int, check_6d4f4192b9b5_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6d4f4192b9b5_20 .day 29, check_6d4f4192b9b5_20 .day 30, check_6d4f4192b9b5_20 .day 31, check_6d4f4192b9b5_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第二十一条　已经登记上牌的电动自行车有下列情形之一的，电动自行车所有人应当在三十日内向公安机关交通管理部门申请变更登记：
（一）改变车身颜色的；
（二）更换电动机的；
（三）车辆所有权变更的；
（四）所有人姓名或者名称、联系方式变更的。
任一情形 · 「已经登记上牌的电动自行车有下列情形之一的，电动自行车所有人应当在三十日内向公安机关交通管理部门申请变更登记：」
-/
def check_6d4f4192b9b5_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6d4f4192b9b5_21 (x1 x2 x3 x4 : Bool) :
    check_6d4f4192b9b5_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6d4f4192b9b5_21, and_assoc]
example : (check_6d4f4192b9b5_21 false false false false, check_6d4f4192b9b5_21 false false false true, check_6d4f4192b9b5_21 true false false false) =
    (false, true, true) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第二十二条　已经登记上牌的电动自行车有下列情形之一的，电动自行车所有人应当在三十日内向公安机关交通管理部门申请注销登记：
（一）因车辆毁坏、灭失、报废等原因不再使用的；
（二）因质量问题退车的；
（三）车辆迁出本市的；
（四）其他需要注销的情形。
任一情形 · 「已经登记上牌的电动自行车有下列情形之一的，电动自行车所有人应当在三十日内向公安机关交通管理部门申请注销登记：」
-/
def check_6d4f4192b9b5_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6d4f4192b9b5_22 (x1 x2 x3 x4 : Bool) :
    check_6d4f4192b9b5_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6d4f4192b9b5_22, and_assoc]
example : (check_6d4f4192b9b5_22 false false false false, check_6d4f4192b9b5_22 false false false true, check_6d4f4192b9b5_22 true false false false) =
    (false, true, true) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第二十五条　驾驶电动自行车上道路行驶，不得有下列行为：
（一）不遵守交通信号灯、交通标志、交通标线，不服从交通警察指挥或者交通协管人员引导，违反限制通行、禁止通行或者交通管制规定；
（二）超速行驶、逆向行驶，不按规定掉头；
（三）扶身并行、互相追逐或者曲折竞驶；
（四）醉酒驾驶；
（五）牵引动物；
（六）驾驶拼装、非法改装和加装妨碍交通安全装置的电动自行车上道路行驶；
（七）浏览、使用手持电话或者其他电子通讯设备等妨碍驾驶安全的行为；
（八）超越前车时妨碍被超越车辆的正常行驶，行经人车流量较大路段、交叉路口、人行横道、急弯路等容易发生危险的路段时超车；
（九）法律、法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车上道路行驶，不得有下列行为：」
-/
def check_6d4f4192b9b5_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_6d4f4192b9b5_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_6d4f4192b9b5_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_6d4f4192b9b5_25, and_assoc]
example : (check_6d4f4192b9b5_25 false false false false false false false false false, check_6d4f4192b9b5_25 false false false false false false false false true, check_6d4f4192b9b5_25 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第三十五条　电动自行车停放、充电时，不得有下列行为：
（一）在高层民用建筑的公共门厅、疏散走道、楼梯间、安全出口停放或者充电；
（二）在人员密集场所内为电动自行车充电；
（三）圈占、遮挡消火栓，占用防火间距或者消防车通道，妨碍消防车通行；
（四）违反安全用电要求铺设电路和插座充电；
（五）将电动自行车蓄电池拆除后，携带至建筑公共区域；
（六）其他违反消防安全规定的行为。
禁止行为 · 「电动自行车停放、充电时，不得有下列行为：」
-/
def check_6d4f4192b9b5_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6d4f4192b9b5_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6d4f4192b9b5_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6d4f4192b9b5_35, and_assoc]
example : (check_6d4f4192b9b5_35 false false false false false false, check_6d4f4192b9b5_35 false false false false false true, check_6d4f4192b9b5_35 true false false false false false) =
    (false, true, true) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第四十条　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处二十元罚款：
（一）驾驶人、乘坐人未佩戴安全头盔的；
（二）不遵守交通信号灯、交通标志、交通标线的；
（三）违反规定载人、载物的；
（四）超车时妨碍被超越的车辆行驶的；
（五）不服从交通警察指挥或者交通协管人员引导的；
（六）违反限制通行、禁止通行或者交通管制规定的。
任一情形 · 「违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处二十元罚款：」
-/
def check_6d4f4192b9b5_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6d4f4192b9b5_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6d4f4192b9b5_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6d4f4192b9b5_40, and_assoc]
example : (check_6d4f4192b9b5_40 false false false false false false, check_6d4f4192b9b5_40 false false false false false true, check_6d4f4192b9b5_40 true false false false false false) =
    (false, true, true) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第四十一条　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处三十元罚款：
（一）牵引动物的；
（二）驾驶时扶身并行、互相追逐或者曲折竞驶的；
（三）浏览、使用手持电话或者其他电子通讯设备等妨碍驾驶安全的行为。
任一情形 · 「违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处三十元罚款：」
-/
def check_6d4f4192b9b5_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6d4f4192b9b5_41 (x1 x2 x3 : Bool) :
    check_6d4f4192b9b5_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6d4f4192b9b5_41, and_assoc]
example : (check_6d4f4192b9b5_41 false false false, check_6d4f4192b9b5_41 false false true, check_6d4f4192b9b5_41 true false false) =
    (false, true, true) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第四十三条　违反本条例规定，在高层民用建筑的公共门厅、疏散走道、楼梯间、安全出口停放或者充电的，由消防救援机构责令改正，拒不改正的，对经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6d4f4192b9b5_43 := inBand 200000 1000000
theorem rule_6d4f4192b9b5_43 (fen : Nat) :
    check_6d4f4192b9b5_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6d4f4192b9b5_43 199999, check_6d4f4192b9b5_43 200000, check_6d4f4192b9b5_43 1000000, check_6d4f4192b9b5_43 1000001) =
    (false, true, true, false) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第四十五条　互联网租赁电动自行车停放影响行人和车辆正常通行的，公安机关交通管理部门应当责令互联网租赁电动自行车经营企业限期整改；逾期未整改的，公安机关交通管理部门可以将违法停放的电动自行车拖移、搬离现场，并对经营企业处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_6d4f4192b9b5_45 := inBand 200000 500000
theorem rule_6d4f4192b9b5_45 (fen : Nat) :
    check_6d4f4192b9b5_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_6d4f4192b9b5_45 199999, check_6d4f4192b9b5_45 200000, check_6d4f4192b9b5_45 500000, check_6d4f4192b9b5_45 500001) =
    (false, true, true, false) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第四十七条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_6d4f4192b9b5_47 := reached 20240501
theorem rule_6d4f4192b9b5_47 (d : Nat) (h : check_6d4f4192b9b5_47 d) (later : Nat) (le : d ≤ later) :
    check_6d4f4192b9b5_47 later := reached_later h le
example : ¬ check_6d4f4192b9b5_47 20240430 ∧ check_6d4f4192b9b5_47 20240501 := by
  unfold check_6d4f4192b9b5_47 reached
  decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第二十条　电梯乘用人不得有下列行为：
（一）在电梯轿厢内嬉戏、打闹、蹦跳、倚靠电梯门，或者在运行的自动扶梯、自动人行道上攀爬、逆行以及在其出入口滞留；
（二）采用非安全手段强行开启电梯层门、轿厢门；
（三）拆除、损坏电梯的零部件、通话报警装置、附属设施或者电梯安全相关标志、标识等；
（四）非法携带易燃、易爆、腐蚀性强的危险物品等乘用电梯；
（五）用电梯运载电动自行车或者携带其蓄电池进入电梯；
（六）超过额定载荷使用电梯；
（七）运送建筑材料、建筑垃圾和足以造成电梯损坏的其他物品时，未采取安全防护措施；
（八）危及电梯安全运行的其他行为。
禁止行为 · 「电梯乘用人不得有下列行为：」
-/
def check_5b0652b90ba5_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5b0652b90ba5_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5b0652b90ba5_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5b0652b90ba5_20, and_assoc]
example : (check_5b0652b90ba5_20 false false false false false false false false, check_5b0652b90ba5_20 false false false false false false false true, check_5b0652b90ba5_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第二十五条　违反本条例规定，电梯使用单位未建立安全管理制度，或者未配备、培训电梯安全管理人员的，由市、县（区）人民政府市场监督管理部门责令改正并给予通报批评；拒不改正的，处五千元以上五万元以下罚款，并将处罚情况纳入国家企业信用信息公示系统。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5b0652b90ba5_25 := inBand 500000 5000000
theorem rule_5b0652b90ba5_25 (fen : Nat) :
    check_5b0652b90ba5_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5b0652b90ba5_25 499999, check_5b0652b90ba5_25 500000, check_5b0652b90ba5_25 5000000, check_5b0652b90ba5_25 5000001) =
    (false, true, true, false) := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第二十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_5b0652b90ba5_28 := reached 20250101
theorem rule_5b0652b90ba5_28 (d : Nat) (h : check_5b0652b90ba5_28 d) (later : Nat) (le : d ≤ later) :
    check_5b0652b90ba5_28 later := reached_later h le
example : ¬ check_5b0652b90ba5_28 20241231 ∧ check_5b0652b90ba5_28 20250101 := by
  unfold check_5b0652b90ba5_28 reached
  decide

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文
第二十八条　违反本条例规定，有下列行为之一，未造成严重后果的，由市、县（区）文化和旅游行政主管部门或者退役军人事务行政主管部门责令限期改正；造成严重后果的，处五万元以上五十万元以下的罚款：
1.  在红色文化资源保护范围内从事采石、采矿、爆破、开荒、挖掘、取土活动的；
（二）擅自改建、扩建、迁移、损毁、拆除旧址、遗址、故居、旧居的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_c71f2b232db9_28 := inBand 5000000 50000000
theorem rule_c71f2b232db9_28 (fen : Nat) :
    check_c71f2b232db9_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c71f2b232db9_28 4999999, check_c71f2b232db9_28 5000000, check_c71f2b232db9_28 50000000, check_c71f2b232db9_28 50000001) =
    (false, true, true, false) := by decide

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文
第三十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_c71f2b232db9_32 := reached 20220101
theorem rule_c71f2b232db9_32 (d : Nat) (h : check_c71f2b232db9_32 d) (later : Nat) (le : d ≤ later) :
    check_c71f2b232db9_32 later := reached_later h le
example : ¬ check_c71f2b232db9_32 20211231 ∧ check_c71f2b232db9_32 20220101 := by
  unfold check_c71f2b232db9_32 reached
  decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文
第四十七条　本条例自2018年7月1日起施行。
施行日 · 「本条例自2018年7月1日起施行。」
-/
def check_aaa2613985c0_47 := reached 20180701
theorem rule_aaa2613985c0_47 (d : Nat) (h : check_aaa2613985c0_47 d) (later : Nat) (le : d ≤ later) :
    check_aaa2613985c0_47 later := reached_later h le
example : ¬ check_aaa2613985c0_47 20180630 ∧ check_aaa2613985c0_47 20180701 := by
  unfold check_aaa2613985c0_47 reached
  decide

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文
第十七条　违反本规定，在森林、草原、林地及其边缘吸烟、燃放烟花爆竹，有烧纸、焚香、点蜡等祭祀殡葬用火行为的，由市、县（区）人民政府林业主管部门责令改正，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处二万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本规定，在森林、草原、林地及其边缘烤火、野炊、烧烤、火把照明、点放孔明灯、烧灰积肥、烧荒燎堰的，由市、县（区）人民政府林业主管部门责令改正，给予警告，对个人并处五百元以上三千元以下罚款，对单位并处三万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本规定，在森林、草原、林地及其边缘焚烧秸秆、垃圾的，按照有关法律、法规的规定予以处罚。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_f817f495db3f_17 := inBand 20000 200000
theorem rule_f817f495db3f_17 (fen : Nat) :
    check_f817f495db3f_17 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_f817f495db3f_17 19999, check_f817f495db3f_17 20000, check_f817f495db3f_17 200000, check_f817f495db3f_17 200001) =
    (false, true, true, false) := by decide

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文
第十九条　本规定自2025年12月1日起施行。
施行日 · 「本规定自2025年12月1日起施行。」
-/
def check_f817f495db3f_19 := reached 20251201
theorem rule_f817f495db3f_19 (d : Nat) (h : check_f817f495db3f_19 d) (later : Nat) (le : d ≤ later) :
    check_f817f495db3f_19 later := reached_later h le
example : ¬ check_f817f495db3f_19 20251130 ∧ check_f817f495db3f_19 20251201 := by
  unfold check_f817f495db3f_19 reached
  decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文
第三十四条　新建建筑建设集中供热设施，设计、建设单位有下列行为之一，由市、县（区）人民政府有关主管部门责令限期改正，逾期未改正的，按照下列规定予以处罚：
1.  设计单位未按照国家有关建筑节能强制性标准规定设计换热站等集中供热设施的，处十万元以上三十万元以下的罚款；
2.  建设单位未按照国家有关建筑节能强制性标准规定购置安装供热分户计量装置的，处二十万元以上五十万元以下的罚款；
3.  建设单位未对集中供热工程组织竣工验收或者验收不合格擅自交付使用的，处工程合同价款百分之二以上百分之四以下的罚款，造成损失的，依法承担赔偿责任；
4.  建设单位擅自毁坏、占用和改变预留的集中供热设施建设用地的，处建设工程造价百分之五以上百分之十以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_574e8e95fe28_34 := inBand 10000000 30000000
theorem rule_574e8e95fe28_34 (fen : Nat) :
    check_574e8e95fe28_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_574e8e95fe28_34 9999999, check_574e8e95fe28_34 10000000, check_574e8e95fe28_34 30000000, check_574e8e95fe28_34 30000001) =
    (false, true, true, false) := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文
第三十六条　单位和个人有下列行为之一，由供热行政主管部门责令停止违法行为，拒不停止违法行为的，处以相应罚款；造成其他用户损失和供热设施损坏的，依法承担赔偿责任：
1.  利用供热管道及其支架架设线路或者悬挂物体的，处五百元以上两千元以下的罚款；
2.  破坏或者擅自拆卸、改装、干扰供热计量设施的，处一千元以上两千元以下的罚款；
3.  擅自操作、改变、拆卸和移动供热管网、井盖、阀门、仪表以及标志等供热设施及其附属物的，对单位处五千元以上一万元以下的罚款，对个人处一千元以上三千元以下的罚款；
4.  在供热管网及其附属设施安全保护距离内，修建建筑物、构筑物及进行工程作业的，对单位处五千元以上三万元以下的罚款，对个人处一千元以上五千元以下的罚款；
5.  在供热管道地沟、井室内堆放垃圾杂物、有毒有害、易燃易爆物品，排放污水、腐蚀性液体或者气体的，对单位处一万元以上三万元以下的罚款，对个人处二千元以上五千元以下的罚款。
罚款区间 · 「五百元以上两千元以下的罚款」
-/
def check_574e8e95fe28_36 := inBand 50000 200000
theorem rule_574e8e95fe28_36 (fen : Nat) :
    check_574e8e95fe28_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_574e8e95fe28_36 49999, check_574e8e95fe28_36 50000, check_574e8e95fe28_36 200000, check_574e8e95fe28_36 200001) =
    (false, true, true, false) := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文
第三十七条　热用户有下列行为之一[，由供热行政主管部门]{.mark}责令停止违法行为，限期采取改正、补救措施，逾期未改正的，处以相应罚款;造成损失的，依法承担赔偿责任：
（一）室内装修或者其他设施严重遮挡散热器，私自锁闭楼道、管道井等公共区域，并且阻碍供热企业工作人员检查、维护、抢修供热设施的，对单位处三千元以上一万元以下的罚款，对个人处五百元以上二千元以下的罚款；
（二）私自增设散热器、供热管道热交换装置，私自扩大用热面积或者私接入网的，对单位处五千元以上三万元以下的罚款，对个人处五百元以上三千元以下的罚款；
（三）私自排放或者取用供热用水，私自改变采暖方式和用热性质的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上五千元以下的罚款。
任一情形 · 「热用户有下列行为之一[，由供热行政主管部门]{.mark}责令停止违法行为，限期采取改正、补救措施，逾期未改正的，处以相应罚款;造成损失的，依法承担赔偿责任：」
-/
def check_574e8e95fe28_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_574e8e95fe28_37 (x1 x2 x3 : Bool) :
    check_574e8e95fe28_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_574e8e95fe28_37, and_assoc]
example : (check_574e8e95fe28_37 false false false, check_574e8e95fe28_37 false false true, check_574e8e95fe28_37 true false false) =
    (false, true, true) := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文
第四十条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_574e8e95fe28_40 := reached 20200701
theorem rule_574e8e95fe28_40 (d : Nat) (h : check_574e8e95fe28_40 d) (later : Nat) (le : d ≤ later) :
    check_574e8e95fe28_40 later := reached_later h le
example : ¬ check_574e8e95fe28_40 20200630 ∧ check_574e8e95fe28_40 20200701 := by
  unfold check_574e8e95fe28_40 reached
  decide

end LocalLaw.Supplement
