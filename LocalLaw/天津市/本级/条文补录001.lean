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

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第十条　因买卖、设定抵押权等申请不动产登记的，应当由当事人双方共同申请。但有下列情形之一的，可以由当事人单方申请：
(一)尚未登记的不动产首次申请登记的；
(二)继承、接受遗赠取得不动产权利的；
(三)人民法院、仲裁委员会生效的法律文书或者人民政府生效的决定等设立、变更、转让、消灭不动产权利的；
(四)权利人姓名、名称或者自然状况发生变化，申请变更登记的；
(五)不动产灭失或者权利人放弃不动产权利，申请注销登记的；
(六)申请更正登记或者异议登记的；
(七)法律、法规规定可以由当事人单方申请不动产登记的其他情形。
任一情形 · 「但有下列情形之一的，可以由当事人单方申请：」
-/
def check_33d26e8efb13_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_33d26e8efb13_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_33d26e8efb13_10 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_33d26e8efb13_10, and_assoc]
example : (check_33d26e8efb13_10 false false false false false false false, check_33d26e8efb13_10 false false false false false false true, check_33d26e8efb13_10 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第十六条　登记申请有下列情形之一的，不动产登记机构不予登记，并书面告知申请人：
(一)违反法律、行政法规规定的；
(二)存在尚未解决的权属争议的；
(三)申请登记的不动产权利超过规定期限的；
(四)法律、行政法规规定不予登记的其他情形。
任一情形 · 「登记申请有下列情形之一的，不动产登记机构不予登记，并书面告知申请人：」
-/
def check_33d26e8efb13_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_33d26e8efb13_16 (x1 x2 x3 x4 : Bool) :
    check_33d26e8efb13_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_33d26e8efb13_16, and_assoc]
example : (check_33d26e8efb13_16 false false false false, check_33d26e8efb13_16 false false false true, check_33d26e8efb13_16 true false false false) =
    (false, true, true) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第三十二条　房地产开发企业应当自开发建设的商品房竣工验收合格之日起三十日内申请房屋所有权不动产首次登记，并将登记结果及时通知购房人。
房地产开发企业在申请房屋所有权不动产首次登记时，应当将建筑区划内依法属于全体业主共有的道路、绿地、其他公共场所、公用设施、物业管理服务用房及其占用范围内的国有建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载。
日数余量 · 「自开发建设的商品房竣工验收合格之日起三十日内」
-/
def check_33d26e8efb13_32 := remaining .day 30
theorem rule_33d26e8efb13_32 (used : Nat) :
    (∃ r : Int, check_33d26e8efb13_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_33d26e8efb13_32 .day 29, check_33d26e8efb13_32 .day 30, check_33d26e8efb13_32 .day 31, check_33d26e8efb13_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第四十五条　已经登记的土地承包经营权有下列情形之一的，应当持原不动产权属证书以及其他证明发生变更事实的材料申请土地承包经营权不动产变更登记：
(一)发包方、承包方的姓名或者名称等事项发生变化的；
(二)承包土地的坐落、名称、面积发生变化的；
(三)承包期限依法变更的；
(四)承包期限届满，土地承包经营权人按照国家有关规定继续承包的；
(五)退耕还林、退耕还湖、退耕还草致使土地用途改变的；
(六)森林、林木的种类等发生变化的；
(七)法律、法规规定的其他情形。
任一情形 · 「已经登记的土地承包经营权有下列情形之一的，应当持原不动产权属证书以及其他证明发生变更事实的材料申请土地承包经营权不动产变更登记：」
-/
def check_33d26e8efb13_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_33d26e8efb13_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_33d26e8efb13_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_33d26e8efb13_45, and_assoc]
example : (check_33d26e8efb13_45 false false false false false false false, check_33d26e8efb13_45 false false false false false false true, check_33d26e8efb13_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第五十七条　有下列情形之一的，当事人可以按照约定申请不动产预告登记：
(一)商品房等不动产预售的；
(二)不动产买卖、抵押的；
(三)以预购商品房设定抵押权的；
(四)法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，当事人可以按照约定申请不动产预告登记：」
-/
def check_33d26e8efb13_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_33d26e8efb13_57 (x1 x2 x3 x4 : Bool) :
    check_33d26e8efb13_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_33d26e8efb13_57, and_assoc]
example : (check_33d26e8efb13_57 false false false false, check_33d26e8efb13_57 false false false true, check_33d26e8efb13_57 true false false false) =
    (false, true, true) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第六十二条　不动产权利人、利害关系人认为不动产登记簿记载的内容有错误的，可以申请更正登记，并提供相关证明材料。不动产登记机构经审核确有错误的，应当对不动产登记簿的内容予以更正，并书面通知不动产权利人；没有错误的不予更正，并书面通知申请人。
不动产登记机构发现不动产登记簿记载的内容有错误的，应当将需要更正的内容书面通知不动产权利人。不动产权利人可以自收到通知之日起三十日内向不动产登记机构提出异议。逾期不提出异议或者异议不成立的，不动产登记机构应当在公告十五个工作日后对不动产登记簿记载的内容予以更正，并书面通知不动产权利人。
日数余量 · 「自收到通知之日起三十日内」
-/
def check_33d26e8efb13_62 := remaining .day 30
theorem rule_33d26e8efb13_62 (used : Nat) :
    (∃ r : Int, check_33d26e8efb13_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_33d26e8efb13_62 .day 29, check_33d26e8efb13_62 .day 30, check_33d26e8efb13_62 .day 31, check_33d26e8efb13_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第六十四条　异议登记申请人应当自异议登记之日起十五日内，提交人民法院受理通知书、仲裁委员会受理通知书等提起诉讼、申请仲裁的证明材料；逾期不提交的，异议登记失效，不动产登记机构将注销异议登记事项记载于不动产登记簿。原申请人就同一事项再次申请异议登记的，不动产登记机构不予受理。
日数余量 · 「自异议登记之日起十五日内」
-/
def check_33d26e8efb13_64 := remaining .day 15
theorem rule_33d26e8efb13_64 (used : Nat) :
    (∃ r : Int, check_33d26e8efb13_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_33d26e8efb13_64 .day 14, check_33d26e8efb13_64 .day 15, check_33d26e8efb13_64 .day 16, check_33d26e8efb13_64 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第六十九条　对符合规定的查询申请，不动产登记机构应当当场提供查询；因情况特殊，不能当场提供查询的，应当在五个工作日内提供查询。
工作日数余量 · 「五个工作日内」
-/
def check_33d26e8efb13_69 := remaining .workday 5
theorem rule_33d26e8efb13_69 (used : Nat) :
    (∃ r : Int, check_33d26e8efb13_69 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_33d26e8efb13_69 .workday 4, check_33d26e8efb13_69 .workday 5, check_33d26e8efb13_69 .workday 6, check_33d26e8efb13_69 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第七十一条　房地产开发企业违反本条例第三十二条规定，未按期申请房屋所有权不动产首次登记的，由不动产登记机构责令限期办理；逾期不办理的，处五万元以上二十万元以下罚款。给不动产权利人造成损失的，房地产开发企业应当承担法律责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_33d26e8efb13_71 := inBand 5000000 20000000
theorem rule_33d26e8efb13_71 (fen : Nat) :
    check_33d26e8efb13_71 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_33d26e8efb13_71 4999999, check_33d26e8efb13_71 5000000, check_33d26e8efb13_71 20000000, check_33d26e8efb13_71 20000001) =
    (false, true, true, false) := by decide

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文
第二十一条　企业、事业单位有下列情形之一的，由市或者区、县人事行政部门批评教育、责令限期改正：
（一）未按规定组织实施继续教育的；
（二）未按规定保证专业技术人员和管理人员接受继续教育时间的；
（三）未按规定保证专业技术人员和管理人员在脱产、半脱产接受继续教育期间的工资福利待遇的；
（四）未按规定提供继续教育经费的；
（五）未按规定对专业技术人员和管理人员接受继续教育情况进行考核、登记的。
任一情形 · 「企业、事业单位有下列情形之一的，由市或者区、县人事行政部门批评教育、责令限期改正：」
-/
def check_3045d1dfb912_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3045d1dfb912_21 (x1 x2 x3 x4 x5 : Bool) :
    check_3045d1dfb912_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3045d1dfb912_21, and_assoc]
example : (check_3045d1dfb912_21 false false false false false, check_3045d1dfb912_21 false false false false true, check_3045d1dfb912_21 true false false false false) =
    (false, true, true) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第六条　生产者、销售者有下列情形之一的，应当按照国家和本市规定改正后，方可在国内市场销售：
（一）没有产品质量检验合格证明的；
（二）未用中文标明产品名称、生产厂厂名和厂址的；
（三）按照有关规定应当标明规格、等级、主要技术指标或者成分、含量等而未用中文标明的，需要事先让消费者知晓而未在外包装上标明或者预先未向消费者提供有关资料的；
（四）限期使用的产品未在显著位置清晰地标明生产日期和安全使用期或者失效日期的；
（五）使用不当容易造成产品本身损坏或者可能危及人身、财产安全的产品，未标明警示标志或者没有中文警示说明的；
（六）易碎、易燃、易爆、有毒、有腐蚀性、有放射性等危险物品以及储运中不能倒置和其他有特殊要求的产品，其包装质量不符合相应要求，未依照国家有关规定做出警示标志或者中文警示说明，未标明储运注意事项的；
（七）使用性能存在瑕疵的产品，未在产品或者包装的显著部位标明的。
任一情形 · 「生产者、销售者有下列情形之一的，应当按照国家和本市规定改正后，方可在国内市场销售：」
-/
def check_c412e2e5f2d1_6 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c412e2e5f2d1_6 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c412e2e5f2d1_6 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c412e2e5f2d1_6, and_assoc]
example : (check_c412e2e5f2d1_6 false false false false false false false, check_c412e2e5f2d1_6 false false false false false false true, check_c412e2e5f2d1_6 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第七条　有下列情形之一的产品，禁止生产、销售：
（一）掺杂使假、以假充真、以次充好或者以不合格冒充合格的；
（二）国家明令淘汰生产的或者国家明令淘汰并停止销售的；
（三）失效、变质的；
（四）超过保质期或者保存期的；
（五）伪造、篡改生产日期、安全使用期、失效日期的；
（六）伪造产地，伪造或者冒用他人的厂名、厂址的；
（七）以文字、图形、符号及其他方式伪造或者冒用认证标志、原产地域产品专用标志、采用标准标志、免检标志、质量标识、标准编号的。
任一情形 · 「有下列情形之一的产品，禁止生产、销售：」
-/
def check_c412e2e5f2d1_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c412e2e5f2d1_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c412e2e5f2d1_7 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c412e2e5f2d1_7, and_assoc]
example : (check_c412e2e5f2d1_7 false false false false false false false, check_c412e2e5f2d1_7 false false false false false false true, check_c412e2e5f2d1_7 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第十六条　被检验者对产品质量检验结论有异议的，可以在收到检验结论之日起十五日内，向实施产品质量监督检查的市场监督管理部门或者上一级主管部门申请复检。
受理复检申请的部门应当在收到复检申请书之日起十日内，指定产品质量检验机构进行复检，并将复检结论书面通知复检申请人。
抽取的检验样品，经检验后仍有使用价值，被检验者确认检验结论或者逾期没有申请复检的，应当立即返还给生产者或者销售者。
复检结论确认原检验结论错误的，复检费用由做出原检验结论的产品质量检验机构负担；原检验结论正确的，复检费用由申请复检者负担。
日数余量 · 「十五日内」
-/
def check_c412e2e5f2d1_16 := remaining .day 15
theorem rule_c412e2e5f2d1_16 (used : Nat) :
    (∃ r : Int, check_c412e2e5f2d1_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c412e2e5f2d1_16 .day 14, check_c412e2e5f2d1_16 .day 15, check_c412e2e5f2d1_16 .day 16, check_c412e2e5f2d1_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第十七条　根据已经取得的违法嫌疑证据或者举报，对涉嫌直接用于禁止生产、销售违法产品的运输工具，经部门负责人批准可以先行查封或者扣押，并应当在七日内做出处理。
日数余量 · 「七日内」
-/
def check_c412e2e5f2d1_17 := remaining .day 7
theorem rule_c412e2e5f2d1_17 (used : Nat) :
    (∃ r : Int, check_c412e2e5f2d1_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c412e2e5f2d1_17 .day 6, check_c412e2e5f2d1_17 .day 7, check_c412e2e5f2d1_17 .day 8, check_c412e2e5f2d1_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第十九条　违反本条例第七条第（四）、（五）、（七）项规定的，责令改正，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下罚款；有违法所得的，没收违法所得。对直接负责的主管人员和其他责任人员，可处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_c412e2e5f2d1_19 := inBand 500000 3000000
theorem rule_c412e2e5f2d1_19 (fen : Nat) :
    check_c412e2e5f2d1_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c412e2e5f2d1_19 499999, check_c412e2e5f2d1_19 500000, check_c412e2e5f2d1_19 3000000, check_c412e2e5f2d1_19 3000001) =
    (false, true, true, false) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第二十一条　违反本条例第十条规定的，没收违法生产、销售的产品，并处违法生产、销售产品货值金额三倍以下罚款；有违法所得的，没收违法所得。对直接负责的主管人员和其他责任人员，可处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_c412e2e5f2d1_21 := inBand 500000 3000000
theorem rule_c412e2e5f2d1_21 (fen : Nat) :
    check_c412e2e5f2d1_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c412e2e5f2d1_21 499999, check_c412e2e5f2d1_21 500000, check_c412e2e5f2d1_21 3000000, check_c412e2e5f2d1_21 3000001) =
    (false, true, true, false) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第二十二条　知道或者应当知道属于禁止生产、销售的产品而为其提供经营场所的，没收全部违法收入，并处违法收入三倍以下罚款。对直接负责的主管人员和其他责任人员，可处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_c412e2e5f2d1_22 := inBand 500000 3000000
theorem rule_c412e2e5f2d1_22 (fen : Nat) :
    check_c412e2e5f2d1_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c412e2e5f2d1_22 499999, check_c412e2e5f2d1_22 500000, check_c412e2e5f2d1_22 3000000, check_c412e2e5f2d1_22 3000001) =
    (false, true, true, false) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第二十三条　建设工程使用属于禁止生产、销售的建筑材料、建筑构配件和设备等产品的，责令建设单位或者施工单位停止使用该产品，没收违法产品；对已经使用到建设工程中的，应当及时通知建设行政主管部门，依法处理。
建设单位或者施工单位对上述禁止生产、销售产品不提供生产者、销售者的，对其处以违法产品货值金额三倍以下罚款。对直接负责的主管人员和其他责任人员，可处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_c412e2e5f2d1_23 := inBand 500000 3000000
theorem rule_c412e2e5f2d1_23 (fen : Nat) :
    check_c412e2e5f2d1_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c412e2e5f2d1_23 499999, check_c412e2e5f2d1_23 500000, check_c412e2e5f2d1_23 3000000, check_c412e2e5f2d1_23 3000001) =
    (false, true, true, false) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第二十四条　违反本条例第十三条规定的，责令改正；拒不改正的，处五万元以上二十万元以下罚款。对直接负责的主管人员和其他责任人员，可处五千元以上三万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_c412e2e5f2d1_24 := inBand 5000000 20000000
theorem rule_c412e2e5f2d1_24 (fen : Nat) :
    check_c412e2e5f2d1_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c412e2e5f2d1_24 4999999, check_c412e2e5f2d1_24 5000000, check_c412e2e5f2d1_24 20000000, check_c412e2e5f2d1_24 20000001) =
    (false, true, true, false) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第二十五条　生产者、销售者伪造、篡改法定检验机构出具的产品质量检验报告、鉴定证明的，可处五万元以上二十万元以下罚款。对直接负责的主管人员和其他责任人员，可处五千元以上三万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_c412e2e5f2d1_25 := inBand 5000000 20000000
theorem rule_c412e2e5f2d1_25 (fen : Nat) :
    check_c412e2e5f2d1_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c412e2e5f2d1_25 4999999, check_c412e2e5f2d1_25 5000000, check_c412e2e5f2d1_25 20000000, check_c412e2e5f2d1_25 20000001) =
    (false, true, true, false) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第二十六条　违法从事产品质量检验、认证、认证咨询的，市场监督管理部门责令停止违法行为，并可处五万元以上二十万元以下罚款。对直接负责的主管人员和其他责任人员，可处五千元以上三万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_c412e2e5f2d1_26 := inBand 5000000 20000000
theorem rule_c412e2e5f2d1_26 (fen : Nat) :
    check_c412e2e5f2d1_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c412e2e5f2d1_26 4999999, check_c412e2e5f2d1_26 5000000, check_c412e2e5f2d1_26 20000000, check_c412e2e5f2d1_26 20000001) =
    (false, true, true, false) := by decide

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文
第十六条　市人民政府、市监察委员会、市高级人民法院、市人民检察院和其他机关、组织对交办的代表建议、批评和意见，经研究认为不属于本机关、组织职责范围的，或者需要其他机关、组织共同办理的，应当自接到交办之日起五日内，书面说明情况和理由。
大会秘书处或者代表工作机构应当及时研究，并在五日内重新交办。
日数余量 · 「自接到交办之日起五日内」
-/
def check_6d1388a5ca37_16 := remaining .day 5
theorem rule_6d1388a5ca37_16 (used : Nat) :
    (∃ r : Int, check_6d1388a5ca37_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6d1388a5ca37_16 .day 4, check_6d1388a5ca37_16 .day 5, check_6d1388a5ca37_16 .day 6, check_6d1388a5ca37_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文
第四条　代表议案应当符合下列条件：
（一）由市人民代表大会一个代表团或者十名以上代表联名向市人民代表大会提出；
（二）内容属于市人民代表大会及其常务委员会职权范围；
（三）要求列入市人民代表大会会议议程审议，并能够作出决议、决定。
全部条件 · 「代表议案应当符合下列条件：」
-/
def check_8b7fb74b7800_4 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_8b7fb74b7800_4 (x1 x2 x3 : Bool) :
    check_8b7fb74b7800_4 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_8b7fb74b7800_4, and_assoc]
example : (check_8b7fb74b7800_4 true true true, check_8b7fb74b7800_4 true true false, check_8b7fb74b7800_4 false true true) =
    (true, false, false) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文
第十四条　人大常委会组成人员对专项工作报告的审议意见，应当在人大常委会会议闭会后的七日内由人大常委会有关工作机构汇总、整理完毕。审议意见应当包括对专项工作报告的总体评价、存在的主要问题、改进工作的建议和报告研究处理情况的时限。必要时，人大常委会组成人员的审议发言记录，可以作为审议意见的附件。
人大常委会组成人员的审议意见，由人大常委会办公厅（室）制发文件，送本级人民政府、监察委员会、人民法院或者人民检察院研究处理。
日数余量 · 「七日内」
-/
def check_cbb8d993db2b_14 := remaining .day 7
theorem rule_cbb8d993db2b_14 (used : Nat) :
    (∃ r : Int, check_cbb8d993db2b_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cbb8d993db2b_14 .day 6, check_cbb8d993db2b_14 .day 7, check_cbb8d993db2b_14 .day 8, check_cbb8d993db2b_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第十二条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
备案报告应当使用专用文号，写明报备事项。规范性文件涉及规定行政处罚、行政许可事项的，其相关研究论证、听证和征求意见的情况，应当作为备案报告的附件一并报送。规范性文件的修改决定报送备案时，应当附修改后的规范性文件文本。
规范性文件报送备案的，制定机关应当按照规定的格式标准和要求报送一式五份的纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_0c36f6d1d318_12 := remaining .day 30
theorem rule_0c36f6d1d318_12 (used : Nat) :
    (∃ r : Int, check_0c36f6d1d318_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c36f6d1d318_12 .day 29, check_0c36f6d1d318_12 .day 30, check_0c36f6d1d318_12 .day 31, check_0c36f6d1d318_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第十三条　市和区人大常委会办公厅（室）应当自收到备案材料之日起十日内进行形式审查，对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执。
对不属于本条例规定的备案范围的规范性文件，市和区人大常委会办公厅（室）以电子指令形式予以退回并说明理由。对不符合备案材料格式标准和其他备案要求的，市和区人大常委会办公厅（室）暂缓办理备案登记，并通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到电子指令之日起十日内补充报送备案材料或者重新报送备案。
市和区人大常委会办公厅（室）应当对报送机关的报送工作进行督促检查，并对瞒报、迟报、漏报等情况予以通报。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_0c36f6d1d318_13 := remaining .day 10
theorem rule_0c36f6d1d318_13 (used : Nat) :
    (∃ r : Int, check_0c36f6d1d318_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0c36f6d1d318_13 .day 9, check_0c36f6d1d318_13 .day 10, check_0c36f6d1d318_13 .day 11, check_0c36f6d1d318_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第二十条　有关国家机关发现规范性文件可能存在本条例第十五条所列情形之一，移送本级人大常委会进行处理的，或者其他备案审查机关移送应当由人大常委会审查处理的审查要求、审查建议的，由人大常委会办公厅（室）审查处理。
对不属于本级人大常委会审查范围的审查要求、审查建议，人大常委会办公厅（室）应当自收到之日起十日内移送有关备案审查机关处理。
日数余量 · 「自收到之日起十日内」
-/
def check_0c36f6d1d318_20 := remaining .day 10
theorem rule_0c36f6d1d318_20 (used : Nat) :
    (∃ r : Int, check_0c36f6d1d318_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0c36f6d1d318_20 .day 9, check_0c36f6d1d318_20 .day 10, check_0c36f6d1d318_20 .day 11, check_0c36f6d1d318_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第二十一条　有下列情形之一的，市和区人大常委会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整的；
（二）涉及重要法律、法规实施的；
（三）涉及人民群众切身利益和社会普遍关注的重大问题的；
（四）上级人民代表大会及其常务委员会要求开展专项审查的；
（五）发现特定领域或者相关类别的规范性文件存在共性问题的；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，市和区人大常委会可以对相关规范性文件进行专项审查：」
-/
def check_0c36f6d1d318_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0c36f6d1d318_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0c36f6d1d318_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0c36f6d1d318_21, and_assoc]
example : (check_0c36f6d1d318_21 false false false false false false, check_0c36f6d1d318_21 false false false false false true, check_0c36f6d1d318_21 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第二十四条　法制工作委员会对规范性文件开展主动审查，一般应当自备案登记之日起三个月内完成审查工作。有特殊情况需要延长的，延长期限不得超过三个月。
专委会、工作机构对规范性文件一般应当在三十日内提出书面审查意见；有特殊情况需要延长的，延长期限不得超过三十日。审查结束后，将书面审查意见反馈法制工作委员会。
日数余量 · 「三十日内」
-/
def check_0c36f6d1d318_24 := remaining .day 30
theorem rule_0c36f6d1d318_24 (used : Nat) :
    (∃ r : Int, check_0c36f6d1d318_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c36f6d1d318_24 .day 29, check_0c36f6d1d318_24 .day 30, check_0c36f6d1d318_24 .day 31, check_0c36f6d1d318_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第二十五条　国家机关、社会组织、企业事业单位和公民提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容。
对规范性文件提出的审查要求，由人大常委会办公厅（室）接收、登记，分送有关专委会、工作机构，由有关专委会、工作机构会同法制工作委员会进行审查。
对规范性文件提出的审查建议，由法制工作委员会接收、登记并进行审查研究；必要时，会同有关专委会、工作机构进行审查。
审查要求、审查建议的内容不完整的，应当自收到审查要求、审查建议之日起五个工作日内告知审查要求、审查建议提起人予以补充完整。对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_0c36f6d1d318_25 := remaining .workday 5
theorem rule_0c36f6d1d318_25 (used : Nat) :
    (∃ r : Int, check_0c36f6d1d318_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0c36f6d1d318_25 .workday 4, check_0c36f6d1d318_25 .workday 5, check_0c36f6d1d318_25 .workday 6, check_0c36f6d1d318_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第二十六条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划的；
（五）其他不需启动审查程序的情形。
法制工作委员会应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_0c36f6d1d318_26 := remaining .day 10
theorem rule_0c36f6d1d318_26 (used : Nat) :
    (∃ r : Int, check_0c36f6d1d318_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0c36f6d1d318_26 .day 9, check_0c36f6d1d318_26 .day 10, check_0c36f6d1d318_26 .day 11, check_0c36f6d1d318_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第三十七条　经市或者区人大常委会会议审议，认为规范性文件存在本条例第十五条所列情形之一，予以撤销的，市或者区人大常委会作出的撤销决定，应当向社会公布；市或者区人大常委会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向市或者区人大常委会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_0c36f6d1d318_37 := remaining .day 30
theorem rule_0c36f6d1d318_37 (used : Nat) :
    (∃ r : Int, check_0c36f6d1d318_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c36f6d1d318_37 .day 29, check_0c36f6d1d318_37 .day 30, check_0c36f6d1d318_37 .day 31, check_0c36f6d1d318_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第四十九条　法制工作委员会应当每年向本级人大常委会报告备案审查工作情况，由常委会会议审议。
备案审查工作报告应当包括规范性文件报送备案的情况、开展审查的情况、审查中发现的主要问题、纠正处理的情况、备案审查制度和能力建设情况等内容。
备案审查工作报告经人大常委会会议审议后在本级人大常委会公报和门户网站上公开。规范性文件备案审查的典型案例应当一并向社会公开。
法制工作委员会应当自备案审查工作情况报告审议结束之日起三十日内将本级人大常委会听取和审议备案审查工作报告的情况，报告上一级人大常委会。
日数余量 · 「自备案审查工作情况报告审议结束之日起三十日内」
-/
def check_0c36f6d1d318_49 := remaining .day 30
theorem rule_0c36f6d1d318_49 (used : Nat) :
    (∃ r : Int, check_0c36f6d1d318_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c36f6d1d318_49 .day 29, check_0c36f6d1d318_49 .day 30, check_0c36f6d1d318_49 .day 31, check_0c36f6d1d318_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文
第十七条　工资集体协商的提出方向对方提交协商意向书，提出协商的主要内容、时间等。
接受协商意向书的一方，应当在五个工作日内予以书面答复，商定工资集体协商会议的时间。
工作日数余量 · 「五个工作日内」
-/
def check_47fa301e08d2_17 := remaining .workday 5
theorem rule_47fa301e08d2_17 (used : Nat) :
    (∃ r : Int, check_47fa301e08d2_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_47fa301e08d2_17 .workday 4, check_47fa301e08d2_17 .workday 5, check_47fa301e08d2_17 .workday 6, check_47fa301e08d2_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文
第二十九条　违反本条例规定有下列行为之一的，由劳动行政部门责令改正：
(一)一方提出协商要求，另一方拒绝协商或者拖延答复的；
(二)不提供与工资集体协商有关信息和资料的；
(三)企业不向协商代表提供开展工资集体协商所必需的工作条件和工作时间的；
(四)阻碍开展工资集体协商的。
任一情形 · 「违反本条例规定有下列行为之一的，由劳动行政部门责令改正：」
-/
def check_47fa301e08d2_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_47fa301e08d2_29 (x1 x2 x3 x4 : Bool) :
    check_47fa301e08d2_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_47fa301e08d2_29, and_assoc]
example : (check_47fa301e08d2_29 false false false false, check_47fa301e08d2_29 false false false true, check_47fa301e08d2_29 true false false false) =
    (false, true, true) := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第十二条　新设立的单位应当自设立之日起三十日内，持单位设立批准文件或者营业执照到市住房公积金管理中心办理住房公积金缴存登记，并为本单位职工办理住房公积金账户设立手续。
单位合并、分立、撤销、破产或者解散的，应当在三十日内由原单位或者清算组织到市住房公积金管理中心办理变更登记或者注销登记，并为本单位职工办理住房公积金账户转移或者封存手续。
单位名称、地址和职工姓名发生变更的，应当自变更之日起三十日内由单位到市住房公积金管理中心办理变更登记。
日数余量 · 「自设立之日起三十日内」
-/
def check_545467a8a381_12 := remaining .day 30
theorem rule_545467a8a381_12 (used : Nat) :
    (∃ r : Int, check_545467a8a381_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_545467a8a381_12 .day 29, check_545467a8a381_12 .day 30, check_545467a8a381_12 .day 31, check_545467a8a381_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第十三条　单位招用或者调入职工的，应当自招用或者调入职工之日起三十日内向市住房公积金管理中心办理缴存登记，并办理职工住房公积金账户的设立或者转移手续。
单位与职工签订劳动合同，应当明确单位有按规定为职工缴存住房公积金的义务。
日数余量 · 「自招用或者调入职工之日起三十日内」
-/
def check_545467a8a381_13 := remaining .day 30
theorem rule_545467a8a381_13 (used : Nat) :
    (∃ r : Int, check_545467a8a381_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_545467a8a381_13 .day 29, check_545467a8a381_13 .day 30, check_545467a8a381_13 .day 31, check_545467a8a381_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第十五条　职工在退休之前，与单位终止劳动关系且不符合住房公积金提取条件的，单位应当在终止劳动关系之日起三十日内，到市住房公积金管理中心为该职工办理住房公积金封存手续。职工与新单位重新建立劳动关系的，新单位应当自建立劳动关系之日起三十日内到市住房公积金管理中心办理住房公积金启封和转移手续。
日数余量 · 「自建立劳动关系之日起三十日内」
-/
def check_545467a8a381_15 := remaining .day 30
theorem rule_545467a8a381_15 (used : Nat) :
    (∃ r : Int, check_545467a8a381_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_545467a8a381_15 .day 29, check_545467a8a381_15 .day 30, check_545467a8a381_15 .day 31, check_545467a8a381_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第十九条　单位应当自每月发放职工工资之日起五日内办理住房公积金缴存手续，并将代扣的职工个人缴存的住房公积金和单位为职工缴存的住房公积金，汇缴到市住房公积金管理中心在受委托银行开立的住房公积金专户内。
前款缴存的住房公积金应当计入职工住房公积金账户。
日数余量 · 「自每月发放职工工资之日起五日内」
-/
def check_545467a8a381_19 := remaining .day 5
theorem rule_545467a8a381_19 (used : Nat) :
    (∃ r : Int, check_545467a8a381_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_545467a8a381_19 .day 4, check_545467a8a381_19 .day 5, check_545467a8a381_19 .day 6, check_545467a8a381_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第四十二条　职工有权查询本人住房公积金的缴存、提取、贷款情况。单位有权查询本单位住房公积金的缴存情况。市住房公积金管理中心不得拒绝职工和单位的查询申请。
职工和单位对查询结果有异议的，可以申请市住房公积金管理中心复核。市住房公积金管理中心应当自收到申请之日起五日内给予书面答复。
日数余量 · 「自收到申请之日起五日内」
-/
def check_545467a8a381_42 := remaining .day 5
theorem rule_545467a8a381_42 (used : Nat) :
    (∃ r : Int, check_545467a8a381_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_545467a8a381_42 .day 4, check_545467a8a381_42 .day 5, check_545467a8a381_42 .day 6, check_545467a8a381_42 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第四十七条　违反本条例规定，单位不办理住房公积金缴存登记或者不为本单位职工办理住房公积金账户设立手续的，由市住房公积金管理中心责令限期办理；逾期不办理的，处以一万元以上五万元以下罚款；对单位负责人处以三千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_545467a8a381_47 := inBand 1000000 5000000
theorem rule_545467a8a381_47 (fen : Nat) :
    check_545467a8a381_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_545467a8a381_47 999999, check_545467a8a381_47 1000000, check_545467a8a381_47 5000000, check_545467a8a381_47 5000001) =
    (false, true, true, false) := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第四十九条　违反本条例规定，单位拒绝接受监督检查或者谎报、瞒报相关信息的，由市住房公积金管理中心责令限期改正；逾期不改正的，可处以三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_545467a8a381_49 := inBand 300000 3000000
theorem rule_545467a8a381_49 (fen : Nat) :
    check_545467a8a381_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_545467a8a381_49 299999, check_545467a8a381_49 300000, check_545467a8a381_49 3000000, check_545467a8a381_49 3000001) =
    (false, true, true, false) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文
第二十一条　用热户有下列行为之一造成室内温度达不到标准的，由其自行承担责任，造成其他用热户温度也达不到标准的，应承担相应的民事责任：
（一）改变房屋结构或者室内供热设施的；
（二）遮挡散热器影响供热效果的；
（三）排放和取用供热系统内热水的；
（四）擅自安装其他设施影响供热效果的。
任一情形 · 「用热户有下列行为之一造成室内温度达不到标准的，由其自行承担责任，造成其他用热户温度也达不到标准的，应承担相应的民事责任：」
-/
def check_0ce0f903c0b2_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0ce0f903c0b2_21 (x1 x2 x3 x4 : Bool) :
    check_0ce0f903c0b2_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0ce0f903c0b2_21, and_assoc]
example : (check_0ce0f903c0b2_21 false false false false, check_0ce0f903c0b2_21 false false false true, check_0ce0f903c0b2_21 true false false false) =
    (false, true, true) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文
第三十九条　建设单位违反本条例规定，由市供热办公室按照下列规定予以处罚：
（一）违反供热专项规划擅自建设热源厂的，责令停止建设；逾期不改正的，予以拆除，并处十万元以上二十万元以下罚款。
（二）违反供热专项规划擅自并入供热管网的，责令限期改正，补办相关手续；逾期不改正的，按照收费面积每平方米十元的标准处以罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_0ce0f903c0b2_39 := inBand 10000000 20000000
theorem rule_0ce0f903c0b2_39 (fen : Nat) :
    check_0ce0f903c0b2_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_0ce0f903c0b2_39 9999999, check_0ce0f903c0b2_39 10000000, check_0ce0f903c0b2_39 20000000, check_0ce0f903c0b2_39 20000001) =
    (false, true, true, false) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文
第四十条　供热单位违反本条例规定，有下列行为之一的，由供热办公室责令限期改正；逾期不改正的，处三万元以上十万元以下罚款；给用热户造成损失的，依法予以赔偿：
（一）不按供热期规定供热的；
（二）擅自改建、拆除、迁移供热设施的；
（三）按照供热专项规划具备供热能力而拒绝供热的；
（四）因擅自停热、不按规定供热或者不及时抢修，影响用热户生产、生活的；
（五）不按照供热计量规定实施计量收费的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_0ce0f903c0b2_40 := inBand 3000000 10000000
theorem rule_0ce0f903c0b2_40 (fen : Nat) :
    check_0ce0f903c0b2_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_0ce0f903c0b2_40 2999999, check_0ce0f903c0b2_40 3000000, check_0ce0f903c0b2_40 10000000, check_0ce0f903c0b2_40 10000001) =
    (false, true, true, false) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文
第四十二条　单位和个人违反本条例第三十五条规定，从事危害共用供热设施安全活动的，由区供热办公室责令限期改正；逾期不改正的，处二千元以上一万元以下罚款；情节严重的，处三万元以上十万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_0ce0f903c0b2_42 := inBand 200000 1000000
theorem rule_0ce0f903c0b2_42 (fen : Nat) :
    check_0ce0f903c0b2_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0ce0f903c0b2_42 199999, check_0ce0f903c0b2_42 200000, check_0ce0f903c0b2_42 1000000, check_0ce0f903c0b2_42 1000001) =
    (false, true, true, false) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第十七条　供电企业应当按照供用电合同约定的日期抄录用电计量装置记录的用电数据。因用户原因不能按期抄录用电计量装置记录用电数据的，供电企业可以暂时按照用户上一次结算的用电量收取电费，待下一次抄表结算时一并结清电费差额。
供电企业对大电力用户每月抄表不得超过三次，在抄表后五日内结清电费。
日数余量 · 「五日内」
-/
def check_1932c9dd51bc_17 := remaining .day 5
theorem rule_1932c9dd51bc_17 (used : Nat) :
    (∃ r : Int, check_1932c9dd51bc_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1932c9dd51bc_17 .day 4, check_1932c9dd51bc_17 .day 5, check_1932c9dd51bc_17 .day 6, check_1932c9dd51bc_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第十八条　供电企业向用户供电，不得有下列行为：
（一）违法分摊应当由供电企业承担的相关费用；
（二）擅自改变收费项目、提高收费标准；
（三）为用户指定电力工程的设计、施工单位和用电设备、材料的供应单位；
（四）违法增设供电条件或者违反行业规范变相增加用户负担；
（五）其他损害用户利益的行为。
禁止行为 · 「供电企业向用户供电，不得有下列行为：」
-/
def check_1932c9dd51bc_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1932c9dd51bc_18 (x1 x2 x3 x4 x5 : Bool) :
    check_1932c9dd51bc_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1932c9dd51bc_18, and_assoc]
example : (check_1932c9dd51bc_18 false false false false false, check_1932c9dd51bc_18 false false false false true, check_1932c9dd51bc_18 true false false false false) =
    (false, true, true) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第四十条　禁止下列供电行为：
（一）未取得《电力业务许可证》或者超出许可范围供电；
（二）违反国家规定，拒绝受理本营业区域内单位和个人用电申请；
（三）不执行国家规定的电价标准；
（四）不按照规定的序位限电、停电；
（五）违反规定擅自中止供电。
禁止行为 · 「禁止下列供电行为：」
-/
def check_1932c9dd51bc_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1932c9dd51bc_40 (x1 x2 x3 x4 x5 : Bool) :
    check_1932c9dd51bc_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1932c9dd51bc_40, and_assoc]
example : (check_1932c9dd51bc_40 false false false false false, check_1932c9dd51bc_40 false false false false true, check_1932c9dd51bc_40 true false false false false) =
    (false, true, true) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第四十五条　供电企业违反本条例第十八条第（一）项、第（三）项、第（四）项、第（五）项规定的，由市电力管理部门给予警告，责令改正；拒不改正的，处一万元以上五万元以下罚款；违反第（二）项规定的，由市场监管行政主管部门依法予以处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1932c9dd51bc_45 := inBand 1000000 5000000
theorem rule_1932c9dd51bc_45 (fen : Nat) :
    check_1932c9dd51bc_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1932c9dd51bc_45 999999, check_1932c9dd51bc_45 1000000, check_1932c9dd51bc_45 5000000, check_1932c9dd51bc_45 5000001) =
    (false, true, true, false) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第四十六条　单位和个人违反本条例第四十条第（一）项规定供电的，由市电力行政主管部门责令改正，没收违法所得，并可处违法所得一倍以上五倍以下罚款；违反第（二）项、第（四）项、第（五）项规定的，由市电力行政主管部门责令改正，并可处一万元以上五万元以下罚款；违反第（三）项规定的，由市场监管行政主管部门依法予以处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1932c9dd51bc_46 := inBand 1000000 5000000
theorem rule_1932c9dd51bc_46 (fen : Nat) :
    check_1932c9dd51bc_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1932c9dd51bc_46 999999, check_1932c9dd51bc_46 1000000, check_1932c9dd51bc_46 5000000, check_1932c9dd51bc_46 5000001) =
    (false, true, true, false) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第四十八条　物业管理服务企业和其他物业管理人违反本条例第四十四条规定，擅自拉闸断电的，由电力管理部门责令改正，并可处一千元以上五千元以下罚款；给用户造成损失的，应当依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1932c9dd51bc_48 := inBand 100000 500000
theorem rule_1932c9dd51bc_48 (fen : Nat) :
    check_1932c9dd51bc_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1932c9dd51bc_48 99999, check_1932c9dd51bc_48 100000, check_1932c9dd51bc_48 500000, check_1932c9dd51bc_48 500001) =
    (false, true, true, false) := by decide

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文
第四十一条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_cadd6af4b158_41 := reached 20241101
theorem rule_cadd6af4b158_41 (d : Nat) (h : check_cadd6af4b158_41 d) (later : Nat) (le : d ≤ later) :
    check_cadd6af4b158_41 later := reached_later h le
example : ¬ check_cadd6af4b158_41 20241031 ∧ check_cadd6af4b158_41 20241101 := by
  unfold check_cadd6af4b158_41 reached
  decide

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文
第十七条　数据使用单位申请获取有条件共享的政务数据，应当通过共享平台向数据提供单位提出共享申请。
数据提供单位应当自受理申请之日起两个工作日内向数据使用单位通过共享平台提供政务数据；不同意共享的，向数据使用单位说明理由并提供依据。存在分歧的由双方协商解决，协商不成的，由市互联网信息主管部门研究决定。
工作日数余量 · 「自受理申请之日起两个工作日内」
-/
def check_2523c83fab3b_17 := remaining .workday 2
theorem rule_2523c83fab3b_17 (used : Nat) :
    (∃ r : Int, check_2523c83fab3b_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_2523c83fab3b_17 .workday 1, check_2523c83fab3b_17 .workday 2, check_2523c83fab3b_17 .workday 3, check_2523c83fab3b_17 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文
第五十七条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_2523c83fab3b_57 := reached 20190101
theorem rule_2523c83fab3b_57 (d : Nat) (h : check_2523c83fab3b_57 d) (later : Nat) (le : d ≤ later) :
    check_2523c83fab3b_57 later := reached_later h le
example : ¬ check_2523c83fab3b_57 20181231 ∧ check_2523c83fab3b_57 20190101 := by
  unfold check_2523c83fab3b_57 reached
  decide

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文
第四十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_2deb94a4c7e5_43 := reached 20260101
theorem rule_2deb94a4c7e5_43 (d : Nat) (h : check_2deb94a4c7e5_43 d) (later : Nat) (le : d ≤ later) :
    check_2deb94a4c7e5_43 later := reached_later h le
example : ¬ check_2deb94a4c7e5_43 20251231 ∧ check_2deb94a4c7e5_43 20260101 := by
  unfold check_2deb94a4c7e5_43 reached
  decide

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文
第三十条　本市支持企业加大对科技成果转化的投入，有下列情形之一的，市和区人民政府按照本市有关规定给予财政资金资助、奖励、补贴等政策支持：
（一）承接转化重大创新项目；
（二）承接转化科技成果形成的重点新产品；
（三）与研究开发机构、高等院校合作转化科技成果；
（四）自建或者与研究开发机构、高等院校合作建立重点实验室、工程实验室、工程中心、研发中心、研究院等创新机构；
（五）自建或者与研究开发机构、高等院校合作建立中间试验、工业性试验等科技成果转化平台。
任一情形 · 「本市支持企业加大对科技成果转化的投入，有下列情形之一的，市和区人民政府按照本市有关规定给予财政资金资助、奖励、补贴等政策支持：」
-/
def check_6fa23c517bf7_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6fa23c517bf7_30 (x1 x2 x3 x4 x5 : Bool) :
    check_6fa23c517bf7_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6fa23c517bf7_30, and_assoc]
example : (check_6fa23c517bf7_30 false false false false false, check_6fa23c517bf7_30 false false false false true, check_6fa23c517bf7_30 true false false false false) =
    (false, true, true) := by decide

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文
第四十二条　在技术交易活动中，禁止下列行为：
（一）侵犯他人知识产权、技术权益；
（二）窃取、泄露他人技术秘密；
（三）假冒专利技术；
（四）做虚假广告、宣传；
（五）串通招标、投标；
（六）以欺骗、胁迫等手段签订技术合同；
（七）国家法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_6fa23c517bf7_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6fa23c517bf7_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6fa23c517bf7_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6fa23c517bf7_42, and_assoc]
example : (check_6fa23c517bf7_42 false false false false false false false, check_6fa23c517bf7_42 false false false false false false true, check_6fa23c517bf7_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文
第三十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_9bfd96fc31c7_34 := reached 20240101
theorem rule_9bfd96fc31c7_34 (d : Nat) (h : check_9bfd96fc31c7_34 d) (later : Nat) (le : d ≤ later) :
    check_9bfd96fc31c7_34 later := reached_later h le
example : ¬ check_9bfd96fc31c7_34 20231231 ∧ check_9bfd96fc31c7_34 20240101 := by
  unfold check_9bfd96fc31c7_34 reached
  decide

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文
第五条　公共汽车、客运出租汽车、客运长途汽车、城市轨道客运列车及车站的经营者，应当在取得工商行政管理部门、行业主管部门审批手续后十日内到公交治安管理部门办理备案手续，领取备案标志。
备案内容变更的，按前款规定重新备案。
日数余量 · 「十日内」
-/
def check_3e00f0a7cfa9_5 := remaining .day 10
theorem rule_3e00f0a7cfa9_5 (used : Nat) :
    (∃ r : Int, check_3e00f0a7cfa9_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3e00f0a7cfa9_5 .day 9, check_3e00f0a7cfa9_5 .day 10, check_3e00f0a7cfa9_5 .day 11, check_3e00f0a7cfa9_5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文
第十七条　违反本条例第六条规定的，由公交治安管理部门责令改正，并可以处二千元以上一万元以下罚款。
城市轨道客运列车存在重大治安安全隐患的，由市公安机关责令停止运营活动，并向市人民政府备案。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3e00f0a7cfa9_17 := inBand 200000 1000000
theorem rule_3e00f0a7cfa9_17 (fen : Nat) :
    check_3e00f0a7cfa9_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3e00f0a7cfa9_17 199999, check_3e00f0a7cfa9_17 200000, check_3e00f0a7cfa9_17 1000000, check_3e00f0a7cfa9_17 1000001) =
    (false, true, true, false) := by decide

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文
第十八条　违反本条例第七条、第八条规定的，由公交治安管理部门责令限期整改；逾期不改的，对直接负责的主管人员和直接责任人员处一千元以下罚款，并对单位处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3e00f0a7cfa9_18 := inBand 500000 1000000
theorem rule_3e00f0a7cfa9_18 (fen : Nat) :
    check_3e00f0a7cfa9_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3e00f0a7cfa9_18 499999, check_3e00f0a7cfa9_18 500000, check_3e00f0a7cfa9_18 1000000, check_3e00f0a7cfa9_18 1000001) =
    (false, true, true, false) := by decide

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文
第二十条　市政消防供水设施项目竣工后，建设单位应当按照国家和本市有关规定组织供水单位等相关单位验收。
验收合格后三十个工作日内，建设单位应当将消防供水设施的建设资料移交给维护管理单位。移交接管手续办理完毕前，由建设单位负责消防供水设施的维护管理。
工作日数余量 · 「三十个工作日内」
-/
def check_dfe24e93943f_20 := remaining .workday 30
theorem rule_dfe24e93943f_20 (used : Nat) :
    (∃ r : Int, check_dfe24e93943f_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_dfe24e93943f_20 .workday 29, check_dfe24e93943f_20 .workday 30, check_dfe24e93943f_20 .workday 31, check_dfe24e93943f_20 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文
第四十二条　本条例自2024年11月9日起施行。
施行日 · 「本条例自2024年11月9日起施行。」
-/
def check_dfe24e93943f_42 := reached 20241109
theorem rule_dfe24e93943f_42 (d : Nat) (h : check_dfe24e93943f_42 d) (later : Nat) (le : d ≤ later) :
    check_dfe24e93943f_42 later := reached_later h le
example : ¬ check_dfe24e93943f_42 20241108 ∧ check_dfe24e93943f_42 20241109 := by
  unfold check_dfe24e93943f_42 reached
  decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文
第二十二条　禁止下列危害公共电信基础设施安全的行为：
（一）在重要公共电信基础设施保护范围内挖沙、挖沟、取土、建造房屋、爆破、堆放易燃易爆物品等；
（二）在标明埋有地下管道、光缆电缆等标志的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣；
（三）擅自改动或者迁移电信管线、基站、铁塔等公共电信基础设施；
（四）擅自涂改、移动、拆除或者损毁公共电信基础设施保护标志；
（五）其他危害公共电信基础设施安全的行为。
禁止行为 · 「禁止下列危害公共电信基础设施安全的行为：」
-/
def check_ee90328799ee_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ee90328799ee_22 (x1 x2 x3 x4 x5 : Bool) :
    check_ee90328799ee_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ee90328799ee_22, and_assoc]
example : (check_ee90328799ee_22 false false false false false, check_ee90328799ee_22 false false false false true, check_ee90328799ee_22 true false false false false) =
    (false, true, true) := by decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文
第二十五条　违反本条例规定，公共电信基础设施的运营者未在重要公共电信基础设施上或者周围设置防护设施或者标志的，由市电信管理部门责令改正；拒不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_ee90328799ee_25 := inBand 500000 1000000
theorem rule_ee90328799ee_25 (fen : Nat) :
    check_ee90328799ee_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ee90328799ee_25 499999, check_ee90328799ee_25 500000, check_ee90328799ee_25 1000000, check_ee90328799ee_25 1000001) =
    (false, true, true, false) := by decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文
第二十六条　违反本条例规定，有下列行为之一，造成公共电信基础设施损坏的，由市电信管理部门责令改正，拒不改正的，对个人处以二千元以上五千元以下罚款，对单位处以二万元以上十万元以下罚款；违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》处理；构成犯罪的，依法追究刑事责任：
（一）在重要公共电信基础设施保护范围内挖沙、挖沟、取土、建造房屋、爆破、堆放易燃易爆物品的；
（二）在标明埋有地下管道、光缆电缆等标志的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣的；
（三）擅自改动或者迁移电信管线、基站、铁塔等公共电信基础设施的；
（四）擅自涂改、移动、拆除或者损毁公共电信基础设施保护标志的；
（五）其他危害公共电信基础设施安全的行为。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_ee90328799ee_26 := inBand 200000 500000
theorem rule_ee90328799ee_26 (fen : Nat) :
    check_ee90328799ee_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_ee90328799ee_26 199999, check_ee90328799ee_26 200000, check_ee90328799ee_26 500000, check_ee90328799ee_26 500001) =
    (false, true, true, false) := by decide

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文
第三十二条　违反本条例有下列行为之一的，由城市管理综合行政执法部门责令改正；拒不改正的，按以下规定予以处罚：
（一）在公园内乱刻乱画，随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖及其他物品的，处五十元罚款；
（二）损毁公园花草树木，损坏设施设备的，处五十元以上五百元以下罚款；
（三）在公园内擅自散发宣传品、贩卖物品的，处二百元以上二千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_f36e820925ef_32 := inBand 5000 50000
theorem rule_f36e820925ef_32 (fen : Nat) :
    check_f36e820925ef_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_f36e820925ef_32 4999, check_f36e820925ef_32 5000, check_f36e820925ef_32 50000, check_f36e820925ef_32 50001) =
    (false, true, true, false) := by decide

/- 《天津市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
原文
第八条　应聘警务辅助人员应当同时具备下列条件：
（一）具有中华人民共和国国籍；
（二）拥护中国共产党领导，拥护中华人民共和国宪法，遵守法律、法规，品行端正；
（三）年满十八周岁；
（四）具有正常履行职责所需的身体条件和心理素质；
（五）具有符合岗位要求的文化程度和工作能力；
（六）法律、法规规定的其他条件。
全部条件 · 「应聘警务辅助人员应当同时具备下列条件：」
-/
def check_46b7a8148646_8 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_46b7a8148646_8 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_46b7a8148646_8 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_46b7a8148646_8, and_assoc]
example : (check_46b7a8148646_8 true true true true true true, check_46b7a8148646_8 true true true true true false, check_46b7a8148646_8 false true true true true true) =
    (true, false, false) := by decide

/- 《天津市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
原文
第十条　有下列情形之一的，不得招聘为警务辅助人员：
（一）受过刑事处罚或者治安管理处罚的；
（二）曾因违纪、违规被开除、辞退或者解聘的；
（三）有较为严重的个人不良信用记录的；
（四）不适合从事警务辅助工作的其他情形。
任一情形 · 「有下列情形之一的，不得招聘为警务辅助人员：」
-/
def check_46b7a8148646_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_46b7a8148646_10 (x1 x2 x3 x4 : Bool) :
    check_46b7a8148646_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_46b7a8148646_10, and_assoc]
example : (check_46b7a8148646_10 false false false false, check_46b7a8148646_10 false false false true, check_46b7a8148646_10 true false false false) =
    (false, true, true) := by decide

/- 《天津市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
原文
第十七条　警务辅助人员有下列情形之一的，依法解除劳动合同：
（一）在试用期间被证明不符合录用条件的；
（二）严重违反警务辅助人员管理规定的；
（三）严重失职给公安机关造成重大损害或者不良影响的；
（四）被依法追究刑事责任的；
（五）法律、法规规定解除劳动合同的其他情形。
任一情形 · 「警务辅助人员有下列情形之一的，依法解除劳动合同：」
-/
def check_46b7a8148646_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_46b7a8148646_17 (x1 x2 x3 x4 x5 : Bool) :
    check_46b7a8148646_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_46b7a8148646_17, and_assoc]
example : (check_46b7a8148646_17 false false false false false, check_46b7a8148646_17 false false false false true, check_46b7a8148646_17 true false false false false) =
    (false, true, true) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文
第五十六条　违反本条例第三十九条第二款规定，造成车辆严重堵塞的，由市交通运输主管部门责令改正，可处二千元以上一万元以下罚款。
违反本条例第三十九条第三款规定，收费公路经营企业擅自停止收费公路收费站、服务区运营或者封闭互通立交匝道的，由市交通运输主管部门责令改正，并处三万元以上十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_14204e7dde11_56 := inBand 200000 1000000
theorem rule_14204e7dde11_56 (fen : Nat) :
    check_14204e7dde11_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_14204e7dde11_56 199999, check_14204e7dde11_56 200000, check_14204e7dde11_56 1000000, check_14204e7dde11_56 1000001) =
    (false, true, true, false) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第八条　个人养犬应当符合下列条件：
（一）具有本市常住户口、暂住证件或者其他合法身份证明；
（二）具有完全民事行为能力；
（三）有独户居住条件。
全部条件 · 「个人养犬应当符合下列条件：」
-/
def check_47538edad17c_8 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_47538edad17c_8 (x1 x2 x3 : Bool) :
    check_47538edad17c_8 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_47538edad17c_8, and_assoc]
example : (check_47538edad17c_8 true true true, check_47538edad17c_8 true true false, check_47538edad17c_8 false true true) =
    (true, false, false) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第九条　单位养犬应当符合下列条件：
（一）国家级文物保护单位、危险物品存放单位、重要仓储单位、动物表演单位以及部队、公安、科研、医疗卫生等单位，因工作特殊需要养犬；
（二）有远离居民区的饲养场地，有专人负责驯养管理，不影响周边居民正常生活；
（三）有安全、牢固的犬笼、犬舍等饲养、管理设施和健全的安全管理制度。
全部条件 · 「单位养犬应当符合下列条件：」
-/
def check_47538edad17c_9 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_47538edad17c_9 (x1 x2 x3 : Bool) :
    check_47538edad17c_9 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_47538edad17c_9, and_assoc]
example : (check_47538edad17c_9 true true true, check_47538edad17c_9 true true false, check_47538edad17c_9 false true true) =
    (true, false, false) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第十三条　所养犬死亡、丢失的，养犬人应当自所养犬死亡、丢失之日起十五日内办理注销登记手续。
所养犬买卖、赠与他人或者随单位、个人迁移的，应当自受让、受赠或者迁移之日起十五日内办理变更登记手续。
禁止重点管理区所养犬到一般管理区登记。一般管理区所养犬迁移到重点管理区的，应当重新办理养犬登记。
日数余量 · 「自所养犬死亡、丢失之日起十五日内」
-/
def check_47538edad17c_13 := remaining .day 15
theorem rule_47538edad17c_13 (used : Nat) :
    (∃ r : Int, check_47538edad17c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_47538edad17c_13 .day 14, check_47538edad17c_13 .day 15, check_47538edad17c_13 .day 16, check_47538edad17c_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第十七条　开办犬类养殖场、犬类交易市场和为犬类服务的医疗机构，应当依法办理工商登记，并在领取营业执照后五日内向公安机关备案。
重点管理区内，禁止开办犬类养殖场、犬类交易市场，禁止举办犬类的展览展销活动。
禁止在犬类养殖场和犬类交易市场以外的公共场所从事犬类交易。
出售犬类必须出具畜牧部门核发的动物检疫证明和犬类免疫证。
日数余量 · 「五日内」
-/
def check_47538edad17c_17 := remaining .day 5
theorem rule_47538edad17c_17 (used : Nat) :
    (∃ r : Int, check_47538edad17c_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_47538edad17c_17 .day 4, check_47538edad17c_17 .day 5, check_47538edad17c_17 .day 6, check_47538edad17c_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第二十六条　违反本条例规定，未办理养犬登记或者提供虚假证明材料骗取公安机关养犬登记的，由公安机关没收其犬，注销养犬登记证，并可对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_47538edad17c_26 := inBand 100000 500000
theorem rule_47538edad17c_26 (fen : Nat) :
    check_47538edad17c_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_47538edad17c_26 99999, check_47538edad17c_26 100000, check_47538edad17c_26 500000, check_47538edad17c_26 500001) =
    (false, true, true, false) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第二十七条　违反本条例规定，携犬出户未携带养犬登记证的，由公安部门暂扣其犬，责令改正；不改正的，没收其犬。
违反本条例规定，未办理养犬注册的，由公安部门暂扣其犬，责令改正，拒不改正的，没收其犬，并可以对重点管理区内单位处一千元以上五千元以下罚款，个人处一百元以上五百元以下罚款；对一般管理区内单位或者个人处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_47538edad17c_27 := inBand 100000 500000
theorem rule_47538edad17c_27 (fen : Nat) :
    check_47538edad17c_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_47538edad17c_27 99999, check_47538edad17c_27 100000, check_47538edad17c_27 500000, check_47538edad17c_27 500001) =
    (false, true, true, false) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第二十八条　违反本条例规定，在重点管理区内开办犬类养殖场、犬类交易市场，举办犬类展览展销活动的，由公安机关没收其犬和非法所得，并对单位处五千元以上二万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_47538edad17c_28 := inBand 500000 2000000
theorem rule_47538edad17c_28 (fen : Nat) :
    check_47538edad17c_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_47538edad17c_28 499999, check_47538edad17c_28 500000, check_47538edad17c_28 2000000, check_47538edad17c_28 2000001) =
    (false, true, true, false) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第二十九条　违反本条例规定，在犬类养殖场、犬类交易市场以外的公共场所从事犬类交易的，由公安机关没收其犬和非法所得，并对出售人处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_47538edad17c_29 := inBand 10000 50000
theorem rule_47538edad17c_29 (fen : Nat) :
    check_47538edad17c_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_47538edad17c_29 9999, check_47538edad17c_29 10000, check_47538edad17c_29 50000, check_47538edad17c_29 50001) =
    (false, true, true, false) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第三十条　违反本条例第十九条第（一）、（二）、（三）、（四）、（六）、（八）项规定的，由公安机关予以警告，并可处一百元以上五百元以下罚款；情节严重的，由公安机关没收其犬，并注销犬类登记证。
违反本条例第十九条第（五）项规定的，由市容环卫部门责令其清除，并可处五十元罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_47538edad17c_30 := inBand 10000 50000
theorem rule_47538edad17c_30 (fen : Nat) :
    check_47538edad17c_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_47538edad17c_30 9999, check_47538edad17c_30 10000, check_47538edad17c_30 50000, check_47538edad17c_30 50001) =
    (false, true, true, false) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第三十一条　违反本条例规定，未办理养犬变更、注销登记手续的，由公安机关责令补办手续，并可处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_47538edad17c_31 := inBand 10000 50000
theorem rule_47538edad17c_31 (fen : Nat) :
    check_47538edad17c_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_47538edad17c_31 9999, check_47538edad17c_31 10000, check_47538edad17c_31 50000, check_47538edad17c_31 50001) =
    (false, true, true, false) := by decide

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文
第五十四条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_c1f051990a50_54 := reached 20210101
theorem rule_c1f051990a50_54 (d : Nat) (h : check_c1f051990a50_54 d) (later : Nat) (le : d ≤ later) :
    check_c1f051990a50_54 later := reached_later h le
example : ¬ check_c1f051990a50_54 20201231 ∧ check_c1f051990a50_54 20210101 := by
  unfold check_c1f051990a50_54 reached
  decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文
第三十九条　拖拉机、联合收割机投入使用前，其所有人应当按照规定向所在地的区农业机械化主管部门申请登记。经安全检验合格的，区农业机械化主管部门应当在两个工作日内予以登记并核发相应的行驶证和牌照。
拖拉机、联合收割机未经年度安全检验或者安全检验不合格的，不得使用。
工作日数余量 · 「两个工作日内」
-/
def check_140d55b85f46_39 := remaining .workday 2
theorem rule_140d55b85f46_39 (used : Nat) :
    (∃ r : Int, check_140d55b85f46_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_140d55b85f46_39 .workday 1, check_140d55b85f46_39 .workday 2, check_140d55b85f46_39 .workday 3, check_140d55b85f46_39 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文
第四十条　拖拉机、联合收割机操作人员应当按照规定，参加区农业机械化主管部门组织的考试。考试合格的，区农业机械化主管部门应当在两个工作日内核发操作证件。未取得操作证件的，不得操作拖拉机、联合收割机。
工作日数余量 · 「两个工作日内」
-/
def check_140d55b85f46_40 := remaining .workday 2
theorem rule_140d55b85f46_40 (used : Nat) :
    (∃ r : Int, check_140d55b85f46_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_140d55b85f46_40 .workday 1, check_140d55b85f46_40 .workday 2, check_140d55b85f46_40 .workday 3, check_140d55b85f46_40 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文
第四十八条　拖拉机、联合收割机投入使用前未申请登记的，由所在地的区农业机械化主管部门责令其所有人限期办理申报登记手续；逾期不办理的，责令停止使用；拒不停止使用的，依法扣押拖拉机、联合收割机，并处两百元以上两千元以下罚款。
当事人补办相关手续的，应当及时退还扣押的拖拉机、联合收割机。
罚款区间 · 「两百元以上两千元以下罚款」
-/
def check_140d55b85f46_48 := inBand 20000 200000
theorem rule_140d55b85f46_48 (fen : Nat) :
    check_140d55b85f46_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_140d55b85f46_48 19999, check_140d55b85f46_48 20000, check_140d55b85f46_48 200000, check_140d55b85f46_48 200001) =
    (false, true, true, false) := by decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文
第五十条　操作未经安全检验或者安全检验不合格的拖拉机、联合收割机的，由区农业机械化主管部门对操作人员予以批评教育，责令改正；拒不改正的，处一百元以上五百元以下罚款；情节严重的，吊销有关人员的操作证件。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_140d55b85f46_50 := inBand 10000 50000
theorem rule_140d55b85f46_50 (fen : Nat) :
    check_140d55b85f46_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_140d55b85f46_50 9999, check_140d55b85f46_50 10000, check_140d55b85f46_50 50000, check_140d55b85f46_50 50001) =
    (false, true, true, false) := by decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文
第十一条　村集体经济组织应当实行民主管理。有下列情形之一的，必须经集体经济组织成员大会或者集体经济组织成员代表大会讨论通过：
（一）年度财务预算和决算；
（二）集体资产权属的变更以及经营方式的确定；
（三）以村集体资产进行的较大投资和较大资产购置；
（四）年度收益分配方案；
（五）以集体资产对经营者和使用者进行奖励；
（六）涉及集体资产的其他重要事项。
任一情形 · 「有下列情形之一的，必须经集体经济组织成员大会或者集体经济组织成员代表大会讨论通过：」
-/
def check_3983896a840e_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3983896a840e_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3983896a840e_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3983896a840e_11, and_assoc]
example : (check_3983896a840e_11 false false false false false false, check_3983896a840e_11 false false false false false true, check_3983896a840e_11 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第十条　申请农药登记，应当向市农药监督管理机构提出。市农药监督管理机构应当在接到申请之日起二十个工作日内进行初步审查，并报国务院农业行政主管部门审批。
工作日数余量 · 「二十个工作日内」
-/
def check_adb92337add6_10 := remaining .workday 20
theorem rule_adb92337add6_10 (used : Nat) :
    (∃ r : Int, check_adb92337add6_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_adb92337add6_10 .workday 19, check_adb92337add6_10 .workday 20, check_adb92337add6_10 .workday 21, check_adb92337add6_10 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第十八条　本市实行高毒、剧毒农药及杀鼠剂核准定点经营制度。
申请经营高毒、剧毒农药及杀鼠剂的单位，应当向所在区农药监督管理机构提出申请，由区农药监督管理机构报市农药监督管理机构按照销售网点布局核准经营。
经营高毒、剧毒农药及杀鼠剂的单位、个人，必须具备下列条件：
（一）经营一般农药连续三年且未出现违法行为；
（二）具有两名高级或者一名高级、两名中级农药（植保）专业技术职称的人员；
（三）已经建立完整的农药经营台帐。
全部条件 · 「经营高毒、剧毒农药及杀鼠剂的单位、个人，必须具备下列条件：」
-/
def check_adb92337add6_18 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_adb92337add6_18 (x1 x2 x3 : Bool) :
    check_adb92337add6_18 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_adb92337add6_18, and_assoc]
example : (check_adb92337add6_18 true true true, check_adb92337add6_18 true true false, check_adb92337add6_18 false true true) =
    (true, false, false) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第四十一条　违反本条例规定，未经核准销售高毒、剧毒农药及杀鼠剂的，由农药监督管理机构没收其农药；情节严重的，并处一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_adb92337add6_41 := inBand 1000000 5000000
theorem rule_adb92337add6_41 (fen : Nat) :
    check_adb92337add6_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_adb92337add6_41 999999, check_adb92337add6_41 1000000, check_adb92337add6_41 5000000, check_adb92337add6_41 5000001) =
    (false, true, true, false) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第四十二条　违反本条例规定，经营含有国家禁止使用成份卫生杀虫剂的，由农药监督管理机构没收其杀虫剂；情节严重的，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_adb92337add6_42 := inBand 300000 3000000
theorem rule_adb92337add6_42 (fen : Nat) :
    check_adb92337add6_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_adb92337add6_42 299999, check_adb92337add6_42 300000, check_adb92337add6_42 3000000, check_adb92337add6_42 3000001) =
    (false, true, true, false) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第四十四条　违反本条例规定，农药经营者未建立农药经营台账或者未开具农药销售凭证的，由农药监督管理机构责令改正；情节严重的，并处五百元以上一万元以下罚款。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def check_adb92337add6_44 := inBand 50000 1000000
theorem rule_adb92337add6_44 (fen : Nat) :
    check_adb92337add6_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_adb92337add6_44 49999, check_adb92337add6_44 50000, check_adb92337add6_44 1000000, check_adb92337add6_44 1000001) =
    (false, true, true, false) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第四十六条　违反本条例规定，在划定区域内销售禁止销售某些限制使用的农药品种的，由农药监督管理机构责令停止销售、没收其农药；情节严重的，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_adb92337add6_46 := inBand 1000000 5000000
theorem rule_adb92337add6_46 (fen : Nat) :
    check_adb92337add6_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_adb92337add6_46 999999, check_adb92337add6_46 1000000, check_adb92337add6_46 5000000, check_adb92337add6_46 5000001) =
    (false, true, true, false) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第四十七条　违反本条例规定，生产、销售的农产品，经检测超过国家农药残留限量标准的，由农业行政主管部门或者法律、法规规定的其他部门责令停止销售，监督销毁或者进行无害化处理，并没收违法所得；情节严重的，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_adb92337add6_47 := inBand 500000 3000000
theorem rule_adb92337add6_47 (fen : Nat) :
    check_adb92337add6_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_adb92337add6_47 499999, check_adb92337add6_47 500000, check_adb92337add6_47 3000000, check_adb92337add6_47 3000001) =
    (false, true, true, false) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第四十八条　违反本条例规定，在蔬菜、瓜类、果树、中草药材等作物上使用高毒、剧毒农药的，由农药监督管理机构给予警告，没收尚未使用的农药，并责令销毁其产品或者采取有效措施消除危害；情节严重的，并处五千元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，在园林绿化、一定区域内的森林病虫害、蝗虫等病虫害防治中使用高毒、剧毒农药或者将高毒、剧毒农药用于防治卫生害虫的，由农药监督管理机构给予警告，没收尚未使用的农药，并责令采取有效措施消除危害；情节严重的，并处五千元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_adb92337add6_48 := inBand 500000 3000000
theorem rule_adb92337add6_48 (fen : Nat) :
    check_adb92337add6_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_adb92337add6_48 499999, check_adb92337add6_48 500000, check_adb92337add6_48 3000000, check_adb92337add6_48 3000001) =
    (false, true, true, false) := by decide

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文
第四条　具有下列情形之一的地方性法规草案，应当听证：
(一)对全市经济和社会发展有较大影响的；
(二)社会各方面比较关注的；
(三)对公民、法人和其他组织的权利、义务或者利益有重大影响的。
任一情形 · 「具有下列情形之一的地方性法规草案，应当听证：」
-/
def check_e57897d929e7_4 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e57897d929e7_4 (x1 x2 x3 : Bool) :
    check_e57897d929e7_4 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e57897d929e7_4, and_assoc]
example : (check_e57897d929e7_4 false false false, check_e57897d929e7_4 false false true, check_e57897d929e7_4 true false false) =
    (false, true, true) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第六十五条　对饲养的动物未按照动物疫病强制免疫计划或者免疫技术规范实施免疫接种，或者对饲养的犬只未按照规定定期进行狂犬病免疫接种的，由动物防疫主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由动物防疫主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1be1187dbca8_65 := inBand 100000 500000
theorem rule_1be1187dbca8_65 (fen : Nat) :
    check_1be1187dbca8_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1be1187dbca8_65 99999, check_1be1187dbca8_65 100000, check_1be1187dbca8_65 500000, check_1be1187dbca8_65 500001) =
    (false, true, true, false) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第六十六条　未取得动物诊疗许可证从事动物诊疗活动的，由动物防疫主管部门责令停止诊疗活动，没收违法所得，并处违法所得一倍以上三倍以下罚款；违法所得不足三万元的，并处三千元以上三万元以下罚款。
动物诊疗机构未按照规定实施卫生安全防护、消毒、隔离和处置诊疗废弃物的，由动物防疫主管部门责令改正，处一千元以上一万元以下罚款；造成动物疫病扩散的，处一万元以上五万元以下罚款；情节严重的，依法吊销动物诊疗许可证。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_1be1187dbca8_66 := inBand 300000 3000000
theorem rule_1be1187dbca8_66 (fen : Nat) :
    check_1be1187dbca8_66 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_1be1187dbca8_66 299999, check_1be1187dbca8_66 300000, check_1be1187dbca8_66 3000000, check_1be1187dbca8_66 3000001) =
    (false, true, true, false) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第六十七条　违反规定，屠宰、经营、运输动物或者生产、经营、加工、贮藏、运输动物产品的，由动物防疫主管部门责令改正、采取补救措施，没收违法所得、动物和动物产品，并处同类检疫合格动物、动物产品货值金额十五倍以上三十倍以下罚款；同类检疫合格动物、动物产品货值金额不足一万元的，并处五万元以上十五万元以下罚款；其中依法应当检疫而未检疫的，依照本条例第七十条的规定处罚。
前款规定的违法行为人及其法定代表人（负责人）、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内不得从事相关活动；构成犯罪的，终身不得从事屠宰、经营、运输动物或者生产、经营、加工、贮藏、运输动物产品等相关活动。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_1be1187dbca8_67 := inBand 5000000 15000000
theorem rule_1be1187dbca8_67 (fen : Nat) :
    check_1be1187dbca8_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_1be1187dbca8_67 4999999, check_1be1187dbca8_67 5000000, check_1be1187dbca8_67 15000000, check_1be1187dbca8_67 15000001) =
    (false, true, true, false) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第六十九条　患有人畜共患传染病的人员，直接从事动物疫病监测、检测、检验检疫，动物诊疗以及易感染动物的饲养、屠宰、经营、隔离、运输等活动的，由动物防疫主管部门或者规划资源、林业部门责令改正；拒不改正的，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1be1187dbca8_69 := inBand 100000 1000000
theorem rule_1be1187dbca8_69 (fen : Nat) :
    check_1be1187dbca8_69 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1be1187dbca8_69 99999, check_1be1187dbca8_69 100000, check_1be1187dbca8_69 1000000, check_1be1187dbca8_69 1000001) =
    (false, true, true, false) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第七十条　屠宰、经营、运输的动物未附有检疫证明，经营和运输的动物产品未附有检疫证明、检疫标志的，由动物防疫主管部门责令改正，处同类检疫合格动物、动物产品货值金额一倍以下罚款；对货主以外的承运人处运输费用三倍以上五倍以下罚款，情节严重的，处五倍以上十倍以下罚款。
用于科研、展示、演出和比赛等非食用性利用的动物未附有检疫证明的，由动物防疫主管部门责令改正，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_1be1187dbca8_70 := inBand 300000 1000000
theorem rule_1be1187dbca8_70 (fen : Nat) :
    check_1be1187dbca8_70 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_1be1187dbca8_70 299999, check_1be1187dbca8_70 300000, check_1be1187dbca8_70 1000000, check_1be1187dbca8_70 1000001) =
    (false, true, true, false) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第七十一条　通过道路运输进入本市或者经过本市的动物，未经市人民政府确定的指定通道进入或者经过本市的，由动物防疫主管部门对运输人处五千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_1be1187dbca8_71 := inBand 500000 1000000
theorem rule_1be1187dbca8_71 (fen : Nat) :
    check_1be1187dbca8_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_1be1187dbca8_71 499999, check_1be1187dbca8_71 500000, check_1be1187dbca8_71 1000000, check_1be1187dbca8_71 1000001) =
    (false, true, true, false) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第七十二条　有下列行为之一的，由动物防疫主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款：
（一）开办动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，未取得动物防疫条件合格证的；
（二）经营动物、动物产品的集贸市场不具备国家规定的防疫条件的；
（三）未按照规定备案从事动物运输的；
（四）未按照规定保存行程路线和托运人提供的动物名称、检疫证明编号、数量等信息的；
（五）跨省、自治区、直辖市引进种用、乳用动物到达输入地后未按照规定进行隔离观察的；
（六）未经检疫合格，向无规定动物疫病区输入动物、动物产品的；
（七）未按照规定处理或者随意弃置病死动物、病害动物产品的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_1be1187dbca8_72 := inBand 300000 3000000
theorem rule_1be1187dbca8_72 (fen : Nat) :
    check_1be1187dbca8_72 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_1be1187dbca8_72 299999, check_1be1187dbca8_72 300000, check_1be1187dbca8_72 3000000, check_1be1187dbca8_72 3000001) =
    (false, true, true, false) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第七十三条　从事动物疫病研究、诊疗和动物饲养、屠宰、经营、隔离、运输，以及动物产品生产、经营、加工、贮藏、无害化处理等活动的单位和个人，有下列行为之一的，由动物防疫主管部门责令改正，可以处一万元以下罚款；拒不改正的，处一万元以上五万元以下罚款，并可以责令停业整顿：
（一）发现动物染疫、疑似染疫未报告，或者未采取隔离等控制措施的；
（二）不如实提供与动物防疫有关的资料的；
（三）拒绝或者阻碍动物防疫主管部门进行监督检查的；
（四）拒绝或者阻碍动物疫病预防控制机构进行动物疫病监测、检测、评估的；
（五）拒绝或者阻碍官方兽医依法履行职责的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1be1187dbca8_73 := inBand 1000000 5000000
theorem rule_1be1187dbca8_73 (fen : Nat) :
    check_1be1187dbca8_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1be1187dbca8_73 999999, check_1be1187dbca8_73 1000000, check_1be1187dbca8_73 5000000, check_1be1187dbca8_73 5000001) =
    (false, true, true, false) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第七十五条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_1be1187dbca8_75 := reached 20211201
theorem rule_1be1187dbca8_75 (d : Nat) (h : check_1be1187dbca8_75 d) (later : Nat) (le : d ≤ later) :
    check_1be1187dbca8_75 later := reached_later h le
example : ¬ check_1be1187dbca8_75 20211130 ∧ check_1be1187dbca8_75 20211201 := by
  unfold check_1be1187dbca8_75 reached
  decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第十八条　劳动保障行政部门对投诉、举报或者监察中发现的问题，按照下列规定分别作出处理：
（一）经初步调查认为有违反劳动保障法律、法规行为的，应当在七日内立案，并告知被检查单位和投诉人、举报人；
（二）对违法事实不成立不予立案，应当终止检查，并及时告知被检查单位和投诉人、举报人；
（三）对属于劳动争议纠纷的，应当告知当事人可以依法申请调解、仲裁或者提起诉讼；
（四）对属于其他部门职责范围内的案件，应当及时移送有关部门依法查处。
日数余量 · 「七日内」
-/
def check_fdd56c4e47df_18 := remaining .day 7
theorem rule_fdd56c4e47df_18 (used : Nat) :
    (∃ r : Int, check_fdd56c4e47df_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fdd56c4e47df_18 .day 6, check_fdd56c4e47df_18 .day 7, check_fdd56c4e47df_18 .day 8, check_fdd56c4e47df_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第二十四条　用人单位的劳动管理制度违反法律、法规规定的，由劳动保障行政部门责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款；对直接责任人处以五百元以上二千元以下罚款；给劳动者造成损失的，应当承担赔偿责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_fdd56c4e47df_24 := inBand 100000 300000
theorem rule_fdd56c4e47df_24 (fen : Nat) :
    check_fdd56c4e47df_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_fdd56c4e47df_24 99999, check_fdd56c4e47df_24 100000, check_fdd56c4e47df_24 300000, check_fdd56c4e47df_24 300001) =
    (false, true, true, false) := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第二十五条　用人单位未按照规定与劳动者订立或者续订劳动合同的，由劳动保障行政部门责令限期改正，并按每使用一名劳动者每月五十元的标准处以罚款，但对每使用一个劳动者的罚款额最高不得超过一千元；逾期不改正的，对直接责任人处以三千元以上一万元以下罚款；给劳动者造成损失的，应当承担赔偿责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_fdd56c4e47df_25 := inBand 300000 1000000
theorem rule_fdd56c4e47df_25 (fen : Nat) :
    check_fdd56c4e47df_25 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_fdd56c4e47df_25 299999, check_fdd56c4e47df_25 300000, check_fdd56c4e47df_25 1000000, check_fdd56c4e47df_25 1000001) =
    (false, true, true, false) := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第二十六条　用人单位有下列行为之一的，由劳动保障行政部门责令限期改正，支付劳动者应得的工资报酬和福利待遇，并支付相当于应得工资报酬和福利待遇百分之二十至百分之五十的赔偿金；逾期不改正的，处以五千元以上三万元以下罚款；对直接责任人处以一千元以上五千元以下罚款：
（一）克扣或者无故拖欠劳动者工资或者福利待遇的；
（二）拒不依法支付劳动者延长工作时间的工资报酬的；
（三）劳动者在法定工作时间内提供了正常劳动，低于本市最低工资标准支付工资的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_fdd56c4e47df_26 := inBand 500000 3000000
theorem rule_fdd56c4e47df_26 (fen : Nat) :
    check_fdd56c4e47df_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fdd56c4e47df_26 499999, check_fdd56c4e47df_26 500000, check_fdd56c4e47df_26 3000000, check_fdd56c4e47df_26 3000001) =
    (false, true, true, false) := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第二十七条　用人单位或者劳动者弄虚作假骗取、冒领社会保险待遇的，由劳动保障行政部门责令限期改正，追回骗取或者冒领的金额，并处以五百元以上二千元以下罚款。
用人单位和劳动者违反社会保险法律、法规规定的，按照有关规定处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_fdd56c4e47df_27 := inBand 50000 200000
theorem rule_fdd56c4e47df_27 (fen : Nat) :
    check_fdd56c4e47df_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_fdd56c4e47df_27 49999, check_fdd56c4e47df_27 50000, check_fdd56c4e47df_27 200000, check_fdd56c4e47df_27 200001) =
    (false, true, true, false) := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第二十九条　用人单位有下列行为之一的，由劳动保障行政部门给予警告，责令限期改正，并可以根据情节轻重处以一千元以上二万元以下的罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：
（一）阻挠劳动保障监察人员依法行使劳动保障监察职权的；
（二）隐瞒事实真相，出具伪证，或者隐匿、毁灭证据的；
（三）拒绝提供有关情况、材料的；
（四）拒绝接受劳动保障行政部门下达的询问通知书或者整改决定书的；
（五）打击报复举报人员的。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_fdd56c4e47df_29 := inBand 100000 2000000
theorem rule_fdd56c4e47df_29 (fen : Nat) :
    check_fdd56c4e47df_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_fdd56c4e47df_29 99999, check_fdd56c4e47df_29 100000, check_fdd56c4e47df_29 2000000, check_fdd56c4e47df_29 2000001) =
    (false, true, true, false) := by decide

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文
第十七条　区和乡、民族乡、镇的人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照选举法和本实施细则的规定重新确定。
依照前款规定重新确定区人民代表大会代表名额的，市人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案；重新确定乡、民族乡、镇人民代表大会代表名额的，区人民代表大会常务委员会应当在十五日内将重新确定代表名额的情况报市人民代表大会常务委员会，由市人民代表大会常务委员会在区重新确定之日起三十日内报全国人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_6c08b68ed8d9_17 := remaining .day 15
theorem rule_6c08b68ed8d9_17 (used : Nat) :
    (∃ r : Int, check_6c08b68ed8d9_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6c08b68ed8d9_17 .day 14, check_6c08b68ed8d9_17 .day 15, check_6c08b68ed8d9_17 .day 16, check_6c08b68ed8d9_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文
第二十四条　市医疗纠纷人民调解委员会调解医疗纠纷应当自受理之日起三十个工作日内调解结束。医患双方当事人同意延期的，可以延期二十个工作日。调解期限届满仍未达成调解协议的，应当告知医患双方当事人可以依法向人民法院提起诉讼。
工作日数余量 · 「自受理之日起三十个工作日内」
-/
def check_d66391822e46_24 := remaining .workday 30
theorem rule_d66391822e46_24 (used : Nat) :
    (∃ r : Int, check_d66391822e46_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_d66391822e46_24 .workday 29, check_d66391822e46_24 .workday 30, check_d66391822e46_24 .workday 31, check_d66391822e46_24 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文
第三十五条　医疗机构及其医务人员有下列行为之一的，依照国家有关法律、法规处理：
(一)违反法律、法规、规章和诊疗规范、技术操作规范规定的；
(二)因不负责任，给患者造成损害的；
(三)隐匿、擅自销毁或者拒绝提供与医疗纠纷有关病历及有关资料的；
(四)伪造、涂改与医疗纠纷有关病历及有关资料的；
(五)泄露患者隐私，造成严重后果的。
任一情形 · 「医疗机构及其医务人员有下列行为之一的，依照国家有关法律、法规处理：」
-/
def check_d66391822e46_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d66391822e46_35 (x1 x2 x3 x4 x5 : Bool) :
    check_d66391822e46_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d66391822e46_35, and_assoc]
example : (check_d66391822e46_35 false false false false false, check_d66391822e46_35 false false false false true, check_d66391822e46_35 true false false false false) =
    (false, true, true) := by decide

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文
第三十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_afcb3a1cbe7d_35 := reached 20230101
theorem rule_afcb3a1cbe7d_35 (d : Nat) (h : check_afcb3a1cbe7d_35 d) (later : Nat) (le : d ≤ later) :
    check_afcb3a1cbe7d_35 later := reached_later h le
example : ¬ check_afcb3a1cbe7d_35 20221231 ∧ check_afcb3a1cbe7d_35 20230101 := by
  unfold check_afcb3a1cbe7d_35 reached
  decide

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文
第五十条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_cb0a147a2168_50 := reached 20261101
theorem rule_cb0a147a2168_50 (d : Nat) (h : check_cb0a147a2168_50 d) (later : Nat) (le : d ≤ later) :
    check_cb0a147a2168_50 later := reached_later h le
example : ¬ check_cb0a147a2168_50 20261031 ∧ check_cb0a147a2168_50 20261101 := by
  unfold check_cb0a147a2168_50 reached
  decide

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文
第二十四条　历史风貌建筑和历史风貌建筑区内禁止下列行为：
（一）在屋顶、露台、挑檐或者利用房屋外墙悬空搭建建筑物、构筑物；
（二）擅自拆改院墙、开设门脸、改变建筑内部和外部的结构、造型和风格；
（三）损坏承重结构、危害建筑安全；
（四）占地违章搭建建筑物、构筑物；
（五）违章圈占道路、胡同；
（六）在建筑内堆放易燃、易爆和腐蚀性的物品；
（七）在庭院、走廊、阳台、屋顶乱挂或者堆放杂物；
（八）沿街或者占用绿地、广场、公园等公共场所堆放杂物，从事摆卖、生产、加工、修配、机动车清洗和餐饮等经营活动；
（九）其他影响历史风貌建筑和历史风貌建筑区保护的行为。
禁止行为 · 「历史风貌建筑和历史风貌建筑区内禁止下列行为：」
-/
def check_69180cb24895_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_69180cb24895_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_69180cb24895_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_69180cb24895_24, and_assoc]
example : (check_69180cb24895_24 false false false false false false false false false, check_69180cb24895_24 false false false false false false false false true, check_69180cb24895_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文
第四十一条　违反本条例第二十四条第（一）项、第（二）项、第（三）项、第（六）项规定的，由市或者区房地产行政管理部门责令停止违法行为，限期改正、恢复原状；情节严重的，处以一万元以上十万元以下罚款。
违反本条例第二十四条第（四）项、第（五）项规定的，按照城市规划管理的有关规定予以处罚。
违反本条例第二十四条第（七）项、第（八）项规定的，按照市容和环境卫生管理的有关规定予以处理。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_69180cb24895_41 := inBand 1000000 10000000
theorem rule_69180cb24895_41 (fen : Nat) :
    check_69180cb24895_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_69180cb24895_41 999999, check_69180cb24895_41 1000000, check_69180cb24895_41 10000000, check_69180cb24895_41 10000001) =
    (false, true, true, false) := by decide

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文
第四十二条　违反本条例第二十五条规定，历史风貌建筑的修缮、装饰装修不符合技术规范、质量标准和保护图则要求的，由市房地产行政管理部门责令限期改正、恢复原状；情节严重的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_69180cb24895_42 := inBand 1000000 10000000
theorem rule_69180cb24895_42 (fen : Nat) :
    check_69180cb24895_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_69180cb24895_42 999999, check_69180cb24895_42 1000000, check_69180cb24895_42 10000000, check_69180cb24895_42 10000001) =
    (false, true, true, false) := by decide

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文
第四十五条　违反本条例第三十条规定，擅自改变历史风貌建筑使用用途的，由市房地产行政管理部门责令限期改正；造成严重后果的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_69180cb24895_45 := inBand 1000000 10000000
theorem rule_69180cb24895_45 (fen : Nat) :
    check_69180cb24895_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_69180cb24895_45 999999, check_69180cb24895_45 1000000, check_69180cb24895_45 10000000, check_69180cb24895_45 10000001) =
    (false, true, true, false) := by decide

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文
第三十一条　餐饮服务经营者违反本规定，未张贴或者摆放节约食物、杜绝浪费标识的，由市场监督管理部门责令限期改正，给予警告。
餐饮服务经营者违反本规定，误导、诱导消费者过度点餐造成明显浪费的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6a6e1f1f0643_31 := inBand 100000 1000000
theorem rule_6a6e1f1f0643_31 (fen : Nat) :
    check_6a6e1f1f0643_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6a6e1f1f0643_31 99999, check_6a6e1f1f0643_31 100000, check_6a6e1f1f0643_31 1000000, check_6a6e1f1f0643_31 1000001) =
    (false, true, true, false) := by decide

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文
第三十二条　单位食堂、餐饮服务经营者违反本规定，未向相关服务人员提供清洁的口罩等卫生防护用具并督促其佩戴的，由卫生健康部门责令改正；拒不改正的，对个体工商户处五十元罚款，对单位食堂和其他餐饮服务经营者处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_6a6e1f1f0643_32 := inBand 20000 100000
theorem rule_6a6e1f1f0643_32 (fen : Nat) :
    check_6a6e1f1f0643_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_6a6e1f1f0643_32 19999, check_6a6e1f1f0643_32 20000, check_6a6e1f1f0643_32 100000, check_6a6e1f1f0643_32 100001) =
    (false, true, true, false) := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第十二条　申请司法鉴定人登记有下列情形之一的，司法行政部门不予登记：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被司法行政部门撤销司法鉴定人登记的；
（四）所在的司法鉴定机构受到停业处罚，处罚期未满的；
（五）无民事行为能力或者限制民事行为能力的；
（六）法律、法规和规章规定的其他情形。
任一情形 · 「申请司法鉴定人登记有下列情形之一的，司法行政部门不予登记：」
-/
def check_ee98dc9bc782_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ee98dc9bc782_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ee98dc9bc782_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ee98dc9bc782_12, and_assoc]
example : (check_ee98dc9bc782_12 false false false false false false, check_ee98dc9bc782_12 false false false false false true, check_ee98dc9bc782_12 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第十五条　司法鉴定人有下列情形之一的，市司法行政部门应当依法办理注销登记手续：
（一）申请不再从事司法鉴定业务的；
（二）所在司法鉴定机构注销或者被撤销的；
（三）司法鉴定人执业证有效期届满未申请延续，或者未通过延续审核的；
（四）法律、法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，市司法行政部门应当依法办理注销登记手续：」
-/
def check_ee98dc9bc782_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ee98dc9bc782_15 (x1 x2 x3 x4 : Bool) :
    check_ee98dc9bc782_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ee98dc9bc782_15, and_assoc]
example : (check_ee98dc9bc782_15 false false false false, check_ee98dc9bc782_15 false false false true, check_ee98dc9bc782_15 true false false false) =
    (false, true, true) := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第十六条　司法鉴定机构有下列情形之一的，市司法行政部门应当依法办理注销登记手续：
（一）申请不再从事司法鉴定业务的；
（二）解散或者停业、歇业一年以上的；
（三）登记事项发生变化，不再符合登记条件的；
（四）司法鉴定许可证有效期届满未申请延续，或者未通过延续审核的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，市司法行政部门应当依法办理注销登记手续：」
-/
def check_ee98dc9bc782_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ee98dc9bc782_16 (x1 x2 x3 x4 x5 : Bool) :
    check_ee98dc9bc782_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ee98dc9bc782_16, and_assoc]
example : (check_ee98dc9bc782_16 false false false false false, check_ee98dc9bc782_16 false false false false true, check_ee98dc9bc782_16 true false false false false) =
    (false, true, true) := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第二十六条　有下列情形之一的，司法鉴定机构不得接受委托：
（一）委托鉴定事项超出本机构司法鉴定业务范围的；
（二）鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定用途不合法或者违背公序良俗的；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范的；
（五）鉴定要求超出本机构技术条件或者鉴定能力的；
（六）其他不符合法律、法规和规章规定的情形。
任一情形 · 「有下列情形之一的，司法鉴定机构不得接受委托：」
-/
def check_ee98dc9bc782_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ee98dc9bc782_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ee98dc9bc782_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ee98dc9bc782_26, and_assoc]
example : (check_ee98dc9bc782_26 false false false false false false, check_ee98dc9bc782_26 false false false false false true, check_ee98dc9bc782_26 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第三十七条　有下列情形之一的投诉，区司法行政部门不予受理：
（一）对已经处理完毕的事项重复提出投诉，且没有新的事实和证据的；
（二）投诉事项正在行政复议或者行政诉讼过程中的；
（三）对是否采信鉴定意见有异议的；
（四）仅对鉴定意见有异议的；
（五）对司法鉴定程序、技术标准和技术规范的规定有异议的；
（六）投诉事项不属于违反司法鉴定管理规定的。
任一情形 · 「有下列情形之一的投诉，区司法行政部门不予受理：」
-/
def check_ee98dc9bc782_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ee98dc9bc782_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ee98dc9bc782_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ee98dc9bc782_37, and_assoc]
example : (check_ee98dc9bc782_37 false false false false false false, check_ee98dc9bc782_37 false false false false false true, check_ee98dc9bc782_37 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第十一条　申请领取住宅商品房准许交付使用证，应当提供下列材料：
（一）竣工验收报告；
（二）建设工程规划验收合格证；
（三）供水、供电、供气、供热、排水等配套证明；
（四）非经营性公建配套证明。
建设行政主管部门应当自接到申请之日起七个工作日内，完成审核工作；符合条件的，核发住宅商品房准许交付使用证。
住宅商品房准许交付使用证按幢发放。
工作日数余量 · 「自接到申请之日起七个工作日内」
-/
def check_9e9379235293_11 := remaining .workday 7
theorem rule_9e9379235293_11 (used : Nat) :
    (∃ r : Int, check_9e9379235293_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9e9379235293_11 .workday 6, check_9e9379235293_11 .workday 7, check_9e9379235293_11 .workday 8, check_9e9379235293_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第十四条　房地产开发企业应当自商品房竣工验收合格之日起三十日内，按照国家和本市规定，申请办理商品房所有权初始登记。
商品房所有权初始登记后，房地产开发企业应当在商品房交付使用十日内，书面通知购房人办理商品房所有权转移登记手续和土地使用权登记。
购房人在接到房地产开发企业书面通知之日起三十日内到房地产行政主管部门办理商品房所有权转移登记；房地产开发企业应当给予协助。房地产行政主管部门应当自受理之日起三十日内核发房屋所有权证。
日数余量 · 「自商品房竣工验收合格之日起三十日内」
-/
def check_9e9379235293_14 := remaining .day 30
theorem rule_9e9379235293_14 (used : Nat) :
    (∃ r : Int, check_9e9379235293_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e9379235293_14 .day 29, check_9e9379235293_14 .day 30, check_9e9379235293_14 .day 31, check_9e9379235293_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第十七条　房地产开发企业申请领取商品房销售许可证，应当具备下列条件：
（一）法人资格和相应的房地产开发资质等级；
（二）取得合法的国有土地使用权；
（三）经批准的商品房建设投资计划或者企业固定资产投资项目备案通知书、建设工程规划和施工许可；
（四）有已经备案的物业管理方案或者签订的前期物业管理合同；
（五）商品房项目开发建设达到市人民政府规定的工程形象部位；
（六）施工进度和竣工交付日期；
（七）商品房销售方案。
经审查符合上述条件的，房地产行政主管部门应当自收到申请之日起十个工作日内核发商品房销售许可证。
工作日数余量 · 「自收到申请之日起十个工作日内」
-/
def check_9e9379235293_17 := remaining .workday 10
theorem rule_9e9379235293_17 (used : Nat) :
    (∃ r : Int, check_9e9379235293_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9e9379235293_17 .workday 9, check_9e9379235293_17 .workday 10, check_9e9379235293_17 .workday 11, check_9e9379235293_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第二十二条　房地产开发企业销售或者委托房地产经纪机构代理销售商品房的，应当与购房人订立书面形式的商品房买卖合同。合同双方可以采用房地产行政主管部门和市工商行政管理部门制发的商品房买卖合同示范文本。
房地产开发企业与购房人应当自商品房买卖合同签订之日起三十日内，到房地产行政主管部门办理商品房买卖合同备案；其中预售商品房买卖合同，还应当按照规定到有关行政主管部门备案。
日数余量 · 「自商品房买卖合同签订之日起三十日内」
-/
def check_9e9379235293_22 := remaining .day 30
theorem rule_9e9379235293_22 (used : Nat) :
    (∃ r : Int, check_9e9379235293_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e9379235293_22 .day 29, check_9e9379235293_22 .day 30, check_9e9379235293_22 .day 31, check_9e9379235293_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第三十四条　在保修期限内，商品房存在不影响安全使用的质量缺陷的，房地产开发企业应当在五日内予以勘察、维修；给购房人造成损失的，应当承担赔偿责任。赔偿范围包括因维修造成损坏的修复费用、误工损失和其他直接经济损失。
日数余量 · 「五日内」
-/
def check_9e9379235293_34 := remaining .day 5
theorem rule_9e9379235293_34 (used : Nat) :
    (∃ r : Int, check_9e9379235293_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9e9379235293_34 .day 4, check_9e9379235293_34 .day 5, check_9e9379235293_34 .day 6, check_9e9379235293_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第三十五条　购房人和房地产开发企业因商品房发生争议的，可以自行协商解决；协商解决不成，购房人提出要求的，由以下有关行政主管部门处理：
（一）因商品房设计、质量和配套等问题发生的争议，由建设行政主管部门负责处理；
（二）因商品房销售、面积、房屋所有权证书和物业管理等问题发生的争议，由房地产行政主管部门负责处理；
（三）因商品房价格和收费问题发生的争议，由价格主管部门负责处理；
（四）因商品房规划问题发生的争议，由规划行政主管部门负责处理；
（五）因商品房广告问题发生的争议，由工商行政管理部门负责处理。
房地产开发企业应当接受前款规定的行政主管部门就商品房争议问题进行的询问和调查，不得拒绝和阻挠。
上述行政主管部门应当自受理商品房争议之日起三十日内作出处理。其中受理的商品房争议涉及应当由其他相关行政主管部门处理的，受理的行政主管部门应当自受理之日起十日内，移送相关行政主管部门处理。
日数余量 · 「自受理商品房争议之日起三十日内」
-/
def check_9e9379235293_35 := remaining .day 30
theorem rule_9e9379235293_35 (used : Nat) :
    (∃ r : Int, check_9e9379235293_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e9379235293_35 .day 29, check_9e9379235293_35 .day 30, check_9e9379235293_35 .day 31, check_9e9379235293_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第三十七条　房地产开发企业有下列行为之一的，建设行政主管部门责令改正，并可处以十万元以下罚款：
（一）违反本条例第七条规定，未经阶段验收或者阶段验收不合格而进入下一工序施工的；
（二）违反本条例第十条规定，未取得住宅商品房准许使用证而将住宅商品房交付使用的；
（三）违反本条例第十二条第一款规定，未向购房人提供商品房质量保证书和商品房使用说明书的；
（四）违反本条例第三十四条规定，发现商品房质量问题，房地产开发企业未按期勘察、维修的。
任一情形 · 「房地产开发企业有下列行为之一的，建设行政主管部门责令改正，并可处以十万元以下罚款：」
-/
def check_9e9379235293_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9e9379235293_37 (x1 x2 x3 x4 : Bool) :
    check_9e9379235293_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9e9379235293_37, and_assoc]
example : (check_9e9379235293_37 false false false false, check_9e9379235293_37 false false false true, check_9e9379235293_37 true false false false) =
    (false, true, true) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第三十八条　违反本条例，有下列行为之一的，由房地产行政主管部门给予行政处罚：
（一）房地产开发企业违反本条例第十四条第一款规定，未按期申请办理房屋所有权初始登记的，责令限期办理，并可处以五万元以上二十万元以下罚款；
（二）房地产开发企业违反本条例第十六条和第十八条规定，未取得商品房销售许可证擅自销售商品房或者委托代理销售商品房的，责令停止销售活动，并按照每套房屋三万元以上五万元以下的标准处以罚款；
（三）房地产经纪机构违反本条例第十八条规定，未备案擅自从事商品房代理销售活动的，责令停止房地产中介服务业务，并处以一万元以上五万元以下罚款；
（四）房地产经纪机构违反本条例第二十一条规定，代理销售无商品房销售许可证的商品房的，责令停止代理销售活动，并处以一万元以上五万元以下的罚款；情节严重的，记入信用档案，取消网上签约资格；
（五）房地产开发企业违反本条例第二十二条第二款规定，未办理商品房买卖合同备案的，责令改正；拒不改正的，处以一万元以下罚款。
任一情形 · 「违反本条例，有下列行为之一的，由房地产行政主管部门给予行政处罚：」
-/
def check_9e9379235293_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9e9379235293_38 (x1 x2 x3 x4 x5 : Bool) :
    check_9e9379235293_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9e9379235293_38, and_assoc]
example : (check_9e9379235293_38 false false false false false, check_9e9379235293_38 false false false false true, check_9e9379235293_38 true false false false false) =
    (false, true, true) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第四十一条　供水、供电、供热、供气、排水等专业经营服务单位违反本条例第九条第二款规定，未按期向房地产开发企业出具配套证明的，建设行政主管部门责令改正，并可处以五万元以上十万元以下罚款；给房地产开发企业造成损失的，应当承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9e9379235293_41 := inBand 5000000 10000000
theorem rule_9e9379235293_41 (fen : Nat) :
    check_9e9379235293_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9e9379235293_41 4999999, check_9e9379235293_41 5000000, check_9e9379235293_41 10000000, check_9e9379235293_41 10000001) =
    (false, true, true, false) := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第六条　设立图书、报刊出版单位，其主办单位应当向市出版行政部门提出书面申请。市出版行政部门应当自受理申请之日起二十日内审核后，报国务院出版行政部门审批。
市出版行政部门应当自接到国务院出版行政部门的批准决定之日起十日内通知主办单位。
主办单位应当自接到批准通知之日起六十日内到市出版行政部门登记，领取出版许可证，并持出版许可证向所在地工商行政管理部门申请领取营业执照。
设立图书、报刊出版单位须具备的条件和要求，依照《出版管理条例》的规定执行。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_b45572ad6059_6 := remaining .day 20
theorem rule_b45572ad6059_6 (used : Nat) :
    (∃ r : Int, check_b45572ad6059_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b45572ad6059_6 .day 19, check_b45572ad6059_6 .day 20, check_b45572ad6059_6 .day 21, check_b45572ad6059_6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第十三条　出版期刊的增刊应当具备下列条件：
（一）正式期刊连续正常出版一年以上并按规定及时缴送样刊；
（二）正式期刊两年内未受过国家和市出版行政部门的行政处罚；
（三）增刊的宗旨、编辑的方针、开本和发行范围与正刊一致。
出版期刊的增刊，应当由其主办单位向市出版行政部门提出书面申请，市出版行政部门应当自受理申请之日起二十日内作出批准或者不予批准的决定。批准的，颁发增刊许可证；不批准的，应当说明理由。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_b45572ad6059_13 := remaining .day 20
theorem rule_b45572ad6059_13 (used : Nat) :
    (∃ r : Int, check_b45572ad6059_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b45572ad6059_13 .day 19, check_b45572ad6059_13 .day 20, check_b45572ad6059_13 .day 21, check_b45572ad6059_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第十九条　委印内部资料性图书、报刊，应当经其上级主管部门审查同意并加盖公章后，向市出版行政部门提出申请，经核准领取准印证。
用于宗教内部的内部资料性图书、报刊，应当经市宗教事务管理部门批准，取得市出版行政部门核发的准印证，方可印刷。
市出版行政部门应当自受理申请之日起三十日内作出是否核发准印证的决定，并书面通知申请人；逾期不作出决定的，视为同意。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_b45572ad6059_19 := remaining .day 30
theorem rule_b45572ad6059_19 (used : Nat) :
    (∃ r : Int, check_b45572ad6059_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b45572ad6059_19 .day 29, check_b45572ad6059_19 .day 30, check_b45572ad6059_19 .day 31, check_b45572ad6059_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第二十八条　设立图书、报刊批发企业或者其他单位从事图书、报刊批发业务，应当向市出版行政部门提出申请，取得相应的经营许可证。
市出版行政部门应当自受理之日起二十日内作出批准或者不予批准的决定。批准的，由市出版行政部门颁发相应的经营许可证，并报国务院出版行政部门备案；不批准的，书面说明理由。
日数余量 · 「自受理之日起二十日内」
-/
def check_b45572ad6059_28 := remaining .day 20
theorem rule_b45572ad6059_28 (used : Nat) :
    (∃ r : Int, check_b45572ad6059_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b45572ad6059_28 .day 19, check_b45572ad6059_28 .day 20, check_b45572ad6059_28 .day 21, check_b45572ad6059_28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第三十条　设立图书、报刊零售企业或者其他单位和个人申请从事图书、报刊零售业务，应当向所在区、县出版行政部门提出申请，取得相应的经营许可证。区、县出版行政部门应当自受理之日起二十日内作出批准或者不予批准的决定。批准的，颁发相应的经营许可证，并报市出版行政部门备案；不批准的，书面说明理由。
邮政企业发行报纸、期刊，依照邮政法的规定办理。
图书、报刊发行单位不得转借、转让、出租、抵押和买卖有关许可证。
日数余量 · 「自受理之日起二十日内」
-/
def check_b45572ad6059_30 := remaining .day 20
theorem rule_b45572ad6059_30 (used : Nat) :
    (∃ r : Int, check_b45572ad6059_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b45572ad6059_30 .day 19, check_b45572ad6059_30 .day 20, check_b45572ad6059_30 .day 21, check_b45572ad6059_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第十六条　确认土地所有权和使用权应当进行界址认定。与土地权属界线相邻的土地所有权人、使用权人，应当按照规划资源部门下达的指界通知书要求的时间、地点参加指界。对土地权属界线没有异议的，应当在界址表上签字盖章。
对指界有异议或者无正当理由不参加指界的，由规划资源部门根据国家和本市有关规定、土地所有或者使用的证明文件以及土地现状，划定土地权属界线，并将划定的土地权属界线认定书送达土地所有权人、使用权人和相邻权利人。对土地权属界线认定书有异议的，可以自送达认定书之日起十五日内提出划界复核申请。
日数余量 · 「自送达认定书之日起十五日内」
-/
def check_a4b35057b5bb_16 := remaining .day 15
theorem rule_a4b35057b5bb_16 (used : Nat) :
    (∃ r : Int, check_a4b35057b5bb_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a4b35057b5bb_16 .day 14, check_a4b35057b5bb_16 .day 15, check_a4b35057b5bb_16 .day 16, check_a4b35057b5bb_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第四十三条　申请征收土地的区人民政府应当自收到批准文件之日起三十日内足额支付土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等的补偿费用，并安排被征地农民的社会保障费用。
农村集体经济组织或者村民委员会应当按照征地补偿安置方案，将土地补偿费、安置补助费及时支付给村民，并将收支状况公布，接受监督；同时将土地补偿费、安置补助费分配和支付清单向区人民政府有关部门备案。
被征收土地所有权人、使用权人应当按照征地补偿安置协议约定或者征地补偿安置决定规定期限交付土地。
日数余量 · 「自收到批准文件之日起三十日内」
-/
def check_a4b35057b5bb_43 := remaining .day 30
theorem rule_a4b35057b5bb_43 (used : Nat) :
    (∃ r : Int, check_a4b35057b5bb_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a4b35057b5bb_43 .day 29, check_a4b35057b5bb_43 .day 30, check_a4b35057b5bb_43 .day 31, check_a4b35057b5bb_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第七十四条　未经批准或者采取欺骗手段骗取批准，非法占用土地的，由规划资源部门责令退还非法占用的土地，对违反国土空间规划擅自将农用地改为建设用地的，限期拆除在非法占用的土地上新建的建筑物和其他设施，恢复土地原状，对符合国土空间规划的，没收在非法占用的土地上新建的建筑物和其他设施，可以按照非法占用土地并处每平方米一百元以上一千元以下的罚款；对非法占用土地单位的直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
超过批准的数量占用土地，多占的土地以非法占用土地论处。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_a4b35057b5bb_74 := inBand 10000 100000
theorem rule_a4b35057b5bb_74 (fen : Nat) :
    check_a4b35057b5bb_74 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a4b35057b5bb_74 9999, check_a4b35057b5bb_74 10000, check_a4b35057b5bb_74 100000, check_a4b35057b5bb_74 100001) =
    (false, true, true, false) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第七十五条　依法收回国有土地使用权当事人拒不交出土地的，临时使用土地期满拒不归还的，或者不按照批准的用途使用国有土地的，由规划资源部门责令交还土地，按照非法占用土地处以每平方米一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_a4b35057b5bb_75 := inBand 10000 50000
theorem rule_a4b35057b5bb_75 (fen : Nat) :
    check_a4b35057b5bb_75 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_a4b35057b5bb_75 9999, check_a4b35057b5bb_75 10000, check_a4b35057b5bb_75 50000, check_a4b35057b5bb_75 50001) =
    (false, true, true, false) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第七十八条　规划资源部门没收在非法转让或者非法占用的土地上新建的建筑物和其他设施的，应当于九十日内交由本级人民政府或者其指定的部门依法管理和处置。
日数余量 · 「九十日内」
-/
def check_a4b35057b5bb_78 := remaining .day 90
theorem rule_a4b35057b5bb_78 (used : Nat) :
    (∃ r : Int, check_a4b35057b5bb_78 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_a4b35057b5bb_78 .day 89, check_a4b35057b5bb_78 .day 90, check_a4b35057b5bb_78 .day 91, check_a4b35057b5bb_78 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文
第四十一条　有下列情形之一的建设用地地块，土地使用权人按照规定进行土壤污染状况调查，并将土壤污染状况调查报告报生态环境主管部门，由生态环境主管部门会同规划和自然资源部门按照规定组织评审：
（一）土壤污染状况普查、详查和监测、现场检查中，发现存在土壤污染风险的；
（二）用途拟变更为住宅、公共管理与公共服务用地的；
（三）有色金属冶炼、石油开采、石油加工、化工、焦化、电镀、制革、制药、农药等可能造成土壤污染的行业企业以及污水处理厂、垃圾填埋场、危险废物处置场、工业集聚区等关停搬迁的。
任一情形 · 「有下列情形之一的建设用地地块，土地使用权人按照规定进行土壤污染状况调查，并将土壤污染状况调查报告报生态环境主管部门，由生态环境主管部门会同规划和自然资源部门按照规定组织评审：」
-/
def check_3edf90c2581f_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3edf90c2581f_41 (x1 x2 x3 : Bool) :
    check_3edf90c2581f_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3edf90c2581f_41, and_assoc]
example : (check_3edf90c2581f_41 false false false, check_3edf90c2581f_41 false false true, check_3edf90c2581f_41 true false false) =
    (false, true, true) := by decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文
第五十六条　违反本条例规定，有下列行为之一的，由生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处以罚款；拒不改正的，责令停产整治：
（一）土壤污染重点监管单位未按年度报告有毒有害物质排放情况，或者未建立土壤污染隐患排查制度的；
（二）土壤污染重点监管单位未制定、实施自行监测方案，或者未将监测数据报所在区生态环境主管部门的；
（三）土壤污染重点监管单位篡改、伪造监测数据的；
（四）拆除设施、设备或者建筑物、构筑物，企业事业单位未采取相应的土壤污染防治措施或者土壤污染重点监管单位未制定、实施土壤污染防治工作方案的；
（五）建设和运行污水集中处理设施、固体废物处置设施，未依照法律法规和相关标准的要求采取措施防止土壤污染的。
有前款规定行为之一的，处二万元以上二十万元以下的罚款；有前款第三项、第四项、第五项规定行为之一，造成严重后果的，处二十万元以上二百万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_3edf90c2581f_56 := inBand 2000000 20000000
theorem rule_3edf90c2581f_56 (fen : Nat) :
    check_3edf90c2581f_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_3edf90c2581f_56 1999999, check_3edf90c2581f_56 2000000, check_3edf90c2581f_56 20000000, check_3edf90c2581f_56 20000001) =
    (false, true, true, false) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文
第四十六条　违反本条例规定，有下列行为之一的，由城乡规划主管部门责令限期改正，并处以一万元以上十万元以下的罚款：
（一）建设单位未经城乡规划主管部门验线开工或者现场验槽的；
（二）建设单位在建设工程竣工后不申请规划验收的；
（三）建设单位未委托具有相应资质的测绘单位进行竣工测量的。
违反前款第（一）项规定，情节严重的，吊销其建设工程规划许可证。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d03b7849f840_46 := inBand 1000000 10000000
theorem rule_d03b7849f840_46 (fen : Nat) :
    check_d03b7849f840_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d03b7849f840_46 999999, check_d03b7849f840_46 1000000, check_d03b7849f840_46 10000000, check_d03b7849f840_46 10000001) =
    (false, true, true, false) := by decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文
第十三条　新建、改建、扩建居住区、公共建筑以及桥梁、隧道、公园、广场等建设项目，建设单位应当在建设项目开工后向所在区地名主管部门申请办理地名命名手续，跨区的建设项目应当向市地名主管部门申请办理地名命名手续。
地名主管部门经审核符合规定的，应当在十个工作日内予以批准。地名主管部门对批准命名的地名，核发标准地名证书。
道路名称由地名主管部门依据地名规划直接命名。
工作日数余量 · 「十个工作日内」
-/
def check_1deeda4d6617_13 := remaining .workday 10
theorem rule_1deeda4d6617_13 (used : Nat) :
    (∃ r : Int, check_1deeda4d6617_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1deeda4d6617_13 .workday 9, check_1deeda4d6617_13 .workday 10, check_1deeda4d6617_13 .workday 11, check_1deeda4d6617_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文
第十八条　有下列情形之一的，可以更名：
（一）因道路发生变化，需要变更路名的；
（二）因居民区或者建筑物、构筑物改建、扩建，需要变更地名的；
（三）因路名变更，需要变更门楼牌号的；
（四）其他需要变更的情形。
任一情形 · 「有下列情形之一的，可以更名：」
-/
def check_1deeda4d6617_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1deeda4d6617_18 (x1 x2 x3 x4 : Bool) :
    check_1deeda4d6617_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1deeda4d6617_18, and_assoc]
example : (check_1deeda4d6617_18 false false false false, check_1deeda4d6617_18 false false false true, check_1deeda4d6617_18 true false false false) =
    (false, true, true) := by decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文
第三十条　有下列行为之一的，由地名主管部门或者公安机关给予行政处罚：
（一）违反本条例第九条第二款规定，以楼、厦、苑、广场、花园、公寓、别墅、中心、山庄等形象名称申报地名与事实不符的，责令限期改正；逾期不改正的，处以五万元以下罚款。
（二）违反本条例第十三条第一款、第十九条规定，擅自命名、更名的，责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款。
（三）违反本条例第二十二条第二项、第三项、第四项、第五项规定，不使用标准地名的，责令限期改正；逾期不改正的，处以五百元以上五千元以下罚款。
（四）违反本条例第二十三条、第二十六条规定，未按照规定书写、拼写、译写地名，或者未按照标准和规范制作、设置地名标志的，责令限期改正。
（五）违反本条例第二十八条规定，涂改、玷污、遮挡、破坏或者擅自拆除、移动地名标志的，责令限期改正；逾期不改正的，处以五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1deeda4d6617_30 := inBand 200000 2000000
theorem rule_1deeda4d6617_30 (fen : Nat) :
    check_1deeda4d6617_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1deeda4d6617_30 199999, check_1deeda4d6617_30 200000, check_1deeda4d6617_30 2000000, check_1deeda4d6617_30 2000001) =
    (false, true, true, false) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文
第四十三条　有下列情形之一的，由市人民代表大会常务委员会进行解释：
（一）地方性法规需要进一步明确具体含义的；
（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
任一情形 · 「有下列情形之一的，由市人民代表大会常务委员会进行解释：」
-/
def check_2f5eb3d9452c_43 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2f5eb3d9452c_43 (x1 x2 : Bool) :
    check_2f5eb3d9452c_43 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2f5eb3d9452c_43]
example : (check_2f5eb3d9452c_43 false false, check_2f5eb3d9452c_43 false true, check_2f5eb3d9452c_43 true false) =
    (false, true, true) := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文
第三十七条　地方金融组织变更相关事项，未按照国家有关规定办理批准、授权或者备案等手续的，由市地方金融监督管理部门责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款，责令停业整顿。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_c6df7d35eabf_37 := inBand 5000000 10000000
theorem rule_c6df7d35eabf_37 (fen : Nat) :
    check_c6df7d35eabf_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c6df7d35eabf_37 4999999, check_c6df7d35eabf_37 5000000, check_c6df7d35eabf_37 10000000, check_c6df7d35eabf_37 10000001) =
    (false, true, true, false) := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文
第三十八条　地方金融组织未按照规定报送经营报告、财务报告、注册会计师出具的年度审计报告及相关经营信息等文件和资料，或者未报告其发生的重大金融风险情况的，由市地方金融监督管理部门责令限期改正，处五万元以上二十万元以下的罚款；逾期不改正的，责令停业整顿，情节严重的，吊销其经营许可证。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_c6df7d35eabf_38 := inBand 5000000 20000000
theorem rule_c6df7d35eabf_38 (fen : Nat) :
    check_c6df7d35eabf_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c6df7d35eabf_38 4999999, check_c6df7d35eabf_38 5000000, check_c6df7d35eabf_38 20000000, check_c6df7d35eabf_38 20000001) =
    (false, true, true, false) := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文
第三十九条　地方金融组织有下列情形之一的，由市地方金融监督管理部门责令限期改正，处二十万元以上五十万元以下的罚款；逾期不改正的，责令停业整顿，情节严重的，吊销其经营许可证：
（一）拒绝、阻碍市地方金融监督管理部门依法实施监督检查的；
（二）向市地方金融监督管理部门提供虚假的经营报告、财务报告、注册会计师出具的年度审计报告及相关经营信息等文件、资料的。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_c6df7d35eabf_39 := inBand 20000000 50000000
theorem rule_c6df7d35eabf_39 (fen : Nat) :
    check_c6df7d35eabf_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_c6df7d35eabf_39 19999999, check_c6df7d35eabf_39 20000000, check_c6df7d35eabf_39 50000000, check_c6df7d35eabf_39 50000001) =
    (false, true, true, false) := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文
第四十条　依照本条例规定对地方金融组织处以罚款的，根据具体情形，可以同时对负有直接责任的董事、监事、高级管理人员给予警告，处五万元以上二十万元以下的罚款；情节严重的，处二十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_c6df7d35eabf_40 := inBand 5000000 20000000
theorem rule_c6df7d35eabf_40 (fen : Nat) :
    check_c6df7d35eabf_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c6df7d35eabf_40 4999999, check_c6df7d35eabf_40 5000000, check_c6df7d35eabf_40 20000000, check_c6df7d35eabf_40 20000001) =
    (false, true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第十五条　城乡规划报送审批前，城乡规划组织编制机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求有关部门、专家和公众的意见。总体规划的公告时间不得少于三十日。
公告期内，公众可以向城乡规划组织编制机关对规划方案提出书面意见和建议。城乡规划组织编制机关应当充分考虑有关意见和建议，并在报送审批的材料中附具意见采纳情况和理由。
城乡规划组织编制机关应当自批准之日起二十个工作日内向社会公布经依法批准的城乡规划。
工作日数余量 · 「自批准之日起二十个工作日内」
-/
def check_c2f1437f4504_15 := remaining .workday 20
theorem rule_c2f1437f4504_15 (used : Nat) :
    (∃ r : Int, check_c2f1437f4504_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c2f1437f4504_15 .workday 19, check_c2f1437f4504_15 .workday 20, check_c2f1437f4504_15 .workday 21, check_c2f1437f4504_15 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第三十条　有下列情形之一的，组织编制机关可以按照规定的权限和程序对控制性详细规划进行修改：
（一）因总体规划发生变化；
（二）市政基础设施或者公共服务设施难以满足城镇发展需要，且不具备更新条件；
（三）因实施国家、本市重点建设项目需要修改；
（四）因经济社会发展和公共利益需要，组织编制机关认为确需修改。
任一情形 · 「有下列情形之一的，组织编制机关可以按照规定的权限和程序对控制性详细规划进行修改：」
-/
def check_c2f1437f4504_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c2f1437f4504_30 (x1 x2 x3 x4 : Bool) :
    check_c2f1437f4504_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c2f1437f4504_30, and_assoc]
example : (check_c2f1437f4504_30 false false false false, check_c2f1437f4504_30 false false false true, check_c2f1437f4504_30 true false false false) =
    (false, true, true) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第四十六条　以出让方式取得国有土地使用权的建设项目，建设单位在取得建设项目的批准、核准、备案文件和签订国有土地使用权出让合同后，向城乡规划主管部门领取建设用地规划许可证。城乡规划主管部门应当在二十个工作日内核发建设用地规划许可证。
城乡规划主管部门在建设用地规划许可证中不得擅自改变作为国有土地使用权出让合同组成部分的规划条件。
工作日数余量 · 「二十个工作日内」
-/
def check_c2f1437f4504_46 := remaining .workday 20
theorem rule_c2f1437f4504_46 (used : Nat) :
    (∃ r : Int, check_c2f1437f4504_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c2f1437f4504_46 .workday 19, check_c2f1437f4504_46 .workday 20, check_c2f1437f4504_46 .workday 21, check_c2f1437f4504_46 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第五十三条　申请办理建设工程规划许可证，需要提交下列材料：
（一）使用土地的有关证明文件（不需要占用土地的除外）；
（二）建设工程设计方案；
（三）具有相应测绘资质单位出具的建设工程规划放线测量技术报告；
（四）法律法规规定的其他材料。
需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划。
城乡规划主管部门应当自受理申请之日起二十个工作日内审核完毕。符合规定条件的，核发建设工程规划许可证。
建设单位取得建设工程规划许可证后，施工期间应当在施工工地显著位置公开悬挂经城乡规划主管部门确认的建设工程总平面示意图。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_c2f1437f4504_53 := remaining .workday 20
theorem rule_c2f1437f4504_53 (used : Nat) :
    (∃ r : Int, check_c2f1437f4504_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c2f1437f4504_53 .workday 19, check_c2f1437f4504_53 .workday 20, check_c2f1437f4504_53 .workday 21, check_c2f1437f4504_53 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第六十五条　建设单位或者个人应当在建设项目投入使用前，向城乡规划主管部门申请规划验收，并提供竣工实测成果及法律法规规定的其他材料。
城乡规划主管部门应当在二十个工作日内进行规划验收。对验收合格的，核发建设工程规划验收合格证。
未取得建设工程规划验收合格证的，有关部门不予办理质量备案、准许使用手续和相关权属登记。
工作日数余量 · 「二十个工作日内」
-/
def check_c2f1437f4504_65 := remaining .workday 20
theorem rule_c2f1437f4504_65 (used : Nat) :
    (∃ r : Int, check_c2f1437f4504_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c2f1437f4504_65 .workday 19, check_c2f1437f4504_65 .workday 20, check_c2f1437f4504_65 .workday 21, check_c2f1437f4504_65 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第六十七条　建设工程竣工验收合格后，建设单位应当在九十日内向城市建设档案管理部门移交建设工程档案。建设工程档案合格的，由城市建设档案管理部门核发建设工程档案验收认可证。
日数余量 · 「九十日内」
-/
def check_c2f1437f4504_67 := remaining .day 90
theorem rule_c2f1437f4504_67 (used : Nat) :
    (∃ r : Int, check_c2f1437f4504_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_c2f1437f4504_67 .day 89, check_c2f1437f4504_67 .day 90, check_c2f1437f4504_67 .day 91, check_c2f1437f4504_67 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第七十四条　建设单位或者个人有下列行为之一的，由所在地的城乡规划主管部门责令限期拆除，并可处以临时建设工程造价一倍以下的罚款：
（一）未经许可进行临时建设；
（二）未按照许可内容进行临时建设；
（三）临时建筑物、构筑物超过许可使用期限不拆除。
任一情形 · 「建设单位或者个人有下列行为之一的，由所在地的城乡规划主管部门责令限期拆除，并可处以临时建设工程造价一倍以下的罚款：」
-/
def check_c2f1437f4504_74 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c2f1437f4504_74 (x1 x2 x3 : Bool) :
    check_c2f1437f4504_74 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c2f1437f4504_74, and_assoc]
example : (check_c2f1437f4504_74 false false false, check_c2f1437f4504_74 false false true, check_c2f1437f4504_74 true false false) =
    (false, true, true) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第七十八条　未按照规定悬挂建设工程总平面示意图的，由城乡规划主管部门责令限期改正；逾期不改正的，处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_c2f1437f4504_78 := inBand 500000 1000000
theorem rule_c2f1437f4504_78 (fen : Nat) :
    check_c2f1437f4504_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c2f1437f4504_78 499999, check_c2f1437f4504_78 500000, check_c2f1437f4504_78 1000000, check_c2f1437f4504_78 1000001) =
    (false, true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第七十九条　建设工程投入使用前不申请规划验收的，由城乡规划主管部门责令限期改正，并可处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c2f1437f4504_79 := inBand 1000000 10000000
theorem rule_c2f1437f4504_79 (fen : Nat) :
    check_c2f1437f4504_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c2f1437f4504_79 999999, check_c2f1437f4504_79 1000000, check_c2f1437f4504_79 10000000, check_c2f1437f4504_79 10000001) =
    (false, true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第八十条　未按照规定向城市建设档案管理部门移交建设工程档案的，由城乡规划主管部门责令限期改正；逾期不改正的，处以一万元以上十万元以下的罚款；对单位直接负责的主管人员和其他直接责任人员处以单位罚款数额百分之五以上百分之十以下的罚款。
未按照规定移交城乡规划副本的，对直接负责的主管人员由其所在单位或者上级主管部门给予行政处分。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c2f1437f4504_80 := inBand 1000000 10000000
theorem rule_c2f1437f4504_80 (fen : Nat) :
    check_c2f1437f4504_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c2f1437f4504_80 999999, check_c2f1437f4504_80 1000000, check_c2f1437f4504_80 10000000, check_c2f1437f4504_80 10000001) =
    (false, true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第八十一条　未按照规划要求和有关规定进行设计，或者为违法建设项目进行设计的，由城乡规划主管部门责令限期改正，没收违法所得，并可处以违法建设部分的标准设计费百分之二十以上百分之一百以下的罚款；并可由市城乡规划、建设主管部门按照职责分工，决定停止其两年以内在本市承担规划设计和参与建筑设计投标，并将处理决定抄送相关资质管理机构。对直接责任人员，由城乡规划主管部门给予警告，并可处以五千元以上五万元以下的罚款；并可由市城乡规划、建设主管部门按照职责分工，决定停止其两年以内在本市承担设计任务，并将处理决定抄送相关资格管理机构。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c2f1437f4504_81 := inBand 500000 5000000
theorem rule_c2f1437f4504_81 (fen : Nat) :
    check_c2f1437f4504_81 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c2f1437f4504_81 499999, check_c2f1437f4504_81 500000, check_c2f1437f4504_81 5000000, check_c2f1437f4504_81 5000001) =
    (false, true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第八十五条　建设单位或者个人以欺骗、贿赂等手段取得规划许可的，由城乡规划主管部门予以撤销，并可处以一万元以上十万元以下的罚款；该建设单位或者个人在三年内不得申请该规划许可；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c2f1437f4504_85 := inBand 1000000 10000000
theorem rule_c2f1437f4504_85 (fen : Nat) :
    check_c2f1437f4504_85 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c2f1437f4504_85 999999, check_c2f1437f4504_85 1000000, check_c2f1437f4504_85 10000000, check_c2f1437f4504_85 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
