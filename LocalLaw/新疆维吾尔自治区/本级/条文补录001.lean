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

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文
第六十二条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_bf45ff4b7389_62 := reached 20220301
theorem rule_bf45ff4b7389_62 (d : Nat) (h : check_bf45ff4b7389_62 d) (later : Nat) (le : d ≤ later) :
    check_bf45ff4b7389_62 later := reached_later h le
example : ¬ check_bf45ff4b7389_62 20220228 ∧ check_bf45ff4b7389_62 20220301 := by
  unfold check_bf45ff4b7389_62 reached
  decide

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文
第七十三条　自治区人民代表大会及其常务委员会制定的地方性法规，常务委员会批准的地方性法规、自治条例和单行条例，由常务委员会在法规公布后三十日内报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「三十日内」
-/
def check_a43a4efdddf9_73 := remaining .day 30
theorem rule_a43a4efdddf9_73 (used : Nat) :
    (∃ r : Int, check_a43a4efdddf9_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a43a4efdddf9_73 .day 29, check_a43a4efdddf9_73 .day 30, check_a43a4efdddf9_73 .day 31, check_a43a4efdddf9_73 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文
第四十七条　州（市、地）、县（市、区）、乡镇（街道）等民族团结进步示范区，应当具备下列条件：
（一）旗帜鲜明反对民族分裂、宗教极端、暴力恐怖，坚决维护祖国统一、民族团结、社会稳定；
（二）贯彻落实党的民族政策和法律法规；
（三）民族团结进步创建工作体制机制完善、责任分工明确、协调配合密切；
（四）民族团结进步宣传教育深入扎实，铸牢中华民族共同体意识教育形式多样、效果明显；
（五）推广和普及国家通用语言文字成效显著；
（六）创新开展民族团结一家亲和民族团结联谊活动，多层次、多形式走动互动，各族群众交往交流交融增强，建设互嵌式社会结构成效显著；
（七）贯彻落实新发展理念，统筹经济社会发展，巩固脱贫攻坚成果，实施乡村振兴战略、兴边富民行动和城乡融合发展等政策措施成效明显，各族群众生产生活条件持续改善，共享改革发展成果；
（八）践行绿水青山就是金山银山的理念，加强生态环境保护，生态安全屏障牢固；
（九）城乡基本公共服务体系健全、基本实现均等化，各族群众获得感、幸福感、安全感明显增强；
（十）依法治理民族事务，各族群众合法权益充分保障，影响民族关系的矛盾和问题得到妥善解决，民族事务治理体系和治理能力现代化水平不断提高；
（十一）依法管理宗教事务，宗教和睦和谐；
（十二）在推动民族团结进步创建工作中作出其他贡献。
全部条件 · 「州（市、地）、县（市、区）、乡镇（街道）等民族团结进步示范区，应当具备下列条件：」
-/
def check_4959a571f2ad_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8 && x9 && x10 && x11 && x12
theorem rule_4959a571f2ad_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_4959a571f2ad_47 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true ∧ x9 = true ∧ x10 = true ∧ x11 = true ∧ x12 = true := by
  simp [check_4959a571f2ad_47, and_assoc]
example : (check_4959a571f2ad_47 true true true true true true true true true true true true, check_4959a571f2ad_47 true true true true true true true true true true true false, check_4959a571f2ad_47 false true true true true true true true true true true true) =
    (true, false, false) := by decide

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文
第四十八条　机关、学校、企业、村（社区）、军（警）营、团场连队、宗教活动场所、景区、窗口单位和其他社会组织等民族团结进步示范单位，应当具备下列条件：
（一）旗帜鲜明反对民族分裂、宗教极端、暴力恐怖，坚决维护祖国统一、民族团结、社会稳定；
（二）贯彻落实党的民族政策和法律法规；
（三）民族团结进步创建工作组织有力、责任明确、措施到位；
（四）民族团结进步宣传教育形式多样、效果明显，中华民族共同体意识深入人心；
（五）国家通用语言文字普及率全面提高，国家通用语言文字的使用达到相关标准；
（六）创新开展民族团结一家亲和民族团结联谊活动，各族群众广泛交往、全面交流、深度交融；
（七）弘扬中华文化，尊重各民族优秀传统文化和良好风俗习惯，保障各族群众的合法权益；
（八）在民族团结进步创建工作中作出其他贡献。
全部条件 · 「机关、学校、企业、村（社区）、军（警）营、团场连队、宗教活动场所、景区、窗口单位和其他社会组织等民族团结进步示范单位，应当具备下列条件：」
-/
def check_4959a571f2ad_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_4959a571f2ad_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4959a571f2ad_48 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_4959a571f2ad_48, and_assoc]
example : (check_4959a571f2ad_48 true true true true true true true true, check_4959a571f2ad_48 true true true true true true true false, check_4959a571f2ad_48 false true true true true true true true) =
    (true, false, false) := by decide

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文
第六十三条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_4959a571f2ad_63 := reached 20210301
theorem rule_4959a571f2ad_63 (d : Nat) (h : check_4959a571f2ad_63 d) (later : Nat) (le : d ≤ later) :
    check_4959a571f2ad_63 later := reached_later h le
example : ¬ check_4959a571f2ad_63 20210228 ∧ check_4959a571f2ad_63 20210301 := by
  unfold check_4959a571f2ad_63 reached
  decide

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文
第五十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_ddd6bba47abd_52 := reached 20250301
theorem rule_ddd6bba47abd_52 (d : Nat) (h : check_ddd6bba47abd_52 d) (later : Nat) (le : d ≤ later) :
    check_ddd6bba47abd_52 later := reached_later h le
example : ¬ check_ddd6bba47abd_52 20250228 ∧ check_ddd6bba47abd_52 20250301 := by
  unfold check_ddd6bba47abd_52 reached
  decide

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文
第三十一条　违反本条例第二十六条规定的，由自治区通信管理机构按照下列规定给予罚款；造成损失的，依法承担民事责任；构成治安管理处罚行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）违反第一项至五项规定的，对个人处五千元以上二万元以下罚款；对单位处二万元以上十万元以下罚款；
（二）违反第六项、第七项规定的，对个人处二千元以上一万元以下罚款；对单位处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3afcb192b6e7_31 := inBand 500000 2000000
theorem rule_3afcb192b6e7_31 (fen : Nat) :
    check_3afcb192b6e7_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3afcb192b6e7_31 499999, check_3afcb192b6e7_31 500000, check_3afcb192b6e7_31 2000000, check_3afcb192b6e7_31 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
