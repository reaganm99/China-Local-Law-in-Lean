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

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文
第九条　在万寿岩遗址保护范围内禁止实施下列行为：
（一）刻划、涂污或者以其他方式损坏文物；
（二）涂污、损坏以及擅自移动、拆除保护标志和界桩等遗址保护设施；
（三）存放易燃、易爆、易腐蚀物品；
（四）燃放烟花爆竹；
（五）采矿、开窑、挖山、毁林；
（六）打井、挖塘、开渠、建坟；
（七）野炊，焚烧祭祀品、树叶、荒草等；
（八）其他有损遗址保护的行为。
禁止行为 · 「在万寿岩遗址保护范围内禁止实施下列行为：」
-/
def check_c289e5bf08d1_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c289e5bf08d1_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c289e5bf08d1_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c289e5bf08d1_9, and_assoc]
example : (check_c289e5bf08d1_9 false false false false false false false false, check_c289e5bf08d1_9 false false false false false false false true, check_c289e5bf08d1_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文
第二十二条　在万寿岩遗址保护范围内实施禁止行为的，按照下列规定予以处罚：
（一）违反本条例第九条第一项、第二项规定的，由文物行政主管部门给予警告，并处五十元以上二百元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚；
（二）违反本条例第九条第三项、第四项规定的，由公安机关依法给予处罚；
（三）违反本条例第九条第六项规定的，由文物行政主管部门责令改正，处一千元以上五千元以下罚款；
（四）违反本条例第九条第七项规定的，由文物行政主管部门责令停止，处一百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c289e5bf08d1_22 := inBand 5000 20000
theorem rule_c289e5bf08d1_22 (fen : Nat) :
    check_c289e5bf08d1_22 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c289e5bf08d1_22 4999, check_c289e5bf08d1_22 5000, check_c289e5bf08d1_22 20000, check_c289e5bf08d1_22 20001) =
    (false, true, true, false) := by decide

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文
第二十六条　本条例自2017年10月1日起施行。
施行日 · 「本条例自2017年10月1日起施行。」
-/
def check_c289e5bf08d1_26 := reached 20171001
theorem rule_c289e5bf08d1_26 (d : Nat) (h : check_c289e5bf08d1_26 d) (later : Nat) (le : d ≤ later) :
    check_c289e5bf08d1_26 later := reached_later h le
example : ¬ check_c289e5bf08d1_26 20170930 ∧ check_c289e5bf08d1_26 20171001 := by
  unfold check_c289e5bf08d1_26 reached
  decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文
第十一条　山体保护规划是实施山体土地用途管制、山体资源保护、统筹山体利用活动的基本依据，不得随意修改。
有下列情形之一，确需修改山体保护规划的，由市自然资源主管部门提出修改方案，按照规划编制程序进行修改并向社会公布：
（一）国土空间总体规划调整或者修改的；
（二）因国家和省、市重大项目建设需要，确需修改的；
（三）其他依法应当修改的情形。
任一情形 · 「有下列情形之一，确需修改山体保护规划的，由市自然资源主管部门提出修改方案，按照规划编制程序进行修改并向社会公布：」
-/
def check_ff7e433215ed_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ff7e433215ed_11 (x1 x2 x3 : Bool) :
    check_ff7e433215ed_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ff7e433215ed_11, and_assoc]
example : (check_ff7e433215ed_11 false false false, check_ff7e433215ed_11 false false true, check_ff7e433215ed_11 true false false) =
    (false, true, true) := by decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文
第三十条　建设单位违反本条例第十七条规定，有下列行为之一的，由自然资源主管部门责令限期改正；逾期不改正的，责令停止生产、施工或者使用，情节较轻的处十万元以上二十万元以下罚款，情节较重的处二十万元以上五十万元以下罚款：
（一）未依法对建设工程进行地质灾害危险性评估的；
（二）配套建设的地质灾害治理工程未经验收或者验收不合格，主体工程即投入生产或者使用的。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_ff7e433215ed_30 := inBand 10000000 20000000
theorem rule_ff7e433215ed_30 (fen : Nat) :
    check_ff7e433215ed_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_ff7e433215ed_30 9999999, check_ff7e433215ed_30 10000000, check_ff7e433215ed_30 20000000, check_ff7e433215ed_30 20000001) =
    (false, true, true, false) := by decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文
第三十一条　本条例第二十二条第一款规定的修复治理责任主体，对其造成的地质灾害或者水土流失不进行修复治理的，由自然资源或者水行政主管部门责令限期治理，逾期不修复治理或者修复治理仍不符合要求的，由自然资源或者水行政主管部门组织修复治理，所需费用由修复治理责任主体承担；属于地质灾害逾期不修复治理或者修复治理仍不符合要求的，由自然资源主管部门并处十万元以上五十万元以下罚款，给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_ff7e433215ed_31 := inBand 10000000 50000000
theorem rule_ff7e433215ed_31 (fen : Nat) :
    check_ff7e433215ed_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_ff7e433215ed_31 9999999, check_ff7e433215ed_31 10000000, check_ff7e433215ed_31 50000000, check_ff7e433215ed_31 50000001) =
    (false, true, true, false) := by decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文
第三十二条　负有山体保护管理职责的国家机关有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）在山体保护范围内违法批准建设项目的；
（二）未履行山体修复治理监督管理职责的；
（三）未履行山体保护监测预警和巡查执法职责的；
（四）发现破坏山体的违法行为或者接到有关投诉举报，未依法及时调查处理的；
（五）法律法规规定的其他违法情形。
任一情形 · 「负有山体保护管理职责的国家机关有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_ff7e433215ed_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ff7e433215ed_32 (x1 x2 x3 x4 x5 : Bool) :
    check_ff7e433215ed_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ff7e433215ed_32, and_assoc]
example : (check_ff7e433215ed_32 false false false false false, check_ff7e433215ed_32 false false false false true, check_ff7e433215ed_32 true false false false false) =
    (false, true, true) := by decide

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文
第十五条　在准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重或者改建增加排污量、改变排放污染物种类的建设项目；
（二）滥用化肥、使用高毒和高残留农药；
（三）擅自排放、倾倒工业、生活污水和垃圾；
（四）炸鱼、毒鱼、电鱼；
（五）毁林开垦和毁林采石、采砂、采土、采种、采脂以及破坏水源涵养林、护岸林等毁林行为；
（六）擅自采伐林木；
（七）销售和在经营中使用含磷洗涤用品；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在准保护区内禁止下列行为：」
-/
def check_c728bf1fa98c_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c728bf1fa98c_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c728bf1fa98c_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c728bf1fa98c_15, and_assoc]
example : (check_c728bf1fa98c_15 false false false false false false false false, check_c728bf1fa98c_15 false false false false false false false true, check_c728bf1fa98c_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文
第三十八条　以拖延、围堵、滞留执法人员等方式拒绝、阻挠监督检查和突发生态环境事件调查处理，或者在接受监督检查和调查处理时弄虚作假或者拒不提供必要资料的，由负有生态环境保护监督管理职责的部门按职责分工责令改正，处五万元以上二十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_c728bf1fa98c_38 := inBand 5000000 20000000
theorem rule_c728bf1fa98c_38 (fen : Nat) :
    check_c728bf1fa98c_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c728bf1fa98c_38 4999999, check_c728bf1fa98c_38 5000000, check_c728bf1fa98c_38 20000000, check_c728bf1fa98c_38 20000001) =
    (false, true, true, false) := by decide

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文
第三十九条　水库水源保护有关单位有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）发现污染和破坏水库水源违法行为或者接到举报不依法调查处理的；
（二）未依法公开水库水源水环境质量、预警等相关信息的；
（三）怠于履行监测、巡查等职责，未能及时发现水库水源安全问题的；
（四）截留、挤占或者挪用水库水源生态保护补偿资金和保护经费的；
（五）法律、法规规定的其他违法情形。
任一情形 · 「水库水源保护有关单位有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_c728bf1fa98c_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c728bf1fa98c_39 (x1 x2 x3 x4 x5 : Bool) :
    check_c728bf1fa98c_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c728bf1fa98c_39, and_assoc]
example : (check_c728bf1fa98c_39 false false false false false, check_c728bf1fa98c_39 false false false false true, check_c728bf1fa98c_39 true false false false false) =
    (false, true, true) := by decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文
第五十四条　市人民政府制定的规章，应当自公布之日起三十日内报送常务委员会备案。
报送备案的规章包括规章文本、说明和备案报告。
日数余量 · 「自公布之日起三十日内」
-/
def check_098a6b3f1848_54 := remaining .day 30
theorem rule_098a6b3f1848_54 (used : Nat) :
    (∃ r : Int, check_098a6b3f1848_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_098a6b3f1848_54 .day 29, check_098a6b3f1848_54 .day 30, check_098a6b3f1848_54 .day 31, check_098a6b3f1848_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文
第六十二条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_098a6b3f1848_62 := remaining .day 15
theorem rule_098a6b3f1848_62 (used : Nat) :
    (∃ r : Int, check_098a6b3f1848_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_098a6b3f1848_62 .day 14, check_098a6b3f1848_62 .day 15, check_098a6b3f1848_62 .day 16, check_098a6b3f1848_62 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文
第十五条　禁止下列危害农村消防安全的行为：
（一）乱拉乱接电气线路；
（二）将电气线路敷设在潮湿区域或者炉灶、烟囱等高温区域，或者直接敷设在可燃物上；
（三）在易燃易爆危险品储存场所或者柴草、饲料等可燃物堆放场所吸烟、使用明火；
（四）法律、法规规定的其他危害农村消防安全的行为。
禁止行为 · 「禁止下列危害农村消防安全的行为：」
-/
def check_5ce5789478fa_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5ce5789478fa_15 (x1 x2 x3 x4 : Bool) :
    check_5ce5789478fa_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5ce5789478fa_15, and_assoc]
example : (check_5ce5789478fa_15 false false false false, check_5ce5789478fa_15 false false false true, check_5ce5789478fa_15 true false false false) =
    (false, true, true) := by decide

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文
第十七条　违反本规定第十五条第一项、第二项规定的，由消防救援机构或者乡（镇）人民政府、街道办事处责令限期改正；逾期不改正的，责令停止使用，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5ce5789478fa_17 := inBand 100000 500000
theorem rule_5ce5789478fa_17 (fen : Nat) :
    check_5ce5789478fa_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5ce5789478fa_17 99999, check_5ce5789478fa_17 100000, check_5ce5789478fa_17 500000, check_5ce5789478fa_17 500001) =
    (false, true, true, false) := by decide

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文
第十八条　违反本规定第十五条第三项规定的，由消防救援机构或者乡（镇）人民政府、街道办事处处警告或者一百元以上五百元以下罚款；情节严重的，按照有关法律规定处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_5ce5789478fa_18 := inBand 10000 50000
theorem rule_5ce5789478fa_18 (fen : Nat) :
    check_5ce5789478fa_18 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5ce5789478fa_18 9999, check_5ce5789478fa_18 10000, check_5ce5789478fa_18 50000, check_5ce5789478fa_18 50001) =
    (false, true, true, false) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第十条　具有完全民事行为能力和固定住所，且独户居住的个人，可以养犬，每户限养一只。
禁止饲养列入禁养犬名录的犬只。禁养犬名录由市城市管理部门会同市公安机关、农业农村部门确定或者调整，并向社会公布。
对本条例施行前已经饲养的犬只，属于禁养犬的，养犬人应当自条例施行之日起三个月内自行处理或者送至犬只收容留检场所；属于超过限养数量的非禁养犬的，符合条件的养犬人可以自条例施行之日起三十日内申请养犬登记。鼓励养犬人减少养犬数量。
日数余量 · 「自条例施行之日起三十日内」
-/
def check_09e3fa417a65_10 := remaining .day 30
theorem rule_09e3fa417a65_10 (used : Nat) :
    (∃ r : Int, check_09e3fa417a65_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_09e3fa417a65_10 .day 29, check_09e3fa417a65_10 .day 30, check_09e3fa417a65_10 .day 31, check_09e3fa417a65_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第十一条　养犬人应当自饲养犬只之日起三十日内，凭下列材料，向所在地县（市、区）城市管理部门申请养犬登记：
（一）居民身份证；
（二）房屋产权证明或者房屋租赁合同；
（三）犬只狂犬病免疫证明。
对符合条件的，城市管理部门应当当场予以登记，核发养犬登记证和犬牌，为犬只植入电子标识，并建立犬只管理电子登记档案；不符合条件的，不予登记，书面说明理由，并告知申请人十五日内将犬只转让给符合养犬条件的个人或者送交犬只收容留检场所。
养犬人应当到农业农村部门依法确定的动物诊疗机构为犬只定期进行狂犬病免疫，取得免疫证明。农业农村部门应当将前述动物诊疗机构名录在本条例施行前向社会公布。
城市管理部门应当会同农业农村部门采取措施，实现养犬登记、犬只免疫、犬只电子标识植入在同一地点办理。
日数余量 · 「自饲养犬只之日起三十日内」
-/
def check_09e3fa417a65_11 := remaining .day 30
theorem rule_09e3fa417a65_11 (used : Nat) :
    (∃ r : Int, check_09e3fa417a65_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_09e3fa417a65_11 .day 29, check_09e3fa417a65_11 .day 30, check_09e3fa417a65_11 .day 31, check_09e3fa417a65_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第十二条　养犬登记有效期为登记日至犬只狂犬病免疫有效期届满日。养犬人应当于养犬登记有效期届满前，凭养犬登记证和犬只狂犬病免疫证明向城市管理部门申请办理延续登记。
具有下列情形之一的，养犬人应当办理变更、注销登记：
（一）养犬人住所、联系方式等信息变更的，应当自变更之日起十日内办理变更登记；
（二）将犬只出售或者赠与他人的，出售人或者赠与人应当自出售或者赠与之日起三十日内办理注销登记；
（三）犬只死亡或者丢失的，应当自犬只死亡或者确定丢失之日起三十日内办理注销登记。
对犬只收容留检场所收容的遗弃犬、养犬人放弃饲养的犬只以及依本条例被没收、无害化处理的犬只，城市管理部门应当及时注销登记。
日数余量 · 「自变更之日起十日内」
-/
def check_09e3fa417a65_12 := remaining .day 10
theorem rule_09e3fa417a65_12 (used : Nat) :
    (∃ r : Int, check_09e3fa417a65_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_09e3fa417a65_12 .day 9, check_09e3fa417a65_12 .day 10, check_09e3fa417a65_12 .day 11, check_09e3fa417a65_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第十三条　携带外来犬只进入本条例施行区域的，应当持有效的犬只狂犬病免疫证明。无犬只狂犬病免疫证明的，应当在五日内为犬只进行狂犬病免疫。
日数余量 · 「五日内」
-/
def check_09e3fa417a65_13 := remaining .day 5
theorem rule_09e3fa417a65_13 (used : Nat) :
    (∃ r : Int, check_09e3fa417a65_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_09e3fa417a65_13 .day 4, check_09e3fa417a65_13 .day 5, check_09e3fa417a65_13 .day 6, check_09e3fa417a65_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第十五条　禁止下列养犬行为：
（一）饲养犬只干扰他人正常生活；
（二）放任、驱使犬只恐吓、伤害他人；
（三）放任犬只自行外出；
（四）在道路、桥梁、人行天桥、地下通道、绿地等公共场所以及楼道、楼顶、地下室、电梯间等建筑物共有部分饲养犬只；
（五）遗弃犬只；
（六）法律法规禁止的其他行为。
禁止行为 · 「禁止下列养犬行为：」
-/
def check_09e3fa417a65_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_09e3fa417a65_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_09e3fa417a65_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_09e3fa417a65_15, and_assoc]
example : (check_09e3fa417a65_15 false false false false false false, check_09e3fa417a65_15 false false false false false true, check_09e3fa417a65_15 true false false false false false) =
    (false, true, true) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第二十九条　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：
（一）违反本条例第十条第一款规定，养犬超过限养数量的，责令限期改正，每超过一只处五百元罚款；逾期不改正的，没收超过限养数量犬只。
（二）违反本条例第十条第二款规定，饲养禁养犬的，没收犬只，并按每只二千元处以罚款。
（三）违反本条例第十一条第一款、第十二条第一款规定，养犬人未办理养犬登记、养犬登记有效期届满未办理养犬延续登记的，责令限期改正，处五百元罚款；逾期不改正的，没收犬只。
（四）违反本条例第十二条第二款、第十四条第二款规定，养犬人未办理变更、注销登记或者养犬登记证、犬牌、犬只电子标识损毁、遗失后未申请补发、补植的，责令限期改正；逾期不改正的，处二百元罚款。
（五）违反本条例第十五条第三项规定，养犬人放任犬只自行外出的，责令改正；拒不改正的，处二百元以上一千元以下罚款。
（六）违反本条例第十五条第四项规定，在公共场所或者建筑物共有部分饲养犬只的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
（七）违反本条例规定，养犬人遗弃犬只的，责令改正，处一千元罚款。
（八）违反本条例第十六条第一款第二项规定，携带犬只出户未为犬只佩戴犬牌的，责令改正；拒不改正的，处一百元罚款。
（九）违反本条例第十六条第一款第五项规定，携带犬只出户未即时清理犬只粪便的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
（十）违反本条例第十六条第一款第一项、第三项、第四项、第六项和第二款以及第十七条第一款、第三款规定，携带犬只出户未有效管控犬只、携带犬只进入禁止进入区域或者上学、放学期间在中小学以及幼儿园校门口周边五十米内道路逗留的，责令改正，处二百元罚款。
（十一）违反本条例第十八条第二款规定，个人接受寄养犬只超过规定数量或者时间的，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_09e3fa417a65_29 := inBand 100000 500000
theorem rule_09e3fa417a65_29 (fen : Nat) :
    check_09e3fa417a65_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_09e3fa417a65_29 99999, check_09e3fa417a65_29 100000, check_09e3fa417a65_29 500000, check_09e3fa417a65_29 500001) =
    (false, true, true, false) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第三十一条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_09e3fa417a65_31 := reached 20230901
theorem rule_09e3fa417a65_31 (d : Nat) (h : check_09e3fa417a65_31 d) (later : Nat) (le : d ≤ later) :
    check_09e3fa417a65_31 later := reached_later h le
example : ¬ check_09e3fa417a65_31 20230831 ∧ check_09e3fa417a65_31 20230901 := by
  unfold check_09e3fa417a65_31 reached
  decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文
第二十三条　禁止下列损害城市园林绿化的行为：
（一）在园林绿地内停放车辆、擅自摆摊设点、堆放物品、踩踏草坪；
（二）在园林绿地内开垦种植蔬菜等农作物、饲养家禽家畜或者放牧；
（三）在园林绿地内野炊烧烤、焚烧物品；
（四）在园林绿地内取土采石；
（五）在园林绿地水域内洗涤物品或者在明令禁止区域游泳、垂钓；
（六）剥（削）树皮、挖掘根茎、攀树折枝、掐花摘果以及在树木上刻划、打钉、架设线路等损害树木的行为；
（七）封砌树穴（池），向树穴（池）倾倒热水、油污等妨害树木正常生长的物质；
（八）损坏园林绿化设施；
（九）其他损害城市园林绿化的行为。
禁止行为 · 「禁止下列损害城市园林绿化的行为：」
-/
def check_44748d93c05a_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_44748d93c05a_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_44748d93c05a_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_44748d93c05a_23, and_assoc]
example : (check_44748d93c05a_23 false false false false false false false false false, check_44748d93c05a_23 false false false false false false false false true, check_44748d93c05a_23 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文
第二十六条　因自然灾害、事故灾难等突发事件，需要立即采取移植、砍伐城市树木或者临时使用园林绿地等应急措施消除险情的，有关单位和个人可以先行处理，并于三日内到城市园林绿化主管部门补办有关手续。
日数余量 · 「三日内」
-/
def check_44748d93c05a_26 := remaining .day 3
theorem rule_44748d93c05a_26 (used : Nat) :
    (∃ r : Int, check_44748d93c05a_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_44748d93c05a_26 .day 2, check_44748d93c05a_26 .day 3, check_44748d93c05a_26 .day 4, check_44748d93c05a_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文
第三十条　城市管理部门应当会同有关部门建立工作协调机制，依法查处违反城市园林绿化管理规定的行为。
城市管理部门应当向社会公布投诉举报电话、网址或者微信、微博等，并在收到投诉举报信息后三日内核查处理。
日数余量 · 「三日内」
-/
def check_44748d93c05a_30 := remaining .day 3
theorem rule_44748d93c05a_30 (used : Nat) :
    (∃ r : Int, check_44748d93c05a_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_44748d93c05a_30 .day 2, check_44748d93c05a_30 .day 3, check_44748d93c05a_30 .day 4, check_44748d93c05a_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文
第三十四条　违反本条例第二十一条第一款规定，养护管理责任人未履行养护管理职责的，由城市管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_44748d93c05a_34 := inBand 200000 1000000
theorem rule_44748d93c05a_34 (fen : Nat) :
    check_44748d93c05a_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_44748d93c05a_34 199999, check_44748d93c05a_34 200000, check_44748d93c05a_34 1000000, check_44748d93c05a_34 1000001) =
    (false, true, true, false) := by decide

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文
第二十九条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰；
（二）随地便溺，乱倒粪便；
（三）从建筑物向外抛掷废弃物；
（四）法律、法规规定的其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_54cd20e80166_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_54cd20e80166_29 (x1 x2 x3 x4 : Bool) :
    check_54cd20e80166_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_54cd20e80166_29, and_assoc]
example : (check_54cd20e80166_29 false false false false, check_54cd20e80166_29 false false false true, check_54cd20e80166_29 true false false false) =
    (false, true, true) := by decide

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文
第四十二条　违反本条例市容管理规定的，按照下列规定予以处罚：
（一）违反本条例第十五条第一款第（五）项、第二款和第十八条规定的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款；
（二）违反本条例第十五条第一款第（三）项、第（四）项、第二十三条第（二）项、第（五）项规定的，责令改正；拒不改正的，处二百元以上一千元以下罚款；
（三）违反本条例第十七条第三款、第二十二条第一款、第二十三条第（一）项、第（三）项、第（四）项、第（六）项、第（七）项、第二十八条第一款规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款；
（四）违反本条例第二十条第一款规定对出现污损、破旧的公共设施未及时清洁维护、违反第二款规定擅自在主要街道和公共场所上空新建架空管线设施、违反第三款规定超出门和窗台营业的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款；
（五）违反本条例第二十一条规定，对出现松动、破损、丢失、移位的井盖、沟盖未在发现后二十四小时内进行处置的，责令改正，处二千元以上一万元以下罚款；造成他人损害的，依法承担赔偿责任；
（六）违反本条例第二十六条规定，对污损、陈旧或者图案、文字、灯光显示不全的设施未及时维修、更新、清洗的，对存在安全隐患的设施未立即修复、拆除的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_54cd20e80166_42 := inBand 20000 100000
theorem rule_54cd20e80166_42 (fen : Nat) :
    check_54cd20e80166_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_54cd20e80166_42 19999, check_54cd20e80166_42 20000, check_54cd20e80166_42 100000, check_54cd20e80166_42 100001) =
    (false, true, true, false) := by decide

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文
第二十六条　违反本条例第十一条、第十二条第一项和第二项、第十三条、第十四条规定，未采取有效防尘降尘措施的，由住房和城乡建设、交通运输、水行政、城市管理、自然资源等主管部门按照职责责令施工单位改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。
施工单位违反本条例第十二条第一项和第二项规定，受到罚款处罚，被责令改正的，依法作出处罚决定的主管部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_51ba0741494a_26 := inBand 2000000 10000000
theorem rule_51ba0741494a_26 (fen : Nat) :
    check_51ba0741494a_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_51ba0741494a_26 1999999, check_51ba0741494a_26 2000000, check_51ba0741494a_26 10000000, check_51ba0741494a_26 10000001) =
    (false, true, true, false) := by decide

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文
第二十七条　违反本条例第十五条第一款规定的，由城市管理主管部门责令商铺门店经营者或者装饰装修施工单位改正；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_51ba0741494a_27 := inBand 500000 2000000
theorem rule_51ba0741494a_27 (fen : Nat) :
    check_51ba0741494a_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_51ba0741494a_27 499999, check_51ba0741494a_27 500000, check_51ba0741494a_27 2000000, check_51ba0741494a_27 2000001) =
    (false, true, true, false) := by decide

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文
第二十八条　违反本条例第十六条规定的，由生态环境主管部门或其派出机构、城市管理、住房和城乡建设、交通运输、水行政等主管部门按照职责责令其经营管理者改正，处二万元以上十万元以下罚款；拒不改正的，责令停工或者停业整治。
经营管理者违反本条例第十六条第一款规定，受到罚款处罚，被责令改正的，依法作出处罚决定的主管部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_51ba0741494a_28 := inBand 2000000 10000000
theorem rule_51ba0741494a_28 (fen : Nat) :
    check_51ba0741494a_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_51ba0741494a_28 1999999, check_51ba0741494a_28 2000000, check_51ba0741494a_28 10000000, check_51ba0741494a_28 10000001) =
    (false, true, true, false) := by decide

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文
第二十九条　违反本条例第十七条规定，运输车辆未采取密闭、覆盖等措施防止物料抛撒滴漏，或者未按照规定路线行驶的，由城市管理、交通运输主管部门按照职责责令立即改正，处五千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_51ba0741494a_29 := inBand 500000 2000000
theorem rule_51ba0741494a_29 (fen : Nat) :
    check_51ba0741494a_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_51ba0741494a_29 499999, check_51ba0741494a_29 500000, check_51ba0741494a_29 2000000, check_51ba0741494a_29 2000001) =
    (false, true, true, false) := by decide

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文
第三十一条　负有扬尘污染防治监督管理职责的部门在扬尘污染防治工作中有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）怠于履行监测、巡查等监督管理职责，造成严重后果的；
（二）对接到的投诉、举报，未按照规定及时调查处理或者及时移交有管辖权的部门处理的；
（三）扬尘污染防治信息等应当依法公开而未公开的；
（四）法律、法规规定的其他违法情形。
任一情形 · 「负有扬尘污染防治监督管理职责的部门在扬尘污染防治工作中有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_51ba0741494a_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_51ba0741494a_31 (x1 x2 x3 x4 : Bool) :
    check_51ba0741494a_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_51ba0741494a_31, and_assoc]
example : (check_51ba0741494a_31 false false false false, check_51ba0741494a_31 false false false true, check_51ba0741494a_31 true false false false) =
    (false, true, true) := by decide

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文
第十四条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_a9d9939181bd_14 := reached 20240101
theorem rule_a9d9939181bd_14 (d : Nat) (h : check_a9d9939181bd_14 d) (later : Nat) (le : d ≤ later) :
    check_a9d9939181bd_14 later := reached_later h le
example : ¬ check_a9d9939181bd_14 20231231 ∧ check_a9d9939181bd_14 20240101 := by
  unfold check_a9d9939181bd_14 reached
  decide

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文
第十七条　历史城区内禁止进行下列行为：
（一）占用、破坏古井、古城墙；
（二）占用、破坏亭、廊、牌坊及其设施；
（三）擅自占道经营；
（四）违法排放油烟；
（五）在公共场所和建筑物共有部分内饲养犬只；
（六）法律、法规禁止的其他行为。
禁止行为 · 「历史城区内禁止进行下列行为：」
-/
def check_f75aaeb10db0_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f75aaeb10db0_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f75aaeb10db0_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f75aaeb10db0_17, and_assoc]
example : (check_f75aaeb10db0_17 false false false false false false, check_f75aaeb10db0_17 false false false false false true, check_f75aaeb10db0_17 true false false false false false) =
    (false, true, true) := by decide

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文
第二十八条　工程建设中发现尚未列入保护名录，但可能具有保护价值的建（构）筑物，建设单位应当暂停施工，立即向县住房和城乡建设主管部门报告。县住房和城乡建设主管部门应当会同名城保护管理机构、文化旅游等相关部门及时勘验，在五个工作日内提出处理意见，同时书面告知所有权人、使用人或者管理人采取保护现场、设置标志等先予保护措施。
已采取先予保护措施的建（构）筑物，县住房和城乡建设主管部门应当在七个工作日内组织专家进行评审论证。确认具有保护价值的，列入保护名录；不具有保护价值的，在二个工作日内书面通知所有权人、使用人或者管理人解除先予保护措施。
工作日数余量 · 「七个工作日内」
-/
def check_f75aaeb10db0_28 := remaining .workday 7
theorem rule_f75aaeb10db0_28 (used : Nat) :
    (∃ r : Int, check_f75aaeb10db0_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f75aaeb10db0_28 .workday 6, check_f75aaeb10db0_28 .workday 7, check_f75aaeb10db0_28 .workday 8, check_f75aaeb10db0_28 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文
第三十八条　违反本条例第十五条规定，擅自设置、移动、涂改或者损毁历史地段保护标志的，由县住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处五千元以上二万元以下的罚款，对个人处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_f75aaeb10db0_38 := inBand 500000 2000000
theorem rule_f75aaeb10db0_38 (fen : Nat) :
    check_f75aaeb10db0_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f75aaeb10db0_38 499999, check_f75aaeb10db0_38 500000, check_f75aaeb10db0_38 2000000, check_f75aaeb10db0_38 2000001) =
    (false, true, true, false) := by decide

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文
第三十九条　违反本条例第十七条第二项规定，占用、破坏亭、廊、牌坊及其设施的，由县住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上五万元以下的罚款，对个人并处二千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f75aaeb10db0_39 := inBand 1000000 5000000
theorem rule_f75aaeb10db0_39 (fen : Nat) :
    check_f75aaeb10db0_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f75aaeb10db0_39 999999, check_f75aaeb10db0_39 1000000, check_f75aaeb10db0_39 5000000, check_f75aaeb10db0_39 5000001) =
    (false, true, true, false) := by decide

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文
第四十三条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_f75aaeb10db0_43 := reached 20251001
theorem rule_f75aaeb10db0_43 (d : Nat) (h : check_f75aaeb10db0_43 d) (later : Nat) (le : d ≤ later) :
    check_f75aaeb10db0_43 later := reached_later h le
example : ¬ check_f75aaeb10db0_43 20250930 ∧ check_f75aaeb10db0_43 20251001 := by
  unfold check_f75aaeb10db0_43 reached
  decide

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文
第二十八条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_53a1c2d03c6e_28 := reached 20241001
theorem rule_53a1c2d03c6e_28 (d : Nat) (h : check_53a1c2d03c6e_28 d) (later : Nat) (le : d ≤ later) :
    check_53a1c2d03c6e_28 later := reached_later h le
example : ¬ check_53a1c2d03c6e_28 20240930 ∧ check_53a1c2d03c6e_28 20241001 := by
  unfold check_53a1c2d03c6e_28 reached
  decide

end LocalLaw.Supplement
