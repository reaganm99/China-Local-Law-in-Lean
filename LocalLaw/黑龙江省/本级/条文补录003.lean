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

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第四十二条　违反本条例规定，未采取处理措施，在气井测试时放喷有毒有害气体或者运送油气、化学药剂车辆泄漏、撒落或者随意排放的，由环保部门责令停止违法行为，并处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_e1b3c5ba3ab0_42 := inBand 2000000 5000000
theorem rule_e1b3c5ba3ab0_42 (fen : Nat) :
    check_e1b3c5ba3ab0_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_e1b3c5ba3ab0_42 1999999, check_e1b3c5ba3ab0_42 2000000, check_e1b3c5ba3ab0_42 5000000, check_e1b3c5ba3ab0_42 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第四十三条　违反本条例第二十六条规定，未采取应急措施控制污染或者污油污物未在规定时间内予以清除的，由环保部门责令立即采取措施或者限期改正；既未采取措施又未改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e1b3c5ba3ab0_43 := inBand 500000 2000000
theorem rule_e1b3c5ba3ab0_43 (fen : Nat) :
    check_e1b3c5ba3ab0_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e1b3c5ba3ab0_43 499999, check_e1b3c5ba3ab0_43 500000, check_e1b3c5ba3ab0_43 2000000, check_e1b3c5ba3ab0_43 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第四十四条　违反本条例第二十八条规定，由县级以上人民政府组织公安、工商、质量技术监督、环保等有关部门依法予以取缔；公安机关没收原料、非法炼油产品和生产、运输、储存设备以及非法所得，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e1b3c5ba3ab0_44 := inBand 1000000 5000000
theorem rule_e1b3c5ba3ab0_44 (fen : Nat) :
    check_e1b3c5ba3ab0_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e1b3c5ba3ab0_44 999999, check_e1b3c5ba3ab0_44 1000000, check_e1b3c5ba3ab0_44 5000000, check_e1b3c5ba3ab0_44 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文
第四十五条　环保部门等国家工作人员有下列行为之一，但尚未构成犯罪的，由其所在单位或者上级主管部门给予行政处分：
（一）违反规定审批环境影响报告书（表），不按规定发放污染物排放许可证、临时污染物排放许可证的；
（二）对违法行为未依法查处或者查处不力的；
（三）在执法行动中通风报信或者放任、包庇、纵容违法行为的；
（四）妨碍、干扰和阻挠生态恢复工作的。
任一情形 · 「环保部门等国家工作人员有下列行为之一，但尚未构成犯罪的，由其所在单位或者上级主管部门给予行政处分：」
-/
def check_e1b3c5ba3ab0_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e1b3c5ba3ab0_45 (x1 x2 x3 x4 : Bool) :
    check_e1b3c5ba3ab0_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e1b3c5ba3ab0_45, and_assoc]
example : (check_e1b3c5ba3ab0_45 false false false false, check_e1b3c5ba3ab0_45 false false false true, check_e1b3c5ba3ab0_45 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第十六条　原油及其相关产品的生产、经营、存储应当依照国家有关规定进行。
禁止非法净化、炼制、加工原油，非法收购、储存、销售原油及非法炼油产品，为非法净化、炼制、加工原油提供相关设备、土地、场所。违反规定的，由县级以上人民政府公安部门处一万元以上五万元以下罚款，收缴被盗原油，没收非法炼油产品以及违法所得，销毁有关设备。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_99e94f673fd2_16 := inBand 1000000 5000000
theorem rule_99e94f673fd2_16 (fen : Nat) :
    check_99e94f673fd2_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_99e94f673fd2_16 999999, check_99e94f673fd2_16 1000000, check_99e94f673fd2_16 5000000, check_99e94f673fd2_16 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第十七条　托运人托运原油及其相关产品，应当向承运人出具与运输原油及其相关产品相符的发票。
运输单位和个人不得承运无售货单位发票或者与发票不符的原油及其相关产品，发现有托运非法原油及其相关产品嫌疑的，应当及时向当地公安部门报告。
承运或者托运非法原油及其相关产品的，由县级以上人民政府公安部门没收违法所得和非法财物，对托运人处涉案财物价值一倍以上三倍以下罚款，对承运人处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_99e94f673fd2_17 := inBand 500000 3000000
theorem rule_99e94f673fd2_17 (fen : Nat) :
    check_99e94f673fd2_17 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_99e94f673fd2_17 499999, check_99e94f673fd2_17 500000, check_99e94f673fd2_17 3000000, check_99e94f673fd2_17 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第十八条　禁止任何单位和个人从事下列行为：
（一）破坏性操作、拆卸、移动、损毁油气企业的生产设施；
（二）破坏性拆卸、移动、损毁油气企业设置的各种标志；
（三）阻碍油气企业的工作人员和车辆、施工机械等出入生产作业现场，扰乱企业生产经营秩序。
违反第一款第一项规定的，由县级以上人民政府公安部门责令改正，处五百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款。
违反第一款第二项规定的，由县级以上人民政府公安部门责令改正，处二百元以上五百元以下罚款；情节严重的，处五百元以上一千元以下罚款。
违反第一款第三项规定，尚未构成犯罪的，由公安部门依据《中华人民共和国治安管理处罚法》予以处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_99e94f673fd2_18 := inBand 100000 1000000
theorem rule_99e94f673fd2_18 (fen : Nat) :
    check_99e94f673fd2_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_99e94f673fd2_18 99999, check_99e94f673fd2_18 100000, check_99e94f673fd2_18 1000000, check_99e94f673fd2_18 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第十九条　在油气田生产设施的安全保护范围内，禁止从事下列行为：
（一）进行爆破作业；
（二）烧窑、烧荒、焚烧易燃易爆物品、燃放烟花爆竹、排放腐蚀性物质；
（三）取土、采石、挖塘、修渠、修建养殖水场，堆放大宗物资，建房、建温室、建家畜棚圈等建筑物、构筑物或者种植深根植物。
油气田生产设施的安全保护范围由县级以上人民政府按照国家和省的有关规定确定并公布。
对被确定在安全保护范围内的建筑物、构筑物需要拆除的，应当按照国家有关规定予以补偿。
违反第一款第一项规定的，由县级以上人民政府公安部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
违反第一款第二项、第三项规定的，由县级以上人民政府公安部门责令改正，对个人处一千元以下罚款，对单位处三万元以下罚款；情节严重的，对个人处一千元以上二千元以下罚款，对单位处三万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_99e94f673fd2_19 := inBand 1000000 5000000
theorem rule_99e94f673fd2_19 (fen : Nat) :
    check_99e94f673fd2_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_99e94f673fd2_19 999999, check_99e94f673fd2_19 1000000, check_99e94f673fd2_19 5000000, check_99e94f673fd2_19 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第二十条　收购废旧油气生产专用器材的单位应当向所在地县级人民政府公安部门备案，按照要求登记相关情况，并建立收购台账。收购台账保存期不得少于一年。
禁止收购公安部门通报寻查的赃物或者有赃物嫌疑的物品，发现上述物品时，应当向公安部门报告。
出售收购的废旧油气生产专用器材的，应当出示原出售单位的证明。
违反第一款规定的，由县级以上人民政府公安部门责令限期改正，处二千元以上五千元以下罚款。
违反第二款规定，由公安部门依据《中华人民共和国治安管理处罚法》予以处罚。
违反第三款规定，由县级以上人民政府公安部门没收违法所得和非法财物，处五百元以上一千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_99e94f673fd2_20 := inBand 200000 500000
theorem rule_99e94f673fd2_20 (fen : Nat) :
    check_99e94f673fd2_20 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_99e94f673fd2_20 199999, check_99e94f673fd2_20 200000, check_99e94f673fd2_20 500000, check_99e94f673fd2_20 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文
第二十二条　国家机关工作人员有下列行为之一的，由有关机关依法给予行政处分，涉嫌犯罪的，依法追究刑事责任：
（一）违法审批原油净化、炼制、加工厂（点），占压建筑以及其他本条例规定的禁止行为的；
（二）参与、包庇、纵容油气田治安违法犯罪行为的；
（三）泄露举报人情况的；
（四）向从事油气田治安违法犯罪行为的当事人通风报信，帮助其逃避查处的；
（五）阻挠、干预有关部门依法对油气田治安违法犯罪的行为进行查处的；
（六）不依法履行职责，玩忽职守、滥用职权、徇私舞弊、索贿受贿的。
任一情形 · 「国家机关工作人员有下列行为之一的，由有关机关依法给予行政处分，涉嫌犯罪的，依法追究刑事责任：」
-/
def check_99e94f673fd2_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_99e94f673fd2_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_99e94f673fd2_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_99e94f673fd2_22, and_assoc]
example : (check_99e94f673fd2_22 false false false false false false, check_99e94f673fd2_22 false false false false false true, check_99e94f673fd2_22 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文
第二十六条　在采矿许可证有效期内，有下列情形之一的，采矿权人应当向原发证机关申请办理变更登记：
（一）变更矿区范围的；
（二）变更开采矿种的；
（三）变更开采方式的；
（四）变更矿山企业名称的；
（五）经依法批准转让采矿权的。
任一情形 · 「在采矿许可证有效期内，有下列情形之一的，采矿权人应当向原发证机关申请办理变更登记：」
-/
def check_0ec45ceee83f_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0ec45ceee83f_26 (x1 x2 x3 x4 x5 : Bool) :
    check_0ec45ceee83f_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0ec45ceee83f_26, and_assoc]
example : (check_0ec45ceee83f_26 false false false false false, check_0ec45ceee83f_26 false false false false true, check_0ec45ceee83f_26 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文
第二十一条　公共信用信息提供单位应当按照公共信用信息目录规定的时限，将公共信用信息目录所列信息和相应生效法律文书按照下列规定推送至信用平台或者相应填报系统：
（一）县级和乡（镇）级公共信用信息提供单位向上一级单位推送；
（二）省级和市级公共信用信息提供单位向本级信用平台推送，统一归集本行业公共信用信息的，由省级单位向省信用平台推送；
（三）行政许可、行政处罚、行政强制、行政确认、行政征收、行政给付、行政裁决、行政补偿、行政奖励和行政监督检查等行政管理信息，通过本省信息公示系统推送；
（四）因违反诚信原则被追究刑事责任，以及失信被执行人、虚假诉讼失信人信息，由省高级人民法院统一向省信用平台推送。
市级公共信用工作机构应当自公共信用信息归集之日起三个工作日内将信息推送至省信用平台。
鼓励信用主体向信用平台和非公共信用信息采集单位提供非公共信用信息，并授权进行整合、共享、开放和应用。
社会信用信息提供单位和个人应当对信息的合法性、真实性、准确性和完整性负责。
工作日数余量 · 「自公共信用信息归集之日起三个工作日内」
-/
def check_2d20dc786b57_21 := remaining .workday 3
theorem rule_2d20dc786b57_21 (used : Nat) :
    (∃ r : Int, check_2d20dc786b57_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_2d20dc786b57_21 .workday 2, check_2d20dc786b57_21 .workday 3, check_2d20dc786b57_21 .workday 4, check_2d20dc786b57_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文
第三十五条　信用主体有权知晓与其相关的社会信用信息的采集、归集、共享、开放、应用情况，以及其信用报告载明的信息来源和变动等情况。
被列入严重失信主体名单的信用主体，享有陈述权和申辩权。信用主体有异议的，认定单位应当对事实、理由和证据进行复核，并自收到异议申请之日起三个工作日内作出处理决定。决定采纳的，认定单位应当将其移出严重失信主体名单，有关部门应当终止实施失信惩戒措施；决定不予采纳的，认定单位应当说明理由。
工作日数余量 · 「自收到异议申请之日起三个工作日内」
-/
def check_2d20dc786b57_35 := remaining .workday 3
theorem rule_2d20dc786b57_35 (used : Nat) :
    (∃ r : Int, check_2d20dc786b57_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_2d20dc786b57_35 .workday 2, check_2d20dc786b57_35 .workday 3, check_2d20dc786b57_35 .workday 4, check_2d20dc786b57_35 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文
第三十六条　公共信用信息提供单位、公共信用工作机构、非公共信用信息采集单位处理信用信息，应当符合法律、法规的规定以及与信用主体的约定，不得有下列行为：
（一）未经授权、强制授权和一次授权终身采集、使用自然人社会信用信息；
（二）非法获取、共享、开放、传播和利用社会信用信息；
（三）泄露、篡改、毁损、窃取、出售、虚构和违规删除社会信用信息；
（四）出具虚假信用评价报告；
（五）法律、法规禁止的其他行为。
禁止行为 · 「公共信用信息提供单位、公共信用工作机构、非公共信用信息采集单位处理信用信息，应当符合法律、法规的规定以及与信用主体的约定，不得有下列行为：」
-/
def check_2d20dc786b57_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2d20dc786b57_36 (x1 x2 x3 x4 x5 : Bool) :
    check_2d20dc786b57_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2d20dc786b57_36, and_assoc]
example : (check_2d20dc786b57_36 false false false false false, check_2d20dc786b57_36 false false false false true, check_2d20dc786b57_36 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文
第三十八条　公共信用信息提供单位发现公共信用信息错误、失效或者发生变更的，应当自发现之日起三个工作日内进行更正，并向信用平台推送更正后的信息。
非公共信用信息采集单位发现非公共信用信息错误、失效或者发生变更的，应当自发现之日起三个工作日内依法依约更正。
认定失信行为的依据被撤销、确认违法、确认无效或者变更的，公共信用信息提供单位应当自依据被改变之日起两个工作日内向公共信用工作机构提出更新信息，公共信用工作机构应当在一个工作日内撤销或者变更该信息。
工作日数余量 · 「自依据被改变之日起两个工作日内」
-/
def check_2d20dc786b57_38 := remaining .workday 2
theorem rule_2d20dc786b57_38 (used : Nat) :
    (∃ r : Int, check_2d20dc786b57_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_2d20dc786b57_38 .workday 1, check_2d20dc786b57_38 .workday 2, check_2d20dc786b57_38 .workday 3, check_2d20dc786b57_38 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文
第三十九条　信用主体认为其社会信用信息内容存在错误、遗漏、超期公示或者侵犯其商业秘密、个人隐私、个人信息等合法权益的，有权向公共信用信息提供单位、公共信用工作机构或者非公共信用信息采集单位书面提出异议申请，并说明理由。
属于本单位处理范围的，应当自收到异议申请之日起一个工作日内作出异议标注，并在三个工作日内作出处理决定；不属于本单位处理范围的，应当告知信用主体有权处理的单位。需要其他单位协助核查的，应当在七个工作日内作出处理决定，协助单位应当自收到核查通知之日起两个工作日内反馈核查结果。检验、检测、检疫、鉴定和专家评审所需时间不计入异议处理时间。
经核查确认异议申请理由成立的，应当及时更正，并告知异议申请人；已共享到其他系统、网站的信用信息，有关单位应当自收到更正信息之日起三个工作日内进行处理。异议申请理由不成立、决定不予更正的，应当说明理由。
工作日数余量 · 「自收到异议申请之日起一个工作日内」
-/
def check_2d20dc786b57_39 := remaining .workday 1
theorem rule_2d20dc786b57_39 (used : Nat) :
    (∃ r : Int, check_2d20dc786b57_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_2d20dc786b57_39 .workday 0, check_2d20dc786b57_39 .workday 1, check_2d20dc786b57_39 .workday 2, check_2d20dc786b57_39 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文
第五十二条　违反本条例规定，非公共信用信息采集单位及其工作人员有下列行为之一的，由市级、县级行业行政主管部门责令限期改正，对单位并处五万元以上十万元以下罚款，情节严重的，处十万元以上二十万元以下罚款；对负有直接责任的工作人员处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；有违法所得的，没收违法所得：
（一）未经授权、强制授权或者一次授权终身采集、使用自然人社会信用信息的；
（二）非法获取、共享、开放、传播或者利用社会信用信息的；
（三）泄露、篡改、毁损、窃取、出售、虚构或者违规删除社会信用信息的；
（四）出具虚假信用评价报告的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2d20dc786b57_52 := inBand 5000000 10000000
theorem rule_2d20dc786b57_52 (fen : Nat) :
    check_2d20dc786b57_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2d20dc786b57_52 4999999, check_2d20dc786b57_52 5000000, check_2d20dc786b57_52 10000000, check_2d20dc786b57_52 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文
第六十五条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_982cf178c284_65 := reached 20180101
theorem rule_982cf178c284_65 (d : Nat) (h : check_982cf178c284_65 d) (later : Nat) (le : d ≤ later) :
    check_982cf178c284_65 later := reached_later h le
example : ¬ check_982cf178c284_65 20171231 ∧ check_982cf178c284_65 20180101 := by
  unfold check_982cf178c284_65 reached
  decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第四十三条　违反本条例第十九条第二款规定，发现寄递疑似毒品或者非法寄递精神药品、麻醉药品、易制毒化学品未报告的，由公安机关责令整改，给予警告，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f2c9fc2b78f2_43 := inBand 500000 1000000
theorem rule_f2c9fc2b78f2_43 (fen : Nat) :
    check_f2c9fc2b78f2_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f2c9fc2b78f2_43 499999, check_f2c9fc2b78f2_43 500000, check_f2c9fc2b78f2_43 1000000, check_f2c9fc2b78f2_43 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第四十四条　互联网信息服务提供者违反本条例第二十条第二款规定发现其网站传输的信息涉及毒品违法犯罪活动未报告公安机关的，由公安机关对直接责任人处以二千元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_f2c9fc2b78f2_44 := inBand 200000 500000
theorem rule_f2c9fc2b78f2_44 (fen : Nat) :
    check_f2c9fc2b78f2_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_f2c9fc2b78f2_44 199999, check_f2c9fc2b78f2_44 200000, check_f2c9fc2b78f2_44 500000, check_f2c9fc2b78f2_44 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第四十六条　违反本条例第二十五条第一款规定，单位从事工业用大麻种植、选育未按规定进行备案的，由县级人民政府公安机关给予警告，责令限期改正;再次违反的，处以五千元以上二万元以下罚款；发生涉毒案件，尚未构成犯罪的，处以二万元以上五万元以下罚款。个人从事工业用大麻种植未按规定进行备案的，由县级人民政府公安机关给予警告，责令限期改正；再次违反的，处以五百元以上一千元以下罚款；发生涉毒案件，尚未构成犯罪的，处以一千元以上三千元以下罚款。
违反本条例第二十五条第二款、第三款规定，单位从事工业用大麻花、叶、籽销售、加工未按规定进行备案的，由县级人民政府公安机关处以一万元以上五万元以下罚款。个人从事工业用大麻花、叶、籽销售、加工未按规定进行备案的，由县级人民政府公安机关处以五千元以上二万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f2c9fc2b78f2_46 := inBand 2000000 5000000
theorem rule_f2c9fc2b78f2_46 (fen : Nat) :
    check_f2c9fc2b78f2_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f2c9fc2b78f2_46 1999999, check_f2c9fc2b78f2_46 2000000, check_f2c9fc2b78f2_46 5000000, check_f2c9fc2b78f2_46 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第四十七条　违反本条例第二十六条规定，种植、销售、加工单位或者个人未执行监督管理制度，或者未对工业用大麻花、叶、籽加工后的副产物进行无害化处理，或者工业用大麻丢失后未向公安机关报告的，由县级人民政府公安机关给予警告，责令限期改正;再次违反的，处以五千元以上二万元以下罚款；发生涉毒案件，尚未构成犯罪的，处以二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f2c9fc2b78f2_47 := inBand 500000 2000000
theorem rule_f2c9fc2b78f2_47 (fen : Nat) :
    check_f2c9fc2b78f2_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f2c9fc2b78f2_47 499999, check_f2c9fc2b78f2_47 500000, check_f2c9fc2b78f2_47 2000000, check_f2c9fc2b78f2_47 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文
第三十条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_edb296c1ed6e_30 := reached 20170701
theorem rule_edb296c1ed6e_30 (d : Nat) (h : check_edb296c1ed6e_30 d) (later : Nat) (le : d ≤ later) :
    check_edb296c1ed6e_30 later := reached_later h le
example : ¬ check_edb296c1ed6e_30 20170630 ∧ check_edb296c1ed6e_30 20170701 := by
  unfold check_edb296c1ed6e_30 reached
  decide

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文
第五十五条　违反本条例，县级以上人民政府有下列情形之一的，对其主要负责人、直接责任人给予处分：
（一）未对耕地总量进行严格管理，使耕地数量减少的；
（二）未按照高标准农田建设相关标准推进并落实全省高标准农田建设规划的；
（三）未建立科学轮作制度的；
（四）未建立耕地保护目标责任考核制度的；
（五）未对耕地污染、破坏等突发事件制定应急预案的；
（六）其他依法应当给予处分的情形。
任一情形 · 「违反本条例，县级以上人民政府有下列情形之一的，对其主要负责人、直接责任人给予处分：」
-/
def check_cb770fcd9e39_55 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cb770fcd9e39_55 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cb770fcd9e39_55 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cb770fcd9e39_55, and_assoc]
example : (check_cb770fcd9e39_55 false false false false false false, check_cb770fcd9e39_55 false false false false false true, check_cb770fcd9e39_55 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文
第五十六条　违反本条例，乡（镇）人民政府、街道办事处有下列行为之一的，对其主要负责人、直接责任人给予处分：
（一）未对农药使用者、农药经营单位的农药废弃包装物回收、存放情况进行监督管理，或者发现问题未及时向当地县级生态环境、农业农村等行政主管部门报告，造成严重后果的；
（二）未对耕地经营者履行水土流失治理责任进行监督或者监督不力的；
（三）其他依法应当给予处分的情形。
任一情形 · 「违反本条例，乡（镇）人民政府、街道办事处有下列行为之一的，对其主要负责人、直接责任人给予处分：」
-/
def check_cb770fcd9e39_56 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cb770fcd9e39_56 (x1 x2 x3 : Bool) :
    check_cb770fcd9e39_56 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cb770fcd9e39_56, and_assoc]
example : (check_cb770fcd9e39_56 false false false, check_cb770fcd9e39_56 false false true, check_cb770fcd9e39_56 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文
第六十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_cb770fcd9e39_61 := reached 20220101
theorem rule_cb770fcd9e39_61 (d : Nat) (h : check_cb770fcd9e39_61 d) (later : Nat) (le : d ≤ later) :
    check_cb770fcd9e39_61 later := reached_later h le
example : ¬ check_cb770fcd9e39_61 20211231 ∧ check_cb770fcd9e39_61 20220101 := by
  unfold check_cb770fcd9e39_61 reached
  decide

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文
第二十六条　违反本条例规定，有下列行为之一的，由航务管理机构责令停止违法行为，限期改正，恢复原状；造成损失的，依法赔偿损失，并处五千元以上一万元以下的罚款：
（一）在航道上弃置沉船、沉物等碍航物体未设置警示标志的；
（二）未经航务管理机构批准动用疏浚航道砂石的；
（三）封冻期在通航河流冰面上堆积、遗弃物品，流冰前未全部清除的；
（四）未经航务管理机构允许，强行通过浅险河段的。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_05babb19b552_26 := inBand 500000 1000000
theorem rule_05babb19b552_26 (fen : Nat) :
    check_05babb19b552_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_05babb19b552_26 499999, check_05babb19b552_26 500000, check_05babb19b552_26 1000000, check_05babb19b552_26 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文
第四十二条　未取得取水许可擅自建设取水工程、设施的，责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除或者封闭其取水工程或者设施；逾期不拆除或者不封闭的，由市、县级水行政主管部门或者流域管理机构组织拆除或者封闭，所需费用由违法行为人承担，可以处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_98188cfec13d_42 := inBand 2000000 5000000
theorem rule_98188cfec13d_42 (fen : Nat) :
    check_98188cfec13d_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_98188cfec13d_42 1999999, check_98188cfec13d_42 2000000, check_98188cfec13d_42 5000000, check_98188cfec13d_42 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文
第四十四条　纳入取水许可管理的取用水单位和个人未安装用水计量设施的, 由县级以上水行政主管部门责令限期安装,并按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处以五千元以上二万元以下罚款；情节严重的，吊销取水许可证。
纳入取水许可管理的取用水单位和个人的用水计量设施不合格或者运行不正常的,责令限期更换或者修复；逾期不更换或者不修复的，可以处以二千元以上一万元以下罚款;情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_98188cfec13d_44 := inBand 500000 2000000
theorem rule_98188cfec13d_44 (fen : Nat) :
    check_98188cfec13d_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_98188cfec13d_44 499999, check_98188cfec13d_44 500000, check_98188cfec13d_44 2000000, check_98188cfec13d_44 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文
第四十五条　经营洗浴、洗车、游泳场馆、水上娱乐场所、滑雪场等高耗水服务业，未采用国家规定的节水工艺、未安装节水设施或者未采取节水措施的，由市、县级水行政主管部门责令限期改正；逾期未改正的，处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_98188cfec13d_45 := inBand 3000000 5000000
theorem rule_98188cfec13d_45 (fen : Nat) :
    check_98188cfec13d_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_98188cfec13d_45 2999999, check_98188cfec13d_45 3000000, check_98188cfec13d_45 5000000, check_98188cfec13d_45 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文
第四十六条　违反本条例规定，有下列行为之一的，由市、县级水行政主管部门责令限期改正，并处以二万元以上五万元以下罚款：
（一）工业企业直接排放工业间接冷却水、冷凝水的；
（二）以水为主要原料生产饮料、饮用水等产品的企业直接排放尾水的。
任一情形 · 「违反本条例规定，有下列行为之一的，由市、县级水行政主管部门责令限期改正，并处以二万元以上五万元以下罚款：」
-/
def check_98188cfec13d_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_98188cfec13d_46 (x1 x2 : Bool) :
    check_98188cfec13d_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_98188cfec13d_46]
example : (check_98188cfec13d_46 false false, check_98188cfec13d_46 false true, check_98188cfec13d_46 true false) =
    (false, true, true) := by decide

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文
第五十条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_98188cfec13d_50 := reached 20190101
theorem rule_98188cfec13d_50 (d : Nat) (h : check_98188cfec13d_50 d) (later : Nat) (le : d ≤ later) :
    check_98188cfec13d_50 later := reached_later h le
example : ¬ check_98188cfec13d_50 20181231 ∧ check_98188cfec13d_50 20190101 := by
  unfold check_98188cfec13d_50 reached
  decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文
第六十七条　重点用能单位未按照本条例规定设立能源管理岗位，聘任能源管理负责人，并按规定报送备案的，由工业行政主管部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_bfb2189f743e_67 := inBand 1000000 3000000
theorem rule_bfb2189f743e_67 (fen : Nat) :
    check_bfb2189f743e_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bfb2189f743e_67 999999, check_bfb2189f743e_67 1000000, check_bfb2189f743e_67 3000000, check_bfb2189f743e_67 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文
第六十八条　建设单位违反建筑节能标准或者采用不正当手段要求设计单位、施工单位、监理单位违反建筑节能标准的，由建设行政主管部门责令改正，处二十万元以上五十万元以下罚款。
设计单位、施工单位、监理单位违反建筑节能标准的，由建设行政主管部门责令改正，处十万元以上五十万元以下罚款；情节严重的，由颁发资质证书的部门降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_bfb2189f743e_68 := inBand 20000000 50000000
theorem rule_bfb2189f743e_68 (fen : Nat) :
    check_bfb2189f743e_68 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_bfb2189f743e_68 19999999, check_bfb2189f743e_68 20000000, check_bfb2189f743e_68 50000000, check_bfb2189f743e_68 50000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文
第六十九条　房地产开发企业违反本条例规定，在销售房屋时未向购买人明示所售房屋的节能措施、保温工程保修期等信息的，由建设行政主管部门责令限期改正，逾期不改正的，处三万元以上五万元以下罚款；对以上信息作虚假宣传的，由建设行政主管部门责令改正，处五万元以上二十万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_bfb2189f743e_69 := inBand 3000000 5000000
theorem rule_bfb2189f743e_69 (fen : Nat) :
    check_bfb2189f743e_69 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_bfb2189f743e_69 2999999, check_bfb2189f743e_69 3000000, check_bfb2189f743e_69 5000000, check_bfb2189f743e_69 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文
第十四条　行政执法人员从事行政执法活动有下列情形之一的，应当回避，或者当事人申请其回避：
（一）是行政执法事项当事人或者其近亲属的；
（二）与行政执法事项有利害关系的；
（三）与行政执法事项当事人有其他关系，可能影响公正执法的。
任一情形 · 「行政执法人员从事行政执法活动有下列情形之一的，应当回避，或者当事人申请其回避：」
-/
def check_ab04127999c6_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ab04127999c6_14 (x1 x2 x3 : Bool) :
    check_ab04127999c6_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ab04127999c6_14, and_assoc]
example : (check_ab04127999c6_14 false false false, check_ab04127999c6_14 false false true, check_ab04127999c6_14 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第十四条　行政机关作出的准予、不予、变更、延续、撤回、撤销、吊销、注销等行政许可决定，应当在作出后十日内公开，公众有权查阅。
日数余量 · 「十日内」
-/
def check_5c0b07f7e66c_14 := remaining .day 10
theorem rule_5c0b07f7e66c_14 (used : Nat) :
    (∃ r : Int, check_5c0b07f7e66c_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5c0b07f7e66c_14 .day 9, check_5c0b07f7e66c_14 .day 10, check_5c0b07f7e66c_14 .day 11, check_5c0b07f7e66c_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第三十条　行政机关应当在作出准予行政许可、不予行政许可决定之日起十日内，将有关材料立卷备查。
日数余量 · 「十日内」
-/
def check_5c0b07f7e66c_30 := remaining .day 10
theorem rule_5c0b07f7e66c_30 (used : Nat) :
    (∃ r : Int, check_5c0b07f7e66c_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5c0b07f7e66c_30 .day 9, check_5c0b07f7e66c_30 .day 10, check_5c0b07f7e66c_30 .day 11, check_5c0b07f7e66c_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第三十一条　行政机关决定撤销行政许可的，应当在二十日内作出书面决定，并在作出决定后七日内送达被许可人和相关利害关系人。
行政机关决定注销行政许可的，应当在十日内办结注销手续，有申请人的应当在注销行政许可后七日内告知。
法律、法规、规章对撤销、注销行政许可另有规定的，从其规定。
日数余量 · 「二十日内」
-/
def check_5c0b07f7e66c_31 := remaining .day 20
theorem rule_5c0b07f7e66c_31 (used : Nat) :
    (∃ r : Int, check_5c0b07f7e66c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5c0b07f7e66c_31 .day 19, check_5c0b07f7e66c_31 .day 20, check_5c0b07f7e66c_31 .day 21, check_5c0b07f7e66c_31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第四十四条　县级以上人民政府组织开展行政许可清理，有下列情形之一的，应当提出取消或者调整的意见：
（一）设定依据废止或者相关内容修改的；
（二）上级机关决定取消或者调整行政许可的；
（三）不适应经济社会发展需要的；
（四）属于本条例规定不得设定行政许可的；
（五）相关或者相近的行政许可可以合并的；
（六）下级行政机关具备实施条件可以下放的；
（七）其他可以取消或者调整的情形。
任一情形 · 「县级以上人民政府组织开展行政许可清理，有下列情形之一的，应当提出取消或者调整的意见：」
-/
def check_5c0b07f7e66c_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5c0b07f7e66c_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5c0b07f7e66c_44 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5c0b07f7e66c_44, and_assoc]
example : (check_5c0b07f7e66c_44 false false false false false false false, check_5c0b07f7e66c_44 false false false false false false true, check_5c0b07f7e66c_44 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第六十条　行政机关违反设定规定，有下列情形之一的，由其上级行政机关或者监察机关责令改正，对主要负责人和直接负责的主管人员依法给予行政处分：
（一）违反法定权限、程序设定行政许可的；
（二）以备案、定期检验、监制、换证等形式变相设定行政许可的；
（三）违法增设行政许可、增加行政许可管理层级和环节的；
（四）对依法设定的行政许可违法作出实施性规定的；
（五）其他违反行政许可设定规定的行为。
任一情形 · 「行政机关违反设定规定，有下列情形之一的，由其上级行政机关或者监察机关责令改正，对主要负责人和直接负责的主管人员依法给予行政处分：」
-/
def check_5c0b07f7e66c_60 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5c0b07f7e66c_60 (x1 x2 x3 x4 x5 : Bool) :
    check_5c0b07f7e66c_60 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5c0b07f7e66c_60, and_assoc]
example : (check_5c0b07f7e66c_60 false false false false false, check_5c0b07f7e66c_60 false false false false true, check_5c0b07f7e66c_60 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第六十四条　行政机关和事业单位、行业协会及其工作人员违反规定，有下列情形之一的，由有权机关依法责令改正，有违法所得的责令退还，无法退还的依法予以没收，并对主要负责人、直接负责的主管人员和其他直接责任人员依法给予处分：
（一）行政机关将本机关实施的行政许可事项或者环节转由事业单位、行业协会实施有偿服务的；
（二）行政机关委托事业单位、行业协会实施行政许可的；
（三）行政机关将本机关实施的行政许可交由事业单位、行业协会实施初步审查的；
（四）行政机关将应由本机关实施的行政许可监督检查或者定期检验交由事业单位、行业协会实施的；
（五）事业单位、行业协会无法律、法规依据实施行政许可，或者实施行政许可违反《中华人民共和国行政许可法》和本条例的有关规定的；
（六）事业单位、行业协会违法实施行政许可收费，或者搭车收费，提出购买指定商品、接受有偿服务等不正当要求的；
（七）其他违反事业单位、行业协会实施行政许可活动规范的行为。
任一情形 · 「行政机关和事业单位、行业协会及其工作人员违反规定，有下列情形之一的，由有权机关依法责令改正，有违法所得的责令退还，无法退还的依法予以没收，并对主要负责人、直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5c0b07f7e66c_64 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5c0b07f7e66c_64 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5c0b07f7e66c_64 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5c0b07f7e66c_64, and_assoc]
example : (check_5c0b07f7e66c_64 false false false false false false false, check_5c0b07f7e66c_64 false false false false false false true, check_5c0b07f7e66c_64 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第六十五条　行政机关及其工作人员违反规定，有下列情形之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）未按照规定编制并公开行政许可中介服务事项目录的；
（二）将无合法依据的中介服务事项纳入目录或者将未纳入目录的中介服务事项作为实施行政许可或者监督检查必经程序的；
（三）违法指定或者变相指定中介机构提供服务的；
（四）未通过公平竞争的方式委托中介服务的；
（五）应当确定中介服务办理期限而未予确定的；
（六）未依法制定或者执行行政许可中介服务政府定价目录的；
（七）其他违反行政许可中介服务规定的行为。
任一情形 · 「行政机关及其工作人员违反规定，有下列情形之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_5c0b07f7e66c_65 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5c0b07f7e66c_65 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5c0b07f7e66c_65 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5c0b07f7e66c_65, and_assoc]
example : (check_5c0b07f7e66c_65 false false false false false false false, check_5c0b07f7e66c_65 false false false false false false true, check_5c0b07f7e66c_65 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第六十七条　行政机关及其工作人员有下列情形之一的，由其上级行政机关或者监察机关责令改正，对主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）拒不接受、配合或者阻挠监督的；
（二）逾期未执行监督决定或者反馈结果的；
（三）其他违反行政许可监督规定的行为。
任一情形 · 「行政机关及其工作人员有下列情形之一的，由其上级行政机关或者监察机关责令改正，对主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_5c0b07f7e66c_67 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5c0b07f7e66c_67 (x1 x2 x3 : Bool) :
    check_5c0b07f7e66c_67 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5c0b07f7e66c_67, and_assoc]
example : (check_5c0b07f7e66c_67 false false false, check_5c0b07f7e66c_67 false false true, check_5c0b07f7e66c_67 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文
第七十一条　行政机关工作人员有下列情形之一的，由有关行政机关或者具有行政许可监督职责的机关责令改正，造成不良影响或者损害申请人、利害关系人合法权益的，可以按照本条例第七十三条规定追究责任或者依法给予处分：
（一）行政许可窗口工作人员擅自脱岗、迟到早退、工作期间从事其他活动的；
（二）进驻行政许可平台的人员不服从管理，影响工作正常开展的；
（三）语言不文明或者态度冷漠、恶劣的；
（四）其他严重违反职业道德或者岗位要求的行为。
任一情形 · 「行政机关工作人员有下列情形之一的，由有关行政机关或者具有行政许可监督职责的机关责令改正，造成不良影响或者损害申请人、利害关系人合法权益的，可以按照本条例第七十三条规定追究责任或者依法给予处分：」
-/
def check_5c0b07f7e66c_71 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5c0b07f7e66c_71 (x1 x2 x3 x4 : Bool) :
    check_5c0b07f7e66c_71 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5c0b07f7e66c_71, and_assoc]
example : (check_5c0b07f7e66c_71 false false false false, check_5c0b07f7e66c_71 false false false true, check_5c0b07f7e66c_71 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文
第十七条　人民调解组织应当自设立、变更或者撤销之日起三十日内将组织名称、人员组成、场所和联系方式向所在地县级以上司法行政部门备案。备案部门应当根据变动事项及时调整人民调解组织、调解员名册。
日数余量 · 「自设立、变更或者撤销之日起三十日内」
-/
def check_018ffe94b876_17 := remaining .day 30
theorem rule_018ffe94b876_17 (used : Nat) :
    (∃ r : Int, check_018ffe94b876_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_018ffe94b876_17 .day 29, check_018ffe94b876_17 .day 30, check_018ffe94b876_17 .day 31, check_018ffe94b876_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文
第四十一条　调解员在调解活动中不得有下列行为：
（一）虚假调解或者制作虚假调解文书；
（二）报复、侮辱、殴打当事人；
（三）误导、欺骗、偏袒当事人；
（四）阻止当事人依法通过仲裁、行政、司法等途径维护权利；
（五）泄露当事人的个人隐私、商业秘密；
（六）牟取不正当利益；
（七）在人民调解中收费或者变相收费，在行业性专业性调解中违规收费；
（八）法律、法规等禁止的其他行为。
禁止行为 · 「调解员在调解活动中不得有下列行为：」
-/
def check_018ffe94b876_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_018ffe94b876_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_018ffe94b876_41 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_018ffe94b876_41, and_assoc]
example : (check_018ffe94b876_41 false false false false false false false false, check_018ffe94b876_41 false false false false false false false true, check_018ffe94b876_41 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文
第五十三条　调解过程中有下列情形之一的，终止调解：
（一）当事人撤回调解申请或者明确表示放弃调解；
（二）当事人隐瞒重要事实、提供虚假情况；
（三）经两次通知后，一方当事人无正当理由拒不参加调解；
（四）调解期限届满后，当事人没有申请延期或者没有重新约定调解期限；
（五）当事人就同一纠纷申请其他调解组织调解或者又选择诉讼、仲裁、行政裁决、行政复议等程序并被受理；
（六）调解活动难以进行的其他情形。
任一情形 · 「调解过程中有下列情形之一的，终止调解：」
-/
def check_018ffe94b876_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_018ffe94b876_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_018ffe94b876_53 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_018ffe94b876_53, and_assoc]
example : (check_018ffe94b876_53 false false false false false false, check_018ffe94b876_53 false false false false false true, check_018ffe94b876_53 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文
第五十七条　经调解组织调解达成调解协议后，当事人可以自调解协议生效之日起三十日内共同向有管辖权的人民法院申请司法确认；人民法院应当及时审查，经审查，符合法律规定的，裁定调解协议有效。当事人一方未履行或者未全面履行的，对方当事人可以依法向人民法院申请执行。
经调解组织调解达成劳动人事争议调解协议的，当事人可以自调解协议生效之日起十五日内，共同向有管辖权的劳动人事争议仲裁委员会提出仲裁审查申请。劳动人事争议仲裁委员会应当及时对调解协议进行审查，经审查认为调解协议的形式和内容合法有效的，应当依法制作调解书。
经商事调解组织等调解达成调解协议后，当事人可以自调解协议生效之日起三十日内共同向民商事仲裁机构提出书面仲裁申请，由仲裁机构依法制作调解书或者裁决书。
具有给付内容、债权债务关系明确的调解协议，当事人可以依法共同向公证机构申请办理具有强制执行效力的债权文书公证。
日数余量 · 「自调解协议生效之日起十五日内」
-/
def check_018ffe94b876_57 := remaining .day 15
theorem rule_018ffe94b876_57 (used : Nat) :
    (∃ r : Int, check_018ffe94b876_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_018ffe94b876_57 .day 14, check_018ffe94b876_57 .day 15, check_018ffe94b876_57 .day 16, check_018ffe94b876_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文
第六十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_018ffe94b876_65 := reached 20240101
theorem rule_018ffe94b876_65 (d : Nat) (h : check_018ffe94b876_65 d) (later : Nat) (le : d ≤ later) :
    check_018ffe94b876_65 later := reached_later h le
example : ¬ check_018ffe94b876_65 20231231 ∧ check_018ffe94b876_65 20240101 := by
  unfold check_018ffe94b876_65 reached
  decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文
第三十四条　违反本条例规定，未经批准在陆地国界附近修建永久性建筑物的，由有关主管部门依照《中华人民共和国陆地国界法》责令停止违法行为、恢复原状，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款；单位有该行为的，处五万元以上二十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_745591c921d2_34 := inBand 500000 2000000
theorem rule_745591c921d2_34 (fen : Nat) :
    check_745591c921d2_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_745591c921d2_34 499999, check_745591c921d2_34 500000, check_745591c921d2_34 2000000, check_745591c921d2_34 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文
第三十五条　违反本条例规定，非法越界的，由有关主管部门依照《中华人民共和国出境入境管理法》处一千元以上五千元以下罚款；情节严重的，处五日以上十日以下拘留，可以并处二千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_745591c921d2_35 := inBand 100000 500000
theorem rule_745591c921d2_35 (fen : Nat) :
    check_745591c921d2_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_745591c921d2_35 99999, check_745591c921d2_35 100000, check_745591c921d2_35 500000, check_745591c921d2_35 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文
第三十七条　违反本条例规定，在陆地国界附近从事危害国家安全或者影响我国与邻国友好关系活动，以及擅自处理漂流物、空飘物等可疑物品的，由公安机关依照《中华人民共和国陆地国界法》处警告或者二千元以下罚款；情节严重的，处五日以下拘留或者二千元以上一万元以下罚款，并可以收缴用于实施违反陆地国界及边境管理行为的工具。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_745591c921d2_37 := inBand 200000 1000000
theorem rule_745591c921d2_37 (fen : Nat) :
    check_745591c921d2_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_745591c921d2_37 199999, check_745591c921d2_37 200000, check_745591c921d2_37 1000000, check_745591c921d2_37 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文
第四十条　违反本条例规定，未经批准或者备案以及未向公安机关报告，船舶和人员进入界河（江、湖）活动的，由公安机关依照《中华人民共和国陆地国界法》处警告或者二千元以下罚款；情节严重的，处五日以下拘留或者二千元以上一万元以下罚款，并可以收缴用于实施违反陆地国界及边境管理行为的工具。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_745591c921d2_40 := inBand 200000 1000000
theorem rule_745591c921d2_40 (fen : Nat) :
    check_745591c921d2_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_745591c921d2_40 199999, check_745591c921d2_40 200000, check_745591c921d2_40 1000000, check_745591c921d2_40 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文
第四十一条　违反本条例规定，未依法取得捕捞许可证擅自进行捕捞的，由渔业主管部门依照《中华人民共和国渔业法》、《渔业行政处罚规定》没收渔获物和违法所得，并处五万元以下罚款；情节严重的，可以没收渔具和渔船。
违反本条例规定，未按捕捞许可证关于作业类型、场所、时限和渔具数量的规定进行捕捞的，由渔业主管部门依照《中华人民共和国渔业法》、《渔业行政处罚规定》没收渔获物和违法所得，可以并处二万元以下罚款；情节严重的，可以没收渔具，吊销捕捞许可证。
违反本条例规定，有下列行为之一的，由渔业主管部门依照《中华人民共和国渔业船舶检验条例》责令立即改正，处二千元以上二万元以下的罚款；正在作业的，责令立即停止作业；拒不改正或者拒不停止作业的，强制拆除非法使用的重要设备、部件和材料或者暂扣渔业船舶检验证书：
（一）使用未经检验合格的有关航行、作业和人身财产安全以及防止污染环境的重要设备、部件和材料，制造、改造、维修渔业船舶的；
（二）擅自改变渔业船舶的主机功率、人员定额和适航区域的。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_745591c921d2_41 := inBand 200000 2000000
theorem rule_745591c921d2_41 (fen : Nat) :
    check_745591c921d2_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_745591c921d2_41 199999, check_745591c921d2_41 200000, check_745591c921d2_41 2000000, check_745591c921d2_41 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文
第四十二条　违反本条例规定，国家机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行监督管理等法定职责或者互相推诿的；
（二）违法实施行政许可或者备案的；
（三）违法实施行政处罚或者对违法行为不及时查处的；
（四）在陆地国界工作中泄露国家秘密的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，国家机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_745591c921d2_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_745591c921d2_42 (x1 x2 x3 x4 x5 : Bool) :
    check_745591c921d2_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_745591c921d2_42, and_assoc]
example : (check_745591c921d2_42 false false false false false, check_745591c921d2_42 false false false false true, check_745591c921d2_42 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第二十四条　申请机动车登记，申请人应当提供真实、合法、有效的证明、凭证。
机动车所有人改变已登记的实际住址、联系方式等登记事项的，应当在十五日内向公安机关交通管理部门提交有关变更资料。
日数余量 · 「十五日内」
-/
def check_d3f68cd1e21b_24 := remaining .day 15
theorem rule_d3f68cd1e21b_24 (used : Nat) :
    (∃ r : Int, check_d3f68cd1e21b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d3f68cd1e21b_24 .day 14, check_d3f68cd1e21b_24 .day 15, check_d3f68cd1e21b_24 .day 16, check_d3f68cd1e21b_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第三十七条　申请登记的非机动车应当符合国家安全技术标准。申请时应当提交非机动车所有人身份证明、车辆来历证明、合格证明或者进口凭证。申请残疾人机动轮椅车登记的，还应当提交县级以上残疾人联合会出具的残疾人下肢残疾证明。
公安机关交通管理部门应当自受理申请之日起五日内完成非机动车登记工作，对符合规定条件的，应当发放非机动车号牌、行驶证；对不符合的，应当向申请人说明不予登记的理由。
日数余量 · 「自受理申请之日起五日内」
-/
def check_d3f68cd1e21b_37 := remaining .day 5
theorem rule_d3f68cd1e21b_37 (used : Nat) :
    (∃ r : Int, check_d3f68cd1e21b_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d3f68cd1e21b_37 .day 4, check_d3f68cd1e21b_37 .day 5, check_d3f68cd1e21b_37 .day 6, check_d3f68cd1e21b_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第四十二条　申请人申请机动车驾驶证应当提供真实、合法、有效的证明、凭证。机动车驾驶人联系电话、联系地址信息发生变化的，机动车驾驶人应当在信息变化后三十日内向公安机关交通管理部门备案。
日数余量 · 「三十日内」
-/
def check_d3f68cd1e21b_42 := remaining .day 30
theorem rule_d3f68cd1e21b_42 (used : Nat) :
    (∃ r : Int, check_d3f68cd1e21b_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d3f68cd1e21b_42 .day 29, check_d3f68cd1e21b_42 .day 30, check_d3f68cd1e21b_42 .day 31, check_d3f68cd1e21b_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第六十八条　公民、法人或者其他组织可以对交通标志、标线、信号灯等交通安全设施和固定式交通技术监控设备的设置和调整提出建议。交通运输、住房和城乡建设、公安机关交通管理等部门应当及时受理，并在五日内作出答复。
书面提出建议的，有关部门应当按照前款规定的时限作出书面答复。
日数余量 · 「五日内」
-/
def check_d3f68cd1e21b_68 := remaining .day 5
theorem rule_d3f68cd1e21b_68 (used : Nat) :
    (∃ r : Int, check_d3f68cd1e21b_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d3f68cd1e21b_68 .day 4, check_d3f68cd1e21b_68 .day 5, check_d3f68cd1e21b_68 .day 6, check_d3f68cd1e21b_68 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百一十四条　发生交通事故后，机动车驾驶人有下列行为之一的，按照交通肇事逃逸确定事故责任：
（一）明知发生交通事故而驾驶车辆或者遗弃车辆逃离现场的；
（二）无正当理由离开现场后又返回或者虽未离开现场，但有证据证明由他人冒名顶替的；
（三）在送伤者到医院后或者接受调查期间逃匿的；
（四）提供虚假身份证明的。
任一情形 · 「发生交通事故后，机动车驾驶人有下列行为之一的，按照交通肇事逃逸确定事故责任：」
-/
def check_d3f68cd1e21b_114 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d3f68cd1e21b_114 (x1 x2 x3 x4 : Bool) :
    check_d3f68cd1e21b_114 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d3f68cd1e21b_114, and_assoc]
example : (check_d3f68cd1e21b_114 false false false false, check_d3f68cd1e21b_114 false false false true, check_d3f68cd1e21b_114 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百一十六条　当事人对交通事故认定不服的，可以在接到交通事故认定书之日起十日内，向上一级公安机关交通管理部门书面提出复核申请。
上一级公安机关交通管理部门应当在接到当事人的复核申请之日起二十日内作出书面决定。
日数余量 · 「二十日内」
-/
def check_d3f68cd1e21b_116 := remaining .day 20
theorem rule_d3f68cd1e21b_116 (used : Nat) :
    (∃ r : Int, check_d3f68cd1e21b_116 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d3f68cd1e21b_116 .day 19, check_d3f68cd1e21b_116 .day 20, check_d3f68cd1e21b_116 .day 21, check_d3f68cd1e21b_116 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百一十七条　人民法院对机动车驾驶人作出交通肇事有罪判决生效后，应当在十日内将判决书或者司法建议函转递承办案件的公安机关交通管理部门。
公安机关交通管理部门收到人民法院对机动车驾驶人作出的交通肇事有罪判决书或者司法建议函后，应当在五日内作出吊销机动车驾驶证处罚决定。
日数余量 · 「十日内」
-/
def check_d3f68cd1e21b_117 := remaining .day 10
theorem rule_d3f68cd1e21b_117 (used : Nat) :
    (∃ r : Int, check_d3f68cd1e21b_117 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d3f68cd1e21b_117 .day 9, check_d3f68cd1e21b_117 .day 10, check_d3f68cd1e21b_117 .day 11, check_d3f68cd1e21b_117 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百二十二条　对交通技术监控设备、录像、照相等拍摄的违法行为记录，公安机关交通管理部门应当在录入交通违法信息管理系统后三日内提供查询，并在道路交通安全违法行为发生之日起十五日内，采取短信、电话等方式告知违法行为人接受处理的时间、地点；当事人逾期未到指定地点接受处理的，可以采取邮寄或者公告方式告知。
日数余量 · 「三日内」
-/
def check_d3f68cd1e21b_122 := remaining .day 3
theorem rule_d3f68cd1e21b_122 (used : Nat) :
    (∃ r : Int, check_d3f68cd1e21b_122 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d3f68cd1e21b_122 .day 2, check_d3f68cd1e21b_122 .day 3, check_d3f68cd1e21b_122 .day 4, check_d3f68cd1e21b_122 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百三十七条　有下列行为之一的，处以二百元罚款：
（一）机动车违反规定加装、使用妨碍道路交通安全的光电设备、高音喇叭、大功率音响以及影响交通安全管理设施功能和其他车辆安全通行装置的；
（二）驾驶人未具备规定条件驾驶大中型长途营运客车以及运载爆炸物品、易燃易爆化学物品、剧毒、放射性等危险物品运输车的。
任一情形 · 「有下列行为之一的，处以二百元罚款：」
-/
def check_d3f68cd1e21b_137 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d3f68cd1e21b_137 (x1 x2 : Bool) :
    check_d3f68cd1e21b_137 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d3f68cd1e21b_137]
example : (check_d3f68cd1e21b_137 false false, check_d3f68cd1e21b_137 false true, check_d3f68cd1e21b_137 true false) =
    (false, true, true) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百四十四条　有下列行为之一的，由公安机关交通管理部门处以一千五百元罚款：
（一）强迫机动车驾驶人违反道路交通安全法律、法规和安全驾驶要求驾驶机动车，造成交通事故，尚不构成犯罪的；
（二）违反交通管制的规定不听劝阻，强行通行的；
（三）故意损毁、移动、涂改交通设施，造成危害后果，尚不构成犯罪的；
（四）非法拦截、扣留机动车辆，不听劝阻，造成严重交通阻塞或者较大财产损失的。
任一情形 · 「有下列行为之一的，由公安机关交通管理部门处以一千五百元罚款：」
-/
def check_d3f68cd1e21b_144 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d3f68cd1e21b_144 (x1 x2 x3 x4 : Bool) :
    check_d3f68cd1e21b_144 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d3f68cd1e21b_144, and_assoc]
example : (check_d3f68cd1e21b_144 false false false false, check_d3f68cd1e21b_144 false false false true, check_d3f68cd1e21b_144 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第三十条　货运经营者不得有下列行为：
（一）混合装载性质相抵触、运输条件要求不同的货物；
（二）使用非集装箱车辆从事集装箱货物运输；
（三）使用危险货物的专用车辆运输普通货物；
（四）使用罐式集装箱以外的移动罐体从事危险货物运输；
（五）依法应当禁止的其他行为。
禁止行为 · 「货运经营者不得有下列行为：」
-/
def check_12453068b92d_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_12453068b92d_30 (x1 x2 x3 x4 x5 : Bool) :
    check_12453068b92d_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_12453068b92d_30, and_assoc]
example : (check_12453068b92d_30 false false false false false, check_12453068b92d_30 false false false false true, check_12453068b92d_30 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第五十一条　从事汽车租赁经营的，经营者应当在依法取得营业执照之日起三十日内，将营业执照和车辆信息报送所在地市、县道路运输管理机构备案。
汽车租赁经营者的备案事项发生变化的，应当在十五日内告知原备案的道路运输管理机构。
日数余量 · 「三十日内」
-/
def check_12453068b92d_51 := remaining .day 30
theorem rule_12453068b92d_51 (used : Nat) :
    (∃ r : Int, check_12453068b92d_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_12453068b92d_51 .day 29, check_12453068b92d_51 .day 30, check_12453068b92d_51 .day 31, check_12453068b92d_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第六十一条　旅客不得有下列行为：
（一）非法拦截或者强行上下客运车辆；
（二）影响驾驶人员安全驾驶；
（三）破坏客运车辆设施、设备；
（四）携带管制刀具以及爆炸性、易燃性、放射性、毒害性、腐蚀性等影响公共安全的物品乘坐客运车辆；
（五）其他危害客运车辆运营安全的行为。
禁止行为 · 「旅客不得有下列行为：」
-/
def check_12453068b92d_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_12453068b92d_61 (x1 x2 x3 x4 x5 : Bool) :
    check_12453068b92d_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_12453068b92d_61, and_assoc]
example : (check_12453068b92d_61 false false false false false, check_12453068b92d_61 false false false false true, check_12453068b92d_61 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第七十条　违反本条例规定，道路运输管理机构的工作人员有下列情形之一的，依法追究其相关责任：
（一）未依法实施行政许可的；
（二）发现违法行为未及时查处的；
（三）违反规定拦截、检查正常行驶的道路运输车辆的；
（四）违法扣留营运车辆、车辆营运证的；
（五）参与或者变相参与道路运输经营以及道路运输相关业务的；
（六）索取、收受他人财物或者谋取其他利益的；
（七）其他违法行为。
任一情形 · 「违反本条例规定，道路运输管理机构的工作人员有下列情形之一的，依法追究其相关责任：」
-/
def check_12453068b92d_70 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_12453068b92d_70 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_12453068b92d_70 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_12453068b92d_70, and_assoc]
example : (check_12453068b92d_70 false false false false false false false, check_12453068b92d_70 false false false false false false true, check_12453068b92d_70 true false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第七十三条　违反本条例规定，公共汽（电）车、班线客运经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，处以一千元以上三千元以下罚款；情节严重的，由原许可机关吊销道路运输经营许可证：
（一）未按照确定的线路、站点、班次营运的；
（二）未在相关公交站点、车辆、客运站公告线路调整信息的。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_12453068b92d_73 := inBand 100000 300000
theorem rule_12453068b92d_73 (fen : Nat) :
    check_12453068b92d_73 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_12453068b92d_73 99999, check_12453068b92d_73 100000, check_12453068b92d_73 300000, check_12453068b92d_73 300001) =
    (false, true, true, false) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第七十六条　违反本条例规定，出租汽车客运驾驶人员有下列情形之一的，由县级以上道路运输管理机构责令改正，处以二百元罚款：
（一）未在车辆醒目位置放置服务监督标志的；
（二）交接班前未在车辆明显位置明示交接班时段和去向的；
（三）利用车载通讯设施传播、接听与营运无关的信息的。
任一情形 · 「违反本条例规定，出租汽车客运驾驶人员有下列情形之一的，由县级以上道路运输管理机构责令改正，处以二百元罚款：」
-/
def check_12453068b92d_76 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_12453068b92d_76 (x1 x2 x3 : Bool) :
    check_12453068b92d_76 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_12453068b92d_76, and_assoc]
example : (check_12453068b92d_76 false false false, check_12453068b92d_76 false false true, check_12453068b92d_76 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第七十八条　违反本条例规定，道路旅客运输站（场）经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，并按照下列规定予以处罚：
（一）二级以上道路旅客运输站（场）未配备并使用行包安全检查和视频监控设备的，处以五千元罚款；
（二）未提供本条例第四十条规定的服务项目的，处以一千元罚款。
任一情形 · 「违反本条例规定，道路旅客运输站（场）经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，并按照下列规定予以处罚：」
-/
def check_12453068b92d_78 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_12453068b92d_78 (x1 x2 : Bool) :
    check_12453068b92d_78 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_12453068b92d_78]
example : (check_12453068b92d_78 false false, check_12453068b92d_78 false true, check_12453068b92d_78 true false) =
    (false, true, true) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第八十二条　违反本条例规定，汽车租赁经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，并按照下列规定予以处罚：
（一）未按照要求公布服务项目、收费标准、租车流程以及监督电话的，处以一千元罚款；
（二）未与承租人签订租赁合同的，处以一千元罚款；
（三）未向承租人提供技术状况良好的车辆的，处以一万元罚款；
（四）未建立租赁经营管理档案和车辆管理档案的，处以一千元罚款；
（五）租赁车辆并提供驾驶员劳务服务的，按照未取得道路运输经营许可，擅自从事道路运输经营进行处罚。
任一情形 · 「违反本条例规定，汽车租赁经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，并按照下列规定予以处罚：」
-/
def check_12453068b92d_82 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_12453068b92d_82 (x1 x2 x3 x4 x5 : Bool) :
    check_12453068b92d_82 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_12453068b92d_82, and_assoc]
example : (check_12453068b92d_82 false false false false false, check_12453068b92d_82 false false false false true, check_12453068b92d_82 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第八十三条　违反本条例规定，道路运输和道路运输相关业务经营者有下列情形之一的，由县级以上道路运输管理机构按照下列规定予以处罚：
（一）道路运输经营者不能保证具有行车记录仪功能的卫星定位装置正常使用的，责令改正，拒不改正的，处以八百元罚款；
（二）道路运输经营者未建立或者未接入卫星定位系统监控平台的，责令限期改正，逾期不改的，处以五千元罚款；
（三）道路客运、道路货运、道路运输站（场）、机动车驾驶员培训机构、汽车租赁经营者未建立道路运输车辆安全检查制度的，责令改正，处以一千元罚款；
（四）在发车前，班线客运、旅游客运驾驶人员以及乘务员未向乘客告知乘车安全规定和常识，驾驶人员、乘务员、站务员未督促旅客系好安全带的，责令改正，处以二百元罚款。
任一情形 · 「违反本条例规定，道路运输和道路运输相关业务经营者有下列情形之一的，由县级以上道路运输管理机构按照下列规定予以处罚：」
-/
def check_12453068b92d_83 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_12453068b92d_83 (x1 x2 x3 x4 : Bool) :
    check_12453068b92d_83 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_12453068b92d_83, and_assoc]
example : (check_12453068b92d_83 false false false false, check_12453068b92d_83 false false false true, check_12453068b92d_83 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文
第八十四条　道路运输经营者有下列情形之一的，由县级以上道路运输管理机构按照下列规定处理：
（一）不符合道路运输安全生产条件，经整改仍不合格的，吊销道路运输经营许可证；
（二）客运经营者、危险货物运输经营者未按规定投保承运人责任险的，责令限期投保;拒不投保的，由原许可机关吊销道路运输经营许可证；
（三）经营期限到期未延续的，注销道路运输经营许可；
（四）依法应当吊销道路运输经营许可证、注销道路运输经营许可的其他情形。
任一情形 · 「道路运输经营者有下列情形之一的，由县级以上道路运输管理机构按照下列规定处理：」
-/
def check_12453068b92d_84 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_12453068b92d_84 (x1 x2 x3 x4 : Bool) :
    check_12453068b92d_84 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_12453068b92d_84, and_assoc]
example : (check_12453068b92d_84 false false false false, check_12453068b92d_84 false false false true, check_12453068b92d_84 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文
第三十九条　本条例自2010 年3月1日起施行。
施行日 · 「本条例自2010年3月1日起施行。」
-/
def check_2890d68474e8_39 := reached 20100301
theorem rule_2890d68474e8_39 (d : Nat) (h : check_2890d68474e8_39 d) (later : Nat) (le : d ≤ later) :
    check_2890d68474e8_39 later := reached_later h le
example : ¬ check_2890d68474e8_39 20100228 ∧ check_2890d68474e8_39 20100301 := by
  unfold check_2890d68474e8_39 reached
  decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文
第二十三条　对具备按址投递条件的新用户，邮政企业应当自用户办理邮件投递登记手续之日起七日内安排投递。邮政企业应当公布投递登记手续办理地点和电话号码。
未具备按址投递条件的，邮政企业可以将邮件投递至用户指定的邮件代收点或者指定的信报箱。
单位用户地址变更的，应当事先通知邮政企业，办理邮件改寄新址手续。
邮政企业应当按照规定的时限，安全、准确投递邮件，给据邮件投递以用户、代办单位、住宅区或者单位收发室的工作人员签收为妥投。
日数余量 · 「自用户办理邮件投递登记手续之日起七日内」
-/
def check_1189bf0ba1b8_23 := remaining .day 7
theorem rule_1189bf0ba1b8_23 (used : Nat) :
    (∃ r : Int, check_1189bf0ba1b8_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1189bf0ba1b8_23 .day 6, check_1189bf0ba1b8_23 .day 7, check_1189bf0ba1b8_23 .day 8, check_1189bf0ba1b8_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文
第二十九条　邮政企业及其从业人员不得有下列行为：
（一）泄露国家秘密；
（二）擅自变更邮政普遍服务收费标准或者增加收费项目，强迫、误导用户使用高资费邮政业务；
（三）违法向他人提供用户使用邮政服务的信息；
（四）利用带有邮政专用标志的车船从事邮件运递以外的经营性活动或者出租、出借带有邮政专用标志的车船；
（五）冒领、扣压用户汇款或者强迫用户将汇款转为储蓄；
（六）强行搭售邮品以及其他商品或者强迫订阅报刊杂志等；
（七）限定用户对信件、印刷品和包裹等邮件的资费支付方式；
（八）转让、出租、出借邮政生产用品用具和邮政专用标志；
（九）法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_1189bf0ba1b8_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1189bf0ba1b8_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1189bf0ba1b8_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1189bf0ba1b8_29, and_assoc]
example : (check_1189bf0ba1b8_29 false false false false false false false false false, check_1189bf0ba1b8_29 false false false false false false false false true, check_1189bf0ba1b8_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文
第四十九条　经营快递业务的企业违反本条例规定，未征得收件人同意而擅自改变约定的快件投递服务方式的，责令改正；逾期不改的，处二千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_1189bf0ba1b8_49 := inBand 200000 500000
theorem rule_1189bf0ba1b8_49 (fen : Nat) :
    check_1189bf0ba1b8_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_1189bf0ba1b8_49 199999, check_1189bf0ba1b8_49 200000, check_1189bf0ba1b8_49 500000, check_1189bf0ba1b8_49 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文
第五十条　邮政企业、快递企业违反本条例规定，有下列行为之一的，由邮政管理机构责令改正，处五千元以上一万元以下罚款：
（一）未按照规定时限处理邮政管理机构转办的申诉的；
（二）突发事件的处理和有关资料的保存不符合本条例规定的。
任一情形 · 「邮政企业、快递企业违反本条例规定，有下列行为之一的，由邮政管理机构责令改正，处五千元以上一万元以下罚款：」
-/
def check_1189bf0ba1b8_50 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1189bf0ba1b8_50 (x1 x2 : Bool) :
    check_1189bf0ba1b8_50 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1189bf0ba1b8_50]
example : (check_1189bf0ba1b8_50 false false, check_1189bf0ba1b8_50 false true, check_1189bf0ba1b8_50 true false) =
    (false, true, true) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文
第五十一条　邮政管理机构工作人员在监督管理工作中有下列行为之一，尚不构成犯罪的，依法给予处分：
（一）泄露监督检查中知悉的商业秘密的；
（二）滥用职权、玩忽职守、徇私舞弊的；
（三）违反法定程序实施监督检查的；
（四）未依法履行监管职责的。
任一情形 · 「邮政管理机构工作人员在监督管理工作中有下列行为之一，尚不构成犯罪的，依法给予处分：」
-/
def check_1189bf0ba1b8_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1189bf0ba1b8_51 (x1 x2 x3 x4 : Bool) :
    check_1189bf0ba1b8_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1189bf0ba1b8_51, and_assoc]
example : (check_1189bf0ba1b8_51 false false false false, check_1189bf0ba1b8_51 false false false true, check_1189bf0ba1b8_51 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文
第七条　有下列情形之一的组织和个人，由县级以上人民政府按照国家有关规定给予表彰奖励：
（一）从事野生动物收容救护活动成绩显著的；
（二）制止或者举报违反野生动物保护法律、法规行为，有重要贡献的；
（三）在野生动物宣传教育和科学知识普及工作中成绩显著的；
（四）其他在野生动物保护和科学研究方面成绩显著的。
任一情形 · 「有下列情形之一的组织和个人，由县级以上人民政府按照国家有关规定给予表彰奖励：」
-/
def check_1ee7c0d77968_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1ee7c0d77968_7 (x1 x2 x3 x4 : Bool) :
    check_1ee7c0d77968_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1ee7c0d77968_7, and_assoc]
example : (check_1ee7c0d77968_7 false false false false, check_1ee7c0d77968_7 false false false true, check_1ee7c0d77968_7 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文
第十七条　具有下列情形之一，不予发放狩猎证：
（一）申请猎捕者有条件以合法的非猎捕方式获得野生动物的种源、产品或者达到其目的的；
（二）猎捕申请不符合国家有关规定或者申请使用的猎捕工具、方法以及猎捕时间、地点不当的；
（三）根据野生动物资源现状，不宜猎捕的。
任一情形 · 「具有下列情形之一，不予发放狩猎证：」
-/
def check_1ee7c0d77968_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1ee7c0d77968_17 (x1 x2 x3 : Bool) :
    check_1ee7c0d77968_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1ee7c0d77968_17, and_assoc]
example : (check_1ee7c0d77968_17 false false false, check_1ee7c0d77968_17 false false true, check_1ee7c0d77968_17 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文
第四十一条　具有防沙治沙职责的行政机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：
（一）不按照规定组织实施防沙治沙规划和计划的；
（二）未落实各级行政领导防沙治沙任期目标责任考核奖惩制度的；
（三）没有正当理由，未完成防沙治沙年度目标任务，不向上一级人民政府书面报告并采取必要的补救措施的；
（四）不履行管理职责，或者发现违反本条例的行为未及时依法查处的；
（五）违反本条例的其他行为。
任一情形 · 「具有防沙治沙职责的行政机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：」
-/
def check_f772b2d3d01d_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f772b2d3d01d_41 (x1 x2 x3 x4 x5 : Bool) :
    check_f772b2d3d01d_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f772b2d3d01d_41, and_assoc]
example : (check_f772b2d3d01d_41 false false false false false, check_f772b2d3d01d_41 false false false false true, check_f772b2d3d01d_41 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文
第四十七条　县级以上地震工作管理部门和依照本条例规定行使管理权的其他部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：
（一）未依法作出行政许可或者办理批准文件的；
（二）未执行抗震设防和抗震加固有关规定、有关标准的；
（三）迟报、谎报、瞒报地震震情、灾情信息的；
（四）拒不服从上级人民政府或者抗震救灾指挥机构的决定和指挥，造成重大损失的；
（五）其他未依法履行职责的行为。
任一情形 · 「县级以上地震工作管理部门和依照本条例规定行使管理权的其他部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分：」
-/
def check_8120980145dc_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8120980145dc_47 (x1 x2 x3 x4 x5 : Bool) :
    check_8120980145dc_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8120980145dc_47, and_assoc]
example : (check_8120980145dc_47 false false false false false, check_8120980145dc_47 false false false false true, check_8120980145dc_47 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文
第四十八条　违反本条例规定，有下列行为之一的，由县级以上地震工作管理部门，责令停止违法行为，恢复原状或者采取其他补救措施：
（一）侵占、毁损、拆除或者擅自移动地震监测设施的；
（二）新建、扩建、改建建设工程，对地震监测设施和地震观测环境造成危害的。
单位有前款所列违法行为，造成地震监测设施破坏或者影响地震观测环境的，处二万元以上十万元以下的罚款；拒不停止违法行为，延续和扩大危害后果的，处十万元以上二十万元以下的罚款。个人有前款所列违法行为，情节严重的，处二千元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_8120980145dc_48 := inBand 2000000 10000000
theorem rule_8120980145dc_48 (fen : Nat) :
    check_8120980145dc_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8120980145dc_48 1999999, check_8120980145dc_48 2000000, check_8120980145dc_48 10000000, check_8120980145dc_48 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文
第五十条　违反本条例规定，未依法进行地震安全性评价，或者未按照地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由县级以上地震工作管理部门责令限期改正；逾期不改正的，处三万元以上十五万元以下的罚款；情节严重的，处十五万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上十五万元以下的罚款」
-/
def check_8120980145dc_50 := inBand 3000000 15000000
theorem rule_8120980145dc_50 (fen : Nat) :
    check_8120980145dc_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_8120980145dc_50 2999999, check_8120980145dc_50 3000000, check_8120980145dc_50 15000000, check_8120980145dc_50 15000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文
第五十一条　违反本条例规定，有下列情形之一的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定，依法给予处罚：
（一）散布地震谣言，故意扰乱公共秩序的；
（二）损毁地震应急避难场所设施的；
（三）阻碍国家机关工作人员依法执行职务的。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定，依法给予处罚：」
-/
def check_8120980145dc_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8120980145dc_51 (x1 x2 x3 : Bool) :
    check_8120980145dc_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8120980145dc_51, and_assoc]
example : (check_8120980145dc_51 false false false, check_8120980145dc_51 false false true, check_8120980145dc_51 true false false) =
    (false, true, true) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第二十一条　职工一方和用人单位均可以向对方以书面形式提出进行平等协商和签订集体合同的要约。一方提出要约，另一方应当自收到要约之日起十五日内给予书面答复，无正当理由不得拒绝或者拖延协商。
日数余量 · 「自收到要约之日起十五日内」
-/
def check_13379cd1c1cf_21 := remaining .day 15
theorem rule_13379cd1c1cf_21 (used : Nat) :
    (∃ r : Int, check_13379cd1c1cf_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_13379cd1c1cf_21 .day 14, check_13379cd1c1cf_21 .day 15, check_13379cd1c1cf_21 .day 16, check_13379cd1c1cf_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第二十四条　自职工一方或者用人单位提出签订集体合同的要约之日起到签订集体合同之日止，为协商期间。协商期间最长不得超过五十日。
因协商发生争议超过协商期限未能签订集体合同的，上级工会应当在三十日内给予协调。
上级工会协调后仍有争议的，按属地管辖交人力资源和社会保障行政部门进行处理。人力资源和社会保障行政部门应当组织同级工会和企业组织，共同协调处理争议，自受理协调处理申请之日起三十日内结束协调处理工作。期满未结束的，可以适当延长协调期限，但延长期限不得超过十五日。
日数余量 · 「自受理协调处理申请之日起三十日内」
-/
def check_13379cd1c1cf_24 := remaining .day 30
theorem rule_13379cd1c1cf_24 (used : Nat) :
    (∃ r : Int, check_13379cd1c1cf_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_13379cd1c1cf_24 .day 29, check_13379cd1c1cf_24 .day 30, check_13379cd1c1cf_24 .day 31, check_13379cd1c1cf_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第二十七条　用人单位应当在集体合同签订后十日内将文本一式三份报送有管辖权的县级以上人力资源和社会保障行政部门备案审查。
日数余量 · 「十日内」
-/
def check_13379cd1c1cf_27 := remaining .day 10
theorem rule_13379cd1c1cf_27 (used : Nat) :
    (∃ r : Int, check_13379cd1c1cf_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_13379cd1c1cf_27 .day 9, check_13379cd1c1cf_27 .day 10, check_13379cd1c1cf_27 .day 11, check_13379cd1c1cf_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第三十六条　具有下列情形之一的，可以变更或者解除集体合同：
（一）双方协商一致的；
（二）约定的变更或者解除条件出现的；
（三）因不可抗力致使集体合同无法履行的；
（四）法律、法规规定的其他情形。
任一情形 · 「具有下列情形之一的，可以变更或者解除集体合同：」
-/
def check_13379cd1c1cf_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_13379cd1c1cf_36 (x1 x2 x3 x4 : Bool) :
    check_13379cd1c1cf_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_13379cd1c1cf_36, and_assoc]
example : (check_13379cd1c1cf_36 false false false false, check_13379cd1c1cf_36 false false false true, check_13379cd1c1cf_36 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第四十二条　人力资源和社会保障行政部门对集体合同有异议的，应当自收到集体合同文本之日起十五日内将审查意见书送达用人单位。审查意见书应当载明以下内容：
（一）集体合同当事人双方的名称、地址；
（二）收到集体合同的时间；
（三）审查意见和理由；
（四）作出审查意见的时间。
职工一方和用人单位应当根据审查意见书对集体合同进行修订。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_13379cd1c1cf_42 := remaining .day 15
theorem rule_13379cd1c1cf_42 (used : Nat) :
    (∃ r : Int, check_13379cd1c1cf_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_13379cd1c1cf_42 .day 14, check_13379cd1c1cf_42 .day 15, check_13379cd1c1cf_42 .day 16, check_13379cd1c1cf_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第四十四条　职工一方首席协商代表应当在集体合同签订后十日内将集体合同文本报送上一级工会。上一级工会如果发现问题，应当及时通知用人单位并向人力资源和社会保障行政部门反映。
日数余量 · 「十日内」
-/
def check_13379cd1c1cf_44 := remaining .day 10
theorem rule_13379cd1c1cf_44 (used : Nat) :
    (∃ r : Int, check_13379cd1c1cf_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_13379cd1c1cf_44 .day 9, check_13379cd1c1cf_44 .day 10, check_13379cd1c1cf_44 .day 11, check_13379cd1c1cf_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第四十五条　用人单位违反本条例规定有下列行为之一的，由人力资源和社会保障行政部门责令其在十五日内改正；逾期不改的，对法定代表人或者负责人处五百元以上二千元以下罚款，对用人单位处五千元以上一万元以下罚款并向社会公布：
（一）拒绝或者拖延答复对方平等协商要求的；
（二）拒绝提供或者不如实提供有关平等协商、签订集体合同所需情况和资料的；
（三）拒绝依法签订集体合同的；
（四）阻挠上级工会指导职工进行平等协商、签订集体合同的；
（五）不按照规定报送集体合同进行审查的；
（六）拒不履行生效的集体合同的。
违反本条第一款一、三、六项规定情节严重，并且逾期不改正的，由人力资源和社会保障行政部门对法定代表人或者负责人处二千元以上五千元以下罚款，对用人单位处一万元以上五万元以下罚款，并向社会公布。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_13379cd1c1cf_45 := inBand 50000 200000
theorem rule_13379cd1c1cf_45 (fen : Nat) :
    check_13379cd1c1cf_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_13379cd1c1cf_45 49999, check_13379cd1c1cf_45 50000, check_13379cd1c1cf_45 200000, check_13379cd1c1cf_45 200001) =
    (false, true, true, false) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第五十条　本条例自2010年10月1日起施行。
施行日 · 「本条例自2010年10月1日起施行。」
-/
def check_13379cd1c1cf_50 := reached 20101001
theorem rule_13379cd1c1cf_50 (d : Nat) (h : check_13379cd1c1cf_50 d) (later : Nat) (le : d ≤ later) :
    check_13379cd1c1cf_50 later := reached_later h le
example : ¬ check_13379cd1c1cf_50 20100930 ∧ check_13379cd1c1cf_50 20101001 := by
  unfold check_13379cd1c1cf_50 reached
  decide

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文
第十一条　县级以上人民政府应当建立本级非物质文化遗产代表性项目名录（以下简称代表性项目名录）。
列入代表性项目名录的项目应当符合下列条件：
（一）体现中华民族优秀传统文化，具有典型性、代表性；
（二）具有历史、文学、艺术、科学价值；
（三）在一定群体或者地域范围内世代传承，至今仍以活态形式存在；
（四）具有地域和民族特色，在本行政区域内有较大影响力。
全部条件 · 「列入代表性项目名录的项目应当符合下列条件：」
-/
def check_6ca64c738f2d_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6ca64c738f2d_11 (x1 x2 x3 x4 : Bool) :
    check_6ca64c738f2d_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6ca64c738f2d_11, and_assoc]
example : (check_6ca64c738f2d_11 true true true true, check_6ca64c738f2d_11 true true true false, check_6ca64c738f2d_11 false true true true) =
    (true, false, false) := by decide

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文
第三十九条　违反本条例规定，文化主管部门或者其他有关部门及其工作人员在非物质文化遗产保护工作中有下列情形之一的，对直接负责的主管人员或者其他直接责任人员依法追究其相关责任：
（一）在代表性项目、保护单位、代表性传承人评审认定过程中弄虚作假的；
（二）未制定代表性项目保护规划，或者未对保护规划的实施情况进行监督检查的；
（三）未妥善保存非物质文化遗产音像资料、实物图片、资料复制件等，造成损毁、流失的；
（四）对明知濒临消失的代表性项目不履行保护职责，致使其失传的；
（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，文化主管部门或者其他有关部门及其工作人员在非物质文化遗产保护工作中有下列情形之一的，对直接负责的主管人员或者其他直接责任人员依法追究其相关责任：」
-/
def check_6ca64c738f2d_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6ca64c738f2d_39 (x1 x2 x3 x4 x5 : Bool) :
    check_6ca64c738f2d_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6ca64c738f2d_39, and_assoc]
example : (check_6ca64c738f2d_39 false false false false false, check_6ca64c738f2d_39 false false false false true, check_6ca64c738f2d_39 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文
第四十四条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_1c689c164d0a_44 := reached 20231001
theorem rule_1c689c164d0a_44 (d : Nat) (h : check_1c689c164d0a_44 d) (later : Nat) (le : d ≤ later) :
    check_1c689c164d0a_44 later := reached_later h le
example : ¬ check_1c689c164d0a_44 20230930 ∧ check_1c689c164d0a_44 20231001 := by
  unfold check_1c689c164d0a_44 reached
  decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第二十七条　食品生产加工小作坊、食品小经营终止生产经营的，应当自终止生产经营之日起三十日内向原发证机关申请注销核准。
有下列情形之一，县级人民政府市场监督管理部门应当办理食品生产加工小作坊、食品小经营核准的注销手续：
（一）核准证有效期届满未申请延续的；
（二）食品生产加工小作坊、食品小经营依法终止的；
（三）核准依法被撤销、撤回，或者核准证依法被吊销的；
（四）因不可抗力导致核准事项无法实施的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一，县级人民政府市场监督管理部门应当办理食品生产加工小作坊、食品小经营核准的注销手续：」
-/
def check_0060519ef94d_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0060519ef94d_27 (x1 x2 x3 x4 x5 : Bool) :
    check_0060519ef94d_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0060519ef94d_27, and_assoc]
example : (check_0060519ef94d_27 false false false false false, check_0060519ef94d_27 false false false false true, check_0060519ef94d_27 true false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第三十三条　除禁止生产经营食品安全法第三十四条规定的食品、食品添加剂和食品相关产品外，还禁止下列食品生产经营行为：
（一）以病死、毒死、死因不明的禽、畜的油脂或者废弃食用油脂、餐厨废弃物作为原料加工制作食用油脂，以及以此类油脂作为原料加工制作食品；
（二）生产经营本省为防病等特殊需要明令禁止的食品。
禁止行为 · 「除禁止生产经营食品安全法第三十四条规定的食品、食品添加剂和食品相关产品外，还禁止下列食品生产经营行为：」
-/
def check_0060519ef94d_33 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0060519ef94d_33 (x1 x2 : Bool) :
    check_0060519ef94d_33 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0060519ef94d_33]
example : (check_0060519ef94d_33 false false, check_0060519ef94d_33 false true, check_0060519ef94d_33 true false) =
    (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第七十二条　食品生产加工小作坊取得核准证后方可从事食品生产加工活动。申请食品生产加工小作坊核准证应当符合下列条件：
（一）生产加工区与生活区有效隔离；
（二）具有与生产品种、数量相适应的固定生产加工场所和相应的卫生条件；
（三）具有与生产品种、数量相适应的工艺、设备或者设施；
（四）具有现行有效的产品执行标准；
（五）具有必要的食品安全管理制度。
全部条件 · 「申请食品生产加工小作坊核准证应当符合下列条件：」
-/
def check_0060519ef94d_72 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_0060519ef94d_72 (x1 x2 x3 x4 x5 : Bool) :
    check_0060519ef94d_72 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_0060519ef94d_72, and_assoc]
example : (check_0060519ef94d_72 true true true true true, check_0060519ef94d_72 true true true true false, check_0060519ef94d_72 false true true true true) =
    (true, false, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第七十三条　食品小经营取得核准证后方可从事食品经营活动。申请食品小经营核准证应当符合下列条件：
（一）具有与销售和制售经营品种、数量相适应的经营场所，食品经营区与生活区分离，并与有毒、有害场所以及其他污染源保持规定的距离；
（二）具有与销售、制售经营品种、数量相适应的设施设备，有相应的消毒、更衣、盥洗、采光、照明、通风、防腐、防尘、防蝇、防鼠、防虫、洗涤以及处理废水、存放垃圾和废弃物的设备或者设施；
（三）具有合理的设备布局和工艺流程，防止待销售、制售食品与直接入口食品、原料与成品交叉污染，避免食品接触有毒物、不洁物；
（四）具有与销售、制售经营相适应的保障食品安全的管理制度和食品安全管理人员。
全部条件 · 「申请食品小经营核准证应当符合下列条件：」
-/
def check_0060519ef94d_73 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_0060519ef94d_73 (x1 x2 x3 x4 : Bool) :
    check_0060519ef94d_73 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_0060519ef94d_73, and_assoc]
example : (check_0060519ef94d_73 true true true true, check_0060519ef94d_73 true true true false, check_0060519ef94d_73 false true true true) =
    (true, false, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第七十四条　食品生产加工小作坊、食品小经营申请核准证的，应当向所在地设区的市级或者县级人民政府市场监督管理部门提出申请。市场监督管理部门应当自受理之日起十个工作日内对申请材料进行审核，并对生产经营场所进行现场核查，符合条件的，予以核准；不符合条件的，书面说明理由。
核准证有效期为三年，有效期届满需要继续生产经营的，生产经营者应当在有效期届满前三十日内到原核准部门办理延续手续。核准证载明的事项发生变化的，生产经营者应当在十日内向原核准部门申请办理变更手续。对符合条件的，原核准部门应当自收到申请之日起十日内办理变更手续。
食品生产加工小作坊、食品小经营核准证的式样、编号规则以及食品生产加工小作坊专用标识式样由省人民政府市场监督管理部门规定。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_0060519ef94d_74 := remaining .workday 10
theorem rule_0060519ef94d_74 (used : Nat) :
    (∃ r : Int, check_0060519ef94d_74 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_0060519ef94d_74 .workday 9, check_0060519ef94d_74 .workday 10, check_0060519ef94d_74 .workday 11, check_0060519ef94d_74 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百零五条　违反本条例规定，有下列情形之一，尚不构成犯罪的，由市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证：
（一）以病死、毒死、死因不明的禽、畜的油脂或者废弃食用油脂、餐厨废弃物作为原料加工制作食用油脂，以及以此类油脂作为原料加工制作食品的；
（二）生产经营本省为防病等特殊需要明令禁止的食品的。
食品生产加工小作坊、食品小经营、食品摊贩生产经营食品安全法第三十四条（第九项、第十一项除外）禁止生产经营的食品，或者有前款规定情形的，由市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上十五倍以下罚款；情节严重的，吊销核准证或者收回登记卡。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_0060519ef94d_105 := inBand 10000000 15000000
theorem rule_0060519ef94d_105 (fen : Nat) :
    check_0060519ef94d_105 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_0060519ef94d_105 9999999, check_0060519ef94d_105 10000000, check_0060519ef94d_105 15000000, check_0060519ef94d_105 15000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百零六条　违反本条例规定，在本省行政区域内非法种植转基因玉米、水稻、大豆等粮食作物的，停止发放农业补贴，由县级以上人民政府农业农村主管部门责令铲除、销毁；没有违法所得或者违法所得不足十万元的，可以并处十万元以上二十万元以下罚款；违法所得十万元以上的，可以并处违法所得二倍以上五倍以下罚款。
非法生产、经营转基因粮食作物种子的，由县级以上人民政府农业农村主管部门责令停止生产经营，没收违法所得和种子，吊销种子生产经营许可证；违法生产经营的货值金额不足一万元的，并处一万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
非法为种植者提供转基因粮食作物种子的，由县级以上人民政府农业农村主管部门没收种子，并处一万元以上十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_0060519ef94d_106 := inBand 10000000 20000000
theorem rule_0060519ef94d_106 (fen : Nat) :
    check_0060519ef94d_106 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_0060519ef94d_106 9999999, check_0060519ef94d_106 10000000, check_0060519ef94d_106 20000000, check_0060519ef94d_106 20000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百零七条　违反本条例规定，有下列情形之一的，由市场监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足五千元的，并处五千元以上二万元以下罚款；货值金额五千元以上不足一万元的，并处二万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证：
（一）食品和食品添加剂的标签、说明书不符合本条例第三十四条第一款规定的；
（二）经营转基因食用农产品和食品，未按照规定显著标识的；
（三）餐饮服务提供者使用转基因食品作为食品原料加工食品，未在经营场所显著位置进行明示的。
违反本条例规定，销售转基因食用农产品和食品未设专柜或者专区，或者未在显著位置进行明示的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以五千元以上五万元以下罚款。
食品生产加工小作坊、食品小经营有本条第一款规定情形的，由市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足五千元的，并处二千元以上五千元以下罚款；货值金额五千元以上不足一万元的，并处五千元以上二万元以下罚款；货值金额一万元以上的，并处货值金额二倍以上五倍以下罚款；情节严重的，责令停产停业，直至吊销核准证。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_0060519ef94d_107 := inBand 2000000 5000000
theorem rule_0060519ef94d_107 (fen : Nat) :
    check_0060519ef94d_107 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0060519ef94d_107 1999999, check_0060519ef94d_107 2000000, check_0060519ef94d_107 5000000, check_0060519ef94d_107 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百零八条　违反本条例规定，超出许可经营项目范围从事食品生产经营或者食品添加剂生产活动的，由市场监督管理部门没收违法所得和违法生产经营的食品、食品添加剂以及用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
违反本条例规定，未取得许可从事属于生产许可管理范畴的食品相关产品生产活动，以及在许可的经营场所外举办的保健食品宣传推介活动中，有现场销售保健食品情形的，由市场监督管理部门依照前款规定处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0060519ef94d_108 := inBand 5000000 10000000
theorem rule_0060519ef94d_108 (fen : Nat) :
    check_0060519ef94d_108 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0060519ef94d_108 4999999, check_0060519ef94d_108 5000000, check_0060519ef94d_108 10000000, check_0060519ef94d_108 10000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百零九条　违反本条例规定，有下列情形之一的，由市场监督管理部门或者有关主管部门依据各自职责责令限期改正，给予警告；逾期不改正的，处以一万元以上二万元以下罚款；情节严重的，责令停产停业，直至吊销许可证：
（一）食品生产经营不符合本条例第三十二条第一款第一项至第七项规定；
（二）食品生产者未履行复产报告义务；
（三）销售保健食品、特殊医学用途配方食品和婴幼儿配方食品，未按规定设专柜或者专区，或者未在显著位置进行明示；
（四）销售保健食品未按规定在专柜或者专区显著位置标注消费提示信息；
（五）食品生产经营者未按规定贮存食品添加剂，或者未采用精确的计量工具称量；
（六）餐饮服务提供者采购、贮存、使用亚硝酸盐；
（七）食品、食品添加剂、食品相关产品生产者对出厂检验的产品未留取备检样品或者保存期限不符合本条例第三十六条规定；
（八）经营多个品牌的肉品未按规定分区销售；
（九）食品生产经营者未按本条例规定处置过期变质食品原料；
（十）委托未取得相应生产许可的生产企业生产属于生产许可管理范畴的食品相关产品。
食品生产加工小作坊、食品小经营有前款第二项和第五项至第九项规定情形的，由市场监督管理部门或者有关主管部门依据各自职责责令限期改正，给予警告；逾期不改正的，处以五千元以上二万元以下罚款；情节严重的，责令停产停业，直至吊销核准证。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_0060519ef94d_109 := inBand 1000000 2000000
theorem rule_0060519ef94d_109 (fen : Nat) :
    check_0060519ef94d_109 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_0060519ef94d_109 999999, check_0060519ef94d_109 1000000, check_0060519ef94d_109 2000000, check_0060519ef94d_109 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十二条　违反本条例规定，有下列情形之一的，由市场监督管理部门和卫生健康行政部门根据各自职责分工，责令限期改正，给予警告；逾期不改正的，处以五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证：
（一）食品经营者销售实行注册或者备案管理的保健食品、特殊医学用途配方食品、婴幼儿配方乳粉和婴幼儿配方液态乳的，未按规定查验产品注册证书或者备案凭证并留存复印件、未核对产品标签标注内容；
（二）食品生产经营企业未组织对职工进行食品安全知识培训，未对食品安全总监、食品安全员等食品安全管理人员进行考核；
（三）从事接触直接入口食品工作的食品生产经营人员、送餐人员，以及从事直接接触食品相关产品和餐具、饮具集中消毒的生产人员未按规定每年进行健康检查，并取得健康证明后上岗，或者上岗工作时，未将健康证明随身携带或者存放在生产经营场所；
（四）食品、食品添加剂生产经营者未查验初次交易的食品供货者的营业执照和生产经营许可证；
（五）食品、食品添加剂经营者采购食品、食品添加剂未索要购货凭证和食品、食品添加剂质量合格证明文件；
（六）食品、食品添加剂、食品相关产品生产企业和食品批发企业、食品添加剂经营者未按规定建立并执行销售记录制度；
（七）食品生产经营者未按规定建立并执行食品添加剂使用记录制度。
食品生产加工小作坊、食品小经营有本条第一款第三项至第五项规定情形的，由市场监督管理部门或者有关主管部门责令限期改正，给予警告；逾期不改正的，处以五百元以上五千元以下罚款，情节严重的，责令停产停业，直至吊销核准证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0060519ef94d_112 := inBand 500000 5000000
theorem rule_0060519ef94d_112 (fen : Nat) :
    check_0060519ef94d_112 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0060519ef94d_112 499999, check_0060519ef94d_112 500000, check_0060519ef94d_112 5000000, check_0060519ef94d_112 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十三条　食品集中交易市场开办者、食品柜台出租者和食品展销会、临时性（季节性）餐饮服务活动、附带餐饮服务的大型文体商务活动等举办者，未履行本条例规定的管理义务的，由市场监督管理部门处以五千元以上二万元以下罚款；情节严重的，责令停业，取得许可证的，由原发证机关吊销许可证。使消费者的合法权益受到损害的，应当与食品经营者承担连带责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_0060519ef94d_113 := inBand 500000 2000000
theorem rule_0060519ef94d_113 (fen : Nat) :
    check_0060519ef94d_113 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0060519ef94d_113 499999, check_0060519ef94d_113 500000, check_0060519ef94d_113 2000000, check_0060519ef94d_113 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十四条　违反本条例第四十三条规定，在保健食品宣传推介活动中，对保健食品作虚假宣传的，依照食品安全法第一百四十条规定给予处罚。
违反本条例第四十五条第三款规定，学校、托育机构、养老机构、儿童福利机构、建筑工地等集中用餐单位的食堂以及集中用餐配送单位未按有关规定对每餐食品进行留样的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_0060519ef94d_114 := inBand 500000 3000000
theorem rule_0060519ef94d_114 (fen : Nat) :
    check_0060519ef94d_114 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0060519ef94d_114 499999, check_0060519ef94d_114 500000, check_0060519ef94d_114 3000000, check_0060519ef94d_114 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十五条　违反本条例规定，入网食品经营者、自建网站食品经营者、自动售货设备食品经营者未公示相关信息的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以五千元以上三万元以下罚款。
食品生产加工小作坊、食品小经营有前款规定情形的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以二千元以上一万元以下罚款。
从事入网餐饮服务不具有实体经营门店，或者网络销售的餐饮食品未达到实体经营门店销售的餐饮食品质量标准的，依照相关法律、法规、规章的规定，给予处罚。食品生产加工小作坊、食品小经营不具有实体门店，或者网络销售的餐饮食品未达到实体经营门店销售的餐饮食品质量标准的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，没收违法所得和违法经营的食品，可以没收用于违法生产经营的工具、设备、原料等物品；违法生产的食品货值金额不足二千元的，并处二千元以上一万元以下罚款，货值金额二千元以上的，并处货值金额五倍以上十倍以下罚款。
从事餐饮配送违反本条例第四十六条第二款规定的，依照相关法律、法规、规章的规定，给予处罚。食品生产加工小作坊、食品小经营，违反本条例第四十六条第二款第一项、第二项规定的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以二千元以上一万元以下罚款；违反第四十六条第二款第三项至第五项规定的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_0060519ef94d_115 := inBand 500000 3000000
theorem rule_0060519ef94d_115 (fen : Nat) :
    check_0060519ef94d_115 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0060519ef94d_115 499999, check_0060519ef94d_115 500000, check_0060519ef94d_115 3000000, check_0060519ef94d_115 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十六条　省外食品经营者利用自动设备在本省经营，未按照本条例第五十三条第二款规定报告相关信息的，由市场监督管理部门责令限期改正；逾期不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_0060519ef94d_116 := inBand 100000 1000000
theorem rule_0060519ef94d_116 (fen : Nat) :
    check_0060519ef94d_116 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0060519ef94d_116 99999, check_0060519ef94d_116 100000, check_0060519ef94d_116 1000000, check_0060519ef94d_116 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十七条　违反本条例第五十五条第二款至第四款规定的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0060519ef94d_117 := inBand 1000000 5000000
theorem rule_0060519ef94d_117 (fen : Nat) :
    check_0060519ef94d_117 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0060519ef94d_117 999999, check_0060519ef94d_117 1000000, check_0060519ef94d_117 5000000, check_0060519ef94d_117 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十八条　违反本条例规定，餐具、饮具集中消毒服务单位生产经营活动不符合卫生规范、标准或者要求的，由卫生健康行政部门责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0060519ef94d_118 := inBand 1000000 5000000
theorem rule_0060519ef94d_118 (fen : Nat) :
    check_0060519ef94d_118 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0060519ef94d_118 999999, check_0060519ef94d_118 1000000, check_0060519ef94d_118 5000000, check_0060519ef94d_118 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百二十一条　食用农产品集中交易市场开办者违反本条例第六十八条第一款第一项、第二项规定，未建立健全食品安全管理制度，由市场监督管理部门依照食品安全法第一百二十六条第一款的规定给予处罚。
食用农产品集中交易市场开办者违反本条例第六十八条第一款第三项、第四项、第六项至第八项规定的，由市场监督管理部门责令改正；拒不改正的，处以五千元以上三万元以下罚款。
食用农产品集中交易市场开办者违反本条例第六十八条第一款第五项规定的，由市场监督管理部门责令改正；拒不改正的，处以二千元以上一万元以下罚款。
食用农产品批发市场开办者违反本条例第二十五条第二款规定，未开展食用农产品检验工作或者未履行报告义务的，由市场监督管理部门责令限期改正，没收违法所得，并处五万元以上二十万元以下罚款；造成严重后果的，责令停业，直至由原发证部门吊销许可证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_0060519ef94d_121 := inBand 500000 3000000
theorem rule_0060519ef94d_121 (fen : Nat) :
    check_0060519ef94d_121 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0060519ef94d_121 499999, check_0060519ef94d_121 500000, check_0060519ef94d_121 3000000, check_0060519ef94d_121 3000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百二十二条　食用农产品经营者违反本条例第六十九条第二款规定的，由市场监督管理部门责令限期改正，拒不改正的，处以二千元以上一万元以下罚款。
违反本条例第七十条第二款规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以五千元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_0060519ef94d_122 := inBand 200000 1000000
theorem rule_0060519ef94d_122 (fen : Nat) :
    check_0060519ef94d_122 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0060519ef94d_122 199999, check_0060519ef94d_122 200000, check_0060519ef94d_122 1000000, check_0060519ef94d_122 1000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百二十三条　食品生产加工小作坊、食品小经营未按照规定取得核准证从事食品生产经营活动的，由市场监督管理部门没收违法所得和违法经营的食品，可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足二千元的，并处二千元以上一万元以下罚款；货值金额二千元以上的，并处货值金额五倍以上十倍以下罚款。
食品生产加工小作坊、食品小经营在核准证有效期内生产经营条件不符合本条例第七十二条、第七十三条规定的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，没收违法所得和违法经营的食品，可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足二千元的，并处二千元以上一万元以下罚款；货值金额二千元以上的，并处货值金额五倍以上十倍以下罚款。
违反本条例规定，未取得食品摊贩登记卡，从事食品经营活动的，由有关主管部门责令限期改正，给予警告；逾期不改正的，没收违法所得和违法经营的食品，并处二百元以上五百元以下罚款，可以没收用于违法生产经营的工具、设备、原料等物品。
食品生产加工小作坊、食品小经营超出核准经营范围从事食品经营活动的，依照本条第一款规定处罚。将核准证出租、出借或者以其他形式转让的，由市场监督管理部门没收违法所得，并处五百元以上五千元以下罚款，由原发证部门吊销核准证。
明知未取得核准证仍为其提供经营场所的，由市场监督管理部门没收违法所得，并处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_0060519ef94d_123 := inBand 20000 50000
theorem rule_0060519ef94d_123 (fen : Nat) :
    check_0060519ef94d_123 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_0060519ef94d_123 19999, check_0060519ef94d_123 20000, check_0060519ef94d_123 50000, check_0060519ef94d_123 50001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百二十四条　违反本条例第七十六条和第八十条规定，食品生产加工小作坊生产加工禁止生产的食品种类，食品小经营从事禁止的经营行为的，由市场监督管理部门没收违法所得、违法生产经营的食品，可以没收用于违法生产经营的工具、设备、原料等物品，并处二千元以上二万元以下罚款；情节严重的，责令停产停业，直至吊销核准证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0060519ef94d_124 := inBand 200000 2000000
theorem rule_0060519ef94d_124 (fen : Nat) :
    check_0060519ef94d_124 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0060519ef94d_124 199999, check_0060519ef94d_124 200000, check_0060519ef94d_124 2000000, check_0060519ef94d_124 2000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百二十五条　食品生产加工小作坊、食品小经营违反本条例第七十五条、第七十九条规定的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以二千元以上五千元以下罚款。
校外托管机构食品经营者违反本条例第八十一条第一项规定的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以二千元以上一万元以下罚款。校外托管机构食品经营者违反本条例第八十一条第二项、第三项规定的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处以五千元以上三万元以下罚款。
食品摊贩违反本条例第八十七条第三项至第八项和第八十八条规定，以及未取得健康证明的，由有关主管部门责令限期改正，给予警告；逾期不改正的，处以一百元以上五百元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_0060519ef94d_125 := inBand 200000 500000
theorem rule_0060519ef94d_125 (fen : Nat) :
    check_0060519ef94d_125 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_0060519ef94d_125 199999, check_0060519ef94d_125 200000, check_0060519ef94d_125 500000, check_0060519ef94d_125 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百二十六条　食品生产加工小作坊违反本条例第七十七条、第七十八条规定的，由市场监督管理部门或者有关主管部门责令限期改正，给予警告；逾期不改正的，处以五百元以上五千元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_0060519ef94d_126 := inBand 50000 500000
theorem rule_0060519ef94d_126 (fen : Nat) :
    check_0060519ef94d_126 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_0060519ef94d_126 49999, check_0060519ef94d_126 50000, check_0060519ef94d_126 500000, check_0060519ef94d_126 500001) =
    (false, true, true, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百二十九条　食品生产经营者有下列情形之一的，依照法律、法规的规定从重处罚：
（一）造成严重人体损伤或者造成重大社会影响的；
（二）造成系统性、区域性食品安全风险的；
（三）一年内所生产经营的食品出现两次以上食品安全监督抽检不合格且危害人体健康、生命安全的；
（四）一年内因食品安全违法行为受到过停产停业行政处罚的；
（五）隐匿、伪造或者销毁有关证据材料的；
（六）法律、法规规定的其他从重处罚的情形。
任一情形 · 「食品生产经营者有下列情形之一的，依照法律、法规的规定从重处罚：」
-/
def check_0060519ef94d_129 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0060519ef94d_129 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0060519ef94d_129 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0060519ef94d_129, and_assoc]
example : (check_0060519ef94d_129 false false false false false false, check_0060519ef94d_129 false false false false false true, check_0060519ef94d_129 true false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百三十三条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_0060519ef94d_133 := reached 20260501
theorem rule_0060519ef94d_133 (d : Nat) (h : check_0060519ef94d_133 d) (later : Nat) (le : d ≤ later) :
    check_0060519ef94d_133 later := reached_later h le
example : ¬ check_0060519ef94d_133 20260430 ∧ check_0060519ef94d_133 20260501 := by
  unfold check_0060519ef94d_133 reached
  decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文
第五十条　高速公路管理机构相关负责人和属于国家工作人员的其他责任人，有下列行为之一的，由交通运输行政主管部门依法给予行政处分，对非国家工作人员依据有关规定给予处分：
（一）未按规定进行高速公路养护和清理积冰、积雪的；
（二）违法实施行政许可的；
（三）发现违法行为未依法查处的；
（四）违法扣留、扣押车辆、工具或者使用扣留、扣押的车辆、工具的；
（五）高速公路收费道口不能满足车辆安全、快速通行时，未按规定及时采取应急措施对车辆进行疏导的；
（六）违反规定故意放行遮挡号牌、无号牌、超载和未经批准超限的车辆进入高速公路的；
（七）刁难、勒索和敲诈司乘人员的；
（八）收费未开具合法有效票据的；
（九）擅自关闭服务区或者服务区提供的设施不符合本条例规定的；
（十）玩忽职守、徇私舞弊、滥用职权等其他违法行为。
任一情形 · 「高速公路管理机构相关负责人和属于国家工作人员的其他责任人，有下列行为之一的，由交通运输行政主管部门依法给予行政处分，对非国家工作人员依据有关规定给予处分：」
-/
def check_41a05fc83c29_50 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_41a05fc83c29_50 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_41a05fc83c29_50 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_41a05fc83c29_50, and_assoc]
example : (check_41a05fc83c29_50 false false false false false false false false false false, check_41a05fc83c29_50 false false false false false false false false false true, check_41a05fc83c29_50 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文
第四十三条　在黑土地上禁止下列行为：
（一）建窑、建坟；
（二）擅自建房、挖砂、采石、采矿等；
（三）向黑土地倾倒垃圾；
（四）法律、法规规定的其他禁止行为。
禁止行为 · 「在黑土地上禁止下列行为：」
-/
def check_66727f392d76_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_66727f392d76_43 (x1 x2 x3 x4 : Bool) :
    check_66727f392d76_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_66727f392d76_43, and_assoc]
example : (check_66727f392d76_43 false false false false, check_66727f392d76_43 false false false true, check_66727f392d76_43 true false false false) =
    (false, true, true) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文
第六十九条　违反本条例规定，盗挖、滥挖黑土的，法律、法规已有行政处罚规定的，从其规定；无行政处罚规定的，由县级以上人民政府确定的监督管理部门责令改正，限期恢复原状，并处每立方米五百元以上二千元以下的罚款，有违法所得的，没收违法所得。
违反本条例规定，非法出售黑土的，由县级以上人民政府市场监管、农业农村、自然资源、交通运输等部门按照职责分工没收非法出售的黑土和违法所得，并处每立方米五百元以上五千元以下的罚款；明知是非法出售的黑土而购买的，没收非法购买的黑土，并处货值金额一倍以上三倍以下的罚款；违法加工、违法运输、违法邮寄黑土的，没收加工、运输、邮寄的黑土和违法所得，并处每立方米五百元以上五千元以下的罚款，违法加工、违法运输、违法邮寄的黑土不足一立方米的，处五百元的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_66727f392d76_69 := inBand 50000 200000
theorem rule_66727f392d76_69 (fen : Nat) :
    check_66727f392d76_69 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_66727f392d76_69 49999, check_66727f392d76_69 50000, check_66727f392d76_69 200000, check_66727f392d76_69 200001) =
    (false, true, true, false) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文
第七十条　违反本条例规定，因突发事件造成黑土地污染或者破坏，未立即采取补救措施或者未及时报告的，由县级以上人民政府确定的监督管理部门处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_66727f392d76_70 := inBand 1000000 5000000
theorem rule_66727f392d76_70 (fen : Nat) :
    check_66727f392d76_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_66727f392d76_70 999999, check_66727f392d76_70 1000000, check_66727f392d76_70 5000000, check_66727f392d76_70 5000001) =
    (false, true, true, false) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文
第七十一条　违反本条例规定，建设项目占用黑土地未对耕作层的土壤实施剥离的，由县级以上人民政府自然资源主管部门处每平方米一百元以上二百元以下的罚款；未按照规定的标准对耕作层的土壤实施剥离的，处每平方米五十元以上一百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_66727f392d76_71 := inBand 10000 20000
theorem rule_66727f392d76_71 (fen : Nat) :
    check_66727f392d76_71 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_66727f392d76_71 9999, check_66727f392d76_71 10000, check_66727f392d76_71 20000, check_66727f392d76_71 20001) =
    (false, true, true, false) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文
第七十三条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_66727f392d76_73 := reached 20240301
theorem rule_66727f392d76_73 (d : Nat) (h : check_66727f392d76_73 d) (later : Nat) (le : d ≤ later) :
    check_66727f392d76_73 later := reached_later h le
example : ¬ check_66727f392d76_73 20240229 ∧ check_66727f392d76_73 20240301 := by
  unfold check_66727f392d76_73 reached
  decide

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文
第十四条　违反本条例规定，在观测场周边水平距离1000米范围内修建建筑物、构筑物，或者在观测场周边水平距离3000米范围内新建能源企业、工业企业、规模化畜禽养殖场、生产生活垃圾堆放填埋场以及进行烧炭的，由本底站责令停止违法行为，限期拆除并恢复原状；情节严重的，对经营性单位处以2万元以上5万元以下罚款，对个人处以200元以上3000元以下罚款；逾期拒不拆除并恢复原状的，由本底站依法申请人民法院强制执行；造成损害的，依法承担赔偿责任。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_baa0f220def7_14 := inBand 2000000 5000000
theorem rule_baa0f220def7_14 (fen : Nat) :
    check_baa0f220def7_14 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_baa0f220def7_14 1999999, check_baa0f220def7_14 2000000, check_baa0f220def7_14 5000000, check_baa0f220def7_14 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
