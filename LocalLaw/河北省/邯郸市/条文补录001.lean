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

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第六条　任何单位和个人对违法养犬行为有权进行劝阻、举报和投诉。
公安部门应当公布受理举报、投诉的电话、信箱、电子邮箱，应当在接到举报、投诉后十个工作日内将处理情况告知举报人、投诉人，并为举报人、投诉人保密。
对举报属实的，公安部门可以给予适当奖励。
工作日数余量 · 「十个工作日内」
-/
def check_4695495632b4_6 := remaining .workday 10
theorem rule_4695495632b4_6 (used : Nat) :
    (∃ r : Int, check_4695495632b4_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4695495632b4_6 .workday 9, check_4695495632b4_6 .workday 10, check_4695495632b4_6 .workday 11, check_4695495632b4_6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第十二条　重点管理区的单位申请养犬登记的，应当符合下列条件：
（一）单位及其负责人具有合法身份；
（二）有看护财物、展览、表演等正当用途；
（三）有健全的养犬管理制度；
（四）有经过专业培训的犬只管理人员；
（五）有犬笼、犬舍、围墙等圈养设施。
全部条件 · 「重点管理区的单位申请养犬登记的，应当符合下列条件：」
-/
def check_4695495632b4_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_4695495632b4_12 (x1 x2 x3 x4 x5 : Bool) :
    check_4695495632b4_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_4695495632b4_12, and_assoc]
example : (check_4695495632b4_12 true true true true true, check_4695495632b4_12 true true true true false, check_4695495632b4_12 false true true true true) =
    (true, false, false) := by decide

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第十四条　市公安部门养犬管理机构应当在收到养犬登记申请之日起五个工作日内进行审查，作出是否准予登记的决定。符合条件的，应当予以登记，并发放养犬登记证和犬牌；不符合条件的，不予登记，并书面说明理由，告知申请人三日内将犬只自行处置或者送到犬只留滞场所。
养犬登记证、犬牌损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内申请换发、补发。
禁止伪造、变造、买卖和使用伪造、变造的犬只狂犬病免疫证明、养犬登记证及犬牌。
工作日数余量 · 「五个工作日内」
-/
def check_4695495632b4_14 := remaining .workday 5
theorem rule_4695495632b4_14 (used : Nat) :
    (∃ r : Int, check_4695495632b4_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4695495632b4_14 .workday 4, check_4695495632b4_14 .workday 5, check_4695495632b4_14 .workday 6, check_4695495632b4_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第十五条　养犬登记证有效期一年。有效期满后五日内，应当到公安部门养犬管理机构办理延续登记手续。
延续登记审查以下内容：
（一）养犬人是否仍具备养犬条件；
（二）所养犬只是否变更；
（三）所养犬只的免疫是否在有效期内；
（四）养犬人是否存在违反本条例规定的情况。
日数余量 · 「五日内」
-/
def check_4695495632b4_15 := remaining .day 5
theorem rule_4695495632b4_15 (used : Nat) :
    (∃ r : Int, check_4695495632b4_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4695495632b4_15 .day 4, check_4695495632b4_15 .day 5, check_4695495632b4_15 .day 6, check_4695495632b4_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第十六条　养犬人登记主要事项因故需要变更的，应当自变更事实发生之日起十五日内，持相关证明材料到公安部门养犬管理机构申请办理养犬登记变更手续。
犬死亡、养犬人放弃饲养或者犬失踪满一个月的，养犬人应当在七日内到公安部门养犬管理机构办理注销手续，同时交还有关证牌。
外地犬只进入重点管理区超过一个月不足三个月的，应当进行临时登记，满三个月的，应当办理养犬登记。
日数余量 · 「自变更事实发生之日起十五日内」
-/
def check_4695495632b4_16 := remaining .day 15
theorem rule_4695495632b4_16 (used : Nat) :
    (∃ r : Int, check_4695495632b4_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4695495632b4_16 .day 14, check_4695495632b4_16 .day 15, check_4695495632b4_16 .day 16, check_4695495632b4_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第二十八条　开设犬只销售、诊疗、培训、展览、表演和犬只服务等经营场所的，经营者应当自开展经营之日起十五日内向公安部门备案；举办犬只展览、表演等活动的，组织者应当在活动举行七日前向公安部门备案。
日数余量 · 「自开展经营之日起十五日内」
-/
def check_4695495632b4_28 := remaining .day 15
theorem rule_4695495632b4_28 (used : Nat) :
    (∃ r : Int, check_4695495632b4_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4695495632b4_28 .day 14, check_4695495632b4_28 .day 15, check_4695495632b4_28 .day 16, check_4695495632b4_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第三十六条　养犬人有下列行为之一的，由公安部门按以下规定予以处罚：
（一）在重点管理区内饲养、销售、繁殖大型犬或烈性犬，或者在一般管理区内未对大型犬或烈性犬实行圈养的，没收犬只，对单位并处每只犬五千元罚款，对个人并处每只犬二千元罚款。
（二）在重点管理区内违反每户限养一只犬规定的，没收超养犬只，每超养一只处五百元以上二千元以下罚款。
（三）在重点管理区内所养犬只未经登记的，暂扣犬只，责令三日内办理登记，逾期未申请办理登记或者申请不予批准的，没收犬只，可以对单位处每只犬一千元以上三千元以下罚款，对个人处每只犬五百元以上二千元以下罚款。
（四）未办理犬只延续登记继续养犬的，责令限期改正，逾期不改正的，视为无证养犬，吊销养犬登记证，收回犬牌，并可按本条第（三）项规定予以处罚。
（五）虐待犬只的，可以没收犬只，吊销养犬登记证，收回犬牌。
（六）养犬人携犬只进入犬只禁入区域的，责令改正，拒不改正的，强制带离犬只，并处五十元以上二百元以下罚款。
（七）违反本条例第二十四条规定，未在规定时间内送伤人犬只到留滞场所的，责令改正；拒不改正的，将伤人犬只强制送到留滞场所，并处一千元以上二千元以下罚款。
（八）违反本条例第二十七条第一款第（一）项、第（九）项和第二款规定的，责令限期改正，逾期不改正的，可以对单位处二千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款。
（九）违反本条例第二十七条第一款第（二）项、第（四）项、第（六）项、第（七）项、第（八）项规定的，责令立即改正，拒不改正的，暂扣犬只，可以对单位处一千元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
（十）违反本条例第二十八条规定，开设相关经营场所或者从事相关活动未备案的，予以警告，责令限期改正，可以处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_4695495632b4_36 := inBand 100000 300000
theorem rule_4695495632b4_36 (fen : Nat) :
    check_4695495632b4_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_4695495632b4_36 99999, check_4695495632b4_36 100000, check_4695495632b4_36 300000, check_4695495632b4_36 300001) =
    (false, true, true, false) := by decide

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第三十九条　违反本条例第二十三条规定，随意抛弃犬只尸体的，由城市管理部门责令改正，处五百元以上一千元以下罚款。
违反本条例第二十七条第一款第（三）项规定，对犬只的粪便未及时清理的，由城市管理部门责令改正，并可以处五十元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_4695495632b4_39 := inBand 50000 100000
theorem rule_4695495632b4_39 (fen : Nat) :
    check_4695495632b4_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_4695495632b4_39 49999, check_4695495632b4_39 50000, check_4695495632b4_39 100000, check_4695495632b4_39 100001) =
    (false, true, true, false) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第十一条　申报市级历史文化名镇、名村，应当具备下列条件：
（一）存有一定数量的不可移动文物、历史建筑、非物质文化遗产，或者与重要历史事件、历史名人相关联；
（二）传统风貌建筑相对集中，基本反映冀南地区建筑的文化特色、民族特色；
（三）基本保留着传统格局和历史风貌。
全部条件 · 「申报市级历史文化名镇、名村，应当具备下列条件：」
-/
def check_35a9ae37604f_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_35a9ae37604f_11 (x1 x2 x3 : Bool) :
    check_35a9ae37604f_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_35a9ae37604f_11, and_assoc]
example : (check_35a9ae37604f_11 true true true, check_35a9ae37604f_11 true true false, check_35a9ae37604f_11 false true true) =
    (true, false, false) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第十三条　申报市级传统村落，应当具备下列条件：
（一）历史建筑等集中分布或者总量达到一定规模，体现一定历史时期的传统风貌；
（二）村落选址具有传统特色和地方代表性，村落格局鲜明并且保存良好，体现有代表性的传统文化、传统生产和生活方式；
（三）拥有比较丰富的非物质文化遗产资源，民族或者地域特色鲜明，传承情况良好。
全部条件 · 「申报市级传统村落，应当具备下列条件：」
-/
def check_35a9ae37604f_13 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_35a9ae37604f_13 (x1 x2 x3 : Bool) :
    check_35a9ae37604f_13 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_35a9ae37604f_13, and_assoc]
example : (check_35a9ae37604f_13 true true true, check_35a9ae37604f_13 true true false, check_35a9ae37604f_13 false true true) =
    (true, false, false) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第二十一条　经依法批准的专项保护规划不得擅自修改。有下列情形之一确需修改的，应当由专项保护规划的组织编制机关按照原批准程序报送审批后进行修改：
（一）新发现重要历史文化遗存，或者重要历史文化遗存与环境发生重大变化，经评估需要修改的；
（二）因行政区划调整需要修改的；
（三）因国务院批准重大建设工程需要修改的；
（四）保护规划经实施发现重大疏漏或者无法达到保护效果，经评估需要修改的；
（五）其他依法需要修改的情形。
任一情形 · 「有下列情形之一确需修改的，应当由专项保护规划的组织编制机关按照原批准程序报送审批后进行修改：」
-/
def check_35a9ae37604f_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_35a9ae37604f_21 (x1 x2 x3 x4 x5 : Bool) :
    check_35a9ae37604f_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_35a9ae37604f_21, and_assoc]
example : (check_35a9ae37604f_21 false false false false false, check_35a9ae37604f_21 false false false false true, check_35a9ae37604f_21 true false false false false) =
    (false, true, true) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第四十二条　在市级历史文化名镇、名村和传统村落内，违反本条例第二十四条第三款之规定，擅自设置、移动、遮挡、涂改或者损毁标志牌的，由县级人民政府指定的部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_35a9ae37604f_42 := inBand 1000000 5000000
theorem rule_35a9ae37604f_42 (fen : Nat) :
    check_35a9ae37604f_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_35a9ae37604f_42 999999, check_35a9ae37604f_42 1000000, check_35a9ae37604f_42 5000000, check_35a9ae37604f_42 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第四十三条　在市级历史文化名镇、名村和传统村落内，违反本条例第二十六条第（一）项、第（二）项、第（三）项规定的，由县级人民政府指定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五十万元以上一百万元以下罚款，对个人并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
在市级历史文化名镇、名村和传统村落内，违反本条例第二十六条第（四）项、第（五）项、第（六）项、第（七）项规定的，由县级人民政府指定的部门责令其停止违法行为、限期改正；逾期不改正的，处五千元以上一万元以下罚款；有违法所得的，处违法所得一倍以上三倍以下但最高不超过三万元的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_35a9ae37604f_43 := inBand 50000000 100000000
theorem rule_35a9ae37604f_43 (fen : Nat) :
    check_35a9ae37604f_43 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_35a9ae37604f_43 49999999, check_35a9ae37604f_43 50000000, check_35a9ae37604f_43 100000000, check_35a9ae37604f_43 100000001) =
    (false, true, true, false) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第四十四条　在市级历史文化名镇、名村和传统村落内，违反本条例第二十七条规定，未经依法批准从事第（一）项、第（二）项、第（三）项活动的，由县级人民政府指定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_35a9ae37604f_44 := inBand 5000000 10000000
theorem rule_35a9ae37604f_44 (fen : Nat) :
    check_35a9ae37604f_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_35a9ae37604f_44 4999999, check_35a9ae37604f_44 5000000, check_35a9ae37604f_44 10000000, check_35a9ae37604f_44 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第四十五条　在市级历史文化名镇、名村和传统村落内，违反本条例第二十八条第四款之规定，未经依法批准，擅自拆除历史建筑以外的建筑物、构筑物或者其他设施，或者虽经依法批准，但在拆除活动中对传统格局、历史风貌或者历史建筑构成破坏性影响的，由县级人民政府指定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_35a9ae37604f_45 := inBand 5000000 10000000
theorem rule_35a9ae37604f_45 (fen : Nat) :
    check_35a9ae37604f_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_35a9ae37604f_45 4999999, check_35a9ae37604f_45 5000000, check_35a9ae37604f_45 10000000, check_35a9ae37604f_45 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第四十六条　在市级历史文化名镇、名村和传统村落内，违反本条例第三十二条第一款之规定，损坏或者擅自迁移、拆除历史建筑的，由县级人民政府指定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_35a9ae37604f_46 := inBand 20000000 50000000
theorem rule_35a9ae37604f_46 (fen : Nat) :
    check_35a9ae37604f_46 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_35a9ae37604f_46 19999999, check_35a9ae37604f_46 20000000, check_35a9ae37604f_46 50000000, check_35a9ae37604f_46 50000001) =
    (false, true, true, false) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第四十九条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_35a9ae37604f_49 := reached 20231201
theorem rule_35a9ae37604f_49 (d : Nat) (h : check_35a9ae37604f_49 d) (later : Nat) (le : d ≤ later) :
    check_35a9ae37604f_49 later := reached_later h le
example : ¬ check_35a9ae37604f_49 20231130 ∧ check_35a9ae37604f_49 20231201 := by
  unfold check_35a9ae37604f_49 reached
  decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第四十七条　市司法行政机关认为政府规章送审稿有下列情形之一的，可以根据实际情况决定暂缓审查或者要求起草单位重新起草，并提出建议和时限要求：
（一）制定规章的基本条件尚不成熟或者发生重大变化的；
（二）有关机构或者部门对规章送审稿规定的主要制度存在较大争议，起草单位未与有关机构或者部门充分协商的；
（三）未按照本条例有关规定公开征求意见的；
（四）送审稿主要内容严重违法的。
任一情形 · 「市司法行政机关认为政府规章送审稿有下列情形之一的，可以根据实际情况决定暂缓审查或者要求起草单位重新起草，并提出建议和时限要求：」
-/
def check_578ea3df8164_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_578ea3df8164_47 (x1 x2 x3 x4 : Bool) :
    check_578ea3df8164_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_578ea3df8164_47, and_assoc]
example : (check_578ea3df8164_47 false false false false, check_578ea3df8164_47 false false false true, check_578ea3df8164_47 true false false false) =
    (false, true, true) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第五十七条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_578ea3df8164_57 := remaining .day 15
theorem rule_578ea3df8164_57 (used : Nat) :
    (∃ r : Int, check_578ea3df8164_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_578ea3df8164_57 .day 14, check_578ea3df8164_57 .day 15, check_578ea3df8164_57 .day 16, check_578ea3df8164_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第六十一条　报请批准的法规解释经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会予以公告。
市人民代表大会常务委员会应当在法规解释公布之日起十五日内，将公布的法规解释的公告及法规解释文本和有关材料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_578ea3df8164_61 := remaining .day 15
theorem rule_578ea3df8164_61 (used : Nat) :
    (∃ r : Int, check_578ea3df8164_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_578ea3df8164_61 .day 14, check_578ea3df8164_61 .day 15, check_578ea3df8164_61 .day 16, check_578ea3df8164_61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第六十三条　地方性法规明确由有关国家机关作出的配套的具体规定，应当在法规生效之日起一年内制定、公布，并在公布后的三十日内报常务委员会备案。地方性法规对配套的具体规定制定期限另有规定的，从其规定。
因特殊原因不能在规定期限内制定、公布的，应当向主任会议报告并说明情况。
日数余量 · 「三十日内」
-/
def check_578ea3df8164_63 := remaining .day 30
theorem rule_578ea3df8164_63 (used : Nat) :
    (∃ r : Int, check_578ea3df8164_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_578ea3df8164_63 .day 29, check_578ea3df8164_63 .day 30, check_578ea3df8164_63 .day 31, check_578ea3df8164_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第六十四条　地方性法规规定的有关主管部门应当在制定、修改的地方性法规实施满两年之日起九十日内，向常务委员会书面报告地方性法规的实施情况。
日数余量 · 「九十日内」
-/
def check_578ea3df8164_64 := remaining .day 90
theorem rule_578ea3df8164_64 (used : Nat) :
    (∃ r : Int, check_578ea3df8164_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_578ea3df8164_64 .day 89, check_578ea3df8164_64 .day 90, check_578ea3df8164_64 .day 91, check_578ea3df8164_64 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第六十五条　有下列情形之一的，应当进行地方性法规清理：
（一）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会明确要求进行法规清理的；
（二）全国人民代表大会及其常务委员会、国务院、省人民代表大会及其常务委员会制定、修改或者废止法律、行政法规、地方性法规，需要修改或者废止有关地方性法规的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应情形的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他原因需要进行清理的。
任一情形 · 「有下列情形之一的，应当进行地方性法规清理：」
-/
def check_578ea3df8164_65 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_578ea3df8164_65 (x1 x2 x3 x4 x5 : Bool) :
    check_578ea3df8164_65 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_578ea3df8164_65, and_assoc]
example : (check_578ea3df8164_65 false false false false false, check_578ea3df8164_65 false false false false true, check_578ea3df8164_65 true false false false false) =
    (false, true, true) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第二十一条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门提交下列材料，申请核发建设项目选址意见书:
（一）建设项目选址申请；
（二）批准类项目的项目建议书批准文件及项目可行性研究报告；
（三）核准类项目的建议书拟报批的项目申请报告或者项目可行性研究报告；
（四）现状地形图或者拟选用地布局图；
（五）法律、法规规定的其他材料。
县级以上城乡规划主管部门可以根据建设项目的性质、规模和规划要求，组织现场踏勘。
经审查符合要求的，应当自受理之日起二十个工作日内核发建设项目选址意见书；对不符合城乡规划的，不予核发建设项目选址意见书，并书面答复。
自建设项目选址意见书核发之日起一年内，建设项目未获得有关部门批准或者核准的，建设单位可以在期限届满三十日前申请延期。未申请延期或者申请延期未被批准的，建设项目选址意见书逾期自行失效。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_9bed9089730c_21 := remaining .workday 20
theorem rule_9bed9089730c_21 (used : Nat) :
    (∃ r : Int, check_9bed9089730c_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_9bed9089730c_21 .workday 19, check_9bed9089730c_21 .workday 20, check_9bed9089730c_21 .workday 21, check_9bed9089730c_21 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第二十五条　在城市、镇规划区内以划拨方式提供国有建设用地使用权的建设项目，在办理划拨土地批准手续前，建设单位应当向城乡规划主管部门提交下列材料，申请领取建设用地规划许可证:
（一）建设用地规划许可证申请；
（二）建设项目批准、核准或者备案文件；
（三）1:500或者1:1000现状地形图；
（四）建设项目选址意见书；
（五）法律、法规规定的其他材料。
城乡规划主管部门应当现场踏勘，核定建设用地位置和界限。对符合控制性详细规划的，自受理之日起二十个工作日内审查完毕，核发建设用地规划许可证，并提出规划条件。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_9bed9089730c_25 := remaining .workday 20
theorem rule_9bed9089730c_25 (used : Nat) :
    (∃ r : Int, check_9bed9089730c_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_9bed9089730c_25 .workday 19, check_9bed9089730c_25 .workday 20, check_9bed9089730c_25 .workday 21, check_9bed9089730c_25 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第二十六条　以出让方式提供国有建设用地使用权的，应当将规划条件作为国有建设用地使用权出让合同的组成部分，建设单位应当持下列材料向城乡规划主管部门申请领取建设用地规划许可证:
（一）建设用地规划许可证申请；
（二）建设项目批准、核准或者备案文件；
（三）国有建设用地使用权出让合同；
（四）1:500或者1:1000现状地形图；
（五）法律、法规规定的其他材料。
城乡规划主管部门经审查符合要求的，应当自受理之日起二十个工作日内核发建设用地规划许可证。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_9bed9089730c_26 := remaining .workday 20
theorem rule_9bed9089730c_26 (used : Nat) :
    (∃ r : Int, check_9bed9089730c_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_9bed9089730c_26 .workday 19, check_9bed9089730c_26 .workday 20, check_9bed9089730c_26 .workday 21, check_9bed9089730c_26 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第三十四条　建设单位或者个人申请领取建设工程规划许可证时，应当向城乡规划主管部门提交以下材料:
（一）建设工程规划许可证申请；
（二）使用土地的有关证明文件；
（三）建设工程设计方案；
（四）法律、法规规定的其他材料。
除前款规定的材料外，需要建设单位编制修建性详细规划的建设项目，应当提交修建性详细规划；属于原有建筑改建、扩建的建设项目，还应当提交建筑物的权属证明；使用拟选址用地，对城市安全、周边环境等可能造成不利影响的建设项目，还应当提交说明材料和技术依据；属于高层建筑的，还应当提交日照分析报告。
城乡规划主管部门应当对申报材料进行审查。经审查符合要求的，应当在二十个工作日内核发建设工程规划许可证。
建设单位在取得建设工程规划许可证之日起一年内未取得施工许可手续的，应当在限期届满三十日前申请延期。未申请延期或者申请延期未被批准的，其建设工程规划许可证逾期自行失效。
工作日数余量 · 「二十个工作日内」
-/
def check_9bed9089730c_34 := remaining .workday 20
theorem rule_9bed9089730c_34 (used : Nat) :
    (∃ r : Int, check_9bed9089730c_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_9bed9089730c_34 .workday 19, check_9bed9089730c_34 .workday 20, check_9bed9089730c_34 .workday 21, check_9bed9089730c_34 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第三十六条　在乡、村庄规划区内进行企业、乡村公共设施、公益事业、集中村民住宅建设等，应当向乡（镇）人民政府提出申请，并提交下列材料:
（一）乡村建设规划许可证申请；
（二）建设项目批准、核准或者备案文件；
（三）占用土地权属证件原件；
（四）建设项目用地预审意见；
（五）占用土地原权属村庄村民会议或者村民代表大会同意建设的意见；
（六）建设工程设计方案；
（七）法律、法规规定的其他材料。
乡（镇）人民政府自受理申请之日起十个工作日内提出初审意见，报市或者县（市）城乡规划主管部门审查。
市、县（市）城乡规划主管部门自收到初审意见之日起十五个工作日内，对符合城乡规划要求的核发乡村建设规划许可证。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_9bed9089730c_36 := remaining .workday 10
theorem rule_9bed9089730c_36 (used : Nat) :
    (∃ r : Int, check_9bed9089730c_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9bed9089730c_36 .workday 9, check_9bed9089730c_36 .workday 10, check_9bed9089730c_36 .workday 11, check_9bed9089730c_36 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第三十七条　在乡、村庄规划区内的集体土地上，申请新宅基地建设住宅的，在办理农用土地转用审批手续后，应当向乡（镇）人民政府提出申请，并提交下列材料:
（一）乡村建设规划许可证申请；
（二）申请人持本村村民身份证明和户口本；
（三）占用土地权属证件原件；
（四）村民委员会同意的意见等有关材料。
乡（镇）人民政府自受理申请之日起十个工作日内提出初审意见，报县（市）城乡规划主管部门审查。
县（市）城乡规划主管部门自收到初审意见之日起十五个工作日内，对符合城乡规划要求的核发乡村建设规划许可证。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_9bed9089730c_37 := remaining .workday 10
theorem rule_9bed9089730c_37 (used : Nat) :
    (∃ r : Int, check_9bed9089730c_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9bed9089730c_37 .workday 9, check_9bed9089730c_37 .workday 10, check_9bed9089730c_37 .workday 11, check_9bed9089730c_37 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第五十八条　建设单位应当按照规划条件进行建设，确需变更规划条件的，应当持建设项目批准、核准或者备案文件、使用土地的有关证明文件、建设用地规划许可证和现状地形图，向城乡规划主管部门提出书面申请。城乡规划主管部门应当在二十个工作日内作出书面决定。变更内容不符合控制性详细规划的，城乡规划主管部门不得批准。
工作日数余量 · 「二十个工作日内」
-/
def check_9bed9089730c_58 := remaining .workday 20
theorem rule_9bed9089730c_58 (used : Nat) :
    (∃ r : Int, check_9bed9089730c_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_9bed9089730c_58 .workday 19, check_9bed9089730c_58 .workday 20, check_9bed9089730c_58 .workday 21, check_9bed9089730c_58 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第七十八条　违反本条例第六十条第一款规定的，由市、县（市）城乡规划主管部门责令限期改正；逾期不改正的，对个人处二千元以上一万元以下的罚款，对单位处一万元以上十万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_9bed9089730c_78 := inBand 200000 1000000
theorem rule_9bed9089730c_78 (fen : Nat) :
    check_9bed9089730c_78 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9bed9089730c_78 199999, check_9bed9089730c_78 200000, check_9bed9089730c_78 1000000, check_9bed9089730c_78 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第七十九条　违反本条例第六十一条规定的，责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_9bed9089730c_79 := inBand 1000000 3000000
theorem rule_9bed9089730c_79 (fen : Nat) :
    check_9bed9089730c_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9bed9089730c_79 999999, check_9bed9089730c_79 1000000, check_9bed9089730c_79 3000000, check_9bed9089730c_79 3000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第八十条　建设单位违反本条例第六十六条规定的，责令限期改正；逾期不改正的，可处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_9bed9089730c_80 := inBand 500000 1000000
theorem rule_9bed9089730c_80 (fen : Nat) :
    check_9bed9089730c_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9bed9089730c_80 499999, check_9bed9089730c_80 500000, check_9bed9089730c_80 1000000, check_9bed9089730c_80 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第八十一条　建设单位未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收材料的，由市、县（市）城乡规划主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9bed9089730c_81 := inBand 1000000 5000000
theorem rule_9bed9089730c_81 (fen : Nat) :
    check_9bed9089730c_81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9bed9089730c_81 999999, check_9bed9089730c_81 1000000, check_9bed9089730c_81 5000000, check_9bed9089730c_81 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第二十一条　凡需使用城市供水的单位和个人，须在项目设计、施工前向城市供水企业提出用水计划。城市供水企业应当在十个工作日内做出书面答复。工程竣工后，须经城市供水企业验收合格，城市供水企业与用户签订供用水合同后方可正式供水。
工作日数余量 · 「十个工作日内」
-/
def check_fa176c358cbc_21 := remaining .workday 10
theorem rule_fa176c358cbc_21 (used : Nat) :
    (∃ r : Int, check_fa176c358cbc_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_fa176c358cbc_21 .workday 9, check_fa176c358cbc_21 .workday 10, check_fa176c358cbc_21 .workday 11, check_fa176c358cbc_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第三十一条　单位和个人发现城市公共供水设施损坏、漏水，立即通知城市公共供水企业，公共供水企业应当在接到报告后立即实施检查、抢修。
城市公共供水设施突发事故，需要紧急抢修的，城市公共供水企业可以先行抢修，任何单位和个人不得无理阻挠或者干扰；需要办理有关手续的，应在两个工作日内补办。
工作日数余量 · 「两个工作日内」
-/
def check_fa176c358cbc_31 := remaining .workday 2
theorem rule_fa176c358cbc_31 (used : Nat) :
    (∃ r : Int, check_fa176c358cbc_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_fa176c358cbc_31 .workday 1, check_fa176c358cbc_31 .workday 2, check_fa176c358cbc_31 .workday 3, check_fa176c358cbc_31 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第三十二条　城市供水企业有下列行为之一的，由城市供水行政主管部门责令限期改正，可并处罚款；对负有直接责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予行政处分：
（一）城市供水水质不符合国家规定的，可处三万元以上五万元以下罚款；
（二）城市供水水压不符合国家规定的，可处一万元以上三万元以下罚款；
（三）未按照规定对城市供水设施进行检修或者在城市供水设施发生故障后未及时组织抢修的，可处五千元以上二万元以下罚款；
（四）擅自停止供水或者未履行停水通知义务的，可处三千元以上一万元以下罚款。
有前款所列行为之一，给用户造成经济损失的，应当给予赔偿。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_fa176c358cbc_32 := inBand 3000000 5000000
theorem rule_fa176c358cbc_32 (fen : Nat) :
    check_fa176c358cbc_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_fa176c358cbc_32 2999999, check_fa176c358cbc_32 3000000, check_fa176c358cbc_32 5000000, check_fa176c358cbc_32 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第三十三条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令停止违法行为，没收违法所得，可并处罚款；对负有直接责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予行政处分：
（一）未按技术标准和规范进行城市供水工程设计、施工的，可处三万元以上十万元以下罚款；
（二）无资质或者超越资质等级，承担城市供水工程勘察、设计、施工、监理的，可处三万元以上五万元以下罚款；
（三）城市供水工程未经验收或者验收不合格即使用的，可处三千元以上二万元以下罚款；
（四）产生或者使用有毒、有害物质单位的生产用水管网系统与城市公共供水管网系统直接连接的，可处三万元以上五万元以下罚款；
（五）自建供水设施擅自向社会供水的，可处一万元以上三万元以下罚款；
（六）擅自将自建供水管网系统与公共供水管网系统连接的，可处一万元以上三万元以下罚款；
（七）擅自转供城市公共供水的，可处三千元以上一万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_fa176c358cbc_33 := inBand 3000000 10000000
theorem rule_fa176c358cbc_33 (fen : Nat) :
    check_fa176c358cbc_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_fa176c358cbc_33 2999999, check_fa176c358cbc_33 3000000, check_fa176c358cbc_33 10000000, check_fa176c358cbc_33 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第三十四条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令停止违法行为或者限期改正，可并处罚款；给城市供水企业或者用户造成损失的，应当给予赔偿：
（一）未按规定缴纳水费的，对居民可处二百元以下罚款，对单位可处一百元以上一千元以下罚款；
（二）在城市供水设施的安全保护范围内进行危害供水设施安全活动，损坏、擅自拆除、改装、迁移、占压、动用城市供水设施的，可处一千元以上五千元以下罚款；
（三）擅自改变用水性质的，可处一千元以上三千元以下罚款。
有前款第（一）项、第（二）项所列行为之一，情节严重的，经县级以上人民政府批准，可以暂停供水。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_fa176c358cbc_34 := inBand 10000 100000
theorem rule_fa176c358cbc_34 (fen : Nat) :
    check_fa176c358cbc_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_fa176c358cbc_34 9999, check_fa176c358cbc_34 10000, check_fa176c358cbc_34 100000, check_fa176c358cbc_34 100001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第三十五条　违反本条例规定，有下列行为之一的，除由城市供水企业按其管径的最大流量收取水费外，由城市供水行政主管部门责令限期改正，可并处罚款；情节严重的，经县级以上人民政府批准，可以暂停供水：
（一）盗用城市供水或者在供水管网上直接设泵抽水的，可处三千元以上五千元以下罚款；
（二）采取技术手段致使水表停滞、失灵或逆行的，可处五百元以上三千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_fa176c358cbc_35 := inBand 300000 500000
theorem rule_fa176c358cbc_35 (fen : Nat) :
    check_fa176c358cbc_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_fa176c358cbc_35 299999, check_fa176c358cbc_35 300000, check_fa176c358cbc_35 500000, check_fa176c358cbc_35 500001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第三十七条　二次供水单位有下列情形之一的，由城市供水行政主管部门和卫生行政部门根据各自职责责令其限期改正，可并处五百元以上三千元以下罚款：
（一）二次供水设施管理人员未经专业培训、健康检查和未持证上岗的；
（二）二次供水设施运行管理规章制度不健全的；
（三）未按规定进行水质检测或者不定期进行清洗消毒，造成水质污染的；
（四）擅自停止供水或者未履行停水通知义务的；
（五）二次供水设施发生故障后未及时组织抢修的。
任一情形 · 「二次供水单位有下列情形之一的，由城市供水行政主管部门和卫生行政部门根据各自职责责令其限期改正，可并处五百元以上三千元以下罚款：」
-/
def check_fa176c358cbc_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fa176c358cbc_37 (x1 x2 x3 x4 x5 : Bool) :
    check_fa176c358cbc_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fa176c358cbc_37, and_assoc]
example : (check_fa176c358cbc_37 false false false false false, check_fa176c358cbc_37 false false false false true, check_fa176c358cbc_37 true false false false false) =
    (false, true, true) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文
第七条　城市供热专项规划，由城市供热主管部门会同有关部门依据国土空间总体规划编制，经本级人民政府批准后实施。
新建、扩建、改建城市供热工程，应当符合城市供热专项规划，按工程建设项目审批程序报请批准后，方可建设。工程竣工验收合格之日起九十日内，应当向城建档案管理机构报送建设工程档案。
城市建设、更新和改造应当按照城市供热专项规划预留热源、热网、热力站等供热配套设施的建设用地和空间，任何单位和个人不得擅自占用或改变用途。
日数余量 · 「九十日内」
-/
def check_f0c5a083d1f8_7 := remaining .day 90
theorem rule_f0c5a083d1f8_7 (used : Nat) :
    (∃ r : Int, check_f0c5a083d1f8_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_f0c5a083d1f8_7 .day 89, check_f0c5a083d1f8_7 .day 90, check_f0c5a083d1f8_7 .day 91, check_f0c5a083d1f8_7 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文
第四十五条　违反本条例第三十七条第一款规定，与物业费、水电费等其他费用捆绑收取热费，因热用户不交物业费、水费等费用而拒收其热费和限制用热的，由城市供热主管部门给予警告，责令限期改正。逾期不改正的，处以三千元以上五千元以下的罚款。造成损失的，依法予以赔偿。
罚款区间 · 「三千元以上五千元以下的罚款」
-/
def check_f0c5a083d1f8_45 := inBand 300000 500000
theorem rule_f0c5a083d1f8_45 (fen : Nat) :
    check_f0c5a083d1f8_45 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_f0c5a083d1f8_45 299999, check_f0c5a083d1f8_45 300000, check_f0c5a083d1f8_45 500000, check_f0c5a083d1f8_45 500001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文
第四十六条　热源单位或供热单位违反本条例规定，有下列行为之一的，由县级以上人民政府城市供热主管部门责令限期改正；逾期不改正的，按以下规定予以处罚：
（一）擅自变更居民热用户供热起止时间，推迟供热、提前停热、中断供热的，处十万元以上五十万元以下的罚款；
（二）未经批准擅自停业的，处十万元以上五十万元以下的罚款；
（三）供热设备设施发生故障，未立即组织抢修恢复供热的，处一万元以上二万元以下的罚款；
（四）拒不履行检查、维修、保养和更新改造义务的，处两万元以上十万元以下的罚款；
（五）因部分热用户欠交热费，停止向相邻热用户供热或者降低供热标准的，处一万元以上三万元以下的罚款；
（六）未按规定退还热用户热费的，处一万元以上三万元以下的罚款。
违反本条第（一）项、第（二）项规定，情节严重的，由县级以上人民政府城市供热主管部门吊销供热经营许可证。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_f0c5a083d1f8_46 := inBand 1000000 2000000
theorem rule_f0c5a083d1f8_46 (fen : Nat) :
    check_f0c5a083d1f8_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_f0c5a083d1f8_46 999999, check_f0c5a083d1f8_46 1000000, check_f0c5a083d1f8_46 2000000, check_f0c5a083d1f8_46 2000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第十八条　运营企业应当具备下列条件：
（一）具有企业法人资格；
（二）具有良好的银行资信、财务状况及相应的偿债能力；
（三）具有符合要求的运营车辆或者相应的车辆购置资金；
（四）具有健全的客运服务、行车安全等方面的运营管理制度和安全监督管理机制；
（五）具有合理、可行的城市公共汽车客运经营方案；
（六）具有相应数量的技术、财务、经营等专业技术人员；
（七）法律、法规规定的其他条件。
全部条件 · 「运营企业应当具备下列条件：」
-/
def check_ff77a28c0f33_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_ff77a28c0f33_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ff77a28c0f33_18 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_ff77a28c0f33_18, and_assoc]
example : (check_ff77a28c0f33_18 true true true true true true true, check_ff77a28c0f33_18 true true true true true true false, check_ff77a28c0f33_18 false true true true true true true) =
    (true, false, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第二十八条　从事城市公共交通运营汽车客运服务的乘务员，应当具备下列条件：
（一）具有履行岗位职责的行为能力；
（二）身心健康，无可能危及运营安全的疾病或者病史；
（三）无危害公共安全、侵犯公民人身权利犯罪记录，无吸毒行为记录。
全部条件 · 「从事城市公共交通运营汽车客运服务的乘务员，应当具备下列条件：」
-/
def check_ff77a28c0f33_28 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_ff77a28c0f33_28 (x1 x2 x3 : Bool) :
    check_ff77a28c0f33_28 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_ff77a28c0f33_28, and_assoc]
example : (check_ff77a28c0f33_28 true true true, check_ff77a28c0f33_28 true true false, check_ff77a28c0f33_28 false true true) =
    (true, false, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第二十九条　从事城市公共汽车客运服务的驾驶员，除第二十八条规定外，还应当符合下列条件：
（一）取得与准驾车型相符的机动车驾驶证并且实习期满；
（二）最近连续三个记分周期内没有记满12分违规记录；
（三）无交通肇事犯罪、危险驾驶犯罪、酒后驾驶行为等不宜从事公共客运驾驶服务的记录。
全部条件 · 「从事城市公共汽车客运服务的驾驶员，除第二十八条规定外，还应当符合下列条件：」
-/
def check_ff77a28c0f33_29 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_ff77a28c0f33_29 (x1 x2 x3 : Bool) :
    check_ff77a28c0f33_29 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_ff77a28c0f33_29, and_assoc]
example : (check_ff77a28c0f33_29 true true true, check_ff77a28c0f33_29 true true false, check_ff77a28c0f33_29 false true true) =
    (true, false, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第四十九条　运营企业转让、出租或者变相转让、出租城市公共交通线路运营权的，由市、县级人民政府交通运输主管部门责令限期改正，并处一万元以上三万元以下罚款；情节严重的，依法取消相关线路的特许经营权。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ff77a28c0f33_49 := inBand 1000000 3000000
theorem rule_ff77a28c0f33_49 (fen : Nat) :
    check_ff77a28c0f33_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ff77a28c0f33_49 999999, check_ff77a28c0f33_49 1000000, check_ff77a28c0f33_49 3000000, check_ff77a28c0f33_49 3000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第五十条　未取得城市公共交通线路运营权而从事客运线路运营的，由市、县级人民政府交通运输主管部门责令停止运营，有违法所得的，没收违法所得，并对非法运营个人处一万元以上二万元以下罚款；对非法运营企业处二万元以上三万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_ff77a28c0f33_50 := inBand 1000000 2000000
theorem rule_ff77a28c0f33_50 (fen : Nat) :
    check_ff77a28c0f33_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_ff77a28c0f33_50 999999, check_ff77a28c0f33_50 1000000, check_ff77a28c0f33_50 2000000, check_ff77a28c0f33_50 2000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第五十二条　运营企业有下列行为之一的，由市、县级人民政府交通运输主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款：
（一）未定期对运营车辆及其安全设施设备进行检测、维护、更新的；
（二）未在运营车辆和场站醒目位置设置安全警示标志、安全疏散示意图和安全应急设备的；
（三）聘用不具备本条例第二十八条、第二十九条规定条件的人员担任驾驶员、乘务员的；
（四）未按照规定对相关从业人员进行培训的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_ff77a28c0f33_52 := inBand 500000 1000000
theorem rule_ff77a28c0f33_52 (fen : Nat) :
    check_ff77a28c0f33_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ff77a28c0f33_52 499999, check_ff77a28c0f33_52 500000, check_ff77a28c0f33_52 1000000, check_ff77a28c0f33_52 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第五十三条　运营企业有下列行为之一的，由市、县级人民政府交通运输主管部门责令限期改正，并处一千元以上三千元以下罚款；情节严重的，吊销相关线路的经营许可证。
（一）不按照确定的线路、站点、班次和时间经营的；
（二）不按照核准收费标准收费的；
（三）拒绝享受优惠或者免费乘车待遇的乘客乘车的。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_ff77a28c0f33_53 := inBand 100000 300000
theorem rule_ff77a28c0f33_53 (fen : Nat) :
    check_ff77a28c0f33_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_ff77a28c0f33_53 99999, check_ff77a28c0f33_53 100000, check_ff77a28c0f33_53 300000, check_ff77a28c0f33_53 300001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第五十四条　运营企业未制定应急方案，或者未定期组织演练的，由市、县级人民政府交通运输主管部门责令限期改正；逾期未改正的，处一万元以下罚款。
发生影响运营安全的突发事件时，运营企业未按照应急方案的规定采取应急处置措施，造成严重后果的，由市、县级人民政府交通运输主管部门处二万元以上三万元以下罚款。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_ff77a28c0f33_54 := inBand 2000000 3000000
theorem rule_ff77a28c0f33_54 (fen : Nat) :
    check_ff77a28c0f33_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_ff77a28c0f33_54 1999999, check_ff77a28c0f33_54 2000000, check_ff77a28c0f33_54 3000000, check_ff77a28c0f33_54 3000001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第五十六条　单位或者个人有危害城市公共汽车客运设施行为的，由市、县级人民政府交通运输主管部门责令限期改正，恢复原状，并对单位处二千以上五千元以下罚款，对个人处五百元以上一千元以下罚款。涉嫌犯罪的，依法移交司法机关追究刑事责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_ff77a28c0f33_56 := inBand 50000 100000
theorem rule_ff77a28c0f33_56 (fen : Nat) :
    check_ff77a28c0f33_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_ff77a28c0f33_56 49999, check_ff77a28c0f33_56 50000, check_ff77a28c0f33_56 100000, check_ff77a28c0f33_56 100001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第五十八条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_ff77a28c0f33_58 := reached 20190901
theorem rule_ff77a28c0f33_58 (d : Nat) (h : check_ff77a28c0f33_58 d) (later : Nat) (le : d ≤ later) :
    check_ff77a28c0f33_58 later := reached_later h le
example : ¬ check_ff77a28c0f33_58 20190831 ∧ check_ff77a28c0f33_58 20190901 := by
  unfold check_ff77a28c0f33_58 reached
  decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第二十三条　不得擅自在城市道路、公共场地堆放物料，搭建建筑物、构筑物或者其他设施。
确需临时堆放物料、搭建非永久性建筑物、构筑物或者其他设施的，必须征得城市管理行政主管部门同意后，按照有关规定办理审批手续。城市管理行政主管部门应当在五个工作日内书面作出同意或者不同意的决定。
工作日数余量 · 「五个工作日内」
-/
def check_2b7615f24642_23 := remaining .workday 5
theorem rule_2b7615f24642_23 (used : Nat) :
    (∃ r : Int, check_2b7615f24642_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2b7615f24642_23 .workday 4, check_2b7615f24642_23 .workday 5, check_2b7615f24642_23 .workday 6, check_2b7615f24642_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第三十二条　设置大型户外广告，应当向城市管理行政主管部门提出书面申请，并提供广告设置的位置、规格、色彩及效果图等资料。城市管理行政主管部门应当自接到申请之日起十个工作日内作出书面答复。经城市管理行政主管部门同意的，依照有关规定办理审批手续。大型户外广告的界定，由市人民政府依据国家城市容貌标准确定。
工作日数余量 · 「自接到申请之日起十个工作日内」
-/
def check_2b7615f24642_32 := remaining .workday 10
theorem rule_2b7615f24642_32 (used : Nat) :
    (∃ r : Int, check_2b7615f24642_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2b7615f24642_32 .workday 9, check_2b7615f24642_32 .workday 10, check_2b7615f24642_32 .workday 11, check_2b7615f24642_32 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第三十六条　市中心城区应严格控制设置广告牌、宣传牌、霓虹灯、灯箱、电子屏幕、画廊等户外广告。确需设置的，须按照城市人民政府规定的标准设置，并按规定缴纳城市空间资源占有使用费，所收款项用于公益性广告的设置。
广告牌、宣传牌、霓虹灯、灯箱、电子屏幕、画廊等户外广告的画面应显示完整。画面污损、字体残缺、灯光显示不完整的，业主单位应自接到通知之日起三日内进行修复。
依法设置的广告牌、宣传牌、霓虹灯、灯箱、电子屏幕、画廊等户外广告，因城市规划、建设以及社会公益事业发展，需要拆除的，应当予以拆除。
日数余量 · 「自接到通知之日起三日内」
-/
def check_2b7615f24642_36 := remaining .day 3
theorem rule_2b7615f24642_36 (used : Nat) :
    (∃ r : Int, check_2b7615f24642_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2b7615f24642_36 .day 2, check_2b7615f24642_36 .day 3, check_2b7615f24642_36 .day 4, check_2b7615f24642_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第三十八条　在建筑物、设施上张挂、张贴宣传品，利用车（船）喷涂、张贴、张挂宣传品的，以及利用悬挂物、充气装置、实物造型等载体设置广告进行宣传的，须经城市管理行政主管部门批准。城市管理行政主管部门应当在三个工作日内书面作出批准或者不批准的决定。
申请人应当持批准决定书，在规定的时间、地点设置，并保持场地整洁、美观，期满后及时撤除。
工作日数余量 · 「三个工作日内」
-/
def check_2b7615f24642_38 := remaining .workday 3
theorem rule_2b7615f24642_38 (used : Nat) :
    (∃ r : Int, check_2b7615f24642_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_2b7615f24642_38 .workday 2, check_2b7615f24642_38 .workday 3, check_2b7615f24642_38 .workday 4, check_2b7615f24642_38 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第四十三条　新建、扩建、改建工程施工现场的材料、机具，应当堆放整齐；工程停工时，应当及时整理场地并作必要的覆盖；工程竣工后，应在三日内拆除各种临时施工设施，清理并平整场地。
日数余量 · 「三日内」
-/
def check_2b7615f24642_43 := remaining .day 3
theorem rule_2b7615f24642_43 (used : Nat) :
    (∃ r : Int, check_2b7615f24642_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2b7615f24642_43 .day 2, check_2b7615f24642_43 .day 3, check_2b7615f24642_43 .day 4, check_2b7615f24642_43 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第五十二条　在公共场所禁止下列行为：
（一）随地吐痰、便溺；
（二）乱丢瓜果皮核、烟头、纸屑、口香糖、包装物等废弃物；
（三）乱倒污水、乱堆污物、垃圾，乱丢电池、荧光灯管、电子显示屏等有毒有害物品；
（四）焚烧树叶、杂物、冥品、冥物；
（五）在街巷和居住区从事家禽家畜屠宰和肉类、水产品加工等影响市容和环境卫生的经营活动；
（六）其他影响环境卫生的行为。
禁止行为 · 「在公共场所禁止下列行为：」
-/
def check_2b7615f24642_52 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2b7615f24642_52 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2b7615f24642_52 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2b7615f24642_52, and_assoc]
example : (check_2b7615f24642_52 false false false false false false, check_2b7615f24642_52 false false false false false true, check_2b7615f24642_52 true false false false false false) =
    (false, true, true) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第七十二条　违反本条例规定，有下列行为之一的，由城市管理行政主管部门责令限期改正、清理或拆除：
（一）临街或景观区域内的单位，未按照城市容貌标准，定期对其建筑物、构筑物或者其他设施的外部进行清洗或粉刷的；
（二）城市建筑物、构筑物或者其他设施，不符合城市容貌标准、环境卫生标准的；
（三）在街道两侧的建筑物上进行门面装饰、装修不符合城市容貌标准的或擅自破墙开店和对临街建筑物进行改建的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理行政主管部门责令限期改正、清理或拆除：」
-/
def check_2b7615f24642_72 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2b7615f24642_72 (x1 x2 x3 : Bool) :
    check_2b7615f24642_72 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2b7615f24642_72, and_assoc]
example : (check_2b7615f24642_72 false false false, check_2b7615f24642_72 false false true, check_2b7615f24642_72 true false false) =
    (false, true, true) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第七十三条　有下列违反市容市貌行为之一的，由城市管理行政主管部门责令限期改正；拒不改正的，按照下列规定予以处罚：
（一）未经城市管理行政主管部门同意，擅自在城市道路两侧和公共场地摆设摊点，或者未按批准的时间、地点和范围从事有关经营活动的，每次处二十元以上一百元以下罚款；
（二）擅自在城市道路、公共场地堆放物料的，按占地面积每平方米处十元以上五十元以下罚款；
（三）在街道及其两侧的护栏、路牌、电杆、树木、绿篱等处晾晒衣物或者吊挂物品的，处五十元以上二百元以下罚款；
（四）在临街建筑物顶部搭棚、设架、堆放物品或在临街建筑物阳台、窗口及外墙堆放、吊挂物品的，处五十元以上二百元以下罚款；
（五）从事车辆清洗、维修、保养等经营活动，未在室内进行或占用城市道路、消防通道、绿地等公共场所的，处五百元以上二千元以下罚款；
（六）未经城市管理行政主管部门同意非法设置大型户外广告的或到期后未拆除的，处五千元以上一万元以下罚款；
（七）未经城市管理行政主管部门批准，在建筑物、设施上张挂、张贴宣传品，利用车（船）喷涂、张贴、张挂宣传品的，以及利用悬挂物、充气装置、实物造型等载体设置广告进行宣传的，每处处一百元以上五百元以下罚款；
（八）户外广告、门店招牌未按照统一规划的要求设置、不符合城市容貌标准和城市规划要求或未及时清洗、粉饰、更换；广告牌、宣传牌、霓虹灯、灯箱、电子屏幕、画廊等户外广告的画面出现画面污损、字体残缺、灯光显示不完整，业主单位自接到通知之日起三日内未进行修复；在建筑物、设施上张挂、张贴宣传品，利用车（船）喷涂、张贴、张挂宣传品的，以及利用悬挂物、充气装置、实物造型等载体设置广告进行宣传，未在规定的时间、地点设置，或场地不整洁、美观，期满后没有及时撤除的，处一千元以上二千元
以下罚款；
（九）在橱窗、树木、地面、建筑物、构筑物或者其他设施上粘贴、刻画、喷涂、涂写及沿街散发小广告等影响城市容貌的，对具体行为实施者处五十元以上二百元以下罚款；对组织者没收非法财物和违法所得，处二万元以上五万元以下罚款；涉嫌伪造证件的，由公安机关查处；涉嫌非法印刷、发布广告的，由新闻出版、工商行政主管部门查处；涉嫌非法行医的，由卫生行政主管部门查处；
（十）在街道及其两侧和公共场地露天从事维修、加工、制作、喷漆、烧烤、店外摆放物品等经营活动，处一千元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_2b7615f24642_73 := inBand 2000 10000
theorem rule_2b7615f24642_73 (fen : Nat) :
    check_2b7615f24642_73 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_2b7615f24642_73 1999, check_2b7615f24642_73 2000, check_2b7615f24642_73 10000, check_2b7615f24642_73 10001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第七十四条　有下列违反环境卫生行为之一的，由城市管理行政主管部门责令限期改正；拒不改正的，按照下列规定予以处罚：
（一）街道及其他公共场所的专业清扫保洁责任单位，未按照作业规范和环境卫生质量标准要求进行作业或未定时清扫、全天保洁的，处一百元以上一千元以下罚款；
（二）进入城镇的机动车辆造成路面污染或者带泥行驶的，处每平方米十元以上五十元以下罚款；
（三）在公共场所随地吐痰、便溺、乱丢瓜果皮核、烟头、纸屑、口香糖、包装物等废弃物的，处十元以上五十元以下罚款；
（四）在公共场所乱倒污水、乱堆污物、垃圾，乱丢电池、荧光灯管、电子显示屏等有毒有害物品的，处二十元以上五十元以下罚款；
（五）在公共场所焚烧树叶、杂物、冥品、冥物的，处五十元以上二百元以下罚款；
（六）在街巷和居住区从事家禽家畜屠宰和肉类、水产品加工等影响市容和环境卫生的经营活动的，处五百元以上二千元以下罚款;
（七）未经批准饲养家禽家畜的，由城市管理行政主管部门责令限期处理或者予以没收，处每只二十元以上一百元以下罚款;宠物在公共场所排泄的粪便，饲养人未即时清除的，处五十元以上二百元以下罚款;
（八）城市市容和环境卫生责任人对责任区内的垃圾、粪便未及时清运或未按照规定的时间、地点、方式倾倒的，不足一吨处五十元以上二百元以下罚款;超过一吨处每吨一百元以上五百元以下罚款;
（九）产生餐厨垃圾的单位出售、倒运或擅自处理餐厨垃圾、将餐厨垃圾排入雨水、污水管道、河道、公共厕所和垃圾收集设施、与其他垃圾混倒或运输餐厨垃圾的车辆未使用密闭专用车辆的，对个人处五十元以上二百元以下罚款，对单位处一千元以上三千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_2b7615f24642_74 := inBand 10000 100000
theorem rule_2b7615f24642_74 (fen : Nat) :
    check_2b7615f24642_74 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_2b7615f24642_74 9999, check_2b7615f24642_74 10000, check_2b7615f24642_74 100000, check_2b7615f24642_74 100001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第七十五条　有下列行为之一的，由城市管理行政主管部门责令限期改正或恢复原状，并按照下列规定予以处罚：
（一）擅自关闭、闲置、拆除、迁移、改建环境卫生设施的，处五千元以上一万元以下罚款；
（二）擅自变更环境卫生设施用地的，处五百元以上二千元以下罚款；
（三）损坏环境卫生设施及其附属设施的，处五百元以上二千元以下罚款。
任一情形 · 「有下列行为之一的，由城市管理行政主管部门责令限期改正或恢复原状，并按照下列规定予以处罚：」
-/
def check_2b7615f24642_75 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2b7615f24642_75 (x1 x2 x3 : Bool) :
    check_2b7615f24642_75 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2b7615f24642_75, and_assoc]
example : (check_2b7615f24642_75 false false false, check_2b7615f24642_75 false false true, check_2b7615f24642_75 true false false) =
    (false, true, true) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第七十九条　城市管理行政主管部门对依法先行登记保存的工具和有关物品，应当填写登记表，并由城市管理行政执法人员、当事人或者见证人签字。当事人拒绝签字的由城市管理行政执法人员注明拒签事由。登记表一式三份，当场交付当事人一份。
对登记保存的工具和有关物品，城市管理行政主管部门应当妥善保管，并在七个工作日内作出处理决定；在保管期间造成损失的，应当承担赔偿责任。
逾期不接受处罚的，城市管理行政主管部门可以对登记保存的工具和有关物品依法处置。
工作日数余量 · 「七个工作日内」
-/
def check_2b7615f24642_79 := remaining .workday 7
theorem rule_2b7615f24642_79 (used : Nat) :
    (∃ r : Int, check_2b7615f24642_79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_2b7615f24642_79 .workday 6, check_2b7615f24642_79 .workday 7, check_2b7615f24642_79 .workday 8, check_2b7615f24642_79 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第八十一条　城市管理行政执法人员有下列行为之一的，视情节轻重，依法给予警告或调离执法岗位，情节严重的，给予降级、降职、撤职、开除等行政处分，构成犯罪的，移交司法机关处理：
（一）妨碍被检查单位和个人的合法经营秩序、正常生活的；
（二）侵犯当事人的人身权利和其他合法权利的；
（三）违法实施行政处罚，贪污、挪用、私分罚款的；
（四）参与被检查单位或者个人安排的有碍公正执法活动的；
（五）泄露举报人的姓名、工作单位、家庭住址等有关情况的；
（六）行政执法案件中，应回避而不回避，造成执法不公的；
（七）违法批准行政许可事项的；
（八）应当受理的行政许可而不受理的；
（九）应当受理的行政执法投诉而不受理的；
（十）应当制止和查处的违法行为而故意不制止和查处的；
（十一）其他违法行政的行为。
任一情形 · 「城市管理行政执法人员有下列行为之一的，视情节轻重，依法给予警告或调离执法岗位，情节严重的，给予降级、降职、撤职、开除等行政处分，构成犯罪的，移交司法机关处理：」
-/
def check_2b7615f24642_81 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_2b7615f24642_81 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_2b7615f24642_81 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_2b7615f24642_81, and_assoc]
example : (check_2b7615f24642_81 false false false false false false false false false false false, check_2b7615f24642_81 false false false false false false false false false false true, check_2b7615f24642_81 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文
第十三条　道路红线（绿线）范围内，不得建设用户排水设施。在建筑物与建筑控制线之间敞开式区域必需建设用户排水设施的，建设单位应当在验收合格后三十日内移交城市排水管理单位代管，所需维护管理费用由排水户承担。
日数余量 · 「三十日内」
-/
def check_b6fa0ff1c522_13 := remaining .day 30
theorem rule_b6fa0ff1c522_13 (used : Nat) :
    (∃ r : Int, check_b6fa0ff1c522_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b6fa0ff1c522_13 .day 29, check_b6fa0ff1c522_13 .day 30, check_b6fa0ff1c522_13 .day 31, check_b6fa0ff1c522_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文
第十四条　建设项目的排水设施应当依法设计、施工、监理，并与建设项目的主体同时设计、同时施工。工程竣工后，建设单位应当依法组织竣工验收。验收合格后，方可交付使用，并自竣工验收合格之日起15日内，将竣工验收报告及其相关资料报城市排水主管部门备案。
排水量超过城市排水管网接纳能力需要重建、改建或者迁改城市排水设施的，建设单位应当在征求城市排水管理单位意见后制定改动方案，报城市排水主管部门审核，并承担重建、改建、迁改或者采取临时措施的费用。
排水户自建排水设施的，排水设施及其与城市排水管网的连接工程应当在城市排水主管部门或者其委托的专门机构指导和监督下设计和施工。
日数余量 · 「自竣工验收合格之日起15日内」
-/
def check_b6fa0ff1c522_14 := remaining .day 15
theorem rule_b6fa0ff1c522_14 (used : Nat) :
    (∃ r : Int, check_b6fa0ff1c522_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b6fa0ff1c522_14 .day 14, check_b6fa0ff1c522_14 .day 15, check_b6fa0ff1c522_14 .day 16, check_b6fa0ff1c522_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文
第四十九条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_6e7ba13f4f1d_49 := reached 20260701
theorem rule_6e7ba13f4f1d_49 (d : Nat) (h : check_6e7ba13f4f1d_49 d) (later : Nat) (le : d ≤ later) :
    check_6e7ba13f4f1d_49 later := reached_later h le
example : ¬ check_6e7ba13f4f1d_49 20260630 ∧ check_6e7ba13f4f1d_49 20260701 := by
  unfold check_6e7ba13f4f1d_49 reached
  decide

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文
第二十一条　违反本条例规定，驾驶高排放柴油货车在禁止区域行驶，驾驶排放黑烟等可视污染物的机动车上路行驶或者驾驶经遥感监测超过标准排放大气污染物的机动车上路行驶的，由公安机关交通管理部门依法处罚。
违反本条例规定，在禁止使用高排放非道路移动机械区域使用高排放非道路移动机械的，由生态环境主管部门处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_fe6e45bc579f_21 := inBand 5000000 10000000
theorem rule_fe6e45bc579f_21 (fen : Nat) :
    check_fe6e45bc579f_21 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fe6e45bc579f_21 4999999, check_fe6e45bc579f_21 5000000, check_fe6e45bc579f_21 10000000, check_fe6e45bc579f_21 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文
第二十三条　违反本条例规定，未按要求执行生产调控管理措施的企业，由生态环境主管部门责令限期改正，并处十万元以上三十万元以下罚款；情节较重的，并处三十万元以上一百万元以下罚款；受到罚款处罚，拒不改正的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_fe6e45bc579f_23 := inBand 10000000 30000000
theorem rule_fe6e45bc579f_23 (fen : Nat) :
    check_fe6e45bc579f_23 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_fe6e45bc579f_23 9999999, check_fe6e45bc579f_23 10000000, check_fe6e45bc579f_23 30000000, check_fe6e45bc579f_23 30000001) =
    (false, true, true, false) := by decide

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文
第十七条　有下列情形之一的，公安机关应当注销或者收缴居住证：
（一）居住证持有人已经在居住地登记常住户口的；
（二）居住证持有人常住户口注销的；
（三）伪造、变造、骗领居住证的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，公安机关应当注销或者收缴居住证：」
-/
def check_6a37607592b5_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a37607592b5_17 (x1 x2 x3 x4 : Bool) :
    check_6a37607592b5_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a37607592b5_17, and_assoc]
example : (check_6a37607592b5_17 false false false false, check_6a37607592b5_17 false false false true, check_6a37607592b5_17 true false false false) =
    (false, true, true) := by decide

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文
第二十七条　违反本条例规定，有下列行为之一的，由公安机关给予警告、责令改正，并处二百元以下罚款，有违法所得的，没收违法所得：
（一）使用虚假证明材料骗领居住证的；
（二）出租、出借、转让居住证的；
（三）非法扣押他人居住证的。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关给予警告、责令改正，并处二百元以下罚款，有违法所得的，没收违法所得：」
-/
def check_6a37607592b5_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6a37607592b5_27 (x1 x2 x3 : Bool) :
    check_6a37607592b5_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6a37607592b5_27, and_assoc]
example : (check_6a37607592b5_27 false false false, check_6a37607592b5_27 false false true, check_6a37607592b5_27 true false false) =
    (false, true, true) := by decide

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文
第二十八条　有下列行为之一的，由公安机关责令改正。有违法所得的，没收违法所得，并处五百元以上一千元以下罚款；没有违法所得的，处二百元以上五百元以下罚款：
（一）冒用他人居住证的；
（二）使用骗领的居住证的；
（三）购买、出售、使用伪造、变造居住证的。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6a37607592b5_28 := inBand 50000 100000
theorem rule_6a37607592b5_28 (fen : Nat) :
    check_6a37607592b5_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6a37607592b5_28 49999, check_6a37607592b5_28 50000, check_6a37607592b5_28 100000, check_6a37607592b5_28 100001) =
    (false, true, true, false) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第二十五条　在城市道路管理范围和桥涵安全管理范围内禁止下列行为：
（一）擅自占用、挖掘城市道路、桥涵；
（二）擅自占道从事生产、经营活动；
（三）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路、桥涵上行驶；
（四）机动车在非指定的城市道路或者桥梁上试刹车；
（五）利用桥涵进行牵拉、吊装等作业；
（六）擅自建设建（构）筑物或者设置管线、杆线；
（七）擅自开设进出通道或者接坡、放坡、铺设硬质垫板、停放车辆；
（八）设置地锁、栽桩以及从事冲洗、维修车辆的经营性活动；
（九）擅自拆除、迁移、改动道路照明设施或者接用城市道路照明电源；
（十）擅自在城市桥涵或者道路照明设施上设置广告设施、挂浮物，架设各类缆线和牵引地锚；
（十一）其他损坏、侵占城市道路及其附属设施的行为。
禁止行为 · 「在城市道路管理范围和桥涵安全管理范围内禁止下列行为：」
-/
def check_5357dddde63f_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_5357dddde63f_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_5357dddde63f_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_5357dddde63f_25, and_assoc]
example : (check_5357dddde63f_25 false false false false false false false false false false false, check_5357dddde63f_25 false false false false false false false false false false true, check_5357dddde63f_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第三十三条　需要临时占用城市道路设置棚亭、广告牌匾、停车场、电力杆、通信杆、电器柜以及临时搭建棚房、堆放物料、施工作业等的单位和个人，应当持书面申请到市政设施行政主管部门办理临时占道许可证，市政设施行政主管部门自受理之日起三个工作日内作出书面决定。影响交通安全的，应当征得公安机关交通管理部门的同意。
占用者需要变更占用位置、面积、期限或者用途的，应当办理变更手续。
因城市建设或者特殊需要，市政设施行政主管部门可以对已经批准临时占用城市道路的单位和个人决定缩小占用面积、缩短占用时间或者停止占用，并应当提前五个工作日通知占用者。
临时占用期满，占用者应当及时清理占用现场，恢复城市道路原状；损坏城市道路的，由市政设施管理单位进行修复，所需费用由占用者承担。
工作日数余量 · 「自受理之日起三个工作日内」
-/
def check_5357dddde63f_33 := remaining .workday 3
theorem rule_5357dddde63f_33 (used : Nat) :
    (∃ r : Int, check_5357dddde63f_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_5357dddde63f_33 .workday 2, check_5357dddde63f_33 .workday 3, check_5357dddde63f_33 .workday 4, check_5357dddde63f_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第三十六条　因工程建设需要挖掘城市道路的，应当持规划行政主管部门核发的建设工程规划许可证、设计文件、书面申请，到市政设施行政主管部门办理城市道路挖掘许可证。
市政设施行政主管部门自受理之日起，应当在五个工作日内作出书面决定。影响交通安全的，应当征得公安机关交通管理部门的同意。工程完工后，市政设施管理单位应当及时组织修复，恢复城市道路功能。
新建、扩建、改建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因特殊情况需要挖掘的，须经县级以上城市人民政府批准。
工作日数余量 · 「五个工作日内」
-/
def check_5357dddde63f_36 := remaining .workday 5
theorem rule_5357dddde63f_36 (used : Nat) :
    (∃ r : Int, check_5357dddde63f_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5357dddde63f_36 .workday 4, check_5357dddde63f_36 .workday 5, check_5357dddde63f_36 .workday 6, check_5357dddde63f_36 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第四十一条　市政设施竣工验收合格后，建设单位应当在三十个工作日内将市政设施向市政设施管理单位进行移交，并且提供工程移交所需要的前期技术资料、施工资料、竣工验收资料及相关文件。
市政设施管理单位应当与建设单位签订移交书。
工作日数余量 · 「三十个工作日内」
-/
def check_5357dddde63f_41 := remaining .workday 30
theorem rule_5357dddde63f_41 (used : Nat) :
    (∃ r : Int, check_5357dddde63f_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_5357dddde63f_41 .workday 29, check_5357dddde63f_41 .workday 30, check_5357dddde63f_41 .workday 31, check_5357dddde63f_41 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第四十二条　市政设施进行移交前，应当具备下列条件：
（一）符合市政设施专项规划和设计要求，不得增设广告、牌匾、临时建筑及其他建（构）筑物；
（二）符合国家《城镇道路工程施工与质量验收规范》、《城市桥涵工程施工与质量验收规范》、《城市道路照明工程施工及验收规程》规定；
（三）市政设施有隐蔽工程的，需要有隐蔽工程验收记录；
（四）工程竣工技术资料（包括建设文本）符合城建档案管理要求和有关规定；
（五）按照国家相关规定执行质量保修制度；
（六）附属设施齐全完备。
全部条件 · 「市政设施进行移交前，应当具备下列条件：」
-/
def check_5357dddde63f_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_5357dddde63f_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5357dddde63f_42 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_5357dddde63f_42, and_assoc]
example : (check_5357dddde63f_42 true true true true true true, check_5357dddde63f_42 true true true true true false, check_5357dddde63f_42 false true true true true true) =
    (true, false, false) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第四十五条　移交资料审核、工程实体查验合格后，市政设施管理单位应当在十五个工作日内，与建设单位签订移交书。
工作日数余量 · 「十五个工作日内」
-/
def check_5357dddde63f_45 := remaining .workday 15
theorem rule_5357dddde63f_45 (used : Nat) :
    (∃ r : Int, check_5357dddde63f_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_5357dddde63f_45 .workday 14, check_5357dddde63f_45 .workday 15, check_5357dddde63f_45 .workday 16, check_5357dddde63f_45 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第四十八条　违反本条例，有下列行为之一的，由市政设施行政主管部门责令其限期改正，恢复原状，可以处以一万元以上二万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）擅自占用或者挖掘城市道路的；
（二）未按照批准的位置、面积、期限占用、挖掘城市道路，或者需要移动位置、扩大面积、延长时间、改变用途，而未办理变更手续的；
（三）擅自在城市道路、桥涵管理范围建设建（构）筑物或者设置管线、杆线、开设进出通道的；
（四）利用桥涵进行牵拉、吊装等作业的；
（五）擅自拆除、迁移、改动城市道路照明设施的；
（六）擅自在城市桥涵或者道路照明设施上设置广告设施、挂浮物，架设各类缆线和牵引地锚的；
（七）依附于城市道路建设各种管线、杆线等设施，不按照规定办理批准手续的；
（八）紧急抢修埋设于城市道路下的管线，不按照规定补办批准手续的；
（九）其他损坏、侵占市政设施及其附属设施的行为。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_5357dddde63f_48 := inBand 1000000 2000000
theorem rule_5357dddde63f_48 (fen : Nat) :
    check_5357dddde63f_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_5357dddde63f_48 999999, check_5357dddde63f_48 1000000, check_5357dddde63f_48 2000000, check_5357dddde63f_48 2000001) =
    (false, true, true, false) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第四十九条　违反本条例，有下列行为之一的，由市政设施行政主管部门责令其限期改正，恢复原状，可以处以五千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）私自接用城市道路照明电源的；
（二）未在城市道路施工现场设置安全标志和安全防护设施的；
（三）占用城市道路期满或者挖掘城市道路后，不及时清理现场的；
（四）未对设在城市道路上的各类管线、杆线、井室及其附属设施的缺损及时补缺或者修复的。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_5357dddde63f_49 := inBand 500000 1000000
theorem rule_5357dddde63f_49 (fen : Nat) :
    check_5357dddde63f_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5357dddde63f_49 499999, check_5357dddde63f_49 500000, check_5357dddde63f_49 1000000, check_5357dddde63f_49 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第九条　建设工程、拆除工程产生建筑垃圾的，建设单位应当在工程开工十五个工作日前，向工程所在地城市管理主管部门书面提出建筑垃圾处置核准申请。城市管理主管部门应当在收到申请后五个工作日内作出决定。予以核准的，核发建筑垃圾处置核准文件；不予核准的，应当书面告知申请人，并说明理由。
工作日数余量 · 「五个工作日内」
-/
def check_72e9a35c3025_9 := remaining .workday 5
theorem rule_72e9a35c3025_9 (used : Nat) :
    (∃ r : Int, check_72e9a35c3025_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_72e9a35c3025_9 .workday 4, check_72e9a35c3025_9 .workday 5, check_72e9a35c3025_9 .workday 6, check_72e9a35c3025_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第十八条　从事建筑垃圾道路运输的单位，应当具备下列条件：
（一）有营业执照和道路运输经营许可证；
（二）有符合条件的专用装载、挖掘机械和运输车辆；
（三）运输车辆取得机动车登记证书，检验合格标志合法有效，安装符合国家相应技术规范的全密闭运输装置和卫星定位系统；
（四）具有熟悉市容和环境卫生等有关法规、规章的管理人员和建筑垃圾清运的规章制度；
（五）法律、法规规定的其他条件。
全部条件 · 「从事建筑垃圾道路运输的单位，应当具备下列条件：」
-/
def check_72e9a35c3025_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_72e9a35c3025_18 (x1 x2 x3 x4 x5 : Bool) :
    check_72e9a35c3025_18 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_72e9a35c3025_18, and_assoc]
example : (check_72e9a35c3025_18 true true true true true, check_72e9a35c3025_18 true true true true false, check_72e9a35c3025_18 false true true true true) =
    (true, false, false) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第十九条　城市管理主管部门接到建筑垃圾运输单位办理建筑垃圾处置核准申请后，应当在十个工作日内作出决定。予以核准的，将车辆信息录入建筑垃圾监管信息服务平台并向社会公开。不予核准的，应当书面告知申请人，并说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_72e9a35c3025_19 := remaining .workday 10
theorem rule_72e9a35c3025_19 (used : Nat) :
    (∃ r : Int, check_72e9a35c3025_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_72e9a35c3025_19 .workday 9, check_72e9a35c3025_19 .workday 10, check_72e9a35c3025_19 .workday 11, check_72e9a35c3025_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第二十二条　建筑垃圾消纳场所应当符合下列条件：
（一）出入口进行必要的道路硬化，并安装车辆冲洗设备；
（二）有摊铺、碾压、除尘、照明等机械和设备，有排水、消防等设施；
（三）有健全的环境卫生和安全管理制度并得到有效执行；
（四）绘制场地平面图、进场路线图，并在出入口设置显著标识；
（五）法律、法规规定的其他条件。
全部条件 · 「建筑垃圾消纳场所应当符合下列条件：」
-/
def check_72e9a35c3025_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_72e9a35c3025_22 (x1 x2 x3 x4 x5 : Bool) :
    check_72e9a35c3025_22 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_72e9a35c3025_22, and_assoc]
example : (check_72e9a35c3025_22 true true true true true, check_72e9a35c3025_22 true true true true false, check_72e9a35c3025_22 false true true true true) =
    (true, false, false) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第三十条　未经核准擅自处置建筑垃圾或者处置超出核准范围的建筑垃圾的，由城市管理主管部门责令限期改正，给予警告，对施工单位处一万元以上十万元以下罚款，对建设单位、运输单位处五千元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_72e9a35c3025_30 := inBand 1000000 10000000
theorem rule_72e9a35c3025_30 (fen : Nat) :
    check_72e9a35c3025_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_72e9a35c3025_30 999999, check_72e9a35c3025_30 1000000, check_72e9a35c3025_30 10000000, check_72e9a35c3025_30 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第三十一条　工程施工单位未编制建筑垃圾处理方案报备案，或者未及时清运施工过程中产生的建筑垃圾，或者未按照规定对施工过程中产生的建筑垃圾进行利用或者处置，或者擅自倾倒、抛撒或者堆放工程施工过程中产生的建筑垃圾的，由城市管理主管部门处十万元以上一百万元以下的罚款。
其他单位和个人随意倾倒、抛撒或者堆放建筑垃圾的，由城市管理主管部门责令限期改正，给予警告，对单位处五千元以上五万元以下罚款；对个人处二百元以下罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_72e9a35c3025_31 := inBand 10000000 100000000
theorem rule_72e9a35c3025_31 (fen : Nat) :
    check_72e9a35c3025_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_72e9a35c3025_31 9999999, check_72e9a35c3025_31 10000000, check_72e9a35c3025_31 100000000, check_72e9a35c3025_31 100000001) =
    (false, true, true, false) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第三十二条　建筑垃圾运输单位有下列情形之一的，按照以下规定予以处罚：
（一）未按照规定的时间、路线、地点运输建筑垃圾的，由城市管理主管部门责令改正，处五百元以上五千元以下罚款；
（二）在运输建筑垃圾过程中沿途丢弃、遗撒建筑垃圾的，由城市管理主管部门责令改正，给予警告，处五千元以上五万元以下罚款；
（三）使用卫星定位装置不能保持在线的运输车辆从事建筑垃圾运输经营活动的，由交通运输主管部门对其进行教育并责令改正，拒不改正或者改正后再次发生同类违反规定情形的，对建筑垃圾运输单位处二百元以上八百元以下罚款；
前款第三项行政处罚权可以由交通运输主管部门委托城市管理主管部门行使。
任一情形 · 「建筑垃圾运输单位有下列情形之一的，按照以下规定予以处罚：」
-/
def check_72e9a35c3025_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_72e9a35c3025_32 (x1 x2 x3 : Bool) :
    check_72e9a35c3025_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_72e9a35c3025_32, and_assoc]
example : (check_72e9a35c3025_32 false false false, check_72e9a35c3025_32 false false true, check_72e9a35c3025_32 true false false) =
    (false, true, true) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第三十三条　单位和个人有下列情形之一的，由城市管理主管部门责令限期改正，给予警告，处以罚款：
（一）将建筑垃圾混入生活垃圾的；
（二）将危险废物混入建筑垃圾的；
（三）擅自设置处置场所受纳建筑垃圾的。
单位有前款第一项、第二项行为之一的，处三千元以下罚款；有前款第三项行为的，处五千元以上一万元以下罚款。个人有前款第一项、第二项行为之一的，处二百元以下罚款；有前款第三项行为的，处三千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_72e9a35c3025_33 := inBand 500000 1000000
theorem rule_72e9a35c3025_33 (fen : Nat) :
    check_72e9a35c3025_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_72e9a35c3025_33 499999, check_72e9a35c3025_33 500000, check_72e9a35c3025_33 1000000, check_72e9a35c3025_33 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第三十六条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_72e9a35c3025_36 := reached 20241101
theorem rule_72e9a35c3025_36 (d : Nat) (h : check_72e9a35c3025_36 d) (later : Nat) (le : d ≤ later) :
    check_72e9a35c3025_36 later := reached_later h le
example : ¬ check_72e9a35c3025_36 20241031 ∧ check_72e9a35c3025_36 20241101 := by
  unfold check_72e9a35c3025_36 reached
  decide

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文
第二十三条　有下列行为之一，尚未对文物造成损害或者已造成轻微损害的，由文物行政管理部门责令限期改正，给予警告，可以并处五百元至一万元罚款：
（一）违反本规定第八条、第十条、第十二条、第十五条、第十六条、第十八条、第十九条、第二十条、第二十一条规定的；
（二）擅自占用文物建筑或者变更文物所有权、使用权的；
（三）擅自带领外国人进入考古发掘现场、非开放文物保护单位，向外国人提供未发表的文物照片、文物资料的。
任一情形 · 「有下列行为之一，尚未对文物造成损害或者已造成轻微损害的，由文物行政管理部门责令限期改正，给予警告，可以并处五百元至一万元罚款：」
-/
def check_57bc783eebab_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_57bc783eebab_23 (x1 x2 x3 : Bool) :
    check_57bc783eebab_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_57bc783eebab_23, and_assoc]
example : (check_57bc783eebab_23 false false false, check_57bc783eebab_23 false false true, check_57bc783eebab_23 true false false) =
    (false, true, true) := by decide

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文
第三十七条　违反本条例规定，有下列行为之一的，由乡（镇）人民政府给予警告，并且责令限期改正；逾期未改正的，对单位处以二百元以上五百元以下罚款，对个人处以五十元以下罚款；造成损失的，依法予以赔偿：
（一）擅自侵占、损毁乡村生活垃圾、农业废弃物的收集、处置等环境保护基础设施的；
（二)在公共场所、村庄街道、乡间道路、田间通道倾倒渣土、垃圾、生活污水、粪便，堆放秸秆、树枝、杂物的；
（三）擅自在建筑物、构筑物及其他公共设施上喷涂、张贴广告和海报等宣传品的；
（四）丢弃农药、化肥包装物和农用薄膜等生产废弃物的。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_77217e2e99d3_37 := inBand 20000 50000
theorem rule_77217e2e99d3_37 (fen : Nat) :
    check_77217e2e99d3_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_77217e2e99d3_37 19999, check_77217e2e99d3_37 20000, check_77217e2e99d3_37 50000, check_77217e2e99d3_37 50001) =
    (false, true, true, false) := by decide

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文
第二十二条　有下列行为之一的，由县级以上人民政府水行政主管部门依据职权，责令其停止违法行为，限期清除障碍、恢复原状，或者采取其他补救措施；逾期不清除障碍、恢复原状，或者不采取其他补救措施的，代为清除或恢复原状，所需费用由违法者承担，并可以按照下列规定处以罚款：
（一）侵占、毁坏水利工程及其附属设施、水利物资、防汛设施的，处一万元以上五万元以下罚款；
（二）在水利工程管理范围和安全保护范围内进行爆破、炸鱼、烧窑、采矿、采石、钻探、挖筑鱼塘等，危害较轻的，处三百元以上一万元以下罚款；危害严重的，处一万元以上五万元以下罚款；
（三）在堤、坝、渠坡上移动护坡砂石及滥伐、盗伐林木、垦植、放牧、铲草等，危害较轻的，处三百元以上一万元以下罚款；危害严重的，处一万元以上五万元以下罚款；
（四）在河、渠内种植阻水高秆作物或者林木的，处五百元以上五万元以下罚款。
罚款区间 · 「五百元以上五万元以下罚款」
-/
def check_5c1e708df34f_22 := inBand 50000 5000000
theorem rule_5c1e708df34f_22 (fen : Nat) :
    check_5c1e708df34f_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 4950000 :=
  offset_iff 50000 5000000 fen (by decide)
example : (check_5c1e708df34f_22 49999, check_5c1e708df34f_22 50000, check_5c1e708df34f_22 5000000, check_5c1e708df34f_22 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文
第二十三条　在水利工程管理范围内，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清除障碍、恢复原状，或者采取其他补救措施；逾期不清除障碍、恢复原状，或者不采取其他补救措施的，代为清除或恢复原状，所需费用由违法者承担，并可以按照下列规定处以罚款：
（一）擅自围垦和修建阻水建筑物及设置有碍安全的建筑物、障碍物及导流、挑流工程，危害较轻的，处五百元以上一万元以下罚款；危害严重的，处一万元以上五万元以下罚款；
（二）倾倒垃圾，弃置砂石、矿渣、煤灰、尾矿，危害较轻的，处五百元以上一万元以下罚款；危害严重的，处一万元以上五万元以下罚款；
（三）未经批准或者未按照审查批准的要求，在水利工程管理范围内兴建建设项目，对水利工程危害较轻的，处一万元以上五万元以下罚款；危害严重的，处五万元以上十万元以下罚款；
（四）未经批准或者不按照批准的范围和作业方式挖砂、取土，对有违法所得的，没收违法所得，可并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得无法计算的，处五千元以上一万元以下罚款；
（五）在堤防上取土，危害较轻的，处一万元以下罚款；危害严重的，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5c1e708df34f_23 := inBand 5000000 10000000
theorem rule_5c1e708df34f_23 (fen : Nat) :
    check_5c1e708df34f_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5c1e708df34f_23 4999999, check_5c1e708df34f_23 5000000, check_5c1e708df34f_23 10000000, check_5c1e708df34f_23 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文
第二十四条　有下列行为之一的，由县级以上人民政府水行政主管部门责令其停止违法行为，并可处五十元以上五百元以下的罚款，造成工程设施损害的，应当赔偿损失：
（一）拦截或者抢占水源、破坏供水、用水、排水秩序的；
（二）干预和阻挠工程管理人员履行职责的；
（三）非工程管理人员操作闸门及各种水利设备的。
任一情形 · 「有下列行为之一的，由县级以上人民政府水行政主管部门责令其停止违法行为，并可处五十元以上五百元以下的罚款，造成工程设施损害的，应当赔偿损失：」
-/
def check_5c1e708df34f_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5c1e708df34f_24 (x1 x2 x3 : Bool) :
    check_5c1e708df34f_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5c1e708df34f_24, and_assoc]
example : (check_5c1e708df34f_24 false false false, check_5c1e708df34f_24 false false true, check_5c1e708df34f_24 true false false) =
    (false, true, true) := by decide

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文
第十二条　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产、建设项目按下列规定报批水土保持方案:
（一）征占地面积在五公顷以上或者挖填土石方总量在五万立方米以上的生产建设项目应当编制水土保持方案报告书；征占地面积在零点五公顷以上五公顷以下或者挖填土石方总量在一千立方米以上五万立方米以下的生产建设项目应当编制水土保持方案报告表。水土保持方案报告书和报告表应当在生产建设项目开工前报行政审批机关审批，其中对水土保持方案报告表实行承诺制管理。
（二）确需在批准的水土保持方案确定的专门存放地外新设弃渣场的，生产建设单位可以在征得所在地县级水行政主管部门同意后先行使用，同步做好防护措施，保证不产生水土流失危害，并及时向原审批部门办理变更审批手续。
（三）建设项目竣工后，项目单位或者个人应当开展水土保持设施验收，其水土保持设施未经验收合格的，建设项目不得投产使用。
（四）水行政主管部门应在接到水土保持方案报告书、水土保持方案报告表之日起七个工作日内做出批准或者不批准的决定。
工作日数余量 · 「七个工作日内」
-/
def check_77b68d9072af_12 := remaining .workday 7
theorem rule_77b68d9072af_12 (used : Nat) :
    (∃ r : Int, check_77b68d9072af_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_77b68d9072af_12 .workday 6, check_77b68d9072af_12 .workday 7, check_77b68d9072af_12 .workday 8, check_77b68d9072af_12 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文
第二十二条　违反本条例规定，在林区采伐林木不依法采取防止水土流失措施的，由县级以上地方人民政府林业主管部门、水行政主管部门责令限期改正，采取补救措施；造成水土流失的，由水行政主管部门按照造成水土流失的面积处每平方米二元以上十元以下的罚款。
罚款区间 · 「二元以上十元以下的罚款」
-/
def check_77b68d9072af_22 := inBand 200 1000
theorem rule_77b68d9072af_22 (fen : Nat) :
    check_77b68d9072af_22 fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 800 :=
  offset_iff 200 1000 fen (by decide)
example : (check_77b68d9072af_22 199, check_77b68d9072af_22 200, check_77b68d9072af_22 1000, check_77b68d9072af_22 1001) =
    (false, true, true, false) := by decide

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文
第二十三条　违反本条例规定，由县级人民政府水行政主管部门责令其停止违法行为，限期采取补救措施，并按下列规定处以罚款:
（一）在禁垦范围开垦陡坡地种植农作物的，限期恢复原貌，并按照开垦的面积处每平方米一元以上二元以下的罚款；
（二）擅自开垦二十五度以下、五度以上荒坡地的，按照每平方米处零点五元以上一元以下的罚款。
罚款区间 · 「一元以上二元以下的罚款」
-/
def check_77b68d9072af_23 := inBand 100 200
theorem rule_77b68d9072af_23 (fen : Nat) :
    check_77b68d9072af_23 fen = true ↔ 100 ≤ fen ∧ fen - 100 ≤ 100 :=
  offset_iff 100 200 fen (by decide)
example : (check_77b68d9072af_23 99, check_77b68d9072af_23 100, check_77b68d9072af_23 200, check_77b68d9072af_23 201) =
    (false, true, true, false) := by decide

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文
第二十四条　违反本条例规定，随意倾倒砂、石、土、矸石、尾矿、废渣等，造成损毁植被或者水土流失的，由县级以上人民政府水行政主管部门责令其停止违法行为，限期采取补救措施，并按照倾倒数量处每立方米十元以上二十元以下的罚款。
罚款区间 · 「十元以上二十元以下的罚款」
-/
def check_77b68d9072af_24 := inBand 1000 2000
theorem rule_77b68d9072af_24 (fen : Nat) :
    check_77b68d9072af_24 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_77b68d9072af_24 999, check_77b68d9072af_24 1000, check_77b68d9072af_24 2000, check_77b68d9072af_24 2001) =
    (false, true, true, false) := by decide

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文
第二十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办手续；逾期不补办手续的，处五万元以上五十万元以下的罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分:
（一）依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二）生产建设项目的地点、规模发生重大变化，未补充、修改水土保持方案或者补充、修改的水土保持方案未经原审批机关批准的；
（三）水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_77b68d9072af_25 := inBand 5000000 50000000
theorem rule_77b68d9072af_25 (fen : Nat) :
    check_77b68d9072af_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_77b68d9072af_25 4999999, check_77b68d9072af_25 5000000, check_77b68d9072af_25 50000000, check_77b68d9072af_25 50000001) =
    (false, true, true, false) := by decide

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文
第二十七条　违反本条例规定，在崩塌滑坡危险区、泥石流易发区和严重沙化区开矿、取土、挖砂、采石或者破坏植被的，由县级以上人民政府水行政主管部门责令其停止违法行为，限期采取补救措施，没收其违法所得，可并处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_77b68d9072af_27 := inBand 50000 500000
theorem rule_77b68d9072af_27 (fen : Nat) :
    check_77b68d9072af_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_77b68d9072af_27 49999, check_77b68d9072af_27 50000, check_77b68d9072af_27 500000, check_77b68d9072af_27 500001) =
    (false, true, true, false) := by decide

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文
第三十九条　在水网管理范围内有下列行为之一的，可按下列规定处以罚款：
（一）擅自围垦和修建阻水建筑物及设置有碍安全的建筑物、障碍物及导流、挑流工程，情节较轻的，处五百元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；
（二）倾倒垃圾，弃置砂石、矿渣、煤灰、尾矿，情节较轻的，处五百元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；
（三）未经批准或者未按照审查批准的要求在水网管理范围内兴建建设项目，对水网危害情节较轻的，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；
（四）未经批准或者不按照批准的范围和作业方式挖砂、取土，对有违法所得的，没收违法所得，可并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得无法计算的，处五千元以上一万元以下罚款；
（五）从事影响水网运行和危害水网安全的爆破、打井、采石、取土等活动，情节较轻的，处一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
任一情形 · 「在水网管理范围内有下列行为之一的，可按下列规定处以罚款：」
-/
def check_f6018a5a9fe2_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f6018a5a9fe2_39 (x1 x2 x3 x4 x5 : Bool) :
    check_f6018a5a9fe2_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f6018a5a9fe2_39, and_assoc]
example : (check_f6018a5a9fe2_39 false false false false false, check_f6018a5a9fe2_39 false false false false true, check_f6018a5a9fe2_39 true false false false false) =
    (false, true, true) := by decide

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文
第四十条　有下列行为之一的，责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五万元以下的罚款：
（一）在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物的；
（二）在河道、湖泊管理范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪活动的；
（三）在行洪河道内种植阻碍行洪的林木和高秆作物的。
任一情形 · 「有下列行为之一的，责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五万元以下的罚款：」
-/
def check_f6018a5a9fe2_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f6018a5a9fe2_40 (x1 x2 x3 : Bool) :
    check_f6018a5a9fe2_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f6018a5a9fe2_40, and_assoc]
example : (check_f6018a5a9fe2_40 false false false, check_f6018a5a9fe2_40 false false true, check_f6018a5a9fe2_40 true false false) =
    (false, true, true) := by decide

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文
第二十四条　新建、改建、扩建的建设项目应当建设节水设施。节水设施应当与主体工程同时设计、同时施工、同时投入使用。
市和县（市、区）人民政府有关行政主管部门在审批建设项目设计方案时，应当就节水措施方案征得同级水行政主管部门的同意，水行政主管部门应当在五个工作日内提出意见。
工作日数余量 · 「五个工作日内」
-/
def check_f0d16e0372f3_24 := remaining .workday 5
theorem rule_f0d16e0372f3_24 (used : Nat) :
    (∃ r : Int, check_f0d16e0372f3_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f0d16e0372f3_24 .workday 4, check_f0d16e0372f3_24 .workday 5, check_f0d16e0372f3_24 .workday 6, check_f0d16e0372f3_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文
第三十八条　违反本条例规定，由水行政主管部门按照下列规定予以处罚或者处理:
（一）违反本条例第九条第一款规定擅自取水的，责令停止取水，拆除取水设施，处二万元以上十万元以下罚款。
（二）违反本条例第十一条规定的，责令取水单位或者个人停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担；造成危害的，对取水单位或者个人处一万元以上十万元以下罚款。
（三）违反本条例第十三条规定的，责令停止违法行为，限期补办变更手续；拒不执行审批机关作出的取水量限制决定，或者未经批准擅自转让取水权的，责令停止违法行为，限期改正，处二万元以上十万元以下罚款；逾期不改正或者情节严重的，吊销取水许可证。
（四）违反本条例第十八条规定，未安装符合国家计量标准的取水计量设施的，责令限期安装，并按照取水设施日最大取水能力计算的取水量计征水资源费，处五千元以上二万元以下罚款；情节严重的，吊销取水许可证。计量设施不合格或者运行不正常的，责令限期更换或者修复；逾期不更换或者不修复的，按照取水设施日最大取水能力计算的取水量计征水资源费，可以处一万元以下罚款；情节严重的，吊销取水许可证。
（五）违反本条例第二十四条第一款、第二十五条规定的，责令停止使用建设项目，限期改正，处五万元以上十万元以下罚款。
（六）违反本条例第三十四条第一款规定的，责令限期缴纳水资源费；逾期不缴纳的，从滞纳之日起按日加收滞纳部分千分之二的滞纳金，并处应缴或者补缴水资源费一倍以上五倍以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f0d16e0372f3_38 := inBand 1000000 10000000
theorem rule_f0d16e0372f3_38 (fen : Nat) :
    check_f0d16e0372f3_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f0d16e0372f3_38 999999, check_f0d16e0372f3_38 1000000, check_f0d16e0372f3_38 10000000, check_f0d16e0372f3_38 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文
第二十三条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_27c0784fdc5b_23 := reached 20250801
theorem rule_27c0784fdc5b_23 (d : Nat) (h : check_27c0784fdc5b_23 d) (later : Nat) (le : d ≤ later) :
    check_27c0784fdc5b_23 later := reached_later h le
example : ¬ check_27c0784fdc5b_23 20250731 ∧ check_27c0784fdc5b_23 20250801 := by
  unfold check_27c0784fdc5b_23 reached
  decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文
第十九条　在滏阳河河道管理范围内，禁止从事下列行为：
（一）填河造地、衬垫岸坡、葬坟、私搭乱建、侵占河面、堆放物品；
（二）倾倒垃圾、秸秆、枝叶或者其他废弃物；
（三）设障阻水或者擅自设泵取水；
（四）损坏或者擅自移动界桩、安全警示标志及其他设施；
（五）设置网帘渔具，养殖、放牧、圈养牲畜及在桥涵孔道内设置栅栏。
禁止行为 · 「在滏阳河河道管理范围内，禁止从事下列行为：」
-/
def check_f146e5a771be_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f146e5a771be_19 (x1 x2 x3 x4 x5 : Bool) :
    check_f146e5a771be_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f146e5a771be_19, and_assoc]
example : (check_f146e5a771be_19 false false false false false, check_f146e5a771be_19 false false false false true, check_f146e5a771be_19 true false false false false) =
    (false, true, true) := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文
第二十条　在滏阳河河道管理范围和安全保护范围内，禁止从事下列行为：
（一）损害花草树木，采花摘果，采集籽种，践踏绿地，在建（构）筑物、各类设施以及树木上涂抹、张贴、刻画；
（二）依树搭建或者围圈树木，利用树木、设施悬吊、系挂物品；
（三）随地吐痰、便溺、乱扔杂物；
（四）焚烧垃圾、树叶、秸秆等杂物；
（五）擅自在公（游）园内游泳、钓鱼、养殖；
（六）擅自在绿地、甬路行驶、停放各类机动车辆；
（七）擅自设置经营摊点；
（八）其他损害滏阳河绿化和环境卫生的行为。
禁止行为 · 「在滏阳河河道管理范围和安全保护范围内，禁止从事下列行为：」
-/
def check_f146e5a771be_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f146e5a771be_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f146e5a771be_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f146e5a771be_20, and_assoc]
example : (check_f146e5a771be_20 false false false false false false false false, check_f146e5a771be_20 false false false false false false false true, check_f146e5a771be_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文
第三十一条　违反本条例第十二条规定，擅自填堵、拆毁或占用滏阳河堤防、工程设施以及经整治后增加的土地等，由市、县（区）人民政府水行政主管部门，责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f146e5a771be_31 := inBand 1000000 5000000
theorem rule_f146e5a771be_31 (fen : Nat) :
    check_f146e5a771be_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f146e5a771be_31 999999, check_f146e5a771be_31 1000000, check_f146e5a771be_31 5000000, check_f146e5a771be_31 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文
第三十二条　违反本条例第十五条、第十九条规定，由市、县（区）人民政府水行政主管部门责令其停止违法行为，采取补救措施，危害较轻的，处三百元以上一万元以下罚款；危害严重的，处一万元以上五万元以下罚款；严重影响防洪的，限期拆除，逾期不拆除的，强行拆除，所需费用由违法者承担；并对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「三百元以上一万元以下罚款」
-/
def check_f146e5a771be_32 := inBand 30000 1000000
theorem rule_f146e5a771be_32 (fen : Nat) :
    check_f146e5a771be_32 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_f146e5a771be_32 29999, check_f146e5a771be_32 30000, check_f146e5a771be_32 1000000, check_f146e5a771be_32 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文
第三十六条　有下列行为之一的，由环境保护行政主管部门责令停止违法行为，并依照有关法律法规给予处罚，造成损失的应当承担赔偿责任：
（一）违反本条例第十四条第二款规定，在已经实行雨水、污水分流或埋设污水截流管道河段，将污水排入河道的；
（二）在张庄桥以上河段及两岸向外延伸1000米区域内新建、扩建污染水体项目的；
（三）向滏阳河倾倒和排放油、酸、碱类等有毒有害物质和工业废渣、垃圾及其他废弃物的。
任一情形 · 「有下列行为之一的，由环境保护行政主管部门责令停止违法行为，并依照有关法律法规给予处罚，造成损失的应当承担赔偿责任：」
-/
def check_f146e5a771be_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f146e5a771be_36 (x1 x2 x3 : Bool) :
    check_f146e5a771be_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f146e5a771be_36, and_assoc]
example : (check_f146e5a771be_36 false false false, check_f146e5a771be_36 false false true, check_f146e5a771be_36 true false false) =
    (false, true, true) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第十七条　从事燃气经营活动的企业应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
全部条件 · 「从事燃气经营活动的企业应当具备下列条件：」
-/
def check_d2e797ab5d2c_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_d2e797ab5d2c_17 (x1 x2 x3 x4 x5 : Bool) :
    check_d2e797ab5d2c_17 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_d2e797ab5d2c_17, and_assoc]
example : (check_d2e797ab5d2c_17 true true true true true, check_d2e797ab5d2c_17 true true true true false, check_d2e797ab5d2c_17 false true true true true) =
    (true, false, false) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第十八条　燃气经营者不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动。
禁止行为 · 「燃气经营者不得有下列行为：」
-/
def check_d2e797ab5d2c_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d2e797ab5d2c_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d2e797ab5d2c_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d2e797ab5d2c_18, and_assoc]
example : (check_d2e797ab5d2c_18 false false false false false false false false false, check_d2e797ab5d2c_18 false false false false false false false false true, check_d2e797ab5d2c_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第二十三条　燃气用户有权就燃气收费、服务等事项向燃气经营者进行查询，燃气经营者应当自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向价格部门、燃气主管部门以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十个工作日内予以处理。
工作日数余量 · 「自收到查询申请之日起五个工作日内」
-/
def check_d2e797ab5d2c_23 := remaining .workday 5
theorem rule_d2e797ab5d2c_23 (used : Nat) :
    (∃ r : Int, check_d2e797ab5d2c_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d2e797ab5d2c_23 .workday 4, check_d2e797ab5d2c_23 .workday 5, check_d2e797ab5d2c_23 .workday 6, check_d2e797ab5d2c_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第二十九条　燃气用户需要变更用户名称、销户、改动燃气设施、变更燃气用途以及需要停止供气的，应当向燃气经营者提出申请，对符合条件的，燃气经营者应当即时办理；办理事项不具备即时办理条件的，应当在五个工作日内予以办理；对不符合条件的，应当及时告知燃气用户。
工作日数余量 · 「五个工作日内」
-/
def check_d2e797ab5d2c_29 := remaining .workday 5
theorem rule_d2e797ab5d2c_29 (used : Nat) :
    (∃ r : Int, check_d2e797ab5d2c_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d2e797ab5d2c_29 .workday 4, check_d2e797ab5d2c_29 .workday 5, check_d2e797ab5d2c_29 .workday 6, check_d2e797ab5d2c_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第三十九条　经营和使用瓶装燃气不得有下列行为：
（一）为超过检验期限、检验不合格或者报废改装的钢瓶充装燃气；
（二）用燃气运输罐车（槽车）等移动式压力容器直接向钢瓶充装燃气；
（三）用燃气钢瓶相互转充燃气；
（四）对液化石油气钢瓶加热；
（五）随意倾倒钢瓶残液；
（六）擅自改换钢瓶检验标识；
（七）瓶装燃气的质量、计量不符合国家有关规定；
（八）法律、法规规定的其他禁止性行为。
禁止行为 · 「经营和使用瓶装燃气不得有下列行为：」
-/
def check_d2e797ab5d2c_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d2e797ab5d2c_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d2e797ab5d2c_39 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d2e797ab5d2c_39, and_assoc]
example : (check_d2e797ab5d2c_39 false false false false false false false false, check_d2e797ab5d2c_39 false false false false false false false true, check_d2e797ab5d2c_39 true false false false false false false false) =
    (false, true, true) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第四十一条　重型车辆或者大型施工机械需要通过地下敷设有燃气管道的非机动车道或者人行通道时，应当在通行地段修建承重过桥或者采取其他安全保护措施，并事先通知燃气经营者。情况紧急未能事先通知的，应当在通行后三日内通知燃气经营者。
日数余量 · 「三日内」
-/
def check_d2e797ab5d2c_41 := remaining .day 3
theorem rule_d2e797ab5d2c_41 (used : Nat) :
    (∃ r : Int, check_d2e797ab5d2c_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d2e797ab5d2c_41 .day 2, check_d2e797ab5d2c_41 .day 3, check_d2e797ab5d2c_41 .day 4, check_d2e797ab5d2c_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第四十五条　任何单位和个人都应当遵守燃气安全管理规定，不得有下列行为：
（一）擅自启动燃气储配站和调压站的燃气设备、设施；
（二）擅自开启或者关闭燃气管道上的公共阀门；
（三）擅自接通燃气管道使用燃气或者改变燃气使用性质；
（四）暂停供气的燃气用户，未经燃气经营者同意擅自启用；
（五）覆盖、涂改、毁损、擅自拆除或者移动燃气设施的安全警示标志；
（六）侵占、毁损、擅自拆除、移动燃气设施；
（七）法律、法规规定的其他事项。
禁止行为 · 「任何单位和个人都应当遵守燃气安全管理规定，不得有下列行为：」
-/
def check_d2e797ab5d2c_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d2e797ab5d2c_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d2e797ab5d2c_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d2e797ab5d2c_45, and_assoc]
example : (check_d2e797ab5d2c_45 false false false false false false false, check_d2e797ab5d2c_45 false false false false false false true, check_d2e797ab5d2c_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文
第三十条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_6106e8ddad70_30 := reached 20240601
theorem rule_6106e8ddad70_30 (d : Nat) (h : check_6106e8ddad70_30 d) (later : Nat) (le : d ≤ later) :
    check_6106e8ddad70_30 later := reached_later h le
example : ¬ check_6106e8ddad70_30 20240531 ∧ check_6106e8ddad70_30 20240601 := by
  unfold check_6106e8ddad70_30 reached
  decide

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文
第十九条　违反本条例规定，从事经营性拼装、加装、改装等影响电动自行车安全性能行为的，由市场监督管理、综合执法等有关部门责令改正，并处五千元以上五万元以下罚款。电动自行车所有人私自拼装、加装、改装的，由有关部门责令改正，并处五百元以下罚款。
违反本条例规定，驾驶拼装的电动自行车上路行驶的，由公安机关交通管理部门依法扣留并强制报废；驾驶加装、改装的电动自行车上路行驶的，由公安机关交通管理部门责令改正，并处一百元罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_780e22bf05d0_19 := inBand 500000 5000000
theorem rule_780e22bf05d0_19 (fen : Nat) :
    check_780e22bf05d0_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_780e22bf05d0_19 499999, check_780e22bf05d0_19 500000, check_780e22bf05d0_19 5000000, check_780e22bf05d0_19 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文
第二十三条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_780e22bf05d0_23 := reached 20240901
theorem rule_780e22bf05d0_23 (d : Nat) (h : check_780e22bf05d0_23 d) (later : Nat) (le : d ≤ later) :
    check_780e22bf05d0_23 later := reached_later h le
example : ¬ check_780e22bf05d0_23 20240831 ∧ check_780e22bf05d0_23 20240901 := by
  unfold check_780e22bf05d0_23 reached
  decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第十二条　从事电梯安装、改造、修理的单位应当编制安全施工方案，落实安全防护措施等现场安全生产条件，并且按照电梯设计文件和标准的要求，检查电梯机房、井道、底坑、通道等土建工程以及电梯质量，确认符合要求后，方可开始施工。
电梯安装、改造和重大修理竣工验收后三十日内，从事电梯安装、改造、修理的单位应当将电梯钥匙以及技术资料和监督检验证明移交给电梯所有权人或者其委托的电梯使用管理单位。
日数余量 · 「三十日内」
-/
def check_27b225a0a9f6_12 := remaining .day 30
theorem rule_27b225a0a9f6_12 (used : Nat) :
    (∃ r : Int, check_27b225a0a9f6_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27b225a0a9f6_12 .day 29, check_27b225a0a9f6_12 .day 30, check_27b225a0a9f6_12 .day 31, check_27b225a0a9f6_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第十三条　对电梯进行改造的，制造单位应当对改造后的电梯质量和安全性能负责，并且向电梯使用管理单位提供本条例第八条第一款规定的文件和技术资料。改造非本单位制造的电梯的，还应当在改造完成后三十日内将电梯铭牌更换为本单位的相应铭牌。
日数余量 · 「三十日内」
-/
def check_27b225a0a9f6_13 := remaining .day 30
theorem rule_27b225a0a9f6_13 (used : Nat) :
    (∃ r : Int, check_27b225a0a9f6_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27b225a0a9f6_13 .day 29, check_27b225a0a9f6_13 .day 30, check_27b225a0a9f6_13 .day 31, check_27b225a0a9f6_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第二十三条　电梯出现故障、运行异常或者存在事故隐患，需要重大修理、改造、更新的，所需资金按照以下方式筹集：
（一）已经建立住宅专项维修资金的，从住宅专项维修资金中列支；符合条件的，按照维修资金应急使用程序直接申请使用，维修资金管理部门应当在七个工作日内拨付到位；
（二）未建立住宅专项维修资金或者住宅专项维修资金不足的，电梯所有权人对费用承担有约定的，按照约定执行;没有约定或者约定不明确的，由电梯所有权人共同承担。
工作日数余量 · 「七个工作日内」
-/
def check_27b225a0a9f6_23 := remaining .workday 7
theorem rule_27b225a0a9f6_23 (used : Nat) :
    (∃ r : Int, check_27b225a0a9f6_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_27b225a0a9f6_23 .workday 6, check_27b225a0a9f6_23 .workday 7, check_27b225a0a9f6_23 .workday 8, check_27b225a0a9f6_23 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第二十八条　电梯维护保养单位发现有下列情形之一的，应当及时向特种设备安全监督管理部门报告：
（一）使用未经检验或者检验不合格电梯的；
（二）使用存在事故隐患或者已经报停、报废电梯的；
（三）违规进行电梯修理、改造的；
（四）其他严重危及电梯使用安全的行为。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当及时向特种设备安全监督管理部门报告：」
-/
def check_27b225a0a9f6_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_27b225a0a9f6_28 (x1 x2 x3 x4 : Bool) :
    check_27b225a0a9f6_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_27b225a0a9f6_28, and_assoc]
example : (check_27b225a0a9f6_28 false false false false, check_27b225a0a9f6_28 false false false true, check_27b225a0a9f6_28 true false false false) =
    (false, true, true) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第三十二条　电梯检验机构在本市首次开展电梯检验、安全评估工作之日起三十日内，应当将其从业资质、固定办公场所、检验评估人员、质量保证体系和检验评估工作相关信息书面告知市级特种设备安全监督管理部门。
日数余量 · 「三十日内」
-/
def check_27b225a0a9f6_32 := remaining .day 30
theorem rule_27b225a0a9f6_32 (used : Nat) :
    (∃ r : Int, check_27b225a0a9f6_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27b225a0a9f6_32 .day 29, check_27b225a0a9f6_32 .day 30, check_27b225a0a9f6_32 .day 31, check_27b225a0a9f6_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第三十三条　电梯安装、改造、重大修理之后，电梯检验合格有效期届满前一个月，停用一年以上或者停用超过一次定期检验周期的，电梯使用管理单位应当委托检验机构检验，合格后方可使用。
检验机构应当自收到电梯检验申请之日起三个工作日内进行审查，经审查符合检验要求的，应当按照下列规定进行检验：
（一）在三个工作日内安排对电梯安装、改造、重大修理过程的监督检验；
（二）在五个工作日内安排对电梯的定期检验；
（三）申请人对检验日期有特殊要求的，按照双方约定的检验日期进行检验；
（四）电梯经检验合格的，自检验工作完成后十个工作日内出具检验合格报告。
检验机构在完成现场检验后应当出具是否允许电梯继续使用的检验意见。
经检验不符合安全技术规范要求的，检验机构应当出具检验意见通知书，提出整改要求和整改期限；逾期未整改合格的，自整改期满之日起七个工作日内出具检验不合格报告，并书面向县级特种设备安全监督管理部门报告，特种设备安全监督管理部门应当采取必要措施，及时予以处理。
工作日数余量 · 「自收到电梯检验申请之日起三个工作日内」
-/
def check_27b225a0a9f6_33 := remaining .workday 3
theorem rule_27b225a0a9f6_33 (used : Nat) :
    (∃ r : Int, check_27b225a0a9f6_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_27b225a0a9f6_33 .workday 2, check_27b225a0a9f6_33 .workday 3, check_27b225a0a9f6_33 .workday 4, check_27b225a0a9f6_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第四十七条　特种设备安全监督管理部门及其他有关部门应当建立电梯安全投诉和举报制度，公布投诉、举报电话。
任何单位和个人发现电梯安全违法行为或者电梯存在事故隐患的，可以向特种设备安全监督管理部门和其他有关部门投诉或者举报，相关行政管理部门对接到的投诉、举报应当在五个工作日内给予答复。
工作日数余量 · 「五个工作日内」
-/
def check_27b225a0a9f6_47 := remaining .workday 5
theorem rule_27b225a0a9f6_47 (used : Nat) :
    (∃ r : Int, check_27b225a0a9f6_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_27b225a0a9f6_47 .workday 4, check_27b225a0a9f6_47 .workday 5, check_27b225a0a9f6_47 .workday 6, check_27b225a0a9f6_47 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第四十九条　特种设备安全监督管理部门在实施电梯监督检查过程中，发现有下列情形之一的，告知其他有关部门依法查处，情况严重的，报告当地人民政府：
（一）物业服务企业未按照本条例要求落实电梯日常运行维护、检验费用或者修理改造更新费用等管理规定的，告知房产管理行政主管部门督促落实；
（二）电梯机房、井道、底坑、监控用房建筑质量达不到标准要求的，或者建设单位未按照本条例规定履行管理职责的，告知建设行政主管部门依法查处；
（三）发现破坏电梯设施、危害电梯公共安全等违法行为的，告知公安机关依法查处。
任一情形 · 「特种设备安全监督管理部门在实施电梯监督检查过程中，发现有下列情形之一的，告知其他有关部门依法查处，情况严重的，报告当地人民政府：」
-/
def check_27b225a0a9f6_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_27b225a0a9f6_49 (x1 x2 x3 : Bool) :
    check_27b225a0a9f6_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_27b225a0a9f6_49, and_assoc]
example : (check_27b225a0a9f6_49 false false false, check_27b225a0a9f6_49 false false true, check_27b225a0a9f6_49 true false false) =
    (false, true, true) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十条　违反本条例规定，电梯生产单位有下列情形之一的，由市、县级特种设备安全监督管理部门责令限期改正；逾期未改正的，处三万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款：
（一）未注明电梯主要零部件设计使用年限或者次数的，或者在电梯控制系统中设置技术障碍的；
（二）电梯改造未取得电梯制造单位委托的；
（三）改造完成后未在规定时间内更换产品铭牌或者未按规定提供相关文件和技术资料的。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_27b225a0a9f6_50 := inBand 3000000 5000000
theorem rule_27b225a0a9f6_50 (fen : Nat) :
    check_27b225a0a9f6_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_27b225a0a9f6_50 2999999, check_27b225a0a9f6_50 3000000, check_27b225a0a9f6_50 5000000, check_27b225a0a9f6_50 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十一条　违反本条例规定，电梯使用管理单位有下列情形之一的，由市、县级特种设备安全监督管理部门责令限期改正，并可处二千元以上五千元以下罚款：
（一）每名电梯安全管理人员负责管理的电梯超过五十部的；
（二）未按照规定移交完整的电梯安全技术档案的。
任一情形 · 「违反本条例规定，电梯使用管理单位有下列情形之一的，由市、县级特种设备安全监督管理部门责令限期改正，并可处二千元以上五千元以下罚款：」
-/
def check_27b225a0a9f6_51 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_27b225a0a9f6_51 (x1 x2 : Bool) :
    check_27b225a0a9f6_51 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_27b225a0a9f6_51]
example : (check_27b225a0a9f6_51 false false, check_27b225a0a9f6_51 false true, check_27b225a0a9f6_51 true false) =
    (false, true, true) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十二条　违反本条例规定，电梯使用管理单位有下列行为之一的，由市、县级特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用电梯，处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款：
（一）使用电梯未按照规定办理使用登记的；
（二）未建立电梯安全技术档案或者安全技术档案不符合规定要求，或者未依法设置使用登记标志的；
（三）未制定电梯应急预案的；
（四）未在电梯轿厢内或者出入口的显著位置张贴电梯使用标志、电梯使用管理单位和维护保养单位等相关信息的；
（五）未在电梯轿厢内或者出入口的显著位置张贴电梯应急电话96365标识牌、安全注意事项、警示标志的；
（六）未设置电梯安全管理机构或者配备安全管理人员的；
（七）未对公共聚集场所和住宅小区的电梯配备视频监控设施的；
（八）电梯停用一年以上或者电梯停用超过一次定期检验周期，未按照规定封存电梯、设置警示标志或者办理相关手续的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_27b225a0a9f6_52 := inBand 2000000 5000000
theorem rule_27b225a0a9f6_52 (fen : Nat) :
    check_27b225a0a9f6_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_27b225a0a9f6_52 1999999, check_27b225a0a9f6_52 2000000, check_27b225a0a9f6_52 5000000, check_27b225a0a9f6_52 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十三条　违反本条例规定，电梯使用管理单位对乘客被困电梯轿厢未及时组织救援，导致乘客被困电梯轿厢内一小时以上的；电梯维护保养单位未实行二十四小时值班制度、接到平台调度或者报警，电梯维护保养人员未在规定时间到达现场实施救援的，由市、县级特种设备安全监督管理部门处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_27b225a0a9f6_53 := inBand 1000000 2000000
theorem rule_27b225a0a9f6_53 (fen : Nat) :
    check_27b225a0a9f6_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_27b225a0a9f6_53 999999, check_27b225a0a9f6_53 1000000, check_27b225a0a9f6_53 2000000, check_27b225a0a9f6_53 2000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十四条　违反本条例规定，公共交通场所电梯未委托电梯制造单位或者其授权的单位进行维护保养的，由市、县级特种设备安全监督管理部门责令使用管理单位限期改正，逾期不改的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_27b225a0a9f6_54 := inBand 1000000 3000000
theorem rule_27b225a0a9f6_54 (fen : Nat) :
    check_27b225a0a9f6_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_27b225a0a9f6_54 999999, check_27b225a0a9f6_54 1000000, check_27b225a0a9f6_54 3000000, check_27b225a0a9f6_54 3000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十五条　违反本条例规定，物业服务企业未每年公布电梯运行维护费用收支情况的，由市、县级房产管理行政主管部门责令限期改正；逾期不改的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_27b225a0a9f6_55 := inBand 500000 1000000
theorem rule_27b225a0a9f6_55 (fen : Nat) :
    check_27b225a0a9f6_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_27b225a0a9f6_55 499999, check_27b225a0a9f6_55 500000, check_27b225a0a9f6_55 1000000, check_27b225a0a9f6_55 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十六条　违反本条例规定，电梯维护保养单位有下列情形之一的，由市、县级特种设备安全监督管理部门责令限期改正，并可处五千元以上一万元以下罚款：
（一）未按照规定在业务所在地配备固定办公场所以及必要的仪器设备和交通工具的；
（二）未按照规定向特种设备安全监督管理部门备案的；
（三）对电梯进行维护保养时，电梯维护保养人员少于二人或者每名维护保养人员负责维护保养的电梯超过三十部的；
（四）未向市级特种设备安全监管部门提交年度电梯维护保养质量和安全情况报告；
（五）未制定电梯事故应急预案或者未每年组织救援演练的。
任一情形 · 「违反本条例规定，电梯维护保养单位有下列情形之一的，由市、县级特种设备安全监督管理部门责令限期改正，并可处五千元以上一万元以下罚款：」
-/
def check_27b225a0a9f6_56 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_27b225a0a9f6_56 (x1 x2 x3 x4 x5 : Bool) :
    check_27b225a0a9f6_56 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_27b225a0a9f6_56, and_assoc]
example : (check_27b225a0a9f6_56 false false false false false, check_27b225a0a9f6_56 false false false false true, check_27b225a0a9f6_56 true false false false false) =
    (false, true, true) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十七条　违反本条例规定，电梯维护保养单位有下列情形之一的，由市、县级特种设备安全监督管理部门责令限期改正，处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款；逾期未改正或者情节特别严重的，处五万元以上十万元以下罚款：
（一）未按照安全技术规范及相关标准的要求进行维护保养，或者使用已经报废或者不符合安全技术规范的零部件、设置技术障碍的；
（二）未每年组织对维护保养人员的安全教育与培训的；
（三）未建立维护保养档案的；
（四）未按照规定对电梯进行自行检查的；
（五）发现电梯使用管理单位使用未经检验、检验不合格、存在事故隐患或者已经报停、报废电梯以及违规进行电梯修理、改造，未及时向特种设备安全监督管理部门报告的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_27b225a0a9f6_57 := inBand 1000000 3000000
theorem rule_27b225a0a9f6_57 (fen : Nat) :
    check_27b225a0a9f6_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_27b225a0a9f6_57 999999, check_27b225a0a9f6_57 1000000, check_27b225a0a9f6_57 3000000, check_27b225a0a9f6_57 3000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十八条　违反本条例规定，电梯维护保养单位转包、分包或者变相转包电梯维护保养业务的，由市、县级特种设备安全监督管理部门处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_27b225a0a9f6_58 := inBand 3000000 5000000
theorem rule_27b225a0a9f6_58 (fen : Nat) :
    check_27b225a0a9f6_58 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_27b225a0a9f6_58 2999999, check_27b225a0a9f6_58 3000000, check_27b225a0a9f6_58 5000000, check_27b225a0a9f6_58 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第五十九条　违反本条例第三十三条，电梯检验机构及其检验检测人员未按照规定开展相应工作的，由特种设备安全监督管理的部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_27b225a0a9f6_59 := inBand 1000000 3000000
theorem rule_27b225a0a9f6_59 (fen : Nat) :
    check_27b225a0a9f6_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_27b225a0a9f6_59 999999, check_27b225a0a9f6_59 1000000, check_27b225a0a9f6_59 3000000, check_27b225a0a9f6_59 3000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第六十二条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_27b225a0a9f6_62 := reached 20190701
theorem rule_27b225a0a9f6_62 (d : Nat) (h : check_27b225a0a9f6_62 d) (later : Nat) (le : d ≤ later) :
    check_27b225a0a9f6_62 later := reached_later h le
example : ¬ check_27b225a0a9f6_62 20190630 ∧ check_27b225a0a9f6_62 20190701 := by
  unfold check_27b225a0a9f6_62 reached
  decide

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文
第三十五条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_d3dc80683c58_35 := reached 20241101
theorem rule_d3dc80683c58_35 (d : Nat) (h : check_d3dc80683c58_35 d) (later : Nat) (le : d ≤ later) :
    check_d3dc80683c58_35 later := reached_later h le
example : ¬ check_d3dc80683c58_35 20241031 ∧ check_d3dc80683c58_35 20241101 := by
  unfold check_d3dc80683c58_35 reached
  decide

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文
第四十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_4c1e339b97ca_40 := reached 20240101
theorem rule_4c1e339b97ca_40 (d : Nat) (h : check_4c1e339b97ca_40 d) (later : Nat) (le : d ≤ later) :
    check_4c1e339b97ca_40 later := reached_later h le
example : ¬ check_4c1e339b97ca_40 20231231 ∧ check_4c1e339b97ca_40 20240101 := by
  unfold check_4c1e339b97ca_40 reached
  decide

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文
第十二条　市、县级人民政府及其有关部门应当对非法排污、设障、捕捞、养殖、采砂、采矿、围垦、侵占渠道岸线等活动进行清理整治，防止水域污染、水土流失、渠道淤积，维护堤防安全，保持渠道通畅。在跃峰渠工程管理范围和安全保护范围内禁止下列行为：
（一）侵占、毁坏跃峰渠堤防、护岸、防汛、水文监测、水文地质监测等工程设施的；
（二）从事影响跃峰渠运行和危害跃峰渠安全的爆破、打井、采石、取土等活动的；
（三）擅自移动、损毁保护标志或者界桩的；
（四）在渠道内倾倒垃圾、废渣的；
（五）在渠道内修建碍航、阻水及有危害的导流、挑流工程和种植高秆作物或者林木的；
（六）向渠道内排放超标准污水或者弃置固体废物的；
（七）设置拦河渔具的；
（八）在堤防和护渠地建房、放牧、开渠、打井、挖窖、葬坟、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动的；
（九）法律法规规定的其他违法行为。
禁止行为 · 「在跃峰渠工程管理范围和安全保护范围内禁止下列行为：」
-/
def check_caa4d2abf55d_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_caa4d2abf55d_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_caa4d2abf55d_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_caa4d2abf55d_12, and_assoc]
example : (check_caa4d2abf55d_12 false false false false false false false false false, check_caa4d2abf55d_12 false false false false false false false false true, check_caa4d2abf55d_12 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文
第十九条　违反本条例第八条规定，单位和个人侵占跃峰渠工程管理范围内国有土地管理权和使用权的，由市、县级人民政府水行政主管部门责令其纠正违法行为，没收违法所得，限期排除障碍或者采取补救措施，可以并处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_caa4d2abf55d_19 := inBand 50000 500000
theorem rule_caa4d2abf55d_19 (fen : Nat) :
    check_caa4d2abf55d_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_caa4d2abf55d_19 49999, check_caa4d2abf55d_19 50000, check_caa4d2abf55d_19 500000, check_caa4d2abf55d_19 500001) =
    (false, true, true, false) := by decide

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文
第二十条　违反本条例第九条规定，擅自在跃峰渠工程管理范围内从事工程建设活动的，由市、县级人民政府水行政主管部门依据职权，责令其纠正违法行为，采取补救措施，可以并处一万元以上五万元以下的罚款；工程设施严重影响防洪时，责令限期拆除，逾期不拆除的强行拆除，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_caa4d2abf55d_20 := inBand 1000000 5000000
theorem rule_caa4d2abf55d_20 (fen : Nat) :
    check_caa4d2abf55d_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_caa4d2abf55d_20 999999, check_caa4d2abf55d_20 1000000, check_caa4d2abf55d_20 5000000, check_caa4d2abf55d_20 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文
第二十一条　违反本条例第十二条第一项、第二项规定，有下列行为之一，构成犯罪的，依照刑法的有关规定追究刑事责任；尚不够刑事处罚的，由市、县级人民政府水行政主管部门依据职权，责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任：
（一）侵占、毁坏跃峰渠堤防、护岸等有关设施，毁坏防汛、水文监测、水文地质监测设施的；
（二）在跃峰渠工程管理范围和安全保护范围内，从事影响跃峰渠运行和危害跃峰渠安全的爆破、打井、采石、取土等活动的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_caa4d2abf55d_21 := inBand 1000000 5000000
theorem rule_caa4d2abf55d_21 (fen : Nat) :
    check_caa4d2abf55d_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_caa4d2abf55d_21 999999, check_caa4d2abf55d_21 1000000, check_caa4d2abf55d_21 5000000, check_caa4d2abf55d_21 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文
第二十三条　违反本条例第十二条第四项、第五项规定，在渠道内倾倒垃圾、废渣，修建碍航、阻水及有危害的导流、挑流工程和种植高秆作物或者林木的，由市、县级人民政府水行政主管部门依据职权，责令其纠正违法行为，采取补救措施，可以并处五百元以上五万元以下的罚款；严重影响防洪的，限期拆除，逾期不拆除的强行拆除，所需费用由违法者承担；对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「五百元以上五万元以下的罚款」
-/
def check_caa4d2abf55d_23 := inBand 50000 5000000
theorem rule_caa4d2abf55d_23 (fen : Nat) :
    check_caa4d2abf55d_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 4950000 :=
  offset_iff 50000 5000000 fen (by decide)
example : (check_caa4d2abf55d_23 49999, check_caa4d2abf55d_23 50000, check_caa4d2abf55d_23 5000000, check_caa4d2abf55d_23 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文
第三十条　违反本条例规定，有下列行为之一的，责令停止违法行为，限期恢复原状、清除障碍或者采取其他补救措施，对防洪工程设施造成损坏的，应当赔偿损失，并可以按照下列规定处以罚款：
（一）违反本条例第十八条第一款和第三款的，处一万元以上十万元以下罚款；
（二）违反本条例第十九条的，处五万元以下罚款；
（三）在防洪工程管理和保护范围内进行危害防洪工程设施安全的爆破、打井、采石等活动，危害轻微的，处一万元以上二万元以下罚款；危害严重的，处二万元以上五万元以下罚款；
（四）在防洪工程管理范围内种植阻碍行洪的林木和高秆作物，倾倒垃圾、桔杆、渣土及其他废弃物或者沉船的，处五万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，责令停止违法行为，限期恢复原状、清除障碍或者采取其他补救措施，对防洪工程设施造成损坏的，应当赔偿损失，并可以按照下列规定处以罚款：」
-/
def check_2870ed6439a8_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2870ed6439a8_30 (x1 x2 x3 x4 : Bool) :
    check_2870ed6439a8_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2870ed6439a8_30, and_assoc]
example : (check_2870ed6439a8_30 false false false false, check_2870ed6439a8_30 false false false true, check_2870ed6439a8_30 true false false false) =
    (false, true, true) := by decide

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文
第三十一条　在防洪工程管理范围内，有下列行为之一的，责令停止违法行为，没收违法所得，限期恢复原状或者采取其他补救措施；不恢复原状也不采取其他补救措施的，代为恢复原状，所需费用由违法者承担，并可以按照下列规定处以罚款：
（一）未经批准或者不按照批准的范围和作业方式，在河道管理范围内采砂、取土，有违法所得的，处相当于违法所得二倍以下最高不超过五万元的罚款；没有违法所得，少量取用的，处五百元以下罚款，取用数量较大的，处五百元以上一万元以下罚款；在堤防上取土，危害较轻的，处一万元以下罚款，危害严重的，处一万元以上五万元以下罚款；
（二）侵占水库库容、擅自围垦河道、在河道内进行开采发掘，危害较轻的，处一万元以上二万元以下罚款；危害严重的，处二万元以上五万元以下罚款；
（三）未经批准或者未按照审查批准的位置、界限，在河道管理范围内从事建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线等工程设施，对防洪工程设施安全影响较轻的，处一万元以上五万元以下罚款；影响严重的，处五万元以上十万元以下罚款。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def check_2870ed6439a8_31 := inBand 50000 1000000
theorem rule_2870ed6439a8_31 (fen : Nat) :
    check_2870ed6439a8_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_2870ed6439a8_31 49999, check_2870ed6439a8_31 50000, check_2870ed6439a8_31 1000000, check_2870ed6439a8_31 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文
第三十二条　在防洪工程管理范围内，有下列行为之一的，责令停止违法行为，限期清除障碍或者采取其他补救措施，逾期不清除或者不采取补救措施的，强行清除，所需费用由违法者承担，并可以按照下列规定处以罚款：
（一）堆放物料、挖筑鱼塘、设置拦河渔具、擅自在水库水面进行网箱养鱼的，处二万元以下罚款；
（二）在堤防和护堤地建房及修建围堤、阻水渠道、阻水道路等妨碍行洪的建筑物、构筑物，危害较轻的，处一万元以上二万元以下罚款；危害严重的，处二万元以上十万元以下罚款。
任一情形 · 「在防洪工程管理范围内，有下列行为之一的，责令停止违法行为，限期清除障碍或者采取其他补救措施，逾期不清除或者不采取补救措施的，强行清除，所需费用由违法者承担，并可以按照下列规定处以罚款：」
-/
def check_2870ed6439a8_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2870ed6439a8_32 (x1 x2 : Bool) :
    check_2870ed6439a8_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2870ed6439a8_32]
example : (check_2870ed6439a8_32 false false, check_2870ed6439a8_32 false true, check_2870ed6439a8_32 true false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
