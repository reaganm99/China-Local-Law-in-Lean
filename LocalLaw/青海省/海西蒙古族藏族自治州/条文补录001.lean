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

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文
第五十七条　自治州人民代表大会及其常务委员会通过并报经省人民代表大会常务委员会批准后的自治条例、单行条例、地方性法规，由自治州人民代表大会常务委员会发布公告予以公布。
自治条例、单行条例、地方性法规及其修改、废止决定公布后，其文本以及草案的说明、审议结果报告等，应当及时在《海西人大》《柴达木日报》和海西广播电视台等新闻媒体刊载或者播出。新闻媒体收到自治条例、单行条例、地方性法规的正式文本后，应当于十五日内刊载或者播出。
日数余量 · 「十五日内」
-/
def check_8d757626c2e2_57 := remaining .day 15
theorem rule_8d757626c2e2_57 (used : Nat) :
    (∃ r : Int, check_8d757626c2e2_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d757626c2e2_57 .day 14, check_8d757626c2e2_57 .day 15, check_8d757626c2e2_57 .day 16, check_8d757626c2e2_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文
第二十九条　拦河蓄水、引水、水力发电等水利水电工程未设置永久性生态基流泄放设施，不能保障河道生态基流的，由州、市（县）人民政府水行政主管部门责令限期整改，处一万元以上三万元以下罚款；逾期未整改的，处三万元以上五万元以下罚款，并吊销取水许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0c97cf09bbbb_29 := inBand 1000000 3000000
theorem rule_0c97cf09bbbb_29 (fen : Nat) :
    check_0c97cf09bbbb_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0c97cf09bbbb_29 999999, check_0c97cf09bbbb_29 1000000, check_0c97cf09bbbb_29 3000000, check_0c97cf09bbbb_29 3000001) =
    (false, true, true, false) := by decide

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文
第三十一条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_0c97cf09bbbb_31 := reached 20190701
theorem rule_0c97cf09bbbb_31 (d : Nat) (h : check_0c97cf09bbbb_31 d) (later : Nat) (le : d ≤ later) :
    check_0c97cf09bbbb_31 later := reached_later h le
example : ¬ check_0c97cf09bbbb_31 20190630 ∧ check_0c97cf09bbbb_31 20190701 := by
  unfold check_0c97cf09bbbb_31 reached
  decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文
第二十三条　违反本条例第八条规定，未依法履行消防安全职责，致使消防设施、器材或者消防安全标志的配置、设置不符合国家标准、行业标准，或者未保持完好有效的，由消防救援机构责令限期改正，逾期不改正的，处一百元以上五百元以下罚款；对拒不整改且可能危及公共安全的，消防救援机构应当通报物业服务企业或村（社）协助开展管控工作；必要时，可联合公安机关依法查封危险部位，及时消除火灾隐患。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_edf68f6de4a6_23 := inBand 10000 50000
theorem rule_edf68f6de4a6_23 (fen : Nat) :
    check_edf68f6de4a6_23 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_edf68f6de4a6_23 9999, check_edf68f6de4a6_23 10000, check_edf68f6de4a6_23 50000, check_edf68f6de4a6_23 50001) =
    (false, true, true, false) := by decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文
第二十四条　违反本条例第二十条第一款规定的，由消防救援机构或者受委托的组织责令停止违法行为，处以警告或者一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_edf68f6de4a6_24 := inBand 10000 50000
theorem rule_edf68f6de4a6_24 (fen : Nat) :
    check_edf68f6de4a6_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_edf68f6de4a6_24 9999, check_edf68f6de4a6_24 10000, check_edf68f6de4a6_24 50000, check_edf68f6de4a6_24 50001) =
    (false, true, true, false) := by decide

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文
第四十七条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_4c63a627c2ee_47 := reached 20231001
theorem rule_4c63a627c2ee_47 (d : Nat) (h : check_4c63a627c2ee_47 d) (later : Nat) (le : d ≤ later) :
    check_4c63a627c2ee_47 later := reached_later h le
example : ¬ check_4c63a627c2ee_47 20230930 ∧ check_4c63a627c2ee_47 20231001 := by
  unfold check_4c63a627c2ee_47 reached
  decide

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文
第二十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_23e49bfa13ee_21 := reached 20250101
theorem rule_23e49bfa13ee_21 (d : Nat) (h : check_23e49bfa13ee_21 d) (later : Nat) (le : d ≤ later) :
    check_23e49bfa13ee_21 later := reached_later h le
example : ¬ check_23e49bfa13ee_21 20241231 ∧ check_23e49bfa13ee_21 20250101 := by
  unfold check_23e49bfa13ee_21 reached
  decide

end LocalLaw.Supplement
