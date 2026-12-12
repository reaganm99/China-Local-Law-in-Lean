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

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文
第三十九条　市人民代表大会有关专门委员会或者常务委员会有关工作机构，应当在常务委员会会议第一次审议后的十日内，提出地方性法规草案的修改建议，连同分组审议中常务委员会组成人员和列席人员的发言记录及其他相关资料，一并移送常务委员会法制工作机构，并将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
市人民代表大会常务委员会法制工作机构收到地方性法规草案修改建议后，应当按照与上位法不抵触、与同位法相协调、在执行时可操作等要求，对地方性法规草案修改建议进行研究，为法制委员会进行统一审议做好准备工作。
日数余量 · 「十日内」
-/
def check_ff11cf0aafc1_39 := remaining .day 10
theorem rule_ff11cf0aafc1_39 (used : Nat) :
    (∃ r : Int, check_ff11cf0aafc1_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ff11cf0aafc1_39 .day 9, check_ff11cf0aafc1_39 .day 10, check_ff11cf0aafc1_39 .day 11, check_ff11cf0aafc1_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文
第五十三条　市人民代表大会常务委员会应当在法规公告公布之日起十五日内，将公告、法规文本及其说明和刊登法规文本的公报等有关备案资料及其电子文本报省人民代表大会常务委员会法制工作委员会。
日数余量 · 「十五日内」
-/
def check_ff11cf0aafc1_53 := remaining .day 15
theorem rule_ff11cf0aafc1_53 (used : Nat) :
    (∃ r : Int, check_ff11cf0aafc1_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ff11cf0aafc1_53 .day 14, check_ff11cf0aafc1_53 .day 15, check_ff11cf0aafc1_53 .day 16, check_ff11cf0aafc1_53 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文
第三十三条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_ca3df2e419b8_33 := reached 20231101
theorem rule_ca3df2e419b8_33 (d : Nat) (h : check_ca3df2e419b8_33 d) (later : Nat) (le : d ≤ later) :
    check_ca3df2e419b8_33 later := reached_later h le
example : ¬ check_ca3df2e419b8_33 20231031 ∧ check_ca3df2e419b8_33 20231101 := by
  unfold check_ca3df2e419b8_33 reached
  decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第十六条　严格管理区内养犬人饲养犬只的，应当自取得犬只初次免疫证明之日起十五日内，或者自购买、受赠、领养犬只之日起三十日内，携带免疫证明到住所地公安机关申请办理养犬登记、签订文明养犬承诺书。未办理养犬登记的，不得养犬。
公安机关应当自收到申请材料之日起五个工作日内作出决定。符合本条例规定的，予以登记，发放养犬登记证和智能犬牌；不符合本条例规定的，书面说明理由，并告知申请人十日内将犬只自行处理或者送交犬只留检收容场所。确有特殊情况的，公安机关可以延长三个工作日作出决定，并向申请人书面说明理由。
智能犬牌的费用由养犬人承担。
日数余量 · 「自取得犬只初次免疫证明之日起十五日内」
-/
def check_00d8551127d1_16 := remaining .day 15
theorem rule_00d8551127d1_16 (used : Nat) :
    (∃ r : Int, check_00d8551127d1_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_00d8551127d1_16 .day 14, check_00d8551127d1_16 .day 15, check_00d8551127d1_16 .day 16, check_00d8551127d1_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第十七条　严格管理区内单位和个人养犬的应当符合下列条件：
（一）养犬单位为依法成立的法人或者非法人组织；
（二）养犬个人有完全民事行为能力；
（三）有固定的场所或者居所；
（四）不具有本条例第三十三条第二款规定的不予登记的情形。
全部条件 · 「严格管理区内单位和个人养犬的应当符合下列条件：」
-/
def check_00d8551127d1_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_00d8551127d1_17 (x1 x2 x3 x4 : Bool) :
    check_00d8551127d1_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_00d8551127d1_17, and_assoc]
example : (check_00d8551127d1_17 true true true true, check_00d8551127d1_17 true true true false, check_00d8551127d1_17 false true true true) =
    (true, false, false) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第十九条　养犬地点变更或者饲养的犬只死亡、失踪、转让、赠与他人的，养犬人应当自养犬地点变更或者饲养的犬只死亡、失踪、转让、赠与他人之日起十五日内办理养犬变更登记或者注销登记。养犬人放弃饲养犬只的，应当将犬只送交犬只留检收容场所，并办理注销登记。
日数余量 · 「自养犬地点变更或者饲养的犬只死亡、失踪、转让、赠与他人之日起十五日内」
-/
def check_00d8551127d1_19 := remaining .day 15
theorem rule_00d8551127d1_19 (used : Nat) :
    (∃ r : Int, check_00d8551127d1_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_00d8551127d1_19 .day 14, check_00d8551127d1_19 .day 15, check_00d8551127d1_19 .day 16, check_00d8551127d1_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第二十一条　携带未在本市办理养犬登记的犬只进入本市严格管理区的，养犬人应当持有犬只免疫证明；停留时间拟超过三个月的，应当自本市严格管理区居住之日起十五日内按照本条例的规定办理养犬登记。
日数余量 · 「自本市严格管理区居住之日起十五日内」
-/
def check_00d8551127d1_21 := remaining .day 15
theorem rule_00d8551127d1_21 (used : Nat) :
    (∃ r : Int, check_00d8551127d1_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_00d8551127d1_21 .day 14, check_00d8551127d1_21 .day 15, check_00d8551127d1_21 .day 16, check_00d8551127d1_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第二十二条　养犬人应当在犬只出生满三个月之后十五日内或者免疫间隔期满之前的七个工作日内，携带犬只到农业农村（畜牧兽医）部门设置的犬只免疫点进行狂犬病免疫接种，取得犬只免疫证明，犬只免疫情况由农业农村（畜牧兽医）部门录入养犬管理服务信息系统。
狂犬病免疫费用由养犬人承担。
日数余量 · 「十五日内」
-/
def check_00d8551127d1_22 := remaining .day 15
theorem rule_00d8551127d1_22 (used : Nat) :
    (∃ r : Int, check_00d8551127d1_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_00d8551127d1_22 .day 14, check_00d8551127d1_22 .day 15, check_00d8551127d1_22 .day 16, check_00d8551127d1_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第三十五条　违反本条例规定，在禁止养犬区内饲养犬只的，或者在严格管理区内饲养、繁殖、经营禁养犬的，由公安机关责令限期改正；逾期不改正的，对单位处五千元以上一万元以下罚款，对个人处五百元以上二千元以下罚款，并扣押饲养的犬只。
违反本条例第三十四条第三款规定，在住宅小区内从事犬只经营性养殖、销售活动的，依照前款规定处罚，并注销养犬登记证。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_00d8551127d1_35 := inBand 500000 1000000
theorem rule_00d8551127d1_35 (fen : Nat) :
    check_00d8551127d1_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_00d8551127d1_35 499999, check_00d8551127d1_35 500000, check_00d8551127d1_35 1000000, check_00d8551127d1_35 1000001) =
    (false, true, true, false) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第三十六条　违反本条例第十六条第一款、第二十一条规定，未办理养犬登记饲养犬只的，由公安机关责令限期改正；逾期不改正的，对单位处五百元以上二千元以下罚款，对个人处二百元以上五百元以下罚款；逾期仍不登记的，扣押犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_00d8551127d1_36 := inBand 50000 200000
theorem rule_00d8551127d1_36 (fen : Nat) :
    check_00d8551127d1_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_00d8551127d1_36 49999, check_00d8551127d1_36 50000, check_00d8551127d1_36 200000, check_00d8551127d1_36 200001) =
    (false, true, true, false) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第三十七条　违反本条例第十九条规定，未办理养犬变更登记或者注销登记的，由公安机关责令限期改正；逾期不改正的，处二百元以上五百元以下罚款，并注销养犬登记证。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_00d8551127d1_37 := inBand 20000 50000
theorem rule_00d8551127d1_37 (fen : Nat) :
    check_00d8551127d1_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_00d8551127d1_37 19999, check_00d8551127d1_37 20000, check_00d8551127d1_37 50000, check_00d8551127d1_37 50001) =
    (false, true, true, false) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第三十九条　违反本条例第二十八条规定，未对犬只采取安全措施造成他人损害，养犬人未立即将受害人送至医疗卫生机构诊治的，由公安机关给予警告，警告后不改正的，处二百元以上五百元以下罚款；拒绝将犬只送农业农村（畜牧兽医）部门并进行传染病检疫的，扣押犬只、注销养犬登记证。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_00d8551127d1_39 := inBand 20000 50000
theorem rule_00d8551127d1_39 (fen : Nat) :
    check_00d8551127d1_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_00d8551127d1_39 19999, check_00d8551127d1_39 20000, check_00d8551127d1_39 50000, check_00d8551127d1_39 50001) =
    (false, true, true, false) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第四十条　违反本条例第二十九条第一款第三项规定，涂改、倒卖、出租、出借或者以其他形式非法转让养犬登记证及相关证明的，由公安机关可以处一千元以下罚款。
违反本条例第二十九条第一款第四项规定，遗弃、虐待或者擅自处死犬只的，由公安机关处五百元以上二千元以下罚款，并注销养犬登记证。
违反本条例第二十九条第一款第五项规定，在一般管理区内不拴养、圈养烈性犬只的，由公安机关责令改正；拒不改正的，扣押犬只，处一百元以上五百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_00d8551127d1_40 := inBand 50000 200000
theorem rule_00d8551127d1_40 (fen : Nat) :
    check_00d8551127d1_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_00d8551127d1_40 49999, check_00d8551127d1_40 50000, check_00d8551127d1_40 200000, check_00d8551127d1_40 200001) =
    (false, true, true, false) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第四十一条　违反本条例第三十条第一款第一项至第五项、第七项、第九项、第十项规定的，由公安机关责令改正，给予警告；拒不改正的，处五十元以上二百元以下罚款。
违反本条例第三十条第一款第八项规定，不听劝阻，携带犬只强行进入禁止犬只进入区域的，由公安机关处一百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_00d8551127d1_41 := inBand 5000 20000
theorem rule_00d8551127d1_41 (fen : Nat) :
    check_00d8551127d1_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_00d8551127d1_41 4999, check_00d8551127d1_41 5000, check_00d8551127d1_41 20000, check_00d8551127d1_41 20001) =
    (false, true, true, false) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第四十二条　违反本条例第三十二条规定，携带犬只进入公安机关划定的犬只临时禁入区域的，由公安机关给予警告，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_00d8551127d1_42 := inBand 5000 20000
theorem rule_00d8551127d1_42 (fen : Nat) :
    check_00d8551127d1_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_00d8551127d1_42 4999, check_00d8551127d1_42 5000, check_00d8551127d1_42 20000, check_00d8551127d1_42 20001) =
    (false, true, true, false) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第四十三条　违反本条例第三十条第一款第六项规定，未即时清理犬只排泄粪便的，由城市管理行政执法部门责令改正，处五十元以上二百元以下罚款。
违反本条例第三十四条第二款规定，违法占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只销售、展览、表演等活动影响市容环境卫生的，由城市管理行政执法部门责令改正，处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_00d8551127d1_43 := inBand 5000 20000
theorem rule_00d8551127d1_43 (fen : Nat) :
    check_00d8551127d1_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_00d8551127d1_43 4999, check_00d8551127d1_43 5000, check_00d8551127d1_43 20000, check_00d8551127d1_43 20001) =
    (false, true, true, false) := by decide

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文
第十七条　违反本条例第十条规定，未按照管护责任书规定履行管护责任，造成古树名木长势不良的，责令限期改正；造成古树名木损伤的，每株处二百元以上二千元以下罚款；造成古树名木死亡的，每株处二千元以上三万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_218e73942c8d_17 := inBand 20000 200000
theorem rule_218e73942c8d_17 (fen : Nat) :
    check_218e73942c8d_17 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_218e73942c8d_17 19999, check_218e73942c8d_17 20000, check_218e73942c8d_17 200000, check_218e73942c8d_17 200001) =
    (false, true, true, false) := by decide

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文
第十九条　违反本条例第十三条第二款规定，建设单位未采取避让措施，未按照保护方案施工，未履行临时管护责任的，责令限期改正；造成古树名木损伤的，每株处一万元以上三万元以下罚款；造成古树名木死亡的，每株处损失额二倍以上三倍以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_218e73942c8d_19 := inBand 1000000 3000000
theorem rule_218e73942c8d_19 (fen : Nat) :
    check_218e73942c8d_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_218e73942c8d_19 999999, check_218e73942c8d_19 1000000, check_218e73942c8d_19 3000000, check_218e73942c8d_19 3000001) =
    (false, true, true, false) := by decide

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文
第二十条　有本条例第十六条规定行为之一的，视其情节，给予警告，责令停止侵害、限期改正、恢复原状，可以每株并处二百元以上一万元以下罚款；造成古树名木死亡的，每株处损失额三倍以上五倍以下罚款。
毁坏古树名木及其保护设施，构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一万元以下罚款」
-/
def check_218e73942c8d_20 := inBand 20000 1000000
theorem rule_218e73942c8d_20 (fen : Nat) :
    check_218e73942c8d_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 980000 :=
  offset_iff 20000 1000000 fen (by decide)
example : (check_218e73942c8d_20 19999, check_218e73942c8d_20 20000, check_218e73942c8d_20 1000000, check_218e73942c8d_20 1000001) =
    (false, true, true, false) := by decide

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文
第二十四条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_218e73942c8d_24 := reached 20190601
theorem rule_218e73942c8d_24 (d : Nat) (h : check_218e73942c8d_24 d) (later : Nat) (le : d ≤ later) :
    check_218e73942c8d_24 later := reached_later h le
example : ¬ check_218e73942c8d_24 20190531 ∧ check_218e73942c8d_24 20190601 := by
  unfold check_218e73942c8d_24 reached
  decide

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文
第十七条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_404384988d46_17 := reached 20200801
theorem rule_404384988d46_17 (d : Nat) (h : check_404384988d46_17 d) (later : Nat) (le : d ≤ later) :
    check_404384988d46_17 later := reached_later h le
example : ¬ check_404384988d46_17 20200731 ∧ check_404384988d46_17 20200801 := by
  unfold check_404384988d46_17 reached
  decide

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文
第十五条　大地湾遗址保护范围内，禁止下列行为：
（一）修坟、取土、挖沙、建窑、挖塘、打井、采石等可能危害遗址安全及其环境的活动；
（二）建设污染遗址及其环境的设施；
（三）在遗址及其附属建筑物、构筑物和保护设施上涂写、刻划，擅自张贴、设置广告或者标语；
（四）种植危害遗址地下文物安全的植物；
（五）其他危害遗址安全、破坏遗址历史风貌或者污染遗址自然环境的行为。
禁止行为 · 「大地湾遗址保护范围内，禁止下列行为：」
-/
def check_a1631e0166f2_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a1631e0166f2_15 (x1 x2 x3 x4 x5 : Bool) :
    check_a1631e0166f2_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a1631e0166f2_15, and_assoc]
example : (check_a1631e0166f2_15 false false false false false, check_a1631e0166f2_15 false false false false true, check_a1631e0166f2_15 true false false false false) =
    (false, true, true) := by decide

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文
第十七条　大地湾遗址建设控制地带内，禁止下列行为：
（一）生产或者储存易燃、易爆、放射性、腐蚀性危险物品和其他危险物品；
（二）排放污染物或者倾倒、焚烧垃圾和其他物品；
（三）建设污染遗址及其环境的设施；
（四）法律、法规禁止的其他影响遗址安全及其周边环境的行为。
禁止行为 · 「大地湾遗址建设控制地带内，禁止下列行为：」
-/
def check_a1631e0166f2_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a1631e0166f2_17 (x1 x2 x3 x4 : Bool) :
    check_a1631e0166f2_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a1631e0166f2_17, and_assoc]
example : (check_a1631e0166f2_17 false false false false, check_a1631e0166f2_17 false false false true, check_a1631e0166f2_17 true false false false) =
    (false, true, true) := by decide

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文
第三十五条　本条例自2025年12月20日起施行。
施行日 · 「本条例自2025年12月20日起施行。」
-/
def check_a1631e0166f2_35 := reached 20251220
theorem rule_a1631e0166f2_35 (d : Nat) (h : check_a1631e0166f2_35 d) (later : Nat) (le : d ≤ later) :
    check_a1631e0166f2_35 later := reached_later h le
example : ¬ check_a1631e0166f2_35 20251219 ∧ check_a1631e0166f2_35 20251220 := by
  unfold check_a1631e0166f2_35 reached
  decide

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文
第十七条　本条例自2023年12月15日起施行。
施行日 · 「本条例自2023年12月15日起施行。」
-/
def check_d69c52f8a0f0_17 := reached 20231215
theorem rule_d69c52f8a0f0_17 (d : Nat) (h : check_d69c52f8a0f0_17 d) (later : Nat) (le : d ≤ later) :
    check_d69c52f8a0f0_17 later := reached_later h le
example : ¬ check_d69c52f8a0f0_17 20231214 ∧ check_d69c52f8a0f0_17 20231215 := by
  unfold check_d69c52f8a0f0_17 reached
  decide

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文
第二十三条　违反本条例第二十条第一款、第二款规定，海绵城市设施运营维护单位未按照技术标准和规范进行养护维修，造成海绵城市设施损坏或者无法发挥正常功能的，由市、县（区）人民政府住房和城乡建设部门或者相关主管部门责令限期改正；逾期未改正或者造成严重后果的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3391d8373615_23 := inBand 500000 5000000
theorem rule_3391d8373615_23 (fen : Nat) :
    check_3391d8373615_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3391d8373615_23 499999, check_3391d8373615_23 500000, check_3391d8373615_23 5000000, check_3391d8373615_23 5000001) =
    (false, true, true, false) := by decide

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文
第二十四条　违反本条例第二十一条第一款规定，单位和个人侵占、毁坏、擅自挖掘、拆除、改动海绵城市设施及其配套监测设施的，由市、县（区）人民政府住房和城乡建设部门或者相关主管部门责令限期改正，恢复原状或者采取其他补救措施；逾期未改正的，对单位处一万元以上五万元以下罚款，对个人处二百元以上二千元以下罚款；造成严重后果的，对单位处五万元以上十万元以下罚款，对个人处二千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3391d8373615_24 := inBand 1000000 5000000
theorem rule_3391d8373615_24 (fen : Nat) :
    check_3391d8373615_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3391d8373615_24 999999, check_3391d8373615_24 1000000, check_3391d8373615_24 5000000, check_3391d8373615_24 5000001) =
    (false, true, true, false) := by decide

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文
第五十四条　渭河流域内禁止下列行为：
（一）向水体或者河道排放油类、酸液、碱液或者剧毒废液；
（二）在水体或者河道清洗装贮过油类或者有毒有害污染物的车辆和容器；
（三）向水体或者河道排放、倾倒工业废渣、城镇垃圾和其他废弃物，或者在最高水位线以下的滩地和岸坡堆放、存贮固体废弃物或者其他污染物；
（四）利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒有害污染物的废水、含病原体的污水和其他废弃物；
（五）利用渗井、渗坑、裂隙和溶洞私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物；
（六）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体或者河道排放、倾倒或者直接埋入地下；
（七）向水体或者河道排放水温不符合水生态环境质量标准的含热废水；
（八）向水体或者河道排放未经消毒处理或者经消毒处理后不符合国家有关标准的含病原体的污水；
（九）向水体或者河道排放、倾倒、填埋、堆放、弃置、处理放射性固体废物或者含有不符合放射性污染防治规定和标准的放射性废水；
（十）向水体、河道或者沿岸灌区排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「渭河流域内禁止下列行为：」
-/
def check_0deb042d1e21_54 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_0deb042d1e21_54 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_0deb042d1e21_54 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_0deb042d1e21_54, and_assoc]
example : (check_0deb042d1e21_54 false false false false false false false false false false false, check_0deb042d1e21_54 false false false false false false false false false false true, check_0deb042d1e21_54 true false false false false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
