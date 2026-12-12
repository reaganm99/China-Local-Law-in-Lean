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

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第二十六条　请求管理专利工作的部门处理专利侵权纠纷的，应当符合下列条件：
（一）请求人与专利侵权纠纷有利害关系；
（二）有明确的被请求人和具体的请求事项、事实；
（三）当事人未向人民法院提起诉讼；
（四）属于管理专利工作的部门受案和管辖范围。
全部条件 · 「请求管理专利工作的部门处理专利侵权纠纷的，应当符合下列条件：」
-/
def check_f5980266d9bc_26 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_f5980266d9bc_26 (x1 x2 x3 x4 : Bool) :
    check_f5980266d9bc_26 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_f5980266d9bc_26, and_assoc]
example : (check_f5980266d9bc_26 true true true true, check_f5980266d9bc_26 true true true false, check_f5980266d9bc_26 false true true true) =
    (true, false, false) := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第三十二条　管理专利工作的部门处理专利侵权纠纷以及假冒专利案件，可以行使下列职权：
（一）询问当事人、利害关系人和证人；
（二）进行现场勘验；
（三）查阅或者复制与案件有关的书证和视听资料；
（四）抽样取证；
（五）法律、行政法规规定的其他职权。
在证据可能灭失或者以后难以取得的情况下，经管理专利工作的部门负责人批准，可以先行登记保存，并应当在七日内及时作出处理决定。
日数余量 · 「七日内」
-/
def check_f5980266d9bc_32 := remaining .day 7
theorem rule_f5980266d9bc_32 (used : Nat) :
    (∃ r : Int, check_f5980266d9bc_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f5980266d9bc_32 .day 6, check_f5980266d9bc_32 .day 7, check_f5980266d9bc_32 .day 8, check_f5980266d9bc_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第四十三条　违反本条例第二十三条第一款规定，假冒专利的，除依法承担民事责任外，由县级以上人民政府管理专利工作的部门责令改正并予公告，没收违法所得，可以并处违法所得一倍以上四倍以下罚款。没有违法所得的，可以处五千元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f5980266d9bc_43 := inBand 500000 5000000
theorem rule_f5980266d9bc_43 (fen : Nat) :
    check_f5980266d9bc_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f5980266d9bc_43 499999, check_f5980266d9bc_43 500000, check_f5980266d9bc_43 5000000, check_f5980266d9bc_43 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第四十四条　违反本条例第二十三条第二款规定，明知其他单位和个人假冒专利，而为其提供资金、场所、生产设备、运输、销售、广告、印刷等生产经营的便利条件的，由县级以上人民政府管理专利工作的部门责令改正；有违法所得的，没收违法所得，可以处违法所得一倍以上两倍以下罚款；没有违法所得的，可以处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f5980266d9bc_44 := inBand 500000 2000000
theorem rule_f5980266d9bc_44 (fen : Nat) :
    check_f5980266d9bc_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f5980266d9bc_44 499999, check_f5980266d9bc_44 500000, check_f5980266d9bc_44 2000000, check_f5980266d9bc_44 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第四十七条　违反本条例第三十八条第一款规定，允许未提供专利证书或者其他证明文件的产品或者技术以专利产品或者专利技术名义参展的，由县级以上人民政府管理专利工作的部门责令改正，没收违法所得，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f5980266d9bc_47 := inBand 500000 2000000
theorem rule_f5980266d9bc_47 (fen : Nat) :
    check_f5980266d9bc_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f5980266d9bc_47 499999, check_f5980266d9bc_47 500000, check_f5980266d9bc_47 2000000, check_f5980266d9bc_47 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文
第六十三条　违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）擅自合并、撤销政府举办的中医医疗机构或者改变其性质的；
（二）违反法律、法规规定颁发执业许可证或者执业证书的；
（三）未履行中医药监管职责的；
（四）挪用、截留中医药事业经费或者专项经费的；
（五）未依法履行法律、法规规定的其他职责的。
任一情形 · 「违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_bf5cddcf6d71_63 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bf5cddcf6d71_63 (x1 x2 x3 x4 x5 : Bool) :
    check_bf5cddcf6d71_63 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bf5cddcf6d71_63, and_assoc]
example : (check_bf5cddcf6d71_63 false false false false false, check_bf5cddcf6d71_63 false false false false true, check_bf5cddcf6d71_63 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第二十七条　经营性人力资源服务机构从事下列业务，应当自开展业务之日起十五日内向登记注册地的设区的市或者县（市、区）人民政府人力资源社会保障行政部门备案：
（一）人力资源供求信息的收集、发布；
（二）就业创业指导；
（三）人力资源管理咨询服务；
（四）人力资源测评；
（五）人力资源培训；
（六）承接人力资源服务外包；
（七）法律、法规规定应当备案的其他人力资源服务业务。
经营性人力资源服务机构从事劳务派遣业务的，执行国家有关劳务派遣的规定。
日数余量 · 「自开展业务之日起十五日内」
-/
def check_9979e6132a52_27 := remaining .day 15
theorem rule_9979e6132a52_27 (used : Nat) :
    (∃ r : Int, check_9979e6132a52_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9979e6132a52_27 .day 14, check_9979e6132a52_27 .day 15, check_9979e6132a52_27 .day 16, check_9979e6132a52_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第二十八条　经营性人力资源服务机构设立分支机构的，应当自工商登记办理完毕之日起十五日内，书面报告分支机构所在地的设区的市或者县（市、区）人民政府人力资源社会保障行政部门。
经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当自工商变更登记或者注销登记办理完毕之日起十五日内，书面报告登记所在地的设区的市或者县（市、区）人民政府人力资源社会保障行政部门。
日数余量 · 「自工商登记办理完毕之日起十五日内」
-/
def check_9979e6132a52_28 := remaining .day 15
theorem rule_9979e6132a52_28 (used : Nat) :
    (∃ r : Int, check_9979e6132a52_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9979e6132a52_28 .day 14, check_9979e6132a52_28 .day 15, check_9979e6132a52_28 .day 16, check_9979e6132a52_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第三十六条　人力资源服务机构接受用人单位委托招聘人员或者开展其他人力资源服务，不得有下列行为：
（一）发布虚假求职和招聘信息，或者发布的信息中包含歧视性内容；
（二）超越许可证核准的业务范围开展人力资源服务活动；
（三）为无合法证照的用人单位提供人力资源服务；
（四）扣押求职者的居民身份证或者其他证件；
（五）以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物；
（六）违反规定收取服务费；
（七）伪造、涂改、出借、出租、转让人力资源服务许可证；
（八）违反规定介绍未满十六周岁的未成年人就业；
（九）介绍求职者从事法律、法规禁止从事的职业；
（十）以暴力、胁迫、欺诈等方式进行人力资源服务活动；
（十一）泄露、违法使用在业务活动中收集或者知悉的用人单位商业秘密、求职者个人信息；
（十二）其他违反法律、法规规定的行为。
禁止行为 · 「人力资源服务机构接受用人单位委托招聘人员或者开展其他人力资源服务，不得有下列行为：」
-/
def check_9979e6132a52_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_9979e6132a52_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_9979e6132a52_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_9979e6132a52_36, and_assoc]
example : (check_9979e6132a52_36 false false false false false false false false false false false false, check_9979e6132a52_36 false false false false false false false false false false false true, check_9979e6132a52_36 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第四十九条　违反本条例第二十六条规定，未经许可擅自从事职业中介活动的，由设区的市或者县（市、区）人民政府人力资源社会保障行政部门予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9979e6132a52_49 := inBand 1000000 5000000
theorem rule_9979e6132a52_49 (fen : Nat) :
    check_9979e6132a52_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9979e6132a52_49 999999, check_9979e6132a52_49 1000000, check_9979e6132a52_49 5000000, check_9979e6132a52_49 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第五十条　违反本条例第二十七条、第二十八条规定，开展人力资源服务业务未备案的，设立分支机构、办理变更或者注销登记未书面报告的，由设区的市或者县（市、区）人力资源社会保障行政部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_9979e6132a52_50 := inBand 500000 1000000
theorem rule_9979e6132a52_50 (fen : Nat) :
    check_9979e6132a52_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9979e6132a52_50 499999, check_9979e6132a52_50 500000, check_9979e6132a52_50 1000000, check_9979e6132a52_50 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第五十一条　违反本条例第四十一条、第四十二条、第四十六条规定，未明示有关事项的，未按照规定建立健全内部制度或者保存服务台账的，未提交经营情况年度报告的，由设区的市或者县（市、区）人民政府人力资源社会保障行政部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_9979e6132a52_51 := inBand 500000 1000000
theorem rule_9979e6132a52_51 (fen : Nat) :
    check_9979e6132a52_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9979e6132a52_51 499999, check_9979e6132a52_51 500000, check_9979e6132a52_51 1000000, check_9979e6132a52_51 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第五十三条　人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法予以处分：
（一）不依法作出行政许可决定；
（二）在办理行政许可或者备案、实施监督检查中，索取或者收受他人财物，或者谋取其他利益；
（三）不依法履行监督职责或者监督不力，造成严重后果；
（四）不依法处理举报、投诉，造成严重后果；
（五）泄露被检查单位或者个人的商业秘密、信息；
（六）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法予以处分：」
-/
def check_9979e6132a52_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9979e6132a52_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9979e6132a52_53 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9979e6132a52_53, and_assoc]
example : (check_9979e6132a52_53 false false false false false false, check_9979e6132a52_53 false false false false false true, check_9979e6132a52_53 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文
第十条　本办法自2000年5月1日起施行。
施行日 · 「本办法自2000年5月1日起施行。」
-/
def check_0d81353fb96d_10 := reached 20000501
theorem rule_0d81353fb96d_10 (d : Nat) (h : check_0d81353fb96d_10 d) (later : Nat) (le : d ≤ later) :
    check_0d81353fb96d_10 later := reached_later h le
example : ¬ check_0d81353fb96d_10 20000430 ∧ check_0d81353fb96d_10 20000501 := by
  unfold check_0d81353fb96d_10 reached
  decide

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文
第二十条　本办法自2025年3月1日起施行。
施行日 · 「本办法自2025年3月1日起施行。」
-/
def check_02df75c25954_20 := reached 20250301
theorem rule_02df75c25954_20 (d : Nat) (h : check_02df75c25954_20 d) (later : Nat) (le : d ≤ later) :
    check_02df75c25954_20 later := reached_later h le
example : ¬ check_02df75c25954_20 20250228 ∧ check_02df75c25954_20 20250301 := by
  unfold check_02df75c25954_20 reached
  decide

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文
第三十五条　本办法自2025年8月1日起施行。
施行日 · 「本办法自2025年8月1日起施行。」
-/
def check_71f958398023_35 := reached 20250801
theorem rule_71f958398023_35 (d : Nat) (h : check_71f958398023_35 d) (later : Nat) (le : d ≤ later) :
    check_71f958398023_35 later := reached_later h le
example : ¬ check_71f958398023_35 20250731 ∧ check_71f958398023_35 20250801 := by
  unfold check_71f958398023_35 reached
  decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文
第十三条　省人大常委会在听取和审议专项工作报告、执法检查、专题询问、工作评议或者代表视察、专题调研等过程中，对反映涉及省人大常委会任命的"一府两院"工作人员在履职中存在的问题，应当要求其作出说明，并提出整改措施；人民群众或者人大代表反映强烈、意见比较集中的，应当转交有关机关调查处理。有关机关应当在调查处理后十日内将相关情况等书面通报任免工作机构。
日数余量 · 「十日内」
-/
def check_696ac2433f5d_13 := remaining .day 10
theorem rule_696ac2433f5d_13 (used : Nat) :
    (∃ r : Int, check_696ac2433f5d_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_696ac2433f5d_13 .day 9, check_696ac2433f5d_13 .day 10, check_696ac2433f5d_13 .day 11, check_696ac2433f5d_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文
第十六条　有关机关对省人民政府组成部门、省高级人民法院、省人民检察院进行的机关效能建设、政风行风评议等检查、考评或者考核情况，以及对省人大常委会任命的"一府两院"工作人员进行年度考核的结果、经济责任审计报告等情况，应当在结果确定后十日内书面通报任免工作机构。
日数余量 · 「十日内」
-/
def check_696ac2433f5d_16 := remaining .day 10
theorem rule_696ac2433f5d_16 (used : Nat) :
    (∃ r : Int, check_696ac2433f5d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_696ac2433f5d_16 .day 9, check_696ac2433f5d_16 .day 10, check_696ac2433f5d_16 .day 11, check_696ac2433f5d_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文
第二十一条　本规定自2014年7月1日起施行。
施行日 · 「本规定自2014年7月1日起施行。」
-/
def check_696ac2433f5d_21 := reached 20140701
theorem rule_696ac2433f5d_21 (d : Nat) (h : check_696ac2433f5d_21 d) (later : Nat) (le : d ≤ later) :
    check_696ac2433f5d_21 later := reached_later h le
example : ¬ check_696ac2433f5d_21 20140630 ∧ check_696ac2433f5d_21 20140701 := by
  unfold check_696ac2433f5d_21 reached
  decide

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文
第十一条　"一府两院"应当在常委会举行会议的二十日前，将专项工作报告送交有关专门委员会征求意见。
有关专门委员会收到报告后应当进行研究。如有意见，于收到报告之日起五日内将意见反馈报告机关；报告机关应当将修改后的专项工作报告连同参阅资料在常委会举行会议的十日前送交常委会。
有关工作机构应当在举行常委会会议七日前，将专项工作报告发给常委会组成人员。
临时召集的常委会会议不适用本条的期限规定。
日数余量 · 「五日内」
-/
def check_00c214b84e8b_11 := remaining .day 5
theorem rule_00c214b84e8b_11 (used : Nat) :
    (∃ r : Int, check_00c214b84e8b_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_00c214b84e8b_11 .day 4, check_00c214b84e8b_11 .day 5, check_00c214b84e8b_11 .day 6, check_00c214b84e8b_11 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文
第十八条　本规定自2022年7月1日起施行。
施行日 · 「本规定自2022年7月1日起施行。」
-/
def check_b4219dd11694_18 := reached 20220701
theorem rule_b4219dd11694_18 (d : Nat) (h : check_b4219dd11694_18 d) (later : Nat) (le : d ≤ later) :
    check_b4219dd11694_18 later := reached_later h le
example : ¬ check_b4219dd11694_18 20220630 ∧ check_b4219dd11694_18 20220701 := by
  unfold check_b4219dd11694_18 reached
  decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第二十九条　代表团或者代表可以向省人民代表大会提出议案。
代表团和代表提出的议案应当符合下列条件：
（一）由代表团或者十名以上代表联名向省人民代表大会提出；
（二）内容属于省人民代表大会及其常务委员会职权范围内的事项；
（三）要求列入省人民代表大会及其常务委员会会议议程进行审议的事项。
全部条件 · 「代表团和代表提出的议案应当符合下列条件：」
-/
def check_718df954bca4_29 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_718df954bca4_29 (x1 x2 x3 : Bool) :
    check_718df954bca4_29 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_718df954bca4_29, and_assoc]
example : (check_718df954bca4_29 true true true, check_718df954bca4_29 true true false, check_718df954bca4_29 false true true) =
    (true, false, false) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第八十一条　本规则自2026年3月1日起施行。
施行日 · 「本规则自2026年3月1日起施行。」
-/
def check_718df954bca4_81 := reached 20260301
theorem rule_718df954bca4_81 (d : Nat) (h : check_718df954bca4_81 d) (later : Nat) (le : d ≤ later) :
    check_718df954bca4_81 later := reached_later h le
example : ¬ check_718df954bca4_81 20260228 ∧ check_718df954bca4_81 20260301 := by
  unfold check_718df954bca4_81 reached
  decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文
第十六条　人民调解员调解民间纠纷，不得有下列行为：
（一）徇私舞弊，偏袒一方纠纷当事人；
（二）侮辱纠纷当事人；
（三）泄露纠纷当事人的隐私、商业秘密；
（四）索取、收受纠纷当事人的财物或者谋取其他不正当利益；
（五）扩大和激化矛盾。
禁止行为 · 「人民调解员调解民间纠纷，不得有下列行为：」
-/
def check_d4b4f63cb8ab_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d4b4f63cb8ab_16 (x1 x2 x3 x4 x5 : Bool) :
    check_d4b4f63cb8ab_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d4b4f63cb8ab_16, and_assoc]
example : (check_d4b4f63cb8ab_16 false false false false false, check_d4b4f63cb8ab_16 false false false false true, check_d4b4f63cb8ab_16 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文
第四十三条　本条例自2008年2月1日起施行。
施行日 · 「本条例自2008年2月1日起施行。」
-/
def check_d4b4f63cb8ab_43 := reached 20080201
theorem rule_d4b4f63cb8ab_43 (d : Nat) (h : check_d4b4f63cb8ab_43 d) (later : Nat) (le : d ≤ later) :
    check_d4b4f63cb8ab_43 later := reached_later h le
example : ¬ check_d4b4f63cb8ab_43 20080131 ∧ check_d4b4f63cb8ab_43 20080201 := by
  unfold check_d4b4f63cb8ab_43 reached
  decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第三十九条　经营者违反本条例第七条第一项规定，不执行政府指导价、政府定价的，由县级以上人民政府价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处五万元以上五十万元以下的罚款，情节较重的处五十万元以上二百万元以下的罚款；情节严重的，责令停业整顿。
经营者违反本条例第七条第二项规定，不执行价格干预措施、紧急措施的，由县级以上人民政府价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处十万元以上一百万元以下的罚款，情节较重的处一百万元以上五百万元以下的罚款；情节严重的，责令停业整顿。
经营者违反本条例第七条第三项规定，拒绝提供价格监督检查所需资料或者提供虚假资料的，由县级以上人民政府价格主管部门责令改正，给予警告；逾期不改正的，可以处十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a3d6ad48f021_39 := inBand 5000000 50000000
theorem rule_a3d6ad48f021_39 (fen : Nat) :
    check_a3d6ad48f021_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a3d6ad48f021_39 4999999, check_a3d6ad48f021_39 5000000, check_a3d6ad48f021_39 50000000, check_a3d6ad48f021_39 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第四十条　经营者违反本条例第八条规定，有下列行为之一的，由县级以上人民政府价格主管部门责令改正，没收违法所得，可以并处五千元以下的罚款：
（一）不标明价格的；
（二）不按照规定的内容和方式明码标价的；
（三）在标价之外加价出售商品或者收取未予标明的费用的；
（四）混合标价的。
任一情形 · 「经营者违反本条例第八条规定，有下列行为之一的，由县级以上人民政府价格主管部门责令改正，没收违法所得，可以并处五千元以下的罚款：」
-/
def check_a3d6ad48f021_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a3d6ad48f021_40 (x1 x2 x3 x4 : Bool) :
    check_a3d6ad48f021_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a3d6ad48f021_40, and_assoc]
example : (check_a3d6ad48f021_40 false false false false, check_a3d6ad48f021_40 false false false true, check_a3d6ad48f021_40 true false false false) =
    (false, true, true) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第四十二条　经营者违反本条例第十条规定，相互串通，操纵市场价格，造成商品价格较大幅度上涨的，由县级以上人民政府价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处十万元以上一百万元以下的罚款，情节较重的处一百万元以上五百万元以下的罚款；情节严重的，责令停业整顿，或者由市场监督管理部门吊销营业执照。
除前款规定情形外，经营者相互串通，操纵市场价格，损害其他经营者或者消费者合法权益的，依照本条例第四十一条的规定处罚。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_a3d6ad48f021_42 := inBand 10000000 100000000
theorem rule_a3d6ad48f021_42 (fen : Nat) :
    check_a3d6ad48f021_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a3d6ad48f021_42 9999999, check_a3d6ad48f021_42 10000000, check_a3d6ad48f021_42 100000000, check_a3d6ad48f021_42 100000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第四十三条　经营者违反本条例第十一条第一项、第二项规定，有推动商品价格过快、过高上涨行为的，由县级以上人民政府价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处五万元以上五十万元以下的罚款，情节较重的处五十万元以上三百万元以下的罚款；情节严重的，责令停业整顿，或者由市场监督管理部门吊销营业执照。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a3d6ad48f021_43 := inBand 5000000 50000000
theorem rule_a3d6ad48f021_43 (fen : Nat) :
    check_a3d6ad48f021_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a3d6ad48f021_43 4999999, check_a3d6ad48f021_43 5000000, check_a3d6ad48f021_43 50000000, check_a3d6ad48f021_43 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第四十四条　经营者违反本条例第十二条规定，利用虚假的或者使人误解的价格手段，诱骗消费者或者其他经营者与其交易，由县级以上人民政府价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处五万元以上五十万元以下的罚款；情节严重的，责令停业整顿，或者由市场监督管理部门吊销营业执照。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a3d6ad48f021_44 := inBand 5000000 50000000
theorem rule_a3d6ad48f021_44 (fen : Nat) :
    check_a3d6ad48f021_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a3d6ad48f021_44 4999999, check_a3d6ad48f021_44 5000000, check_a3d6ad48f021_44 50000000, check_a3d6ad48f021_44 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第四十五条　经营者违反本条例第十三条第一项至三项规定，有变相提高或者压低价格行为的，由县级以上人民政府价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处二万元以上二十万元以下的罚款；情节严重的，责令停业整顿，或者由市场监督管理部门吊销营业执照。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_a3d6ad48f021_45 := inBand 2000000 20000000
theorem rule_a3d6ad48f021_45 (fen : Nat) :
    check_a3d6ad48f021_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a3d6ad48f021_45 1999999, check_a3d6ad48f021_45 2000000, check_a3d6ad48f021_45 20000000, check_a3d6ad48f021_45 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第四十八条　本条例第三十九条第一款、第四十一条、第四十四条、第四十五条规定中经营者为个人的，对其没有违法所得的价格违法行为，可以处十万元以下的罚款。
本条例第三十九条第二款、第四十二条、第四十三条规定中经营者为个人的，对其没有违法所得的价格违法行为，可以处十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a3d6ad48f021_48 := inBand 10000000 50000000
theorem rule_a3d6ad48f021_48 (fen : Nat) :
    check_a3d6ad48f021_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a3d6ad48f021_48 9999999, check_a3d6ad48f021_48 10000000, check_a3d6ad48f021_48 50000000, check_a3d6ad48f021_48 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第十二条　商场、展销会、网络或者电视等销售平台提供摊位、展位、网上店铺或者播放购物节目，有下列情形之一的，应当履行与商品和服务经营者相同的价格义务：
（一）对经营者明码标价的内容或者形式作出规定或者要求；
（二）组织本商场、展销会、网络或者电视等销售平台内的经营者开展促销活动；
（三）统一收取价款，并向消费者开具票据；
（四）法律、法规规定的其他情形。
任一情形 · 「商场、展销会、网络或者电视等销售平台提供摊位、展位、网上店铺或者播放购物节目，有下列情形之一的，应当履行与商品和服务经营者相同的价格义务：」
-/
def check_5ab207dc2548_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5ab207dc2548_12 (x1 x2 x3 x4 : Bool) :
    check_5ab207dc2548_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5ab207dc2548_12, and_assoc]
example : (check_5ab207dc2548_12 false false false false, check_5ab207dc2548_12 false false false true, check_5ab207dc2548_12 true false false false) =
    (false, true, true) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第十七条　行政事业性收费单位应当执行依法制定的收费项目和标准，不得有下列行为：
（一）擅自制定或者调整收费标准；
（二）提前收费、延长收费期限、重复收费、分解收费项目、扩大收费范围或者不执行收费优惠政策；
（三）不按照规定提供服务或者降低服务标准收费；
（四）不按照批准的收费主体、对象、方式、频次收费；
（五）对明令取消、暂停的收费项目继续收费；
（六）不使用国家或者省人民政府财政部门统一印制的非税收入票据；
（七）违反规定强行服务、强制收费或者以保证金、押金、赞助、捐赠等形式变相收费；
（八）违反规定代收费用；
（九）违反行政事业性收费管理规定的其他行为。
禁止行为 · 「行政事业性收费单位应当执行依法制定的收费项目和标准，不得有下列行为：」
-/
def check_5ab207dc2548_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5ab207dc2548_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5ab207dc2548_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5ab207dc2548_17, and_assoc]
example : (check_5ab207dc2548_17 false false false false false false false false false, check_5ab207dc2548_17 false false false false false false false false true, check_5ab207dc2548_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第十八条　行政机关和法律、法规授权的具有管理公共事务职能的组织，不得有下列行为：
（一）将法定职责范围内的非收费事项交由其他组织承担收取费用；
（二）将自身应当承担的费用转嫁服务对象承担；
（三）强制、变相强制自然人、法人或者其他组织参加培训、研讨、考核、评比等活动或者加入学会、协会等社会组织，并收取费用；
（四）违反行政事业性收费管理规定的其他行为。
禁止行为 · 「行政机关和法律、法规授权的具有管理公共事务职能的组织，不得有下列行为：」
-/
def check_5ab207dc2548_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5ab207dc2548_18 (x1 x2 x3 x4 : Bool) :
    check_5ab207dc2548_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5ab207dc2548_18, and_assoc]
example : (check_5ab207dc2548_18 false false false false, check_5ab207dc2548_18 false false false true, check_5ab207dc2548_18 true false false false) =
    (false, true, true) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第三十六条　经营者违反本条例第八条规定，开展价格促销活动，未在醒目位置明确标示商品或者服务的优惠价格、条件和期限的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得，可以并处五千元以下的罚款。
经营者违反本条例第八条规定，虚假优惠折价或者使用含糊不清、容易引起误解的语言、文字、数字、图片、视频等实施欺骗或者误导的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处以五万元以上五十万元以下的罚款；情节严重的，责令停业整顿，或者由市场监督管理部门吊销营业执照。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_5ab207dc2548_36 := inBand 5000000 50000000
theorem rule_5ab207dc2548_36 (fen : Nat) :
    check_5ab207dc2548_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5ab207dc2548_36 4999999, check_5ab207dc2548_36 5000000, check_5ab207dc2548_36 50000000, check_5ab207dc2548_36 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第三十八条　经营者违反本条例第十四条规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得。逾期不改正的，处以违法所得五倍以下的罚款；没有违法所得或者违法所得不足五万元的，处以五万元以上二十万元以下的罚款；情节严重的，责令停业整顿，并处以二十万元以上五十万元以下的罚款：
（一）强制或者变相强制交易相对人接受交易价格的；
（二）只收取费用不提供服务，或者所收取的费用与销售的商品或者提供的服务质价不符的；
（三）在订制和取消计费服务时设置不对等条件的；
（四）将自身义务转嫁给交易相对人并收取费用的；
（五）未尽告知义务，单方面收取交易相对人费用的。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_5ab207dc2548_38 := inBand 5000000 20000000
theorem rule_5ab207dc2548_38 (fen : Nat) :
    check_5ab207dc2548_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5ab207dc2548_38 4999999, check_5ab207dc2548_38 5000000, check_5ab207dc2548_38 20000000, check_5ab207dc2548_38 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第三十九条　行政事业性收费单位违反本条例第十六条第四款、第十七条规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令改正，有违法所得的，除依法应当退赔的外，予以没收，并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不执行收费公示制度的；
（二）擅自制定或者调整收费标准的；
（三）提前收费、延长收费期限、重复收费、分解收费项目、扩大收费范围或者不执行收费优惠政策的；
（四）不按照规定提供服务或者降低服务标准收费的；
（五）不按照批准的收费主体、对象、方式、频次收费的；
（六）对明令取消、暂停的收费项目继续收费的；
（七）违反规定强行服务、强制收费或者以保证金、押金、赞助、捐赠等形式变相收费的；
（八）违反规定代收费用的。
任一情形 · 「行政事业性收费单位违反本条例第十六条第四款、第十七条规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令改正，有违法所得的，除依法应当退赔的外，予以没收，并对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5ab207dc2548_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5ab207dc2548_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5ab207dc2548_39 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5ab207dc2548_39, and_assoc]
example : (check_5ab207dc2548_39 false false false false false false false false, check_5ab207dc2548_39 false false false false false false false true, check_5ab207dc2548_39 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第四十条　行政机关和法律、法规授权的具有管理公共事务职能的组织违反本条例第十八条规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令改正，有违法所得的，除依法应当退赔的外，予以没收，并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）将法定职责范围内的非收费事项交由其他组织承担收取费用的；
（二）将自身应当承担的费用转嫁服务对象承担的；
（三）强制、变相强制自然人、法人或者其他组织参加培训、研讨、考核、评比等活动或者加入学会、协会等社会组织，并收取费用的。
任一情形 · 「行政机关和法律、法规授权的具有管理公共事务职能的组织违反本条例第十八条规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令改正，有违法所得的，除依法应当退赔的外，予以没收，并对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5ab207dc2548_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5ab207dc2548_40 (x1 x2 x3 : Bool) :
    check_5ab207dc2548_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5ab207dc2548_40, and_assoc]
example : (check_5ab207dc2548_40 false false false, check_5ab207dc2548_40 false false true, check_5ab207dc2548_40 true false false) =
    (false, true, true) := by decide

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文
第二十条　本条例自2003年3月1日起施行。
施行日 · 「本条例自2003年3月1日起施行。」
-/
def check_7a3bfb0c86f2_20 := reached 20030301
theorem rule_7a3bfb0c86f2_20 (d : Nat) (h : check_7a3bfb0c86f2_20 d) (later : Nat) (le : d ≤ later) :
    check_7a3bfb0c86f2_20 later := reached_later h le
example : ¬ check_7a3bfb0c86f2_20 20030228 ∧ check_7a3bfb0c86f2_20 20030301 := by
  unfold check_7a3bfb0c86f2_20 reached
  decide

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文
第三十一条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_df579f29d354_31 := reached 20241201
theorem rule_df579f29d354_31 (d : Nat) (h : check_df579f29d354_31 d) (later : Nat) (le : d ≤ later) :
    check_df579f29d354_31 later := reached_later h le
example : ¬ check_df579f29d354_31 20241130 ∧ check_df579f29d354_31 20241201 := by
  unfold check_df579f29d354_31 reached
  decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文
第五十三条　本条例自2014年3月1日起施行。
施行日 · 「本条例自2014年3月1日起施行。」
-/
def check_a57eea822575_53 := reached 20140301
theorem rule_a57eea822575_53 (d : Nat) (h : check_a57eea822575_53 d) (later : Nat) (le : d ≤ later) :
    check_a57eea822575_53 later := reached_later h le
example : ¬ check_a57eea822575_53 20140228 ∧ check_a57eea822575_53 20140301 := by
  unfold check_a57eea822575_53 reached
  decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文
第十五条　禁止下列增加企业负担的行为：
（一）无偿占有、使用企业的房产、汽车等财物和劳务；
（二）要求企业为其他单位或者个人的债务提供担保；
（三）要求企业购买指定商品或者接受指定服务，向企业索要或者强行低价购买产品、物资；
（四）要求企业报销差旅费、旅游费、通讯费、交通费、餐饮娱乐费、会议费、医疗费、购物费等费用；
（五）强制企业提供赞助、资助或者捐献财物；
（六）强制企业刊登广告或者订购报刊、图书、音像制品，出资编写名录、年鉴、画册等图书资料；
（七）强制企业参加学术研讨、学会、协会、研究会等；
（八）强制企业参加展览会、新闻发布会；
（九）强制企业接受咨询、信息、商业保险等服务；
（十）违法要求企业参加培训、接受检测、提供办案经费；
（十一）违法增加企业负担的其他行为。
禁止行为 · 「禁止下列增加企业负担的行为：」
-/
def check_638c84fa5d80_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_638c84fa5d80_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_638c84fa5d80_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_638c84fa5d80_15, and_assoc]
example : (check_638c84fa5d80_15 false false false false false false false false false false false, check_638c84fa5d80_15 false false false false false false false false false false true, check_638c84fa5d80_15 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文
第二十二条　对违法增加企业负担的行为，企业可以向县级以上地方人民政府企业负担监督管理部门或者监察、审计、财政、价格等部门举报、投诉。有关行政主管部门应当为举报、投诉者保密，并在30日内依法处理，书面答复举报、投诉者；有关行政主管部门认为举报、投诉事项不属于本部门职责的，应当先行受理，并自接到举报、投诉之日起5日内移送其他有关部门。
前款规定的期限，法律、法规有规定的，从其规定。
日数余量 · 「30日内」
-/
def check_638c84fa5d80_22 := remaining .day 30
theorem rule_638c84fa5d80_22 (used : Nat) :
    (∃ r : Int, check_638c84fa5d80_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_638c84fa5d80_22 .day 29, check_638c84fa5d80_22 .day 30, check_638c84fa5d80_22 .day 31, check_638c84fa5d80_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文
第六十七条　供水、供电、供气、供热等公用事业企业违反本条例第三十条第一款规定，有下列情形之一的，由有关部门责令改正，依法追究法律责任：
（一）未向社会公开收费范围、收费标准、服务标准、服务流程和服务时限等内容的；
（二）以指定交易、拖延服务等方式强迫市场主体接受不合理条件，或者收取不合理费用，或者设置与技术规范无关的非必要前置条件的。
任一情形 · 「供水、供电、供气、供热等公用事业企业违反本条例第三十条第一款规定，有下列情形之一的，由有关部门责令改正，依法追究法律责任：」
-/
def check_7582db11e014_67 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7582db11e014_67 (x1 x2 : Bool) :
    check_7582db11e014_67 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7582db11e014_67]
example : (check_7582db11e014_67 false false, check_7582db11e014_67 false true, check_7582db11e014_67 true false) =
    (false, true, true) := by decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文
第六十八条　行业协会商会违反本条例第三十一条第二款、第三款规定，有下列情形之一的，由有关部门责令改正，依法追究法律责任：
（一）组织本行业的市场主体达成垄断协议排除、限制竞争；
（二）出具虚假证明或者报告，谋取不正当利益；
（三）对已取消的资格资质变相进行认定；
（四）没有法律、法规依据，强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试等活动；
（五）违法违规向市场主体收费，强制要求市场主体捐赠、赞助等变相收费，或者强制企业到特定机构检测、认证、培训等并获取利益分成；
（六）违法干预市场主体加入或者退出行业协会商会等社会组织。
任一情形 · 「行业协会商会违反本条例第三十一条第二款、第三款规定，有下列情形之一的，由有关部门责令改正，依法追究法律责任：」
-/
def check_7582db11e014_68 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7582db11e014_68 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7582db11e014_68 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7582db11e014_68, and_assoc]
example : (check_7582db11e014_68 false false false false false false, check_7582db11e014_68 false false false false false true, check_7582db11e014_68 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文
第二十六条　传统村落保护范围内，禁止进行下列行为：
（一）开山、采石、开矿等破坏传统格局和传统风貌的；
（二）破坏、擅自占用村庄规划、传统村落保护规划确定保留的园林绿地、河湖水系等自然景观环境要素的；
（三）法律、法规禁止的其他行为。
禁止行为 · 「传统村落保护范围内，禁止进行下列行为：」
-/
def check_83b51928d353_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_83b51928d353_26 (x1 x2 x3 : Bool) :
    check_83b51928d353_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_83b51928d353_26, and_assoc]
example : (check_83b51928d353_26 false false false, check_83b51928d353_26 false false true, check_83b51928d353_26 true false false) =
    (false, true, true) := by decide

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文
第四十六条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_83b51928d353_46 := reached 20250701
theorem rule_83b51928d353_46 (d : Nat) (h : check_83b51928d353_46 d) (later : Nat) (le : d ≤ later) :
    check_83b51928d353_46 later := reached_later h le
example : ¬ check_83b51928d353_46 20250630 ∧ check_83b51928d353_46 20250701 := by
  unfold check_83b51928d353_46 reached
  decide

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文
第四十六条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_29a923e2d56e_46 := reached 20220701
theorem rule_29a923e2d56e_46 (d : Nat) (h : check_29a923e2d56e_46 d) (later : Nat) (le : d ≤ later) :
    check_29a923e2d56e_46 later := reached_later h le
example : ¬ check_29a923e2d56e_46 20220630 ∧ check_29a923e2d56e_46 20220701 := by
  unfold check_29a923e2d56e_46 reached
  decide

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文
第二十六条　按照本条例规定，应当使用散装水泥、预拌混凝土和预拌砂浆的建设工程，有下列情形之一的，经所在地散装水泥管理机构核实，可以使用袋装水泥或者现场搅拌混凝土、砂浆：
（一）散装水泥、预拌混凝土和预拌砂浆专用车辆无法到达施工现场的；
（二）使用特种水泥、特种混凝土、特种砂浆或者施工工艺有特殊要求的；
（三）水泥累计使用量不超过三十吨的；混凝土累计使用量不超过二百立方米或者一次使用量不超过八立方米的；砂浆累计使用量不超过一百吨的；
（四）施工现场五十公里以内没有散装水泥供应或者三十公里以内没有预拌混凝土、预拌砂浆供应的；
（五）其他特殊情形的。
任一情形 · 「按照本条例规定，应当使用散装水泥、预拌混凝土和预拌砂浆的建设工程，有下列情形之一的，经所在地散装水泥管理机构核实，可以使用袋装水泥或者现场搅拌混凝土、砂浆：」
-/
def check_ac211aa3058c_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ac211aa3058c_26 (x1 x2 x3 x4 x5 : Bool) :
    check_ac211aa3058c_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ac211aa3058c_26, and_assoc]
example : (check_ac211aa3058c_26 false false false false false, check_ac211aa3058c_26 false false false false true, check_ac211aa3058c_26 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文
第三十六条　违反本条例规定，有下列行为之一的，由县级以上人民政府散装水泥行政主管部门责令改正，可以处以每吨袋装水泥三百元的罚款：
（一）违反本条例第二十三条规定，预拌混凝土、预拌砂浆和水泥制品（构件）生产企业使用袋装水泥的；
（二）违反本条例第二十四条规定，大中型基础设施建设工程、使用财政资金的建设工程以及开发区、工业园区内的建设工程，使用袋装水泥的；
（三）违反本条例第二十五条规定，设区的市、县（市）建成区内的建设工程，使用袋装水泥的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府散装水泥行政主管部门责令改正，可以处以每吨袋装水泥三百元的罚款：」
-/
def check_ac211aa3058c_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ac211aa3058c_36 (x1 x2 x3 : Bool) :
    check_ac211aa3058c_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ac211aa3058c_36, and_assoc]
example : (check_ac211aa3058c_36 false false false, check_ac211aa3058c_36 false false true, check_ac211aa3058c_36 true false false) =
    (false, true, true) := by decide

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文
第三十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府散装水泥行政主管部门责令改正，可以处以每立方米一百元的罚款：
（一）违反本条例第二十四条规定，大中型基础设施建设工程、使用财政资金的建设工程以及开发区、工业园区内的建设工程，现场搅拌混凝土或者砂浆的；
（二）违反本条例第二十五条第一款规定，设区的市建成区内的建设工程，现场搅拌混凝土或者砂浆的；
（三）违反本条例第二十五条第二款规定，县（市）建成区内的建设工程，现场搅拌混凝土，或者在禁止现场搅拌砂浆期限内现场搅拌砂浆的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府散装水泥行政主管部门责令改正，可以处以每立方米一百元的罚款：」
-/
def check_ac211aa3058c_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ac211aa3058c_37 (x1 x2 x3 : Bool) :
    check_ac211aa3058c_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ac211aa3058c_37, and_assoc]
example : (check_ac211aa3058c_37 false false false, check_ac211aa3058c_37 false false true, check_ac211aa3058c_37 true false false) =
    (false, true, true) := by decide

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文
第三十九条　违反本条例规定，县级以上人民政府及其有关部门、散装水泥管理机构有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）对未达到发放能力要求的水泥生产项目予以核准的；
（二）违反散装水泥专项资金征收使用管理规定的；
（三）收到有关违法行为的投诉举报，未依法处理的；
（四）其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「违反本条例规定，县级以上人民政府及其有关部门、散装水泥管理机构有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_ac211aa3058c_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ac211aa3058c_39 (x1 x2 x3 x4 : Bool) :
    check_ac211aa3058c_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ac211aa3058c_39, and_assoc]
example : (check_ac211aa3058c_39 false false false false, check_ac211aa3058c_39 false false false true, check_ac211aa3058c_39 true false false false) =
    (false, true, true) := by decide

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文
第四十条　本条例自2013年11月1日起施行。
施行日 · 「本条例自2013年11月1日起施行。」
-/
def check_ac211aa3058c_40 := reached 20131101
theorem rule_ac211aa3058c_40 (d : Nat) (h : check_ac211aa3058c_40 d) (later : Nat) (le : d ≤ later) :
    check_ac211aa3058c_40 later := reached_later h le
example : ¬ check_ac211aa3058c_40 20131031 ∧ check_ac211aa3058c_40 20131101 := by
  unfold check_ac211aa3058c_40 reached
  decide

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文
第四十八条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_0bfba7b0e29b_48 := reached 20260801
theorem rule_0bfba7b0e29b_48 (d : Nat) (h : check_0bfba7b0e29b_48 d) (later : Nat) (le : d ≤ later) :
    check_0bfba7b0e29b_48 later := reached_later h le
example : ¬ check_0bfba7b0e29b_48 20260731 ∧ check_0bfba7b0e29b_48 20260801 := by
  unfold check_0bfba7b0e29b_48 reached
  decide

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文
第十五条　本规定自2026年5月1日起施行。
施行日 · 「本规定自2026年5月1日起施行。」
-/
def check_d681ea955b8e_15 := reached 20260501
theorem rule_d681ea955b8e_15 (d : Nat) (h : check_d681ea955b8e_15 d) (later : Nat) (le : d ≤ later) :
    check_d681ea955b8e_15 later := reached_later h le
example : ¬ check_d681ea955b8e_15 20260430 ∧ check_d681ea955b8e_15 20260501 := by
  unfold check_d681ea955b8e_15 reached
  decide

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文
第三十四条　本条例自2016年1月1日起施行。
施行日 · 「本条例自2016年1月1日起施行。」
-/
def check_e4eaec802e44_34 := reached 20160101
theorem rule_e4eaec802e44_34 (d : Nat) (h : check_e4eaec802e44_34 d) (later : Nat) (le : d ≤ later) :
    check_e4eaec802e44_34 later := reached_later h le
example : ¬ check_e4eaec802e44_34 20151231 ∧ check_e4eaec802e44_34 20160101 := by
  unfold check_e4eaec802e44_34 reached
  decide

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文
第六十三条　本条例自2016年12月1日起施行。
施行日 · 「本条例自2016年12月1日起施行。」
-/
def check_37bd207a107a_63 := reached 20161201
theorem rule_37bd207a107a_63 (d : Nat) (h : check_37bd207a107a_63 d) (later : Nat) (le : d ≤ later) :
    check_37bd207a107a_63 later := reached_later h le
example : ¬ check_37bd207a107a_63 20161130 ∧ check_37bd207a107a_63 20161201 := by
  unfold check_37bd207a107a_63 reached
  decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文
第十四条　辅警应当遵纪守法，依法履行工作职责，服从公安机关管理和人民警察指挥，忠于职守，文明执勤，自觉接受监督，不得有下列行为：
（一）散布有损宪法权威、中国共产党和国家声誉的言论，组织或者参加旨在反对宪法、中国共产党和国家的集会、游行、示威等活动；
（二）泄露国家秘密、工作秘密、商业秘密或者公民个人信息；
（三）参与或者支持色情、吸毒、赌博、迷信等活动；
（四）违反有关规定参与禁止的网络传播行为或者网络活动；
（五）利用工作之便为自己或者他人谋取不当利益；
（六）从事与履行职责相关的营利性经营活动或者受雇于任何个人或者组织；
（七）组织或者参加非法组织；
（八）不履行或者不正确履行职责；
（九）对群众态度蛮横、行为粗暴、故意刁难或者吃拿卡要；
（十）其他违法违规的行为。
禁止行为 · 「辅警应当遵纪守法，依法履行工作职责，服从公安机关管理和人民警察指挥，忠于职守，文明执勤，自觉接受监督，不得有下列行为：」
-/
def check_ef64308d471f_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ef64308d471f_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ef64308d471f_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ef64308d471f_14, and_assoc]
example : (check_ef64308d471f_14 false false false false false false false false false false, check_ef64308d471f_14 false false false false false false false false false true, check_ef64308d471f_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文
第十九条　有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚或者涉嫌犯罪尚未结案的；
（二）曾被行政拘留、司法拘留的；
（三）有较为严重的个人不良信用记录的；
（四）国家和省规定的不适合从事辅警工作的其他情形。
任一情形 · 「有下列情形之一的，不得招聘为辅警：」
-/
def check_ef64308d471f_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ef64308d471f_19 (x1 x2 x3 x4 : Bool) :
    check_ef64308d471f_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ef64308d471f_19, and_assoc]
example : (check_ef64308d471f_19 false false false false, check_ef64308d471f_19 false false false true, check_ef64308d471f_19 true false false false) =
    (false, true, true) := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文
第二十五条　公证机构收到当事人、公证事项的利害关系人的复查申请后，应当另行指派公证员进行复查，并在三十日内作出复查处理决定。
公证机构办理复查，因不可抗力、补充证明材料或者需要核实有关情况的，所需时间不计算在前款规定的期限内，但补充证明材料或者需要核实有关情况的，最长不得超过六个月。
日数余量 · 「三十日内」
-/
def check_76c26e2caae5_25 := remaining .day 30
theorem rule_76c26e2caae5_25 (used : Nat) :
    (∃ r : Int, check_76c26e2caae5_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_76c26e2caae5_25 .day 29, check_76c26e2caae5_25 .day 30, check_76c26e2caae5_25 .day 31, check_76c26e2caae5_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文
第二十六条　公证机构进行复查，应当对复查申请人提出的公证书的错误及其理由进行审查、核实，区别不同情况，按照以下规定予以处理：
（一）公证书的内容合法、正确、办理程序无误的，作出维持公证书的处理决定；
（二）公证书的内容合法、正确，仅证词表述或者格式不当的，应当收回公证书，更正后重新发给当事人；不能收回的，另行出具补正公证书；
（三）公证书的基本内容违法或者与事实不符的，应当作出撤销公证书的处理决定；
（四）公证书的部分内容违法或者与事实不符的，可以出具补正公证书，撤销对违法或者与事实不符部分的证明内容；也可以收回公证书，对违法或者与事实不符的部分进行删除、更正后，重新发给当事人；
（五）公证书的内容合法、正确，但在办理过程中有违反程序规定、缺乏必要手续的情形，应当补办缺漏的程序和手续；无法补办或者严重违反公证程序的，应当撤销公证书。
被撤销的公证书应当收回，并予以公告，该公证书自始无效。
公证机构撤销公证书的，应当自作出处理决定之日起五个工作日内报公证协会备案。
工作日数余量 · 「自作出处理决定之日起五个工作日内」
-/
def check_76c26e2caae5_26 := remaining .workday 5
theorem rule_76c26e2caae5_26 (used : Nat) :
    (∃ r : Int, check_76c26e2caae5_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_76c26e2caae5_26 .workday 4, check_76c26e2caae5_26 .workday 5, check_76c26e2caae5_26 .workday 6, check_76c26e2caae5_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文
第二十八条　当事人、公证事项的利害关系人对公证机构作出的维持或者撤销公证书的处理决定有异议的，可以自收到或者知道处理决定之日起六十日内，以书面形式向公证协会提出公证复查争议投诉。
公证协会应当自收到公证复查争议投诉之日起十个工作日内决定是否受理，并应当自受理之日起六十日内作出处理意见，书面通知投诉人。
日数余量 · 「自收到或者知道处理决定之日起六十日内」
-/
def check_76c26e2caae5_28 := remaining .day 60
theorem rule_76c26e2caae5_28 (used : Nat) :
    (∃ r : Int, check_76c26e2caae5_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_76c26e2caae5_28 .day 59, check_76c26e2caae5_28 .day 60, check_76c26e2caae5_28 .day 61, check_76c26e2caae5_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文
第三十三条　司法行政部门应当健全公证诚信监督机制，建立公证机构和公证员执业档案，依法检查、调阅公证档案和相关材料，开展考核评价，查处公证活动中的违法行为。查处结果应当在七日内向社会公开。
日数余量 · 「七日内」
-/
def check_76c26e2caae5_33 := remaining .day 7
theorem rule_76c26e2caae5_33 (used : Nat) :
    (∃ r : Int, check_76c26e2caae5_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_76c26e2caae5_33 .day 6, check_76c26e2caae5_33 .day 7, check_76c26e2caae5_33 .day 8, check_76c26e2caae5_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文
第四十条　对公证协会、公证机构、公证员违反本条例规定的，当事人、公证事项利害关系人可以向司法行政部门投诉。司法行政部门应当在收到投诉之日起六十日内作出处理，并将处理结果书面告知投诉人。
日数余量 · 「六十日内」
-/
def check_76c26e2caae5_40 := remaining .day 60
theorem rule_76c26e2caae5_40 (used : Nat) :
    (∃ r : Int, check_76c26e2caae5_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_76c26e2caae5_40 .day 59, check_76c26e2caae5_40 .day 60, check_76c26e2caae5_40 .day 61, check_76c26e2caae5_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文
第十一条　县级以上人民政府应当根据保障公路运行安全、节约用地和保护环境的原则以及公路发展的需要，组织交通运输、国土资源等主管部门依法划定公路建筑控制区的范围。
新建、改建公路的建筑控制区的范围，自公路初步设计批准之日起三十日内划定并公告；已经建成但尚未划定建筑控制区的公路，自本条例施行之日起一年内划定。
公路建筑控制区与铁路线路安全保护区、航道保护范围、河道管理范围或者水工程管理和保护范围重叠的，按照国务院《公路安全保护条例》的规定协商划定。
日数余量 · 「自公路初步设计批准之日起三十日内」
-/
def check_1546c9175fe3_11 := remaining .day 30
theorem rule_1546c9175fe3_11 (used : Nat) :
    (∃ r : Int, check_1546c9175fe3_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1546c9175fe3_11 .day 29, check_1546c9175fe3_11 .day 30, check_1546c9175fe3_11 .day 31, check_1546c9175fe3_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文
第二十二条　公路需要调整为城市道路的，应当由所在地的市、县人民政府提出调整意见，按照国家和省有关公路规划调整、修改的规定办理。
公路调整为城市道路的，应当自调整之日起三十日内办理交接手续，由市、县人民政府指定有关部门接收并履行管理和养护职责。
因公路新建、改建，原有干线公路或者部分路段服务功能降低，不再承担主要通行功能，但是仍需要继续使用的，县级以上人民政府交通运输主管部门应当及时向本级人民政府提出调整意见，经有权机关同意后，由所在地市、县人民政府指定有关部门接收并履行管理和养护职责。
日数余量 · 「自调整之日起三十日内」
-/
def check_1546c9175fe3_22 := remaining .day 30
theorem rule_1546c9175fe3_22 (used : Nat) :
    (∃ r : Int, check_1546c9175fe3_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1546c9175fe3_22 .day 29, check_1546c9175fe3_22 .day 30, check_1546c9175fe3_22 .day 31, check_1546c9175fe3_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文
第四十七条　各级人民政府、县级以上人民政府交通运输主管部门、交通运输综合执法机构及其工作人员有下列情形之一的，由有权机关对负有直接责任的主管人员和其他直接责任人员依法给予处分：
（一）不按照规定划定公路建筑控制区，影响公路通行安全的；
（二）违法实施行政许可的；
（三）违反规定拦截、检查正常行驶的车辆的；
（四）违反规定设站卡、罚款的；
（五）违法扣留车辆、工具或者使用依法扣留的车辆、工具的；
（六）刁难或者勒索司乘人员的；
（七）不依法及时处理公路突发事件的；
（八）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「各级人民政府、县级以上人民政府交通运输主管部门、交通运输综合执法机构及其工作人员有下列情形之一的，由有权机关对负有直接责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1546c9175fe3_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1546c9175fe3_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1546c9175fe3_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1546c9175fe3_47, and_assoc]
example : (check_1546c9175fe3_47 false false false false false false false false, check_1546c9175fe3_47 false false false false false false false true, check_1546c9175fe3_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文
第四十八条　违反本条例第十六条规定，擅自设置非公路标志的，由交通运输综合执法机构责令限期拆除，可以处五千元以上两万元以下罚款；逾期不拆除的，由交通运输综合执法机构拆除，有关费用由设置人负担。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_1546c9175fe3_48 := inBand 500000 2000000
theorem rule_1546c9175fe3_48 (fen : Nat) :
    check_1546c9175fe3_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1546c9175fe3_48 499999, check_1546c9175fe3_48 500000, check_1546c9175fe3_48 2000000, check_1546c9175fe3_48 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文
第四十九条　违反本条例第十九条规定，未经批准占用边沟，未按照公路工程技术标准重建排水设施或者重建排水设施不符合公路工程技术标准的，交通运输综合执法机构应当责令改正，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_1546c9175fe3_49 := inBand 500000 3000000
theorem rule_1546c9175fe3_49 (fen : Nat) :
    check_1546c9175fe3_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_1546c9175fe3_49 499999, check_1546c9175fe3_49 500000, check_1546c9175fe3_49 3000000, check_1546c9175fe3_49 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文
第十四条　律师根据案情的需要，可以书面申请人民检察院、人民法院收集、调取证据，或者申请人民法院通知证人出庭作证。
人民检察院、人民法院对律师的申请，应当在七日内给予是否同意的答复。不同意的，应当书面说明理由。
根据律师申请收集、调取的证据，人民检察院、人民法院应当及时告知提出申请的律师。
日数余量 · 「七日内」
-/
def check_24e6fb19d3e7_14 := remaining .day 7
theorem rule_24e6fb19d3e7_14 (used : Nat) :
    (∃ r : Int, check_24e6fb19d3e7_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_24e6fb19d3e7_14 .day 6, check_24e6fb19d3e7_14 .day 7, check_24e6fb19d3e7_14 .day 8, check_24e6fb19d3e7_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文
第二十四条　违反本规定第六条规定，律师事务所为没有取得律师执业证书的人员出具律师身份证明的，由设区的市人民政府司法行政部门给予警告，可以处一万元以上五万元以下的罚款；有违法所得的，没收违法所得；情节严重的，给予停业整顿一个月以上六个月以下的处罚。
律师事务所因前款违法行为受到处罚的，对其负责人视情节轻重，给予警告或者处二千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_24e6fb19d3e7_24 := inBand 1000000 5000000
theorem rule_24e6fb19d3e7_24 (fen : Nat) :
    check_24e6fb19d3e7_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_24e6fb19d3e7_24 999999, check_24e6fb19d3e7_24 1000000, check_24e6fb19d3e7_24 5000000, check_24e6fb19d3e7_24 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文
第二十五条　违反本规定第七条第二款规定，律师擅自将受委托的事项转交他人办理的，由设区的市人民政府司法行政部门给予警告，可以处二千元以上一万元以下的罚款；有违法所得的，没收违法所得；情节严重的，给予停止执业三个月以上六个月以下的处罚。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_24e6fb19d3e7_25 := inBand 200000 1000000
theorem rule_24e6fb19d3e7_25 (fen : Nat) :
    check_24e6fb19d3e7_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_24e6fb19d3e7_25 199999, check_24e6fb19d3e7_25 200000, check_24e6fb19d3e7_25 1000000, check_24e6fb19d3e7_25 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文
第二十七条　违反本规定第十二条规定，律师会见在押的犯罪嫌疑人、被告人时，向犯罪嫌疑人、被告人传递信件、钱物或者将通讯工具提供给犯罪嫌疑人、被告人使用，尚未构成犯罪的，由设区的市人民政府司法行政部门给予停止执业六个月以上一年以下的处罚，可以处五千元以上二万元以下的罚款；有违法所得的，没收违法所得；情节严重的，由省人民政府司法行政部门吊销其律师执业证书。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_24e6fb19d3e7_27 := inBand 500000 2000000
theorem rule_24e6fb19d3e7_27 (fen : Nat) :
    check_24e6fb19d3e7_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_24e6fb19d3e7_27 499999, check_24e6fb19d3e7_27 500000, check_24e6fb19d3e7_27 2000000, check_24e6fb19d3e7_27 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文
第二十九条　本规定自2013年9月1日起施行。
施行日 · 「本规定自2013年9月1日起施行。」
-/
def check_24e6fb19d3e7_29 := reached 20130901
theorem rule_24e6fb19d3e7_29 (d : Nat) (h : check_24e6fb19d3e7_29 d) (later : Nat) (le : d ≤ later) :
    check_24e6fb19d3e7_29 later := reached_later h le
example : ¬ check_24e6fb19d3e7_29 20130831 ∧ check_24e6fb19d3e7_29 20130901 := by
  unfold check_24e6fb19d3e7_29 reached
  decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文
第六十六条　违反本条例规定，养老机构有下列行为之一的，由县级以上人民政府民政部门责令限期改正，给予警告；情节严重的，处以五千元以上三万元以下的罚款：
（一）未与老年人或者其代理人签订养老服务协议的；
（二）未按照国家和省规定的有关标准和规范开展服务的；
（三）暂停、终止养老服务时未按照规定安置入住老年人的；
（四）歧视、恐吓、谩骂、侮辱、殴打、虐待、遗弃老年人的；
（五）法律、法规规定的其他侵害老年人合法权益的行为。
养老机构工作人员违反本条例规定的，依法给予处理。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_11ce53b2c413_66 := inBand 500000 3000000
theorem rule_11ce53b2c413_66 (fen : Nat) :
    check_11ce53b2c413_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_11ce53b2c413_66 499999, check_11ce53b2c413_66 500000, check_11ce53b2c413_66 3000000, check_11ce53b2c413_66 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文
第六十八条　违反本条例规定，各级人民政府有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定标准规划配置养老服务设施、安排养老服务设施土地利用年度计划的；
（二）未按照规定履行监督管理职责，造成不良后果的；
（三）未按照规定落实养老服务扶持、优惠政策的；
（四）对接到的投诉、举报，未及时核实处理的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，各级人民政府有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_11ce53b2c413_68 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_11ce53b2c413_68 (x1 x2 x3 x4 x5 : Bool) :
    check_11ce53b2c413_68 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_11ce53b2c413_68, and_assoc]
example : (check_11ce53b2c413_68 false false false false false, check_11ce53b2c413_68 false false false false true, check_11ce53b2c413_68 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文
第七十一条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_11ce53b2c413_71 := reached 20221201
theorem rule_11ce53b2c413_71 (d : Nat) (h : check_11ce53b2c413_71 d) (later : Nat) (le : d ≤ later) :
    check_11ce53b2c413_71 later := reached_later h le
example : ¬ check_11ce53b2c413_71 20221130 ∧ check_11ce53b2c413_71 20221201 := by
  unfold check_11ce53b2c413_71 reached
  decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文
第十九条　经内部审计，被审计对象有下列情形之一，由单位依照法律、法规规定移交有关机关依法处理：
（一）偷税、逃税；
（二）隐瞒、截留收入和利润；
（三）挤占、挪用专项资金；
（四）不依法设置会计账簿或者私设会计账簿，私存私放公款；
（五）编制虚假财务会计报告；
（六）浪费国家资金或者造成国家资金流失；
（七）违反财经法律、法规的其他情形。
任一情形 · 「经内部审计，被审计对象有下列情形之一，由单位依照法律、法规规定移交有关机关依法处理：」
-/
def check_403083af73ea_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_403083af73ea_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_403083af73ea_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_403083af73ea_19, and_assoc]
example : (check_403083af73ea_19 false false false false false false false, check_403083af73ea_19 false false false false false false true, check_403083af73ea_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文
第二十九条　被审计对象有下列情形之一的，由单位主要负责人或者权力机构责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）拒绝接受或者不配合内部审计工作的；
（二）拒绝、拖延提供与内部审计事项有关的资料，或者提供资料不真实、不完整的；
（三）拒绝执行审计结论的。
任一情形 · 「被审计对象有下列情形之一的，由单位主要负责人或者权力机构责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_403083af73ea_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_403083af73ea_29 (x1 x2 x3 : Bool) :
    check_403083af73ea_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_403083af73ea_29, and_assoc]
example : (check_403083af73ea_29 false false false, check_403083af73ea_29 false false true, check_403083af73ea_29 true false false) =
    (false, true, true) := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文
第三十条　内部审计机构有下列情形之一，未构成犯罪的，由单位主要负责人或者权力机构责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）隐瞒审计查出的问题或者提供虚假审计结论的；
（二）泄露国家秘密或者泄露被审计对象商业秘密的；
（三）滥用职权、徇私舞弊、玩忽职守的；
（四）违反法律、法规规定的其他情形。
任一情形 · 「内部审计机构有下列情形之一，未构成犯罪的，由单位主要负责人或者权力机构责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_403083af73ea_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_403083af73ea_30 (x1 x2 x3 x4 : Bool) :
    check_403083af73ea_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_403083af73ea_30, and_assoc]
example : (check_403083af73ea_30 false false false false, check_403083af73ea_30 false false false true, check_403083af73ea_30 true false false false) =
    (false, true, true) := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文
第三十一条　单位主要负责人或者权力机构的有关责任人有下列情形之一，未构成犯罪的，由有权机关依法给予处分：
（一）打击、报复、陷害内部审计人员的；
（二）授意、指使、强令内部审计机构或者内部审计人员出具违反法律、法规规定的审计结论的；
（三）违反法律、法规规定的其他情形。
任一情形 · 「单位主要负责人或者权力机构的有关责任人有下列情形之一，未构成犯罪的，由有权机关依法给予处分：」
-/
def check_403083af73ea_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_403083af73ea_31 (x1 x2 x3 : Bool) :
    check_403083af73ea_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_403083af73ea_31, and_assoc]
example : (check_403083af73ea_31 false false false, check_403083af73ea_31 false false true, check_403083af73ea_31 true false false) =
    (false, true, true) := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文
第三十三条　本条例自2012年1月1日起施行。
施行日 · 「本条例自2012年1月1日起施行。」
-/
def check_403083af73ea_33 := reached 20120101
theorem rule_403083af73ea_33 (d : Nat) (h : check_403083af73ea_33 d) (later : Nat) (le : d ≤ later) :
    check_403083af73ea_33 later := reached_later h le
example : ¬ check_403083af73ea_33 20111231 ∧ check_403083af73ea_33 20120101 := by
  unfold check_403083af73ea_33 reached
  decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文
第三十八条　违反本条例第九条第一款规定，未取得农业机械维修技术合格证从事农业机械维修活动的，由县级以上地方人民政府农业机械行政主管部门责令停止维修活动，可并处500元以上1000元以下的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_ad99656251ee_38 := inBand 50000 100000
theorem rule_ad99656251ee_38 (fen : Nat) :
    check_ad99656251ee_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_ad99656251ee_38 49999, check_ad99656251ee_38 50000, check_ad99656251ee_38 100000, check_ad99656251ee_38 100001) =
    (false, true, true, false) := by decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文
第三十九条　违反本条例第二十条第一款规定，未取得驾驶培训许可证擅自从事拖拉机驾驶培训活动的，由县级以上地方人民政府农业机械行政主管部门责令停止培训活动，没收违法所得，并处以违法所得1倍以上3倍以下的罚款；没有违法所得的，处以2000元以上1万元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_ad99656251ee_39 := inBand 200000 1000000
theorem rule_ad99656251ee_39 (fen : Nat) :
    check_ad99656251ee_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ad99656251ee_39 199999, check_ad99656251ee_39 200000, check_ad99656251ee_39 1000000, check_ad99656251ee_39 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文
第四十一条　违反本条例第三十三条规定，未取得驾驶证、未参加驾驶证审验或者驾驶证被依法吊销、暂扣期间，在道路外驾驶拖拉机、联合收割机的，由县级以上农机监理机构处以200元以下的罚款；在道路上驾驶拖拉机、联合收割机的，由公安机关交通管理部门处以200元以上500元以下的罚款。
罚款区间 · 「200元以上500元以下的罚款」
-/
def check_ad99656251ee_41 := inBand 20000 50000
theorem rule_ad99656251ee_41 (fen : Nat) :
    check_ad99656251ee_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ad99656251ee_41 19999, check_ad99656251ee_41 20000, check_ad99656251ee_41 50000, check_ad99656251ee_41 50001) =
    (false, true, true, false) := by decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文
第四十二条　在道路外驾驶拖拉机、联合收割机的驾驶人员有下列行为之一的，由县级以上农机监理机构按照下列规定处罚：
（一）未随身携带行驶证、驾驶证驾驶拖拉机、联合收割机的，责令停止使用，通知当事人提供相应证件；
（二）伪造、变造或者使用伪造、变造的拖拉机、联合收割机有关证件、标志的，收缴伪造、变造的证件、标志，责令停止使用，可并处200元以下罚款；
（三）饮酒或者服用国家管制的精神药品或者麻醉药品后驾驶、操作拖拉机、联合收割机的，责令停止使用至上述状态消除，可并处200元以下的罚款。
任一情形 · 「在道路外驾驶拖拉机、联合收割机的驾驶人员有下列行为之一的，由县级以上农机监理机构按照下列规定处罚：」
-/
def check_ad99656251ee_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ad99656251ee_42 (x1 x2 x3 : Bool) :
    check_ad99656251ee_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ad99656251ee_42, and_assoc]
example : (check_ad99656251ee_42 false false false, check_ad99656251ee_42 false false true, check_ad99656251ee_42 true false false) =
    (false, true, true) := by decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文
第四十三条　上道路行驶的拖拉机、联合收割机驾驶人员有下列行为之一的，由公安机关交通管理部门按照下列规定处罚：
（一）未随身携带行驶证、驾驶证驾驶拖拉机、联合收割机的，暂扣拖拉机、联合收割机，通知当事人提供相应证件。当事人提供相应证件的，应当及时退还拖拉机、联合收割机；
（二）伪造、变造或者使用伪造、变造的拖拉机、联合收割机有关证件、标志的，收缴伪造、变造的证件、标志，暂扣拖拉机、联合收割机，并处以200元以上500元以下的罚款；当事人补办相应手续的，应当及时退还拖拉机、联合收割机。
罚款区间 · 「200元以上500元以下的罚款」
-/
def check_ad99656251ee_43 := inBand 20000 50000
theorem rule_ad99656251ee_43 (fen : Nat) :
    check_ad99656251ee_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ad99656251ee_43 19999, check_ad99656251ee_43 20000, check_ad99656251ee_43 50000, check_ad99656251ee_43 50001) =
    (false, true, true, false) := by decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文
第四十六条　本条例自2006年3月1日起施行。
施行日 · 「本条例自2006年3月1日起施行。」
-/
def check_ad99656251ee_46 := reached 20060301
theorem rule_ad99656251ee_46 (d : Nat) (h : check_ad99656251ee_46 d) (later : Nat) (le : d ≤ later) :
    check_ad99656251ee_46 later := reached_later h le
example : ¬ check_ad99656251ee_46 20060228 ∧ check_ad99656251ee_46 20060301 := by
  unfold check_ad99656251ee_46 reached
  decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第四十一条　违反本条例第十六条第二款第六项规定，使用危害人体健康的物品对农产品进行清洗、整理、加工、保鲜、包装、贮存的，由县级以上人民政府农业农村主管部门责令停止销售，对被污染的农产品进行无害化处理，对不能进行无害化处理的，予以监督销毁；没收违法所得，并处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a962fe5dc407_41 := inBand 200000 2000000
theorem rule_a962fe5dc407_41 (fen : Nat) :
    check_a962fe5dc407_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a962fe5dc407_41 199999, check_a962fe5dc407_41 200000, check_a962fe5dc407_41 2000000, check_a962fe5dc407_41 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第四十二条　违反本条例第十七条、第二十二条规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正，处以五百元以上二千元以下的罚款：
（一）农业投入品销售者伪造或者未按照规定建立、保存农业投入品销售记录的；
（二）农产品生产企业、农民专业合作社、家庭农场以及其他农民专业合作经济组织伪造或者未按照规定建立、保存农产品生产记录的。
任一情形 · 「违反本条例第十七条、第二十二条规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正，处以五百元以上二千元以下的罚款：」
-/
def check_a962fe5dc407_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a962fe5dc407_42 (x1 x2 : Bool) :
    check_a962fe5dc407_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a962fe5dc407_42]
example : (check_a962fe5dc407_42 false false, check_a962fe5dc407_42 false true, check_a962fe5dc407_42 true false) =
    (false, true, true) := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第四十三条　违反本条例第十九条规定，农业投入品批发市场的开办者未履行规定义务的，由县级以上人民政府市场监督管理部门处以一万元以上五万元以下的罚款；情节严重的，责令停业整顿；造成严重后果的，吊销营业执照。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a962fe5dc407_43 := inBand 1000000 5000000
theorem rule_a962fe5dc407_43 (fen : Nat) :
    check_a962fe5dc407_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a962fe5dc407_43 999999, check_a962fe5dc407_43 1000000, check_a962fe5dc407_43 5000000, check_a962fe5dc407_43 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第四十五条　违反本条例第二十六条第一款第一项规定，农产品批发市场、商场（超市）、专卖店、仓储、配送中心的开办者未签订食用农产品质量安全协议的，由县级以上人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处一万元以上三万元以下的罚款。
违反本条例第二十六条第一款第二项、第三项规定，农产品批发市场、商场（超市）、专卖店、仓储、配送中心的开办者未查验食用农产品相关证明，或者未对食用农产品经营场地及使用的设施设备定期消毒的，由县级以上人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款。
违反本条例第二十六条第一款第四项规定，农产品批发市场的开办者未履行报告义务的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得，处五万元以上二十万元以下罚款；造成严重后果的，责令停业，直至由原发证部门吊销许可证；使消费者的合法权益受到损害的，应当与农产品销售者承担连带责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_a962fe5dc407_45 := inBand 1000000 3000000
theorem rule_a962fe5dc407_45 (fen : Nat) :
    check_a962fe5dc407_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a962fe5dc407_45 999999, check_a962fe5dc407_45 1000000, check_a962fe5dc407_45 3000000, check_a962fe5dc407_45 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第四十六条　违反本条例第二十八条第一款第一项规定，食用农产品销售者未在固定摊位、专柜悬挂标示牌的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上一万元以下罚款。
违反本条例第二十八条第一款第二项规定，食用农产品销售者清洗、整理、加工、保鲜、包装、贮存农产品不符合农产品质量安全要求的，由市场监督管理部门责令停止销售，对被污染的农产品进行无害化处理，对不能进行无害化处理的，予以监督销毁；没收违法所得，处五千元以上二万元以下的罚款。
违反本条例第二十八条第一款第三项规定，食用农产品销售者发现销售的农产品可能对人体健康和生命安全造成损害，没有停止销售的，由市场监督管理部门责令停止销售，可以处五千元以上二万元以下罚款。
违反本条例第二十八条第二款规定，食用农产品销售企业、个体工商户未建立进货记录的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a962fe5dc407_46 := inBand 500000 1000000
theorem rule_a962fe5dc407_46 (fen : Nat) :
    check_a962fe5dc407_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a962fe5dc407_46 499999, check_a962fe5dc407_46 500000, check_a962fe5dc407_46 1000000, check_a962fe5dc407_46 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第四十七条　违反本条例第二十九条规定，有关食用农产品销售企业伪造或者未按照规定建立、保存农产品销售记录的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
有关农民专业合作社、家庭农场以及其他农民专业合作经济组织伪造或者未按照规定建立、保存农产品销售记录的，由县级以上人民政府农业农村主管部门责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_a962fe5dc407_47 := inBand 500000 5000000
theorem rule_a962fe5dc407_47 (fen : Nat) :
    check_a962fe5dc407_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a962fe5dc407_47 499999, check_a962fe5dc407_47 500000, check_a962fe5dc407_47 5000000, check_a962fe5dc407_47 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文
第三十九条　本条例自1998年10月1日起施行。
施行日 · 「本条例自1998年10月1日起施行。」
-/
def check_4d620c48defe_39 := reached 19981001
theorem rule_4d620c48defe_39 (d : Nat) (h : check_4d620c48defe_39 d) (later : Nat) (le : d ≤ later) :
    check_4d620c48defe_39 later := reached_later h le
example : ¬ check_4d620c48defe_39 19980930 ∧ check_4d620c48defe_39 19981001 := by
  unfold check_4d620c48defe_39 reached
  decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文
第二十三条　在凌家滩遗址保护范围和建设控制地带内禁止下列行为：
（一）盗掘、哄抢、私分、非法买卖文物；
（二）发现文物后藏匿不报或者拒不上交；
（三）取土、打井、挖建沟渠池塘、深翻土地；
（四）建坟、修墓；
（五）擅自移动、涂污、损坏、拆除保护标志和界桩等文物保护设施；
（六）燃放烟花爆竹，焚烧祭祀品、树叶、荒草、秸秆、垃圾等；
（七）倾倒、排放污染物；
（八）其他有损遗址的行为。
禁止行为 · 「在凌家滩遗址保护范围和建设控制地带内禁止下列行为：」
-/
def check_a3468dc7078a_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a3468dc7078a_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a3468dc7078a_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a3468dc7078a_23, and_assoc]
example : (check_a3468dc7078a_23 false false false false false false false false, check_a3468dc7078a_23 false false false false false false false true, check_a3468dc7078a_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文
第二十四条　违反本条例第十二条规定，未经批准在凌家滩遗址保护范围和建设控制地带内进行建设活动的，由马鞍山市人民政府文物行政部门责令建设单位拆除违法建筑，恢复原状，处一万元以上五万元以下罚款；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a3468dc7078a_24 := inBand 1000000 5000000
theorem rule_a3468dc7078a_24 (fen : Nat) :
    check_a3468dc7078a_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3468dc7078a_24 999999, check_a3468dc7078a_24 1000000, check_a3468dc7078a_24 5000000, check_a3468dc7078a_24 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文
第二十六条　违反本条例第二十三条第三项、第四项规定，取土、打井、挖建沟渠池塘、深翻土地、建坟、修墓的，由含山县人民政府文物行政部门责令改正、恢复原状，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a3468dc7078a_26 := inBand 100000 500000
theorem rule_a3468dc7078a_26 (fen : Nat) :
    check_a3468dc7078a_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a3468dc7078a_26 99999, check_a3468dc7078a_26 100000, check_a3468dc7078a_26 500000, check_a3468dc7078a_26 500001) =
    (false, true, true, false) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文
第二十七条　违反本条例第二十三条第五项规定，擅自移动、涂污、损坏、拆除保护标志和界桩等文物保护设施的，由凌家滩遗址保护管理机构责令改正、恢复原状、赔偿损失，处五十元以上两百元以下罚款。
罚款区间 · 「五十元以上两百元以下罚款」
-/
def check_a3468dc7078a_27 := inBand 5000 20000
theorem rule_a3468dc7078a_27 (fen : Nat) :
    check_a3468dc7078a_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a3468dc7078a_27 4999, check_a3468dc7078a_27 5000, check_a3468dc7078a_27 20000, check_a3468dc7078a_27 20001) =
    (false, true, true, false) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文
第二十八条　违反本条例第二十三条第六项规定，在凌家滩遗址保护范围内燃放烟花爆竹，焚烧祭祀品、树叶、荒草、秸秆、垃圾等的，由凌家滩遗址保护管理机构责令停止，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_a3468dc7078a_28 := inBand 50000 200000
theorem rule_a3468dc7078a_28 (fen : Nat) :
    check_a3468dc7078a_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a3468dc7078a_28 49999, check_a3468dc7078a_28 50000, check_a3468dc7078a_28 200000, check_a3468dc7078a_28 200001) =
    (false, true, true, false) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文
第三十三条　本条例自2016年5月1日起施行。
施行日 · 「本条例自2016年5月1日起施行。」
-/
def check_a3468dc7078a_33 := reached 20160501
theorem rule_a3468dc7078a_33 (d : Nat) (h : check_a3468dc7078a_33 d) (later : Nat) (le : d ≤ later) :
    check_a3468dc7078a_33 later := reached_later h le
example : ¬ check_a3468dc7078a_33 20160430 ∧ check_a3468dc7078a_33 20160501 := by
  unfold check_a3468dc7078a_33 reached
  decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文
第十七条　专业性劳动人事争议调解组织可以根据当事人的申请或者征得当事人同意后开展调解，也可以接受劳动人事争议仲裁委员会（以下简称仲裁委员会）、人民法院的委派、委托、邀请开展调解。
专业性劳动人事争议调解组织应当自受理调解申请之日起十五日内结束调解。经双方当事人同意，可以延长。法律、行政法规另有规定的，从其规定。
日数余量 · 「自受理调解申请之日起十五日内」
-/
def check_5546a2343297_17 := remaining .day 15
theorem rule_5546a2343297_17 (used : Nat) :
    (∃ r : Int, check_5546a2343297_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5546a2343297_17 .day 14, check_5546a2343297_17 .day 15, check_5546a2343297_17 .day 16, check_5546a2343297_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文
第三十一条　仲裁参与人和其他人员参加仲裁活动，不得有下列行为：
（一）干扰仲裁活动，违反仲裁庭纪律，以暴力、威胁或者其他方法阻碍仲裁工作人员执行职务；
（二）故意损毁仲裁庭笔录等仲裁文书；
（三）对仲裁工作人员、当事人和其他仲裁参与人进行侮辱、诽谤、诬陷、殴打或者打击报复；
（四）其他妨害仲裁活动的行为。
禁止行为 · 「仲裁参与人和其他人员参加仲裁活动，不得有下列行为：」
-/
def check_5546a2343297_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5546a2343297_31 (x1 x2 x3 x4 : Bool) :
    check_5546a2343297_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5546a2343297_31, and_assoc]
example : (check_5546a2343297_31 false false false false, check_5546a2343297_31 false false false true, check_5546a2343297_31 true false false false) =
    (false, true, true) := by decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文
第四十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_5546a2343297_42 := reached 20260501
theorem rule_5546a2343297_42 (d : Nat) (h : check_5546a2343297_42 d) (later : Nat) (le : d ≤ later) :
    check_5546a2343297_42 later := reached_later h le
example : ¬ check_5546a2343297_42 20260430 ∧ check_5546a2343297_42 20260501 := by
  unfold check_5546a2343297_42 reached
  decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文
第四十二条　有下列情形之一的，由劳动行政部门责令改正，逾期不改的，处以3000元以上10000元以下的罚款；情节严重的，可提请县级以上人民政府决定停产整顿，并追究有关领导和责任人的责任：
（一）建筑施工现场安全设施不符合国家规定的；
（二）有易燃易爆物品等危险场所未配备防火防爆设施，或者配备的器材不符合国家规定的；
（三）有毒有害作业场所未按规定定期检测的；作业场所的粉尘、毒物等职业危害超过国家标准，未按规定治理的，或者转移尘毒危害的；
（四）用人单位未按规定向劳动者提供必要的劳动防护用品或提供的劳动防护用品不符合国家标准的。
罚款区间 · 「3000元以上10000元以下的罚款」
-/
def check_4c8391f57392_42 := inBand 300000 1000000
theorem rule_4c8391f57392_42 (fen : Nat) :
    check_4c8391f57392_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_4c8391f57392_42 299999, check_4c8391f57392_42 300000, check_4c8391f57392_42 1000000, check_4c8391f57392_42 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文
第四十三条　有下列情形之一的，劳动行政部门应当对用人单位给予警告，责令其限期改正，逾期不改的，可处以1000元以上3000元以下的罚款，并追究有关领导人的责任：
（一）使用特种作业人员未取得特种作业资格独立上岗作业的；
（二）使用人员未按规定进行职业性健康检查的；
（三）违反国家有关工作时间规定的。
任一情形 · 「有下列情形之一的，劳动行政部门应当对用人单位给予警告，责令其限期改正，逾期不改的，可处以1000元以上3000元以下的罚款，并追究有关领导人的责任：」
-/
def check_4c8391f57392_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4c8391f57392_43 (x1 x2 x3 : Bool) :
    check_4c8391f57392_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4c8391f57392_43, and_assoc]
example : (check_4c8391f57392_43 false false false, check_4c8391f57392_43 false false true, check_4c8391f57392_43 true false false) =
    (false, true, true) := by decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文
第四十四条　用人单位违反女职工和未成年工劳动保护规定，侵害其合法权益的，劳动行政部门应予警告，责令改正，并可按侵害女职工或未成年工人次处以500元以上2000元以下的罚款，有关领导和责任人员构成犯罪的，依法追究其刑事责任。
对女职工或者未成年工造成损害的，应当承担赔偿责任。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def check_4c8391f57392_44 := inBand 50000 200000
theorem rule_4c8391f57392_44 (fen : Nat) :
    check_4c8391f57392_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4c8391f57392_44 49999, check_4c8391f57392_44 50000, check_4c8391f57392_44 200000, check_4c8391f57392_44 200001) =
    (false, true, true, false) := by decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文
第四十六条　用人单位违反本条例规定，造成职工重伤事故的，由县以上劳动行政部门处以1000元以上5000元以下的罚款；造成职工死亡事故的，处以5000元以上20000元以下的罚款，并应提请同级人民政府或上级有关部门逐级追究有关单位领导渎职责任和责任人的责任，根据情节轻重给予行政处分；构成犯罪的，依法追究其刑事责任。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_4c8391f57392_46 := inBand 100000 500000
theorem rule_4c8391f57392_46 (fen : Nat) :
    check_4c8391f57392_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4c8391f57392_46 99999, check_4c8391f57392_46 100000, check_4c8391f57392_46 500000, check_4c8391f57392_46 500001) =
    (false, true, true, false) := by decide

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文
第十四条　受赠人接受捐赠后，应当在十五日内将下列材料报县级以上人民政府侨务部门和有关主管部门备案：
（一）捐赠人提交的捐赠意愿书；
（二）捐赠财产登记表；
（三）受赠人主管部门的审核意见。
捐赠人捐赠兴建公益事业工程项目的，受赠人还应当提交兴建公益事业工程项目的捐赠协议。
日数余量 · 「十五日内」
-/
def check_0cd88a91fe5b_14 := remaining .day 15
theorem rule_0cd88a91fe5b_14 (used : Nat) :
    (∃ r : Int, check_0cd88a91fe5b_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0cd88a91fe5b_14 .day 14, check_0cd88a91fe5b_14 .day 15, check_0cd88a91fe5b_14 .day 16, check_0cd88a91fe5b_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文
第十六条　捐赠人对捐赠财产的使用、管理、增值等情况有查询、建议、监督的权利。对捐赠人的查询，受赠人应当在十五日内如实答复。
捐赠人认为受赠人对其捐赠财产的使用、管理情况有违背其捐赠意愿的，可以进行投诉。县级以上人民政府侨务部门以及与捐赠有关主管部门接到投诉后，应当及时调查处理，并在三十日内向捐赠人反馈调查处理情况。
日数余量 · 「十五日内」
-/
def check_0cd88a91fe5b_16 := remaining .day 15
theorem rule_0cd88a91fe5b_16 (used : Nat) :
    (∃ r : Int, check_0cd88a91fe5b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0cd88a91fe5b_16 .day 14, check_0cd88a91fe5b_16 .day 15, check_0cd88a91fe5b_16 .day 16, check_0cd88a91fe5b_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第十二条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。
有下列情形之一的，不属于前款规定的不正当竞争行为：
（一）销售鲜活商品；
（二）处理有效期限即将到期的商品或者其他积压的商品；
（三）季节性降价；
（四）因清偿债务、转产、歇业而降价销售商品。
任一情形 · 「有下列情形之一的，不属于前款规定的不正当竞争行为：」
-/
def check_9dac0ab1fb2e_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9dac0ab1fb2e_12 (x1 x2 x3 x4 : Bool) :
    check_9dac0ab1fb2e_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9dac0ab1fb2e_12, and_assoc]
example : (check_9dac0ab1fb2e_12 false false false false, check_9dac0ab1fb2e_12 false false false true, check_9dac0ab1fb2e_12 true false false false) =
    (false, true, true) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第二十三条　经营者的合法权益受到不正当竞争行为侵害时，有权向监督检查部门投诉；监督检查部门收到当事人的投诉后，应当在10日内作出是否受理的决定，并通知当事人。监督检查部门对决定受理的投诉，应当在法律、法规规定的期限内作出处理。
日数余量 · 「10日内」
-/
def check_9dac0ab1fb2e_23 := remaining .day 10
theorem rule_9dac0ab1fb2e_23 (used : Nat) :
    (∃ r : Int, check_9dac0ab1fb2e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9dac0ab1fb2e_23 .day 9, check_9dac0ab1fb2e_23 .day 10, check_9dac0ab1fb2e_23 .day 11, check_9dac0ab1fb2e_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第三十条　经营者违反本条例第十条第一款规定利用广告等手段作虚假宣传的，由监督检查部门责令停止违法行为，并可根据情节处以一万元以上二十万元以下罚款。
广告经营者违反本条例第十条第二款规定代理、设计、制作、发布虚假广告的，由监督检查部门责令停止违法行为，没收广告费用，并可根据情节处以广告费用一倍以上五倍以下的罚款；情节严重的，依法停止其广告业务。
罚款区间 · 「一万元以上二十万元以下罚款」
-/
def check_9dac0ab1fb2e_30 := inBand 1000000 20000000
theorem rule_9dac0ab1fb2e_30 (fen : Nat) :
    check_9dac0ab1fb2e_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_9dac0ab1fb2e_30 999999, check_9dac0ab1fb2e_30 1000000, check_9dac0ab1fb2e_30 20000000, check_9dac0ab1fb2e_30 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第三十五条　经营者违反本条例第十六条规定采用财物或者其他手段进行贿赂以销售或购买商品的，由监督检查部门根据情节处以一万元以上二十万元以下的罚款，有违法所得的，予以没收；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上二十万元以下的罚款」
-/
def check_9dac0ab1fb2e_35 := inBand 1000000 20000000
theorem rule_9dac0ab1fb2e_35 (fen : Nat) :
    check_9dac0ab1fb2e_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_9dac0ab1fb2e_35 999999, check_9dac0ab1fb2e_35 1000000, check_9dac0ab1fb2e_35 20000000, check_9dac0ab1fb2e_35 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第三十六条　经营者违反本条例第十七条规定侵犯商业秘密的，由监督检查部门责令停止违法行为，并可根据情节处以一万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上二十万元以下的罚款」
-/
def check_9dac0ab1fb2e_36 := inBand 1000000 20000000
theorem rule_9dac0ab1fb2e_36 (fen : Nat) :
    check_9dac0ab1fb2e_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_9dac0ab1fb2e_36 999999, check_9dac0ab1fb2e_36 1000000, check_9dac0ab1fb2e_36 20000000, check_9dac0ab1fb2e_36 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第三十七条　投标者和招标者违反本条例第十八条规定相互串通、排挤其他竞争对手的，其中标无效。监督检查部门可根据情节处以一万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上二十万元以下的罚款」
-/
def check_9dac0ab1fb2e_37 := inBand 1000000 20000000
theorem rule_9dac0ab1fb2e_37 (fen : Nat) :
    check_9dac0ab1fb2e_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_9dac0ab1fb2e_37 999999, check_9dac0ab1fb2e_37 1000000, check_9dac0ab1fb2e_37 20000000, check_9dac0ab1fb2e_37 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第三十八条　公用企业或者其他依法具有独占地位的经营者违反本条例第十九条规定利用自己特有的地位排挤其他竞争对手的，由省或者设区的市监督检查部门责令停止违法行为，并可根据情节处以五万元以上二十万元以下的罚款。被指定的经营者借此销售质次价高的商品或者滥收费用的，由监督检查部门没收违法所得，并可根据情节处以违法所得一倍以上三倍以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_9dac0ab1fb2e_38 := inBand 5000000 20000000
theorem rule_9dac0ab1fb2e_38 (fen : Nat) :
    check_9dac0ab1fb2e_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9dac0ab1fb2e_38 4999999, check_9dac0ab1fb2e_38 5000000, check_9dac0ab1fb2e_38 20000000, check_9dac0ab1fb2e_38 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第四十五条　本条例自1998年1月1日起施行。
施行日 · 「本条例自1998年1月1日起施行。」
-/
def check_9dac0ab1fb2e_45 := reached 19980101
theorem rule_9dac0ab1fb2e_45 (d : Nat) (h : check_9dac0ab1fb2e_45 d) (later : Nat) (le : d ≤ later) :
    check_9dac0ab1fb2e_45 later := reached_later h le
example : ¬ check_9dac0ab1fb2e_45 19971231 ∧ check_9dac0ab1fb2e_45 19980101 := by
  unfold check_9dac0ab1fb2e_45 reached
  decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第十八条　禁止下列损害古树名木的行为：
（一）砍伐；
（二）擅自移植；
（三）刻划、钉钉、剥损树皮、掘根、攀树、折枝、悬挂物品或者以古树名木为支撑物；
（四）在距离古树名木树冠垂直投影5米范围内取土、采石、挖砂、烧火、排烟以及堆放和倾倒有毒有害物品；
（五）危害古树名木正常生长的其他行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_9b05e902156a_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9b05e902156a_18 (x1 x2 x3 x4 x5 : Bool) :
    check_9b05e902156a_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9b05e902156a_18, and_assoc]
example : (check_9b05e902156a_18 false false false false false, check_9b05e902156a_18 false false false false true, check_9b05e902156a_18 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第十九条　建设项目影响古树名木正常生长的，建设单位应当在施工前制定古树名木保护方案，并按照古树名木保护级别报相应的林业、城市绿化行政主管部门审查。林业、城市绿化行政主管部门应当在收到保护方案后10日内作出审查决定，符合养护技术规范的，经审查同意后，由本级人民政府批准。
古树名木保护方案未经批准，建设单位不得开工建设。
日数余量 · 「10日内」
-/
def check_9b05e902156a_19 := remaining .day 10
theorem rule_9b05e902156a_19 (used : Nat) :
    (∃ r : Int, check_9b05e902156a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9b05e902156a_19 .day 9, check_9b05e902156a_19 .day 10, check_9b05e902156a_19 .day 11, check_9b05e902156a_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第二十一条　移植古树名木，应当按照古树名木保护级别向相应的林业、城市绿化行政主管部门提出移植申请，并提交下列材料：
（一）移植申请书；
（二）移植方案；
（三）移入地有关单位或者个人出具的养护责任承诺书。
林业、城市绿化行政主管部门受理移植申请后，应当组织有关专家对移植方案的可行性进行论证，并在30日内审核完毕。经审核同意后，由有权机关依法批准；审核不同意或者不予批准的，应当书面告知申请人并说明理由。
日数余量 · 「30日内」
-/
def check_9b05e902156a_21 := remaining .day 30
theorem rule_9b05e902156a_21 (used : Nat) :
    (∃ r : Int, check_9b05e902156a_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9b05e902156a_21 .day 29, check_9b05e902156a_21 .day 30, check_9b05e902156a_21 .day 31, check_9b05e902156a_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第二十三条　古树名木死亡的，养护责任单位或者个人应当按照古树名木保护级别，及时报告相应的林业、城市绿化行政主管部门。林业、城市绿化行政主管部门应当在接到报告后5日内组织专业技术人员进行确认，查明原因和责任后注销登记，并报本级人民政府绿化委员会备案。
任何单位和个人不得擅自处理未经林业、城市绿化行政主管部门确认死亡的古树名木。
经林业、城市绿化行政主管部门确认死亡的古树名木具有景观价值的，可以采取相应措施处理后予以保护。
日数余量 · 「5日内」
-/
def check_9b05e902156a_23 := remaining .day 5
theorem rule_9b05e902156a_23 (used : Nat) :
    (∃ r : Int, check_9b05e902156a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9b05e902156a_23 .day 4, check_9b05e902156a_23 .day 5, check_9b05e902156a_23 .day 6, check_9b05e902156a_23 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第二十五条　违反本条例第十二条第二款规定，古树名木养护责任单位或者个人因养护不善致使古树名木损伤的，由县级以上人民政府林业、城市绿化行政主管部门责令改正，并在林业、城市绿化行政主管部门的指导下采取相应的救治措施；拒不采取救治措施的，由林业、城市绿化行政主管部门予以救治，并可处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_9b05e902156a_25 := inBand 100000 500000
theorem rule_9b05e902156a_25 (fen : Nat) :
    check_9b05e902156a_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9b05e902156a_25 99999, check_9b05e902156a_25 100000, check_9b05e902156a_25 500000, check_9b05e902156a_25 500001) =
    (false, true, true, false) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第二十八条　违反本条例第十八条第三项、第四项规定，有下列行为之一的，由县级以上人民政府林业、城市绿化行政主管部门责令停止违法行为、恢复原状或者采取补救措施，并可以按照下列规定处罚：
（一）刻划、钉钉、攀树、折枝、悬挂物品或者以古树名木为支撑物的，处以200元以上1000元以下的罚款；
（二）在距离古树名木树冠垂直投影5米范围内取土、采石、挖砂、烧火、排烟以及堆放和倾倒有毒有害物品的，处以1000元以上5000元以下的罚款；
（三）剥损树皮、掘根的，处以2000元以上1万元以下的罚款。
前款违法行为导致古树名木死亡的，依照本条例第二十七条规定处罚。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_9b05e902156a_28 := inBand 20000 100000
theorem rule_9b05e902156a_28 (fen : Nat) :
    check_9b05e902156a_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9b05e902156a_28 19999, check_9b05e902156a_28 20000, check_9b05e902156a_28 100000, check_9b05e902156a_28 100001) =
    (false, true, true, false) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第三十一条　县级以上人民政府林业、城市绿化行政主管部门违反本条例规定，有下列情形之一，未构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）违反规定认定古树名木的；
（二）未依法履行古树名木保护与监督管理职责的；
（三）违法批准移植古树名木的；
（四）其他滥用职权、徇私舞弊、玩忽职守行为的。
任一情形 · 「县级以上人民政府林业、城市绿化行政主管部门违反本条例规定，有下列情形之一，未构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_9b05e902156a_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9b05e902156a_31 (x1 x2 x3 x4 : Bool) :
    check_9b05e902156a_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9b05e902156a_31, and_assoc]
example : (check_9b05e902156a_31 false false false false, check_9b05e902156a_31 false false false true, check_9b05e902156a_31 true false false false) =
    (false, true, true) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第三十二条　本条例自2010年3月12日起施行。
施行日 · 「本条例自2010年3月12日起施行。」
-/
def check_9b05e902156a_32 := reached 20100312
theorem rule_9b05e902156a_32 (d : Nat) (h : check_9b05e902156a_32 d) (later : Nat) (le : d ≤ later) :
    check_9b05e902156a_32 later := reached_later h le
example : ¬ check_9b05e902156a_32 20100311 ∧ check_9b05e902156a_32 20100312 := by
  unfold check_9b05e902156a_32 reached
  decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第十二条　申请从事司法鉴定业务的法人或者其他组织，应当按照规定向设区的市人民政府司法行政部门提交申请材料。设区的市人民政府司法行政部门应当对申请材料进行核实，报省人民政府司法行政部门。
省人民政府司法行政部门应当依法审核申请材料，并在受理之日起二十日内作出决定。符合条件的予以登记，颁发《司法鉴定许可证》；不符合条件的，不予登记，书面通知申请人并说明理由。
司法鉴定机构变更有关登记事项的，应当按照申请登记的程序办理。
日数余量 · 「二十日内」
-/
def check_f750bbe7913a_12 := remaining .day 20
theorem rule_f750bbe7913a_12 (used : Nat) :
    (∃ r : Int, check_f750bbe7913a_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f750bbe7913a_12 .day 19, check_f750bbe7913a_12 .day 20, check_f750bbe7913a_12 .day 21, check_f750bbe7913a_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第十六条　司法鉴定机构有下列情形之一的，由省人民政府司法行政部门依法注销司法鉴定登记：
（一）申请终止司法鉴定活动的；
（二）停止执业的；
（三）登记事项发生变化，不符合设立条件的；
（四）司法鉴定许可期限届满未申请延续的；
（五）法律、行政法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，由省人民政府司法行政部门依法注销司法鉴定登记：」
-/
def check_f750bbe7913a_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f750bbe7913a_16 (x1 x2 x3 x4 x5 : Bool) :
    check_f750bbe7913a_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f750bbe7913a_16, and_assoc]
example : (check_f750bbe7913a_16 false false false false false, check_f750bbe7913a_16 false false false false true, check_f750bbe7913a_16 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第十八条　有下列情形之一的人员，不得申请从事司法鉴定业务：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被司法行政部门撤销司法鉴定人登记的；
（四）法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的人员，不得申请从事司法鉴定业务：」
-/
def check_f750bbe7913a_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f750bbe7913a_18 (x1 x2 x3 x4 : Bool) :
    check_f750bbe7913a_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f750bbe7913a_18, and_assoc]
example : (check_f750bbe7913a_18 false false false false, check_f750bbe7913a_18 false false false true, check_f750bbe7913a_18 true false false false) =
    (false, true, true) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第十九条　申请从事司法鉴定执业的个人，应当通过司法鉴定机构向设区的市人民政府司法行政部门提交申请材料。设区的市人民政府司法行政部门应当按照规定对申请材料进行核实，报省人民政府司法行政部门。
省人民政府司法行政部门应当依法审核申请材料，并在受理之日起二十日内作出决定。符合条件的予以登记，颁发《司法鉴定人执业证》；不符合条件的，不予登记，书面通知其所在司法鉴定机构并说明理由。
司法鉴定人变更有关登记事项的，应当按照申请登记的程序办理。
日数余量 · 「二十日内」
-/
def check_f750bbe7913a_19 := remaining .day 20
theorem rule_f750bbe7913a_19 (used : Nat) :
    (∃ r : Int, check_f750bbe7913a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f750bbe7913a_19 .day 19, check_f750bbe7913a_19 .day 20, check_f750bbe7913a_19 .day 21, check_f750bbe7913a_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第二十五条　司法鉴定人有下列情形之一的，由省人民政府司法行政部门依法注销登记：
（一）依法申请终止司法鉴定活动的；
（二）所在司法鉴定机构被注销或者被撤销的；
（三）司法鉴定人执业许可期限届满未申请延续的；
（四）法律、行政法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，由省人民政府司法行政部门依法注销登记：」
-/
def check_f750bbe7913a_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f750bbe7913a_25 (x1 x2 x3 x4 : Bool) :
    check_f750bbe7913a_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f750bbe7913a_25, and_assoc]
example : (check_f750bbe7913a_25 false false false false, check_f750bbe7913a_25 false false false true, check_f750bbe7913a_25 true false false false) =
    (false, true, true) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第三十二条　司法鉴定机构应当自司法鉴定委托书生效之日起三十个工作日内完成鉴定。
鉴定事项涉及复杂、疑难、特殊技术问题或者鉴定过程需要较长时间的，经本机构负责人批准，完成鉴定的时限可以延长，延长时限一般不得超过三十个工作日。鉴定时限延长的，应当及时书面告知委托人。
司法鉴定机构与委托人对鉴定时限另有约定的，从其约定。
工作日数余量 · 「自司法鉴定委托书生效之日起三十个工作日内」
-/
def check_f750bbe7913a_32 := remaining .workday 30
theorem rule_f750bbe7913a_32 (used : Nat) :
    (∃ r : Int, check_f750bbe7913a_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_f750bbe7913a_32 .workday 29, check_f750bbe7913a_32 .workday 30, check_f750bbe7913a_32 .workday 31, check_f750bbe7913a_32 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第四十一条　公民、法人和其他组织认为司法鉴定机构和司法鉴定人在执业活动中有下列违法违规情形的，可以向设区的市以上司法行政部门投诉：
（一）超出登记业务范围或者执业类别从事司法鉴定活动的；
（二）违反司法鉴定程序规则从事司法鉴定活动的；
（三）因不负责任对当事人合法权益造成损失的；
（四）违反司法鉴定收费管理规定的；
（五）司法鉴定机构无正当理由拒绝接受司法鉴定委托的；
（六）司法鉴定人私自接受司法鉴定委托的;
（七）司法鉴定人经人民法院通知，无正当理由拒绝出庭作证的；
（八）司法鉴定人故意作虚假鉴定的；
（九）法律、法规规定的其他违反司法鉴定管理规定的行为。
司法行政部门应当自收到投诉材料之日起七日内，作出是否受理的决定，并书面告知投诉人。情况复杂的，可以适当延长作出受理决定的时间，但延长的时间不得超过十五日。投诉材料不齐全的，应当及时告知投诉人补充材料，所需时间不计入规定期限。司法行政部门应当依法调查投诉事项，将查处结果书面告知投诉人。
日数余量 · 「自收到投诉材料之日起七日内」
-/
def check_f750bbe7913a_41 := remaining .day 7
theorem rule_f750bbe7913a_41 (used : Nat) :
    (∃ r : Int, check_f750bbe7913a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f750bbe7913a_41 .day 6, check_f750bbe7913a_41 .day 7, check_f750bbe7913a_41 .day 8, check_f750bbe7913a_41 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第四十六条　违反本条例规定，司法鉴定机构有下列情形之一的，由设区的市人民政府司法行政部门责令改正，给予警告：
（一）超出登记的司法鉴定业务范围开展司法鉴定活动的；
（二）未经依法登记擅自设立分支机构的；
（三）未依法办理变更登记的；
（四）涂改、出借、出租、转让《司法鉴定许可证》的；
（五）违反司法鉴定业务档案管理规定，导致司法鉴定档案损毁、丢失或者造成其他不良后果的；
（六）无正当理由拒绝接受司法鉴定委托的；
（七）违反司法鉴定收费管理规定的；
（八）支付回扣、介绍费，进行虚假宣传等不正当行为的；
（九）受理委托后，无正当理由拒绝或者不按时出具司法鉴定意见书的；
（十）拒绝接受司法行政部门监督、检查或者向其提供虚假材料的。
任一情形 · 「违反本条例规定，司法鉴定机构有下列情形之一的，由设区的市人民政府司法行政部门责令改正，给予警告：」
-/
def check_f750bbe7913a_46 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f750bbe7913a_46 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f750bbe7913a_46 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f750bbe7913a_46, and_assoc]
example : (check_f750bbe7913a_46 false false false false false false false false false false, check_f750bbe7913a_46 false false false false false false false false false true, check_f750bbe7913a_46 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第四十七条　违反本条例规定，司法鉴定人有下列情形之一的，由设区的市人民政府司法行政部门责令改正，给予警告：
（一）超出登记执业类别执业的；
（二）私自接受司法鉴定委托或者收取鉴定费用的；
（三）不按委托事项进行鉴定或者擅自增加鉴定事项的；
（四）违反保密和回避规定的；
（五）违反司法鉴定程序、标准和技术规范进行鉴定的；
（六）同时在两个以上司法鉴定机构执业的；
（七）拒绝接受司法行政部门监督、检查或者向其提供虚假材料的；
（八）不履行司法鉴定法律援助义务的。
任一情形 · 「违反本条例规定，司法鉴定人有下列情形之一的，由设区的市人民政府司法行政部门责令改正，给予警告：」
-/
def check_f750bbe7913a_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f750bbe7913a_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f750bbe7913a_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f750bbe7913a_47, and_assoc]
example : (check_f750bbe7913a_47 false false false false false false false false, check_f750bbe7913a_47 false false false false false false false true, check_f750bbe7913a_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文
第十三条　本规定自2025年8月1日起施行。
施行日 · 「本规定自2025年8月1日起施行。」
-/
def check_9f16616b1ed6_13 := reached 20250801
theorem rule_9f16616b1ed6_13 (d : Nat) (h : check_9f16616b1ed6_13 d) (later : Nat) (le : d ≤ later) :
    check_9f16616b1ed6_13 later := reached_later h le
example : ¬ check_9f16616b1ed6_13 20250731 ∧ check_9f16616b1ed6_13 20250801 := by
  unfold check_9f16616b1ed6_13 reached
  decide

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文
第二十一条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_f14b4dd1680f_21 := reached 20251001
theorem rule_f14b4dd1680f_21 (d : Nat) (h : check_f14b4dd1680f_21 d) (later : Nat) (le : d ≤ later) :
    check_f14b4dd1680f_21 later := reached_later h le
example : ¬ check_f14b4dd1680f_21 20250930 ∧ check_f14b4dd1680f_21 20251001 := by
  unfold check_f14b4dd1680f_21 reached
  decide

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文
第六十条　受监督的国家机关或者工作人员有下列行为之一的，常务委员会应当追究其责任：
（一）拒不执行上级和本级人民代表大会及其常务委员会决议、决定的；
（二）拒不研究处理常务委员会审议意见或者未在规定期限内报告决议、决定执行情况的；
（三）拒绝或者干扰检查、视察、工作评议和特定问题调查的；
（四）拒绝或者拖延提出专项工作报告或者作虚假报告的；
（五）拒不接受质询、专题询问和询问，或者接受质询、专题询问和询问时态度恶劣或者作虚假答复的；
（六）拒不向常务委员会报送应当备案的规范性文件的；
（七）其他妨碍常务委员会行使监督职权的。
任一情形 · 「受监督的国家机关或者工作人员有下列行为之一的，常务委员会应当追究其责任：」
-/
def check_4c700194e7f5_60 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4c700194e7f5_60 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4c700194e7f5_60 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4c700194e7f5_60, and_assoc]
example : (check_4c700194e7f5_60 false false false false false false false, check_4c700194e7f5_60 false false false false false false true, check_4c700194e7f5_60 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文
第六十一条　有前条所列行为之一的，常务委员会应当根据不同情况作下列处理：
（一）对有关国家机关或者工作人员进行通报批评；
（二）责成有关国家机关或者工作人员向常务委员会作出书面检查；
（三）责成有关国家机关、单位对责任人员依法给予处分；
（四）对常务委员会任命的国家机关工作人员依法决定免职、撤职；
（五）对人民代表大会选举的国家机关工作人员向本级人民代表大会提出罢免案。
有关国家机关、单位对责任人员的处理，应当于交办之日起三十日内向常务委员会报告处理情况。
日数余量 · 「三十日内」
-/
def check_4c700194e7f5_61 := remaining .day 30
theorem rule_4c700194e7f5_61 (used : Nat) :
    (∃ r : Int, check_4c700194e7f5_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4c700194e7f5_61 .day 29, check_4c700194e7f5_61 .day 30, check_4c700194e7f5_61 .day 31, check_4c700194e7f5_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文
第六十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_4c700194e7f5_65 := reached 20251001
theorem rule_4c700194e7f5_65 (d : Nat) (h : check_4c700194e7f5_65 d) (later : Nat) (le : d ≤ later) :
    check_4c700194e7f5_65 later := reached_later h le
example : ¬ check_4c700194e7f5_65 20250930 ∧ check_4c700194e7f5_65 20251001 := by
  unfold check_4c700194e7f5_65 reached
  decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第十一条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据、条文依据对照表以及其他参考资料。有公布该规范性文件公告的，应当报送公告；有合法性审查意见、公平竞争审查意见的，应当一并报送。
规范性文件报送备案的，制定机关应当按照规定的格式标准和要求报送一式两份的纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_b59bc37483d7_11 := remaining .day 30
theorem rule_b59bc37483d7_11 (used : Nat) :
    (∃ r : Int, check_b59bc37483d7_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b59bc37483d7_11 .day 29, check_b59bc37483d7_11 .day 30, check_b59bc37483d7_11 .day 31, check_b59bc37483d7_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第十二条　备案审查工作机构应当自收到备案材料之日起十日内进行形式审查，对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执。
对不属于本条例规定的备案范围的规范性文件，备案审查工作机构以电子指令形式予以退回并说明理由；对不符合备案材料格式标准和其他备案要求的，备案审查工作机构暂缓办理备案登记，并通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到电子指令之日起十日内补充报送备案材料或者重新报送备案。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_b59bc37483d7_12 := remaining .day 10
theorem rule_b59bc37483d7_12 (used : Nat) :
    (∃ r : Int, check_b59bc37483d7_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b59bc37483d7_12 .day 9, check_b59bc37483d7_12 .day 10, check_b59bc37483d7_12 .day 11, check_b59bc37483d7_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第十八条　有下列情形之一的，各级人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律法规实施；
（三）涉及人民群众切身利益和社会普遍关注的重大问题；
（四）上级人民代表大会常务委员会要求开展专项审查；
（五）发现特定领域或者相关类别的规范性文件存在共性问题；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，各级人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_b59bc37483d7_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b59bc37483d7_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b59bc37483d7_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b59bc37483d7_18, and_assoc]
example : (check_b59bc37483d7_18 false false false false false false, check_b59bc37483d7_18 false false false false false true, check_b59bc37483d7_18 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第二十三条　对规范性文件审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出意见：
（一）明显违背社会主义核心价值观和公序良俗；
（二）采取的措施与其目的不符合比例原则；
（三）因现实情况发生重大变化而不宜继续施行；
（四）同一层级的规范性文件之间对同一事项的规定不一致，严重影响规范性文件适用；
（五）其他明显不适当的情形。
任一情形 · 「对规范性文件审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出意见：」
-/
def check_b59bc37483d7_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b59bc37483d7_23 (x1 x2 x3 x4 x5 : Bool) :
    check_b59bc37483d7_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b59bc37483d7_23, and_assoc]
example : (check_b59bc37483d7_23 false false false false false, check_b59bc37483d7_23 false false false false true, check_b59bc37483d7_23 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第二十五条　对备案登记的规范性文件，备案审查工作机构应当自备案登记之日起五个工作日内，按照职责分工，分送相关专门委员会或者常务委员会工作机构开展审查；涉及两个以上专门委员会或者常务委员会工作机构的，应当同时分送。
备案审查工作机构应当对规范性文件同步进行审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送相关专门委员会或者常务委员会工作机构审查。
工作日数余量 · 「自备案登记之日起五个工作日内」
-/
def check_b59bc37483d7_25 := remaining .workday 5
theorem rule_b59bc37483d7_25 (used : Nat) :
    (∃ r : Int, check_b59bc37483d7_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b59bc37483d7_25 .workday 4, check_b59bc37483d7_25 .workday 5, check_b59bc37483d7_25 .workday 6, check_b59bc37483d7_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第二十八条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划和时限；
（五）其他不需要启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_b59bc37483d7_28 := remaining .day 10
theorem rule_b59bc37483d7_28 (used : Nat) :
    (∃ r : Int, check_b59bc37483d7_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b59bc37483d7_28 .day 9, check_b59bc37483d7_28 .day 10, check_b59bc37483d7_28 .day 11, check_b59bc37483d7_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第三十八条　经常务委员会会议审议，决定撤销规范性文件的，撤销决定应当向社会公布；常务委员会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_b59bc37483d7_38 := remaining .day 30
theorem rule_b59bc37483d7_38 (used : Nat) :
    (∃ r : Int, check_b59bc37483d7_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b59bc37483d7_38 .day 29, check_b59bc37483d7_38 .day 30, check_b59bc37483d7_38 .day 31, check_b59bc37483d7_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第四十三条　各级人民代表大会常务委员会应当每年听取和审议备案审查工作机构关于备案审查工作情况报告。
备案审查工作情况报告一般包括规范性文件报送备案的情况、开展审查的情况、审查中发现的主要问题、纠正处理的情况、备案审查制度和能力建设情况等内容。
备案审查工作情况报告根据常务委员会组成人员的审议意见修改后在本级人民代表大会常务委员会门户网站上公开。
备案审查工作机构应当自备案审查工作情况报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会。
日数余量 · 「自备案审查工作情况报告审议结束之日起三十日内」
-/
def check_b59bc37483d7_43 := remaining .day 30
theorem rule_b59bc37483d7_43 (used : Nat) :
    (∃ r : Int, check_b59bc37483d7_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b59bc37483d7_43 .day 29, check_b59bc37483d7_43 .day 30, check_b59bc37483d7_43 .day 31, check_b59bc37483d7_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文
第十五条　地方各级人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照选举法和本细则的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。县级人民代表大会常务委员会重新确定乡级人民代表大会代表名额的，应当在五日内将重新确定代表名额的情况报设区的市人民代表大会常务委员会，设区的市人民代表大会常务委员会应当在十日内报省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_8238333422ae_15 := remaining .day 30
theorem rule_8238333422ae_15 (used : Nat) :
    (∃ r : Int, check_8238333422ae_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8238333422ae_15 .day 29, check_8238333422ae_15 .day 30, check_8238333422ae_15 .day 31, check_8238333422ae_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文
第二十四条　县级以上人民政府自然资源主管部门有下列情形之一，致使公共利益或者公民、法人和其他组织的合法权益遭受重大损害的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）对土地违法行为未依法制止的；
（二）应当依法立案查处，无正当理由未依法立案查处的；
（三）越权干预案件调查处理，造成严重后果的；
（四）其他应当追究责任的情形。
任一情形 · 「县级以上人民政府自然资源主管部门有下列情形之一，致使公共利益或者公民、法人和其他组织的合法权益遭受重大损害的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_6cdff15f2dab_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6cdff15f2dab_24 (x1 x2 x3 x4 : Bool) :
    check_6cdff15f2dab_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6cdff15f2dab_24, and_assoc]
example : (check_6cdff15f2dab_24 false false false false, check_6cdff15f2dab_24 false false false true, check_6cdff15f2dab_24 true false false false) =
    (false, true, true) := by decide

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文
第三十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_49950c55d872_32 := reached 20260101
theorem rule_49950c55d872_32 (d : Nat) (h : check_49950c55d872_32 d) (later : Nat) (le : d ≤ later) :
    check_49950c55d872_32 later := reached_later h le
example : ¬ check_49950c55d872_32 20251231 ∧ check_49950c55d872_32 20260101 := by
  unfold check_49950c55d872_32 reached
  decide

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文
第二十五条　本条例自2007 年 5月1 日起施行。
施行日 · 「本条例自2007年5月1日起施行。」
-/
def check_bb83bd2a6dde_25 := reached 20070501
theorem rule_bb83bd2a6dde_25 (d : Nat) (h : check_bb83bd2a6dde_25 d) (later : Nat) (le : d ≤ later) :
    check_bb83bd2a6dde_25 later := reached_later h le
example : ¬ check_bb83bd2a6dde_25 20070430 ∧ check_bb83bd2a6dde_25 20070501 := by
  unfold check_bb83bd2a6dde_25 reached
  decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文
第五十三条　违反本条例第十一条规定，地方金融组织未依照规定办理发生事项备案的，由地方金融监督管理部门责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款，情节严重的，责令停业整顿。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_1397b993d278_53 := inBand 5000000 10000000
theorem rule_1397b993d278_53 (fen : Nat) :
    check_1397b993d278_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1397b993d278_53 4999999, check_1397b993d278_53 5000000, check_1397b993d278_53 10000000, check_1397b993d278_53 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文
第五十四条　违反本条例第十六条第一款第一项至第三项规定，地方金融组织未按照要求报送有关材料的，由地方金融监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1397b993d278_54 := inBand 1000000 5000000
theorem rule_1397b993d278_54 (fen : Nat) :
    check_1397b993d278_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1397b993d278_54 999999, check_1397b993d278_54 1000000, check_1397b993d278_54 5000000, check_1397b993d278_54 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文
第五十五条　违反本条例第十七条规定，地方金融组织未按照规定报告重大事项、重大风险事件的，由地方金融监督管理部门责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1397b993d278_55 := inBand 1000000 5000000
theorem rule_1397b993d278_55 (fen : Nat) :
    check_1397b993d278_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1397b993d278_55 999999, check_1397b993d278_55 1000000, check_1397b993d278_55 5000000, check_1397b993d278_55 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文
第五十六条　地方金融组织违反本条例第十八条第二项规定，出借、出租许可证件或者试点资格取得文件的，或者违反第三项规定，非法受托投资、自营或者受托发放贷款的，由地方金融监督管理部门责令限期改正，没收违法所得，并处二十万元以上一百万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，由省地方金融监督管理部门依法吊销经营许可证或者取消试点资格。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_1397b993d278_56 := inBand 20000000 100000000
theorem rule_1397b993d278_56 (fen : Nat) :
    check_1397b993d278_56 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_1397b993d278_56 19999999, check_1397b993d278_56 20000000, check_1397b993d278_56 100000000, check_1397b993d278_56 100000001) =
    (false, true, true, false) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文
第五十七条　违反本条例第二十二条第三款、第三十三条第三款规定，地方金融组织拒绝、阻碍地方金融监督管理部门依法实施现场检查或者采取风险处置措施的，由地方金融监督管理部门责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1397b993d278_57 := inBand 1000000 5000000
theorem rule_1397b993d278_57 (fen : Nat) :
    check_1397b993d278_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1397b993d278_57 999999, check_1397b993d278_57 1000000, check_1397b993d278_57 5000000, check_1397b993d278_57 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文
第五十八条　地方金融监督管理部门依据本条例对地方金融组织作出行政处罚的，根据具体情形，可以同时对负有直接责任的董事、监事或者高级管理人员处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1397b993d278_58 := inBand 1000000 5000000
theorem rule_1397b993d278_58 (fen : Nat) :
    check_1397b993d278_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1397b993d278_58 999999, check_1397b993d278_58 1000000, check_1397b993d278_58 5000000, check_1397b993d278_58 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第二十三条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案在固定场所、政府网站等向社会予以公告，公告的时间不得少于三十日。
城乡规划组织编制机关应当采取论证会、听证会或者其他方式征求专家和公众的意见。组织编制机关应当在报送审批的材料中附具意见采纳情况及理由。
城镇体系规划、城市总体规划和镇总体规划批准前，审批机关应当组织有关部门、专家或者有相应资质的城乡规划技术服务机构进行审查。
城乡规划组织编制机关应当自城乡规划批准之日起十五日内向社会公布城乡规划。法律、行政法规规定不得公开的除外。
城乡规划组织编制机关应当按照国家和本省的有关规定，将城乡规划编制和审批材料存档。公众可以依法查阅存档的材料。
日数余量 · 「自城乡规划批准之日起十五日内」
-/
def check_c6e0413dde15_23 := remaining .day 15
theorem rule_c6e0413dde15_23 (used : Nat) :
    (∃ r : Int, check_c6e0413dde15_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c6e0413dde15_23 .day 14, check_c6e0413dde15_23 .day 15, check_c6e0413dde15_23 .day 16, check_c6e0413dde15_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第二十六条　按照国家规定需要申请核发选址意见书的建设项目，建设单位应当按照下列规定向城乡规划主管部门提出申请：
（一）需要省以上人民政府及其有关部门批准、核准的建设项目，由省人民政府城乡规划主管部门征求项目所在地城市、县人民政府城乡规划主管部门意见后，核发选址意见书；
（二）需要设区的市、县级人民政府及其有关部门批准、核准的建设项目，由项目所在地城市、县人民政府城乡规划主管部门核发选址意见书。
城乡规划主管部门应当自收到申请之日起三十日内做出决定。符合城乡规划的，核发选址意见书；不符合城乡规划的，不予核发选址意见书，书面告知申请人，并说明理由。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_c6e0413dde15_26 := remaining .day 30
theorem rule_c6e0413dde15_26 (used : Nat) :
    (∃ r : Int, check_c6e0413dde15_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c6e0413dde15_26 .day 29, check_c6e0413dde15_26 .day 30, check_c6e0413dde15_26 .day 31, check_c6e0413dde15_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第二十八条　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，建设单位应当在申请划拨土地前，持选址意见书和建设项目批准、核准或者备案文件以及依测绘成果绘制的规定比例尺地形图等相关材料，向城市、县人民政府城乡规划主管部门提出建设用地规划许可申请。城乡规划主管部门应当自收到申请之日起三十日内依据控制性详细规划，核定建设用地的位置、面积、允许建设的范围，核发建设用地规划许可证。
在城市、镇规划区内以出让方式提供国有土地使用权的，出让地块建设项目的建设用地规划许可证按照《中华人民共和国城乡规划法》的有关规定办理。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_c6e0413dde15_28 := remaining .day 30
theorem rule_c6e0413dde15_28 (used : Nat) :
    (∃ r : Int, check_c6e0413dde15_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c6e0413dde15_28 .day 29, check_c6e0413dde15_28 .day 30, check_c6e0413dde15_28 .day 31, check_c6e0413dde15_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第三十条　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当持使用土地的有关证明文件、建设工程设计方案等材料，向城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证。需要建设单位编制修建性详细规划的建设项目，还应当提交依法审定的修建性详细规划。
城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府应当自收到申请之日起三十日内作出决定。对符合规划条件的，核发建设工程规划许可证；不符合规划条件的，不予核发建设工程规划许可证，书面告知申请人，并说明理由。
建设工程开工前，建设单位应当委托具有相应测绘资质的单位依据建设工程规划许可证进行放线；建设工程基础、管线等隐蔽工程完工后，应当经过建设工程规划许可证核发机关组织验线。
建设工程规划许可证核发机关应当依法将经审定的修建性详细规划、建设工程设计方案的总平面图予以公布；建设单位或者个人应当在施工现场公示建设工程规划许可内容和建设工程设计方案。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_c6e0413dde15_30 := remaining .day 30
theorem rule_c6e0413dde15_30 (used : Nat) :
    (∃ r : Int, check_c6e0413dde15_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c6e0413dde15_30 .day 29, check_c6e0413dde15_30 .day 30, check_c6e0413dde15_30 .day 31, check_c6e0413dde15_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第三十一条　在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设的单位或者个人，应当在办理用地审批手续前，持村民委员会书面同意意见和项目批准、核准或者备案文件以及建设工程设计方案，向镇、乡人民政府提出申请；确需占用农用地的，还应当提供农用地转用批准材料。
镇、乡人民政府应当自收到申请之日起十日内提出审查意见，报城市、县人民政府城乡规划主管部门。城乡规划主管部门应当自收到审查意见之日起十五日内作出决定，符合乡规划或者村庄规划的，核发乡村建设规划许可证；不符合乡规划或者村庄规划的，不予核发乡村建设规划许可证，书面告知申请人，并说明理由。
日数余量 · 「自收到申请之日起十日内」
-/
def check_c6e0413dde15_31 := remaining .day 10
theorem rule_c6e0413dde15_31 (used : Nat) :
    (∃ r : Int, check_c6e0413dde15_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c6e0413dde15_31 .day 9, check_c6e0413dde15_31 .day 10, check_c6e0413dde15_31 .day 11, check_c6e0413dde15_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第三十二条　在乡、村庄规划区内进行农村村民住宅建设的，申请人应当持村民委员会证明材料、户口簿及其复印件，向镇、乡人民政府提出申请。
使用原有宅基地和其他非农用地的，镇、乡人民政府应当自收到申请之日起十日内作出决定，符合乡规划或者村庄规划的，核发乡村建设规划许可证；不符合乡规划或者村庄规划的，不予核发乡村建设规划许可证，书面告知申请人，并说明理由。
确需占用农用地的，申请人还应当提供农用地转用批准材料。镇、乡人民政府应当自收到申请之日起十日内提出审查意见，报城市、县人民政府城乡规划主管部门。城乡规划主管部门应当自收到审查意见之日起十五日内做出决定，符合乡规划或者村庄规划的，核发乡村建设规划许可证；不符合乡规划或者村庄规划的，不予核发乡村建设规划许可证，书面告知申请人，并说明理由。
日数余量 · 「自收到审查意见之日起十五日内」
-/
def check_c6e0413dde15_32 := remaining .day 15
theorem rule_c6e0413dde15_32 (used : Nat) :
    (∃ r : Int, check_c6e0413dde15_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c6e0413dde15_32 .day 14, check_c6e0413dde15_32 .day 15, check_c6e0413dde15_32 .day 16, check_c6e0413dde15_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第三十四条　建设单位应当按照规划条件进行建设；确需变更的，应当向城市、县人民政府城乡规划主管部门提出变更申请，说明变更的内容和理由。
城乡规划主管部门应当自收到变更申请之日起十日内进行审查，不符合控制性详细规划的，不予批准；符合控制性详细规划的，组织有关专家对变更的内容进行论证，听取利害关系人的意见，并进行公示后，作出是否同意变更的决定。
同意变更规划条件的，城乡规划主管部门应当及时将变更后的规划条件通报本级人民政府国土资源行政主管部门，并予以公示。建设单位应当及时将依法变更后的规划条件报国土资源行政主管部门备案。
日数余量 · 「自收到变更申请之日起十日内」
-/
def check_c6e0413dde15_34 := remaining .day 10
theorem rule_c6e0413dde15_34 (used : Nat) :
    (∃ r : Int, check_c6e0413dde15_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c6e0413dde15_34 .day 9, check_c6e0413dde15_34 .day 10, check_c6e0413dde15_34 .day 11, check_c6e0413dde15_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第三十六条　在城市、镇规划区内确需进行临时建设的，建设单位和个人应当向城市、县人民政府城乡规划主管部门申请办理临时建设用地规划许可证。城乡规划主管部门应当自收到申请之日起十日内进行审查，不影响城乡规划实施的，依据有关规范标准提出临时用地规划条件，核发临时建设用地规划许可证。临时建设需要临时占用土地的，建设单位和个人还应当取得城市、县人民政府国土资源行政主管部门同意临时使用土地的文件。
有下列情形之一的，城市、县人民政府城乡规划主管部门不得办理临时建设用地规划许可证：
（一）在历史文化街区、名镇、名村的核心保护范围内的；
（二）影响近期建设规划、控制性详细规划实施的；
（三）影响道路交通、公共安全、市容的；
（四）占用绿地、水面和广场、公共停车场等公共活动场地的；
（五）法律、法规禁止的其他情形。
任一情形 · 「有下列情形之一的，城市、县人民政府城乡规划主管部门不得办理临时建设用地规划许可证：」
-/
def check_c6e0413dde15_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c6e0413dde15_36 (x1 x2 x3 x4 x5 : Bool) :
    check_c6e0413dde15_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c6e0413dde15_36, and_assoc]
example : (check_c6e0413dde15_36 false false false false false, check_c6e0413dde15_36 false false false false true, check_c6e0413dde15_36 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第三十七条　取得临时建设用地规划许可证，并完成设计方案的临时建设工程，建设单位或者个人应当向城市、县人民政府城乡规划主管部门申请办理临时建设工程规划许可证。城市、县人民政府城乡规划主管部门应当自收到申请之日起十日内，依据临时建设用地规划许可证，核定临时建设工程设计方案，核发临时建设工程规划许可证。
城乡规划主管部门核发临时建设工程规划许可证时，应当明确临时建设工程使用期限。自临时建设工程规划许可证核发之日起，临时建设工程使用期限不得超过二年。确需延长使用期限的，建设单位或者个人应当在期满三十日前向城市、县人民政府城乡规划主管部门申请延期。延长期限累计不得超过一年。
临时建设工程使用期限届满，或者因国家、省重点建设项目需要提前拆除的，建设单位或者个人应当自使用期限届满之日或者接到城乡规划主管部门提前拆除通知之日起十五日内自行拆除，并清理场地。
日数余量 · 「自收到申请之日起十日内」
-/
def check_c6e0413dde15_37 := remaining .day 10
theorem rule_c6e0413dde15_37 (used : Nat) :
    (∃ r : Int, check_c6e0413dde15_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c6e0413dde15_37 .day 9, check_c6e0413dde15_37 .day 10, check_c6e0413dde15_37 .day 11, check_c6e0413dde15_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第四十二条　控制性详细规划有下列情形之一的，组织编制机关可以依法组织修改：
（一）总体规划修改对用地布局和功能产生重大影响的；
（二）实施国家或者省重点建设项目需要修改的；
（三）实施基础设施、公共服务设施和防灾减灾工程等民生工程建设需要修改的；
（四）规划审批机关认为应当修改规划的其他情形。
任一情形 · 「控制性详细规划有下列情形之一的，组织编制机关可以依法组织修改：」
-/
def check_c6e0413dde15_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c6e0413dde15_42 (x1 x2 x3 x4 : Bool) :
    check_c6e0413dde15_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c6e0413dde15_42, and_assoc]
example : (check_c6e0413dde15_42 false false false false, check_c6e0413dde15_42 false false false true, check_c6e0413dde15_42 true false false false) =
    (false, true, true) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第十二条　从事城市公共汽车客运经营活动，应当具备下列条件：
（一）有合理、可行的经营方案；
（二）有与经营规模相适应的运营车辆；
（三）有相应的经营管理人员、调度员、驾驶员和其他从业人员；
（四）有与经营方案相配套的客运服务、安全管理等方面的运营管理制度；
（五）法律、法规规定的其他条件。
全部条件 · 「从事城市公共汽车客运经营活动，应当具备下列条件：」
-/
def check_6a7ae0dcc4db_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_6a7ae0dcc4db_12 (x1 x2 x3 x4 x5 : Bool) :
    check_6a7ae0dcc4db_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_6a7ae0dcc4db_12, and_assoc]
example : (check_6a7ae0dcc4db_12 true true true true true, check_6a7ae0dcc4db_12 true true true true false, check_6a7ae0dcc4db_12 false true true true true) =
    (true, false, false) := by decide

end LocalLaw.Supplement
