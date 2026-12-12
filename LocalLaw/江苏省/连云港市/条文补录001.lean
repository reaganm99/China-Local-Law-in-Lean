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

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文
第五十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_8bf48785989b_55 := reached 20260101
theorem rule_8bf48785989b_55 (d : Nat) (h : check_8bf48785989b_55 d) (later : Nat) (le : d ≤ later) :
    check_8bf48785989b_55 later := reached_later h le
example : ¬ check_8bf48785989b_55 20251231 ∧ check_8bf48785989b_55 20260101 := by
  unfold check_8bf48785989b_55 reached
  decide

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文
第二十一条　任何单位和个人都应当维护乡村清洁，不得有下列行为：
（一）随地吐痰、便溺、乱丢杂物瓜果皮核、纸屑、食品包装物和烟头等废弃物；
（二）在公共区域打场晒粮、晾晒物品，乱堆粪便、柴草、杂物等；
（三）在田间、沟渠、河流、池塘、湖泊等区域丢弃农药和化肥包装物、废旧农膜以及秧盘、秸秆等农业废弃物、畜禽尸体等污染物；
（四）随意堆放、倾倒、弃置生活垃圾、渣土、建筑垃圾；
（五）在房前屋后或者屋面堆放杂物；
（六）其他破坏乡村清洁的行为。
禁止行为 · 「任何单位和个人都应当维护乡村清洁，不得有下列行为：」
-/
def check_93087593f13e_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_93087593f13e_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_93087593f13e_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_93087593f13e_21, and_assoc]
example : (check_93087593f13e_21 false false false false false false, check_93087593f13e_21 false false false false false true, check_93087593f13e_21 true false false false false false) =
    (false, true, true) := by decide

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文
第二十七条　违反本条例第十二条第二款规定，侵占、损坏、拆除垃圾箱（桶），或者擅自改变其用途的，由乡（镇）人民政府责令停止侵害，处五十元以上二百元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十二条第二款规定，侵占、损坏、拆除乡村卫生公厕、生活垃圾处理设施等乡村清洁设施，或者擅自改变其用途的，由乡（镇）人民政府责令限期改正；逾期拒不改正的，处五百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_93087593f13e_27 := inBand 5000 20000
theorem rule_93087593f13e_27 (fen : Nat) :
    check_93087593f13e_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_93087593f13e_27 4999, check_93087593f13e_27 5000, check_93087593f13e_27 20000, check_93087593f13e_27 20001) =
    (false, true, true, false) := by decide

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文
第三十六条　市、县（区）人民政府及其有关部门，应当在政府门户网站公布依法确需保留的证明事项清单，列明设定依据、索要单位、开具单位、办事指南等。新证明事项实施或者原有证明事项取消之日起七个工作日内，有关部门应当完成清单更新。
按照国家和省有关规定，全面推行证明事项和涉企经营许可事项告知承诺制度。有关部门应当编制告知承诺工作流程和办事指南，并在本部门对外服务场所或者政务服务中心以及相关网站进行公布，方便申请人查阅、索取或者下载。
有关部门应当在国家和省规定的期限内，对承诺人的承诺履行情况进行核查。在核查或者日常监管中发现故意隐瞒真实情况，提供虚假承诺的，有关部门应当依法终止办理、责令限期整改、撤销行政决定或者予以行政处罚，并按照规定纳入信用记录。构成犯罪的，依法移送司法机关。
工作日数余量 · 「七个工作日内」
-/
def check_ee3cb8939a94_36 := remaining .workday 7
theorem rule_ee3cb8939a94_36 (used : Nat) :
    (∃ r : Int, check_ee3cb8939a94_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ee3cb8939a94_36 .workday 6, check_ee3cb8939a94_36 .workday 7, check_ee3cb8939a94_36 .workday 8, check_ee3cb8939a94_36 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第十一条　本市实行犬只狂犬病强制免疫制度。养犬人应当按照下列规定，为犬只接种狂犬病疫苗：
（一）对新生犬只，在出生满九十日起三十日内接种；
（二）对已经免疫的犬只，在免疫有效期届满前接种；
（三）对第一项和第二项以外的其他犬只，自养犬人取得犬只之日起七日内接种。
犬只应当在具有相关资质的动物诊疗机构、动物防疫社会化服务组织接种狂犬病疫苗，并取得狂犬病免疫证明。农业农村部门定期公布动物诊疗机构、动物防疫社会化服务组织名单。
日数余量 · 「自养犬人取得犬只之日起七日内」
-/
def check_16c8fa65eeb1_11 := remaining .day 7
theorem rule_16c8fa65eeb1_11 (used : Nat) :
    (∃ r : Int, check_16c8fa65eeb1_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_16c8fa65eeb1_11 .day 6, check_16c8fa65eeb1_11 .day 7, check_16c8fa65eeb1_11 .day 8, check_16c8fa65eeb1_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第十三条　重点管理区禁止饲养烈性犬等特定品种犬只。
禁养犬只品种目录由市公安机关和市农业农村部门共同确定，向社会公布，并根据实施情况适时调整。
本条例施行前在重点管理区已经饲养的禁养犬只，养犬人应当在本条例施行后三十日内自行妥善处置或者送交犬只留检机构。
日数余量 · 「三十日内」
-/
def check_16c8fa65eeb1_13 := remaining .day 30
theorem rule_16c8fa65eeb1_13 (used : Nat) :
    (∃ r : Int, check_16c8fa65eeb1_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_16c8fa65eeb1_13 .day 29, check_16c8fa65eeb1_13 .day 30, check_16c8fa65eeb1_13 .day 31, check_16c8fa65eeb1_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第十四条　重点管理区内个人养犬的，每户限养一只。本条例施行前已经饲养的超过限养数量的准养犬只，养犬人自本条例施行前已经办理登记的，可以继续饲养。
重点管理区内准养犬只繁殖幼犬的，养犬人应当自幼犬出生之日起九十日内，将超过限养数量的犬只自行妥善处置或者送交犬只留检机构。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_16c8fa65eeb1_14 := remaining .day 90
theorem rule_16c8fa65eeb1_14 (used : Nat) :
    (∃ r : Int, check_16c8fa65eeb1_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_16c8fa65eeb1_14 .day 89, check_16c8fa65eeb1_14 .day 90, check_16c8fa65eeb1_14 .day 91, check_16c8fa65eeb1_14 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第十七条　公安机关应当自受理养犬登记申请之日起七个工作日内完成审核。对符合登记条件的，予以登记并发放养犬登记证、犬牌；对不符合登记条件的，不予登记，说明理由，并告知申请人十日内将犬只自行妥善处置或者送交犬只留检机构。
养犬登记证、犬牌毁损或者遗失的，养犬人应当在十五日内申请补办。
工作日数余量 · 「自受理养犬登记申请之日起七个工作日内」
-/
def check_16c8fa65eeb1_17 := remaining .workday 7
theorem rule_16c8fa65eeb1_17 (used : Nat) :
    (∃ r : Int, check_16c8fa65eeb1_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_16c8fa65eeb1_17 .workday 6, check_16c8fa65eeb1_17 .workday 7, check_16c8fa65eeb1_17 .workday 8, check_16c8fa65eeb1_17 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第十八条　养犬登记有效期根据犬只狂犬病免疫有效期确定。有效期届满前，养犬人应当再次为犬只进行狂犬病疫苗接种，凭有效的犬只狂犬病免疫证明办理延续登记。
养犬人、登记的养犬地址发生变更的，养犬人应当自变更之日起十五日内办理变更登记。
犬只死亡、丢失无法找回或者放弃饲养的，养犬人应当自相关事项发生之日起十五日内告知公安机关，申请办理注销登记。
养犬人及其饲养犬只的客观情况发生变化，已不符合养犬条件或者养犬登记要求的，公安机关不予办理养犬登记延续手续，并注销养犬登记，收回养犬登记证、犬牌。犬只被没收的，公安机关应当及时注销养犬登记。
延续、变更、注销登记以及补办养犬登记证、犬牌等，应当到养犬登记办理场所或者通过养犬管理服务信息系统办理。
日数余量 · 「自变更之日起十五日内」
-/
def check_16c8fa65eeb1_18 := remaining .day 15
theorem rule_16c8fa65eeb1_18 (used : Nat) :
    (∃ r : Int, check_16c8fa65eeb1_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_16c8fa65eeb1_18 .day 14, check_16c8fa65eeb1_18 .day 15, check_16c8fa65eeb1_18 .day 16, check_16c8fa65eeb1_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第三十一条　能够查明被收留犬只养犬人身份信息的，犬只留检机构应当通知养犬人领回；养犬人应当自收到通知之日起七日内凭有效证件到犬只留检机构认领。养犬人应当承担犬只在留检机构产生的饲养、免疫、医疗等费用。
无人认领、养犬人逾期不领回的犬只，由犬只留检机构按照有关规定处置。
放弃饲养犬只的，养犬人应当将犬只自行妥善处置或者送至犬只留检机构。
日数余量 · 「自收到通知之日起七日内」
-/
def check_16c8fa65eeb1_31 := remaining .day 7
theorem rule_16c8fa65eeb1_31 (used : Nat) :
    (∃ r : Int, check_16c8fa65eeb1_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_16c8fa65eeb1_31 .day 6, check_16c8fa65eeb1_31 .day 7, check_16c8fa65eeb1_31 .day 8, check_16c8fa65eeb1_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第三十五条　违反本条例第十一条规定，养犬人未按照规定为犬只接种狂犬病疫苗的，由农业农村部门责令限期改正，可以处一百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由养犬人承担。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_16c8fa65eeb1_35 := inBand 10000 100000
theorem rule_16c8fa65eeb1_35 (fen : Nat) :
    check_16c8fa65eeb1_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_16c8fa65eeb1_35 9999, check_16c8fa65eeb1_35 10000, check_16c8fa65eeb1_35 100000, check_16c8fa65eeb1_35 100001) =
    (false, true, true, false) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第三十六条　违反本条例第十二条规定，未办理登记的，由公安机关责令养犬人限期改正；逾期不改正的，对单位处五百元以上五千元以下罚款，对个人处二百元以上二千元以下罚款，并督促养犬人在规定的期限内进行登记；逾期仍不登记的，没收犬只。
违反本条例第十八条第一款、第二款规定，未办理延续、变更手续的，由公安机关责令养犬人限期改正；逾期不改正的，对单位处二百元以上一千元以下罚款，对个人处一百元以上五百元以下罚款，并督促养犬人在规定的期限内办理延续、变更手续；逾期仍不办理的，吊销养犬登记证，没收犬只。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_16c8fa65eeb1_36 := inBand 50000 500000
theorem rule_16c8fa65eeb1_36 (fen : Nat) :
    check_16c8fa65eeb1_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_16c8fa65eeb1_36 49999, check_16c8fa65eeb1_36 50000, check_16c8fa65eeb1_36 500000, check_16c8fa65eeb1_36 500001) =
    (false, true, true, false) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第三十八条　违反本条例第十四条第一款规定，重点管理区内饲养犬只超过限养数量的，由公安机关责令养犬人限期改正；逾期不改正的，处二百元以上二千元以下罚款，并督促养犬人在规定的期限内改正；逾期仍不改正的，没收超过限养数量的犬只。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_16c8fa65eeb1_38 := inBand 20000 200000
theorem rule_16c8fa65eeb1_38 (fen : Nat) :
    check_16c8fa65eeb1_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_16c8fa65eeb1_38 19999, check_16c8fa65eeb1_38 20000, check_16c8fa65eeb1_38 200000, check_16c8fa65eeb1_38 200001) =
    (false, true, true, false) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第三十九条　违反本条例第二十三条第一款规定，有下列行为之一的，由公安机关按照下列规定予以处罚：
（一）饲养犬只干扰他人正常生活，或者放任、驱使犬只恐吓、伤害他人的，依照《中华人民共和国治安管理处罚法》的有关规定进行处罚；构成犯罪的，依法追究刑事责任。
（二）在住宅楼、商住楼、办公楼的公共楼道、楼顶、架空层、地下车库等共有部分饲养犬只的，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
（三）重点管理区内遗弃犬只的，处五百元以上二千元以下罚款，吊销养犬登记证。
违反本条例第二十三条第二款规定，虐待犬只，或者组织、参与“斗犬”等可能伤害犬只的活动的，处五百元以上二千元以下罚款；虐待犬只造成严重社会影响的，吊销养犬登记证，没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_16c8fa65eeb1_39 := inBand 20000 100000
theorem rule_16c8fa65eeb1_39 (fen : Nat) :
    check_16c8fa65eeb1_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_16c8fa65eeb1_39 19999, check_16c8fa65eeb1_39 20000, check_16c8fa65eeb1_39 100000, check_16c8fa65eeb1_39 100001) =
    (false, true, true, false) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第四十条　违反本条例第二十四条第一款规定，重点管理区内未采取有效措施导致犬只自行出户的，由公安机关责令改正；拒不改正的，处五十元以上五百元以下罚款。
违反本条例第二十四条第二款第一项至第四项规定，重点管理区内未按照规定携带犬只出户的，由公安机关责令改正；拒不改正的，处五十元以上二百元以下罚款。
违反本条例第二十四条第二款第五项规定，在实施城市市容和环境卫生管理的区域携犬外出未即时清理犬只粪便等排泄物的，由城市管理部门责令改正；拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_16c8fa65eeb1_40 := inBand 5000 20000
theorem rule_16c8fa65eeb1_40 (fen : Nat) :
    check_16c8fa65eeb1_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_16c8fa65eeb1_40 4999, check_16c8fa65eeb1_40 5000, check_16c8fa65eeb1_40 20000, check_16c8fa65eeb1_40 20001) =
    (false, true, true, false) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第四十一条　违反本条例第二十五条规定，未对犬只进行圈养或者拴养，非免疫、登记、诊疗等必要情形携犬外出，或者携犬外出未采取安全防范措施的，由公安机关责令改正，对单位处五百元以上二千元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_16c8fa65eeb1_41 := inBand 50000 200000
theorem rule_16c8fa65eeb1_41 (fen : Nat) :
    check_16c8fa65eeb1_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_16c8fa65eeb1_41 49999, check_16c8fa65eeb1_41 50000, check_16c8fa65eeb1_41 200000, check_16c8fa65eeb1_41 200001) =
    (false, true, true, false) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第四十二条　违反本条例第二十六条第一款规定，携犬进入相关场所的，由公安机关责令改正；拒不改正的，处一百元以上五百元以下罚款。
违反本条例第二十六条第四款规定，在禁止区域或者禁止时间携犬进入的，由公安机关责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_16c8fa65eeb1_42 := inBand 10000 50000
theorem rule_16c8fa65eeb1_42 (fen : Nat) :
    check_16c8fa65eeb1_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_16c8fa65eeb1_42 9999, check_16c8fa65eeb1_42 10000, check_16c8fa65eeb1_42 50000, check_16c8fa65eeb1_42 50001) =
    (false, true, true, false) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第四十三条　违反本条例第三十三条第四款规定，从事犬只经营活动干扰他人正常生活的，由公安机关责令改正；拒不改正的，处五百元以上二千元以下罚款；从事犬只经营活动影响市容环境卫生的，由城市管理部门依照市容管理有关法律、法规处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_16c8fa65eeb1_43 := inBand 50000 200000
theorem rule_16c8fa65eeb1_43 (fen : Nat) :
    check_16c8fa65eeb1_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_16c8fa65eeb1_43 49999, check_16c8fa65eeb1_43 50000, check_16c8fa65eeb1_43 200000, check_16c8fa65eeb1_43 200001) =
    (false, true, true, false) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文
第四十七条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_16c8fa65eeb1_47 := reached 20250401
theorem rule_16c8fa65eeb1_47 (d : Nat) (h : check_16c8fa65eeb1_47 d) (later : Nat) (le : d ≤ later) :
    check_16c8fa65eeb1_47 later := reached_later h le
example : ¬ check_16c8fa65eeb1_47 20250331 ∧ check_16c8fa65eeb1_47 20250401 := by
  unfold check_16c8fa65eeb1_47 reached
  decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文
第十二条　新建住宅小区应当按照每百户不少于三十平方米的标准配套建设养老服务用房。配套养老服务用房与首期或者整体开发的住宅建设项目同步规划、同步建设、同步验收、同步交付使用。住宅小区配套养老服务用房应当安排在建筑的一层，并单独设置出入口，不得安排在建筑的地下层、半地下层和夹层；设置于建筑的二层（含二层）以上的，应当设置无障碍电梯。
自然资源和规划、住房和城乡建设、民政等行政主管部门应当在居住用地规划条件、房地产开发项目建设条件意见书等相关文件中，明确配套养老服务用房的用地位置、建设规模、建设时序、竣工验收、产权归属、移交方式以及违约责任等具体要求。
建设单位应当在竣工验收后六十日内将养老服务用房和有关建设资料全部无偿移交给市、县（区）人民政府确定的接收单位。
日数余量 · 「六十日内」
-/
def check_fa42ff21b7f9_12 := remaining .day 60
theorem rule_fa42ff21b7f9_12 (used : Nat) :
    (∃ r : Int, check_fa42ff21b7f9_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_fa42ff21b7f9_12 .day 59, check_fa42ff21b7f9_12 .day 60, check_fa42ff21b7f9_12 .day 61, check_fa42ff21b7f9_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文
第三十六条　养老机构暂停或者终止服务的，应当于暂停或者终止服务六十日前书面告知收住的老年人及其监护人、代理人，并向所在地民政行政主管部门提交老年人安置方案，经批准后方可实施。
民政行政主管部门应当在接到安置方案之日起二十日内作出是否批准的决定。
日数余量 · 「二十日内」
-/
def check_fa42ff21b7f9_36 := remaining .day 20
theorem rule_fa42ff21b7f9_36 (used : Nat) :
    (∃ r : Int, check_fa42ff21b7f9_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fa42ff21b7f9_36 .day 19, check_fa42ff21b7f9_36 .day 20, check_fa42ff21b7f9_36 .day 21, check_fa42ff21b7f9_36 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文
第五十八条　违反本条例第十八条第一款规定，按照下列规定予以处罚：
（一）未经法定程序擅自改变养老服务设施建设用地用途的，由自然资源和规划行政主管部门责令限期改正，依法予以处罚；
（二）未经法定程序擅自改变养老服务设施用途的，由民政行政主管部门责令限期改正；逾期不改正的，处二万元以上三万元以下罚款；
（三）未经法定程序擅自拆除养老服务设施的，由民政行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款，情节严重的处十万元以上五十万元以下罚款；造成损失的，依法承担民事责任。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_fa42ff21b7f9_58 := inBand 2000000 3000000
theorem rule_fa42ff21b7f9_58 (fen : Nat) :
    check_fa42ff21b7f9_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_fa42ff21b7f9_58 1999999, check_fa42ff21b7f9_58 2000000, check_fa42ff21b7f9_58 3000000, check_fa42ff21b7f9_58 3000001) =
    (false, true, true, false) := by decide

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文
第二十七条　违反本条例第十八条第九项规定，农贸市场开办者未在农贸市场明显位置设置公平秤等计量器具的，由市场监督管理部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_066b49700ce5_27 := inBand 10000 100000
theorem rule_066b49700ce5_27 (fen : Nat) :
    check_066b49700ce5_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_066b49700ce5_27 9999, check_066b49700ce5_27 10000, check_066b49700ce5_27 100000, check_066b49700ce5_27 100001) =
    (false, true, true, false) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文
第六十一条　市人民政府规章和规范性文件应当在公布后的三十日内，向市人民代表大会常务委员会备案。市人民代表大会常务委员会应当对报备的本市人民政府规章和规范性文件进行审查。
日数余量 · 「三十日内」
-/
def check_f3d48d5c2350_61 := remaining .day 30
theorem rule_f3d48d5c2350_61 (used : Nat) :
    (∃ r : Int, check_f3d48d5c2350_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3d48d5c2350_61 .day 29, check_f3d48d5c2350_61 .day 30, check_f3d48d5c2350_61 .day 31, check_f3d48d5c2350_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文
第六十八条　常务委员会对地方性法规的解释，应当在公布后三十日内报送省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_f3d48d5c2350_68 := remaining .day 30
theorem rule_f3d48d5c2350_68 (used : Nat) :
    (∃ r : Int, check_f3d48d5c2350_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3d48d5c2350_68 .day 29, check_f3d48d5c2350_68 .day 30, check_f3d48d5c2350_68 .day 31, check_f3d48d5c2350_68 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文
第四十七条　违反本条例第二十六条规定，在建（构）筑物或者其他设施以及树木、地面上涂写、刻画，或者未经批准在建（构）筑物、其他设施上张挂、张贴宣传品等的，由市容环卫管理部门责令限期改正、采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款，其中，对有组织地利用涂写、刻画、张挂、张贴进行宣传的，可以处二千元以上二万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_0159163edfa0_47 := inBand 10000 100000
theorem rule_0159163edfa0_47 (fen : Nat) :
    check_0159163edfa0_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_0159163edfa0_47 9999, check_0159163edfa0_47 10000, check_0159163edfa0_47 100000, check_0159163edfa0_47 100001) =
    (false, true, true, false) := by decide

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文
第四十八条　违反本条例第三十八条第一款规定，环境卫生设施的管理单位和使用单位未做好环境卫生设施的维修、养护工作，导致其无法正常使用的，由市容环卫管理部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_0159163edfa0_48 := inBand 50000 500000
theorem rule_0159163edfa0_48 (fen : Nat) :
    check_0159163edfa0_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_0159163edfa0_48 49999, check_0159163edfa0_48 50000, check_0159163edfa0_48 500000, check_0159163edfa0_48 500001) =
    (false, true, true, false) := by decide

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文
第三十八条　违反本条例第十二条第五项规定，在城市绿地、森林、景区等区域采摘花果的，由城市管理、林业部门或者风景名胜区管理机构责令停止侵害，处以一百元以上五百元以下罚款；造成花草树木严重损害或者死亡的，应当赔偿损失，由有关部门处以损失费三倍以上五倍以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_f27d0c44ca15_38 := inBand 10000 50000
theorem rule_f27d0c44ca15_38 (fen : Nat) :
    check_f27d0c44ca15_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_f27d0c44ca15_38 9999, check_f27d0c44ca15_38 10000, check_f27d0c44ca15_38 50000, check_f27d0c44ca15_38 50001) =
    (false, true, true, false) := by decide

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文
第三十九条　违反本条例第十四条第一款规定，在禁养区内饲养大型犬、烈性犬的，由公安机关责令限期改正；拒不改正的，处以二千元以上一万元以下罚款。
违反本条例第十四条第二款规定，携犬出户不按规定使用束犬链（绳）或者嘴套的，由公安机关责令改正；拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_f27d0c44ca15_39 := inBand 200000 1000000
theorem rule_f27d0c44ca15_39 (fen : Nat) :
    check_f27d0c44ca15_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f27d0c44ca15_39 199999, check_f27d0c44ca15_39 200000, check_f27d0c44ca15_39 1000000, check_f27d0c44ca15_39 1000001) =
    (false, true, true, false) := by decide

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文
第三十六条　旅行社、旅游景区以及为旅游者提供交通、住宿、购物、餐饮、娱乐等服务的经营者及其从业人员，应当依法诚信经营，提高服务水平，不得有下列行为：
（一）在景区、机场、车站、码头等公共场所及其周边强拉硬拽或者以尾随、阻拦、反复纠缠等方式招揽旅游者乘车、住宿或者推销其他服务项目；
（二）诱骗、强迫或者变相强迫旅游者购买商品、接受服务；
（三）无正当理由拒绝预订客房的旅游者入住或者随意提高客房价格；
（四）非法使用、披露旅游者个人信息；
（五）利用旅游渠道组织跨境赌博活动；
（六）法律、法规禁止的其他行为。
禁止行为 · 「旅行社、旅游景区以及为旅游者提供交通、住宿、购物、餐饮、娱乐等服务的经营者及其从业人员，应当依法诚信经营，提高服务水平，不得有下列行为：」
-/
def check_1f5b34e1be37_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f5b34e1be37_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f5b34e1be37_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f5b34e1be37_36, and_assoc]
example : (check_1f5b34e1be37_36 false false false false false false, check_1f5b34e1be37_36 false false false false false true, check_1f5b34e1be37_36 true false false false false false) =
    (false, true, true) := by decide

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文
第三十七条　旅行社组织旅游活动，应当保障旅游服务质量，维护旅游者的合法权益，不得有下列行为：
（一）以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获得回扣等不正当利益；
（二）向不合格的供应商订购产品和服务；
（三）发布虚假信息，欺骗、误导旅游者消费；
（四）与购物场所经营者串通，诱导旅游者购买假冒伪劣商品；
（五）法律、法规禁止的其他行为。
禁止行为 · 「旅行社组织旅游活动，应当保障旅游服务质量，维护旅游者的合法权益，不得有下列行为：」
-/
def check_1f5b34e1be37_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1f5b34e1be37_37 (x1 x2 x3 x4 x5 : Bool) :
    check_1f5b34e1be37_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1f5b34e1be37_37, and_assoc]
example : (check_1f5b34e1be37_37 false false false false false, check_1f5b34e1be37_37 false false false false true, check_1f5b34e1be37_37 true false false false false) =
    (false, true, true) := by decide

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文
第五十二条　违反本条例第三十八条第一款规定，未取得旅行社业务经营许可的单位或者个人，利用导游工作室、网络社交平台、学会、车友会、驴友会、俱乐部、研修培训机构等名义，从事旅行社业务经营活动的，由旅游主管部门或者市场监督管理部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1f5b34e1be37_52 := inBand 1000000 10000000
theorem rule_1f5b34e1be37_52 (fen : Nat) :
    check_1f5b34e1be37_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1f5b34e1be37_52 999999, check_1f5b34e1be37_52 1000000, check_1f5b34e1be37_52 10000000, check_1f5b34e1be37_52 10000001) =
    (false, true, true, false) := by decide

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文
第四十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_7040f54ed273_46 := reached 20260101
theorem rule_7040f54ed273_46 (d : Nat) (h : check_7040f54ed273_46 d) (later : Nat) (le : d ≤ later) :
    check_7040f54ed273_46 later := reached_later h le
example : ¬ check_7040f54ed273_46 20251231 ∧ check_7040f54ed273_46 20260101 := by
  unfold check_7040f54ed273_46 reached
  decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文
第四十条　河长制工作办公室、河长制责任单位有下列行为之一的，由本级河长进行约谈，需要追究责任的，按照有关规定处理：
（一）未落实上一级总河长、河长和本级总河长、河长交办事项的；
（二）对河湖突出问题、社会公众反映的问题处理不及时或者处理不当的；
（三）目标任务落实不到位的；
（四）其他未按照规定履行河长制相关职责的行为。
任一情形 · 「河长制工作办公室、河长制责任单位有下列行为之一的，由本级河长进行约谈，需要追究责任的，按照有关规定处理：」
-/
def check_57a5cf561ff8_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_57a5cf561ff8_40 (x1 x2 x3 x4 : Bool) :
    check_57a5cf561ff8_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_57a5cf561ff8_40, and_assoc]
example : (check_57a5cf561ff8_40 false false false false, check_57a5cf561ff8_40 false false false true, check_57a5cf561ff8_40 true false false false) =
    (false, true, true) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文
第三十条　违反本条例第十八条第一款、第二款规定，在无居民海岛采石、挖海砂、采伐林木或者采集生物、非生物样本的，由海洋行政主管部门责令停止违法行为，没收违法所得，可以并处五千元以上二万元以下的罚款。
违反本条例第十八条第一款规定，在无居民海岛进行生产、建设活动或者组织开展旅游活动的，由海洋行政主管部门责令停止违法行为，没收违法所得，并处五万元以上二十万元以下的罚款。
违反本条例第十八条第三款规定，进行严重改变无居民海岛自然地形、地貌的活动的，由海洋行政主管部门责令停止违法行为，处十万元以上五十万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_6cff3ba4926c_30 := inBand 500000 2000000
theorem rule_6cff3ba4926c_30 (fen : Nat) :
    check_6cff3ba4926c_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6cff3ba4926c_30 499999, check_6cff3ba4926c_30 500000, check_6cff3ba4926c_30 2000000, check_6cff3ba4926c_30 2000001) =
    (false, true, true, false) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文
第三十二条　违反本条例第二十条第一款规定，未按照批准文件或者无居民海岛使用合同规定的用途使用无居民海岛的，由海洋行政主管部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6cff3ba4926c_32 := inBand 1000000 5000000
theorem rule_6cff3ba4926c_32 (fen : Nat) :
    check_6cff3ba4926c_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6cff3ba4926c_32 999999, check_6cff3ba4926c_32 1000000, check_6cff3ba4926c_32 5000000, check_6cff3ba4926c_32 5000001) =
    (false, true, true, false) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文
第三十三条　违反本条例第二十一条第一款规定，在平岛、达山岛和车牛山岛周围四海里范围水域从事养殖和采捕的，由渔业行政主管部门没收渔获物和违法所得，并处一万元以上五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6cff3ba4926c_33 := inBand 1000000 5000000
theorem rule_6cff3ba4926c_33 (fen : Nat) :
    check_6cff3ba4926c_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6cff3ba4926c_33 999999, check_6cff3ba4926c_33 1000000, check_6cff3ba4926c_33 5000000, check_6cff3ba4926c_33 5000001) =
    (false, true, true, false) := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文
第二十七条　在海洋牧场规划区内禁止下列行为：
（一）采挖海砂；
（二）非法从事海洋工程建设或者爆破作业；
（三）排放污染物；
（四）倾倒废弃物；
（五）擅自改变海域自然属性。
禁止行为 · 「在海洋牧场规划区内禁止下列行为：」
-/
def check_a6b684cc7f61_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a6b684cc7f61_27 (x1 x2 x3 x4 x5 : Bool) :
    check_a6b684cc7f61_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a6b684cc7f61_27, and_assoc]
example : (check_a6b684cc7f61_27 false false false false false, check_a6b684cc7f61_27 false false false false true, check_a6b684cc7f61_27 true false false false false) =
    (false, true, true) := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文
第三十五条　违反本条例第十四条第一款规定，环境影响报告书未经批准，擅自开工建设的，由海洋与渔业行政主管部门责令其停止施工，根据违法情节和危害后果，处建设项目总投资额百分之一以上百分之五以下的罚款，并可以责令恢复原状。
违反本条例第十四条第三款规定，环境保护设施未经验收或者经验收不合格即投入运行的，由海洋与渔业行政主管部门责令其停止运行，并处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_a6b684cc7f61_35 := inBand 5000000 20000000
theorem rule_a6b684cc7f61_35 (fen : Nat) :
    check_a6b684cc7f61_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a6b684cc7f61_35 4999999, check_a6b684cc7f61_35 5000000, check_a6b684cc7f61_35 20000000, check_a6b684cc7f61_35 20000001) =
    (false, true, true, false) := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文
第三十六条　违反本条例第十五条规定，海洋牧场建设项目实施方案不符合海洋与渔业行政主管部门规定的技术规范和实施要求的，由海洋与渔业行政主管部门责令限期改正；逾期未改正的，责令停止建设、运行，并处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_a6b684cc7f61_36 := inBand 5000000 20000000
theorem rule_a6b684cc7f61_36 (fen : Nat) :
    check_a6b684cc7f61_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a6b684cc7f61_36 4999999, check_a6b684cc7f61_36 5000000, check_a6b684cc7f61_36 20000000, check_a6b684cc7f61_36 20000001) =
    (false, true, true, false) := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文
第三十七条　违反本条例第十九条规定，不具备在海洋牧场海域内经营休闲渔业的条件从事相关经营活动的，由海洋与渔业行政主管部门责令停止经营，并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_a6b684cc7f61_37 := inBand 2000000 10000000
theorem rule_a6b684cc7f61_37 (fen : Nat) :
    check_a6b684cc7f61_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a6b684cc7f61_37 1999999, check_a6b684cc7f61_37 2000000, check_a6b684cc7f61_37 10000000, check_a6b684cc7f61_37 10000001) =
    (false, true, true, false) := by decide

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文
第四十三条　违反本条例第二十一条第二款规定，既有建筑未按照规定设置消防车通道、消防车登高操作场地标识的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e341f0e8bb79_43 := inBand 100000 500000
theorem rule_e341f0e8bb79_43 (fen : Nat) :
    check_e341f0e8bb79_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e341f0e8bb79_43 99999, check_e341f0e8bb79_43 100000, check_e341f0e8bb79_43 500000, check_e341f0e8bb79_43 500001) =
    (false, true, true, false) := by decide

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文
第四十七条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_e341f0e8bb79_47 := reached 20250501
theorem rule_e341f0e8bb79_47 (d : Nat) (h : check_e341f0e8bb79_47 d) (later : Nat) (le : d ≤ later) :
    check_e341f0e8bb79_47 later := reached_later h le
example : ¬ check_e341f0e8bb79_47 20250430 ∧ check_e341f0e8bb79_47 20250501 := by
  unfold check_e341f0e8bb79_47 reached
  decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文
第十九条　除法律、法规有特别规定外，禁止在重要滨海湿地保护范围内从事下列行为：
（一）开（围）垦、填埋滨海湿地；
（二）挖砂、取土、开矿、挖塘、烧荒、砍伐、放牧；
（三）引进外来物种或者放生动物；
（四）破坏野生动物栖息地以及鱼类洄游通道；
（五）捡拾鸟卵、捣毁野生鸟巢或者采集野生植物，采用灭绝性方式捕捞鱼类或者其他水生生物；
（六）采用天网、投毒、强光、仿声、枪击等方式猎捕、杀害野生鸟类或者其他野生动物；
（七）取用或者截断滨海湿地水源；
（八）倾倒、堆放固体废弃物、排放未经处理达标的污水以及其他有毒有害物质；
（九）其他破坏滨海湿地及其生态功能的行为。
禁止行为 · 「除法律、法规有特别规定外，禁止在重要滨海湿地保护范围内从事下列行为：」
-/
def check_d34e704fd617_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d34e704fd617_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d34e704fd617_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d34e704fd617_19, and_assoc]
example : (check_d34e704fd617_19 false false false false false false false false false, check_d34e704fd617_19 false false false false false false false false true, check_d34e704fd617_19 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文
第三十九条　违反本条例第十七条第二款规定，破坏、涂改、擅自移动滨海湿地保护标志或者破坏滨海湿地保护监测设施、设备的，由保护标志或者监测设施、设备所在地的县（区）林业主管部门责令限期恢复，处以一千元以上二千元以下罚款；情节严重的，处以二千元以上五千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_d34e704fd617_39 := inBand 100000 200000
theorem rule_d34e704fd617_39 (fen : Nat) :
    check_d34e704fd617_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_d34e704fd617_39 99999, check_d34e704fd617_39 100000, check_d34e704fd617_39 200000, check_d34e704fd617_39 200001) =
    (false, true, true, false) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文
第四十条　违反本条例第十九条第五项规定，在滨海湿地内非法采集野生鸟卵、捣毁野生鸟巢的，由县级以上地方人民政府野生动物保护行政主管部门责令改正，可以处以五百元以上一千元以下罚款。
违反本条例第十九条第六项规定，在滨海湿地内非法猎捕、杀害属于省重点和三有保护野生动物的野生鸟类或者其他野生动物的，由有关主管部门按照《江苏省野生动物保护条例》进行处罚。非法猎捕、杀害其他野生鸟类等野生动物的，由有关主管部门按照每只五百元处以罚款；没有猎获的，处以两百元以上八百元以下罚款。
违反本条例第十九条其它项规定，擅自进行开（围）垦湿地、挖砂、取土、开矿、烧荒、捕捞等活动的，其他法律、法规已经规定处罚的，有关主管部门应当依法予以处罚；其他法律、法规未规定处罚的，县级以上地方人民政府有关主管部门应当责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处以五千元以上五万元以下的罚款；造成严重后果的，处以五万元以上五十万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d34e704fd617_40 := inBand 50000 100000
theorem rule_d34e704fd617_40 (fen : Nat) :
    check_d34e704fd617_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d34e704fd617_40 49999, check_d34e704fd617_40 50000, check_d34e704fd617_40 100000, check_d34e704fd617_40 100001) =
    (false, true, true, false) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文
第四十二条　违反本条例第二十七条第三款规定，临时占用滨海湿地期限届满后，用地单位未按照滨海湿地保护与恢复方案及时恢复的，由有关主管部门责令限期恢复；逾期未恢复或者未达到保护和恢复方案要求的，处以未恢复或者未达到方案要求滨海湿地每平方米一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_d34e704fd617_42 := inBand 10000 20000
theorem rule_d34e704fd617_42 (fen : Nat) :
    check_d34e704fd617_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_d34e704fd617_42 9999, check_d34e704fd617_42 10000, check_d34e704fd617_42 20000, check_d34e704fd617_42 20001) =
    (false, true, true, false) := by decide

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文
第四十条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_2a7c3c549887_40 := reached 20250301
theorem rule_2a7c3c549887_40 (d : Nat) (h : check_2a7c3c549887_40 d) (later : Nat) (le : d ≤ later) :
    check_2a7c3c549887_40 later := reached_later h le
example : ¬ check_2a7c3c549887_40 20250228 ∧ check_2a7c3c549887_40 20250301 := by
  unfold check_2a7c3c549887_40 reached
  decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第十八条　委托物业服务企业管理的住宅小区，物业服务企业除履行本条例第十七条规定的义务外，还应当履行下列义务：
在物业服务合同中约定电梯安全使用管理的权利和义务；
（二）按照约定将电梯轿厢广告收入优先用于电梯的维护保养、更新、改造和修理；
（三）在物业服务合同终止之日起十日内向业主委员会或者新的物业服务企业移交完整的电梯安全技术档案，尚未成立业主委员会的，向电梯所在地的居（村）民委员会移交。
日数余量 · 「十日内」
-/
def check_27f5de6fba15_18 := remaining .day 10
theorem rule_27f5de6fba15_18 (used : Nat) :
    (∃ r : Int, check_27f5de6fba15_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_27f5de6fba15_18 .day 9, check_27f5de6fba15_18 .day 10, check_27f5de6fba15_18 .day 11, check_27f5de6fba15_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第二十二条　电梯维护保养单位对其维护保养的电梯安全性能负责，应当配备与维护保养业务相适应的作业人员，定期对作业人员进行安全技术培训，并履行下列义务：
（一）按照要求建立维护保养档案；
（二）按照电梯维护保养规范进行操作，做好维护保养纪录；
（三）至少每十五日对电梯进行一次维护保养；
（四）设立二十四小时值班电话，并确保电话随时有效应答；
（五）服从电梯救援平台的指挥调度，并在三个工作日内反馈应急救援处置情况；
（六）在维护保养过程中，发现事故隐患及时告知电梯使用单位，发现严重事故隐患，及时报告特种设备安全监督管理部门；无法有效消除电梯故障、事故隐患的，应当书面通知电梯使用单位暂停使用电梯，并及时消除故障或者隐患；
（七）法律、法规、安全技术规范规定的其他义务。
工作日数余量 · 「三个工作日内」
-/
def check_27f5de6fba15_22 := remaining .workday 3
theorem rule_27f5de6fba15_22 (used : Nat) :
    (∃ r : Int, check_27f5de6fba15_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_27f5de6fba15_22 .workday 2, check_27f5de6fba15_22 .workday 3, check_27f5de6fba15_22 .workday 4, check_27f5de6fba15_22 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第三十六条　违反本条例第九条第二款规定，电梯制造单位通过设定密码、远程控制等方式影响电梯正常运行的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_27f5de6fba15_36 := inBand 1000000 5000000
theorem rule_27f5de6fba15_36 (fen : Nat) :
    check_27f5de6fba15_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_27f5de6fba15_36 999999, check_27f5de6fba15_36 1000000, check_27f5de6fba15_36 5000000, check_27f5de6fba15_36 5000001) =
    (false, true, true, false) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第三十七条　违反本条例第十一条第一款规定，未配置符合规定标准的视频监控设施、移动通信设施、自动救援操作装置等配套设施的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_27f5de6fba15_37 := inBand 1000000 5000000
theorem rule_27f5de6fba15_37 (fen : Nat) :
    check_27f5de6fba15_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_27f5de6fba15_37 999999, check_27f5de6fba15_37 1000000, check_27f5de6fba15_37 5000000, check_27f5de6fba15_37 5000001) =
    (false, true, true, false) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第三十八条　违反本条例第十七条第六项、第七项规定，电梯使用单位未按照规定履行电梯使用管理义务的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_27f5de6fba15_38 := inBand 1000000 5000000
theorem rule_27f5de6fba15_38 (fen : Nat) :
    check_27f5de6fba15_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_27f5de6fba15_38 999999, check_27f5de6fba15_38 1000000, check_27f5de6fba15_38 5000000, check_27f5de6fba15_38 5000001) =
    (false, true, true, false) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第三十九条　违反本条例第二十二条规定，电梯维护保养单位未履行义务的，由特种设备安全监督管理部门责令限期改正，并处以二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_27f5de6fba15_39 := inBand 2000000 10000000
theorem rule_27f5de6fba15_39 (fen : Nat) :
    check_27f5de6fba15_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_27f5de6fba15_39 1999999, check_27f5de6fba15_39 2000000, check_27f5de6fba15_39 10000000, check_27f5de6fba15_39 10000001) =
    (false, true, true, false) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第四十条　违反本条例第二十三条规定，电梯维护保养单位未在本市设置固定经营场所并配备相应的作业人员的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
违反本条例第二十三条规定，电梯维护保养单位在本市首次开展业务前未将维护保养合同等应急救援基础信息书面告知市特种设备安全监督管理部门的，由特种设备安全监督管理部门责令限期改正。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_27f5de6fba15_40 := inBand 1000000 5000000
theorem rule_27f5de6fba15_40 (fen : Nat) :
    check_27f5de6fba15_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_27f5de6fba15_40 999999, check_27f5de6fba15_40 1000000, check_27f5de6fba15_40 5000000, check_27f5de6fba15_40 5000001) =
    (false, true, true, false) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文
第四十一条　违反本条例第二十五条规定，电梯检验、检测机构未按期实施检验、检测工作，未出具检验、检测报告，或者未按照规定将检验、检测相关信息录入电梯安全监督信息化管理系统的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_27f5de6fba15_41 := inBand 1000000 5000000
theorem rule_27f5de6fba15_41 (fen : Nat) :
    check_27f5de6fba15_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_27f5de6fba15_41 999999, check_27f5de6fba15_41 1000000, check_27f5de6fba15_41 5000000, check_27f5de6fba15_41 5000001) =
    (false, true, true, false) := by decide

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文
第二十条　在核定公布为文物保护单位的石刻的保护范围内禁止下列行为：
（一）损毁、移动、破坏视频监控、管线等石刻保护设备、设施；
（二）燃放烟花爆竹、焚烧香烛纸钱；
（三）从事烧烤、野炊、露营等活动；
（四）乱拉、乱搭电线电缆；
（五）其他危害石刻安全或者环境的行为。
禁止行为 · 「在核定公布为文物保护单位的石刻的保护范围内禁止下列行为：」
-/
def check_8d82ef973d90_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8d82ef973d90_20 (x1 x2 x3 x4 x5 : Bool) :
    check_8d82ef973d90_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8d82ef973d90_20, and_assoc]
example : (check_8d82ef973d90_20 false false false false false, check_8d82ef973d90_20 false false false false true, check_8d82ef973d90_20 true false false false false) =
    (false, true, true) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第二十条　已建建设项目有下列情形之一的，由市、县（区）人民政府责令拆除、关闭或者搬迁：
（一）准保护区内对水体污染严重的建设项目和设施，其污水不能达标排放或者不能截入污水集中处理设施的；
（二）二级保护区内排放污染物的建设项目和设施；
（三）一级保护区内与供水设施和保护水源无关的建设项目和设施。
任一情形 · 「已建建设项目有下列情形之一的，由市、县（区）人民政府责令拆除、关闭或者搬迁：」
-/
def check_52b7c05a78a8_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_52b7c05a78a8_20 (x1 x2 x3 : Bool) :
    check_52b7c05a78a8_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_52b7c05a78a8_20, and_assoc]
example : (check_52b7c05a78a8_20 false false false, check_52b7c05a78a8_20 false false true, check_52b7c05a78a8_20 true false false) =
    (false, true, true) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第二十二条　除《中华人民共和国水污染防治法》《江苏省河道管理条例》等法律、法规规定的禁止行为外，沭新渠清水通道保护管理范围内，禁止下列行为：
（一）设置排污口；
（二）从事酸洗石英砂生产活动；
（三）从事水产养殖、规模化畜禽养殖；
（四）从事经营性餐饮活动；
（五）洗涤衣物、农药喷洒工具、农业机械；
（六）丢弃、掩埋动物尸体；
（七）擅自设置取水口，布设机泵、虹吸管等设备；
（八）其他可能污染饮用水水体或者损坏、损毁供水工程设施的行为。
禁止行为 · 「除《中华人民共和国水污染防治法》《江苏省河道管理条例》等法律、法规规定的禁止行为外，沭新渠清水通道保护管理范围内，禁止下列行为：」
-/
def check_52b7c05a78a8_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_52b7c05a78a8_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_52b7c05a78a8_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_52b7c05a78a8_22, and_assoc]
example : (check_52b7c05a78a8_22 false false false false false false false false, check_52b7c05a78a8_22 false false false false false false false true, check_52b7c05a78a8_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第四十五条　违反本条例规定，损毁、涂改或者擅自移动集中式饮用水水源保护区、准保护区和沭新渠清水通道保护管理范围地理界标、警示标志、宣传牌以及物理隔离防护设施的，由生态环境主管部门责令停止违法行为，恢复原状或者采取其他补救措施，处二千元以上五千元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_52b7c05a78a8_45 := inBand 200000 500000
theorem rule_52b7c05a78a8_45 (fen : Nat) :
    check_52b7c05a78a8_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_52b7c05a78a8_45 199999, check_52b7c05a78a8_45 200000, check_52b7c05a78a8_45 500000, check_52b7c05a78a8_45 500001) =
    (false, true, true, false) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第四十六条　违反本条例规定，在集中式饮用水水源保护区和准保护区内，有下列行为之一的，由生态环境主管部门责令停止违法行为，并依照下列规定给予处罚：
（一）从事酸洗石英砂生产活动，或者排放省人民政府公布的有机毒物控制名录中确定的污染物的，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
（二）采取拖网式捕捞泥螺、河蚌等水生动物，或者破坏具有自然净化能力的芦苇、蒲草等植被的，没收其捕捞、收割等非法作业工具和违法所得，处三千元以上一万元以下罚款；造成损失的，依法赔偿损失。
（三）建设废物回收（加工）场、有毒有害物品仓库、堆栈，或者设置煤场、灰场、垃圾填埋场的，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
（四）从事危险化学品装卸作业或者煤炭、矿砂、水泥等散货装卸作业的，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_52b7c05a78a8_46 := inBand 300000 1000000
theorem rule_52b7c05a78a8_46 (fen : Nat) :
    check_52b7c05a78a8_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_52b7c05a78a8_46 299999, check_52b7c05a78a8_46 300000, check_52b7c05a78a8_46 1000000, check_52b7c05a78a8_46 1000001) =
    (false, true, true, false) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第四十七条　违反本条例规定，在集中式饮用水水源二级保护区内，从事围网、网箱养殖的，由生态环境主管部门责令停止违法行为，限期拆除违法设施，处三千元以上一万元以下罚款；逾期不拆除的，代为拆除，所需费用由违法者承担。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_52b7c05a78a8_47 := inBand 300000 1000000
theorem rule_52b7c05a78a8_47 (fen : Nat) :
    check_52b7c05a78a8_47 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_52b7c05a78a8_47 299999, check_52b7c05a78a8_47 300000, check_52b7c05a78a8_47 1000000, check_52b7c05a78a8_47 1000001) =
    (false, true, true, false) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第四十九条　违反本条例规定，在集中式饮用水水源一级保护区内，在滩地、堤坡种植农作物，设置鱼罾、鱼簖或者以其他方式从事渔业捕捞，从事围网养殖、网箱养殖，停靠船舶、排筏，组织进行旅游、游泳、垂钓，或者有其他可能污染饮用水水体的行为的，由生态环境主管部门处二万元以上十万元以下罚款。
个人在集中式饮用水水源一级保护区内游泳、垂钓或者有其他可能污染饮用水水体的行为的，由生态环境主管部门处一百元以上五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_52b7c05a78a8_49 := inBand 2000000 10000000
theorem rule_52b7c05a78a8_49 (fen : Nat) :
    check_52b7c05a78a8_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_52b7c05a78a8_49 1999999, check_52b7c05a78a8_49 2000000, check_52b7c05a78a8_49 10000000, check_52b7c05a78a8_49 10000001) =
    (false, true, true, false) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第五十条　违反本条例规定，在集中式饮用水水源保护区内设置排污口的，由市、县（区）人民政府责令限期拆除，处十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，可以责令停产整治。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_52b7c05a78a8_50 := inBand 10000000 50000000
theorem rule_52b7c05a78a8_50 (fen : Nat) :
    check_52b7c05a78a8_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_52b7c05a78a8_50 9999999, check_52b7c05a78a8_50 10000000, check_52b7c05a78a8_50 50000000, check_52b7c05a78a8_50 50000001) =
    (false, true, true, false) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文
第五十一条　违反本条例规定，在沭新渠清水通道保护管理范围内，有下列行为之一的，责令停止违法行为，并依照下列规定给予处罚：
（一）违反规定设置排污口的，由生态环境主管部门责令限期拆除，处二万元以上十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下罚款；情节严重的，可以责令停产整治。
（二）从事酸洗石英砂生产活动的，由生态环境主管部门处十万元以上五十万元以下罚款。
（三）从事水产养殖、规模化畜禽养殖的，由生态环境主管部门责令限期拆除或者采取其他补救措施，处三千元以上一万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担。
（四）从事经营性餐饮活动的，由生态环境主管部门责令限期拆除或者采取其他补救措施，处一万元以上五万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担。
（五）洗涤衣物、农药喷洒工具、农业机械的，由生态环境主管部门处一百元以上五百元以下罚款。
（六）丢弃、掩埋动物尸体的，由生态环境主管部门责令限期清理或者采取其他补救措施，处一万元以上五万元以下罚款。
（七）擅自设置取水口、布设机泵、虹吸管等设备的，由水行政主管部门责令限期采取补救措施，处二万元以上十万元以下罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_52b7c05a78a8_51 := inBand 300000 1000000
theorem rule_52b7c05a78a8_51 (fen : Nat) :
    check_52b7c05a78a8_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_52b7c05a78a8_51 299999, check_52b7c05a78a8_51 300000, check_52b7c05a78a8_51 1000000, check_52b7c05a78a8_51 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
