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

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文
第二十六条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_35e5170346a1_26 := reached 20260501
theorem rule_35e5170346a1_26 (d : Nat) (h : check_35e5170346a1_26 d) (later : Nat) (le : d ≤ later) :
    check_35e5170346a1_26 later := reached_later h le
example : ¬ check_35e5170346a1_26 20260430 ∧ check_35e5170346a1_26 20260501 := by
  unfold check_35e5170346a1_26 reached
  decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第二十五条　禁止下列影响村容村貌的行为：
（一）在公共场所、村庄街道随处便溺、乱扔杂物，随意堆放畜禽粪便和生活垃圾；
（二）在村屯内院外乱堆柴草和杂物；
（三）在公共设施、道路及墙体上擅自张贴和喷涂广告；
（四）侵占、损毁公共绿地绿植、广场及其配套公共设施；
（五）违规搭建生产生活用房、畜禽养殖圈舍，私自扩建庭院；
（六）乱停乱放车辆、农用机械，擅自占用道路和公共场地设摊经营、兜售物品，影响车辆和行人正常通行；
（七）其他影响村容村貌的行为。
禁止行为 · 「禁止下列影响村容村貌的行为：」
-/
def check_b649b4c03e2e_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b649b4c03e2e_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b649b4c03e2e_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b649b4c03e2e_25, and_assoc]
example : (check_b649b4c03e2e_25 false false false false false false false, check_b649b4c03e2e_25 false false false false false false true, check_b649b4c03e2e_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第三十条　禁止下列影响厕所改造以及粪污处置的行为：
（一）建造露天粪坑；
（二）随意倾倒和直排厕所粪污；
（三）其他影响厕所改造和粪污处置的行为。
禁止行为 · 「禁止下列影响厕所改造以及粪污处置的行为：」
-/
def check_b649b4c03e2e_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b649b4c03e2e_30 (x1 x2 x3 : Bool) :
    check_b649b4c03e2e_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b649b4c03e2e_30, and_assoc]
example : (check_b649b4c03e2e_30 false false false, check_b649b4c03e2e_30 false false true, check_b649b4c03e2e_30 true false false) =
    (false, true, true) := by decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第三十九条　禁止下列影响农业废弃物治理的行为：
（一）直接排放未经处理的畜禽养殖粪污；
（二）擅自丢弃、掩埋、焚烧病死或者死因不明的动物尸体；
（三）在露天场所或者垃圾收集容器内焚烧树叶或者其他农业废弃物；
（四）将无法降解的农膜粉碎还田；
（五）其他影响农业废弃物治理的行为。
禁止行为 · 「禁止下列影响农业废弃物治理的行为：」
-/
def check_b649b4c03e2e_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b649b4c03e2e_39 (x1 x2 x3 x4 x5 : Bool) :
    check_b649b4c03e2e_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b649b4c03e2e_39, and_assoc]
example : (check_b649b4c03e2e_39 false false false false false, check_b649b4c03e2e_39 false false false false true, check_b649b4c03e2e_39 true false false false false) =
    (false, true, true) := by decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第四十四条　违反本条例规定，在公共场所、村庄街道随处便溺、乱扔杂物，或者向公共场所、村庄街道倾倒生活污水的，由乡（镇）人民政府或者街道办事处处二十元以上五十元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_b649b4c03e2e_44 := inBand 2000 5000
theorem rule_b649b4c03e2e_44 (fen : Nat) :
    check_b649b4c03e2e_44 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_b649b4c03e2e_44 1999, check_b649b4c03e2e_44 2000, check_b649b4c03e2e_44 5000, check_b649b4c03e2e_44 5001) =
    (false, true, true, false) := by decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第四十五条　违反本条例规定，在村屯内院外乱堆柴草和杂物的，由乡（镇）人民政府或者街道办事处责令限期改正；逾期不改正的，处二十元以上一百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_b649b4c03e2e_45 := inBand 2000 10000
theorem rule_b649b4c03e2e_45 (fen : Nat) :
    check_b649b4c03e2e_45 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_b649b4c03e2e_45 1999, check_b649b4c03e2e_45 2000, check_b649b4c03e2e_45 10000, check_b649b4c03e2e_45 10001) =
    (false, true, true, false) := by decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第四十七条　违反本条例规定，侵占、损毁公共绿地绿植的，由乡（镇）人民政府或者街道办事处责令停止侵害、恢复原状，可以并处五十元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_b649b4c03e2e_47 := inBand 5000 50000
theorem rule_b649b4c03e2e_47 (fen : Nat) :
    check_b649b4c03e2e_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_b649b4c03e2e_47 4999, check_b649b4c03e2e_47 5000, check_b649b4c03e2e_47 50000, check_b649b4c03e2e_47 50001) =
    (false, true, true, false) := by decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第五十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_b649b4c03e2e_50 := reached 20240501
theorem rule_b649b4c03e2e_50 (d : Nat) (h : check_b649b4c03e2e_50 d) (later : Nat) (le : d ≤ later) :
    check_b649b4c03e2e_50 later := reached_later h le
example : ¬ check_b649b4c03e2e_50 20240430 ∧ check_b649b4c03e2e_50 20240501 := by
  unfold check_b649b4c03e2e_50 reached
  decide

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文
第二十四条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_909a72c6ec99_24 := reached 20260501
theorem rule_909a72c6ec99_24 (d : Nat) (h : check_909a72c6ec99_24 d) (later : Nat) (le : d ≤ later) :
    check_909a72c6ec99_24 later := reached_later h le
example : ¬ check_909a72c6ec99_24 20260430 ∧ check_909a72c6ec99_24 20260501 := by
  unfold check_909a72c6ec99_24 reached
  decide

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文
第二十三条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_52ca4ea54e95_23 := reached 20250701
theorem rule_52ca4ea54e95_23 (d : Nat) (h : check_52ca4ea54e95_23 d) (later : Nat) (le : d ≤ later) :
    check_52ca4ea54e95_23 later := reached_later h le
example : ¬ check_52ca4ea54e95_23 20250630 ∧ check_52ca4ea54e95_23 20250701 := by
  unfold check_52ca4ea54e95_23 reached
  decide

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文
第二十一条　违反本条例规定，广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的，由广播电视、网信等部门按照各自职责责令改正，给予警告；拒不改正或者情节严重的，处一万元以上十万元以下罚款，并可以责令暂停相关业务、停业整顿，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_771c1fab33d0_21 := inBand 1000000 10000000
theorem rule_771c1fab33d0_21 (fen : Nat) :
    check_771c1fab33d0_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_771c1fab33d0_21 999999, check_771c1fab33d0_21 1000000, check_771c1fab33d0_21 10000000, check_771c1fab33d0_21 10000001) =
    (false, true, true, false) := by decide

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文
第二十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_771c1fab33d0_23 := reached 20240501
theorem rule_771c1fab33d0_23 (d : Nat) (h : check_771c1fab33d0_23 d) (later : Nat) (le : d ≤ later) :
    check_771c1fab33d0_23 later := reached_later h le
example : ¬ check_771c1fab33d0_23 20240430 ∧ check_771c1fab33d0_23 20240501 := by
  unfold check_771c1fab33d0_23 reached
  decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第十一条　犬只应当接受狂犬病免疫接种。在以下时限内，养犬人应当将犬只送至农业农村（畜牧）部门公布的犬只免疫网点接受狂犬病免疫接种，并领取犬只免疫证明：
（一）幼犬自出生满三个月之日起三十日内；
（二）已经免疫的犬只在免疫间隔期满前；
（三）其他犬只，自养犬人取得犬只之日起十五日内。
倡导养犬人投保犬只责任险。
日数余量 · 「自出生满三个月之日起三十日内」
-/
def check_811d9e33df94_11 := remaining .day 30
theorem rule_811d9e33df94_11 (used : Nat) :
    (∃ r : Int, check_811d9e33df94_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_811d9e33df94_11 .day 29, check_811d9e33df94_11 .day 30, check_811d9e33df94_11 .day 31, check_811d9e33df94_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第十四条　城市管理行政执法部门统一制作养犬登记证、智能犬只识别牌。
禁止伪造、变造或者使用伪造、变造的犬只狂犬病免疫证明、养犬登记证、智能犬只识别牌。
禁止冒用犬只狂犬病免疫证明、养犬登记证、智能犬只识别牌。
养犬登记证、智能犬只识别牌损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内持有效证明到原登记机关申请换发、补发。
日数余量 · 「自损毁或者遗失之日起十五日内」
-/
def check_811d9e33df94_14 := remaining .day 15
theorem rule_811d9e33df94_14 (used : Nat) :
    (∃ r : Int, check_811d9e33df94_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_811d9e33df94_14 .day 14, check_811d9e33df94_14 .day 15, check_811d9e33df94_14 .day 16, check_811d9e33df94_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第十六条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，持养犬登记证及相关材料向城市管理行政执法部门申请办理变更或者注销登记：
（一）转让或者赠予犬只的，变更后的养犬人应当与原养犬人共同办理养犬变更登记；
（二）养犬人的住址、联系方式变更的，应当在变更后，办理养犬变更登记；
（三）放弃饲养犬只的，应当将犬只送交犬只收容留检场所，并办理养犬注销登记；
（四）犬只死亡或者失踪的，应当办理养犬注销登记。
任一情形 · 「有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，持养犬登记证及相关材料向城市管理行政执法部门申请办理变更或者注销登记：」
-/
def check_811d9e33df94_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_811d9e33df94_16 (x1 x2 x3 x4 : Bool) :
    check_811d9e33df94_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_811d9e33df94_16, and_assoc]
example : (check_811d9e33df94_16 false false false false, check_811d9e33df94_16 false false false true, check_811d9e33df94_16 true false false false) =
    (false, true, true) := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第十七条　携带外地犬只进入市人民政府所在地城市建成区的，应当持有犬只狂犬病免疫证明。无犬只免疫证明的，应当在二十日内进行犬只疫病免疫；停留时间三个月以上的，应当按照本条例规定办理养犬登记。
日数余量 · 「二十日内」
-/
def check_811d9e33df94_17 := remaining .day 20
theorem rule_811d9e33df94_17 (used : Nat) :
    (∃ r : Int, check_811d9e33df94_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_811d9e33df94_17 .day 19, check_811d9e33df94_17 .day 20, check_811d9e33df94_17 .day 21, check_811d9e33df94_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第二十四条　经依法登记的犬只走失被收容的，犬只收容留检场所应当及时通知养犬人认领。养犬人应当在收到通知之日起七日内到犬只收容留检场所认领。养犬人无正当理由逾期未认领的，视为弃养，按照无主犬处理。
无法通知的，应当在犬只收容留检场所设置的公告牌和媒体上发布招领公告，养犬人自发布招领公告之日起十五日内不认领的，视为弃养，按照无主犬处理。
走失犬只在犬只收容留检场所期间产生的饲养、诊疗等所需费用由养犬人承担。
日数余量 · 「七日内」
-/
def check_811d9e33df94_24 := remaining .day 7
theorem rule_811d9e33df94_24 (used : Nat) :
    (∃ r : Int, check_811d9e33df94_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_811d9e33df94_24 .day 6, check_811d9e33df94_24 .day 7, check_811d9e33df94_24 .day 8, check_811d9e33df94_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第三十二条　违反本条例第十八条第一、二、六项规定，犬只未佩戴智能犬只识别牌、未用长度1.5米以下且不具有伸缩性的犬绳牵领犬只、由无民事行为能力人或者限制民事行为能力人单独携带犬只的，由城市管理行政执法部门对犬只所有人责令改正；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_811d9e33df94_32 := inBand 10000 20000
theorem rule_811d9e33df94_32 (fen : Nat) :
    check_811d9e33df94_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_811d9e33df94_32 9999, check_811d9e33df94_32 10000, check_811d9e33df94_32 20000, check_811d9e33df94_32 20001) =
    (false, true, true, false) := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第三十三条　违反本条例第十九条第一、二项规定，放任犬吠影响他人正常生活，或者放任、驱使犬只恐吓、伤害他人的，由公安机关依照《中华人民共和国治安管理处罚法》有关规定处罚。
违反本条例第十九条第五项规定，遗弃饲养犬只的，由城市管理行政执法部门注销登记，三年内不予办理养犬登记，并处二百元以上五百元以下罚款。
违反本条例第十九条第六项规定，虐待饲养犬只的，由城市管理行政执法部门收容犬只，注销并不予办理养犬登记，并处一千元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_811d9e33df94_33 := inBand 20000 50000
theorem rule_811d9e33df94_33 (fen : Nat) :
    check_811d9e33df94_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_811d9e33df94_33 19999, check_811d9e33df94_33 20000, check_811d9e33df94_33 50000, check_811d9e33df94_33 50001) =
    (false, true, true, false) := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第三十六条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_811d9e33df94_36 := reached 20250801
theorem rule_811d9e33df94_36 (d : Nat) (h : check_811d9e33df94_36 d) (later : Nat) (le : d ≤ later) :
    check_811d9e33df94_36 later := reached_later h le
example : ¬ check_811d9e33df94_36 20250731 ∧ check_811d9e33df94_36 20250801 := by
  unfold check_811d9e33df94_36 reached
  decide

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文
第三十条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_ad708deb756c_30 := reached 20220301
theorem rule_ad708deb756c_30 (d : Nat) (h : check_ad708deb756c_30 d) (later : Nat) (le : d ≤ later) :
    check_ad708deb756c_30 later := reached_later h le
example : ¬ check_ad708deb756c_30 20220228 ∧ check_ad708deb756c_30 20220301 := by
  unfold check_ad708deb756c_30 reached
  decide

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文
第十七条　城市公园内禁止下列行为：
（一）随地吐痰、便溺，乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等废弃物；
（二）攀折树木，在树木上钉栓刻划、晾晒捆绑、倚靠车辆，践踏草坪、采摘花果；
（三）翻越围墙、栏杆、绿篱，攀爬建筑、雕塑、假山；
（四）兜售物品、占卜算命，擅自摆摊设点、举办展销等商业活动；
（五）放飞孔明灯，擅自燃放烟花爆竹；
（六）擅自发放广告宣传品；
（七）在非指定区域游泳、滑冰、露营、烧烤、营火、捕捞；
（八）擅自放生动物；
（九）躺占凳、椅，妨碍他人休憩；
（十）违反法律、法规规定，或者违背社会公序良俗的其他行为。
禁止行为 · 「城市公园内禁止下列行为：」
-/
def check_44e3bef40776_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_44e3bef40776_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_44e3bef40776_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_44e3bef40776_17, and_assoc]
example : (check_44e3bef40776_17 false false false false false false false false false false, check_44e3bef40776_17 false false false false false false false false false true, check_44e3bef40776_17 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文
第二十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_44e3bef40776_24 := reached 20260101
theorem rule_44e3bef40776_24 (d : Nat) (h : check_44e3bef40776_24 d) (later : Nat) (le : d ≤ later) :
    check_44e3bef40776_24 later := reached_later h le
example : ¬ check_44e3bef40776_24 20251231 ∧ check_44e3bef40776_24 20260101 := by
  unfold check_44e3bef40776_24 reached
  decide

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文
第四十二条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_3bc1c66bd82d_42 := reached 20220301
theorem rule_3bc1c66bd82d_42 (d : Nat) (h : check_3bc1c66bd82d_42 d) (later : Nat) (le : d ≤ later) :
    check_3bc1c66bd82d_42 later := reached_later h le
example : ¬ check_3bc1c66bd82d_42 20220228 ∧ check_3bc1c66bd82d_42 20220301 := by
  unfold check_3bc1c66bd82d_42 reached
  decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第十六条　工程建设项目附属的绿化工程应当与主体工程同步规划和设计，并在主体工程投入使用的一年内完成。
绿化工程竣工后，建设单位应及时组织设计、施工、监理等单位进行竣工验收。建设单位应当在竣工验收合格后十五个工作日内，将竣工验收资料报送城市绿化行政主管部门备案。
工作日数余量 · 「十五个工作日内」
-/
def check_4759872cec30_16 := remaining .workday 15
theorem rule_4759872cec30_16 (used : Nat) :
    (∃ r : Int, check_4759872cec30_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_4759872cec30_16 .workday 14, check_4759872cec30_16 .workday 15, check_4759872cec30_16 .workday 16, check_4759872cec30_16 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第二十五条　禁止下列损害城市绿化以及绿化设施的行为：
（一）攀折树木，钉栓刻划，晾晒捆绑，倚靠车辆；
（二）在绿地、树池内堆放杂物，放养家畜家禽、遛放宠物；
（三）践踏草坪，采摘花果；
（四）在绿地内取土、焚烧、烧烤、停放车辆，耕种、硬化或者圈占公共绿地；
（五）向绿地、树池内倾倒废水、热水和含融雪剂的冰雪或有毒有害物质；
（六）剥损树皮，挖掘树根等毁树行为；
（七）在绿地内搭建建筑物、构筑物；
（八）损坏树木支架、边石、围栏、花坛等绿化设施；
（九）其他损害城市绿化的行为。
禁止行为 · 「禁止下列损害城市绿化以及绿化设施的行为：」
-/
def check_4759872cec30_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_4759872cec30_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_4759872cec30_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_4759872cec30_25, and_assoc]
example : (check_4759872cec30_25 false false false false false false false false false, check_4759872cec30_25 false false false false false false false false true, check_4759872cec30_25 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第二十八条　违反本条例第十六条第一款规定，未按规定时限完成附属绿化工程的，由城市绿化行政主管部门责令限期改正，对建设单位处以所缺绿地面积每平方米五百元罚款。
违反本条例第十六条第二款规定，建设单位在竣工验收合格后十五个工作日内，未将竣工验收资料报送城市绿化行政主管部门备案的，由城市绿化行政主管部门责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_4759872cec30_28 := inBand 200000 1000000
theorem rule_4759872cec30_28 (fen : Nat) :
    check_4759872cec30_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4759872cec30_28 199999, check_4759872cec30_28 200000, check_4759872cec30_28 1000000, check_4759872cec30_28 1000001) =
    (false, true, true, false) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第二十九条　违反本条例第十八条规定，绿化管理责任单位未履行绿化管理责任的，由城市绿化行政主管部门责令限期改正，处二百元以上一千元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_4759872cec30_29 := inBand 20000 100000
theorem rule_4759872cec30_29 (fen : Nat) :
    check_4759872cec30_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4759872cec30_29 19999, check_4759872cec30_29 20000, check_4759872cec30_29 100000, check_4759872cec30_29 100001) =
    (false, true, true, false) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第三十条　违反本条例第二十二条规定，擅自占用城市绿化用地的，由城市绿化行政主管部门责令限期返还绿化用地，恢复原状，处以每平方米一百元以上三百元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_4759872cec30_30 := inBand 10000 30000
theorem rule_4759872cec30_30 (fen : Nat) :
    check_4759872cec30_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_4759872cec30_30 9999, check_4759872cec30_30 10000, check_4759872cec30_30 30000, check_4759872cec30_30 30001) =
    (false, true, true, false) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第三十一条　违反本条例第二十三条规定，商业、服务摊点不服从公共绿地管理单位管理的，由城市绿化行政主管部门给予警告，可以并处二百元以上一千元以下罚款；情节严重的，可以提请市场监督管理部门吊销其营业执照。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_4759872cec30_31 := inBand 20000 100000
theorem rule_4759872cec30_31 (fen : Nat) :
    check_4759872cec30_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4759872cec30_31 19999, check_4759872cec30_31 20000, check_4759872cec30_31 100000, check_4759872cec30_31 100001) =
    (false, true, true, false) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第三十三条　违反本条例第二十五条规定，由城市绿化行政主管部门责令停止违法行为，按以下规定处罚：
（一）违反第（一）项、第（二）项、第（三）项规定的，处以五十元以上二百元以下罚款；
（二）违反第（四）项规定的，处以二百元以上一千元以下罚款；
（三）违反第（五）项规定的，处以五百元以上一千元以下罚款；
（四）违反第（六）项规定的，处以三千元以上五千元以下罚款；造成重大损失的，处以实际损失额二倍以上五倍以下罚款；
（五）违反第（七）项、第（八）项规定的，处以实际损失额二倍以上五倍以下罚款。
上述违法行为造成损失的，应当承担赔偿责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4759872cec30_33 := inBand 5000 20000
theorem rule_4759872cec30_33 (fen : Nat) :
    check_4759872cec30_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4759872cec30_33 4999, check_4759872cec30_33 5000, check_4759872cec30_33 20000, check_4759872cec30_33 20001) =
    (false, true, true, false) := by decide

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文
第二十条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_84e558ed9ea2_20 := reached 20250601
theorem rule_84e558ed9ea2_20 (d : Nat) (h : check_84e558ed9ea2_20 d) (later : Nat) (le : d ≤ later) :
    check_84e558ed9ea2_20 later := reached_later h le
example : ¬ check_84e558ed9ea2_20 20250531 ∧ check_84e558ed9ea2_20 20250601 := by
  unfold check_84e558ed9ea2_20 reached
  decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第九条　任何单位和个人不得在街道两侧和公共场地搭建建筑物、构筑物或者其他设施。因工程建设等临时搭建非永久性建筑物、构筑物或者其他设施的，应当征得市容和环境卫生主管部门同意后，按照有关规定办理审批手续。
违反前款规定，未经批准，擅自在街道两侧和公共场地搭建建筑物、构筑物或者其他设施影响市容的，由市容和环境卫生主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，对个人处一千元以上三千元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_0a0afbdea6a5_9 := inBand 100000 300000
theorem rule_0a0afbdea6a5_9 (fen : Nat) :
    check_0a0afbdea6a5_9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0a0afbdea6a5_9 99999, check_0a0afbdea6a5_9 100000, check_0a0afbdea6a5_9 300000, check_0a0afbdea6a5_9 300001) =
    (false, true, true, false) := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第十条　禁止在主要街道两侧建筑物的阳台外、门外、窗外、屋顶吊挂或者堆放、摆放商品、样品、工具、设施设备等有碍市容的物品。
违反前款规定的，由市容和环境卫生主管部门责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_0a0afbdea6a5_10 := inBand 5000 20000
theorem rule_0a0afbdea6a5_10 (fen : Nat) :
    check_0a0afbdea6a5_10 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_0a0afbdea6a5_10 4999, check_0a0afbdea6a5_10 5000, check_0a0afbdea6a5_10 20000, check_0a0afbdea6a5_10 20001) =
    (false, true, true, false) := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第十二条　任何单位和个人不得擅自占用道路、公共广场、人行地下通道等公共场地摆摊设点。经批准或者疏导临时占用道路、公共广场或者其他公共场地摆摊设点的，经营者应当按照规定的时间、区域经营并保持场地及周围环境卫生、整洁、有序。
市、县（市、区）人民政府应当按照不影响市容环卫、安全、道路通行和方便居民生活的原则，设置餐饮、集市、季节性农副产品销售等摊点疏导点，划定经营区域，明确经营时间、经营范围。摊点疏导点的设置应当向社会公布。
违反第一款规定，擅自占用道路、公共广场、人行地下通道等公共场地摆摊设点的，由市容和环境卫生主管部门责令停止违法行为；继续违法经营的，处二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_0a0afbdea6a5_12 := inBand 2000 10000
theorem rule_0a0afbdea6a5_12 (fen : Nat) :
    check_0a0afbdea6a5_12 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_0a0afbdea6a5_12 1999, check_0a0afbdea6a5_12 2000, check_0a0afbdea6a5_12 10000, check_0a0afbdea6a5_12 10001) =
    (false, true, true, false) := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第十三条　在建筑物、构筑物和其他设施上悬挂、张贴宣传品，利用横幅、布幔、旗帜、充气装置、实物造型等载体设置宣传品，应当经市容和环境卫生主管部门批准，并按照规定的时间、地点设置。
违反前款规定，未经批准或者未按照规定的时间、地点设置宣传品的，由市容和环境卫生主管部门责令改正、予以警告；拒不改正的，处二百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_0a0afbdea6a5_13 := inBand 20000 200000
theorem rule_0a0afbdea6a5_13 (fen : Nat) :
    check_0a0afbdea6a5_13 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_0a0afbdea6a5_13 19999, check_0a0afbdea6a5_13 20000, check_0a0afbdea6a5_13 200000, check_0a0afbdea6a5_13 200001) =
    (false, true, true, false) := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第十四条　零星宣传品应当在市容和环境卫生主管部门指定的公共宣传栏张贴。
除经批准的自设广告外，禁止在树木、建筑物、构筑物和其他设施及地面上用刻画、喷涂、张贴、胶贴等难以清除的方式进行广告宣传。
违反第二款规定，在树木、建筑物、构筑物和其他设施及地面上用刻画、喷涂、张贴、胶贴等难以清除的方式进行广告宣传的，由市容和环境卫生主管部门责令清除，对行为人处一千元以上五千元以下罚款；对组织者处五千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下罚款。
在违法刻画、喷涂、张贴、胶贴的广告中标明其通信工具号码的，由市容和环境卫生主管部门通知违法行为人到指定地点接受处理，并通知电信部门暂停该通信工具号码的使用，有关电信部门应当在接到通知后予以暂停使用。违法行为人接受处理的，市容和环境卫生主管部门应当及时通知有关电信部门予以恢复使用。暂停及重新开通号码等所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0a0afbdea6a5_14 := inBand 100000 500000
theorem rule_0a0afbdea6a5_14 (fen : Nat) :
    check_0a0afbdea6a5_14 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0a0afbdea6a5_14 99999, check_0a0afbdea6a5_14 100000, check_0a0afbdea6a5_14 500000, check_0a0afbdea6a5_14 500001) =
    (false, true, true, false) := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第十六条　公民应当爱护环境卫生，禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱吐口香糖，乱扔果皮核、烟蒂、纸屑、饮料瓶、塑料袋等废弃物；
（三）乱倒污水、粪便；
（四）在露天场所、垃圾容器内焚烧枝叶；
（五）法律、法规规定的其他影响环境卫生的行为。
违反前款规定的，由市容和环境卫生主管部门责令改正；有第一项、第二项行为拒不改正的，处二十元以上一百元以下罚款；有第三项行为的，处一百元以上五百元以下罚款；有第四项行为的，可以处五百元以上二千元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_0a0afbdea6a5_16 := inBand 2000 10000
theorem rule_0a0afbdea6a5_16 (fen : Nat) :
    check_0a0afbdea6a5_16 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_0a0afbdea6a5_16 1999, check_0a0afbdea6a5_16 2000, check_0a0afbdea6a5_16 10000, check_0a0afbdea6a5_16 10001) =
    (false, true, true, false) := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第十七条　禁止在城市建成区内饲养家禽家畜。因教学、科研以及其他特殊需要饲养的，应当符合相关规定。
饲养宠物不得影响环境卫生。宠物在道路或者公共场所排泄的粪便，饲养人或者管理人应当立即清除。
违反第一款规定，除因教学、科研以及其他特殊需要以外饲养家禽家畜影响市容和环境卫生的，由市容和环境卫生主管部门责令限期改正；逾期不改正的，可以没收饲养的家禽家畜，并可处五十元以上五百元以下罚款。
违反第二款规定，未及时清除宠物粪便的，由市容和环境卫生主管部门责令改正；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_0a0afbdea6a5_17 := inBand 5000 50000
theorem rule_0a0afbdea6a5_17 (fen : Nat) :
    check_0a0afbdea6a5_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_0a0afbdea6a5_17 4999, check_0a0afbdea6a5_17 5000, check_0a0afbdea6a5_17 50000, check_0a0afbdea6a5_17 50001) =
    (false, true, true, false) := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第二十六条　个人产生的生活垃圾和建筑垃圾应当投放至指定收集处置场所，不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧。
违反前款规定的，由市容和环境卫生主管部门责令限期改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_0a0afbdea6a5_26 := inBand 10000 100000
theorem rule_0a0afbdea6a5_26 (fen : Nat) :
    check_0a0afbdea6a5_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_0a0afbdea6a5_26 9999, check_0a0afbdea6a5_26 10000, check_0a0afbdea6a5_26 100000, check_0a0afbdea6a5_26 100001) =
    (false, true, true, false) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第十一条　在城市广场、游园、步行街上禁止下列行为：
（一）攀爬和破坏大屏幕、音响、喷泉、雕塑、围栏、宣传栏、防护网等设施；
（二）破坏长廊、凉亭、张拉膜、座椅等休闲设施；
（三）破坏游乐、娱乐、康乐设施；
（四）移动、占用、破坏阻车石；
（五）损害、侵占其他设施的行为。
禁止行为 · 「在城市广场、游园、步行街上禁止下列行为：」
-/
def check_6e6f0c4a01d3_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6e6f0c4a01d3_11 (x1 x2 x3 x4 x5 : Bool) :
    check_6e6f0c4a01d3_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6e6f0c4a01d3_11, and_assoc]
example : (check_6e6f0c4a01d3_11 false false false false false, check_6e6f0c4a01d3_11 false false false false true, check_6e6f0c4a01d3_11 true false false false false) =
    (false, true, true) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第二十六条　在城市照明设施管理范围内，禁止下列行为：
（一）擅自改动、占用照明设施；
（二）擅自接用、关闭照明电源；
（三）擅自在照明设施上架设线缆、设置广告、标牌或者其它设施；
（四）擅自在照明专用地下电缆或者管道上挖掘、钻探、打桩以及堆压物品；
（五）依附照明设施堆放各种物品；
（六）非照明设施管理人员攀登路灯灯柱、变压器台；
（七）损坏、盗窃灯具、电线等照明设施及附属设备；
（八）利用照明设施从事牵引（拉）作业；
（九）其他损害、侵占城市照明设施的行为。
禁止行为 · 「在城市照明设施管理范围内，禁止下列行为：」
-/
def check_6e6f0c4a01d3_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_6e6f0c4a01d3_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_6e6f0c4a01d3_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_6e6f0c4a01d3_26, and_assoc]
example : (check_6e6f0c4a01d3_26 false false false false false false false false false, check_6e6f0c4a01d3_26 false false false false false false false false true, check_6e6f0c4a01d3_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第二十八条　任何单位和个人在进行可能触及、迁移、拆除城市照明设施或者影响其安全运行的地上、地下施工时，须经市政设施行政主管部门批准后，由产权人负责实施迁移、拆除，所需费用由申请人承担。
因抢险救灾等紧急情况需要迁移、拆除城市照明设施的，应当立即通知市政设施行政主管部门，并在一个工作日内补办手续。
工作日数余量 · 「一个工作日内」
-/
def check_6e6f0c4a01d3_28 := remaining .workday 1
theorem rule_6e6f0c4a01d3_28 (used : Nat) :
    (∃ r : Int, check_6e6f0c4a01d3_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_6e6f0c4a01d3_28 .workday 0, check_6e6f0c4a01d3_28 .workday 1, check_6e6f0c4a01d3_28 .workday 2, check_6e6f0c4a01d3_28 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第三十条　在城市排水设施管理范围内，禁止下列行为：
（一）擅自移动排水设施；
（二）擅自在排水管道两侧各十米和排水明渠两侧各十五米内取土、挖砂、圈占用地；
（三）擅自拆除、穿凿排水设施；
（四）盗窃排水井盖、阀门、管道等；
（五）向排水设施内倾倒粪便、泥水、积雪、垃圾和建筑砂浆等杂物；
（六）向排水设施内排放油烟、有毒有害和易燃易爆物；
（七）利用排水设施向各类水体排放污水；
（八）在排水设施内设闸堵水或者安泵抽水；
（九）破坏湖泊、水塘、沟渠用于排水设施的使用功能；
（十）向排水管道加压排水；
（十一）其他损害、侵占城市排水设施的行为。
禁止行为 · 「在城市排水设施管理范围内，禁止下列行为：」
-/
def check_6e6f0c4a01d3_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_6e6f0c4a01d3_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_6e6f0c4a01d3_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_6e6f0c4a01d3_30, and_assoc]
example : (check_6e6f0c4a01d3_30 false false false false false false false false false false false, check_6e6f0c4a01d3_30 false false false false false false false false false false true, check_6e6f0c4a01d3_30 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第三十三条　对违反本条例第十条第(十三)项和第十一条第(四)项规定的，由市政设施行政主管部门责令其停止占用、排除妨碍，并可视其情节，处50元以上100元以下罚款。造成损失的，应当依法承担赔偿责任。
对违反本条例第十条第(十四)项规定的，由市政设施行政主管部门给予警告，并可视其情节，处100元以上500元以下罚款。造成损失的，应当依法承担赔偿责任。
对违反本条例第十条第(一)项至第(十二)项和第二十条、第二十六条、第三十条规定的，由市政设施行政主管部门责令其停止占用、排除妨碍、恢复原状，并可视其情节，处500元以上1000元以下罚款。造成损失的，应当依法承担赔偿责任。
罚款区间 · 「50元以上100元以下罚款」
-/
def check_6e6f0c4a01d3_33 := inBand 5000 10000
theorem rule_6e6f0c4a01d3_33 (fen : Nat) :
    check_6e6f0c4a01d3_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_6e6f0c4a01d3_33 4999, check_6e6f0c4a01d3_33 5000, check_6e6f0c4a01d3_33 10000, check_6e6f0c4a01d3_33 10001) =
    (false, true, true, false) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第三十五条　对违反本条例第十三条第一款规定，未经批准擅自占用或者挖掘道路的，由市政设施行政主管部门责令停止占用、挖掘，排除妨碍、恢复原状，并可视其情节，处500元以上3000元以下罚款。造成损失的，应当依法承担赔偿责任。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_6e6f0c4a01d3_35 := inBand 50000 300000
theorem rule_6e6f0c4a01d3_35 (fen : Nat) :
    check_6e6f0c4a01d3_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_6e6f0c4a01d3_35 49999, check_6e6f0c4a01d3_35 50000, check_6e6f0c4a01d3_35 300000, check_6e6f0c4a01d3_35 300001) =
    (false, true, true, false) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第三十六条　对违反本条例第十五条、第二十三条、第二十八条、第三十二条规定的，由市政设施行政主管部门责令补办手续。不符合补办手续条件的，应当排除妨碍、恢复原状。并可视其情节，处1000元以上4000元以下罚款。造成损失的，应当依法承担赔偿责任。
罚款区间 · 「1000元以上4000元以下罚款」
-/
def check_6e6f0c4a01d3_36 := inBand 100000 400000
theorem rule_6e6f0c4a01d3_36 (fen : Nat) :
    check_6e6f0c4a01d3_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 300000 :=
  offset_iff 100000 400000 fen (by decide)
example : (check_6e6f0c4a01d3_36 99999, check_6e6f0c4a01d3_36 100000, check_6e6f0c4a01d3_36 400000, check_6e6f0c4a01d3_36 400001) =
    (false, true, true, false) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第三十七条　对违反本条例第十八条规定，产权人对沉陷、缺失、损坏的设施未立即采取安全保护措施，或者未及时进行补装、维修、更换的，由市政设施行政主管部门责令改正，并可视其情节，处500元以上2000元以下罚款。
对违反本条例第三十一条规定，产权人未及时清掏、疏浚和修复城市排水设施的，由市政设施行政主管部门责令改正，并可视其情节，处100元以上500元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_6e6f0c4a01d3_37 := inBand 50000 200000
theorem rule_6e6f0c4a01d3_37 (fen : Nat) :
    check_6e6f0c4a01d3_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6e6f0c4a01d3_37 49999, check_6e6f0c4a01d3_37 50000, check_6e6f0c4a01d3_37 200000, check_6e6f0c4a01d3_37 200001) =
    (false, true, true, false) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第三十八条　对违反本条例第二十四条规定的，由市政设施行政主管部门责令停止违法行为、限期清理或者采取其他补救措施，并可处1000元以上5000元以下罚款；情节严重的，处5000元以上10000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_6e6f0c4a01d3_38 := inBand 100000 500000
theorem rule_6e6f0c4a01d3_38 (fen : Nat) :
    check_6e6f0c4a01d3_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6e6f0c4a01d3_38 99999, check_6e6f0c4a01d3_38 100000, check_6e6f0c4a01d3_38 500000, check_6e6f0c4a01d3_38 500001) =
    (false, true, true, false) := by decide

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文
第四十三条　违反本条例的不文明行为有下列情形之一的，相关行政执法部门应当告知行为人所在单位或者村民委员会、居民委员会，并纳入公共信用信息平台：
（一）威胁、侮辱、殴打劝阻人、投诉人、举报人的；
（二）提供虚假材料，隐瞒真实情况的；
（三）拒不履行行政处罚决定的。
任一情形 · 「违反本条例的不文明行为有下列情形之一的，相关行政执法部门应当告知行为人所在单位或者村民委员会、居民委员会，并纳入公共信用信息平台：」
-/
def check_54c40e0d3ebe_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_54c40e0d3ebe_43 (x1 x2 x3 : Bool) :
    check_54c40e0d3ebe_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_54c40e0d3ebe_43, and_assoc]
example : (check_54c40e0d3ebe_43 false false false, check_54c40e0d3ebe_43 false false true, check_54c40e0d3ebe_43 true false false) =
    (false, true, true) := by decide

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文
第二十一条　禁止在草原上实施下列行为：
（一）开垦草原，种植粮食作物、经济作物、药材、林木等；
（二）在天然草原上种植一年生牧草和饲料作物；
（三）在荒漠、半荒漠和严重退化、沙化、盐碱化、石漠化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动；
（四）非法占用草原，改变草原用途，进行非草原保护和草原畜牧业建设；
（五）毁坏围栏、草原保护标志、灌溉、防火、防灾等草原建设设施；
（六）未经批准在草原上取土、采砂、采石；
（七）在天然草原上剥取草皮、挖取草炭；
（八）向草原倾倒生活垃圾、工程废料、残土、废渣等废物；
（九）在草原上排放污水、非草食性牲畜粪便；
（十）在禁牧和休牧的草原上放牧牲畜；
（十一）在草原上使用剧毒、高残留以及可能导致二次中毒的农药；
（十二）其他破坏草原的行为。
禁止行为 · 「禁止在草原上实施下列行为：」
-/
def check_d2b66277f2e8_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_d2b66277f2e8_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_d2b66277f2e8_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_d2b66277f2e8_21, and_assoc]
example : (check_d2b66277f2e8_21 false false false false false false false false false false false false, check_d2b66277f2e8_21 false false false false false false false false false false false true, check_d2b66277f2e8_21 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文
第三十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_d2b66277f2e8_32 := reached 20250101
theorem rule_d2b66277f2e8_32 (d : Nat) (h : check_d2b66277f2e8_32 d) (later : Nat) (le : d ≤ later) :
    check_d2b66277f2e8_32 later := reached_later h le
example : ¬ check_d2b66277f2e8_32 20241231 ∧ check_d2b66277f2e8_32 20250101 := by
  unfold check_d2b66277f2e8_32 reached
  decide

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文
第十八条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_6a85c3729ed7_18 := reached 20230901
theorem rule_6a85c3729ed7_18 (d : Nat) (h : check_6a85c3729ed7_18 d) (later : Nat) (le : d ≤ later) :
    check_6a85c3729ed7_18 later := reached_later h le
example : ¬ check_6a85c3729ed7_18 20230831 ∧ check_6a85c3729ed7_18 20230901 := by
  unfold check_6a85c3729ed7_18 reached
  decide

end LocalLaw.Supplement
