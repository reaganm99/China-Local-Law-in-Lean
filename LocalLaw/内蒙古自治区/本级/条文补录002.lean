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

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第三十六条　新一届嘎查村民委员会产生后，上一届嘎查村民委员会应当在十日内向新一届嘎查村民委员会移交公章、办公设施、财务帐目、经营资产、档案资料以及其他应当交接的事项。工作移交由嘎查村民选举委员会主持，由苏木、乡、民族乡、镇人民政府监督交接。
日数余量 · 「十日内」
-/
def check_701d4899eb57_36 := remaining .day 10
theorem rule_701d4899eb57_36 (used : Nat) :
    (∃ r : Int, check_701d4899eb57_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_701d4899eb57_36 .day 9, check_701d4899eb57_36 .day 10, check_701d4899eb57_36 .day 11, check_701d4899eb57_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第三十七条　嘎查村民对选举程序或者选举结果有异议的，由嘎查村民选举委员会负责调查并在受理之日起十日内依法确认是否有效。
日数余量 · 「十日内」
-/
def check_701d4899eb57_37 := remaining .day 10
theorem rule_701d4899eb57_37 (used : Nat) :
    (∃ r : Int, check_701d4899eb57_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_701d4899eb57_37 .day 9, check_701d4899eb57_37 .day 10, check_701d4899eb57_37 .day 11, check_701d4899eb57_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第四十二条　对符合本办法规定的罢免要求，应当在30日内召开嘎查村民会议，进行投票表决。逾期不召开嘎查村民会议，经苏木、乡、民族乡、镇人民政府调查核实的，可以由苏木、乡、民族乡、镇人民政府召集嘎查村民会议进行投票表决。
罢免嘎查村民委员会副主任、委员的嘎查村民会议，由嘎查村民委员会主任主持。罢免主任或者嘎查村民委员会多数成员时，应当在苏木、乡、民族乡、镇人民政府指导下，由嘎查村民会议推选成立罢免委员会，罢免委员会由五至七人组成，按照法定程序主持召开嘎查村民会议投票表决。
日数余量 · 「30日内」
-/
def check_701d4899eb57_42 := remaining .day 30
theorem rule_701d4899eb57_42 (used : Nat) :
    (∃ r : Int, check_701d4899eb57_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_701d4899eb57_42 .day 29, check_701d4899eb57_42 .day 30, check_701d4899eb57_42 .day 31, check_701d4899eb57_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文
第五十六条　本办法自2026年5月1日起施行。
施行日 · 「本办法自2026年5月1日起施行。」
-/
def check_b5fc6387a56f_56 := reached 20260501
theorem rule_b5fc6387a56f_56 (d : Nat) (h : check_b5fc6387a56f_56 d) (later : Nat) (le : d ≤ later) :
    check_b5fc6387a56f_56 later := reached_later h le
example : ¬ check_b5fc6387a56f_56 20260430 ∧ check_b5fc6387a56f_56 20260501 := by
  unfold check_b5fc6387a56f_56 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文
第五十六条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_19b0aed66228_56 := reached 20260901
theorem rule_19b0aed66228_56 (d : Nat) (h : check_19b0aed66228_56 d) (later : Nat) (le : d ≤ later) :
    check_19b0aed66228_56 later := reached_later h le
example : ¬ check_19b0aed66228_56 20260831 ∧ check_19b0aed66228_56 20260901 := by
  unfold check_19b0aed66228_56 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文
第十三条　孕妇经产前检查有下列情形之一的，应当接受产前诊断：
（一）生育过某种遗传病患儿，或者夫妻一方为某种遗传病患者，或者有家族遗传病史的；
（二）羊水过多或者过少的；
（三）胎儿发育异常或者胎儿可能有畸形的；
（四）孕早期接触过可能导致胎儿先天缺陷物质的；
（五）年龄超过三十五周岁的；
（六）原因不明的多次流产、死胎、死产的；
（七）国家和自治区卫生健康主管部门规定的其他情形。
任一情形 · 「孕妇经产前检查有下列情形之一的，应当接受产前诊断：」
-/
def check_1465f11e94df_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1465f11e94df_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1465f11e94df_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1465f11e94df_13, and_assoc]
example : (check_1465f11e94df_13 false false false false false false false, check_1465f11e94df_13 false false false false false false true, check_1465f11e94df_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文
第二十五条　当事人对婚前医学检查、遗传病诊断、产前诊断的结果有异议的，可以在接到诊断结果之日起十五日内向作出鉴定结论所在地的母婴保健医学技术鉴定委员会提出书面鉴定申请，并提供有关材料。
母婴保健医学技术鉴定委员会应当自收到鉴定申请书之日起三十日内作出鉴定结论，并将书面鉴定结论送达当事人，特殊情况不得超过九十日。
日数余量 · 「十五日内」
-/
def check_1465f11e94df_25 := remaining .day 15
theorem rule_1465f11e94df_25 (used : Nat) :
    (∃ r : Int, check_1465f11e94df_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1465f11e94df_25 .day 14, check_1465f11e94df_25 .day 15, check_1465f11e94df_25 .day 16, check_1465f11e94df_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第十五条　经营者采用网络、电视、电话、邮购等方式销售商品的，应当保证商品的质量、性能、外观等与广告宣传相一致，并按照承诺的时限提供商品。未对提供商品时限作出承诺的，应当自收到消费者汇款之日起三日内交寄商品。
采用以上方式销售商品，消费者有权自收到商品之日起七日内退货，且无需说明理由，但国家法律、法规规定不可退换的商品及根据商品性质并经消费者在购买时确认不宜退货的商品除外。
消费者退回的商品应当完好，消费者基于查验需要而打开商品包装，或者为确认商品的品质、功能而进行合理的调试不影响商品的完好。
经营者应当自收到退回商品之日起七日内返还消费者支付的商品价款。退回商品的运费由消费者承担；经营者和消费者另有约定的，按照约定。
日数余量 · 「自收到消费者汇款之日起三日内」
-/
def check_ea70e8b522a3_15 := remaining .day 3
theorem rule_ea70e8b522a3_15 (used : Nat) :
    (∃ r : Int, check_ea70e8b522a3_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ea70e8b522a3_15 .day 2, check_ea70e8b522a3_15 .day 3, check_ea70e8b522a3_15 .day 4, check_ea70e8b522a3_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第二十八条　从事供水、供电、供热、供气、邮政、电信、公共交通运输、有线电视等公用服务经营者，以及其他依法具有独占地位的经营者，应当按照国家规定或者与消费者的约定提供商品或者服务，不得拒绝消费者的合理要求。
经营者不得违反规定擅自提高收费标准或者增加收费项目；未提供材料的，不得收取材料费；经营者为经营需要而铺设的管线，安装的水表、电表等计量器具，其费用应当由经营者负担。因消费者要求暂停服务的，不得收取暂停手续费，但占用资源或者需要另外提供服务的除外。收取费用时应当按照规定详列计价单位的明细项目。经营者未按照规定出具明细项目收费清单的，消费者有权拒付费用，经营者不得因此停止提供服务。
经营者应当定期对设备进行检查维护。不能正常提供商品或者服务的，应当及时告知消费者。供水、供电、供气、供热等公用服务经营者对消费者有关计量标准和服务标准的投诉，应当自接到投诉之日起七日内查明原因，排除故障，并告知消费者。非因消费者责任造成计量增加、设备损坏、能源消耗的，不得要求消费者承担由此产生的费用。
供水、供电、供气等公用服务经营者应当按照家庭住户的计量装置计量收费，不得规定最低使用限额。
供热单位不得因为部分用户不按时交纳费用而停止向其他用户提供商品或者服务。用户与供热单位可以约定分期交纳供热费用。
日数余量 · 「自接到投诉之日起七日内」
-/
def check_ea70e8b522a3_28 := remaining .day 7
theorem rule_ea70e8b522a3_28 (used : Nat) :
    (∃ r : Int, check_ea70e8b522a3_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ea70e8b522a3_28 .day 6, check_ea70e8b522a3_28 .day 7, check_ea70e8b522a3_28 .day 8, check_ea70e8b522a3_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第三十条　商品房经营者应当在合同中明确列明商品房的地址、建筑结构、面积构成、装饰标准、计价方式、付款方式、配套设施、产权办理等内容。商品房经营者交付消费者的商品房应当与合同约定的一致，并保证商品房的质量达到国家规定的标准。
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
def check_ea70e8b522a3_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ea70e8b522a3_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ea70e8b522a3_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ea70e8b522a3_30, and_assoc]
example : (check_ea70e8b522a3_30 false false false false false false false false, check_ea70e8b522a3_30 false false false false false false false true, check_ea70e8b522a3_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第四十条　经营者对其售出的商品应当承担修理义务，免费修理期限不得少于六个月，但低值易耗商品除外。
经营者承担免费修理责任的，应当自收到修理商品之日起三十日内修复；经营者应当在修理凭证上如实记录每次接受修理的日期、维修所占时间、修理部位、故障原因等情况。
经营者未在三十日内修复的，消费者可以要求更换同型号同规格的商品；经营者未更换的，每延期一日按商品价款千分之二的标准赔偿消费者因延误使用该商品遭受的损失，或者提供同类商品供消费者在维修期间使用；经营者未在九十日内修复的，应当根据消费者要求，负责退货。
商品在免费修理期内修理的，其修理部位，从修复后交付使用之日起重新执行原规定的免费修理期；其他部位的免费修理期应当扣除维修占用的时间。
日数余量 · 「自收到修理商品之日起三十日内」
-/
def check_ea70e8b522a3_40 := remaining .day 30
theorem rule_ea70e8b522a3_40 (used : Nat) :
    (∃ r : Int, check_ea70e8b522a3_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ea70e8b522a3_40 .day 29, check_ea70e8b522a3_40 .day 30, check_ea70e8b522a3_40 .day 31, check_ea70e8b522a3_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第四十二条　经营者提供的商品或者服务有下列情形之一，消费者提出退货、退款、重作要求的，经营者应当依法给予退货、退款、重作：
（一）商品或者服务不合格的；
（二）经营者采取欺诈手段提供商品或者服务的；
（三）商品在国家规定、合同约定或者经营者承诺的保修期内发生质量问题，经营者拒绝修理或者不具备修理能力又不委托他人修理的；
（四）经营者承担免费维修责任的商品，在承诺期内因没有维修点、维修点被撤销等原因无法修理的；
（五）合同约定或者经营者承诺退货、退款的；
（六）在免费修理期内经两次修理仍不能正常使用的；
（七）法律、法规规定应当为消费者退货、退款的其他情形。
任一情形 · 「经营者提供的商品或者服务有下列情形之一，消费者提出退货、退款、重作要求的，经营者应当依法给予退货、退款、重作：」
-/
def check_ea70e8b522a3_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ea70e8b522a3_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ea70e8b522a3_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ea70e8b522a3_42, and_assoc]
example : (check_ea70e8b522a3_42 false false false false false false false, check_ea70e8b522a3_42 false false false false false false true, check_ea70e8b522a3_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第五十二条　消费者就消费者权益争议向消费者权益保护委员会投诉的，消费者权益保护委员会应当在接到投诉后的七个工作日内作出是否受理的决定。不予受理的，应当书面说明理由。
消费者权益保护委员会受理投诉后，应当在六十日内结束调解。消费者要求继续调解的，不受此限。调解可以采用书面或者口头协商的形式。
达成调解协议的，当事人应当履行调解协议。
工作日数余量 · 「七个工作日内」
-/
def check_ea70e8b522a3_52 := remaining .workday 7
theorem rule_ea70e8b522a3_52 (used : Nat) :
    (∃ r : Int, check_ea70e8b522a3_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ea70e8b522a3_52 .workday 6, check_ea70e8b522a3_52 .workday 7, check_ea70e8b522a3_52 .workday 8, check_ea70e8b522a3_52 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第五十三条　有关部门对消费者权益保护委员会就消费者合法权益保护事项提出的查询，应当在十个工作日内作出答复。
工作日数余量 · 「十个工作日内」
-/
def check_ea70e8b522a3_53 := remaining .workday 10
theorem rule_ea70e8b522a3_53 (used : Nat) :
    (∃ r : Int, check_ea70e8b522a3_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ea70e8b522a3_53 .workday 9, check_ea70e8b522a3_53 .workday 10, check_ea70e8b522a3_53 .workday 11, check_ea70e8b522a3_53 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第五十五条　行政管理部门对消费者的申诉或者消费者权益保护委员会转交的投诉，应当在收到申诉或者投诉之日起七个工作日内作出受理或者不予受理的决定，并书面告知申诉人或者消费者权益保护委员会。
行政管理部门决定受理的，应当及时处理。确属经营者责任的，行政管理部门应当责令其负责修理、重作、更换、退货、补足商品数量、退还服务费用，并赔偿消费者的损失。
工作日数余量 · 「七个工作日内」
-/
def check_ea70e8b522a3_55 := remaining .workday 7
theorem rule_ea70e8b522a3_55 (used : Nat) :
    (∃ r : Int, check_ea70e8b522a3_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ea70e8b522a3_55 .workday 6, check_ea70e8b522a3_55 .workday 7, check_ea70e8b522a3_55 .workday 8, check_ea70e8b522a3_55 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第六十条　经营者提供的商品或者服务给消费者造成精神损害的，应当停止侵害，恢复名誉，消除影响，赔礼道歉，并给予精神损害赔偿；有下列情形之一的，应当给予5000元以上的精神损害赔偿：
（一）侮辱或者捏造事实诽谤消费者的；
（二）搜查消费者的身体或者携带的物品的；
（三）限制消费者人身自由的；
（四）给消费者造成其他严重精神损害的。
任一情形 · 「有下列情形之一的，应当给予5000元以上的精神损害赔偿：」
-/
def check_ea70e8b522a3_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ea70e8b522a3_60 (x1 x2 x3 x4 : Bool) :
    check_ea70e8b522a3_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ea70e8b522a3_60, and_assoc]
example : (check_ea70e8b522a3_60 false false false false, check_ea70e8b522a3_60 false false false true, check_ea70e8b522a3_60 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文
第三十二条　违反本办法第十一条、第二十九条规定，药品上市许可持有人、药品生产企业、药品批发企业设立的办事机构或者委派的销售人员进行现货销售活动的，由药品监督管理部门责令改正，没收违法所得，处以10万元以上20万元以下的罚款。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def check_a3bd5ca8520a_32 := inBand 10000000 20000000
theorem rule_a3bd5ca8520a_32 (fen : Nat) :
    check_a3bd5ca8520a_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a3bd5ca8520a_32 9999999, check_a3bd5ca8520a_32 10000000, check_a3bd5ca8520a_32 20000000, check_a3bd5ca8520a_32 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文
第三十三条　违反本办法第十二条第一款、第二款规定，药品上市许可持有人、药品生产企业、药品经营企业和医疗机构没有查验相关材料，或者药品代理销售人员所提供的材料不齐全或者不符合要求而与其进行药品购销活动的，由药品监督管理部门责令限期改正，给予警告；逾期未改正的，处1万元以上5万元以下的罚款；违反本办法第十二条第三款规定，由药品监督管理部门责令药品零售连锁企业相关门店停业整顿，并对药品零售连锁企业总部处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_a3bd5ca8520a_33 := inBand 1000000 5000000
theorem rule_a3bd5ca8520a_33 (fen : Nat) :
    check_a3bd5ca8520a_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3bd5ca8520a_33 999999, check_a3bd5ca8520a_33 1000000, check_a3bd5ca8520a_33 5000000, check_a3bd5ca8520a_33 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第十五条　行政复议申请材料不齐全或者表述不清楚，无法判断行政复议申请是否符合《中华人民共和国行政复议法》第三十条第一款规定的，行政复议机关应当自收到申请之日起五日内书面通知申请人补正。补正通知应当一次性载明下列事项：
（一）行政复议申请书中需要补正的具体内容；
（二）需要补正的其他材料；
（三）补正期限；
（四）逾期未补正的法律后果。
日数余量 · 「自收到申请之日起五日内」
-/
def check_87f5d04844de_15 := remaining .day 5
theorem rule_87f5d04844de_15 (used : Nat) :
    (∃ r : Int, check_87f5d04844de_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_87f5d04844de_15 .day 4, check_87f5d04844de_15 .day 5, check_87f5d04844de_15 .day 6, check_87f5d04844de_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第二十九条　有下列情形之一的，行政复议申请人、第三人可以向上级行政复议机关申请监督：
（一）行政复议机关无正当理由不予受理、驳回申请或者受理后超过行政复议期限不作答复的；
（二）行政复议机关无正当理由中止行政复议的。
任一情形 · 「有下列情形之一的，行政复议申请人、第三人可以向上级行政复议机关申请监督：」
-/
def check_87f5d04844de_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_87f5d04844de_29 (x1 x2 : Bool) :
    check_87f5d04844de_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_87f5d04844de_29]
example : (check_87f5d04844de_29 false false, check_87f5d04844de_29 false true, check_87f5d04844de_29 true false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第三十一条　本办法自2024年7月1日起施行。
施行日 · 「本办法自2024年7月1日起施行。」
-/
def check_87f5d04844de_31 := reached 20240701
theorem rule_87f5d04844de_31 (d : Nat) (h : check_87f5d04844de_31 d) (later : Nat) (le : d ≤ later) :
    check_87f5d04844de_31 later := reached_later h le
example : ¬ check_87f5d04844de_31 20240630 ∧ check_87f5d04844de_31 20240701 := by
  unfold check_87f5d04844de_31 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第十一条　机动车驾驶人、所有人住址或者联系电话等信息变更的，应当在信息变更后的30日内向公安机关交通管理部门备案。
日数余量 · 「30日内」
-/
def check_01492ff1935c_11 := remaining .day 30
theorem rule_01492ff1935c_11 (used : Nat) :
    (∃ r : Int, check_01492ff1935c_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_01492ff1935c_11 .day 29, check_01492ff1935c_11 .day 30, check_01492ff1935c_11 .day 31, check_01492ff1935c_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第二十二条　公安机关交通管理部门应当自违法行为信息录入道路交通违法信息管理系统后30日内，告知当事人拟作出行政处罚决定的事实、理由及依据，并告知当事人依法享有的权利。
告知方式有邮寄、电话、发送手机短信、电子邮件、公告等。告知义务由车辆注册地公安机关交通管理部门履行。
日数余量 · 「30日内」
-/
def check_01492ff1935c_22 := remaining .day 30
theorem rule_01492ff1935c_22 (used : Nat) :
    (∃ r : Int, check_01492ff1935c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_01492ff1935c_22 .day 29, check_01492ff1935c_22 .day 30, check_01492ff1935c_22 .day 31, check_01492ff1935c_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第二十六条　公安机关交通管理部门收到当事人书面复核申请后10日内，对拟作出行政处罚决定的事实、理由及依据进行审查，并作出书面复核结论送达当事人。
日数余量 · 「10日内」
-/
def check_01492ff1935c_26 := remaining .day 10
theorem rule_01492ff1935c_26 (used : Nat) :
    (∃ r : Int, check_01492ff1935c_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_01492ff1935c_26 .day 9, check_01492ff1935c_26 .day 10, check_01492ff1935c_26 .day 11, check_01492ff1935c_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第五十七条　机动车驾驶人有下列行为之一的，处警告并责令改正：
（一）实习期内未粘贴或者悬挂实习标志的；
（二）在车况良好、道路畅通的情况下，驾驶机动车在道路上慢行、停驶，阻碍后车通行的；
（三）在机动车上粘贴、喷涂文字、图案，影响机动车特征及号牌识别的；
（四）婴幼儿乘坐家庭乘用车时未使用安全座椅的。
任一情形 · 「机动车驾驶人有下列行为之一的，处警告并责令改正：」
-/
def check_01492ff1935c_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_01492ff1935c_57 (x1 x2 x3 x4 : Bool) :
    check_01492ff1935c_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_01492ff1935c_57, and_assoc]
example : (check_01492ff1935c_57 false false false false, check_01492ff1935c_57 false false false true, check_01492ff1935c_57 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第六十条　机动车驾驶人有下列行为之一的，处150元罚款：
（一）驾驶机动车违反交通信号灯、交通标志、交通标线指示或者不服从交通警察指挥的；
（二）驾驶机动车在县级以上公安机关交通管理部门规定的禁行时间、路线上行驶的；
（三）违反规定拖带挂车或者牵引车辆的；
（四）单人连续驾驶机动车超过4小时未停车休息或者停车休息时间少于20分钟的；
（五）营运客车驾驶人24小时累计驾驶时间超过8小时，日间连续驾驶时间超过4小时、夜间连续驾驶时间超过2小时未停车休息或者每次停车休息时间少于20分钟的；
（六）特种车辆违反规定使用警报器、标志灯具的；
（七）不避让执行任务的救护车、消防车、工程救险车、警车或者穿插、阻挡的；
（八）学习驾驶人违反指定路线、时间上道路学习驾驶或者使用非教练车上道路驾驶的；
（九）学习驾驶人在道路上学习驾驶时，教练车乘坐与教学无关的人员或者在教练不随车指导下上道路驾驶教练车的；
（十）机动车行驶时遗洒、飘散载运物的；
（十一）违反规定更换发动机、车身、车架的。
任一情形 · 「机动车驾驶人有下列行为之一的，处150元罚款：」
-/
def check_01492ff1935c_60 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_01492ff1935c_60 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_01492ff1935c_60 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_01492ff1935c_60, and_assoc]
example : (check_01492ff1935c_60 false false false false false false false false false false false, check_01492ff1935c_60 false false false false false false false false false false true, check_01492ff1935c_60 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第六十二条　在高速公路或者城市快速路上，机动车驾驶人有下列行为之一的，处100元罚款：
（一）从匝道进入或者驶离高速公路、城市快速路时违反规定使用灯光的；
（二）通过施工作业路段，不减速行驶的；
（三）违反规定变更车道的；
（四）骑、轧车行道分界线或者在路肩上行驶的；
（五）机动车行驶时，不使用安全带的；
（六）正常情况下低于规定最低时速行驶的；
（七）低能见度气象条件下违反规定速度行驶的；
（八）没有正确设置故障车警告标志牌的。
任一情形 · 「在高速公路或者城市快速路上，机动车驾驶人有下列行为之一的，处100元罚款：」
-/
def check_01492ff1935c_62 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_01492ff1935c_62 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_01492ff1935c_62 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_01492ff1935c_62, and_assoc]
example : (check_01492ff1935c_62 false false false false false false false false, check_01492ff1935c_62 false false false false false false false true, check_01492ff1935c_62 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第六十三条　在高速公路或者城市快速路上，机动车驾驶人有下列行为之一的，处200元罚款：
（一）驾驶禁止驶入高速公路、城市快速路的机动车驶入的；
（二）机动车发生故障或者事故，车上人员未迅速转移到安全地带的；
（三）倒车、逆行、穿越中央分隔带掉头或者在车道内停车的；
（四）试车或者学习驾驶机动车的；
（五）载货汽车车厢内载人的；
（六）违反规定拖曳、牵引故障车、肇事车的；
（七）驾驶两轮摩托车载人的；
（八）实习期内上高速公路行驶，未由持相应或者更高准驾车型驾驶证三年以上驾驶人陪同的。
任一情形 · 「在高速公路或者城市快速路上，机动车驾驶人有下列行为之一的，处200元罚款：」
-/
def check_01492ff1935c_63 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_01492ff1935c_63 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_01492ff1935c_63 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_01492ff1935c_63, and_assoc]
example : (check_01492ff1935c_63 false false false false false false false false, check_01492ff1935c_63 false false false false false false false true, check_01492ff1935c_63 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文
第十三条　申请举行集会、游行、示威，有下列情形之一的，不予许可：
(一)反对宪法所确定的基本原则的；
(二)危害国家统一、主权和领土完整的；
(三)破坏民族团结、煽动民族分裂的；
(四)有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_c1c170cfee18_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c1c170cfee18_13 (x1 x2 x3 x4 : Bool) :
    check_c1c170cfee18_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c1c170cfee18_13, and_assoc]
example : (check_c1c170cfee18_13 false false false false, check_c1c170cfee18_13 false false false true, check_c1c170cfee18_13 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文
第五十三条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_96cd3e3aa08c_53 := reached 20230301
theorem rule_96cd3e3aa08c_53 (d : Nat) (h : check_96cd3e3aa08c_53 d) (later : Nat) (le : d ≤ later) :
    check_96cd3e3aa08c_53 later := reached_later h le
example : ¬ check_96cd3e3aa08c_53 20230228 ∧ check_96cd3e3aa08c_53 20230301 := by
  unfold check_96cd3e3aa08c_53 reached
  decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第十九条　投诉举报事项不属于工会劳动法律监督范围或者已经进入行政执法、仲裁、诉讼程序的，工会劳动法律监督委员会或者工会劳动法律监督员不予受理，并于接到投诉举报之日起五个工作日内书面告知实名投诉举报人。
工作日数余量 · 「五个工作日内」
-/
def check_2def0354ec73_19 := remaining .workday 5
theorem rule_2def0354ec73_19 (used : Nat) :
    (∃ r : Int, check_2def0354ec73_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2def0354ec73_19 .workday 4, check_2def0354ec73_19 .workday 5, check_2def0354ec73_19 .workday 6, check_2def0354ec73_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第二十条　工会劳动法律监督委员会或者工会劳动法律监督员应当于接到投诉举报之日起三十个工作日内完成调查；可以进行现场调查，有权向有关人员了解情况，查阅、复制相关资料，用人单位应当予以配合。
经过调查发现用人单位不存在违反劳动法律法规、侵害职工合法权益行为的，应当向投诉举报人说明情况；认为用人单位存在违反劳动法律法规、侵害职工合法权益行为的，应当根据职工和用人单位意愿，组织双方沟通，协商解决。
现场调查应当由二名以上工会劳动法律监督员进行，并出示《工会劳动法律监督员证》。
工作日数余量 · 「三十个工作日内」
-/
def check_2def0354ec73_20 := remaining .workday 30
theorem rule_2def0354ec73_20 (used : Nat) :
    (∃ r : Int, check_2def0354ec73_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_2def0354ec73_20 .workday 29, check_2def0354ec73_20 .workday 30, check_2def0354ec73_20 .workday 31, check_2def0354ec73_20 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第二十一条　工会劳动法律监督委员会或者工会劳动法律监督员对用人单位违反劳动法律法规、侵害职工合法权益的行为，经协商双方无法达成一致意见的，向本级工会或者上级工会劳动法律监督委员会报告，由本级或者上级工会在事实清楚、证据确凿的情况下，向用人单位发出《工会劳动法律监督提示函》，用人单位在收到《工会劳动法律监督提示函》之日起十个工作日内应当作出书面说明。
经《工会劳动法律监督提示函》提示或者协商无效的，由其所属工会或者上级工会向用人单位发出《工会劳动法律监督意见书》。
工作日数余量 · 「十个工作日内」
-/
def check_2def0354ec73_21 := remaining .workday 10
theorem rule_2def0354ec73_21 (used : Nat) :
    (∃ r : Int, check_2def0354ec73_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2def0354ec73_21 .workday 9, check_2def0354ec73_21 .workday 10, check_2def0354ec73_21 .workday 11, check_2def0354ec73_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第二十二条　用人单位应当在收到《工会劳动法律监督意见书》之日起三十个工作日内，向发出意见书的工会作出书面答复，说明情况并提出整改措施。
工作日数余量 · 「三十个工作日内」
-/
def check_2def0354ec73_22 := remaining .workday 30
theorem rule_2def0354ec73_22 (used : Nat) :
    (∃ r : Int, check_2def0354ec73_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_2def0354ec73_22 .workday 29, check_2def0354ec73_22 .workday 30, check_2def0354ec73_22 .workday 31, check_2def0354ec73_22 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第二十三条　用人单位有下列情形之一的，旗县级以上地方工会、产业工会可以向同级人民政府人力资源社会保障等相关部门发出《工会劳动法律监督建议书》，并移交有关材料：
（一）拒绝接收《工会劳动法律监督意见书》的；
（二）无正当理由未在规定时限内作出书面答复的；
（三）答复不适当、不真实或者无正当理由拒不整改的。
任一情形 · 「用人单位有下列情形之一的，旗县级以上地方工会、产业工会可以向同级人民政府人力资源社会保障等相关部门发出《工会劳动法律监督建议书》，并移交有关材料：」
-/
def check_2def0354ec73_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2def0354ec73_23 (x1 x2 x3 : Bool) :
    check_2def0354ec73_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2def0354ec73_23, and_assoc]
example : (check_2def0354ec73_23 false false false, check_2def0354ec73_23 false false true, check_2def0354ec73_23 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第二十六条　工会劳动法律监督委员会或者工会劳动法律监督员应当在结案后的十个工作日内向实名投诉举报人反馈处理情况。
工作日数余量 · 「十个工作日内」
-/
def check_2def0354ec73_26 := remaining .workday 10
theorem rule_2def0354ec73_26 (used : Nat) :
    (∃ r : Int, check_2def0354ec73_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2def0354ec73_26 .workday 9, check_2def0354ec73_26 .workday 10, check_2def0354ec73_26 .workday 11, check_2def0354ec73_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第三十四条　用人单位有下列情形之一的，由旗县级以上人民政府人力资源社会保障行政部门责令限期改正；逾期不改正的，处2000元以上2万元以下罚款：
（一）拒绝或者阻挠工会依法实施劳动法律监督的；
（二）无正当理由拒绝提供相关资料的；
（三）隐瞒事实真相，伪造、隐匿、毁灭相关证据资料的。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_2def0354ec73_34 := inBand 200000 2000000
theorem rule_2def0354ec73_34 (fen : Nat) :
    check_2def0354ec73_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2def0354ec73_34 199999, check_2def0354ec73_34 200000, check_2def0354ec73_34 2000000, check_2def0354ec73_34 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文
第八十六条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_2f8fc2b24433_86 := reached 20230901
theorem rule_2f8fc2b24433_86 (d : Nat) (h : check_2f8fc2b24433_86 d) (later : Nat) (le : d ≤ later) :
    check_2f8fc2b24433_86 later := reached_later h le
example : ¬ check_2f8fc2b24433_86 20230831 ∧ check_2f8fc2b24433_86 20230901 := by
  unfold check_2f8fc2b24433_86 reached
  decide

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文
第七十九条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_27724aaca072_79 := reached 20230901
theorem rule_27724aaca072_79 (d : Nat) (h : check_27724aaca072_79 d) (later : Nat) (le : d ≤ later) :
    check_27724aaca072_79 later := reached_later h le
example : ¬ check_27724aaca072_79 20230831 ∧ check_27724aaca072_79 20230901 := by
  unfold check_27724aaca072_79 reached
  decide

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文
第七十九条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_ef5c8663406c_79 := reached 20230901
theorem rule_ef5c8663406c_79 (d : Nat) (h : check_ef5c8663406c_79 d) (later : Nat) (le : d ≤ later) :
    check_ef5c8663406c_79 later := reached_later h le
example : ¬ check_ef5c8663406c_79 20230831 ∧ check_ef5c8663406c_79 20230901 := by
  unfold check_ef5c8663406c_79 reached
  decide

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文
第九十九条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_32c322bcd58d_99 := reached 20230901
theorem rule_32c322bcd58d_99 (d : Nat) (h : check_32c322bcd58d_99 d) (later : Nat) (le : d ≤ later) :
    check_32c322bcd58d_99 later := reached_later h le
example : ¬ check_32c322bcd58d_99 20230831 ∧ check_32c322bcd58d_99 20230901 := by
  unfold check_32c322bcd58d_99 reached
  decide

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文
第十三条　在引绰济辽工程管理范围内，禁止实施下列行为：
（一）爆破、打井、采矿、取土、钻探、挖掘等；
（二）侵占、损毁引绰济辽工程建筑物、构筑物以及相关设施；
（三）建设影响引绰济辽工程安全运行的建筑物、构筑物和其他设施；
（四）法律、法规规定的其他禁止性行为。
禁止行为 · 「在引绰济辽工程管理范围内，禁止实施下列行为：」
-/
def check_41255d3280e0_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_41255d3280e0_13 (x1 x2 x3 x4 : Bool) :
    check_41255d3280e0_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_41255d3280e0_13, and_assoc]
example : (check_41255d3280e0_13 false false false false, check_41255d3280e0_13 false false false true, check_41255d3280e0_13 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文
第二十六条　违反本条例规定，在引绰济辽工程管理范围内有下列行为之一的，由旗县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处1万元以上5万元以下罚款；给他人造成损失的，依法承担赔偿责任；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）爆破、打井、采矿、取土、钻探、挖掘；
（二）侵占、损毁引绰济辽工程建筑物、构筑物以及相关设施。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_41255d3280e0_26 := inBand 1000000 5000000
theorem rule_41255d3280e0_26 (fen : Nat) :
    check_41255d3280e0_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_41255d3280e0_26 999999, check_41255d3280e0_26 1000000, check_41255d3280e0_26 5000000, check_41255d3280e0_26 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文
第二十八条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_41255d3280e0_28 := reached 20250901
theorem rule_41255d3280e0_28 (d : Nat) (h : check_41255d3280e0_28 d) (later : Nat) (le : d ≤ later) :
    check_41255d3280e0_28 later := reached_later h le
example : ¬ check_41255d3280e0_28 20250831 ∧ check_41255d3280e0_28 20250901 := by
  unfold check_41255d3280e0_28 reached
  decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文
第三十六条　应征公民拒绝、逃避征集服现役的，由旗县级人民政府责令限期改正；逾期不改正的，由旗县级人民政府强制其履行兵役义务，并处以2000元以上2万元以下罚款。
有前款行为拒不改正的，不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_d6f02c8458f9_36 := inBand 200000 2000000
theorem rule_d6f02c8458f9_36 (fen : Nat) :
    check_d6f02c8458f9_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d6f02c8458f9_36 199999, check_d6f02c8458f9_36 200000, check_d6f02c8458f9_36 2000000, check_d6f02c8458f9_36 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文
第三十七条　新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队，被军队除名、开除军籍或者被依法追究刑事责任的，由旗县级人民政府依照本条例第三十六条第二款的规定处罚；其中，被军队除名的，并处以入伍当地当年义务兵家庭优待金两倍以上五倍以下罚款。
明知是逃离部队的军人而招录、聘用的，由旗县级人民政府责令改正，并处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_d6f02c8458f9_37 := inBand 1000000 3000000
theorem rule_d6f02c8458f9_37 (fen : Nat) :
    check_d6f02c8458f9_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d6f02c8458f9_37 999999, check_d6f02c8458f9_37 1000000, check_d6f02c8458f9_37 3000000, check_d6f02c8458f9_37 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文
第四十一条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_d6f02c8458f9_41 := reached 20260701
theorem rule_d6f02c8458f9_41 (d : Nat) (h : check_d6f02c8458f9_41 d) (later : Nat) (le : d ≤ later) :
    check_d6f02c8458f9_41 later := reached_later h le
example : ¬ check_d6f02c8458f9_41 20260630 ∧ check_d6f02c8458f9_41 20260701 := by
  unfold check_d6f02c8458f9_41 reached
  decide

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文
第一百零一条　旗县级以上人民政府应当优化教育教学评价标准和体系，禁止下列行为：
（一）下达升学指标或者以中高考升学率考核下一级政府、教育部门、学校和教师；
（二）将升学率与学校工程项目、经费分配、评优评先等挂钩；
（三）通过任何形式以中高考成绩为标准奖励教师和学生；
（四）公布、宣传、炒作中高考“状元”和升学率。
禁止行为 · 「旗县级以上人民政府应当优化教育教学评价标准和体系，禁止下列行为：」
-/
def check_b3f9693070ff_101 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b3f9693070ff_101 (x1 x2 x3 x4 : Bool) :
    check_b3f9693070ff_101 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b3f9693070ff_101, and_assoc]
example : (check_b3f9693070ff_101 false false false false, check_b3f9693070ff_101 false false false true, check_b3f9693070ff_101 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文
第七十七条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_dcd531c30732_77 := reached 20240701
theorem rule_dcd531c30732_77 (d : Nat) (h : check_dcd531c30732_77 d) (later : Nat) (le : d ≤ later) :
    check_dcd531c30732_77 later := reached_later h le
example : ¬ check_dcd531c30732_77 20240630 ∧ check_dcd531c30732_77 20240701 := by
  unfold check_dcd531c30732_77 reached
  decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文
第四十七条　违反本条例规定，在城市建成区随意攀折树枝、采摘花果、踩踏草坪的，由城市管理综合执法部门责令改正；拒不改正的，处100元以上1000元以下的罚款；造成财产损害的，依法承担赔偿责任。
罚款区间 · 「100元以上1000元以下的罚款」
-/
def check_65c2a0754ffb_47 := inBand 10000 100000
theorem rule_65c2a0754ffb_47 (fen : Nat) :
    check_65c2a0754ffb_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_65c2a0754ffb_47 9999, check_65c2a0754ffb_47 10000, check_65c2a0754ffb_47 100000, check_65c2a0754ffb_47 100001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文
第五十条　违反本条例规定，共享自行车、电动车承租人和出租人有以下情形的，按照下列规定处理：
（一）承租人未规范停放车辆，妨碍其他车辆和行人通行的，由公安机关交通管理部门责令改正；拒不改正的，处50元罚款；
（二）承租人丢弃、毁坏或者非法占有车辆及相关设施，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
（三）出租人向社会投放车辆未有效履行管理职责，造成乱停乱放问题严重的，由城市管理综合执法部门约谈企业负责人，责令限期改正；逾期不改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_65c2a0754ffb_50 := inBand 1000000 3000000
theorem rule_65c2a0754ffb_50 (fen : Nat) :
    check_65c2a0754ffb_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_65c2a0754ffb_50 999999, check_65c2a0754ffb_50 1000000, check_65c2a0754ffb_50 3000000, check_65c2a0754ffb_50 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文
第五十一条　违反本条例规定，在住宅小区物业管理区域内从建筑物中抛掷物品的，由城市管理综合执法部门责令改正，处50元以上500元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；造成他人人身、财产损害的，依法承担相应的责任。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_65c2a0754ffb_51 := inBand 5000 50000
theorem rule_65c2a0754ffb_51 (fen : Nat) :
    check_65c2a0754ffb_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_65c2a0754ffb_51 4999, check_65c2a0754ffb_51 5000, check_65c2a0754ffb_51 50000, check_65c2a0754ffb_51 50001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文
第五十二条　违反本条例规定，在住宅小区物业管理区域停放车辆有下列情形之一的，由城市管理综合执法部门责令改正；拒不改正的，处50元以上200元以下罚款：
（一）堵塞他人车库；
（二）占用他人停车位；
（三）在规定区域外停放车辆，妨碍其他车辆和行人正常通行。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_65c2a0754ffb_52 := inBand 5000 20000
theorem rule_65c2a0754ffb_52 (fen : Nat) :
    check_65c2a0754ffb_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_65c2a0754ffb_52 4999, check_65c2a0754ffb_52 5000, check_65c2a0754ffb_52 20000, check_65c2a0754ffb_52 20001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文
第五十三条　违反本条例规定，在城市建成区饲养犬只有以下情形的，按照下列规定处理：
（一）携犬出户时未由完全民事行为能力人用束犬链（绳）牵领、未主动避让他人、未及时清理粪便的，由公安机关或者城市管理综合执法部门责令改正；拒不改正的，处50元以上500元以下罚款；
（二）携犬（导盲犬、搜救犬等工作犬除外）乘坐公共交通工具，或者进入室内公共场所及设有禁止动物进入标志的室外公共场所的，由公安机关或者城市管理综合执法部门责令改正；拒不改正的，处100元以上1000元以下罚款；
（三）虐待、遗弃犬只的，由公安机关予以警告；情节严重的，处500元以上3000元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_65c2a0754ffb_53 := inBand 5000 50000
theorem rule_65c2a0754ffb_53 (fen : Nat) :
    check_65c2a0754ffb_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_65c2a0754ffb_53 4999, check_65c2a0754ffb_53 5000, check_65c2a0754ffb_53 50000, check_65c2a0754ffb_53 50001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文
第五十四条　违反本条例规定，物业服务企业或者其他管理人有下列情形之一的，由住房和城乡建设主管部门或者城市管理综合执法部门责令改正，处1000元以上5000元以下罚款：
（一）在不文明行为发生前未进行宣传和警示并采取必要的安全保障措施；
（二）对发生的不文明行为未及时予以劝阻、制止；
（三）对拒不改正的不文明行为未及时向有关行政执法部门报告，并协助取证。
任一情形 · 「违反本条例规定，物业服务企业或者其他管理人有下列情形之一的，由住房和城乡建设主管部门或者城市管理综合执法部门责令改正，处1000元以上5000元以下罚款：」
-/
def check_65c2a0754ffb_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_65c2a0754ffb_54 (x1 x2 x3 : Bool) :
    check_65c2a0754ffb_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_65c2a0754ffb_54, and_assoc]
example : (check_65c2a0754ffb_54 false false false, check_65c2a0754ffb_54 false false true, check_65c2a0754ffb_54 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文
第五十三条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_7a8372014cb8_53 := reached 20261101
theorem rule_7a8372014cb8_53 (d : Nat) (h : check_7a8372014cb8_53 d) (later : Nat) (le : d ≤ later) :
    check_7a8372014cb8_53 later := reached_later h le
example : ¬ check_7a8372014cb8_53 20261031 ∧ check_7a8372014cb8_53 20261101 := by
  unfold check_7a8372014cb8_53 reached
  decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文
第三十二条　旅游经营者及从业人员不得有下列行为：
(一)组织、举办或者参与损害国家利益、民族团结和违反社会公德的活动；
(二)制作、发布虚假旅游信息，对服务范围、内容标准等作虚假宣传；
(三)强制、纠缠、诱骗旅游者购买商品或者接受服务；
(四)法律、法规禁止的其他行为。
禁止行为 · 「旅游经营者及从业人员不得有下列行为：」
-/
def check_0a3696357db0_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0a3696357db0_32 (x1 x2 x3 x4 : Bool) :
    check_0a3696357db0_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0a3696357db0_32, and_assoc]
example : (check_0a3696357db0_32 false false false false, check_0a3696357db0_32 false false false true, check_0a3696357db0_32 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文
第五十三条　边境旅游团队的旅游活动应当由旅行社委派的领队安排。
从事边境旅游领队业务，应当符合下列条件：
(一)取得导游证；
(二)具有大专以上学历；
(三)具有必要的外语能力；
(四)具有两年以上旅游从业经历；
(五)具有履行领队职责的能力；
(六)与委派其从事领队业务的旅行社签订劳动合同。
全部条件 · 「从事边境旅游领队业务，应当符合下列条件：」
-/
def check_0a3696357db0_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_0a3696357db0_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0a3696357db0_53 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_0a3696357db0_53, and_assoc]
example : (check_0a3696357db0_53 true true true true true true, check_0a3696357db0_53 true true true true true false, check_0a3696357db0_53 false true true true true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文
第六十六条　旅游经营者违反本条例第三十四条第二款规定，超越认定或者评定的服务质量等级进行宣传，或者未经认定、评定使用相关的等级标志和称谓的，由旅游主管部门或者其他有关部门责令改正，并处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0a3696357db0_66 := inBand 500000 5000000
theorem rule_0a3696357db0_66 (fen : Nat) :
    check_0a3696357db0_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0a3696357db0_66 499999, check_0a3696357db0_66 500000, check_0a3696357db0_66 5000000, check_0a3696357db0_66 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文
第六十七条　违反本条例第三十六条规定，通过网络经营旅行社业务未在网站主页显著位置公开营业执照、经营许可证信息的，由工商行政管理部门予以警告，责令改正；拒不改正的，处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_0a3696357db0_67 := inBand 100000 1000000
theorem rule_0a3696357db0_67 (fen : Nat) :
    check_0a3696357db0_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0a3696357db0_67 99999, check_0a3696357db0_67 100000, check_0a3696357db0_67 1000000, check_0a3696357db0_67 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文
第六十八条　旅行社违反本条例第四十三条规定，选择未办理工商登记或者未投保相应责任保险的景区安排骑马、乘驼、漂流、沙漠冲浪、高山滑雪等具有危险性旅游活动的，由旅游主管部门责令改正，没收违法所得，并处5000元以上2万元以下罚款；违法所得5万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处2000元以上1万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_0a3696357db0_68 := inBand 500000 2000000
theorem rule_0a3696357db0_68 (fen : Nat) :
    check_0a3696357db0_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0a3696357db0_68 499999, check_0a3696357db0_68 500000, check_0a3696357db0_68 2000000, check_0a3696357db0_68 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文
第十条　设置、使用无线电台(站)应当具备下列条件：
（一）已取得无线电频率使用权；
（二）符合无线电台（站）址规划；
（三）无线电发射设备符合国家标准，并取得国家无线电发射设备型号核准代码；
（四）操作人员熟悉无线电管理的有关规定，并具有相应的业务技能和操作资格；
（五）无线电网络设计合理，无线电台(站)工作环境安全可靠；
（六）设台(站)单位或者个人有相应的管理制度；
（七）法律、行政法规规定的其他条件。
全部条件 · 「设置、使用无线电台(站)应当具备下列条件：」
-/
def check_d214ececace4_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_d214ececace4_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d214ececace4_10 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_d214ececace4_10, and_assoc]
example : (check_d214ececace4_10 true true true true true true true, check_d214ececace4_10 true true true true true true false, check_d214ececace4_10 false true true true true true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文
第三十六条　违反本条例规定，有下列行为之一的，由无线电管理机构责令改正，有违法所得的没收违法所得；拒不改正的，处1000元以上1万元以下罚款：
（一）为蓝牙设备、模型无线电遥控设备、无线局域网设备等微功率短距离无线电发射设备加装发射天线或者射频功率放大器的；
（二）为擅自设置、使用无线电台（站）提供设备、场所、电源等便利条件的。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_d214ececace4_36 := inBand 100000 1000000
theorem rule_d214ececace4_36 (fen : Nat) :
    check_d214ececace4_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d214ececace4_36 99999, check_d214ececace4_36 100000, check_d214ececace4_36 1000000, check_d214ececace4_36 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文
第三十七条　违反本条例规定，擅自设置、使用无线电台(站)的，由无线电管理机构责令改正，没收从事违法活动的设备和违法所得，可以并处5万元以下罚款；拒不改正的，并处5万元以上20万元以下罚款；擅自设置、使用无线电台(站)从事诈骗等违法活动，尚不构成犯罪的，并处20万元以上50万元以下罚款。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_d214ececace4_37 := inBand 5000000 20000000
theorem rule_d214ececace4_37 (fen : Nat) :
    check_d214ececace4_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d214ececace4_37 4999999, check_d214ececace4_37 5000000, check_d214ececace4_37 20000000, check_d214ececace4_37 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文
第四十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_98fb0441b9e6_45 := reached 20250501
theorem rule_98fb0441b9e6_45 (d : Nat) (h : check_98fb0441b9e6_45 d) (later : Nat) (le : d ≤ later) :
    check_98fb0441b9e6_45 later := reached_later h le
example : ¬ check_98fb0441b9e6_45 20250430 ∧ check_98fb0441b9e6_45 20250501 := by
  unfold check_98fb0441b9e6_45 reached
  decide

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文
第七十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_061993441a02_76 := reached 20260101
theorem rule_061993441a02_76 (d : Nat) (h : check_061993441a02_76 d) (later : Nat) (le : d ≤ later) :
    check_061993441a02_76 later := reached_later h le
example : ¬ check_061993441a02_76 20251231 ∧ check_061993441a02_76 20260101 := by
  unfold check_061993441a02_76 reached
  decide

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文
第四十二条　违反本条例规定，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反规定建设、购置、租用、借用、配备、维修、装修办公用房或者擅自出租、出借和改变办公用房使用功能的；
（二）违反规定配备、更新、使用和处置公务用车的；
（三）违反规定擅自扩大或者缩小绿地面积、脱离实际栽种名贵树木花草、铺张浪费提高养护标准的；
（四）违反本条例规定的其他行为。
任一情形 · 「违反本条例规定，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_aee5d3896f66_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_aee5d3896f66_42 (x1 x2 x3 x4 : Bool) :
    check_aee5d3896f66_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_aee5d3896f66_42, and_assoc]
example : (check_aee5d3896f66_42 false false false false, check_aee5d3896f66_42 false false false true, check_aee5d3896f66_42 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文
第四十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_aee5d3896f66_45 := reached 20250101
theorem rule_aee5d3896f66_45 (d : Nat) (h : check_aee5d3896f66_45 d) (later : Nat) (le : d ≤ later) :
    check_aee5d3896f66_45 later := reached_later h le
example : ¬ check_aee5d3896f66_45 20241231 ∧ check_aee5d3896f66_45 20250101 := by
  unfold check_aee5d3896f66_45 reached
  decide

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文
第二十四条　违反本条例规定，侵占、破坏自治区种质资源，擅自采集或者采伐自治区重点保护的天然林木种质资源的，由旗县级以上人民政府林业和草原主管部门责令停止违法行为，没收种质资源和违法所得，并处5000元以上5万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_740fc5c5dd7d_24 := inBand 500000 5000000
theorem rule_740fc5c5dd7d_24 (fen : Nat) :
    check_740fc5c5dd7d_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_740fc5c5dd7d_24 499999, check_740fc5c5dd7d_24 500000, check_740fc5c5dd7d_24 5000000, check_740fc5c5dd7d_24 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文
第十七条　违反本规定第六条第二项规定，使用假冒伪劣原材料、废旧零部件进行生产、加工、制作、组装机动车辆和其他不符合人体健康、人身和财产安全标准的商品的，或者违反第七项规定，被当场查获制假工具、设备、原辅材料、包装物、成品或者半成品的，由旗县级以上人民政府市场监督管理部门责令改正，没收假冒伪劣商品，有违法所得的，除依法应当退赔的外，应当予以没收并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_2593753e4812_17 := inBand 1000000 3000000
theorem rule_2593753e4812_17 (fen : Nat) :
    check_2593753e4812_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2593753e4812_17 999999, check_2593753e4812_17 1000000, check_2593753e4812_17 3000000, check_2593753e4812_17 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文
第十八条　违反本规定第七条规定，使用假冒伪劣商品为经营者和消费者提供服务，或者作为有奖销售活动奖品和促销活动赠品的，由旗县级以上人民政府市场监督管理部门责令改正，没收假冒伪劣商品，有违法所得的，除依法应当退赔的外，应当予以没收并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_2593753e4812_18 := inBand 1000000 3000000
theorem rule_2593753e4812_18 (fen : Nat) :
    check_2593753e4812_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2593753e4812_18 999999, check_2593753e4812_18 1000000, check_2593753e4812_18 3000000, check_2593753e4812_18 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文
第二十条　市场监督管理部门对查处生产、销售假冒伪劣商品行为作出的行政处罚决定应当进行公示。
公开的行政处罚决定被依法变更、撤销、确认违法或者确认无效的，行政机关应当在三日内撤回行政处罚决定信息并公开说明理由。
日数余量 · 「三日内」
-/
def check_2593753e4812_20 := remaining .day 3
theorem rule_2593753e4812_20 (used : Nat) :
    (∃ r : Int, check_2593753e4812_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2593753e4812_20 .day 2, check_2593753e4812_20 .day 3, check_2593753e4812_20 .day 4, check_2593753e4812_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文
第十七条　地方标准起草单位应当根据各方意见对地方标准进行修改完善后，与编制说明、征求意见采纳情况等材料以及有关行政主管部门的意见一并报送标准化行政主管部门技术审查。
地方标准起草单位应当将根据技术审查意见修改完善的地方标准，与技术审查意见处理情况及前款规定的需要报送的其他材料一并报送立项的标准化行政主管部门审核。
标准化行政主管部门应当自收到报批材料之日起三十日内对地方标准制定程序合法性、材料完整性和编写规范性进行审核。审核通过的，予以批准、编号并发布；审核不通过的，应当书面说明理由。
日数余量 · 「自收到报批材料之日起三十日内」
-/
def check_b8d13eb8ca14_17 := remaining .day 30
theorem rule_b8d13eb8ca14_17 (used : Nat) :
    (∃ r : Int, check_b8d13eb8ca14_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b8d13eb8ca14_17 .day 29, check_b8d13eb8ca14_17 .day 30, check_b8d13eb8ca14_17 .day 31, check_b8d13eb8ca14_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文
第二十一条　涉及国家秘密的档案的管理和利用，密级的变更和解密，应当依照有关保守国家秘密的法律、行政法规办理。
机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
已经移交档案馆保管的涉及国家秘密的档案，需要变更或者解除密级的，原定密机关、单位应当自密级变更或者解除之日起三十日内书面通知档案馆。
日数余量 · 「自密级变更或者解除之日起三十日内」
-/
def check_83290b3f8b79_21 := remaining .day 30
theorem rule_83290b3f8b79_21 (used : Nat) :
    (∃ r : Int, check_83290b3f8b79_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_83290b3f8b79_21 .day 29, check_83290b3f8b79_21 .day 30, check_83290b3f8b79_21 .day 31, check_83290b3f8b79_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文
第五十八条　违反本条例第三十四条规定，防火期内，在森林草原防火区烧灰积肥、烧荒烧炭、焚烧垃圾，点烧田（埂）、牧草、秸秆，吸烟、烧纸、烧香、烤火、野炊和燃放烟花爆竹、孔明灯等野外用火的，由旗县级以上森林公安机关责令停止违法行为，给予警告，对个人并处300元以上3000元以下罚款，对单位并处1万元以上5万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「300元以上3000元以下罚款」
-/
def check_462d6246078b_58 := inBand 30000 300000
theorem rule_462d6246078b_58 (fen : Nat) :
    check_462d6246078b_58 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_462d6246078b_58 29999, check_462d6246078b_58 30000, check_462d6246078b_58 300000, check_462d6246078b_58 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文
第五十四条　违反本条例规定，建设单位有下列行为之一的，由旗县级以上人民政府住房和城乡建设行政主管部门责令改正，处20万元以上50万元以下的罚款：
（一）要求设计单位、施工单位违反民用建筑节能强制性标准、绿色建筑标准进行设计、施工的;
（二）要求施工单位使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统、照明设备、雨水中水利用设施、节水器具、可再生能源应用系统等建筑材料、建筑构配件和设备的；
（三）采购不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统、照明设备、雨水中水利用设施、节水器具、可再生能源应用系统等建筑材料、建筑构配件和设备的;
（四）使用列入禁止使用目录的技术、工艺、材料和设备的。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_10b765ff0dd5_54 := inBand 20000000 50000000
theorem rule_10b765ff0dd5_54 (fen : Nat) :
    check_10b765ff0dd5_54 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_10b765ff0dd5_54 19999999, check_10b765ff0dd5_54 20000000, check_10b765ff0dd5_54 50000000, check_10b765ff0dd5_54 50000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文
第五十五条　违反本条例规定，设计单位未按照民用建筑节能强制性标准、绿色建筑标准进行设计，或者使用列入禁止使用目录的技术、工艺、材料和设备，由旗县级以上人民政府住房和城乡建设行政主管部门责令改正，处10万元以上30万元以下的罚款；情节严重的，由颁发资质证书的机关责令停业整顿，降低资质或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_10b765ff0dd5_55 := inBand 10000000 30000000
theorem rule_10b765ff0dd5_55 (fen : Nat) :
    check_10b765ff0dd5_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_10b765ff0dd5_55 9999999, check_10b765ff0dd5_55 10000000, check_10b765ff0dd5_55 30000000, check_10b765ff0dd5_55 30000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文
第五十六条　违反本条例规定，施工图设计文件审查机构对不符合民用建筑节能强制性标准、绿色建筑标准要求的施工图设计文件出具审查合格意见的，由旗县级以上人民政府住房城乡建设行政主管部门责令改正，处10万元以上30万元以下的罚款；情节严重的，责令停业整顿、降低资质直至取消审查资格。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_10b765ff0dd5_56 := inBand 10000000 30000000
theorem rule_10b765ff0dd5_56 (fen : Nat) :
    check_10b765ff0dd5_56 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_10b765ff0dd5_56 9999999, check_10b765ff0dd5_56 10000000, check_10b765ff0dd5_56 30000000, check_10b765ff0dd5_56 30000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文
第五十八条　违反本条例规定，监理单位未按照民用建筑节能强制性标准、绿色建筑标准实施监理的，由旗县级以上人民政府住房和城乡建设行政主管部门责令限期改正;逾期未改正的，处10万元以上30万元以下的罚款;情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书;造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_10b765ff0dd5_58 := inBand 10000000 30000000
theorem rule_10b765ff0dd5_58 (fen : Nat) :
    check_10b765ff0dd5_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_10b765ff0dd5_58 9999999, check_10b765ff0dd5_58 10000000, check_10b765ff0dd5_58 30000000, check_10b765ff0dd5_58 30000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文
第五十九条　违反本条例规定，监理单位对不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统、照明设备、雨水中水利用设施、节水器具、可再生能源应用系统等建筑材料、建筑构配件和设备，按照符合施工图设计文件要求签字的，由旗县级以上人民政府住房和城乡建设行政主管部门责令改正，处50万元以上100万元以下的罚款，降低资质等级或者吊销资质证书；有违法所得的，予以没收；造成损失的，依法承担赔偿责任。
罚款区间 · 「50万元以上100万元以下的罚款」
-/
def check_10b765ff0dd5_59 := inBand 50000000 100000000
theorem rule_10b765ff0dd5_59 (fen : Nat) :
    check_10b765ff0dd5_59 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_10b765ff0dd5_59 49999999, check_10b765ff0dd5_59 50000000, check_10b765ff0dd5_59 100000000, check_10b765ff0dd5_59 100000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文
第六十条　违反本条例规定，能效测评机构出具虚假建筑能效测评报告的，由旗县级以上人民政府住房和城乡建设行政主管部门责令撤回虚假报告，停止六个月内在自治区从事能效测评活动，并处以5万元以上10万元以下的罚款；情节严重的，由原认定机构撤销其能效测评机构的资格认定。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_10b765ff0dd5_60 := inBand 5000000 10000000
theorem rule_10b765ff0dd5_60 (fen : Nat) :
    check_10b765ff0dd5_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_10b765ff0dd5_60 4999999, check_10b765ff0dd5_60 5000000, check_10b765ff0dd5_60 10000000, check_10b765ff0dd5_60 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文
第五十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_0905180b55ea_59 := reached 20260101
theorem rule_0905180b55ea_59 (d : Nat) (h : check_0905180b55ea_59 d) (later : Nat) (le : d ≤ later) :
    check_0905180b55ea_59 later := reached_later h le
example : ¬ check_0905180b55ea_59 20251231 ∧ check_0905180b55ea_59 20260101 := by
  unfold check_0905180b55ea_59 reached
  decide

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文
第四十三条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_5119914f213f_43 := reached 20240901
theorem rule_5119914f213f_43 (d : Nat) (h : check_5119914f213f_43 d) (later : Nat) (le : d ≤ later) :
    check_5119914f213f_43 later := reached_later h le
example : ¬ check_5119914f213f_43 20240831 ∧ check_5119914f213f_43 20240901 := by
  unfold check_5119914f213f_43 reached
  decide

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文
第十一条　禁止下列损害、毁坏水工程的行为：
（一）挖掘、拆卸、爆炸、撞击水工程；
（二）在堤防、土坝的顶、坡、戗台取土、晒场、开挖道口、挖窖；
（三）超重车辆、履带拖拉机不采取保护措施在水工程交通桥上行驶；
（四）在防汛和工程管理通讯线路上搭挂广播线、输电线；
（五）盗窃、毁坏、侵占工程设备、器材物资；
（六）盗窃、毁坏、堵塞、移动水文气象、测量、科学试验、观测试验等设施。
禁止行为 · 「禁止下列损害、毁坏水工程的行为：」
-/
def check_8611bd47808c_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8611bd47808c_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8611bd47808c_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8611bd47808c_11, and_assoc]
example : (check_8611bd47808c_11 false false false false false false, check_8611bd47808c_11 false false false false false true, check_8611bd47808c_11 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文
第十二条　在水工程管理范围内禁止下列行为：
（一）爆破、钻探、采矿、采石、采砂、挖掘、垦植、葬坟；
（二）在河滩、蓄滞洪区、水库库区内围垦，修筑堤坝，堆置废土、废渣、废物；
（三）在水库、河道、渠道、治沟骨干工程内设置阻水障碍物；
（四）侵占水工程管理范围内土地的其他行为。
禁止行为 · 「在水工程管理范围内禁止下列行为：」
-/
def check_8611bd47808c_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8611bd47808c_12 (x1 x2 x3 x4 : Bool) :
    check_8611bd47808c_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8611bd47808c_12, and_assoc]
example : (check_8611bd47808c_12 false false false false, check_8611bd47808c_12 false false false true, check_8611bd47808c_12 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文
第三十三条　向城镇污水集中处理设施排放水污染物的，应当达到国家和自治区规定的标准。有下列情形之一的，应当按照要求进行预处理：
（一）医疗卫生等机构产生的含病原体的污水；
（二）含放射性物质的废水；
（三）含难以生物降解的有机污染物的废水；
（四）含重金属和不易生物降解有毒有害污染物的废水；
（五）超过或者不能稳定达到规定标准需要预处理的其他污水、废水。
任一情形 · 「有下列情形之一的，应当按照要求进行预处理：」
-/
def check_1e405dbf05f4_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e405dbf05f4_33 (x1 x2 x3 x4 x5 : Bool) :
    check_1e405dbf05f4_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e405dbf05f4_33, and_assoc]
example : (check_1e405dbf05f4_33 false false false false false, check_1e405dbf05f4_33 false false false false true, check_1e405dbf05f4_33 true false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文
第十一条　在河湖管理范围内，禁止下列行为：
（一）新建、改建、扩建围堤、阻水渠道、阻水道路；
（二）在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料以及开展集市贸易活动；
（三）擅自在河道滩地开采地下资源、进行考古发掘；
（四）种植阻碍行洪的林木及高秆作物；
（五）围湖造地；
（六）违法取用水资源；
（七）在饮用水水源保护区设置排污口；
（八）弃置、倾倒、堆放、掩埋固体废物；
（九）向河湖排放、倾倒、处置油类、酸液、碱液或者剧毒废液污染物等；
（十）未经批准，擅自引进外来物种；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「在河湖管理范围内，禁止下列行为：」
-/
def check_9e9a8bd937d9_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_9e9a8bd937d9_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_9e9a8bd937d9_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_9e9a8bd937d9_11, and_assoc]
example : (check_9e9a8bd937d9_11 false false false false false false false false false false false, check_9e9a8bd937d9_11 false false false false false false false false false false true, check_9e9a8bd937d9_11 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文
第三十四条　违反本条例第十八条规定，未经批准从事河道采砂活动的，由旗县级以上人民政府水行政主管部门责令停止违法行为，限期采取修复补救措施，没收违法所得，处违法开采的砂石货值金额二倍以上二十倍以下罚款；货值金额不足10万元的，处20万元以上200万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「20万元以上200万元以下罚款」
-/
def check_9e9a8bd937d9_34 := inBand 20000000 200000000
theorem rule_9e9a8bd937d9_34 (fen : Nat) :
    check_9e9a8bd937d9_34 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_9e9a8bd937d9_34 19999999, check_9e9a8bd937d9_34 20000000, check_9e9a8bd937d9_34 200000000, check_9e9a8bd937d9_34 200000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文
第三十五条　违反本条例第十九条规定，水库、水电站、水利枢纽等水工程管理单位，未按照批准的调度运行方案，保障河湖合理生态流量（水量）的，由旗县级以上人民政府水行政主管部门责令限期改正；逾期未改正的，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_9e9a8bd937d9_35 := inBand 1000000 10000000
theorem rule_9e9a8bd937d9_35 (fen : Nat) :
    check_9e9a8bd937d9_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9e9a8bd937d9_35 999999, check_9e9a8bd937d9_35 1000000, check_9e9a8bd937d9_35 10000000, check_9e9a8bd937d9_35 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文
第四十七条　违反本条例第二十七条规定，擅自进行以测绘为目的的航空摄影与遥感的，由测绘行政主管部门给予警告，责令停止违法行为，没收测绘成果；拒不停止违法行为的，没收测绘仪器及其设备，可以并处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_4b2772e0d3f8_47 := inBand 1000000 5000000
theorem rule_4b2772e0d3f8_47 (fen : Nat) :
    check_4b2772e0d3f8_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4b2772e0d3f8_47 999999, check_4b2772e0d3f8_47 1000000, check_4b2772e0d3f8_47 5000000, check_4b2772e0d3f8_47 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文
第六十四条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，处5000元以上5万元以下罚款：
（一）建设工程施工现场未按照消防技术标准要求设置临时消防给水设施、消防车通道，或者未配备消防器材的；
（二）建设工程施工现场用火、用电和设置工棚、宿舍等临时建筑不符合消防安全要求的；
（三）人员密集场所室内外装修、装饰材料的防火性能不符合消防技术标准的；
（四）使用具有阻燃性能要求的建筑装修材料未进行燃烧性能检验的；
（五）人员密集场所，生产、储存、销售、使用易燃易爆危险品的场所未按照规定进行电气设备、线路检测的。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_f1006d1b24f5_64 := inBand 500000 5000000
theorem rule_f1006d1b24f5_64 (fen : Nat) :
    check_f1006d1b24f5_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f1006d1b24f5_64 499999, check_f1006d1b24f5_64 500000, check_f1006d1b24f5_64 5000000, check_f1006d1b24f5_64 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文
第六十五条　违反本条例规定，在公共门厅、疏散走道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电的，由消防救援机构责令改正；拒不改正的，对经营性单位和个人处2000元以上1万元以下罚款，对非经营性单位和个人处500元以上1000元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_f1006d1b24f5_65 := inBand 200000 1000000
theorem rule_f1006d1b24f5_65 (fen : Nat) :
    check_f1006d1b24f5_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f1006d1b24f5_65 199999, check_f1006d1b24f5_65 200000, check_f1006d1b24f5_65 1000000, check_f1006d1b24f5_65 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文
第六十六条　违反本条例规定，消防控制室未实行二十四小时值班制度的，或者安排不具备相应资格的人员值班的，由消防救援机构责令改正；拒不改正的，对经营性单位处2000元以上1万元以下罚款，对非经营性单位处500元以上1000元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_f1006d1b24f5_66 := inBand 200000 1000000
theorem rule_f1006d1b24f5_66 (fen : Nat) :
    check_f1006d1b24f5_66 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f1006d1b24f5_66 199999, check_f1006d1b24f5_66 200000, check_f1006d1b24f5_66 1000000, check_f1006d1b24f5_66 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第十五条　新建、改建、扩建燃气工程竣工后，建设单位应当依法组织竣工验收。未经验收或者验收不合格的，不得交付使用。
建设单位应当在燃气工程竣工验收合格之日起十五日内按照国家有关规定向所在地燃气管理部门备案，九十日内向城建档案管理机构移交完整的工程项目档案。
日数余量 · 「十五日内」
-/
def check_ef5ac17367ca_15 := remaining .day 15
theorem rule_ef5ac17367ca_15 (used : Nat) :
    (∃ r : Int, check_ef5ac17367ca_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ef5ac17367ca_15 .day 14, check_ef5ac17367ca_15 .day 15, check_ef5ac17367ca_15 .day 16, check_ef5ac17367ca_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第三十四条　管道燃气的用气量，应当以法定计量检定机构检定合格的燃气计量装置显示的记录为准。
供气、用气任何一方对燃气计量装置准确度有异议的，可以申请法定计量检定机构检定，另外一方应当予以配合。
检定误差在法定范围之内的，检定费由提出异议的一方支付。
检定误差超出法定范围的，检定费由提供燃气计量装置的一方支付。居民用户的燃气计量装置由管道燃气经营者负责更换，非居民用户的燃气计量装置按照双方供用气合同约定更换。对于超出误差产生的燃气费用，应当按照计量误差累积量计算，获利方应当给予损失方补偿，累计时间自检定之日前一年计算。安装使用不足一年的，按实际使用时间计算。人为损坏燃气计量装置的除外。
对检定结果有异议的，可以向市场监督管理部门投诉。市场监督管理部门应当自受理投诉之日起十五日内予以处理。
日数余量 · 「自受理投诉之日起十五日内」
-/
def check_ef5ac17367ca_34 := remaining .day 15
theorem rule_ef5ac17367ca_34 (used : Nat) :
    (∃ r : Int, check_ef5ac17367ca_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ef5ac17367ca_34 .day 14, check_ef5ac17367ca_34 .day 15, check_ef5ac17367ca_34 .day 16, check_ef5ac17367ca_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第四十条　燃气经营者对燃气门站、储配站、加气站、区域性调压站、燃气供应站、市政燃气管道等燃气设施进行拆除、改造、迁移的，应当经燃气管理部门批准。
燃气经营者改动燃气设施，应当符合下列条件：
（一）提供改动燃气设施的申请报告;
（二）改动后的燃气设施符合燃气发展专项规划、有关安全规定;
（三）有安全施工组织设计和实施方案;
（四）有不影响燃气用户安全、正常用气的保障措施;
（五）法律、法规规定的其他条件。
符合前款规定条件的，旗县级以上人民政府燃气管理部门应当自受理燃气设施改动申请之日起十日内予以批准。
日数余量 · 「自受理燃气设施改动申请之日起十日内」
-/
def check_ef5ac17367ca_40 := remaining .day 10
theorem rule_ef5ac17367ca_40 (used : Nat) :
    (∃ r : Int, check_ef5ac17367ca_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ef5ac17367ca_40 .day 9, check_ef5ac17367ca_40 .day 10, check_ef5ac17367ca_40 .day 11, check_ef5ac17367ca_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第四十八条　违反本条例第二十条、第二十一条、第二十五条、第二十六条、第二十七条、第二十九条规定，燃气经营者有下列行为之一的，由旗县级以上人民政府燃气管理部门责令限期改正，处1万元以上10万元以下罚款，有违法所得的，没收违法所得;情节严重的，吊销燃气经营许可证：
（一）未遵守安全规定的;
（二）未建立用户服务制度或者未遵守经营服务规定的;
（三）擅自停止供气、更换气种的，停止供气未按照规定通知公告，或者未按时恢复正常供气的;
（四）拒绝为符合使用条件的燃气用户供气的;
（五）未如实记录燃气用户基本信息以及使用气瓶的数量、定期检验周期和报废期限等情况，未为用户提供、配送、安装燃气气瓶（包括角阀、减压阀），或者未对瓶装燃气用户用气场所、燃气设施和燃气燃烧器具进行安全检查的;
（六）未对非居民用户用气环境进行安全检查受理用气开户申请的。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_ef5ac17367ca_48 := inBand 1000000 10000000
theorem rule_ef5ac17367ca_48 (fen : Nat) :
    check_ef5ac17367ca_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ef5ac17367ca_48 999999, check_ef5ac17367ca_48 1000000, check_ef5ac17367ca_48 10000000, check_ef5ac17367ca_48 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第四十九条　违反本条例第二十八条规定，瓶装燃气经营者在瓶装燃气经营、燃气气瓶充装过程中，有下列行为之一的，由旗县级以上人民政府燃气管理部门责令改正，处1万元以上10万元以下罚款：
（一）为过期未检验的燃气气瓶、不合格气瓶和报废气瓶充装燃气的;
（二）违反安全标准超量充装瓶装燃气的;
（三）出站瓶装燃气没有警示标签、充装标签或者标签不清晰、不规范的;
（四）在民用液化石油气中掺入二甲醚或者擅自加入其他危险化学品的;
（五）从燃气槽车直接向气瓶充装燃气、直接向其他燃气槽车倒气或者用气瓶相互倒灌燃气的;
（六）向地下室、半地下室、高层民用建筑供应瓶装燃气，或者使用电梯运输瓶装燃气。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_ef5ac17367ca_49 := inBand 1000000 10000000
theorem rule_ef5ac17367ca_49 (fen : Nat) :
    check_ef5ac17367ca_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ef5ac17367ca_49 999999, check_ef5ac17367ca_49 1000000, check_ef5ac17367ca_49 10000000, check_ef5ac17367ca_49 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第五十二条　违反本条例第四十四条规定，燃气经营者未按照安全保护方案的约定履行监护职责或者进行现场指导，导致地下管道燃气设施损坏的，由旗县级以上人民政府燃气管理部门责令改正，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_ef5ac17367ca_52 := inBand 1000000 10000000
theorem rule_ef5ac17367ca_52 (fen : Nat) :
    check_ef5ac17367ca_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ef5ac17367ca_52 999999, check_ef5ac17367ca_52 1000000, check_ef5ac17367ca_52 10000000, check_ef5ac17367ca_52 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文
第三十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_4cac192cc90b_38 := reached 20260101
theorem rule_4cac192cc90b_38 (d : Nat) (h : check_4cac192cc90b_38 d) (later : Nat) (le : d ≤ later) :
    check_4cac192cc90b_38 later := reached_later h le
example : ¬ check_4cac192cc90b_38 20251231 ∧ check_4cac192cc90b_38 20260101 := by
  unfold check_4cac192cc90b_38 reached
  decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第二十六条　业主委员会和业主委员会委员不得有下列行为：
（一）阻挠、抗拒业主大会履行职责；
（二）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（三）利用职务之便接受减免物业费、停车费，或者索取、非法收受建设单位、物业服务人提供的利益、报酬；
（四）违反业主大会议事规则或者未经业主大会授权，擅自使用业主大会或者业主委员会印章；
（五）打击、报复、诽谤有关投诉、举报人；
（六）未经业主大会授权，擅自解聘或者选聘物业服务人；
（七）擅自动用住宅专项维修资金，侵占业主共有财产；
（八）违反法律、法规规定或者超越业主大会赋予的职权，侵害业主合法权益的其他行为。
禁止行为 · 「业主委员会和业主委员会委员不得有下列行为：」
-/
def check_3a4804a65aff_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3a4804a65aff_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3a4804a65aff_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3a4804a65aff_26, and_assoc]
example : (check_3a4804a65aff_26 false false false false false false false false, check_3a4804a65aff_26 false false false false false false false true, check_3a4804a65aff_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第二十七条　业主委员会的人数由业主大会根据实际情况按照三人至十一人的单数确定。鼓励和支持业主中符合条件的中国共产党党员通过法定程序成为业主委员会委员，推动业主委员会成立党组织，充分发挥党组织和党员战斗堡垒和先锋模范作用，保障物业管理健康发展。
业主委员会应当在业主委员会委员中推选产生主任一人，副主任一至三人。业主委员会应当自选举产生之日起三十日内，向物业项目所在地苏木乡镇人民政府、街道办事处备案，苏木乡镇人民政府、街道办事处将备案情况书面告知物业项目所在地旗县级人民政府物业行政主管部门。业主委员会备案有关内容发生变更的，应当重新备案。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_3a4804a65aff_27 := remaining .day 30
theorem rule_3a4804a65aff_27 (used : Nat) :
    (∃ r : Int, check_3a4804a65aff_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a4804a65aff_27 .day 29, check_3a4804a65aff_27 .day 30, check_3a4804a65aff_27 .day 31, check_3a4804a65aff_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第二十八条　业主委员会每届任期三至五年，具体年限可在业主大会议事规则中约定。任期届满两个月前，应当召开业主大会会议进行业主委员会的换届选举，并通知物业项目所在地旗县级人民政府物业行政主管部门和苏木乡镇人民政府、街道办事处派代表参加；逾期未换届的，业主委员会将自行终止。
原业主委员会应当在其任期届满之日起十日内，与新一届业主委员会办好交接手续；没有产生新一届业主委员会的，与嘎查村民委员会、居民委员会办好交接手续。
日数余量 · 「十日内」
-/
def check_3a4804a65aff_28 := remaining .day 10
theorem rule_3a4804a65aff_28 (used : Nat) :
    (∃ r : Int, check_3a4804a65aff_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3a4804a65aff_28 .day 9, check_3a4804a65aff_28 .day 10, check_3a4804a65aff_28 .day 11, check_3a4804a65aff_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第三十七条　物业管理委员会的工作期限一般不超过三年，期满仍未推动成立业主大会、选举产生业主委员会的，由苏木乡镇人民政府、街道办事处重新组建物业管理委员会。
已成立业主大会、选举产生业主委员会，或者因物业管理区域调整、房屋灭失等其他客观原因致使物业管理委员会无法存续的，苏木乡镇人民政府、街道办事处应当在三十日内解散物业管理委员会，并在物业管理区域内显著位置公告。
日数余量 · 「三十日内」
-/
def check_3a4804a65aff_37 := remaining .day 30
theorem rule_3a4804a65aff_37 (used : Nat) :
    (∃ r : Int, check_3a4804a65aff_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a4804a65aff_37 .day 29, check_3a4804a65aff_37 .day 30, check_3a4804a65aff_37 .day 31, check_3a4804a65aff_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第三十八条　业主对建筑物专有部分以外的共有部分，享有权利，承担义务，不得以放弃权利为由不履行义务。业主转让建筑物内的住宅、经营性用房，其对共有部分享有的共有和共同管理的权利一并转让。
业主转让或者出租物业时，应当将管理规约、物业服务收费标准等事项告知受让人或者承租人，并出具交纳物业服务费用的证明或者对物业服务费用的结算作出明确约定。受让人应当在办理产权交易手续之日起三十日内，将物业产权转移情况、业主姓名、联系方式等告知物业服务人和业主委员会。
日数余量 · 「三十日内」
-/
def check_3a4804a65aff_38 := remaining .day 30
theorem rule_3a4804a65aff_38 (used : Nat) :
    (∃ r : Int, check_3a4804a65aff_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a4804a65aff_38 .day 29, check_3a4804a65aff_38 .day 30, check_3a4804a65aff_38 .day 31, check_3a4804a65aff_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第三十九条　物业服务人按照合同约定以及《物业管理服务标准》等相关规定提供服务的，业主不得以物业闲置、房屋质量和未享受物业服务或者无需接受相关物业服务为由拒绝交纳物业服务费。
业主不按照物业服务合同约定交纳物业服务费的，物业服务人或者业主委员会可以催交；逾期仍不交纳的，物业服务人可以依法申请仲裁或者提起诉讼。
业主与物业使用人约定由物业使用人交纳物业服务费用的，从其约定，并自约定之日起十五日内告知物业服务人。物业使用人不交纳物业服务费用的，业主承担连带交纳责任。
日数余量 · 「自约定之日起十五日内」
-/
def check_3a4804a65aff_39 := remaining .day 15
theorem rule_3a4804a65aff_39 (used : Nat) :
    (∃ r : Int, check_3a4804a65aff_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3a4804a65aff_39 .day 14, check_3a4804a65aff_39 .day 15, check_3a4804a65aff_39 .day 16, check_3a4804a65aff_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第五十条　从事物业服务活动的企业应当依法向市场监督管理部门办理注册登记手续，领取企业法人营业执照。
物业服务企业应当自领取企业法人营业执照之日起三十日内，到旗县级人民政府物业行政主管部门备案。
日数余量 · 「自领取企业法人营业执照之日起三十日内」
-/
def check_3a4804a65aff_50 := remaining .day 30
theorem rule_3a4804a65aff_50 (used : Nat) :
    (∃ r : Int, check_3a4804a65aff_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a4804a65aff_50 .day 29, check_3a4804a65aff_50 .day 30, check_3a4804a65aff_50 .day 31, check_3a4804a65aff_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第五十一条　业主委员会应当与业主大会选聘的物业服务人签订书面物业服务合同。
业主委员会与物业服务人依法签订的物业服务合同对全体业主具有约束力。
鼓励业主大会采用招投标方式选聘物业服务人。
物业服务人应当在物业服务合同签订或者变更之日起三十日内，将物业服务合同报物业项目所在地旗县级人民政府物业行政主管部门备案，物业行政主管部门将备案情况书面告知物业项目所在地苏木乡镇人民政府、街道办事处。
日数余量 · 「三十日内」
-/
def check_3a4804a65aff_51 := remaining .day 30
theorem rule_3a4804a65aff_51 (used : Nat) :
    (∃ r : Int, check_3a4804a65aff_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a4804a65aff_51 .day 29, check_3a4804a65aff_51 .day 30, check_3a4804a65aff_51 .day 31, check_3a4804a65aff_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第七十四条　违反本条例规定，建设单位有下列行为之一的，由旗县级以上人民政府物业行政主管部门予以处罚：
（一）未按照本条例第十五条第一款、第四十一条第一款规定进行物业管理区域、前期物业服务合同、临时管理规约备案的，责令限期改正；逾期未改正的，处5000元以上1万元以下罚款。
（二）未按照本条例第四十九条第一款规定承担物业保修责任的，责令限期改正；逾期未改正的，处10万元以上20万元以下罚款；造成业主损失的，应当依法承担赔偿责任。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_3a4804a65aff_74 := inBand 500000 1000000
theorem rule_3a4804a65aff_74 (fen : Nat) :
    check_3a4804a65aff_74 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3a4804a65aff_74 499999, check_3a4804a65aff_74 500000, check_3a4804a65aff_74 1000000, check_3a4804a65aff_74 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第七十五条　违反本条例规定，物业服务人有下列行为之一的，由旗县级以上人民政府物业行政主管部门予以处罚：
（一）未按照本条例第五十一条第四款、第五十七条第一款规定进行物业服务合同、物业项目交接备案的，责令限期改正；逾期未改正的，处5000元以上1万元以下罚款。
（二）未按照本条例第五十五条规定在物业管理区域显著位置公示相关信息的，责令限期改正；逾期未改正的，处1000元以上5000元以下罚款。
（三）违反本条例第五十六条第二款规定，擅自撤离物业管理区域、停止物业服务的，责令限期改正；逾期未改正的，处1万元以上10万元以下罚款；给业主造成损失的，依法承担赔偿责任。
（四）违反本条例第五十七条第三款规定，以业主欠交物业服务费等为由拒绝办理交接、阻挠新选聘的物业服务人进场服务的，责令限期改正；逾期未改正的，处1万元以上10万元以下罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_3a4804a65aff_75 := inBand 500000 1000000
theorem rule_3a4804a65aff_75 (fen : Nat) :
    check_3a4804a65aff_75 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3a4804a65aff_75 499999, check_3a4804a65aff_75 500000, check_3a4804a65aff_75 1000000, check_3a4804a65aff_75 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第七十六条　违反本条例第六十二条第一款第七项、第八项、第九项、第十项、第十一项规定的，由旗县级以上人民政府物业行政主管部门给予警告，责令限期改正；逾期未改正的，可以处1000元以上1万元以下的罚款；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_3a4804a65aff_76 := inBand 100000 1000000
theorem rule_3a4804a65aff_76 (fen : Nat) :
    check_3a4804a65aff_76 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3a4804a65aff_76 99999, check_3a4804a65aff_76 100000, check_3a4804a65aff_76 1000000, check_3a4804a65aff_76 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文
第三十一条　特种设备存在严重事故隐患，无改造、修理价值，或者超过安全技术规范规定使用年限，特种设备使用单位应当及时予以报废。
特种设备使用单位应当按照国家规定对报废的特种设备进行破坏性处理。报废处理盛装危险化学品的特种设备，应当在报废处理前对危险化学品进行安全和环保处理。
特种设备已做报废处理的，使用单位应当自报废之日起三十日内向原登记机构办理有关注销手续。对未进行破坏性处理的，特种设备安全监督管理部门应当现场监督其进行破坏性处理。
日数余量 · 「自报废之日起三十日内」
-/
def check_9e1afc177b30_31 := remaining .day 30
theorem rule_9e1afc177b30_31 (used : Nat) :
    (∃ r : Int, check_9e1afc177b30_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e1afc177b30_31 .day 29, check_9e1afc177b30_31 .day 30, check_9e1afc177b30_31 .day 31, check_9e1afc177b30_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文
第三十七条　特种设备使用单位申请定期检验检测的，特种设备检验检测机构应当自收到申请之日起五日内与申请者约定现场检验检测时间。
特种设备检验检测机构未能按照规定的期限与申请者约定时间或者不能按照约定时间实施检验检测的，特种设备检验检测机构或者申请者应当报告所在地盟行政公署、设区的市人民政府特种设备安全监督管理部门，特种设备安全监督管理部门应当自收到报告之日起三日内，指定其他特种设备检验检测机构进行检验检测。
日数余量 · 「自收到申请之日起五日内」
-/
def check_9e1afc177b30_37 := remaining .day 5
theorem rule_9e1afc177b30_37 (used : Nat) :
    (∃ r : Int, check_9e1afc177b30_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9e1afc177b30_37 .day 4, check_9e1afc177b30_37 .day 5, check_9e1afc177b30_37 .day 6, check_9e1afc177b30_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文
第五十条　违反本条例第二十五条规定，电梯使用单位未安装电梯安全运行监控和应急呼救系统并保证其有效使用的，由旗县级以上人民政府特种设备安全监督管理部门责令整改，逾期未改正的，处3000元罚款；电梯的维护保养单位对影响电梯安全运行难以排除的故障，未书面通知电梯使用单位暂停使用，或者故障排除前将电梯交付使用的，由旗县级以上人民政府特种设备安全监督管理部门责令改正，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_9e1afc177b30_50 := inBand 1000000 10000000
theorem rule_9e1afc177b30_50 (fen : Nat) :
    check_9e1afc177b30_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9e1afc177b30_50 999999, check_9e1afc177b30_50 1000000, check_9e1afc177b30_50 10000000, check_9e1afc177b30_50 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文
第二十七条　在电信设施安全保护区内禁止下列行为：
（一）挖沙、挖沟、取土、钻探；
（二）爆破、烧荒、焚烧物品；
（三）搭建附属物，设置水池（窖）、粪池、牲畜圈、沼气池；
（四）倾倒或者堆放垃圾、易燃易爆物品、腐蚀性物品；
（五）法律、法规规定的其他可能对电信设施造成破坏的行为。
禁止行为 · 「在电信设施安全保护区内禁止下列行为：」
-/
def check_4ec95f7c3ceb_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4ec95f7c3ceb_27 (x1 x2 x3 x4 x5 : Bool) :
    check_4ec95f7c3ceb_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4ec95f7c3ceb_27, and_assoc]
example : (check_4ec95f7c3ceb_27 false false false false false, check_4ec95f7c3ceb_27 false false false false true, check_4ec95f7c3ceb_27 true false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文
第二十八条　禁止下列危害电信设施的行为：
（一）侵占、哄抢、盗窃、损毁电信设施；
（二）擅自迁移或者拆除电信设施；
（三）接入通信系统取电；
（四）向电信设施射击、抛掷物体；
（五）在电信设施上附挂物体、攀附农作物、拴系牲畜、摇晃拉线、攀爬杆塔；
（六）涂改、移动、拆除或者损毁电信设施警示标志、保护设施；
（七）法律、法规规定的其他危及电信设施安全的行为。
禁止行为 · 「禁止下列危害电信设施的行为：」
-/
def check_4ec95f7c3ceb_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4ec95f7c3ceb_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4ec95f7c3ceb_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4ec95f7c3ceb_28, and_assoc]
example : (check_4ec95f7c3ceb_28 false false false false false false false, check_4ec95f7c3ceb_28 false false false false false false true, check_4ec95f7c3ceb_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文
第三十九条　违反本条例第十七条规定，未为电信业务经营者使用区域内的配套公用电信设施提供平等的接入和使用条件的，由自治区电信管理机构责令限期改正；逾期未改正的，处以5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_4ec95f7c3ceb_39 := inBand 5000000 10000000
theorem rule_4ec95f7c3ceb_39 (fen : Nat) :
    check_4ec95f7c3ceb_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4ec95f7c3ceb_39 4999999, check_4ec95f7c3ceb_39 5000000, check_4ec95f7c3ceb_39 10000000, check_4ec95f7c3ceb_39 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文
第四十条　违反本条例第二十七条第一、二、三项规定的，由自治区电信管理机构责令限期改正；逾期未改正的，对个人处以1000元以上5000元以下罚款，对单位处以1万元以上5万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_4ec95f7c3ceb_40 := inBand 100000 500000
theorem rule_4ec95f7c3ceb_40 (fen : Nat) :
    check_4ec95f7c3ceb_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4ec95f7c3ceb_40 99999, check_4ec95f7c3ceb_40 100000, check_4ec95f7c3ceb_40 500000, check_4ec95f7c3ceb_40 500001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文
第四十一条　违反本条例第二十八条第二、三、四、五、六项规定的，由自治区电信管理机构责令限期改正；逾期未改正的，对个人处以2000元以上1万元以下罚款，对单位处以1万元以上5万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_4ec95f7c3ceb_41 := inBand 200000 1000000
theorem rule_4ec95f7c3ceb_41 (fen : Nat) :
    check_4ec95f7c3ceb_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4ec95f7c3ceb_41 199999, check_4ec95f7c3ceb_41 200000, check_4ec95f7c3ceb_41 1000000, check_4ec95f7c3ceb_41 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第二十四条　驾驶电动自行车上道路行驶，不得有下列行为：
（一）醉酒驾驶、服用国家管制的精神药品或者麻醉药品后驾驶；
（二）逆向行驶、扶身并行、互相追逐或者曲折竞驶；
（三）牵引、攀扶车辆或者被其他车辆牵引；
（四）双手同时离开车把，或者手中持物、牵引动物；
（五）驶入高速公路、城市快速路等禁止非机动车通行的区域；
（六）驾驶改装、拼装、加装的电动自行车；
（七）学习驾驶电动自行车；
（八）法律、行政法规规定的其他妨碍安全驾驶的行为。
禁止行为 · 「驾驶电动自行车上道路行驶，不得有下列行为：」
-/
def check_9139632c2e46_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9139632c2e46_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9139632c2e46_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9139632c2e46_24, and_assoc]
example : (check_9139632c2e46_24 false false false false false false false false, check_9139632c2e46_24 false false false false false false false true, check_9139632c2e46_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第四十条　违反本条例规定，从事改装、拼装、加装电动自行车经营性活动或者销售改装、拼装、加装的电动自行车的，由市场监督管理部门责令改正，没收违法所得，并处5000元以上5万元以下罚款。
驾驶改装、拼装、加装电动自行车上道路行驶的，公安机关交通管理部门可以扣留车辆，处警告或者20元以上200元以下罚款；加装、改装的，责令恢复原状；拼装的电动自行车由公安机关交通管理部门予以收缴。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_9139632c2e46_40 := inBand 500000 5000000
theorem rule_9139632c2e46_40 (fen : Nat) :
    check_9139632c2e46_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_9139632c2e46_40 499999, check_9139632c2e46_40 500000, check_9139632c2e46_40 5000000, check_9139632c2e46_40 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第四十一条　违反本条例规定，从事伪造、变造或者买卖电动自行车号牌的，由公安机关交通管理部门没收违法所得，并处1000元以上3000元以下罚款，收缴伪造、变造或者买卖的电动自行车号牌。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_9139632c2e46_41 := inBand 100000 300000
theorem rule_9139632c2e46_41 (fen : Nat) :
    check_9139632c2e46_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9139632c2e46_41 99999, check_9139632c2e46_41 100000, check_9139632c2e46_41 300000, check_9139632c2e46_41 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第四十四条　违反本条例规定，有下列行为之一的，由消防救援机构责令改正；拒不改正的，对经营性单位或者个人处2000元以上1万元以下罚款，对非经营性单位或者个人处500元以上1000元以下罚款：
（一）在人员密集场所的室内区域或者未落实防范措施的地下车库和地下室、半地下室为电动自行车以及电池充电；
（二）违反用电安全要求私拉电线、插座为电动自行车以及电池充电；
（三）携带电动自行车以及电池进入电梯轿厢。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_9139632c2e46_44 := inBand 200000 1000000
theorem rule_9139632c2e46_44 (fen : Nat) :
    check_9139632c2e46_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9139632c2e46_44 199999, check_9139632c2e46_44 200000, check_9139632c2e46_44 1000000, check_9139632c2e46_44 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第四十七条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_9139632c2e46_47 := reached 20250901
theorem rule_9139632c2e46_47 (d : Nat) (h : check_9139632c2e46_47 d) (later : Nat) (le : d ≤ later) :
    check_9139632c2e46_47 later := reached_later h le
example : ¬ check_9139632c2e46_47 20250831 ∧ check_9139632c2e46_47 20250901 := by
  unfold check_9139632c2e46_47 reached
  decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第十二条　申请设立畜禽定点屠宰厂（场）的，由盟行政公署、设区的市人民政府根据畜禽屠宰行业发展规划，组织农牧、生态环境等有关部门，依照本条例规定的条件进行审查，并征求自治区人民政府农牧主管部门的意见确定。畜禽定点屠宰厂（场）符合条件的，盟行政公署、设区的市人民政府应当在十五日内颁发畜禽定点屠宰证书和畜禽定点屠宰标志牌。
畜禽定点屠宰厂（场）变更生产地址的，应当依照本条例的规定，重新申请畜禽定点屠宰证书；变更屠宰厂（场）名称、法定代表人（负责人）的，应当在市场监督管理部门办理变更登记手续后十五个工作日内，向原发证机关办理变更畜禽定点屠宰证书。
盟行政公署、设区的市人民政府应当将其确定的畜禽定点屠宰厂（场）名单及时向社会公布，并报自治区人民政府备案。
日数余量 · 「十五日内」
-/
def check_d307f81e550e_12 := remaining .day 15
theorem rule_d307f81e550e_12 (used : Nat) :
    (∃ r : Int, check_d307f81e550e_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d307f81e550e_12 .day 14, check_d307f81e550e_12 .day 15, check_d307f81e550e_12 .day 16, check_d307f81e550e_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第三十九条　违反本条例规定，畜禽定点屠宰厂（场）未按照规定签订、保存委托屠宰协议的，由旗县级以上人民政府农牧主管部门责令改正，给予警告；拒不改正的，责令停业整顿，处5000元以上5万元以下罚款，对其直接负责的主管人员和其他直接责任人员处2万元以上5万元以下罚款；情节严重的，由盟行政公署、设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_d307f81e550e_39 := inBand 500000 5000000
theorem rule_d307f81e550e_39 (fen : Nat) :
    check_d307f81e550e_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d307f81e550e_39 499999, check_d307f81e550e_39 500000, check_d307f81e550e_39 5000000, check_d307f81e550e_39 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第四十条　违反本条例规定，发生动物疫情时，畜禽定点屠宰厂（场）未按照规定开展动物疫病检测的，由旗县级以上人民政府农牧主管部门责令停业整顿，并处5000元以上5万元以下罚款，对畜禽定点屠宰厂（场）直接负责的主管人员和其他直接责任人员处2万元以上5万元以下罚款；情节严重的，由盟行政公署、设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_d307f81e550e_40 := inBand 500000 5000000
theorem rule_d307f81e550e_40 (fen : Nat) :
    check_d307f81e550e_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d307f81e550e_40 499999, check_d307f81e550e_40 500000, check_d307f81e550e_40 5000000, check_d307f81e550e_40 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第四十一条　违反本条例规定，畜禽定点屠宰厂（场）出厂（场）未经肉品品质检验或者经肉品品质检验不合格的畜禽产品的，由旗县级以上人民政府农牧主管部门责令停业整顿，没收畜禽产品和违法所得；货值金额不足1万元的，并处10万元以上15万元以下罚款；货值金额1万元以上的，并处货值金额十五倍以上三十倍以下罚款；对其直接负责的主管人员和其他直接责任人员处5万元以上10万元以下罚款；情节严重的，由盟行政公署、设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
罚款区间 · 「10万元以上15万元以下罚款」
-/
def check_d307f81e550e_41 := inBand 10000000 15000000
theorem rule_d307f81e550e_41 (fen : Nat) :
    check_d307f81e550e_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_d307f81e550e_41 9999999, check_d307f81e550e_41 10000000, check_d307f81e550e_41 15000000, check_d307f81e550e_41 15000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第四十九条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_d307f81e550e_49 := reached 20251201
theorem rule_d307f81e550e_49 (d : Nat) (h : check_d307f81e550e_49 d) (later : Nat) (le : d ≤ later) :
    check_d307f81e550e_49 later := reached_later h le
example : ¬ check_d307f81e550e_49 20251130 ∧ check_d307f81e550e_49 20251201 := by
  unfold check_d307f81e550e_49 reached
  decide

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文
第六十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_e2f459ca545e_60 := reached 20240501
theorem rule_e2f459ca545e_60 (d : Nat) (h : check_e2f459ca545e_60 d) (later : Nat) (le : d ≤ later) :
    check_e2f459ca545e_60 later := reached_later h le
example : ¬ check_e2f459ca545e_60 20240430 ∧ check_e2f459ca545e_60 20240501 := by
  unfold check_e2f459ca545e_60 reached
  decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文
第五十五条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_4b2c6d067d90_55 := reached 20260901
theorem rule_4b2c6d067d90_55 (d : Nat) (h : check_4b2c6d067d90_55 d) (later : Nat) (le : d ≤ later) :
    check_4b2c6d067d90_55 later := reached_later h le
example : ¬ check_4b2c6d067d90_55 20260831 ∧ check_4b2c6d067d90_55 20260901 := by
  unfold check_4b2c6d067d90_55 reached
  decide

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文
第二十六条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_a74ae414596f_26 := reached 20250901
theorem rule_a74ae414596f_26 (d : Nat) (h : check_a74ae414596f_26 d) (later : Nat) (le : d ≤ later) :
    check_a74ae414596f_26 later := reached_later h le
example : ¬ check_a74ae414596f_26 20250831 ∧ check_a74ae414596f_26 20250901 := by
  unfold check_a74ae414596f_26 reached
  decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文
第五十一条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_e5e4a3629762_51 := reached 20240901
theorem rule_e5e4a3629762_51 (d : Nat) (h : check_e5e4a3629762_51 d) (later : Nat) (le : d ≤ later) :
    check_e5e4a3629762_51 later := reached_later h le
example : ¬ check_e5e4a3629762_51 20240831 ∧ check_e5e4a3629762_51 20240901 := by
  unfold check_e5e4a3629762_51 reached
  decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文
第五十四条　违反本条例第十五条规定，娱乐场所和旅馆、洗浴、酒吧、网吧等场所的经营者、管理者有下列行为之一的，由公安机关责令限期改正，给予警告；逾期未改正的，处3000元以上1万元以下罚款：
（一）未在显著位置设置禁毒警示标识的；
（二）未张贴或者摆放禁毒宣传品的；
（三）未对从业人员进行禁毒知识培训的。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def check_ebdd3694c9a4_54 := inBand 300000 1000000
theorem rule_ebdd3694c9a4_54 (fen : Nat) :
    check_ebdd3694c9a4_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_ebdd3694c9a4_54 299999, check_ebdd3694c9a4_54 300000, check_ebdd3694c9a4_54 1000000, check_ebdd3694c9a4_54 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文
第五十五条　违反本条例第十六条规定,广播、电视、电影、网络媒体、文艺演出等运营单位制作或者播出吸毒人员作为主创人员参与的相关节目,或者举办吸毒人员作为主创人员参与的文艺演出的,由文化和旅游、广播电视等部门按照职责责令改正;拒不改正的,给予通报批评,并处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_ebdd3694c9a4_55 := inBand 2000000 10000000
theorem rule_ebdd3694c9a4_55 (fen : Nat) :
    check_ebdd3694c9a4_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ebdd3694c9a4_55 1999999, check_ebdd3694c9a4_55 2000000, check_ebdd3694c9a4_55 10000000, check_ebdd3694c9a4_55 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文
第五十八条　违反本条例第二十七条规定，娱乐场所和旅馆、洗浴、酒吧、网吧等场所的经营者、管理者未开展日常巡查、未落实禁毒防范措施的，由公安机关责令改正，给予警告；发现场所内有毒品违法犯罪活动未立即向公安机关报告的，由公安机关给予警告，并处1万元以上2万元以下罚款；场所内多发、频发毒品违法犯罪活动的，由公安机关责令停业整顿三个月至六个月，并处1万元以上5万元以下罚款，对直接负责的主管人员和其他直接责任人员处1万元以上2万元以下罚款；情节严重的，由原发证机关依法吊销经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_ebdd3694c9a4_58 := inBand 1000000 5000000
theorem rule_ebdd3694c9a4_58 (fen : Nat) :
    check_ebdd3694c9a4_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ebdd3694c9a4_58 999999, check_ebdd3694c9a4_58 1000000, check_ebdd3694c9a4_58 5000000, check_ebdd3694c9a4_58 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文
第五十九条　违反本条例第二十八条第二款规定，交通运输经营单位未建立吸毒筛查制度的，由公安机关责令改正，给予警告，并处5000元以上2万元以下罚款；交通运输经营单位发现驾驶人员有吸毒行为，未立即停止其驾驶并向公安机关报告的，由公安机关责令改正，给予警告，并处1万元以上5万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_ebdd3694c9a4_59 := inBand 500000 2000000
theorem rule_ebdd3694c9a4_59 (fen : Nat) :
    check_ebdd3694c9a4_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ebdd3694c9a4_59 499999, check_ebdd3694c9a4_59 500000, check_ebdd3694c9a4_59 2000000, check_ebdd3694c9a4_59 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文
第七十八条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_455e1f8db19a_78 := reached 20261101
theorem rule_455e1f8db19a_78 (d : Nat) (h : check_455e1f8db19a_78 d) (later : Nat) (le : d ≤ later) :
    check_455e1f8db19a_78 later := reached_later h le
example : ¬ check_455e1f8db19a_78 20261031 ∧ check_455e1f8db19a_78 20261101 := by
  unfold check_455e1f8db19a_78 reached
  decide

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文
第八十九条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_18b607b76238_89 := reached 20230901
theorem rule_18b607b76238_89 (d : Nat) (h : check_18b607b76238_89 d) (later : Nat) (le : d ≤ later) :
    check_18b607b76238_89 later := reached_later h le
example : ¬ check_18b607b76238_89 20230831 ∧ check_18b607b76238_89 20230901 := by
  unfold check_18b607b76238_89 reached
  decide

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文
第四十一条　承储地方政府粮食储备的企业或者其他组织，不得有下列行为：
（一）擅自动用地方政府粮食储备；
（二）虚报、瞒报地方政府粮食储备的数量、质量、品种；
（三）在地方政府粮食储备中以陈顶新、掺杂使假、以次充好；
（四）擅自变更地方政府粮食储备的品种、比例和储存地点；
（五）延误轮换、管理不善或者其他原因造成地方政府粮食储备霉坏、变质；
（六）利用地方政府粮食储备及其贷款资金从事与地方政府粮食储备业务无关的经营活动；
（七）以地方政府粮食储备为单位或者个人办理抵押质押贷款、提供担保、清偿债务、进行期货或者实物交割；
（八）采取以低价购进高价入账、高价售出低价入账，或者其他虚列成本费用等手段套取差价，骗取地方政府粮食储备贷款或者财政补贴；
（九）其他违反法律、法规的行为。
禁止行为 · 「承储地方政府粮食储备的企业或者其他组织，不得有下列行为：」
-/
def check_feef28811da8_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_feef28811da8_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_feef28811da8_41 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_feef28811da8_41, and_assoc]
example : (check_feef28811da8_41 false false false false false false false false false, check_feef28811da8_41 false false false false false false false false true, check_feef28811da8_41 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文
第六十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_feef28811da8_65 := reached 20260101
theorem rule_feef28811da8_65 (d : Nat) (h : check_feef28811da8_65 d) (later : Nat) (le : d ≤ later) :
    check_feef28811da8_65 later := reached_later h le
example : ¬ check_feef28811da8_65 20251231 ∧ check_feef28811da8_65 20260101 := by
  unfold check_feef28811da8_65 reached
  decide

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文
第四十八条　违反本条例规定，精神卫生医疗机构及其工作人员有下列行为之一的，由旗县级以上人民政府卫生健康行政部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对伴发传染性或者急危重躯体疾病的住院精神障碍患者未按要求及时组织会诊转诊的；
（二）住院精神障碍患者擅自离院的，未立即寻找并通知其监护人、近亲属或者送诊单位的。
任一情形 · 「违反本条例规定，精神卫生医疗机构及其工作人员有下列行为之一的，由旗县级以上人民政府卫生健康行政部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b498fa8ea938_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b498fa8ea938_48 (x1 x2 : Bool) :
    check_b498fa8ea938_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b498fa8ea938_48]
example : (check_b498fa8ea938_48 false false, check_b498fa8ea938_48 false true, check_b498fa8ea938_48 true false) =
    (false, true, true) := by decide

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文
第三十一条　任何组织和个人不得有下列行为：
（一）阻碍红十字会工作人员依法履行救援、救助、救护职责；
（二）制造、发布、传播涉及红十字会的虚假信息，损害红十字会名誉；
（三）冒用、滥用、篡改红十字标志和名称；
（四）利用红十字标志和名称牟利。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_6d56e5c5938b_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6d56e5c5938b_31 (x1 x2 x3 x4 : Bool) :
    check_6d56e5c5938b_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6d56e5c5938b_31, and_assoc]
example : (check_6d56e5c5938b_31 false false false false, check_6d56e5c5938b_31 false false false true, check_6d56e5c5938b_31 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文
第十三条　统计检查员执行统计检查任务时，有权发出《统计检查查询书》。被检查单位自收到《统计检查查询书》之日起十五日内对所查询的事项据实答复。
统计检查机构和统计检查员在进行统计检查时，有权检查被检查单位的统计台帐、原始记录及相关的会计凭证、会计帐簿、会计报表。
统计检查人员应当为被检查单位保守秘密。
日数余量 · 「自收到《统计检查查询书》之日起十五日内」
-/
def check_1ff5b670963e_13 := remaining .day 15
theorem rule_1ff5b670963e_13 (used : Nat) :
    (∃ r : Int, check_1ff5b670963e_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1ff5b670963e_13 .day 14, check_1ff5b670963e_13 .day 15, check_1ff5b670963e_13 .day 16, check_1ff5b670963e_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文
第三十五条　被处罚单位或者个人对行政处罚不服的，在接到处罚通知书之日起十五日内向作出处罚决定机关的上级主管机关申请复议或者向人民法院起诉。逾期不申请复议、不起诉也不履行的，作出处罚决定的机关可以向人民法院申请强制执行。
日数余量 · 「十五日内」
-/
def check_1ff5b670963e_35 := remaining .day 15
theorem rule_1ff5b670963e_35 (used : Nat) :
    (∃ r : Int, check_1ff5b670963e_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1ff5b670963e_35 .day 14, check_1ff5b670963e_35 .day 15, check_1ff5b670963e_35 .day 16, check_1ff5b670963e_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文
第四十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_8c196b277867_45 := reached 20240101
theorem rule_8c196b277867_45 (d : Nat) (h : check_8c196b277867_45 d) (later : Nat) (le : d ≤ later) :
    check_8c196b277867_45 later := reached_later h le
example : ¬ check_8c196b277867_45 20231231 ∧ check_8c196b277867_45 20240101 := by
  unfold check_8c196b277867_45 reached
  decide

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文
第四十四条　违反本条例规定，有下列行为之一的，由旗县级以上人民政府水行政主管部门责令限期改正，处5万元以上10万元以下罚款：
（一）生产纯净水、矿泉水、饮料、酒类等产品的企业未采取节水措施或者未将尾水回收利用；
（二）水上娱乐、游泳场馆、高尔夫球场和人工滑雪场等经营场所未安装节水设施；
（三）景观河、人工湖使用地下水、自来水。
任一情形 · 「违反本条例规定，有下列行为之一的，由旗县级以上人民政府水行政主管部门责令限期改正，处5万元以上10万元以下罚款：」
-/
def check_ca4ab8dafed7_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ca4ab8dafed7_44 (x1 x2 x3 : Bool) :
    check_ca4ab8dafed7_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ca4ab8dafed7_44, and_assoc]
example : (check_ca4ab8dafed7_44 false false false, check_ca4ab8dafed7_44 false false true, check_ca4ab8dafed7_44 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文
第四十七条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_ca4ab8dafed7_47 := reached 20250901
theorem rule_ca4ab8dafed7_47 (d : Nat) (h : check_ca4ab8dafed7_47 d) (later : Nat) (le : d ≤ later) :
    check_ca4ab8dafed7_47 later := reached_later h le
example : ¬ check_ca4ab8dafed7_47 20250831 ∧ check_ca4ab8dafed7_47 20250901 := by
  unfold check_ca4ab8dafed7_47 reached
  decide

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文
第三十四条　违反本条例第十二条、第二十五条规定，未按照规定进行打草的，由苏木乡镇人民政府或者街道办事处处每亩200元以上500元以下的罚款。
罚款区间 · 「200元以上500元以下的罚款」
-/
def check_f8399a4da9b8_34 := inBand 20000 50000
theorem rule_f8399a4da9b8_34 (fen : Nat) :
    check_f8399a4da9b8_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_f8399a4da9b8_34 19999, check_f8399a4da9b8_34 20000, check_f8399a4da9b8_34 50000, check_f8399a4da9b8_34 50001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文
第二十六条　行政执法监督机构对依法应当由有关机关处理的事项，移送有关机关处理；有关机关处理后，应当将处理情况在作出处理决定之日起二十日内书面告知行政执法监督机构。
行政执法监督机构实施行政执法监督时，发现行政执法人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索，应当移送监察机关，由监察机关依法调查处置。
日数余量 · 「二十日内」
-/
def check_b978bc9677f3_26 := remaining .day 20
theorem rule_b978bc9677f3_26 (used : Nat) :
    (∃ r : Int, check_b978bc9677f3_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b978bc9677f3_26 .day 19, check_b978bc9677f3_26 .day 20, check_b978bc9677f3_26 .day 21, check_b978bc9677f3_26 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文
第二十八条　行政执法监督机构在监督检查中发现违法或者不当的行政行为，应当向有关行政执法部门发出行政执法监督文书，有关行政执法部门应当在接到行政执法监督文书之日起三十日内将处理结果书面报告行政执法监督机构。
日数余量 · 「三十日内」
-/
def check_b978bc9677f3_28 := remaining .day 30
theorem rule_b978bc9677f3_28 (used : Nat) :
    (∃ r : Int, check_b978bc9677f3_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b978bc9677f3_28 .day 29, check_b978bc9677f3_28 .day 30, check_b978bc9677f3_28 .day 31, check_b978bc9677f3_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文
第三十条　行政执法部门具有下列情形之一的，应当由行政执法监督机构责令限期履行：
（一）无正当理由不履行法定职责的；
（二）无正当理由拖延履行法定职责的。
任一情形 · 「行政执法部门具有下列情形之一的，应当由行政执法监督机构责令限期履行：」
-/
def check_b978bc9677f3_30 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b978bc9677f3_30 (x1 x2 : Bool) :
    check_b978bc9677f3_30 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b978bc9677f3_30]
example : (check_b978bc9677f3_30 false false, check_b978bc9677f3_30 false true, check_b978bc9677f3_30 true false) =
    (false, true, true) := by decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文
第三十四条　行政执法行为有下列情形之一的，应当确认违法：
（一）行政执法部门不履行职责，责令其履行法定职责已无实际意义的；
（二）行政执法行为违法，不具有可撤销内容的；
（三）行政执法行为违法，依法不予撤销的；
（四）其他应当确认违法情形的。
任一情形 · 「行政执法行为有下列情形之一的，应当确认违法：」
-/
def check_b978bc9677f3_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b978bc9677f3_34 (x1 x2 x3 x4 : Bool) :
    check_b978bc9677f3_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b978bc9677f3_34, and_assoc]
example : (check_b978bc9677f3_34 false false false false, check_b978bc9677f3_34 false false false true, check_b978bc9677f3_34 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文
第六条　有下列情形之一的，由行为发生地的旗县级以上人民政府公安部门确认为见义勇为行为：
（一）同正在侵犯国家、集体、个人财产或者他人人身安全的违法行为进行斗争的；
（二）同正在危害国家安全和社会秩序的违法行为作斗争的；
（三）协助公安机关、国家安全机关和司法机关追捕犯罪嫌疑人事迹突出的；
（四）符合本条例第二条规定的其他见义勇为行为。
任一情形 · 「有下列情形之一的，由行为发生地的旗县级以上人民政府公安部门确认为见义勇为行为：」
-/
def check_3e34661575be_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3e34661575be_6 (x1 x2 x3 x4 : Bool) :
    check_3e34661575be_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3e34661575be_6, and_assoc]
example : (check_3e34661575be_6 false false false false, check_3e34661575be_6 false false false true, check_3e34661575be_6 true false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文
第十一条　使用计量器具不得有下列行为：
（一）破坏计量器具准确度的；
（二）伪造计量数据的；
（三）破坏计量检定封印的；
（四）使用超过检定周期或者检定不合格的计量器具的；
（五）使用国家明令禁止的计量器具的。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_67c8054eef66_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_67c8054eef66_11 (x1 x2 x3 x4 x5 : Bool) :
    check_67c8054eef66_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_67c8054eef66_11, and_assoc]
example : (check_67c8054eef66_11 false false false false false, check_67c8054eef66_11 false false false false true, check_67c8054eef66_11 true false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文
第三十六条　违反本条例规定，有下列行为之一的，由公安机关、边境管理部门、出入境边防检查机关按照职责权限处500元以上3000元以下罚款；情节严重的，处3000元以上1万元以下罚款，有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：
（一）容留、藏匿非法入境的中国公民；
（二）除执行边防公务外，在国界线我侧一公里地带鸣枪；
（三）擅自使役、宰杀、藏匿、变卖、私分或者以其他方式非法处置越界进入我国境内的邻国牲畜家禽。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_bb974b80623e_36 := inBand 50000 300000
theorem rule_bb974b80623e_36 (fen : Nat) :
    check_bb974b80623e_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_bb974b80623e_36 49999, check_bb974b80623e_36 50000, check_bb974b80623e_36 300000, check_bb974b80623e_36 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文
第四十条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_bb974b80623e_40 := reached 20260101
theorem rule_bb974b80623e_40 (d : Nat) (h : check_bb974b80623e_40 d) (later : Nat) (le : d ≤ later) :
    check_bb974b80623e_40 later := reached_later h le
example : ¬ check_bb974b80623e_40 20251231 ∧ check_bb974b80623e_40 20260101 := by
  unfold check_bb974b80623e_40 reached
  decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文
第三十二条　旗县级以上人民政府交通运输主管部门实施监督检查时，对没有车辆营运证又无法当场提供其他有效证明的车辆予以暂扣的，应当出具《道路运输车辆暂扣凭证》，并告知当事人依法享有的权利。对车载旅客改乘其他车辆提供必要帮助，所需费用由经营者承担。
当事人应当在十五日内到指定的交通运输主管部门接受处理。当事人履行行政处罚决定或者接受其他处理后，交通运输主管部门应当及时退还暂扣的运输车辆；当事人在法定期限内不申请行政复议或者提起行政诉讼，逾期不履行行政处罚决定的，交通运输主管部门可以依法申请人民法院强制执行。
交通运输主管部门应当妥善保管暂扣的运输车辆，不得收取或者变相收取保管费用，造成丢失、损坏的，应当依法赔偿。
日数余量 · 「十五日内」
-/
def check_71cb0ec0684f_32 := remaining .day 15
theorem rule_71cb0ec0684f_32 (used : Nat) :
    (∃ r : Int, check_71cb0ec0684f_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_71cb0ec0684f_32 .day 14, check_71cb0ec0684f_32 .day 15, check_71cb0ec0684f_32 .day 16, check_71cb0ec0684f_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文
第三十四条　违反本条例规定，有下列情形之一的，由旗县级以上人民政府交通运输主管部门责令改正，并处100元以上1000元以下的罚款：
（一）客运经营者站外揽客的；
（二）客运经营者提供服务的车辆类型、等级与所售客票不符的。
任一情形 · 「违反本条例规定，有下列情形之一的，由旗县级以上人民政府交通运输主管部门责令改正，并处100元以上1000元以下的罚款：」
-/
def check_71cb0ec0684f_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_71cb0ec0684f_34 (x1 x2 : Bool) :
    check_71cb0ec0684f_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_71cb0ec0684f_34]
example : (check_71cb0ec0684f_34 false false, check_71cb0ec0684f_34 false true, check_71cb0ec0684f_34 true false) =
    (false, true, true) := by decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文
第三十六条　违反本条例规定，一级客运站（场）没有配备或者不使用行包安全检查设备的，由旗县级以上人民政府交通运输主管部门责令限期改正；逾期未改正的，处1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_71cb0ec0684f_36 := inBand 100000 500000
theorem rule_71cb0ec0684f_36 (fen : Nat) :
    check_71cb0ec0684f_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_71cb0ec0684f_36 99999, check_71cb0ec0684f_36 100000, check_71cb0ec0684f_36 500000, check_71cb0ec0684f_36 500001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文
第三十七条　违反本条例规定，道路运输经营者未按规定进行道路运输经营许可证年度审验的，由旗县级以上人民政府交通运输主管部门给予警告，并处1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_71cb0ec0684f_37 := inBand 100000 300000
theorem rule_71cb0ec0684f_37 (fen : Nat) :
    check_71cb0ec0684f_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_71cb0ec0684f_37 99999, check_71cb0ec0684f_37 100000, check_71cb0ec0684f_37 300000, check_71cb0ec0684f_37 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文
第三十八条　违反本条例规定，营运汽车综合性能检测机构出具虚假检测结果的，由旗县级以上人民政府交通运输主管部门责令改正；有违法所得的，没收违法所得，处违法所得二倍以上五倍以下的罚款；违法所得不足5000元或者没有违法所得的，处5000元以上2万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_71cb0ec0684f_38 := inBand 500000 2000000
theorem rule_71cb0ec0684f_38 (fen : Nat) :
    check_71cb0ec0684f_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_71cb0ec0684f_38 499999, check_71cb0ec0684f_38 500000, check_71cb0ec0684f_38 2000000, check_71cb0ec0684f_38 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第十九条　邮政企业设置邮政营业场所，应当事先书面告知自治区邮政管理部门。
邮政企业撤销提供邮政普遍服务的邮政营业场所、停止办理或者限制办理邮政普遍服务和特殊服务，应当向自治区邮政管理部门提出书面申请。自治区邮政管理部门在受理申请之日起二十日内作出是否批准的决定，并在作出批准决定之日起十日内向社会公告。
因不可抗力或者其他特殊原因暂时停止办理或者限制办理邮政普遍服务业务的，邮政企业应当及时公告，采取相应的补救措施，并向自治区邮政管理部门报告。暂时停止办理或者限制办理邮政普遍服务业务的时间不得超过三个月。
日数余量 · 「自治区邮政管理部门在受理申请之日起二十日内」
-/
def check_af706742a885_19 := remaining .day 20
theorem rule_af706742a885_19 (used : Nat) :
    (∃ r : Int, check_af706742a885_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_af706742a885_19 .day 19, check_af706742a885_19 .day 20, check_af706742a885_19 .day 21, check_af706742a885_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第二十六条　邮政企业及其从业人员不得有下列行为：
（一）私自开拆、隐匿、毁弃、盗窃邮件，撕揭邮票，冒领用户款物；
（二）无故拒绝、拖延、中断邮政业务；
（三）泄露用户使用邮政服务的信息；
（四）擅自变更邮政普遍服务业务收费标准或者增加收费项目；
（五）强迫、误导用户使用高资费邮政业务；
（六）转让、出借、出租邮政专用的用品用具；
（七）法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_af706742a885_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_af706742a885_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_af706742a885_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_af706742a885_26, and_assoc]
example : (check_af706742a885_26 false false false false false false false, check_af706742a885_26 false false false false false false true, check_af706742a885_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第三十一条　有下列情形之一的，城镇居民楼的物业管理单位应当为投递提供必要协助：
（一）尚未设置信报箱（群、间）的；
（二）信报箱（群、间）因维修、破损等原因无法投递邮件的；
（三）信报箱（群、间）设置于城镇居民楼门禁以内无法投递邮件的。
任一情形 · 「有下列情形之一的，城镇居民楼的物业管理单位应当为投递提供必要协助：」
-/
def check_af706742a885_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_af706742a885_31 (x1 x2 x3 : Bool) :
    check_af706742a885_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_af706742a885_31, and_assoc]
example : (check_af706742a885_31 false false false, check_af706742a885_31 false false true, check_af706742a885_31 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第四十四条　任何单位和个人不得有下列行为：
（一）擅自迁移、毁损邮筒（箱）、邮政报刊亭、信报箱（群、间）等邮政设施；
（二）在邮政出入通道设摊、堆物，妨害用邮或者影响运邮车辆通行；
（三）伪造、涂改邮资凭证以及其他邮政有价证券、卡；
（四）伪造、买卖、盗用、转借邮政专用标志或者邮政用品用具生产监制证；
（五）私自开拆、非法扣留、隐匿、抽取、毁弃、盗窃他人邮件、快件或者撕揭邮票；
（六）非法拦截邮政专用运邮车辆，阻碍邮件、快件运输；
（七）擅自仿印邮票或者邮资图案；
（八）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_af706742a885_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_af706742a885_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_af706742a885_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_af706742a885_44, and_assoc]
example : (check_af706742a885_44 false false false false false false false false, check_af706742a885_44 false false false false false false false true, check_af706742a885_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第五十一条　违反本条例第二十条规定，邮政企业未按照寄递时限送达邮件的，由自治区邮政管理部门责令改正，并可处以1万元以下的罚款；情节严重的，处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_af706742a885_51 := inBand 1000000 3000000
theorem rule_af706742a885_51 (fen : Nat) :
    check_af706742a885_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_af706742a885_51 999999, check_af706742a885_51 1000000, check_af706742a885_51 3000000, check_af706742a885_51 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第五十二条　违反本条例第二十三条规定，新用户具备通邮条件，并办理了投递登记，十五日内未通邮的，由自治区邮政管理部门责令限期改正；逾期未改正的，处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_af706742a885_52 := inBand 1000000 3000000
theorem rule_af706742a885_52 (fen : Nat) :
    check_af706742a885_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_af706742a885_52 999999, check_af706742a885_52 1000000, check_af706742a885_52 3000000, check_af706742a885_52 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第五十三条　违反本条例第二十六条规定，邮政企业有下列行为之一的，由自治区邮政管理部门责令改正，并处以5000元以上3万元以下的罚款：
（一）无故拒绝、中断邮政业务的；
（二）擅自变更邮政普遍服务业务收费标准或者增加收费项目的；
（三）强迫、误导用户使用高资费邮政业务的。
任一情形 · 「违反本条例第二十六条规定，邮政企业有下列行为之一的，由自治区邮政管理部门责令改正，并处以5000元以上3万元以下的罚款：」
-/
def check_af706742a885_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_af706742a885_53 (x1 x2 x3 : Bool) :
    check_af706742a885_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_af706742a885_53, and_assoc]
example : (check_af706742a885_53 false false false, check_af706742a885_53 false false true, check_af706742a885_53 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第五十六条　邮政企业、快递企业有下列行为之一的，由邮政管理部门责令限期改正；逾期未改正的，处1000元以上5000元以下的罚款：
（一）未在寄件人交寄的物品包装物上加盖或者粘贴验视标识的；
（二）未经过专业培训的安检员操作安全检查设备或者未遵守安全检查设备操作规程的；安检作业时安检员从事与安检无关活动的。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_af706742a885_56 := inBand 100000 500000
theorem rule_af706742a885_56 (fen : Nat) :
    check_af706742a885_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_af706742a885_56 99999, check_af706742a885_56 100000, check_af706742a885_56 500000, check_af706742a885_56 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
