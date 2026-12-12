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

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文
第二十九条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_674456536423_29 := reached 20210501
theorem rule_674456536423_29 (d : Nat) (h : check_674456536423_29 d) (later : Nat) (le : d ≤ later) :
    check_674456536423_29 later := reached_later h le
example : ¬ check_674456536423_29 20210430 ∧ check_674456536423_29 20210501 := by
  unfold check_674456536423_29 reached
  decide

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文
第十九条　违反本条例第五条第二款第（一）、（四）、（五）、（六）、（七）、（八）项规定，或者在引黄工程保护范围内，从事爆破、打井、钻探、采石、采矿、取土、挖砂等危害工程安全活动的，由有关行政主管部门责令停止违法行为，采取补救措施、恢复原状，可并处1万元以上5万元以下罚款;造成工程设施损害的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_8e94426cd2ad_19 := inBand 1000000 5000000
theorem rule_8e94426cd2ad_19 (fen : Nat) :
    check_8e94426cd2ad_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8e94426cd2ad_19 999999, check_8e94426cd2ad_19 1000000, check_8e94426cd2ad_19 5000000, check_8e94426cd2ad_19 5000001) =
    (false, true, true, false) := by decide

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文
第二十条　违反本条例第十一条第（一）项规定的，由有关行政主管部门责令停止违法行为，采取补救措施，可并处1万元以上5万元以下罚款;造成工程设施损害的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_8e94426cd2ad_20 := inBand 1000000 5000000
theorem rule_8e94426cd2ad_20 (fen : Nat) :
    check_8e94426cd2ad_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8e94426cd2ad_20 999999, check_8e94426cd2ad_20 1000000, check_8e94426cd2ad_20 5000000, check_8e94426cd2ad_20 5000001) =
    (false, true, true, false) := by decide

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文
第十三条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_0a8363e350aa_13 := reached 20210701
theorem rule_0a8363e350aa_13 (d : Nat) (h : check_0a8363e350aa_13 d) (later : Nat) (le : d ≤ later) :
    check_0a8363e350aa_13 later := reached_later h le
example : ¬ check_0a8363e350aa_13 20210630 ∧ check_0a8363e350aa_13 20210701 := by
  unfold check_0a8363e350aa_13 reached
  decide

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文
第十七条　有下列情形之一的，有关单位或者个人应当提供专利权有效证明：
（一）以专利产品或者专利技术为项目主要内容，申请政府财政资金支持或者政府奖励的；
（二）参展方在展会活动中，在产品、展板或者宣传资料上标注专利标记的；
（三）组织标注专利标记的商品进入商场、超市等销售的；
（四）委托有关单位或者个人设计、制作、发布广告，内容标注专利标记的；
（五）申请登记的技术合同，其标的涉及专利权的；
（六）进行专利资产评估的；
（七）办理专利权质押的；
（八）请求海关保护专利产品进出口的；
（九）其他需要提供专利权有效证明的。
任一情形 · 「有下列情形之一的，有关单位或者个人应当提供专利权有效证明：」
-/
def check_917fbf72c0e2_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_917fbf72c0e2_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_917fbf72c0e2_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_917fbf72c0e2_17, and_assoc]
example : (check_917fbf72c0e2_17 false false false false false false false false false, check_917fbf72c0e2_17 false false false false false false false false true, check_917fbf72c0e2_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文
第二十九条　请求专利行政主管部门处理专利侵权纠纷的，应当符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人；
（三）有明确的请求事项和具体事实、理由；
（四）属于专利行政主管部门的受理案件和管辖范围；
（五）当事人没有就该专利侵权纠纷向人民法院起诉。
全部条件 · 「请求专利行政主管部门处理专利侵权纠纷的，应当符合下列条件：」
-/
def check_917fbf72c0e2_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_917fbf72c0e2_29 (x1 x2 x3 x4 x5 : Bool) :
    check_917fbf72c0e2_29 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_917fbf72c0e2_29, and_assoc]
example : (check_917fbf72c0e2_29 true true true true true, check_917fbf72c0e2_29 true true true true false, check_917fbf72c0e2_29 false true true true true) =
    (true, false, false) := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第五十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_adb3eff7335a_54 := reached 20250101
theorem rule_adb3eff7335a_54 (d : Nat) (h : check_adb3eff7335a_54 d) (later : Nat) (le : d ≤ later) :
    check_adb3eff7335a_54 later := reached_later h le
example : ¬ check_adb3eff7335a_54 20241231 ∧ check_adb3eff7335a_54 20250101 := by
  unfold check_adb3eff7335a_54 reached
  decide

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文
第三十五条　违反本条例规定，在五台山文化景观保护范围内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的，由五台山管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_92055c2e7f47_35 := inBand 50000000 100000000
theorem rule_92055c2e7f47_35 (fen : Nat) :
    check_92055c2e7f47_35 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_92055c2e7f47_35 49999999, check_92055c2e7f47_35 50000000, check_92055c2e7f47_35 100000000, check_92055c2e7f47_35 100000001) =
    (false, true, true, false) := by decide

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文
第三十七条　本条例自2024年6月26日起施行。
施行日 · 「本条例自2024年6月26日起施行。」
-/
def check_92055c2e7f47_37 := reached 20240626
theorem rule_92055c2e7f47_37 (d : Nat) (h : check_92055c2e7f47_37 d) (later : Nat) (le : d ≤ later) :
    check_92055c2e7f47_37 later := reached_later h le
example : ¬ check_92055c2e7f47_37 20240625 ∧ check_92055c2e7f47_37 20240626 := by
  unfold check_92055c2e7f47_37 reached
  decide

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文
第二十六条　用人单位招用人员不得有下列行为：
（一）以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等；
（二）提供虚假招聘信息，发布虚假招聘广告；
（三）扣押求职者的居民身份证或者其他证件；
（四）违法招用未满十六周岁的未成年人；
（五）招用无合法身份证件的人员；
（六）以招用人员为名牟取不正当利益或者进行其他违法活动；
（七）法律、法规禁止的其他行为。
禁止行为 · 「用人单位招用人员不得有下列行为：」
-/
def check_39fb2ca919f5_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_39fb2ca919f5_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_39fb2ca919f5_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_39fb2ca919f5_26, and_assoc]
example : (check_39fb2ca919f5_26 false false false false false false false, check_39fb2ca919f5_26 false false false false false false true, check_39fb2ca919f5_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文
第二十九条　人力资源服务机构提供人力资源服务，不得有下列行为：
（一）伪造、涂改、转让人力资源服务许可证；
（二）为无合法证照的用人单位提供职业中介服务；
（三）介绍未满十六周岁的未成年人就业；
（四）为无合法身份证件的求职者提供职业中介服务；
（五）介绍求职者从事法律、法规禁止从事的职业；
（六）介绍用人单位、求职者从事违法活动；
（七）以欺诈、暴力、胁迫等方式开展相关服务活动；
（八）以开展相关服务为名牟取不正当利益；
（九）以欺诈、伪造证明材料等手段骗取社会保险基金支出、社会保险待遇；
（十）法律、法规禁止的其他行为。
禁止行为 · 「人力资源服务机构提供人力资源服务，不得有下列行为：」
-/
def check_39fb2ca919f5_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_39fb2ca919f5_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_39fb2ca919f5_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_39fb2ca919f5_29, and_assoc]
example : (check_39fb2ca919f5_29 false false false false false false false false false false, check_39fb2ca919f5_29 false false false false false false false false false true, check_39fb2ca919f5_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文
第三十八条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_39fb2ca919f5_38 := reached 20251001
theorem rule_39fb2ca919f5_38 (d : Nat) (h : check_39fb2ca919f5_38 d) (later : Nat) (le : d ≤ later) :
    check_39fb2ca919f5_38 later := reached_later h le
example : ¬ check_39fb2ca919f5_38 20250930 ∧ check_39fb2ca919f5_38 20251001 := by
  unfold check_39fb2ca919f5_38 reached
  decide

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文
第十二条　从事人工影响天气作业的单位（以下简称作业单位）应当具备下列条件：
（一）有符合国家技术标准和要求的作业设备；
（二）有符合安全管理规定的作业设备库房、弹药临时存储场所等；
（三）具有与人工影响天气作业指挥系统和飞行管制部门保持联系的通讯设备；
（四）有经过专业培训的作业人员，并达到规定人数；
（五）有完善的作业空域申报制度，以及作业安全管理、设备维护、运输、储存、保管等制度。
全部条件 · 「从事人工影响天气作业的单位（以下简称作业单位）应当具备下列条件：」
-/
def check_996a88de39fe_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_996a88de39fe_12 (x1 x2 x3 x4 x5 : Bool) :
    check_996a88de39fe_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_996a88de39fe_12, and_assoc]
example : (check_996a88de39fe_12 true true true true true, check_996a88de39fe_12 true true true true false, check_996a88de39fe_12 false true true true true) =
    (true, false, false) := by decide

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文
第十四条　实施人工影响天气作业应当具备下列条件：
（一）适宜的天气气候条件和作业时机；
（二）经飞行管制部门批准的作业空域和作业时限；
（三）有符合规定的作业单位和作业人员；
（四）作业设备年检合格，弹药在有效期内；
（五）作业联络通讯畅通；
（六）法律、法规规定的其他条件。
全部条件 · 「实施人工影响天气作业应当具备下列条件：」
-/
def check_996a88de39fe_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_996a88de39fe_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_996a88de39fe_14 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_996a88de39fe_14, and_assoc]
example : (check_996a88de39fe_14 true true true true true true, check_996a88de39fe_14 true true true true true false, check_996a88de39fe_14 false true true true true true) =
    (true, false, false) := by decide

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文
第三十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_996a88de39fe_35 := reached 20250101
theorem rule_996a88de39fe_35 (d : Nat) (h : check_996a88de39fe_35 d) (later : Nat) (le : d ≤ later) :
    check_996a88de39fe_35 later := reached_later h le
example : ¬ check_996a88de39fe_35 20241231 ∧ check_996a88de39fe_35 20250101 := by
  unfold check_996a88de39fe_35 reached
  decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文
第三十五条　应聘人员被新的用人单位聘用需要离开原单位的，应当向原单位提交辞职申请。符合国家有关辞职、调动的政策规定的，原单位应当在接到申请之日起30个工作日内为其办理转递档案和人事关系等手续，而不得自行设置限制人才流动的条件。
应聘人员不得侵犯原单位的知识产权、商业秘密及其他合法权益。
工作日数余量 · 「30个工作日内」
-/
def check_e0cc60f4ad96_35 := remaining .workday 30
theorem rule_e0cc60f4ad96_35 (used : Nat) :
    (∃ r : Int, check_e0cc60f4ad96_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_e0cc60f4ad96_35 .workday 29, check_e0cc60f4ad96_35 .workday 30, check_e0cc60f4ad96_35 .workday 31, check_e0cc60f4ad96_35 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文
第四十条　有下列行为之一的，由人事行政部门按照管理权限予以处罚:
（一）未取得人才中介服务许可证从事人才中介服务活动，或者伪造人才中介服务许可证的，责令停业，没收违法所得，收缴伪造的人才中介服务许可证，可以并处1万元以上3万元以下罚款;
（二）人才中介服务机构涂改、出租、转借、转让人才中介服务许可证的，没收违法所得，吊销人才中介服务许可证，可以并处5000元以上2万元以下罚款;
（三）人才中介服务机构未经批准扩大业务范围的，责令改正，没收违法所得，可以并处2000元以上1万元以下罚款;
（四）人才中介服务机构未按照本条例规定办理年审、变更手续的，责令限期改正，没收违法所得;未在规定期限内改正以及年审不合格的，吊销人才中介服务许可证;
（五）未经批准举办人才交流会，公共媒体的经营者发布未经批准的人才交流会信息，或者人才中介服务机构对参加人才交流会的招聘单位未进行资格审查的，责令停止活动或者责令改正，没收违法所得，可以并处1万元以上3万元以下罚款;
（六）人才中介服务机构采取欺诈、胁迫、暴力等手段从事人才中介活动的，没收违法所得，吊销人才中介服务许可证。
前款规定的行为，违反治安管理规定的，由公安机关依法予以处罚;构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_e0cc60f4ad96_40 := inBand 500000 2000000
theorem rule_e0cc60f4ad96_40 (fen : Nat) :
    check_e0cc60f4ad96_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e0cc60f4ad96_40 499999, check_e0cc60f4ad96_40 500000, check_e0cc60f4ad96_40 2000000, check_e0cc60f4ad96_40 2000001) =
    (false, true, true, false) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文
第十条　有下列情形之一的，不作为代表建议、批评和意见提出：
（一）不属于本省有关机关、组织职权范围的；
（二）属于对列入省人民代表大会会议议程的各项议案、报告的修改意见的；
（三）涉及解决代表本人及其亲属个人问题的；
（四）代表本人或者代转人民群众的申诉、控告和检举类来信的；
（五）涉及国家监察机关、审判机关、检察机关依法处理的具体案件的；
（六）属于学术探讨、产品推介的；
（七）其他不作为代表建议、批评和意见的。
任一情形 · 「有下列情形之一的，不作为代表建议、批评和意见提出：」
-/
def check_3cdd77cc9c63_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3cdd77cc9c63_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3cdd77cc9c63_10 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3cdd77cc9c63_10, and_assoc]
example : (check_3cdd77cc9c63_10 false false false false false false false, check_3cdd77cc9c63_10 false false false false false false true, check_3cdd77cc9c63_10 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文
第三十四条　有下列情形之一的，属于需要重点办理的建议、批评和意见：
（一）属于本省中心工作的；
（二）属于省人民代表大会常务委员会重点工作安排的；
（三）属于代表反映比较集中、涉及人民群众切身利益的重大问题的。
任一情形 · 「有下列情形之一的，属于需要重点办理的建议、批评和意见：」
-/
def check_3cdd77cc9c63_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3cdd77cc9c63_34 (x1 x2 x3 : Bool) :
    check_3cdd77cc9c63_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3cdd77cc9c63_34, and_assoc]
example : (check_3cdd77cc9c63_34 false false false, check_3cdd77cc9c63_34 false false true, check_3cdd77cc9c63_34 true false false) =
    (false, true, true) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文
第四十九条　本办法自2021年3月1日起施行。
施行日 · 「本办法自2021年3月1日起施行。」
-/
def check_3cdd77cc9c63_49 := reached 20210301
theorem rule_3cdd77cc9c63_49 (d : Nat) (h : check_3cdd77cc9c63_49 d) (later : Nat) (le : d ≤ later) :
    check_3cdd77cc9c63_49 later := reached_later h le
example : ¬ check_3cdd77cc9c63_49 20210228 ∧ check_3cdd77cc9c63_49 20210301 := by
  unfold check_3cdd77cc9c63_49 reached
  decide

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文
第二十七条　本办法自2021年3月1日起施行。
施行日 · 「本办法自2021年3月1日起施行。」
-/
def check_fdab52b8d9b8_27 := reached 20210301
theorem rule_fdab52b8d9b8_27 (d : Nat) (h : check_fdab52b8d9b8_27 d) (later : Nat) (le : d ≤ later) :
    check_fdab52b8d9b8_27 later := reached_later h le
example : ¬ check_fdab52b8d9b8_27 20210228 ∧ check_fdab52b8d9b8_27 20210301 := by
  unfold check_fdab52b8d9b8_27 reached
  decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文
第十二条　依法应当修建防空地下室的工程项目,建设单位应当持项目可行性研究报告或者项目申请报告到建设项目所在地设区的市或者县(市)人民政府人民防空行政主管部门领取建设项目人民防空工程设计条件表,并对下列事项作出书面承诺:
(一)委托有资质的机构,根据人民防空工程建设设计条件,编制防空地下室施工图设计文件;
(二)开工前,委托有资质的机构对防空地下室施工图设计文件进行技术审查,审查合格后,将防空地下室施工图设计文件和审查报告报人民防空行政主管部门备案;
(三)按照备案的防空地下室施工图设计文件、施工规范和标准施工,不擅自变更防空地下室施工图设计文件;
(四)开工后十五日内,到人民防空工程质量监督机构或者有资质的建设工程质量监督机构办理人民防空工程质量监督手续;
(五)施工过程中出现质量问题的,及时进行整改,整改不到位的,不进入下一道工序施工;
(六)工程竣工后九十日内,申请专项验收,未经专项验收的,不投入使用;
(七)验收不合格的,自愿足额缴纳易地建设费。
日数余量 · 「十五日内」
-/
def check_ca579b765dad_12 := remaining .day 15
theorem rule_ca579b765dad_12 (used : Nat) :
    (∃ r : Int, check_ca579b765dad_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ca579b765dad_12 .day 14, check_ca579b765dad_12 .day 15, check_ca579b765dad_12 .day 16, check_ca579b765dad_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文
第二十条　人民防空工程建设单位应当在竣工验收合格之日起15日内，将建设工程竣工验收报告和规划、公安消防等部门出具的认可文件，报提供建设项目人民防空工程设计条件表的人民防空行政主管部门备案，同时将人民防空行政主管部门出具的认可文件报建设行政主管部门备案。
日数余量 · 「15日内」
-/
def check_ca579b765dad_20 := remaining .day 15
theorem rule_ca579b765dad_20 (used : Nat) :
    (∃ r : Int, check_ca579b765dad_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ca579b765dad_20 .day 14, check_ca579b765dad_20 .day 15, check_ca579b765dad_20 .day 16, check_ca579b765dad_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第二十条　企业方和职工方均可以提出工资集体协商要约。要约应当采取书面形式，明确协商的时间、地点、议题等内容。另一方应当在接到要约书后二十日内予以书面回复。
地方工会和产业工会可以接受职工方的委托，代其向企业方提出协商要约。
日数余量 · 「二十日内」
-/
def check_fa111cf5f5b2_20 := remaining .day 20
theorem rule_fa111cf5f5b2_20 (used : Nat) :
    (∃ r : Int, check_fa111cf5f5b2_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fa111cf5f5b2_20 .day 19, check_fa111cf5f5b2_20 .day 20, check_fa111cf5f5b2_20 .day 21, check_fa111cf5f5b2_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第二十六条　企业方应当在工资集体合同签订后十日内，将合同文本及相关资料按照有关规定报送劳动行政部门。
企业方报送的资料包括：合同文本、双方协商代表名单、双方首席代表名单、要约书、职工（代表）大会讨论通过的决议。
日数余量 · 「十日内」
-/
def check_fa111cf5f5b2_26 := remaining .day 10
theorem rule_fa111cf5f5b2_26 (used : Nat) :
    (∃ r : Int, check_fa111cf5f5b2_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fa111cf5f5b2_26 .day 9, check_fa111cf5f5b2_26 .day 10, check_fa111cf5f5b2_26 .day 11, check_fa111cf5f5b2_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第二十八条　协商双方应当在工资集体合同生效后五日内，将合同内容向本方全体人员公布。
日数余量 · 「五日内」
-/
def check_fa111cf5f5b2_28 := remaining .day 5
theorem rule_fa111cf5f5b2_28 (used : Nat) :
    (∃ r : Int, check_fa111cf5f5b2_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_fa111cf5f5b2_28 .day 4, check_fa111cf5f5b2_28 .day 5, check_fa111cf5f5b2_28 .day 6, check_fa111cf5f5b2_28 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第三十二条　有下列情形之一的，企业方或者职工方均可以解除工资集体合同，同时应当以书面形式说明理由，并提供相关证明材料：
（一）订立工资集体合同时所依据的法律、法规修改或者废止，致使工资集体合同无法履行的；
（二）企业依照企业破产法进行重整的；
（三）企业因转产等致使工资集体合同无法履行的；
（四）因其他原因致使工资集体合同无法履行的。
任一情形 · 「有下列情形之一的，企业方或者职工方均可以解除工资集体合同，同时应当以书面形式说明理由，并提供相关证明材料：」
-/
def check_fa111cf5f5b2_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fa111cf5f5b2_32 (x1 x2 x3 x4 : Bool) :
    check_fa111cf5f5b2_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fa111cf5f5b2_32, and_assoc]
example : (check_fa111cf5f5b2_32 false false false false, check_fa111cf5f5b2_32 false false false true, check_fa111cf5f5b2_32 true false false false) =
    (false, true, true) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第三十三条　有下列情形之一的，工资集体合同终止：
（一）工资集体合同期满的；
（二）企业被依法宣告破产的；
（三）企业被吊销营业执照、责令关闭、撤销或者企业决定提前解散的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，工资集体合同终止：」
-/
def check_fa111cf5f5b2_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fa111cf5f5b2_33 (x1 x2 x3 x4 : Bool) :
    check_fa111cf5f5b2_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fa111cf5f5b2_33, and_assoc]
example : (check_fa111cf5f5b2_33 false false false false, check_fa111cf5f5b2_33 false false false true, check_fa111cf5f5b2_33 true false false false) =
    (false, true, true) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第三十八条　企业违反工资集体合同规定的，县级以上地方工会可以向企业提出《劳动法律监督意见书》，要求企业改正，企业应当及时改正；拒不改正的，县级以上地方工会可以向同级人民政府劳动行政部门提出《劳动法律监督建议书》，劳动行政部门应当在七日内受理，并在处理完毕之日起十五日内将结果书面通知工会。
日数余量 · 「七日内」
-/
def check_fa111cf5f5b2_38 := remaining .day 7
theorem rule_fa111cf5f5b2_38 (used : Nat) :
    (∃ r : Int, check_fa111cf5f5b2_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fa111cf5f5b2_38 .day 6, check_fa111cf5f5b2_38 .day 7, check_fa111cf5f5b2_38 .day 8, check_fa111cf5f5b2_38 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第四十四条　本条例自2015年1月1日起施行。
施行日 · 「本条例自2015年1月1日起施行。」
-/
def check_fa111cf5f5b2_44 := reached 20150101
theorem rule_fa111cf5f5b2_44 (d : Nat) (h : check_fa111cf5f5b2_44 d) (later : Nat) (le : d ≤ later) :
    check_fa111cf5f5b2_44 later := reached_later h le
example : ¬ check_fa111cf5f5b2_44 20141231 ∧ check_fa111cf5f5b2_44 20150101 := by
  unfold check_fa111cf5f5b2_44 reached
  decide

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文
第二十九条　本规定自2019年7月1日起施行。
施行日 · 「本规定自2019年7月1日起施行。」
-/
def check_b55ef44ffe1b_29 := reached 20190701
theorem rule_b55ef44ffe1b_29 (d : Nat) (h : check_b55ef44ffe1b_29 d) (later : Nat) (le : d ≤ later) :
    check_b55ef44ffe1b_29 later := reached_later h le
example : ¬ check_b55ef44ffe1b_29 20190630 ∧ check_b55ef44ffe1b_29 20190701 := by
  unfold check_b55ef44ffe1b_29 reached
  decide

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文
第十二条　职工与企业双方均有权提出签订集体合同的要求。已建立工会的企业，一方提出签订集体合同要求的，另一方应在15日内用书面形式作出回应;未建立工会的企业，一方提出签订集体合同要求的，另一方应根据实际情况及时作出回应。
日数余量 · 「15日内」
-/
def check_ba35a0ef2261_12 := remaining .day 15
theorem rule_ba35a0ef2261_12 (used : Nat) :
    (∃ r : Int, check_ba35a0ef2261_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ba35a0ef2261_12 .day 14, check_ba35a0ef2261_12 .day 15, check_ba35a0ef2261_12 .day 16, check_ba35a0ef2261_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文
第十八条　企业应在集体合同签字后7日内，将集体合同文本及相关文件报送对该企业行使劳动管理权的劳动行政部门。企业工会同时报上一级工会。
日数余量 · 「7日内」
-/
def check_ba35a0ef2261_18 := remaining .day 7
theorem rule_ba35a0ef2261_18 (used : Nat) :
    (∃ r : Int, check_ba35a0ef2261_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ba35a0ef2261_18 .day 6, check_ba35a0ef2261_18 .day 7, check_ba35a0ef2261_18 .day 8, check_ba35a0ef2261_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文
第二十九条　因履行集体合同发生争议，集体合同双方协商不能解决的，可以向劳动争议仲裁委员会申请仲裁;对仲裁裁决不服的，可以自收到仲裁裁决书之日起15日内向人民法院提起诉讼。
日数余量 · 「自收到仲裁裁决书之日起15日内」
-/
def check_ba35a0ef2261_29 := remaining .day 15
theorem rule_ba35a0ef2261_29 (used : Nat) :
    (∃ r : Int, check_ba35a0ef2261_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ba35a0ef2261_29 .day 14, check_ba35a0ef2261_29 .day 15, check_ba35a0ef2261_29 .day 16, check_ba35a0ef2261_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文
第十四条　县级以上人民政府有关部门应当优化市场主体变更和注销办理流程，利用政务服务平台推进部门间联动协同，减少申请材料数量，压缩办理时间，降低办理成本，实现市场主体变更和注销便利化。
市场主体注销时具有下列情形之一的，可以适用简易注销程序：
（一）领取营业执照后未开展经营活动的；
（二）申请注销登记前未发生债权债务或者已经将债权债务清算完结的；
（三）根据国家和省有关规定，其他适用简易注销程序的。
任一情形 · 「市场主体注销时具有下列情形之一的，可以适用简易注销程序：」
-/
def check_1d01b2bea735_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1d01b2bea735_14 (x1 x2 x3 : Bool) :
    check_1d01b2bea735_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1d01b2bea735_14, and_assoc]
example : (check_1d01b2bea735_14 false false false, check_1d01b2bea735_14 false false true, check_1d01b2bea735_14 true false false) =
    (false, true, true) := by decide

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文
第五十九条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_1d01b2bea735_59 := reached 20200301
theorem rule_1d01b2bea735_59 (d : Nat) (h : check_1d01b2bea735_59 d) (later : Nat) (le : d ≤ later) :
    check_1d01b2bea735_59 later := reached_later h le
example : ¬ check_1d01b2bea735_59 20200229 ∧ check_1d01b2bea735_59 20200301 := by
  unfold check_1d01b2bea735_59 reached
  decide

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文
第四十一条　违反本条例第二十三条第一项至第三项规定的，由所在地县（市、区）人民政府住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，由住房和城乡建设主管部门依照有关法律规定处理；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十三条第四项、第五项规定的，由所在地县（市、区）人民政府住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，住房和城乡建设主管部门依照有关法律规定处理；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_21c924dc56f4_41 := inBand 50000000 100000000
theorem rule_21c924dc56f4_41 (fen : Nat) :
    check_21c924dc56f4_41 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_21c924dc56f4_41 49999999, check_21c924dc56f4_41 50000000, check_21c924dc56f4_41 100000000, check_21c924dc56f4_41 100000001) =
    (false, true, true, false) := by decide

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文
第四十四条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_21c924dc56f4_44 := reached 20220301
theorem rule_21c924dc56f4_44 (d : Nat) (h : check_21c924dc56f4_44 d) (later : Nat) (le : d ≤ later) :
    check_21c924dc56f4_44 later := reached_later h le
example : ¬ check_21c924dc56f4_44 20220228 ∧ check_21c924dc56f4_44 20220301 := by
  unfold check_21c924dc56f4_44 reached
  decide

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文
第六十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_87760d182a8a_60 := reached 20250101
theorem rule_87760d182a8a_60 (d : Nat) (h : check_87760d182a8a_60 d) (later : Nat) (le : d ≤ later) :
    check_87760d182a8a_60 later := reached_later h le
example : ¬ check_87760d182a8a_60 20241231 ∧ check_87760d182a8a_60 20250101 := by
  unfold check_87760d182a8a_60 reached
  decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第十四条　从事供热经营活动的单位应当具备下列条件：
（一）有可靠、稳定的热源和符合要求的供热设施；
（二）有与供热规模相适应的资金和具有相应资格的从业人员；
（三）有规范的经营管理制度、操作规程、服务标准和应急保障措施；
（四）五年内无擅自停产、停业记录，且其法定代表人、股东或者实际控制人不得为五年内有擅自停产、停业记录的供热单位的法定代表人、股东或者实际控制人；
（五）法律、法规规定的其他条件。
全部条件 · 「从事供热经营活动的单位应当具备下列条件：」
-/
def check_e238e6cd1021_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_e238e6cd1021_14 (x1 x2 x3 x4 x5 : Bool) :
    check_e238e6cd1021_14 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_e238e6cd1021_14, and_assoc]
example : (check_e238e6cd1021_14 true true true true true, check_e238e6cd1021_14 true true true true false, check_e238e6cd1021_14 false true true true true) =
    (true, false, false) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第十七条　热费按照用热计量方式或者供热面积方式收取，一个物业服务区域采取一种收费方式。热用户具备分户用热计量条件的，应当优先按照用热计量方式收取热费。
按照用热计量方式收费的，热费按照基本热价和计量热价相结合的两部制热价核算，基本热价不得超过按照供热面积核算热价的百分之三十。供热单位应当在采暖供热期结束之日起三十日内与热用户完成费用核算，并通知热用户。
热用户逾期未交纳热费，经书面或者电子方式催告三十日后热用户仍不支付热费的，供热单位可以按照国家规定的程序中止供热。中止供热应当至少提前二十四小时通知热用户，且不得损害其他热用户的用热权益。中止供热期间热用户应当交纳基本热费。供热单位不得因部分热用户欠交热费，停止向其他已交费热用户供热或者降低供热标准。
日数余量 · 「三十日内」
-/
def check_e238e6cd1021_17 := remaining .day 30
theorem rule_e238e6cd1021_17 (used : Nat) :
    (∃ r : Int, check_e238e6cd1021_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e238e6cd1021_17 .day 29, check_e238e6cd1021_17 .day 30, check_e238e6cd1021_17 .day 31, check_e238e6cd1021_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第二十一条　热用户需要停止用热的，应当在当年采暖供热期开始三十日前向供热单位提出申请，停止用热期为整个采暖供热期。供热单位应当在接到申请后十日内给予答复；对不同意停止供热的，应当书面说明理由。
停止用热的热用户应当向供热单位交纳基本热费。
停止用热后，热用户不得擅自恢复用热；特殊情况需要恢复用热的，热用户应当向供热单位提出申请。
日数余量 · 「十日内」
-/
def check_e238e6cd1021_21 := remaining .day 10
theorem rule_e238e6cd1021_21 (used : Nat) :
    (∃ r : Int, check_e238e6cd1021_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e238e6cd1021_21 .day 9, check_e238e6cd1021_21 .day 10, check_e238e6cd1021_21 .day 11, check_e238e6cd1021_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第二十二条　有下列情形之一的，供热单位不得同意停止用热：
（一）在新建建筑交付使用后第一个采暖供热期内；
（二）停止用热可能危害共有设施安全运行；
（三）供暖系统不具备分户控制条件或者同一热用户室内部分面积报停。
任一情形 · 「有下列情形之一的，供热单位不得同意停止用热：」
-/
def check_e238e6cd1021_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e238e6cd1021_22 (x1 x2 x3 : Bool) :
    check_e238e6cd1021_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e238e6cd1021_22, and_assoc]
example : (check_e238e6cd1021_22 false false false, check_e238e6cd1021_22 false false true, check_e238e6cd1021_22 true false false) =
    (false, true, true) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第三十一条　供热单位不得有下列行为：
（一）擅自转让、出租供热经营项目；
（二）擅自转让运行的主要供热设施；
（三）擅自转让、移交、接管供热区域；
（四）擅自停产、停业；
（五）擅自对供热区域推迟供热、提前停热、中途停热；
（六）对供热设施不履行运行、维修和养护责任；
（七）对自有供热设施不履行更新、改造责任；
（八）其他影响供热质量的行为。
禁止行为 · 「供热单位不得有下列行为：」
-/
def check_e238e6cd1021_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e238e6cd1021_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e238e6cd1021_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e238e6cd1021_31, and_assoc]
example : (check_e238e6cd1021_31 false false false false false false false false, check_e238e6cd1021_31 false false false false false false false true, check_e238e6cd1021_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第三十二条　热用户不得有下列行为：
（一）擅自接通、改动供热管道；
（二）擅自在室内自有供热设施上安装放水阀或者换热装置；
（三）擅自安装管道泵、增设散热器或者改变用热方式；
（四）擅自排放供热系统的热水；
（五）锁闭管道井、堆放杂物；
（六）其他妨碍供热设施正常运行的行为。
禁止行为 · 「热用户不得有下列行为：」
-/
def check_e238e6cd1021_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e238e6cd1021_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e238e6cd1021_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e238e6cd1021_32, and_assoc]
example : (check_e238e6cd1021_32 false false false false false false, check_e238e6cd1021_32 false false false false false true, check_e238e6cd1021_32 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第四十五条　违反本条例规定，热源单位擅自对供热单位推迟供热、提前停热、中途停热的，由供热主管部门责令改正，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e238e6cd1021_45 := inBand 10000000 50000000
theorem rule_e238e6cd1021_45 (fen : Nat) :
    check_e238e6cd1021_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e238e6cd1021_45 9999999, check_e238e6cd1021_45 10000000, check_e238e6cd1021_45 50000000, check_e238e6cd1021_45 50000001) =
    (false, true, true, false) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第四十七条　违反本条例规定，供热单位有下列行为之一的，由供热主管部门责令改正，没收违法所得，并处五万元以上三十万元以下罚款：
（一）擅自转让、出租供热经营项目；
（二）擅自转让运行的主要供热设施；
（三）擅自转让、移交、接管供热区域。
任一情形 · 「违反本条例规定，供热单位有下列行为之一的，由供热主管部门责令改正，没收违法所得，并处五万元以上三十万元以下罚款：」
-/
def check_e238e6cd1021_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e238e6cd1021_47 (x1 x2 x3 : Bool) :
    check_e238e6cd1021_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e238e6cd1021_47, and_assoc]
example : (check_e238e6cd1021_47 false false false, check_e238e6cd1021_47 false false true, check_e238e6cd1021_47 true false false) =
    (false, true, true) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第四十八条　违反本条例规定，供热单位有下列行为之一的，由供热主管部门责令改正，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任：
（一）擅自停产、停业；
（二）擅自对供热区域推迟供热、提前停热、中途停热。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e238e6cd1021_48 := inBand 10000000 50000000
theorem rule_e238e6cd1021_48 (fen : Nat) :
    check_e238e6cd1021_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e238e6cd1021_48 9999999, check_e238e6cd1021_48 10000000, check_e238e6cd1021_48 50000000, check_e238e6cd1021_48 50000001) =
    (false, true, true, false) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第四十九条　违反本条例规定，供热单位对供热设施不履行运行、维修和养护责任或者对自有供热设施不履行更新、改造责任，影响供热质量的，由供热主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e238e6cd1021_49 := inBand 1000000 5000000
theorem rule_e238e6cd1021_49 (fen : Nat) :
    check_e238e6cd1021_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e238e6cd1021_49 999999, check_e238e6cd1021_49 1000000, check_e238e6cd1021_49 5000000, check_e238e6cd1021_49 5000001) =
    (false, true, true, false) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第五十条　违反本条例规定，供热单位有下列行为之一的，由供热主管部门给予警告，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；给热用户造成损失的，依法承担赔偿责任：
（一）因部分热用户欠交热费，停止向其他已交费热用户供热或者降低供热标准；
（二）接到热用户投诉未按照规定处理；
（三）因突发情况不能正常供热，未立即组织抢修。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e238e6cd1021_50 := inBand 1000000 5000000
theorem rule_e238e6cd1021_50 (fen : Nat) :
    check_e238e6cd1021_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e238e6cd1021_50 999999, check_e238e6cd1021_50 1000000, check_e238e6cd1021_50 5000000, check_e238e6cd1021_50 5000001) =
    (false, true, true, false) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第五十一条　违反本条例规定，热用户有下列行为之一的，由供热主管部门责令限期改正；逾期不改正的，对单位热用户处一万元以上三万元以下罚款，对个人热用户处五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任：
（一）擅自接通、改动供热管道；
（二）擅自在室内自有供热设施上安装放水阀或者换热装置；
（三）擅自安装管道泵、增设散热器或者改变用热方式；
（四）擅自排放供热系统的热水。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e238e6cd1021_51 := inBand 1000000 3000000
theorem rule_e238e6cd1021_51 (fen : Nat) :
    check_e238e6cd1021_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e238e6cd1021_51 999999, check_e238e6cd1021_51 1000000, check_e238e6cd1021_51 3000000, check_e238e6cd1021_51 3000001) =
    (false, true, true, false) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第五十五条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_e238e6cd1021_55 := reached 20260701
theorem rule_e238e6cd1021_55 (d : Nat) (h : check_e238e6cd1021_55 d) (later : Nat) (le : d ≤ later) :
    check_e238e6cd1021_55 later := reached_later h le
example : ¬ check_e238e6cd1021_55 20260630 ∧ check_e238e6cd1021_55 20260701 := by
  unfold check_e238e6cd1021_55 reached
  decide

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文
第三十九条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_fdba6997c789_39 := reached 20200101
theorem rule_fdba6997c789_39 (d : Nat) (h : check_fdba6997c789_39 d) (later : Nat) (le : d ≤ later) :
    check_fdba6997c789_39 later := reached_later h le
example : ¬ check_fdba6997c789_39 20191231 ∧ check_fdba6997c789_39 20200101 := by
  unfold check_fdba6997c789_39 reached
  decide

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文
第三十九条　违反本条例规定，在雁门关农牧交错带内经营剧毒、高毒农药的，由县级以上人民政府农业农村主管部门责令停止经营，没收违法所得、违法经营的农药和用于违法经营的工具、设备等，违法经营的农药货值金额不足一万元的，并处五千元以上五万元以下罚款，违法经营的农药货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，由发证机关吊销农药经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_a060a236c9e1_39 := inBand 500000 5000000
theorem rule_a060a236c9e1_39 (fen : Nat) :
    check_a060a236c9e1_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a060a236c9e1_39 499999, check_a060a236c9e1_39 500000, check_a060a236c9e1_39 5000000, check_a060a236c9e1_39 5000001) =
    (false, true, true, false) := by decide

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文
第四十三条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_a060a236c9e1_43 := reached 20200101
theorem rule_a060a236c9e1_43 (d : Nat) (h : check_a060a236c9e1_43 d) (later : Nat) (le : d ≤ later) :
    check_a060a236c9e1_43 later := reached_later h le
example : ¬ check_a060a236c9e1_43 20191231 ∧ check_a060a236c9e1_43 20200101 := by
  unfold check_a060a236c9e1_43 reached
  decide

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文
第三十二条　本办法自2021年1月1日起施行。
施行日 · 「本办法自2021年1月1日起施行。」
-/
def check_1f56b77b9fd0_32 := reached 20210101
theorem rule_1f56b77b9fd0_32 (d : Nat) (h : check_1f56b77b9fd0_32 d) (later : Nat) (le : d ≤ later) :
    check_1f56b77b9fd0_32 later := reached_later h le
example : ¬ check_1f56b77b9fd0_32 20201231 ∧ check_1f56b77b9fd0_32 20210101 := by
  unfold check_1f56b77b9fd0_32 reached
  decide

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文
第三十三条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_62cb0aeb1fbb_33 := reached 20210701
theorem rule_62cb0aeb1fbb_33 (d : Nat) (h : check_62cb0aeb1fbb_33 d) (later : Nat) (le : d ≤ later) :
    check_62cb0aeb1fbb_33 later := reached_later h le
example : ¬ check_62cb0aeb1fbb_33 20210630 ∧ check_62cb0aeb1fbb_33 20210701 := by
  unfold check_62cb0aeb1fbb_33 reached
  decide

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文
第四十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_64d1420e8d2b_45 := reached 20260101
theorem rule_64d1420e8d2b_45 (d : Nat) (h : check_64d1420e8d2b_45 d) (later : Nat) (le : d ≤ later) :
    check_64d1420e8d2b_45 later := reached_later h le
example : ¬ check_64d1420e8d2b_45 20251231 ∧ check_64d1420e8d2b_45 20260101 := by
  unfold check_64d1420e8d2b_45 reached
  decide

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文
第三十七条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_e37694a748cb_37 := reached 20231001
theorem rule_e37694a748cb_37 (d : Nat) (h : check_e37694a748cb_37 d) (later : Nat) (le : d ≤ later) :
    check_e37694a748cb_37 later := reached_later h le
example : ¬ check_e37694a748cb_37 20230930 ∧ check_e37694a748cb_37 20231001 := by
  unfold check_e37694a748cb_37 reached
  decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文
第四十四条　收费公路经营者应当向省人民政府交通运输主管部门缴纳公路养护质量保证金，保证金及其利息属于收费公路经营者所有。收费公路经营期届满，省人民政府交通运输主管部门验收合格的，应当在二十日内全额退还公路养护质量保证金及其利息。
公路养护质量保证金缴纳标准、使用和管理办法由省人民政府制定。
日数余量 · 「二十日内」
-/
def check_42190a381f1e_44 := remaining .day 20
theorem rule_42190a381f1e_44 (used : Nat) :
    (∃ r : Int, check_42190a381f1e_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_42190a381f1e_44 .day 19, check_42190a381f1e_44 .day 20, check_42190a381f1e_44 .day 21, check_42190a381f1e_44 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文
第五十八条　违反本条例第二十三条第一款规定的，由公路管理机构责令恢复原状，属于国道、省道的，处以一万元以上五万元以下罚款;属于县道、乡道的，处以两千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_42190a381f1e_58 := inBand 1000000 5000000
theorem rule_42190a381f1e_58 (fen : Nat) :
    check_42190a381f1e_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_42190a381f1e_58 999999, check_42190a381f1e_58 1000000, check_42190a381f1e_58 5000000, check_42190a381f1e_58 5000001) =
    (false, true, true, false) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文
第五十九条　违反本条例第二十四条规定的，由公路管理机构责令停止违法行为;造成公路损害的，处以两千元以上一万元以下罚款。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def check_42190a381f1e_59 := inBand 200000 1000000
theorem rule_42190a381f1e_59 (fen : Nat) :
    check_42190a381f1e_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_42190a381f1e_59 199999, check_42190a381f1e_59 200000, check_42190a381f1e_59 1000000, check_42190a381f1e_59 1000001) =
    (false, true, true, false) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文
第六十条　违反本条例规定，未按照公路工程技术标准的要求修建桥梁、渡槽或者架设、埋设管线等设施的，由公路管理机构责令停止违法行为，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_42190a381f1e_60 := inBand 1000000 3000000
theorem rule_42190a381f1e_60 (fen : Nat) :
    check_42190a381f1e_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_42190a381f1e_60 999999, check_42190a381f1e_60 1000000, check_42190a381f1e_60 3000000, check_42190a381f1e_60 3000001) =
    (false, true, true, false) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文
第六十一条　违反本条例第二十七条第一款第一项、第二项规定，造成公路污染或者影响公路畅通的，由公路管理机构责令停止违法行为，处以二百元以上一千元以下罚款;情节严重的，处以一千元以上五千元以下罚款。
违反本条例第二十七条第一款第三项规定的，由公路管理机构处以一千元以上五千元以下罚款。
违反本条例第二十七条第一款第四项、第五项、第六项规定或者第二款规定，可能危及公路安全的，由公路管理机构责令停止违法行为，处以五千元以上三万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_42190a381f1e_61 := inBand 20000 100000
theorem rule_42190a381f1e_61 (fen : Nat) :
    check_42190a381f1e_61 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_42190a381f1e_61 19999, check_42190a381f1e_61 20000, check_42190a381f1e_61 100000, check_42190a381f1e_61 100001) =
    (false, true, true, false) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文
第六十二条　违反本条例第三十条第二款规定，造成公路损坏的责任人未履行报告义务的，由公路管理机构处以一百元以上五百元以下罚款;有逃逸或者拒绝接受公路管理机构调查处理等情形的，处以五百元以上一千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_42190a381f1e_62 := inBand 10000 50000
theorem rule_42190a381f1e_62 (fen : Nat) :
    check_42190a381f1e_62 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_42190a381f1e_62 9999, check_42190a381f1e_62 10000, check_42190a381f1e_62 50000, check_42190a381f1e_62 50001) =
    (false, true, true, false) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文
第六十五条　违反本条例第五十六条第一款规定的，由乡（镇）人民政府责令限期改正;逾期未改正的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_42190a381f1e_65 := inBand 20000 100000
theorem rule_42190a381f1e_65 (fen : Nat) :
    check_42190a381f1e_65 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_42190a381f1e_65 19999, check_42190a381f1e_65 20000, check_42190a381f1e_65 100000, check_42190a381f1e_65 100001) =
    (false, true, true, false) := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文
第二十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_aa4864d0c08a_28 := reached 20250101
theorem rule_aa4864d0c08a_28 (d : Nat) (h : check_aa4864d0c08a_28 d) (later : Nat) (le : d ≤ later) :
    check_aa4864d0c08a_28 later := reached_later h le
example : ¬ check_aa4864d0c08a_28 20241231 ∧ check_aa4864d0c08a_28 20250101 := by
  unfold check_aa4864d0c08a_28 reached
  decide

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文
第四十一条　违反本条例规定，从事农业机械维修的单位和个人，未取得农业机械维修技术合格证书，擅自从事维修业务的，由县级以上人民政府主管农业机械化工作的部门责令限期改正;逾期不改正的，没收违法所得，处500元以上1000元以下罚款，并于5日内通知工商行政管理部门依法处理。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_b56e1dea9421_41 := inBand 50000 100000
theorem rule_b56e1dea9421_41 (fen : Nat) :
    check_b56e1dea9421_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b56e1dea9421_41 49999, check_b56e1dea9421_41 50000, check_b56e1dea9421_41 100000, check_b56e1dea9421_41 100001) =
    (false, true, true, false) := by decide

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文
第四十二条　违反本条例规定，驾驶拖拉机、联合收割机以及其他自走式农业机械，未办理登记手续或者无证驾驶的，由县级以上人民政府主管农业机械化工作的部门处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_b56e1dea9421_42 := inBand 10000 50000
theorem rule_b56e1dea9421_42 (fen : Nat) :
    check_b56e1dea9421_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b56e1dea9421_42 9999, check_b56e1dea9421_42 10000, check_b56e1dea9421_42 50000, check_b56e1dea9421_42 50001) =
    (false, true, true, false) := by decide

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文
第四十三条　违反本条例规定，驾驶未经安全技术检验或者安全技术检验不合格的拖拉机、联合收割机以及其他自走式农业机械的，由县级以上人民政府主管农业机械化工作的部门给予警告，可并处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_b56e1dea9421_43 := inBand 5000 20000
theorem rule_b56e1dea9421_43 (fen : Nat) :
    check_b56e1dea9421_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b56e1dea9421_43 4999, check_b56e1dea9421_43 5000, check_b56e1dea9421_43 20000, check_b56e1dea9421_43 20001) =
    (false, true, true, false) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文
第二十三条　农产品生产经营者不得有下列行为：
（一）使用国家禁止使用的农业投入品以及其他有毒有害物质；
（二）超范围、超剂量使用农业投入品；
（三）违反国家关于农业投入品使用安全间隔期或者休药期的规定，收获、捕捞、屠宰农产品；
（四）违反有关检验规程屠宰畜禽；
（五）使用危害人体健康的物质对农产品进行清洗、包装、保鲜、储存、运输；
（六）法律、法规禁止的其他行为。
禁止行为 · 「农产品生产经营者不得有下列行为：」
-/
def check_9d0126ff3feb_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9d0126ff3feb_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9d0126ff3feb_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9d0126ff3feb_23, and_assoc]
example : (check_9d0126ff3feb_23 false false false false false false, check_9d0126ff3feb_23 false false false false false true, check_9d0126ff3feb_23 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文
第四十二条　农产品质量安全检测机构、检测人员出具虚假检测报告的，由县级以上人民政府农业农村主管部门没收所收取的检测费用，检测费用不足一万元的，并处五万元以上十万元以下罚款，检测费用一万元以上的，并处检测费用五倍以上十倍以下罚款；对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；使消费者的合法权益受到损害的，农产品质量安全检测机构应当与农产品生产经营者承担连带责任。
因农产品质量安全违法行为受到刑事处罚或者因出具虚假检测报告导致发生重大农产品质量安全事故的检测人员，终身不得从事农产品质量安全检测工作。农产品质量安全检测机构不得聘用上述人员。
农产品质量安全检测机构有前两款违法行为的，由授予其资质的主管部门或者机构吊销该农产品质量安全检测机构的资质证书。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9d0126ff3feb_42 := inBand 5000000 10000000
theorem rule_9d0126ff3feb_42 (fen : Nat) :
    check_9d0126ff3feb_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9d0126ff3feb_42 4999999, check_9d0126ff3feb_42 5000000, check_9d0126ff3feb_42 10000000, check_9d0126ff3feb_42 10000001) =
    (false, true, true, false) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文
第四十三条　农产品生产企业、农民专业合作社、农业社会化服务组织未依照本条例规定建立、保存农产品生产记录，或者伪造、变造农产品生产记录的，由县级以上人民政府农业农村主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_9d0126ff3feb_43 := inBand 500000 2000000
theorem rule_9d0126ff3feb_43 (fen : Nat) :
    check_9d0126ff3feb_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9d0126ff3feb_43 499999, check_9d0126ff3feb_43 500000, check_9d0126ff3feb_43 2000000, check_9d0126ff3feb_43 2000001) =
    (false, true, true, false) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文
第四十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村主管部门按照职责给予批评教育，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款：
（一）农产品生产企业、农民专业合作社、从事农产品收购的单位或者个人未按照规定开具承诺达标合格证；
（二）从事农产品收购的单位或者个人未按照规定收取、保存承诺达标合格证或者其他合格证明。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9d0126ff3feb_44 := inBand 20000 100000
theorem rule_9d0126ff3feb_44 (fen : Nat) :
    check_9d0126ff3feb_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9d0126ff3feb_44 19999, check_9d0126ff3feb_44 20000, check_9d0126ff3feb_44 100000, check_9d0126ff3feb_44 100001) =
    (false, true, true, false) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文
第四十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_9d0126ff3feb_46 := reached 20240101
theorem rule_9d0126ff3feb_46 (d : Nat) (h : check_9d0126ff3feb_46 d) (later : Nat) (le : d ≤ later) :
    check_9d0126ff3feb_46 later := reached_later h le
example : ¬ check_9d0126ff3feb_46 20231231 ∧ check_9d0126ff3feb_46 20240101 := by
  unfold check_9d0126ff3feb_46 reached
  decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文
第十四条　申请省级审定的主要农作物品种应当具备下列条件：
（一）人工选育或者发现并经过改良；
（二）与现有品种有明显区别；
（三）形态特征和生物学特性一致；
（四）遗传性状稳定；
（五）具有符合《农业植物品种命名规定》的名称；
（六）已完成同一生态类型区两个生产周期以上、每个生产周期不少于五个点的品种比较试验。
全部条件 · 「申请省级审定的主要农作物品种应当具备下列条件：」
-/
def check_9b896986ddf7_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_9b896986ddf7_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9b896986ddf7_14 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_9b896986ddf7_14, and_assoc]
example : (check_9b896986ddf7_14 true true true true true true, check_9b896986ddf7_14 true true true true true false, check_9b896986ddf7_14 false true true true true true) =
    (true, false, false) := by decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文
第十九条　省级审定通过的主要农作物品种，有下列情形之一的，经省农作物品种审定委员会审核同意撤销审定，由省人民政府农业农村主管部门发布公告，停止推广、销售：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）标准样品不真实的；
（四）以欺骗、伪造试验数据等不正当方式通过审定的。
任一情形 · 「省级审定通过的主要农作物品种，有下列情形之一的，经省农作物品种审定委员会审核同意撤销审定，由省人民政府农业农村主管部门发布公告，停止推广、销售：」
-/
def check_9b896986ddf7_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9b896986ddf7_19 (x1 x2 x3 x4 : Bool) :
    check_9b896986ddf7_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9b896986ddf7_19, and_assoc]
example : (check_9b896986ddf7_19 false false false false, check_9b896986ddf7_19 false false false true, check_9b896986ddf7_19 true false false false) =
    (false, true, true) := by decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文
第四十二条　违反本条例规定，生产经营假种子的，由县级以上人民政府农业农村主管部门责令停止生产经营，没收违法所得和种子，吊销种子生产经营许可证；违法生产经营的货值金额不足二万元的，并处二万元以上二十万元以下罚款；货值金额二万元以上的，并处货值金额十倍以上二十倍以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_9b896986ddf7_42 := inBand 2000000 20000000
theorem rule_9b896986ddf7_42 (fen : Nat) :
    check_9b896986ddf7_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9b896986ddf7_42 1999999, check_9b896986ddf7_42 2000000, check_9b896986ddf7_42 20000000, check_9b896986ddf7_42 20000001) =
    (false, true, true, false) := by decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文
第四十三条　违反本条例规定，生产经营劣种子的，由县级以上人民政府农业农村主管部门责令停止生产经营，没收违法所得和种子；违法生产经营的货值金额不足二万元的，并处一万元以上十万元以下罚款；货值金额二万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，吊销种子生产经营许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9b896986ddf7_43 := inBand 1000000 10000000
theorem rule_9b896986ddf7_43 (fen : Nat) :
    check_9b896986ddf7_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9b896986ddf7_43 999999, check_9b896986ddf7_43 1000000, check_9b896986ddf7_43 10000000, check_9b896986ddf7_43 10000001) =
    (false, true, true, false) := by decide

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文
第五十三条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_2a89dd8dc4c4_53 := reached 20200701
theorem rule_2a89dd8dc4c4_53 (d : Nat) (h : check_2a89dd8dc4c4_53 d) (later : Nat) (le : d ≤ later) :
    check_2a89dd8dc4c4_53 later := reached_later h le
example : ¬ check_2a89dd8dc4c4_53 20200630 ∧ check_2a89dd8dc4c4_53 20200701 := by
  unfold check_2a89dd8dc4c4_53 reached
  decide

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文
第四十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_f217ee8a4972_43 := reached 20240501
theorem rule_f217ee8a4972_43 (d : Nat) (h : check_f217ee8a4972_43 d) (later : Nat) (le : d ≤ later) :
    check_f217ee8a4972_43 later := reached_later h le
example : ¬ check_f217ee8a4972_43 20240430 ∧ check_f217ee8a4972_43 20240501 := by
  unfold check_f217ee8a4972_43 reached
  decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第三十一条　违反本条例规定，接收未经指定通道动物防疫监督检查站查验进入本省的动物的，由县级以上人民政府农业农村主管部门处五千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3a8f10ad27ae_31 := inBand 500000 1000000
theorem rule_3a8f10ad27ae_31 (fen : Nat) :
    check_3a8f10ad27ae_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3a8f10ad27ae_31 499999, check_3a8f10ad27ae_31 500000, check_3a8f10ad27ae_31 1000000, check_3a8f10ad27ae_31 1000001) =
    (false, true, true, false) := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第三十二条　违反本条例规定，从省外引进乳用、种用动物到达输入地后未按照规定进行隔离观察的，由县级以上人民政府农业农村主管部门责令改正，处五千元以上三万元以下罚款；情节严重的，责令停业整顿，并处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_3a8f10ad27ae_32 := inBand 500000 3000000
theorem rule_3a8f10ad27ae_32 (fen : Nat) :
    check_3a8f10ad27ae_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3a8f10ad27ae_32 499999, check_3a8f10ad27ae_32 500000, check_3a8f10ad27ae_32 3000000, check_3a8f10ad27ae_32 3000001) =
    (false, true, true, false) := by decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文
第三十二条　用人单位和劳动者应当按照法律、法规的规定，通过集体协商，就劳动报酬、工作时间、休息休假、劳动安全卫生、职业培训、保险福利以及女职工、残疾职工和未成年工特殊保护等事项，订立集体合同，并报送人力资源和社会保障部门;人力资源和社会保障部门自收到集体合同文本之日起15日内未提出异议的，集体合同即行生效。
集体合同的期限为1至3年。
日数余量 · 「自收到集体合同文本之日起15日内」
-/
def check_7eb5d47f2ead_32 := remaining .day 15
theorem rule_7eb5d47f2ead_32 (used : Nat) :
    (∃ r : Int, check_7eb5d47f2ead_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7eb5d47f2ead_32 .day 14, check_7eb5d47f2ead_32 .day 15, check_7eb5d47f2ead_32 .day 16, check_7eb5d47f2ead_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文
第十条　申报省级历史文化名城、名镇、名村，应当符合下列条件：
（一）传统风貌建筑集中成片；
（二）保留着传统格局和历史风貌；
（三）历史上曾经作为政治、经济、文化、交通中心，或者作为军事要地，或者发生过重要历史事件，或者其传统产业、历史上建设的重大工程对本地区的发展产生过重要影响。
全部条件 · 「申报省级历史文化名城、名镇、名村，应当符合下列条件：」
-/
def check_19d203796cb7_10 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_19d203796cb7_10 (x1 x2 x3 : Bool) :
    check_19d203796cb7_10 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_19d203796cb7_10, and_assoc]
example : (check_19d203796cb7_10 true true true, check_19d203796cb7_10 true true false, check_19d203796cb7_10 false true true) =
    (true, false, false) := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文
第五十四条　本条例自2018年 1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_19d203796cb7_54 := reached 20180101
theorem rule_19d203796cb7_54 (d : Nat) (h : check_19d203796cb7_54 d) (later : Nat) (le : d ≤ later) :
    check_19d203796cb7_54 later := reached_later h le
example : ¬ check_19d203796cb7_54 20171231 ∧ check_19d203796cb7_54 20180101 := by
  unfold check_19d203796cb7_54 reached
  decide

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文
第二十条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_a8b22c7b0bf9_20 := reached 20221201
theorem rule_a8b22c7b0bf9_20 (d : Nat) (h : check_a8b22c7b0bf9_20 d) (later : Nat) (le : d ≤ later) :
    check_a8b22c7b0bf9_20 later := reached_later h le
example : ¬ check_a8b22c7b0bf9_20 20221130 ∧ check_a8b22c7b0bf9_20 20221201 := by
  unfold check_a8b22c7b0bf9_20 reached
  decide

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文
第十二条　应询人回答询问应当直截了当、客观准确，不得推脱或者回避。不能当场回答的，应当说明原因，经主持人同意后，可以在专题询问会议结束后五日内书面答复询问人并抄送承办机构。
日数余量 · 「五日内」
-/
def check_a3aa5fcbd6a6_12 := remaining .day 5
theorem rule_a3aa5fcbd6a6_12 (used : Nat) :
    (∃ r : Int, check_a3aa5fcbd6a6_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a3aa5fcbd6a6_12 .day 4, check_a3aa5fcbd6a6_12 .day 5, check_a3aa5fcbd6a6_12 .day 6, check_a3aa5fcbd6a6_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第十三条　备案审查工作机构应当每年向本级人大常委会报告备案审查工作情况，由常委会会议审议。
备案审查工作情况报告应当包括规范性文件报送备案的情况、开展审查的情况、审查中发现的主要问题和纠正处理的情况、备案审查制度和能力建设情况等内容。
备案审查工作情况报告根据常委会组成人员的审议意见修改后予以公开发布。
备案审查工作机构应当自备案审查工作情况报告审议结束之日起三十日内，将本级人大常委会听取和审议备案审查工作情况报告的情况，报告上一级人大常委会。
日数余量 · 「自备案审查工作情况报告审议结束之日起三十日内」
-/
def check_53cb005f1437_13 := remaining .day 30
theorem rule_53cb005f1437_13 (used : Nat) :
    (∃ r : Int, check_53cb005f1437_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53cb005f1437_13 .day 29, check_53cb005f1437_13 .day 30, check_53cb005f1437_13 .day 31, check_53cb005f1437_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第十八条　制定机关应当自规范性文件公布之日起三十日内报送备案。
规范性文件报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
纸质材料应当按照公文格式装订成册，一式五份；电子材料应当符合备案审查信息平台的格式标准和要求。
制定机关应当在每年1月31日前，将上一年度制定、修改和废止的规范性文件目录报送备案审查工作机构。
日数余量 · 「自规范性文件公布之日起三十日内」
-/
def check_53cb005f1437_18 := remaining .day 30
theorem rule_53cb005f1437_18 (used : Nat) :
    (∃ r : Int, check_53cb005f1437_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53cb005f1437_18 .day 29, check_53cb005f1437_18 .day 30, check_53cb005f1437_18 .day 31, check_53cb005f1437_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第十九条　县级以上人大常委会办公厅（室）应当自收到备案材料之日起五日内进行形式审查。对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执；对不符合备案要求的，以电子指令形式予以退回并说明理由，制定机关应当自收到电子指令之日起十日内重新报送备案。
办公厅（室）对制定机关的报送工作进行督促检查，并将迟报、漏报等情况予以通报。
日数余量 · 「自收到备案材料之日起五日内」
-/
def check_53cb005f1437_19 := remaining .day 5
theorem rule_53cb005f1437_19 (used : Nat) :
    (∃ r : Int, check_53cb005f1437_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_53cb005f1437_19 .day 4, check_53cb005f1437_19 .day 5, check_53cb005f1437_19 .day 6, check_53cb005f1437_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第二十二条　对规范性文件进行审查，发现规范性文件违反法律、法规规定，有下列情形之一的，应当提出意见：
（一）超越权限，减损公民、法人和其他组织的权利或者增加其义务，违法设定国家机关的权力与责任的；
（二）违法设定行政处罚、行政许可、行政强制，或者对法律、行政法规设定的行政处罚、行政许可、行政强制违法作出调整和改变的；
（三）与法律、法规规定明显不一致，或者与立法目的、原则明显相违背的；
（四）与上级或者本级人民代表大会及其常务委员会的决议、决定相违背的；
（五）违反授权决定，超出授权范围的；
（六）违反法定程序的；
（七）其他违反法律、法规规定的情形。
任一情形 · 「对规范性文件进行审查，发现规范性文件违反法律、法规规定，有下列情形之一的，应当提出意见：」
-/
def check_53cb005f1437_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_53cb005f1437_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_53cb005f1437_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_53cb005f1437_22, and_assoc]
example : (check_53cb005f1437_22 false false false false false false false, check_53cb005f1437_22 false false false false false false true, check_53cb005f1437_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第二十三条　对规范性文件进行审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出意见：
（一）与党中央的重大决策部署不相符或者与国家重大改革方向不一致的；
（二）明显违背社会主义核心价值观和公序良俗的；
（三）采取的措施与其目的不符合比例原则的；
（四）因现实情况发生重大变化而不宜继续施行的；
（五）同一层级的规范性文件之间对同一事项的规定不一致，严重影响规范性文件适用的；
（六）其他明显不适当的情形。
任一情形 · 「对规范性文件进行审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出意见：」
-/
def check_53cb005f1437_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_53cb005f1437_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_53cb005f1437_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_53cb005f1437_23, and_assoc]
example : (check_53cb005f1437_23 false false false false false false, check_53cb005f1437_23 false false false false false true, check_53cb005f1437_23 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第二十六条　对不属于本级人大常委会审查范围的审查要求、审查建议，备案审查工作机构应当自收到之日起十日内移送有关备案审查机关处理。备案审查工作机构在移送审查要求、审查建议时，可以向有关机关提出研究处理的意见和建议。
日数余量 · 「自收到之日起十日内」
-/
def check_53cb005f1437_26 := remaining .day 10
theorem rule_53cb005f1437_26 (used : Nat) :
    (∃ r : Int, check_53cb005f1437_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_53cb005f1437_26 .day 9, check_53cb005f1437_26 .day 10, check_53cb005f1437_26 .day 11, check_53cb005f1437_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第二十七条　有下列情形之一的，县级以上人大常委会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整的；
（二）涉及重要法律、法规实施的；
（三）涉及人民群众切身利益和社会普遍关注的重大问题的；
（四）上级人民代表大会及其常务委员会要求开展专项审查的；
（五）发现特定领域或者相关类别的规范性文件存在共性问题的；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，县级以上人大常委会可以对相关规范性文件进行专项审查：」
-/
def check_53cb005f1437_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_53cb005f1437_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_53cb005f1437_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_53cb005f1437_27, and_assoc]
example : (check_53cb005f1437_27 false false false false false false, check_53cb005f1437_27 false false false false false true, check_53cb005f1437_27 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第三十一条　国家机关、社会组织、企业事业单位和公民提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容。
备案审查工作机构负责对审查要求、审查建议进行接收、登记。审查要求、审查建议的内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五日内告知提起人予以补充完整。对不属于规范性文件的，告知提起人不予登记。
备案审查工作机构收到审查要求或者审查建议后，应当在三个月内提出审查意见。情况特殊的，可以适当延长审查期限，但一般不得超过六个月。
日数余量 · 「自收到审查要求、审查建议之日起五日内」
-/
def check_53cb005f1437_31 := remaining .day 5
theorem rule_53cb005f1437_31 (used : Nat) :
    (∃ r : Int, check_53cb005f1437_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_53cb005f1437_31 .day 4, check_53cb005f1437_31 .day 5, check_53cb005f1437_31 .day 6, check_53cb005f1437_31 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第三十二条　审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立的；
（二）对建议审查的同一事项已有审查结论的；
（三）建议审查的规范性文件相关规定已经修改或者废止的；
（四）制定机关同意修改或者废止并提出书面处理计划的；
（五）其他不需要启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内，告知审查建议提起人并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_53cb005f1437_32 := remaining .day 10
theorem rule_53cb005f1437_32 (used : Nat) :
    (∃ r : Int, check_53cb005f1437_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_53cb005f1437_32 .day 9, check_53cb005f1437_32 .day 10, check_53cb005f1437_32 .day 11, check_53cb005f1437_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第三十九条　经常委会会议审议，认为规范性文件存在本条例第二十二条、第二十三条所列情形，应当予以撤销的，依法作出撤销决定，并向社会公布；应当予以修改或者废止的，制定机关应当及时处理，并在处理后三十日内向人大常委会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_53cb005f1437_39 := remaining .day 30
theorem rule_53cb005f1437_39 (used : Nat) :
    (∃ r : Int, check_53cb005f1437_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_53cb005f1437_39 .day 29, check_53cb005f1437_39 .day 30, check_53cb005f1437_39 .day 31, check_53cb005f1437_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第四十三条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_53cb005f1437_43 := reached 20241001
theorem rule_53cb005f1437_43 (d : Nat) (h : check_53cb005f1437_43 d) (later : Nat) (le : d ≤ later) :
    check_53cb005f1437_43 later := reached_later h le
example : ¬ check_53cb005f1437_43 20240930 ∧ check_53cb005f1437_43 20241001 := by
  unfold check_53cb005f1437_43 reached
  decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文
第八条　县、不设区的市、市辖区、乡、镇选举委员会的职责：
（一）主持本级人民代表大会代表的选举；
（二）宣传贯彻选举法、本细则和有关选举的规定；
（三）制定选举工作方案，编制选举经费预算，培训选举工作骨干，检查指导选举工作；
（四）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；
（五）进行选民登记，审查选民资格，公布选民名单，受理对于选民名单不同意见的申诉，并作出决定，印制选民证；
（六）指导各选区提名推荐代表候选人，了解核实各政党、各人民团体和选民依法联名推荐的代表候选人的情况并向选民介绍代表候选人情况，根据较多数选民的意见，确定和公布正式代表候选人名单；
（七）确定和公布选举日期，制定投票办法，主持投票选举，确定选举结果是否有效，公布当选代表名单；
（八）受理对破坏选举工作或者其他违法行为的检举和控告，提交有关单位或者司法机关处理；
（九）向本级人民代表大会常务委员会或者乡、镇人民代表大会汇报选举工作情况，总结报告选举工作；
（十）做好选举工作的文书、资料、统计报表和工作总结，并于选举工作结束后的二十日内，报送人民代表大会常务委员会或者乡、镇人民代表大会存档。
乡、镇选举委员会受县、不设区的市、市辖区选举委员会的委托，办理县、不设区的市、市辖区人民代表大会代表的选举工作。
日数余量 · 「二十日内」
-/
def check_4d4f4eb0ccae_8 := remaining .day 20
theorem rule_4d4f4eb0ccae_8 (used : Nat) :
    (∃ r : Int, check_4d4f4eb0ccae_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4d4f4eb0ccae_8 .day 19, check_4d4f4eb0ccae_8 .day 20, check_4d4f4eb0ccae_8 .day 21, check_4d4f4eb0ccae_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文
第二十九条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_2ea40d7bdc68_29 := reached 20190601
theorem rule_2ea40d7bdc68_29 (d : Nat) (h : check_2ea40d7bdc68_29 d) (later : Nat) (le : d ≤ later) :
    check_2ea40d7bdc68_29 later := reached_later h le
example : ¬ check_2ea40d7bdc68_29 20190531 ∧ check_2ea40d7bdc68_29 20190601 := by
  unfold check_2ea40d7bdc68_29 reached
  decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第十一条　房屋征收部门应当在设区的市、县（市、区）人民政府作出房屋征收决定前，对房屋征收范围内房屋的权属、区位、用途、建筑面积、家庭成员状况等情况组织调查登记。对未经产权登记或者权属不明确的房屋，设区的市、县（市、区）人民政府应当组织有关部门依法进行调查认定。
调查结果在房屋征收范围内公布，公布期限不少于七日。对调查结果有异议的，应当在公布期限内向房屋征收部门提出书面核实申请，房屋征收部门在受理申请后十五日内予以核实并告知申请人。
被征收人应当配合入户调查登记工作。对拒绝配合的，已在不动产登记簿上登记的房屋，以不动产登记簿记载的内容为准；未在不动产登记簿上登记的房屋，以外围测量为准。被征收人家庭成员状况，以公安机关登记的信息为准。
日数余量 · 「十五日内」
-/
def check_26b4a3b2de48_11 := remaining .day 15
theorem rule_26b4a3b2de48_11 (used : Nat) :
    (∃ r : Int, check_26b4a3b2de48_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_26b4a3b2de48_11 .day 14, check_26b4a3b2de48_11 .day 15, check_26b4a3b2de48_11 .day 16, check_26b4a3b2de48_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第十六条　设区的市、县（市、区）人民政府应当根据征收补偿方案、社会稳定风险评估结论和征收补偿费用到位情况等作出房屋征收决定，并在五日内进行公告。
被征收人对房屋征收决定不服的，可以依法向上一级人民政府申请行政复议，或者依法向人民法院提起行政诉讼。
日数余量 · 「五日内」
-/
def check_26b4a3b2de48_16 := remaining .day 5
theorem rule_26b4a3b2de48_16 (used : Nat) :
    (∃ r : Int, check_26b4a3b2de48_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_26b4a3b2de48_16 .day 4, check_26b4a3b2de48_16 .day 5, check_26b4a3b2de48_16 .day 6, check_26b4a3b2de48_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文
第十条　申报土地整治项目，应当符合下列条件：
（一）符合土地整治年度计划；
（二）土地相对集中连片，具备基本农业生产条件；
（三）经项目涉及地村民会议三分之二以上成员或者三分之二以上村民代表同意；
（四）土地权属明晰,无土地权属纠纷。
全部条件 · 「申报土地整治项目，应当符合下列条件：」
-/
def check_eda67111f45a_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_eda67111f45a_10 (x1 x2 x3 x4 : Bool) :
    check_eda67111f45a_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_eda67111f45a_10, and_assoc]
example : (check_eda67111f45a_10 true true true true, check_eda67111f45a_10 true true true false, check_eda67111f45a_10 false true true true) =
    (true, false, false) := by decide

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文
第三十七条　本条例自2014年10月1日起施行。
施行日 · 「本条例自2014年10月1日起施行。」
-/
def check_eda67111f45a_37 := reached 20141001
theorem rule_eda67111f45a_37 (d : Nat) (h : check_eda67111f45a_37 d) (later : Nat) (le : d ≤ later) :
    check_eda67111f45a_37 later := reached_later h le
example : ¬ check_eda67111f45a_37 20140930 ∧ check_eda67111f45a_37 20141001 := by
  unfold check_eda67111f45a_37 reached
  decide

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文
第四十五条　本条例自2020年 1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_a3f3f8843a0e_45 := reached 20200101
theorem rule_a3f3f8843a0e_45 (d : Nat) (h : check_a3f3f8843a0e_45 d) (later : Nat) (le : d ≤ later) :
    check_a3f3f8843a0e_45 later := reached_later h le
example : ¬ check_a3f3f8843a0e_45 20191231 ∧ check_a3f3f8843a0e_45 20200101 := by
  unfold check_a3f3f8843a0e_45 reached
  decide

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文
第二十六条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_cc6f32264b6f_26 := reached 20231201
theorem rule_cc6f32264b6f_26 (d : Nat) (h : check_cc6f32264b6f_26 d) (later : Nat) (le : d ≤ later) :
    check_cc6f32264b6f_26 later := reached_later h le
example : ¬ check_cc6f32264b6f_26 20231130 ∧ check_cc6f32264b6f_26 20231201 := by
  unfold check_cc6f32264b6f_26 reached
  decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第八十七条　法规、规章有下列情形之一的，由有关机关依照本条例第八十八条规定的权限予以改变或者撤销：
（一）超越权限的；
（二）下位法违反上位法规定的；
（三）规章之间对同一事项的规定不一致，经裁决应当改变或者撤销一方的规定的；
（四）规章的规定被认为不适当，应当予以改变或者撤销的；
（五）违背法定程序的。
任一情形 · 「法规、规章有下列情形之一的，由有关机关依照本条例第八十八条规定的权限予以改变或者撤销：」
-/
def check_5801dd930fe3_87 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5801dd930fe3_87 (x1 x2 x3 x4 x5 : Bool) :
    check_5801dd930fe3_87 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5801dd930fe3_87, and_assoc]
example : (check_5801dd930fe3_87 false false false false false, check_5801dd930fe3_87 false false false false true, check_5801dd930fe3_87 true false false false false) =
    (false, true, true) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第八十九条　省人民代表大会及其常务委员会制定的法规，应当在公布后三十日内，报全国人民代表大会常务委员会和国务院备案；设区的市的人民代表大会及其常务委员会制定的法规，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「三十日内」
-/
def check_5801dd930fe3_89 := remaining .day 30
theorem rule_5801dd930fe3_89 (used : Nat) :
    (∃ r : Int, check_5801dd930fe3_89 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5801dd930fe3_89 .day 29, check_5801dd930fe3_89 .day 30, check_5801dd930fe3_89 .day 31, check_5801dd930fe3_89 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第九十一条　省人民代表大会法制委员会在依照本条例第九十条规定进行审查时，认为设区的市的法规同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的法规相抵触，或者不适当的，可以向制定机关提出书面审查意见。制定机关应当在接到意见后六十日内提出是否修改的意见，并向法制委员会反馈。
省人民代表大会法制委员会经审查认为设区的市的法规，同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的法规相抵触，或者不适当的，而制定机关不予修改的，应当向常务委员会主任会议报告，由常务委员会提请省人民代表大会予以撤销。
日数余量 · 「六十日内」
-/
def check_5801dd930fe3_91 := remaining .day 60
theorem rule_5801dd930fe3_91 (used : Nat) :
    (∃ r : Int, check_5801dd930fe3_91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5801dd930fe3_91 .day 59, check_5801dd930fe3_91 .day 60, check_5801dd930fe3_91 .day 61, check_5801dd930fe3_91 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第九十六条　省人民代表大会及其常务委员会制定、修改、废止的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，在其常务委员会公报、《山西日报》和本行政区域内普遍发行的其他报纸上刊登，并在山西人大网上发布。《山西日报》和本行政区域内普遍发行的其他报纸应当在法规通过之日起十日内刊登公布法规的公告、法规文本以及草案说明、审议结果报告等。
设区的市制定、修改、废止的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，应当及时在该市人民代表大会常务委员会公报和本行政区域内普遍发行的报纸上刊登，并在该市人民代表大会常务委员会官网上发布。
在常务委员会公报上刊登的法规文本为标准文本。
日数余量 · 「十日内」
-/
def check_5801dd930fe3_96 := remaining .day 10
theorem rule_5801dd930fe3_96 (used : Nat) :
    (∃ r : Int, check_5801dd930fe3_96 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5801dd930fe3_96 .day 9, check_5801dd930fe3_96 .day 10, check_5801dd930fe3_96 .day 11, check_5801dd930fe3_96 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第一百条　省人民代表大会及其常务委员会制定的法规公布后，根据法规规定制定的实施性的规范性文件，应当在该法规生效之日起九十日内公布，并在公布后三十日内报常务委员会备案。
日数余量 · 「九十日内」
-/
def check_5801dd930fe3_100 := remaining .day 90
theorem rule_5801dd930fe3_100 (used : Nat) :
    (∃ r : Int, check_5801dd930fe3_100 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_5801dd930fe3_100 .day 89, check_5801dd930fe3_100 .day 90, check_5801dd930fe3_100 .day 91, check_5801dd930fe3_100 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文
第五十四条　违反本条例规定，在已实行生活垃圾分类管理的区域，生活垃圾分类投放管理责任人未按照分类标准和实际需要，合理设置生活垃圾分类投放点、收集容器的，由县级以上人民政府市容环境卫生主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_87fdbc05e6f0_54 := inBand 500000 3000000
theorem rule_87fdbc05e6f0_54 (fen : Nat) :
    check_87fdbc05e6f0_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_87fdbc05e6f0_54 499999, check_87fdbc05e6f0_54 500000, check_87fdbc05e6f0_54 3000000, check_87fdbc05e6f0_54 3000001) =
    (false, true, true, false) := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文
第五十五条　违反本条例规定，在已实行生活垃圾分类管理的区域，未在指定投放点的收集容器分类投放生活垃圾的，由县级以上人民政府市容环境卫生主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_87fdbc05e6f0_55 := inBand 5000000 50000000
theorem rule_87fdbc05e6f0_55 (fen : Nat) :
    check_87fdbc05e6f0_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_87fdbc05e6f0_55 4999999, check_87fdbc05e6f0_55 5000000, check_87fdbc05e6f0_55 50000000, check_87fdbc05e6f0_55 50000001) =
    (false, true, true, false) := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文
第五十六条　违反本条例规定，在已实行生活垃圾分类管理的区域，收集、运输单位将已经分类投放的生活垃圾混合收集、运输的，由县级以上人民政府市容环境卫生主管部门责令改正；拒不改正的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_87fdbc05e6f0_56 := inBand 5000000 50000000
theorem rule_87fdbc05e6f0_56 (fen : Nat) :
    check_87fdbc05e6f0_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_87fdbc05e6f0_56 4999999, check_87fdbc05e6f0_56 5000000, check_87fdbc05e6f0_56 50000000, check_87fdbc05e6f0_56 50000001) =
    (false, true, true, false) := by decide

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文
第二十五条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_215eb8c8f34a_25 := reached 20210101
theorem rule_215eb8c8f34a_25 (d : Nat) (h : check_215eb8c8f34a_25 d) (later : Nat) (le : d ≤ later) :
    check_215eb8c8f34a_25 later := reached_later h le
example : ¬ check_215eb8c8f34a_25 20201231 ∧ check_215eb8c8f34a_25 20210101 := by
  unfold check_215eb8c8f34a_25 reached
  decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第三十二条　禁止影响环境卫生的下列行为：
（一）随地吐痰、吐口香糖，乱扔烟蒂、纸屑、果皮及食品包装等废弃物，随地便溺；
（二）从车辆内或者建筑物、构筑物上向外抛掷杂物、废弃物；
（三）在非指定地点倾倒垃圾、粪便以及污水、污泥等废弃物或者将废弃物倒入、排入排水管道或者沟渠等设施；
（四）在露天场所或者垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物；
（五）在住宅区内从事产生废气、废水、废渣的经营活动，影响居民正常生活；
（六）违规占用道路、桥梁、人行天桥、地下通道、广场及其他公共场所设摊经营、堆放物料、拍卖或者兜售物品。
禁止行为 · 「禁止影响环境卫生的下列行为：」
-/
def check_6a364033d690_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6a364033d690_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6a364033d690_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6a364033d690_32, and_assoc]
example : (check_6a364033d690_32 false false false false false false, check_6a364033d690_32 false false false false false true, check_6a364033d690_32 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第五十五条　城乡环境综合治理执法人员应当依法履行监督管理职责，文明、规范执法，不得有下列行为：
（一）违反法定程序进行执法；
（二）收缴罚款未出具专用收据；
（三）故意损坏、擅自处理或者侵占他人物品；
（四）辱骂、殴打他人；
（五）法律、法规禁止的其他行为。
禁止行为 · 「城乡环境综合治理执法人员应当依法履行监督管理职责，文明、规范执法，不得有下列行为：」
-/
def check_6a364033d690_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6a364033d690_55 (x1 x2 x3 x4 x5 : Bool) :
    check_6a364033d690_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6a364033d690_55, and_assoc]
example : (check_6a364033d690_55 false false false false false, check_6a364033d690_55 false false false false true, check_6a364033d690_55 true false false false false) =
    (false, true, true) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第五十七条　违反本条例规定，责任区的容貌与秩序、环境卫生未达到有关标准的，由有关主管部门予以警告，责令改正；拒不改正的，可以对单位处五百元以上二千元以下罚款，对个人处一百元以上二百元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_6a364033d690_57 := inBand 50000 200000
theorem rule_6a364033d690_57 (fen : Nat) :
    check_6a364033d690_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6a364033d690_57 49999, check_6a364033d690_57 50000, check_6a364033d690_57 200000, check_6a364033d690_57 200001) =
    (false, true, true, false) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第五十八条　违反本条例规定，未按照批准的设计方案对建筑立面进行建设或者改造的，由有关主管部门予以警告，并责令限期改正；拒不改正的，对单位处五千元以上三万元以下罚款，对个人处一千元以上三千元以下罚款，可以代为改正，改正的费用由违法行为人承担。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6a364033d690_58 := inBand 500000 3000000
theorem rule_6a364033d690_58 (fen : Nat) :
    check_6a364033d690_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6a364033d690_58 499999, check_6a364033d690_58 500000, check_6a364033d690_58 3000000, check_6a364033d690_58 3000001) =
    (false, true, true, false) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第五十九条　违反本条例规定，有下列情形之一的，由有关主管部门予以警告，并责令改正或者限期清理；拒不改正或者清理的，对单位处一千元以上五千元以下罚款，对个人处五十元以上二百元以下罚款，可以代为清理，清理费用由违法行为人承担：
（一）搭建、堆放、吊挂影响城镇容貌的物品的；
（二）在城镇道路、建筑物、构筑物、树木、市政及其他设施上涂写、刻画，擅自张贴广告、墙报、标语和海报等宣传品的；
（三）违反本条例第二十一条第二款、第二十二条有关摊位、摊点卫生管理规定的；
（四）使用高音喇叭、音响器材等发出超过国家标准的噪声干扰周围居民生活的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6a364033d690_59 := inBand 100000 500000
theorem rule_6a364033d690_59 (fen : Nat) :
    check_6a364033d690_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6a364033d690_59 99999, check_6a364033d690_59 100000, check_6a364033d690_59 500000, check_6a364033d690_59 500001) =
    (false, true, true, false) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第六十条　违反本条例规定，有下列行为之一的，由有关主管部门责令限期改正，并处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）围挡、侵占、损毁园林绿地的；
（二）损毁、盗窃、占用城乡环境卫生设施，或者擅自关闭、拆除、迁移或者改变其使用性质和内部结构的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6a364033d690_60 := inBand 200000 1000000
theorem rule_6a364033d690_60 (fen : Nat) :
    check_6a364033d690_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6a364033d690_60 199999, check_6a364033d690_60 200000, check_6a364033d690_60 1000000, check_6a364033d690_60 1000001) =
    (false, true, true, false) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第六十一条　违反本条例规定，机动车辆运载垃圾、渣土、灰浆等易抛洒物和液体，未采取覆盖或者密闭措施的，由县级以上人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_6a364033d690_61 := inBand 200000 2000000
theorem rule_6a364033d690_61 (fen : Nat) :
    check_6a364033d690_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6a364033d690_61 199999, check_6a364033d690_61 200000, check_6a364033d690_61 2000000, check_6a364033d690_61 2000001) =
    (false, true, true, false) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第六十二条　违反本条例规定，在城市住宅小区内饲养家禽、家畜的，或者饲养宠物影响环境卫生的，由有关主管部门责令限期处理；拒不处理的，予以没收，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_6a364033d690_62 := inBand 5000 20000
theorem rule_6a364033d690_62 (fen : Nat) :
    check_6a364033d690_62 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6a364033d690_62 4999, check_6a364033d690_62 5000, check_6a364033d690_62 20000, check_6a364033d690_62 20001) =
    (false, true, true, false) := by decide

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文
第十条　申请取用城市规划区内地下水有下列情形之一的，不予审核同意和批准：
（一）城市公共供水管网到达的地区；
（二）可以利用地表水供水的；
（三）没有回灌措施的地下水严重超采区；
（四）建筑物或者构筑物安全保护区；
（五）城市规划确定的公共供水水源地和发展区；
（六）其他不宜取水的地方。
任一情形 · 「申请取用城市规划区内地下水有下列情形之一的，不予审核同意和批准：」
-/
def check_30a492a1f802_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_30a492a1f802_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_30a492a1f802_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_30a492a1f802_10, and_assoc]
example : (check_30a492a1f802_10 false false false false false false, check_30a492a1f802_10 false false false false false true, check_30a492a1f802_10 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文
第三十二条　城市专用消防栓由城市供水单位安装、维修和管理，公安消防机构负责监督检查，严禁任何单位和个人私自启用。消防单位应当在火警后三日内将失火时间、地点、用水量报送城市供水单位。
日数余量 · 「三日内」
-/
def check_30a492a1f802_32 := remaining .day 3
theorem rule_30a492a1f802_32 (used : Nat) :
    (∃ r : Int, check_30a492a1f802_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_30a492a1f802_32 .day 2, check_30a492a1f802_32 .day 3, check_30a492a1f802_32 .day 4, check_30a492a1f802_32 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文
第三十四条　违反本条例规定，城市公共供水单位和自建设施供水单位有下列行为之一的，由县级以上人民政府城市供水主管部门责令改正，可并处五千元以上三万元以下的罚款；情节严重的，报经县级以上人民政府批准，可以责令停业整顿；给用水单位和个人造成经济损失的，应当依法赔偿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或上级机关可以给予行政处分：
（一）供水水质不符合国家规定标准的；
（二）供水水压达不到最低服务水压的；
（三）擅自停止供水或者未履行停水通知义务的；
（四）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_30a492a1f802_34 := inBand 500000 3000000
theorem rule_30a492a1f802_34 (fen : Nat) :
    check_30a492a1f802_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_30a492a1f802_34 499999, check_30a492a1f802_34 500000, check_30a492a1f802_34 3000000, check_30a492a1f802_34 3000001) =
    (false, true, true, false) := by decide

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文
第三十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府城市供水主管部门责令限期改正，可并处三千元以上三万元以下罚款；造成经济损失的，应当依法赔偿；情节严重的，除下列第（二）项行为外，经县级以上人民政府批准，可以在一定时间内停止供水：
（一）盗用或者转供城市公共供水的；
（二）在规定的城市公共供水管道及其附属设施的安全保护范围内进行危害供水设施安全活动的；
（三）擅自将自建设施供水管网系统与城市公共供水管网系统连接的；
（四）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接的；
（五）在城市公共供水管道上直接装泵抽水的；
（六）擅自拆除、改装或者迁移城市公共供水设施的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_30a492a1f802_35 := inBand 300000 3000000
theorem rule_30a492a1f802_35 (fen : Nat) :
    check_30a492a1f802_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_30a492a1f802_35 299999, check_30a492a1f802_35 300000, check_30a492a1f802_35 3000000, check_30a492a1f802_35 3000001) =
    (false, true, true, false) := by decide

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文
第三十七条　新建、改建和扩建的工程项目未按照规定配套建设节约用水设施或者节约用水设施经验收没有达到国家规定的要求，擅自投入使用的，由县级以上人民政府有关部门或者流域管理机构依据职权，责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_30a492a1f802_37 := inBand 5000000 10000000
theorem rule_30a492a1f802_37 (fen : Nat) :
    check_30a492a1f802_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_30a492a1f802_37 4999999, check_30a492a1f802_37 5000000, check_30a492a1f802_37 10000000, check_30a492a1f802_37 10000001) =
    (false, true, true, false) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文
第七条　县级以上人民政府建设行政主管部门、土地行政主管部门应当依法履行职责，实行政务公开，公示房地产交易程序、收费项目及收费标准;房屋所有权登记和土地使用权登记应当自受理登记之日起十五个工作日内完成。
工作日数余量 · 「自受理登记之日起十五个工作日内」
-/
def check_f9c337ff9d6b_7 := remaining .workday 15
theorem rule_f9c337ff9d6b_7 (used : Nat) :
    (∃ r : Int, check_f9c337ff9d6b_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f9c337ff9d6b_7 .workday 14, check_f9c337ff9d6b_7 .workday 15, check_f9c337ff9d6b_7 .workday 16, check_f9c337ff9d6b_7 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文
第九条　房地产转让时，双方当事人应当签订书面转让合同，并自合同签订之日起三十日内，按照《中华人民共和国城市房地产管理法》第六十条的规定办理登记手续。
日数余量 · 「自合同签订之日起三十日内」
-/
def check_f9c337ff9d6b_9 := remaining .day 30
theorem rule_f9c337ff9d6b_9 (used : Nat) :
    (∃ r : Int, check_f9c337ff9d6b_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9c337ff9d6b_9 .day 29, check_f9c337ff9d6b_9 .day 30, check_f9c337ff9d6b_9 .day 31, check_f9c337ff9d6b_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文
第二十条　房地产开发企业应当自商品房交付使用之日起三十日内，将需要由其提供的办理房屋权属登记的资料报送商品房所在地市、县（市）人民政府建设行政主管部门，并应当协助商品房买受人办理房屋所有权登记手续和土地使用权变更登记手续。
房地产开发企业向买受人交付商品房时，应当提供住宅质量保证书和住宅使用说明书，并按国家规定承担保修责任。
日数余量 · 「自商品房交付使用之日起三十日内」
-/
def check_f9c337ff9d6b_20 := remaining .day 30
theorem rule_f9c337ff9d6b_20 (used : Nat) :
    (∃ r : Int, check_f9c337ff9d6b_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9c337ff9d6b_20 .day 29, check_f9c337ff9d6b_20 .day 30, check_f9c337ff9d6b_20 .day 31, check_f9c337ff9d6b_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文
第二十一条　商品房销售按建筑面积或者套内建筑面积计价，当事人应当在合同中载明约定面积与产权登记面积发生误差的处理方式。
合同未约定面积误差处理方式的，按以下办法处理:
（一）面积误差比绝对值在3%以内（含3%）的，据实结算房价款;
（二）面积误差比绝对值超出3%时，买受人有权退房。买受人退房的，房地产开发企业应当在买受人提出退房之日起三十日内将买受人已付房价款退还给买受人，同时支付已付房价款利息。买受人不退房的，产权登记面积大于合同约定面积时，面积误差比绝对值在3%以内（含3%）部分的房价款由买受人补足;超出3%部分的房价款由房地产开发企业承担，产权归买受人。产权登记面积小于合同约定面积时，面积误差比绝对值在3%以内（含3%）部分的房价款由房地产开发企业返还买受人;绝对值超出3%部分的房价款由房地产开发企业双倍返还买受人。
当事人对商品房销售合同约定的面积与实际交付的面积有异议的，可以委托具有相应测绘资质的机构进行测绘。
日数余量 · 「三十日内」
-/
def check_f9c337ff9d6b_21 := remaining .day 30
theorem rule_f9c337ff9d6b_21 (used : Nat) :
    (∃ r : Int, check_f9c337ff9d6b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9c337ff9d6b_21 .day 29, check_f9c337ff9d6b_21 .day 30, check_f9c337ff9d6b_21 .day 31, check_f9c337ff9d6b_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文
第四十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_4f5332f62436_42 := reached 20260501
theorem rule_4f5332f62436_42 (d : Nat) (h : check_4f5332f62436_42 d) (later : Nat) (le : d ≤ later) :
    check_4f5332f62436_42 later := reached_later h le
example : ¬ check_4f5332f62436_42 20260430 ∧ check_4f5332f62436_42 20260501 := by
  unfold check_4f5332f62436_42 reached
  decide

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文
第三十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_830139da6ce9_34 := reached 20220101
theorem rule_830139da6ce9_34 (d : Nat) (h : check_830139da6ce9_34 d) (later : Nat) (le : d ≤ later) :
    check_830139da6ce9_34 later := reached_later h le
example : ¬ check_830139da6ce9_34 20211231 ∧ check_830139da6ce9_34 20220101 := by
  unfold check_830139da6ce9_34 reached
  decide

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文
第三十四条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_353f3def5c6e_34 := reached 20200701
theorem rule_353f3def5c6e_34 (d : Nat) (h : check_353f3def5c6e_34 d) (later : Nat) (le : d ≤ later) :
    check_353f3def5c6e_34 later := reached_later h le
example : ¬ check_353f3def5c6e_34 20200630 ∧ check_353f3def5c6e_34 20200701 := by
  unfold check_353f3def5c6e_34 reached
  decide

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文
第六十条　违反本条例规定，运输渣土、土方、砂石、垃圾、灰浆、煤炭等散装、流体物料的车辆，未采取密闭措施防止物料遗撒、泄漏的，由县级以上人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_224eedd27f0b_60 := inBand 200000 2000000
theorem rule_224eedd27f0b_60 (fen : Nat) :
    check_224eedd27f0b_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_224eedd27f0b_60 199999, check_224eedd27f0b_60 200000, check_224eedd27f0b_60 2000000, check_224eedd27f0b_60 2000001) =
    (false, true, true, false) := by decide

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文
第六十二条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_224eedd27f0b_62 := reached 20190101
theorem rule_224eedd27f0b_62 (d : Nat) (h : check_224eedd27f0b_62 d) (later : Nat) (le : d ≤ later) :
    check_224eedd27f0b_62 later := reached_later h le
example : ¬ check_224eedd27f0b_62 20181231 ∧ check_224eedd27f0b_62 20190101 := by
  unfold check_224eedd27f0b_62 reached
  decide

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文
第五十八条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_e27fb7a7b4a1_58 := reached 20250901
theorem rule_e27fb7a7b4a1_58 (d : Nat) (h : check_e27fb7a7b4a1_58 d) (later : Nat) (le : d ≤ later) :
    check_e27fb7a7b4a1_58 later := reached_later h le
example : ¬ check_e27fb7a7b4a1_58 20250831 ∧ check_e27fb7a7b4a1_58 20250901 := by
  unfold check_e27fb7a7b4a1_58 reached
  decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第十二条　生产经营单位的主要负责人、管理人员应当履行安全生产职责，不得有下列行为：
（一）指挥、强令或者放任从业人员违章、冒险作业；
（二）超过核定的生产能力、生产强度或者生产定员组织生产；
（三）违反操作规程、生产工艺、技术标准或者安全管理规定组织作业；
（四）法律、法规禁止的其他行为。
禁止行为 · 「生产经营单位的主要负责人、管理人员应当履行安全生产职责，不得有下列行为：」
-/
def check_d5ea0dcba52e_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d5ea0dcba52e_12 (x1 x2 x3 x4 : Bool) :
    check_d5ea0dcba52e_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d5ea0dcba52e_12, and_assoc]
example : (check_d5ea0dcba52e_12 false false false false, check_d5ea0dcba52e_12 false false false true, check_d5ea0dcba52e_12 true false false false) =
    (false, true, true) := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第七十一条　违反本条例规定，生产经营单位未按照规定设置安全生产管理机构或者配备安全生产管理人员、注册安全工程师的，由负有安全生产监督管理职责的部门责令限期改正，处一万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d5ea0dcba52e_71 := inBand 1000000 10000000
theorem rule_d5ea0dcba52e_71 (fen : Nat) :
    check_d5ea0dcba52e_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d5ea0dcba52e_71 999999, check_d5ea0dcba52e_71 1000000, check_d5ea0dcba52e_71 10000000, check_d5ea0dcba52e_71 10000001) =
    (false, true, true, false) := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第七十二条　生产经营单位有下列行为之一的，由负有安全生产监督管理职责的部门责令限期改正，处一万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
（一）未建立事故隐患排查治理制度，或者重大事故隐患排查治理情况未按照规定报告的；
（二）从事国家和行业部门认定的危险作业，违反本条例规定的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d5ea0dcba52e_72 := inBand 1000000 10000000
theorem rule_d5ea0dcba52e_72 (fen : Nat) :
    check_d5ea0dcba52e_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d5ea0dcba52e_72 999999, check_d5ea0dcba52e_72 1000000, check_d5ea0dcba52e_72 10000000, check_d5ea0dcba52e_72 10000001) =
    (false, true, true, false) := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第七十四条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_d5ea0dcba52e_74 := reached 20230301
theorem rule_d5ea0dcba52e_74 (d : Nat) (h : check_d5ea0dcba52e_74 d) (later : Nat) (le : d ≤ later) :
    check_d5ea0dcba52e_74 later := reached_later h le
example : ¬ check_d5ea0dcba52e_74 20230228 ∧ check_d5ea0dcba52e_74 20230301 := by
  unfold check_d5ea0dcba52e_74 reached
  decide

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文
第二十九条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_3db002981768_29 := reached 20200701
theorem rule_3db002981768_29 (d : Nat) (h : check_3db002981768_29 d) (later : Nat) (le : d ≤ later) :
    check_3db002981768_29 later := reached_later h le
example : ¬ check_3db002981768_29 20200630 ∧ check_3db002981768_29 20200701 := by
  unfold check_3db002981768_29 reached
  decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文
第四十六条　代表有下列情形之一的，其代表资格终止：
（一）代表迁出或者调离本行政区域的；
（二）辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
任一情形 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_7c3410b654ad_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7c3410b654ad_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7c3410b654ad_46 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7c3410b654ad_46, and_assoc]
example : (check_7c3410b654ad_46 false false false false false false false, check_7c3410b654ad_46 false false false false false false true, check_7c3410b654ad_46 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文
第五十条　本办法自2021年3月1日起施行。
施行日 · 「本办法自2021年3月1日起施行。」
-/
def check_7c3410b654ad_50 := reached 20210301
theorem rule_7c3410b654ad_50 (d : Nat) (h : check_7c3410b654ad_50 d) (later : Nat) (le : d ≤ later) :
    check_7c3410b654ad_50 later := reached_later h le
example : ¬ check_7c3410b654ad_50 20210228 ∧ check_7c3410b654ad_50 20210301 := by
  unfold check_7c3410b654ad_50 reached
  decide

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文
第三十七条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_fee73ff7866d_37 := reached 20260901
theorem rule_fee73ff7866d_37 (d : Nat) (h : check_fee73ff7866d_37 d) (later : Nat) (le : d ≤ later) :
    check_fee73ff7866d_37 later := reached_later h le
example : ¬ check_fee73ff7866d_37 20260831 ∧ check_fee73ff7866d_37 20260901 := by
  unfold check_fee73ff7866d_37 reached
  decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文
第十条　承包期内，发包方不得收回承包土地，但有下列情形之一的，发包方应当依法收回承包土地：
（一）耕地、草地农村承包经营户内家庭成员全部死亡；
（二）林地农村承包经营户内家庭成员全部死亡且无继承人；
（三）农村承包经营户内家庭成员全部迁入其他集体经济组织，并以新的集体经济组织成员身份取得承包土地；
（四）农村承包经营户内家庭成员全部自愿放弃承包土地；
（五）法律、行政法规规定的其他情形。
任一情形 · 「承包期内，发包方不得收回承包土地，但有下列情形之一的，发包方应当依法收回承包土地：」
-/
def check_75338733373c_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_75338733373c_10 (x1 x2 x3 x4 x5 : Bool) :
    check_75338733373c_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_75338733373c_10, and_assoc]
example : (check_75338733373c_10 false false false false false, check_75338733373c_10 false false false false true, check_75338733373c_10 true false false false false) =
    (false, true, true) := by decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文
第十一条　承包期内，发包方不得调整承包土地，但因自然灾害严重毁损承包土地等特殊情形，需要对个别农户之间承包的耕地和草地适当调整的，按照下列程序进行：
（一）发包方对符合条件的农户范围、调整顺序、调整面积等事项进行确认并拟订调整方案；
（二）公示调整方案，公示期不得少于十五日；
（三）经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意；
（四）调整方案通过之日起二十个工作日内，发包方应当将调整方案报乡镇人民政府和县级人民政府农村土地承包主管部门批准；
（五）发包方组织实施调整方案；
（六）签订或者变更承包合同并依法办理权属登记。
承包合同中约定不得调整的，按照其约定。
工作日数余量 · 「二十个工作日内」
-/
def check_75338733373c_11 := remaining .workday 20
theorem rule_75338733373c_11 (used : Nat) :
    (∃ r : Int, check_75338733373c_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_75338733373c_11 .workday 19, check_75338733373c_11 .workday 20, check_75338733373c_11 .workday 21, check_75338733373c_11 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文
第三十二条　本办法自2025年9月1日起施行。
施行日 · 「本办法自2025年9月1日起施行。」
-/
def check_75338733373c_32 := reached 20250901
theorem rule_75338733373c_32 (d : Nat) (h : check_75338733373c_32 d) (later : Nat) (le : d ≤ later) :
    check_75338733373c_32 later := reached_later h le
example : ¬ check_75338733373c_32 20250831 ∧ check_75338733373c_32 20250901 := by
  unfold check_75338733373c_32 reached
  decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文
第三十条　规范性文件的制定机关自收到常务委员会书面审查意见之日起三十日内，应当向常务委员会办公厅（室）反馈处理意见并说明理由。
制定机关的处理意见不适当并拒绝纠正的，承担备案审查职责的机构应当向主任会议依法提出撤销该规范性文件的建议，由主任会议决定提请常务委员会会议审议。
常务委员会可以决定撤销规范性文件，也可以决定撤销规范性文件的部分内容。
规范性文件的制定机关应当根据常务委员会的决定，向社会公布被撤销的规范性文件或者其部分内容。
日数余量 · 「自收到常务委员会书面审查意见之日起三十日内」
-/
def check_3b4db355cb08_30 := remaining .day 30
theorem rule_3b4db355cb08_30 (used : Nat) :
    (∃ r : Int, check_3b4db355cb08_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3b4db355cb08_30 .day 29, check_3b4db355cb08_30 .day 30, check_3b4db355cb08_30 .day 31, check_3b4db355cb08_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文
第三十九条　归纳整理后的常务委员会会议的审议意见，经主任会议讨论通过之日起七日内，由常务委员会办公厅（室）交由本级人民政府、人民法院或者人民检察院研究处理。
日数余量 · 「七日内」
-/
def check_3b4db355cb08_39 := remaining .day 7
theorem rule_3b4db355cb08_39 (used : Nat) :
    (∃ r : Int, check_3b4db355cb08_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_3b4db355cb08_39 .day 6, check_3b4db355cb08_39 .day 7, check_3b4db355cb08_39 .day 8, check_3b4db355cb08_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文
第三十三条　设区的市、县（市、区）人民政府应当自发布征收土地公告之日起九十日内，对已经签订征地补偿安置协议的，将征地补偿费用足额支付到位；对未达成征地补偿安置协议的，应当在作出征地补偿安置决定并依法送达后，将所涉及的征地补偿费用存入指定银行账户。征地补偿费用未按照规定足额支付到位的，不得占用被征收土地。
被征收土地的农村集体经济组织应当按照国家和本省的有关规定，及时将征收土地的补偿费用的收支状况，向本集体经济组织成员公布并接受监督。
日数余量 · 「自发布征收土地公告之日起九十日内」
-/
def check_d2a70db78af1_33 := remaining .day 90
theorem rule_d2a70db78af1_33 (used : Nat) :
    (∃ r : Int, check_d2a70db78af1_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_d2a70db78af1_33 .day 89, check_d2a70db78af1_33 .day 90, check_d2a70db78af1_33 .day 91, check_d2a70db78af1_33 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文
第四十五条　违反本办法规定，非法占用土地的，依照《土地管理法》第七十七条的规定予以处罚；处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行：
（一）占用永久基本农田的，处以每平方米六百元以上一千元以下罚款；
（二）占用永久基本农田以外的耕地的，处以每平方米三百元以上六百元以下罚款；
（三）占用耕地以外的其他农用地的，处以每平方米二百元以上三百元以下罚款；
（四）占用农用地以外的其他土地的，处以每平方米一百元以上二百元以下罚款。
罚款区间 · 「六百元以上一千元以下罚款」
-/
def check_d2a70db78af1_45 := inBand 60000 100000
theorem rule_d2a70db78af1_45 (fen : Nat) :
    check_d2a70db78af1_45 fen = true ↔ 60000 ≤ fen ∧ fen - 60000 ≤ 40000 :=
  offset_iff 60000 100000 fen (by decide)
example : (check_d2a70db78af1_45 59999, check_d2a70db78af1_45 60000, check_d2a70db78af1_45 100000, check_d2a70db78af1_45 100001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文
第四十八条　本办法自2024年5月1日起施行。
施行日 · 「本办法自2024年5月1日起施行。」
-/
def check_d2a70db78af1_48 := reached 20240501
theorem rule_d2a70db78af1_48 (d : Nat) (h : check_d2a70db78af1_48 d) (later : Nat) (le : d ≤ later) :
    check_d2a70db78af1_48 later := reached_later h le
example : ¬ check_d2a70db78af1_48 20240430 ∧ check_d2a70db78af1_48 20240501 := by
  unfold check_d2a70db78af1_48 reached
  decide

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文
第二十条　禁止下列侵害妇女人格权益的行为：
（一）通过广播、电视、报刊等传播损害妇女人格尊严的内容；
（二）未经本人同意泄露妇女姓名、肖像以及其他能够识别受害妇女身份的信息；
（三）以刺探、侵扰、泄露、公开等方式侵害妇女的隐私权；
（四）在广告、招贴宣传以及商业经营活动中贬低、损害妇女人格尊严；
（五）其他侵害妇女人格权益的行为。
禁止行为 · 「禁止下列侵害妇女人格权益的行为：」
-/
def check_fac3b17b4d69_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fac3b17b4d69_20 (x1 x2 x3 x4 x5 : Bool) :
    check_fac3b17b4d69_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fac3b17b4d69_20, and_assoc]
example : (check_fac3b17b4d69_20 false false false false false, check_fac3b17b4d69_20 false false false false true, check_fac3b17b4d69_20 true false false false false) =
    (false, true, true) := by decide

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文
第六十四条　本办法自2025年12月1日起施行。
施行日 · 「本办法自2025年12月1日起施行。」
-/
def check_fac3b17b4d69_64 := reached 20251201
theorem rule_fac3b17b4d69_64 (d : Nat) (h : check_fac3b17b4d69_64 d) (later : Nat) (le : d ≤ later) :
    check_fac3b17b4d69_64 later := reached_later h le
example : ¬ check_fac3b17b4d69_64 20251130 ∧ check_fac3b17b4d69_64 20251201 := by
  unfold check_fac3b17b4d69_64 reached
  decide

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文
第十八条　工会主席、副主席应当经民主选举产生。
工会主席、副主席任期未满时，不得随意调动其工作。因工作需要调动时，应当征得本级工会委员会和上一级工会的同意。上一级工会一般应当在十个工作日内答复，特殊情况最长不超过一个月，超过一个月未答复的，视为同意。
基层工会主席出现空缺，应当在六个月内进行补选。
工作日数余量 · 「十个工作日内」
-/
def check_d71271ee31c6_18 := remaining .workday 10
theorem rule_d71271ee31c6_18 (used : Nat) :
    (∃ r : Int, check_d71271ee31c6_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d71271ee31c6_18 .workday 9, check_d71271ee31c6_18 .workday 10, check_d71271ee31c6_18 .workday 11, check_d71271ee31c6_18 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文
第二十九条　工会有权对有关工资、工作时间、休息休假、社会保险、职工福利、劳动安全卫生、女职工劳动保护等涉及职工切身利益的事项提出建议，企业、事业单位、社会组织应当在收到建议之日起十五日内书面答复工会。
日数余量 · 「十五日内」
-/
def check_d71271ee31c6_29 := remaining .day 15
theorem rule_d71271ee31c6_29 (used : Nat) :
    (∃ r : Int, check_d71271ee31c6_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d71271ee31c6_29 .day 14, check_d71271ee31c6_29 .day 15, check_d71271ee31c6_29 .day 16, check_d71271ee31c6_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第十六条　有下列情形之一的，推选户或者村民小组应当更换村民代表：
（一）村民小组或者三分之一以上推选户要求更换的；
（二）户口迁出并且不在本村居住，不能正常履行职责的；
（三）丧失行为能力的；
（四）无故不履行职责或者无正当理由连续三次不参加村民代表会议的；
（五）主动辞职的；
（六）被判处刑罚的；
（七）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，推选户或者村民小组应当更换村民代表：」
-/
def check_496b186005d9_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_496b186005d9_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_496b186005d9_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_496b186005d9_16, and_assoc]
example : (check_496b186005d9_16 false false false false false false false, check_496b186005d9_16 false false false false false false true, check_496b186005d9_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第二十五条　村应当建立村务监督委员会，负责对村务、财务管理等情况进行监督，受理和收集村民有关意见和建议。
村务监督委员会成员由村民会议或者村民代表会议在村民中推选产生，任期与村民委员会任期相同。村务监督委员会推选可以和村民委员会选举同步安排，也可以在新一届村民委员会选举产生后三十日内进行。
村务监督委员会由三至五人组成，设主任一名。村民委员会成员及其近亲属、村财务人员、村文书、村集体经济组织负责人不得担任村务监督委员会成员.任何组织和个人不得指定、委派村务监督委员会成员。
村务监督委员会成员应当遵纪守法、公道正派、坚持原则、群众公认，热心为村民服务。
村务监督委员会成员出缺的，经村民会议或者村民代表会议决定，可以按照原推选得票多少的顺序依次递补或者按照原推选方式补选。
日数余量 · 「三十日内」
-/
def check_496b186005d9_25 := remaining .day 30
theorem rule_496b186005d9_25 (used : Nat) :
    (∃ r : Int, check_496b186005d9_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_496b186005d9_25 .day 29, check_496b186005d9_25 .day 30, check_496b186005d9_25 .day 31, check_496b186005d9_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第三十条　村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议.民主评议每年至少进行一次，民主评议的结果应当在五日内向村民公布。
由村民或者村集体承担误工补贴的聘用人员被评议为不称职的，村民委员会依法予以解聘。
日数余量 · 「五日内」
-/
def check_496b186005d9_30 := remaining .day 5
theorem rule_496b186005d9_30 (used : Nat) :
    (∃ r : Int, check_496b186005d9_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_496b186005d9_30 .day 4, check_496b186005d9_30 .day 5, check_496b186005d9_30 .day 6, check_496b186005d9_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第三十一条　村民委员会成员在任职期间有下列情形之一的，其职务自行终止：
（一）连续两次被评议为不称职的；
（二）丧失行为能力的；
（三）被判处刑罚的；
（四）法律、法规规定的其他情形。
村民委员会成员职务终止的，村民委员会应当在五日内公告，并依法进行补选。
日数余量 · 「五日内」
-/
def check_496b186005d9_31 := remaining .day 5
theorem rule_496b186005d9_31 (used : Nat) :
    (∃ r : Int, check_496b186005d9_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_496b186005d9_31 .day 4, check_496b186005d9_31 .day 5, check_496b186005d9_31 .day 6, check_496b186005d9_31 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第三十二条　村民委员会成员实行任期和离任经济责任审计，由县级人民政府农业农村部门、财政部门或者乡（镇）人民政府负责组织。
审计结果应当公布，其中离任经济责任审计结果应当在下一届村民委员会选举之前公布.村民委员会成员因辞职、罢免、职务自行终止等原因任期未满离任的，审计结果在其离任后六十日内公布。
日数余量 · 「六十日内」
-/
def check_496b186005d9_32 := remaining .day 60
theorem rule_496b186005d9_32 (used : Nat) :
    (∃ r : Int, check_496b186005d9_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_496b186005d9_32 .day 59, check_496b186005d9_32 .day 60, check_496b186005d9_32 .day 61, check_496b186005d9_32 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文
第三十六条　违反本办法规定，有下列行为之一的，依照《中华人民共和国黄河保护法》第一百一十二条的规定处罚：
（一）禁渔期内在黄河流域重点水域从事天然渔业资源生产性捕捞的；
（二）在黄河流域实施炸鱼、毒鱼、电鱼等破坏渔业资源和水域生态的捕捞行为的；
（三）在三门峡、小浪底水库库区采用网箱、围网或者拦河拉网方式养殖，妨碍水沙调控和防洪的。
任一情形 · 「违反本办法规定，有下列行为之一的，依照《中华人民共和国黄河保护法》第一百一十二条的规定处罚：」
-/
def check_5926530a6f55_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5926530a6f55_36 (x1 x2 x3 : Bool) :
    check_5926530a6f55_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5926530a6f55_36, and_assoc]
example : (check_5926530a6f55_36 false false false, check_5926530a6f55_36 false false true, check_5926530a6f55_36 true false false) =
    (false, true, true) := by decide

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文
第四十六条　违反本办法规定，养老机构未与老年人或者其代理人签订服务协议，或者未按照国家有关标准和规定提供服务的，养老机构依法承担相应的民事责任；情节严重的，由实施许可的民政部门责令改正，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d192356ce639_46 := inBand 1000000 3000000
theorem rule_d192356ce639_46 (fen : Nat) :
    check_d192356ce639_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d192356ce639_46 999999, check_d192356ce639_46 1000000, check_d192356ce639_46 3000000, check_d192356ce639_46 3000001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文
第三十八条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_aece02b685da_38 := reached 20260901
theorem rule_aece02b685da_38 (d : Nat) (h : check_aece02b685da_38 d) (later : Nat) (le : d ≤ later) :
    check_aece02b685da_38 later := reached_later h le
example : ¬ check_aece02b685da_38 20260831 ∧ check_aece02b685da_38 20260901 := by
  unfold check_aece02b685da_38 reached
  decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文
第六十一条　当事人要求查阅公安机关交通管理部门确认其交通违法行为的交通技术监控记录资料时，公安机关交通管理部门应当允许查阅并提供方便。
公安机关交通管理部门及其交通警察发现机动车有未处理的违法行为记录的，应当在30日内告知机动车所有人或者驾驶人，机动车所有人或者驾驶人应当按照告知的时间、地点接受处理。
日数余量 · 「30日内」
-/
def check_4729a5747ba5_61 := remaining .day 30
theorem rule_4729a5747ba5_61 (used : Nat) :
    (∃ r : Int, check_4729a5747ba5_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4729a5747ba5_61 .day 29, check_4729a5747ba5_61 .day 30, check_4729a5747ba5_61 .day 31, check_4729a5747ba5_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文
第八十九条　未取得机动车驾驶证，机动车驾驶证被吊销或者被暂扣期间，驾驶低速载货汽车、三轮汽车、拖拉机或者摩托车的，处以三百元罚款，可以并处十五日以下拘留;驾驶其他机动车的，处以一千元以上二千元以下罚款，可以并处十五日以下拘留。
驾驶证被注销期间驾驶机动车，或者驾驶与准驾车型不符的，参照前款规定从轻处罚。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_4729a5747ba5_89 := inBand 100000 200000
theorem rule_4729a5747ba5_89 (fen : Nat) :
    check_4729a5747ba5_89 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_4729a5747ba5_89 99999, check_4729a5747ba5_89 100000, check_4729a5747ba5_89 200000, check_4729a5747ba5_89 200001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文
第二十六条　违反本办法第三条规定，食用陆生野生动物的，由县级以上人民政府野生动物保护主管部门责令停止违法行为，将有关违法信息计入社会诚信档案，没收陆生野生动物，食用的陆生野生动物价值不足一万元的，处一万元以上五万元以下的罚款；食用的陆生野生动物价值一万元以上的，处陆生野生动物价值十倍的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d9f667b498b0_26 := inBand 1000000 5000000
theorem rule_d9f667b498b0_26 (fen : Nat) :
    check_d9f667b498b0_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d9f667b498b0_26 999999, check_d9f667b498b0_26 1000000, check_d9f667b498b0_26 5000000, check_d9f667b498b0_26 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
