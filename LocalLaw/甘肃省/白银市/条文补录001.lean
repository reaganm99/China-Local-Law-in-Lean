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

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文
第十七条　严格管理区内的养犬人应当自取得犬只狂犬病初次免疫证明之日起十五日内，或者自购买、受赠、领养犬只之日起三十日内，向住所地养犬登记机构提出养犬登记申请。
养犬登记机构应当自收到养犬申请材料之日起五个工作日内进行审核。符合条件的，应当予以登记，核发养犬登记证和犬牌；不符合条件的，不予登记，书面说明理由，并告知申请人十日内将犬只自行处理或者送交犬只留检场所。
日数余量 · 「自取得犬只狂犬病初次免疫证明之日起十五日内」
-/
def check_c6cc90aee13c_17 := remaining .day 15
theorem rule_c6cc90aee13c_17 (used : Nat) :
    (∃ r : Int, check_c6cc90aee13c_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c6cc90aee13c_17 .day 14, check_c6cc90aee13c_17 .day 15, check_c6cc90aee13c_17 .day 16, check_c6cc90aee13c_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文
第三十七条　经营者开设犬只饲养、销售、诊疗、美容、寄养、训练、展览、表演等场所的，应当自批准之日起十五日内向所在地的城市管理综合执法部门备案。
举办犬只展览、表演等活动的，组织者应当在活动开始前七日内向活动所在地的城市管理综合执法部门备案。
日数余量 · 「自批准之日起十五日内」
-/
def check_c6cc90aee13c_37 := remaining .day 15
theorem rule_c6cc90aee13c_37 (used : Nat) :
    (∃ r : Int, check_c6cc90aee13c_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c6cc90aee13c_37 .day 14, check_c6cc90aee13c_37 .day 15, check_c6cc90aee13c_37 .day 16, check_c6cc90aee13c_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文
第四十条　违反本条例规定，有下列行为之一的，由城市管理综合执法部门予以处罚：
（一）违反本条例第十五条规定的，责令限期自行处置；逾期不改正的，没收犬只，并处每只二千元罚款;
（二）违反本条例第十七条第一款，养犬人未在规定期限内办理养犬登记的，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款，并没收犬只；
（三）违反本条例第十九条规定的，未及时办理养犬登记变更、注销手续的，责令限期改正；逾期不改正的，处二百元以上五百元以下罚款;
（四）违反本条例第二十条规定的，责令限期改正；逾期不改正的，扣押犬只，处五百元以上一千元以下罚款;
（五）违反本条例第二十三条第三、四、五、六项规定的，给予警告；警告后仍不改正的，处二百元以上五百元以下罚款;
（六）违反本条例第二十四条、第二十五条、第二十六条、第三十二条第一款规定的，责令改正；拒不改正的，处一百元以上三百元以下罚款;
（七）违反本条例第三十五条、第三十七条、第三十九条规定的，责令限期改正；拒不改正的，处五百元以上一千元以下罚款。
养犬人违反本条例规定，一年内被行政处罚累计达二次，或者被没收犬只、注销犬只登记证的，自最后一次行政处罚作出之日起五年内不予办理犬只登记。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c6cc90aee13c_40 := inBand 20000 100000
theorem rule_c6cc90aee13c_40 (fen : Nat) :
    check_c6cc90aee13c_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c6cc90aee13c_40 19999, check_c6cc90aee13c_40 20000, check_c6cc90aee13c_40 100000, check_c6cc90aee13c_40 100001) =
    (false, true, true, false) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文
第四十三条　违反本条例规定，有下列行为之一的，由市场监管部门予以处罚：
（一）违反本条例第三十六条规定的，责令限期补办，逾期不补办的，处一千元以上一万元以下罚款;
（二）违反本条例第三十八条第三、四项规定的，责令改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c6cc90aee13c_43 := inBand 100000 1000000
theorem rule_c6cc90aee13c_43 (fen : Nat) :
    check_c6cc90aee13c_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c6cc90aee13c_43 99999, check_c6cc90aee13c_43 100000, check_c6cc90aee13c_43 1000000, check_c6cc90aee13c_43 1000001) =
    (false, true, true, false) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文
第四十四条　承担养犬管理职责的相关部门及其工作人员有下列行为之一的，由主管部门依法追究相关人员责任：
（一）不符合条件的养犬人办理养犬登记的；
（二）符合条件的养犬人，不予办理或者拖延办理养犬登记的；
（三）执行职务中发现的问题或者接到的举报、投诉，不依法处理的；
（四）具有玩忽职守、滥用职权、徇私舞弊等其他行为的。
任一情形 · 「承担养犬管理职责的相关部门及其工作人员有下列行为之一的，由主管部门依法追究相关人员责任：」
-/
def check_c6cc90aee13c_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c6cc90aee13c_44 (x1 x2 x3 x4 : Bool) :
    check_c6cc90aee13c_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c6cc90aee13c_44, and_assoc]
example : (check_c6cc90aee13c_44 false false false false, check_c6cc90aee13c_44 false false false true, check_c6cc90aee13c_44 true false false false) =
    (false, true, true) := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文
第三十条　违反本办法第十五条第一款规定，管线单位应当入廊而未入廊的，由所在行政区域的建设行政管理部门责令限期改正；逾期未改正的，由所在行政区域的建设行政主管部门处以十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_f63c41f8068a_30 := inBand 10000000 20000000
theorem rule_f63c41f8068a_30 (fen : Nat) :
    check_f63c41f8068a_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_f63c41f8068a_30 9999999, check_f63c41f8068a_30 10000000, check_f63c41f8068a_30 20000000, check_f63c41f8068a_30 20000001) =
    (false, true, true, false) := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文
第三十二条　违反本办法第二十二条规定，管廊运营管理单位未履行相应职责的，由所在行政区域的建设行政管理部门责令限期改正；逾期未改正的，由所在行政区域的建设行政管理部门处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f63c41f8068a_32 := inBand 5000000 10000000
theorem rule_f63c41f8068a_32 (fen : Nat) :
    check_f63c41f8068a_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f63c41f8068a_32 4999999, check_f63c41f8068a_32 5000000, check_f63c41f8068a_32 10000000, check_f63c41f8068a_32 10000001) =
    (false, true, true, false) := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文
第三十四条　违反本办法第二十六条规定，从事危害管廊安全行为的，由所在行政区域的建设行政管理部门责令停止违法行为。未造成严重后果的，由所在行政区域的建设行政管理部门处以一万元以上五万元以下罚款；造成严重后果的，处以五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f63c41f8068a_34 := inBand 1000000 5000000
theorem rule_f63c41f8068a_34 (fen : Nat) :
    check_f63c41f8068a_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f63c41f8068a_34 999999, check_f63c41f8068a_34 1000000, check_f63c41f8068a_34 5000000, check_f63c41f8068a_34 5000001) =
    (false, true, true, false) := by decide

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文
第四十五条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_8915c30b0427_45 := reached 20200501
theorem rule_8915c30b0427_45 (d : Nat) (h : check_8915c30b0427_45 d) (later : Nat) (le : d ≤ later) :
    check_8915c30b0427_45 later := reached_later h le
example : ¬ check_8915c30b0427_45 20200430 ∧ check_8915c30b0427_45 20200501 := by
  unfold check_8915c30b0427_45 reached
  decide

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文
第二十四条　城市绿地范围内禁止下列行为：
（一）挖坑、取土，倾倒垃圾、污水；
（二）种植蔬菜及其他农作物、饲养家禽家畜；
（三）损毁护栏、标识牌、地面铺装等绿地配套设施；
（四）擅自修建建筑物、构筑物；
（五）法律、法规规定的其他损坏树木花草和损毁城市绿化设施的行为。
禁止行为 · 「城市绿地范围内禁止下列行为：」
-/
def check_096385870b5a_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_096385870b5a_24 (x1 x2 x3 x4 x5 : Bool) :
    check_096385870b5a_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_096385870b5a_24, and_assoc]
example : (check_096385870b5a_24 false false false false false, check_096385870b5a_24 false false false false true, check_096385870b5a_24 true false false false false) =
    (false, true, true) := by decide

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文
第三十五条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_096385870b5a_35 := reached 20231101
theorem rule_096385870b5a_35 (d : Nat) (h : check_096385870b5a_35 d) (later : Nat) (le : d ≤ later) :
    check_096385870b5a_35 later := reached_later h le
example : ¬ check_096385870b5a_35 20231031 ∧ check_096385870b5a_35 20231101 := by
  unfold check_096385870b5a_35 reached
  decide

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文
第三十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_fb37517ae2c8_36 := reached 20260101
theorem rule_fb37517ae2c8_36 (d : Nat) (h : check_fb37517ae2c8_36 d) (later : Nat) (le : d ≤ later) :
    check_fb37517ae2c8_36 later := reached_later h le
example : ¬ check_fb37517ae2c8_36 20251231 ∧ check_fb37517ae2c8_36 20260101 := by
  unfold check_fb37517ae2c8_36 reached
  decide

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文
第二十三条　诉求办理有下列情形之一的，平台应当按照前款规定的督办方式进行督办：
（一）属于职责范围但拒不及时受理承办的；
（二）超出办理时限未办结的；
（三）存在谎报、瞒报或者久拖不决的；
（四）诉求人多次反映未解决的；
（五）多个诉求人集中反映同一类诉求未解决的；
（六）其他需要督办的事项。
任一情形 · 「诉求办理有下列情形之一的，平台应当按照前款规定的督办方式进行督办：」
-/
def check_6a8630801f77_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6a8630801f77_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6a8630801f77_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6a8630801f77_23, and_assoc]
example : (check_6a8630801f77_23 false false false false false false, check_6a8630801f77_23 false false false false false true, check_6a8630801f77_23 true false false false false false) =
    (false, true, true) := by decide

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文
第三十三条　本条例自2024年12月15日起施行。
施行日 · 「本条例自2024年12月15日起施行。」
-/
def check_6a8630801f77_33 := reached 20241215
theorem rule_6a8630801f77_33 (d : Nat) (h : check_6a8630801f77_33 d) (later : Nat) (le : d ≤ later) :
    check_6a8630801f77_33 later := reached_later h le
example : ¬ check_6a8630801f77_33 20241214 ∧ check_6a8630801f77_33 20241215 := by
  unfold check_6a8630801f77_33 reached
  decide

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文
第十二条　永泰城址保护范围内禁止下列行为：
（一）拆除、损毁古城墙及历史建筑；
（二）擅自改变文物建筑结构；
（三）擅自进行工程建设或者爆破、钻探、挖掘等作业；
（四）取土、采沙、开采地下水和开挖水道；
（五）拓宽、截弯、取直街巷及道路；
（六）建设歪曲、损害遗址真实性的人造景观、景点；
（七）在历史建筑及保护设施上刻划、涂污、张贴、攀登、踩踏；
（八）乱搭、乱建、乱挂、乱堆、乱放等行为；
（九）法律法规禁止的其他行为。
禁止行为 · 「永泰城址保护范围内禁止下列行为：」
-/
def check_375f46d7720c_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_375f46d7720c_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_375f46d7720c_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_375f46d7720c_12, and_assoc]
example : (check_375f46d7720c_12 false false false false false false false false false, check_375f46d7720c_12 false false false false false false false false true, check_375f46d7720c_12 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《白银市烟花爆竹燃放管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d
原文
第十九条　国家机关及其工作人员违反本办法规定，有下列情形之一的，依法给予政务处分，构成犯罪的，依法追究刑事责任：
（一）不履行烟花爆竹燃放安全管理职责的；
（二）对非法经营和违反规定燃放烟花爆竹的行为不依法查处的；
（三）对不符合法定条件的烟花爆竹经营燃放申请予以许可的；
（四）对于举报人的举报不受理，不及时调查处理的。
任一情形 · 「国家机关及其工作人员违反本办法规定，有下列情形之一的，依法给予政务处分，构成犯罪的，依法追究刑事责任：」
-/
def check_94a975a4974d_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_94a975a4974d_19 (x1 x2 x3 x4 : Bool) :
    check_94a975a4974d_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_94a975a4974d_19, and_assoc]
example : (check_94a975a4974d_19 false false false false, check_94a975a4974d_19 false false false true, check_94a975a4974d_19 true false false false) =
    (false, true, true) := by decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文
第二十九条　违反本条例第十九条第三款规定，病媒生物预防控制违反国家规定的技术标准和操作规程的，由卫生健康主管部门责令限期改正；逾期不改正的没收违法所得，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e01d2490cd33_29 := inBand 200000 500000
theorem rule_e01d2490cd33_29 (fen : Nat) :
    check_e01d2490cd33_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e01d2490cd33_29 199999, check_e01d2490cd33_29 200000, check_e01d2490cd33_29 500000, check_e01d2490cd33_29 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
