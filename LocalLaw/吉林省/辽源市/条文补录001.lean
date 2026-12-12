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

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第十三条　个人申请养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具备固定的居所；
（三）独户居住；
（四）犬只经过疫病免疫。
全部条件 · 「个人申请养犬登记，应当符合下列条件：」
-/
def check_3d12b3eb342e_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_3d12b3eb342e_13 (x1 x2 x3 x4 : Bool) :
    check_3d12b3eb342e_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_3d12b3eb342e_13, and_assoc]
example : (check_3d12b3eb342e_13 true true true true, check_3d12b3eb342e_13 true true true false, check_3d12b3eb342e_13 false true true true) =
    (true, false, false) := by decide

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第十五条　公安机关收到养犬登记申请材料后，应当在七个工作日内进行审核。对于符合条件的，予以登记，发放犬只识别牌；不符合条件的，不予登记，并书面说明理由。
因不符合养犬登记条件，公安机关不予办理养犬登记的，申请人应当在二十日内将犬只转让他人或者送交犬只留检场所。
工作日数余量 · 「七个工作日内」
-/
def check_3d12b3eb342e_15 := remaining .workday 7
theorem rule_3d12b3eb342e_15 (used : Nat) :
    (∃ r : Int, check_3d12b3eb342e_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_3d12b3eb342e_15 .workday 6, check_3d12b3eb342e_15 .workday 7, check_3d12b3eb342e_15 .workday 8, check_3d12b3eb342e_15 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第十七条　具有下列情形之一的，养犬人应当到公安机关，按照规定办理养犬变更、注销登记：
（一）转让或者赠予犬只的，变更后的养犬人应与原养犬人自转让或者赠予之日起二十日内，共同办理养犬变更登记；
（二）养犬人的住址、联系方式变更的，应当在变更后二十日内，办理养犬变更登记；
（三）放弃饲养犬只的，应当将犬只送交犬只留检场所，并办理养犬注销登记；
（四）犬只死亡或者失踪的，应当办理养犬注销登记。
犬只识别牌遗失或者损毁的，养犬人应当持有效证明，补办犬只识别牌。
日数余量 · 「自转让或者赠予之日起二十日内」
-/
def check_3d12b3eb342e_17 := remaining .day 20
theorem rule_3d12b3eb342e_17 (used : Nat) :
    (∃ r : Int, check_3d12b3eb342e_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_3d12b3eb342e_17 .day 19, check_3d12b3eb342e_17 .day 20, check_3d12b3eb342e_17 .day 21, check_3d12b3eb342e_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第十九条　携带外来犬只进入本条例施行区域的，应当提供犬只免疫证明；无犬只免疫证明的，应当在二十日内进行犬只疫病免疫；超过四十日的，应当办理养犬登记。
日数余量 · 「二十日内」
-/
def check_3d12b3eb342e_19 := remaining .day 20
theorem rule_3d12b3eb342e_19 (used : Nat) :
    (∃ r : Int, check_3d12b3eb342e_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_3d12b3eb342e_19 .day 19, check_3d12b3eb342e_19 .day 20, check_3d12b3eb342e_19 .day 21, check_3d12b3eb342e_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第二十五条　公安机关、畜牧主管部门和市容环境卫生主管部门应当公布投诉和举报受理电话；对接到的投诉和举报，及时登记，并依照职责交由相关部门或者机构处理。相关部门或者机构应当在接到投诉和举报后十个工作日内，将处理情况告知投诉人或者举报人。
工作日数余量 · 「十个工作日内」
-/
def check_3d12b3eb342e_25 := remaining .workday 10
theorem rule_3d12b3eb342e_25 (used : Nat) :
    (∃ r : Int, check_3d12b3eb342e_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3d12b3eb342e_25 .workday 9, check_3d12b3eb342e_25 .workday 10, check_3d12b3eb342e_25 .workday 11, check_3d12b3eb342e_25 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第三十五条　违反本条例规定，养犬人有下列行为之一的，由公安机关责令改正；拒不改正的，扣押犬只，处以二百元以上五百元以下罚款：
（一）未为犬只佩戴犬只识别牌的；
（二）未用长度二米以内的犬绳控制犬只的；
（三）携带犬只未避让他人的；
（四）未即时制止犬只吠叫和干扰他人正常生活的；
（五）未即时制止犬只攻击行为和放任犬只恐吓他人的；
（六）由无民事行为能力或者限制民事行为能力人单独携带犬只的；
（七）进入楼道、电梯或者乘坐出租汽车，未将犬只装入犬袋、犬笼或者怀抱犬只的；
（八）携带犬只进入禁止犬只进入的场所的。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3d12b3eb342e_35 := inBand 20000 50000
theorem rule_3d12b3eb342e_35 (fen : Nat) :
    check_3d12b3eb342e_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3d12b3eb342e_35 19999, check_3d12b3eb342e_35 20000, check_3d12b3eb342e_35 50000, check_3d12b3eb342e_35 50001) =
    (false, true, true, false) := by decide

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第三十八条　违反本条例规定，养犬人未即时清理犬只粪便和呕吐物的，由市容环境卫生主管部门责令改正；拒不改正的，处以一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_3d12b3eb342e_38 := inBand 10000 20000
theorem rule_3d12b3eb342e_38 (fen : Nat) :
    check_3d12b3eb342e_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_3d12b3eb342e_38 9999, check_3d12b3eb342e_38 10000, check_3d12b3eb342e_38 20000, check_3d12b3eb342e_38 20001) =
    (false, true, true, false) := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文
第三十三条　违反本条例规定，随意抛弃杂物、在村屯内的公共区域乱堆乱放农作物秸秆、柴草、杂物的，由乡（镇）人民政府责令限期改正；逾期不改正的，处二十元以上一百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_b3804afb5945_33 := inBand 2000 10000
theorem rule_b3804afb5945_33 (fen : Nat) :
    check_b3804afb5945_33 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_b3804afb5945_33 1999, check_b3804afb5945_33 2000, check_b3804afb5945_33 10000, check_b3804afb5945_33 10001) =
    (false, true, true, false) := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文
第三十四条　违反本条例规定，将其他垃圾投放到畜禽粪污集中收集点或者随意倾倒、堆放、丢弃、遗撒畜禽粪污影响村容村貌的，由乡（镇）人民政府责令清除，并处一百元以上二百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_b3804afb5945_34 := inBand 10000 20000
theorem rule_b3804afb5945_34 (fen : Nat) :
    check_b3804afb5945_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b3804afb5945_34 9999, check_b3804afb5945_34 10000, check_b3804afb5945_34 20000, check_b3804afb5945_34 20001) =
    (false, true, true, false) := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文
第三十五条　违反本条例规定，随处张贴和喷涂广告的，由乡（镇）人民政府责令清除，并处一百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b3804afb5945_35 := inBand 10000 50000
theorem rule_b3804afb5945_35 (fen : Nat) :
    check_b3804afb5945_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b3804afb5945_35 9999, check_b3804afb5945_35 10000, check_b3804afb5945_35 50000, check_b3804afb5945_35 50001) =
    (false, true, true, false) := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文
第三十六条　违反本条例规定，侵占、损毁公共绿地、广场、道路及其配套设施的，由乡（镇）人民政府责令停止侵害、恢复原状，可以并处一百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b3804afb5945_36 := inBand 10000 50000
theorem rule_b3804afb5945_36 (fen : Nat) :
    check_b3804afb5945_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b3804afb5945_36 9999, check_b3804afb5945_36 10000, check_b3804afb5945_36 50000, check_b3804afb5945_36 50001) =
    (false, true, true, false) := by decide

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文
第四十二条　违反本条例规定，有下列情形之一的，由相关部门予以纠正、通报批评，并对负有直接责任的主管人员和其他有关人员依据有关规定予以处理：
（一）将职责范围内的事项转交给居（村）民委员会承担或者直接给居（村）民委员会安排工作任务的；
（二）将依法需要居（村）民委员会协助的工作事项转交居（村）民委员会但未提供相应的经费和必要工作条件的。
任一情形 · 「违反本条例规定，有下列情形之一的，由相关部门予以纠正、通报批评，并对负有直接责任的主管人员和其他有关人员依据有关规定予以处理：」
-/
def check_81363e7a7b78_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_81363e7a7b78_42 (x1 x2 : Bool) :
    check_81363e7a7b78_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_81363e7a7b78_42]
example : (check_81363e7a7b78_42 false false, check_81363e7a7b78_42 false true, check_81363e7a7b78_42 true false) =
    (false, true, true) := by decide

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文
第四十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_81363e7a7b78_44 := reached 20240501
theorem rule_81363e7a7b78_44 (d : Nat) (h : check_81363e7a7b78_44 d) (later : Nat) (le : d ≤ later) :
    check_81363e7a7b78_44 later := reached_later h le
example : ¬ check_81363e7a7b78_44 20240430 ∧ check_81363e7a7b78_44 20240501 := by
  unfold check_81363e7a7b78_44 reached
  decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第三十条　供热经营企业不得有下列行为：
（一）擅自转让、出租供热经营项目；
（二）擅自将运行的主要供热设施变卖；
（三）擅自停业、歇业、弃管；
（四）擅自推迟供热、提前停热、中途停热；
（五）擅自转让、移交、接管供热设施、供热区域；
（六）法律、法规禁止的其他行为。
禁止行为 · 「供热经营企业不得有下列行为：」
-/
def check_8899824e13c3_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8899824e13c3_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8899824e13c3_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8899824e13c3_30, and_assoc]
example : (check_8899824e13c3_30 false false false false false false, check_8899824e13c3_30 false false false false false true, check_8899824e13c3_30 true false false false false false) =
    (false, true, true) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第四十条　热用户可以申请停止或者恢复用热。热用户应当在每年九月三十日前到供热经营企业办理停止或者恢复整个供热期用热的手续。
有下列情形之一的,热用户不得申请停止用热：
（一）非分户控制的；
（二）新建建筑供热设施保修期内的首个供热期；
（三）其他可能危害公共设施运行安全的情形。
任一情形 · 「有下列情形之一的,热用户不得申请停止用热：」
-/
def check_8899824e13c3_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8899824e13c3_40 (x1 x2 x3 : Bool) :
    check_8899824e13c3_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8899824e13c3_40, and_assoc]
example : (check_8899824e13c3_40 false false false, check_8899824e13c3_40 false false true, check_8899824e13c3_40 true false false) =
    (false, true, true) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第五十三条　供热经营企业有下列情形之一，市城市供热主管部门应当实施应急接管：
（一）供热设施存在重大安全隐患，经有关部门催告，拒不消除的；
（二）供热设施发生重大故障或者事故，无法在规定期限内恢复供热的；
（三）擅自停业或者歇业的；
（四）无故中断供热持续四十八小时，或者缩短供热运行期的；
（五）热用户投诉量大，反映问题集中且属实，不能保证安全、稳定、连续供热的；
（六）资金、设备、技术力量等存在严重不足，影响供热秩序正常进行，对民生、社会造成重大影响，经有关部门催告拒不消除的；
（七）供热企业申请被接管的；
（八）其他严重影响供热公共利益的。
任一情形 · 「供热经营企业有下列情形之一，市城市供热主管部门应当实施应急接管：」
-/
def check_8899824e13c3_53 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8899824e13c3_53 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8899824e13c3_53 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8899824e13c3_53, and_assoc]
example : (check_8899824e13c3_53 false false false false false false false false, check_8899824e13c3_53 false false false false false false false true, check_8899824e13c3_53 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第六十一条　违反本条例规定，建设单位未按照市城市供热主管部门确定的供热方案、管网布局配套建设供热设施的，由市城市供热主管部门给予警告，责令限期改正;逾期未改正的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_8899824e13c3_61 := inBand 3000000 10000000
theorem rule_8899824e13c3_61 (fen : Nat) :
    check_8899824e13c3_61 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_8899824e13c3_61 2999999, check_8899824e13c3_61 3000000, check_8899824e13c3_61 10000000, check_8899824e13c3_61 10000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第六十三条　违反本条例规定，供热经营企业擅自变更城市供热专项规划确定的供热区域和供热方式的，由市城市供热主管部门责令改正，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8899824e13c3_63 := inBand 1000000 3000000
theorem rule_8899824e13c3_63 (fen : Nat) :
    check_8899824e13c3_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8899824e13c3_63 999999, check_8899824e13c3_63 1000000, check_8899824e13c3_63 3000000, check_8899824e13c3_63 3000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第六十四条　违反本条例规定，供热经营企业未按照有关规定配套建设调峰锅炉的，由市城市供热主管部门责令按规定建设，并处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_8899824e13c3_64 := inBand 3000000 5000000
theorem rule_8899824e13c3_64 (fen : Nat) :
    check_8899824e13c3_64 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_8899824e13c3_64 2999999, check_8899824e13c3_64 3000000, check_8899824e13c3_64 5000000, check_8899824e13c3_64 5000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第六十六条　违反本条例规定，未取得供热经营许可证擅自经营供热的，由市城市供热主管部门责令停止经营，并处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_8899824e13c3_66 := inBand 300000 1000000
theorem rule_8899824e13c3_66 (fen : Nat) :
    check_8899824e13c3_66 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_8899824e13c3_66 299999, check_8899824e13c3_66 300000, check_8899824e13c3_66 1000000, check_8899824e13c3_66 1000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第六十七条　热用户有下列行为之一的，由市城市供热主管部门予以警告，并责令限期改正，逾期未改正的，处五百元以上三千元以下罚款：
（一）擅自改动室内供热设施影响供热质量的；
（二）擅自安装循环泵；
（三）擅自开启、调节、移动、拆除供热阀门及计量器具等；
（四）擅自排放供热设施内的热水；
（五）擅自扩大供热面积。
任一情形 · 「热用户有下列行为之一的，由市城市供热主管部门予以警告，并责令限期改正，逾期未改正的，处五百元以上三千元以下罚款：」
-/
def check_8899824e13c3_67 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8899824e13c3_67 (x1 x2 x3 x4 x5 : Bool) :
    check_8899824e13c3_67 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8899824e13c3_67, and_assoc]
example : (check_8899824e13c3_67 false false false false false, check_8899824e13c3_67 false false false false true, check_8899824e13c3_67 true false false false false) =
    (false, true, true) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第六十八条　违反本条例规定，故意损坏、擅自拆除、移动、占压供热管道、管道支架、井盖、阀门、仪表及其他设备、供热设施安全警示标志的，由市城市供热主管部门责令限期改正;逾期未改正的，处以一千元以上五千元以下的罚款;造成经济损失的，应当依法赔偿。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8899824e13c3_68 := inBand 100000 500000
theorem rule_8899824e13c3_68 (fen : Nat) :
    check_8899824e13c3_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8899824e13c3_68 99999, check_8899824e13c3_68 100000, check_8899824e13c3_68 500000, check_8899824e13c3_68 500001) =
    (false, true, true, false) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第六十九条　违反本条例规定，在供热设施安全保护范围内有下列行为之一的，由市城市供热主管部门责令停止危害行为，未造成供热设施损坏但拒不停止危害行为的，可处一千元以上两千元以下罚款；造成供热设施损坏的，除责令赔偿外，可处两千元以上三万元以下罚款：
（一）在规定的供热设施安全间距范围内，擅自修建建（构）筑物或从事挖掘、打桩、爆破等活动；
（二）向供热阀门井、管、沟排放污水或倾倒垃圾、残液；
（三）其他影响城市供热设施安全的行为。
罚款区间 · 「一千元以上两千元以下罚款」
-/
def check_8899824e13c3_69 := inBand 100000 200000
theorem rule_8899824e13c3_69 (fen : Nat) :
    check_8899824e13c3_69 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_8899824e13c3_69 99999, check_8899824e13c3_69 100000, check_8899824e13c3_69 200000, check_8899824e13c3_69 200001) =
    (false, true, true, false) := by decide

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文
第二十三条　擅自改变建筑外立面原有的主体色调、造型和设计风格，影响整体外观的，由市城市市容行政主管部门责令限期改正；逾期不改正的，处以一千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6e7b49deac7d_23 := inBand 100000 1000000
theorem rule_6e7b49deac7d_23 (fen : Nat) :
    check_6e7b49deac7d_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6e7b49deac7d_23 99999, check_6e7b49deac7d_23 100000, check_6e7b49deac7d_23 1000000, check_6e7b49deac7d_23 1000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文
第二十五条　违反本条例规定，建筑外立面维护管理责任人未及时对建筑外立面的破损、松动、脱落、锈蚀、变色、污浊进行修复、清洗、粉刷的，由市城市市容行政主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6e7b49deac7d_25 := inBand 1000000 3000000
theorem rule_6e7b49deac7d_25 (fen : Nat) :
    check_6e7b49deac7d_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6e7b49deac7d_25 999999, check_6e7b49deac7d_25 1000000, check_6e7b49deac7d_25 3000000, check_6e7b49deac7d_25 3000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文
第二十七条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_6e7b49deac7d_27 := reached 20230801
theorem rule_6e7b49deac7d_27 (d : Nat) (h : check_6e7b49deac7d_27 d) (later : Nat) (le : d ≤ later) :
    check_6e7b49deac7d_27 later := reached_later h le
example : ¬ check_6e7b49deac7d_27 20230731 ∧ check_6e7b49deac7d_27 20230801 := by
  unfold check_6e7b49deac7d_27 reached
  decide

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文
第二十八条　违反本条例规定，未在指定的地点分类投放生活垃圾的，由市、县（区）人民政府环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_1b2583f55ed4_28 := inBand 5000000 50000000
theorem rule_1b2583f55ed4_28 (fen : Nat) :
    check_1b2583f55ed4_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1b2583f55ed4_28 4999999, check_1b2583f55ed4_28 5000000, check_1b2583f55ed4_28 50000000, check_1b2583f55ed4_28 50000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第十四条　工程建设项目的附属绿化工程应当与主体工程同时规划和设计，并在主体工程投入使用后的次年六月底前完成。
绿化工程完成后，建设单位应当及时组织设计、施工和监理单位进行验收。建设单位应当在竣工验收合格之日起十五个工作日内，将竣工验收资料报送城市绿化行政主管部门备案。
工作日数余量 · 「十五个工作日内」
-/
def check_d5bbabc1c327_14 := remaining .workday 15
theorem rule_d5bbabc1c327_14 (used : Nat) :
    (∃ r : Int, check_d5bbabc1c327_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_d5bbabc1c327_14 .workday 14, check_d5bbabc1c327_14 .workday 15, check_d5bbabc1c327_14 .workday 16, check_d5bbabc1c327_14 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第二十九条　严禁任何单位和个人擅自砍伐、更新城市树木。有下列情形之一的，树木所有人或者管理人应当报城市绿化行政主管部门批准，并按照国家、省有关规定补植树木或者采取其他补救措施：
（一）树龄已达到更新期或自然枯死的；
（二）有严重病虫害或损伤严重无法挽救的；
（三）严重枯朽或倾斜，妨碍交通或危及人身、建筑物和其他设施安全的；
（四）因其他自然原因需要砍伐或更新的。
任一情形 · 「有下列情形之一的，树木所有人或者管理人应当报城市绿化行政主管部门批准，并按照国家、省有关规定补植树木或者采取其他补救措施：」
-/
def check_d5bbabc1c327_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d5bbabc1c327_29 (x1 x2 x3 x4 : Bool) :
    check_d5bbabc1c327_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d5bbabc1c327_29, and_assoc]
example : (check_d5bbabc1c327_29 false false false false, check_d5bbabc1c327_29 false false false true, check_d5bbabc1c327_29 true false false false) =
    (false, true, true) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第三十条　禁止下列损坏城市树木、绿地和绿化设施的行为：
（一）捆绑树木、攀折花木、采摘花草、践踏草坪或者放养禽畜、遛放宠物；
（二）向绿地或者树池内堆放垃圾、倾倒渣土或者其他废弃物；
（三）在树木和绿化设施上涂、写、刻、钉、画、贴和悬挂、拴系广告条幅、旗帜等物品或者宰杀、拴系牲畜；
（四）向绿地或树池内喷洒、排放或倾倒污水、热水、有毒有害物质毁坏树木、污染绿地；
（五）以采石、挖沙、取土等方式损毁绿地或者耕种、硬化、圈占绿地；
（六）在绿地内焚香烧纸、燃点明火、停放车辆；
（七）损坏树木支架、边石、围栏、花坛等绿化设施；
（八）以树承重、就树搭建、剥损树皮、挖掘树根等毁树行为；
（九）其他损害树木、绿地或者绿化设施的行为。
禁止行为 · 「禁止下列损坏城市树木、绿地和绿化设施的行为：」
-/
def check_d5bbabc1c327_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d5bbabc1c327_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d5bbabc1c327_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d5bbabc1c327_30, and_assoc]
example : (check_d5bbabc1c327_30 false false false false false false false false false, check_d5bbabc1c327_30 false false false false false false false false true, check_d5bbabc1c327_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第三十四条　违反本条例第十四条第一款规定，未按规定时限完成配套绿化工程的，由城市绿化行政主管部门责令限期改正，并对建设单位处以所缺绿地面积每平方米五百元罚款。
违反本条例第十四条第二款规定，建设单位在验收合格后十五个工作日内，未将竣工验收资料报送城市绿化行政主管部门备案的，由城市绿化行政主管部门责令改正；逾期不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_d5bbabc1c327_34 := inBand 200000 1000000
theorem rule_d5bbabc1c327_34 (fen : Nat) :
    check_d5bbabc1c327_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d5bbabc1c327_34 199999, check_d5bbabc1c327_34 200000, check_d5bbabc1c327_34 1000000, check_d5bbabc1c327_34 1000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第三十五条　违反本条例第二十二条规定，擅自砍伐、迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的，由城市绿化行政主管部门责令停止违法行为，并视情节处以每株五万元以上二十万元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_d5bbabc1c327_35 := inBand 5000000 20000000
theorem rule_d5bbabc1c327_35 (fen : Nat) :
    check_d5bbabc1c327_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d5bbabc1c327_35 4999999, check_d5bbabc1c327_35 5000000, check_d5bbabc1c327_35 20000000, check_d5bbabc1c327_35 20000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第三十六条　违反本条例第二十三条第二款规定，绿化管理责任单位未履行绿化养护职责的，由城市绿化行政主管部门责令限期改正，并处以二百元以上一千元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d5bbabc1c327_36 := inBand 20000 100000
theorem rule_d5bbabc1c327_36 (fen : Nat) :
    check_d5bbabc1c327_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d5bbabc1c327_36 19999, check_d5bbabc1c327_36 20000, check_d5bbabc1c327_36 100000, check_d5bbabc1c327_36 100001) =
    (false, true, true, false) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第三十八条　违反本条例第二十五条规定，商业服务摊点不服从管理单位管理的，由城市绿化行政主管部门给予警告，可处以二百元以上一千元以下罚款；情节严重的，可以提请市场监督管理部门吊销其营业执照。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d5bbabc1c327_38 := inBand 20000 100000
theorem rule_d5bbabc1c327_38 (fen : Nat) :
    check_d5bbabc1c327_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d5bbabc1c327_38 19999, check_d5bbabc1c327_38 20000, check_d5bbabc1c327_38 100000, check_d5bbabc1c327_38 100001) =
    (false, true, true, false) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第四十条　违反本条例第三十条规定的，由城市绿化行政主管部门责令停止违法行为，按以下规定处罚；造成损失的，应当承担赔偿责任：
（一）违反第一项至第三项规定的，处以五十元以上二百元以下罚款；
（二）违反第四项规定的，处以五百元以上一千元以下罚款；
（三）违反第五项和第六项规定的，处以二百元以上二千元以下罚款；
（四）违反第七项和第八项规定的，恢复原状，并处以实际损失额二倍以上五倍以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d5bbabc1c327_40 := inBand 5000 20000
theorem rule_d5bbabc1c327_40 (fen : Nat) :
    check_d5bbabc1c327_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d5bbabc1c327_40 4999, check_d5bbabc1c327_40 5000, check_d5bbabc1c327_40 20000, check_d5bbabc1c327_40 20001) =
    (false, true, true, false) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第四十一条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_d5bbabc1c327_41 := reached 20230801
theorem rule_d5bbabc1c327_41 (d : Nat) (h : check_d5bbabc1c327_41 d) (later : Nat) (le : d ≤ later) :
    check_d5bbabc1c327_41 later := reached_later h le
example : ¬ check_d5bbabc1c327_41 20230731 ∧ check_d5bbabc1c327_41 20230801 := by
  unfold check_d5bbabc1c327_41 reached
  decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第十六条　在保护区、准保护区内禁止下列行为：
（一）建设化工、造纸、焦化、制药、制革、电镀、印染、炼油、冶金及其他严重污染水体的建设项目；
（二）增加排污量的改建项目；
（三）破坏水源涵养林、护岸林，毁林开荒，擅自采伐林木；
（四）严重影响水环境质量的其他行为。
禁止行为 · 「在保护区、准保护区内禁止下列行为：」
-/
def check_84ac870ae1df_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_84ac870ae1df_16 (x1 x2 x3 x4 : Bool) :
    check_84ac870ae1df_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_84ac870ae1df_16, and_assoc]
example : (check_84ac870ae1df_16 false false false false, check_84ac870ae1df_16 false false false true, check_84ac870ae1df_16 true false false false) =
    (false, true, true) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第二十条　在保护区内禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）放火烧荒、破坏植被。
禁止行为 · 「在保护区内禁止下列行为：」
-/
def check_84ac870ae1df_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_84ac870ae1df_20 (x1 x2 x3 : Bool) :
    check_84ac870ae1df_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_84ac870ae1df_20, and_assoc]
example : (check_84ac870ae1df_20 false false false, check_84ac870ae1df_20 false false true, check_84ac870ae1df_20 true false false) =
    (false, true, true) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第二十四条　在一级保护区内禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的永久或临时性建设项目；
（二）在水域中清洗车辆、容器等物品；
（三）旅游、游泳、垂钓、从事网箱养殖或者其他可能污染饮用水水体的活动。
禁止行为 · 「在一级保护区内禁止下列行为：」
-/
def check_84ac870ae1df_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_84ac870ae1df_24 (x1 x2 x3 : Bool) :
    check_84ac870ae1df_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_84ac870ae1df_24, and_assoc]
example : (check_84ac870ae1df_24 false false false, check_84ac870ae1df_24 false false true, check_84ac870ae1df_24 true false false) =
    (false, true, true) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第三十八条　违反本条例第十七条第一款规定，在保护区内建设畜禽养殖场、养殖小区的，由市、县人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_84ac870ae1df_38 := inBand 10000000 50000000
theorem rule_84ac870ae1df_38 (fen : Nat) :
    check_84ac870ae1df_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_84ac870ae1df_38 9999999, check_84ac870ae1df_38 10000000, check_84ac870ae1df_38 50000000, check_84ac870ae1df_38 50000001) =
    (false, true, true, false) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第三十九条　违反本条例第十七条第二款规定，在保护区内家庭养殖的畜禽，超过市人民政府规定的养殖种类或数量限定标准，或者在圈舍外养殖的，由市、县人民政府生态环境主管部门责令限期改正，并处以二百元以上五百元以下罚款；逾期未改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_84ac870ae1df_39 := inBand 20000 50000
theorem rule_84ac870ae1df_39 (fen : Nat) :
    check_84ac870ae1df_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_84ac870ae1df_39 19999, check_84ac870ae1df_39 20000, check_84ac870ae1df_39 50000, check_84ac870ae1df_39 50001) =
    (false, true, true, false) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第四十二条　违反本条例第二十条第一项规定，在保护区内设置排污口的，由市、县人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_84ac870ae1df_42 := inBand 10000000 50000000
theorem rule_84ac870ae1df_42 (fen : Nat) :
    check_84ac870ae1df_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_84ac870ae1df_42 9999999, check_84ac870ae1df_42 10000000, check_84ac870ae1df_42 50000000, check_84ac870ae1df_42 50000001) =
    (false, true, true, false) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第四十四条　违反本条例第二十四条第二、三款规定，在一级保护区内清洗汽车、容器等物品或者组织进行旅游、游泳、垂钓、网箱养殖等其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。
个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_84ac870ae1df_44 := inBand 2000000 10000000
theorem rule_84ac870ae1df_44 (fen : Nat) :
    check_84ac870ae1df_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_84ac870ae1df_44 1999999, check_84ac870ae1df_44 2000000, check_84ac870ae1df_44 10000000, check_84ac870ae1df_44 10000001) =
    (false, true, true, false) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第四十五条　违反本条例第二十五条第二款规定，侵占、损毁、涂改或者擅自移动保护区的地理界标、警示标志，以及隔离防护、视频监控设施的，由市、县、区人民政府水行政部门责令停止破坏，限期恢复原状或者赔偿损失，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_84ac870ae1df_45 := inBand 100000 500000
theorem rule_84ac870ae1df_45 (fen : Nat) :
    check_84ac870ae1df_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_84ac870ae1df_45 99999, check_84ac870ae1df_45 100000, check_84ac870ae1df_45 500000, check_84ac870ae1df_45 500001) =
    (false, true, true, false) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第四十七条　违反本条例规定，具有下列情形之一的，由市、县人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）在二级保护区内新建、改建、扩建排放污染物的建设项目；
（三）在准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量。
任一情形 · 「违反本条例规定，具有下列情形之一的，由市、县人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：」
-/
def check_84ac870ae1df_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_84ac870ae1df_47 (x1 x2 x3 : Bool) :
    check_84ac870ae1df_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_84ac870ae1df_47, and_assoc]
example : (check_84ac870ae1df_47 false false false, check_84ac870ae1df_47 false false true, check_84ac870ae1df_47 true false false) =
    (false, true, true) := by decide

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文
第三十九条　违反本条例第十八条第一项至四项规定的，由县（区）人民政府农业主管部门责令停止侵占、毁坏行为，限期恢复原状，并处以一千元以上一万元以下罚款。
对可能导致土壤污染的违法行为，由生态环境主管部门依据土壤污染防治的法律、法规进行处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_70e8aa592c56_39 := inBand 100000 1000000
theorem rule_70e8aa592c56_39 (fen : Nat) :
    check_70e8aa592c56_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_70e8aa592c56_39 99999, check_70e8aa592c56_39 100000, check_70e8aa592c56_39 1000000, check_70e8aa592c56_39 1000001) =
    (false, true, true, false) := by decide

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文
第四十条　违反本条例第十八条第五项规定的，由县（区）人民政府农业主管部门责令改正；拒不改正的，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_70e8aa592c56_40 := inBand 10000 50000
theorem rule_70e8aa592c56_40 (fen : Nat) :
    check_70e8aa592c56_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_70e8aa592c56_40 9999, check_70e8aa592c56_40 10000, check_70e8aa592c56_40 50000, check_70e8aa592c56_40 50001) =
    (false, true, true, false) := by decide

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文
第四十一条　违反本条例第十八条第六项规定的，由县（区）人民政府农业主管部门责令改正，并处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_70e8aa592c56_41 := inBand 100000 300000
theorem rule_70e8aa592c56_41 (fen : Nat) :
    check_70e8aa592c56_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_70e8aa592c56_41 99999, check_70e8aa592c56_41 100000, check_70e8aa592c56_41 300000, check_70e8aa592c56_41 300001) =
    (false, true, true, false) := by decide

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文
第四十四条　违反本条例第二十三条第一款、第二十四条规定的，由县（区）人民政府农业主管部门处以每亩一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_70e8aa592c56_44 := inBand 10000 50000
theorem rule_70e8aa592c56_44 (fen : Nat) :
    check_70e8aa592c56_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_70e8aa592c56_44 9999, check_70e8aa592c56_44 10000, check_70e8aa592c56_44 50000, check_70e8aa592c56_44 50001) =
    (false, true, true, false) := by decide

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文
第十四条　从事梅花鹿养殖，不得有下列行为：
（一）违反法律、行政法规和国家有关强制性标准、国务院农业农村主管部门的规定使用饲料、饲料添加剂、兽药；
（二）使用未经高温处理的餐馆、食堂的泔水饲喂梅花鹿；
（三）在垃圾场或者使用垃圾场中的物质饲养梅花鹿；
（四）随意弃置和处理病死梅花鹿；
（五）法律、行政法规和国务院农业农村主管部门规定的危害人和畜禽健康的其他行为。
禁止行为 · 「从事梅花鹿养殖，不得有下列行为：」
-/
def check_4376fc22870e_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4376fc22870e_14 (x1 x2 x3 x4 x5 : Bool) :
    check_4376fc22870e_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4376fc22870e_14, and_assoc]
example : (check_4376fc22870e_14 false false false false false, check_4376fc22870e_14 false false false false true, check_4376fc22870e_14 true false false false false) =
    (false, true, true) := by decide

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文
第三十三条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_4376fc22870e_33 := reached 20240801
theorem rule_4376fc22870e_33 (d : Nat) (h : check_4376fc22870e_33 d) (later : Nat) (le : d ≤ later) :
    check_4376fc22870e_33 later := reached_later h le
example : ¬ check_4376fc22870e_33 20240731 ∧ check_4376fc22870e_33 20240801 := by
  unfold check_4376fc22870e_33 reached
  decide

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文
第九条　在河道管理范围内，禁止下列行为：
（一）抛撒、堆放、倾倒、掩埋生活垃圾；
（二）弃置、堆放、倾倒矿渣、石渣、煤灰、泥土、砖石、瓦砾等工业和建筑垃圾；
（三）弃置、堆放农用塑料薄膜、农药包装废弃物以及柴草、农作物秸秆等农业生产垃圾；
（四）堆放、掩埋畜禽粪便或者弃置、掩埋动物尸体垃圾；
（五）法律、法规禁止的其他情形。
禁止行为 · 「在河道管理范围内，禁止下列行为：」
-/
def check_5e7102f40bf4_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5e7102f40bf4_9 (x1 x2 x3 x4 x5 : Bool) :
    check_5e7102f40bf4_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5e7102f40bf4_9, and_assoc]
example : (check_5e7102f40bf4_9 false false false false false, check_5e7102f40bf4_9 false false false false true, check_5e7102f40bf4_9 true false false false false) =
    (false, true, true) := by decide

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文
第十三条　市人民政府文化主管部门应当在本条例公布之日起三十日内，将煤矿文化遗产的名称、地理位置、保护责任人名称、保护责任等事项，书面通知与煤矿文化遗产保护工作有关的部门，以及煤矿文化遗产所在地的区人民政府，由其开展煤矿文化遗产相关的保护工作。
日数余量 · 「三十日内」
-/
def check_734a06b70d45_13 := remaining .day 30
theorem rule_734a06b70d45_13 (used : Nat) :
    (∃ r : Int, check_734a06b70d45_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_734a06b70d45_13 .day 29, check_734a06b70d45_13 .day 30, check_734a06b70d45_13 .day 31, check_734a06b70d45_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文
第三十六条　违反本条例规定，有下列行为之一的，由市人民政府文化主管部门责令改正；对煤矿文化遗产未造成破坏的，处以三百元以上一千元以下罚款；对煤矿文化遗产造成轻微破坏的，处以二千元以上一万元以下罚款；对煤矿文化遗产造成严重破坏的，处以三万元以上十五万元以下罚款：
（一）从事本条例第十四条所列活动的；
（二）擅自从事本条例第十五条所列活动的；
（三）擅自对煤矿文化遗产实施原址保护或者迁移异地保护的；
（四）擅自拆除煤矿文化遗产的；
（五）擅自在原址重建已全部毁坏的煤矿文化遗产的；
（六）擅自修缮煤矿文化遗产，明显改变煤矿文化遗产原状的；
（七）利用煤矿文化遗产，未按本条例第三十四条规定经过批准的。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_734a06b70d45_36 := inBand 30000 100000
theorem rule_734a06b70d45_36 (fen : Nat) :
    check_734a06b70d45_36 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_734a06b70d45_36 29999, check_734a06b70d45_36 30000, check_734a06b70d45_36 100000, check_734a06b70d45_36 100001) =
    (false, true, true, false) := by decide

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文
第三十七条　违反本条例第十九条规定，迁移煤矿文化遗产工程竣工后，建设单位未按规定申请验收的，由市人民政府文化主管部门责令限期改正；逾期未改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_734a06b70d45_37 := inBand 100000 500000
theorem rule_734a06b70d45_37 (fen : Nat) :
    check_734a06b70d45_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_734a06b70d45_37 99999, check_734a06b70d45_37 100000, check_734a06b70d45_37 500000, check_734a06b70d45_37 500001) =
    (false, true, true, false) := by decide

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文
第三十九条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_734a06b70d45_39 := reached 20180501
theorem rule_734a06b70d45_39 (d : Nat) (h : check_734a06b70d45_39 d) (later : Nat) (le : d ≤ later) :
    check_734a06b70d45_39 later := reached_later h le
example : ¬ check_734a06b70d45_39 20180430 ∧ check_734a06b70d45_39 20180501 := by
  unfold check_734a06b70d45_39 reached
  decide

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文
第十二条　电动车所有人、使用人应当遵守相关法律法规规定，保证电动车停放充电安全。
禁止下列行为：
（一）在公共建筑门厅、疏散走道、楼梯间、安全出口、消防通道等处停放电动车、存放电动车蓄电池或者为电动车、电动车蓄电池充电；
（二）在宿舍、公寓、养老院等居住场所内停放电动车、存放电动车蓄电池或者为电动车、电动车蓄电池充电；
（三）在未落实防火分隔、监护等防范措施的地下车库或者地下室、半地下室内停放电动车或者为电动车、电动车蓄电池充电；
（四）擅自外接电线为电动车充电；
（五）携带电动车或者电动车蓄电池进入电梯轿厢；
（六）其他违反消防安全规定的停放充电行为。
禁止行为 · 「禁止下列行为：」
-/
def check_cf05b6d92fd0_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cf05b6d92fd0_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cf05b6d92fd0_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cf05b6d92fd0_12, and_assoc]
example : (check_cf05b6d92fd0_12 false false false false false false, check_cf05b6d92fd0_12 false false false false false true, check_cf05b6d92fd0_12 true false false false false false) =
    (false, true, true) := by decide

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文
第十九条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_cf05b6d92fd0_19 := reached 20250101
theorem rule_cf05b6d92fd0_19 (d : Nat) (h : check_cf05b6d92fd0_19 d) (later : Nat) (le : d ≤ later) :
    check_cf05b6d92fd0_19 later := reached_later h le
example : ¬ check_cf05b6d92fd0_19 20241231 ∧ check_cf05b6d92fd0_19 20250101 := by
  unfold check_cf05b6d92fd0_19 reached
  decide

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文
第十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a357b84ef0d0_17 := reached 20240101
theorem rule_a357b84ef0d0_17 (d : Nat) (h : check_a357b84ef0d0_17 d) (later : Nat) (le : d ≤ later) :
    check_a357b84ef0d0_17 later := reached_later h le
example : ¬ check_a357b84ef0d0_17 20231231 ∧ check_a357b84ef0d0_17 20240101 := by
  unfold check_a357b84ef0d0_17 reached
  decide

end LocalLaw.Supplement
