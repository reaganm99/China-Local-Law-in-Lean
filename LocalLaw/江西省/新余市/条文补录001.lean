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

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第十二条　饮用水水源二级保护区内，除准保护区内禁止的行为外，还禁止下列行为：
(一)新建、改建、扩建排放污染物的建设项目；
(二)设置排污口；
(三)游泳、垂钓、露营、野炊；
(四)葬坟，丢弃、掩埋动物尸体；
(五)经营餐饮活动。
禁止行为 · 「饮用水水源二级保护区内，除准保护区内禁止的行为外，还禁止下列行为：」
-/
def check_2b5c4e9dd3b9_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2b5c4e9dd3b9_12 (x1 x2 x3 x4 x5 : Bool) :
    check_2b5c4e9dd3b9_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2b5c4e9dd3b9_12, and_assoc]
example : (check_2b5c4e9dd3b9_12 false false false false false, check_2b5c4e9dd3b9_12 false false false false true, check_2b5c4e9dd3b9_12 true false false false false) =
    (false, true, true) := by decide

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第十三条　饮用水水源一级保护区内，除饮用水水源二级保护区和准保护区禁止的行为外，还禁止下列行为：
(一)新建、改建、扩建与供水设施和保护水源无关的建设项目；
(二)从事旅游活动。
禁止行为 · 「饮用水水源一级保护区内，除饮用水水源二级保护区和准保护区禁止的行为外，还禁止下列行为：」
-/
def check_2b5c4e9dd3b9_13 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2b5c4e9dd3b9_13 (x1 x2 : Bool) :
    check_2b5c4e9dd3b9_13 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2b5c4e9dd3b9_13]
example : (check_2b5c4e9dd3b9_13 false false, check_2b5c4e9dd3b9_13 false true, check_2b5c4e9dd3b9_13 true false) =
    (false, true, true) := by decide

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第二十九条　各级人民政府及其负有仙女湖水体保护监督管理职责的部门，违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
(一)发现污染和破坏仙女湖水体违法行为或者接到举报不依法调查处理的；
(二)未依法公开仙女湖水体水质相关信息的；
(三)篡改、伪造监测数据的；
(四)其他未依法履行职责的情形。
任一情形 · 「各级人民政府及其负有仙女湖水体保护监督管理职责的部门，违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_2b5c4e9dd3b9_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b5c4e9dd3b9_29 (x1 x2 x3 x4 : Bool) :
    check_2b5c4e9dd3b9_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b5c4e9dd3b9_29, and_assoc]
example : (check_2b5c4e9dd3b9_29 false false false false, check_2b5c4e9dd3b9_29 false false false true, check_2b5c4e9dd3b9_29 true false false false) =
    (false, true, true) := by decide

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第三十一条　违反本条例第十一条规定，按照下列规定予以处罚：
(一)违反第二至第六项规定的，由环境保护主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款；逾期不采取治理措施的，环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
有第二、三、六项行为之一的，处十万元以上一百万元以下的罚款，情节严重的，报经市人民政府批准，责令停业、关闭。有第四、五项行为之一的，处二万元以上二十万元以下的罚款。
(二)违反第七项规定的，由环境保护主管部门责令停止违法行为，处十万元以上二十万元以下的罚款；情节严重的，处二十万元以上五十万元以下的罚款；并报经市人民政府批准，责令拆除或者关闭。
(三)违反第八项规定的，由海事管理机构、渔业主管部门按照职责分工责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，海事管理机构、渔业主管部门按照职责分工可以指定有治理能力的单位代为治理，所需费用由船舶承担。
(四)违反第九项规定的，由水行政、国土、建设等主管部门责令停止违法行为，恢复原状或者采取其他补救措施，处一万元以上五万元以下的罚款；拒不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
(五)违反第十项规定的，从事网箱养殖的，由环境保护主管部门责令停止违法行为，处二万元以上十万元以下的罚款；投饵养殖的，由渔业行政主管部门责令改正，处一千元以上五千元以下的罚款；使用无机肥、有机肥、生物复合肥等进行水产养殖的，由渔业主管部门责令改正，造成水域环境严重污染的，处一万元以上五万元以下的罚款。
(六)违反第十一项规定的，由渔业主管部门没收渔获物和违法所得，处五万元以下的罚款;情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
(七)违反第十二项规定的，由国土、安监、林业、水行政等主管部门依法予以处罚。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_2b5c4e9dd3b9_31 := inBand 10000000 100000000
theorem rule_2b5c4e9dd3b9_31 (fen : Nat) :
    check_2b5c4e9dd3b9_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_2b5c4e9dd3b9_31 9999999, check_2b5c4e9dd3b9_31 10000000, check_2b5c4e9dd3b9_31 100000000, check_2b5c4e9dd3b9_31 100000001) =
    (false, true, true, false) := by decide

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第三十二条　违反本条例第十二条第二、三、四项规定，第十三条第二项规定，按照下列规定予以处罚：
(一)违反本条例第十二条第二项规定，由市人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整顿。
(二)违反本条例第十二条第四项规定，由环境保护主管部门责令停止违法行为，并可以对个人处以五百元以上一千元以下的罚款，对单位处五千元以上一万元以下的罚款。
(三)违反本条例第十二条第三项规定、第十三条第二项规定，组织进行旅游、垂钓活动的，由环境保护主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人游泳、垂钓、露营、野炊的，由环境保护主管部门责令停止违法行为，可以处二百元以上五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_2b5c4e9dd3b9_32 := inBand 10000000 50000000
theorem rule_2b5c4e9dd3b9_32 (fen : Nat) :
    check_2b5c4e9dd3b9_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2b5c4e9dd3b9_32 9999999, check_2b5c4e9dd3b9_32 10000000, check_2b5c4e9dd3b9_32 50000000, check_2b5c4e9dd3b9_32 50000001) =
    (false, true, true, false) := by decide

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第三十三条　违反本条例第十二条第五项规定的，由环境保护主管部门责令停止违法行为，处十万元以上二十万元以下的罚款；情节严重的，处二十万元以上五十万元以下的罚款；违反第十四条第一款规定的，由市人民政府责令拆除或者关闭。
违反第十四条第二款规定的，由环境保护主管部门责令停止违法行为，处五万元以上十万元下以的罚款；情节严重的，处十万元以上二十万元以下的罚款，并报经市人民政府批准，责令拆除或者关闭。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_2b5c4e9dd3b9_33 := inBand 20000000 50000000
theorem rule_2b5c4e9dd3b9_33 (fen : Nat) :
    check_2b5c4e9dd3b9_33 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_2b5c4e9dd3b9_33 19999999, check_2b5c4e9dd3b9_33 20000000, check_2b5c4e9dd3b9_33 50000000, check_2b5c4e9dd3b9_33 50000001) =
    (false, true, true, false) := by decide

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第三十四条　违反本条例第十五条规定，在保护区内建设畜禽养殖场、养殖小区的，由环境保护主管部门责令停止违法行为，拒不停止违法行为的，处十万元以上五十万元以下的罚款，并报经县级以上人民政府批准，责令拆除或者关闭；在保护区范围之外的环仙女湖的乡镇人民政府和街道办事处行政区域内设置畜禽养殖场、养殖小区的，由环境保护主管部门责令停止违法行为，拒不停止违法行为的，处三万元以上十万元以下的罚款，并报经县级以上人民政府责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_2b5c4e9dd3b9_34 := inBand 10000000 50000000
theorem rule_2b5c4e9dd3b9_34 (fen : Nat) :
    check_2b5c4e9dd3b9_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2b5c4e9dd3b9_34 9999999, check_2b5c4e9dd3b9_34 10000000, check_2b5c4e9dd3b9_34 50000000, check_2b5c4e9dd3b9_34 50000001) =
    (false, true, true, false) := by decide

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第三十七条　违反本条例第二十三条规定，企业事业单位不按照规定制定水污染事故的应急方案或者水污染事故发生后未及时启动水污染事故的应急方案、采取有关应急措施的，由环境保护主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_2b5c4e9dd3b9_37 := inBand 2000000 10000000
theorem rule_2b5c4e9dd3b9_37 (fen : Nat) :
    check_2b5c4e9dd3b9_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2b5c4e9dd3b9_37 1999999, check_2b5c4e9dd3b9_37 2000000, check_2b5c4e9dd3b9_37 10000000, check_2b5c4e9dd3b9_37 10000001) =
    (false, true, true, false) := by decide

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第三十九条　本条例自2018年6月1日起施行。
施行日 · 「本条例自2018年6月1日起施行。」
-/
def check_2b5c4e9dd3b9_39 := reached 20180601
theorem rule_2b5c4e9dd3b9_39 (d : Nat) (h : check_2b5c4e9dd3b9_39 d) (later : Nat) (le : d ≤ later) :
    check_2b5c4e9dd3b9_39 later := reached_later h le
example : ¬ check_2b5c4e9dd3b9_39 20180531 ∧ check_2b5c4e9dd3b9_39 20180601 := by
  unfold check_2b5c4e9dd3b9_39 reached
  decide

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文
第十五条　养犬人应当自取得犬只免疫证明起十五日内，向公安机关申请养犬登记。
个人办理养犬初始登记应当符合以下条件：
（一）具有完全民事行为能力；
（二）具有本市固定住所，租住房屋的，应当征得出租人和合租人的同意；
（三）所养犬只符合规定的种类和数量；
（四）法律、法规规定的其他条件。
单位办理养犬初始登记应当符合以下条件：
（一）具有仓储护卫等合理用途需要；
（二）有犬笼、犬舍、围墙等圈养设施；
（三）所养犬只符合规定的种类；
（四）法律、法规规定的其他条件。
公安机关应当自收到养犬登记申请之日起七个工作日内完成审核。符合条件的，予以登记，发放养犬登记证、犬牌；不符合条件的，不予登记，说明理由，告知处置方式。
工作日数余量 · 「自收到养犬登记申请之日起七个工作日内」
-/
def check_c14790ea3bc6_15 := remaining .workday 7
theorem rule_c14790ea3bc6_15 (used : Nat) :
    (∃ r : Int, check_c14790ea3bc6_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_c14790ea3bc6_15 .workday 6, check_c14790ea3bc6_15 .workday 7, check_c14790ea3bc6_15 .workday 8, check_c14790ea3bc6_15 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文
第十八条　养犬登记证、犬牌损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内向公安机关申请补办。
日数余量 · 「自损毁或者遗失之日起十五日内」
-/
def check_c14790ea3bc6_18 := remaining .day 15
theorem rule_c14790ea3bc6_18 (used : Nat) :
    (∃ r : Int, check_c14790ea3bc6_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c14790ea3bc6_18 .day 14, check_c14790ea3bc6_18 .day 15, check_c14790ea3bc6_18 .day 16, check_c14790ea3bc6_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文
第二十七条　任何单位和个人发现流浪犬只，可以将其送交犬只收容留检场所或者报告公安机关处理。
对收容救助的流浪犬只，犬只收容留检场所应当及时核查养犬人的信息，能够查明养犬人的，应当及时通知养犬人认领。养犬人应当自收到通知之日起七日内认领犬只，逾期不领取且不办理注销的，按照遗弃犬只处理。无法查明养犬人的，经公告三十日后无人认领的，按照无主犬只处理。
日数余量 · 「自收到通知之日起七日内」
-/
def check_c14790ea3bc6_27 := remaining .day 7
theorem rule_c14790ea3bc6_27 (used : Nat) :
    (∃ r : Int, check_c14790ea3bc6_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c14790ea3bc6_27 .day 6, check_c14790ea3bc6_27 .day 7, check_c14790ea3bc6_27 .day 8, check_c14790ea3bc6_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文
第三十条　违反本条例规定，有下列情形之一的，由公安机关予以处罚：
（一）在限养数量内未按照规定办理养犬初始、续期、变更、注销登记的，责令限期改正；逾期不改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上五千元以下罚款。超过限养数量无法登记的，责令限期改正；逾期不改正的，对个人处二百元以上两千元以下罚款，并没收超养的犬只。
（二）养犬人遗弃饲养犬只的，责令限期改正；逾期不改正的，对个人处一千元以上五千元以下罚款，对单位处二千元以上一万元以下罚款。
（三）携带犬只进入禁止场所、临时禁止区域的，责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c14790ea3bc6_30 := inBand 20000 100000
theorem rule_c14790ea3bc6_30 (fen : Nat) :
    check_c14790ea3bc6_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c14790ea3bc6_30 19999, check_c14790ea3bc6_30 20000, check_c14790ea3bc6_30 100000, check_c14790ea3bc6_30 100001) =
    (false, true, true, false) := by decide

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文
第十二条　有下列情形之一的，农村村民住房建设用地申请不予批准：
（一）不符合乡（镇）国土空间规划、村庄规划的；
（二）非本集体经济组织成员申请的；
（三）不符合农村村民一户只能拥有一处宅基地规定的；
（四）将住房出卖、出租、赠与或者改变用途后，再次申请宅基地的；
（五）占用农用地，未经农用地转用审批的；
（六）原有宅基地面积已经达到规定标准或者能够满足分户需要的；
（七）申请的住房建设用地土地权属有争议的；
（八）原有住房被征收已经得到补偿安置的；
（九）申请人属于政府集中供养照顾的孤寡老人、五保户的；
（十）不符合生态环境、历史文化名镇名村、传统村落、传统建筑和文物保护有关法律法规要求的；
（十一）法律、法规规定的不符合用地申请条件的其他情形。
任一情形 · 「有下列情形之一的，农村村民住房建设用地申请不予批准：」
-/
def check_62e80ebdc2cd_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_62e80ebdc2cd_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_62e80ebdc2cd_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_62e80ebdc2cd_12, and_assoc]
example : (check_62e80ebdc2cd_12 false false false false false false false false false false false, check_62e80ebdc2cd_12 false false false false false false false false false false true, check_62e80ebdc2cd_12 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文
第三十一条　违反本条例规定，未经乡（镇）人民政府验线或者验线不合格继续建设的，由乡（镇）人民政府责令限期改正。逾期不改的，由县级人民政府自然资源主管部门对建设单位处五千元以上两万元以下罚款；对个人处一千元以上三千元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_62e80ebdc2cd_31 := inBand 500000 2000000
theorem rule_62e80ebdc2cd_31 (fen : Nat) :
    check_62e80ebdc2cd_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_62e80ebdc2cd_31 499999, check_62e80ebdc2cd_31 500000, check_62e80ebdc2cd_31 2000000, check_62e80ebdc2cd_31 2000001) =
    (false, true, true, false) := by decide

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文
第十九条　禁止任何单位或者个人实施下列行为：
（一）未经供水单位同意，擅自在城乡供水管网系统上直接取水或者安装影响正常供水的其他设施；
（二）擅自开启取水栓、消火栓和消防防险装置取水；
（三）绕过结算水表接管取水；
（四）拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印；
（五）私装、改装、毁坏结算水表或者干扰结算水表正常计量；
（六）其他影响正常计量的行为。
禁止行为 · 「禁止任何单位或者个人实施下列行为：」
-/
def check_869dfc596e89_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_869dfc596e89_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_869dfc596e89_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_869dfc596e89_19, and_assoc]
example : (check_869dfc596e89_19 false false false false false false, check_869dfc596e89_19 false false false false false true, check_869dfc596e89_19 true false false false false false) =
    (false, true, true) := by decide

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文
第二十一条　供水单位有下列行为之一的，由市、县（区）人民政府水行政主管部门分别依照《城市供水条例》《江西省农村供水条例》的有关规定进行处罚：
（一）擅自停止供水或者未履行停水通知义务的；
（二）未按照国家和省有关规定定期检查、维修供水设施，停止、降压供水后未及时抢修的。
任一情形 · 「供水单位有下列行为之一的，由市、县（区）人民政府水行政主管部门分别依照《城市供水条例》《江西省农村供水条例》的有关规定进行处罚：」
-/
def check_869dfc596e89_21 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_869dfc596e89_21 (x1 x2 : Bool) :
    check_869dfc596e89_21 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_869dfc596e89_21]
example : (check_869dfc596e89_21 false false, check_869dfc596e89_21 false true, check_869dfc596e89_21 true false) =
    (false, true, true) := by decide

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文
第二十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_869dfc596e89_24 := reached 20240101
theorem rule_869dfc596e89_24 (d : Nat) (h : check_869dfc596e89_24 d) (later : Nat) (le : d ≤ later) :
    check_869dfc596e89_24 later := reached_later h le
example : ¬ check_869dfc596e89_24 20231231 ∧ check_869dfc596e89_24 20240101 := by
  unfold check_869dfc596e89_24 reached
  decide

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文
第十五条　孔目江水体内禁止下列行为：
（一）向水体排放油类、酸液、碱液及其他污染水体的剧毒废液；
（二）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（三）向水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水，以及不符合国家有关规定和标准的含低放射性物质的废水；
（四）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（五）向水体排放、倾倒含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣；
（六）电鱼、毒鱼、炸鱼等破坏渔业资源的行为；
（七）使用无机肥、有机肥、生物复合肥等进行水产养殖；
（八）一人多杆、一线多钩、多线多钩、定点投放饵料垂钓，地笼捕鱼等方式非法捕鱼；
（九）法律、法规禁止的其他行为。
禁止行为 · 「孔目江水体内禁止下列行为：」
-/
def check_44f06a5d86ea_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_44f06a5d86ea_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_44f06a5d86ea_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_44f06a5d86ea_15, and_assoc]
example : (check_44f06a5d86ea_15 false false false false false false false false false, check_44f06a5d86ea_15 false false false false false false false false true, check_44f06a5d86ea_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文
第十六条　孔目江河道管理范围内禁止下列行为：
（一）违法从事建设活动，倾倒垃圾、渣土，非法侵占河道流域；
（二）在孔目江城区段河道管理范围内种菜、设置钓鱼设施；
（三）法律、法规禁止的其他行为。
禁止行为 · 「孔目江河道管理范围内禁止下列行为：」
-/
def check_44f06a5d86ea_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_44f06a5d86ea_16 (x1 x2 x3 : Bool) :
    check_44f06a5d86ea_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_44f06a5d86ea_16, and_assoc]
example : (check_44f06a5d86ea_16 false false false, check_44f06a5d86ea_16 false false true, check_44f06a5d86ea_16 true false false) =
    (false, true, true) := by decide

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文
第二十一条　在孔目江流域饮用水水源准保护区内除适用本条例第十五条、第十六条的规定外，还禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建建设项目增加排污量；
（二）设置化工原料、矿物油类及有毒有害矿产品的贮存场所，以及生活垃圾、工业固体废物和危险废物的堆放场所、转运站和装卸码头；
（三）破坏饮用水水源保护相关的防护林和草地；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在孔目江流域饮用水水源准保护区内除适用本条例第十五条、第十六条的规定外，还禁止下列行为：」
-/
def check_44f06a5d86ea_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_44f06a5d86ea_21 (x1 x2 x3 x4 : Bool) :
    check_44f06a5d86ea_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_44f06a5d86ea_21, and_assoc]
example : (check_44f06a5d86ea_21 false false false false, check_44f06a5d86ea_21 false false false true, check_44f06a5d86ea_21 true false false false) =
    (false, true, true) := by decide

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文
第二十二条　在孔目江流域饮用水水源二级保护区内除适用本条例第十五条、第十六条、第二十一条的规定外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）新建、改建、扩建农产品基地种植项目；
（四）使用农药；
（五）未按照规定采取防止污染饮用水水体措施从事餐饮活动；
（六）丢弃或者掩埋病死、病害动物尸体；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在孔目江流域饮用水水源二级保护区内除适用本条例第十五条、第十六条、第二十一条的规定外，还禁止下列行为：」
-/
def check_44f06a5d86ea_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_44f06a5d86ea_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_44f06a5d86ea_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_44f06a5d86ea_22, and_assoc]
example : (check_44f06a5d86ea_22 false false false false false false false, check_44f06a5d86ea_22 false false false false false false true, check_44f06a5d86ea_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文
第二十四条　在孔目江流域饮用水水源一级保护区内除适用本条例第十五条、第十六条、第二十一条、第二十二条的规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在孔目江流域饮用水水源一级保护区内除适用本条例第十五条、第十六条、第二十一条、第二十二条的规定外，还禁止下列行为：」
-/
def check_44f06a5d86ea_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_44f06a5d86ea_24 (x1 x2 x3 : Bool) :
    check_44f06a5d86ea_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_44f06a5d86ea_24, and_assoc]
example : (check_44f06a5d86ea_24 false false false, check_44f06a5d86ea_24 false false true, check_44f06a5d86ea_24 true false false) =
    (false, true, true) := by decide

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文
第三十五条　违反本条例规定，在孔目江城区段河道管理范围内种菜、设置钓鱼设施的，由城市管理部门责令改正；拒不改正的，可以处一百元以上五百元以下罚款。
违反本条例规定，在孔目江饮用水水源保护区内新建、改建、扩建农产品基地种植项目的，由生态环境主管部门依据《中华人民共和国水污染防治法》第九十一条第一款的规定予以处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_44f06a5d86ea_35 := inBand 10000 50000
theorem rule_44f06a5d86ea_35 (fen : Nat) :
    check_44f06a5d86ea_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_44f06a5d86ea_35 9999, check_44f06a5d86ea_35 10000, check_44f06a5d86ea_35 50000, check_44f06a5d86ea_35 50001) =
    (false, true, true, false) := by decide

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文
第三十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_44f06a5d86ea_39 := reached 20250101
theorem rule_44f06a5d86ea_39 (d : Nat) (h : check_44f06a5d86ea_39 d) (later : Nat) (le : d ≤ later) :
    check_44f06a5d86ea_39 later := reached_later h le
example : ¬ check_44f06a5d86ea_39 20241231 ∧ check_44f06a5d86ea_39 20250101 := by
  unfold check_44f06a5d86ea_39 reached
  decide

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文
第二十九条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_67b52c40a270_29 := reached 20221101
theorem rule_67b52c40a270_29 (d : Nat) (h : check_67b52c40a270_29 d) (later : Nat) (le : d ≤ later) :
    check_67b52c40a270_29 later := reached_later h le
example : ¬ check_67b52c40a270_29 20221031 ∧ check_67b52c40a270_29 20221101 := by
  unfold check_67b52c40a270_29 reached
  decide

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文
第二十九条　违反本条例第二十条规定，重点场所和设施的病媒生物密度控制超过国家标准的，由卫生健康主管部门责令其经营者或者管理者限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_433548f44201_29 := inBand 20000 200000
theorem rule_433548f44201_29 (fen : Nat) :
    check_433548f44201_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_433548f44201_29 19999, check_433548f44201_29 20000, check_433548f44201_29 200000, check_433548f44201_29 200001) =
    (false, true, true, false) := by decide

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文
第三十四条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_433548f44201_34 := reached 20250501
theorem rule_433548f44201_34 (d : Nat) (h : check_433548f44201_34 d) (later : Nat) (le : d ≤ later) :
    check_433548f44201_34 later := reached_later h le
example : ¬ check_433548f44201_34 20250430 ∧ check_433548f44201_34 20250501 := by
  unfold check_433548f44201_34 reached
  decide

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文
第十九条　违反本条例第十一条规定的，在禁养区内新建畜禽养殖场（户），由县级以上人民政府环境保护主管部门责令停止违法行为，拒不停止的，对畜禽养殖场处三万元以上十万元以下的罚款，畜禽养殖户处五千元以上三万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场(户)的，由县级以上人民政府环境保护主管部门责令停止违法行为，对畜禽养殖场处十万元以上五十万元以下的罚款，畜禽养殖户处三万元以上十万元以下的罚款，并报经县级以上人民政府批准，责令拆除或者关闭。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_bbfb52fcf1b7_19 := inBand 500000 3000000
theorem rule_bbfb52fcf1b7_19 (fen : Nat) :
    check_bbfb52fcf1b7_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_bbfb52fcf1b7_19 499999, check_bbfb52fcf1b7_19 500000, check_bbfb52fcf1b7_19 3000000, check_bbfb52fcf1b7_19 3000001) =
    (false, true, true, false) := by decide

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文
第二十条　违反本条例第十二条规定的，未依法提交建设项目环境影响评价文件或者环境影响评价文件未经批准，擅自开工建设的，由县级以上人民政府环境保护主管部门责令停止建设，对畜禽养殖场处五万元以上二十万元以下的罚款，畜禽养殖户处五千元以上五万元以下的罚款，并可以责令恢复原状。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_bbfb52fcf1b7_20 := inBand 5000000 20000000
theorem rule_bbfb52fcf1b7_20 (fen : Nat) :
    check_bbfb52fcf1b7_20 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_bbfb52fcf1b7_20 4999999, check_bbfb52fcf1b7_20 5000000, check_bbfb52fcf1b7_20 20000000, check_bbfb52fcf1b7_20 20000001) =
    (false, true, true, false) := by decide

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文
第二十一条　违反本条例第十三条规定的，由县级以上人民政府环境保护主管部门责令停止生产或者使用，对畜禽养殖场可以处三万元以上十万元以下的罚款，畜禽养殖户可以处五千元以上三万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_bbfb52fcf1b7_21 := inBand 3000000 10000000
theorem rule_bbfb52fcf1b7_21 (fen : Nat) :
    check_bbfb52fcf1b7_21 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_bbfb52fcf1b7_21 2999999, check_bbfb52fcf1b7_21 3000000, check_bbfb52fcf1b7_21 10000000, check_bbfb52fcf1b7_21 10000001) =
    (false, true, true, false) := by decide

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文
第二十二条　违反本条例第十四条第一款规定，未建立污染防治设施运行管理台账的，由县级以上人民政府环境保护主管部门责令限期改正，可以处五千元以上一万元以下的罚款。
违反本条例第十四条第二款规定的，由县级以上人民政府环境保护主管部门责令限期整治，对畜禽养殖场可以处一万元以上五万元以下的罚款，畜禽养殖户可以处三千元以上一万元以下的罚款。
违反本条例第十四条第三款规定，负责畜禽养殖废弃物综合利用和无害化处理的第三方对环境造成污染的，由县级以上人民政府环境保护主管部门处十万元以上五十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_bbfb52fcf1b7_22 := inBand 500000 1000000
theorem rule_bbfb52fcf1b7_22 (fen : Nat) :
    check_bbfb52fcf1b7_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_bbfb52fcf1b7_22 499999, check_bbfb52fcf1b7_22 500000, check_bbfb52fcf1b7_22 1000000, check_bbfb52fcf1b7_22 1000001) =
    (false, true, true, false) := by decide

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文
第二十六条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_bbfb52fcf1b7_26 := reached 20180901
theorem rule_bbfb52fcf1b7_26 (d : Nat) (h : check_bbfb52fcf1b7_26 d) (later : Nat) (le : d ≤ later) :
    check_bbfb52fcf1b7_26 later := reached_later h le
example : ¬ check_bbfb52fcf1b7_26 20180831 ∧ check_bbfb52fcf1b7_26 20180901 := by
  unfold check_bbfb52fcf1b7_26 reached
  decide

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文
第三十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_0ea7872f2569_30 := reached 20210701
theorem rule_0ea7872f2569_30 (d : Nat) (h : check_0ea7872f2569_30 d) (later : Nat) (le : d ≤ later) :
    check_0ea7872f2569_30 later := reached_later h le
example : ¬ check_0ea7872f2569_30 20210630 ∧ check_0ea7872f2569_30 20210701 := by
  unfold check_0ea7872f2569_30 reached
  decide

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文
第十条　森林公园内禁止从事下列行为：
（一）毁林开荒和采矿、采石、采砂、采土；
（二）刻划、污损树木、岩石和文物古迹及新建、改建坟墓；
（三）砍柴、毁苗、放牧，擅自采折、采挖花草、树木、树根（兜）、竹笋、药材等植物；
（四）抚育和更新性质以外的林木砍伐；
（五）非法猎捕、杀害野生动物；
（六）损毁或者擅自移动园内设施；
（七）未经处理直接排放生活污水和超标准的废水、废气，倾倒垃圾、废渣、废物及其他污染物；
（八）焚烧香纸蜡烛、燃放烟花爆竹，在非指定的吸烟区吸烟以及其他野外用火；
（九）经营餐饮活动；
（十）擅自摆摊设点、兜售物品；
（十一）擅自围、填、堵、截自然水系；
（十二）法律、法规禁止的其他活动。
禁止行为 · 「森林公园内禁止从事下列行为：」
-/
def check_cc1afb0255c4_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_cc1afb0255c4_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_cc1afb0255c4_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_cc1afb0255c4_10, and_assoc]
example : (check_cc1afb0255c4_10 false false false false false false false false false false false false, check_cc1afb0255c4_10 false false false false false false false false false false false true, check_cc1afb0255c4_10 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文
第十一条　违反本条例第五条第三款规定，未设置安全防护设施或者安全警示标识的，由林业主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_cc1afb0255c4_11 := inBand 500000 1000000
theorem rule_cc1afb0255c4_11 (fen : Nat) :
    check_cc1afb0255c4_11 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_cc1afb0255c4_11 499999, check_cc1afb0255c4_11 500000, check_cc1afb0255c4_11 1000000, check_cc1afb0255c4_11 1000001) =
    (false, true, true, false) := by decide

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文
第十四条　违反本条例第十条第二项规定，刻划、污损树木、岩石的，由林业主管部门责令停止违法行为，处五十元以上二百元以下罚款；刻划、污损文物古迹，造成损害尚不严重的，由公安机关或者文物所在单位给予警告，处二百元以下罚款；新建、改建坟墓的，由林业主管部门责令停止违法行为，可以处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_cc1afb0255c4_14 := inBand 5000 20000
theorem rule_cc1afb0255c4_14 (fen : Nat) :
    check_cc1afb0255c4_14 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cc1afb0255c4_14 4999, check_cc1afb0255c4_14 5000, check_cc1afb0255c4_14 20000, check_cc1afb0255c4_14 20001) =
    (false, true, true, false) := by decide

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文
第十五条　违反本条例第十条下列规定的，由林业主管部门按照下列规定予以处罚：
（一）违反第三项规定，砍柴、毁苗、放牧致使森林、林木受到毁坏的，依法赔偿损失；责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木。拒不补种或者补种不符合有关规定的，由林业主管部门代为补种，所需费用由违法者支付。擅自采折、采挖花草、树木、树根（兜）、竹笋、药材等植物的，可以处五十元以上二百元以下罚款，造成损失的，依法予以赔偿。
（二）违反第四项规定，盗伐林木的，责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下罚款；滥伐林木的，责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可以处滥发林木价值三倍以上五倍以下罚款。
（三）违反第六项规定的，责令停止违法行为，可以处二百元以上一千元以下罚款，造成损失的，依法予以赔偿。
（四）违反第八项规定的，责令停止违法行为，给予警告，对个人处二百元以上三千元以下罚款，对单位处一万元以上五万元以下罚款。
（五）违反第十项规定的，责令改正，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_cc1afb0255c4_15 := inBand 5000 20000
theorem rule_cc1afb0255c4_15 (fen : Nat) :
    check_cc1afb0255c4_15 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cc1afb0255c4_15 4999, check_cc1afb0255c4_15 5000, check_cc1afb0255c4_15 20000, check_cc1afb0255c4_15 20001) =
    (false, true, true, false) := by decide

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文
第十六条　违反本条例第十条下列规定的，由生态环境主管部门按照下列规定予以处罚：
（一）违反第七项规定，超标准排放废水、废气，倾倒垃圾、废渣、废物及其他污染物的，按照《中华人民共和国水污染防治法》《中华人民共和国大气污染防治法》《中华人民共和国固体废弃物污染环境防治法》《中华人民共和国环境保护法》等规定处罚。
（二）违反第九项规定的，责令停止违法行为，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_cc1afb0255c4_16 := inBand 1000000 10000000
theorem rule_cc1afb0255c4_16 (fen : Nat) :
    check_cc1afb0255c4_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cc1afb0255c4_16 999999, check_cc1afb0255c4_16 1000000, check_cc1afb0255c4_16 10000000, check_cc1afb0255c4_16 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
