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

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第三十九条　违反本条例第三十条规定，事故单位在发生食品安全事故后未进行处置、报告的，由有关主管部门依法责令改正，给予警告；隐匿、伪造、毁灭有关证据的，责令停产停业，并处一千元以上一万元以下罚款；情节严重的，由原发证机关吊销许可证。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8f5076f2d086_39 := inBand 100000 1000000
theorem rule_8f5076f2d086_39 (fen : Nat) :
    check_8f5076f2d086_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8f5076f2d086_39 99999, check_8f5076f2d086_39 100000, check_8f5076f2d086_39 1000000, check_8f5076f2d086_39 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第四十一条　在固定场所从事散装食品零售或者同时从事散装食品和预包装食品零售的小规模食品经营者应当依法办理食品小经营许可证；仅从事预包装食品零售的小规模食品经营者应当依法备案；从事食用农产品零售的小规模食品经营者不需要许可和备案。对前述经营者的管理参照本条例对小餐饮的规定执行。
前款规定的经营者有下列违法情形的，按照以下规定给予处罚：
（一）未按照本条例规定备案、未取得食品小经营许可证从事食品经营，未进行进货查验、凭证管理或者经营禁止经营食品品种的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处三百元以上三千元以下罚款。
（二）不符合本条例第十一条第二款第一项至第七项、第十二条第九项、第十九条第二款第三项规定的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处二百元以上二千元以下罚款；情节严重的，没收违法生产经营的食品，责令停产停业，直至吊销许可证。
（三）不符合本条例第十二条第七项规定的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得和违法生产经营的食品、食品添加剂，可以没收用于违法生产经营的工具、设备、原料等物品，并处五百元以上三千元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
（四）不符合本条例第十二条第一项至第六项、第八项、第十项至第十二项规定的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得和违法生产经营的食品、食品添加剂，可以没收用于违法生产经营的工具、设备、原料等物品，并处二千元以上二万元以下罚款；情节严重的，吊销许可证。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_8f5076f2d086_41 := inBand 30000 300000
theorem rule_8f5076f2d086_41 (fen : Nat) :
    check_8f5076f2d086_41 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_8f5076f2d086_41 29999, check_8f5076f2d086_41 30000, check_8f5076f2d086_41 300000, check_8f5076f2d086_41 300001) =
    (false, true, true, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第四十三条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_8f5076f2d086_43 := reached 20250301
theorem rule_8f5076f2d086_43 (d : Nat) (h : check_8f5076f2d086_43 d) (later : Nat) (le : d ≤ later) :
    check_8f5076f2d086_43 later := reached_later h le
example : ¬ check_8f5076f2d086_43 20250228 ∧ check_8f5076f2d086_43 20250301 := by
  unfold check_8f5076f2d086_43 reached
  decide

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文
第十八条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建水上加油站、油库、制药、造纸、化工等严重污染水体的建设项目，或者改建增加排污量的建设项目；
（二）水上运输剧毒化学品和国家规定禁止通过内河运输的其他危险化学品；
（三）使用毒鱼、炸鱼、电鱼等方法进行捕捞；
（四）排放倾倒工业废渣、城镇垃圾、医疗垃圾和其他废弃物，或者填埋、贮存、堆放、弃置固体废弃物和其他污染物；
（五）使用剧毒和高残留农药，滥用化肥；
（六）投肥养鱼；
（七）其他可能污染饮用水水体的行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_f37370784f9c_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f37370784f9c_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f37370784f9c_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f37370784f9c_18, and_assoc]
example : (check_f37370784f9c_18 false false false false false false false, check_f37370784f9c_18 false false false false false false true, check_f37370784f9c_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文
第十九条　在饮用水水源二级保护区内，除第十八条规定的禁止行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）设置畜禽养殖场、养殖小区；
（四）设置装卸垃圾、油类及其他有毒有害物品的码头；
（五）使用农药。
禁止行为 · 「在饮用水水源二级保护区内，除第十八条规定的禁止行为外，还禁止下列行为：」
-/
def check_f37370784f9c_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f37370784f9c_19 (x1 x2 x3 x4 x5 : Bool) :
    check_f37370784f9c_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f37370784f9c_19, and_assoc]
example : (check_f37370784f9c_19 false false false false false, check_f37370784f9c_19 false false false false true, check_f37370784f9c_19 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文
第二十条　在饮用水水源一级保护区内，除第十八条、第十九条规定的禁止行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）水上餐饮；
（三）网箱养殖、旅游、游泳、垂钓。
禁止行为 · 「在饮用水水源一级保护区内，除第十八条、第十九条规定的禁止行为外，还禁止下列行为：」
-/
def check_f37370784f9c_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f37370784f9c_20 (x1 x2 x3 : Bool) :
    check_f37370784f9c_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f37370784f9c_20, and_assoc]
example : (check_f37370784f9c_20 false false false, check_f37370784f9c_20 false false true, check_f37370784f9c_20 true false false) =
    (false, true, true) := by decide

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文
第二十三条　乡（镇）、村饮用水水源保护范围内禁止下列行为：
（一）设置畜禽养殖场、养殖小区；
（二）使用剧毒、高残留农药；
（三）向水体倾倒排放生活垃圾、污水以及其他可能污染水体的物质；
（四）其他可能污染饮用水水体的行为。
禁止行为 · 「乡（镇）、村饮用水水源保护范围内禁止下列行为：」
-/
def check_f37370784f9c_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f37370784f9c_23 (x1 x2 x3 x4 : Bool) :
    check_f37370784f9c_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f37370784f9c_23, and_assoc]
example : (check_f37370784f9c_23 false false false false, check_f37370784f9c_23 false false false true, check_f37370784f9c_23 true false false false) =
    (false, true, true) := by decide

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文
第三十七条　县级以上人民政府及其水行政、生态环境等其他负有监管职责的部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定拟定饮用水水源地或者饮用水水源保护区划分方案的；
（二）违反规定在饮用水水源保护区审批、核准建设项目的；
（三）未按照规定开展饮用水水源巡查、水质监测和综合评估的；
（四）未按照规定及时排查饮用水水源安全隐患或者处置饮用水水源污染事故，造成严重后果的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「县级以上人民政府及其水行政、生态环境等其他负有监管职责的部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_f37370784f9c_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f37370784f9c_37 (x1 x2 x3 x4 x5 : Bool) :
    check_f37370784f9c_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f37370784f9c_37, and_assoc]
example : (check_f37370784f9c_37 false false false false false, check_f37370784f9c_37 false false false false true, check_f37370784f9c_37 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文
第六十四条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_d85874de50f2_64 := reached 20260901
theorem rule_d85874de50f2_64 (d : Nat) (h : check_d85874de50f2_64 d) (later : Nat) (le : d ≤ later) :
    check_d85874de50f2_64 later := reached_later h le
example : ¬ check_d85874de50f2_64 20260831 ∧ check_d85874de50f2_64 20260901 := by
  unfold check_d85874de50f2_64 reached
  decide

end LocalLaw.Supplement
