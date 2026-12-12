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

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文
第三十三条　有关部门应当按照国家有关规定，全面推行证明事项和涉企经营许可事项信用承诺制，对部分申报材料不齐备，但是经营主体信用状况较好且书面承诺在规定期限内提供材料的，应当先行受理，按照规定不适用信用承诺制的事项除外。推行以专项信用报告替代有无违法违规记录的证明。
有关部门应当公布职责范围内实行信用承诺制的事项目录，明确不实承诺的法律责任，记录履约践诺情况，并将履约践诺情况纳入经营主体信用记录。
有关部门应当公布依法确需保留的证明事项清单，清单之外，任何单位不得索要证明。新证明事项实施或者原有证明事项取消之日起七个工作日内，有关部门应当完成清单同步更新。
工作日数余量 · 「七个工作日内」
-/
def check_6933ba02e798_33 := remaining .workday 7
theorem rule_6933ba02e798_33 (used : Nat) :
    (∃ r : Int, check_6933ba02e798_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_6933ba02e798_33 .workday 6, check_6933ba02e798_33 .workday 7, check_6933ba02e798_33 .workday 8, check_6933ba02e798_33 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文
第七十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_6933ba02e798_71 := reached 20260101
theorem rule_6933ba02e798_71 (d : Nat) (h : check_6933ba02e798_71 d) (later : Nat) (le : d ≤ later) :
    check_6933ba02e798_71 later := reached_later h le
example : ¬ check_6933ba02e798_71 20251231 ∧ check_6933ba02e798_71 20260101 := by
  unfold check_6933ba02e798_71 reached
  decide

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文
第十六条　公安机关交通管理部门应当每年根据道路交通状况、周边车辆停放需求等情况，对设置的道路停车泊位进行评估，并按照评估结果对道路停车泊位进行调整。
有下列情形之一，公安机关交通管理部门应当调整或者撤除道路停车泊位，并向社会公告：
（一）道路交通状况发生变化，停车泊位已经影响行人、车辆正常通行的；
（二）道路周边停车场已经能够满足车辆停放需求的；
（三）因城市基础设施或者其他公共设施建设需要的；
（四）其他不符合法律、法规规定的情形。
任一情形 · 「有下列情形之一，公安机关交通管理部门应当调整或者撤除道路停车泊位，并向社会公告：」
-/
def check_03b784ddc9c4_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_03b784ddc9c4_16 (x1 x2 x3 x4 : Bool) :
    check_03b784ddc9c4_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_03b784ddc9c4_16, and_assoc]
example : (check_03b784ddc9c4_16 false false false false, check_03b784ddc9c4_16 false false false true, check_03b784ddc9c4_16 true false false false) =
    (false, true, true) := by decide

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文
第四十三条　违反本条例第二十七条第一款规定，经营管理者擅自将停车场挪作他用、停止使用，或者擅自改变规划确定的停车泊位数量的，由公安机关交通管理部门责令限期改正；拒不改正的，从挪作他用或者停用之日起按照每日每平方米五元予以处罚。停车场停止使用，经营管理者未按照要求向社会公告，或者未及时拆除停车场标志牌的，由公安机关交通管理部门责令限期改正；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第二十七条第二款规定，建筑退让红线区域停车场经营管理者未维护停车场内车辆停放秩序的，由城市管理部门责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_03b784ddc9c4_43 := inBand 20000 100000
theorem rule_03b784ddc9c4_43 (fen : Nat) :
    check_03b784ddc9c4_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_03b784ddc9c4_43 19999, check_03b784ddc9c4_43 20000, check_03b784ddc9c4_43 100000, check_03b784ddc9c4_43 100001) =
    (false, true, true, false) := by decide

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文
第四十四条　违反本条例第二十九条第一项规定，在建筑退让红线区域停车泊位，未按照停车种类、停车方向、停车标线有序停车的，由城市管理部门责令改正，并处五十元罚款。在道路停车泊位，未按照停车种类、停车方向、停车标线有序停车的，由公安机关交通管理部门责令改正；拒不改正的，处五十元罚款。
违反本条例第二十九条第三项规定，故意损坏道路停车泊位设施、设备的，由公安机关交通管理部门处二百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十九条第八项规定，在城市免费道路停车泊位持续停车超过二十四小时，或者在政府投资建设的免费公共停车场持续停车超过二十日的，由公安机关交通管理部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_03b784ddc9c4_44 := inBand 20000 200000
theorem rule_03b784ddc9c4_44 (fen : Nat) :
    check_03b784ddc9c4_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_03b784ddc9c4_44 19999, check_03b784ddc9c4_44 20000, check_03b784ddc9c4_44 200000, check_03b784ddc9c4_44 200001) =
    (false, true, true, false) := by decide

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文
第四十七条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_03b784ddc9c4_47 := reached 20231201
theorem rule_03b784ddc9c4_47 (d : Nat) (h : check_03b784ddc9c4_47 d) (later : Nat) (le : d ≤ later) :
    check_03b784ddc9c4_47 later := reached_later h le
example : ¬ check_03b784ddc9c4_47 20231130 ∧ check_03b784ddc9c4_47 20231201 := by
  unfold check_03b784ddc9c4_47 reached
  decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第九条　本市实行犬只狂犬病免疫制度。养犬人应当按照下列规定按时为犬只接种狂犬病疫苗：
（一）对新生犬只，在出生满三个月之日起三十日内接种；
（二）对已经免疫的犬只，在免疫有效期届满前接种；
（三）对第一项和第二项以外的其他犬只，自养犬人取得犬只之日起七日内接种。
犬只应当在农业农村部门公布的定点机构接种狂犬病疫苗，并取得狂犬病免疫证明。
日数余量 · 「三十日内」
-/
def check_4fa7f10b09c5_9 := remaining .day 30
theorem rule_4fa7f10b09c5_9 (used : Nat) :
    (∃ r : Int, check_4fa7f10b09c5_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4fa7f10b09c5_9 .day 29, check_4fa7f10b09c5_9 .day 30, check_4fa7f10b09c5_9 .day 31, check_4fa7f10b09c5_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第十条　本市实行养犬登记管理制度。养犬人应当在取得犬只狂犬病免疫证明之日起三十日内，向公安机关申请登记。
日数余量 · 「三十日内」
-/
def check_4fa7f10b09c5_10 := remaining .day 30
theorem rule_4fa7f10b09c5_10 (used : Nat) :
    (∃ r : Int, check_4fa7f10b09c5_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4fa7f10b09c5_10 .day 29, check_4fa7f10b09c5_10 .day 30, check_4fa7f10b09c5_10 .day 31, check_4fa7f10b09c5_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第十七条　养犬登记证的有效期为一年。期满需要继续养犬的，养犬人应当在登记有效期届满前三十日内办理延续登记。
养犬人、养犬地址发生变更的，养犬人应当在变更之日起三十日内办理变更登记。
犬只遗失、死亡或者放弃饲养送交犬只留检机构的，养犬人应当自上述情形发生之日起三十日内办理注销登记。
日数余量 · 「自上述情形发生之日起三十日内」
-/
def check_4fa7f10b09c5_17 := remaining .day 30
theorem rule_4fa7f10b09c5_17 (used : Nat) :
    (∃ r : Int, check_4fa7f10b09c5_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4fa7f10b09c5_17 .day 29, check_4fa7f10b09c5_17 .day 30, check_4fa7f10b09c5_17 .day 31, check_4fa7f10b09c5_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第三十一条　被收容的犬只能够查明养犬人身份信息的，公安机关应当通知养犬人领回，养犬人应当自收到通知之日起七日内凭有效证件到犬只留检机构认领。养犬人应当承担犬只在留检机构产生的饲养、免疫、医疗等费用。
无人认领、养犬人逾期不领回的犬只，视为弃养犬只，由犬只留检机构按照有关规定处置。
日数余量 · 「自收到通知之日起七日内」
-/
def check_4fa7f10b09c5_31 := remaining .day 7
theorem rule_4fa7f10b09c5_31 (used : Nat) :
    (∃ r : Int, check_4fa7f10b09c5_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4fa7f10b09c5_31 .day 6, check_4fa7f10b09c5_31 .day 7, check_4fa7f10b09c5_31 .day 8, check_4fa7f10b09c5_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第三十五条　违反本条例第九条规定，养犬人未按照规定按时为犬只接种狂犬病疫苗的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，由农业农村部门委托动物诊疗机构等代为处理，所需费用由养犬人承担，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4fa7f10b09c5_35 := inBand 100000 500000
theorem rule_4fa7f10b09c5_35 (fen : Nat) :
    check_4fa7f10b09c5_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4fa7f10b09c5_35 99999, check_4fa7f10b09c5_35 100000, check_4fa7f10b09c5_35 500000, check_4fa7f10b09c5_35 500001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第三十六条　违反本条例第十条、第十八条规定，养犬人未按规定办理养犬登记的，由公安机关责令限期改正，可以处警告或者五百元以上二千元以下罚款；逾期不改正的，没收犬只。
违反本条例第十七条规定，养犬人未按规定办理延续、变更登记的，由公安机关责令限期改正，可以处警告或者二百元以上五百元以下罚款；逾期不改正的，吊销养犬登记证，没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4fa7f10b09c5_36 := inBand 50000 200000
theorem rule_4fa7f10b09c5_36 (fen : Nat) :
    check_4fa7f10b09c5_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4fa7f10b09c5_36 49999, check_4fa7f10b09c5_36 50000, check_4fa7f10b09c5_36 200000, check_4fa7f10b09c5_36 200001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第三十七条　违反本条例第十二条第一款规定，养犬人饲养禁养犬只的，由公安机关责令限期改正，处五百元以上五千元以下罚款；逾期不改正的，没收犬只。违法饲养禁养犬只，对他人造成伤害的，公安机关对养犬人五年内不予办理犬只登记。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4fa7f10b09c5_37 := inBand 50000 500000
theorem rule_4fa7f10b09c5_37 (fen : Nat) :
    check_4fa7f10b09c5_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4fa7f10b09c5_37 49999, check_4fa7f10b09c5_37 50000, check_4fa7f10b09c5_37 500000, check_4fa7f10b09c5_37 500001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第三十八条　违反本条例第十三条第一款规定，养犬人饲养犬只超过限养数量的，由公安机关责令限期改正，可以处五百元以上二千元以下罚款；逾期不改正的，没收超过限养数量的犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4fa7f10b09c5_38 := inBand 50000 200000
theorem rule_4fa7f10b09c5_38 (fen : Nat) :
    check_4fa7f10b09c5_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4fa7f10b09c5_38 49999, check_4fa7f10b09c5_38 50000, check_4fa7f10b09c5_38 200000, check_4fa7f10b09c5_38 200001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第三十九条　违反本条例第二十二条第六项规定，养犬人在建筑物共有部分饲养犬只的，由公安机关责令改正，可以处警告或者五百元以上一千元以下罚款。
违反本条例第二十二条第七项规定，养犬人虐待犬只的，由公安机关处五百元以上二千元以下罚款；造成严重社会影响的，吊销养犬登记证，没收犬只。
违反本条例第二十二条第七项规定，养犬人遗弃犬只的，由公安机关处五百元以上二千元以下罚款，吊销养犬登记证。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_4fa7f10b09c5_39 := inBand 50000 100000
theorem rule_4fa7f10b09c5_39 (fen : Nat) :
    check_4fa7f10b09c5_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_4fa7f10b09c5_39 49999, check_4fa7f10b09c5_39 50000, check_4fa7f10b09c5_39 100000, check_4fa7f10b09c5_39 100001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第四十条　养犬人有下列行为之一的，由公安机关责令改正，可以处警告或者五十元以上二百元以下罚款：
（一）违反本条例第二十三条第一项、第二项规定，携带犬只外出未为犬只佩戴犬牌或者未按规定使用牵引带牵引犬只的；
（二）违反本条例第二十四条第一款、第二款、第三款规定，携犬进入禁止区域的；
（三）违反本条例第二十四条第四款规定，在禁止区域或者禁止时间携犬进入的。
违反本条例第二十三条第五项规定，未即时清理所携犬只在公共场所产生的粪便的，由城市管理部门责令改正，可以处二十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4fa7f10b09c5_40 := inBand 5000 20000
theorem rule_4fa7f10b09c5_40 (fen : Nat) :
    check_4fa7f10b09c5_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4fa7f10b09c5_40 4999, check_4fa7f10b09c5_40 5000, check_4fa7f10b09c5_40 20000, check_4fa7f10b09c5_40 20001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第四十一条　违反本条例第二十五条第二款规定，未对犬只圈（拴）养或者离开饲养场所未采取安全防护措施的，由公安机关责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4fa7f10b09c5_41 := inBand 50000 200000
theorem rule_4fa7f10b09c5_41 (fen : Nat) :
    check_4fa7f10b09c5_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4fa7f10b09c5_41 49999, check_4fa7f10b09c5_41 50000, check_4fa7f10b09c5_41 200000, check_4fa7f10b09c5_41 200001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第四十二条　违反本条例第二十六条规定，寄养犬只未按规定报备，或者接收临时寄养不符合规定的，由公安机关责令限期改正；逾期不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4fa7f10b09c5_42 := inBand 20000 50000
theorem rule_4fa7f10b09c5_42 (fen : Nat) :
    check_4fa7f10b09c5_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4fa7f10b09c5_42 19999, check_4fa7f10b09c5_42 20000, check_4fa7f10b09c5_42 50000, check_4fa7f10b09c5_42 50001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第四十三条　违反本条例第三十三条第三款规定，从事犬只相关经营活动干扰他人正常工作、生活的，由公安机关责令改正；拒不改正的，处五百元以上二千元以下罚款。
违反本条例第三十三条第三款规定，从事犬只相关经营活动影响市容环境卫生的，由城市管理部门责令改正，可以处五十元以上二百元以下罚款。
违反本条例第三十三条第四款规定，销售禁养犬只的，由市场监督管理部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4fa7f10b09c5_43 := inBand 50000 200000
theorem rule_4fa7f10b09c5_43 (fen : Nat) :
    check_4fa7f10b09c5_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4fa7f10b09c5_43 49999, check_4fa7f10b09c5_43 50000, check_4fa7f10b09c5_43 200000, check_4fa7f10b09c5_43 200001) =
    (false, true, true, false) := by decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文
第二十八条　设立非营利性养老机构，应当依法办理相应的登记，并可以在其登记机关管辖区域内设立多个不具备法人资格的服务网点。设立营利性养老机构，应当在市场监督管理部门办理登记。
养老机构应当在提供服务或者收住老年人后十个工作日内，向所在地的县（市、区）人民政府民政部门办理备案；备案信息发生变化的，应当及时办理变更手续。
工作日数余量 · 「十个工作日内」
-/
def check_b2f8fe3a0bd9_28 := remaining .workday 10
theorem rule_b2f8fe3a0bd9_28 (used : Nat) :
    (∃ r : Int, check_b2f8fe3a0bd9_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b2f8fe3a0bd9_28 .workday 9, check_b2f8fe3a0bd9_28 .workday 10, check_b2f8fe3a0bd9_28 .workday 11, check_b2f8fe3a0bd9_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文
第七十条　民政、卫生健康、医疗保障、市场监督管理等部门应当建立养老服务举报、投诉制度，依法受理与养老服务有关的举报和投诉。接到举报、投诉后，应当在二十日内核实处理。
日数余量 · 「二十日内」
-/
def check_b2f8fe3a0bd9_70 := remaining .day 20
theorem rule_b2f8fe3a0bd9_70 (used : Nat) :
    (∃ r : Int, check_b2f8fe3a0bd9_70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b2f8fe3a0bd9_70 .day 19, check_b2f8fe3a0bd9_70 .day 20, check_b2f8fe3a0bd9_70 .day 21, check_b2f8fe3a0bd9_70 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文
第七十三条　违反本条例第十八条第二款规定，按照下列规定予以处罚：
（一）未经法定程序擅自改变养老服务设施建设用地用途的，由自然资源和规划部门责令限期改正，依法予以处罚。
（二）未经法定程序擅自改变养老服务设施用途的，由民政部门责令限期改正；逾期不改正的，处二万元以上三万元以下罚款。
（三）未经法定程序擅自拆除养老服务设施的，由民政部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款，情节严重的，处十万元以上五十万元以下罚款；造成损失的，依法承担民事责任。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_b2f8fe3a0bd9_73 := inBand 2000000 3000000
theorem rule_b2f8fe3a0bd9_73 (fen : Nat) :
    check_b2f8fe3a0bd9_73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_b2f8fe3a0bd9_73 1999999, check_b2f8fe3a0bd9_73 2000000, check_b2f8fe3a0bd9_73 3000000, check_b2f8fe3a0bd9_73 3000001) =
    (false, true, true, false) := by decide

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文
第三十一条　违反本条例第十七条规定，随意弃置秸秆的，由生态环境部门责令改正；将秸秆弃置于河道、湖泊、水库、沟渠等水体内的，由生态环境部门责令限期清除，可以并处五十元以上二百元以下罚款。阻碍行洪或者侵占航道的，由水利部门或者交通运输部门依法给予处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d2944538e56a_31 := inBand 5000 20000
theorem rule_d2944538e56a_31 (fen : Nat) :
    check_d2944538e56a_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d2944538e56a_31 4999, check_d2944538e56a_31 5000, check_d2944538e56a_31 20000, check_d2944538e56a_31 20001) =
    (false, true, true, false) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文
第五十五条　地方性法规经市人民代表大会或者常务委员会会议通过后，由常务委员会在通过之日起十五日内将报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_3cc0e546483a_55 := remaining .day 15
theorem rule_3cc0e546483a_55 (used : Nat) :
    (∃ r : Int, check_3cc0e546483a_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3cc0e546483a_55 .day 14, check_3cc0e546483a_55 .day 15, check_3cc0e546483a_55 .day 16, check_3cc0e546483a_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文
第五十八条　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会、常务委员会工作机构以及各县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
法制工作委员会研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会会议的审议意见进行修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_3cc0e546483a_58 := remaining .day 30
theorem rule_3cc0e546483a_58 (used : Nat) :
    (∃ r : Int, check_3cc0e546483a_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3cc0e546483a_58 .day 29, check_3cc0e546483a_58 .day 30, check_3cc0e546483a_58 .day 31, check_3cc0e546483a_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文
第二十一条　本规定自2025年12月1日起施行。
施行日 · 「本规定自2025年12月1日起施行。」
-/
def check_fed31ad9f2e7_21 := reached 20251201
theorem rule_fed31ad9f2e7_21 (d : Nat) (h : check_fed31ad9f2e7_21 d) (later : Nat) (le : d ≤ later) :
    check_fed31ad9f2e7_21 later := reached_later h le
example : ¬ check_fed31ad9f2e7_21 20251130 ∧ check_fed31ad9f2e7_21 20251201 := by
  unfold check_fed31ad9f2e7_21 reached
  decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第十八条　城乡规划报送审批前，组织编制城乡规划的机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见；公告的时间不少于三十日。法律、法规规定不得公开的内容除外。
组织编制城乡规划的机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况以及理由。
组织编制城乡规划的机关应当自批准之日起二十个工作日内，将依法批准的城乡规划在政府网站、新闻媒体和规划展示固定场所向社会公布。法律、法规规定不得公开的内容除外。
工作日数余量 · 「自批准之日起二十个工作日内」
-/
def check_28c886dec12c_18 := remaining .workday 20
theorem rule_28c886dec12c_18 (used : Nat) :
    (∃ r : Int, check_28c886dec12c_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_28c886dec12c_18 .workday 19, check_28c886dec12c_18 .workday 20, check_28c886dec12c_18 .workday 21, check_28c886dec12c_18 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第四十一条　建设工程开工前，建设单位或者个人应当委托具有相应专业资质的测绘单位对建设工程定位、放线后，向市或者县（市）人民政府城乡规划主管部门申请验线，城乡规划主管部门应当在五个工作日内进行验线。未经验线，不得开工。
工作日数余量 · 「五个工作日内」
-/
def check_28c886dec12c_41 := remaining .workday 5
theorem rule_28c886dec12c_41 (used : Nat) :
    (∃ r : Int, check_28c886dec12c_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_28c886dec12c_41 .workday 4, check_28c886dec12c_41 .workday 5, check_28c886dec12c_41 .workday 6, check_28c886dec12c_41 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第四十九条　建设单位或者个人以欺骗、贿赂等非法手段取得规划许可的，除可能对公共利益造成重大损害而无法撤销的外，城乡规划主管部门应当撤销该项行政许可，处以五万元以上十万元以下的罚款；取得的行政许可属于直接关系公共安全、人身健康、生命财产安全事项的，申请人三年内不得再次申请该建设项目的规划许可；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_28c886dec12c_49 := inBand 5000000 10000000
theorem rule_28c886dec12c_49 (fen : Nat) :
    check_28c886dec12c_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_28c886dec12c_49 4999999, check_28c886dec12c_49 5000000, check_28c886dec12c_49 10000000, check_28c886dec12c_49 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文
第六十二条　生产经营单位的主要负责人违反本条例第十一条规定，未履行安全生产职责的，责令限期改正；逾期未改正的，责令生产经营单位停产停业整顿，处三万元以上五万元以下罚款。
生产经营单位的主要负责人有前款违法行为，导致发生生产安全事故的，给予撤职处分；构成犯罪的，依法追究刑事责任。
生产经营单位的主要负责人依照前款规定受到刑事处罚或者撤职处分的，自刑罚执行完毕或者受撤职处分之日起，五年内不得担任任何生产经营单位的主要负责人；对重大、特别重大生产安全事故负有责任的，终身不得担任本行业生产经营单位的主要负责人。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_0919c8706069_62 := inBand 3000000 5000000
theorem rule_0919c8706069_62 (fen : Nat) :
    check_0919c8706069_62 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0919c8706069_62 2999999, check_0919c8706069_62 3000000, check_0919c8706069_62 5000000, check_0919c8706069_62 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文
第六十四条　违反本条例第十五条规定，生产经营单位未按照规定设置安全生产管理机构或者配备安全生产管理人员的，责令限期改正，可以处三万元以上五万元以下罚款；逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_0919c8706069_64 := inBand 3000000 5000000
theorem rule_0919c8706069_64 (fen : Nat) :
    check_0919c8706069_64 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0919c8706069_64 2999999, check_0919c8706069_64 3000000, check_0919c8706069_64 5000000, check_0919c8706069_64 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文
第六十五条　违反本条例第十七条规定，生产经营单位未按照规定对从业人员、被派遣劳动者、实习学生，以及离岗时间超过六个月重新上岗或者换岗的人员，从事采用新工艺、新技术、新材料或使用新设备的人员进行安全生产教育和培训的，责令限期改正，可以处三万元以上五万元以下罚款；逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_0919c8706069_65 := inBand 3000000 5000000
theorem rule_0919c8706069_65 (fen : Nat) :
    check_0919c8706069_65 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0919c8706069_65 2999999, check_0919c8706069_65 3000000, check_0919c8706069_65 5000000, check_0919c8706069_65 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文
第六十六条　违反本条例第二十条规定，生产经营单位未按照规定对重大危险源及时登记建档、定期检测评估、制定应急预案的，责令限期改正，可以处五万元以上十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处三万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0919c8706069_66 := inBand 5000000 10000000
theorem rule_0919c8706069_66 (fen : Nat) :
    check_0919c8706069_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0919c8706069_66 4999999, check_0919c8706069_66 5000000, check_0919c8706069_66 10000000, check_0919c8706069_66 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文
第六十七条　违反本条例第五十六条第一款规定，生产经营单位未按照规定组织生产安全事故应急救援演练的，责令限期改正，可以处五万元以下罚款；逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0919c8706069_67 := inBand 5000000 10000000
theorem rule_0919c8706069_67 (fen : Nat) :
    check_0919c8706069_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0919c8706069_67 4999999, check_0919c8706069_67 5000000, check_0919c8706069_67 10000000, check_0919c8706069_67 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第三十二条　违反本条例规定，施工单位有下列情形之一的，由住房和城乡建设等部门根据各自职责责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）未制定扬尘污染防治实施方案的；
（二）施工工地未设置硬质围挡，或者未采取地面硬化、覆盖施工、洒水喷淋、冲洗地面和车辆等有效防尘措施的；
（三）工程渣土等建筑垃圾、建筑土方未及时清运，或者未采取遮盖、封闭、洒水等防尘措施的；
（四）拆除工程未采取全封闭施工，或者未采取有效防尘措施的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7cea6337b33b_32 := inBand 1000000 10000000
theorem rule_7cea6337b33b_32 (fen : Nat) :
    check_7cea6337b33b_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7cea6337b33b_32 999999, check_7cea6337b33b_32 1000000, check_7cea6337b33b_32 10000000, check_7cea6337b33b_32 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第三十三条　违反本条例规定，随意堆放或者高空抛撒装饰装修垃圾的，由城市管理部门责令改正，对施工单位处十万元以上一百万元以下罚款，对其他单位处一万元以上十万元以下罚款，没收违法所得；对个人处一百元以上一千元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_7cea6337b33b_33 := inBand 10000000 100000000
theorem rule_7cea6337b33b_33 (fen : Nat) :
    check_7cea6337b33b_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7cea6337b33b_33 9999999, check_7cea6337b33b_33 10000000, check_7cea6337b33b_33 100000000, check_7cea6337b33b_33 100000001) =
    (false, true, true, false) := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第三十四条　违反本条例规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房和城乡建设等部门根据各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7cea6337b33b_34 := inBand 1000000 10000000
theorem rule_7cea6337b33b_34 (fen : Nat) :
    check_7cea6337b33b_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7cea6337b33b_34 999999, check_7cea6337b33b_34 1000000, check_7cea6337b33b_34 10000000, check_7cea6337b33b_34 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第三十五条　违反本条例规定，未按照要求对物料堆放场所采取扬尘污染防治措施的，由生态环境等部门根据各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7cea6337b33b_35 := inBand 1000000 10000000
theorem rule_7cea6337b33b_35 (fen : Nat) :
    check_7cea6337b33b_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7cea6337b33b_35 999999, check_7cea6337b33b_35 1000000, check_7cea6337b33b_35 10000000, check_7cea6337b33b_35 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第三十六条　违反本条例规定，运输工程渣土等建筑垃圾、建筑土方的车辆，未密闭运输或者散落滴漏的，或者未按照规定路线行驶的，由城市管理部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7cea6337b33b_36 := inBand 200000 2000000
theorem rule_7cea6337b33b_36 (fen : Nat) :
    check_7cea6337b33b_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7cea6337b33b_36 199999, check_7cea6337b33b_36 200000, check_7cea6337b33b_36 2000000, check_7cea6337b33b_36 2000001) =
    (false, true, true, false) := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第三十七条　违反本条例规定，施工单位在五级以上大风天气进行建（构）筑物拆除、爆破作业的，由住房和城乡建设、生态环境等部门根据各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7cea6337b33b_37 := inBand 1000000 10000000
theorem rule_7cea6337b33b_37 (fen : Nat) :
    check_7cea6337b33b_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7cea6337b33b_37 999999, check_7cea6337b33b_37 1000000, check_7cea6337b33b_37 10000000, check_7cea6337b33b_37 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第三十九条　违反本条例规定，拒不配合负有扬尘污染防治监督管理职责的部门进行现场检查，或者在检查中弄虚作假的，由相关部门责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7cea6337b33b_39 := inBand 5000000 20000000
theorem rule_7cea6337b33b_39 (fen : Nat) :
    check_7cea6337b33b_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7cea6337b33b_39 4999999, check_7cea6337b33b_39 5000000, check_7cea6337b33b_39 20000000, check_7cea6337b33b_39 20000001) =
    (false, true, true, false) := by decide

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文
第三十五条　公共排水设施维护运营单位由排水主管部门通过招标、委托等方式确定。
公共排水设施维护运营单位应当具备下列条件：
（一）有法人资格；
（二）有与从事排水设施维护运营活动相适应的资金和设备；
（三）有完善的运行管理和安全管理制度；
（四）技术负责人和关键岗位人员经专业培训并考核合格；
（五）有相应的良好业绩和维护运营经验；
（六）法律、法规规定的其他条件。
全部条件 · 「公共排水设施维护运营单位应当具备下列条件：」
-/
def check_3f62efd9da1e_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_3f62efd9da1e_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3f62efd9da1e_35 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_3f62efd9da1e_35, and_assoc]
example : (check_3f62efd9da1e_35 true true true true true true, check_3f62efd9da1e_35 true true true true true false, check_3f62efd9da1e_35 false true true true true true) =
    (true, false, false) := by decide

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文
第四十一条　违反本条例第十六条规定，建设单位未在新建、改建住宅的阳台（平台）设置污水管道的，由排水主管部门责令限期改正；逾期不改正的，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_3f62efd9da1e_41 := inBand 10000000 20000000
theorem rule_3f62efd9da1e_41 (fen : Nat) :
    check_3f62efd9da1e_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_3f62efd9da1e_41 9999999, check_3f62efd9da1e_41 10000000, check_3f62efd9da1e_41 20000000, check_3f62efd9da1e_41 20000001) =
    (false, true, true, false) := by decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文
第四十五条　旅行社等旅游经营者应当依法诚信经营，公平竞争，保障旅游者的合法权益，不得有下列行为：
（一）虚假宣传，欺骗、误导旅游者；
（二）给予或者收受回扣；
（三）诱骗、强迫或者变相强迫旅游者购买商品或者接受服务；
（四）非法使用、披露旅游者个人信息；
（五）法律、法规禁止的其他行为。
禁止行为 · 「旅行社等旅游经营者应当依法诚信经营，公平竞争，保障旅游者的合法权益，不得有下列行为：」
-/
def check_823df23ae0bf_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_823df23ae0bf_45 (x1 x2 x3 x4 x5 : Bool) :
    check_823df23ae0bf_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_823df23ae0bf_45, and_assoc]
example : (check_823df23ae0bf_45 false false false false false, check_823df23ae0bf_45 false false false false true, check_823df23ae0bf_45 true false false false false) =
    (false, true, true) := by decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文
第四十六条　旅游者在旅游活动中应当遵守社会公共秩序和社会公德，尊重当地的风俗习惯、文化传统和宗教信仰，爱护旅游资源，保护生态环境，遵守文明旅游行为规范，不得有下列行为：
（一）扰乱公共汽车、火车、船舶、航空器或者其他公共交通工具上的秩序；
（二）破坏公共环境卫生、公共设施；
（三）违反旅游地社会风俗、民族生活习惯；
（四）刻划、涂污或者以其他方式损坏景物；
（五）严重扰乱旅游秩序的其他行为。
禁止行为 · 「旅游者在旅游活动中应当遵守社会公共秩序和社会公德，尊重当地的风俗习惯、文化传统和宗教信仰，爱护旅游资源，保护生态环境，遵守文明旅游行为规范，不得有下列行为：」
-/
def check_823df23ae0bf_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_823df23ae0bf_46 (x1 x2 x3 x4 x5 : Bool) :
    check_823df23ae0bf_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_823df23ae0bf_46, and_assoc]
example : (check_823df23ae0bf_46 false false false false false, check_823df23ae0bf_46 false false false false true, check_823df23ae0bf_46 true false false false false) =
    (false, true, true) := by decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文
第四十七条　市、县（市、区）人民政府应当建立旅游投诉统一受理制度。
旅游主管部门应当确定专门机构受理旅游投诉，属于本部门处理的，应当在三十个工作日内作出处理决定；属于其他部门处理的，应当在五个工作日内转交有关部门处理，并告知投诉者。
工作日数余量 · 「三十个工作日内」
-/
def check_823df23ae0bf_47 := remaining .workday 30
theorem rule_823df23ae0bf_47 (used : Nat) :
    (∃ r : Int, check_823df23ae0bf_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_823df23ae0bf_47 .workday 29, check_823df23ae0bf_47 .workday 30, check_823df23ae0bf_47 .workday 31, check_823df23ae0bf_47 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文
第五十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_2b8fd40a3316_57 := reached 20250301
theorem rule_2b8fd40a3316_57 (d : Nat) (h : check_2b8fd40a3316_57 d) (later : Nat) (le : d ≤ later) :
    check_2b8fd40a3316_57 later := reached_later h le
example : ¬ check_2b8fd40a3316_57 20250228 ∧ check_2b8fd40a3316_57 20250301 := by
  unfold check_2b8fd40a3316_57 reached
  decide

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文
第四十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_a50627bafb6b_46 := reached 20250101
theorem rule_a50627bafb6b_46 (d : Nat) (h : check_a50627bafb6b_46 d) (later : Nat) (le : d ≤ later) :
    check_a50627bafb6b_46 later := reached_later h le
example : ¬ check_a50627bafb6b_46 20241231 ∧ check_a50627bafb6b_46 20250101 := by
  unfold check_a50627bafb6b_46 reached
  decide

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文
第十九条　地下商业场所应当结合场所特点建立完善消防安全管理制度。实行承包、租赁或者委托经营、管理的，地下商业场所的产权人应当提供符合消防安全要求的建筑物、场所；当事人在订立承包、租赁、委托管理等合同时，应当明确各方消防安全责任。
单位和个人在地下商业场所内不得有下列行为：
（一）擅自改变地下商业场所防火防烟分区；
（二）停用和改变防火分隔设施以及消防设施；
（三）违反国家工程建设消防技术标准使用易燃、可燃装修装饰材料；
（四）使用瓶装燃气。
禁止行为 · 「单位和个人在地下商业场所内不得有下列行为：」
-/
def check_95551916b0be_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_95551916b0be_19 (x1 x2 x3 x4 : Bool) :
    check_95551916b0be_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_95551916b0be_19, and_assoc]
example : (check_95551916b0be_19 false false false false, check_95551916b0be_19 false false false true, check_95551916b0be_19 true false false false) =
    (false, true, true) := by decide

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文
第四十三条　物业服务人违反本条例第七条第一款规定，有下列情形之一的，由消防救援部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款：
（一）未落实疏散通道、安全出口、消防车通道和共用消防设施、器材维护管理责任的；
（二）未制定消防安全制度的；
（三）未定期对共用部位开展防火巡查、检查的；
（四）未制定灭火和应急疏散预案的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_95551916b0be_43 := inBand 200000 2000000
theorem rule_95551916b0be_43 (fen : Nat) :
    check_95551916b0be_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_95551916b0be_43 199999, check_95551916b0be_43 200000, check_95551916b0be_43 2000000, check_95551916b0be_43 2000001) =
    (false, true, true, false) := by decide

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文
第四十四条　违反本条例第八条规定，消防技术服务机构未制定管理制度和服务质量规范或者未通过消防技术服务信息管理系统真实、准确、完整记录服务情况的，由消防救援部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_95551916b0be_44 := inBand 200000 1000000
theorem rule_95551916b0be_44 (fen : Nat) :
    check_95551916b0be_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_95551916b0be_44 199999, check_95551916b0be_44 200000, check_95551916b0be_44 1000000, check_95551916b0be_44 1000001) =
    (false, true, true, false) := by decide

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文
第四十五条　违反本条例第十七条第一款规定，火灾高危单位未委托具备从业条件的消防技术服务机构每年开展消防安全评估的，由消防救援部门责令限期改正；逾期不改正的，处两千元以上一万元以下罚款。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def check_95551916b0be_45 := inBand 200000 1000000
theorem rule_95551916b0be_45 (fen : Nat) :
    check_95551916b0be_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_95551916b0be_45 199999, check_95551916b0be_45 200000, check_95551916b0be_45 1000000, check_95551916b0be_45 1000001) =
    (false, true, true, false) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第十七条　符合设立业主大会条件的，物业所在地的街道办事处（镇人民政府）应当在收到建设单位或者十人以上的业主公开联名提出筹备业主大会书面申请后六十日内，组织设立首次业主大会筹备组。物业管理区域内首批业主入住超过两年，且具备设立业主大会条件的住宅小区，建设单位和业主均未提出筹备业主大会书面申请的，物业所在地的居（村）民委员会应当主动征求建设单位和业主的意见；建设单位或者十人以上的业主同意公开提出申请的，居（村）民委员会应当予以书面记录并由建设单位或者业主签章确认，提交物业所在地的街道办事处（镇人民政府）。
物业管理区域内已交付的专有部分面积超过建筑物总面积百分之五十时，建设单位应当按照《江苏省物业管理条例》的规定，向物业所在地的街道办事处（镇人民政府）报送筹备首次业主大会会议所需的文件资料。建设单位未按规定报送筹备首次业主大会会议所需的文件资料的，街道办事处（镇人民政府）应当责令其限期改正。与建设单位联系有困难，或者建设单位逾期未改正的，物业管理、自然资源和规划等行政主管部门以及提供前期物业服务的物业服务人，应当对街道办事处（镇人民政府）查询相关文件资料依法予以协助。
日数余量 · 「六十日内」
-/
def check_f185a5f37f86_17 := remaining .day 60
theorem rule_f185a5f37f86_17 (used : Nat) :
    (∃ r : Int, check_f185a5f37f86_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f185a5f37f86_17 .day 59, check_f185a5f37f86_17 .day 60, check_f185a5f37f86_17 .day 61, check_f185a5f37f86_17 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第二十七条　有下列情形之一的，业主委员会应当在三十日内组织召开业主大会临时会议：
（一）经专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上业主书面提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主委员会成员人数不足总数的二分之一的；
（四）法律、法规、业主大会议事规则或者管理规约规定的其他情形。
按照前款第一项规定召开业主大会临时会议的，业主委员会应当核实提议业主的身份和所占比例。
日数余量 · 「三十日内」
-/
def check_f185a5f37f86_27 := remaining .day 30
theorem rule_f185a5f37f86_27 (used : Nat) :
    (∃ r : Int, check_f185a5f37f86_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f185a5f37f86_27 .day 29, check_f185a5f37f86_27 .day 30, check_f185a5f37f86_27 .day 31, check_f185a5f37f86_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第四十三条　物业服务人不得有下列行为：
（一）未经业主大会同意，擅自提高物业服务收费标准；
（二）擅自改变物业服务用房和物业共用部位、共用设施设备的用途；
（三）擅自占用、挖掘物业管理区域内道路或者场地，损害业主共同利益；
（四）擅自处分属于业主的物业共用部位、共用设施设备的所有权或者使用权；
（五）采取停止供电、供水、供热、供燃气、限制通行、限制使用电梯等损害业主合法权益的方式催交物业费；
（六）挪用、侵占住宅专项维修资金、公共收益等业主共有财产；
（七）非法采集、使用或者出售、泄露业主、物业使用人信息；
（八）强制业主、物业使用人通过指纹、人脸识别等生物信息方式使用共用设施设备；
（九）物业服务合同终止时，拒不退出物业管理区域或者不按照规定移交物业服务用房和有关财物、资料；
（十）其他违反法律、法规规定的行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_f185a5f37f86_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f185a5f37f86_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f185a5f37f86_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f185a5f37f86_43, and_assoc]
example : (check_f185a5f37f86_43 false false false false false false false false false false, check_f185a5f37f86_43 false false false false false false false false false true, check_f185a5f37f86_43 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第五十七条　违反本条例第四十一条第一款第一项、第二项、第三项、第四项、第五项、第六项、第九项、第十项、第十一项、第十二项、第十四项规定，未公示相关信息或者公示虚假信息的，由物业所在地的县（市、区）物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
违反本条例第四十一条第一款第七项规定，未公示相关信息或者公示虚假信息的，由物业所在地的县（市、区）物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
违反本条例第四十一条第一款第八项、第十三项规定，未公示相关信息或者公示虚假信息的，由物业所在地的县（市、区）市场监督管理行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f185a5f37f86_57 := inBand 1000000 10000000
theorem rule_f185a5f37f86_57 (fen : Nat) :
    check_f185a5f37f86_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f185a5f37f86_57 999999, check_f185a5f37f86_57 1000000, check_f185a5f37f86_57 10000000, check_f185a5f37f86_57 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第五十九条　违反本条例第四十七条第一款规定，物业服务人未对其管理的公共收益单独建账、独立核算的，由物业所在地的县（市、区）物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_f185a5f37f86_59 := inBand 1000000 3000000
theorem rule_f185a5f37f86_59 (fen : Nat) :
    check_f185a5f37f86_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f185a5f37f86_59 999999, check_f185a5f37f86_59 1000000, check_f185a5f37f86_59 3000000, check_f185a5f37f86_59 3000001) =
    (false, true, true, false) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第六十一条　违反本条例第四十九条第二款规定，物业服务人对物业管理区域内的违法行为未及时劝阻、制止，或者未及时报告有关主管部门的，由物业所在地的县（市、区）物业管理行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_f185a5f37f86_61 := inBand 100000 500000
theorem rule_f185a5f37f86_61 (fen : Nat) :
    check_f185a5f37f86_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f185a5f37f86_61 99999, check_f185a5f37f86_61 100000, check_f185a5f37f86_61 500000, check_f185a5f37f86_61 500001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第十七条　电梯安装、重大修理或者改造完成并经验收合格后三十日内，电梯施工单位将钥匙、相关技术资料和文件等移交给电梯使用单位，即为交付使用。电梯施工单位应当在交付使用前采取措施防止电梯被擅自使用。
电梯使用单位应当将施工单位移交的相关技术资料和文件存入安全技术档案，并妥善保管。
日数余量 · 「三十日内」
-/
def check_47ce0af61449_17 := remaining .day 30
theorem rule_47ce0af61449_17 (used : Nat) :
    (∃ r : Int, check_47ce0af61449_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_47ce0af61449_17 .day 29, check_47ce0af61449_17 .day 30, check_47ce0af61449_17 .day 31, check_47ce0af61449_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第二十二条　住宅电梯使用单位为物业服务企业的，应当遵守下列规定：
（一）在物业服务合同中约定住宅电梯安全使用管理方面的权利和义务。
（二）自住宅电梯维护保养合同签订之日起十日内，在物业管理区域显著位置公示维护保养单位的名称、资质、联系方式、应急处置措施等信息。
（三）在物业管理区域显著位置及时公开电梯安全管理的相关记录。
（四）物业服务企业不再作为物业管理区域住宅电梯使用单位时，应当按照规定向变更后的使用单位移交完整的电梯安全技术档案等相关资料，并配合做好变更登记。
（五）新建住宅安装电梯的，物业服务企业在承接物业时，应当与建设单位共同对电梯进行承接查验；既有住宅加装电梯的，物业服务企业应当与电梯所有权人共同对电梯进行承接查验，并纳入物业管理范围。
（六）电梯发生故障或者经检查存在事故隐患影响正常使用的，物业服务企业应当及时向业主委员会或者电梯所有权人报告；尚未成立业主委员会的，应当向所在地的特种设备安全监督管理部门报告。
日数余量 · 「自住宅电梯维护保养合同签订之日起十日内」
-/
def check_47ce0af61449_22 := remaining .day 10
theorem rule_47ce0af61449_22 (used : Nat) :
    (∃ r : Int, check_47ce0af61449_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_47ce0af61449_22 .day 9, check_47ce0af61449_22 .day 10, check_47ce0af61449_22 .day 11, check_47ce0af61449_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第二十七条　住宅电梯发生故障或者存在事故隐患，需要修理、改造的，可以依法申请使用住宅专项维修资金。业主大会或者业主委员会提出资金使用申请，住房和城乡建设部门应当自受理申请之日起五个工作日内完成复核并告知申请人。
未建立住宅专项维修资金或者住宅专项维修资金余额不足的，由电梯所有权人承担相关费用，政府可以给予补贴。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_47ce0af61449_27 := remaining .workday 5
theorem rule_47ce0af61449_27 (used : Nat) :
    (∃ r : Int, check_47ce0af61449_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_47ce0af61449_27 .workday 4, check_47ce0af61449_27 .workday 5, check_47ce0af61449_27 .workday 6, check_47ce0af61449_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第二十八条　电梯维护保养单位在本市首次开展维护保养业务前，应当将单位名称、负责人、资质、住所、作业人员、应急救援电话等信息书面告知市特种设备安全监督管理部门；相关信息发生变更的，应当自变更之日起十日内告知市特种设备安全监督管理部门。
在本市从事电梯维护保养业务的维护保养单位，应当在本市设置固定办公场所、配备具有相应资格的作业人员。
日数余量 · 「自变更之日起十日内」
-/
def check_47ce0af61449_28 := remaining .day 10
theorem rule_47ce0af61449_28 (used : Nat) :
    (∃ r : Int, check_47ce0af61449_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_47ce0af61449_28 .day 9, check_47ce0af61449_28 .day 10, check_47ce0af61449_28 .day 11, check_47ce0af61449_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第三十三条　电梯存在严重事故隐患，无修理、改造价值，或者达到安全技术规范和标准确定的报废条件的，电梯使用单位应当及时予以报废，并在报废后三十日内，向原登记机关办理注销手续。
报废电梯不得转让、销售或者再使用。
日数余量 · 「三十日内」
-/
def check_47ce0af61449_33 := remaining .day 30
theorem rule_47ce0af61449_33 (used : Nat) :
    (∃ r : Int, check_47ce0af61449_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_47ce0af61449_33 .day 29, check_47ce0af61449_33 .day 30, check_47ce0af61449_33 .day 31, check_47ce0af61449_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第三十六条　电梯检验、检测机构应当在接到检验、检测申请后十个工作日内完成检验、检测，当事人另有约定的除外。电梯检验、检测机构应当在检验、检测完成后的十个工作日内出具检验报告；对检验合格的电梯，同时发放检验合格标识。
电梯经检验、检测不符合安全技术规范要求的，检验、检测机构应当出具检验、检测意见通知书，提出整改项目和整改期限；逾期未整改的，自整改期限届满之日起七个工作日内出具检验、检测不合格报告，并书面报告特种设备安全监督管理部门。
电梯检验、检测机构应当在检验、检测报告完成后五个工作日内，将相关信息录入特种设备安全智慧服务平台，并保证检验、检测数据真实有效。
工作日数余量 · 「自整改期限届满之日起七个工作日内」
-/
def check_47ce0af61449_36 := remaining .workday 7
theorem rule_47ce0af61449_36 (used : Nat) :
    (∃ r : Int, check_47ce0af61449_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_47ce0af61449_36 .workday 6, check_47ce0af61449_36 .workday 7, check_47ce0af61449_36 .workday 8, check_47ce0af61449_36 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第三十八条　有下列情形之一的，电梯使用单位应当委托电梯检验、检测机构进行安全风险评估，并根据评估结论确定继续使用电梯或者对电梯进行修理、改造：
（一）曾遭受水灾、火灾、雷击、地震等灾害影响电梯安全运行的；
（二）主要零部件达到设计使用年限或者次数的；
（三）运行故障率高，影响安全使用的；
（四）使用年限超过十五年的；
（五）其他需要安全风险评价的情形。
电梯经安全风险评估后，电梯使用单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置，公示时间不少于五日。
受委托的电梯检验、检测机构应当在安全风险评估完成后五个工作日内，向特种设备安全监督管理部门报送安全风险评估报告，并将安全风险评估报告保存至少五年。
工作日数余量 · 「五个工作日内」
-/
def check_47ce0af61449_38 := remaining .workday 5
theorem rule_47ce0af61449_38 (used : Nat) :
    (∃ r : Int, check_47ce0af61449_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_47ce0af61449_38 .workday 4, check_47ce0af61449_38 .workday 5, check_47ce0af61449_38 .workday 6, check_47ce0af61449_38 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十条　违反本条例第十一条第一款第三项规定，未组织现场查验或者在查验不合格的情况下安装电梯的，由住房和城乡建设部门责令停止违法行为，限期改正；逾期不改正的，处二万元以上十万元以下罚款。
违反本条例第十一条第一款第五项规定，新安装的电梯未实现电梯井道和轿厢通信信号有效覆盖的，由特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
违反本条例第十一条第二款规定，未采取减少振动、降低噪声的措施，不符合民用建筑隔声设计相关标准要求的，由住房和城乡建设部门责令限期改正，处五千元以上五万元以下罚款；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_47ce0af61449_50 := inBand 2000000 10000000
theorem rule_47ce0af61449_50 (fen : Nat) :
    check_47ce0af61449_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_47ce0af61449_50 1999999, check_47ce0af61449_50 2000000, check_47ce0af61449_50 10000000, check_47ce0af61449_50 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十一条　违反本条例第十五条规定，建设单位未在电梯机房内安装空气调节器的，由特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_47ce0af61449_51 := inBand 1000000 5000000
theorem rule_47ce0af61449_51 (fen : Nat) :
    check_47ce0af61449_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_47ce0af61449_51 999999, check_47ce0af61449_51 1000000, check_47ce0af61449_51 5000000, check_47ce0af61449_51 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十二条　违反本条例第十八条规定，电梯生产单位未明确电梯的主要部件和安全保护装置质量保证期限，或者未对在质量保证期限内存在质量问题的免费修理、更换的，由特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_47ce0af61449_52 := inBand 1000000 5000000
theorem rule_47ce0af61449_52 (fen : Nat) :
    check_47ce0af61449_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_47ce0af61449_52 999999, check_47ce0af61449_52 1000000, check_47ce0af61449_52 5000000, check_47ce0af61449_52 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十三条　违反本条例第二十一条第四项规定，电梯使用单位未委托具有相应资质的单位按照规定时限对电梯进行维护保养和现场监督的，由特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
违反本条例第二十一条第五项规定，电梯使用单位未能保持电梯运行监测装置和紧急报警装置正常使用的，或者未保持电梯应急救援通道畅通的，由特种设备安全监督管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_47ce0af61449_53 := inBand 1000000 5000000
theorem rule_47ce0af61449_53 (fen : Nat) :
    check_47ce0af61449_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_47ce0af61449_53 999999, check_47ce0af61449_53 1000000, check_47ce0af61449_53 5000000, check_47ce0af61449_53 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十五条　违反本条例第二十八条规定，电梯维护保养单位未按照规定报告相关信息的，由特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_47ce0af61449_55 := inBand 1000000 5000000
theorem rule_47ce0af61449_55 (fen : Nat) :
    check_47ce0af61449_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_47ce0af61449_55 999999, check_47ce0af61449_55 1000000, check_47ce0af61449_55 5000000, check_47ce0af61449_55 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十六条　违反本条例第二十九条规定，擅自转包、分包维护保养业务的，由特种设备安全监督管理部门责令改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_47ce0af61449_56 := inBand 2000000 10000000
theorem rule_47ce0af61449_56 (fen : Nat) :
    check_47ce0af61449_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_47ce0af61449_56 1999999, check_47ce0af61449_56 2000000, check_47ce0af61449_56 10000000, check_47ce0af61449_56 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十七条　违反本条例第三十一条第一项规定，使用不具有相应资格的维护保养作业人员的，由特种设备安全监督管理部门责令限期改正；逾期不改正的，责令停业整顿，处一万元以上五万元以下的罚款。
违反本条例第三十一条第五项、第六项、第七项规定，电梯维护保养单位未按照规定履行相应维护保养义务的，由特种设备安全监督管理部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_47ce0af61449_57 := inBand 1000000 5000000
theorem rule_47ce0af61449_57 (fen : Nat) :
    check_47ce0af61449_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_47ce0af61449_57 999999, check_47ce0af61449_57 1000000, check_47ce0af61449_57 5000000, check_47ce0af61449_57 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十八条　违反本条例第三十六条规定，电梯检验、检测机构未按期完成检验、检测工作，未按期出具检验、检测报告，或者未按照规定将检验、检测相关信息录入特种设备安全智慧服务平台的，由特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_47ce0af61449_58 := inBand 1000000 5000000
theorem rule_47ce0af61449_58 (fen : Nat) :
    check_47ce0af61449_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_47ce0af61449_58 999999, check_47ce0af61449_58 1000000, check_47ce0af61449_58 5000000, check_47ce0af61449_58 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第五十九条　违反本条例第三十七条规定，电梯检验、检测机构未按照规定通知电梯使用单位停止使用的，由特种设备安全监督管理部门责令改正，处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款；情节严重的，吊销机构资质和有关人员的资格。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_47ce0af61449_59 := inBand 5000000 20000000
theorem rule_47ce0af61449_59 (fen : Nat) :
    check_47ce0af61449_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_47ce0af61449_59 4999999, check_47ce0af61449_59 5000000, check_47ce0af61449_59 20000000, check_47ce0af61449_59 20000001) =
    (false, true, true, false) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第六十一条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_47ce0af61449_61 := reached 20240201
theorem rule_47ce0af61449_61 (d : Nat) (h : check_47ce0af61449_61 d) (later : Nat) (le : d ≤ later) :
    check_47ce0af61449_61 later := reached_later h le
example : ¬ check_47ce0af61449_61 20240131 ∧ check_47ce0af61449_61 20240201 := by
  unfold check_47ce0af61449_61 reached
  decide

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文
第三十四条　违反本条例规定，未对畜禽养殖废弃物进行无害化处理或者综合利用的，由生态环境部门责令改正，可以对畜禽养殖场（小区）处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。对畜禽养殖户，可以处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_7429da386683_34 := inBand 10000 100000
theorem rule_7429da386683_34 (fen : Nat) :
    check_7429da386683_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7429da386683_34 9999, check_7429da386683_34 10000, check_7429da386683_34 100000, check_7429da386683_34 100001) =
    (false, true, true, false) := by decide

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文
第三十六条　违反本条例规定，对染疫畜禽以及染疫畜禽粪污、尸体等废弃物未按照规定处理的，由农业农村部门责令限期处理；逾期不处理的，由农业农村部门委托有关单位代为处理，所需费用由违法行为人承担，处五千元以上五万元以下罚款。
造成环境污染或者生态破坏的，依照生态环境保护有关法律、法规进行处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7429da386683_36 := inBand 500000 5000000
theorem rule_7429da386683_36 (fen : Nat) :
    check_7429da386683_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7429da386683_36 499999, check_7429da386683_36 500000, check_7429da386683_36 5000000, check_7429da386683_36 5000001) =
    (false, true, true, false) := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文
第十二条　县（市、区）人民政府应当在革命遗址和纪念设施保护名录公布之日起九十日内，完成对已公布的革命遗址和纪念设施保护标志的设置。保护标志的样式由市人民政府文物主管部门统一制定。
任何组织和个人不得擅自设置、移动或者涂改、损毁保护标志。
日数余量 · 「九十日内」
-/
def check_5af94f86c7f5_12 := remaining .day 90
theorem rule_5af94f86c7f5_12 (used : Nat) :
    (∃ r : Int, check_5af94f86c7f5_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_5af94f86c7f5_12 .day 89, check_5af94f86c7f5_12 .day 90, check_5af94f86c7f5_12 .day 91, check_5af94f86c7f5_12 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文
第三十七条　违反本条例第二十条规定，擅自在革命遗址和纪念设施的保护范围内进行工程建设或者爆破、钻探、挖掘等作业的，由文物主管部门或者烈士褒扬主管部门责令改正；上述行为对核定公布为文物保护单位的革命遗址和纪念设施造成严重后果的，由文物主管部门处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_5af94f86c7f5_37 := inBand 5000000 50000000
theorem rule_5af94f86c7f5_37 (fen : Nat) :
    check_5af94f86c7f5_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5af94f86c7f5_37 4999999, check_5af94f86c7f5_37 5000000, check_5af94f86c7f5_37 50000000, check_5af94f86c7f5_37 50000001) =
    (false, true, true, false) := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文
第三十八条　违反本条例第二十一条规定，在建设控制地带内进行工程建设，工程设计方案未经文物主管部门或者烈士褒扬主管部门同意、报城乡规划主管部门批准的，由文物主管部门或者烈士褒扬主管部门责令改正；上述行为对核定公布为文物保护单位的革命遗址和纪念设施造成严重后果的，由文物主管部门处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_5af94f86c7f5_38 := inBand 5000000 50000000
theorem rule_5af94f86c7f5_38 (fen : Nat) :
    check_5af94f86c7f5_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5af94f86c7f5_38 4999999, check_5af94f86c7f5_38 5000000, check_5af94f86c7f5_38 50000000, check_5af94f86c7f5_38 50000001) =
    (false, true, true, false) := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文
第三十九条　违反本条例第二十九条规定，施工单位未取得文物保护工程资质证书，擅自从事修缮的，由文物主管部门责令改正；逾期不改正，或者造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_5af94f86c7f5_39 := inBand 5000000 50000000
theorem rule_5af94f86c7f5_39 (fen : Nat) :
    check_5af94f86c7f5_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5af94f86c7f5_39 4999999, check_5af94f86c7f5_39 5000000, check_5af94f86c7f5_39 50000000, check_5af94f86c7f5_39 50000001) =
    (false, true, true, false) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第四十一条　任何单位或者个人不得有下列行为：
（一）未经供水单位同意，擅自从城乡公共供水管网直接取水；
（二）擅自开启消火栓和消防防险装置取水；
（三）绕过计量水表取水；
（四）伪造或者擅自拆除供水设施封印；
（五）私装、改装、毁坏、擅自拆除计量水表或者干扰计量水表正常计量。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_10e8fa9cbdc0_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_10e8fa9cbdc0_41 (x1 x2 x3 x4 x5 : Bool) :
    check_10e8fa9cbdc0_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_10e8fa9cbdc0_41, and_assoc]
example : (check_10e8fa9cbdc0_41 false false false false false, check_10e8fa9cbdc0_41 false false false false true, check_10e8fa9cbdc0_41 true false false false false) =
    (false, true, true) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第四十三条　违反本条例规定，供水单位供水水质不符合国家生活饮用水卫生标准的，由供水主管部门责令改正，并处以二万元以上二十万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_10e8fa9cbdc0_43 := inBand 2000000 20000000
theorem rule_10e8fa9cbdc0_43 (fen : Nat) :
    check_10e8fa9cbdc0_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_10e8fa9cbdc0_43 1999999, check_10e8fa9cbdc0_43 2000000, check_10e8fa9cbdc0_43 20000000, check_10e8fa9cbdc0_43 20000001) =
    (false, true, true, false) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第四十四条　违反本条例规定，供水单位有下列行为之一的，由供水主管部门责令改正，并可以处以三万元以上十万元以下罚款：
（一）在正常供水情况下，供水水压达不到国家规定标准的；
（二）未按照规定维修供水设施或者未及时抢修发生故障的供水设施的；
（三）未按照规定对供水设施进行清洗、消毒的；
（四）擅自停止供水或者停止供水未及时通知用户的；
（五）未按照规定开展水质检测的。
任一情形 · 「违反本条例规定，供水单位有下列行为之一的，由供水主管部门责令改正，并可以处以三万元以上十万元以下罚款：」
-/
def check_10e8fa9cbdc0_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_10e8fa9cbdc0_44 (x1 x2 x3 x4 x5 : Bool) :
    check_10e8fa9cbdc0_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_10e8fa9cbdc0_44, and_assoc]
example : (check_10e8fa9cbdc0_44 false false false false false, check_10e8fa9cbdc0_44 false false false false true, check_10e8fa9cbdc0_44 true false false false false) =
    (false, true, true) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第四十六条　违反本条例规定，在饮用水供水设施保护范围内，擅自建造建（构）筑物、埋设线杆或者从事挖坑取土、栽植树木等危害供水设施安全的活动的，由供水主管部门责令改正，并处以一千元以上五千元以下罚款；造成损失的，赔偿损失。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_10e8fa9cbdc0_46 := inBand 100000 500000
theorem rule_10e8fa9cbdc0_46 (fen : Nat) :
    check_10e8fa9cbdc0_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_10e8fa9cbdc0_46 99999, check_10e8fa9cbdc0_46 100000, check_10e8fa9cbdc0_46 500000, check_10e8fa9cbdc0_46 500001) =
    (false, true, true, false) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第四十八条　违反本条例规定，擅自改装、迁移、拆除公共饮用水供水设施的，由供水主管部门责令改正，有违法所得的没收违法所得，并处以三千元以上三万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_10e8fa9cbdc0_48 := inBand 300000 3000000
theorem rule_10e8fa9cbdc0_48 (fen : Nat) :
    check_10e8fa9cbdc0_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_10e8fa9cbdc0_48 299999, check_10e8fa9cbdc0_48 300000, check_10e8fa9cbdc0_48 3000000, check_10e8fa9cbdc0_48 3000001) =
    (false, true, true, false) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第四十九条　违反本条例规定，供水单位使用不符合国家有关标准的净水剂、消毒剂等材料的，由供水主管部门责令改正，并可以处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_10e8fa9cbdc0_49 := inBand 500000 3000000
theorem rule_10e8fa9cbdc0_49 (fen : Nat) :
    check_10e8fa9cbdc0_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_10e8fa9cbdc0_49 499999, check_10e8fa9cbdc0_49 500000, check_10e8fa9cbdc0_49 3000000, check_10e8fa9cbdc0_49 3000001) =
    (false, true, true, false) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第五十条　违反本条例规定，阻挠供水设施抢修作业的，由供水主管部门责令改正，并对单位处以三千元以上一万元以下罚款，对个人处以五百元以上三千元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_10e8fa9cbdc0_50 := inBand 300000 1000000
theorem rule_10e8fa9cbdc0_50 (fen : Nat) :
    check_10e8fa9cbdc0_50 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_10e8fa9cbdc0_50 299999, check_10e8fa9cbdc0_50 300000, check_10e8fa9cbdc0_50 1000000, check_10e8fa9cbdc0_50 1000001) =
    (false, true, true, false) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第五十一条　违反本条例规定，有下列行为之一的，由供水主管部门责令改正，并对单位处以三千元以上二万元以下罚款，对个人处以二百元以上一千元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任：
（一）未经供水单位同意，擅自从城乡公共供水管网直接取水；
（二）擅自开启消火栓和消防防险装置取水；
（三）绕过计量水表取水；
（四）伪造或者擅自拆除供水设施封印；
（五）私装、改装、毁坏、擅自拆除计量水表或者干扰计量水表正常计量。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_10e8fa9cbdc0_51 := inBand 300000 2000000
theorem rule_10e8fa9cbdc0_51 (fen : Nat) :
    check_10e8fa9cbdc0_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_10e8fa9cbdc0_51 299999, check_10e8fa9cbdc0_51 300000, check_10e8fa9cbdc0_51 2000000, check_10e8fa9cbdc0_51 2000001) =
    (false, true, true, false) := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文
第三十九条　违反本条例第十八条规定，实施破坏黄海湿地及其生态功能的行为，其他法律、法规已经规定处罚的，由有关部门依法予以处罚；其他法律、法规未规定处罚的，由有关部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处二千元以上五万元以下罚款；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_621d53efe274_39 := inBand 200000 5000000
theorem rule_621d53efe274_39 (fen : Nat) :
    check_621d53efe274_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_621d53efe274_39 199999, check_621d53efe274_39 200000, check_621d53efe274_39 5000000, check_621d53efe274_39 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
