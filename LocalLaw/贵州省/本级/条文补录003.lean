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

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第二十九条　有形建筑市场不得有下列行为：
（一）从事工程项目招标代理活动；
（二）以任何方式非法干涉招标投标活动；
（三）发布虚假信息；
（四）违反规定收取费用；
（五）泄露招标投标当事人的商业秘密或者技术秘密；
（六）法律、法规禁止的其他行为。
禁止行为 · 「有形建筑市场不得有下列行为：」
-/
def check_314e16b7b217_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_314e16b7b217_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_314e16b7b217_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_314e16b7b217_29, and_assoc]
example : (check_314e16b7b217_29 false false false false false false, check_314e16b7b217_29 false false false false false true, check_314e16b7b217_29 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第三十条　有形建筑市场工作人员不得有下列行为：
（一）参与评标、定标等活动；
（二）向建设单位推荐投标人；
（三）泄露招标投标活动的内幕信息；
（四）履行服务职责中，遇到与本人或者其直系亲属有利害关系等应当回避情形不主动报告；
（五）法律、法规禁止的其他行为。
禁止行为 · 「有形建筑市场工作人员不得有下列行为：」
-/
def check_314e16b7b217_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_314e16b7b217_30 (x1 x2 x3 x4 x5 : Bool) :
    check_314e16b7b217_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_314e16b7b217_30, and_assoc]
example : (check_314e16b7b217_30 false false false false false, check_314e16b7b217_30 false false false false true, check_314e16b7b217_30 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第三十三条　建设工程服务机构不得有下列行为：
（一）无资质证书或者超越资质证书许可的范围承接业务；
（二）以他人名义或者允许他人以自己的名义从事建设工程服务活动；
（三）转让所承接的业务；
（四）与发包人或者承包人串通，谋取非法利益；
（五）泄露委托人的商业秘密或者技术秘密；
（六）出具虚假的检验检测、鉴定、验收报告、证明文件及其他文件；
（七）法律、法规禁止的其他行为。
禁止行为 · 「建设工程服务机构不得有下列行为：」
-/
def check_314e16b7b217_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_314e16b7b217_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_314e16b7b217_33 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_314e16b7b217_33, and_assoc]
example : (check_314e16b7b217_33 false false false false false false false, check_314e16b7b217_33 false false false false false false true, check_314e16b7b217_33 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第六十一条　全部或者部分使用国有资金或者国家融资的项目，审计机关或者其委托的审计机构应当在竣工决算审计申请受理之日起90日内完成竣工决算审计；因特殊原因不能在规定时间完成竣工决算审计的，经审计机关负责人批准，可以延长审计时间，但延长的时间最长不得超过90日；国家重大建设项目的竣工决算审计按照国家有关规定执行。
日数余量 · 「90日内」
-/
def check_314e16b7b217_61 := remaining .day 90
theorem rule_314e16b7b217_61 (used : Nat) :
    (∃ r : Int, check_314e16b7b217_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_314e16b7b217_61 .day 89, check_314e16b7b217_61 .day 90, check_314e16b7b217_61 .day 91, check_314e16b7b217_61 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第六十六条　违反本条例第二十九条、第三十条规定的，对有形建筑市场处5万元以上10万元以下罚款，对相关责任人员处1万元以下罚款；情节严重的，责令有形建筑市场停业整顿。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_314e16b7b217_66 := inBand 5000000 10000000
theorem rule_314e16b7b217_66 (fen : Nat) :
    check_314e16b7b217_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_314e16b7b217_66 4999999, check_314e16b7b217_66 5000000, check_314e16b7b217_66 10000000, check_314e16b7b217_66 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第六十七条　违反本条例第三十三条规定的，处5万元以上10万元以下罚款；给委托人或者他人利益造成损失的，应当依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_314e16b7b217_67 := inBand 5000000 10000000
theorem rule_314e16b7b217_67 (fen : Nat) :
    check_314e16b7b217_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_314e16b7b217_67 4999999, check_314e16b7b217_67 5000000, check_314e16b7b217_67 10000000, check_314e16b7b217_67 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第六十八条　违反本条例第四十八条第一款规定的，责令相关责任方限期改正，并处10万元以上20万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_314e16b7b217_68 := inBand 10000000 20000000
theorem rule_314e16b7b217_68 (fen : Nat) :
    check_314e16b7b217_68 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_314e16b7b217_68 9999999, check_314e16b7b217_68 10000000, check_314e16b7b217_68 20000000, check_314e16b7b217_68 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文
第七条　省级开发区应当具备下列条件：
（一）符合省国民经济和社会发展规划，符合所在地城市
（镇）总体规划、土地利用总体规划及规划环境影响评价要求；
（二）具备相应的产业基础和区位、交通等优势；
（三）符合国家和省对自然和生态保护的有关规定；
（四）有明确的面积范围；
（五）产业结构和单位面积投入产出符合省的有关规定；
（六）具备供水、排水、供电、供气、通路、通信、平整土地等基础设施和生活服务设施以及污染物处置设施；
（七）国家和省规定的其他条件。
全部条件 · 「省级开发区应当具备下列条件：」
-/
def check_0a3fa4418af9_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_0a3fa4418af9_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0a3fa4418af9_7 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_0a3fa4418af9_7, and_assoc]
example : (check_0a3fa4418af9_7 true true true true true true true, check_0a3fa4418af9_7 true true true true true true false, check_0a3fa4418af9_7 false true true true true true true) =
    (true, false, false) := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文
第二十九条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_26decd41d314_29 := reached 20241101
theorem rule_26decd41d314_29 (d : Nat) (h : check_26decd41d314_29 d) (later : Nat) (le : d ≤ later) :
    check_26decd41d314_29 later := reached_later h le
example : ¬ check_26decd41d314_29 20241031 ∧ check_26decd41d314_29 20241101 := by
  unfold check_26decd41d314_29 reached
  decide

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文
第三十五条　本条例自2024年9月5日起施行。
施行日 · 「本条例自2024年9月5日起施行。」
-/
def check_d6c709412b76_35 := reached 20240905
theorem rule_d6c709412b76_35 (d : Nat) (h : check_d6c709412b76_35 d) (later : Nat) (le : d ≤ later) :
    check_d6c709412b76_35 later := reached_later h le
example : ¬ check_d6c709412b76_35 20240904 ∧ check_d6c709412b76_35 20240905 := by
  unfold check_d6c709412b76_35 reached
  decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第十九条　招标文件中关于否决投标的条款应当特别标识、明确具体。
招标人可以对已发出的资格预审文件或者招标文件进行必要的澄清或者修改。澄清或者修改的内容可能影响资格预审申请文件或者投标文件编制的，招标人应当在提交资格预审申请文件截止时间至少3日前，或者投标截止时间至少15日前，通过招标公告明确的交易平台网站通知所有获取资格预审文件或者招标文件的潜在投标人，不足3日或者15日的，招标人应当顺延提交资格预审申请文件或者投标文件的截止时间。
潜在投标人或者其他利害关系人对资格预审文件有异议的，应当在提交资格预审申请文件截止时间2日前通过招标公告明确的交易平台网站公开提出；对招标文件有异议的，应当在投标截止时间10日前通过招标公告明确的交易平台网站公开提出。招标人应当自收到异议之日起3日内通过招标公告明确的交易平台网站公开作出答复；作出答复前，应当暂停招标投标活动。
日数余量 · 「自收到异议之日起3日内」
-/
def check_f3c80488bb5b_19 := remaining .day 3
theorem rule_f3c80488bb5b_19 (used : Nat) :
    (∃ r : Int, check_f3c80488bb5b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f3c80488bb5b_19 .day 2, check_f3c80488bb5b_19 .day 3, check_f3c80488bb5b_19 .day 4, check_f3c80488bb5b_19 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第二十八条　招标人或者招标代理机构、招标投标交易场所不得有下列行为：
（一）以不合理的条件限制或者排斥投标人、潜在投标人；
（二）在开标前将投标情况告知投标人、潜在投标人，或者泄露标底；
（三）提前确定中标人；
（四）为投标人撤换、更改投标文件；
（五）索取、收受投标人和潜在投标人的贿赂；
（六）其他影响公平竞争的违法行为。
禁止行为 · 「招标人或者招标代理机构、招标投标交易场所不得有下列行为：」
-/
def check_f3c80488bb5b_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f3c80488bb5b_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f3c80488bb5b_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f3c80488bb5b_28, and_assoc]
example : (check_f3c80488bb5b_28 false false false false false false, check_f3c80488bb5b_28 false false false false false true, check_f3c80488bb5b_28 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第二十九条　投标人不得有下列行为：
（一）串通投标；
（二）向招标人或者招标代理机构或者评标委员会成员行贿谋取中标；
（三）采取挂靠、转让、租借等方式从其他法人、组织获取资格或者资质证书进行投标，或者以其他方式弄虚作假进行投标；
（四）联合体各方以自己名义单独或者与其他联合体参与同一合同项目的投标；
（五）排挤其他投标人公平竞争的其他违法行为。
禁止行为 · 「投标人不得有下列行为：」
-/
def check_f3c80488bb5b_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f3c80488bb5b_29 (x1 x2 x3 x4 x5 : Bool) :
    check_f3c80488bb5b_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f3c80488bb5b_29, and_assoc]
example : (check_f3c80488bb5b_29 false false false false false, check_f3c80488bb5b_29 false false false false true, check_f3c80488bb5b_29 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第三十七条　依法应当进行招标的项目，招标人自收到评标报告之日起3日内在原招标公告发布媒介公示中标候选人，公示期不得少于3日。
投标人或者其他利害关系人对依法应当进行招标的项目的评标结果有异议的，应当在中标候选人公示期间提出。招标人自收到异议之日起3日内作出答复；作出答复前，应当暂停招标投标活动。
提出的异议属资格审查认定错误、分值汇总计算错误、分项评分超出评分标准范围等，对中标结果可能造成实质性影响的，招标人应当书面报告行政监督部门并组织原评标委员会对异议涉及问题按照招标文件规定的标准和方法审查确认。
日数余量 · 「自收到评标报告之日起3日内」
-/
def check_f3c80488bb5b_37 := remaining .day 3
theorem rule_f3c80488bb5b_37 (used : Nat) :
    (∃ r : Int, check_f3c80488bb5b_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f3c80488bb5b_37 .day 2, check_f3c80488bb5b_37 .day 3, check_f3c80488bb5b_37 .day 4, check_f3c80488bb5b_37 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第三十八条　依法必须进行招标的项目，招标人应当在中标候选人公示无异议后3日内向中标人发出中标通知书。
日数余量 · 「3日内」
-/
def check_f3c80488bb5b_38 := remaining .day 3
theorem rule_f3c80488bb5b_38 (used : Nat) :
    (∃ r : Int, check_f3c80488bb5b_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f3c80488bb5b_38 .day 2, check_f3c80488bb5b_38 .day 3, check_f3c80488bb5b_38 .day 4, check_f3c80488bb5b_38 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第四十一条　招标人和中标人应当自中标通知书发出之日起30日内，按照招标文件和中标人的投标文件签订书面合同。招标人和中标人不得再另行订立背离合同约定的标的、价款、质量、履行期限等实质性内容的其他协议。
招标文件要求中标人提交履约保证的，中标人应当按照招标文件的要求提交。要求提交履约保证金的，履约保证金不得超过中标合同金额的10%。鼓励采用银行保函和信用担保提供保证。
日数余量 · 「自中标通知书发出之日起30日内」
-/
def check_f3c80488bb5b_41 := remaining .day 30
theorem rule_f3c80488bb5b_41 (used : Nat) :
    (∃ r : Int, check_f3c80488bb5b_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3c80488bb5b_41 .day 29, check_f3c80488bb5b_41 .day 30, check_f3c80488bb5b_41 .day 31, check_f3c80488bb5b_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第四十二条　招标人最迟应当在书面合同签订后5日内，向中标候选人以外的投标人退还投标保证金及银行同期存款利息。
日数余量 · 「5日内」
-/
def check_f3c80488bb5b_42 := remaining .day 5
theorem rule_f3c80488bb5b_42 (used : Nat) :
    (∃ r : Int, check_f3c80488bb5b_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f3c80488bb5b_42 .day 4, check_f3c80488bb5b_42 .day 5, check_f3c80488bb5b_42 .day 6, check_f3c80488bb5b_42 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第四十三条　有下列情形之一的，投标保证金不予退还：
（一）投标截止后投标人撤销投标文件的；
（二）中标人在签订合同时向招标人提出附加条件的，或者拒绝提交履约保证金或者履约保函的，或者自愿放弃中标的，或者在招标文件规定时间内不签订合同的；
（三）投标文件中提供虚假材料的；
（四）投标人行贿企图谋取中标的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，投标保证金不予退还：」
-/
def check_f3c80488bb5b_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f3c80488bb5b_43 (x1 x2 x3 x4 x5 : Bool) :
    check_f3c80488bb5b_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f3c80488bb5b_43, and_assoc]
example : (check_f3c80488bb5b_43 false false false false false, check_f3c80488bb5b_43 false false false false true, check_f3c80488bb5b_43 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第四十四条　投标人或者其他利害关系人认为招标投标活动不符合法律、法规规定的，可以自知道或者应当知道之日起10日内向有关行政监督部门投诉。投诉应当有明确的事实、请求和必要的证明材料。
就资格预审文件、招标文件、开标、评标结果事项投诉的，应当先向招标人提出异议，异议答复期间不计算在前款规定的期限内。
日数余量 · 「自知道或者应当知道之日起10日内」
-/
def check_f3c80488bb5b_44 := remaining .day 10
theorem rule_f3c80488bb5b_44 (used : Nat) :
    (∃ r : Int, check_f3c80488bb5b_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f3c80488bb5b_44 .day 9, check_f3c80488bb5b_44 .day 10, check_f3c80488bb5b_44 .day 11, check_f3c80488bb5b_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第四十五条　有关行政监督部门应当按照职责分工，受理相关投诉。
投诉人就同一事项向两个以上有权受理的行政监督部门投诉的，由最先收到投诉的行政监督部门负责处理。
行政监督部门应当自收到投诉之日起3日内决定是否受理投诉，并自受理投诉之日起30日内作出书面处理决定；需要检验、检测、鉴定、专家评审的，所需时间不计算在内。
投诉人捏造事实、伪造材料或者以非法手段取得证明材料进行投诉的，行政监督部门应当予以驳回。
行政监督部门对不受理的投诉，应当向投诉人作出书面答复并说明理由。
行政监督部门收到不属于本部门管辖的投诉，应当书面向投诉人说明理由。
日数余量 · 「自收到投诉之日起3日内」
-/
def check_f3c80488bb5b_45 := remaining .day 3
theorem rule_f3c80488bb5b_45 (used : Nat) :
    (∃ r : Int, check_f3c80488bb5b_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f3c80488bb5b_45 .day 2, check_f3c80488bb5b_45 .day 3, check_f3c80488bb5b_45 .day 4, check_f3c80488bb5b_45 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第五十二条　评标委员会成员收受招标人、招标代理机构、投标人或者投标利害关系人贿赂或者获取其他不正当利益或者串通他人贿赂评标专家，尚不构成犯罪的，处3000元以上5万元以下的罚款，取消担任评标委员会成员资格，不得再参加依法应当进行招标项目的评标。
罚款区间 · 「3000元以上5万元以下的罚款」
-/
def check_f3c80488bb5b_52 := inBand 300000 5000000
theorem rule_f3c80488bb5b_52 (fen : Nat) :
    check_f3c80488bb5b_52 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_f3c80488bb5b_52 299999, check_f3c80488bb5b_52 300000, check_f3c80488bb5b_52 5000000, check_f3c80488bb5b_52 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文
第六十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_8c04426c8c57_60 := reached 20210701
theorem rule_8c04426c8c57_60 (d : Nat) (h : check_8c04426c8c57_60 d) (later : Nat) (le : d ≤ later) :
    check_8c04426c8c57_60 later := reached_later h le
example : ¬ check_8c04426c8c57_60 20210630 ∧ check_8c04426c8c57_60 20210701 := by
  unfold check_8c04426c8c57_60 reached
  decide

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文
第九条　政府数据共享开放实行目录管理。省人民政府大数据主管部门应当制定全省政府数据共享目录和开放目录编制指南，定期发布政府数据共享、开放责任清单。
行政机关应当按照编制指南和责任清单要求，对照本单位职能编制、维护各自的全量政府数据共享目录和开放目录。编制目录时应当听取其他行政机关和社会公众的意见和建议，并报同级人民政府大数据主管部门审核。省人民政府大数据主管部门负责将各行政机关的共享目录和开放目录汇总后，在全省统一的政府数据共享平台、开放平台上发布。
行政机关应当对本单位的政府数据共享目录和开放目录定期进行更新，至少每年进行一次全面维护；因法律、法规调整或者职能变化需要更新目录的，应当自变化之日起15个工作日内完成。
工作日数余量 · 「自变化之日起15个工作日内」
-/
def check_edf5d9e01731_9 := remaining .workday 15
theorem rule_edf5d9e01731_9 (used : Nat) :
    (∃ r : Int, check_edf5d9e01731_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_edf5d9e01731_9 .workday 14, check_edf5d9e01731_9 .workday 15, check_edf5d9e01731_9 .workday 16, check_edf5d9e01731_9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文
第十六条　属于有条件共享类的政府数据，使用部门通过政府数据共享平台向数据提供部门提出申请，申请内容包括：
（一）申请部门的名称、联系方式；
（二）申请共享政府数据的理由；
（三）申请共享政府数据的类型和内容；
（四）申请共享政府数据的用途、使用范围和安全管理措施等。
数据提供部门应当在10个工作日内予以答复，同意共享的，及时提供，使用部门按照答复意见使用共享数据；不同意共享的，数据提供部门应当说明理由。
工作日数余量 · 「10个工作日内」
-/
def check_edf5d9e01731_16 := remaining .workday 10
theorem rule_edf5d9e01731_16 (used : Nat) :
    (∃ r : Int, check_edf5d9e01731_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_edf5d9e01731_16 .workday 9, check_edf5d9e01731_16 .workday 10, check_edf5d9e01731_16 .workday 11, check_edf5d9e01731_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文
第二十五条　政府数据提供部门收到数据开放申请时，能够立即答复的，应当立即答复。
数据提供部门不能立即答复的，应当自收到申请之日起15个工作日内予以答复。如需要延长答复期限的，应当经数据提供部门负责人同意并告知申请人，延长的期限最长不得超过15个工作日。
数据提供部门同意政府数据开放申请的，通过政府数据开放平台及时向申请人开放，并明确数据的用途和使用范围；不同意开放的，应当说明理由。
工作日数余量 · 「自收到申请之日起15个工作日内」
-/
def check_edf5d9e01731_25 := remaining .workday 15
theorem rule_edf5d9e01731_25 (used : Nat) :
    (∃ r : Int, check_edf5d9e01731_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_edf5d9e01731_25 .workday 14, check_edf5d9e01731_25 .workday 15, check_edf5d9e01731_25 .workday 16, check_edf5d9e01731_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文
第四十一条　公民、法人或者其他组织违反本条例规定，擅自转让获取的有条件开放的政府数据、改变用途或者使用范围的，由县级以上人民政府大数据主管部门责令改正，有违法所得的，没收违法所得，并可处以违法所得1倍以上10倍以下罚款；没有违法所得的，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_edf5d9e01731_41 := inBand 1000000 5000000
theorem rule_edf5d9e01731_41 (fen : Nat) :
    check_edf5d9e01731_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_edf5d9e01731_41 999999, check_edf5d9e01731_41 1000000, check_edf5d9e01731_41 5000000, check_edf5d9e01731_41 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文
第四十五条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_edf5d9e01731_45 := reached 20201201
theorem rule_edf5d9e01731_45 (d : Nat) (h : check_edf5d9e01731_45 d) (later : Nat) (le : d ≤ later) :
    check_edf5d9e01731_45 later := reached_later h le
example : ¬ check_edf5d9e01731_45 20201130 ∧ check_edf5d9e01731_45 20201201 := by
  unfold check_edf5d9e01731_45 reached
  decide

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文
第三十三条　教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门分别给予行政处分或者解聘：
（一）故意不完成教育教学任务，给教育教学工作造成损失的；
（二）违反社会公德影响恶劣的；
（三）体罚、侮辱学生，剥夺学生学习权利，经教育不改的；
（四）在国家教育考试中玩忽职守、徇私舞弊的；
（五）违反规定向学生收取费用或者向学生家长索取财物，经教育不改的；
（六）其他不履行法定教师义务的。
任一情形 · 「教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门分别给予行政处分或者解聘：」
-/
def check_94309a0da2f0_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_94309a0da2f0_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_94309a0da2f0_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_94309a0da2f0_33, and_assoc]
example : (check_94309a0da2f0_33 false false false false false false, check_94309a0da2f0_33 false false false false false true, check_94309a0da2f0_33 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文
第三十三条　开展数据流通交易活动，应当尊重社会公德和伦理，遵守商业道德、职业道德，诚实守信，履行数据安全保护义务，承担社会责任。有下列情形之一的，不得进行流通交易：
（一）危害国家安全、公共利益，侵犯他人合法权益的；
（二）未经合法权利人授权同意的；
（三）法律、行政法规禁止的其他情形。
任一情形 · 「有下列情形之一的，不得进行流通交易：」
-/
def check_10153274ecca_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_10153274ecca_33 (x1 x2 x3 : Bool) :
    check_10153274ecca_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_10153274ecca_33, and_assoc]
example : (check_10153274ecca_33 false false false, check_10153274ecca_33 false false true, check_10153274ecca_33 true false false) =
    (false, true, true) := by decide

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文
第四十条　本条例自2024年8月28日起施行。
施行日 · 「本条例自2024年8月28日起施行。」
-/
def check_10153274ecca_40 := reached 20240828
theorem rule_10153274ecca_40 (d : Nat) (h : check_10153274ecca_40 d) (later : Nat) (le : d ≤ later) :
    check_10153274ecca_40 later := reached_later h le
example : ¬ check_10153274ecca_40 20240827 ∧ check_10153274ecca_40 20240828 := by
  unfold check_10153274ecca_40 reached
  decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文
第十三条　任何单位和个人发现有危害文物保护单位安全或者破坏其历史风貌的，应当向县级以上人民政府文物行政主管部门举报。县级以上人民政府文物行政主管部门应当先采取相应措施，并于发现或者接到举报之日起5日内，将情况报告有处理权的县级以上人民政府。
日数余量 · 「5日内」
-/
def check_75e862d2e613_13 := remaining .day 5
theorem rule_75e862d2e613_13 (used : Nat) :
    (∃ r : Int, check_75e862d2e613_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_75e862d2e613_13 .day 4, check_75e862d2e613_13 .day 5, check_75e862d2e613_13 .day 6, check_75e862d2e613_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文
第二十五条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由县级以上人民政府文物行政主管部门责令改正；对个人可处以2000元以下罚款，对单位可处以2000元以上2万元以下罚款；并对直接负责的主管人员和其他直接责任人员，依法给予行政处分：
（一）未按照规定配备必要的灭火、避雷设施的；
（二）安装、使用自动报警、灭火、避雷等设施对不可移动文物造成损坏的；
（三）发生危害文物安全的险情，未立即采取救护措施，或者未在24小时内向县级以上人民政府文物行政主管部门报告的。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_75e862d2e613_25 := inBand 200000 2000000
theorem rule_75e862d2e613_25 (fen : Nat) :
    check_75e862d2e613_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_75e862d2e613_25 199999, check_75e862d2e613_25 200000, check_75e862d2e613_25 2000000, check_75e862d2e613_25 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文
第二十六条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由县级以上人民政府文物行政主管部门责令改正；造成严重后果的，处以5万元以上50万元以下罚款：
（一）未经批准或者擅自变更已获得批准的文物修缮方案修缮不可移动文物的；
（二）对不可移动文物实施原址保护时，建设单位未事先委托具有相应资质的文物保护单位进行勘察研究，确定文物保护措施的；
（三）建设单位在进行大型基本建设工程前，未报请省人民政府文物行政主管部门组织进行文物调查的。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_75e862d2e613_26 := inBand 5000000 50000000
theorem rule_75e862d2e613_26 (fen : Nat) :
    check_75e862d2e613_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_75e862d2e613_26 4999999, check_75e862d2e613_26 5000000, check_75e862d2e613_26 50000000, check_75e862d2e613_26 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文
第十六条　申请新型墙体材料认定，应当向市、州住房和城乡建设行政主管部门提出申请，市、州住房和城乡建设行政主管部门应当在受理申请后7日内完成初审，并将申请资料及审查意见报省住房和城乡建设行政主管部门认定。
省住房和城乡建设行政主管部门应当在收到市、州住房和城乡建设行政主管部门报送的资料之日起20日内完成认定，对通过认定的新型墙体材料，应当进行公示，公示7日后无异议的，颁发认定证书；对未通过认定的，应当书面告知申请人并说明理由。
日数余量 · 「7日内」
-/
def check_4a6f1fae5f98_16 := remaining .day 7
theorem rule_4a6f1fae5f98_16 (used : Nat) :
    (∃ r : Int, check_4a6f1fae5f98_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4a6f1fae5f98_16 .day 6, check_4a6f1fae5f98_16 .day 7, check_4a6f1fae5f98_16 .day 8, check_4a6f1fae5f98_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第三十七条　旅行社不得以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益。
旅行社组织、接待旅游者，不得指定具体购物场所，不得安排另行付费旅游项目。但经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的除外。
发生违反前两款规定情形的，旅游者有权在旅游行程结束后三十日内，要求旅行社为其办理退货并先行垫付退货货款，或者退还另行付费旅游项目的费用。
经双方协商一致或者旅游者要求且不影响其他旅游者行程安排，指定具体购物场所或者安排另行付费旅游项目的，旅行社应当向旅游者明示具体购物场所名称及购物次数和停留时间、另行付费的旅游项目及价格，以及可能存在的消费风险，并签订书面合同。
日数余量 · 「三十日内」
-/
def check_c368abf7ef45_37 := remaining .day 30
theorem rule_c368abf7ef45_37 (used : Nat) :
    (∃ r : Int, check_c368abf7ef45_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c368abf7ef45_37 .day 29, check_c368abf7ef45_37 .day 30, check_c368abf7ef45_37 .day 31, check_c368abf7ef45_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第四十条　旅行社不得有下列行为：
（一）要求导游人员和领队人员承担、垫付接待旅游团队的相关费用；
（二）要求导游人员和领队人员接待不支付接待和服务费用或者支付的费用低于接待和服务成本的旅游团队；
（三）擅自降低旅游合同约定的住宿、餐饮、交通等接待标准；
（四）欺骗、胁迫旅游者购物或者参加另行付费的旅游项目；
（五）擅自变更旅游合同约定的购物场所、购物次数、停留时间和另行付费旅游项目的内容；
（六）擅自改变旅游路线和旅游景点；
（七）委派未取得有效导游证、未依法变更执业信息的导游人员提供导游服务；
（八）组织旅游者前往无合法证照的购物场所购物；
（九）向不合格的供应商订购产品和服务或者订购不合格产品和服务；
（十）法律、法规禁止的其他行为。
禁止行为 · 「旅行社不得有下列行为：」
-/
def check_c368abf7ef45_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c368abf7ef45_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c368abf7ef45_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c368abf7ef45_40, and_assoc]
example : (check_c368abf7ef45_40 false false false false false false false false false false, check_c368abf7ef45_40 false false false false false false false false false true, check_c368abf7ef45_40 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第六十六条　旅游主管部门依法受理旅游服务质量投诉，公开投诉方式，及时受理和处理投诉。旅游合同、旅游景区门票、旅游交通工具、旅游经营场所应当明示旅游投诉电话。
旅游主管部门接到旅游者的投诉，能够当场处理的，应当当场作出处理。不能当场处理的，属于本部门处理的事项，应当在二个工作日内作出是否受理的决定。决定受理的，应当自接到投诉之日起三十日内作出处理决定，情况复杂的经本部门负责人批准可以延长三十日作出处理决定，并回复投诉人；决定不予受理的，应当向投诉人说明理由。属于其他部门处理的事项，应当在二个工作日内移交有关部门并告知投诉人，有关部门应当依法及时处理并将处理结果回复投诉人。
旅游主管部门应当积极组织调解旅游者与旅游经营者之间的纠纷。
日数余量 · 「自接到投诉之日起三十日内」
-/
def check_c368abf7ef45_66 := remaining .day 30
theorem rule_c368abf7ef45_66 (used : Nat) :
    (∃ r : Int, check_c368abf7ef45_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c368abf7ef45_66 .day 29, check_c368abf7ef45_66 .day 30, check_c368abf7ef45_66 .day 31, check_c368abf7ef45_66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第七十二条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_c368abf7ef45_72 := reached 20250801
theorem rule_c368abf7ef45_72 (d : Nat) (h : check_c368abf7ef45_72 d) (later : Nat) (le : d ≤ later) :
    check_c368abf7ef45_72 later := reached_later h le
example : ¬ check_c368abf7ef45_72 20250731 ∧ check_c368abf7ef45_72 20250801 := by
  unfold check_c368abf7ef45_72 reached
  decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第三十六条　省人民政府无线电主管部门及其派出机构应当建立健全投诉、举报受理机制，向社会公布投诉、举报电话，对投诉、举报及时调查处理。
依法使用无线电业务的单位或者个人受到有害干扰的，可以向所在地派出机构提出干扰投诉。派出机构应当依法受理，并在7日内将处理情况告知投诉人。
日数余量 · 「7日内」
-/
def check_930d5c4b7697_36 := remaining .day 7
theorem rule_930d5c4b7697_36 (used : Nat) :
    (∃ r : Int, check_930d5c4b7697_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_930d5c4b7697_36 .day 6, check_930d5c4b7697_36 .day 7, check_930d5c4b7697_36 .day 8, check_930d5c4b7697_36 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第四十条　违反本条例第十一条第一款规定的，由实施许可的部门（机构）责令改正，拒不改正的，处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_930d5c4b7697_40 := inBand 100000 500000
theorem rule_930d5c4b7697_40 (fen : Nat) :
    check_930d5c4b7697_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_930d5c4b7697_40 99999, check_930d5c4b7697_40 100000, check_930d5c4b7697_40 500000, check_930d5c4b7697_40 500001) =
    (false, true, true, false) := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第四十二条　违反本条例第二十一条第一款规定的，按照下列规定处罚：
（一）设置、使用无线电台（站）的，由所在地派出机构责令改正，没收设备和违法所得，并可处以10万元以下的罚款；拒不改正的，处以10万元以上20万元以下的罚款；
（二）建设对射电望远镜产生电磁环境影响的项目或者辐射无线电波的设施的，由项目建设主管部门责令拆除，没收违法所得，并可处以10万元以下的罚款；拒不拆除的，依法强制拆除，所需费用由违法者承担，处以20万元以上100万元以下的罚款；
（三）修建建（构）筑物的，由所在地县级人民政府有关行政执法部门责令限期拆除，处以10万元以上20万元以下罚款，逾期不拆除的，依法强制拆除。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def check_930d5c4b7697_42 := inBand 10000000 20000000
theorem rule_930d5c4b7697_42 (fen : Nat) :
    check_930d5c4b7697_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_930d5c4b7697_42 9999999, check_930d5c4b7697_42 10000000, check_930d5c4b7697_42 20000000, check_930d5c4b7697_42 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第四十三条　违反本条例第二十二条第一款规定的，由核心区所在地县级人民政府有关行政执法部门责令改正，拒不改正的，处以1000元以上5000元以下罚款，造成损失的，应当依法赔偿。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_930d5c4b7697_43 := inBand 100000 500000
theorem rule_930d5c4b7697_43 (fen : Nat) :
    check_930d5c4b7697_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_930d5c4b7697_43 99999, check_930d5c4b7697_43 100000, check_930d5c4b7697_43 500000, check_930d5c4b7697_43 500001) =
    (false, true, true, false) := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第四十四条　违反本条例第二十三条、第二十四条规定的，按照下列规定处罚：
（一）擅自建设重大项目或者辐射无线电波的设施的，由项目建设主管部门责令限期拆除，没收实物或者违法所得，并可处以10万元以上50万元以下罚款；逾期不拆除的，建设项目所在地县级以上人民政府可以责成有关部门采取查封施工现场、强制拆除等措施；
（二）擅自设置、使用无线电台（站）的，由所在地派出机构责令改正，没收设备和违法所得，并可处以5万元以下罚款；拒不改正的，处以5万元以上20万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_930d5c4b7697_44 := inBand 10000000 50000000
theorem rule_930d5c4b7697_44 (fen : Nat) :
    check_930d5c4b7697_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_930d5c4b7697_44 9999999, check_930d5c4b7697_44 10000000, check_930d5c4b7697_44 50000000, check_930d5c4b7697_44 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第四十五条　违反本条例第二十九条第一款规定的，由所在地派出机构责令改正，没收无线电技术阻断设备，并可处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_930d5c4b7697_45 := inBand 1000000 5000000
theorem rule_930d5c4b7697_45 (fen : Nat) :
    check_930d5c4b7697_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_930d5c4b7697_45 999999, check_930d5c4b7697_45 1000000, check_930d5c4b7697_45 5000000, check_930d5c4b7697_45 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第四十六条　违反本条例第三十二条第二款规定的，由所在地派出机构责令改正，处以1万元以上10万元以下罚款;造成损失的，应当依法赔偿。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_930d5c4b7697_46 := inBand 1000000 10000000
theorem rule_930d5c4b7697_46 (fen : Nat) :
    check_930d5c4b7697_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_930d5c4b7697_46 999999, check_930d5c4b7697_46 1000000, check_930d5c4b7697_46 10000000, check_930d5c4b7697_46 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第五十条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_930d5c4b7697_50 := reached 20190501
theorem rule_930d5c4b7697_50 (d : Nat) (h : check_930d5c4b7697_50 d) (later : Nat) (le : d ≤ later) :
    check_930d5c4b7697_50 later := reached_later h le
example : ¬ check_930d5c4b7697_50 20190430 ∧ check_930d5c4b7697_50 20190501 := by
  unfold check_930d5c4b7697_50 reached
  decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文
第二十一条　学校和教师发现未成年学生有不良行为的，应当及时制止和纠正，并对其进行有针对性的教育，不得歧视，不得实施体罚、变相体罚或者其他侮辱人格尊严的行为，不得以经济手段惩罚违反校规校纪的未成年学生。
学校处分未成年学生，应当听取未成年学生及其父母或者其他监护人的陈述和申辩，并对申辩的内容予以书面答复，不得因申辩加重对未成年学生的处分。
因违反学校纪律被学校处分的未成年学生，本人、其父母或者其他监护人对学校处分决定不服的，可以向教育行政部门提出申诉。教育行政部门应当进行核查，并在十个工作日内给予书面答复。
工作日数余量 · 「十个工作日内」
-/
def check_89d8fa268aac_21 := remaining .workday 10
theorem rule_89d8fa268aac_21 (used : Nat) :
    (∃ r : Int, check_89d8fa268aac_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_89d8fa268aac_21 .workday 9, check_89d8fa268aac_21 .workday 10, check_89d8fa268aac_21 .workday 11, check_89d8fa268aac_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文
第八十四条　违反本条例第三十六条规定的，由文化和旅游、市场监督管理、烟草专卖、公安等部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销相关许可证，可以并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_89d8fa268aac_84 := inBand 5000000 50000000
theorem rule_89d8fa268aac_84 (fen : Nat) :
    check_89d8fa268aac_84 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_89d8fa268aac_84 4999999, check_89d8fa268aac_84 5000000, check_89d8fa268aac_84 50000000, check_89d8fa268aac_84 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第十五条　村民选举委员会应当对登记参加选举的村民名单进行审核确认，并在选举日的二十日前由村民选举委员会公布。
对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
登记参加选举的村民名单出现变动的，村民选举委员会应当及时公布。
日数余量 · 「自名单公布之日起五日内」
-/
def check_62ffca8ef43f_15 := remaining .day 5
theorem rule_62ffca8ef43f_15 (used : Nat) :
    (∃ r : Int, check_62ffca8ef43f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_62ffca8ef43f_15 .day 4, check_62ffca8ef43f_15 .day 5, check_62ffca8ef43f_15 .day 6, check_62ffca8ef43f_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第十八条　村民选举委员会确认提名有效并在县（市、区）和乡（镇）换届选举领导和工作机制指导下进行资格审查后，应当在选举日五日前在村民委员会和各村民小组所在地公布正式候选人名单。
本人不愿意被列为候选人的，应当自名单公布之日起两日内向村民选举委员会书面说明。候选人名额不足时，按照原候选人提名结果依次递补，并经过资格审查后确认。候选人名单变化情况应当及时公布。
候选人一经确定，非经法定程序，任何组织或者个人不得擅自调整或者变更。
日数余量 · 「自名单公布之日起两日内」
-/
def check_62ffca8ef43f_18 := remaining .day 2
theorem rule_62ffca8ef43f_18 (used : Nat) :
    (∃ r : Int, check_62ffca8ef43f_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_62ffca8ef43f_18 .day 1, check_62ffca8ef43f_18 .day 2, check_62ffca8ef43f_18 .day 3, check_62ffca8ef43f_18 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第二十一条　登记参加选举的村民，选举期间外出不能参加投票的，自登记参加选举的村民名单公布之日起的七日内，可以书面委托本村有选举权的近亲属或者其他村民代为投票。村民选举委员会应当五日内核实确认、公布委托人和受托人名单，并发放委托投票证。
每一村民接受委托不得超过三人。候选人不得接受委托投票。受托人不得再委托他人。受托人应当对委托内容保密。
受托人在选举日凭委托投票证和委托人的参选证，领取选票并参加投票。
日数余量 · 「七日内」
-/
def check_62ffca8ef43f_21 := remaining .day 7
theorem rule_62ffca8ef43f_21 (used : Nat) :
    (∃ r : Int, check_62ffca8ef43f_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_62ffca8ef43f_21 .day 6, check_62ffca8ef43f_21 .day 7, check_62ffca8ef43f_21 .day 8, check_62ffca8ef43f_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第二十七条　当选人数不足应选名额的，不足的名额另行选举。另行选举的，第一次投票未当选的人员得票多的为候选人，候选人人数按照差额选举要求确定，候选人以得票多的当选，但是所得票数不得少于已投选票总数的三分之一。经另行选举，当选人数已达三人以上的，不足的名额可暂缺。
另行选举不重新进行登记。另行选举可以在选举日当日举行，也可以在选举日后二十日内进行，具体时间由村民选举委员会确定。
日数余量 · 「二十日内」
-/
def check_62ffca8ef43f_27 := remaining .day 20
theorem rule_62ffca8ef43f_27 (used : Nat) :
    (∃ r : Int, check_62ffca8ef43f_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_62ffca8ef43f_27 .day 19, check_62ffca8ef43f_27 .day 20, check_62ffca8ef43f_27 .day 21, check_62ffca8ef43f_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第三十条　村民委员会应当自新一届村民委员会产生之日起十日内完成工作移交，将印章、办公场所、办公用具、集体财务账目、固定资产、工作档案以及队伍建设、重要事项、重大项目、债权债务、风险问题等移交给新一届村民委员会。
工作移交由村民选举委员会主持，由乡、民族乡、镇的人民政府监督。
日数余量 · 「自新一届村民委员会产生之日起十日内」
-/
def check_62ffca8ef43f_30 := remaining .day 10
theorem rule_62ffca8ef43f_30 (used : Nat) :
    (∃ r : Int, check_62ffca8ef43f_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_62ffca8ef43f_30 .day 9, check_62ffca8ef43f_30 .day 10, check_62ffca8ef43f_30 .day 11, check_62ffca8ef43f_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第三十二条　村务监督委员会应当在新一届村民委员会产生之日起三十日内，由村民会议或者村民代表会议在村民中推选产生。村民委员会成员及其近亲属不得担任村务监督委员会成员。
村务监督委员会一般由三至五人组成，设主任一名，任期与村民委员会的任期相同。
日数余量 · 「三十日内」
-/
def check_62ffca8ef43f_32 := remaining .day 30
theorem rule_62ffca8ef43f_32 (used : Nat) :
    (∃ r : Int, check_62ffca8ef43f_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_62ffca8ef43f_32 .day 29, check_62ffca8ef43f_32 .day 30, check_62ffca8ef43f_32 .day 31, check_62ffca8ef43f_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第四十二条　本办法自2026年7月1日起施行。
施行日 · 「本办法自2026年7月1日起施行。」
-/
def check_62ffca8ef43f_42 := reached 20260701
theorem rule_62ffca8ef43f_42 (d : Nat) (h : check_62ffca8ef43f_42 d) (later : Nat) (le : d ≤ later) :
    check_62ffca8ef43f_42 later := reached_later h le
example : ¬ check_62ffca8ef43f_42 20260630 ∧ check_62ffca8ef43f_42 20260701 := by
  unfold check_62ffca8ef43f_42 reached
  decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文
第二十九条　村（居）民应当自觉维护家庭环境清洁，保持房前屋后干净卫生，不得有下列行为：
（一）乱堆乱放杂物；
（二）乱丢乱弃垃圾；
（三）乱泼乱倒污水；
（四）粪污明显暴露；
（五）其它影响家庭环境卫生的行为。
禁止行为 · 「村（居）民应当自觉维护家庭环境清洁，保持房前屋后干净卫生，不得有下列行为：」
-/
def check_11dd5901e280_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_11dd5901e280_29 (x1 x2 x3 x4 x5 : Bool) :
    check_11dd5901e280_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_11dd5901e280_29, and_assoc]
example : (check_11dd5901e280_29 false false false false false, check_11dd5901e280_29 false false false false true, check_11dd5901e280_29 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文
第三十条　单位和个人应当自觉维护乡村公共环境卫生和村容寨貌整洁，不得有下列行为：
（一）乱搭乱建房屋；
（二）在禁养区域及其他公共场所放养畜禽；
（三）在公共场所、道路、广场等处堆放建筑材料、粪便、秸秆、杂物；
（四）随意倾倒、丢弃、抛撒、遗撒、填埋、焚烧生产生活垃圾和渣土等废弃物，丢弃畜禽尸体，丢弃农药、农膜等农用物资及其包装物；
（五）将城镇垃圾、固体废弃物、未达标处理的城镇污水等向乡村转移；
（六）其他影响乡村清洁的行为。
禁止行为 · 「单位和个人应当自觉维护乡村公共环境卫生和村容寨貌整洁，不得有下列行为：」
-/
def check_11dd5901e280_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_11dd5901e280_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_11dd5901e280_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_11dd5901e280_30, and_assoc]
example : (check_11dd5901e280_30 false false false false false false, check_11dd5901e280_30 false false false false false true, check_11dd5901e280_30 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文
第三十五条　违反第十九条规定，在垃圾投放、收集、贮存、运输、处理等环节造成环境污染的，由乡（镇）人民政府、街道办事处根据省的决定或县级人民政府有关部门委托，责令限期改正，对个人处一百元以上五百元以下罚款，对单位依法处以罚款。
无法确定行为人的，由所在地村（居）民委员会或者村（居）民小组负责清除、改正。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_11dd5901e280_35 := inBand 10000 50000
theorem rule_11dd5901e280_35 (fen : Nat) :
    check_11dd5901e280_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_11dd5901e280_35 9999, check_11dd5901e280_35 10000, check_11dd5901e280_35 50000, check_11dd5901e280_35 50001) =
    (false, true, true, false) := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文
第三十六条　违反本条例第二十三条第二款规定，侵占、损坏、拆除垃圾箱（桶），或者擅自改变其用途的，由乡（镇）人民政府、街道办事处根据省的决定或县级人民政府有关部门委托，责令停止侵害，处五十元以上二百元以下罚款，造成损失的，依法承担赔偿责任；违反本条例第二十三条第二款规定，侵占、损坏、拆除乡村卫生公厕、垃圾处理设施等乡村清洁设施，或者擅自改变其用途的，由乡（镇）人民政府、街道办事处根据省的决定或县级人民政府有关部门委托，责令限期改正，处五百元以上两千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_11dd5901e280_36 := inBand 5000 20000
theorem rule_11dd5901e280_36 (fen : Nat) :
    check_11dd5901e280_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_11dd5901e280_36 4999, check_11dd5901e280_36 5000, check_11dd5901e280_36 20000, check_11dd5901e280_36 20001) =
    (false, true, true, false) := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文
第三十七条　违反本条例第三十条第二项规定，在禁养区域或其他公共场所放养畜禽，造成环境污染的，由乡（镇）人民政府、街道办事处根据省的决定或县级人民政府有关部门委托，处二十元以上一百元以下罚款；违反本条例第三十条第三项、第四项有关规定，有随意堆放、倾倒生产生活垃圾、丢弃畜禽尸体等行为的，由乡（镇）人民政府、街道办事处根据省的决定或县级人民政府有关部门委托，责令限期改正，对个人处一百元以上五百元以下罚款，对单位依法处以罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_11dd5901e280_37 := inBand 2000 10000
theorem rule_11dd5901e280_37 (fen : Nat) :
    check_11dd5901e280_37 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_11dd5901e280_37 1999, check_11dd5901e280_37 2000, check_11dd5901e280_37 10000, check_11dd5901e280_37 10001) =
    (false, true, true, false) := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文
第四十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_11dd5901e280_41 := reached 20220101
theorem rule_11dd5901e280_41 (d : Nat) (h : check_11dd5901e280_41 d) (later : Nat) (le : d ≤ later) :
    check_11dd5901e280_41 later := reached_later h le
example : ¬ check_11dd5901e280_41 20211231 ∧ check_11dd5901e280_41 20220101 := by
  unfold check_11dd5901e280_41 reached
  decide

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文
第二十五条　农村居民修建住宅占用林地，有下列情形之一的，县级以上人民政府林业主管部门不得审核同意：
（一）城市郊区、坝子地区每户超过一百三十平方米；
（二）丘陵地区每户超过一百七十平方米；
（三）山区、牧区每户超过二百平方米；
（四）旧住宅面积已经达到规定标准；
（五）出卖、出租原住房。
任一情形 · 「农村居民修建住宅占用林地，有下列情形之一的，县级以上人民政府林业主管部门不得审核同意：」
-/
def check_8c6fef6b2cdb_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8c6fef6b2cdb_25 (x1 x2 x3 x4 x5 : Bool) :
    check_8c6fef6b2cdb_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8c6fef6b2cdb_25, and_assoc]
example : (check_8c6fef6b2cdb_25 false false false false false, check_8c6fef6b2cdb_25 false false false false true, check_8c6fef6b2cdb_25 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文
第二十七条　在林地管理工作中，林业主管部门和有关行政部门直接负责的主管人员和其他直接责任人员有下列情形之一，尚不构成犯罪的，依法给予处分：
（一）违反规定批准占用、征收或者临时使用林地的；
（二）在占用、征收林地未获依法批准前，违反规定批准用地单位或者施工单位先行施工的；
（三）违反规定和有关程序办理林地权属登记、颁发林权证或者非法撤销已依法颁发的林权证的；
（四）在调处林地权属纠纷工作中，指使当事人弄虚作假或者纵容当事人采取暴力等行为干扰调处工作的。
任一情形 · 「在林地管理工作中，林业主管部门和有关行政部门直接负责的主管人员和其他直接责任人员有下列情形之一，尚不构成犯罪的，依法给予处分：」
-/
def check_8c6fef6b2cdb_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8c6fef6b2cdb_27 (x1 x2 x3 x4 : Bool) :
    check_8c6fef6b2cdb_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8c6fef6b2cdb_27, and_assoc]
example : (check_8c6fef6b2cdb_27 false false false false, check_8c6fef6b2cdb_27 false false false true, check_8c6fef6b2cdb_27 true false false false) =
    (false, true, true) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文
第十条　林木种质资源库、林木种质资源保护区、林木种质资源保护地以及林木种质资源保护点内禁止下列行为：
（一）擅自采集、采伐林木种质资源；
（二）擅自引进外来物种；
（三）倾倒、堆置垃圾或者其他有毒有害废弃物、排放废气、污水；
（四）露天采矿、挖砂、取土；
（五）开垦、狩猎、放牧、烧荒；
（六）其他破坏林木种质资源的行为。
禁止行为 · 「林木种质资源库、林木种质资源保护区、林木种质资源保护地以及林木种质资源保护点内禁止下列行为：」
-/
def check_bf9b91065aed_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bf9b91065aed_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bf9b91065aed_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bf9b91065aed_10, and_assoc]
example : (check_bf9b91065aed_10 false false false false false false, check_bf9b91065aed_10 false false false false false true, check_bf9b91065aed_10 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文
第二十条　经审定通过的林木良种，由省林木品种审定委员会颁发林木良种证，并由省人民政府林业主管部门公告，可以在适宜的生态区域内推广使用。
未通过林木良种审定但生产确需使用的，应当经省林木品种审定委员会认定，并由省人民政府林业主管部门公告，可以在认定的有效期和区域内作为林木良种使用。
审定或者认定的林木良种，有下列情形之一的，经原审定委员会审核确认后，可以撤销审定或者认定，由原公告部门发布公告，停止推广、销售：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）以欺骗、伪造实验数据等不正当方式通过审定或者认定的；
（三）其他不宜继续推广、销售的情形的。
任一情形 · 「审定或者认定的林木良种，有下列情形之一的，经原审定委员会审核确认后，可以撤销审定或者认定，由原公告部门发布公告，停止推广、销售：」
-/
def check_bf9b91065aed_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf9b91065aed_20 (x1 x2 x3 : Bool) :
    check_bf9b91065aed_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf9b91065aed_20, and_assoc]
example : (check_bf9b91065aed_20 false false false, check_bf9b91065aed_20 false false true, check_bf9b91065aed_20 true false false) =
    (false, true, true) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文
第四十五条　林业主管部门和所属种苗管理机构及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，由其所在单位或者上级主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）从事种苗生产、经营活动的；
（二）对具备条件的申请者不按时核发林木种苗的生产经营许可证的；
（三）对不具备条件的申请者核发林木种苗的生产经营许可证的；
（四）超越职权核发林木种苗的生产经营许可证的；
（五）其他未依照本条例规定履行职责的违法行为。
任一情形 · 「林业主管部门和所属种苗管理机构及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，由其所在单位或者上级主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_bf9b91065aed_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bf9b91065aed_45 (x1 x2 x3 x4 x5 : Bool) :
    check_bf9b91065aed_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bf9b91065aed_45, and_assoc]
example : (check_bf9b91065aed_45 false false false false false, check_bf9b91065aed_45 false false false false true, check_bf9b91065aed_45 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文
第四十六条　违反本条例第十条、第十二条规定，破坏林木种质资源或者未按照林业部门确定的林木种质资源的种类、数量进行采集采伐的，由县级以上人民政府林业主管部门责令停止违法行为，没收林木种质资源和违法所得，并处以五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_bf9b91065aed_46 := inBand 500000 5000000
theorem rule_bf9b91065aed_46 (fen : Nat) :
    check_bf9b91065aed_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_bf9b91065aed_46 499999, check_bf9b91065aed_46 500000, check_bf9b91065aed_46 5000000, check_bf9b91065aed_46 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文
第四十七条　违反本条例第十七条、第二十条规定，有下列行为之一的，由县级以上人民政府林业主管部门责令停止违法行为，没收违法所得和林木种苗，并处以二万元以上二十万元以下罚款：
（一）应当审定或者认定而未审定或者认定的林木种苗作为良种进行推广、销售的；
（二）审定或者认定公告规定的适宜区域以外的区域作为林木良种推广、销售的；
（三）推广、销售应当停止推广、销售的林木良种的。
任一情形 · 「违反本条例第十七条、第二十条规定，有下列行为之一的，由县级以上人民政府林业主管部门责令停止违法行为，没收违法所得和林木种苗，并处以二万元以上二十万元以下罚款：」
-/
def check_bf9b91065aed_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf9b91065aed_47 (x1 x2 x3 : Bool) :
    check_bf9b91065aed_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf9b91065aed_47, and_assoc]
example : (check_bf9b91065aed_47 false false false, check_bf9b91065aed_47 false false true, check_bf9b91065aed_47 true false false) =
    (false, true, true) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文
第四十八条　违反本条例第二十六条、第二十八条规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，处以二千元以上二万元以下罚款：
（一）生产经营档案未报所在地县级人民政府林业主管部门备案的；
（二）销售的林木种苗没有使用说明的；
（三）互联网销售林木种苗未在销售网页明显位置显示林木种苗的生产经营许可证、质量检验证书、检疫证明、标签和使用说明的。
任一情形 · 「违反本条例第二十六条、第二十八条规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，处以二千元以上二万元以下罚款：」
-/
def check_bf9b91065aed_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf9b91065aed_48 (x1 x2 x3 : Bool) :
    check_bf9b91065aed_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf9b91065aed_48, and_assoc]
example : (check_bf9b91065aed_48 false false false, check_bf9b91065aed_48 false false true, check_bf9b91065aed_48 true false false) =
    (false, true, true) := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文
第五十条　本条例自2026年1月15日起施行。
施行日 · 「本条例自2026年1月15日起施行。」
-/
def check_97a7792f7b11_50 := reached 20260115
theorem rule_97a7792f7b11_50 (d : Nat) (h : check_97a7792f7b11_50 d) (later : Nat) (le : d ≤ later) :
    check_97a7792f7b11_50 later := reached_later h le
example : ¬ check_97a7792f7b11_50 20260114 ∧ check_97a7792f7b11_50 20260115 := by
  unfold check_97a7792f7b11_50 reached
  decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第三十六条　在森林公园内禁止下列行为：
(一)损坏花草；
(二)乱扔垃圾；
(三)采挖花草、树根(兜)；
(四)污损、损坏林木及其标识、公共服务设施、设备；
(五)燃放烟花爆竹、焚烧香蜡纸烛、在非吸烟区吸烟；
(六)乱搭乱建建筑物、构筑物和乱拉乱接电源线；
(七)新建、改建坟墓；
(八)法律，法规禁止的其他行为。
禁止行为 · 「在森林公园内禁止下列行为：」
-/
def check_3449659e2555_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3449659e2555_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3449659e2555_36 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3449659e2555_36, and_assoc]
example : (check_3449659e2555_36 false false false false false false false false, check_3449659e2555_36 false false false false false false false true, check_3449659e2555_36 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第三十八条　有下列情形之一的，原批准设立森林公园的林业行政主管部门有权撤销设立森林公园的行政许可：
(一)主要景区的林地被依法变更为非林地的；
(二)未依法变更隶属关系或者流转经营权的；
(三)不能按照本条例规定履行保护森林资源义务的。
任一情形 · 「有下列情形之一的，原批准设立森林公园的林业行政主管部门有权撤销设立森林公园的行政许可：」
-/
def check_3449659e2555_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3449659e2555_38 (x1 x2 x3 : Bool) :
    check_3449659e2555_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3449659e2555_38, and_assoc]
example : (check_3449659e2555_38 false false false, check_3449659e2555_38 false false true, check_3449659e2555_38 true false false) =
    (false, true, true) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第三十九条　违反本条例第十条规定，未经批准设立森林公园的，由县级以上人民政府林业行政主管部门责令限期改正，没收违法所得；逾期不改正的，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_3449659e2555_39 := inBand 1000000 3000000
theorem rule_3449659e2555_39 (fen : Nat) :
    check_3449659e2555_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3449659e2555_39 999999, check_3449659e2555_39 1000000, check_3449659e2555_39 3000000, check_3449659e2555_39 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第四十条　违反本条例第二十二条规定，依法由县级以上人民政府有关行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_3449659e2555_40 := inBand 1000000 5000000
theorem rule_3449659e2555_40 (fen : Nat) :
    check_3449659e2555_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3449659e2555_40 999999, check_3449659e2555_40 1000000, check_3449659e2555_40 5000000, check_3449659e2555_40 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第四十一条　违反本条例第二十八条第二款规定，在森林公园内开展影视拍摄、大型文艺演出等活动搭建的场景设施在活动结束后未及时拆除，影响场地原貌恢复的，由县级以上人民政府林业行政主管部门责令限期改正；逾期不改正的，处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_3449659e2555_41 := inBand 500000 3000000
theorem rule_3449659e2555_41 (fen : Nat) :
    check_3449659e2555_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3449659e2555_41 499999, check_3449659e2555_41 500000, check_3449659e2555_41 3000000, check_3449659e2555_41 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第四十二条　违反本条例第三十二条规定，经营者未在危险地段和游客可能遭受伤害的区域设置安全保护设施或者警示标识的，由县级以上人民政府林业行政主管部门责令限期改正；逾期不改正的，处以5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_3449659e2555_42 := inBand 500000 1000000
theorem rule_3449659e2555_42 (fen : Nat) :
    check_3449659e2555_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3449659e2555_42 499999, check_3449659e2555_42 500000, check_3449659e2555_42 1000000, check_3449659e2555_42 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第四十三条　违反本条例第三十六条第(一)项、第(二)项规定的，由县级以上人民政府林业行政主管部门责令停止违法行为并改正，可处以50元以上300元以下罚款；造成损失的，依法赔偿损失。
违反本条例第三十六条第(三)项至第(五)项规定的，由县级以上人民政府林业行政主管部门责令停止违法行为，可处以100元以上1000元以下罚款；造成损失的；依法赔偿损失。
违反本条例第三十六条第(六)项、第(七)项规定的，由县级以上人民政府有关行政主管部门责令停止违法行为，限期恢复原状，可处以1000元以上1万元以下罚款。
罚款区间 · 「50元以上300元以下罚款」
-/
def check_3449659e2555_43 := inBand 5000 30000
theorem rule_3449659e2555_43 (fen : Nat) :
    check_3449659e2555_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_3449659e2555_43 4999, check_3449659e2555_43 5000, check_3449659e2555_43 30000, check_3449659e2555_43 30001) =
    (false, true, true, false) := by decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文
第二十九条　县级以上人民政府林业、自然资源等主管部门及其他行政机关工作人员有下列行为之一，尚不构成犯罪的，依法给予处分：
（一）违法批准森林、林木、林地流转的；
（二）不依法登记、颁发不动产权属证书或者林权证的；
（三）利用职权擅自更改不动产权属证书或者林权证书的；
（四）妨碍森林、林木、林地所有权人或者使用权人依法行使流转自主权的；
（五）拒绝或者限制流转当事人查询、复制与其流转相关的登记资料的；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「县级以上人民政府林业、自然资源等主管部门及其他行政机关工作人员有下列行为之一，尚不构成犯罪的，依法给予处分：」
-/
def check_99079c04de67_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_99079c04de67_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_99079c04de67_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_99079c04de67_29, and_assoc]
example : (check_99079c04de67_29 false false false false false false, check_99079c04de67_29 false false false false false true, check_99079c04de67_29 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文
第十六条　森林防火期内，因防治病虫鼠害、冻害、抢修设备等特殊情况确需野外用火的，应当具备下列条件并向县级人民政府或者其委托的林业主管部门提出用火申请：
（一）火险等级三级以下；
（二）开设必要的防火隔离带；
（三）有用火责任人监管用火现场；
（四）预备有应急扑火力量，有扑火及清灭余火工具；
（五）落实其他相关的安全措施。
对符合条件的用火申请，审批机关应当在10日内作出同意用火许可决定，并及时将用火许可情况通报当地的乡镇人民政府、街道办事处。对不具备许可条件的，作出不予许可的书面决定并说明理由。
日数余量 · 「10日内」
-/
def check_ac5a545a3520_16 := remaining .day 10
theorem rule_ac5a545a3520_16 (used : Nat) :
    (∃ r : Int, check_ac5a545a3520_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ac5a545a3520_16 .day 9, check_ac5a545a3520_16 .day 10, check_ac5a545a3520_16 .day 11, check_ac5a545a3520_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文
第四十二条　违反本条例规定，有下列行为之一，未引起森林火灾的，乡、镇人民政府可以责令其停止违法行为，提请有管辖权的县级以上人民政府林业主管部门给予警告，对个人并处200元以上1000元以下罚款，对单位并处1万元以上2万元以下罚款；引起森林火灾尚不构成犯罪的，责令限期更新造林，对个人处以1000元以上3000元以下罚款，对单位处以1万元以上5万元以下罚款：
（一）架设输电线路、电信线路和铺设石油天然气输送管道等，产权单位未采取防火措施的；
（二）森林防火期内在森林防火区外可能引发森林火灾的区域内用火之前未告知所在地村（居）民委员会，进行烧灰积肥等农业生产性用火的；
（三）携带火种和易燃易爆物品进入森林防火区的；
（四）其他野外违规用火的。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_ac5a545a3520_42 := inBand 20000 100000
theorem rule_ac5a545a3520_42 (fen : Nat) :
    check_ac5a545a3520_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ac5a545a3520_42 19999, check_ac5a545a3520_42 20000, check_ac5a545a3520_42 100000, check_ac5a545a3520_42 100001) =
    (false, true, true, false) := by decide

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文
第四十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，给予警告，对个人并处以200元以上2000元以下罚款，对单位并处以2000元以上5000元以下罚款：
（一）森林防火期内，进入森林防火区的机动车辆未安装防火装置的；
（二）森林高火险期内，未经批准擅自进入森林高火险区活动的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，给予警告，对个人并处以200元以上2000元以下罚款，对单位并处以2000元以上5000元以下罚款：」
-/
def check_ac5a545a3520_44 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ac5a545a3520_44 (x1 x2 : Bool) :
    check_ac5a545a3520_44 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ac5a545a3520_44]
example : (check_ac5a545a3520_44 false false, check_ac5a545a3520_44 false true, check_ac5a545a3520_44 true false) =
    (false, true, true) := by decide

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文
第五十三条　国家机关、残疾人联合会及其工作人员在履行职责中，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未优先开展残疾儿童抢救性治疗和康复服务的；
（二）未对6周岁以下残疾儿童免费提供康复指导、医疗康复、辅助器具适配康复服务的；
（三）未按照规定发放特殊教育津贴的；
（四）贪污、挪用、截留、私分残疾人就业保障金或者其他专项用于残疾人事业经费的；
（五）不按照国家和本省规定核发和管理残疾人证的；
（六）其他不履行或者不认真履行残疾人权益保障职责，导致残疾人权益受到侵犯的，或者滥用职权、玩忽职守、徇私舞弊、索贿受贿的。
任一情形 · 「国家机关、残疾人联合会及其工作人员在履行职责中，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0cb752a9e8f6_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0cb752a9e8f6_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0cb752a9e8f6_53 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0cb752a9e8f6_53, and_assoc]
example : (check_0cb752a9e8f6_53 false false false false false false, check_0cb752a9e8f6_53 false false false false false true, check_0cb752a9e8f6_53 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文
第十三条　医疗保健机构进行产前诊断时，对有下列情形之一的应当给予医学指导：
（一）出生过某种遗传病患儿或者夫妻一方为某种遗传病患者的；
（二）夫妻一方为染色体异常的；
（三）早孕阶段曾服用致畸药物或者有病毒感染史等致畸因素的；
（四）原因不明多次流产、死胎、死产的；
（五）医学上认为其他需要指导的情况。
任一情形 · 「医疗保健机构进行产前诊断时，对有下列情形之一的应当给予医学指导：」
-/
def check_2cdefc8ea881_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2cdefc8ea881_13 (x1 x2 x3 x4 x5 : Bool) :
    check_2cdefc8ea881_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2cdefc8ea881_13, and_assoc]
example : (check_2cdefc8ea881_13 false false false false false, check_2cdefc8ea881_13 false false false false true, check_2cdefc8ea881_13 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文
第十六条　违反本条例，有下列行为之一的，由县级人民政府责令限期改正；
逾期不改的，强制其履行兵役义务，并可处以100元以上1000元以下罚款：
（一）应当参加民兵组织、预备役部队而拒绝参加的；
（二）应当进行预备役登记而拒绝、逃避登记的；
（三）民兵、预备役人员拒绝、逃避军事训练和执行任务的。
民兵、预备役人员拒绝、逃避执行应急任务的，由县级人民政府强制其履行义务，并可处以500元以上1000元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_c1eca703cd1d_16 := inBand 10000 100000
theorem rule_c1eca703cd1d_16 (fen : Nat) :
    check_c1eca703cd1d_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_c1eca703cd1d_16 9999, check_c1eca703cd1d_16 10000, check_c1eca703cd1d_16 100000, check_c1eca703cd1d_16 100001) =
    (false, true, true, false) := by decide

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文
第五十条　违反本条例第二十七条第一款规定，未安装分户、分类、分项用电计量装置的，由县级以上人民政府住房和城乡建设行政主管部门责令限期改正；逾期不改的，处以10万元以上20万元以下罚款。
违反本条例第二十七条第三款规定，未定期维护、维修、检定用电计量装置，导致用电计量装置不能正常使用的，由县级以上人民政府住房和城乡建设行政主管部门责令限期改正；逾期不改的，处以1万元以上2万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_0149c14be79d_50 := inBand 10000000 20000000
theorem rule_0149c14be79d_50 (fen : Nat) :
    check_0149c14be79d_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_0149c14be79d_50 9999999, check_0149c14be79d_50 10000000, check_0149c14be79d_50 20000000, check_0149c14be79d_50 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文
第十九条　禁止下列危害或者可能危害民用航空安全的行为：
（一）无有效机场控制区通行证件进入机场控制区；
（二）随意穿越航空器跑道、滑行道、机坪；
（三）携带危险品进入航站楼、乘坐航空器，或者在托运行李、货物、邮件中夹带危险品；
（四）非法拦截或者强行登、占航空器；
（五）擅自在航空器、机坪或者廊桥内滞留，影响航空器正常运行；
（六）冲击机坪，冲击、堵塞安检、登机、应急、货运、消防等通道；
（七）攀（钻）越、损毁机场围界设施以及其他安全防护设施；
（八）在机场控制区内狩猎、放牧、晾晒农作物、教练驾驶车辆、燃放烟花爆竹和不按照规定使用警报器具；
（九）谎报险情，制造混乱；
（十）其他危害或者可能危害民用航空安全的行为。
禁止行为 · 「禁止下列危害或者可能危害民用航空安全的行为：」
-/
def check_c16980c9bd82_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c16980c9bd82_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c16980c9bd82_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c16980c9bd82_19, and_assoc]
example : (check_c16980c9bd82_19 false false false false false false false false false false, check_c16980c9bd82_19 false false false false false false false false false true, check_c16980c9bd82_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文
第二十九条　机场地区禁止下列扰乱或者妨碍机场公共秩序的行为：
（一）破坏标志、标牌、电子显示屏等引导性标识；
（二）损坏公用电话、路灯、邮筒等公共设施；
（三）燃放烟花爆竹；
（四）强迫旅客、货主接受服务；
（五）擅自设摊经营、兜售物品；
（六）其他扰乱或者妨碍机场公共秩序的行为。
禁止行为 · 「机场地区禁止下列扰乱或者妨碍机场公共秩序的行为：」
-/
def check_c16980c9bd82_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c16980c9bd82_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c16980c9bd82_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c16980c9bd82_29, and_assoc]
example : (check_c16980c9bd82_29 false false false false false false, check_c16980c9bd82_29 false false false false false true, check_c16980c9bd82_29 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文
第三十四条　机场地区禁止下列违反道路桥梁管理规定的行为：
（一）擅自堆放物品或者敷设、架设管线，装置其他设施；
（二）擅自占道作业、插竖标牌、拉线栽杆、停放车辆；
（三）侵占、拆毁或者损坏道路、桥梁分隔栏杆、花坛护栏、道路标牌等设施；
（四）挖砂、取土；
（五）其他违反法律、法规和规章有关道路桥梁管理规定的行为。
禁止行为 · 「机场地区禁止下列违反道路桥梁管理规定的行为：」
-/
def check_c16980c9bd82_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c16980c9bd82_34 (x1 x2 x3 x4 x5 : Bool) :
    check_c16980c9bd82_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c16980c9bd82_34, and_assoc]
example : (check_c16980c9bd82_34 false false false false false, check_c16980c9bd82_34 false false false false true, check_c16980c9bd82_34 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文
第三十五条　机场地区禁止下列违反绿化管理的行为：
（一）侵占绿地；
（二）擅自变更绿地用途；
（三）临时使用绿地但未按照规定的时间归还；
（四）损坏园林绿化设施；
（五）非法移植、采伐树木；
（六）违反规定在机场绿地内放牧、焚烧；
（七）其他违反法律、法规和规章有关绿化管理的行为。
禁止行为 · 「机场地区禁止下列违反绿化管理的行为：」
-/
def check_c16980c9bd82_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c16980c9bd82_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c16980c9bd82_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c16980c9bd82_35, and_assoc]
example : (check_c16980c9bd82_35 false false false false false false false, check_c16980c9bd82_35 false false false false false false true, check_c16980c9bd82_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文
第三十六条　机场地区禁止下列违反场容卫生管理的行为：
（一）随地吐痰、便溺，乱扔杂物，乱倒污物；
（二）擅自在建（构）筑物、公共设施以及树木上涂写、刻画或者未经批准悬挂、张贴宣传品等物品；
（三）不履行卫生责任区清扫保洁义务或者不按照规定清运、处理垃圾和污物；
（四）建筑工地不设置护栏或者不作遮挡，随意倾倒、抛撒、堆放建筑垃圾或者竣工后不及时清理和平整场地；
（五）擅自设置户外广告设施或者建造建（构）筑物；
（六）在非吸烟区吸烟；
（七）其他违反法律、法规和规章有关环境卫生管理规定的行为。
禁止行为 · 「机场地区禁止下列违反场容卫生管理的行为：」
-/
def check_c16980c9bd82_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c16980c9bd82_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c16980c9bd82_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c16980c9bd82_36, and_assoc]
example : (check_c16980c9bd82_36 false false false false false false false, check_c16980c9bd82_36 false false false false false false true, check_c16980c9bd82_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文
第三十七条　机场地区禁止下列违反环境保护管理的行为：
（一）焚烧产生大量烟雾、烟尘及其他有毒、有害、废弃的物质；
（二）施工、运输、装卸和生产中产生大量粉尘、扬尘；
（三）任意排放油类、酸液、碱液和未经消毒处理的含病原体的污水；
（四）其他违反法律、法规和规章中有关环境保护管理规定的行为。
禁止行为 · 「机场地区禁止下列违反环境保护管理的行为：」
-/
def check_c16980c9bd82_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c16980c9bd82_37 (x1 x2 x3 x4 : Bool) :
    check_c16980c9bd82_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c16980c9bd82_37, and_assoc]
example : (check_c16980c9bd82_37 false false false false, check_c16980c9bd82_37 false false false true, check_c16980c9bd82_37 true false false false) =
    (false, true, true) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文
第四十一条　在机场地区进行作业的施工单位应当按照机场场容管理要求，在施工现场周围设置围墙、围栏以及明显的工程指示标牌和安全警示标志，并采取有效措施防止施工对交通、场容和环境的影响。
项目建设单位应当在竣工验收后二十日内，将其地下隐蔽或者架空工程的线路走向、埋深、转折点位置等管网综合平面图报机场管理机构备案。
日数余量 · 「二十日内」
-/
def check_c16980c9bd82_41 := remaining .day 20
theorem rule_c16980c9bd82_41 (used : Nat) :
    (∃ r : Int, check_c16980c9bd82_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c16980c9bd82_41 .day 19, check_c16980c9bd82_41 .day 20, check_c16980c9bd82_41 .day 21, check_c16980c9bd82_41 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文
第三十五条　民营经济组织有下列情形之一的，县级以上人民政府可以给予支持：
（一）获批建设国家级和省级创新平台的；
（二）自主创新进行技术研发，或者与各类高等学校、科研机构等联合进行技术研发，取得重大科技成果或者促进重大科技成果转化的；
（三）参与国家重大科技项目攻关和重点领域产业关键共性技术研发的；
（四）主导制定国际标准、国家标准、行业标准、地方标准的。
任一情形 · 「民营经济组织有下列情形之一的，县级以上人民政府可以给予支持：」
-/
def check_8717252db81a_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8717252db81a_35 (x1 x2 x3 x4 : Bool) :
    check_8717252db81a_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8717252db81a_35, and_assoc]
example : (check_8717252db81a_35 false false false false, check_8717252db81a_35 false false false true, check_8717252db81a_35 true false false false) =
    (false, true, true) := by decide

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文
第六十四条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_8717252db81a_64 := reached 20260701
theorem rule_8717252db81a_64 (d : Nat) (h : check_8717252db81a_64 d) (later : Nat) (le : d ≤ later) :
    check_8717252db81a_64 later := reached_later h le
example : ¬ check_8717252db81a_64 20260630 ∧ check_8717252db81a_64 20260701 := by
  unfold check_8717252db81a_64 reached
  decide

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文
第二十四条　有下列行为之一，由县以上气象主管机构予以警告，责令限期改正，并可处以1000元以上1万元以下罚款；情节严重的，可处以1万元以上3万元以下罚款：
（一）违反本条例第七条第一款规定，未按照国家有关规定向当地气象主管机构汇交气候资源监测资料的；
（二）违反本条例第十条第二款规定，向社会发布气候变化影响及气候资源公报的；
（三）违反本条例第二十一条规定，未按照规定进行气候可行性论证或者未经国家有关机构认可从事气候可行性论证的。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_d084b077a4f8_24 := inBand 100000 1000000
theorem rule_d084b077a4f8_24 (fen : Nat) :
    check_d084b077a4f8_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d084b077a4f8_24 99999, check_d084b077a4f8_24 100000, check_d084b077a4f8_24 1000000, check_d084b077a4f8_24 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文
第二十五条　气象主管机构、有关部门及其工作人员在气候资源开发利用和保护工作中有下列行为之一，尚不构成犯罪的，依法给予行政处分：
（一）在气候资源监测、分析、评估、区划及编制气候资源开发利用和保护规划中弄虚作假的；
（二） 对不符合法定条件的事项予以批准、核准或者备案的；
（三）因玩忽职守导致气候资源区划、评估报告、气候变化影响和气候资源公报、气候可行性论证报告等出现重大错误的；
（四）对违法行为不查处或者查处不力，造成严重后果的；
（五）不履行其他职责的。
任一情形 · 「气象主管机构、有关部门及其工作人员在气候资源开发利用和保护工作中有下列行为之一，尚不构成犯罪的，依法给予行政处分：」
-/
def check_d084b077a4f8_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d084b077a4f8_25 (x1 x2 x3 x4 x5 : Bool) :
    check_d084b077a4f8_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d084b077a4f8_25, and_assoc]
example : (check_d084b077a4f8_25 false false false false false, check_d084b077a4f8_25 false false false false true, check_d084b077a4f8_25 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文
第三十条　违反本条例第九条、第十条、第十一条规定，在气象探测环境保护范围内实施危害或者影响气象探测环境和设施活动的，由县级以上气象主管机构予以警告，责令停止违法行为，限期拆除、恢复原状或者采取其他补救措施，并可处以1000元以上1万元以下罚款；情节严重的，并可处以1万元以上5万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_f284913e1242_30 := inBand 100000 1000000
theorem rule_f284913e1242_30 (fen : Nat) :
    check_f284913e1242_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f284913e1242_30 99999, check_f284913e1242_30 100000, check_f284913e1242_30 1000000, check_f284913e1242_30 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文
第三十一条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构予以警告，责令限期改正，并可处以1000元以上1万元以下罚款；情节严重的，并可处以1万元以上5万元以下罚款：
（一）在气象台站的探测环境和设施保护范围内，未经气象主管机构批准新建、扩建、改建建设工程的；
（二）向社会发布、转发非气象主管机构所属的气象台站提供的气象信息，刊播非适时的气象预报、警报的；
（三）从事城乡规划、国家重点建设项目、重大区域性经济开发项目和大型气候资源开发利用项目的设计、建设以及大气环境影响评价，使用不符合国家气象技术标准的气象资料的。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_f284913e1242_31 := inBand 100000 1000000
theorem rule_f284913e1242_31 (fen : Nat) :
    check_f284913e1242_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f284913e1242_31 99999, check_f284913e1242_31 100000, check_f284913e1242_31 1000000, check_f284913e1242_31 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文
第二十八条　油库、气库、弹药库、化学品仓库、烟花爆竹、石化等易燃易爆建设工程和场所，雷电易发区内的矿区、旅游景点或者投入使用的建（构）筑物、设施等需要单独安装雷电防护装置的场所，以及雷电风险高且没有防雷标准规范、需要进行特殊论证的大型项目，防雷装置设计应当经县级以上气象主管机构审核。
气象主管机构应当自收到防雷装置设计审核申请之日起15日内出具审核意见。对符合国家规定的防雷技术规范和标准的，应当予以批准；对不符合的，作出不予批准的书面决定并说明理由。
房屋建筑工程和市政基础设施工程防雷装置设计审核、竣工验收许可，由住房城乡建设部门与建筑工程施工图审查、竣工验收备案合并进行。
公路、水路、铁路、民航、水利、电力、核电、通信等专业建设工程防雷管理，由各专业部门负责。
日数余量 · 「自收到防雷装置设计审核申请之日起15日内」
-/
def check_4b4f544c5e69_28 := remaining .day 15
theorem rule_4b4f544c5e69_28 (used : Nat) :
    (∃ r : Int, check_4b4f544c5e69_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4b4f544c5e69_28 .day 14, check_4b4f544c5e69_28 .day 15, check_4b4f544c5e69_28 .day 16, check_4b4f544c5e69_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文
第三十条　违反本条例第十条规定，尚不构成犯罪的，由县级以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处以1000元以上1万元以下罚款；逾期不改或者造成严重影响的，处以1万元以上5万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_4b4f544c5e69_30 := inBand 100000 1000000
theorem rule_4b4f544c5e69_30 (fen : Nat) :
    check_4b4f544c5e69_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4b4f544c5e69_30 99999, check_4b4f544c5e69_30 100000, check_4b4f544c5e69_30 1000000, check_4b4f544c5e69_30 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文
第三十一条　违反本条例第十五条第二款、第十六条第二款、第三款规定，尚不构成犯罪的，由县级以上气象主管机构责令限期改正，处以1000元以上1万元以下罚款；逾期不改或者造成严重影响的，处以1万元以上5万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_4b4f544c5e69_31 := inBand 100000 1000000
theorem rule_4b4f544c5e69_31 (fen : Nat) :
    check_4b4f544c5e69_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4b4f544c5e69_31 99999, check_4b4f544c5e69_31 100000, check_4b4f544c5e69_31 1000000, check_4b4f544c5e69_31 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文
第三十二条　有下列行为之一，尚不构成犯罪的，由县级以上气象主管机构给予警告，责令限期改正；逾期不改的，处以3000元以上3万元以下罚款；给他人造成损失的，依法承担赔偿责任：
（一）应当安装防雷装置拒不安装的；
（二）防雷装置设计未经县级以上气象主管机构审核施工的；
（三）未按照审核同意的防雷装置设计施工的；
（四）变更和修改防雷装置设计未经重新审核的；
（五）防雷装置竣工后未经县级以上气象主管机构验收的。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_4b4f544c5e69_32 := inBand 300000 3000000
theorem rule_4b4f544c5e69_32 (fen : Nat) :
    check_4b4f544c5e69_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_4b4f544c5e69_32 299999, check_4b4f544c5e69_32 300000, check_4b4f544c5e69_32 3000000, check_4b4f544c5e69_32 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第十七条　在水利工程保护范围内，禁止下列影响工程运行和危害工程安全的行为：
（一）生产、加工、储存或者销售易燃易爆、剧毒、放射性等危险物品；
（二）爆破、打井、钻探；
（三）兴建涵洞、开挖隧洞、开采矿产资源影响工程蓄水和安全；
（四）其他可能影响工程运行或者危害工程安全的行为。
禁止行为 · 「在水利工程保护范围内，禁止下列影响工程运行和危害工程安全的行为：」
-/
def check_7a1225cc6167_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7a1225cc6167_17 (x1 x2 x3 x4 : Bool) :
    check_7a1225cc6167_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7a1225cc6167_17, and_assoc]
example : (check_7a1225cc6167_17 false false false false, check_7a1225cc6167_17 false false false true, check_7a1225cc6167_17 true false false false) =
    (false, true, true) := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第十八条　在水利工程管理范围内，除执行本条例第十七条规定外，禁止下列行为：
（一）建设影响工程正常运行或者危害工程安全的建筑物、构筑物及设施；
（二）开渠、挖塘、采石、取土、开采地下资源、葬坟、炸鱼；
（三）倾倒、堆放影响工程正常运行或者危害工程安全的弃渣、弃土或者其他废弃物；
（四）在土坝坝面或者坝坡放牧；
（五）在水库溢洪道和排涝、输水渠道内设置影响行洪和输水的障碍物或者种植林木和高秆作物。
禁止行为 · 「在水利工程管理范围内，除执行本条例第十七条规定外，禁止下列行为：」
-/
def check_7a1225cc6167_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7a1225cc6167_18 (x1 x2 x3 x4 x5 : Bool) :
    check_7a1225cc6167_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7a1225cc6167_18, and_assoc]
example : (check_7a1225cc6167_18 false false false false false, check_7a1225cc6167_18 false false false false true, check_7a1225cc6167_18 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第二十六条　违反本条例第十七条规定的，由县级人民政府水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并按照以下规定处罚：
（一）违反第一项规定的，处三万元以上五万元以下的罚款；
（二）违反第二项、第三项规定的，处一万元以上三万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_7a1225cc6167_26 := inBand 3000000 5000000
theorem rule_7a1225cc6167_26 (fen : Nat) :
    check_7a1225cc6167_26 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_7a1225cc6167_26 2999999, check_7a1225cc6167_26 3000000, check_7a1225cc6167_26 5000000, check_7a1225cc6167_26 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第二十七条　违反本条例第十八条规定的，由县级人民政府水行政主管部门或者有关行政部门责令限期拆除，恢复原状或者采取补救措施，处以罚款：
（一）违反第一项规定的，处一万元以上四万元以下的罚款；
（二）违反第二项规定的，处一万元以上二万元以下的罚款；
（三）违反第三项、第四项、第五项规定的，处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上四万元以下的罚款」
-/
def check_7a1225cc6167_27 := inBand 1000000 4000000
theorem rule_7a1225cc6167_27 (fen : Nat) :
    check_7a1225cc6167_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 3000000 :=
  offset_iff 1000000 4000000 fen (by decide)
example : (check_7a1225cc6167_27 999999, check_7a1225cc6167_27 1000000, check_7a1225cc6167_27 4000000, check_7a1225cc6167_27 4000001) =
    (false, true, true, false) := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第二十八条　违反本条例第十九条规定的，由县级人民政府水行政主管部门责令停止违法行为，恢复原状，处一千元以上二万元以下的罚款。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_7a1225cc6167_28 := inBand 100000 2000000
theorem rule_7a1225cc6167_28 (fen : Nat) :
    check_7a1225cc6167_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_7a1225cc6167_28 99999, check_7a1225cc6167_28 100000, check_7a1225cc6167_28 2000000, check_7a1225cc6167_28 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第三十条　违反本条例第二十一条规定，擅自占用水利工程或者在水利工程管理范围内建设项目及开展经营活动，擅自占用农灌水源或者从水库、引水、提水工程内取水、截水以及改变水利工程原有功能、综合调度方案的，由县级人民政府水行政主管部门责令停止违法行为，对个人处一千元以上五千元以下的罚款，对单位处一万元以上八万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_7a1225cc6167_30 := inBand 100000 500000
theorem rule_7a1225cc6167_30 (fen : Nat) :
    check_7a1225cc6167_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7a1225cc6167_30 99999, check_7a1225cc6167_30 100000, check_7a1225cc6167_30 500000, check_7a1225cc6167_30 500001) =
    (false, true, true, false) := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第三十二条　违反本条例规定，国家机关及其工作人员，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人给予处分：
（一）违反水利工程调度规程造成危害的；
（二）供水水质不符合国家规定标准而继续供水的；
（三）不按照规定收取水费或者截留、挪用水费的；
（四）不履行监督检查职责的；
（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，国家机关及其工作人员，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人给予处分：」
-/
def check_7a1225cc6167_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7a1225cc6167_32 (x1 x2 x3 x4 x5 : Bool) :
    check_7a1225cc6167_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7a1225cc6167_32, and_assoc]
example : (check_7a1225cc6167_32 false false false false false, check_7a1225cc6167_32 false false false false true, check_7a1225cc6167_32 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文
第四十二条　水行政主管部门或者其他有关行政主管部门及其工作人员，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可决定或者办理批准文件的；
（二）发现违法行为或者接到对违法行为的举报不予查处的；
（三）弄虚作假、滥用职权、徇私舞弊、玩忽职守的；
（四）不履行其他职责的。
任一情形 · 「水行政主管部门或者其他有关行政主管部门及其工作人员，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_3fbbf88a4ed3_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3fbbf88a4ed3_42 (x1 x2 x3 x4 : Bool) :
    check_3fbbf88a4ed3_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3fbbf88a4ed3_42, and_assoc]
example : (check_3fbbf88a4ed3_42 false false false false, check_3fbbf88a4ed3_42 false false false true, check_3fbbf88a4ed3_42 true false false false) =
    (false, true, true) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第十七条　有下列情形之一的，生态环境主管部门应当暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表：
（一）未完成重点水污染物减排任务的；
（二）未达到规定水生态环境质量目标的；
（三）未完成限期达标规划的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，生态环境主管部门应当暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表：」
-/
def check_065fd24002b8_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_065fd24002b8_17 (x1 x2 x3 x4 : Bool) :
    check_065fd24002b8_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_065fd24002b8_17, and_assoc]
example : (check_065fd24002b8_17 false false false false, check_065fd24002b8_17 false false false true, check_065fd24002b8_17 true false false false) =
    (false, true, true) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第二十六条　在饮用水水源准保护区禁止下列行为：
（一）擅自建设排污口；
（二）新建、扩建在严重污染水体清单内的建设项目；
（三）改建增加排污量的建设项目；
（四）破坏水源涵养林、护岸林等与水源保护相关植被的活动；
（五）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（六）炸鱼、电鱼、毒鱼，用非法渔具捕鱼；
（七）生产、销售、使用含磷洗涤剂；
（八）从事网箱养殖、围栏养殖、投饵养殖、施肥养殖；
（九）其他破坏水环境的行为。
禁止行为 · 「在饮用水水源准保护区禁止下列行为：」
-/
def check_065fd24002b8_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_065fd24002b8_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_065fd24002b8_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_065fd24002b8_26, and_assoc]
example : (check_065fd24002b8_26 false false false false false false false false false, check_065fd24002b8_26 false false false false false false false false true, check_065fd24002b8_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第二十七条　在饮用水水源二级保护区除执行本条例第二十六条规定外，还禁止下列行为：
（一）建设排污口；
（二）新建、改建、扩建有污染的建设项目；
（三）设置装卸垃圾、粪便、油渍和有毒物品的码头；
（四）葬坟、掩埋动物尸体；
（五）设置油库；
（六）经营有污染物排放的餐饮、住宿和娱乐场所；
（七）建设畜禽养殖场，敞养、放养畜禽；
（八）建设产生污染的建筑物、构筑物；
（九）采矿。
禁止行为 · 「在饮用水水源二级保护区除执行本条例第二十六条规定外，还禁止下列行为：」
-/
def check_065fd24002b8_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_065fd24002b8_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_065fd24002b8_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_065fd24002b8_27, and_assoc]
example : (check_065fd24002b8_27 false false false false false false false false false, check_065fd24002b8_27 false false false false false false false false true, check_065fd24002b8_27 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第二十八条　在饮用水水源一级保护区除执行本条例第二十六条、第二十七条规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）设置与供水需要无关的码头和停靠船舶；
（三）从事旅游、垂钓、捕捞、游泳、水上运动和其他可能污染水体的活动。
禁止行为 · 「在饮用水水源一级保护区除执行本条例第二十六条、第二十七条规定外，还禁止下列行为：」
-/
def check_065fd24002b8_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_065fd24002b8_28 (x1 x2 x3 : Bool) :
    check_065fd24002b8_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_065fd24002b8_28, and_assoc]
example : (check_065fd24002b8_28 false false false, check_065fd24002b8_28 false false true, check_065fd24002b8_28 true false false) =
    (false, true, true) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第七十三条　违反本条例第十九条第二款、第三款规定的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_065fd24002b8_73 := inBand 2000000 20000000
theorem rule_065fd24002b8_73 (fen : Nat) :
    check_065fd24002b8_73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_065fd24002b8_73 1999999, check_065fd24002b8_73 2000000, check_065fd24002b8_73 20000000, check_065fd24002b8_73 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第七十四条　第三方在水污染防治设施运营活动中弄虚作假或者具有重大过失造成水环境污染和生态破坏的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，有许可证的吊销许可证，禁止从事水污染防治设施运营业务，报经有批准权的人民政府批准，责令停业、关闭。
有前款规定情形的，由生态环境主管部门对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款，五年内禁止从事前款规定的业务；情节严重的，十年内禁止从事前款规定的业务。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_065fd24002b8_74 := inBand 10000000 50000000
theorem rule_065fd24002b8_74 (fen : Nat) :
    check_065fd24002b8_74 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_065fd24002b8_74 9999999, check_065fd24002b8_74 10000000, check_065fd24002b8_74 50000000, check_065fd24002b8_74 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第七十五条　违反本条例第二十五条规定设置取水口的，县级以上人民政府水行政主管部门应当责令限期整改；逾期不整改的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_065fd24002b8_75 := inBand 2000000 10000000
theorem rule_065fd24002b8_75 (fen : Nat) :
    check_065fd24002b8_75 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_065fd24002b8_75 1999999, check_065fd24002b8_75 2000000, check_065fd24002b8_75 10000000, check_065fd24002b8_75 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第七十六条　违反本条例第二十六条第七项规定生产含磷洗涤剂的，责令停止生产，处一万元以上十万元以下的罚款；销售含磷洗涤剂的，处一千元以上一万元以下的罚款。
违反第八项规定的，处三千元以上三万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_065fd24002b8_76 := inBand 1000000 10000000
theorem rule_065fd24002b8_76 (fen : Nat) :
    check_065fd24002b8_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_065fd24002b8_76 999999, check_065fd24002b8_76 1000000, check_065fd24002b8_76 10000000, check_065fd24002b8_76 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第七十七条　违反本条例第二十七条第三项、第五项、第七项、第八项规定的，由县级以上人民政府责令拆除或者关闭，并由生态环境主管部门处十万元以上五十万元以下的罚款。
违反第六项规定的，由生态环境主管部门责令停业，处一万元以上五万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_065fd24002b8_77 := inBand 10000000 50000000
theorem rule_065fd24002b8_77 (fen : Nat) :
    check_065fd24002b8_77 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_065fd24002b8_77 9999999, check_065fd24002b8_77 10000000, check_065fd24002b8_77 50000000, check_065fd24002b8_77 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第七十九条　违反本条例第三十三条规定的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_065fd24002b8_79 := inBand 2000000 20000000
theorem rule_065fd24002b8_79 (fen : Nat) :
    check_065fd24002b8_79 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_065fd24002b8_79 1999999, check_065fd24002b8_79 2000000, check_065fd24002b8_79 20000000, check_065fd24002b8_79 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第八十条　违反本条例第三十五条规定，造成地下水污染的，由生态环境、水行政、国土资源等主管部门依照各自职责责令限期改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_065fd24002b8_80 := inBand 2000000 20000000
theorem rule_065fd24002b8_80 (fen : Nat) :
    check_065fd24002b8_80 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_065fd24002b8_80 1999999, check_065fd24002b8_80 2000000, check_065fd24002b8_80 20000000, check_065fd24002b8_80 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第八十一条　违反本条例第四十五条第一款规定的，由生态环境主管部门责令改正，没收违法所得，处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_065fd24002b8_81 := inBand 5000000 20000000
theorem rule_065fd24002b8_81 (fen : Nat) :
    check_065fd24002b8_81 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_065fd24002b8_81 4999999, check_065fd24002b8_81 5000000, check_065fd24002b8_81 20000000, check_065fd24002b8_81 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第八十二条　违反本条例第四十七条规定，污水处理单位处置后的污泥不符合国家标准，或者对污泥去向等未进行跟踪、建立台帐的，由城镇排水主管部门责令改正，给予警告；造成严重后果的，并处十万元以上二十万元以下的罚款；拒不改正的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_065fd24002b8_82 := inBand 10000000 20000000
theorem rule_065fd24002b8_82 (fen : Nat) :
    check_065fd24002b8_82 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_065fd24002b8_82 9999999, check_065fd24002b8_82 10000000, check_065fd24002b8_82 20000000, check_065fd24002b8_82 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第八十三条　违反本条例第五十三条第二款规定的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第五十三条第三款规定的，由生态环境主管部门责令限期治理，可以处一万元以上五万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_065fd24002b8_83 := inBand 10000000 100000000
theorem rule_065fd24002b8_83 (fen : Nat) :
    check_065fd24002b8_83 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_065fd24002b8_83 9999999, check_065fd24002b8_83 10000000, check_065fd24002b8_83 100000000, check_065fd24002b8_83 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第八十四条　违反本条例规定，造成环境污染、生态破坏事故的，除依法承担赔偿责任外，由生态环境主管部门责令限期采取治理措施，适用本条第二款、第三款的规定处以罚款；对直接负责的主管人员和其他直接责任人员可以处上一年度从本企业事业单位取得收入百分之五十以下的罚款；对造成重大或者特别重大环境污染、生态破坏事故的，报经有批准权的人民政府批准，责令停业、关闭。未按照要求采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
对造成一般环境污染、生态破坏事故的，处三十万元以上一百万元以下的罚款；对造成较大环境污染、生态破坏事故的，处一百万元以上二百万元以下的罚款；对造成重大环境污染、生态破坏事故的，处二百万元以上一千万元以下的罚款；对造成特别重大环境污染、生态破坏事故的，处一千万元以上二千万元以下的罚款。
发生环境污染、生态破坏事故，情节特别严重、影响特别恶劣的，生态环境主管部门可以按照前款罚款数额的二倍以上五倍以下对负有责任的企业事业单位或者其他生产经营者处以罚款。
罚款区间 · 「三十万元以上一百万元以下的罚款」
-/
def check_065fd24002b8_84 := inBand 30000000 100000000
theorem rule_065fd24002b8_84 (fen : Nat) :
    check_065fd24002b8_84 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 70000000 :=
  offset_iff 30000000 100000000 fen (by decide)
example : (check_065fd24002b8_84 29999999, check_065fd24002b8_84 30000000, check_065fd24002b8_84 100000000, check_065fd24002b8_84 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第八十五条　违反本条例规定，因发生事故或者其他突发性事件，造成或者可能造成环境污染、生态破坏事件，有下列情形之一的，由生态环境主管部门或者其他负有水污染防治监督管理职责的部门责令改正，处以罚款：
（一）未及时通报或者报告；
（二）未立即采取有效措施或者逃逸；
（三）未采取必要应对措施，造成生态灾害危害扩大。
有前款第一项情形的，处五万元以上五十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下的罚款，并可以暂扣或者吊销相关任职资格许可；有前款第二项、第三项情形之一的，处二十万元以上二百万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_065fd24002b8_85 := inBand 5000000 50000000
theorem rule_065fd24002b8_85 (fen : Nat) :
    check_065fd24002b8_85 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_065fd24002b8_85 4999999, check_065fd24002b8_85 5000000, check_065fd24002b8_85 50000000, check_065fd24002b8_85 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第八十六条　违反《中华人民共和国生态环境法典》以及本条例规定排放水污染物，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并提请县级以上人民政府责令停产整顿、关闭；对排污单位主要负责人处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_065fd24002b8_86 := inBand 5000000 10000000
theorem rule_065fd24002b8_86 (fen : Nat) :
    check_065fd24002b8_86 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_065fd24002b8_86 4999999, check_065fd24002b8_86 5000000, check_065fd24002b8_86 10000000, check_065fd24002b8_86 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第八十七条　国家机关及其工作人员在水污染防治工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）应当暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表而未暂停审批的；
（二）发现违法行为或者接到对违法行为的举报后未依法进行处理的；
（三）引进高污染、高环境风险的项目的；
（四）未按照规定制定水污染事件应急预案，或者未按照应急预案的要求采取措施的；
（五）未依法履行信息公开义务的；
（六）未及时开展地下水污染修复工作的；
（七）其他不依法履行职责的行为。
任一情形 · 「国家机关及其工作人员在水污染防治工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_065fd24002b8_87 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_065fd24002b8_87 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_065fd24002b8_87 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_065fd24002b8_87, and_assoc]
example : (check_065fd24002b8_87 false false false false false false false, check_065fd24002b8_87 false false false false false false true, check_065fd24002b8_87 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文
第三十八条　县级以上人民政府水行政主管部门和其他主管部门、水资源保护监测和水工程运行管理单位的直接主管人员和其他直接责任人员，违反本条例规定，有下列行为之一，尚不构成犯罪的，依法给予处分：
（一）发现破坏、污染水资源的违法行为或者接到违法行为的举报后不予查处的；
（二）发现重大水污染事故或者隐患，未履行报告、通报或者通知职责，造成严重后果的；
（三）未按照批准程序擅自调整水功能区划的；
（四）拒绝向有关行政主管部门提供水资源保护监测数据和资料的；
（五）未按照规定进行水量、水质、水位监测的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「县级以上人民政府水行政主管部门和其他主管部门、水资源保护监测和水工程运行管理单位的直接主管人员和其他直接责任人员，违反本条例规定，有下列行为之一，尚不构成犯罪的，依法给予处分：」
-/
def check_1f2bc661ef49_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f2bc661ef49_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f2bc661ef49_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f2bc661ef49_38, and_assoc]
example : (check_1f2bc661ef49_38 false false false false false false, check_1f2bc661ef49_38 false false false false false true, check_1f2bc661ef49_38 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第二十四条　禁止下列危害航道通航安全的行为：
（一）在航道内设置渔具或者水产养殖设施的；
（二）在航道和航道保护范围内倾倒砂石、泥土、垃圾以及其他废弃物的；
（三）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油、船舶维修、捕鱼等，影响通航建筑物正常运行的；
（四）危害航道设施安全的；
（五）其他危害航道通航安全的行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_0b4121f8d584_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0b4121f8d584_24 (x1 x2 x3 x4 x5 : Bool) :
    check_0b4121f8d584_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0b4121f8d584_24, and_assoc]
example : (check_0b4121f8d584_24 false false false false false, check_0b4121f8d584_24 false false false false true, check_0b4121f8d584_24 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第二十九条　取得港口经营许可，应当具备下列条件：
（一）有固定的经营场所；
（二）有与经营范围、规模相适应的设施、设备、专业技术人员、管理人员；
（三）法律、法规规定的其他条件。
全部条件 · 「取得港口经营许可，应当具备下列条件：」
-/
def check_0b4121f8d584_29 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_0b4121f8d584_29 (x1 x2 x3 : Bool) :
    check_0b4121f8d584_29 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_0b4121f8d584_29, and_assoc]
example : (check_0b4121f8d584_29 true true true, check_0b4121f8d584_29 true true false, check_0b4121f8d584_29 false true true) =
    (true, false, false) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第四十四条　有下列情形之一的，渡船不得开航：
（一）风力超过渡船抗风等级、能见度不良、水位超过停航封渡水位线等可能危及渡运安全的恶劣天气、水文条件的；
（二）渡船超载或者积载不当可能危及渡运安全的；
（三）渡船存在可能影响航行安全的缺陷，且未按规定纠正的；
（四）发现易燃、易爆等危险品和乘客同船混载，或者装运危险品的车辆和客运车辆同船混载的；
（五）发生乘客打架斗殴、寻衅滋事等可能危及渡运安全的；
（六）渡船船员、渡工配备不符合规定要求的。
任一情形 · 「有下列情形之一的，渡船不得开航：」
-/
def check_0b4121f8d584_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0b4121f8d584_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0b4121f8d584_44 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0b4121f8d584_44, and_assoc]
example : (check_0b4121f8d584_44 false false false false false false, check_0b4121f8d584_44 false false false false false true, check_0b4121f8d584_44 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第五十条　违反本条例第四十六条规定，在通航水域或者岸线上进行有关作业或者活动未经批准的，由县级以上人民政府交通运输主管部门责令改正，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_0b4121f8d584_50 := inBand 500000 5000000
theorem rule_0b4121f8d584_50 (fen : Nat) :
    check_0b4121f8d584_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0b4121f8d584_50 499999, check_0b4121f8d584_50 500000, check_0b4121f8d584_50 5000000, check_0b4121f8d584_50 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第四十三条　违反本条例第二十八条第一项至第五项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，排除障碍或者采取其他补救措施，可以处五千元以上五万元以下的罚款。
违反第二十八条第六项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取治理措施，没收违法所得；危及河道安全的，对个人处一千元以上一万元以下的罚款，对单位处二万元以上二十万元以下的罚款。
违反第二十八条第八项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，可以处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_e26f067e61cc_43 := inBand 500000 5000000
theorem rule_e26f067e61cc_43 (fen : Nat) :
    check_e26f067e61cc_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e26f067e61cc_43 499999, check_e26f067e61cc_43 500000, check_e26f067e61cc_43 5000000, check_e26f067e61cc_43 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第四十四条　违反本条例第二十九条规定，在河道管理范围内进行未经批准的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，没收违法所得，并可以处警告或者一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e26f067e61cc_44 := inBand 1000000 5000000
theorem rule_e26f067e61cc_44 (fen : Nat) :
    check_e26f067e61cc_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e26f067e61cc_44 999999, check_e26f067e61cc_44 1000000, check_e26f067e61cc_44 5000000, check_e26f067e61cc_44 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第四十五条　违反本条例第三十条第一款规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处以警告，并可以处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
违反第三十条第二款规定的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，处以警告，对个人并可以处一百元以上一千元以下的罚款，对单位并可以处一千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e26f067e61cc_45 := inBand 1000000 5000000
theorem rule_e26f067e61cc_45 (fen : Nat) :
    check_e26f067e61cc_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e26f067e61cc_45 999999, check_e26f067e61cc_45 1000000, check_e26f067e61cc_45 5000000, check_e26f067e61cc_45 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第四十六条　违反本条例第三十一条第二款规定，在涵、闸、泵站、水库、水电站安全警戒区内捕（钓）鱼的，由县级以上人民政府水行政主管部门责令停止违法行为，可以处二百元以上一千元以下的罚款。
违反第三十一条第二款规定停泊船舶的，由县级以上人民政府水行政主管部门责令停止违法行为，可以处一千元以上五千元以下的罚款。
违反第三十一条第二款规定建设水上设施的，由县级以上人民政府水行政主管部门责令停止违法行为，限期拆除，可以处五千元以上一万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_e26f067e61cc_46 := inBand 20000 100000
theorem rule_e26f067e61cc_46 (fen : Nat) :
    check_e26f067e61cc_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e26f067e61cc_46 19999, check_e26f067e61cc_46 20000, check_e26f067e61cc_46 100000, check_e26f067e61cc_46 100001) =
    (false, true, true, false) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第四十七条　未依法取得采砂许可擅自在河道管理范围内采砂的，或者在禁止采砂区和禁止采砂期从事采砂活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下的罚款；货值金额不足十万元的，并处二十万元以上二百万元以下的罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_e26f067e61cc_47 := inBand 20000000 200000000
theorem rule_e26f067e61cc_47 (fen : Nat) :
    check_e26f067e61cc_47 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_e26f067e61cc_47 19999999, check_e26f067e61cc_47 20000000, check_e26f067e61cc_47 200000000, check_e26f067e61cc_47 200000001) =
    (false, true, true, false) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第四十八条　违反本条例第三十六条第一款规定，从事河道采砂的单位或者个人未按照规定设立公示牌或者警示标志的，由县级以上人民政府水行政主管部门责令限期改正，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_e26f067e61cc_48 := inBand 50000 500000
theorem rule_e26f067e61cc_48 (fen : Nat) :
    check_e26f067e61cc_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e26f067e61cc_48 49999, check_e26f067e61cc_48 50000, check_e26f067e61cc_48 500000, check_e26f067e61cc_48 500001) =
    (false, true, true, false) := by decide

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文
第九条　有下列情形之一的，当事人申请法律援助不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（五）因突发重大自然灾害、事故灾难导致生活出现暂时困难，正在接受政府临时救济，需要主张相关民事权益；
（六）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一的，当事人申请法律援助不受经济困难条件的限制：」
-/
def check_be512f61fbd4_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_be512f61fbd4_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_be512f61fbd4_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_be512f61fbd4_9, and_assoc]
example : (check_be512f61fbd4_9 false false false false false false, check_be512f61fbd4_9 false false false false false true, check_be512f61fbd4_9 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文
第二十四条　法律援助经费由法律援助机构负责管理和使用，并接受财政、审计部门的监督。
法律援助机构应当按照有关规定，对审查符合要求的法律援助案件，在2个月内向法律援助人员支付法律援助补贴，任何单位和个人不得截留、挪用；并在补贴发放后30日内按照有关规定一案一卷统一归档管理。
法律援助补贴的标准，由省人民政府司法行政部门会同同级财政部门，根据本省经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等确定，并实行动态调整。
日数余量 · 「30日内」
-/
def check_be512f61fbd4_24 := remaining .day 30
theorem rule_be512f61fbd4_24 (used : Nat) :
    (∃ r : Int, check_be512f61fbd4_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_be512f61fbd4_24 .day 29, check_be512f61fbd4_24 .day 30, check_be512f61fbd4_24 .day 31, check_be512f61fbd4_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文
第二十五条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_be512f61fbd4_25 := reached 20230301
theorem rule_be512f61fbd4_25 (d : Nat) (h : check_be512f61fbd4_25 d) (later : Nat) (le : d ≤ later) :
    check_be512f61fbd4_25 later := reached_later h le
example : ¬ check_be512f61fbd4_25 20230228 ∧ check_be512f61fbd4_25 20230301 := by
  unfold check_be512f61fbd4_25 reached
  decide

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文
第三十一条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_5b26eb0e5cc7_31 := reached 20210301
theorem rule_5b26eb0e5cc7_31 (d : Nat) (h : check_5b26eb0e5cc7_31 d) (later : Nat) (le : d ≤ later) :
    check_5b26eb0e5cc7_31 later := reached_later h le
example : ¬ check_5b26eb0e5cc7_31 20210228 ∧ check_5b26eb0e5cc7_31 20210301 := by
  unfold check_5b26eb0e5cc7_31 reached
  decide

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文
第五十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_67148e06e594_53 := reached 20250101
theorem rule_67148e06e594_53 (d : Nat) (h : check_67148e06e594_53 d) (later : Nat) (le : d ≤ later) :
    check_67148e06e594_53 later := reached_later h le
example : ¬ check_67148e06e594_53 20241231 ∧ check_67148e06e594_53 20250101 := by
  unfold check_67148e06e594_53 reached
  decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第二十三条　经营者以收取预付款方式提供商品或者服务的，应当与消费者订立书面合同，约定商品或者服务的具体内容、价款或者费用、余额查询渠道、预付款退还方式、违约责任等事项。
经营者收取预付款后，应当按照与消费者的约定提供商品或者服务，不得降低商品或者服务质量，不得任意加价。经营者未按照约定提供商品或者服务的，应当按照消费者的要求履行约定或者退还预付款。
经营者与消费者对退还预付款未约定或者约定不明的，消费者有权自支付预付款之日起七日内要求退款，经营者应当自消费者提出退款之日起五日内退还预付款，消费者因支付预付款获得的赠品或者赠送的服务应当退还或者支付合理价款。未兑付商品或者提供服务的，经营者应当一次性退还已支付的全部预付款；已兑付商品或者提供服务的，经营者可以扣除其为提供商品或者服务已经产生的合理费用。
经营者出现重大经营风险，有可能影响经营者按照合同约定或者交易习惯正常提供商品或者服务的，应当停止收取预付款。经营者决定停业或者迁移服务场所的，应当通过短信、电话等方式提前告知消费者，并提前三十日在其经营场所、网站、网店首页等的醒目位置公告经营者的有效联系方式等信息。消费者依照国家有关规定或者合同约定，有权要求经营者继续履行提供商品或者服务的义务，或者要求退还未消费的预付款余额。
日数余量 · 「自支付预付款之日起七日内」
-/
def check_e89378e5bdcf_23 := remaining .day 7
theorem rule_e89378e5bdcf_23 (used : Nat) :
    (∃ r : Int, check_e89378e5bdcf_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e89378e5bdcf_23 .day 6, check_e89378e5bdcf_23 .day 7, check_e89378e5bdcf_23 .day 8, check_e89378e5bdcf_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第二十六条　经营者提供的商品或者服务不符合质量要求的，消费者可以依照国家规定、当事人约定退货，或者要求经营者履行更换、修理等义务。没有国家规定和当事人约定的，消费者可以自收到商品之日起七日内退货；七日后符合法定解除合同条件的，消费者可以及时退货，不符合法定解除合同条件的，可以要求经营者履行更换、修理等义务。
依照前款规定进行退货、更换、修理的，经营者应当承担运输等必要费用。
经营者履行更换义务的，应当免费为消费者调换相同型号、规格的商品；经营者无相同型号、规格商品的，消费者可以要求退货，经营者应当退货，并不得收取折旧费及其他费用。
日数余量 · 「自收到商品之日起七日内」
-/
def check_e89378e5bdcf_26 := remaining .day 7
theorem rule_e89378e5bdcf_26 (used : Nat) :
    (∃ r : Int, check_e89378e5bdcf_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e89378e5bdcf_26 .day 6, check_e89378e5bdcf_26 .day 7, check_e89378e5bdcf_26 .day 8, check_e89378e5bdcf_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第二十七条　经营者对消费者提出的修理、更换、重作、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，应当按照法律、法规规定或者约定履行，不得故意拖延或者无理拒绝。
经营者有下列情形之一并超过十五日的，视为故意拖延或者无理拒绝：
（一）经有关行政部门依法认定为不合格商品，自消费者提出退货要求之日起未退货的；
（二）自国家规定、当事人约定期满之日起或者不符合质量要求的自消费者提出要求之日起，无正当理由拒不履行修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失等义务的。
任一情形 · 「经营者有下列情形之一并超过十五日的，视为故意拖延或者无理拒绝：」
-/
def check_e89378e5bdcf_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e89378e5bdcf_27 (x1 x2 : Bool) :
    check_e89378e5bdcf_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e89378e5bdcf_27]
example : (check_e89378e5bdcf_27 false false, check_e89378e5bdcf_27 false true, check_e89378e5bdcf_27 true false) =
    (false, true, true) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第三十三条　珠宝玉石饰品经营者，应当诚信经营，清晰、醒目标明产品的品名、规格、等级、计价单位、价格、生产企业名称和地址、原材料来源地等信息。
珠宝玉石饰品经营者，不得有下列行为：
（一）用注胶、镀膜、覆膜或者染色处理的饰品冒充天然珠宝玉石饰品进行销售；
（二）用人造宝石、合成宝石、再造宝石、仿宝石饰品冒充天然珠宝玉石饰品进行销售；
（三）用拼合珠宝玉石饰品冒充单体珠宝玉石饰品进行销售；
（四）虚假宣传珠宝玉石饰品的原材料来源地、等级、生产企业名称和地址、功效等；
（五）违反法律、法规和国家规定的其他行为。
禁止行为 · 「珠宝玉石饰品经营者，不得有下列行为：」
-/
def check_e89378e5bdcf_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e89378e5bdcf_33 (x1 x2 x3 x4 x5 : Bool) :
    check_e89378e5bdcf_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e89378e5bdcf_33, and_assoc]
example : (check_e89378e5bdcf_33 false false false false false, check_e89378e5bdcf_33 false false false false true, check_e89378e5bdcf_33 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第五十四条　消费者和经营者发生消费争议向市场监管部门或者其他有关行政部门投诉的，应当提供真实身份信息，有明确的被投诉人、具体的投诉请求和事实依据。
有关行政部门应当自收到投诉之日起七个工作日内，予以处理；投诉不属于权限范围内的，应当及时转交有处理权限的部门，并告知消费者。投诉涉及多个部门的，由主要责任部门牵头处理；主要责任部门不明确的，由各部门依据职责权限分别处理；多部门均有处理权限的，由先收到投诉的部门处理。投诉涉及跨区域且不属于权限范围内的，应当及时将投诉信息转交相关区域的有关部门。对不符合规定的投诉决定不予受理的，应当告知消费者不予受理的理由和其他解决争议的途径。
有关行政部门受理投诉后，消费者和经营者同意调解的，有关行政部门应当依据职责及时调解，并在受理之日起六十日内调解完毕；调解不成的应当终止调解。调解过程中需要鉴定、检测的，鉴定、检测时间不计算在六十日内。
工作日数余量 · 「自收到投诉之日起七个工作日内」
-/
def check_e89378e5bdcf_54 := remaining .workday 7
theorem rule_e89378e5bdcf_54 (used : Nat) :
    (∃ r : Int, check_e89378e5bdcf_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e89378e5bdcf_54 .workday 6, check_e89378e5bdcf_54 .workday 7, check_e89378e5bdcf_54 .workday 8, check_e89378e5bdcf_54 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第六十三条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_e89378e5bdcf_63 := reached 20260901
theorem rule_e89378e5bdcf_63 (d : Nat) (h : check_e89378e5bdcf_63 d) (later : Nat) (le : d ≤ later) :
    check_e89378e5bdcf_63 later := reached_later h le
example : ¬ check_e89378e5bdcf_63 20260831 ∧ check_e89378e5bdcf_63 20260901 := by
  unfold check_e89378e5bdcf_63 reached
  decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文
第六十五条　有下列行为之一的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款：
（一）违反本条例第三十三条第一款规定，未对自动消防系统进行全面检测的；
（二）违反本条例第三十六条规定，未对消防设施操作场地、消防器材摆放地点、疏散通道、安全出口实行划线标识管理的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_662daf1c56b6_65 := inBand 100000 500000
theorem rule_662daf1c56b6_65 (fen : Nat) :
    check_662daf1c56b6_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_662daf1c56b6_65 99999, check_662daf1c56b6_65 100000, check_662daf1c56b6_65 500000, check_662daf1c56b6_65 500001) =
    (false, true, true, false) := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文
第六十七条　违反本条例第三十七条第一项至第四项规定的，由消防救援机构责令改正；逾期未改正的，对单位处五千元以上五万元以下罚款；对个人处警告或者五十元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_662daf1c56b6_67 := inBand 500000 5000000
theorem rule_662daf1c56b6_67 (fen : Nat) :
    check_662daf1c56b6_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_662daf1c56b6_67 499999, check_662daf1c56b6_67 500000, check_662daf1c56b6_67 5000000, check_662daf1c56b6_67 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文
第六十八条　违反本条例第六十条规定，接到消防救援机构通知后逾期未整改的，对单位处五千元以上五万元以下罚款；对个人处警告或者五十元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_662daf1c56b6_68 := inBand 500000 5000000
theorem rule_662daf1c56b6_68 (fen : Nat) :
    check_662daf1c56b6_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_662daf1c56b6_68 499999, check_662daf1c56b6_68 500000, check_662daf1c56b6_68 5000000, check_662daf1c56b6_68 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文
第七十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_662daf1c56b6_72 := reached 20250501
theorem rule_662daf1c56b6_72 (d : Nat) (h : check_662daf1c56b6_72 d) (later : Nat) (le : d ≤ later) :
    check_662daf1c56b6_72 later := reached_later h le
example : ¬ check_662daf1c56b6_72 20250430 ∧ check_662daf1c56b6_72 20250501 := by
  unfold check_662daf1c56b6_72 reached
  decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文
第十九条　从事捕捞作业实行许可证制度。申请捕捞许可证，按照下列权限进行审查：
（一）在县（市、区、特区）内水域从事捕捞作业的，由作业所在地县级人民政府渔业行政主管部门审批；
（二）跨县（市、区、特区）从事捕捞作业的，由跨行政区域有关县级人民政府渔业行政主管部门协商审批，或者由其共同的上一级人民政府渔业行政主管部门审批；
（三）因教学、科研等特殊需要在禁渔期、禁渔区和水生生物保护区、水产种质资源保护区、鱼类自然保护区等进行捕捞的，或者捕捞珍贵和国家重点保护的水生野生动物的，由省人民政府渔业行政主管部门审批。
县级以上人民政府渔业行政主管部门应当自收到申请材料之日起20日内，对符合国家规定条件的，发放捕捞许可证；对不符合国家规定条件的，作出不予行政许可的书面决定并说明理由。
捕捞许可证不得买卖、出租和以其他形式转让，不得涂改、伪造、变造。
禁止围湖造田；重要的苗种基地和养殖场所不得围垦。
日数余量 · 「自收到申请材料之日起20日内」
-/
def check_b1f26de35566_19 := remaining .day 20
theorem rule_b1f26de35566_19 (used : Nat) :
    (∃ r : Int, check_b1f26de35566_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b1f26de35566_19 .day 19, check_b1f26de35566_19 .day 20, check_b1f26de35566_19 .day 21, check_b1f26de35566_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文
第二十四条　县级以上人民政府渔业行政主管部门及其工作人员，违反本条例规定，有下列行为之一，尚不构成犯罪的，依法给予行政处分：
（一）未履行监测、监督、检查等职责，造成严重后果的；
（二）未依法发放养殖证、水产苗种生产许可证和捕捞许可证的；
（三）未依法查处非法水产养殖和非法捕捞行为的；
（四）违反本法规定核发许可证、分配捕捞限额或者从事渔业生产经营活动的；
（五）未履行其他法定职责，并造成严重后果的。
任一情形 · 「县级以上人民政府渔业行政主管部门及其工作人员，违反本条例规定，有下列行为之一，尚不构成犯罪的，依法给予行政处分：」
-/
def check_b1f26de35566_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b1f26de35566_24 (x1 x2 x3 x4 x5 : Bool) :
    check_b1f26de35566_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b1f26de35566_24, and_assoc]
example : (check_b1f26de35566_24 false false false false false, check_b1f26de35566_24 false false false false true, check_b1f26de35566_24 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文
第二十六条　违反本条例规定，有下列行为之一的，由县级以上人民政府渔业行政主管部门按照以下规定给予处罚：
（一）未依法取得水产苗种生产许可证生产水产苗种的，责令停止生产，没收水产苗种和违法所得，并处1000元以上5万元以下罚款；
（二）引进未经检疫的水产苗种或者水生动物的，责令停止引进；依法补检；补检不合格的，在县级以上人民政府渔业行政主管部门的监督下，由货主作防疫消毒和其他无害化处理或者予以销毁；情节严重的，可并处1000元以上1万元以下罚款；
（三）向江河、湖泊等天然水域投放可育杂交种、转基因种或者其他不符合生态要求的水生生物物种，或者在水产种质资源保护区、有重要经济价值的水生生物的产卵场等水域投放其他水生生物物种的，责令停止投放，并处1000元以上1万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府渔业行政主管部门按照以下规定给予处罚：」
-/
def check_b1f26de35566_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b1f26de35566_26 (x1 x2 x3 : Bool) :
    check_b1f26de35566_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b1f26de35566_26, and_assoc]
example : (check_b1f26de35566_26 false false false, check_b1f26de35566_26 false false true, check_b1f26de35566_26 true false false) =
    (false, true, true) := by decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文
第二十七条　违反本条例规定，在禁渔期和禁渔区内有下列行为之一的，由县级以上人民政府渔业行政主管部门按照以下规定给予处罚：
（一）制造、销售禁用的渔具的，没收非法制造、销售的渔具和违法所得，并处以1万元以下的罚款；
（二）从事扎巢捕杀亲体或者其他危害渔业资源行为的，给予警告，责令改正，可并处100元以上1000元以下罚款；
（三）销售、收购非法捕捞的渔获物的，没收渔获物和违法所得，可并处相当于实物价值1倍以上5倍以下罚款。
任一情形 · 「违反本条例规定，在禁渔期和禁渔区内有下列行为之一的，由县级以上人民政府渔业行政主管部门按照以下规定给予处罚：」
-/
def check_b1f26de35566_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b1f26de35566_27 (x1 x2 x3 : Bool) :
    check_b1f26de35566_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b1f26de35566_27, and_assoc]
example : (check_b1f26de35566_27 false false false, check_b1f26de35566_27 false false true, check_b1f26de35566_27 true false false) =
    (false, true, true) := by decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文
第二十八条　违反本条例规定，瞒报、谎报或者阻碍他人报告水生动物疫情的，由县级以上人民政府渔业行政主管部门给予警告，可并处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_b1f26de35566_28 := inBand 50000 500000
theorem rule_b1f26de35566_28 (fen : Nat) :
    check_b1f26de35566_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b1f26de35566_28 49999, check_b1f26de35566_28 50000, check_b1f26de35566_28 500000, check_b1f26de35566_28 500001) =
    (false, true, true, false) := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文
第二十一条　在湿地保护范围内禁止下列行为：
（一）倾倒和堆置废弃物、排放有毒有害物质或者超标废水；
（二）擅自新建、改建、扩建建筑物和构筑物；
（三）非法捕捞鱼类及其他水生生物；
（四）擅自排放湿地蓄水或者修建阻水、排水设施，截断湿地与外围水系联系；
（五）擅自猎捕、采集国家和省重点保护的野生动植物，捡拾或者破坏野生鸟卵；
（六）擅自开垦、围垦、填埋、占用湿地或者改变湿地用途；
（七）擅自挖砂、采矿、取土、烧荒、采集泥炭或者泥炭藓、揭取草皮；
（八）其他破坏湿地及其生态功能的行为。
禁止行为 · 「在湿地保护范围内禁止下列行为：」
-/
def check_e9596a42e5c3_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e9596a42e5c3_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e9596a42e5c3_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e9596a42e5c3_21, and_assoc]
example : (check_e9596a42e5c3_21 false false false false false false false false, check_e9596a42e5c3_21 false false false false false false false true, check_e9596a42e5c3_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文
第三十二条　违反本条例规定，擅自排放湿地蓄水或者修建阻水、排水设施，截断湿地与外围水系联系的，由县级以上人民政府林业等有关主管部门按照职责分工责令停止违法行为，恢复原状或者采取补救措施，处三千元以上一万元以下的罚款。排干自然湿地或者永久性截断自然湿地水源的，由县级以上人民政府林业主管部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下的罚款；造成严重后果的，并处五十万元以上一百万元以下的罚款。
违反本条例规定，捡拾或者破坏野生鸟卵的，由县级以上人民政府林业主管部门责令停止违法行为，恢复原状或者采取补救措施，处一百元以上一千元以下的罚款；情节严重的，处一千元以上五千元以下的罚款。
违反本条例规定，开垦、围垦、填埋湿地的，由县级以上人民政府林业等有关主管部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下的罚款；破坏国家重要湿地的，并按照破坏湿地面积，处每平方米一千元以上一万元以下的罚款。擅自占用一般湿地或者改变一般湿地用途的，由县级以上人民政府林业等有关主管部门按照职责分工责令停止违法行为，恢复原状或者采取补救措施，按照违法占用湿地的面积，处每平方米三十元以上三百元以下的罚款。
违反本条例规定，采集泥炭藓、揭取草皮的，由县级以上人民政府林业等有关主管部门按照职责分工责令停止违法行为，恢复原状或者采取补救措施，处五百元以上五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款。开采泥炭的，由县级以上人民政府林业等有关主管部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并按照采挖泥炭体积，处每立方米二千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_e9596a42e5c3_32 := inBand 300000 1000000
theorem rule_e9596a42e5c3_32 (fen : Nat) :
    check_e9596a42e5c3_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_e9596a42e5c3_32 299999, check_e9596a42e5c3_32 300000, check_e9596a42e5c3_32 1000000, check_e9596a42e5c3_32 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文
第三十三条　县级以上人民政府林业行政主管部门、其他有关行政主管部门以及湿地保护管理机构及其工作人员，违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员给予处分：
（一）未按照规定制定和组织实施湿地保护规划的；
（二）未依法采取湿地保护措施的；
（三）对违法造成湿地严重污染制止不力的；
（四）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「县级以上人民政府林业行政主管部门、其他有关行政主管部门以及湿地保护管理机构及其工作人员，违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_e9596a42e5c3_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e9596a42e5c3_33 (x1 x2 x3 x4 : Bool) :
    check_e9596a42e5c3_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e9596a42e5c3_33, and_assoc]
example : (check_e9596a42e5c3_33 false false false false, check_e9596a42e5c3_33 false false false true, check_e9596a42e5c3_33 true false false false) =
    (false, true, true) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第十条　建设单位取得建设用地规划许可证之日起三十日内，应当向建设项目所在地县级人民政府住房和城乡建设主管部门申请划分物业管理区域。
建设单位在编制建设工程设计方案时，应当确定物业管理区域内的物业配套设施设备和物业服务用房。自然资源主管部门审查建设工程设计方案时，应当征求住房和城乡建设主管部门对物业管理区域内的配套设施设备和物业服务用房配置的意见。
建设单位应当将物业管理区域的范围、配套设施设备和物业服务用房位置及面积在房屋销售现场公示，并在房屋买卖合同中明示。
日数余量 · 「三十日内」
-/
def check_6294190bf7d2_10 := remaining .day 30
theorem rule_6294190bf7d2_10 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6294190bf7d2_10 .day 29, check_6294190bf7d2_10 .day 30, check_6294190bf7d2_10 .day 31, check_6294190bf7d2_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第二十条　物业管理区域内符合下列条件之一的，可以成立业主大会：
（一）已交付业主的专有部分面积占比达到物业管理区域内建筑物总建筑面积三分之二以上且已交付的业主人数占比达到物业管理区域内业主总人数的三分之二以上；
（二）自首套房屋交付业主之日起满两年且交付业主的房屋套数达到总套数百分之二十五以上。
建设单位应当自前款条件之一具备之日起三十日内，将房屋交付情况在物业管理区域内显著位置以及通过网络公示，并书面报告物业所在地县级人民政府住房和城乡建设主管部门、街道办事处或者乡镇人民政府。
日数余量 · 「自前款条件之一具备之日起三十日内」
-/
def check_6294190bf7d2_20 := remaining .day 30
theorem rule_6294190bf7d2_20 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6294190bf7d2_20 .day 29, check_6294190bf7d2_20 .day 30, check_6294190bf7d2_20 .day 31, check_6294190bf7d2_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第二十一条　符合本条例第二十条第一款规定条件之一的，物业管理区域内十人以上业主可以联名向物业所在地的街道办事处或者乡镇人民政府提出设立业主大会的书面报告。
街道办事处或者乡镇人民政府应当自收到书面报告之日起十日内对是否符合业主大会成立条件进行核实；经核实符合成立条件的，应当在收到书面报告之日起六十日内指导成立首次业主大会会议筹备组；经核实不符合成立条件的，应当书面说明情况，并在物业管理区域内显著位置以及通过网络公示。
首次业主大会会议筹备组由业主代表、街道办事处或者乡镇人民政府代表、居（村）民委员会代表等组成，人数为五人以上单数，其中业主代表人数不得低于筹备组总人数的二分之一。筹备组组长由街道办事处或者乡镇人民政府的代表担任，业主代表由街道办事处或者乡镇人民政府根据业主自荐或者联名推荐确定。筹备组成员名单及基本情况应当自确定之日起三日内在物业管理区域内显著位置以及通过网络公示。
日数余量 · 「自收到书面报告之日起十日内」
-/
def check_6294190bf7d2_21 := remaining .day 10
theorem rule_6294190bf7d2_21 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6294190bf7d2_21 .day 9, check_6294190bf7d2_21 .day 10, check_6294190bf7d2_21 .day 11, check_6294190bf7d2_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第三十三条　业主委员会应当自选举产生之日起七日内召开首次会议推选主任、副主任，并在三十日内提交下列资料向物业所在地街道办事处或者乡镇人民政府备案：
（一）业主大会会议记录和会议决定；
（二）管理规约和业主大会议事规则；
（三）首次业主委员会会议记录和会议决定；
（四）业主委员会成员和候补成员名单及基本情况。
备案材料齐备的，街道办事处或者乡镇人民政府应当自收到备案材料之日起十五日内出具备案证明，备案信息应当与物业所在地县级人民政府住房和城乡建设主管部门共享。
业主委员会可以持备案证明申请刻制业主大会和业主委员会印章，按照相关规定向金融机构申请开立账户。
业主委员会名称、成员、管理规约和业主大会议事规则发生变更的，业主委员会应当自变更之日起三十日内将变更内容书面报告备案单位。
日数余量 · 「自选举产生之日起七日内」
-/
def check_6294190bf7d2_33 := remaining .day 7
theorem rule_6294190bf7d2_33 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6294190bf7d2_33 .day 6, check_6294190bf7d2_33 .day 7, check_6294190bf7d2_33 .day 8, check_6294190bf7d2_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第三十四条　业主委员会履行下列职责：
（一）召集业主大会会议，向业主大会报告物业管理实施情况和业主委员会履职情况；
（二）代表业主与业主大会依法选聘的物业服务人签订物业服务合同，监督和协助物业服务合同的履行，与变更的物业服务人进行交接；
（三）及时收集和了解业主、物业使用人的意见和建议；
（四）监督管理规约的实施；
（五）执行业主大会的决定，履行业主大会赋予的其他职责。
业主委员会根据业主大会决定授权使用维修资金、公共收益支出等事项前，应当告知居（村）民委员会，并听取意见和建议。
业主委员会不按照业主大会议事规则的约定组织召开业主大会会议的，街道办事处或者乡镇人民政府应当责令其限期组织召开；逾期仍不组织召开的，街道办事处或者乡镇人民政府应当自限期届满之日起三十日内组织召开。
日数余量 · 「自限期届满之日起三十日内」
-/
def check_6294190bf7d2_34 := remaining .day 30
theorem rule_6294190bf7d2_34 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6294190bf7d2_34 .day 29, check_6294190bf7d2_34 .day 30, check_6294190bf7d2_34 .day 31, check_6294190bf7d2_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第三十六条　业主委员会应当在物业管理区域内显著位置以及通过网络向业主公示下列事项：
（一）管理规约、业主大会议事规则；
（二）物业服务合同或者自行管理方案；
（三）业主大会和业主委员会的决定；
（四）业主共有部分经营收支情况；
（五）维修资金的筹集和使用情况；
（六）业主大会和业主委员会工作经费、业主委员会成员工作补贴的开支情况；
（七）法律、法规规定和管理规约约定的其他事项。
前款第一项和第二项事项应当持续公示；第三项事项应当自作出决定之日起三日内公示，公示期不得少于三十日；其他事项应当每半年至少公示一次，公示期不得少于三十日。
日数余量 · 「自作出决定之日起三日内」
-/
def check_6294190bf7d2_36 := remaining .day 3
theorem rule_6294190bf7d2_36 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6294190bf7d2_36 .day 2, check_6294190bf7d2_36 .day 3, check_6294190bf7d2_36 .day 4, check_6294190bf7d2_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第三十七条　人数占比百分之二十以上的业主对本条例第三十六条第一款第四项至第六项有异议的，业主委员会应当在三十日内委托有相应资质的第三方机构进行审计，审计结果应当在物业管理区域内显著位置以及通过网络进行公示，并向街道办事处或者乡镇人民政府报告。
日数余量 · 「三十日内」
-/
def check_6294190bf7d2_37 := remaining .day 30
theorem rule_6294190bf7d2_37 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6294190bf7d2_37 .day 29, check_6294190bf7d2_37 .day 30, check_6294190bf7d2_37 .day 31, check_6294190bf7d2_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第三十九条　业主委员会成员出现空缺，设立业主委员会候补成员的，由候补成员按照得票多少依次递补。经候补成员递补后仍低于业主大会议事规则约定组成人数的，业主委员会应当在三十日内组织召开业主大会会议补选。
业主委员会拟集体辞职的，应当组织召开业主大会会议重新选举业主委员会，但在新一届业主委员会产生之前，应当继续履行业主委员会职责。
日数余量 · 「三十日内」
-/
def check_6294190bf7d2_39 := remaining .day 30
theorem rule_6294190bf7d2_39 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6294190bf7d2_39 .day 29, check_6294190bf7d2_39 .day 30, check_6294190bf7d2_39 .day 31, check_6294190bf7d2_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
