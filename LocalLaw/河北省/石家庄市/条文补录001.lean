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

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文
第五十一条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_39923fbda589_51 := reached 20181101
theorem rule_39923fbda589_51 (d : Nat) (h : check_39923fbda589_51 d) (later : Nat) (le : d ≤ later) :
    check_39923fbda589_51 later := reached_later h le
example : ¬ check_39923fbda589_51 20181031 ∧ check_39923fbda589_51 20181101 := by
  unfold check_39923fbda589_51 reached
  decide

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文
第六十六条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_cc0a9c3d7703_66 := reached 20230501
theorem rule_cc0a9c3d7703_66 (d : Nat) (h : check_cc0a9c3d7703_66 d) (later : Nat) (le : d ≤ later) :
    check_cc0a9c3d7703_66 later := reached_later h le
example : ¬ check_cc0a9c3d7703_66 20230430 ∧ check_cc0a9c3d7703_66 20230501 := by
  unfold check_cc0a9c3d7703_66 reached
  decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第十条　需要接入供热公共管网的用热项目，建设单位应当在项目开工前向相关供热单位申请用热报装服务。申请报装需提交以下资料：
（一）供热主管部门出具的项目供热用热说明；
（二）施工图设计文件审查合格书；
（三）项目总平面图、项目热力管网设计图、热力站设计图、楼宇供热设计图；
(四）符合报装条件的用热项目，供热单位应当在收到相关资料后十个工作日内办理完毕；对资料不全的，应当一次性告知所需材料；对不符合条件的，应当说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_9320edbd03ef_10 := remaining .workday 10
theorem rule_9320edbd03ef_10 (used : Nat) :
    (∃ r : Int, check_9320edbd03ef_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9320edbd03ef_10 .workday 9, check_9320edbd03ef_10 .workday 10, check_9320edbd03ef_10 .workday 11, check_9320edbd03ef_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第二十五条　供热单位确需停业的，应当在当年供热开始之日六个月前向供热主管部门提出申请，供热主管部门应当自收到申请之日起二十个工作日内作出是否批准的决定。
经批准停业的供热单位应当对供热范围内的热用户、热费以及设施管护等事宜作出妥善安排，并在当年供热开始之日三个月前与承接的供热单位完成供热设施及技术档案、用户资料、热费等事项的交接工作，同时书面报告供热主管部门。
工作日数余量 · 「自收到申请之日起二十个工作日内」
-/
def check_9320edbd03ef_25 := remaining .workday 20
theorem rule_9320edbd03ef_25 (used : Nat) :
    (∃ r : Int, check_9320edbd03ef_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_9320edbd03ef_25 .workday 19, check_9320edbd03ef_25 .workday 20, check_9320edbd03ef_25 .workday 21, check_9320edbd03ef_25 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第五十三条　建设单位违反本条例第九条第二款规定，擅自变更供热方式的，给予警告，责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_9320edbd03ef_53 := inBand 5000000 20000000
theorem rule_9320edbd03ef_53 (fen : Nat) :
    check_9320edbd03ef_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9320edbd03ef_53 4999999, check_9320edbd03ef_53 5000000, check_9320edbd03ef_53 20000000, check_9320edbd03ef_53 20000001) =
    (false, true, true, false) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第五十四条　供热单位违反本条例第十七条第二款规定的，责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；造成严重后果的，处二十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_9320edbd03ef_54 := inBand 5000000 20000000
theorem rule_9320edbd03ef_54 (fen : Nat) :
    check_9320edbd03ef_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9320edbd03ef_54 4999999, check_9320edbd03ef_54 5000000, check_9320edbd03ef_54 20000000, check_9320edbd03ef_54 20000001) =
    (false, true, true, false) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第五十六条　违反本条例第二十三条第二项至第六项任意一项规定的，责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9320edbd03ef_56 := inBand 300000 1000000
theorem rule_9320edbd03ef_56 (fen : Nat) :
    check_9320edbd03ef_56 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9320edbd03ef_56 299999, check_9320edbd03ef_56 300000, check_9320edbd03ef_56 1000000, check_9320edbd03ef_56 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第五十七条　供热单位违反本条例第二十四条第一项或者第二项规定的，依法终止特许经营协议，取消其特许经营权；违反第三项至第五项任意一项规定的，责令停止违法行为，处十万元以上五十万元以下罚款；给热用户造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_9320edbd03ef_57 := inBand 10000000 50000000
theorem rule_9320edbd03ef_57 (fen : Nat) :
    check_9320edbd03ef_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_9320edbd03ef_57 9999999, check_9320edbd03ef_57 10000000, check_9320edbd03ef_57 50000000, check_9320edbd03ef_57 50000001) =
    (false, true, true, false) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第六十三条　本条例自2022年10月10日起施行。
施行日 · 「本条例自2022年10月10日起施行。」
-/
def check_9320edbd03ef_63 := reached 20221010
theorem rule_9320edbd03ef_63 (d : Nat) (h : check_9320edbd03ef_63 d) (later : Nat) (le : d ≤ later) :
    check_9320edbd03ef_63 later := reached_later h le
example : ¬ check_9320edbd03ef_63 20221009 ∧ check_9320edbd03ef_63 20221010 := by
  unfold check_9320edbd03ef_63 reached
  decide

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文
第三十九条　违反本条例规定，提供经营服务的停车设施经营者未按要求将相关信息接入、上传全市机动车停车综合管理服务平台的，由公安机关交通管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b966712276a8_39 := inBand 200000 1000000
theorem rule_b966712276a8_39 (fen : Nat) :
    check_b966712276a8_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b966712276a8_39 199999, check_b966712276a8_39 200000, check_b966712276a8_39 1000000, check_b966712276a8_39 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文
第四十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_b966712276a8_42 := reached 20250501
theorem rule_b966712276a8_42 (d : Nat) (h : check_b966712276a8_42 d) (later : Nat) (le : d ≤ later) :
    check_b966712276a8_42 later := reached_later h le
example : ¬ check_b966712276a8_42 20250430 ∧ check_b966712276a8_42 20250501 := by
  unfold check_b966712276a8_42 reached
  decide

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文
第四十七条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_538ab0144956_47 := reached 20220501
theorem rule_538ab0144956_47 (d : Nat) (h : check_538ab0144956_47 d) (later : Nat) (le : d ≤ later) :
    check_538ab0144956_47 later := reached_later h le
example : ¬ check_538ab0144956_47 20220430 ∧ check_538ab0144956_47 20220501 := by
  unfold check_538ab0144956_47 reached
  decide

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文
第二十一条　违反本条例第十条第二项至第六项规定，由城市管理综合执法部门责令其纠正违法行为、限期改正、采取补救措施，并处以罚款：
（一）随地吐痰、便溺，乱扔废弃物的，处以十元以上五十元以下罚款；
（二）在公共场所非法张贴、涂写、刻画及挂置宣传物品，随意发放小广告的，处以五十元以上二百元以下罚款；
（三）在公共场所任意堆放杂物，私搭乱建，私占、损坏绿地的，按占地面积每平米处以十元以上五十元以下罚款；
（四）违规占道经营、沿街摆放的，处以五十元以上二百元以下罚款；情节严重的，处以二百元以上五百元以下罚款；
（五）携带犬只不及时清除在公共场所产生的排泄物的，处以五十元罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c660a187536d_21 := inBand 20000 50000
theorem rule_c660a187536d_21 (fen : Nat) :
    check_c660a187536d_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c660a187536d_21 19999, check_c660a187536d_21 20000, check_c660a187536d_21 50000, check_c660a187536d_21 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文
第三十条　本条例自　2018年7月1日起施行。
施行日 · 「本条例自2018年7月1日起施行。」
-/
def check_c660a187536d_30 := reached 20180701
theorem rule_c660a187536d_30 (d : Nat) (h : check_c660a187536d_30 d) (later : Nat) (le : d ≤ later) :
    check_c660a187536d_30 later := reached_later h le
example : ¬ check_c660a187536d_30 20180630 ∧ check_c660a187536d_30 20180701 := by
  unfold check_c660a187536d_30 reached
  decide

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文
第四十条　游客应当文明游园，遵守公园秩序，爱护公园设施、动植物和环境卫生，不得有下列行为：
（一）乱扔垃圾、乱贴乱画，采挖植物，攀爬树木，盗窃、损坏花草树木；
（二）甩鞭子、打陀螺、打弹弓，在非指定区域游泳、滑冰、垂钓、进行球类运动、轮滑、抖空竹、放风筝、释放飞行器、露营；
（三）露天烧烤、放飞孔明灯、燃放烟花爆竹，焚烧树叶、垃圾或者其他物品；
（四）恐吓、投打、伤害动物或者在非投喂区投喂动物，擅自放生动物或者种植园外植物；
（五）擅自摆摊设点、兜售商品、悬挂标语、散发宣传品；
（六）侵占、圈占公园用地，擅自采石取土，盗窃、损坏园林设施；
（七）其他违反法律法规、违背公序良俗或者妨碍公园管理和他人游憩的不当行为。
禁止行为 · 「游客应当文明游园，遵守公园秩序，爱护公园设施、动植物和环境卫生，不得有下列行为：」
-/
def check_89b2e074d9b3_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_89b2e074d9b3_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_89b2e074d9b3_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_89b2e074d9b3_40, and_assoc]
example : (check_89b2e074d9b3_40 false false false false false false false, check_89b2e074d9b3_40 false false false false false false true, check_89b2e074d9b3_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第十八条　养犬人应当符合下列条件：
（一）具有完全民事行为能力；
（二）有固定的住所或者独自使用的住宅、场地；
（三）无遗弃犬只的记录；
（四）五年内无因养犬违法行为被没收犬只或者受到三次以上行政处罚的记录；
（五）法律、法规规定的其他条件。
全部条件 · 「养犬人应当符合下列条件：」
-/
def check_f99258281e6d_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_f99258281e6d_18 (x1 x2 x3 x4 x5 : Bool) :
    check_f99258281e6d_18 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_f99258281e6d_18, and_assoc]
example : (check_f99258281e6d_18 true true true true true, check_f99258281e6d_18 true true true true false, check_f99258281e6d_18 false true true true true) =
    (true, false, false) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第二十一条　重点管理区的养犬人应当向所在县（市、区）公安机关申请办理养犬登记证。
个人办理的，应当提交下列材料：
（一）居民身份证；
（二）户口簿或者居住证、居留证；
（三）房产证明或者房屋租赁合同；
（四）犬只全身电子照片；
（五）犬只狂犬病免疫证明。
对符合条件的，公安机关应当自收到养犬登记申办材料之日起五个工作日内予以审核并及时发放养犬登记证，发放犬牌；不予登记的，应当及时反馈理由。提供虚假材料或者信息骗取的养犬登记证无效。
工作日数余量 · 「自收到养犬登记申办材料之日起五个工作日内」
-/
def check_f99258281e6d_21 := remaining .workday 5
theorem rule_f99258281e6d_21 (used : Nat) :
    (∃ r : Int, check_f99258281e6d_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f99258281e6d_21 .workday 4, check_f99258281e6d_21 .workday 5, check_f99258281e6d_21 .workday 6, check_f99258281e6d_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第二十二条　本条例实施前，在重点管理区内已经办理犬只准养证的养犬人，应当自本条例实施后九十日内持犬只狂犬病免疫证明到公安机关换领养犬登记证。
日数余量 · 「九十日内」
-/
def check_f99258281e6d_22 := remaining .day 90
theorem rule_f99258281e6d_22 (used : Nat) :
    (∃ r : Int, check_f99258281e6d_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_f99258281e6d_22 .day 89, check_f99258281e6d_22 .day 90, check_f99258281e6d_22 .day 91, check_f99258281e6d_22 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第二十三条　重点管理区内，有下列情形之一的，养犬人应当办理养犬登记的变更、注销手续：
（一）养犬人的姓名、地址、联系方式变更的，应当自变更之日起十五日内办理变更登记；
（二）饲养的犬只出售或者赠与他人的，原养犬人、买受人或者受赠人应当在三十日内办理变更登记；
（三）养犬人丧失养犬条件的，应当自丧失养犬条件之日起十五日内办理注销登记；
（四）饲养的犬只死亡、丢失的，应当自犬只死亡或者确认丢失之日起十五日内办理注销登记；
（五）养犬人放弃所饲养犬只的，应当将犬只送交犬只留置场所，并在送交之日起十五日内办理注销登记。
养犬登记证、犬牌遗失或者损毁的，应当自遗失或者损毁之日起十五日内到公安机关申请补发。
日数余量 · 「自变更之日起十五日内」
-/
def check_f99258281e6d_23 := remaining .day 15
theorem rule_f99258281e6d_23 (used : Nat) :
    (∃ r : Int, check_f99258281e6d_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f99258281e6d_23 .day 14, check_f99258281e6d_23 .day 15, check_f99258281e6d_23 .day 16, check_f99258281e6d_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第四十一条　未按规定对饲养的犬只进行犬狂犬病免疫接种的，由农业农村部门依照《中华人民共和国动物防疫法》的有关规定，责令限期改正，可以处一百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托的动物诊疗机构代为犬只进行犬狂犬病免疫接种，所需费用由违法行为人承担。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_f99258281e6d_41 := inBand 10000 100000
theorem rule_f99258281e6d_41 (fen : Nat) :
    check_f99258281e6d_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_f99258281e6d_41 9999, check_f99258281e6d_41 10000, check_f99258281e6d_41 100000, check_f99258281e6d_41 100001) =
    (false, true, true, false) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第四十二条　养犬人违反本条例规定，有下列行为的，由公安机关按照下列规定处理：
（一）超过规定数量养犬的，责令改正；逾期拒不改正的，没收犬只。
（二）在重点管理区饲养烈性犬、大型犬的，处一千元以上二千元以下罚款，没收犬只。
（三）未办理养犬登记的，责令五日内补办手续，可以并处五百元以上一千元以下罚款；逾期未办理的，没收犬只。
（四）未按规定办理变更、注销手续的，予以警告，责令限期补办手续；逾期不补办的，处一百元以上五百元以下罚款。
（五）未按照规定的要求和时间年检的，或者违反第二十三条第二款规定不及时申请补发养犬登记证、犬牌的，予以警告，责令限期改正；逾期不改的，没收犬只，吊销养犬登记证。
（六）提供虚假材料或者信息骗取养犬登记证的，撤销养犬登记证，处二百元罚款。
（七）放任犬只自行出户，或者携带犬只外出未对犬只佩戴犬牌、嘴罩（套），未用束犬绳(链)牵领或者束犬绳(链)不合标准的，处警告，并处五十元以上二百元以下罚款。
（八）饲养犬只干扰他人正常生活的，依照《中华人民共和国治安管理处罚法》的有关规定，处警告；警告后不改正的，或者放任犬只恐吓他人的，处二百元以上五百元以下罚款。
（九）虐待犬只的，予以警告，责令改正，拒不改正的处二百元以上五百元以下罚款；遗弃犬只的，责令改正，拒不改正的按照每只处五百元罚款。
（十）组织、参与斗犬活动的，没收犬只，并处五百元以上一千元以下罚款。
（十一）单位或者个人饲养的犬只伤害他人的，予以警告，对个人并处一千元以上二千元以下罚款，对单位并处三千元以上五千元以下罚款；犬只两次以上伤害他人或者一次伤害两人以上的，或者有其他严重情节的，没收犬只并吊销养犬登记证，对个人并处三千元以上五千元以下罚款，对单位并处五千元以上一万元以下罚款。
犬只伤人后，养犬人未立即将被伤害人送至医疗机构就医的，或者不先行垫付全部医疗费用的，没收犬只并吊销养犬登记证，对个人可以并处三千元以上五千元以下罚款，对单位可以并处五千元以上一万元以下罚款。
（十二）在重点管理区驱使、放任犬只在公共水域洗澡、游泳的，责令立即改正；拒不改正的，处一百元以上二百元以下罚款。
（十三）遛犬时不避让他人的，予以警告，责令改正，可以并处五十元罚款；再次违反规定的，处一百元以上二百元以下罚款；多次违反规定或者造成不良影响的，可以没收犬只并吊销养犬登记证。
（十四）未按规定携犬乘坐电梯的，予以警告，责令改正；再次违反规定的，处五十元以上二百元以下罚款；多次违反规定的，处二百元以上五百元以下罚款；屡教不改的，可以没收犬只并吊销养犬登记证。
（十五）在住宅小区的公共通道、楼道、楼顶、绿地、地下室等公共区域养犬的，责令改正，处二百元以上五百元以下罚款；逾期拒不改正的，没收犬只。
（十六）携带犬只进入本条例规定的禁止进入场所的，责令改正，处五十元罚款；拒不改正的，处每只五百元罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_f99258281e6d_42 := inBand 10000 50000
theorem rule_f99258281e6d_42 (fen : Nat) :
    check_f99258281e6d_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_f99258281e6d_42 9999, check_f99258281e6d_42 10000, check_f99258281e6d_42 50000, check_f99258281e6d_42 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第四十四条　条养犬人、犬只诊疗机构未将犬只尸体送交相关机构进行无害化处理的，由农业农村部门依照《中华人民共和国动物防疫法》的有关规定，责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_f99258281e6d_44 := inBand 300000 3000000
theorem rule_f99258281e6d_44 (fen : Nat) :
    check_f99258281e6d_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_f99258281e6d_44 299999, check_f99258281e6d_44 300000, check_f99258281e6d_44 3000000, check_f99258281e6d_44 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第四十五条　条伪造、变造、买卖养犬登记证、犬牌的，由公安机关予以收缴，没收违法所得，并依照《中华人民共和国治安管理处罚法》的有关规定予以处罚；冒用养犬登记证、犬牌的，予以收缴，责令五日内补办手续，可以并处五百元以上一千元以下罚款；逾期未办理的，没收犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f99258281e6d_45 := inBand 50000 100000
theorem rule_f99258281e6d_45 (fen : Nat) :
    check_f99258281e6d_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f99258281e6d_45 49999, check_f99258281e6d_45 50000, check_f99258281e6d_45 100000, check_f99258281e6d_45 100001) =
    (false, true, true, false) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第四十六条　在重点管理区内从事犬只经营性养殖活动的，由公安机关予以取缔，没收违法所得，并处违法所得三倍以上五倍以下罚款。
在重点管理区道路、广场摆摊设点从事犬只销售活动的，由城市管理综合行政执法部门依法查处；在重点管理区其他区域从事犬只销售活动的，由公安机关责令改正，并处一千元以上二千元以下罚款，可以没收犬只。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_f99258281e6d_46 := inBand 100000 200000
theorem rule_f99258281e6d_46 (fen : Nat) :
    check_f99258281e6d_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_f99258281e6d_46 99999, check_f99258281e6d_46 100000, check_f99258281e6d_46 200000, check_f99258281e6d_46 200001) =
    (false, true, true, false) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第四十九条　本条例施行后，养犬人已经饲养的犬只属于禁养范围的，应当在三十日内将犬只自行处置。
日数余量 · 「三十日内」
-/
def check_f99258281e6d_49 := remaining .day 30
theorem rule_f99258281e6d_49 (used : Nat) :
    (∃ r : Int, check_f99258281e6d_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f99258281e6d_49 .day 29, check_f99258281e6d_49 .day 30, check_f99258281e6d_49 .day 31, check_f99258281e6d_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第五十一条　本条例自2022年6月15日起施行。
施行日 · 「本条例自2022年6月15日起施行。」
-/
def check_f99258281e6d_51 := reached 20220615
theorem rule_f99258281e6d_51 (d : Nat) (h : check_f99258281e6d_51 d) (later : Nat) (le : d ≤ later) :
    check_f99258281e6d_51 later := reached_later h le
example : ¬ check_f99258281e6d_51 20220614 ∧ check_f99258281e6d_51 20220615 := by
  unfold check_f99258281e6d_51 reached
  decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第十二条　设置再生资源固定回收站（点）应当具备下列条件：
（一）有符合规定的场所；
（二）有围墙、顶棚等必要的防扩散、防渗漏设施；
（三）有检定合格且未超过检定周期的计量器具；
（四）安全生产、消防、市容环卫和环境保护等法律、法规规定的其他条件。
全部条件 · 「设置再生资源固定回收站（点）应当具备下列条件：」
-/
def check_ec3a1caf3f7f_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_ec3a1caf3f7f_12 (x1 x2 x3 x4 : Bool) :
    check_ec3a1caf3f7f_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_ec3a1caf3f7f_12, and_assoc]
example : (check_ec3a1caf3f7f_12 true true true true, check_ec3a1caf3f7f_12 true true true false, check_ec3a1caf3f7f_12 false true true true) =
    (true, false, false) := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第十六条　回收生产性废旧金属的再生资源回收企业和回收非生产性废旧金属的再生资源回收经营者，应当在取得营业执照后十五日内，向所在地县级人民政府公安机关备案。
日数余量 · 「十五日内」
-/
def check_ec3a1caf3f7f_16 := remaining .day 15
theorem rule_ec3a1caf3f7f_16 (used : Nat) :
    (∃ r : Int, check_ec3a1caf3f7f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ec3a1caf3f7f_16 .day 14, check_ec3a1caf3f7f_16 .day 15, check_ec3a1caf3f7f_16 .day 16, check_ec3a1caf3f7f_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第二十九条　违反本条例规定，设置再生资源固定回收站（点）不符合有围墙、顶棚等必要的防扩散、防渗漏设施要求的，由再生资源回收管理部门责令限期改正；逾期不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_ec3a1caf3f7f_29 := inBand 20000 50000
theorem rule_ec3a1caf3f7f_29 (fen : Nat) :
    check_ec3a1caf3f7f_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ec3a1caf3f7f_29 19999, check_ec3a1caf3f7f_29 20000, check_ec3a1caf3f7f_29 50000, check_ec3a1caf3f7f_29 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第三十条　违反本条例规定，在分拣中心以外进行专业化和规模化再生资源的拆解、剪切、破碎、清洗等初加工活动的，由再生资源回收管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ec3a1caf3f7f_30 := inBand 100000 500000
theorem rule_ec3a1caf3f7f_30 (fen : Nat) :
    check_ec3a1caf3f7f_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ec3a1caf3f7f_30 99999, check_ec3a1caf3f7f_30 100000, check_ec3a1caf3f7f_30 500000, check_ec3a1caf3f7f_30 500001) =
    (false, true, true, false) := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第三十三条　本条例自2025年6月28日起施行。
施行日 · 「本条例自2025年6月28日起施行。」
-/
def check_ec3a1caf3f7f_33 := reached 20250628
theorem rule_ec3a1caf3f7f_33 (d : Nat) (h : check_ec3a1caf3f7f_33 d) (later : Nat) (le : d ≤ later) :
    check_ec3a1caf3f7f_33 later := reached_later h le
example : ¬ check_ec3a1caf3f7f_33 20250627 ∧ check_ec3a1caf3f7f_33 20250628 := by
  unfold check_ec3a1caf3f7f_33 reached
  decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第十五条　开办出租汽车客运企业的，应持相关资质证明材料，向所在地县级以上道路运输管理机构提出申请，经受理申请的机构初审，报市级道路运输管理机构审核。市级道路运输管理机构应于受理申请之日起20个工作日内作出决定。予以许可的，核发出租汽车客运经营许可证件；不予许可的，书面通知申请人并说明理由。
取得出租汽车客运经营许可证件后，应持工商、税务、公安交管等部门办结的相关手续，到道路运输管理机构申领出租汽车道路运输证件。
工作日数余量 · 「20个工作日内」
-/
def check_4f130a964b2d_15 := remaining .workday 20
theorem rule_4f130a964b2d_15 (used : Nat) :
    (∃ r : Int, check_4f130a964b2d_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4f130a964b2d_15 .workday 19, check_4f130a964b2d_15 .workday 20, check_4f130a964b2d_15 .workday 21, check_4f130a964b2d_15 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第二十条　出租汽车客运经营者应当在办结营运手续后10日内到公安机关办理治安备案。
日数余量 · 「10日内」
-/
def check_4f130a964b2d_20 := remaining .day 10
theorem rule_4f130a964b2d_20 (used : Nat) :
    (∃ r : Int, check_4f130a964b2d_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4f130a964b2d_20 .day 9, check_4f130a964b2d_20 .day 10, check_4f130a964b2d_20 .day 11, check_4f130a964b2d_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第二十一条　从事出租汽车租赁经营应当具备下列条件：
（一）具有符合国家标准的九座以下小型客车；
（二）具有与其经营规模相适应的经营场所、停车场地；
（三）具有符合国家和本省规定的安全管理制度、服务规程、应急保障措施以及相应的技术服务人员；
（四）法律、行政法规规定的其他条件。
全部条件 · 「从事出租汽车租赁经营应当具备下列条件：」
-/
def check_4f130a964b2d_21 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_4f130a964b2d_21 (x1 x2 x3 x4 : Bool) :
    check_4f130a964b2d_21 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_4f130a964b2d_21, and_assoc]
example : (check_4f130a964b2d_21 true true true true, check_4f130a964b2d_21 true true true false, check_4f130a964b2d_21 false true true true) =
    (true, false, false) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第三十一条　从事出租汽车客运经营禁止下列行为：
（一）使用伪造、变造或失效的出租汽车客运经营许可证件；
（二）非法出租、出借、转让涂改出租汽车客运经营证件和专用发票；
（三）利用出租汽车进行违法犯罪活动；
（四）强行揽客、拼客、异地待客、故意绕行；
（五）得知乘客去向拒绝载客或无正当理由中断载客服务的拒载行为；
（六）有计价器不使用或利用计价器作弊乱收费；
（七）超越经营许可范围驻地营运。
禁止行为 · 「从事出租汽车客运经营禁止下列行为：」
-/
def check_4f130a964b2d_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4f130a964b2d_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4f130a964b2d_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4f130a964b2d_31, and_assoc]
example : (check_4f130a964b2d_31 false false false false false false false, check_4f130a964b2d_31 false false false false false false true, check_4f130a964b2d_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第三十九条　乘客应当按照规定的标准支付租车费和应乘客需要或线路必须的过桥、过路等费用。
出租汽车有下列情形之一的，乘客有权拒绝支付车费：
（一）无计价器，有计价器不使用或使用计价器作弊的；
（二）驾驶员拒不出具出租汽车当次有效专用发票的；
（三）由于驾驶员原因或车辆故障无法完成运送服务的；
（四）未经乘客同意另载他人或故意绕行的。
任一情形 · 「出租汽车有下列情形之一的，乘客有权拒绝支付车费：」
-/
def check_4f130a964b2d_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4f130a964b2d_39 (x1 x2 x3 x4 : Bool) :
    check_4f130a964b2d_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4f130a964b2d_39, and_assoc]
example : (check_4f130a964b2d_39 false false false false, check_4f130a964b2d_39 false false false true, check_4f130a964b2d_39 true false false false) =
    (false, true, true) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第四十条　乘客有下列情形之一的，出租汽车驾驶员有权拒绝提供服务：
（一）在禁止停车的路段招手示意租车的；
（二）携带易燃、易爆、毒品等违禁物品及污损车辆物品乘车的；
（三）不告知目的地的；
（四）出城区或去偏远地区拒绝按规定登记的；
（五）要求驾驶员作出违法行为的。
任一情形 · 「乘客有下列情形之一的，出租汽车驾驶员有权拒绝提供服务：」
-/
def check_4f130a964b2d_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4f130a964b2d_40 (x1 x2 x3 x4 x5 : Bool) :
    check_4f130a964b2d_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4f130a964b2d_40, and_assoc]
example : (check_4f130a964b2d_40 false false false false false, check_4f130a964b2d_40 false false false false true, check_4f130a964b2d_40 true false false false false) =
    (false, true, true) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第四十一条　有关行政主管部门及工作人员有下列行为之一的，出租汽车经营者和驾驶员有权予以拒绝，并可向有关行政机关投诉：
（一）非法收取费用的；
（二）要求提供无偿服务的；
（三）非法扣缴、注销证照或强令停业的。
任一情形 · 「有关行政主管部门及工作人员有下列行为之一的，出租汽车经营者和驾驶员有权予以拒绝，并可向有关行政机关投诉：」
-/
def check_4f130a964b2d_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4f130a964b2d_41 (x1 x2 x3 : Bool) :
    check_4f130a964b2d_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4f130a964b2d_41, and_assoc]
example : (check_4f130a964b2d_41 false false false, check_4f130a964b2d_41 false false true, check_4f130a964b2d_41 true false false) =
    (false, true, true) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第四十九条　违反本条例规定，未取得出租汽车客运经营许可，擅自从事出租汽车客运经营，使用伪造、变造或失效的出租汽车客运经营许可证件经营的，由县级以上道路运输管理机构责令停止违法行为，并处以三万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_4f130a964b2d_49 := inBand 3000000 5000000
theorem rule_4f130a964b2d_49 (fen : Nat) :
    check_4f130a964b2d_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_4f130a964b2d_49 2999999, check_4f130a964b2d_49 3000000, check_4f130a964b2d_49 5000000, check_4f130a964b2d_49 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第五十条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令停止违法行为，并处以三千元以上一万元以下罚款；情节严重的，吊销驾驶员从业资格证，收回服务监督卡，二年内不得从事出租汽车经营：
（一）已取得出租汽车客运经营许可证但未取得相应道路运输证从事营运的；
（二）超越经营许可范围驻地营运的；
（三）非法出租、出借、转让、涂改出租汽车客运经营证件和专用发票的；
（四）出租汽车经营者未按规定投保商业第三者责任保险的。
违反本条例规定，出租汽车经营者未按规定投保承运人责任保险的，由道路运输管理机构责令限期投保；拒不投保的，由市道路运输管理机构吊销道路运输经营许可证。
违反本条例规定，出租汽车经营者未按规定投保机动车交通事故强制责任保险的，由公安机关交通管理部门扣留车辆，通知出租汽车所有人依照规定投保，处依照规定投保最低责任限额应缴纳的保险费的二倍罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_4f130a964b2d_50 := inBand 300000 1000000
theorem rule_4f130a964b2d_50 (fen : Nat) :
    check_4f130a964b2d_50 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_4f130a964b2d_50 299999, check_4f130a964b2d_50 300000, check_4f130a964b2d_50 1000000, check_4f130a964b2d_50 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第五十一条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令停止违法行为，并处以一千元以上三千元以下罚款：
（一）无计价器、有计价器不使用或利用计价器作弊乱收费的；
（二）无正当理由拒载乘客的；
（三）出租汽车不按规定检测和维护的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令停止违法行为，并处以一千元以上三千元以下罚款：」
-/
def check_4f130a964b2d_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4f130a964b2d_51 (x1 x2 x3 : Bool) :
    check_4f130a964b2d_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4f130a964b2d_51, and_assoc]
example : (check_4f130a964b2d_51 false false false, check_4f130a964b2d_51 false false true, check_4f130a964b2d_51 true false false) =
    (false, true, true) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第五十二条　出租汽车客运经营企业、服务企业服务质量信誉考核不合格或每月违章率超过企业营运车辆和服务车辆总数5%的，由道路运输管理机构责令改正，并处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_4f130a964b2d_52 := inBand 100000 300000
theorem rule_4f130a964b2d_52 (fen : Nat) :
    check_4f130a964b2d_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_4f130a964b2d_52 99999, check_4f130a964b2d_52 100000, check_4f130a964b2d_52 300000, check_4f130a964b2d_52 300001) =
    (false, true, true, false) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第五十三条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，并处以五百元以上一千元以下罚款：
（一）出租汽车驾驶员无从业资格证、服务监督卡营运的；
（二）不出具本车当次有效出租汽车客运专用发票的；
（三）强行揽客、拼客、异地待客、故意绕行的；
（四）出租汽车未按规定安装、不正确使用、不及时维修卫星定位调度系统、顶灯和空车显示牌的；
（五）逾期未年审的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，并处以五百元以上一千元以下罚款：」
-/
def check_4f130a964b2d_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4f130a964b2d_53 (x1 x2 x3 x4 x5 : Bool) :
    check_4f130a964b2d_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4f130a964b2d_53, and_assoc]
example : (check_4f130a964b2d_53 false false false false false, check_4f130a964b2d_53 false false false false true, check_4f130a964b2d_53 true false false false false) =
    (false, true, true) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第五十四条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，拒不改正的，处以五十元以上二百元以下罚款：
（一）车容不整洁、不卫生、未及时更换座套的；
（二）驾驶员营运时不使用文明服务用语的；
（三）驾驶员在车内吸烟的；
（四）驾驶员利用车辆通话工具聊天的；
（五）出租汽车客运经营者未按规定填写车辆管理档案、报送营运资料的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，拒不改正的，处以五十元以上二百元以下罚款：」
-/
def check_4f130a964b2d_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4f130a964b2d_54 (x1 x2 x3 x4 x5 : Bool) :
    check_4f130a964b2d_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4f130a964b2d_54, and_assoc]
example : (check_4f130a964b2d_54 false false false false false, check_4f130a964b2d_54 false false false false true, check_4f130a964b2d_54 true false false false false) =
    (false, true, true) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第五十五条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，并处以五十元以上二百元以下罚款：
（一）出租汽车客运车辆标志不全的；
（二）在设有落客点路段，不在落客点上下乘客或在落客点空车待客的；
（三）不按时查找被举报车辆的；
（四）在出租汽车车体、车内设置广告，或在车窗上贴膜和使用有色玻璃，或在车辆配置以外安装闪光装置的；
（五）营运中不按规定摆放服务监督卡的；
（六）驾驶员服务监督卡与所驾车辆不符的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，并处以五十元以上二百元以下罚款：」
-/
def check_4f130a964b2d_55 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4f130a964b2d_55 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4f130a964b2d_55 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4f130a964b2d_55, and_assoc]
example : (check_4f130a964b2d_55 false false false false false false, check_4f130a964b2d_55 false false false false false true, check_4f130a964b2d_55 true false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第二十六条　法规案在决定列入常务委员会会议议程一个月前，提案人应当向有关专门委员会提交法规案有关材料。未按规定时间提交的，由提案人向主任会议报告情况，说明原因。
在收到法规案之日起十日内，有关专门委员会应当召开全体会议，对立法的必要性，主要内容是否科学合理，行政许可、行政强制、行政处罚的设定是否适当，重大问题的解决措施是否可行，该法规案是否列入常务委员会会议议程等进行审议，提出审议意见。
有关专门委员会审议法规案，应当邀请法制委员会和其他有关专门委员会参加。
日数余量 · 「十日内」
-/
def check_9c707c404940_26 := remaining .day 10
theorem rule_9c707c404940_26 (used : Nat) :
    (∃ r : Int, check_9c707c404940_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9c707c404940_26 .day 9, check_9c707c404940_26 .day 10, check_9c707c404940_26 .day 11, check_9c707c404940_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第六十一条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_9c707c404940_61 := remaining .day 15
theorem rule_9c707c404940_61 (used : Nat) :
    (∃ r : Int, check_9c707c404940_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9c707c404940_61 .day 14, check_9c707c404940_61 .day 15, check_9c707c404940_61 .day 16, check_9c707c404940_61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第六十五条　报请批准的法规解释经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会予以公告。
市人民代表大会常务委员会应当在法规解释公布之日起十五日内，将公布的法规解释的公告及法规解释文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_9c707c404940_65 := remaining .day 15
theorem rule_9c707c404940_65 (used : Nat) :
    (∃ r : Int, check_9c707c404940_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9c707c404940_65 .day 14, check_9c707c404940_65 .day 15, check_9c707c404940_65 .day 16, check_9c707c404940_65 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第六十七条　地方性法规明确由有关国家机关作出的配套的具体规定，应当在法规生效之日起一年内制定、公布，并在公布后的三十日内报常务委员会备案。地方性法规对配套的具体规定制定期限另有规定的，从其规定。
因特殊原因不能在规定期限内制定、公布的，应当向常务委员会报告并说明情况。
日数余量 · 「三十日内」
-/
def check_9c707c404940_67 := remaining .day 30
theorem rule_9c707c404940_67 (used : Nat) :
    (∃ r : Int, check_9c707c404940_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9c707c404940_67 .day 29, check_9c707c404940_67 .day 30, check_9c707c404940_67 .day 31, check_9c707c404940_67 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第七十条　有下列情形之一的，应当进行地方性法规清理：
（一）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会明确要求进行法规清理的；
（二）全国人民代表大会及其常务委员会、国务院、省人民代表大会及其常务委员会制定、修改或者废止法律、行政法规、地方性法规，需要修改或者废止有关地方性法规的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应情形的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）需要清理的其他情形。
任一情形 · 「有下列情形之一的，应当进行地方性法规清理：」
-/
def check_9c707c404940_70 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9c707c404940_70 (x1 x2 x3 x4 x5 : Bool) :
    check_9c707c404940_70 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9c707c404940_70, and_assoc]
example : (check_9c707c404940_70 false false false false false, check_9c707c404940_70 false false false false true, check_9c707c404940_70 true false false false false) =
    (false, true, true) := by decide

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文
第二十三条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_8dcbb980fafe_23 := reached 20250501
theorem rule_8dcbb980fafe_23 (d : Nat) (h : check_8dcbb980fafe_23 d) (later : Nat) (le : d ≤ later) :
    check_8dcbb980fafe_23 later := reached_later h le
example : ¬ check_8dcbb980fafe_23 20250430 ∧ check_8dcbb980fafe_23 20250501 := by
  unfold check_8dcbb980fafe_23 reached
  decide

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文
第七条　规范性文件制定机关（以下简称制定机关）应当确定规范性文件的报送机构，负责规范性文件的报送备案。
规范性文件应当自公布之日起三十日内报送备案。规范性文件报送备案，应当提交备案报告、规范性文件正式文本和说明，按照统一格式装订成册，一式五份并附电子文本。
规范性文件说明应当包括下列内容：(一)制定的必要性及法律法规依据；(二)制定程序；（三）主要内容；(四)其他需要说明的问题。
每年1月31日前，报送机构应当将其上一年度制定和废止的规范性文件目录报送人大常委会确定的负责规范性文件备案审查工作的机构（以下简称备案审查工作机构）备查。
日数余量 · 「自公布之日起三十日内」
-/
def check_70986d3f0121_7 := remaining .day 30
theorem rule_70986d3f0121_7 (used : Nat) :
    (∃ r : Int, check_70986d3f0121_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_70986d3f0121_7 .day 29, check_70986d3f0121_7 .day 30, check_70986d3f0121_7 .day 31, check_70986d3f0121_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文
第十七条　审查要求和审查建议由同级人大常委会办公厅（室）负责接收，并送备案审查工作机构。
备案审查工作机构对审查要求进行登记后，根据文件内容，按照职责分工将审查要求送人民代表大会相关专门委员会或者常务委员会相关工作机构进行审查。人民代表大会相关专门委员会或者常务委员会相关工作机构应当自收到审查要求之日起六十日内提出审查意见。
备案审查工作机构对审查建议进行登记并研究，必要时，根据文件内容，按照职责分工将审查建议送人民代表大会相关专门委员会或者常务委员会相关工作机构进行审查。人民代表大会相关专门委员会或者常务委员会相关工作机构应当自收到审查建议之日起六十日内提出审查意见。
日数余量 · 「自收到审查要求之日起六十日内」
-/
def check_70986d3f0121_17 := remaining .day 60
theorem rule_70986d3f0121_17 (used : Nat) :
    (∃ r : Int, check_70986d3f0121_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_70986d3f0121_17 .day 59, check_70986d3f0121_17 .day 60, check_70986d3f0121_17 .day 61, check_70986d3f0121_17 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第十八条　城乡规划经依法批准后，组织编制机关应当在三十日内通过展示馆或网站、报刊等媒体予以公布。法律、法规规定不得公开的内容除外。
日数余量 · 「三十日内」
-/
def check_c9f8eb2faa87_18 := remaining .day 30
theorem rule_c9f8eb2faa87_18 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c9f8eb2faa87_18 .day 29, check_c9f8eb2faa87_18 .day 30, check_c9f8eb2faa87_18 .day 31, check_c9f8eb2faa87_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第三十三条　需要有关部门批准或核准的建设项目，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门申请选址，并提交以下材料：
（一）建设项目选址申请；
（二）批准类建设项目的项目建议书批准文件或者核准类建设项目的拟报批的项目申请报告；
（三）标明拟选位置的地形图和规划设计示意图；
（四）证明建设项目需要有关部门批准或者核准和以划拨方式取得国有土地使用权的相关材料；
（五）法律、法规规定的其他材料。
区域性重大建设项目，对城乡空间布局有重大影响、环境功能发生重大变化或需要修改城乡规划的建设项目，还应提供有相应资质机构出具的选址论证报告。对交通或市政基础设施有重大影响的，还应提供交通影响评价报告或市政基础设施承载能力评价报告。
城乡规划主管部门受理选址申请后，应依据城乡规划和有关技术规定进行审核，根据需要踏勘现场。符合规划要求的，应当自受理申请之日起十个工作日内对以划拨方式供地的项目核发选址意见书，对其他项目核发选址意见函。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_c9f8eb2faa87_33 := remaining .workday 10
theorem rule_c9f8eb2faa87_33 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c9f8eb2faa87_33 .workday 9, check_c9f8eb2faa87_33 .workday 10, check_c9f8eb2faa87_33 .workday 11, check_c9f8eb2faa87_33 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第三十九条　以出让方式取得国有土地使用权的建设项目，申领建设用地规划许可证时应提交下列材料：
（一）建设用地规划许可证申请；
（二）建设项目的核准文件、备案文件；
（三）国有土地使用权出让合同；
（四）标示拟用地范围的一比一千或者一比五百现状地形图，即用地红线图；
（五）法律、法规规定的其他材料。
经审查，规划条件已纳入国有土地使用权出让合同的，城乡规划主管部门应当自受理申请之日起五个工作日内核发建设用地规划许可证。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_c9f8eb2faa87_39 := remaining .workday 5
theorem rule_c9f8eb2faa87_39 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c9f8eb2faa87_39 .workday 4, check_c9f8eb2faa87_39 .workday 5, check_c9f8eb2faa87_39 .workday 6, check_c9f8eb2faa87_39 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第四十条　以划拨方式提供国有土地使用权的建设项目，申请核发建设用地规划许可证时应当提交下列材料：
（一）建设用地规划许可证申请；
（二）项目可行性研究报告批准文件或核准文件；
（三）标示拟用地范围的一比一千或者一比五百现状地形图，即用地红线图；
（四）法律、法规规定的其他材料。
城乡规划主管部门受理申请后，应当现场踏勘规划用地，核定建设用地位置和界限。经审查符合要求的，应当自受理申请之日起十个工作日内核发建设用地规划许可证。
土地行政主管部门应每年将划拨土地的情况向本级人民政府城乡规划主管部门通报。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_c9f8eb2faa87_40 := remaining .workday 10
theorem rule_c9f8eb2faa87_40 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c9f8eb2faa87_40 .workday 9, check_c9f8eb2faa87_40 .workday 10, check_c9f8eb2faa87_40 .workday 11, check_c9f8eb2faa87_40 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第四十二条　建设单位或个人在办理建设工程规划许可证前，应委托具有相应资质的设计单位编制建设工程设计方案，报城乡规划主管部门审定。大型公共建筑设计方案编制前，可以由城乡规划主管部门会同建设单位征集建筑设计方案。涉及建筑节能的，建筑单体设计方案审批前，城乡规划主管部门应当就设计方案是否符合民用建筑节能强制性标准征求同级建设主管部门的意见。
城乡规划主管部门依据规划条件和城乡规划管理有关规定对建设工程设计方案进行审查,符合要求的，应当自受理申请之日起二十个工作日内予以批复。
建设工程设计方案直接涉及他人利害关系的，城乡规划主管部门在批复前，应组织公示并征求利害关系人意见，公示期不少于十日。市政地下管线工程和其它涉密工程除外。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_c9f8eb2faa87_42 := remaining .workday 20
theorem rule_c9f8eb2faa87_42 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c9f8eb2faa87_42 .workday 19, check_c9f8eb2faa87_42 .workday 20, check_c9f8eb2faa87_42 .workday 21, check_c9f8eb2faa87_42 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第四十四条　申请办理建筑类建设工程规划许可证，建设单位或者个人应当提交下列材料：
（一）建设工程规划许可书面申请；
（二）使用土地的有关证明文件；
（三）建设工程设计方案，包括总平面图、平面图、立面图、剖面图及外立面效果图；
（四）建设项目初步设计批准文件或用地许可阶段未提供的核准、备案文件；
（五）法律、法规规定的其他材料。
除提交前款规定的材料外，属于原有建筑物改建、扩建的建设项目，还应当提交建筑物的权属证明；对城市安全、周边环境等可能产生不利影响的建设项目，还应当提交说明材料和技术依据；属于居住建设项目的，还应当提交物业管理区域划分及物业用房核定证明文件。
经审查,符合规划要求的，城乡规划主管部门应当自受理申请之日起十个工作日内核发建设工程规划许可证。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_c9f8eb2faa87_44 := remaining .workday 10
theorem rule_c9f8eb2faa87_44 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c9f8eb2faa87_44 .workday 9, check_c9f8eb2faa87_44 .workday 10, check_c9f8eb2faa87_44 .workday 11, check_c9f8eb2faa87_44 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第四十五条　申请办理市政类的建设工程规划许可证，建设单位或者个人应当提交以下材料：
（一）建设工程规划许可申请；
（二）土地使用证明文件或土地权属人意见（现状为市政设施用地或已完成代征手续的市政设施用地除外）；
（三）建设工程技术设计图；
（四）市政建设工程项目核准、批准文件（城市市政管网更新、改建及老旧小区完善市政配套项目除外）；
（五）法律、法规规定的其他材料。
除提交前款规定的材料外，道路建设工程还应提交各专业管线单位配合道路同步实施管线的意见；管线接口和道路开口的建设项目还应提交项目合法的证明材料；对城市安全、环境保护、文物保护等可能产生影响的建设项目，还应提交说明材料和技术依据。
属应急抢险工程的，建设单位可以先行施工，同时向城乡规划主管部门书面报告，并在其确定的期限内补办各项手续。
经审查,符合规划要求的，城乡规划主管部门应当自受理申请之日起十个工作日内核发建设工程规划许可证。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_c9f8eb2faa87_45 := remaining .workday 10
theorem rule_c9f8eb2faa87_45 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c9f8eb2faa87_45 .workday 9, check_c9f8eb2faa87_45 .workday 10, check_c9f8eb2faa87_45 .workday 11, check_c9f8eb2faa87_45 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第五十条　在乡、村庄规划区内集体土地上兴办企业、公益事业，建设乡村公共设施、集中村民住宅建设，应当向乡镇人民政府提出申请，由乡镇人民政府同意后，向城乡规划主管部门申请规划条件，并提交以下材料：
（一）规划条件申请书；
（二）项目批准或者核准、备案文件；
（三）占用土地权属证件或相关证明文件；
（四）土地预审意见；
（五）占用土地所在村庄村民代表大会同意建设的意见书。
申请人应当委托具有相应资质的设计单位根据规划条件编制建设工程设计方案，由乡镇政府初审后，报城乡规划主管部门审查。经审查，符合规划要求的，城乡规划主管部门应当自受理申请之日起十个工作日内核发乡村建设规划许可证。
集中建设的村民住宅，在核发乡村建设规划许可证前，还应由乡镇政府组织公示并告知利害关系人享有听证的权利，公示期不少于十日。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_c9f8eb2faa87_50 := remaining .workday 10
theorem rule_c9f8eb2faa87_50 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c9f8eb2faa87_50 .workday 9, check_c9f8eb2faa87_50 .workday 10, check_c9f8eb2faa87_50 .workday 11, check_c9f8eb2faa87_50 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第五十四条　建设工程竣工验收前，建设单位或个人应当及时向城乡规划主管部门申请规划核实，并提交下列材料：
（一）建设工程规划核实申请；
（二）具有相应测绘资质的勘测单位出具的测量成果图等资料；
（三）法律、法规规定的其他材料。
经核实，符合规划审批的，城乡规划主管部门应当自受理申请之日起十个工作日内出具规划核实证明。未经规划核实或未通过规划核实的，有关部门不得办理竣工验收备案、房屋登记等手续。
乡村建设工程申请规划核实前应当先经乡镇人民政府初步核实。
村民在宅基地上建设个人住宅的，无需申请规划核实。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_c9f8eb2faa87_54 := remaining .workday 10
theorem rule_c9f8eb2faa87_54 (used : Nat) :
    (∃ r : Int, check_c9f8eb2faa87_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c9f8eb2faa87_54 .workday 9, check_c9f8eb2faa87_54 .workday 10, check_c9f8eb2faa87_54 .workday 11, check_c9f8eb2faa87_54 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第六十七条　违反本条例第二十七条规定，擅自改变房屋用途的，房屋管理部门责令限期改正，逾期不改正的，对个人处二千元以上一万元以下的罚款，对单位处一万元以上十万元以下罚款，并可以采取查封现场、扣押财物等强制措施。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_c9f8eb2faa87_67 := inBand 200000 1000000
theorem rule_c9f8eb2faa87_67 (fen : Nat) :
    check_c9f8eb2faa87_67 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c9f8eb2faa87_67 199999, check_c9f8eb2faa87_67 200000, check_c9f8eb2faa87_67 1000000, check_c9f8eb2faa87_67 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第六十八条　违反本条例第二十七条规定，擅自改变原有建筑物、构筑物以及其他设施外观、形式、色彩、材质的，由城市管理执法部门责令限期改正；逾期不改正的，对产权人或管理人处一万元以上三万元以下的罚款，并可以采取查封现场、扣押财物等强制措施。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_c9f8eb2faa87_68 := inBand 1000000 3000000
theorem rule_c9f8eb2faa87_68 (fen : Nat) :
    check_c9f8eb2faa87_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c9f8eb2faa87_68 999999, check_c9f8eb2faa87_68 1000000, check_c9f8eb2faa87_68 3000000, check_c9f8eb2faa87_68 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第六十九条　建设单位违反本条例第三十二条有关公示规定的，城乡规划主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款，并将公示内容予以公告。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_c9f8eb2faa87_69 := inBand 500000 1000000
theorem rule_c9f8eb2faa87_69 (fen : Nat) :
    check_c9f8eb2faa87_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c9f8eb2faa87_69 499999, check_c9f8eb2faa87_69 500000, check_c9f8eb2faa87_69 1000000, check_c9f8eb2faa87_69 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第七十条　在规划审批、违法建设查处过程中发现以下情形，由城乡规划主管部门处十万元以上三十万元以下的罚款，并停止受理相应勘察设计单位设计图件二年；情节特别严重的，由资质管理机关或提请原发证机关降低其资质等级或吊销其资质证书。
（一）设计单位为未取得规划条件的建设项目提供设计方案，或违反规划条件、有关技术规定出具设计方案的；
（二）不依据城乡规划主管部门审定的建设工程设计方案，或违反城乡规划标准和技术规范进行施工图设计的；
（三）勘察、设计单位提供虚假勘测、设计成果的。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_c9f8eb2faa87_70 := inBand 10000000 30000000
theorem rule_c9f8eb2faa87_70 (fen : Nat) :
    check_c9f8eb2faa87_70 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_c9f8eb2faa87_70 9999999, check_c9f8eb2faa87_70 10000000, check_c9f8eb2faa87_70 30000000, check_c9f8eb2faa87_70 30000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第十七条　城市供水管道及其附属设施的安全保护范围，由县级以上人民政府按照有关规定划定。
在安全保护范围内，禁止下列行为：
（一）建造建筑物、构筑物，堆放土方、杂物；
（二）开沟挖渠、挖砂取土、水产养殖；
（三）埋设线杆、种植深根系植物；
（四）堆放易燃、易爆、有毒有害物质；
（五）其他危害行为。
禁止行为 · 「在安全保护范围内，禁止下列行为：」
-/
def check_6b8c23510926_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6b8c23510926_17 (x1 x2 x3 x4 x5 : Bool) :
    check_6b8c23510926_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6b8c23510926_17, and_assoc]
example : (check_6b8c23510926_17 false false false false false, check_6b8c23510926_17 false false false false true, check_6b8c23510926_17 true false false false false) =
    (false, true, true) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第二十五条　供水单位应当遵守下列规定：
（一）保障城市供水不间断供应，不得擅自停水；
（二）按照国家规定设置供水管网测压点，做好水压监测，保证供水管网压力符合规定的标准；
（三）设立用户服务中心，全面负责供水经营与服务等各方面的业务受理；用户服务中心应当建立首问负责、限时办结等制度，公开业务受理范围、办事程序、受理时限、服务承诺、投诉电话以及收费标准等服务内容。不予受理的业务应当明确告知不予受理的理由；
(四）设置供水服务热线，二十四小时接受用户咨询、求助及投诉。受理用户咨询与投诉后应当在两小时内作出答复，并在五个工作日内处理完毕；在处理期限内不能解决的，应当向用户说明原因，提出处理方案，并在承诺的时限内处理完毕；
（五）主动接受社会各界监督，制定和完善义务监督员制度。每年通过发放调查问卷，召开座谈会等形式征求用户对行业的意见和建议。
工作日数余量 · 「五个工作日内」
-/
def check_6b8c23510926_25 := remaining .workday 5
theorem rule_6b8c23510926_25 (used : Nat) :
    (∃ r : Int, check_6b8c23510926_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6b8c23510926_25 .workday 4, check_6b8c23510926_25 .workday 5, check_6b8c23510926_25 .workday 6, check_6b8c23510926_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第五十六条　违反本条例第十五条第一款规定，未按照一户一表、水表出户、计量到户要求进行建设的，由县级以上人民政府城市供水行政主管部门责令限期改正；逾期不改正的，可处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6b8c23510926_56 := inBand 5000000 10000000
theorem rule_6b8c23510926_56 (fen : Nat) :
    check_6b8c23510926_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6b8c23510926_56 4999999, check_6b8c23510926_56 5000000, check_6b8c23510926_56 10000000, check_6b8c23510926_56 10000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第五十七条　违反本条例第三十二条第二、三、四款规定的，由县级以上人民政府城市供水行政主管部门责令改正；拒不改正的，可处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_6b8c23510926_57 := inBand 500000 1000000
theorem rule_6b8c23510926_57 (fen : Nat) :
    check_6b8c23510926_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6b8c23510926_57 499999, check_6b8c23510926_57 500000, check_6b8c23510926_57 1000000, check_6b8c23510926_57 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第五十八条　违反本条例第十四条第一款和第三十六条规定，新建、改建、扩建建筑物应当配套建设节约用水设施和二次供水设施而未配套建设的，由县级以上人民政府城市供水行政主管部门责令限期改正，依照有关法律法规的规定予以处理。
违反本条例第三十七条第二款和第四十七条规定，二次供水设施未经验收合格，擅自投入使用；或者擅自将新建、改建、扩建的城市供水管道与城市公共供水管网连接使用的，由县级以上人民政府城市供水行政主管部门责令限期改正，可处三万元以上五万元以下的罚款。
违反本条例第四十条规定，未按期对二次供水设施进行清洗、消毒或者未按要求进行水质检测、二次供水水质不符合国家饮用水水质标准的，由县级以上人民政府卫生计生行政主管部门和城市供水行政主管部门按照各自职责，责令二次供水设施管理单位限期改正，可处五千元以上一万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_6b8c23510926_58 := inBand 3000000 5000000
theorem rule_6b8c23510926_58 (fen : Nat) :
    check_6b8c23510926_58 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_6b8c23510926_58 2999999, check_6b8c23510926_58 3000000, check_6b8c23510926_58 5000000, check_6b8c23510926_58 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第五十九条　任何单位和个人违反本条例规定，有下列行为之一的，由县级以上人民政府城市供水行政主管部门责令限期改正，可并处罚款；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任：
（一）在城市供水管道及其附属设施的安全保护范围内进行危害供水设施安全行为的，可处三万元以上五万元以下的罚款；
（二）擅自将自建供水设施的供水管网系统与城市公共供水管网系统连接以及将产生或者使用有毒、有害物质的生产用水管网与城市公共供水管网直接连接的，可处三万元以上五万元以下的罚款；
（三）擅自改装、迁移或者拆除城市公共供水设施的，可处三万元以上五万元以下的罚款；
（四）擅自在城市公共供水管网或者受托管理的庭院供水管网系统上取水的，可处五千元以上一万元以下的罚款；
（五）擅自转供城市公共供水或者改变用水性质的，可处五千元以上一万元以下的罚款；
（六）擅自安装、毁坏结算水表或者干扰结算水表正常计量以及绕过结算水表接管取水的，可处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_6b8c23510926_59 := inBand 100000 300000
theorem rule_6b8c23510926_59 (fen : Nat) :
    check_6b8c23510926_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_6b8c23510926_59 99999, check_6b8c23510926_59 100000, check_6b8c23510926_59 300000, check_6b8c23510926_59 300001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第六十条　供水单位违反本条例规定，有下列行为之一的，由县级以上人民政府城市供水行政主管部门责令限期改正，可处一万元以上三万元以下的罚款：
（一）未按照供水行业统计的要求，定期向城市供水主管部门报送运营状况统计资料；
（二）未按照要求向城市供水主管部门报送计划用水户月用水量；
（三）未按照国家规定保证供水水质和供水管网压力标准要求的；
（四）未按照规定提前通知用户，临时停止供水或者降低供水水压的。
任一情形 · 「供水单位违反本条例规定，有下列行为之一的，由县级以上人民政府城市供水行政主管部门责令限期改正，可处一万元以上三万元以下的罚款：」
-/
def check_6b8c23510926_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6b8c23510926_60 (x1 x2 x3 x4 : Bool) :
    check_6b8c23510926_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6b8c23510926_60, and_assoc]
example : (check_6b8c23510926_60 false false false false, check_6b8c23510926_60 false false false true, check_6b8c23510926_60 true false false false) =
    (false, true, true) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第四十三条　城市绿地内禁止下列行为：
（一）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重；
（二）放养牲畜、家禽；
（三）硬化和圈占小区绿地；
（四）擅自搭建建筑物、构筑物；
（五）堆放杂物，焚烧物品，排放污水；
（六）擅自采挖树木，损坏树木花草；
（七）擅自设置广告、摆摊设点，露天烧烤；
（八）损毁园林设施；
（九）倾倒有毒有害物质；
（十）在绿地内挖坑取土（沙）；
（十一）其他损害城市绿化的行为。
禁止行为 · 「城市绿地内禁止下列行为：」
-/
def check_0e413a032353_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_0e413a032353_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_0e413a032353_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_0e413a032353_43, and_assoc]
example : (check_0e413a032353_43 false false false false false false false false false false false, check_0e413a032353_43 false false false false false false false false false false true, check_0e413a032353_43 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第五十五条　市辖区人民政府园林部门应当在按照职责权限作出园林绿化审批决定后三个工作日内，报市园林部门备案。
工作日数余量 · 「三个工作日内」
-/
def check_0e413a032353_55 := remaining .workday 3
theorem rule_0e413a032353_55 (used : Nat) :
    (∃ r : Int, check_0e413a032353_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_0e413a032353_55 .workday 2, check_0e413a032353_55 .workday 3, check_0e413a032353_55 .workday 4, check_0e413a032353_55 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第六十条　违反本条例第四十三条第一项规定的，责令停止违法行为、限期改正、赔偿损失，并处二百元以上五百元以下罚款。
违反本条例第四十三条第二项、第三项、第五项、第七项规定的，责令停止违法行为、限期改正、赔偿损失，并处三百元以上五百元以下罚款。
违反本条例第四十三条第四项规定的，责令停止违法建设，限期改正，并依据有关法律法规予以处罚。
违反本条例第四十三条第六项规定擅自采挖树木的，责令停止违法行为、限期改正、赔偿损失，并处采挖树木价值一倍以上三倍以下的罚款；损坏树木花草的，责令停止违法行为、限期改正、赔偿损失，并处三百元以上五百元以下的罚款。
违反本条例第四十三条第八项规定的，责令停止违法行为，赔偿损失，处五百元以上一千元以下罚款；造成树木死亡的，处树木基准价值五倍以上十倍以下的罚款。
违反本条例第四十三条第九项规定的，责令停止违法行为、限期改正、赔偿损失，并处一千元以上三千元以下罚款。
违反本条例第四十三条第十项规定的，视情节轻重给予警告、责令停止违法行为、限期改正、赔偿损失，并处一百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_0e413a032353_60 := inBand 20000 50000
theorem rule_0e413a032353_60 (fen : Nat) :
    check_0e413a032353_60 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_0e413a032353_60 19999, check_0e413a032353_60 20000, check_0e413a032353_60 50000, check_0e413a032353_60 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第十三条　县(市、区)城市管理部门、乡（镇）人民政府和街道办事处组织实施市容和环境卫生责任区制度，落实市容和环境卫生工作，负责市容和环境卫生的监督检查。
市容和环境卫生责任人应当履行责任区市容和环境卫生责任及市、县（市、区）人民政府确定的门前市容和环境卫生管理责任。
市容和环境卫生责任人不履行责任区责任义务的，除责令纠正违法行为、采取补救措施外，可以处以警告并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_8483990dde02_13 := inBand 10000 50000
theorem rule_8483990dde02_13 (fen : Nat) :
    check_8483990dde02_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8483990dde02_13 9999, check_8483990dde02_13 10000, check_8483990dde02_13 50000, check_8483990dde02_13 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第十五条　任何单位和个人都应当保持建筑物的整洁、美观。
在市、县(市、区)人民政府规定的街道的临街建筑物屋顶、阳台外和窗外，不得堆放、吊挂有碍市容和环境卫生的物品。
违反第二款规定的，除责令纠正违法行为、采取补救措施外，可以处以警告并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8483990dde02_15 := inBand 5000 20000
theorem rule_8483990dde02_15 (fen : Nat) :
    check_8483990dde02_15 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8483990dde02_15 4999, check_8483990dde02_15 5000, check_8483990dde02_15 20000, check_8483990dde02_15 20001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第十六条　不得擅自在城区街道两侧和公共场地堆放物料、搭建建筑物、构筑物，设置各类隔离桩（墩）、地锁或者其他设施。因建设等特殊需要，在街道两侧和公共场地临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施的，应当征得所在地城市管理部门同意，按照规定办理有关手续。
擅自堆放物料，责令改正；拒不改正的，按占地面积每平方米处以十元以上五十元以下罚款。擅自搭建非永久性建筑物、构筑物或者其他设施的，责令限期清理，恢复原状；拒不清理的，经县级以上人民政府批准，由城市管理部门组织清理，并处以一千元以上五千元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_8483990dde02_16 := inBand 1000 5000
theorem rule_8483990dde02_16 (fen : Nat) :
    check_8483990dde02_16 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_8483990dde02_16 999, check_8483990dde02_16 1000, check_8483990dde02_16 5000, check_8483990dde02_16 5001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第十七条　在城区内设置的各类围挡应当保持整洁、美观。发生破损、污损的，应当及时修复；超出设置期限的，应当及时清理或者拆除。
违反规定的，责令限期改正；拒不改正的，由城市管理部门组织清理，并处以警告或者五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8483990dde02_17 := inBand 500000 2000000
theorem rule_8483990dde02_17 (fen : Nat) :
    check_8483990dde02_17 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8483990dde02_17 499999, check_8483990dde02_17 500000, check_8483990dde02_17 2000000, check_8483990dde02_17 2000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第十八条　在城区街道两侧临时设置摊位，应当按照所在地城市管理部门规定的范围、地点、时间摆摊经营，摊位周围五米内保持整洁。
违反规定的，责令纠正违法行为，处以五十元以上二百元以下罚款；情节严重的，处以二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8483990dde02_18 := inBand 5000 20000
theorem rule_8483990dde02_18 (fen : Nat) :
    check_8483990dde02_18 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8483990dde02_18 4999, check_8483990dde02_18 5000, check_8483990dde02_18 20000, check_8483990dde02_18 20001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第十九条　在城区道路及道路两侧的公共场所举办各类户外宣传、促销等活动，应当按照规定的时间、范围、内容进行。
活动主办单位应当保持周边环境卫生整洁，活动结束后及时清理现场。
违反第一款规定的，责令改正；拒不改正的，处以一千元以上五千元以下罚款。违反第二款规定的，责令清理；拒不清理的，处以五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8483990dde02_19 := inBand 100000 500000
theorem rule_8483990dde02_19 (fen : Nat) :
    check_8483990dde02_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8483990dde02_19 99999, check_8483990dde02_19 100000, check_8483990dde02_19 500000, check_8483990dde02_19 500001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第二十二条　在城市设置户外广告牌、标语牌、招牌、牌匾标识、指示牌、画廊、橱窗、霓虹灯、灯箱、条幅、旗帜、显示屏幕、充气装置、实物造型等，应当内容健康、文字规范、外形美观、安全牢固。设置单位对陈旧毁损、色彩剥蚀，影响市容的，应当及时整修、清洗、更换。对有安全隐患的，应当加固或者拆除。
利用悬挂物、充气装置、实物造型等载体设置广告，应当在城市管理部门规定的期限和地点设置，期满后及时撤除。
违反上述规定的，责令改正；拒不改正的，处以一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_8483990dde02_22 := inBand 100000 200000
theorem rule_8483990dde02_22 (fen : Nat) :
    check_8483990dde02_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_8483990dde02_22 99999, check_8483990dde02_22 100000, check_8483990dde02_22 200000, check_8483990dde02_22 200001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第二十三条　设置大型户外广告，应当征得城市管理部门同意后，按照有关规定办理审批手续。
违反规定的，责令限期拆除，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8483990dde02_23 := inBand 500000 1000000
theorem rule_8483990dde02_23 (fen : Nat) :
    check_8483990dde02_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8483990dde02_23 499999, check_8483990dde02_23 500000, check_8483990dde02_23 1000000, check_8483990dde02_23 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第二十四条　禁止在树木和建筑物、构筑物或者其他设施上刻画、涂写、喷涂或者张贴小广告。因特殊情况需要在建筑物、构筑物或者其他设施上临时张贴、悬挂宣传品或者标语，应当按照城市管理部门规定的时间和范围张贴或者悬挂，并按照有关规定办理审批手续。
利用车（船）喷涂、张贴、张挂宣传品，应当保持整洁、完好、内容健康。出现陈旧、污损的，应当及时清洗、修复或者更换。
违反第一款规定的，在树木和建筑物、构筑物或者其他设施上刻画、涂写、喷涂或者张贴小广告的，除责令纠正违法行为、采取补救措施外，可以处以警告并对具体行为实施者处以五十元以上二百元以下罚款；对组织者没收非法财物和违法所得，处以二万元以上五万元以下罚款。内容涉及伪造证件、印章、票据等违法行为的，由公安部门依法查处。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8483990dde02_24 := inBand 5000 20000
theorem rule_8483990dde02_24 (fen : Nat) :
    check_8483990dde02_24 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8483990dde02_24 4999, check_8483990dde02_24 5000, check_8483990dde02_24 20000, check_8483990dde02_24 20001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第二十五条　在城区运行的车辆，应当保持车容整洁，不得向车外抛撒杂物、垃圾。运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭或者其他措施防止物料遗撒。
违反规定，在道路上向车外抛撒杂物、垃圾的，由公安交管部门依法予以处罚；运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8483990dde02_25 := inBand 200000 2000000
theorem rule_8483990dde02_25 (fen : Nat) :
    check_8483990dde02_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8483990dde02_25 199999, check_8483990dde02_25 200000, check_8483990dde02_25 2000000, check_8483990dde02_25 2000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第二十八条　互联网租赁车辆运营企业应当按照要求投放车辆，落实车辆停放管理责任，利用信息化手段引导和规范用户停车行为，及时清理违规停放、存在安全隐患和不能使用的车辆。
互联网租赁车辆使用人应当在使用后将车辆停放在规定地点并停放整齐。
违反规定，互联网租赁车辆运营企业超量投放或者未及时清理违规停放、存在安全隐患和不能使用的自行车，造成乱摆放问题严重影响市容的，责令限期改正，可以并处一万元以上二万元以下罚款；逾期没有改正的，处以三万元以上五万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_8483990dde02_28 := inBand 1000000 2000000
theorem rule_8483990dde02_28 (fen : Nat) :
    check_8483990dde02_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_8483990dde02_28 999999, check_8483990dde02_28 1000000, check_8483990dde02_28 2000000, check_8483990dde02_28 2000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第三十一条　架空管线的所有权人和依照规定或者约定承担管理责任的单位（以下简称架空管线管理人）应当履行以下维护管理义务：
（一）在架空管线的显著位置设置标识，标明架空管线管理人名称和联系方式、类别、路由、行政许可有效期等基本信息；
（二）定期进行巡查和维护；
（三）发生变动的，应当及时更新设置标识；
（四）发现架空管线有折断、垂落、松动、倒塌、倾斜等影响安全或者市容观瞻的情况，及时进行处理；
（五）及时清除废弃架空管线（杆）；
（六）发现在其杆架上出现擅自搭挂的线缆，应当及时采取措施清除。
违反前款任意一项，架空管线管理人未尽到管理责任的，责令限期改正；逾期未改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8483990dde02_31 := inBand 500000 2000000
theorem rule_8483990dde02_31 (fen : Nat) :
    check_8483990dde02_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8483990dde02_31 499999, check_8483990dde02_31 500000, check_8483990dde02_31 2000000, check_8483990dde02_31 2000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第三十三条　城市施工现场作业应当符合下列规定：
（一）在批准的作业时间、占地范围内封闭作业；
（二）临街施工现场周围设置符合规定的硬质密闭围挡；
（三）停工场地及时整理，并符合安全标准；
（四）拆除建筑物、构筑物，以及施工现场采取防尘措施；
（五）对车辆进出施工现场道路进行硬化；
（六）建筑垃圾及时清运或者采取密闭式防尘措施；
（七）驶离施工现场的车辆保持清洁；
（八）施工排水按规定排放，不得外泄污染路面；
（九）工程竣工后，及时清理、平整场地，各类临时设施及时清理；
（十）毗邻的市政设施保护完好，不得擅自移动或者损坏。
违反前款第（二）项、第（四）项、第（六）项规定的，按照《中华人民共和国大气污染防治法》有关规定予以处罚。违反前款其他项规定的，责令改正；逾期不改正的，对施工单位处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8483990dde02_33 := inBand 100000 500000
theorem rule_8483990dde02_33 (fen : Nat) :
    check_8483990dde02_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8483990dde02_33 99999, check_8483990dde02_33 100000, check_8483990dde02_33 500000, check_8483990dde02_33 500001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第三十四条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺，乱扔瓜果皮核、废纸、烟头等杂物；
（二）乱倒污水、污物、粪便，乱丢电池、荧光灯管、电子显示屏等有毒、有害物品；
（三）占道加工、制作，在禁止区域内露天烧烤食品，沿街散发广告、传单；
（四）露天焚烧树叶、祭祀用品或者其他物品；
（五）其他影响环境卫生的行为。
违反前款第（一）项、第（二）项规定的，责令改正，并处二十元以上五十元以下罚款。违反第（三）项规定，占道加工、制作的，责令改正，拒不改正的，处以二百元以上一千元以下罚款；沿街散发广告、传单的，责令改正，拒不改正的，处二百元以上五百元以下罚款，情节严重的处五百元以上一千元以下罚款。违反第（三）项规定，在禁止区域内露天烧烤食品的，责令改正，没收烧烤工具和违法所得，并处五百元以上一千五百元以下罚款;情节较重的，并处一千五百元以上五千元以下罚款;情节严重的，处五千元以上二万元以下罚款。违反第（四）项规定，露天焚烧树叶或者其他物品的，责令改正，并可以处以五百元以上二千元以下罚款；露天焚烧祭祀用品的，责令改正，并处警告或者五十元以上二百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_8483990dde02_34 := inBand 2000 5000
theorem rule_8483990dde02_34 (fen : Nat) :
    check_8483990dde02_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_8483990dde02_34 1999, check_8483990dde02_34 2000, check_8483990dde02_34 5000, check_8483990dde02_34 5001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第三十五条　城市收水井口应当保持整洁干净，禁止任何单位和个人向收水井内和其他窨井中倒入污水、垃圾及其他杂物。
违反规定的，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_8483990dde02_35 := inBand 300000 1000000
theorem rule_8483990dde02_35 (fen : Nat) :
    check_8483990dde02_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_8483990dde02_35 299999, check_8483990dde02_35 300000, check_8483990dde02_35 1000000, check_8483990dde02_35 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第三十八条　厕所的粪便应当排入污水处理系统或者贮(化)粪池。
城区内负有清掏粪便责任的单位应当及时清掏，对清掏的粪便密闭运输，并倾倒在指定的消纳场所。
违反第一款规定的，责令限期改正；逾期未改正的，处以一千元以上二千元以下罚款。违反第二款规定的，责令采取补救措施，可并处二千元以上五千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_8483990dde02_38 := inBand 100000 200000
theorem rule_8483990dde02_38 (fen : Nat) :
    check_8483990dde02_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_8483990dde02_38 99999, check_8483990dde02_38 100000, check_8483990dde02_38 200000, check_8483990dde02_38 200001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第三十九条　因工程建设、拆除建筑物、非居民住宅装修产生建筑垃圾的，施工单位应当编制建筑垃圾处理方案，采取污染防治措施并报市、县（市、区）城市管理部门备案。
违反规定的，责令改正，没收违法所得，处以十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_8483990dde02_39 := inBand 10000000 100000000
theorem rule_8483990dde02_39 (fen : Nat) :
    check_8483990dde02_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8483990dde02_39 9999999, check_8483990dde02_39 10000000, check_8483990dde02_39 100000000, check_8483990dde02_39 100000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第四十条　建设单位、施工单位或者运输单位处置建筑垃圾的，应当按照规定办理建筑垃圾处置核准手续。
违反规定的，责令限期改正，给予警告，对施工单位处以一万元以上十万元以下罚款，对建设单位、运输单位处以五千元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8483990dde02_40 := inBand 1000000 10000000
theorem rule_8483990dde02_40 (fen : Nat) :
    check_8483990dde02_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8483990dde02_40 999999, check_8483990dde02_40 1000000, check_8483990dde02_40 10000000, check_8483990dde02_40 10000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第四十一条　运输建筑垃圾的车辆应当随车携带城市管理部门核发的核准证件，密闭运输，并按照规定的时间、路线行驶，倾倒至指定的消纳场所。
违反规定，运输车辆未随车携带核准证件的，处以一百元以下罚款；未按照规定时间、路线行驶的，由公安交管部门依法予以处罚；未将建筑垃圾倾倒至指定消纳场所的，处五千元以上三万元以下罚款，没收违法所得。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8483990dde02_41 := inBand 500000 3000000
theorem rule_8483990dde02_41 (fen : Nat) :
    check_8483990dde02_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8483990dde02_41 499999, check_8483990dde02_41 500000, check_8483990dde02_41 3000000, check_8483990dde02_41 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第四十四条　对违法运输建筑垃圾的运输单位或者个人，城管部门可以扣押当事人用于建筑垃圾运输的车辆，并要求其到指定地点接受处理。对情节严重的运输单位，城管部门应当函告行政审批部门，禁止其两年内办理建筑垃圾核准手续。对个人从事建筑垃圾运输的，责令停止违法行为，并可处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8483990dde02_44 := inBand 500000 3000000
theorem rule_8483990dde02_44 (fen : Nat) :
    check_8483990dde02_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8483990dde02_44 499999, check_8483990dde02_44 500000, check_8483990dde02_44 3000000, check_8483990dde02_44 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第四十六条　市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜，因教学、科研以及其他特殊需要饲养的除外。
在市区饲养宠物，不得影响环境卫生。对宠物在道路和其他公共场所产生的粪便，饲养人应当及时清除。
饲养信鸽应当采取有效措施防止影响市容和环境卫生。
违反第一款规定的，责令限期处理或者没收，并处以每只二十元以上一百元以下罚款；违反第二款规定的，不及时清除的，处以五十元罚款；违反第三款规定的，责令改正，并可处以一百元以下罚款；污染环境严重或者周围居民意见大的，可以责令清除鸽舍；拒不清除的，依法予以清除。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_8483990dde02_46 := inBand 2000 10000
theorem rule_8483990dde02_46 (fen : Nat) :
    check_8483990dde02_46 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_8483990dde02_46 1999, check_8483990dde02_46 2000, check_8483990dde02_46 10000, check_8483990dde02_46 10001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第五十一条　任何单位和个人不得阻挠环境卫生设施的建设和改造；不得改变环境卫生设施的使用性质；不得损坏环境卫生设施及附属设施；不得擅自拆除、移动或者停用公共环境卫生设施。因城市规划建设确需拆除、移动或者停用的，应当提前告知所在地城市管理部门并按照规定办理手续。拆除的设施，应当按照方便使用和不低于原有标准、规模进行重建或者补建。
违反规定，占用、损毁环境卫生设施的，责令恢复原状，并处以五百元以上二千元以下罚款。擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途的，责令恢复原状，并处以五千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8483990dde02_51 := inBand 50000 200000
theorem rule_8483990dde02_51 (fen : Nat) :
    check_8483990dde02_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8483990dde02_51 49999, check_8483990dde02_51 50000, check_8483990dde02_51 200000, check_8483990dde02_51 200001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第六十三条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_8483990dde02_63 := reached 20210501
theorem rule_8483990dde02_63 (d : Nat) (h : check_8483990dde02_63 d) (later : Nat) (le : d ≤ later) :
    check_8483990dde02_63 later := reached_later h le
example : ¬ check_8483990dde02_63 20210430 ∧ check_8483990dde02_63 20210501 := by
  unfold check_8483990dde02_63 reached
  decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文
第三十九条　违反本条例规定，擅自拆除、改动城市排水、污水处理设施的，由市政工程设施主管部门责令改正，恢复原状或者采取其他补救措施，处五万元以上十万元以下的罚款；造成严重后果的，处十万元以上三十万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_58a254635a00_39 := inBand 5000000 10000000
theorem rule_58a254635a00_39 (fen : Nat) :
    check_58a254635a00_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_58a254635a00_39 4999999, check_58a254635a00_39 5000000, check_58a254635a00_39 10000000, check_58a254635a00_39 10000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文
第四十条　违反本条例规定，城市排水与污水处理设施覆盖范围内的排水单位和个人，未按照国家有关规定将污水排入城市排水设施，或者在雨水、污水分流地区将污水排入雨水管网的，由市政工程设施主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例规定，在雨水、污水分流地区，建设单位、施工单位将雨水管网、污水管网相互混接的，由市政工程设施主管部门责令改正，处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_58a254635a00_40 := inBand 10000000 20000000
theorem rule_58a254635a00_40 (fen : Nat) :
    check_58a254635a00_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_58a254635a00_40 9999999, check_58a254635a00_40 10000000, check_58a254635a00_40 20000000, check_58a254635a00_40 20000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文
第四十一条　违反本条例规定，从事危及城市排水与污水处理设施安全的活动的，由市政工程设施主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下的罚款，对个人处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_58a254635a00_41 := inBand 10000000 30000000
theorem rule_58a254635a00_41 (fen : Nat) :
    check_58a254635a00_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_58a254635a00_41 9999999, check_58a254635a00_41 10000000, check_58a254635a00_41 30000000, check_58a254635a00_41 30000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文
第四十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_58a254635a00_45 := reached 20250501
theorem rule_58a254635a00_45 (d : Nat) (h : check_58a254635a00_45 d) (later : Nat) (le : d ≤ later) :
    check_58a254635a00_45 later := reached_later h le
example : ¬ check_58a254635a00_45 20250430 ∧ check_58a254635a00_45 20250501 := by
  unfold check_58a254635a00_45 reached
  decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第二十三条　排水管理部门应当在接到申请之日起5个工作日内，对符合下列条件的，予以核发污水排入排水管网许可证：
（一）污水排放口的设置符合城市排水规划的要求；
（二）排放的污水符合国家和地方相关标准；
（三）已按规定建设相应的污水预处理设施；
（四）已在排放口设置专用检测井；
（五）因排放污水易对城市排水管网及其附属设施正常运行造成危害的重点排污工业企业，已在排放口安装能够对水量、酸碱度、化学需氧量或总有机碳进行检测的在线检测装置；其他重点排污工业企业和重点排水户，具备对水量、酸碱度、化学需氧量、悬浮物和氨氮等进行检测的能力和相应的水量、水质检测制度。
工作日数余量 · 「5个工作日内」
-/
def check_8af34adee6d2_23 := remaining .workday 5
theorem rule_8af34adee6d2_23 (used : Nat) :
    (∃ r : Int, check_8af34adee6d2_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8af34adee6d2_23 .workday 4, check_8af34adee6d2_23 .workday 5, check_8af34adee6d2_23 .workday 6, check_8af34adee6d2_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第二十九条　排水户不得有下列行为：
（一）未取得污水排入排水管网许可证，向城市公共排水设施排放污水；
（二）超过污水排入排水管网许可证有效期限向城市公共排水设施排放污水；
（三）违反污水排入排水管网许可证规定内容、不符合本条例第二十三条第二款规定的标准向城市公共排水设施排放污水；
（四）其他违反城市排水管理规定的行为。
禁止行为 · 「排水户不得有下列行为：」
-/
def check_8af34adee6d2_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8af34adee6d2_29 (x1 x2 x3 x4 : Bool) :
    check_8af34adee6d2_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8af34adee6d2_29, and_assoc]
example : (check_8af34adee6d2_29 false false false false, check_8af34adee6d2_29 false false false true, check_8af34adee6d2_29 true false false false) =
    (false, true, true) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第三十九条　禁止下列损害城市公共排水设施的行为：
（一）堵塞、损毁、盗窃城市公共排水设施；
（二）向城市公共排水设施倾倒垃圾、渣土、粪便、施工泥浆等废弃物；
（三）向城市公共排水设施倾倒有毒有害、易燃易爆物品和抛入明火；
（四）擅自向城市公共排水管网加压排水或占压、穿越城市公共排水设施的；
（五）擅自拆卸城市公共排水设施或截流、改变排水流向；
（六）其他损害城市公共排水设施的行为。
禁止行为 · 「禁止下列损害城市公共排水设施的行为：」
-/
def check_8af34adee6d2_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8af34adee6d2_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8af34adee6d2_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8af34adee6d2_39, and_assoc]
example : (check_8af34adee6d2_39 false false false false false false, check_8af34adee6d2_39 false false false false false true, check_8af34adee6d2_39 true false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第四十二条　违反本条例第十二条第一款规定，未将污水排入城市公共排水设施的，由城市排水行政主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；未按规定缴纳污水处理费的，由城市排水行政主管部门责令限期缴纳，逾期拒不缴纳的，处应缴纳污水处理费数额一倍以上三倍以下罚款。
违反本条例第十二条第二款规定的，建设单位、施工单位将雨水管网、污水管网相互混接的，由城市排水行政主管部门责令改正，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_8af34adee6d2_42 := inBand 10000000 20000000
theorem rule_8af34adee6d2_42 (fen : Nat) :
    check_8af34adee6d2_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_8af34adee6d2_42 9999999, check_8af34adee6d2_42 10000000, check_8af34adee6d2_42 20000000, check_8af34adee6d2_42 20000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第四十三条　违反本条例第二十九条第一、二、四项规定之一的，由城市排水行政主管部门责令停止违法行为、限期改正，处五万元以上十万元以下罚款。
违反本条例第二十九条第三项规定的，由城市排水行政主管部门责令停止违法行为、限期改正，处一万元以上三万元以下罚款；造成严重后果的，处五万元以上十万元以下罚款，并可吊销污水排入排水管网许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8af34adee6d2_43 := inBand 1000000 3000000
theorem rule_8af34adee6d2_43 (fen : Nat) :
    check_8af34adee6d2_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8af34adee6d2_43 999999, check_8af34adee6d2_43 1000000, check_8af34adee6d2_43 3000000, check_8af34adee6d2_43 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第四十四条　养护维修责任单位违反本条例第三十二条规定，不按照养护维修技术标准进行养护维修，造成排水管道污水外溢或者设施损坏，责令限期治理；逾期不治理的，由城市排水行政主管部门处五千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8af34adee6d2_44 := inBand 500000 3000000
theorem rule_8af34adee6d2_44 (fen : Nat) :
    check_8af34adee6d2_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8af34adee6d2_44 499999, check_8af34adee6d2_44 500000, check_8af34adee6d2_44 3000000, check_8af34adee6d2_44 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第四十五条　违反本条例第三十七条规定，有关单位未与施工单位、养护维修责任单位共同制定设施保护方案，并采取相应的安全防护措施的，由城市排水行政主管部门责令改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_8af34adee6d2_45 := inBand 2000000 5000000
theorem rule_8af34adee6d2_45 (fen : Nat) :
    check_8af34adee6d2_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_8af34adee6d2_45 1999999, check_8af34adee6d2_45 2000000, check_8af34adee6d2_45 5000000, check_8af34adee6d2_45 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第四十六条　违反本条例第三十八条规定的，由城市排水行政主管部门责令改正，处五万元以上十万元以下罚款；造成严重后果的，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_8af34adee6d2_46 := inBand 5000000 10000000
theorem rule_8af34adee6d2_46 (fen : Nat) :
    check_8af34adee6d2_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8af34adee6d2_46 4999999, check_8af34adee6d2_46 5000000, check_8af34adee6d2_46 10000000, check_8af34adee6d2_46 10000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第四十七条　违反本条例第三十九条规定，从事危及城市公共排水设施安全活动的，由城市排水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_8af34adee6d2_47 := inBand 10000000 30000000
theorem rule_8af34adee6d2_47 (fen : Nat) :
    check_8af34adee6d2_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_8af34adee6d2_47 9999999, check_8af34adee6d2_47 10000000, check_8af34adee6d2_47 30000000, check_8af34adee6d2_47 30000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文
第四十五条　本条例自2023年12月31日起施行。
施行日 · 「本条例自2023年12月31日起施行。」
-/
def check_f15c3b689913_45 := reached 20231231
theorem rule_f15c3b689913_45 (d : Nat) (h : check_f15c3b689913_45 d) (later : Nat) (le : d ≤ later) :
    check_f15c3b689913_45 later := reached_later h le
example : ¬ check_f15c3b689913_45 20231230 ∧ check_f15c3b689913_45 20231231 := by
  unfold check_f15c3b689913_45 reached
  decide

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文
第二十七条　城市管理综合行政执法部门对先行登记保存的工具或者有关物品应当在七日内作出处理决定。
依法对物品、设备等实施查封、扣押的，应当妥善保管，不得损毁、破坏。
日数余量 · 「七日内」
-/
def check_9a37abb5fb9a_27 := remaining .day 7
theorem rule_9a37abb5fb9a_27 (used : Nat) :
    (∃ r : Int, check_9a37abb5fb9a_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_9a37abb5fb9a_27 .day 6, check_9a37abb5fb9a_27 .day 7, check_9a37abb5fb9a_27 .day 8, check_9a37abb5fb9a_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文
第二十八条　解除登记保存或者查封、扣押后，城市管理综合行政执法部门应当通知当事人及时认领。当事人逾期不认领或者当事人无法查明的，城市管理综合行政执法部门应当在其门户网站上发布认领公告，当事人应当在公告发布之日起六十日内领回。因逾期未领回所造成的损失，由当事人自行承担。
日数余量 · 「六十日内」
-/
def check_9a37abb5fb9a_28 := remaining .day 60
theorem rule_9a37abb5fb9a_28 (used : Nat) :
    (∃ r : Int, check_9a37abb5fb9a_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_9a37abb5fb9a_28 .day 59, check_9a37abb5fb9a_28 .day 60, check_9a37abb5fb9a_28 .day 61, check_9a37abb5fb9a_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文
第三十七条　城市管理综合行政执法部门应当对违反城市管理法律、法规的行为建立健全举报制度。
城市管理综合行政执法部门收到举报后，应当及时核查处理，核查处理结果于五日内告知举报人；对不属于本单位职责范围的，应当向举报人说明情况，并在三日内移送有关部门处理。
城市管理综合行政执法部门对提供重要线索，协助查处重大违法行为的个人可以予以奖励。
日数余量 · 「三日内」
-/
def check_9a37abb5fb9a_37 := remaining .day 3
theorem rule_9a37abb5fb9a_37 (used : Nat) :
    (∃ r : Int, check_9a37abb5fb9a_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9a37abb5fb9a_37 .day 2, check_9a37abb5fb9a_37 .day 3, check_9a37abb5fb9a_37 .day 4, check_9a37abb5fb9a_37 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第六十四条　违反本条例规定，有下列行为之一的，由市、县级人民政府环境保护主管部门责令停止排污或者限制生产、停产整治，并处十万元以上三十万元以下的罚款；情节较重的，并处三十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。受到罚款处罚，被责令改正，拒不执行的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
（一）未依法取得排污许可证排放大气污染物的；
（二）超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放大气污染物的。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_685506ab50f3_64 := inBand 10000000 30000000
theorem rule_685506ab50f3_64 (fen : Nat) :
    check_685506ab50f3_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_685506ab50f3_64 9999999, check_685506ab50f3_64 10000000, check_685506ab50f3_64 30000000, check_685506ab50f3_64 30000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第六十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护主管部门责令限期改正，处二万元以上五万元以下的罚款；情节较重的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）未按照规定安装大气污染物排放自动监测、监控等设备或者未按照规定与环境保护主管部门的监控设备联网，并保证监测设备正常运行的；
（二）破坏、损毁或者擅自拆除、闲置大气污染物排放自动监测设备的；
（三）重点排污单位不公开或者不如实公开自动监测数据的；
（四）　篡改、伪造监测数据的；
（五）未按照规定设置大气污染物排放口的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_685506ab50f3_65 := inBand 2000000 5000000
theorem rule_685506ab50f3_65 (fen : Nat) :
    check_685506ab50f3_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_685506ab50f3_65 1999999, check_685506ab50f3_65 2000000, check_685506ab50f3_65 5000000, check_685506ab50f3_65 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第六十六条　违反本条例规定，重点排污单位未按要求设置电子显示屏，如实公开环境信息的，由市、县级人民政府环境保护主管部门责令改正，并处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_685506ab50f3_66 := inBand 1000000 3000000
theorem rule_685506ab50f3_66 (fen : Nat) :
    check_685506ab50f3_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_685506ab50f3_66 999999, check_685506ab50f3_66 1000000, check_685506ab50f3_66 3000000, check_685506ab50f3_66 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第六十七条　违反本条例规定，企业事业单位有下列行为之一的，由市、县级环境保护主管部门责令改正，可以处一万元以上三万元以下的罚款：
（一）未按规定开展突发环境事件风险评估工作，确定风险等级的；
（二）未按规定将突发环境事件应急预案备案的。
任一情形 · 「违反本条例规定，企业事业单位有下列行为之一的，由市、县级环境保护主管部门责令改正，可以处一万元以上三万元以下的罚款：」
-/
def check_685506ab50f3_67 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_685506ab50f3_67 (x1 x2 : Bool) :
    check_685506ab50f3_67 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_685506ab50f3_67]
example : (check_685506ab50f3_67 false false, check_685506ab50f3_67 false true, check_685506ab50f3_67 true false) =
    (false, true, true) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第六十八条　违反本条例规定，以拒绝进入现场等方式拒不接受环境保护主管部门及其委托的环境监察机构或者其他负有大气环境保护监督管理职责的部门的监督检查，或者在接受监督检查时弄虚作假的，由市、县级人民政府环境保护主管部门或者其他负有大气环境保护监督管理职责的部门责令改正，处二万元以上六万元以下的罚款；情节较重的，处六万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上六万元以下的罚款」
-/
def check_685506ab50f3_68 := inBand 2000000 6000000
theorem rule_685506ab50f3_68 (fen : Nat) :
    check_685506ab50f3_68 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 4000000 :=
  offset_iff 2000000 6000000 fen (by decide)
example : (check_685506ab50f3_68 1999999, check_685506ab50f3_68 2000000, check_685506ab50f3_68 6000000, check_685506ab50f3_68 6000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第六十九条　违反本条例规定，在禁燃区内新建、改建、扩建燃用高污染燃料的设施，或者未按照规定停止燃用高污染燃料的，由市、县级人民政府环境保护主管部门没收燃用高污染燃料的设施，并处二万元以上六万元以下的罚款；情节较重的，并处六万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上六万元以下的罚款」
-/
def check_685506ab50f3_69 := inBand 2000000 6000000
theorem rule_685506ab50f3_69 (fen : Nat) :
    check_685506ab50f3_69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 4000000 :=
  offset_iff 2000000 6000000 fen (by decide)
example : (check_685506ab50f3_69 1999999, check_685506ab50f3_69 2000000, check_685506ab50f3_69 6000000, check_685506ab50f3_69 6000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十一条　违反本条例规定，在城市建成区及市、县级人民政府划定的其他区域内，从事餐饮服务的企业及其他生产经营者、建筑工地等食堂炉灶未使用清洁能源的，由市、县级人民政府确定的监督管理部门责令停止使用，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_685506ab50f3_71 := inBand 1000000 3000000
theorem rule_685506ab50f3_71 (fen : Nat) :
    check_685506ab50f3_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_685506ab50f3_71 999999, check_685506ab50f3_71 1000000, check_685506ab50f3_71 3000000, check_685506ab50f3_71 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十二条　违反本条例规定，伪造机动车、非道路移动机械排放检验结果或者出具虚假排放检验报告的，由市、县级环境保护主管部门没收违法所得，并处十万元以上三十万元以下的罚款；情节较重的，并处三十万元以上五十万元以下的罚款；情节严重的，由负责资质认定的部门取消其检验资格。
违反本条例规定，未按规定建立机动车环保检测档案，保存检测信息和有关技术资料，或者未向环境保护主管部门实时传送检测数据、视频监控等相关资料的，由市、县级环境保护主管部门责令改正，并处一万元以上三万元以下的罚款；拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_685506ab50f3_72 := inBand 10000000 30000000
theorem rule_685506ab50f3_72 (fen : Nat) :
    check_685506ab50f3_72 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_685506ab50f3_72 9999999, check_685506ab50f3_72 10000000, check_685506ab50f3_72 30000000, check_685506ab50f3_72 30000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十三条　违反本条例规定，企业事业单位和其他生产经营者有下列行为之一的，由市、县级人民政府确定的监督管理部门根据各自职责责令改正，处一万元以上三万元以下的罚款；情节较重的，处三万元以上十万元以下的罚款；拒不改正的，责令其停工整治。受到罚款处罚，被责令改正，拒不改正的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）从事房屋建筑、市政基础设施建设、矿山开采及加工、河道整治、建筑物拆除、物料运输和堆放、园林绿化等易产生扬尘污染的活动，未采取有效措施防治扬尘污染的；
（二）易产生扬尘污染的物料堆场未采取有效措施防治扬尘污染的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_685506ab50f3_73 := inBand 1000000 3000000
theorem rule_685506ab50f3_73 (fen : Nat) :
    check_685506ab50f3_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_685506ab50f3_73 999999, check_685506ab50f3_73 1000000, check_685506ab50f3_73 3000000, check_685506ab50f3_73 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十四条　违反本条例规定，国有土地的使用人或管理人和集体土地的所有人或使用人，未对裸露地面依法采取扬尘防治措施的，由市、县级人民政府确定的监督管理部门根据各自职责责令改正，处一万元以上三万元以下的罚款；情节较重的，处三万元以上十万元以下的罚款；拒不改正的，责令其停工整治。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_685506ab50f3_74 := inBand 1000000 3000000
theorem rule_685506ab50f3_74 (fen : Nat) :
    check_685506ab50f3_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_685506ab50f3_74 999999, check_685506ab50f3_74 1000000, check_685506ab50f3_74 3000000, check_685506ab50f3_74 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十五条　违反本条例规定，运输易产生扬尘污染物料的车辆，未采取密闭或其他防护措施的，由市、县级人民政府确定的监督管理部门责令改正，处二千元以上五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_685506ab50f3_75 := inBand 200000 500000
theorem rule_685506ab50f3_75 (fen : Nat) :
    check_685506ab50f3_75 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_685506ab50f3_75 199999, check_685506ab50f3_75 200000, check_685506ab50f3_75 500000, check_685506ab50f3_75 500001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十六条　违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护主管部门责令改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款；拒不改正的，责令停产整治或者报经有批准权的人民政府批准，责令停业、关闭：
（一）产生含挥发性有机物废气的生产和服务活动，未在密闭空间或者设备中进行，未设置废气收集处理系统；无法密闭的，未采取措施减少废气排放的；
（二）排放挥发性有机物，未记录、保存相关排放信息和生产信息的；
（三）储油（气）库、加油（气）站及油（气）罐车未按规定安装并正常使用油气回收设施的；
（四）石油、化工以及其他生产和使用有机溶剂的企业，未采取措施对管道、设备进行日常维护、维修，减少物料泄漏或者对泄漏的物料未及时收集处理的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_685506ab50f3_76 := inBand 2000000 5000000
theorem rule_685506ab50f3_76 (fen : Nat) :
    check_685506ab50f3_76 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_685506ab50f3_76 1999999, check_685506ab50f3_76 2000000, check_685506ab50f3_76 5000000, check_685506ab50f3_76 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十七条　违反本条例规定，企业事业单位和其他生产经营者未采取措施防止排放恶臭气体的，由市、县级环境保护主管部门责令限期改正，处一万元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款；拒不改正的责令停工整治或者停业整治。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_685506ab50f3_77 := inBand 1000000 3000000
theorem rule_685506ab50f3_77 (fen : Nat) :
    check_685506ab50f3_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_685506ab50f3_77 999999, check_685506ab50f3_77 1000000, check_685506ab50f3_77 3000000, check_685506ab50f3_77 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十八条　违反本条例规定，露天焚烧秸秆、落叶、枯草等产生烟尘污染的物质，在禁止燃放区域燃放烟花爆竹的，由市、县级以上人民政府确定的监督管理部门责令改正，并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_685506ab50f3_78 := inBand 50000 200000
theorem rule_685506ab50f3_78 (fen : Nat) :
    check_685506ab50f3_78 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_685506ab50f3_78 49999, check_685506ab50f3_78 50000, check_685506ab50f3_78 200000, check_685506ab50f3_78 200001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第八十条　违反本条例规定，在禁止区域内露天烧烤食品的，由市、县级城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上一千五百元以下的罚款；情节较重的，并处一千五百元以上五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_685506ab50f3_80 := inBand 500000 2000000
theorem rule_685506ab50f3_80 (fen : Nat) :
    check_685506ab50f3_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_685506ab50f3_80 499999, check_685506ab50f3_80 500000, check_685506ab50f3_80 2000000, check_685506ab50f3_80 2000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第八十一条　违反本条例规定，在居民住宅楼等非商用建筑、未设立配套规划专用烟道的商住综合楼、商住综合楼内与居住层相邻的楼层内新建、改建、扩建排放油烟的餐饮服务项目的，由市、县级人民政府确定的监督管理部门责令改正；拒不改正的，予以关闭，并处一万元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_685506ab50f3_81 := inBand 1000000 3000000
theorem rule_685506ab50f3_81 (fen : Nat) :
    check_685506ab50f3_81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_685506ab50f3_81 999999, check_685506ab50f3_81 1000000, check_685506ab50f3_81 3000000, check_685506ab50f3_81 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第八十二条　违反本条例规定，未按照规定启动重污染天气应急预案的企业，由市、县级环境保护主管部门责令立即改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_685506ab50f3_82 := inBand 1000000 3000000
theorem rule_685506ab50f3_82 (fen : Nat) :
    check_685506ab50f3_82 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_685506ab50f3_82 999999, check_685506ab50f3_82 1000000, check_685506ab50f3_82 3000000, check_685506ab50f3_82 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文
第十二条　一级保护区为非建设区和非旅游区，区域内禁止下列行为：
（一）新建、改建、扩建水利、保护水源或供水工程以外的工程项目；
（二）直接或间接向水体排放污水、废液、倾倒垃圾、渣土和其它固体废弃物；
（三）进行水上训练以及其它水上体育、娱乐活动；
（四）洗刷车辆、衣物和其它器具；
（五）毒鱼、炸鱼、电鱼；
（六）网箱养鱼及对水质有污染的养殖；
（七）在滩地和岸坡堆放、贮存固体废弃物和其它污染物；
（八）在滩地和岸坡进行露营、野炊等污染水质的旅游活动；
（九）在两库坝上设置商业网点；
（十）在水库滩地和岸坡设置禽、畜养殖场和屠宰场；
（十一）其它污染水源水质的行为。
禁止行为 · 「一级保护区为非建设区和非旅游区，区域内禁止下列行为：」
-/
def check_4af2a121340d_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4af2a121340d_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4af2a121340d_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4af2a121340d_12, and_assoc]
example : (check_4af2a121340d_12 false false false false false false false false false false false, check_4af2a121340d_12 false false false false false false false false false false true, check_4af2a121340d_12 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文
第二十一条　违反本条例第十二条第一项、第十三条规定开工建设的，由县级以上人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_4af2a121340d_21 := inBand 10000000 50000000
theorem rule_4af2a121340d_21 (fen : Nat) :
    check_4af2a121340d_21 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4af2a121340d_21 9999999, check_4af2a121340d_21 10000000, check_4af2a121340d_21 50000000, check_4af2a121340d_21 50000001) =
    (false, true, true, false) := by decide

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文
第二十三条　违反本条例第十六条第一项规定，排放水污染物超过国家或者地方水污染物排放标准，或者超过重点水污染物排放总量控制指标的，由县级以上人民政府生态环境主管部门责令改正或者责令限制生产、停产整治，并处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_4af2a121340d_23 := inBand 20000000 100000000
theorem rule_4af2a121340d_23 (fen : Nat) :
    check_4af2a121340d_23 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_4af2a121340d_23 19999999, check_4af2a121340d_23 20000000, check_4af2a121340d_23 100000000, check_4af2a121340d_23 100000001) =
    (false, true, true, false) := by decide

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文
第二十四条　利用不正常运行水污染防治设施等逃避监管的方式排放水污染物的，由县级以上人民政府生态环境主管部门责令改正或者责令限制生产、停产整治，并处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_4af2a121340d_24 := inBand 20000000 100000000
theorem rule_4af2a121340d_24 (fen : Nat) :
    check_4af2a121340d_24 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_4af2a121340d_24 19999999, check_4af2a121340d_24 20000000, check_4af2a121340d_24 100000000, check_4af2a121340d_24 100000001) =
    (false, true, true, false) := by decide

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文
第十六条　本规定自2026年9月1日起施行。
施行日 · 「本规定自2026年9月1日起施行。」
-/
def check_c1e68a807069_16 := reached 20260901
theorem rule_c1e68a807069_16 (d : Nat) (h : check_c1e68a807069_16 d) (later : Nat) (le : d ≤ later) :
    check_c1e68a807069_16 later := reached_later h le
example : ¬ check_c1e68a807069_16 20260831 ∧ check_c1e68a807069_16 20260901 := by
  unfold check_c1e68a807069_16 reached
  decide

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文
第三十八条　本条例自2024年12月31日起施行。
施行日 · 「本条例自2024年12月31日起施行。」
-/
def check_cf6832bcf45d_38 := reached 20241231
theorem rule_cf6832bcf45d_38 (d : Nat) (h : check_cf6832bcf45d_38 d) (later : Nat) (le : d ≤ later) :
    check_cf6832bcf45d_38 later := reached_later h le
example : ¬ check_cf6832bcf45d_38 20241230 ∧ check_cf6832bcf45d_38 20241231 := by
  unfold check_cf6832bcf45d_38 reached
  decide

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文
第六十一条　本条例自2023年12月31日起施行。
施行日 · 「本条例自2023年12月31日起施行。」
-/
def check_fc1a52ed38b8_61 := reached 20231231
theorem rule_fc1a52ed38b8_61 (d : Nat) (h : check_fc1a52ed38b8_61 d) (later : Nat) (le : d ≤ later) :
    check_fc1a52ed38b8_61 later := reached_later h le
example : ¬ check_fc1a52ed38b8_61 20231230 ∧ check_fc1a52ed38b8_61 20231231 := by
  unfold check_fc1a52ed38b8_61 reached
  decide

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文
第四十四条　违反本条例第十八条规定，损坏、迁移或者擅自拆除历史建筑的，由正定县人民政府负责行使城乡规划处罚权的部门会同文物主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城市管理综合行政执法主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_705e708effef_44 := inBand 20000000 50000000
theorem rule_705e708effef_44 (fen : Nat) :
    check_705e708effef_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_705e708effef_44 19999999, check_705e708effef_44 20000000, check_705e708effef_44 50000000, check_705e708effef_44 50000001) =
    (false, true, true, false) := by decide

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文
第五十条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_705e708effef_50 := reached 20191001
theorem rule_705e708effef_50 (d : Nat) (h : check_705e708effef_50 d) (later : Nat) (le : d ≤ later) :
    check_705e708effef_50 later := reached_later h le
example : ¬ check_705e708effef_50 20190930 ∧ check_705e708effef_50 20191001 := by
  unfold check_705e708effef_50 reached
  decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文
第十条　公民非正常死亡需要尸检的，应由县级以上司法机关进行尸检并出具准予火化证明，自出具准予火化证明之日起7日内实施火化。
确需暂时保留遗体的，应由县级以上司法机关出具暂时保留遗体证明，保存时间一般不超过6个月。
特殊情况需延期保留的，由市级以上司法机关批准，并出具延期保留遗体证明。但延长期限不得超过12个月，逾期由殡葬管理机构予以火化。
日数余量 · 「自出具准予火化证明之日起7日内」
-/
def check_dca72305f2b7_10 := remaining .day 7
theorem rule_dca72305f2b7_10 (used : Nat) :
    (∃ r : Int, check_dca72305f2b7_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_dca72305f2b7_10 .day 6, check_dca72305f2b7_10 .day 7, check_dca72305f2b7_10 .day 8, check_dca72305f2b7_10 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文
第二十五条　举办丧事时禁止下列行为：
（一）结阴亲、做道场、请巫婆神汉等封建迷信活动；
（二）在城市市区的非专用殡仪活动场所摆放花圈、花篮；
（三）妨害公共秩序、危害公共安全、侵害他人合法权益。
禁止行为 · 「举办丧事时禁止下列行为：」
-/
def check_dca72305f2b7_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dca72305f2b7_25 (x1 x2 x3 : Bool) :
    check_dca72305f2b7_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dca72305f2b7_25, and_assoc]
example : (check_dca72305f2b7_25 false false false, check_dca72305f2b7_25 false false true, check_dca72305f2b7_25 true false false) =
    (false, true, true) := by decide

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文
第四十七条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_c434f227a4e4_47 := reached 20250501
theorem rule_c434f227a4e4_47 (d : Nat) (h : check_c434f227a4e4_47 d) (later : Nat) (le : d ≤ later) :
    check_c434f227a4e4_47 later := reached_later h le
example : ¬ check_c434f227a4e4_47 20250430 ∧ check_c434f227a4e4_47 20250501 := by
  unfold check_c434f227a4e4_47 reached
  decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文
第四十五条　违反本条例第二十六条规定的，由市、县级水行政主管部门给予警告，责令停止违法行为、赔偿损失、采取补救措施、没收违法所得，可以视情节和危害程度处以罚款：
（一）违反第（一）项规定的，处以二百元以下罚款；
（二）违反第（二）、（三）项规定的，处以五十元以上五百元以下罚款；
（三）违反第（四）项规定的，处以一万元以上三万元以下罚款；
（四）违反第（五）、（六）项规定的，处以一万元以上五万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_9f9076951686_45 := inBand 5000 50000
theorem rule_9f9076951686_45 (fen : Nat) :
    check_9f9076951686_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_9f9076951686_45 4999, check_9f9076951686_45 5000, check_9f9076951686_45 50000, check_9f9076951686_45 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文
第四十七条　违反本条例第二十八条规定，在河道管理范围内（除堤防、护堤地以外）进行未经批准的活动的，由市、县级水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，没收违法所得，并可处以警告或者一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9f9076951686_47 := inBand 1000000 5000000
theorem rule_9f9076951686_47 (fen : Nat) :
    check_9f9076951686_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9f9076951686_47 999999, check_9f9076951686_47 1000000, check_9f9076951686_47 5000000, check_9f9076951686_47 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文
第十九条　在滹沱河水域内禁止从事下列行为：
（一）未办理船舶登记擅自使用游乐船、漂流船艇(筏)进入水域；
（二）捕捞水生动物；
（三）清洗车辆、宠物或者其他物品；
（四）排放、倾倒废水、废液、废渣或者其他废弃物；
（五）其他损害、污染水体的行为。
禁止行为 · 「在滹沱河水域内禁止从事下列行为：」
-/
def check_63307f983d56_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_63307f983d56_19 (x1 x2 x3 x4 x5 : Bool) :
    check_63307f983d56_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_63307f983d56_19, and_assoc]
example : (check_63307f983d56_19 false false false false false, check_63307f983d56_19 false false false false true, check_63307f983d56_19 true false false false false) =
    (false, true, true) := by decide

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文
第四十三条　有下列情形之一的，市人民政府生态环境主管部门、水行政主管部门应当会同有关部门约谈该县级人民政府的主要负责人，要求其采取措施及时整改，并将约谈情况向社会公开：
（一）乱建、乱占、乱堆、乱采等问题严重的；
（二）超过重点水污染物排放总量控制指标的；
（三）发生重大、特别重大水污染事件的；
（四）入河排污口问题突出，对水环境保护目标造成严重影响的；
（五）存在公众反映强烈、影响社会稳定的突出生态环境问题的；
（六）其他依法应当约谈的情形。
任一情形 · 「有下列情形之一的，市人民政府生态环境主管部门、水行政主管部门应当会同有关部门约谈该县级人民政府的主要负责人，要求其采取措施及时整改，并将约谈情况向社会公开：」
-/
def check_63307f983d56_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_63307f983d56_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_63307f983d56_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_63307f983d56_43, and_assoc]
example : (check_63307f983d56_43 false false false false false false, check_63307f983d56_43 false false false false false true, check_63307f983d56_43 true false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文
第四十六条　违反本条例第十九条第一项规定，未办理船舶登记擅自使用游乐船、漂流船艇(筏)进入水域的，由市、沿河县（市、区）人民政府有关部门责令停止违法行为，处二百元以上五百元以下罚款。
违反第十九条第二项规定，捕捞水生动物的，由市、沿河县（市、区）人民政府有关部门责令停止违法行为，没收捕获物、捕捞工具和违法所得，处五百元以上五千元以下罚款。
违反第十九条第三项规定，清洗车辆、宠物或者其他物品的，由市、沿河县（市、区）人民政府有关部门责令停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_63307f983d56_46 := inBand 20000 50000
theorem rule_63307f983d56_46 (fen : Nat) :
    check_63307f983d56_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_63307f983d56_46 19999, check_63307f983d56_46 20000, check_63307f983d56_46 50000, check_63307f983d56_46 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文
第四十七条　违反本条例第二十八条规定，有下列行为之一的，由县级以上人民政府有关部门根据职责分工，责令停止违法行为，并分别给予以下处罚：
（一）损害花草树木的，处三百元以上五百元以下罚款；
（二）焚烧秸秆、落叶、枯草等的，可以处五百元以上二千元以下罚款；
（三）在非划定区域设置经营摊点的，处五十元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款；
（四）在非划定区域露营的，处五十元以上二百元以下罚款；
（五）在非划定区域野炊的，处五百元以上五千元以下罚款。
任一情形 · 「违反本条例第二十八条规定，有下列行为之一的，由县级以上人民政府有关部门根据职责分工，责令停止违法行为，并分别给予以下处罚：」
-/
def check_63307f983d56_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_63307f983d56_47 (x1 x2 x3 x4 x5 : Bool) :
    check_63307f983d56_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_63307f983d56_47, and_assoc]
example : (check_63307f983d56_47 false false false false false, check_63307f983d56_47 false false false false true, check_63307f983d56_47 true false false false false) =
    (false, true, true) := by decide

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文
第五十二条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_63307f983d56_52 := reached 20221101
theorem rule_63307f983d56_52 (d : Nat) (h : check_63307f983d56_52 d) (later : Nat) (le : d ≤ later) :
    check_63307f983d56_52 later := reached_later h le
example : ¬ check_63307f983d56_52 20221031 ∧ check_63307f983d56_52 20221101 := by
  unfold check_63307f983d56_52 reached
  decide

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文
第四十一条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_b79d3df4ead1_41 := reached 20220501
theorem rule_b79d3df4ead1_41 (d : Nat) (h : check_b79d3df4ead1_41 d) (later : Nat) (le : d ≤ later) :
    check_b79d3df4ead1_41 later := reached_later h le
example : ¬ check_b79d3df4ead1_41 20220430 ∧ check_b79d3df4ead1_41 20220501 := by
  unfold check_b79d3df4ead1_41 reached
  decide

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文
第五十二条　违反本条例第二十七条第三项规定，生活垃圾分类投放管理责任人未按照分类标准和实际需要设置生活垃圾分类收集点位，配备分类收集容器、设施的，由生活垃圾分类主管部门责令改正；拒不改正的，处三千元以上一万元以下的罚款。
违反本条例第二十七条第五项规定，生活垃圾分类投放管理责任人将分类投放的生活垃圾交由不符合规定的单位进行收集、运输的，由生活垃圾分类主管部门责令改正；拒不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_675c1008128c_52 := inBand 300000 1000000
theorem rule_675c1008128c_52 (fen : Nat) :
    check_675c1008128c_52 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_675c1008128c_52 299999, check_675c1008128c_52 300000, check_675c1008128c_52 1000000, check_675c1008128c_52 1000001) =
    (false, true, true, false) := by decide

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文
第五十三条　违反本条例第二十八条第一项、第二项规定，未在指定的地点或者指定收集容器、设施分类投放生活垃圾的，由生活垃圾分类主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以下的罚款。
依据前款规定应当受到处罚的个人，自愿参加生活垃圾分类相关社区服务活动的，生活垃圾分类主管部门可以依法从轻、减轻处罚。
违反本条例第二十八条第一项规定，随意倾倒、抛撒、焚烧或者堆放生活垃圾的，由生活垃圾分类主管部门责令改正，对单位处五万元以上五十万元以下的罚款，没收违法所得；个人有该项行为的，责令改正，处一百元以上五百元以下的罚款，没收违法所得。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_675c1008128c_53 := inBand 10000 50000
theorem rule_675c1008128c_53 (fen : Nat) :
    check_675c1008128c_53 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_675c1008128c_53 9999, check_675c1008128c_53 10000, check_675c1008128c_53 50000, check_675c1008128c_53 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文
第六十条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_675c1008128c_60 := reached 20210501
theorem rule_675c1008128c_60 (d : Nat) (h : check_675c1008128c_60 d) (later : Nat) (le : d ≤ later) :
    check_675c1008128c_60 later := reached_later h le
example : ¬ check_675c1008128c_60 20210430 ∧ check_675c1008128c_60 20210501 := by
  unfold check_675c1008128c_60 reached
  decide

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文
第四十一条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_5e48f562cb68_41 := reached 20250901
theorem rule_5e48f562cb68_41 (d : Nat) (h : check_5e48f562cb68_41 d) (later : Nat) (le : d ≤ later) :
    check_5e48f562cb68_41 later := reached_later h le
example : ¬ check_5e48f562cb68_41 20250831 ∧ check_5e48f562cb68_41 20250901 := by
  unfold check_5e48f562cb68_41 reached
  decide

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文
第十一条　窨井盖维护管理责任主体巡查发现窨井盖安全隐患或者接到相关通知后，应当及时到达现场、设置警示标志、采取防护措施，并按照下列规定进行处置，在处置完成后恢复原状：
（一）窨井盖出现缺失、破损、无防坠落装置等安全隐患的，应当立即更换安装窨井盖、加装防坠落装置；不能立即处置的，应当在六小时内修补恢复；因极端天气或者其他特殊情况，维修更换时间可以延长至特殊情况结束后六小时；
（二）窨井盖出现沉陷、凸起、异响、井周路面破损等需要维修加固的隐患，应当在十二小时内完成处置，因基础沉降、塌陷等需采取工程措施的，在七十二小时内完成；
（三）对确需废弃的窨井，应当自废弃之日起五日内完成拆除、封填以及无害化处理，并将相关信息和资料报送相关行业主管部门。
日数余量 · 「自废弃之日起五日内」
-/
def check_3ebe4c897f91_11 := remaining .day 5
theorem rule_3ebe4c897f91_11 (used : Nat) :
    (∃ r : Int, check_3ebe4c897f91_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3ebe4c897f91_11 .day 4, check_3ebe4c897f91_11 .day 5, check_3ebe4c897f91_11 .day 6, check_3ebe4c897f91_11 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文
第十四条　禁止下列危害窨井盖安全的行为：
（一）盗窃、损毁、侵占窨井盖；
（二）擅自开启、移动窨井盖；
（三）损坏、擅自移动相关警示标志或者安全防护设施；
（四）擅自向检查井、工作井内倾倒污水，倾倒固体废弃物、餐厨垃圾、排放腐蚀性液体或者有害气体；
（五）向检查井、工作井丢弃可燃物或者堆放易燃易爆物品；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列危害窨井盖安全的行为：」
-/
def check_3ebe4c897f91_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3ebe4c897f91_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3ebe4c897f91_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3ebe4c897f91_14, and_assoc]
example : (check_3ebe4c897f91_14 false false false false false false, check_3ebe4c897f91_14 false false false false false true, check_3ebe4c897f91_14 true false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文
第三十六条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_28825b784aff_36 := reached 20260501
theorem rule_28825b784aff_36 (d : Nat) (h : check_28825b784aff_36 d) (later : Nat) (le : d ≤ later) :
    check_28825b784aff_36 later := reached_later h le
example : ¬ check_28825b784aff_36 20260430 ∧ check_28825b784aff_36 20260501 := by
  unfold check_28825b784aff_36 reached
  decide

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文
第二十五条　西柏坡红色旅游区内，禁止下列交通行为：
（一）未按交通信号通行；
（二）未在规定地点停放机动车；
（三）擅自设置或者撤除停车泊位，或者在停车泊位设置停车障碍；
（四）其他违反道路交通安全法律、法规关于道路通行规定的行为。
禁止行为 · 「西柏坡红色旅游区内，禁止下列交通行为：」
-/
def check_529e4f948d9e_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_529e4f948d9e_25 (x1 x2 x3 x4 : Bool) :
    check_529e4f948d9e_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_529e4f948d9e_25, and_assoc]
example : (check_529e4f948d9e_25 false false false false, check_529e4f948d9e_25 false false false true, check_529e4f948d9e_25 true false false false) =
    (false, true, true) := by decide

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文
第二十六条　西柏坡红色旅游区内，禁止下列经营行为：
（一）在非指定地点设摊、设点，在指定地点、区域外揽客、兜售商品；
（二）诱导、欺骗、纠缠、强迫或者变相强迫旅游者购买商品、接受服务；
（三）提供的商品或者服务不符合法定标准，危害消费者人身和财产安全；
（四）宣扬封建迷信，利用封建迷信骗取财物；
（五）违反明码标价规定；
（六）其他违法违规和违反诚实信用、公序良俗等原则的经营行为。
禁止行为 · 「西柏坡红色旅游区内，禁止下列经营行为：」
-/
def check_529e4f948d9e_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_529e4f948d9e_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_529e4f948d9e_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_529e4f948d9e_26, and_assoc]
example : (check_529e4f948d9e_26 false false false false false false, check_529e4f948d9e_26 false false false false false true, check_529e4f948d9e_26 true false false false false false) =
    (false, true, true) := by decide

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文
第三十三条　违反本条例第二十六条第（一）项规定的，责令改正，处五十元以上一百元以下的罚款；情节严重的，处五百元以上一千元以下的罚款；
违反第（二）项规定的，处五千元以上一万元以下的罚款；情节严重的，处一万元以上二万元以下的罚款；
违反第（三）项规定的，按照《中华人民共和国消费者权益保护法》相关规定予以处罚；
违反第（四）项规定，利用封建迷信骗取财物的，责令停止违法行为，没收违法所得，并处三千元以上二万元以下的罚款；
违反第（五）项规定，违反明码标价规定的，责令改正，没收违法所得，可以并处五千元以下的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_529e4f948d9e_33 := inBand 5000 10000
theorem rule_529e4f948d9e_33 (fen : Nat) :
    check_529e4f948d9e_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_529e4f948d9e_33 4999, check_529e4f948d9e_33 5000, check_529e4f948d9e_33 10000, check_529e4f948d9e_33 10001) =
    (false, true, true, false) := by decide

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文
第三十九条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_529e4f948d9e_39 := reached 20210801
theorem rule_529e4f948d9e_39 (d : Nat) (h : check_529e4f948d9e_39 d) (later : Nat) (le : d ≤ later) :
    check_529e4f948d9e_39 later := reached_later h le
example : ¬ check_529e4f948d9e_39 20210731 ∧ check_529e4f948d9e_39 20210801 := by
  unfold check_529e4f948d9e_39 reached
  decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第五十一条　违反本条例第二十四条规定，轨道交通工程项目（含甩项工程）未经安全评估投入运营的，由市轨道交通管理机构责令限期整改，并对轨道交通经营单位处二万元以上三万元以下的罚款，同时对其主要负责人处一万元以下的罚款；有严重安全隐患的，市轨道交通管理机构应当责令暂停运营。
罚款区间 · 「二万元以上三万元以下的罚款」
-/
def check_a4c2352d23d0_51 := inBand 2000000 3000000
theorem rule_a4c2352d23d0_51 (fen : Nat) :
    check_a4c2352d23d0_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_a4c2352d23d0_51 1999999, check_a4c2352d23d0_51 2000000, check_a4c2352d23d0_51 3000000, check_a4c2352d23d0_51 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第五十二条　违反本条例第二十八条规定，有下列行为之一的，由市轨道交通管理机构责令改正，暂时停止作业，可以处五万元以下的罚款；拒不改正的，责令停止作业，并处五万元以上二十万元以下的罚款；造成轨道交通设施损坏或者影响运营安全的，并处二十万元以上一百万元以下的罚款：
（一）未征得轨道交通经营单位同意进行作业；
（二）未制定和落实安全防护方案；
（三）未在作业过程中对作业影响区域进行动态监测或者未及时消除发现的安全隐患。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_a4c2352d23d0_52 := inBand 5000000 20000000
theorem rule_a4c2352d23d0_52 (fen : Nat) :
    check_a4c2352d23d0_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a4c2352d23d0_52 4999999, check_a4c2352d23d0_52 5000000, check_a4c2352d23d0_52 20000000, check_a4c2352d23d0_52 20000001) =
    (false, true, true, false) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第五十四条　轨道交通经营单位违反本条例第三十二条规定，未对设施设备定期检查、检测评估和及时养护维修、更新改造的，由市轨道交通管理机构责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款，并可以对其主要负责人处一万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_a4c2352d23d0_54 := inBand 500000 3000000
theorem rule_a4c2352d23d0_54 (fen : Nat) :
    check_a4c2352d23d0_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_a4c2352d23d0_54 499999, check_a4c2352d23d0_54 500000, check_a4c2352d23d0_54 3000000, check_a4c2352d23d0_54 3000001) =
    (false, true, true, false) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第五十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_a4c2352d23d0_59 := reached 20260101
theorem rule_a4c2352d23d0_59 (d : Nat) (h : check_a4c2352d23d0_59 d) (later : Nat) (le : d ≤ later) :
    check_a4c2352d23d0_59 later := reached_later h le
example : ¬ check_a4c2352d23d0_59 20251231 ∧ check_a4c2352d23d0_59 20260101 := by
  unfold check_a4c2352d23d0_59 reached
  decide

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文
第二十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_cddf7c614ada_20 := reached 20260501
theorem rule_cddf7c614ada_20 (d : Nat) (h : check_cddf7c614ada_20 d) (later : Nat) (le : d ≤ later) :
    check_cddf7c614ada_20 later := reached_later h le
example : ¬ check_cddf7c614ada_20 20260430 ∧ check_cddf7c614ada_20 20260501 := by
  unfold check_cddf7c614ada_20 reached
  decide

end LocalLaw.Supplement
