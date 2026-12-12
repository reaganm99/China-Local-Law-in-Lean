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

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文
第二十条　本条例自2022 年12月 1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_e849a244c811_20 := reached 20221201
theorem rule_e849a244c811_20 (d : Nat) (h : check_e849a244c811_20 d) (later : Nat) (le : d ≤ later) :
    check_e849a244c811_20 later := reached_later h le
example : ¬ check_e849a244c811_20 20221130 ∧ check_e849a244c811_20 20221201 := by
  unfold check_e849a244c811_20 reached
  decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文
第十二条　取得工程建设资质等级证书的单位分立或者合并的，应当自决定之日起30日内，向原核发资质等级证书的住房和城乡建设行政管理部门办理资质注销登记，并重新申请办理资质审查手续。
日数余量 · 「自决定之日起30日内」
-/
def check_67368b9b6757_12 := remaining .day 30
theorem rule_67368b9b6757_12 (used : Nat) :
    (∃ r : Int, check_67368b9b6757_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_67368b9b6757_12 .day 29, check_67368b9b6757_12 .day 30, check_67368b9b6757_12 .day 31, check_67368b9b6757_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文
第九条　申领勘察资质证书、设计资质证书的单位，必须具备下列条件：
(一)有符合规定的注册工程师、注册建筑师和其他专业技术人员；
(二)有与其从事勘察设计活动相应的技术装备和固定的工作场所；
(三)有符合国家规定的注册资本；
(四)法律、法规规定的其他条件。
全部条件 · 「申领勘察资质证书、设计资质证书的单位，必须具备下列条件：」
-/
def check_3a45e4edce13_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_3a45e4edce13_9 (x1 x2 x3 x4 : Bool) :
    check_3a45e4edce13_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_3a45e4edce13_9, and_assoc]
example : (check_3a45e4edce13_9 true true true true, check_3a45e4edce13_9 true true true false, check_3a45e4edce13_9 false true true true) =
    (true, false, false) := by decide

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文
第四十五条　住房和城乡建设主管部门和其他行政管理部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予行政处分：
(一)超越规定权限审批设计文件的；
(二)超越规定权限审批、颁发或者给不具备条件的单位、个人颁发勘察资质证书、设计资质证书、执业资格证件的；
(三)以行政管理权力分割勘察设计市场、垄断勘察设计业务的；
(四)对设计文件未经批准的建设项目办理准许开工手续的；
(五)在监督管理工作中玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「住房和城乡建设主管部门和其他行政管理部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_3a45e4edce13_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3a45e4edce13_45 (x1 x2 x3 x4 x5 : Bool) :
    check_3a45e4edce13_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3a45e4edce13_45, and_assoc]
example : (check_3a45e4edce13_45 false false false false false, check_3a45e4edce13_45 false false false false true, check_3a45e4edce13_45 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文
第十一条　建设单位在收到施工单位竣工报告后十个工作日内，组织设计、工程监理、施工等单位进行竣工验收，并依法向有关行政主管部门提出认可申请。有关行政主管部门应当在法定期限内出具是否认可的文件。
建设单位应当组织设计、工程监理、施工等单位对住宅工程进行分户验收。
工作日数余量 · 「十个工作日内」
-/
def check_c7d028f60503_11 := remaining .workday 10
theorem rule_c7d028f60503_11 (used : Nat) :
    (∃ r : Int, check_c7d028f60503_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c7d028f60503_11 .workday 9, check_c7d028f60503_11 .workday 10, check_c7d028f60503_11 .workday 11, check_c7d028f60503_11 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文
第十六条　施工图审查单位应当按照国家规定申请认定，并在认定的业务范围内承揽施工图审查业务。
施工图审查单位按照国家规定，对房屋建筑工程和市政基础设施工程的勘察成果文件、施工图设计文件进行审查。审查合格的，在出具审查合格书后五个工作日内，配合建设单位按照项目批准权限向县级以上人民政府建设行政主管部门备案。
施工图审查单位发现勘察成果文件、施工图设计文件违反法律法规和工程建设强制性标准的，应当告知建设单位要求原勘察、设计单位予以纠正，并按照项目批准权限及时报告县级以上人民政府建设行政主管部门。
任何单位和个人不得擅自修改审查合格的施工图设计文件。
工作日数余量 · 「五个工作日内」
-/
def check_c7d028f60503_16 := remaining .workday 5
theorem rule_c7d028f60503_16 (used : Nat) :
    (∃ r : Int, check_c7d028f60503_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c7d028f60503_16 .workday 4, check_c7d028f60503_16 .workday 5, check_c7d028f60503_16 .workday 6, check_c7d028f60503_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文
第二十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_119c4f63454a_25 := reached 20250501
theorem rule_119c4f63454a_25 (d : Nat) (h : check_119c4f63454a_25 d) (later : Nat) (le : d ≤ later) :
    check_119c4f63454a_25 later := reached_later h le
example : ¬ check_119c4f63454a_25 20250430 ∧ check_119c4f63454a_25 20250501 := by
  unfold check_119c4f63454a_25 reached
  decide

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文
第四十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_30369ea3c088_41 := reached 20260101
theorem rule_30369ea3c088_41 (d : Nat) (h : check_30369ea3c088_41 d) (later : Nat) (le : d ≤ later) :
    check_30369ea3c088_41 later := reached_later h le
example : ¬ check_30369ea3c088_41 20251231 ∧ check_30369ea3c088_41 20260101 := by
  unfold check_30369ea3c088_41 reached
  decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文
第三十八条　机关、团体、企业事业单位阻挠公民履行兵役义务的，由县（市、区）人民政府责令改正；拒不改正的，由县（市、区）人民政府处二千元以上一万元以下罚款；对单位直接负责的主管人员和其他直接责任人员处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_aee67845f267_38 := inBand 200000 1000000
theorem rule_aee67845f267_38 (fen : Nat) :
    check_aee67845f267_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_aee67845f267_38 199999, check_aee67845f267_38 200000, check_aee67845f267_38 1000000, check_aee67845f267_38 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文
第十条　本规定自2024年6月1日起施行。
施行日 · 「本规定自2024年6月1日起施行。」
-/
def check_e135cb7ebf43_10 := reached 20240601
theorem rule_e135cb7ebf43_10 (d : Nat) (h : check_e135cb7ebf43_10 d) (later : Nat) (le : d ≤ later) :
    check_e135cb7ebf43_10 later := reached_later h le
example : ¬ check_e135cb7ebf43_10 20240531 ∧ check_e135cb7ebf43_10 20240601 := by
  unfold check_e135cb7ebf43_10 reached
  decide

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文
第十条　教育督导人员必须具备下列条件：
（一）热爱社会主义教育事业；
（二）熟悉教育法律、法规和方针、政策，有较高的政策水平；
（三）具有大学本科以上学历或者同等学力，熟悉教育工作；
（四）遵纪守法、办事公道、品行良好；
（五）身体健康。
全部条件 · 「教育督导人员必须具备下列条件：」
-/
def check_af5d1b19f8e4_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_af5d1b19f8e4_10 (x1 x2 x3 x4 x5 : Bool) :
    check_af5d1b19f8e4_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_af5d1b19f8e4_10, and_assoc]
example : (check_af5d1b19f8e4_10 true true true true true, check_af5d1b19f8e4_10 true true true true false, check_af5d1b19f8e4_10 false true true true true) =
    (true, false, false) := by decide

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文
第十二条　根据特殊情况需要，教育督导机构可以临时安排教育督导人员对被督导单位进行检查。检查结束后，教育督导人员应当在十五日内向教育督导机构提交督导报告。
日数余量 · 「十五日内」
-/
def check_af5d1b19f8e4_12 := remaining .day 15
theorem rule_af5d1b19f8e4_12 (used : Nat) :
    (∃ r : Int, check_af5d1b19f8e4_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_af5d1b19f8e4_12 .day 14, check_af5d1b19f8e4_12 .day 15, check_af5d1b19f8e4_12 .day 16, check_af5d1b19f8e4_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文
第十七条　被督导单位应当配合开展教育督导工作，不得有下列行为：
（一）阻挠、抗拒教育督导机构和教育督导人员依法执行职务；
（二）弄虚作假，不如实反映情况；
（三）阻挠他人向教育督导机构和教育督导人员反映情况，或者对反映情况的人进行打击报复；
（四）其他妨碍教育督导工作的行为。
禁止行为 · 「被督导单位应当配合开展教育督导工作，不得有下列行为：」
-/
def check_af5d1b19f8e4_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_af5d1b19f8e4_17 (x1 x2 x3 x4 : Bool) :
    check_af5d1b19f8e4_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_af5d1b19f8e4_17, and_assoc]
example : (check_af5d1b19f8e4_17 false false false false, check_af5d1b19f8e4_17 false false false true, check_af5d1b19f8e4_17 true false false false) =
    (false, true, true) := by decide

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文
第二十六条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_c2d46740049a_26 := reached 20240701
theorem rule_c2d46740049a_26 (d : Nat) (h : check_c2d46740049a_26 d) (later : Nat) (le : d ≤ later) :
    check_c2d46740049a_26 later := reached_later h le
example : ¬ check_c2d46740049a_26 20240630 ∧ check_c2d46740049a_26 20240701 := by
  unfold check_c2d46740049a_26 reached
  decide

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文
第二十六条　公共数据资源授权运营机构交易开发利用公共数据资源形成的数据产品和服务、公共管理和服务机构利用财政资金采购非公共数据资源，应当在依法设立的数据交易场所进行。
鼓励和引导经营主体在依法设立的数据交易场所开展数据交易活动。
数据交易应当依法进行并履行相应的数据安全保护、个人信息保护、知识产权保护等义务。有下列情形之一的，不得进行数据交易：
（一）危害国家安全，损害公共利益；
（二）侵害个人隐私、商业秘密和知识产权；
（三）未经合法权利人授权同意；
（四）法律、行政法规规定禁止交易的其他情形。
任一情形 · 「有下列情形之一的，不得进行数据交易：」
-/
def check_466adab482f1_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_466adab482f1_26 (x1 x2 x3 x4 : Bool) :
    check_466adab482f1_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_466adab482f1_26, and_assoc]
example : (check_466adab482f1_26 false false false false, check_466adab482f1_26 false false false true, check_466adab482f1_26 true false false false) =
    (false, true, true) := by decide

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文
第五十六条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_466adab482f1_56 := reached 20251201
theorem rule_466adab482f1_56 (d : Nat) (h : check_466adab482f1_56 d) (later : Nat) (le : d ≤ later) :
    check_466adab482f1_56 later := reached_later h le
example : ¬ check_466adab482f1_56 20251130 ∧ check_466adab482f1_56 20251201 := by
  unfold check_466adab482f1_56 reached
  decide

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文
第二十三条　任何单位和个人在工程建设或者生产活动中，发现地下文物，应当立即停止施工或者生产，保护现场，并及时报告当地人民政府文物行政部门。
文物行政部门接到报告后，应当在二十四小时内赶到现场，并在三日内提出处理意见。
日数余量 · 「三日内」
-/
def check_62f449e0197c_23 := remaining .day 3
theorem rule_62f449e0197c_23 (used : Nat) :
    (∃ r : Int, check_62f449e0197c_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_62f449e0197c_23 .day 2, check_62f449e0197c_23 .day 3, check_62f449e0197c_23 .day 4, check_62f449e0197c_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文
第二十七条　违反本条例第十三条规定，在国家或者省人民政府规定禁止生产、销售、使用粘土砖的期限和城市规划区范围内生产、销售或者使用粘土砖的，由墙体材料改革机构责令限期改正；有违法所得的，没收违法所得;建设单位使用粘土砖逾期不改正的，按粘土砖使用量，对工程建设单位处以每立方米三十元以上、五十元以下罚款;逾期继续生产、销售的，由市场监督管理部门依法吊销营业执照。
罚款区间 · 「三十元以上、五十元以下罚款」
-/
def check_3c67da2c6372_27 := inBand 3000 5000
theorem rule_3c67da2c6372_27 (fen : Nat) :
    check_3c67da2c6372_27 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (check_3c67da2c6372_27 2999, check_3c67da2c6372_27 3000, check_3c67da2c6372_27 5000, check_3c67da2c6372_27 5001) =
    (false, true, true, false) := by decide

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文
第十六条　本规定自2025年10月1日起施行。
施行日 · 「本规定自2025年10月1日起施行。」
-/
def check_16f71831bde0_16 := reached 20251001
theorem rule_16f71831bde0_16 (d : Nat) (h : check_16f71831bde0_16 d) (later : Nat) (le : d ≤ later) :
    check_16f71831bde0_16 later := reached_later h le
example : ¬ check_16f71831bde0_16 20250930 ∧ check_16f71831bde0_16 20251001 := by
  unfold check_16f71831bde0_16 reached
  decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文
第十九条　凡生产、经营森林植物及其产品的企业，应当在取得营业执照后三十日内，向县级以上人民政府林业主管部门备案。
日数余量 · 「三十日内」
-/
def check_0dada6e1046a_19 := remaining .day 30
theorem rule_0dada6e1046a_19 (used : Nat) :
    (∃ r : Int, check_0dada6e1046a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0dada6e1046a_19 .day 29, check_0dada6e1046a_19 .day 30, check_0dada6e1046a_19 .day 31, check_0dada6e1046a_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文
第二十四条　违反本条例第十二条规定，食用林产品使用的保鲜剂、防腐剂等添加剂和包装材料不符合国家有关质量安全强制性技术规范的，由县级以上人民政府林业行政主管部门责令停止销售，对被污染的食用林产品进行无害化处理，对不能进行无害化处理的予以销毁；没收违法所得，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_476285bee129_24 := inBand 200000 1000000
theorem rule_476285bee129_24 (fen : Nat) :
    check_476285bee129_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_476285bee129_24 199999, check_476285bee129_24 200000, check_476285bee129_24 1000000, check_476285bee129_24 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文
第二十六条　林产品质量安全检测机构伪造检测结果的，由省林业行政主管部门会同有关部门责令改正，没收违法所得，并处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；情节严重的，撤销其检测资格；造成损害的，依法承担赔偿责任。
林产品质量安全检测机构出具检测结果不实，造成损害的，依法承担赔偿责任；造成重大损害的，除依法承担赔偿责任外，还应当撤销其检测资格。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_476285bee129_26 := inBand 5000000 10000000
theorem rule_476285bee129_26 (fen : Nat) :
    check_476285bee129_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_476285bee129_26 4999999, check_476285bee129_26 5000000, check_476285bee129_26 10000000, check_476285bee129_26 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第二十九条　在森林公园内禁止下列行为：
（一）进行房地产等项目开发，修建破坏景观、污染环境的工程设施，填堵自然水系；
（二）采石、采砂、取土、采矿、放牧、围湖造地、建造坟墓、毁林开垦、毁损溶洞资源等破坏景观、植被和地形地貌的；
（三）采伐或者擅自移植古树名木、珍稀植物；
（四）猎捕、伤害野生动物或者妨碍野生动物生息繁衍；
（五）在禁火区燃放孔明灯、吸烟和使用明火，在非指定区域生火烧烤、焚烧香烛、燃放烟花爆竹；
（六）其他毁坏森林公园资源的行为。
禁止行为 · 「在森林公园内禁止下列行为：」
-/
def check_38973eedc423_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_38973eedc423_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_38973eedc423_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_38973eedc423_29, and_assoc]
example : (check_38973eedc423_29 false false false false false false, check_38973eedc423_29 false false false false false true, check_38973eedc423_29 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第三十条　进入森林公园的游客应当自觉遵守森林公园规章制度，服从工作人员的管理，不得有下列行为：
（一）毁损公共服务设施、设备；
（二）采挖花草、树木等植物；
（三）在竹木、岩石、建筑物、构筑物以及其他设施上刻划；
（四）随地吐痰、便溺、乱扔垃圾等行为；
（五）擅自在未开放区域开展野外探险、攀岩、漂流等危险性活动；
（六）法律、法规禁止的其他行为。
禁止行为 · 「进入森林公园的游客应当自觉遵守森林公园规章制度，服从工作人员的管理，不得有下列行为：」
-/
def check_38973eedc423_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_38973eedc423_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_38973eedc423_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_38973eedc423_30, and_assoc]
example : (check_38973eedc423_30 false false false false false false, check_38973eedc423_30 false false false false false true, check_38973eedc423_30 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第三十四条　森林公园有下列情形之一的，由原审批机关依法予以撤销：
（一）自批准设立之日起三年内未设置管理组织或者未进行实质性建设的；
（二）未按照规定编制总体规划的；
（三）未按照总体规划进行建设，经责令限期整改仍不予整改或者整改后仍达不到要求，导致森林风景资源受到严重破坏或者景观质量明显下降的；
（四）森林风景资源质量下降后达不到相应质量等级标准且无法恢复的；
（五）法律、法规规定的其他情形。
任一情形 · 「森林公园有下列情形之一的，由原审批机关依法予以撤销：」
-/
def check_38973eedc423_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_38973eedc423_34 (x1 x2 x3 x4 x5 : Bool) :
    check_38973eedc423_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_38973eedc423_34, and_assoc]
example : (check_38973eedc423_34 false false false false false, check_38973eedc423_34 false false false false true, check_38973eedc423_34 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第三十六条　违反本条例第三十条规定的，由县级以上人民政府林业主管部门或者由其委托符合条件的森林公园管理组织责令改正；拒不改正的，处一百元以上五百元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_38973eedc423_36 := inBand 10000 50000
theorem rule_38973eedc423_36 (fen : Nat) :
    check_38973eedc423_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_38973eedc423_36 9999, check_38973eedc423_36 10000, check_38973eedc423_36 50000, check_38973eedc423_36 50001) =
    (false, true, true, false) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第三十七条　森林公园管理组织不执行森林公园总体规划、不履行森林公园管理职责致使森林风景资源质量等级下降的，由县级以上人民政府林业主管部门责令限期整改，可以并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_38973eedc423_37 := inBand 5000000 10000000
theorem rule_38973eedc423_37 (fen : Nat) :
    check_38973eedc423_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_38973eedc423_37 4999999, check_38973eedc423_37 5000000, check_38973eedc423_37 10000000, check_38973eedc423_37 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文
第十二条　森林防火期内，在森林防火区野外禁止下列行为：
（一）上坟烧纸、烧香点烛等；
（二）燃放烟花爆竹、孔明灯等；
（三）携带易燃易爆物品；
（四）吸烟、野炊、烧烤、烤火取暖等；
（五）烧黄蜂、熏蛇鼠、烧山狩猎等；
（六）炼山、烧杂、烧火积肥或者烧田基草、农作物秸秆、果园杂草等；
（七）其他容易引起森林火灾的行为。
禁止行为 · 「森林防火期内，在森林防火区野外禁止下列行为：」
-/
def check_fed5621a1f4d_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fed5621a1f4d_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fed5621a1f4d_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fed5621a1f4d_12, and_assoc]
example : (check_fed5621a1f4d_12 false false false false false false false, check_fed5621a1f4d_12 false false false false false false true, check_fed5621a1f4d_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文
第二十条　发生森林火灾，县级以上人民政府森林防火指挥机构或者乡镇人民政府、街道办事处以及有关单位应当按照规定启动森林火灾应急预案、应急处置办法或者应急处置方案，实施扑救，并逐级上报火情。
森林火灾有下列情形之一的，设区的市、自治州人民政府森林防火指挥机构应当立即报告省人民政府森林防火指挥机构，由省人民政府森林防火指挥机构报告省人民政府：
（一）十二小时尚未扑灭明火的；
（二）属于重大、特别重大森林火灾的；
（三）造成人员死亡或者三人以上重伤的；
（四）威胁居民区或者重要设施的；
（五）发生在省际或者市州交界地区的；
（六）发生在国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的；
（七）需要省人民政府组织支援扑救的；
（八）其他需要立即报告的情形。
任一情形 · 「森林火灾有下列情形之一的，设区的市、自治州人民政府森林防火指挥机构应当立即报告省人民政府森林防火指挥机构，由省人民政府森林防火指挥机构报告省人民政府：」
-/
def check_fed5621a1f4d_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fed5621a1f4d_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fed5621a1f4d_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fed5621a1f4d_20, and_assoc]
example : (check_fed5621a1f4d_20 false false false false false false false false, check_fed5621a1f4d_20 false false false false false false false true, check_fed5621a1f4d_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文
第二十三条　违反本规定，森林防火期内,未经批准擅自在森林防火区野外用火,未引起森林火灾的，由县级以上人民政府森林防火主管部门责令停止违法行为，给予警告，对个人并处两百元以上两千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人处两千元以上三千元以下罚款，对单位处三万元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「两百元以上两千元以下罚款」
-/
def check_fed5621a1f4d_23 := inBand 20000 200000
theorem rule_fed5621a1f4d_23 (fen : Nat) :
    check_fed5621a1f4d_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_fed5621a1f4d_23 19999, check_fed5621a1f4d_23 20000, check_fed5621a1f4d_23 200000, check_fed5621a1f4d_23 200001) =
    (false, true, true, false) := by decide

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文
第二十四条　本规定自2019年1月1日起施行。
施行日 · 「本规定自2019年1月1日起施行。」
-/
def check_fed5621a1f4d_24 := reached 20190101
theorem rule_fed5621a1f4d_24 (d : Nat) (h : check_fed5621a1f4d_24 d) (later : Nat) (le : d ≤ later) :
    check_fed5621a1f4d_24 later := reached_later h le
example : ¬ check_fed5621a1f4d_24 20181231 ∧ check_fed5621a1f4d_24 20190101 := by
  unfold check_fed5621a1f4d_24 reached
  decide

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文
第三十二条　违反本条例第二十四条规定，进行当地未发生的农业有害生物活体试验、研究，不依法采取隔离措施的，由县级以上人民政府农业农村主管部门责令改正；造成农业有害生物扩散的，由县级以上人民政府农业农村主管部门责令责任人立即进行除害处理，处五千元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；责任人不进行除害处理的，由农业农村主管部门组织进行除害处理，所需费用由责任人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3b05063f65c1_32 := inBand 500000 5000000
theorem rule_3b05063f65c1_32 (fen : Nat) :
    check_3b05063f65c1_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3b05063f65c1_32 499999, check_3b05063f65c1_32 500000, check_3b05063f65c1_32 5000000, check_3b05063f65c1_32 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文
第五条　设立植物园应当具备下列条件：
（一）具有区域性或者重要科学研究价值的植物种质资源；
（二）具有活植物收集、保育、展示的固定区域和适宜环境，能够实现园内主要功能分区建设；
（三）具有植物引种驯化、迁地保育工作基础和与之相适应的科研能力和科技水平；
（四）有符合面积要求且无权属争议的土地；
（五）法律法规规定的其他条件。
全部条件 · 「设立植物园应当具备下列条件：」
-/
def check_40bd4deff2af_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_40bd4deff2af_5 (x1 x2 x3 x4 x5 : Bool) :
    check_40bd4deff2af_5 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_40bd4deff2af_5, and_assoc]
example : (check_40bd4deff2af_5 true true true true true, check_40bd4deff2af_5 true true true true false, check_40bd4deff2af_5 false true true true true) =
    (true, false, false) := by decide

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文
第三十七条　违反本条例第十三条第二款规定，进行烧山、烧田坎、燃放烟花爆竹等违章用火行为破坏景观、植被、地质地貌的，责令停止违法行为、限期恢复原状或者采取其他补救措施，并处一千元以上、一万元以下的罚款。
罚款区间 · 「一千元以上、一万元以下的罚款」
-/
def check_74947b0dd3d5_37 := inBand 100000 1000000
theorem rule_74947b0dd3d5_37 (fen : Nat) :
    check_74947b0dd3d5_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_74947b0dd3d5_37 99999, check_74947b0dd3d5_37 100000, check_74947b0dd3d5_37 1000000, check_74947b0dd3d5_37 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文
第三十九条　违反本条例第十七条规定，有下列违法行为的，依照以下规定给予处罚：
（一）进行开山、采石、采矿等破坏景观、植被、地形地貌的活动的，责令停止违法行为、恢复原状或者采取其他补救措施，没收违法所得，并处五十万元以上、一百万元以下的罚款；
（二）进行烧砖瓦、烧石灰、非法挖沙、采集化石、抽取地下水等损害地质地貌的活动的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上、一万元以下的罚款；
（三）非法围堵填塞河流、溪流、湖泊、山泉、瀑布，改变水资源、水环境自然状态的，责令停止违法行为、限期恢复原状或者采取其他补救措施，并处五万元以上、十万元以下的罚款；情节严重的，并处十万元以上、二十万元以下的罚款。
罚款区间 · 「五十万元以上、一百万元以下的罚款」
-/
def check_74947b0dd3d5_39 := inBand 50000000 100000000
theorem rule_74947b0dd3d5_39 (fen : Nat) :
    check_74947b0dd3d5_39 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_74947b0dd3d5_39 49999999, check_74947b0dd3d5_39 50000000, check_74947b0dd3d5_39 100000000, check_74947b0dd3d5_39 100000001) =
    (false, true, true, false) := by decide

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文
第四十一条　违反本条例第三十二条规定，在保护区内新建、扩建索道、缆车、有轨电车、升降梯、办公楼、培训中心、宾馆、酒店、招待所、疗养院、商场、仓库、文化体育等污染环境、破坏景观、妨碍游览的建设项目和设施的，责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上、一百万元以下的罚款。
罚款区间 · 「五十万元以上、一百万元以下的罚款」
-/
def check_74947b0dd3d5_41 := inBand 50000000 100000000
theorem rule_74947b0dd3d5_41 (fen : Nat) :
    check_74947b0dd3d5_41 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_74947b0dd3d5_41 49999999, check_74947b0dd3d5_41 50000000, check_74947b0dd3d5_41 100000000, check_74947b0dd3d5_41 100000001) =
    (false, true, true, false) := by decide

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文
第十四条　禁止下列危害或者可能危害民用航空安全的行为：
（一）无有效机场控制区通行证件进入机场控制区；
（二）随意穿越航空器跑道、滑行道；
（三）携带危险品进入航站楼、乘坐航空器，或者在托运行李、货物中夹带危险品；
（四）非法拦截或者强行登、占航空器；
（五）冲击、堵塞安检通道或者登机通道；
（六）攀（钻）越、损毁机场围界设施以及其他安全防护设施；
（七）在机场控制区内狩猎、放牧、晾晒农作物或者教练驾驶车辆；
（八）谎报险情，制造混乱；
（九）其他危害或者可能危害民用航空安全的行为。
禁止行为 · 「禁止下列危害或者可能危害民用航空安全的行为：」
-/
def check_98fe292538e0_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_98fe292538e0_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_98fe292538e0_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_98fe292538e0_14, and_assoc]
example : (check_98fe292538e0_14 false false false false false false false false false, check_98fe292538e0_14 false false false false false false false false true, check_98fe292538e0_14 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文
第二十一条　机场地区禁止下列扰乱或者妨碍机场公共秩序的行为：
（一）破坏标志、标牌、电子显示屏等引导性标识；
（二）损坏公用电话、路灯、邮筒等公共设施；
（三）强迫旅客、货主接受服务；
（四）无照设摊经营、兜售物品；
（五）其他扰乱或者妨碍机场公共秩序的行为。
禁止行为 · 「机场地区禁止下列扰乱或者妨碍机场公共秩序的行为：」
-/
def check_98fe292538e0_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_98fe292538e0_21 (x1 x2 x3 x4 x5 : Bool) :
    check_98fe292538e0_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_98fe292538e0_21, and_assoc]
example : (check_98fe292538e0_21 false false false false false, check_98fe292538e0_21 false false false false true, check_98fe292538e0_21 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文
第二十四条　机场地区禁止下列违反道路桥梁管理规定的行为：
（一）在道路、桥涵设施管理范围内擅自堆放物品或者敷设、架设管线，装置其他设施；
（二）擅自占道作业、插竖标牌、拉线栽杆、停放车辆；
（三）侵占、拆毁或者损坏道路、桥梁分隔栏杆、花坛护栏、道路标牌等设施；
（四）挖砂、取土；
（五）其他违反法律、法规和规章有关道路桥梁管理规定的行为。
禁止行为 · 「机场地区禁止下列违反道路桥梁管理规定的行为：」
-/
def check_98fe292538e0_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_98fe292538e0_24 (x1 x2 x3 x4 x5 : Bool) :
    check_98fe292538e0_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_98fe292538e0_24, and_assoc]
example : (check_98fe292538e0_24 false false false false false, check_98fe292538e0_24 false false false false true, check_98fe292538e0_24 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文
第二十条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_079f02ecaa64_20 := reached 20230301
theorem rule_079f02ecaa64_20 (d : Nat) (h : check_079f02ecaa64_20 d) (later : Nat) (le : d ≤ later) :
    check_079f02ecaa64_20 later := reached_later h le
example : ¬ check_079f02ecaa64_20 20230228 ∧ check_079f02ecaa64_20 20230301 := by
  unfold check_079f02ecaa64_20 reached
  decide

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文
第十九条　在水利工程保护范围内，禁止任何单位和个人从事影响水利工程运行和危害水利工程安全的爆破、打井、采石、取土等活动。
在水利工程管理范围内，除前款规定外，还禁止下列行为：
（一）建设影响水利工程运行和危害水利工程安全的建筑物、构筑物；
（二）擅自蓄水、引水、放水、截流、堵塞渠道；
（三）围垦造地、填占水库；
（四）倾倒垃圾、渣土等废弃物；
（五）擅自操作水闸、启闭机等设备；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「在水利工程管理范围内，除前款规定外，还禁止下列行为：」
-/
def check_d4af416641b6_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d4af416641b6_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d4af416641b6_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d4af416641b6_19, and_assoc]
example : (check_d4af416641b6_19 false false false false false false, check_d4af416641b6_19 false false false false false true, check_d4af416641b6_19 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文
第二十五条　违反本条例第十六条第二款规定，对经批准报废的水利工程未在规定期限内拆除、清理，或者未采取符合安全要求的措施的，由县级以上人民政府水行政主管部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d4af416641b6_25 := inBand 1000000 10000000
theorem rule_d4af416641b6_25 (fen : Nat) :
    check_d4af416641b6_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d4af416641b6_25 999999, check_d4af416641b6_25 1000000, check_d4af416641b6_25 10000000, check_d4af416641b6_25 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文
第二十七条　违反本条例第十九条规定，按照下列规定处罚：
（一）从事影响水利工程运行和危害水利工程安全的爆破、打井、采石、取土等活动的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，对在保护范围内的处一万元以上三万元以下罚款，对在管理范围内的处三万元以上五万元以下罚款。
（二）建设影响水利工程运行和危害水利工程安全的建筑物、构筑物的，由县级以上人民政府水行政主管部门责令停止违法行为、限期拆除，处一万元以上十万元以下罚款。
（三）擅自蓄水、引水、放水、截流、堵塞渠道的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，处一万元以上五万元以下罚款。
（四）围垦造地、填占水库的，由县级以上人民政府水行政、自然资源等主管部门按照职责分工，责令停止违法行为，限期拆除并恢复原状，处五万元以上五十万元以下罚款。
（五）倾倒垃圾、渣土等废弃物的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，处五百元以上三千元以下罚款。
（六）擅自操作水闸、启闭机等设备的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d4af416641b6_27 := inBand 1000000 3000000
theorem rule_d4af416641b6_27 (fen : Nat) :
    check_d4af416641b6_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d4af416641b6_27 999999, check_d4af416641b6_27 1000000, check_d4af416641b6_27 3000000, check_d4af416641b6_27 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文
第二十九条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_d4af416641b6_29 := reached 20211001
theorem rule_d4af416641b6_29 (d : Nat) (h : check_d4af416641b6_29 d) (later : Nat) (le : d ≤ later) :
    check_d4af416641b6_29 later := reached_later h le
example : ¬ check_d4af416641b6_29 20210930 ∧ check_d4af416641b6_29 20211001 := by
  unfold check_d4af416641b6_29 reached
  decide

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文
第二十条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_989158f71ca5_20 := reached 20251001
theorem rule_989158f71ca5_20 (d : Nat) (h : check_989158f71ca5_20 d) (later : Nat) (le : d ≤ later) :
    check_989158f71ca5_20 later := reached_later h le
example : ¬ check_989158f71ca5_20 20250930 ∧ check_989158f71ca5_20 20251001 := by
  unfold check_989158f71ca5_20 reached
  decide

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文
第十九条　违反本条例第十九条规定有下列行为之一的，由县级以上人民政府水行政主管部门依法处理：
（一）不服从县级以上人民政府对水资源统一配置的；
（二）不服从防汛抗旱统一指挥的；
（三）安全生产存在重大隐患的。
任一情形 · 「违反本条例第十九条规定有下列行为之一的，由县级以上人民政府水行政主管部门依法处理：」
-/
def check_f565fc4ebdf5_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f565fc4ebdf5_19 (x1 x2 x3 : Bool) :
    check_f565fc4ebdf5_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f565fc4ebdf5_19, and_assoc]
example : (check_f565fc4ebdf5_19 false false false, check_f565fc4ebdf5_19 false false true, check_f565fc4ebdf5_19 true false false) =
    (false, true, true) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第三十八条　违反本条例第十一条、第十二条、第十六条规定，在禁采区、禁采期采砂，或者未办理河道采砂许可证采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得和用于违法活动的采砂船舶（机具），并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款；构成犯罪的，依法追究刑事责任。
持有河道采砂许可证，但在禁采区、禁采期采砂的，由县级以上人民政府水行政主管部门依照前款规定处罚，并吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_21f949f58c39_38 := inBand 20000000 200000000
theorem rule_21f949f58c39_38 (fen : Nat) :
    check_21f949f58c39_38 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_21f949f58c39_38 19999999, check_21f949f58c39_38 20000000, check_21f949f58c39_38 200000000, check_21f949f58c39_38 200000001) =
    (false, true, true, false) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第三十九条　违反本条例第二十二条，伪造、涂改或者买卖、出租、出借或者以其他方式转让河道采砂许可证的，由县级以上人民政府水行政主管部门没收违法所得，并处五万元以上十万元以下罚款，收缴伪造、涂改或者买卖、出租、出借或者以其他方式转让的河道采砂许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_21f949f58c39_39 := inBand 5000000 10000000
theorem rule_21f949f58c39_39 (fen : Nat) :
    check_21f949f58c39_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_21f949f58c39_39 4999999, check_21f949f58c39_39 5000000, check_21f949f58c39_39 10000000, check_21f949f58c39_39 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第四十条　违反本条例第二十三条规定，擅自销售河道整治、航道整治和清淤疏浚等活动产生的砂石的，由县级以上人民政府水行政主管部门没收违法所得，并处五万元以上二十万元以下罚款；情节严重的，并处二十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_21f949f58c39_40 := inBand 5000000 20000000
theorem rule_21f949f58c39_40 (fen : Nat) :
    check_21f949f58c39_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_21f949f58c39_40 4999999, check_21f949f58c39_40 5000000, check_21f949f58c39_40 20000000, check_21f949f58c39_40 20000001) =
    (false, true, true, false) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第四十一条　违反本条例第二十六条第三款规定，不安装、损坏或者擅自拆除监控设备，妨碍其正常运行的，由县级以上人民政府水行政主管部门责令停止违法行为、限期恢复原状；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_21f949f58c39_41 := inBand 1000000 3000000
theorem rule_21f949f58c39_41 (fen : Nat) :
    check_21f949f58c39_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_21f949f58c39_41 999999, check_21f949f58c39_41 1000000, check_21f949f58c39_41 3000000, check_21f949f58c39_41 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第四十二条　违反本条例第三十条第一项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，处五万元以上十万元以下罚款；情节严重的，吊销河道采砂许可证。
违反本条例第三十条第二项至第六项规定的，由县级以上人民政府水行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_21f949f58c39_42 := inBand 5000000 10000000
theorem rule_21f949f58c39_42 (fen : Nat) :
    check_21f949f58c39_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_21f949f58c39_42 4999999, check_21f949f58c39_42 5000000, check_21f949f58c39_42 10000000, check_21f949f58c39_42 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第四十四条　违反本条例第三十二条第二款规定，采砂船舶在禁采期或者在可采期但未取得河道采砂许可证，未按照县级人民政府交通运输主管部门指定的集中停靠点停放的，由县级人民政府交通运输主管部门责令限期改正；逾期不改正的，由县级人民政府交通运输主管部门采取措施将采砂船舶拖移至集中停靠点，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_21f949f58c39_44 := inBand 1000000 3000000
theorem rule_21f949f58c39_44 (fen : Nat) :
    check_21f949f58c39_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_21f949f58c39_44 999999, check_21f949f58c39_44 1000000, check_21f949f58c39_44 3000000, check_21f949f58c39_44 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第四十六条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_21f949f58c39_46 := reached 20210301
theorem rule_21f949f58c39_46 (d : Nat) (h : check_21f949f58c39_46 d) (later : Nat) (le : d ≤ later) :
    check_21f949f58c39_46 later := reached_later h le
example : ¬ check_21f949f58c39_46 20210228 ∧ check_21f949f58c39_46 20210301 := by
  unfold check_21f949f58c39_46 reached
  decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文
第二十四条　货运车辆经检测认定超限超载的，县级以上人民政府交通运输主管部门、公安机关交通管理部门应当责令承运人自行卸载，消除违法状态。卸载后的货运车辆应当复检，符合规定标准后方可上路行驶。
承运人无法自行保管卸载货物的，公路超限检测站或者卸货场所应当妥善保管，并将货物保管有关事项书面告知承运人。
承运人应当在七日内对卸载货物进行处置；逾期不处置的，依照国家有关规定处理。
日数余量 · 「七日内」
-/
def check_58d2dc9e7847_24 := remaining .day 7
theorem rule_58d2dc9e7847_24 (used : Nat) :
    (∃ r : Int, check_58d2dc9e7847_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_58d2dc9e7847_24 .day 6, check_58d2dc9e7847_24 .day 7, check_58d2dc9e7847_24 .day 8, check_58d2dc9e7847_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文
第二十八条　违反本条例规定，负有治理货运车辆超限超载职责的工作人员有下列情形之一的，由其主管部门或者有关机关依法给予处分：
（一）对不符合机动车国家安全技术标准的货运车辆予以注册登记、发放检验合格标志的；
（二）对不符合机动车国家安全技术标准和道路运输车辆技术管理规定的货运车辆核发车辆营运证的；
（三）违反规定放行超限超载货运车辆或者不责令货物承运人消除违法状态的；
（四）接到货运车辆超限超载违法行为的举报，未及时组织核查并依法处理的；
（五）对有关部门抄告的信息不及时依法查处的；
（六）索取、收受他人财物或者谋取利益的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，负有治理货运车辆超限超载职责的工作人员有下列情形之一的，由其主管部门或者有关机关依法给予处分：」
-/
def check_58d2dc9e7847_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_58d2dc9e7847_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_58d2dc9e7847_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_58d2dc9e7847_28, and_assoc]
example : (check_58d2dc9e7847_28 false false false false false false false, check_58d2dc9e7847_28 false false false false false false true, check_58d2dc9e7847_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文
第二十九条　货运源头单位违反本条例第十二条规定的，由县级以上人民政府交通运输主管部门责令限期改正；其中，违反第二项至第四项规定，逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_58d2dc9e7847_29 := inBand 100000 500000
theorem rule_58d2dc9e7847_29 (fen : Nat) :
    check_58d2dc9e7847_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_58d2dc9e7847_29 99999, check_58d2dc9e7847_29 100000, check_58d2dc9e7847_29 500000, check_58d2dc9e7847_29 500001) =
    (false, true, true, false) := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文
第三十二条　单位和个人违反本条例第二十七条第二款规定的，由县级以上人民政府交通运输主管部门责令改正，处五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。造成检测监控设备损坏的，应当依法赔偿。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_58d2dc9e7847_32 := inBand 500000 3000000
theorem rule_58d2dc9e7847_32 (fen : Nat) :
    check_58d2dc9e7847_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_58d2dc9e7847_32 499999, check_58d2dc9e7847_32 500000, check_58d2dc9e7847_32 3000000, check_58d2dc9e7847_32 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文
第四十七条　违反本条例第十九条第三款规定，实施填湖造地、围湖造田、建设矮围网围、填埋湿地等非法侵占河湖水域或者违法利用、占用河湖岸线的，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_d5d34d1941fb_47 := inBand 5000000 50000000
theorem rule_d5d34d1941fb_47 (fen : Nat) :
    check_d5d34d1941fb_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d5d34d1941fb_47 4999999, check_d5d34d1941fb_47 5000000, check_d5d34d1941fb_47 50000000, check_d5d34d1941fb_47 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文
第二十三条　在渠道保护范围内，禁止下列行为：
（一）修建损害渠道功能的建（构）筑物和其他阻水设施；
（二）倾倒废弃物；
（三）在渠堤上取土、挖眼、扒口、铲草皮、滥伐林木；
（四）其他损害渠道功能的行为。
禁止行为 · 「在渠道保护范围内，禁止下列行为：」
-/
def check_ef5783cf724e_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ef5783cf724e_23 (x1 x2 x3 x4 : Bool) :
    check_ef5783cf724e_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ef5783cf724e_23, and_assoc]
example : (check_ef5783cf724e_23 false false false false, check_ef5783cf724e_23 false false false true, check_ef5783cf724e_23 true false false false) =
    (false, true, true) := by decide

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文
第三十条　违反本条例第十四条规定，妨碍行洪的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令停止违法行为，限期清除或者采取其他补救措施，可以处一万元以上五万元以下罚款。
违反本条例第十七条规定，工程建设方案未经审查同意的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令停止违法行为，补办手续；建设工程危害堤防安全、妨碍蓄洪区的运用或者减低湖泊的行洪蓄水能力的，责令限期拆除，逾期不拆除的，强行拆除，所需经费由建设单位承担；可以采取补救措施的，责令限期采取补救措施，可以处一万元以上五万元以下罚款。
虽经水行政主管部门同意，但未按照要求修建前款所列工程设施的，由县级以上人民政府水行政主管部门依据职权，责令限期改正，按照情节轻重，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ef5783cf724e_30 := inBand 1000000 5000000
theorem rule_ef5783cf724e_30 (fen : Nat) :
    check_ef5783cf724e_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ef5783cf724e_30 999999, check_ef5783cf724e_30 1000000, check_ef5783cf724e_30 5000000, check_ef5783cf724e_30 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文
第三十二条　违反本条例第二十四条第一款规定，擅自启闭水闸闸门的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令停止违法行为、采取补救措施，处一万元以上五万元以下罚款。
违反本条例第二十四条第二款规定，在水闸上修建建（构）筑物，在水闸的上下游保护范围内修建影响水闸安全和运行设施的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令改正，可以处二百元以上二千元以下罚款。
违反本条例第二十六条第一款规定，侵占、破坏、损毁水工程设施的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令停止违法行为，可以处一万元以下罚款；造成严重后果的，可以处一万元以上五万元以下罚款。
违反本条例第二十六条第二款规定，侵占、破坏、损毁、移动水工程设施保护标志和界碑、界杆、界桩等水工程管理标志的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令停止违法行为、限期恢复原状或者赔偿损失。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_ef5783cf724e_32 := inBand 20000 200000
theorem rule_ef5783cf724e_32 (fen : Nat) :
    check_ef5783cf724e_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ef5783cf724e_32 19999, check_ef5783cf724e_32 20000, check_ef5783cf724e_32 200000, check_ef5783cf724e_32 200001) =
    (false, true, true, false) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文
第二十五条　经营者采用网络、电视、电话、邮购等方式销售商品，消费者有权自收到商品之日起七日内退货，且无需说明理由。但下列商品除外：
（一）消费者定作的；
（二）鲜活易腐的；
（三）在线下载或者消费者拆封的音像制品、计算机软件等数字化商品；
（四）交付的报纸、期刊。
除前款所列商品外，其他根据商品性质并经消费者在购买时确认不宜退货的商品，不适用无理由退货。
选择无理由退货的消费者应当自收到商品之日起七日内向经营者发出退货通知。七日期间自消费者签收商品的次日开始起算。
消费者退货的商品应当保持完好。经营者应当自收到退回商品之日起七日内返还消费者支付的商品价款。退回商品的运费由消费者承担，经营者和消费者另有约定的除外。
日数余量 · 「自收到退回商品之日起七日内」
-/
def check_9719d3949c56_25 := remaining .day 7
theorem rule_9719d3949c56_25 (used : Nat) :
    (∃ r : Int, check_9719d3949c56_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_9719d3949c56_25 .day 6, check_9719d3949c56_25 .day 7, check_9719d3949c56_25 .day 8, check_9719d3949c56_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文
第二十六条　经营者上门推销商品或者提供服务，应当经被访问消费者同意。上门推销人员应当向被访问消费者出示经营者授权其上门推销的文件和本人的有效身份证件，提供盖有经营者印章、表明所推销商品或者服务的功能、特性、型号、价格、售后服务及经营者详细地址、联系方式等真实情况的书面材料。
经营者上门推销的商品有质量问题的，消费者可以自买受之日起十日内无条件退货，但提出退货要求时商品已超过保质期的除外。
上门推销人员事先声明为免费试用、免费推广、赠送的商品或者服务，不得向消费者收取任何费用。
日数余量 · 「自买受之日起十日内」
-/
def check_9719d3949c56_26 := remaining .day 10
theorem rule_9719d3949c56_26 (used : Nat) :
    (∃ r : Int, check_9719d3949c56_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9719d3949c56_26 .day 9, check_9719d3949c56_26 .day 10, check_9719d3949c56_26 .day 11, check_9719d3949c56_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文
第四十二条　商品房经营者应当向消费者书面明示商品房的准确地址、建筑面积、套内建筑面积、建筑和装饰装修标准、配套设施、交房日期、单价、总价、产权办理、前期物业管理等事项。
有下列情形之一，消费者可以根据有关法律、法规的规定和合同的约定向商品房经营者要求赔偿损失或者退房：
（一）未通过竣工验收，交付使用的；
（二）未取得预售许可证预售商品房的；
（三）房屋套内建筑面积或者建筑面积与合同约定不符，面积误差比绝对值超过百分之三的；
（四）违反合同约定擅自变更房屋结构、户型、层高、朝向、楼层、配套设施、装修标准的；
（五）交房时间比合同约定时间迟延，经催告后在三个月的合理期限内仍未履行的；
（六）房屋已设定抵押未事先告知消费者的；
（七）超过合同约定或者法律、法规规定办理房屋产权登记的期限一年，由于商品房经营者的原因无法办理产权登记的；
（八）因房屋质量问题严重影响正常居住使用的。
任一情形 · 「有下列情形之一，消费者可以根据有关法律、法规的规定和合同的约定向商品房经营者要求赔偿损失或者退房：」
-/
def check_9719d3949c56_42 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9719d3949c56_42 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9719d3949c56_42 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9719d3949c56_42, and_assoc]
example : (check_9719d3949c56_42 false false false false false false false false, check_9719d3949c56_42 false false false false false false false true, check_9719d3949c56_42 true false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文
第五十六条　消费者权益保护委员会就消费者权益保护事项进行查询，有关行政管理部门、行业协会、经营者应当自收到查询函件之日起十日内作出答复。逾期不答复的，消费者权益保护委员会可以向其上级机关或者有关部门报告，或者通过大众传播媒介予以披露。
日数余量 · 「自收到查询函件之日起十日内」
-/
def check_9719d3949c56_56 := remaining .day 10
theorem rule_9719d3949c56_56 (used : Nat) :
    (∃ r : Int, check_9719d3949c56_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9719d3949c56_56 .day 9, check_9719d3949c56_56 .day 10, check_9719d3949c56_56 .day 11, check_9719d3949c56_56 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文
第五十九条　消费者向消费者权益保护委员会投诉的，消费者权益保护委员会应当自收到投诉材料之日起七个工作日内决定是否受理。
消费者权益保护委员会受理投诉后，应当在四十个工作日内结束调查、调解。
工作日数余量 · 「自收到投诉材料之日起七个工作日内」
-/
def check_9719d3949c56_59 := remaining .workday 7
theorem rule_9719d3949c56_59 (used : Nat) :
    (∃ r : Int, check_9719d3949c56_59 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9719d3949c56_59 .workday 6, check_9719d3949c56_59 .workday 7, check_9719d3949c56_59 .workday 8, check_9719d3949c56_59 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文
第八条　价格认定机构应当指派两名以上价格认定人员具体承办涉案物价格认定事项。价格认定人员开展价格认定工作应当遵守有关法律、法规和规章，按照价格认定工作制度和程序要求进行价格认定。
价格认定人员应当全面、客观、公正地收集资料，可以查阅、复印与涉案物价格认定事项有关的账目、文件等资料，开展实物查验、市场调查、分析测算等工作。提出机关和相关单位、个人应当予以协助、配合。
价格认定机构应当自受理之日起五个工作日内出具价格认定书；对紧急、重大、疑难等涉案物价格认定事项，经提出机关提出，价格认定机构可以与提出机关约定办理期限。价格认定书应当通过集体讨论形成，由主要负责人签发并加盖单位公章后及时送达提出机关。
工作日数余量 · 「自受理之日起五个工作日内」
-/
def check_98b21cedf5d7_8 := remaining .workday 5
theorem rule_98b21cedf5d7_8 (used : Nat) :
    (∃ r : Int, check_98b21cedf5d7_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_98b21cedf5d7_8 .workday 4, check_98b21cedf5d7_8 .workday 5, check_98b21cedf5d7_8 .workday 6, check_98b21cedf5d7_8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文
第十四条　本规定自2024年12月1日起施行。
施行日 · 「本规定自2024年12月1日起施行。」
-/
def check_98b21cedf5d7_14 := reached 20241201
theorem rule_98b21cedf5d7_14 (d : Nat) (h : check_98b21cedf5d7_14 d) (later : Nat) (le : d ≤ later) :
    check_98b21cedf5d7_14 later := reached_later h le
example : ¬ check_98b21cedf5d7_14 20241130 ∧ check_98b21cedf5d7_14 20241201 := by
  unfold check_98b21cedf5d7_14 reached
  decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文
第十六条　价格鉴证机构收到价格鉴证委托书后，对价格鉴证委托书的内容有疑问或者有异议以及委托人提供的资料不全的，有权要求委托人予以补充、说明。
价格鉴证机构应当在收到价格鉴证委托书之日起三日内决定是否受理。受理的，应当与委托人约定鉴证期限，并向委托人出具受理通知；不受理的，应当以书面形式说明理由。
日数余量 · 「三日内」
-/
def check_1e5077812212_16 := remaining .day 3
theorem rule_1e5077812212_16 (used : Nat) :
    (∃ r : Int, check_1e5077812212_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1e5077812212_16 .day 2, check_1e5077812212_16 .day 3, check_1e5077812212_16 .day 4, check_1e5077812212_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文
第十七条　有下列情形之一的，价格鉴证机构不予受理：
（一）委托人已经向其他价格鉴证机构委托的；
（二）委托人不予配合、隐瞒或者拒绝提供相关资料的；
（三）涉案物已经灭失、委托人又无法提供详实资料的。
任一情形 · 「有下列情形之一的，价格鉴证机构不予受理：」
-/
def check_1e5077812212_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1e5077812212_17 (x1 x2 x3 : Bool) :
    check_1e5077812212_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1e5077812212_17, and_assoc]
example : (check_1e5077812212_17 false false false, check_1e5077812212_17 false false true, check_1e5077812212_17 true false false) =
    (false, true, true) := by decide

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文
第三十四条　对有下列情形之一的地区，湘江流域县级以上人民政府环境保护行政主管部门应当暂停新增水污染物排放的建设项目环境影响评价审批：
（一）水功能区水质未达到规定标准的；
（二）跨行政区域河流交界断面水质未达到控制目标的；
（三）超过排污总量控制指标的；
（四）未按照规定时间淘汰严重污染水环境的落后工艺和设备的；
（五）未完成重点水污染物排放总量年度控制计划的。
任一情形 · 「对有下列情形之一的地区，湘江流域县级以上人民政府环境保护行政主管部门应当暂停新增水污染物排放的建设项目环境影响评价审批：」
-/
def check_e44140fc931c_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e44140fc931c_34 (x1 x2 x3 x4 x5 : Bool) :
    check_e44140fc931c_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e44140fc931c_34, and_assoc]
example : (check_e44140fc931c_34 false false false false false, check_e44140fc931c_34 false false false false true, check_e44140fc931c_34 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文
第七十条　违反本条例第四十二条规定，在湘江干流和一、二级支流水域上经营餐饮业的，责令停业；拒不停业的，由县级以上人民政府组织环境保护、水利等部门没收专门用于经营餐饮业的设施、工具等财物，可以并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_e44140fc931c_70 := inBand 2000000 10000000
theorem rule_e44140fc931c_70 (fen : Nat) :
    check_e44140fc931c_70 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e44140fc931c_70 1999999, check_e44140fc931c_70 2000000, check_e44140fc931c_70 10000000, check_e44140fc931c_70 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文
第七十一条　违反本条例第五十六条规定，建设单位未将工程建设方案报有管辖权的河道主管机关批准的，由河道主管机关责令改正，限期补办有关手续；逾期不补办或者补办未经批准的，责令限期拆除、恢复原状；当事人在法定期限内不申请行政复议或者行政诉讼，逾期不拆除或者不恢复原状的，代行拆除、恢复原状，所需费用由建设单位承担，可以并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e44140fc931c_71 := inBand 1000000 10000000
theorem rule_e44140fc931c_71 (fen : Nat) :
    check_e44140fc931c_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e44140fc931c_71 999999, check_e44140fc931c_71 1000000, check_e44140fc931c_71 10000000, check_e44140fc931c_71 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文
第七十二条　违反本条例第五十九条规定，未办理河道采砂许可证，擅自在湘江流域从事河道采砂活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得和非法采砂机具，可以并处十万元以上三十万元以下的罚款。
违反本条例第五十八条、第五十九条规定，持有河道采砂许可证、但在禁采区和禁采期采砂或者不按照河道采砂许可证规定采砂的，由县级以上人民政府水行政主管部门依照前款规定处罚，并吊销河道采砂许可证。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_e44140fc931c_72 := inBand 10000000 30000000
theorem rule_e44140fc931c_72 (fen : Nat) :
    check_e44140fc931c_72 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_e44140fc931c_72 9999999, check_e44140fc931c_72 10000000, check_e44140fc931c_72 30000000, check_e44140fc931c_72 30000001) =
    (false, true, true, false) := by decide

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文
第二十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_9e7caa90ef8e_22 := reached 20260101
theorem rule_9e7caa90ef8e_22 (d : Nat) (h : check_9e7caa90ef8e_22 d) (later : Nat) (le : d ≤ later) :
    check_9e7caa90ef8e_22 later := reached_later h le
example : ¬ check_9e7caa90ef8e_22 20251231 ∧ check_9e7caa90ef8e_22 20260101 := by
  unfold check_9e7caa90ef8e_22 reached
  decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第二十九条　燃气主管部门或者其他有关主管部门依法进行燃气安全监督检查时，对于不符合保障安全生产的国家标准或者行业标准的设施、设备、器材应当予以查封或者扣押，并在十五日内依法作出处理决定。
日数余量 · 「十五日内」
-/
def check_f34796336f02_29 := remaining .day 15
theorem rule_f34796336f02_29 (used : Nat) :
    (∃ r : Int, check_f34796336f02_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f34796336f02_29 .day 14, check_f34796336f02_29 .day 15, check_f34796336f02_29 .day 16, check_f34796336f02_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第三十一条　违反本条例规定，有下列行为之一的，由燃气主管部门责令限期改正，恢复原状或者采取其他补救措施，对违反第一项规定的处五千元以下罚款；对违反第二项规定的单位处五万元以上十万元以下罚款，个人处五千元以上五万元以下罚款；对违反第三项规定的单位处十万元以下罚款，个人处一千元以下罚款；造成损失的，依法承担赔偿责任：
（一）毁坏、涂改或者擅自拆除、迁移燃气设施安全警示标志的；
（二）毁坏或者擅自拆除、迁移公用燃气设施的；
（三）擅自关闭或者开启管道燃气公共阀门的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f34796336f02_31 := inBand 5000000 10000000
theorem rule_f34796336f02_31 (fen : Nat) :
    check_f34796336f02_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f34796336f02_31 4999999, check_f34796336f02_31 5000000, check_f34796336f02_31 10000000, check_f34796336f02_31 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第三十二条　燃气企业、燃气销售网点违反本条例规定，有下列行为之一的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款：
（一）违反国家燃气设施运行、维护、抢修等安全技术规程的；
（二）未按照国家有关规范和标准定期检测、检修、更新燃气设施的；
（三）无正当理由停止供气的。
任一情形 · 「燃气企业、燃气销售网点违反本条例规定，有下列行为之一的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款：」
-/
def check_f34796336f02_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f34796336f02_32 (x1 x2 x3 : Bool) :
    check_f34796336f02_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f34796336f02_32, and_assoc]
example : (check_f34796336f02_32 false false false, check_f34796336f02_32 false false true, check_f34796336f02_32 true false false) =
    (false, true, true) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第十二条　符合召开首次业主大会会议条件的，建设单位应当向物业所在地的街道办事处或乡镇人民政府提出筹备首次业主大会会议的申请，十名以上业主也可以联名申请。
街道办事处或乡镇人民政府应当在接到申请后三十日内组织成立首次业主大会会议筹备组。筹备组成立之日起七日内，建设单位应当向街道办事处或乡镇人民政府以及筹备组报送建筑物面积清册、业主名册、建筑规划总平面图、共用设施设备交接资料、物业服务用房配置确认资料等。
首次业主大会会议经费由建设单位承担。
日数余量 · 「三十日内」
-/
def check_f6cb45b649f8_12 := remaining .day 30
theorem rule_f6cb45b649f8_12 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f6cb45b649f8_12 .day 29, check_f6cb45b649f8_12 .day 30, check_f6cb45b649f8_12 .day 31, check_f6cb45b649f8_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第十三条　业主大会会议筹备组由业主推选代表、建设单位代表、街道办事处或乡镇人民政府代表、居（村）民委员会代表组成。筹备组人数应当为七至十三人的单数，其中业主推选代表不得少于百分之五十。筹备组组长由街道办事处或乡镇人民政府代表担任。
筹备组应当自成立之日起七日内将成员名单和工作职责予以公示，公示时间不得少于七日。
筹备组中的业主成员被提名为业主委员会委员候选人的，其筹备组成员资格即行终止，筹备组应当从符合条件的推选人员中依次递补。
日数余量 · 「自成立之日起七日内」
-/
def check_f6cb45b649f8_13 := remaining .day 7
theorem rule_f6cb45b649f8_13 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f6cb45b649f8_13 .day 6, check_f6cb45b649f8_13 .day 7, check_f6cb45b649f8_13 .day 8, check_f6cb45b649f8_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第二十二条　业主委员会委员有下列情形之一的，经占总人数百分之二十以上的业主或者三分之一以上业主委员会委员提议，业主大会或者业主委员会根据业主大会的授权有权终止其委员资格：
（一）利用业主委员会委员身份牟取不正当利益，或者存在其他滥用职权行为，损害业主合法权益的；
（二）拒不履行业主义务的；
（三）无故缺席业主委员会会议连续三次以上的；
（四）法律、法规、业主大会议事规则规定的其他情形。
业主委员会委员因物业转让、灭失等原因不再是业主的，或者有丧失民事行为能力等情形的，其委员资格自行终止。
业主委员会委员资格终止的，应当自终止之日起三日内将其保管的档案资料、印章及属于业主共有的其他财物移交业主委员会。拒不移交的，业主委员会、业主或者居（村）民委员会可以请求街道办事处或乡镇人民政府督促移交。
日数余量 · 「自终止之日起三日内」
-/
def check_f6cb45b649f8_22 := remaining .day 3
theorem rule_f6cb45b649f8_22 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f6cb45b649f8_22 .day 2, check_f6cb45b649f8_22 .day 3, check_f6cb45b649f8_22 .day 4, check_f6cb45b649f8_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第二十三条　业主委员会应当于任期届满三个月前召开业主大会会议进行换届选举；逾期未换届的，街道办事处或乡镇人民政府应当责令其限期换届选举。
业主委员会应当自任期届满之日起十日内，将保管的档案资料、印章及业主共有的其他财物移交新一届业主委员会。逾期不移交的，新一届业主委员会可以请求街道办事处或乡镇人民政府督促移交。
日数余量 · 「自任期届满之日起十日内」
-/
def check_f6cb45b649f8_23 := remaining .day 10
theorem rule_f6cb45b649f8_23 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f6cb45b649f8_23 .day 9, check_f6cb45b649f8_23 .day 10, check_f6cb45b649f8_23 .day 11, check_f6cb45b649f8_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第二十八条　经现场查验，符合本条例第二十七条规定的，前期物业服务企业应当与建设单位签订物业承接协议；不符合的，应当制作书面整改计划，由建设单位按照计划要求整改，并于整改完毕后组织复验。
前期物业服务企业应当自物业承接协议签订之日起三日内，将承接查验情况和承接协议予以公示，公示时间不得少于十五日。
日数余量 · 「自物业承接协议签订之日起三日内」
-/
def check_f6cb45b649f8_28 := remaining .day 3
theorem rule_f6cb45b649f8_28 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f6cb45b649f8_28 .day 2, check_f6cb45b649f8_28 .day 3, check_f6cb45b649f8_28 .day 4, check_f6cb45b649f8_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第二十九条　前期物业服务企业应当自物业交接后三十日内，持下列文件向物业所在地的县（市、区）人民政府物业管理行政主管部门办理备案手续：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验记录；
（六）交接记录；
（七）其他有关承接查验的文件。
日数余量 · 「三十日内」
-/
def check_f6cb45b649f8_29 := remaining .day 30
theorem rule_f6cb45b649f8_29 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f6cb45b649f8_29 .day 29, check_f6cb45b649f8_29 .day 30, check_f6cb45b649f8_29 .day 31, check_f6cb45b649f8_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第三十四条　业主大会可以决定采用招标或者协议的方式选聘物业服务企业。
业主大会决定采用招标方式选聘物业服务企业的，由业主委员会依照招标投标法律、法规组织招标。
业主大会决定采用协议方式选聘物业服务企业的，业主委员会应当将三家以上备选的物业服务企业的基本情况、拟签订的物业服务合同的主要内容予以公示，并根据业主意见对公示内容调整后，提请业主大会决定。
物业服务企业应当自物业服务合同签订之日起三十日内将物业服务合同报送县（市、区）人民政府物业管理行政主管部门备案。
日数余量 · 「自物业服务合同签订之日起三十日内」
-/
def check_f6cb45b649f8_34 := remaining .day 30
theorem rule_f6cb45b649f8_34 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f6cb45b649f8_34 .day 29, check_f6cb45b649f8_34 .day 30, check_f6cb45b649f8_34 .day 31, check_f6cb45b649f8_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第四十二条　产权转让的，业主应当结清物业服务费，并自转让合同签订之日起十五日内将转让事项告知业主委员会和物业服务企业。
物业出租的，出租人应当在租赁合同签订后及时将承租人及其联系方式、租赁期限、物业服务费交纳的约定等情况书面告知业主委员会和物业服务企业。
日数余量 · 「自转让合同签订之日起十五日内」
-/
def check_f6cb45b649f8_42 := remaining .day 15
theorem rule_f6cb45b649f8_42 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f6cb45b649f8_42 .day 14, check_f6cb45b649f8_42 .day 15, check_f6cb45b649f8_42 .day 16, check_f6cb45b649f8_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第四十五条　原物业服务企业应当自物业服务合同期限届满或者解除之日起十五日内退出物业项目，但与业主委员会另有约定的除外。
原物业服务企业退出时，应当在业主委员会监督下，与新的物业服务企业办妥管理交接手续并移交下列资料和财物：
物业承接查验资料；
物业服务期间形成的物业及设施设备运行、保养、维修、改造、更新的有关资料和物业服务档案；
（三）物业服务用房、物业共用部位、共用设施设备；
（四）预收、代收的有关费用及相关账册、票据；
（五）法律、法规规定和物业服务合同约定应当移交的其他资料和财物。
日数余量 · 「自物业服务合同期限届满或者解除之日起十五日内」
-/
def check_f6cb45b649f8_45 := remaining .day 15
theorem rule_f6cb45b649f8_45 (used : Nat) :
    (∃ r : Int, check_f6cb45b649f8_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f6cb45b649f8_45 .day 14, check_f6cb45b649f8_45 .day 15, check_f6cb45b649f8_45 .day 16, check_f6cb45b649f8_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第六十六条　违反本条例第四十五条规定，物业服务企业无正当理由拒不移交有关资料的，由县级以上人民政府物业管理行政主管部门责令限期改正；逾期仍不改正的，对物业服务企业予以通报，处一万元以上十万元以下罚款。
物业服务企业拒不移交有关财物的，业主委员会可以依法向人民法院提起诉讼。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f6cb45b649f8_66 := inBand 1000000 10000000
theorem rule_f6cb45b649f8_66 (fen : Nat) :
    check_f6cb45b649f8_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f6cb45b649f8_66 999999, check_f6cb45b649f8_66 1000000, check_f6cb45b649f8_66 10000000, check_f6cb45b649f8_66 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文
第三十三条　企业事业单位和其他生产经营者有下列情形之一，造成或者可能造成严重污染的，生态环境主管部门和其他负有环境保护监督管理职责的部门可以依法查封、扣押造成污染物排放的设施设备或者扣押运输污染物的交通工具：
（一）违法排放、倾倒或者处置危险废物、放射性废物、含传染病病原体的废物、含重金属的污染物、持久性有机污染物等有毒物质或者其他有害物质的；
（二）在饮用水水源一级保护区或者自然保护区核心区排放、倾倒、处置污染物的；
（三）通过暗管、渗井、渗坑、灌注等方式排污或者篡改、伪造监测数据，或者不正常运行防治污染设施等逃避监管的方式违法排放污染物的；
（四）违法排放、倾倒化工、印染、电镀、造纸、制革、冶炼等工业固体废物以及污水处理厂污泥的；
（五）发生较大以上突发环境事件的；
（六）法律法规规定的可以查封、扣押的其他情形。
任一情形 · 「企业事业单位和其他生产经营者有下列情形之一，造成或者可能造成严重污染的，生态环境主管部门和其他负有环境保护监督管理职责的部门可以依法查封、扣押造成污染物排放的设施设备或者扣押运输污染物的交通工具：」
-/
def check_42e9a6b7bb1e_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_42e9a6b7bb1e_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_42e9a6b7bb1e_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_42e9a6b7bb1e_33, and_assoc]
example : (check_42e9a6b7bb1e_33 false false false false false false, check_42e9a6b7bb1e_33 false false false false false true, check_42e9a6b7bb1e_33 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文
第四十条　企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）超过国家和本省污染物排放标准，或者超过重点污染物排放总量控制指标，违法排放污染物的；
（二）通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行防治污染设施等逃避监管的方式违法排放污染物的；
（三）未按照要求取得排污许可证，违法排放污染物的；
（四）擅自倾倒、堆放和处置危险废物，或者对危险废物未采取相应防范措施，造成危险废物渗漏或者其他环境污染的；
（五）违反建设项目管理制度，未经环境影响评价即开工建设的；
（六）防治污染设施未按照要求验收或者验收不合格仍不停止生产的；
（七）违反放射性污染防治规定，生产、销售、使用、转让、进口、贮存放射性同位素、射线装置或者装备有放射性同位素的仪表的。
任一情形 · 「企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_42e9a6b7bb1e_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_42e9a6b7bb1e_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_42e9a6b7bb1e_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_42e9a6b7bb1e_40, and_assoc]
example : (check_42e9a6b7bb1e_40 false false false false false false false, check_42e9a6b7bb1e_40 false false false false false false true, check_42e9a6b7bb1e_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文
第二十条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_8d908d3a1c8b_20 := reached 20201101
theorem rule_8d908d3a1c8b_20 (d : Nat) (h : check_8d908d3a1c8b_20 d) (later : Nat) (le : d ≤ later) :
    check_8d908d3a1c8b_20 later := reached_later h le
example : ¬ check_8d908d3a1c8b_20 20201031 ∧ check_8d908d3a1c8b_20 20201101 := by
  unfold check_8d908d3a1c8b_20 reached
  decide

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文
第十条　生猪屠宰场所不得擅自停产。因故歇业、停业预计持续超过十日的，应当于歇业、停业七日前向所在地县级人民政府农业农村主管部门书面报告。因突发事件停产的，应当立即向所在地县级人民政府农业农村主管部门报告。
生猪屠宰场所歇业、停业持续超过一百八十日、拟重新开业的，应当向原审批机关提出申请；原审批机关应当在五个工作日内对生猪屠宰场所的申请进行审核，对是否符合重新开业条件提出意见。
生猪屠宰场所不再从事生猪屠宰活动的，应当向原审批机关申请注销生猪定点屠宰证书，并交回生猪定点屠宰标志牌。
工作日数余量 · 「五个工作日内」
-/
def check_05bbd60d7081_10 := remaining .workday 5
theorem rule_05bbd60d7081_10 (used : Nat) :
    (∃ r : Int, check_05bbd60d7081_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_05bbd60d7081_10 .workday 4, check_05bbd60d7081_10 .workday 5, check_05bbd60d7081_10 .workday 6, check_05bbd60d7081_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文
第二十二条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_05bbd60d7081_22 := reached 20241001
theorem rule_05bbd60d7081_22 (d : Nat) (h : check_05bbd60d7081_22 d) (later : Nat) (le : d ≤ later) :
    check_05bbd60d7081_22 later := reached_later h le
example : ¬ check_05bbd60d7081_22 20240930 ∧ check_05bbd60d7081_22 20241001 := by
  unfold check_05bbd60d7081_22 reached
  decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第二十九条　电力企业及其工作人员不得有下列行为：
（一）违反规定停电，无故拖延送电；
（二）自立收费项目，擅自更改收费标准；
（三）对用户投诉、咨询推诿塞责，不及时处理投诉、举报；
（四）其他损害用户合法权益的行为。
禁止行为 · 「电力企业及其工作人员不得有下列行为：」
-/
def check_bde946273f03_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bde946273f03_29 (x1 x2 x3 x4 : Bool) :
    check_bde946273f03_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bde946273f03_29, and_assoc]
example : (check_bde946273f03_29 false false false false, check_bde946273f03_29 false false false true, check_bde946273f03_29 true false false false) =
    (false, true, true) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第三十二条　禁止下列窃电行为：
（一）在供电设施或者其他用户的用电设施上擅自接线用电；
（二）绕越计量装置用电；
（三）伪造或者开启质量技术监督部门或者其授权的计量检定机构加封的用电计量装置封印用电；
（四）故意损坏经检定合格的用电计量装置或者故意使经检定合格的用电计量装置计量不准或者失效的；
（五）使用窃电装置用电；
（六）使用非法充值的用电充值卡用电；
（七）采取私自更改变压器铭牌参数或者容量致使变压器铭牌参数与容量不一致的方式用电；
（八）私自调整分时用电计量装置的参数少交电费的；
（九）其他窃电行为。
禁止行为 · 「禁止下列窃电行为：」
-/
def check_bde946273f03_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_bde946273f03_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_bde946273f03_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_bde946273f03_32, and_assoc]
example : (check_bde946273f03_32 false false false false false false false false false, check_bde946273f03_32 false false false false false false false false true, check_bde946273f03_32 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第三十六条　有下列情形之一，严重影响供电质量、电网安全或者破坏供用电秩序的，供电企业可以中断供电：
（一）用户窃电的；
（二）用户的用电设备接入电网运行所注入电网的谐波电流或者引起公共连接点电压正弦波畸变率超过国家规定标准，供电企业通知后，用户不予改正的；
（三）用户的冲击、波动、非对称负荷影响供电质量或电网安全，供电企业通知后，用户不予改正的；
（四）用户在电力设施保护区内实施违法作业的；
（五）其他严重影响供电质量、电网安全或者破坏正常供用电秩序，确需中断供电的。
任一情形 · 「有下列情形之一，严重影响供电质量、电网安全或者破坏供用电秩序的，供电企业可以中断供电：」
-/
def check_bde946273f03_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bde946273f03_36 (x1 x2 x3 x4 x5 : Bool) :
    check_bde946273f03_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bde946273f03_36, and_assoc]
example : (check_bde946273f03_36 false false false false false, check_bde946273f03_36 false false false false true, check_bde946273f03_36 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第三十七条　因故需要中断供电时，供电企业应当遵守下列规定：
（一）因供电设施计划检修需要停电时，应当提前七日通知用户或者进行公告；
（二）因供电设施临时检修需要停电时，应当提前二十四小时通知重要用户或者进行公告；
（三）因发、供电系统发生故障需要停电、限电或者按计划停电、限电时，供电企业应当按照确定的停电、限电序位进行停电或者限电。停电、限电序位应当事先向用户公告。
用户对供电企业中断供电有异议的，可以向所在地县级人民政府电力行政主管部门投诉。电力行政主管部门应当依法受理，并在三个工作日内作出是否恢复供电的决定。
工作日数余量 · 「三个工作日内」
-/
def check_bde946273f03_37 := remaining .workday 3
theorem rule_bde946273f03_37 (used : Nat) :
    (∃ r : Int, check_bde946273f03_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bde946273f03_37 .workday 2, check_bde946273f03_37 .workday 3, check_bde946273f03_37 .workday 4, check_bde946273f03_37 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第四十三条　违反本条例第二十条第（一）项至第（四）项规定危害电力设施的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
违反本条例第二十条第（五）项至第（十三）项规定危害电力设施的，由电力行政主管部门责令改正；拒不改正的，对个人处二百元以上二千元以下罚款，对单位处二千元以上一万元以下罚款。
违反本条例第二十一条规定，在电力线路保护区内实施危及电力设施安全行为的，由电力行政主管部门责令改正；拒不改正的，由电力行政主管部门提请本级人民政府依法拆除或者清除。
违反本条例第二十条、第二十一条规定，造成电力设施损坏或者他人损害的，应当依法赔偿。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_bde946273f03_43 := inBand 20000 200000
theorem rule_bde946273f03_43 (fen : Nat) :
    check_bde946273f03_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bde946273f03_43 19999, check_bde946273f03_43 20000, check_bde946273f03_43 200000, check_bde946273f03_43 200001) =
    (false, true, true, false) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第四十五条　违反本条例第三十三条规定，生产窃电装置的，由质量技术监督部门责令停止生产，没收窃电装置及违法所得，并处窃电装置货值金额一倍以上三倍以下罚款。
违反本条例第三十三条规定，销售、出租窃电装置的，由工商行政管理部门予以取缔，没收窃电装置及违法所得，并处二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_bde946273f03_45 := inBand 2000000 20000000
theorem rule_bde946273f03_45 (fen : Nat) :
    check_bde946273f03_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_bde946273f03_45 1999999, check_bde946273f03_45 2000000, check_bde946273f03_45 20000000, check_bde946273f03_45 20000001) =
    (false, true, true, false) := by decide

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文
第三十九条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_5972eb4140d5_39 := reached 20251101
theorem rule_5972eb4140d5_39 (d : Nat) (h : check_5972eb4140d5_39 d) (later : Nat) (le : d ≤ later) :
    check_5972eb4140d5_39 later := reached_later h le
example : ¬ check_5972eb4140d5_39 20251031 ∧ check_5972eb4140d5_39 20251101 := by
  unfold check_5972eb4140d5_39 reached
  decide

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文
第四十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_e35dfb48d30c_48 := reached 20230101
theorem rule_e35dfb48d30c_48 (d : Nat) (h : check_e35dfb48d30c_48 d) (later : Nat) (le : d ≤ later) :
    check_e35dfb48d30c_48 later := reached_later h le
example : ¬ check_e35dfb48d30c_48 20221231 ∧ check_e35dfb48d30c_48 20230101 := by
  unfold check_e35dfb48d30c_48 reached
  decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第九条　登记管理机关应当自收到探矿权申请之日起四十日内依法作出准予登记或者不予登记的书面决定，并通知申请人。
准予登记的，申请人应当自收到通知之日起三十日内，到登记管理机关按照国家有关规定缴纳探矿权使用费和国家出资勘查形成的探矿权价款，办理登记手续，领取勘查许可证；逾期不办理的，视为放弃申请。不予登记的，登记管理机关应当向申请人说明理由。
日数余量 · 「自收到探矿权申请之日起四十日内」
-/
def check_f909db27834b_9 := remaining .day 40
theorem rule_f909db27834b_9 (used : Nat) :
    (∃ r : Int, check_f909db27834b_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_f909db27834b_9 .day 39, check_f909db27834b_9 .day 40, check_f909db27834b_9 .day 41, check_f909db27834b_9 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第二十条　有管辖权的地质矿产主管部门应当自收到采矿权申请之日起四十日内作出准予登记或者不予登记的书面决定，并通知申请人。
需要申请人修改或者补充本条例第二十条规定的资料的，有管辖权的地质矿产主管部门应当通知申请人限期修改或者补充。
准予登记的，申请人应当自收到通知之日起三十日内，到有管辖权的地质矿产主管部门按照国家有关规定，缴纳采矿权使用费和国家出资勘查形成的采矿权价款，办理登记手续，领取采矿许可证；逾期不办理的，视为放弃申请。不予登记的，地质矿产主管部门应当向申请人说明理由。
日数余量 · 「自收到采矿权申请之日起四十日内」
-/
def check_f909db27834b_20 := remaining .day 40
theorem rule_f909db27834b_20 (used : Nat) :
    (∃ r : Int, check_f909db27834b_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_f909db27834b_20 .day 39, check_f909db27834b_20 .day 40, check_f909db27834b_20 .day 41, check_f909db27834b_20 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第二十九条　地质矿产主管部门应当在颁发勘查许可证、采矿许可证后三十日内，将审批发证的有关资料报上一级地质矿产主管部门备案。
日数余量 · 「三十日内」
-/
def check_f909db27834b_29 := remaining .day 30
theorem rule_f909db27834b_29 (used : Nat) :
    (∃ r : Int, check_f909db27834b_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f909db27834b_29 .day 29, check_f909db27834b_29 .day 30, check_f909db27834b_29 .day 31, check_f909db27834b_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文
第三十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_6201debd981a_36 := reached 20240101
theorem rule_6201debd981a_36 (d : Nat) (h : check_6201debd981a_36 d) (later : Nat) (le : d ≤ later) :
    check_6201debd981a_36 later := reached_later h le
example : ¬ check_6201debd981a_36 20231231 ∧ check_6201debd981a_36 20240101 := by
  unfold check_6201debd981a_36 reached
  decide

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文
第二十五条　信用主体有下列情形之一的，国家机关应当依照法律、法规和国家规定将其列入严重失信主体名单：
（一）严重损害自然人身体健康和生命安全的；
（二）严重破坏市场公平竞争秩序和社会正常秩序的；
（三）拒不履行法定义务，严重影响司法机关、行政机关公信力的；
（四）拒不履行国防义务，危害国防利益，破坏国防设施的；
（五）法律、法规和国家规定的其他严重失信情形。
任一情形 · 「信用主体有下列情形之一的，国家机关应当依照法律、法规和国家规定将其列入严重失信主体名单：」
-/
def check_891491d45673_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_891491d45673_25 (x1 x2 x3 x4 x5 : Bool) :
    check_891491d45673_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_891491d45673_25, and_assoc]
example : (check_891491d45673_25 false false false false false, check_891491d45673_25 false false false false true, check_891491d45673_25 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文
第三十四条　信用主体的公共信用信息归集后，认定信用主体信用状态的判决书、裁定书、行政处罚决定书等生效法律文书被依法撤销或者变更的，原公共信用信息提供单位应当及时书面告知同级人民政府社会信用工作主管部门，社会信用工作主管部门应当在收到该书面通知之日起三个工作日内作出相应修改。
工作日数余量 · 「三个工作日内」
-/
def check_891491d45673_34 := remaining .workday 3
theorem rule_891491d45673_34 (used : Nat) :
    (∃ r : Int, check_891491d45673_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_891491d45673_34 .workday 2, check_891491d45673_34 .workday 3, check_891491d45673_34 .workday 4, check_891491d45673_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文
第四十五条　非公共信用信息提供单位及其工作人员有下列行为之一的，由县级以上人民政府社会信用工作主管部门或者法律、法规规定的部门责令限期改正，对单位处五万元以上三十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：
（一）虚构、篡改、违规删除非公共信用信息的;
（二）泄露涉及国家秘密、商业秘密、个人隐私的非公共信用信息的;
（三）非法获取、出售社会信用信息的;
（四）通过虚假宣传、承诺评价等级等方式承揽业务的；
（五）对信用主体进行恶意评级的；
（六）法律、法规禁止的其他侵害信用主体合法权益的行为。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_891491d45673_45 := inBand 5000000 30000000
theorem rule_891491d45673_45 (fen : Nat) :
    check_891491d45673_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_891491d45673_45 4999999, check_891491d45673_45 5000000, check_891491d45673_45 30000000, check_891491d45673_45 30000001) =
    (false, true, true, false) := by decide

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文
第四十六条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_891491d45673_46 := reached 20220901
theorem rule_891491d45673_46 (d : Nat) (h : check_891491d45673_46 d) (later : Nat) (le : d ≤ later) :
    check_891491d45673_46 later := reached_later h le
example : ¬ check_891491d45673_46 20220831 ∧ check_891491d45673_46 20220901 := by
  unfold check_891491d45673_46 reached
  decide

/- 《湖南省社区养老服务设施配建若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ce483aad2ec7
原文
第九条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_996f82d39fbe_9 := reached 20250101
theorem rule_996f82d39fbe_9 (d : Nat) (h : check_996f82d39fbe_9 d) (later : Nat) (le : d ≤ later) :
    check_996f82d39fbe_9 later := reached_later h le
example : ¬ check_996f82d39fbe_9 20241231 ∧ check_996f82d39fbe_9 20250101 := by
  unfold check_996f82d39fbe_9 reached
  decide

/- 《湖南省社区居家养老助餐服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018519366cda145a
原文
第六条　本规定自2023年1月1日起施行。
施行日 · 「本规定自2023年1月1日起施行。」
-/
def check_444a93d7f56a_6 := reached 20230101
theorem rule_444a93d7f56a_6 (d : Nat) (h : check_444a93d7f56a_6 d) (later : Nat) (le : d ≤ later) :
    check_444a93d7f56a_6 later := reached_later h le
example : ¬ check_444a93d7f56a_6 20221231 ∧ check_444a93d7f56a_6 20230101 := by
  unfold check_444a93d7f56a_6 reached
  decide

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文
第十九条　本规定自2026年10月1日起施行。
施行日 · 「本规定自2026年10月1日起施行。」
-/
def check_e4aae208fec7_19 := reached 20261001
theorem rule_e4aae208fec7_19 (d : Nat) (h : check_e4aae208fec7_19 d) (later : Nat) (le : d ≤ later) :
    check_e4aae208fec7_19 later := reached_later h le
example : ¬ check_e4aae208fec7_19 20260930 ∧ check_e4aae208fec7_19 20261001 := by
  unfold check_e4aae208fec7_19 reached
  decide

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文
第二十五条　违反本条例规定，有下列破坏景观、植被、地形地貌行为之一的，由风景名胜区管理机构责令停止违法行为，限期恢复原状或者采取补救措施，没收违法所得，可并处一千元以上一万元以下的罚款：
（一）损毁界碑、界桩等公共设施；
（二）损毁梯田、烧山、烧砖瓦、烧薪炭；
（三）攀折、损毁岩溶景观。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_702541819ee8_25 := inBand 100000 1000000
theorem rule_702541819ee8_25 (fen : Nat) :
    check_702541819ee8_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_702541819ee8_25 99999, check_702541819ee8_25 100000, check_702541819ee8_25 1000000, check_702541819ee8_25 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文
第四十三条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_01b09441d620_43 := reached 20211001
theorem rule_01b09441d620_43 (d : Nat) (h : check_01b09441d620_43 d) (later : Nat) (le : d ≤ later) :
    check_01b09441d620_43 later := reached_later h le
example : ¬ check_01b09441d620_43 20210930 ∧ check_01b09441d620_43 20211001 := by
  unfold check_01b09441d620_43 reached
  decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文
第二十条　有下列情形之一的，应当终止细胞和基因产品拓展性使用、拓展性临床试验：
（一）出现严重、非预期的不良反应；
（二）已开展的临床试验方案有较大调整，但未对相应拓展性使用和拓展性临床试验方案进行重新评估；
（三）最新研究显示拓展性使用和拓展性临床试验存在伦理性或者科学性问题；
（四）细胞和基因产品获得国家药品监督管理部门批准上市；
（五）细胞和基因产品注册未获得批准；
（六）其他应当终止的情形。
任一情形 · 「有下列情形之一的，应当终止细胞和基因产品拓展性使用、拓展性临床试验：」
-/
def check_872ae7fb70a9_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_872ae7fb70a9_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_872ae7fb70a9_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_872ae7fb70a9_20, and_assoc]
example : (check_872ae7fb70a9_20 false false false false false false, check_872ae7fb70a9_20 false false false false false true, check_872ae7fb70a9_20 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文
第三十九条　违反本条例第十一条第三款规定，建设单位未在新建民用建筑项目委托设计、施工、监理合同中载明绿色建筑等级、绿色建造方式、绿色建材应用比例等要求或者明示、暗示其委托的单位违反绿色建筑要求进行项目设计、施工、监理的，由县级以上人民政府住房和城乡建设主管部门责令改正，处二十万元以上五十万元以下的罚款。
违反本条例第十一条第四款规定，招标人未在招标文件中载明绿色建筑等级、绿色建造方式、绿色建材应用比例等要求的，由县级以上人民政府住房和城乡建设主管部门责令限期改正；逾期未改正的，处三万元以上五万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_373c4c22b665_39 := inBand 20000000 50000000
theorem rule_373c4c22b665_39 (fen : Nat) :
    check_373c4c22b665_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_373c4c22b665_39 19999999, check_373c4c22b665_39 20000000, check_373c4c22b665_39 50000000, check_373c4c22b665_39 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文
第五十五条　网络运营者不履行本条例第二十六条规定的数据安全保护义务的，由县级以上网信、公安等有关部门根据管理权限责令改正，给予警告，可以并处五万元以上五十万元以下罚款，对直接负责的主管人员和其他直接责任人员可以处一万元以上十万元以下罚款；拒不改正或者造成大量数据泄露等严重后果的，处五十万元以上二百万元以下罚款，并可以责令暂停相关业务、停业整顿、吊销相关业务许可证，对直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_b68416f482f4_55 := inBand 5000000 50000000
theorem rule_b68416f482f4_55 (fen : Nat) :
    check_b68416f482f4_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b68416f482f4_55 4999999, check_b68416f482f4_55 5000000, check_b68416f482f4_55 50000000, check_b68416f482f4_55 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文
第三十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_387dd6040a52_37 := reached 20250101
theorem rule_387dd6040a52_37 (d : Nat) (h : check_387dd6040a52_37 d) (later : Nat) (le : d ≤ later) :
    check_387dd6040a52_37 later := reached_later h le
example : ¬ check_387dd6040a52_37 20241231 ∧ check_387dd6040a52_37 20250101 := by
  unfold check_387dd6040a52_37 reached
  decide

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文
第十四条　县级以上人民政府卫生健康行政部门进行监督检查，发现存在职业病危害隐患的，应当责令用人单位立即消除或者限期消除。发现职业病防治相关违法行为需要给予行政处罚的，应当依法处理；没有相关行政处罚权的，应当及时移送有关具有行政处罚权的部门。接受移送的部门应当及时依法处理并在结案后十日内将处理结果书面告知移送部门。
县级以上人民政府发展改革、教育、科学技术、工业和信息化、公安、民政、财政、生态环境、住房城乡建设、交通运输、水利、退役军人事务、应急管理、林业等有关部门在履行相关职责时，发现职业病防治相关违法行为应当由卫生健康行政部门处理的，应当及时移送卫生健康行政部门依法处理。
日数余量 · 「十日内」
-/
def check_2d702b0d0b3c_14 := remaining .day 10
theorem rule_2d702b0d0b3c_14 (used : Nat) :
    (∃ r : Int, check_2d702b0d0b3c_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2d702b0d0b3c_14 .day 9, check_2d702b0d0b3c_14 .day 10, check_2d702b0d0b3c_14 .day 11, check_2d702b0d0b3c_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文
第十八条　本规定自2023年1月1日起施行。
施行日 · 「本规定自2023年1月1日起施行。」
-/
def check_2d702b0d0b3c_18 := reached 20230101
theorem rule_2d702b0d0b3c_18 (d : Nat) (h : check_2d702b0d0b3c_18 d) (later : Nat) (le : d ≤ later) :
    check_2d702b0d0b3c_18 later := reached_later h le
example : ¬ check_2d702b0d0b3c_18 20221231 ∧ check_2d702b0d0b3c_18 20230101 := by
  unfold check_2d702b0d0b3c_18 reached
  decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第二十六条　职工代表大会的决议应当在通过之日起五个工作日内，向本单位全体职工公布。
职工代表大会决议、决定的执行情况和职工代表提案的办理情况，应当向下一次职工代表大会报告。
工作日数余量 · 「五个工作日内」
-/
def check_ea90f1dccf19_26 := remaining .workday 5
theorem rule_ea90f1dccf19_26 (used : Nat) :
    (∃ r : Int, check_ea90f1dccf19_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ea90f1dccf19_26 .workday 4, check_ea90f1dccf19_26 .workday 5, check_ea90f1dccf19_26 .workday 6, check_ea90f1dccf19_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省茶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018413719d87237a
原文
第十三条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_acd13ab3f000_13 := reached 20221201
theorem rule_acd13ab3f000_13 (d : Nat) (h : check_acd13ab3f000_13 d) (later : Nat) (le : d ≤ later) :
    check_acd13ab3f000_13 later := reached_later h le
example : ¬ check_acd13ab3f000_13 20221130 ∧ check_acd13ab3f000_13 20221201 := by
  unfold check_acd13ab3f000_13 reached
  decide

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文
第二十七条　违反本条例规定，有下列行为之一的，由发展和改革、财政、市场监督行政管理部门按照各自职责，责令限期改正，对直接责任人和主管负责人处以一千元以下的罚款：
（一）收费单位不按照规定公布收费项目、标准的；
（二）收费单位不按照规定如实提供账册、收费票据等资料的。
任一情形 · 「违反本条例规定，有下列行为之一的，由发展和改革、财政、市场监督行政管理部门按照各自职责，责令限期改正，对直接责任人和主管负责人处以一千元以下的罚款：」
-/
def check_0e36a742b807_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0e36a742b807_27 (x1 x2 : Bool) :
    check_0e36a742b807_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0e36a742b807_27]
example : (check_0e36a742b807_27 false false, check_0e36a742b807_27 false true, check_0e36a742b807_27 true false) =
    (false, true, true) := by decide

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文
第二十八条　违反本条例规定，有下列行为之一的，由财政、审计行政管理部门按照财务管理法律、法规的有关规定处理：
（一）瞒报、虚报、拒报收费情况的；
（二）不按规定管理、使用、上缴收费资金的；
（三）转借、转让、涂改和擅自印制收费票据的。
任一情形 · 「违反本条例规定，有下列行为之一的，由财政、审计行政管理部门按照财务管理法律、法规的有关规定处理：」
-/
def check_0e36a742b807_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0e36a742b807_28 (x1 x2 x3 : Bool) :
    check_0e36a742b807_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0e36a742b807_28, and_assoc]
example : (check_0e36a742b807_28 false false false, check_0e36a742b807_28 false false true, check_0e36a742b807_28 true false false) =
    (false, true, true) := by decide

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文
第十八条　行政执法机关和行政执法人员不得有下列行为：
（一）超越权限、滥用职权；
（二）索贿受贿、敲诈勒索；
（三）弄虚作假、徇私枉法、庇护违法人员；
（四）故意推诿不履行法定职责；
（五）庇护本地方、本部门、本行业的不正当利益；
（六）其他损害国家利益和公共利益的行为。
禁止行为 · 「行政执法机关和行政执法人员不得有下列行为：」
-/
def check_012111d661a3_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_012111d661a3_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_012111d661a3_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_012111d661a3_18, and_assoc]
example : (check_012111d661a3_18 false false false false false false, check_012111d661a3_18 false false false false false true, check_012111d661a3_18 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文
第九条　对规范性文件进行审查，发现存在合法性问题，有下列情形之一的，应当提出意见：
（一）超越法定权限；
（二）与法律、法规以及上级或者本级人民代表大会及其常务委员会的决议、决定等相抵触；
（三）违法减损公民、法人和其他组织权利或者增加其义务，违法增加国家机关权力或者减少其法定职责；
（四）与法律、法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律、法规规定；
（五）违反授权规定；
（六）违反法定程序；
（七）其他违反法律、法规规定的情形。
任一情形 · 「对规范性文件进行审查，发现存在合法性问题，有下列情形之一的，应当提出意见：」
-/
def check_2c926628545b_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2c926628545b_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2c926628545b_9 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2c926628545b_9, and_assoc]
example : (check_2c926628545b_9 false false false false false false false, check_2c926628545b_9 false false false false false false true, check_2c926628545b_9 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文
第十条　对规范性文件进行审查，发现存在明显不适当问题，有下列情形之一的，应当提出意见：
（一）明显违背社会主义核心价值观和公序良俗；
（二）对公民、法人和其他组织的权利与义务的规定明显不合理，或者采取的措施与其目的明显不匹配；
（三）因现实情况发生重大变化而不宜继续施行；
（四）同一效力层级的规范性文件对同一事项的规定不一致，严重影响规范性文件适用；
（五）其他明显不适当的情形。
任一情形 · 「对规范性文件进行审查，发现存在明显不适当问题，有下列情形之一的，应当提出意见：」
-/
def check_2c926628545b_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2c926628545b_10 (x1 x2 x3 x4 x5 : Bool) :
    check_2c926628545b_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2c926628545b_10, and_assoc]
example : (check_2c926628545b_10 false false false false false, check_2c926628545b_10 false false false false true, check_2c926628545b_10 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文
第十三条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的规范性文件已经修改、废止或者失效；
（二）与制定机关进行沟通，制定机关对建议审查的规范性文件明确表示同意修改或者废止；
（三）对建议审查的规范性文件的同一规定进行过审查，已有审查结论；
（四）建议审查的理由不明确或者明显不成立；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知提出审查建议的国家机关或者社会团体、企业事业组织以及公民，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_2c926628545b_13 := remaining .day 10
theorem rule_2c926628545b_13 (used : Nat) :
    (∃ r : Int, check_2c926628545b_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2c926628545b_13 .day 9, check_2c926628545b_13 .day 10, check_2c926628545b_13 .day 11, check_2c926628545b_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文
第十八条　县级以上人大专门委员会、常委会工作机构、办事机构一般应当自收到规范性文件或者审查要求、审查建议之日起九十日内审查完毕。
对规范性文件进行审查时，应当充分发扬民主，加强调查研究，通过座谈会、论证会、听证会、走访调研等方式，听取国家机关、社会组织、企业事业单位、专家学者、人大代表、基层立法联系点以及利益相关方的意见。必要时，可以委托高等学校、科研机构等对有关规范性文件进行研究，为备案审查工作提供参考意见和建议。
对规范性文件进行审查时，可以要求制定机关说明情况、提交补充材料或者派员列席会议、回答询问。
日数余量 · 「自收到规范性文件或者审查要求、审查建议之日起九十日内」
-/
def check_2c926628545b_18 := remaining .day 90
theorem rule_2c926628545b_18 (used : Nat) :
    (∃ r : Int, check_2c926628545b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_2c926628545b_18 .day 89, check_2c926628545b_18 .day 90, check_2c926628545b_18 .day 91, check_2c926628545b_18 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文
第三十一条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_59148009aa74_31 := reached 20210101
theorem rule_59148009aa74_31 (d : Nat) (h : check_59148009aa74_31 d) (later : Nat) (le : d ≤ later) :
    check_59148009aa74_31 later := reached_later h le
example : ¬ check_59148009aa74_31 20201231 ∧ check_59148009aa74_31 20210101 := by
  unfold check_59148009aa74_31 reached
  decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第二十八条　通信业务经营者在通信服务中，不得有下列行为：
（一）未征得通信用户同意，为其开通约定以外的通信服务项目；
（二）无正当理由拒绝、拖延或者中止提供通信服务；
（三）不履行公开作出的承诺或者作虚假宣传；
（四）擅自增加收费项目、提高与通信用户约定的资费标准或者擅自改变与通信用户约定的计费方式、收费方法，伪造、篡改通信用户的计费数据及其他与计费有关的记录；
（五）捏造、散布虚假事实损害其他通信业务经营者的合法权益或者贬低、诋毁其他通信业务经营者的企业形象、商业信誉、业务品牌，恶意对其他通信业务经营者的服务或者产品实施不兼容行为，欺骗、误导或者强迫用户不使用其他通信业务经营者依法提供的服务；
（六）其他损害通信用户或者其他通信业务经营者合法权益的行为。
禁止行为 · 「通信业务经营者在通信服务中，不得有下列行为：」
-/
def check_7fc5fe70fe96_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7fc5fe70fe96_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7fc5fe70fe96_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7fc5fe70fe96_28, and_assoc]
example : (check_7fc5fe70fe96_28 false false false false false false, check_7fc5fe70fe96_28 false false false false false true, check_7fc5fe70fe96_28 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第四十二条　禁止下列危害通信设施安全的行为：
（一）侵占、盗窃、破坏、毁损通信设施；
（二）在国家规定的通信设施安全保护范围内挖砂、取土、堆土；
（三）在埋有通信光缆、电缆、通信管道的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣；
（四）在通信设施上附挂管线、物件，栓系牲畜或者攀爬通信杆塔；
（五）涂改、移动、拆除或者毁损通信设施保护标志；
（六）其他危害通信设施安全的行为。
禁止行为 · 「禁止下列危害通信设施安全的行为：」
-/
def check_7fc5fe70fe96_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7fc5fe70fe96_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7fc5fe70fe96_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7fc5fe70fe96_42, and_assoc]
example : (check_7fc5fe70fe96_42 false false false false false false, check_7fc5fe70fe96_42 false false false false false true, check_7fc5fe70fe96_42 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第四十九条　违反本条例第九条规定，建筑物的建设单位、所有人、管理人或者使用人未为通信业务经营者提供平等接入和使用配套通信设施条件的，由省通信管理机构责令改正，拒不改正的，处一万元以上五万元以下罚款；通信业务经营者与建设单位、所有人、管理人或者使用人签订排他性协议**，**阻碍其他通信业务经营者接入和使用配套通信设施的，由省通信管理机构责令改正，拒不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7fc5fe70fe96_49 := inBand 1000000 5000000
theorem rule_7fc5fe70fe96_49 (fen : Nat) :
    check_7fc5fe70fe96_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7fc5fe70fe96_49 999999, check_7fc5fe70fe96_49 1000000, check_7fc5fe70fe96_49 5000000, check_7fc5fe70fe96_49 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第五十条　违反本条例第十七条规定，通信业务经营者为不提供真实身份信息的用户提供通信服务的，或发现用户使用假冒、伪造、变造的证件仍然为其办理登记手续的，由省通信管理机构责令改正；拒不改正或者情节严重的，处五万元以上二十万元以下罚款，情节特别严重的，处二十万元以上五十万元以下罚款，并可以由有关主管部门责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证或者吊销营业执照，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7fc5fe70fe96_50 := inBand 5000000 20000000
theorem rule_7fc5fe70fe96_50 (fen : Nat) :
    check_7fc5fe70fe96_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7fc5fe70fe96_50 4999999, check_7fc5fe70fe96_50 5000000, check_7fc5fe70fe96_50 20000000, check_7fc5fe70fe96_50 20000001) =
    (false, true, true, false) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第五十一条　违反本条例第二十五条规定，未与通信用户约定向其发送商业性电子信息的，由省通信管理机构责令改正，予以警告，可以并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7fc5fe70fe96_51 := inBand 1000000 3000000
theorem rule_7fc5fe70fe96_51 (fen : Nat) :
    check_7fc5fe70fe96_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7fc5fe70fe96_51 999999, check_7fc5fe70fe96_51 1000000, check_7fc5fe70fe96_51 3000000, check_7fc5fe70fe96_51 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第五十二条　违反本条例第二十八条第一至第三项规定，通信业务经营者在通信服务中损害通信用户权益的，由省通信管理机构责令改正、赔礼道歉、赔偿损失；拒不改正的，予以警告，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7fc5fe70fe96_52 := inBand 1000000 10000000
theorem rule_7fc5fe70fe96_52 (fen : Nat) :
    check_7fc5fe70fe96_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7fc5fe70fe96_52 999999, check_7fc5fe70fe96_52 1000000, check_7fc5fe70fe96_52 10000000, check_7fc5fe70fe96_52 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第五十三条　违反本条例第三十三条规定，窃取或者以其他非法方式获取、非法出售或者非法向他人提供用户个人信息，尚不构成犯罪的，由公安机关没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，处一万元以上十万元以下罚款。
违反本条例第三十四条规定，通信业务经营者违反法律、行政法规的规定和双方的约定收集、使用用户个人信息或者泄露、篡改、毁损其收集的用户个人信息的，由省通信管理机构责令改正，可以根据情节单处或者并处警告、没收违法所得，处违法所得一倍以上五倍以下罚款；没有违法所得的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7fc5fe70fe96_53 := inBand 1000000 10000000
theorem rule_7fc5fe70fe96_53 (fen : Nat) :
    check_7fc5fe70fe96_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7fc5fe70fe96_53 999999, check_7fc5fe70fe96_53 1000000, check_7fc5fe70fe96_53 10000000, check_7fc5fe70fe96_53 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第五十五条　违反本条例第四十三条规定，阻碍通信设施建设的，由公安机关按照相关规定责令改正，依法处理；擅自改动、迁移他人通信设施的，由省通信管理机构责令改正，并处一万元以上三万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7fc5fe70fe96_55 := inBand 1000000 3000000
theorem rule_7fc5fe70fe96_55 (fen : Nat) :
    check_7fc5fe70fe96_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7fc5fe70fe96_55 999999, check_7fc5fe70fe96_55 1000000, check_7fc5fe70fe96_55 3000000, check_7fc5fe70fe96_55 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文
第十五条　道路运输经营者应当自取得全部经营许可证件后一百八十日内，按照承诺的要求投入营运；无正当理由逾期不投入营运或者营运后连续停运一百八十日以上的，视为自动终止经营，交通运输主管部门应当依法收回车辆经营权或者注销道路运输经营许可。国家对公共汽车客运、危险货物运输等另有规定的，从其规定。
班车客运经营者暂停或者终止班线经营的，应当向交通运输主管部门报告，并于暂停或者终止班线经营七日前在班线线路各站发布公告。
日数余量 · 「一百八十日内」
-/
def check_64b038802951_15 := remaining .day 180
theorem rule_64b038802951_15 (used : Nat) :
    (∃ r : Int, check_64b038802951_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (check_64b038802951_15 .day 179, check_64b038802951_15 .day 180, check_64b038802951_15 .day 181, check_64b038802951_15 .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文
第三十二条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_64b038802951_32 := reached 20241101
theorem rule_64b038802951_32 (d : Nat) (h : check_64b038802951_32 d) (later : Nat) (le : d ≤ later) :
    check_64b038802951_32 later := reached_later h le
example : ¬ check_64b038802951_32 20241031 ∧ check_64b038802951_32 20241101 := by
  unfold check_64b038802951_32 reached
  decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第十八条　邮政企业设置邮政营业场所，应当事先书面告知邮政管理部门。
邮政企业撤销提供邮政普遍服务的邮政营业场所、停止办理或者限制办理邮政普遍服务业务，应当向邮政管理部门提出书面申请。邮政管理部门在受理申请之日起二十日内作出批准或者不予批准的决定，并在作出批准决定后十日内向社会公告。
因不可抗力或者其他特殊原因暂时停止办理或者限制办理邮政普遍服务业务的，邮政企业应当及时公告，采取相应的补救措施，并向邮政管理部门报告。暂时停止办理或者限制办理邮政普遍服务业务的时间不得超过六个月。
日数余量 · 「二十日内」
-/
def check_02f218506635_18 := remaining .day 20
theorem rule_02f218506635_18 (used : Nat) :
    (∃ r : Int, check_02f218506635_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_02f218506635_18 .day 19, check_02f218506635_18 .day 20, check_02f218506635_18 .day 21, check_02f218506635_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第十九条　用户交寄信件时，应当使用符合国家标准的信封，并正确填写收件人姓名、地址和邮政编码。
邮政企业对用户交寄的信件，应当及时、安全、准确投递。对本省同一城市城区内互寄的信件，应当在二日内完成寄递；对设区的市、自治州人民政府所在地城市之间互寄的信件，应当在三日内完成寄递；对县之间城区互寄的信件，应当在五日内完成寄递；对县之间农村互寄的信件，应当在七日内完成寄递；对经邮政管理部门认定的交通不便的边远地区之间互寄的信件，应当在十二日内完成寄递。按不超过上述时限送达的比例不得低于百分之九十五的规定，邮政管理部门应当每六个月组织一次测评。
邮政企业对用户交寄的其他邮件，应当按照国家和本省规定的时限和规范寄递。
日数余量 · 「三日内」
-/
def check_02f218506635_19 := remaining .day 3
theorem rule_02f218506635_19 (used : Nat) :
    (∃ r : Int, check_02f218506635_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_02f218506635_19 .day 2, check_02f218506635_19 .day 3, check_02f218506635_19 .day 4, check_02f218506635_19 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第二十五条　邮政企业及其从业人员不得有下列行为：
（一）
违反国家规定，不执行收寄验视制度、收寄禁止寄递或者限制寄递的物品；
（二） 泄露国家机密；
（三）
擅自变更邮政普遍服务收费标准或者增加收费项目，强迫、误导用户使用高资费邮政业务；
（四） 无故拒绝、拖延、中断邮政业务；
（五） 违法向他人提供用户使用邮政服务的信息；
（六）
出租、出借带有邮政专用标志的车辆或者利用带有邮政专用标志的车辆从事邮件运递以外的活动；
（七） 冒领、扣压用户汇款或者强迫用户将汇款转为储蓄；
（八） 强行搭售邮品及其他商品或者强迫订阅报刊杂志等；
（九） 限定用户对信件、印刷品和包裹等邮件的资费支付方式；
（十） 转让、出租、出借邮政专用用品；
（十一） 法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_02f218506635_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_02f218506635_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_02f218506635_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_02f218506635_25, and_assoc]
example : (check_02f218506635_25 false false false false false false false false false false false, check_02f218506635_25 false false false false false false false false false false true, check_02f218506635_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第四十七条　邮政企业提供邮政普遍服务不符合本条例第十六条规定的，由邮政管理部门责令限期改正；逾期不改正的，可以处五百元以上三千元以下的罚款。
邮政企业提供邮政普遍服务不符合本条例第十九条第二款规定、对用户合法利益造成损害、经测评不符合普遍服务标准的，由邮政管理部门发出限期整改书；逾期不改正的，处二千元以上五千元以下的罚款。
邮政企业提供邮政普遍服务不符合本条例第二十一条、第二十二条、第二十五条第（三）、（四）、（七）、（八）、（九）项规定的，由邮政管理部门责令改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款；对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_02f218506635_47 := inBand 50000 300000
theorem rule_02f218506635_47 (fen : Nat) :
    check_02f218506635_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_02f218506635_47 49999, check_02f218506635_47 50000, check_02f218506635_47 300000, check_02f218506635_47 300001) =
    (false, true, true, false) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第四十八条　邮政企业违反本条例第十八条第二款、第二十五条第（六）项规定的，由邮政管理部门责令改正，有违法所得的，没收违法所得，可以处五千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款；对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_02f218506635_48 := inBand 500000 2000000
theorem rule_02f218506635_48 (fen : Nat) :
    check_02f218506635_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_02f218506635_48 499999, check_02f218506635_48 500000, check_02f218506635_48 2000000, check_02f218506635_48 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第五十条　快递企业违反本条例第三十一条、第三十四条第（四）项规定的，由邮政管理部门责令改正，可以处五百元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款，并可以责令停业整顿。
罚款区间 · 「五百元以上一万元以下的罚款」
-/
def check_02f218506635_50 := inBand 50000 1000000
theorem rule_02f218506635_50 (fen : Nat) :
    check_02f218506635_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_02f218506635_50 49999, check_02f218506635_50 50000, check_02f218506635_50 1000000, check_02f218506635_50 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省重污染天气防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391f58935b58
原文
第十条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_e31c24a35baf_10 := reached 20240101
theorem rule_e31c24a35baf_10 (d : Nat) (h : check_e31c24a35baf_10 d) (later : Nat) (le : d ≤ later) :
    check_e31c24a35baf_10 later := reached_later h le
example : ¬ check_e31c24a35baf_10 20231231 ∧ check_e31c24a35baf_10 20240101 := by
  unfold check_e31c24a35baf_10 reached
  decide

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文
第三十二条　违反本条例第十九条第二款规定，在铁路电力线路（包括电气化线路供电接触网设备）导线两侧各五百米范围内升放风筝、气球、孔明灯等低空飘浮物体的，由公安机关责令改正，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ae299a7a036a_32 := inBand 1000000 5000000
theorem rule_ae299a7a036a_32 (fen : Nat) :
    check_ae299a7a036a_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ae299a7a036a_32 999999, check_ae299a7a036a_32 1000000, check_ae299a7a036a_32 5000000, check_ae299a7a036a_32 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文
第三十一条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_92f6502760a3_31 := reached 20200701
theorem rule_92f6502760a3_31 (d : Nat) (h : check_92f6502760a3_31 d) (later : Nat) (le : d ≤ later) :
    check_92f6502760a3_31 later := reached_later h le
example : ¬ check_92f6502760a3_31 20200630 ∧ check_92f6502760a3_31 20200701 := by
  unfold check_92f6502760a3_31 reached
  decide

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文
第二十四条　有下列情形之一的，由政府及其有关部门或者监察机关责令改正，对负有责任的领导人员和直接责任人员给予相应的处分：
（一）违反绿心规划审批建设项目的；
（二）违反本条例规定的权限审批建设项目的；
（三）违反本条例规定，不符合行政许可条件准予行政许可的；
（四）侵占、截留、挪用绿心保护、民生保障、乡村振兴以及生态保护补偿等方面资金的；
（五）对违反本条例的行为不及时查处或者查处不力的；
（六）其他不履行本条例规定的绿心保护职责的。
任一情形 · 「有下列情形之一的，由政府及其有关部门或者监察机关责令改正，对负有责任的领导人员和直接责任人员给予相应的处分：」
-/
def check_a82c2c0dc2e1_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a82c2c0dc2e1_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a82c2c0dc2e1_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a82c2c0dc2e1_24, and_assoc]
example : (check_a82c2c0dc2e1_24 false false false false false false, check_a82c2c0dc2e1_24 false false false false false true, check_a82c2c0dc2e1_24 true false false false false false) =
    (false, true, true) := by decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文
第二十三条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构等责令改正，没收违法所得，处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。具有第（一）项行为的，省气象主管机构等应当同时撤销行政许可决定：
（一）以欺骗、贿赂等不正当手段取得雷电防护装置检测资质的；
涂改、倒卖、出租、出借雷电防护装置检测资质证书，或者以其他形式非法转让雷电防护装置检测资质证书的；
应当安装雷电防护装置拒不安装的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_b42ffe59787e_23 := inBand 300000 1000000
theorem rule_b42ffe59787e_23 (fen : Nat) :
    check_b42ffe59787e_23 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_b42ffe59787e_23 299999, check_b42ffe59787e_23 300000, check_b42ffe59787e_23 1000000, check_b42ffe59787e_23 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文
第三十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府财政部门或者有关部门责令改正，有违法资金的追缴违法资金，对直接负责的主管人员和其他直接责任人员由有权机关依法给予处分：
（一）开设非税收入过渡性账户；
（二）违法当场收缴现款；
（三）拖延、滞压、截留应当上解或者下拨的非税收入。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府财政部门或者有关部门责令改正，有违法资金的追缴违法资金，对直接负责的主管人员和其他直接责任人员由有权机关依法给予处分：」
-/
def check_a3755dbfc8d0_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a3755dbfc8d0_35 (x1 x2 x3 : Bool) :
    check_a3755dbfc8d0_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a3755dbfc8d0_35, and_assoc]
example : (check_a3755dbfc8d0_35 false false false, check_a3755dbfc8d0_35 false false true, check_a3755dbfc8d0_35 true false false) =
    (false, true, true) := by decide

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文
第三十九条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_a3755dbfc8d0_39 := reached 20251101
theorem rule_a3755dbfc8d0_39 (d : Nat) (h : check_a3755dbfc8d0_39 d) (later : Nat) (le : d ≤ later) :
    check_a3755dbfc8d0_39 later := reached_later h le
example : ¬ check_a3755dbfc8d0_39 20251031 ∧ check_a3755dbfc8d0_39 20251101 := by
  unfold check_a3755dbfc8d0_39 reached
  decide

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文
第十四条　在韶山风景名胜区内，禁止下列行为：
（一）开山、采石、开矿、烧山、开荒、修坟立碑等破坏景观植被、地形地貌的活动；
（二）改变或者毁损文物古迹等人文景观及公共设施；
（三）向水体倾倒垃圾等废弃物、排放污水或者经营水上餐饮等破坏水环境的行为；
（四）随地堆放、倾倒生产、生活垃圾；
（五）烧薪炭、砖瓦；
（六）砍伐或者擅自移植古树名木、珍稀植物，猎捕野生动物；
（七）炸鱼、毒鱼、电鱼；
（八）在禁火区内吸烟、生火、烧香点烛、燃放烟花爆竹和带有明火的空中飘移物；
（九）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（十）在建（构）筑物、岩石、竹木等景物或者设施上刻划、题字、涂污。
禁止行为 · 「在韶山风景名胜区内，禁止下列行为：」
-/
def check_0810c7e216df_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0810c7e216df_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0810c7e216df_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0810c7e216df_14, and_assoc]
example : (check_0810c7e216df_14 false false false false false false false false false false, check_0810c7e216df_14 false false false false false false false false false true, check_0810c7e216df_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文
第十五条　在韶山风景名胜区一级保护区内，除本条例第十四条规定禁止的行为外，还禁止下列行为：
（一）挖砂取土、采伐树木；
（二）焚烧秸杆、垃圾；
（三）采集野生药材、幼苗、种子等；
（四）设置、张贴商业广告，擅自悬挂招牌。
禁止行为 · 「在韶山风景名胜区一级保护区内，除本条例第十四条规定禁止的行为外，还禁止下列行为：」
-/
def check_0810c7e216df_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0810c7e216df_15 (x1 x2 x3 x4 : Bool) :
    check_0810c7e216df_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0810c7e216df_15, and_assoc]
example : (check_0810c7e216df_15 false false false false, check_0810c7e216df_15 false false false true, check_0810c7e216df_15 true false false false) =
    (false, true, true) := by decide

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文
第三十七条　违反本条例规定，有下列行为之一的，由韶山市人民政府责令停止违法行为，并处一千元以上一万元以下的罚款：
（一）在韶山风景名胜区一级保护区内焚烧秸杆、垃圾，挖砂取土、采伐树木，擅自悬挂招牌，采集野生药材、幼苗、种子等；
（二）在韶山风景名胜区内烧薪炭、砖瓦，炸鱼、毒鱼、电鱼，随地堆放、倾倒生产、生活垃圾。
任一情形 · 「违反本条例规定，有下列行为之一的，由韶山市人民政府责令停止违法行为，并处一千元以上一万元以下的罚款：」
-/
def check_0810c7e216df_37 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0810c7e216df_37 (x1 x2 : Bool) :
    check_0810c7e216df_37 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0810c7e216df_37]
example : (check_0810c7e216df_37 false false, check_0810c7e216df_37 false true, check_0810c7e216df_37 true false) =
    (false, true, true) := by decide

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文
第三十八条　违反本条例规定，在韶山风景名胜区一级保护区内设置、张贴商业广告的，由韶山市人民政府责令停止违法行为，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0810c7e216df_38 := inBand 5000000 10000000
theorem rule_0810c7e216df_38 (fen : Nat) :
    check_0810c7e216df_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0810c7e216df_38 4999999, check_0810c7e216df_38 5000000, check_0810c7e216df_38 10000000, check_0810c7e216df_38 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文
第四十二条　县级以上人民政府及其相关部门违反本条例规定，有下列情形之一的，由有关职权机关依法作出处理：
（一）违反本级人民代表大会及其常务委员会关于预算、决算、预算调整的决议、决定的；
（二）未依法编制和提交预决算草案的；
（三）未按照规定对本级人民代表大会常务委员会就预算执行、预算调整、审计工作报告、审计查出突出问题整改情况报告提出的审议意见进行处理的；
（四）未按照规定对预算联网监督中发现的问题进行整改的；
（五）其他违反预算审查监督规定的行为。
任一情形 · 「县级以上人民政府及其相关部门违反本条例规定，有下列情形之一的，由有关职权机关依法作出处理：」
-/
def check_7f6c61f49d03_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7f6c61f49d03_42 (x1 x2 x3 x4 x5 : Bool) :
    check_7f6c61f49d03_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7f6c61f49d03_42, and_assoc]
example : (check_7f6c61f49d03_42 false false false false false, check_7f6c61f49d03_42 false false false false true, check_7f6c61f49d03_42 true false false false false) =
    (false, true, true) := by decide

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文
第十一条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_e4035c4df3bb_11 := reached 20240701
theorem rule_e4035c4df3bb_11 (d : Nat) (h : check_e4035c4df3bb_11 d) (later : Nat) (le : d ≤ later) :
    check_e4035c4df3bb_11 later := reached_later h le
example : ¬ check_e4035c4df3bb_11 20240630 ∧ check_e4035c4df3bb_11 20240701 := by
  unfold check_e4035c4df3bb_11 reached
  decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第七条　设立小作坊应当具备下列条件：
（一）具有与生产经营规模、食品品种相适应的固定场所，并与有毒、有害场所以及其他污染源保持规定距离；
（二）具有与生产经营食品品种、数量相适应，并符合食品安全要求的生产设备设施和卫生防护措施；
（三）具有合理的设备布局和工艺流程，食品原料处理和食品加工、包装、存放等区域分开设置；
（四）试制的食品检验合格；
（五）具有保证食品安全的人员和管理制度。
全部条件 · 「设立小作坊应当具备下列条件：」
-/
def check_8f5076f2d086_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8f5076f2d086_7 (x1 x2 x3 x4 x5 : Bool) :
    check_8f5076f2d086_7 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8f5076f2d086_7, and_assoc]
example : (check_8f5076f2d086_7 true true true true true, check_8f5076f2d086_7 true true true true false, check_8f5076f2d086_7 false true true true true) =
    (true, false, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第九条　县级人民政府市场监督管理部门应当自受理申请之日起十个工作日内作出是否准予许可的决定。需要对申请材料的实质内容进行核实的，应当进行现场核查。对符合条件的，应当依法作出准予许可的书面决定；对不符合条件的，作出不予许可的书面决定并说明理由。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_8f5076f2d086_9 := remaining .workday 10
theorem rule_8f5076f2d086_9 (used : Nat) :
    (∃ r : Int, check_8f5076f2d086_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_8f5076f2d086_9 .workday 9, check_8f5076f2d086_9 .workday 10, check_8f5076f2d086_9 .workday 11, check_8f5076f2d086_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第十条　食品生产加工小作坊许可证有效期为五年，有效期届满需要延续的，应当在届满三十日前向原发证机关提出申请。发证机关应当在有效期届满前作出是否准予延续的决定；逾期未作出决定的，视为准予延续。
食品生产加工小作坊许可证载明事项发生变更，或者现有设备布局和工艺流程、主要生产设备设施发生变化的，应当自变更之日起十五日内向原发证机关提出变更申请。
小作坊不再从事食品生产的，应当在二十五日内向原发证机关申请办理注销许可手续；生产经营场所迁址的，应当申请注销原许可证，并重新办理许可证。
小作坊因季节性等原因停产半年以上的，恢复生产时应当向属地市场监督管理部门报告。
日数余量 · 「自变更之日起十五日内」
-/
def check_8f5076f2d086_10 := remaining .day 15
theorem rule_8f5076f2d086_10 (used : Nat) :
    (∃ r : Int, check_8f5076f2d086_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8f5076f2d086_10 .day 14, check_8f5076f2d086_10 .day 15, check_8f5076f2d086_10 .day 16, check_8f5076f2d086_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第十二条　禁止小作坊从事下列行为：
（一）使用非食品原料生产制作食品，或者在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，或者使用回收食品作为原料生产制作食品，或者经营前述食品；
（二）生产经营致病性微生物，农药残留、兽药残留、生物毒素、重金属等污染物质以及其他危害人体健康的物质含量超过食品安全标准限量的食品、食品添加剂；
（三）使用超过保质期的食品原料、食品添加剂生产制作食品或者超范围、超限量使用食品添加剂生产制作食品，或者经营前述食品；
（四）生产经营腐败变质、油脂酸败、霉变生虫、污秽不洁、混有异物、掺假掺杂或者感官性状异常的食品、食品添加剂；
（五）经营病死、毒死或者死因不明的禽、畜、兽、水产动物肉类，或者生产经营其制品；
（六）经营未按照规定进行检疫或者检疫不合格的肉类，或者生产经营未经检验或者检验不合格的肉类制品；
（七）生产经营被包装材料、容器、运输工具等污染的食品、食品添加剂；
（八）生产经营标注虚假生产日期、保质期或者经营超过保质期的食品、食品添加剂；
（九）生产经营无标签的预包装食品、食品添加剂或者标签标识、说明书不符合本条例规定的食品、食品添加剂；
（十）生产经营国家为防病等特殊需要明令禁止生产经营的食品；
（十一）违反国家规定在食品中添加药品，或者经营前述食品；
（十二）生产经营其他不符合法律法规规章或者食品安全标准的食品、食品添加剂。
禁止行为 · 「禁止小作坊从事下列行为：」
-/
def check_8f5076f2d086_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_8f5076f2d086_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_8f5076f2d086_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_8f5076f2d086_12, and_assoc]
example : (check_8f5076f2d086_12 false false false false false false false false false false false false, check_8f5076f2d086_12 false false false false false false false false false false false true, check_8f5076f2d086_12 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第十六条　设立小餐饮应当具备下列条件：
（一）具有与经营的食品品种、数量相适应的固定场所，并与有毒、有害场所和其他污染源保持规定距离；
（二）配备与经营食品品种、数量相适应并符合食品安全要求的设备设施和卫生防护措施；
（三）场所布局合理，能有效防止食品存放、操作产生交叉污染；
（四）从事接触直接入口食品工作的从业人员具备有效健康证明；
（五）有保证食品安全的人员和管理制度。
全部条件 · 「设立小餐饮应当具备下列条件：」
-/
def check_8f5076f2d086_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8f5076f2d086_16 (x1 x2 x3 x4 x5 : Bool) :
    check_8f5076f2d086_16 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8f5076f2d086_16, and_assoc]
example : (check_8f5076f2d086_16 true true true true true, check_8f5076f2d086_16 true true true true false, check_8f5076f2d086_16 false true true true true) =
    (true, false, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第二十四条　食品摊贩应当向乡镇人民政府或者街道办事处申请办理食品摊贩登记证。登记内容包括经营者的姓名、身份证号、住址、经营范围、经营区域等信息。乡镇人民政府或者街道办事处应当自登记之日起七日内将登记信息书面告知县级人民政府市场监督管理部门和城市管理部门。办理食品摊贩登记证不得收取任何费用。
日数余量 · 「自登记之日起七日内」
-/
def check_8f5076f2d086_24 := remaining .day 7
theorem rule_8f5076f2d086_24 (used : Nat) :
    (∃ r : Int, check_8f5076f2d086_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8f5076f2d086_24 .day 6, check_8f5076f2d086_24 .day 7, check_8f5076f2d086_24 .day 8, check_8f5076f2d086_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第三十四条　小作坊、小餐饮违反本条例规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处三百元以上三千元以下罚款；情节严重的，没收违法生产经营的食品，责令停产停业，直至吊销许可证：
（一）违反本条例第十条第二款、第十八条规定，未按照规定办理许可证变更或者未履行报告义务；
（二）违反本条例第十一条第二款、第十九条第二款规定；
（三）违反本条例第十二条第九项规定；
（四）违反本条例第十五条、第二十二条规定。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_8f5076f2d086_34 := inBand 30000 300000
theorem rule_8f5076f2d086_34 (fen : Nat) :
    check_8f5076f2d086_34 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_8f5076f2d086_34 29999, check_8f5076f2d086_34 30000, check_8f5076f2d086_34 300000, check_8f5076f2d086_34 300001) =
    (false, true, true, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第三十五条　已取得许可的小作坊、小餐饮不符合本条例第七条、第十六条规定的设立条件，继续从事食品生产加工或者经营的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8f5076f2d086_35 := inBand 100000 1000000
theorem rule_8f5076f2d086_35 (fen : Nat) :
    check_8f5076f2d086_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8f5076f2d086_35 99999, check_8f5076f2d086_35 100000, check_8f5076f2d086_35 1000000, check_8f5076f2d086_35 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第三十六条　小作坊违反本条例第十二条第一项至第六项、第八项、第十项至第十二项、第十三条第一款规定的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得和违法生产经营的食品、食品添加剂，可以没收用于违法生产经营的工具、设备、原料等物品，并处货值金额五倍以上十倍以下罚款；情节严重的，吊销许可证。
小餐饮违反本条例第十二条第一项至第六项、第八项、第十项至第十二项、第二十条第二款规定的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得和违法生产经营的食品、食品添加剂，可以没收用于违法生产经营的工具、设备、原料等物品，并处三千元以上二万元以下罚款；情节严重的，吊销许可证。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_8f5076f2d086_36 := inBand 300000 2000000
theorem rule_8f5076f2d086_36 (fen : Nat) :
    check_8f5076f2d086_36 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_8f5076f2d086_36 299999, check_8f5076f2d086_36 300000, check_8f5076f2d086_36 2000000, check_8f5076f2d086_36 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第三十七条　明知小作坊、小餐饮违反本条例第八条、第十二条第一项、第五项、第六项、第十项、第十一项、第十七条规定，仍为其提供生产经营场所或者其他条件的，由县级以上人民政府市场监督管理部门责令停止违法行为，没收违法所得，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8f5076f2d086_37 := inBand 100000 1000000
theorem rule_8f5076f2d086_37 (fen : Nat) :
    check_8f5076f2d086_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8f5076f2d086_37 99999, check_8f5076f2d086_37 100000, check_8f5076f2d086_37 1000000, check_8f5076f2d086_37 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第三十八条　食品摊贩违反本条例第二十三条第一款规定，未在规定区域和时段经营的，由城市管理部门按照城市管理相关规定给予处罚。
食品摊贩违反本条例第二十五条第二款、第二十七条规定的，由乡镇人民政府或者街道办事处责令改正；拒不改正的，处一百元以上五百元以下罚款。
食品摊贩违反本条例第二十六条规定的，由乡镇人民政府或者街道办事处责令改正；拒不改正的，没收违法所得和违法经营的食品，可以没收用于违法经营的工具、设备、原料等物品，处三百元以上三千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_8f5076f2d086_38 := inBand 10000 50000
theorem rule_8f5076f2d086_38 (fen : Nat) :
    check_8f5076f2d086_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8f5076f2d086_38 9999, check_8f5076f2d086_38 10000, check_8f5076f2d086_38 50000, check_8f5076f2d086_38 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
