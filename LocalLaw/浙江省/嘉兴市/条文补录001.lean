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

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第八条　建设单位应当自物业管理区域具备成立业主大会条件之日起三十日内，向物业所在地的街道办事处（镇人民政府）或者居（村）民委员会提出成立业主大会的书面报告。
建设单位未及时提出的，业主可以向街道办事处（镇人民政府）或者居（村）民委员会提出成立业主大会的书面要求。
日数余量 · 「自物业管理区域具备成立业主大会条件之日起三十日内」
-/
def check_1a4ffbbdf7ea_8 := remaining .day 30
theorem rule_1a4ffbbdf7ea_8 (used : Nat) :
    (∃ r : Int, check_1a4ffbbdf7ea_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1a4ffbbdf7ea_8 .day 29, check_1a4ffbbdf7ea_8 .day 30, check_1a4ffbbdf7ea_8 .day 31, check_1a4ffbbdf7ea_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第九条　街道办事处（镇人民政府）、居（村）民委员会应当自接到建设单位书面报告或者业主书面要求之日起六十日内，指导组建业主大会筹备组。
日数余量 · 「自接到建设单位书面报告或者业主书面要求之日起六十日内」
-/
def check_1a4ffbbdf7ea_9 := remaining .day 60
theorem rule_1a4ffbbdf7ea_9 (used : Nat) :
    (∃ r : Int, check_1a4ffbbdf7ea_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_1a4ffbbdf7ea_9 .day 59, check_1a4ffbbdf7ea_9 .day 60, check_1a4ffbbdf7ea_9 .day 61, check_1a4ffbbdf7ea_9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第十条　筹备组由业主代表和街道办事处（镇人民政府）、居（村）民委员会、建设单位的人员组成，应当为单数。业主代表由居（村）民委员会组织业主推荐产生，不少于筹备组总人数的一半。建设单位未派员参加筹备组的，不影响筹备组的成立。
筹备组组长由街道办事处（镇人民政府）或者居（村）民委员会的人员担任。筹备组应当自成立之日起三日内，将成员名单在物业管理区域内显著位置公告。
日数余量 · 「自成立之日起三日内」
-/
def check_1a4ffbbdf7ea_10 := remaining .day 3
theorem rule_1a4ffbbdf7ea_10 (used : Nat) :
    (∃ r : Int, check_1a4ffbbdf7ea_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1a4ffbbdf7ea_10 .day 2, check_1a4ffbbdf7ea_10 .day 3, check_1a4ffbbdf7ea_10 .day 4, check_1a4ffbbdf7ea_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第十一条　物业服务人应当自筹备组成立之日起七日内，向筹备组提供业主名册、房屋以及建筑面积清册、建设工程设计方案的总平面图、共用设施清单和物业服务用房配置清单等筹备首次业主大会会议所需的资料。
日数余量 · 「自筹备组成立之日起七日内」
-/
def check_1a4ffbbdf7ea_11 := remaining .day 7
theorem rule_1a4ffbbdf7ea_11 (used : Nat) :
    (∃ r : Int, check_1a4ffbbdf7ea_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1a4ffbbdf7ea_11 .day 6, check_1a4ffbbdf7ea_11 .day 7, check_1a4ffbbdf7ea_11 .day 8, check_1a4ffbbdf7ea_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第十四条　筹备组应当自业主委员会依法备案之日起十日内，向业主委员会移交全部资料和筹备经费余额，移交完毕后筹备组自行解散。
未在规定期限内组织召开首次业主大会会议的，筹备组可以向街道办事处（镇人民政府）或者居（村）民委员会申请延期六十日；未延期或者延期届满仍未召开首次业主大会会议的，街道办事处（镇人民政府）、居（村）民委员会应当公告筹备组解散，接管资料和经费，并在六十日内指导组建新的筹备组。
日数余量 · 「自业主委员会依法备案之日起十日内」
-/
def check_1a4ffbbdf7ea_14 := remaining .day 10
theorem rule_1a4ffbbdf7ea_14 (used : Nat) :
    (∃ r : Int, check_1a4ffbbdf7ea_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1a4ffbbdf7ea_14 .day 9, check_1a4ffbbdf7ea_14 .day 10, check_1a4ffbbdf7ea_14 .day 11, check_1a4ffbbdf7ea_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第十九条　有下列情形之一的，业主委员会成员职务自行终止，业主委员会应当在物业管理区域内显著位置公告：
（一）因物业转让、灭失等原因丧失业主身份的；
（二）丧失民事行为能力的；
（三）依法被追究刑事责任的；
（四）法律、法规以及业主大会议事规则、管理规约规定的其他情形。
任一情形 · 「有下列情形之一的，业主委员会成员职务自行终止，业主委员会应当在物业管理区域内显著位置公告：」
-/
def check_1a4ffbbdf7ea_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1a4ffbbdf7ea_19 (x1 x2 x3 x4 : Bool) :
    check_1a4ffbbdf7ea_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1a4ffbbdf7ea_19, and_assoc]
example : (check_1a4ffbbdf7ea_19 false false false false, check_1a4ffbbdf7ea_19 false false false true, check_1a4ffbbdf7ea_19 true false false false) =
    (false, true, true) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第二十五条　物业服务人承接物业时，应当对业主共有部分、共用设施进行查验，并在承接查验后三十日内，将承接查验结果在物业管理区域内显著位置公告。
承接查验应当在县（市、区）建设主管部门、街道办事处（镇人民政府）的监督下进行，邀请业主代表参加。
建设单位、原物业服务人应当配合做好承接查验相关工作。
日数余量 · 「三十日内」
-/
def check_1a4ffbbdf7ea_25 := remaining .day 30
theorem rule_1a4ffbbdf7ea_25 (used : Nat) :
    (∃ r : Int, check_1a4ffbbdf7ea_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1a4ffbbdf7ea_25 .day 29, check_1a4ffbbdf7ea_25 .day 30, check_1a4ffbbdf7ea_25 .day 31, check_1a4ffbbdf7ea_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第三十四条　违反本条例第十一条规定，物业服务人未按要求提供相关资料的，由建设主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1a4ffbbdf7ea_34 := inBand 1000000 10000000
theorem rule_1a4ffbbdf7ea_34 (fen : Nat) :
    check_1a4ffbbdf7ea_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1a4ffbbdf7ea_34 999999, check_1a4ffbbdf7ea_34 1000000, check_1a4ffbbdf7ea_34 10000000, check_1a4ffbbdf7ea_34 10000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第三十五条　违反本条例第十六条规定，建设单位未书面告知业主大会决定事项的，由建设主管部门责令限期改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1a4ffbbdf7ea_35 := inBand 500000 5000000
theorem rule_1a4ffbbdf7ea_35 (fen : Nat) :
    check_1a4ffbbdf7ea_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1a4ffbbdf7ea_35 499999, check_1a4ffbbdf7ea_35 500000, check_1a4ffbbdf7ea_35 5000000, check_1a4ffbbdf7ea_35 5000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第三十六条　违反本条例第二十五条第一款规定，物业服务人未按要求公告承接查验结果的，由建设主管部门责令限期改正，处五千元以上五万元以下罚款。
违反本条例第二十五条第三款规定，建设单位或者原物业服务人拒绝配合承接查验工作的，由建设主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1a4ffbbdf7ea_36 := inBand 500000 5000000
theorem rule_1a4ffbbdf7ea_36 (fen : Nat) :
    check_1a4ffbbdf7ea_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1a4ffbbdf7ea_36 499999, check_1a4ffbbdf7ea_36 500000, check_1a4ffbbdf7ea_36 5000000, check_1a4ffbbdf7ea_36 5000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第三十七条　违反本条例第二十六条规定，物业服务人未按要求公告相关信息的，由建设主管部门责令限期改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1a4ffbbdf7ea_37 := inBand 500000 5000000
theorem rule_1a4ffbbdf7ea_37 (fen : Nat) :
    check_1a4ffbbdf7ea_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1a4ffbbdf7ea_37 499999, check_1a4ffbbdf7ea_37 500000, check_1a4ffbbdf7ea_37 5000000, check_1a4ffbbdf7ea_37 5000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第三十八条　违反本条例第二十七条规定，不出租车位、车库给业主使用的，由建设主管部门责令限期改正；逾期不改正的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1a4ffbbdf7ea_38 := inBand 5000000 50000000
theorem rule_1a4ffbbdf7ea_38 (fen : Nat) :
    check_1a4ffbbdf7ea_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1a4ffbbdf7ea_38 4999999, check_1a4ffbbdf7ea_38 5000000, check_1a4ffbbdf7ea_38 50000000, check_1a4ffbbdf7ea_38 50000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第三十九条　违反本条例第二十八条规定，单次出租期限超过三年的，由建设主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1a4ffbbdf7ea_39 := inBand 1000000 10000000
theorem rule_1a4ffbbdf7ea_39 (fen : Nat) :
    check_1a4ffbbdf7ea_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1a4ffbbdf7ea_39 999999, check_1a4ffbbdf7ea_39 1000000, check_1a4ffbbdf7ea_39 10000000, check_1a4ffbbdf7ea_39 10000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第四十条　违反本条例第三十二条规定，相关专业单位拒绝接收的，由建设主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1a4ffbbdf7ea_40 := inBand 1000000 10000000
theorem rule_1a4ffbbdf7ea_40 (fen : Nat) :
    check_1a4ffbbdf7ea_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1a4ffbbdf7ea_40 999999, check_1a4ffbbdf7ea_40 1000000, check_1a4ffbbdf7ea_40 10000000, check_1a4ffbbdf7ea_40 10000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第四十一条　应当由业主共同决定的事项，物业服务人擅自决定的，由建设主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1a4ffbbdf7ea_41 := inBand 1000000 10000000
theorem rule_1a4ffbbdf7ea_41 (fen : Nat) :
    check_1a4ffbbdf7ea_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1a4ffbbdf7ea_41 999999, check_1a4ffbbdf7ea_41 1000000, check_1a4ffbbdf7ea_41 10000000, check_1a4ffbbdf7ea_41 10000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文
第九条　住房租赁经纪机构对发布的住房租赁信息真实性负责。在发布信息前，应当核对出租人身份、住房权属等信息，实地查看住房，与出租人订立经纪服务合同，并编制住房状况说明书。
住房租赁经纪机构应当在住房租赁合同订立之日起或者收到取消委托出租通知之日起两个工作日内，将出租房源信息从门店、网站等发布渠道上撤除。
工作日数余量 · 「两个工作日内」
-/
def check_9ec12d692b17_9 := remaining .workday 2
theorem rule_9ec12d692b17_9 (used : Nat) :
    (∃ r : Int, check_9ec12d692b17_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_9ec12d692b17_9 .workday 1, check_9ec12d692b17_9 .workday 2, check_9ec12d692b17_9 .workday 3, check_9ec12d692b17_9 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文
第十二条　违反本规定第八条规定，住房承租人未建立治安、消防安全管理制度或者未监督执行的，由公安机关责令改正，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_9ec12d692b17_12 := inBand 50000 500000
theorem rule_9ec12d692b17_12 (fen : Nat) :
    check_9ec12d692b17_12 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9ec12d692b17_12 49999, check_9ec12d692b17_12 50000, check_9ec12d692b17_12 500000, check_9ec12d692b17_12 500001) =
    (false, true, true, false) := by decide

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文
第十四条　本规定自2018年8月1日起施行。
施行日 · 「本规定自2018年8月1日起施行。」
-/
def check_9ec12d692b17_14 := reached 20180801
theorem rule_9ec12d692b17_14 (d : Nat) (h : check_9ec12d692b17_14 d) (later : Nat) (le : d ≤ later) :
    check_9ec12d692b17_14 later := reached_later h le
example : ¬ check_9ec12d692b17_14 20180731 ∧ check_9ec12d692b17_14 20180801 := by
  unfold check_9ec12d692b17_14 reached
  decide

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文
第三十三条　本条例自2026年6月15日起施行。
施行日 · 「本条例自2026年6月15日起施行。」
-/
def check_7c267787f2b9_33 := reached 20260615
theorem rule_7c267787f2b9_33 (d : Nat) (h : check_7c267787f2b9_33 d) (later : Nat) (le : d ≤ later) :
    check_7c267787f2b9_33 later := reached_later h le
example : ¬ check_7c267787f2b9_33 20260614 ∧ check_7c267787f2b9_33 20260615 := by
  unfold check_7c267787f2b9_33 reached
  decide

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文
第二十七条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_fa5b38d0eb39_27 := reached 20230501
theorem rule_fa5b38d0eb39_27 (d : Nat) (h : check_fa5b38d0eb39_27 d) (later : Nat) (le : d ≤ later) :
    check_fa5b38d0eb39_27 later := reached_later h le
example : ¬ check_fa5b38d0eb39_27 20230430 ∧ check_fa5b38d0eb39_27 20230501 := by
  unfold check_fa5b38d0eb39_27 reached
  decide

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文
第二十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_261dd8764af0_25 := reached 20250101
theorem rule_261dd8764af0_25 (d : Nat) (h : check_261dd8764af0_25 d) (later : Nat) (le : d ≤ later) :
    check_261dd8764af0_25 later := reached_later h le
example : ¬ check_261dd8764af0_25 20241231 ∧ check_261dd8764af0_25 20250101 := by
  unfold check_261dd8764af0_25 reached
  decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第九条　犬只出生满三个月后十五日内或者狂犬病免疫有效期届满前，养犬人应当携带犬只到畜牧兽医主管部门确定的狂犬病免疫点接种狂犬病疫苗，并领取狂犬病免疫证明。
畜牧兽医主管部门应当将确定的狂犬病免疫点向社会公布。
日数余量 · 「十五日内」
-/
def check_9afbb6882797_9 := remaining .day 15
theorem rule_9afbb6882797_9 (used : Nat) :
    (∃ r : Int, check_9afbb6882797_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9afbb6882797_9 .day 14, check_9afbb6882797_9 .day 15, check_9afbb6882797_9 .day 16, check_9afbb6882797_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第十九条　违反本条例第五条或者第十三条第二款规定，在重点管理区内养犬未按规定办理养犬准养登记的，由养犬主管部门责令限期改正，对个人养犬的，可以处二百元以上二千元以下罚款；对单位养犬的，可以处一千元以上三千元以下罚款。拒不改正的，没收犬只。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9afbb6882797_19 := inBand 20000 200000
theorem rule_9afbb6882797_19 (fen : Nat) :
    check_9afbb6882797_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9afbb6882797_19 19999, check_9afbb6882797_19 20000, check_9afbb6882797_19 200000, check_9afbb6882797_19 200001) =
    (false, true, true, false) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第二十条　违反本条例第六条规定，个人饲养烈性犬或者在重点管理区内饲养大型犬的，由综合行政执法部门没收犬只，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9afbb6882797_20 := inBand 20000 200000
theorem rule_9afbb6882797_20 (fen : Nat) :
    check_9afbb6882797_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9afbb6882797_20 19999, check_9afbb6882797_20 20000, check_9afbb6882797_20 200000, check_9afbb6882797_20 200001) =
    (false, true, true, false) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第二十一条　违反本条例第七条第一款规定，个人在重点管理区内养犬，每一户籍或者每一固定住所超过一只的，由综合行政执法部门没收超出限量的犬只，可以处三百元以上二千元以下罚款。
罚款区间 · 「三百元以上二千元以下罚款」
-/
def check_9afbb6882797_21 := inBand 30000 200000
theorem rule_9afbb6882797_21 (fen : Nat) :
    check_9afbb6882797_21 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (check_9afbb6882797_21 29999, check_9afbb6882797_21 30000, check_9afbb6882797_21 200000, check_9afbb6882797_21 200001) =
    (false, true, true, false) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第二十二条　违反本条例第八条第一款规定，单位在重点管理区内养犬的，由综合行政执法部门没收犬只，可以处三千元以上五千元以下罚款。
违反本条例第八条第二款规定，养犬的单位设置安全防护设施不到位或者未安排专人饲养和管理的，由综合行政执法部门责令限期改正，可以处一千元以上三千元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_9afbb6882797_22 := inBand 300000 500000
theorem rule_9afbb6882797_22 (fen : Nat) :
    check_9afbb6882797_22 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_9afbb6882797_22 299999, check_9afbb6882797_22 300000, check_9afbb6882797_22 500000, check_9afbb6882797_22 500001) =
    (false, true, true, false) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第二十四条　违反本条例第十五条第一款规定，有下列行为之一的，由综合行政执法部门责令改正，可以处二百元以下罚款；拒不改正的，没收犬只：
（一）未使用两米以内的束犬绳（链）牵领、未怀抱、未装入犬袋犬笼的；
（二）交由无民事行为能力人或者限制民事行为能力人携带的；
（三）未为大型犬只佩戴嘴套的。
违反本条例第十五条第二款规定，因正当事由户外携带犬只但没有装入犬笼的，由综合行政执法部门责令改正，可以处一千元以上三千元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_9afbb6882797_24 := inBand 100000 300000
theorem rule_9afbb6882797_24 (fen : Nat) :
    check_9afbb6882797_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9afbb6882797_24 99999, check_9afbb6882797_24 100000, check_9afbb6882797_24 300000, check_9afbb6882797_24 300001) =
    (false, true, true, false) := by decide

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文
第二十七条　违反本条例第十七条第一款规定，在南湖核心区域游泳的，由南湖区综合行政执法机构责令改正，可以处五十元以上二百元以下罚款。
违反本条例第十七条第二款规定，在南湖核心区域从事帆船、冲浪、摩托艇、皮划艇等水上游乐和体育活动的，由南湖区综合行政执法机构责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_44e3c0022ed4_27 := inBand 5000 20000
theorem rule_44e3c0022ed4_27 (fen : Nat) :
    check_44e3c0022ed4_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_44e3c0022ed4_27 4999, check_44e3c0022ed4_27 5000, check_44e3c0022ed4_27 20000, check_44e3c0022ed4_27 20001) =
    (false, true, true, false) := by decide

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文
第二十八条　违反本条例第十七条第一款和第十八条第一款、第二款规定，在禁止的区域或者使用禁用的钓具垂钓的，由南湖区综合行政执法机构责令改正，没收钓具，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_44e3c0022ed4_28 := inBand 5000 20000
theorem rule_44e3c0022ed4_28 (fen : Nat) :
    check_44e3c0022ed4_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_44e3c0022ed4_28 4999, check_44e3c0022ed4_28 5000, check_44e3c0022ed4_28 20000, check_44e3c0022ed4_28 20001) =
    (false, true, true, false) := by decide

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文
第二十九条　违反本条例第十九条第一款规定，在南湖范围内的水体及沿岸清洗车辆、洗涮物品的，由南湖区综合行政执法机构责令改正，处五十元以上二百元以下罚款。
违反本条例第十九条第二款规定，在南湖范围内擅自使用网具捕捞的，由渔业主管部门责令改正，没收渔获物，可以并处一千元以上五千元以下罚款；情节严重的，并可以没收捕捞网具。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_44e3c0022ed4_29 := inBand 5000 20000
theorem rule_44e3c0022ed4_29 (fen : Nat) :
    check_44e3c0022ed4_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_44e3c0022ed4_29 4999, check_44e3c0022ed4_29 5000, check_44e3c0022ed4_29 20000, check_44e3c0022ed4_29 20001) =
    (false, true, true, false) := by decide

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文
第三十条　违反本条例第二十条规定，新增未使用电力、天然气等符合国家标准的清洁能源的车辆和船舶，用于观光游览等经营服务的，由南湖区综合行政执法机构责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_44e3c0022ed4_30 := inBand 200000 1000000
theorem rule_44e3c0022ed4_30 (fen : Nat) :
    check_44e3c0022ed4_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_44e3c0022ed4_30 199999, check_44e3c0022ed4_30 200000, check_44e3c0022ed4_30 1000000, check_44e3c0022ed4_30 1000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
原文
第十七条　违反本条例第十二条第一款规定，未经过安全评价的，由应急管理部门责令停止建设或者停产停业整顿，限期改正，并处十万元以上五十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款；逾期不改正的，处五十万元以上一百万元以下罚款，对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_7077e3a24dc4_17 := inBand 10000000 50000000
theorem rule_7077e3a24dc4_17 (fen : Nat) :
    check_7077e3a24dc4_17 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_7077e3a24dc4_17 9999999, check_7077e3a24dc4_17 10000000, check_7077e3a24dc4_17 50000000, check_7077e3a24dc4_17 50000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
原文
第十八条　违反本条例第十三条第二款规定，允许危险化学品运输车辆挂靠经营的，由交通运输部门责令限期改正，处二万元以上十万元以下罚款；逾期不改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_7077e3a24dc4_18 := inBand 2000000 10000000
theorem rule_7077e3a24dc4_18 (fen : Nat) :
    check_7077e3a24dc4_18 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7077e3a24dc4_18 1999999, check_7077e3a24dc4_18 2000000, check_7077e3a24dc4_18 10000000, check_7077e3a24dc4_18 10000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文
第十三条　网格化服务管理人员不得有下列行为：
（一）泄露国家秘密、商业秘密、工作秘密、个人隐私以及其他不宜公开的信息；
（二）利用工作之便谋取私利；
（三）在工作中弄虚作假、推诿塞责；
（四）态度蛮横、行为粗暴或者故意刁难服务管理对象；
（五）其他违法或者违反网格化服务管理的行为。
禁止行为 · 「网格化服务管理人员不得有下列行为：」
-/
def check_e11cdba5adc5_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e11cdba5adc5_13 (x1 x2 x3 x4 x5 : Bool) :
    check_e11cdba5adc5_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e11cdba5adc5_13, and_assoc]
example : (check_e11cdba5adc5_13 false false false false false, check_e11cdba5adc5_13 false false false false true, check_e11cdba5adc5_13 true false false false false) =
    (false, true, true) := by decide

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文
第二十六条　本条例自2024年4月1日起施行。
施行日 · 「本条例自2024年4月1日起施行。」
-/
def check_e11cdba5adc5_26 := reached 20240401
theorem rule_e11cdba5adc5_26 (d : Nat) (h : check_e11cdba5adc5_26 d) (later : Nat) (le : d ≤ later) :
    check_e11cdba5adc5_26 later := reached_later h le
example : ¬ check_e11cdba5adc5_26 20240331 ∧ check_e11cdba5adc5_26 20240401 := by
  unfold check_e11cdba5adc5_26 reached
  decide

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文
第六条　公共绿地工程的建设，由建设单位在施工前办理工程质量监督手续，并在竣工验收合格之日起十五日内向建设主管部门备案。
公共绿地工程的质量监督，由建设主管部门实施。建设主管部门也可以委托专业工程质量监督机构实施。
日数余量 · 「十五日内」
-/
def check_410af4dcbffe_6 := remaining .day 15
theorem rule_410af4dcbffe_6 (used : Nat) :
    (∃ r : Int, check_410af4dcbffe_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_410af4dcbffe_6 .day 14, check_410af4dcbffe_6 .day 15, check_410af4dcbffe_6 .day 16, check_410af4dcbffe_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文
第十二条　禁止在公共绿地内实施下列行为：
（一）攀爬树木；
（二）驾驶车辆进入草坪；
（三）损坏树木花草；
（四）损坏绿化设施；
（五）法律、法规禁止的其他行为。
禁止行为 · 「禁止在公共绿地内实施下列行为：」
-/
def check_410af4dcbffe_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_410af4dcbffe_12 (x1 x2 x3 x4 x5 : Bool) :
    check_410af4dcbffe_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_410af4dcbffe_12, and_assoc]
example : (check_410af4dcbffe_12 false false false false false, check_410af4dcbffe_12 false false false false true, check_410af4dcbffe_12 true false false false false) =
    (false, true, true) := by decide

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文
第十九条　违反本条例第十一条第一款规定，擅自占用的，由建设主管部门责令改正，可以处二千元以上二万元以下罚款。
违反本条例第十一条第三款规定，期满未恢复原状或者已恢复原状但未归还的，由建设主管部门责令改正，可以处一千元以上一万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_410af4dcbffe_19 := inBand 200000 2000000
theorem rule_410af4dcbffe_19 (fen : Nat) :
    check_410af4dcbffe_19 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_410af4dcbffe_19 199999, check_410af4dcbffe_19 200000, check_410af4dcbffe_19 2000000, check_410af4dcbffe_19 2000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文
第二十条　违反本条例第十二条第二项、第三项或者第四项规定，驾驶车辆进入、损坏树木花草或者损坏绿化设施的，由建设主管部门责令改正，可以处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_410af4dcbffe_20 := inBand 10000 100000
theorem rule_410af4dcbffe_20 (fen : Nat) :
    check_410af4dcbffe_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_410af4dcbffe_20 9999, check_410af4dcbffe_20 10000, check_410af4dcbffe_20 100000, check_410af4dcbffe_20 100001) =
    (false, true, true, false) := by decide

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文
第二十一条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_410af4dcbffe_21 := reached 20230301
theorem rule_410af4dcbffe_21 (d : Nat) (h : check_410af4dcbffe_21 d) (later : Nat) (le : d ≤ later) :
    check_410af4dcbffe_21 later := reached_later h le
example : ¬ check_410af4dcbffe_21 20230228 ∧ check_410af4dcbffe_21 20230301 := by
  unfold check_410af4dcbffe_21 reached
  decide

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文
第二十一条　下列行政处罚由公安机关实施：
（一）违反本条例第十条第一项规定，机动车驾驶人从车辆上向外抛撒垃圾或者其他废弃物的，处警告或者二十元以上二百元以下罚款；
（二）违反本条例第十条第二项规定，行人通过路口或者横穿道路时浏览手持电子设备或者嬉闹的,处警告或者五元以上五十元以下罚款；
（三）违反本条例第十条第三项规定，不按公共停车泊位标识方向停放或者越线停放机动车的，责令改正，可以处五十元以上一百元以下罚款；
（四）违反本条例第十条第六项规定，在需要保持安静的公共场所喧哗的，责令改正，可以处二十元以上二百元以下罚款；
（五）违反本条例第十二条第四款规定，进行装修活动的，处警告,可以并处二百元以上五百元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_93a09c89a283_21 := inBand 500 5000
theorem rule_93a09c89a283_21 (fen : Nat) :
    check_93a09c89a283_21 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_93a09c89a283_21 499, check_93a09c89a283_21 500, check_93a09c89a283_21 5000, check_93a09c89a283_21 5001) =
    (false, true, true, false) := by decide

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文
第二十二条　下列行政处罚由综合行政执法部门实施：
（一）违反本条例第十条第一项规定，从建筑物向外抛撒垃圾或者其他废弃物的，责令改正，可以处二十元以上二百元以下罚款；
（二）违反本条例第十条第四项规定，妨碍他人使用机动车公共充电桩的，责令改正，可以处二十元以上二百元以下罚款；
（三）违反本条例第十条第五项规定，车辆进入绿道的，责令改正，可以处二十元以上二百元以下罚款；
（四）违反本条例第十条第八项规定，在城市住宅小区公共区域堆放物品的，责令限期改正，可以处五十元以上五百元以下罚款；逾期不改正的，没收物品；
（五）违反本条例第十条第九项规定，在城市绿地内攀爬树木的，责令改正，可以处二十元以上二百元以下罚款；
（六）违反本条例第十二条第一款、第四款规定，进行建筑施工作业的，责令改正，可以处一万元以上十万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_93a09c89a283_22 := inBand 5000 50000
theorem rule_93a09c89a283_22 (fen : Nat) :
    check_93a09c89a283_22 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_93a09c89a283_22 4999, check_93a09c89a283_22 5000, check_93a09c89a283_22 50000, check_93a09c89a283_22 50001) =
    (false, true, true, false) := by decide

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文
第二十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_93a09c89a283_26 := reached 20200101
theorem rule_93a09c89a283_26 (d : Nat) (h : check_93a09c89a283_26 d) (later : Nat) (le : d ≤ later) :
    check_93a09c89a283_26 later := reached_later h le
example : ¬ check_93a09c89a283_26 20191231 ∧ check_93a09c89a283_26 20200101 := by
  unfold check_93a09c89a283_26 reached
  decide

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文
第二十八条　智能网联车辆道路测试与应用主体有下列情形之一的，由市经济和信息化部门责令终止相关道路测试、应用活动：
（一）隐瞒有关情况或者提供虚假材料申请安全性自我声明确认的；
（二）安全性自我声明未经确认或者未取得临时行驶车号牌、车辆识别标牌开展相关活动的；
（三）道路测试、应用活动被责令暂停后，拒不整改或者经整改仍不符合要求的；
（四）开展道路测试、应用活动期间发生人员重伤、死亡等严重情形的交通事故，并承担主要或者全部责任的；
（五）法律、法规规定其他应当终止道路测试、应用活动的。
任一情形 · 「智能网联车辆道路测试与应用主体有下列情形之一的，由市经济和信息化部门责令终止相关道路测试、应用活动：」
-/
def check_2a059e1b9798_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2a059e1b9798_28 (x1 x2 x3 x4 x5 : Bool) :
    check_2a059e1b9798_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2a059e1b9798_28, and_assoc]
example : (check_2a059e1b9798_28 false false false false false, check_2a059e1b9798_28 false false false false true, check_2a059e1b9798_28 true false false false false) =
    (false, true, true) := by decide

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文
第三十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_2a059e1b9798_30 := reached 20260501
theorem rule_2a059e1b9798_30 (d : Nat) (h : check_2a059e1b9798_30 d) (later : Nat) (le : d ≤ later) :
    check_2a059e1b9798_30 later := reached_later h le
example : ¬ check_2a059e1b9798_30 20260430 ∧ check_2a059e1b9798_30 20260501 := by
  unfold check_2a059e1b9798_30 reached
  decide

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文
第十七条　违反本条例第十四条第三款规定，未按照规定传输停车信息数据的，由城市管理部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b6589fee1801_17 := inBand 500000 2000000
theorem rule_b6589fee1801_17 (fen : Nat) :
    check_b6589fee1801_17 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b6589fee1801_17 499999, check_b6589fee1801_17 500000, check_b6589fee1801_17 2000000, check_b6589fee1801_17 2000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文
第二十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_5af9795e48ed_22 := reached 20250701
theorem rule_5af9795e48ed_22 (d : Nat) (h : check_5af9795e48ed_22 d) (later : Nat) (le : d ≤ later) :
    check_5af9795e48ed_22 later := reached_later h le
example : ¬ check_5af9795e48ed_22 20250630 ∧ check_5af9795e48ed_22 20250701 := by
  unfold check_5af9795e48ed_22 reached
  decide

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文
第十三条　设立秸秆收贮点，应当具备下列条件：
（一）具有与秸秆收集、贮存能力相适应的机械设备；
（二）符合必要的防雨、防火等安全要求。
全部条件 · 「设立秸秆收贮点，应当具备下列条件：」
-/
def check_29dd184984ab_13 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_29dd184984ab_13 (x1 x2 : Bool) :
    check_29dd184984ab_13 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_29dd184984ab_13]
example : (check_29dd184984ab_13 true true, check_29dd184984ab_13 true false, check_29dd184984ab_13 false true) =
    (true, false, false) := by decide

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文
第十九条　违反本条例有关规定，农业经营主体收集、处置秸秆不及时导致被露天焚烧的，由综合行政执法部门责令改正，可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_29dd184984ab_19 := inBand 20000 100000
theorem rule_29dd184984ab_19 (fen : Nat) :
    check_29dd184984ab_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_29dd184984ab_19 19999, check_29dd184984ab_19 20000, check_29dd184984ab_19 100000, check_29dd184984ab_19 100001) =
    (false, true, true, false) := by decide

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
原文
第十四条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_67aa02b4bbb1_14 := reached 20250101
theorem rule_67aa02b4bbb1_14 (d : Nat) (h : check_67aa02b4bbb1_14 d) (later : Nat) (le : d ≤ later) :
    check_67aa02b4bbb1_14 later := reached_later h le
example : ¬ check_67aa02b4bbb1_14 20241231 ∧ check_67aa02b4bbb1_14 20250101 := by
  unfold check_67aa02b4bbb1_14 reached
  decide

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文
第二十一条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_91d68ef1e1d6_21 := reached 20231001
theorem rule_91d68ef1e1d6_21 (d : Nat) (h : check_91d68ef1e1d6_21 d) (later : Nat) (le : d ≤ later) :
    check_91d68ef1e1d6_21 later := reached_later h le
example : ¬ check_91d68ef1e1d6_21 20230930 ∧ check_91d68ef1e1d6_21 20231001 := by
  unfold check_91d68ef1e1d6_21 reached
  decide

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文
第十一条　违反本办法第五条第一款规定，新建、改建、扩建产生油烟的餐饮服务项目的，由综合行政执法部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b6c7f9a13011_11 := inBand 1000000 10000000
theorem rule_b6c7f9a13011_11 (fen : Nat) :
    check_b6c7f9a13011_11 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b6c7f9a13011_11 999999, check_b6c7f9a13011_11 1000000, check_b6c7f9a13011_11 10000000, check_b6c7f9a13011_11 10000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文
第十七条　本办法自2020年7月1日起施行。
施行日 · 「本办法自2020年7月1日起施行。」
-/
def check_b6c7f9a13011_17 := reached 20200701
theorem rule_b6c7f9a13011_17 (d : Nat) (h : check_b6c7f9a13011_17 d) (later : Nat) (le : d ≤ later) :
    check_b6c7f9a13011_17 later := reached_later h le
example : ¬ check_b6c7f9a13011_17 20200630 ∧ check_b6c7f9a13011_17 20200701 := by
  unfold check_b6c7f9a13011_17 reached
  decide

end LocalLaw.Supplement
