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

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文
第二十五条　鼓励民营企业进入多层次资本市场融资，政府有关部门应当从简限时办理相关行政审批手续。有下列情形之一的，市、县(区)人民政府应当给予政策支持和奖励：
（一）因上市实施规范化股份制改制，建立现代企业制度的；
（二）在省证监部门办理上市辅导备案登记以及获得境外上市监管部门受理函的；
（三）在境内外资本市场成功上市和上市再融资的；
（四）在全国中小企业股份转让系统挂牌和在区域性股权交易市场挂牌的；
（五）成功发行企业债、公司债、债务融资工具、中小企业私募债的；
（六）引进、新设金融机构的。
任一情形 · 「有下列情形之一的，市、县(区)人民政府应当给予政策支持和奖励：」
-/
def check_80aaaaa7d9dc_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_80aaaaa7d9dc_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_80aaaaa7d9dc_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_80aaaaa7d9dc_25, and_assoc]
example : (check_80aaaaa7d9dc_25 false false false false false false, check_80aaaaa7d9dc_25 false false false false false true, check_80aaaaa7d9dc_25 true false false false false false) =
    (false, true, true) := by decide

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文
第二十七条　鼓励民营经济组织节约集约用地。有下列情形之一的，市、县(区)人民政府应当给予政策和资金支持：
（一）符合产业政策优先支持发展且用地集约的工业项目需要使用土地的；
（二）在符合规划、不改变用途的前提下，现有工业用地提高土地利用率和增加容积率的；
（三）新建、购买、租赁符合条件的多层标准化厂房的；
（四）利用闲置的商业用房、工业厂房、企业库房和物流设施等，为创业者提供低成本生产经营场所的。
任一情形 · 「有下列情形之一的，市、县(区)人民政府应当给予政策和资金支持：」
-/
def check_80aaaaa7d9dc_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_80aaaaa7d9dc_27 (x1 x2 x3 x4 : Bool) :
    check_80aaaaa7d9dc_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_80aaaaa7d9dc_27, and_assoc]
example : (check_80aaaaa7d9dc_27 false false false false, check_80aaaaa7d9dc_27 false false false true, check_80aaaaa7d9dc_27 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文
第二十八条　鼓励、引导和促进民营经济组织提升增长能力和核心竞争力。有下列情形之一的，市、县(区)人民政府应当给予奖励：
（一）个体工商户转为企业的；
（二）企业年营业收入首次突破规定数额，或者企业所得税年增长达到规定幅度的；
（三）新进入全国民营企业五百强、全国民营企业服务业百强、全国民营企业制造业五百强的；
（四）获得国家级、省级创业示范基地称号的；
（五）产业集群年营业收入首次突破规定数额或者引进、投产项目达到规定数额的。
任一情形 · 「有下列情形之一的，市、县(区)人民政府应当给予奖励：」
-/
def check_80aaaaa7d9dc_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_80aaaaa7d9dc_28 (x1 x2 x3 x4 x5 : Bool) :
    check_80aaaaa7d9dc_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_80aaaaa7d9dc_28, and_assoc]
example : (check_80aaaaa7d9dc_28 false false false false false, check_80aaaaa7d9dc_28 false false false false true, check_80aaaaa7d9dc_28 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文
第十二条　从事地方铁路运营应当具备下列条件：
（一）有与其经营活动相适应的铁路客货运输的站场、设施、设备及办公场所；
（二）有与其经营活动相适应并具备与本单位所从事生产经营活动相应的安全生产知识和工作能力的从业人员；
（三）符合国家、省和市关于生产、环保、消防、疾病预防、公共卫生、安全运输的有关规定；
（四）有健全的安全管理制度、技术标准、检验检测标准、检测维修机具、工作规范及其收费标准；
（五）有健全的会计制度及经营核算办法，能够进行独立核算。
全部条件 · 「从事地方铁路运营应当具备下列条件：」
-/
def check_970e82d344b8_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_970e82d344b8_12 (x1 x2 x3 x4 x5 : Bool) :
    check_970e82d344b8_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_970e82d344b8_12, and_assoc]
example : (check_970e82d344b8_12 true true true true true, check_970e82d344b8_12 true true true true false, check_970e82d344b8_12 false true true true true) =
    (true, false, false) := by decide

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文
第二十三条　违反本条例第十四条规定，地方铁路危险化学品货物的托运人和承运人，不具备相应的运输、运营资质和未按照有关技术规范进行作业的，由地方铁路管理机构责令限期改正，处二万元以上十万元以下的罚款；逾期未改正的，责令其停产停业整顿；导致发生安全事故，构成犯罪的，对直接责任人员依法追究其刑事责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_970e82d344b8_23 := inBand 2000000 10000000
theorem rule_970e82d344b8_23 (fen : Nat) :
    check_970e82d344b8_23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_970e82d344b8_23 1999999, check_970e82d344b8_23 2000000, check_970e82d344b8_23 10000000, check_970e82d344b8_23 10000001) =
    (false, true, true, false) := by decide

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文
第二十六条　违反本条例第二十一条规定的，由有关部门给予警告，责令改正，并按照下列规定进行处罚：
（一）违反第一项规定，由公安机关依法给予行政处罚，构成犯罪的，依法追究刑事责任；
（二）违反第二项、第三项规定，可以由公安机关对直接责任人处五十元以上二百元以下的罚款，情节严重的，处二百元以上二千元以下的罚款；对责任单位处五千元以上二万元以下的罚款；
（三）违反第四项、第五项、第六项规定，可以由地方铁路管理机构对责任单位处
五千元以上五万元以下的罚款，对直接责任人员处二百元以上二千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_970e82d344b8_26 := inBand 5000 20000
theorem rule_970e82d344b8_26 (fen : Nat) :
    check_970e82d344b8_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_970e82d344b8_26 4999, check_970e82d344b8_26 5000, check_970e82d344b8_26 20000, check_970e82d344b8_26 20001) =
    (false, true, true, false) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第十条　有下列情形之一的，组织编制机关可以按照规定的权限和程序修改城市总体规划、镇总体规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改的；
（三）因国务院、省人民政府批准重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）城乡规划的审批机关认为应当修改规划的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关可以按照规定的权限和程序修改城市总体规划、镇总体规划：」
-/
def check_65f26fa73389_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_65f26fa73389_10 (x1 x2 x3 x4 x5 : Bool) :
    check_65f26fa73389_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_65f26fa73389_10, and_assoc]
example : (check_65f26fa73389_10 false false false false false, check_65f26fa73389_10 false false false false true, check_65f26fa73389_10 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第十一条　有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改近期建设规划、控制性详细规划：
（一）总体规划修改后，需要修改的；
（二）重大建设项目选址影响规划用地功能与布局的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改近期建设规划、控制性详细规划：」
-/
def check_65f26fa73389_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_65f26fa73389_11 (x1 x2 x3 : Bool) :
    check_65f26fa73389_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_65f26fa73389_11, and_assoc]
example : (check_65f26fa73389_11 false false false, check_65f26fa73389_11 false false true, check_65f26fa73389_11 true false false) =
    (false, true, true) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第十三条　按照国家规定，以划拨方式获得国有土地使用权需要核发选址意见书的，建设单位应当持以下材料向城乡规划主管部门申请办理建设项目选址意见书：
（一）申请书；
（二）建设单位法人证明文件；
（三）建设项目选址方案有关图件；
（四）法律、法规规定的其他材料。
城乡规划主管部门自受理申请之日起20个工作日内审查完毕，对符合城乡规划的，
核发选址意见书；对不符合城乡规划的，不予核发，告知申请人并书面说明理由。
工作日数余量 · 「自受理申请之日起20个工作日内」
-/
def check_65f26fa73389_13 := remaining .workday 20
theorem rule_65f26fa73389_13 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_65f26fa73389_13 .workday 19, check_65f26fa73389_13 .workday 20, check_65f26fa73389_13 .workday 21, check_65f26fa73389_13 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第十五条　以划拨方式获得国有土地使用权的建设项目，在办理划拨土地批准手续前，建设单位应当持下列材料向城乡规划主管部门申请办理建设用地规划许可证：
（一）申请书；
（二）建设项目选址意见书；
（三）有关部门批准、核准、备案文件；
（四）建设项目土地预审文件；
（五）法律、法规规定的其他材料。
属于原有建筑物改建、扩建的，应当同时提供房屋产权证明；可能影响居住建筑和长日照建筑采光的，应当同时提供日照影响分析报告。
城乡规划主管部门应当自受理之日起20个工作日内审查完毕。对符合要求的，核发建设用地规划许可证；对不符合要求的，不予核发的，告知申请人并书面说明理由。
工作日数余量 · 「自受理之日起20个工作日内」
-/
def check_65f26fa73389_15 := remaining .workday 20
theorem rule_65f26fa73389_15 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_65f26fa73389_15 .workday 19, check_65f26fa73389_15 .workday 20, check_65f26fa73389_15 .workday 21, check_65f26fa73389_15 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第二十条　以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位或者个人应当持建设项目的批准、核准、备案文件和国有土地使用权出让合同向城乡规划主管部门领取建设用地规划许可证。
城乡规划主管部门应当自受理之日起20个工作日内审查完毕。对符合要求的，核发建设用地规划许可证；对不符合要求的，告知申请人并书面说明理由。
城乡规划主管部门不得在建设用地规划许可证中，擅自改变作为国有土地使用权出让合同组成部分的规划条件。
工作日数余量 · 「自受理之日起20个工作日内」
-/
def check_65f26fa73389_20 := remaining .workday 20
theorem rule_65f26fa73389_20 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_65f26fa73389_20 .workday 19, check_65f26fa73389_20 .workday 20, check_65f26fa73389_20 .workday 21, check_65f26fa73389_20 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第三十一条　在城市、镇规划区内进行临时建设，建设单位或者个人应当向城乡规划主管部门申请办理临时建设工程规划许可证。
城乡规划主管部门应当自受理之日起20个工作日内审查完毕，对符合条件的，核发临时建设工程许可证，对不符合条件的，不予核发，告知申请人并书面说明理由。
经批准的临时建设使用期限不得超过2年；期满需要延期的，应当在有效期限届满前30日内向城乡规划主管部门提出申请。城乡规划主管部门应当在受理申请之日起20个工作日内作出是否准予延期的决定。逾期未作出决定的，视为准予延期。延长期限不得超过2年，只能延长1次。临时建筑不得改变为永久性建筑。临时建设规划许可证期满，建设单位或者个人应当自行拆除；因国家建设需要，提前拆除的，应当依法给予补偿。
有下列情形之一的，城乡规划主管部门不得核发临时建设工程规划许可证：
（一）影响近期建设规划或者控制性详细规划实施的；
（二）影响交通、安全、市容或者其他公共利益的；
（三）侵占绿地、林地、广场、公共停车场等公共活动场所的；
（四）侵占电力、通讯、人防、防洪保护区域或者压占城市地下管线的；
（五）法律、法规禁止的其他情形。
任一情形 · 「有下列情形之一的，城乡规划主管部门不得核发临时建设工程规划许可证：」
-/
def check_65f26fa73389_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_65f26fa73389_31 (x1 x2 x3 x4 x5 : Bool) :
    check_65f26fa73389_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_65f26fa73389_31, and_assoc]
example : (check_65f26fa73389_31 false false false false false, check_65f26fa73389_31 false false false false true, check_65f26fa73389_31 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第三十五条　建设工程施工完成后，建设单位或者个人应当持以下材料向城乡规划主管部门申请办理建设工程规划核实：
（一）申请书；
（二）经验审的建设工程竣工图、竣工测绘报告；
（三）经批准的规划总平面图、环境规划、管网综合图各一份；
（四）建设项目选址意见书或者规划设计条件及附图、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证及附件、附图；
（五）建设工程施工放线回执；
（六）实建建筑照片；
（七）建设工程跟踪管理报告。
城乡规划主管部门应当自受理申请之日起10日内，根据规划条件、建设工程规划许可证的要求进行核实，对符合要求的，出具建设工程竣工规划核实合格证；对不符合要求的，出具整改通知书。建设单位或者个人按照整改通知书的要求整改完毕后，重新申请规划核实。
建设工程未经核实或者未通过规划核实的，建设单位不得组织竣工验收，产权登记机关不予办理产权登记手续。
日数余量 · 「自受理申请之日起10日内」
-/
def check_65f26fa73389_35 := remaining .day 10
theorem rule_65f26fa73389_35 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_65f26fa73389_35 .day 9, check_65f26fa73389_35 .day 10, check_65f26fa73389_35 .day 11, check_65f26fa73389_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第三十九条　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业的建设项目，乡村建设规划许可证按照以下程序办理：
（一）县属乡（镇）人民政府自受理建设申请之日起5个工作日内对材料齐全的，提出意见，并报县城乡规划主管部门；
（二）区属乡（镇）人民政府自受理建设申请之日起5个工作日内提出初审意见；区人民政府自接到建设申请及初审意见之日起10日内提出核查意见，并报市城乡规划主管部门；
（三）城乡规划主管部门依据乡、村庄规划对建设项目进行核查，对符合乡、村庄规划要求及国家有关规范、标准的，应当自收到建设申请及核查意见之日起20日内核发乡村建设规划许可证；对不符合乡、村庄规划要求及国家有关规范、标准的，不予核发，告知申请人并书面说明理由。
日数余量 · 「自接到建设申请及初审意见之日起10日内」
-/
def check_65f26fa73389_39 := remaining .day 10
theorem rule_65f26fa73389_39 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_65f26fa73389_39 .day 9, check_65f26fa73389_39 .day 10, check_65f26fa73389_39 .day 11, check_65f26fa73389_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第四十条　使用空闲地和其他非农用地进行农村村民住宅建设的，按照以下程序办理乡村建设规划许可证：
（一）建房村民应当持户口簿、村民委员会意见、拟建位置以及宅基地登记证明等材料向乡（镇）人民政府提出申请；
（二）乡（镇）人民政府自收到申请材料之日起10日内审查完毕；县属乡（镇）将相关材料和审查意见一并报县城乡规划主管部门；区属乡（镇）将相关材料和审查意见一并报区人民政府，区人民政府自接到建设申请之日起10日内进行审核，将相关材料和审核意见一并报市城乡规划主管部门；
（三）城乡规划主管部门对所报建设申请自受理之日起20日内核查完毕。对符合乡、村庄规划要求的，核发乡村建设规划许可证；对不符合乡、村庄规划要求的，不予核发，告知申请人并书面说明理由。
日数余量 · 「自收到申请材料之日起10日内」
-/
def check_65f26fa73389_40 := remaining .day 10
theorem rule_65f26fa73389_40 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_65f26fa73389_40 .day 9, check_65f26fa73389_40 .day 10, check_65f26fa73389_40 .day 11, check_65f26fa73389_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第四十一条　使用原有宅基地进行农村村民住宅建设的应当按照以下程序办理乡村建设规划许可证：
（一）建房村民持原有宅基地的证明文件、村民会议讨论通过的意见、身份证等材料向乡（镇）人民政府提出书面申请；建设2层（含2层）以上住宅的，同时提交建设项目设计方案；
（二）建设1层住宅的，乡（镇）人民政府应当自受理申请之日起10日内依据乡、村庄规划及土地利用规划进行核查，对符合规划要求的，核发乡村建设规划许可证；对不符合规划要求的，不予核发，告知申请人并书面说明理由。区属乡（镇）人民政府核发乡村建设规划许可证后10日内向区人民政府备案；
（三）建设2层（含2层）以上住宅的，县属乡（镇）人民政府初审后，报县城乡规划主管部门；区属乡（镇）人民政府初审后报区人民政府审核，由区人民政府报市城乡规划主管部门；
（四）城乡规划主管部门应当依据乡、村庄规划、土地利用规划及国家有关规范、标准进行核查，符合规划要求及国家有关规范、标准的，城乡规划主管部门应当自收到初审意见及相关材料之日起10日内核发乡村建设规划许可证；对不符合规划要求及国家有关规范、标准的，不予核发，告知申请人并书面说明理由。
日数余量 · 「自受理申请之日起10日内」
-/
def check_65f26fa73389_41 := remaining .day 10
theorem rule_65f26fa73389_41 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_65f26fa73389_41 .day 9, check_65f26fa73389_41 .day 10, check_65f26fa73389_41 .day 11, check_65f26fa73389_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第四十二条　建设单位应当按照乡村建设规划许可证要求委托有资质的测绘单位进行施工放线。建设工程基础轴线放线时，建设单位应当书面通知城乡规划主管部门。城乡规划主管部门应当自接到书面申请之日起5日内现场验线。
农村村民住宅应当按照乡村建设规划许可证要求放线，并由批准机关组织验线。
在乡、村庄规划区内建设工程竣工交付使用前，建设单位或者个人应当向原审批机关申请办理规划核实手续。原审批机关应当自受理规划核实申请之日起10日内，根据乡、村庄规划、乡村建设规划许可证的要求进行核实；对符合要求的，出具建设工程竣工规划核实通知书；对不符合要求的，出具整改通知书。建设单位或者个人按照整改通知书的要求整改完毕后，重新申请规划核实。
建设工程未经核实或者未通过规划核实的，建设单位或者个人不得组织竣工验收，产权登记机关不予办理产权登记手续。
日数余量 · 「自接到书面申请之日起5日内」
-/
def check_65f26fa73389_42 := remaining .day 5
theorem rule_65f26fa73389_42 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_65f26fa73389_42 .day 4, check_65f26fa73389_42 .day 5, check_65f26fa73389_42 .day 6, check_65f26fa73389_42 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第五十二条　违反本条例第三十一条规定，建设单位或者个人未取得临时建设规划许可证，或者未按照临时建设规划许可证的规定进行临时建设的，由城乡规划主管部门发出责令停止建设通知书，责令违法当事人自接到停止建设通知书之日起15日内自行拆除。逾期不拆除的，可以并处违法临时建设工程总造价30%以上1倍以下的罚款。临时建设超过批准期限不自行拆除的，责令违法当事人自接到拆除通知书之日起15日内自行拆除；可以并处违法临时建设工程总造价20%以上1倍以下的罚款。
日数余量 · 「自接到停止建设通知书之日起15日内」
-/
def check_65f26fa73389_52 := remaining .day 15
theorem rule_65f26fa73389_52 (used : Nat) :
    (∃ r : Int, check_65f26fa73389_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_65f26fa73389_52 .day 14, check_65f26fa73389_52 .day 15, check_65f26fa73389_52 .day 16, check_65f26fa73389_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文
第五十四条　违反本条例第三十六条规定，建设单位未在建设工程竣工验收后6个月内向城乡规划主管部门报送有关竣工资料的，由城乡规划主管部门责令限期补报；逾期补报的，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_65f26fa73389_54 := inBand 1000000 5000000
theorem rule_65f26fa73389_54 (fen : Nat) :
    check_65f26fa73389_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_65f26fa73389_54 999999, check_65f26fa73389_54 1000000, check_65f26fa73389_54 5000000, check_65f26fa73389_54 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第二十八条　二次供水设施专（兼）职管理人员和清洗、消毒人员应当符合下列条件：
（一）掌握二次供水设施的管理和清洗、消毒的操作规程及日常卫生管理要求；
（二）清洗、消毒人员无传染病、皮肤病或者其他有碍生活饮用水卫生的疾病，并通过每年的健康检查。
全部条件 · 「二次供水设施专（兼）职管理人员和清洗、消毒人员应当符合下列条件：」
-/
def check_80292d0d0b18_28 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_80292d0d0b18_28 (x1 x2 : Bool) :
    check_80292d0d0b18_28 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_80292d0d0b18_28]
example : (check_80292d0d0b18_28 true true, check_80292d0d0b18_28 true false, check_80292d0d0b18_28 false true) =
    (true, false, false) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第二十九条　城市供水、用水行政主管部门应当向社会公布投诉举报电话，接受用户对供水服务的投诉，对用户的投诉应当在七个工作日内答复。
工作日数余量 · 「七个工作日内」
-/
def check_80292d0d0b18_29 := remaining .workday 7
theorem rule_80292d0d0b18_29 (used : Nat) :
    (∃ r : Int, check_80292d0d0b18_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_80292d0d0b18_29 .workday 6, check_80292d0d0b18_29 .workday 7, check_80292d0d0b18_29 .workday 8, check_80292d0d0b18_29 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第三十五条　用户需要变更用户名称、暂停、终止供水、恢复供水、改变用水性质的，应当到供水企业办理有关手续。供水企业能够现场办理的，应当现场办理；不能现场办理的，应当自收到用户申请之日起五个工作日内办理完毕；不能办理的，应当书面说明告知用户理由；未办理手续的，因用户原因造成损失的，由用户承担责任。
工作日数余量 · 「自收到用户申请之日起五个工作日内」
-/
def check_80292d0d0b18_35 := remaining .workday 5
theorem rule_80292d0d0b18_35 (used : Nat) :
    (∃ r : Int, check_80292d0d0b18_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_80292d0d0b18_35 .workday 4, check_80292d0d0b18_35 .workday 5, check_80292d0d0b18_35 .workday 6, check_80292d0d0b18_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第三十六条　禁止下列盗水行为：
（一）在城市公共供水管道上接管用水的；
（二）故意损坏计量装置用水的；
（三）非消防需要擅自使用消防用水的；
（四）在输水暗渠上设泵抽水的；
（五）采取其他非法手段用水的。
禁止行为 · 「禁止下列盗水行为：」
-/
def check_80292d0d0b18_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_80292d0d0b18_36 (x1 x2 x3 x4 x5 : Bool) :
    check_80292d0d0b18_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_80292d0d0b18_36, and_assoc]
example : (check_80292d0d0b18_36 false false false false false, check_80292d0d0b18_36 false false false false true, check_80292d0d0b18_36 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第三十八条　违反本条例第十一条规定，未按照国家规定的技术标准和设计规范进行勘查、设计、施工、监理的，由市城市供水、用水行政主管部门责令限期改正，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_80292d0d0b18_38 := inBand 1000000 5000000
theorem rule_80292d0d0b18_38 (fen : Nat) :
    check_80292d0d0b18_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_80292d0d0b18_38 999999, check_80292d0d0b18_38 1000000, check_80292d0d0b18_38 5000000, check_80292d0d0b18_38 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第三十九条　违反本条例第十八条规定，未按照规定对供水设施进行更新改造或者检修的，由市城市供水、用水行政主管部门责令限期改正，并处以一千元以上五千元以下的罚款；情节严重的，经市人民政府批准，市城市供水、用水行政主管部门可以责令其停业整顿。
妨碍或者干扰对供水设施检修的，由市城市供水、用水行政主管部门责令改正；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_80292d0d0b18_39 := inBand 100000 500000
theorem rule_80292d0d0b18_39 (fen : Nat) :
    check_80292d0d0b18_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_80292d0d0b18_39 99999, check_80292d0d0b18_39 100000, check_80292d0d0b18_39 500000, check_80292d0d0b18_39 500001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第四十一条　违反本条例第二十二条规定，由市城市供水、用水行政主管部门责令停止损害行为，并处以一万元以上五万元以下的罚款；造成设施损坏的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_80292d0d0b18_41 := inBand 1000000 5000000
theorem rule_80292d0d0b18_41 (fen : Nat) :
    check_80292d0d0b18_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_80292d0d0b18_41 999999, check_80292d0d0b18_41 1000000, check_80292d0d0b18_41 5000000, check_80292d0d0b18_41 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第四十二条　违反本条例第二十四条规定，供水水质不符合生活饮用水卫生标准的，由市城市供水、用水行政主管部门责令限期改正，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_80292d0d0b18_42 := inBand 1000000 5000000
theorem rule_80292d0d0b18_42 (fen : Nat) :
    check_80292d0d0b18_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_80292d0d0b18_42 999999, check_80292d0d0b18_42 1000000, check_80292d0d0b18_42 5000000, check_80292d0d0b18_42 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第四十三条　违反本条例第二十六条规定，供水设施管理单位未履行通知义务或者未在规定时限内恢复供水的，由市城市供水、用水行政主管部门责令限期改正，并处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_80292d0d0b18_43 := inBand 500000 2000000
theorem rule_80292d0d0b18_43 (fen : Nat) :
    check_80292d0d0b18_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_80292d0d0b18_43 499999, check_80292d0d0b18_43 500000, check_80292d0d0b18_43 2000000, check_80292d0d0b18_43 2000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文
第四十四条　违反本条例第二十七条规定，未按规定对二次供水设施进行清洗消毒的，由市卫生行政主管部门责令改正，并处以五百元以上二千元以下的罚款；给用户造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_80292d0d0b18_44 := inBand 50000 200000
theorem rule_80292d0d0b18_44 (fen : Nat) :
    check_80292d0d0b18_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_80292d0d0b18_44 49999, check_80292d0d0b18_44 50000, check_80292d0d0b18_44 200000, check_80292d0d0b18_44 200001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第二十条　供热经营实行许可证制度。供热单位依法取得市供热行政主管部门核发的供热许可证后，方可从事供热经营活动，不得擅自转让供热许可证。
取得供热许可证应当符合下列条件：
（一）具备法人资格；
（二）具有稳定的热源；
（三）具有与供热规模相适应且符合国家节能环保要求的供热设施；
（四）具有与供热规模相适应的资金；
（五）具有固定的、符合安全条件的经营场所；
（六）具有与供热规模相适应的专业技术人员、安全管理人员以及维护检修队伍；
（七）具有完善的管理制度、服务规范和可行的经营方案；
（八）没有擅自停热、歇业或者弃管记录；
（九）具备法律、法规规定的其他条件。
全部条件 · 「取得供热许可证应当符合下列条件：」
-/
def check_8169b94bbb00_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8 && x9
theorem rule_8169b94bbb00_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8169b94bbb00_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true ∧ x9 = true := by
  simp [check_8169b94bbb00_20, and_assoc]
example : (check_8169b94bbb00_20 true true true true true true true true true, check_8169b94bbb00_20 true true true true true true true true false, check_8169b94bbb00_20 false true true true true true true true true) =
    (true, false, false) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第二十二条　建立供热质量保证金制度。供热单位应当在当年十月十五日前，按照上个供热期收费总额的百分之一，向市、区供热管理机构或者部门指定的银行存入供热质量保证金。
供热质量保证金实行专户存储，专款专用，由市、区供热管理机构或者部门监督使用，其储蓄收益归供热单位所有。供热期满或者供热单位退出供热市场时，应当将供热质量保证金及利息返还给供热单位。供热单位质量保证金被扣缴后，应当在三十日内补齐。
日数余量 · 「三十日内」
-/
def check_8169b94bbb00_22 := remaining .day 30
theorem rule_8169b94bbb00_22 (used : Nat) :
    (∃ r : Int, check_8169b94bbb00_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8169b94bbb00_22 .day 29, check_8169b94bbb00_22 .day 30, check_8169b94bbb00_22 .day 31, check_8169b94bbb00_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第二十三条　供热单位有下列情形之一的，市、区供热管理机构或者部门可以从供热质量保证金中抵扣：
（一）停热超过十二小时以上，对用户不予退费的；
（二）温度不达标，对用户不予退费的；
（三）弃烧、弃管的；
（四）擅自转让、出租供热经营项目的；
（五）擅自对供热区域推迟供热、提前或者中途停热的；
（六）擅自移交、接管供热设施、供热区域的。
任一情形 · 「供热单位有下列情形之一的，市、区供热管理机构或者部门可以从供热质量保证金中抵扣：」
-/
def check_8169b94bbb00_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8169b94bbb00_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8169b94bbb00_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8169b94bbb00_23, and_assoc]
example : (check_8169b94bbb00_23 false false false false false false, check_8169b94bbb00_23 false false false false false true, check_8169b94bbb00_23 true false false false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第二十五条　供热单位不得有下列行为：
（一）未执行市人民政府提前或者延长供热决定的；
（二）间歇供热、低温运行，造成用户温度达不到标准的；
（三）未按规定处置投诉、测温、给用户退费的；
（四）发生供热设备设施故障抢修不及时的；
（五）未按规定交纳供热质量保证金的；
（六）其他损害用户的行为。
禁止行为 · 「供热单位不得有下列行为：」
-/
def check_8169b94bbb00_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8169b94bbb00_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8169b94bbb00_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8169b94bbb00_25, and_assoc]
example : (check_8169b94bbb00_25 false false false false false false, check_8169b94bbb00_25 false false false false false true, check_8169b94bbb00_25 true false false false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第二十八条　市、区供热管理机构或者部门，应当建立供热质量综合评价制度，设立街道、社区供热保障监督站，对供热单位供热质量达标天数、服务质量等按月进行公布，对供热单位建立诚信考核档案，定期进行检查和考核，记录考核结果。供热期满后三十日内，对供热情况进行综合评价，向社会公布评价结果。
日数余量 · 「三十日内」
-/
def check_8169b94bbb00_28 := remaining .day 30
theorem rule_8169b94bbb00_28 (used : Nat) :
    (∃ r : Int, check_8169b94bbb00_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8169b94bbb00_28 .day 29, check_8169b94bbb00_28 .day 30, check_8169b94bbb00_28 .day 31, check_8169b94bbb00_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文
第三十四条　既有建筑室内供热设施已经分户且供热设施保修期已满的用户，需要停止供热一个供热期以上的（含一个供热期），在供热开始三十日前，书面告知供热单位，供热单位应当自接到告知之日起三个工作日内予以书面答复。经供热单位同意暂停供热的，双方办理暂停供热手续后，由供热单位采取停止供热措施。对不同意暂停供热的，应当说明理由。
已办理暂停用热的用户需要恢复供热的，应当在当年交纳热费截止日期三十日前交纳热费。
市人民政府根据实际情况，可以决定对暂停供热的用户收取供热设施运行基础费，但不得超过按照供热面积交纳热费总额的百分之十五。
新建建筑在供热设施保修期内，不得暂停供热。未办理入住手续的房屋，由建设单位承担热费；已办理入住手续的房屋，由房屋购买人承担热费。
工作日数余量 · 「自接到告知之日起三个工作日内」
-/
def check_8169b94bbb00_34 := remaining .workday 3
theorem rule_8169b94bbb00_34 (used : Nat) :
    (∃ r : Int, check_8169b94bbb00_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_8169b94bbb00_34 .workday 2, check_8169b94bbb00_34 .workday 3, check_8169b94bbb00_34 .workday 4, check_8169b94bbb00_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第十四条　申请城市公共汽车线路运营权应当符合下列条件：
（一）具有企业法人营业执照；
（二）具有符合运营线路要求的运营车辆或者提供保证符合国家有关标准和规定车辆的承诺书；
（三）具有合理可行、符合安全运营的线路运营方案；
（四）具有健全的经营服务管理制度、安全生产管理制度和服务质量保障制度；
（五）具有相应的管理人员和与运营业务相适应的从业人员；
（六）有关法律、法规规定的其他条件。
全部条件 · 「申请城市公共汽车线路运营权应当符合下列条件：」
-/
def check_3b5b6e0a5ba0_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_3b5b6e0a5ba0_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3b5b6e0a5ba0_14 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_3b5b6e0a5ba0_14, and_assoc]
example : (check_3b5b6e0a5ba0_14 true true true true true true, check_3b5b6e0a5ba0_14 true true true true true false, check_3b5b6e0a5ba0_14 false true true true true true) =
    (true, false, false) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第二十八条　任何单位和个人都有保护城市公共汽车客运服务设施的义务，不得有下列行为：
（一）破坏、盗窃城市公共汽车车辆、设施设备；
（二）擅自关闭、侵占、拆除城市公共汽车客运服务设施或者挪作他用；
（三）擅自覆盖、涂改、污损、毁坏或者迁移、拆除站牌；
（四）其他影响城市公共汽车客运服务设施功能和安全的行为。
禁止行为 · 「任何单位和个人都有保护城市公共汽车客运服务设施的义务，不得有下列行为：」
-/
def check_3b5b6e0a5ba0_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3b5b6e0a5ba0_28 (x1 x2 x3 x4 : Bool) :
    check_3b5b6e0a5ba0_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3b5b6e0a5ba0_28, and_assoc]
example : (check_3b5b6e0a5ba0_28 false false false false, check_3b5b6e0a5ba0_28 false false false true, check_3b5b6e0a5ba0_28 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第三十六条　违反本条例第二十条规定，运营企业聘用不符合要求的驾驶员、乘务员从事城市公共汽车客运的，由交通运输主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3b5b6e0a5ba0_36 := inBand 500000 1000000
theorem rule_3b5b6e0a5ba0_36 (fen : Nat) :
    check_3b5b6e0a5ba0_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3b5b6e0a5ba0_36 499999, check_3b5b6e0a5ba0_36 500000, check_3b5b6e0a5ba0_36 1000000, check_3b5b6e0a5ba0_36 1000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第三十七条　违反本条例第二十六条规定，运营企业未制定应急预案并组织演练的，由交通运输主管部门责令限期整改，并处一万元以下罚款。
发生影响运营安全的突发事件时，运营企业未按照应急预案的规定采取应急处置措施，造成严重后果的，由交通运输主管部门处二万元以上三万元以下罚款。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_3b5b6e0a5ba0_37 := inBand 2000000 3000000
theorem rule_3b5b6e0a5ba0_37 (fen : Nat) :
    check_3b5b6e0a5ba0_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_3b5b6e0a5ba0_37 1999999, check_3b5b6e0a5ba0_37 2000000, check_3b5b6e0a5ba0_37 3000000, check_3b5b6e0a5ba0_37 3000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文
第四十条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_3b5b6e0a5ba0_40 := reached 20240601
theorem rule_3b5b6e0a5ba0_40 (d : Nat) (h : check_3b5b6e0a5ba0_40 d) (later : Nat) (le : d ≤ later) :
    check_3b5b6e0a5ba0_40 later := reached_later h le
example : ¬ check_3b5b6e0a5ba0_40 20240531 ∧ check_3b5b6e0a5ba0_40 20240601 := by
  unfold check_3b5b6e0a5ba0_40 reached
  decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文
第十三条　城市市区内禁止下列行为：
（一）在建筑物、构筑物临街一侧的墙体外立面、门前、窗外、阳台外、外走廊堆放、吊挂设施和物品；
（二）在护栏、路牌、电（灯）杆等各类设施搭挂、晾晒物品；
（三）在公共场地种植粮食、蔬菜等作物；
（四）在居住区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜；
（五）在户外屠宰禽畜。
禁止行为 · 「城市市区内禁止下列行为：」
-/
def check_f03b27fc5762_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f03b27fc5762_13 (x1 x2 x3 x4 x5 : Bool) :
    check_f03b27fc5762_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f03b27fc5762_13, and_assoc]
example : (check_f03b27fc5762_13 false false false false false, check_f03b27fc5762_13 false false false false true, check_f03b27fc5762_13 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文
第二十四条　有下列情形之一的，禁止设置户外广告设施：
（一）利用交通安全设施、交通标志以及居民住宅楼楼顶、墙体的；
（二）影响市政公用设施、交通安全设施、交通标志使用的；
（三）利用行道树或者损毁绿地的；
（四）属城市标志性、代表性、纪念性建筑物、构筑物控制地带的；
（五）横跨城市道路的；
（六）其他法律、法规禁止设置户外广告的区域或者载体的。
任一情形 · 「有下列情形之一的，禁止设置户外广告设施：」
-/
def check_f03b27fc5762_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f03b27fc5762_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f03b27fc5762_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f03b27fc5762_24, and_assoc]
example : (check_f03b27fc5762_24 false false false false false false, check_f03b27fc5762_24 false false false false false true, check_f03b27fc5762_24 true false false false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文
第三十五条　违反本条例第二十八条规定，对在城市建筑物、构筑物的立面、门窗或者路面、桥梁、护栏、电（灯）杆、树木以及其他设施和户外公共场所张贴、涂写、刻画的，由城市市容行政主管部门责令其清除，并处以200元以上500元以下罚款；对在人行天桥、立交桥、主要道路两侧、交通路口以及其他户外公共场所派发广告、经营性宣传品的，由城市市容行政主管部门责令其改正，没收派发的剩余广告和经营性宣传品，并对违法行为人每次处以50元罚款，对组织者处以1000元以上2000元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_f03b27fc5762_35 := inBand 20000 50000
theorem rule_f03b27fc5762_35 (fen : Nat) :
    check_f03b27fc5762_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_f03b27fc5762_35 19999, check_f03b27fc5762_35 20000, check_f03b27fc5762_35 50000, check_f03b27fc5762_35 50001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文
第十八条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、烟蒂、纸屑、包装物等废弃物；
（三）乱倒垃圾、渣土、污水、粪便和任意抛弃动物尸体；
（四）随地填埋、焚烧垃圾。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_06e405dce61d_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_06e405dce61d_18 (x1 x2 x3 x4 : Bool) :
    check_06e405dce61d_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_06e405dce61d_18, and_assoc]
example : (check_06e405dce61d_18 false false false false, check_06e405dce61d_18 false false false true, check_06e405dce61d_18 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文
第二十八条　承担冰雪除运任务的单位和个人应当在雪停后24小时内清扫责任区的冰雪。集贸市场、停车场的冰雪由开办单位组织除运。车站、广场、重点路段的冰雪由区环境卫生行政管理部门组织辖区有关单位于雪停后3日内清运。
日数余量 · 「3日内」
-/
def check_06e405dce61d_28 := remaining .day 3
theorem rule_06e405dce61d_28 (used : Nat) :
    (∃ r : Int, check_06e405dce61d_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_06e405dce61d_28 .day 2, check_06e405dce61d_28 .day 3, check_06e405dce61d_28 .day 4, check_06e405dce61d_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文
第三十一条　有下列行为之一的，由区环境卫生行政管理部门予以处罚：
（一）违反本条例第十五条规定，在环境卫生设施用地范围内或者作业场所挖掘的，责令立即恢复，对责任人处以500元的罚款。向环境卫生设施内排放腐蚀、易燃易爆或者剧毒物质的，责令立即清除，对责任人处以1000元的罚款。在环境卫生设施内焚烧物品的，责令立即改正，对责任人处以50元的罚款；
（二）违反本条例第十六条、第十七条规定，未按照规定清扫保洁的，责令立即改正，对责任单位处以1000元以上1万元以下的罚款，对责任人处以20元以上100元以下的罚款；
（三）违反本条例第十八条（一）（二）项规定的，责令立即清除，对责任人处以5元以上50元以下的罚款；
（四）违反本条例第十八条（三）（四）项规定的，责令立即改正或者清除，对责任人处以20元的罚款；
（五）违反本条例第十九条规定，畜力车撒落粪便或者其他杂物的，予以警告，责令立即清除，对责任人处以5元的罚款。宠物在室外排泄粪便饲养人未清除的，责令清除，处以20元的罚款；
（六）违反本条例第二十一条规定，垃圾达不到日产日清的，责令限期清运，对责任单位处以200元以上1000元以下的罚款，对责任人处以20元的罚款；
（七）违反本条例第二十三条规定，擅自排放垃圾的，责令限期补办手续，对责任单位处以200元以上500元以下的罚款；
（八）违反本条例第二十条、第二十三条规定，乱排乱倒垃圾的，暂扣其运输工具，责令限期清除，对责任单位或者责任人处以每立方米200元的罚款；
（九）违反本条例第二十六条规定，未按照规定缴纳生活垃圾处理费的单位和个人，责令限期缴纳，逾期不缴纳的，按日加收月缴费额3‰的滞纳金；拒不缴纳的，申请人民法院强制执行；
（十）违反本条例第二十八条规定，未按照规定清除冰雪的，责令限期清除，逾期不清除的，对责任单位或者责任人处以每平方米10元的罚款；
（十一）违反本条例第二十九条规定，往雪堆上倾倒垃圾、污物、污水或者向检查井内、路面倾倒冰雪的，责令立即改正，并对责任单位或者责任人处以50元以上200元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_06e405dce61d_31 := inBand 100000 1000000
theorem rule_06e405dce61d_31 (fen : Nat) :
    check_06e405dce61d_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_06e405dce61d_31 99999, check_06e405dce61d_31 100000, check_06e405dce61d_31 1000000, check_06e405dce61d_31 1000001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文
第十九条　城市树木有下列情形之一的，必须经市城市绿化行政主管部门组织鉴定后，方可砍伐或者更新：
（一）发生严重病虫害，无法挽救或者自然枯死的；
（二）严重倾斜，妨碍交通或者危及人身、建筑物及其它设施安全的；
（三）树龄已达到更新期的；
（四）需要更换优良树种的。
任一情形 · 「城市树木有下列情形之一的，必须经市城市绿化行政主管部门组织鉴定后，方可砍伐或者更新：」
-/
def check_f6ee7d367eff_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f6ee7d367eff_19 (x1 x2 x3 x4 : Bool) :
    check_f6ee7d367eff_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f6ee7d367eff_19, and_assoc]
example : (check_f6ee7d367eff_19 false false false false, check_f6ee7d367eff_19 false false false true, check_f6ee7d367eff_19 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文
第二十条　禁止下列损坏城市绿化及其设施的行为：
（一）践踏草坪、采摘花草、穿行绿篱；
（二）攀树、折枝、剥树皮，在树木上刻画、钉挂物品、拴系牲畜；
（三）倚树搭棚建房，在绿地内排放废弃物、堆放物料、挖坑取土、开荒种地、倾倒有害污水；
（四）在绿地内放牧、捕猎、埋坟、用火。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_f6ee7d367eff_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f6ee7d367eff_20 (x1 x2 x3 x4 : Bool) :
    check_f6ee7d367eff_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f6ee7d367eff_20, and_assoc]
example : (check_f6ee7d367eff_20 false false false false, check_f6ee7d367eff_20 false false false true, check_f6ee7d367eff_20 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文
第二十四条　有下列行为之一的，由市城市绿化行政主管部门予以处罚：
（一）违反本条例第十条规定，城市公共绿地、风景林地、道路绿化带和居住区绿地、单位附属绿地绿化工程设计方案未经批准或者未按照批准的设计方案施工的，责令停止施工，补办手续；工程未按期完成或者未经验收以及验收不合格交付使用的，责令限期建设或者达到设计标准；
（二）违反本条例第十三条规定，除临时建设以外未经市城市绿化行政主管部门批准临时占用城市绿地或者经批准临时占用期满未退还的，责令限期退还，恢复原状，并对责任者按占用绿地面积每平方米每日处以20元的罚款，逾期未退出的，由市城市绿化行政主管部门依法申请人民法院强制执行；
（三）违反本条例第十五条规定，擅自砍伐树木的，责令责任者按市城市绿化行政主管部门指定的树种、树龄和地点栽活3倍的树木，并按所砍树木价值处以3至5倍的罚款；
（四）违反本条例第十七条规定，砍伐或者擅自迁移稀有珍贵树木或者管理单位因养护管理不善，致使稀有珍贵树木受到损伤或者死亡的，对责任者处以1万元以上5万元以下的罚款；
（五）违反本条例第二十三条规定，擅自在公园设置临时商业服务设施和摊点的，责令限期拆除，逾期未拆除的，由市城市绿化行政主管部门依法申请人民法院强制执行，并对管理单位处以1万元以上3万元以下的罚款。
任一情形 · 「有下列行为之一的，由市城市绿化行政主管部门予以处罚：」
-/
def check_f6ee7d367eff_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f6ee7d367eff_24 (x1 x2 x3 x4 x5 : Bool) :
    check_f6ee7d367eff_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f6ee7d367eff_24, and_assoc]
example : (check_f6ee7d367eff_24 false false false false false, check_f6ee7d367eff_24 false false false false true, check_f6ee7d367eff_24 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文
第二十五条　有下列行为之一的，由区、县城市绿化行政管理部门予以处罚，属于市园林管理部门管理范围内的，由市城市绿化行政主管部门委托市园林管理部门予以处罚：
（一）违反本条例第二十条第（一）、（二）项规定的，对责任者予以警告或者处以10元以上50元以下的罚款；
（二）违反本条例第二十条第（三）项规定的，责令限期改正或者清除，并对责任单位处以5000元以上1万元以下的罚款，对个人处以100元以上300元以下的罚款；
（三）违反本条例第二十条第（四）项规定的，责令立即停止，限期清除，并视情节轻重对责任者处以20元以上100元以下的罚款；
（四）违反本条例第二十一条规定，建筑施工对花草树木和绿化设施造成损毁的，责令立即改正，并对施工单位处以1000元以上2000元以下的罚款。
罚款区间 · 「10元以上50元以下的罚款」
-/
def check_f6ee7d367eff_25 := inBand 1000 5000
theorem rule_f6ee7d367eff_25 (fen : Nat) :
    check_f6ee7d367eff_25 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_f6ee7d367eff_25 999, check_f6ee7d367eff_25 1000, check_f6ee7d367eff_25 5000, check_f6ee7d367eff_25 5001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第九条　城市供水、供热、供电、排水、燃气、通信、消防等依附于城市道路的各类管线、杆线设施的建设，应当坚持先地下、后地上的施工原则，与城市道路建设同步进行。
城市道路管理行政部门应当将城市道路建设的年度计划及时通知有关管线、杆线产权单位。有关单位应当在接到通知之日起三十日内，将与城市道路建设年度计划相关的管线、杆线敷设和改造计划报城市道路管理行政部门，并在城市道路管理行政部门统筹安排下实施。
日数余量 · 「三十日内」
-/
def check_2a502540e6cd_9 := remaining .day 30
theorem rule_2a502540e6cd_9 (used : Nat) :
    (∃ r : Int, check_2a502540e6cd_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2a502540e6cd_9 .day 29, check_2a502540e6cd_9 .day 30, check_2a502540e6cd_9 .day 31, check_2a502540e6cd_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第二十一条　在城市道路范围内禁止下列行为：
（一）烧、砸、轧、刮和污损城市道路；
（二）盗窃、挪动、毁损城市道路附属设施；
（三）从事加工、维修和冲洗车辆等作业；
（四）其他侵占、损坏城市道路的行为。
禁止行为 · 「在城市道路范围内禁止下列行为：」
-/
def check_2a502540e6cd_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2a502540e6cd_21 (x1 x2 x3 x4 : Bool) :
    check_2a502540e6cd_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2a502540e6cd_21, and_assoc]
example : (check_2a502540e6cd_21 false false false false, check_2a502540e6cd_21 false false false true, check_2a502540e6cd_21 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第三十条　政府性投资建设的城市道路以及已移交的非政府性投资建设的城市道路的挖掘修复工作由城市道路管理行政部门负责组织实施。
未移交的非政府性投资建设的城市道路的挖掘修复工作由投资建设单位、产权单位或者其委托的单位负责组织实施。
对按照规定回填的挖掘道路，应当在七日内修复路面。
日数余量 · 「七日内」
-/
def check_2a502540e6cd_30 := remaining .day 7
theorem rule_2a502540e6cd_30 (used : Nat) :
    (∃ r : Int, check_2a502540e6cd_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2a502540e6cd_30 .day 6, check_2a502540e6cd_30 .day 7, check_2a502540e6cd_30 .day 8, check_2a502540e6cd_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第三十八条　违反本条例第二十一条规定，有下列行为之一的，由城市道路管理行政部门责令限期改正，并可按照下列规定予以处罚；造成损失的，应当依法承担赔偿责任：
（一）烧、砸、轧、刮和污损城市道路的，处以五百元以上一千元以下的罚款；
（二）挪动、毁损城市道路附属设施或者占用城市道路从事加工、维修和冲洗车辆等作业的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_2a502540e6cd_38 := inBand 50000 100000
theorem rule_2a502540e6cd_38 (fen : Nat) :
    check_2a502540e6cd_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2a502540e6cd_38 49999, check_2a502540e6cd_38 50000, check_2a502540e6cd_38 100000, check_2a502540e6cd_38 100001) =
    (false, true, true, false) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文
第三十九条　违反本条例第二十二条规定，有下列行为之一的，由城市道路管理行政部门责令限期改正，并可按照下列规定处以二万元以下的罚款；造成损失的，应当依法承担赔偿责任：
（一）擅自占用城市道路或者改变批准的位置、面积、期限和用途占用城市道路的，按照占用面积每平方米处以五十元以上二百元以下的罚款；
（二）擅自挖掘城市道路或者改变批准的位置、面积、期限和用途挖掘城市道路的，按照挖掘面积每平方米处以五百元以上一千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_2a502540e6cd_39 := inBand 5000 20000
theorem rule_2a502540e6cd_39 (fen : Nat) :
    check_2a502540e6cd_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2a502540e6cd_39 4999, check_2a502540e6cd_39 5000, check_2a502540e6cd_39 20000, check_2a502540e6cd_39 20001) =
    (false, true, true, false) := by decide

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文
第十二条　违反本条例第七条、第八条规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令限期改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）未密闭煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料的；
（二）对不能密闭的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的；
（三）堆场装卸物料未采取密闭或者喷淋等方式控制扬尘排放的；
（四）矿山未采取有效措施防治扬尘污染的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b6e44c453ae2_12 := inBand 1000000 10000000
theorem rule_b6e44c453ae2_12 (fen : Nat) :
    check_b6e44c453ae2_12 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b6e44c453ae2_12 999999, check_b6e44c453ae2_12 1000000, check_b6e44c453ae2_12 10000000, check_b6e44c453ae2_12 10000001) =
    (false, true, true, false) := by decide

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文
第十三条　违反本条例第九条规定，有下列行为之一的，由县级以上人民政府住房城乡建设、交通运输、水务等主管部门按照职责责令限期改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）建设施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的；
（二）建筑土方、工程渣土、建筑垃圾未及时清运，或者未采用密闭式防尘网、防尘布遮盖的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b6e44c453ae2_13 := inBand 1000000 10000000
theorem rule_b6e44c453ae2_13 (fen : Nat) :
    check_b6e44c453ae2_13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b6e44c453ae2_13 999999, check_b6e44c453ae2_13 1000000, check_b6e44c453ae2_13 10000000, check_b6e44c453ae2_13 10000001) =
    (false, true, true, false) := by decide

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文
第十四条　违反本条例第九条规定，随意堆放生活垃圾的，由县级以上人民政府住房城乡建设主管部门责令停止违法行为，限期改正，并对单位处五万元以上五十万元以下的罚款；对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_b6e44c453ae2_14 := inBand 5000000 50000000
theorem rule_b6e44c453ae2_14 (fen : Nat) :
    check_b6e44c453ae2_14 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b6e44c453ae2_14 4999999, check_b6e44c453ae2_14 5000000, check_b6e44c453ae2_14 50000000, check_b6e44c453ae2_14 50000001) =
    (false, true, true, false) := by decide

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文
第十七条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_b6e44c453ae2_17 := reached 20260301
theorem rule_b6e44c453ae2_17 (d : Nat) (h : check_b6e44c453ae2_17 d) (later : Nat) (le : d ≤ later) :
    check_b6e44c453ae2_17 later := reached_later h le
example : ¬ check_b6e44c453ae2_17 20260228 ∧ check_b6e44c453ae2_17 20260301 := by
  unfold check_b6e44c453ae2_17 reached
  decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第九条　客运出租汽车经营者应当具备下列条件：
（一）有符合规定要求的客运车辆和相应的资金；
（二）有符合规定要求的经营场所；
（三）有符合规定要求的管理人员和驾驶员；
（四）有与经营方式相配套的经营管理制度；
（五）有独立承担民事责任的能力；
（六）符合其他有关规定的条件。
全部条件 · 「客运出租汽车经营者应当具备下列条件：」
-/
def check_b84f5c8a54a7_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_b84f5c8a54a7_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b84f5c8a54a7_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_b84f5c8a54a7_9, and_assoc]
example : (check_b84f5c8a54a7_9 true true true true true true, check_b84f5c8a54a7_9 true true true true true false, check_b84f5c8a54a7_9 false true true true true true) =
    (true, false, false) := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第十条　从事客运出租汽车经营的，应当取得市道路运输管理机构核发的道路运输经营许可证、道路运输证并办理有关手续后，方可从事客运出租汽车经营活动。
申请从事客运出租汽车经营的，应当按下列规定办理相关事宜：
（一）向道路运输管理机构提出书面申请，道路运输管理机构在受理申请后20日内审查完毕，作出是否许可的决定。道路运输管理机构予以许可的，向申请人颁发道路运输经营许可证，并向申请人投入运输的车辆配发道路运输证；不予许可的应当书面通知申请人并说明理由。
（二）凭道路运输经营许可证办理工商、税务登记。
日数余量 · 「20日内」
-/
def check_b84f5c8a54a7_10 := remaining .day 20
theorem rule_b84f5c8a54a7_10 (used : Nat) :
    (∃ r : Int, check_b84f5c8a54a7_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b84f5c8a54a7_10 .day 19, check_b84f5c8a54a7_10 .day 20, check_b84f5c8a54a7_10 .day 21, check_b84f5c8a54a7_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第二十九条　道路运输管理机构、客运出租汽车经营企业受理投诉后，应在5日内调查处理完毕，并将结果告知投诉人。情况复杂的，可适当延长时间，但最长不得超过7日。
被投诉的客运出租汽车经营者或者驾驶员应当在规定的期限内到道路运输管理机构接受调查。
日数余量 · 「5日内」
-/
def check_b84f5c8a54a7_29 := remaining .day 5
theorem rule_b84f5c8a54a7_29 (used : Nat) :
    (∃ r : Int, check_b84f5c8a54a7_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b84f5c8a54a7_29 .day 4, check_b84f5c8a54a7_29 .day 5, check_b84f5c8a54a7_29 .day 6, check_b84f5c8a54a7_29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第三十五条　违反本条例第十五条规定，客运出租汽车经营者有下列行为之一的，由道路运输管理机构责令改正，并按以下规定处罚：
（一）不符合规定车身颜色的，处以500元的罚款；
（二）未在规定位置标明经营单位名称、收费标准及监督电话以及未按规定安装道路运输管理机构统一标准顶灯的，处以200元的罚款；
（三）未在车内指定位置配备安装经检定合格的计价器和空车显示器以及未按照行业有关规定安装、使用卫星定位和监控等监督服务设备的，处以1000元的罚款；
（四）未保持车身、车厢整洁，未定期消毒，车内座套不符合标准、未按时更换的，处以50元的罚款。
任一情形 · 「违反本条例第十五条规定，客运出租汽车经营者有下列行为之一的，由道路运输管理机构责令改正，并按以下规定处罚：」
-/
def check_b84f5c8a54a7_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b84f5c8a54a7_35 (x1 x2 x3 x4 : Bool) :
    check_b84f5c8a54a7_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b84f5c8a54a7_35, and_assoc]
example : (check_b84f5c8a54a7_35 false false false false, check_b84f5c8a54a7_35 false false false true, check_b84f5c8a54a7_35 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文
第三十九条　违反本条例第二十二条规定，客运出租汽车驾驶员有下列行为之一的，由道路运输管理机构责令改正，并按以下规定处罚：
（一）未随车携带客运出租汽车营运的道路运输证、从业资格证，未按照规定放置服务监督卡的，处以100元的罚款；
（二）未按照合理路线或者乘客要求的路线行驶的，处以200元的罚款；
（三）固定线路营运或者强行并客，无正当理由拒绝载客的，处以2000元的罚款；
（四）计价器出现故障、失准、显示不全时继续营运载客的，处以2000元的罚款；
（五）未按照规定使用计价器，未按计价器显示金额收费的，处以2000元的罚款；
（六）未按照规定在乘降站、宾馆、医院等公共场所指定地点停车候客，按序排队、顺序走车的，离开驾驶座位招揽乘客的，处以100元的罚款。
任一情形 · 「违反本条例第二十二条规定，客运出租汽车驾驶员有下列行为之一的，由道路运输管理机构责令改正，并按以下规定处罚：」
-/
def check_b84f5c8a54a7_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b84f5c8a54a7_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b84f5c8a54a7_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b84f5c8a54a7_39, and_assoc]
example : (check_b84f5c8a54a7_39 false false false false false false, check_b84f5c8a54a7_39 false false false false false true, check_b84f5c8a54a7_39 true false false false false false) =
    (false, true, true) := by decide

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文
第四十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_2adb98857260_42 := reached 20250301
theorem rule_2adb98857260_42 (d : Nat) (h : check_2adb98857260_42 d) (later : Nat) (le : d ≤ later) :
    check_2adb98857260_42 later := reached_later h le
example : ¬ check_2adb98857260_42 20250228 ∧ check_2adb98857260_42 20250301 := by
  unfold check_2adb98857260_42 reached
  decide

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文
第十四条　在技术交易和技术交易服务活动中，禁止下列行为：
（一）侵犯他人知识产权和其他合法的技术权益；
（二）窃取他人技术秘密；
（三）假冒专利技术；
（四）做虚假广告、宣传；
（五）以欺诈、胁迫等手段签订技术合同；
（六）法律法规禁止的其他行为。
禁止行为 · 「在技术交易和技术交易服务活动中，禁止下列行为：」
-/
def check_c890c1d4b3fe_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c890c1d4b3fe_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c890c1d4b3fe_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c890c1d4b3fe_14, and_assoc]
example : (check_c890c1d4b3fe_14 false false false false false false, check_c890c1d4b3fe_14 false false false false false true, check_c890c1d4b3fe_14 true false false false false false) =
    (false, true, true) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文
第十五条　排水设施维修养护责任单位对堵塞的排水设施应当及时疏浚；对丢失、损坏的设施，应立即采取安保措施，并在3日内安装修复，保证其正常安全运行。
日数余量 · 「3日内」
-/
def check_dab99ad0a425_15 := remaining .day 3
theorem rule_dab99ad0a425_15 (used : Nat) :
    (∃ r : Int, check_dab99ad0a425_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_dab99ad0a425_15 .day 2, check_dab99ad0a425_15 .day 3, check_dab99ad0a425_15 .day 4, check_dab99ad0a425_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文
第三十六条　违反本条例第十四条规定，由排水主管部门责令停止违法行为；逾期不停止违法行为或者造成严重后果的，处五万元以上十万元以下罚款，造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_dab99ad0a425_36 := inBand 5000000 10000000
theorem rule_dab99ad0a425_36 (fen : Nat) :
    check_dab99ad0a425_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_dab99ad0a425_36 4999999, check_dab99ad0a425_36 5000000, check_dab99ad0a425_36 10000000, check_dab99ad0a425_36 10000001) =
    (false, true, true, false) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文
第三十七条　违反本条例第二十条规定，排水户未按照排水主管部门调度强行排水的，由排水主管部门责令停止违法行为；逾期不停止违法行为或者造成严重后果的，处十万元以上二十万元以下罚款，造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_dab99ad0a425_37 := inBand 10000000 20000000
theorem rule_dab99ad0a425_37 (fen : Nat) :
    check_dab99ad0a425_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_dab99ad0a425_37 9999999, check_dab99ad0a425_37 10000000, check_dab99ad0a425_37 20000000, check_dab99ad0a425_37 20000001) =
    (false, true, true, false) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文
第三十八条　违反本条例第二十五条规定，由排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_dab99ad0a425_38 := inBand 10000000 20000000
theorem rule_dab99ad0a425_38 (fen : Nat) :
    check_dab99ad0a425_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_dab99ad0a425_38 9999999, check_dab99ad0a425_38 10000000, check_dab99ad0a425_38 20000000, check_dab99ad0a425_38 20000001) =
    (false, true, true, false) := by decide

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文
第二十四条　无条件开放类政务数据资源，政务部门应当按照政务数据资源开放目录，通过开放平台，以可机读标准格式主动向社会开放，可以通过开放平台在线访问、获取。
有条件开放类政务数据资源，公民、法人和其他组织可以向相关政务部门申请数据开放。政务部门应当在收到申请后5个工作日内依法作出答复。不同意开放政务数据资源的，应当说明理由。公民、法人和其他组织要求提供书面答复的，政务部门应当提供。
不予开放和有条件开放的政务数据资源，政务部门应当将不予开放和限制开放的相关依据向社会公开。
工作日数余量 · 「5个工作日内」
-/
def check_8ba5de0378f8_24 := remaining .workday 5
theorem rule_8ba5de0378f8_24 (used : Nat) :
    (∃ r : Int, check_8ba5de0378f8_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8ba5de0378f8_24 .workday 4, check_8ba5de0378f8_24 .workday 5, check_8ba5de0378f8_24 .workday 6, check_8ba5de0378f8_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文
第十四条　学校、幼儿园、托儿所和教育工作者不得有下列行为：
（一）擅自增加收费项目或者提高收费标准；
（二）强迫或者变相强迫未成年人购买商品、教学辅助材料或者捐款捐物；
（三）索取、收受或者变相索取财物；
（四）以罚款手段处罚未成年人；
（五）向义务教育阶段的未成年人本人、父母或者监护人以外的人，公开或者公示未成年人的考试成绩、排名情况；
（六）体罚、变相体罚或者侮辱未成年人人格尊严。
禁止行为 · 「学校、幼儿园、托儿所和教育工作者不得有下列行为：」
-/
def check_010531181eae_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_010531181eae_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_010531181eae_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_010531181eae_14, and_assoc]
example : (check_010531181eae_14 false false false false false false, check_010531181eae_14 false false false false false true, check_010531181eae_14 true false false false false false) =
    (false, true, true) := by decide

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文
第十三条　停车人使用停车泊位时不得有下列行为：
（一）损坏停车设备、设施；
（二）擅自设置固定或者可移动障碍物阻碍机动车停放和通行；
（三）在未取得所有权或者专属使用权的停车泊位上设置地桩、地锁；
（四）随意丢弃垃圾或者其他废弃物；
（五）其他影响停车场（位）正常使用的行为。
禁止行为 · 「停车人使用停车泊位时不得有下列行为：」
-/
def check_6ed75a1ca7b4_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6ed75a1ca7b4_13 (x1 x2 x3 x4 x5 : Bool) :
    check_6ed75a1ca7b4_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6ed75a1ca7b4_13, and_assoc]
example : (check_6ed75a1ca7b4_13 false false false false false, check_6ed75a1ca7b4_13 false false false false true, check_6ed75a1ca7b4_13 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文
第十三条　单位之间发生的林木、林地所有权和使用权争议，由争议所在地县（区）人民政府依法处理；争议所在地跨县（区）行政区划的，由市人民政府依法处理。
个人之间、个人与单位之间发生的林木所有权和林地使用权争议，由争议所在地乡（镇）人民政府依法处理；争议所在地跨乡（镇）行政区划的，由争议所在地县（区）人民政府依法处理；争议所在地跨县（区）行政区划的，由市人民政府依法处理。
当事人对有关人民政府的处理决定不服的，可以自接到处理决定通知之日起三十日内，向人民法院起诉。
权属争议解决前，除因森林防灭火、林业有害生物防治、国家重大基础设施建设等需要外，当事人任何一方不得砍伐有争议的林木或者改变林地现状。
日数余量 · 「自接到处理决定通知之日起三十日内」
-/
def check_6de4a3562e15_13 := remaining .day 30
theorem rule_6de4a3562e15_13 (used : Nat) :
    (∃ r : Int, check_6de4a3562e15_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6de4a3562e15_13 .day 29, check_6de4a3562e15_13 .day 30, check_6de4a3562e15_13 .day 31, check_6de4a3562e15_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文
第二十九条　因扑救森林火灾、防洪抢险、重大林业有害生物灾害紧急处置等紧急情况需要采伐林木的，可以根据有关规定或者应急处置方案先行采伐。组织采伐的单位或者部门应当自紧急情况结束之日起三十日内，将采伐林木的情况报县级以上人民政府林业主管部门备案。
日数余量 · 「自紧急情况结束之日起三十日内」
-/
def check_6de4a3562e15_29 := remaining .day 30
theorem rule_6de4a3562e15_29 (used : Nat) :
    (∃ r : Int, check_6de4a3562e15_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6de4a3562e15_29 .day 29, check_6de4a3562e15_29 .day 30, check_6de4a3562e15_29 .day 31, check_6de4a3562e15_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文
第三十二条　森林经营单位有下列行为之一的，林业主管部门不得核发采伐许可证：
（一）采伐封山育林期、封山育林区内的林木；
（二）上年度采伐后未按照规定完成更新造林任务；
（三）上年度发生重大滥伐案件、森林火灾或者林业有害生物灾害，未采取预防和改进措施；
（四）法律法规和国家规定禁止采伐的其他情形。
任一情形 · 「森林经营单位有下列行为之一的，林业主管部门不得核发采伐许可证：」
-/
def check_6de4a3562e15_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6de4a3562e15_32 (x1 x2 x3 x4 : Bool) :
    check_6de4a3562e15_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6de4a3562e15_32, and_assoc]
example : (check_6de4a3562e15_32 false false false false, check_6de4a3562e15_32 false false false true, check_6de4a3562e15_32 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文
第三十四条　违反本条例第七条规定，按照下列规定处罚：
（一）未经批准擅自在森林防火区内野外用火的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处二百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款；
（二）拒绝接受森林防火检查的，由县级以上人民政府林业主管部门责令改正，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处五千元以上一万元以下罚款；
（三）违反本条例规定，造成森林火灾，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，除按照本条前二项的规定追究法律责任外，县级以上人民政府林业主管部门可以责令责任人补种树木。
罚款区间 · 「二百元以上三千元以下罚款」
-/
def check_6de4a3562e15_34 := inBand 20000 300000
theorem rule_6de4a3562e15_34 (fen : Nat) :
    check_6de4a3562e15_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_6de4a3562e15_34 19999, check_6de4a3562e15_34 20000, check_6de4a3562e15_34 300000, check_6de4a3562e15_34 300001) =
    (false, true, true, false) := by decide

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文
第三十八条　违反本条例第二十三条第二款规定，使用带有危险性森林病虫的林木种子、苗木和其他繁殖材料育苗或者造林、绿化的，责令限期除治、赔偿损失，可以并处一百元以上二千元以下的罚款。造成生态损害的，依法承担生态损害赔偿责任。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上二千元以下的罚款」
-/
def check_6de4a3562e15_38 := inBand 10000 200000
theorem rule_6de4a3562e15_38 (fen : Nat) :
    check_6de4a3562e15_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (check_6de4a3562e15_38 9999, check_6de4a3562e15_38 10000, check_6de4a3562e15_38 200000, check_6de4a3562e15_38 200001) =
    (false, true, true, false) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文
第十四条　在河道管理范围内，禁止下列行为：
（一）修建套堤、阻水渠道、阻水道路；
（二）弃置矿渣、石渣、煤灰、残土、垃圾等；
（三）堆放、倾倒、掩埋、排放污染水体的物体，清洗装贮过油类或者有毒污染物的车辆、容器；
（四）放牧、乱垦滥种；
（五）擅自修建建筑物和构筑物，挖筑鱼塘、蛙塘、蓄水方塘；
（六）堆放柴草垛、木料垛；
（七）使用毒鱼、电鱼、炸鱼等方式捕鱼，在城市河段内捕捞水生物；
（八）其他可能危及河道畅通、防洪安全和生态环境等行为。
禁止行为 · 「在河道管理范围内，禁止下列行为：」
-/
def check_7bc2d5dfc859_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7bc2d5dfc859_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7bc2d5dfc859_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7bc2d5dfc859_14, and_assoc]
example : (check_7bc2d5dfc859_14 false false false false false false false false, check_7bc2d5dfc859_14 false false false false false false false true, check_7bc2d5dfc859_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文
第十六条　涉河建设项目修建临时工程设施形成阻水障碍或者破堤施工的，建设单位应当在开工前向水行政主管部门缴纳河道恢复保证金，待恢复河道原貌并经水行政主管部门验收后15日内予以返还。
河道恢复保证金实行专户储存，不得挪用。
日数余量 · 「15日内」
-/
def check_7bc2d5dfc859_16 := remaining .day 15
theorem rule_7bc2d5dfc859_16 (used : Nat) :
    (∃ r : Int, check_7bc2d5dfc859_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7bc2d5dfc859_16 .day 14, check_7bc2d5dfc859_16 .day 15, check_7bc2d5dfc859_16 .day 16, check_7bc2d5dfc859_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文
第二十六条　违反本条例第十三条规定，有下列行为之一的，没收违法所得，责令停止违法行为，恢复原状或者采取其他补救措施，既不恢复原状也不采取其他补救措施的，水行政主管部门依法组织恢复原状或者采取其他补救措施，所需费用由违法者承担，并可以按照下列规定处以罚款：
（一）挖采沙石、取土、淘金对河道造成不利影响的，属经营性的，处1万元以上2万元以下罚款；属非经营性的，处5000元以下罚款；
（二）爆破、钻探、打井的，处2万元以下罚款；
（三）搭建临时建筑物的，处1万元以下罚款；
（四）存放物资、设备的，处5000元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_7bc2d5dfc859_26 := inBand 1000000 2000000
theorem rule_7bc2d5dfc859_26 (fen : Nat) :
    check_7bc2d5dfc859_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_7bc2d5dfc859_26 999999, check_7bc2d5dfc859_26 1000000, check_7bc2d5dfc859_26 2000000, check_7bc2d5dfc859_26 2000001) =
    (false, true, true, false) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文
第二十七条　违反本条例第十四条规定的，责令停止违法行为，限期清除障碍，逾期不清除的，水行政主管部门依法组织清除，所需费用由违法者承担。有下列行为之一的，并可按照下列规定处以罚款：
（一）修建套堤、阻水渠道、阻水道路的，处1万元以上3万元以下罚款；
（二）弃置矿渣、石渣、煤灰、残土、垃圾等的，处5万元以下罚款；
（三）放牧、乱垦滥种的，处以1000元以上5000元以下罚款；
（四）擅自修建建筑物和构筑物，挖筑鱼塘、蛙塘、蓄水方塘的，处1万元以上2万元以下罚款；
（五）堆放柴草垛、木料垛的，处500元以上3000元以下罚款。
任一情形 · 「有下列行为之一的，并可按照下列规定处以罚款：」
-/
def check_7bc2d5dfc859_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7bc2d5dfc859_27 (x1 x2 x3 x4 x5 : Bool) :
    check_7bc2d5dfc859_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7bc2d5dfc859_27, and_assoc]
example : (check_7bc2d5dfc859_27 false false false false false, check_7bc2d5dfc859_27 false false false false true, check_7bc2d5dfc859_27 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文
第二十九条　违反本条例第十五条规定的，责令停止违法行为，限期补办审批手续。工程设施影响防洪的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由工程产权单位承担；对河道和堤防等工程设施造成危害和损失的，责令限期采取其他补救措施和赔偿经济损失，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_7bc2d5dfc859_29 := inBand 1000000 5000000
theorem rule_7bc2d5dfc859_29 (fen : Nat) :
    check_7bc2d5dfc859_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7bc2d5dfc859_29 999999, check_7bc2d5dfc859_29 1000000, check_7bc2d5dfc859_29 5000000, check_7bc2d5dfc859_29 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870
原文
第六条　烟花爆竹零售网点应当符合下列条件：
（一）符合本市烟花爆竹零售网点的布设条件；
（二）有健全的销售管理制度，主要包括：销售人员岗位责任制、购销管理制度、保管制度等；
（三）以零售地点为中心，半径一百米内，无加油站以及其他易燃易爆、有毒、有害等危险物品生产、储存设施和幼儿园、学校、敬老院、医疗机构、商场、集贸市场、影剧院、歌舞厅、国家机关等人员密集场所；
（四）每个摊点摆放烟花爆竹产品总量不得超过一百箱，每箱最大重量不得超过三十公斤；
（五）有可靠的通讯设施；
（六）配备符合规定的消防设备和器材；
（七）零售符合安全燃放要求的烟花爆竹；
（八）零售场所应当配备一名以上经培训考核合格的安全管理人员；
（九）法律、法规规定的其他条件。
全部条件 · 「烟花爆竹零售网点应当符合下列条件：」
-/
def check_228142670d22_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8 && x9
theorem rule_228142670d22_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_228142670d22_6 x1 x2 x3 x4 x5 x6 x7 x8 x9 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true ∧ x9 = true := by
  simp [check_228142670d22_6, and_assoc]
example : (check_228142670d22_6 true true true true true true true true true, check_228142670d22_6 true true true true true true true true false, check_228142670d22_6 false true true true true true true true true) =
    (true, false, false) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第十三条　首次业主大会会议筹备组由业主代表、建设单位代表、街道办事处或者乡镇人民政府代表、居（村）民委员会代表组成。
筹备组成员人数应为7人以上15人以下单数，其中业主代表由街道办事处或者乡镇人民政府征求业主意见后确定，业主代表人数不低于筹备组总人数的一半，筹备组组长由街道办事处代表或者乡镇人民政府代表担任。
筹备组应当自成立之日起7日内，将其成员名单和工作职责在物业管理区域内显著位置进行不少于7日的公告。20%以上业主对筹备组成员有异议的，由街道办事处或者乡镇人民政府协调更换。
日数余量 · 「自成立之日起7日内」
-/
def check_59f22f234ef8_13 := remaining .day 7
theorem rule_59f22f234ef8_13 (used : Nat) :
    (∃ r : Int, check_59f22f234ef8_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_59f22f234ef8_13 .day 6, check_59f22f234ef8_13 .day 7, check_59f22f234ef8_13 .day 8, check_59f22f234ef8_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第十四条　首次业主大会会议筹备组应当自组成之日起60日内，在街道办事处、乡镇人民政府的指导下召开首次业主大会会议，表决通过业主大会议事规则和管理规约，选举产生业主委员会。
日数余量 · 「自组成之日起60日内」
-/
def check_59f22f234ef8_14 := remaining .day 60
theorem rule_59f22f234ef8_14 (used : Nat) :
    (∃ r : Int, check_59f22f234ef8_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_59f22f234ef8_14 .day 59, check_59f22f234ef8_14 .day 60, check_59f22f234ef8_14 .day 61, check_59f22f234ef8_14 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第十七条　业主大会会议包括定期会议和临时会议。业主大会定期会议由业主委员会按照业主大会议事规则的规定组织召开。
有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）业主委员会半数以上委员或者20%以上业主提议的；
（二）需要提前解除物业服务合同或者重新选聘物业服务人的；
（三）发生重大事故或者紧急事件需要及时处理的；
（四）管理规约、业主大会议事规则规定的其他情形。
任一情形 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_59f22f234ef8_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_59f22f234ef8_17 (x1 x2 x3 x4 : Bool) :
    check_59f22f234ef8_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_59f22f234ef8_17, and_assoc]
example : (check_59f22f234ef8_17 false false false false, check_59f22f234ef8_17 false false false true, check_59f22f234ef8_17 true false false false) =
    (false, true, true) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第十九条　业主委员会应当自选举产生之日起30日内，持下列文件向县（区）物业管理主管部门和街道办事处、乡镇人民政府办理备案手续：
（一）业主大会成立和业主委员会选举的情况；
（二）管理规约；
（三）业主大会议事规则；
（四）业主委员会主任、副主任及其他成员名单；
（五）业主大会决定的其他重大事项。
居（村）民委员会代行业主委员会职责的，也应当办理备案手续。
业主委员会可以依法刻制和使用印章。
日数余量 · 「自选举产生之日起30日内」
-/
def check_59f22f234ef8_19 := remaining .day 30
theorem rule_59f22f234ef8_19 (used : Nat) :
    (∃ r : Int, check_59f22f234ef8_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_59f22f234ef8_19 .day 29, check_59f22f234ef8_19 .day 30, check_59f22f234ef8_19 .day 31, check_59f22f234ef8_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第三十一条　物业服务人应当自物业交接后30日内，将查验文件向县（区）物业管理主管部门备案，并在备案后15日内将备案情况在物业管理区域内显著位置进行公告。
日数余量 · 「30日内」
-/
def check_59f22f234ef8_31 := remaining .day 30
theorem rule_59f22f234ef8_31 (used : Nat) :
    (∃ r : Int, check_59f22f234ef8_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_59f22f234ef8_31 .day 29, check_59f22f234ef8_31 .day 30, check_59f22f234ef8_31 .day 31, check_59f22f234ef8_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第三十五条　物业服务人应当与业主委员会签订书面物业服务合同。物业服务人公开作出的服务承诺及制定的服务细则是物业服务合同的组成部分。
物业服务合同签订后，业主委员会应当向业主公示或者印发给业主，物业服务人应当向业主提供物业服务手册。物业服务合同应当使用省有关行政管理部门制定的物业服务合同示范文本，并于签订之日起15日内报区、县物业主管部门备案。
日数余量 · 「15日内」
-/
def check_59f22f234ef8_35 := remaining .day 15
theorem rule_59f22f234ef8_35 (used : Nat) :
    (∃ r : Int, check_59f22f234ef8_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_59f22f234ef8_35 .day 14, check_59f22f234ef8_35 .day 15, check_59f22f234ef8_35 .day 16, check_59f22f234ef8_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文
第六十七条　违反本条例第二十八条规定，未经业主大会同意改变物业管理区域内会馆（所）原有规划用途的，由县（区）物业管理主管部门责令限期改正，给予警告，并对个人处1000元以上1万元以下的罚款；对单位处5万元以上20万元以下的罚款；所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_59f22f234ef8_67 := inBand 100000 1000000
theorem rule_59f22f234ef8_67 (fen : Nat) :
    check_59f22f234ef8_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_59f22f234ef8_67 99999, check_59f22f234ef8_67 100000, check_59f22f234ef8_67 1000000, check_59f22f234ef8_67 1000001) =
    (false, true, true, false) := by decide

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文
第四十一条　违反本条例第二十条规定随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由住房和城乡建设部门责令改正，个人处一百元以上五百元以下罚款；单位处五万元以上五十万元以下罚款，有违法所得的依法予以没收。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_5bd3e7a2b4f3_41 := inBand 10000 50000
theorem rule_5bd3e7a2b4f3_41 (fen : Nat) :
    check_5bd3e7a2b4f3_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5bd3e7a2b4f3_41 9999, check_5bd3e7a2b4f3_41 10000, check_5bd3e7a2b4f3_41 50000, check_5bd3e7a2b4f3_41 50001) =
    (false, true, true, false) := by decide

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文
第四十三条　违反本条例第二十四条第（五）项、第（八）项规定的，由住房和城乡建设部门责令改正，个人处一百元以上五百元以下罚款；单位处五万元以上五十万元以下的罚款，有违法所得的依法予以没收。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_5bd3e7a2b4f3_43 := inBand 10000 50000
theorem rule_5bd3e7a2b4f3_43 (fen : Nat) :
    check_5bd3e7a2b4f3_43 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5bd3e7a2b4f3_43 9999, check_5bd3e7a2b4f3_43 10000, check_5bd3e7a2b4f3_43 50000, check_5bd3e7a2b4f3_43 50001) =
    (false, true, true, false) := by decide

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文
第二十条　违反本条例第九条规定，未取得采矿许可证，擅自进行矿产资源开采的，由市、县国土资源行政主管部门依法给予处罚；造成地质环境破坏的，由市、县国土资源行政主管部门责令其限期治理，逾期不治理或者治理达不到要求的，由市、县国土资源行政主管部门组织治理，费用由责任人承担，可以并处5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_c77d50ab62f6_20 := inBand 5000000 10000000
theorem rule_c77d50ab62f6_20 (fen : Nat) :
    check_c77d50ab62f6_20 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c77d50ab62f6_20 4999999, check_c77d50ab62f6_20 5000000, check_c77d50ab62f6_20 10000000, check_c77d50ab62f6_20 10000001) =
    (false, true, true, false) := by decide

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文
第二十一条　违反本条例第十三条规定，探矿权人在勘查作业后，未及时清理现场，对遗留的探槽、井孔、坑巷或者形成的危岩、危坡等，未采取治理措施，消除安全隐患，造成地质环境破坏的，由市、县国土资源行政主管部门责令限期治理；逾期不治理或者治理达不到要求的，由市、县国土资源行政主管部门组织治理，费用由探矿权人承担，可以并处5000元以上5万元以下的罚款；情节严重的，建议原发证机关依法吊销勘查许可证。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def check_c77d50ab62f6_21 := inBand 500000 5000000
theorem rule_c77d50ab62f6_21 (fen : Nat) :
    check_c77d50ab62f6_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c77d50ab62f6_21 499999, check_c77d50ab62f6_21 500000, check_c77d50ab62f6_21 5000000, check_c77d50ab62f6_21 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文
第十八条　禁止下列歪曲、丑化、亵渎、否定红色精神资源的行为：
（一）故意破坏红色精神资源完整性；
（二）在公共场所、互联网或者利用广播电视、电影、出版物等，发表对红色精神资源侮辱、诽谤言论；
（三）以戏谑、娱乐等为目的对红色精神资源作品进行改编；
（四）篡改、戏说讲解内容；
（五）其他歪曲、丑化、亵渎、否定红色精神资源的行为。
禁止行为 · 「禁止下列歪曲、丑化、亵渎、否定红色精神资源的行为：」
-/
def check_b828ce1a951d_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b828ce1a951d_18 (x1 x2 x3 x4 x5 : Bool) :
    check_b828ce1a951d_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b828ce1a951d_18, and_assoc]
example : (check_b828ce1a951d_18 false false false false false, check_b828ce1a951d_18 false false false false true, check_b828ce1a951d_18 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文
第三十七条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_b828ce1a951d_37 := reached 20240301
theorem rule_b828ce1a951d_37 (d : Nat) (h : check_b828ce1a951d_37 d) (later : Nat) (le : d ≤ later) :
    check_b828ce1a951d_37 later := reached_later h le
example : ¬ check_b828ce1a951d_37 20240229 ∧ check_b828ce1a951d_37 20240301 := by
  unfold check_b828ce1a951d_37 reached
  decide

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文
第十九条　用人单位未按照规定组织从事有职业危害作业的职工进行职业健康检查，或者未将检查结果书面告知职工的，由卫生行政部门责令限期改正，给予警告，可以并处5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_429bfc4bafa0_19 := inBand 5000000 10000000
theorem rule_429bfc4bafa0_19 (fen : Nat) :
    check_429bfc4bafa0_19 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_429bfc4bafa0_19 4999999, check_429bfc4bafa0_19 5000000, check_429bfc4bafa0_19 10000000, check_429bfc4bafa0_19 10000001) =
    (false, true, true, false) := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第十六条　收缴的非税收入有下列情形之一的，应当退付：
（一）违法收缴的；
（二）误缴、多缴的；
（三）待结算收入符合有关规定需要退付的；
（四）因征收依据调整需要退付的；
（五）其他符合规定需要退付的。
任一情形 · 「收缴的非税收入有下列情形之一的，应当退付：」
-/
def check_4b58b5f2d0f0_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4b58b5f2d0f0_16 (x1 x2 x3 x4 x5 : Bool) :
    check_4b58b5f2d0f0_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4b58b5f2d0f0_16, and_assoc]
example : (check_4b58b5f2d0f0_16 false false false false false, check_4b58b5f2d0f0_16 false false false false true, check_4b58b5f2d0f0_16 true false false false false) =
    (false, true, true) := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第二十七条　任何单位和个人有权监督和举报非税收入管理工作中的违法行为。
执收单位应当向社会公布本单位及其主管部门和本级财政、监察、审计、物价等部门的举报电话和电子邮箱。
财政、监察、审计、物价等部门应当按照各自职责受理、调查、处理有关举报或者投诉，将处理结果及时反馈举报人、投诉人，并为举报人、投诉人保密。受理举报或者投诉的部门认为举报或者投诉事项不属于本部门职责范围的，应当在5个工作日内移交有权处理的部门。
工作日数余量 · 「5个工作日内」
-/
def check_4b58b5f2d0f0_27 := remaining .workday 5
theorem rule_4b58b5f2d0f0_27 (used : Nat) :
    (∃ r : Int, check_4b58b5f2d0f0_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4b58b5f2d0f0_27 .workday 4, check_4b58b5f2d0f0_27 .workday 5, check_4b58b5f2d0f0_27 .workday 6, check_4b58b5f2d0f0_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第二十八条　违反本条例第十四条第二款规定，缴款义务人未按照规定的时间、方式和标准缴纳非税收入的，不缴或者少缴非税收入行为之一的，由非税收入管理机构责令限期改正，调整有关会计账目，收缴应当上缴的非税收入，给予警告，没收违法所得，并处不缴或者少缴非税收入10％以上30％以下的罚款；对直接负责的主管人员和其他直接责任人员处3000元以上5万元以下的罚款。
罚款区间 · 「3000元以上5万元以下的罚款」
-/
def check_4b58b5f2d0f0_28 := inBand 300000 5000000
theorem rule_4b58b5f2d0f0_28 (fen : Nat) :
    check_4b58b5f2d0f0_28 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_4b58b5f2d0f0_28 299999, check_4b58b5f2d0f0_28 300000, check_4b58b5f2d0f0_28 5000000, check_4b58b5f2d0f0_28 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第二十九条　违反本条例第十八条第二款规定，未在规定期限内上交罚没物品的，由非税收入管理机构责令限期改正；逾期未改的，没收违法所得，对直接负责的主管人员和其他直接责任人员处3000元以上5万元以下的罚款。
罚款区间 · 「3000元以上5万元以下的罚款」
-/
def check_4b58b5f2d0f0_29 := inBand 300000 5000000
theorem rule_4b58b5f2d0f0_29 (fen : Nat) :
    check_4b58b5f2d0f0_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_4b58b5f2d0f0_29 299999, check_4b58b5f2d0f0_29 300000, check_4b58b5f2d0f0_29 5000000, check_4b58b5f2d0f0_29 5000001) =
    (false, true, true, false) := by decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文
第三十条　违反本条例第二十三条规定，有违反票据管理规定行为之一的，由非税收入管理机构销毁非法印制的票据，没收违法所得和作案工具。对单位处以5000元以上10万元以下的罚款；对直接负责的主管人员和其他直接责任人员处以3000元以上5万元以下的罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上10万元以下的罚款」
-/
def check_4b58b5f2d0f0_30 := inBand 500000 10000000
theorem rule_4b58b5f2d0f0_30 (fen : Nat) :
    check_4b58b5f2d0f0_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (check_4b58b5f2d0f0_30 499999, check_4b58b5f2d0f0_30 500000, check_4b58b5f2d0f0_30 10000000, check_4b58b5f2d0f0_30 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
