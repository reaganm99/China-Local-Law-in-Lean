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

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第十九条　县级以上地方人民政府水行政主管部门对申请材料齐全、符合法定形式的河道采砂申请，应当予以受理。
对申请材料不齐全或者不符合法定形式的，应当在五个工作日内一次告知需要补正的全部内容，逾期不告知补正内容的，自收到申请材料之日起即视为受理。
工作日数余量 · 「五个工作日内」
-/
def check_eed328498255_19 := remaining .workday 5
theorem rule_eed328498255_19 (used : Nat) :
    (∃ r : Int, check_eed328498255_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_eed328498255_19 .workday 4, check_eed328498255_19 .workday 5, check_eed328498255_19 .workday 6, check_eed328498255_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第三十三条　未依法办理河道采砂许可证擅自在河道采砂的，由县级以上地方人民政府水行政主管部门责令停止违法行为，没收违法所得和非法采砂机具，并按下列情形处以罚款：
（一）非法开采砂石量一百立方米以下的，处以一万元以上五万元以下的罚款；
（二）非法开采砂石量一百立方米以上一百五十立立方米以下的，处以五万元以上十万元以下的罚款；
（三）非法开采砂石量一百五十立方米以上二百立方米以下的，处以十万元以上十五万元以下的罚款；
（四）非法开采砂石量二百立方米以上三百立方米以下的，处以十五万元以上二十万元以下的罚款；
（五）非法开采砂石量三百立方米以上的，处以二十万元以上三十万元以下的罚款。
前款规定的违法行为，情节严重的，扣押或者没收非法采砂船舶；造成损失的，依法赔偿损失。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_eed328498255_33 := inBand 1000000 5000000
theorem rule_eed328498255_33 (fen : Nat) :
    check_eed328498255_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_eed328498255_33 999999, check_eed328498255_33 1000000, check_eed328498255_33 5000000, check_eed328498255_33 5000001) =
    (false, true, true, false) := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第三十五条　违反本条例第二十三条规定，伪造、倒卖、涂改、出租、出借或者以其他形式非法转让河道采砂许可证的，由县级以上地方人民政府水行政主管部门收缴或者吊销伪造、倒卖、涂改、出租、出借或者以其他形式非法转让的河道采砂许可证，没收违法所得，并处以一万元以上三万元以下的罚款，情节严重的，处以三万元以上五万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_eed328498255_35 := inBand 1000000 3000000
theorem rule_eed328498255_35 (fen : Nat) :
    check_eed328498255_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_eed328498255_35 999999, check_eed328498255_35 1000000, check_eed328498255_35 3000000, check_eed328498255_35 3000001) =
    (false, true, true, false) := by decide

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文
第十二条　除《中华人民共和国法律援助法》规定的情形外，当事人有下列情形之一的，申请法律援助不受经济困难条件的限制：
（一）军人、军属，烈士、因公牺牲军人、病故军人的遗属，六十周岁以上的退役士兵，参战参试、残疾、带病回乡的退役军人申请法律援助；
（二）因公牺牲人民警察、消防救援人员的遗属申请法律援助；
（三）孤儿、困境未成年人、残疾未成年人等特殊困难未成年人申请法律援助；
（四）通知辩护案件的被害人及其近亲属，需要申请法律援助提起刑事附带民事诉讼；
（五）刑事案件的未成年被害人及其法定代理人或者近亲属，需要申请法律援助提起刑事附带民事诉讼；
（六）务工人员申请支付劳动（劳务）报酬或者请求工伤保险待遇、因提供劳务造成的人身损害赔偿；
（七）农业种植（养殖）户因使用假冒伪劣生产资料请求损害赔偿；
（八）农村承包经营户因土地经营权流转纠纷主张民事权益；
（九）法律、法规、规章规定的其他情形。
任一情形 · 「除《中华人民共和国法律援助法》规定的情形外，当事人有下列情形之一的，申请法律援助不受经济困难条件的限制：」
-/
def check_7debec27dd99_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7debec27dd99_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7debec27dd99_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7debec27dd99_12, and_assoc]
example : (check_7debec27dd99_12 false false false false false false false false false, check_7debec27dd99_12 false false false false false false false false true, check_7debec27dd99_12 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文
第二十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_7debec27dd99_20 := reached 20250101
theorem rule_7debec27dd99_20 (d : Nat) (h : check_7debec27dd99_20 d) (later : Nat) (le : d ≤ later) :
    check_7debec27dd99_20 later := reached_later h le
example : ¬ check_7debec27dd99_20 20241231 ∧ check_7debec27dd99_20 20250101 := by
  unfold check_7debec27dd99_20 reached
  decide

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文
第四十九条　违反本条例第三十六条第一款规定，互联网地图服务单位未定期对互联网地图服务网站进行安全检测的，由县级以上地方人民政府测绘地理信息主管部门责令限期改正；拒不改正，造成严重后果的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1e26ca2df728_49 := inBand 1000000 10000000
theorem rule_1e26ca2df728_49 (fen : Nat) :
    check_1e26ca2df728_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1e26ca2df728_49 999999, check_1e26ca2df728_49 1000000, check_1e26ca2df728_49 10000000, check_1e26ca2df728_49 10000001) =
    (false, true, true, false) := by decide

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文
第五十一条　本条例自2020 年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_1e26ca2df728_51 := reached 20200801
theorem rule_1e26ca2df728_51 (d : Nat) (h : check_1e26ca2df728_51 d) (later : Nat) (le : d ≤ later) :
    check_1e26ca2df728_51 later := reached_later h le
example : ¬ check_1e26ca2df728_51 20200731 ∧ check_1e26ca2df728_51 20200801 := by
  unfold check_1e26ca2df728_51 reached
  decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第十七条　经营者向消费者提供商品或者服务，不得有下列行为：
（一）销售国家明令禁止生产或者销售的商品；
（二）不明码标价、不在醒目处公示价格、收取未予标明的费用；
（三）将提供的商品或者服务不进行提前告知而进行分解另行收费；
（四）使用非法定计量单位，或者使用不合格的计量器具，或者拒绝消费者对计量进行复核的要求；
（五）不按邮售、电视电话销售、网上销售承诺的商品或者服务的质量、性能、项目、时限履行义务；
（六）以行业规则、惯例、店规、内部规定、格式合同限制消费者合法权益，减轻或者免除自身责任；
（七）以联合定价、价格联盟的形式限制消费者自主消费；
（八）因经营者自身原因停止或者改变所提供商品或者服务而不事先告知。
禁止行为 · 「经营者向消费者提供商品或者服务，不得有下列行为：」
-/
def check_4ba3cd5029e6_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4ba3cd5029e6_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4ba3cd5029e6_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4ba3cd5029e6_17, and_assoc]
example : (check_4ba3cd5029e6_17 false false false false false false false false, check_4ba3cd5029e6_17 false false false false false false false true, check_4ba3cd5029e6_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第十八条　经营者提供商品或者服务有下列行为之一的，属于欺诈消费者的行为：
（一）销售掺杂、掺假、以假充真、以次充好商品的；
（二）使用不合格的计量器具计量，或者将包装物计入商品量值的；
（三）销售已使用过的商品或者经过维修的商品而未明示的；
（四）销售"处理品"、"等外品"等商品而未予明示的；
（五）以虚假的商品说明、商品标准、实物样品、现场演示等方式销售商品的；
（六）雇佣他人进行欺骗性诱导销售的；
（七）利用广播、电视、电影、报刊、网络等大众传播媒介对商品或者服务作虚假宣传的；
（八）以虚假的"有奖销售"、"还本销售"等方式销售商品的；
（九）假冒他人注册商标、商号销售商品或者提供服务的；
（十）伪造商品检验检疫证明销售商品的；
（十一）法律、法规规定的其他欺诈行为。
任一情形 · 「经营者提供商品或者服务有下列行为之一的，属于欺诈消费者的行为：」
-/
def check_4ba3cd5029e6_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4ba3cd5029e6_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4ba3cd5029e6_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4ba3cd5029e6_18, and_assoc]
example : (check_4ba3cd5029e6_18 false false false false false false false false false false false, check_4ba3cd5029e6_18 false false false false false false false false false false true, check_4ba3cd5029e6_18 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第二十二条　从事修理业的经营者，在接受消费者委托修理商品时，应当向消费者如实开具修理凭证。
承担修理责任的修理者，应当按照国家规定的期限修理；国家未规定修理期限的，应当按照双方约定的期限修复；并不得有下列行为：
（一）换取修理商品上的部件而不事前向消费者申明；
（二）虚列修理项目，或者修理无须修理的部件；
（三）在应当或者可以使用正规零配件的条件下，未经消费者同意使用替代零配件；
（四）擅自增加收费项目，或者提高收费标准；
（五）对所修理的部位在约定的包修期内拒绝返修或者重复收费。
禁止行为 · 「并不得有下列行为：」
-/
def check_4ba3cd5029e6_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4ba3cd5029e6_22 (x1 x2 x3 x4 x5 : Bool) :
    check_4ba3cd5029e6_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4ba3cd5029e6_22, and_assoc]
example : (check_4ba3cd5029e6_22 false false false false false, check_4ba3cd5029e6_22 false false false false true, check_4ba3cd5029e6_22 true false false false false) =
    (false, true, true) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第三十二条　供水、供电、供气、排污、有线电视、邮政、通讯、公用网络、公交客运、高速公路、殡葬等公用企业或者依法具有独占地位的经营者，所提供的社会产品或者服务应当符合国家强制标准或者双方约定。
未事先告知消费者需付费而提供的商品或者服务，由经营者承担因此发生的全部费用，不得以任何名目要求消费者支付，不得中断、终止、减少其应当提供的商品或者服务；违反国家的收费规定或者因计量器具不准而多收的费用，应当在核实之日起三十日内，一次性全部退还消费者；非因消费者原因造成计量增加的，不得要求消费者承担因此产生的费用。
经营者经营商品或者提供服务以计量作为结算依据的，应当标明法定计量单位，并自备和使用与其经营或者服务项目相应的、符合国家规定的计量器具，保证商品量的计量准确，结算量应当与实际量基本相符，商品的短缺量应当在国家规定允许的范围内。
经营者不得擅自中止其所提供的产品或者服务，需要暂停服务的，应当提前以有效方式告知消费者。
日数余量 · 「三十日内」
-/
def check_4ba3cd5029e6_32 := remaining .day 30
theorem rule_4ba3cd5029e6_32 (used : Nat) :
    (∃ r : Int, check_4ba3cd5029e6_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4ba3cd5029e6_32 .day 29, check_4ba3cd5029e6_32 .day 30, check_4ba3cd5029e6_32 .day 31, check_4ba3cd5029e6_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第三十六条　房地产经营者应当按照国家有关房屋保修规定，对消费者购买的商品房进行保修。在正常使用情况下，屋面防水工程、有防水要求的厨房、卫生间、房间和外墙面的防渗漏保修期限不低于五年；保修期限自商品房交付消费者之日起计算。
交付使用的商品房存在质量问题，在保修期内，房地产经营者应当在接到保修要求之日起3日内及时修理，保证修理质量并承担修复费用。公共部位的保修期自房地产经营者正式移交物业管理经营者之日起计算，修复费用由房地产经营者承担。
日数余量 · 「3日内」
-/
def check_4ba3cd5029e6_36 := remaining .day 3
theorem rule_4ba3cd5029e6_36 (used : Nat) :
    (∃ r : Int, check_4ba3cd5029e6_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4ba3cd5029e6_36 .day 2, check_4ba3cd5029e6_36 .day 3, check_4ba3cd5029e6_36 .day 4, check_4ba3cd5029e6_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第三十八条　非公益性非学历教育培训机构，不得有下列侵害受培训者的行为：
（一）不具备合法资格进行教育培训；
（二）以虚假条件诱骗参加培训；
（三）以虚假成绩证明教育培训的成效；
（四）违背事先的承诺，提高收费标准，擅自增加其他收费项目；
（五）违反承诺，不能提供或者不能完全提供合格的教师从事教学活动，不能提供相关的教学场所、教学设备、设施；
（六）违背承诺，降低生活设施的档次、水平，减少应当提供的服务项目或者内容；
（七）以不正当手段迫使受培训者终止学业；
（八）其他对受培训者不公平、不正当的行为。
经营者有前款行为之一的，应当在受培训者提出退学退款要求之日起五日内，退还除双方同意扣除的必要的生活费、学习资料费外的全部费用，并承担赔偿责任。
日数余量 · 「五日内」
-/
def check_4ba3cd5029e6_38 := remaining .day 5
theorem rule_4ba3cd5029e6_38 (used : Nat) :
    (∃ r : Int, check_4ba3cd5029e6_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4ba3cd5029e6_38 .day 4, check_4ba3cd5029e6_38 .day 5, check_4ba3cd5029e6_38 .day 6, check_4ba3cd5029e6_38 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第五十六条　消费者与经营者发生消费争议时，可以向保护消费者权益委员会投诉。
保护消费者权益委员会对消费者的投诉，应当在收到投诉之日起十个工作日内，作出受理或者不受理的决定并书面告知投诉人；不予受理的，应告知投诉人理由及争议解决途径，也可以将投诉转送有关行政管理部门处理。
保护消费者权益委员会受理投诉后，应当及时为消费者和经营者进行调解，促使双方达成调解协议。调解应当在三十个工作日内结束，但可以应消费者的要求延长调解期限。检验、鉴定、测量的时间不计算在内。
人民调解委员会可以在保护消费者权益委员会内设立调解机构，依法调解消费争议。
工作日数余量 · 「三十个工作日内」
-/
def check_4ba3cd5029e6_56 := remaining .workday 30
theorem rule_4ba3cd5029e6_56 (used : Nat) :
    (∃ r : Int, check_4ba3cd5029e6_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_4ba3cd5029e6_56 .workday 29, check_4ba3cd5029e6_56 .workday 30, check_4ba3cd5029e6_56 .workday 31, check_4ba3cd5029e6_56 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文
第六十三条　消防救援部门在消防监督检查中发现火灾隐患的，应当通知有关单位或者个人立即采取措施消除隐患；不及时消除隐患可能严重威胁公共安全的，消防救援部门应当依照规定对危险部位或者场所采取临时查封措施。
消防救援部门在消防监督检查中发现城乡消防安全布局、公共消防设施不符合消防安全要求，或者本地区存在影响公共安全的重大火灾隐患，应当由应急管理部门书面报告本级人民政府。
接到报告的人民政府应当在十个工作日内作出书面决定，并及时组织相关部门、单位采取措施消除隐患。
工作日数余量 · 「十个工作日内」
-/
def check_f0d06874fe7c_63 := remaining .workday 10
theorem rule_f0d06874fe7c_63 (used : Nat) :
    (∃ r : Int, check_f0d06874fe7c_63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f0d06874fe7c_63 .workday 9, check_f0d06874fe7c_63 .workday 10, check_f0d06874fe7c_63 .workday 11, check_f0d06874fe7c_63 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文
第七十一条　违反本条例第三十三条第一款、第三十八条、第四十一条第二款、第四十六条第一款、第五十八条第一款、第六十一条第二款、第三款规定，有下列情形之一的，由消防救援部门责令改正，可以处以罚款：
（一）公众聚集场所营业期间常闭式防火门处于开启状态，或者防火卷帘下堆放物品的；
（二）未按照规定对消防设施、器材进行维护保养检测的；
（三）未落实消防控制室值班制度的；
（四）公共娱乐场所营业期间动火施工的；
（五）应当接受消防安全专业培训的人员未经培训的；
（六）不如实提供火灾现场有关信息的；
（七）不如实提供与火灾调查有关情况的；
（八）擅自进入火灾封闭现场，或者清理、移动火灾现场物品的。
单位有前款第一项、第三项、第五项情形之一的，可以处一千元以上五千元以下的罚款；有前款第二项、第四项、第六项、第七项、第八项情形之一的，可以处五千元以上一万元以下的罚款。个人有前款第四项、第六项、第七项、第八项行为之一的，可以处警告或者五百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_f0d06874fe7c_71 := inBand 100000 500000
theorem rule_f0d06874fe7c_71 (fen : Nat) :
    check_f0d06874fe7c_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f0d06874fe7c_71 99999, check_f0d06874fe7c_71 100000, check_f0d06874fe7c_71 500000, check_f0d06874fe7c_71 500001) =
    (false, true, true, false) := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文
第七十二条　违反本条例第三十九条第一款规定，建筑构件、建筑材料、室内外装修装饰材料的防火性能不符合国家标准或者行业标准，或者人员密集场所室内装修、装饰未按照要求使用不燃、难燃材料的，由消防救援部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款，并对直接负责的主管人员和其他直接责任人员处五百元以上二千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_f0d06874fe7c_72 := inBand 500000 5000000
theorem rule_f0d06874fe7c_72 (fen : Nat) :
    check_f0d06874fe7c_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f0d06874fe7c_72 499999, check_f0d06874fe7c_72 500000, check_f0d06874fe7c_72 5000000, check_f0d06874fe7c_72 5000001) =
    (false, true, true, false) := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文
第七十六条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_f0d06874fe7c_76 := reached 20241101
theorem rule_f0d06874fe7c_76 (d : Nat) (h : check_f0d06874fe7c_76 d) (later : Nat) (le : d ≤ later) :
    check_f0d06874fe7c_76 later := reached_later h le
example : ¬ check_f0d06874fe7c_76 20241031 ∧ check_f0d06874fe7c_76 20241101 := by
  unfold check_f0d06874fe7c_76 reached
  decide

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文
第八条　有下列情形之一的，价格鉴证人员和价格鉴证机构负责人应当自行回避：
（一）与涉案当事人有亲属关系，或与该鉴证事项有利害关系的；
（二）与涉案当事人有其他关系，可能影响到鉴证结论公正性的。
任一情形 · 「有下列情形之一的，价格鉴证人员和价格鉴证机构负责人应当自行回避：」
-/
def check_c5d6f5f885ee_8 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c5d6f5f885ee_8 (x1 x2 : Bool) :
    check_c5d6f5f885ee_8 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c5d6f5f885ee_8]
example : (check_c5d6f5f885ee_8 false false, check_c5d6f5f885ee_8 false true, check_c5d6f5f885ee_8 true false) =
    (false, true, true) := by decide

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文
第十六条　价格鉴证机构应当在受理之日起七个工作日内作出价格鉴证结论书；与办案机关另有约定的从其约定；法律、法规另有规定的从其规定。
工作日数余量 · 「七个工作日内」
-/
def check_c5d6f5f885ee_16 := remaining .workday 7
theorem rule_c5d6f5f885ee_16 (used : Nat) :
    (∃ r : Int, check_c5d6f5f885ee_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_c5d6f5f885ee_16 .workday 6, check_c5d6f5f885ee_16 .workday 7, check_c5d6f5f885ee_16 .workday 8, check_c5d6f5f885ee_16 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文
第二十一条　有下列情形之一的，该行政区域内的涉案财物价格鉴证由上一级价格鉴证机构进行：
（一）价格鉴证机构未设立的；
（二）价格鉴证机构未取得价格鉴证机构资质证的；
（三）价格鉴证机构因违法被责令整改的；
（四）价格鉴证机构被吊销价格鉴证机构资质证的。
任一情形 · 「有下列情形之一的，该行政区域内的涉案财物价格鉴证由上一级价格鉴证机构进行：」
-/
def check_c5d6f5f885ee_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c5d6f5f885ee_21 (x1 x2 x3 x4 : Bool) :
    check_c5d6f5f885ee_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c5d6f5f885ee_21, and_assoc]
example : (check_c5d6f5f885ee_21 false false false false, check_c5d6f5f885ee_21 false false false true, check_c5d6f5f885ee_21 true false false false) =
    (false, true, true) := by decide

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文
第二十三条　违反本条例第七条规定，未取得价格鉴证资质的机构擅自进行价格鉴证的，其出具的鉴证结论无效，由价格主管部门予以警告；有违法所得的，没收违法所得，并处以违法所得一倍以上五倍以下的罚款；无违法所得的，并处以2000元以上一万元以下的罚款。
罚款区间 · 「2000元以上一万元以下的罚款」
-/
def check_c5d6f5f885ee_23 := inBand 200000 1000000
theorem rule_c5d6f5f885ee_23 (fen : Nat) :
    check_c5d6f5f885ee_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c5d6f5f885ee_23 199999, check_c5d6f5f885ee_23 200000, check_c5d6f5f885ee_23 1000000, check_c5d6f5f885ee_23 1000001) =
    (false, true, true, false) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第十九条　从事港口经营应当具备国家有关港口经营管理规定的条件，并向港口所在地的县级以上港口行政管理部门提出书面申请。港口行政管理部门在受理书面申请之日起30日内作出许可或者不予许可的决定。
港口经营人不再具备许可条件的，由县级以上港口行政管理部门责令其限期整改；逾期仍未达到许可条件的，责令其停止经营活动，并吊销其港口经营许可证。
从事危险货物港口作业的港口经营人，还应当具备相应的条件，并依照国家有关港口危险货物管理的规定，向港口所在地的市级港口行政管理部门申请危险货物港口作业资质认定。
从事特种、危险货物港口作业的操作人员，应当参加国家规定的安全作业培训与考核，取得相应的上岗资格后，方可上岗作业。
日数余量 · 「30日内」
-/
def check_23adc7135764_19 := remaining .day 30
theorem rule_23adc7135764_19 (used : Nat) :
    (∃ r : Int, check_23adc7135764_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_23adc7135764_19 .day 29, check_23adc7135764_19 .day 30, check_23adc7135764_19 .day 31, check_23adc7135764_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第二十七条　港区内禁止下列行为：
（一）放置影响港口安全生产的障碍物；
（二）向港区水域倾倒泥土、砂石和其他固体废弃物；
（三）排放超过规定标准的有毒、有害物质；
（四）在港区水域内从事养殖、种植和捕捞活动；
（五）损坏港区内的公共标志、港口公用基础设施；
（六）擅自在港区从事采掘、爆破、挖砂等活动；
（七）影响港口安全、作业和破坏、污染港区的其他行为。
禁止行为 · 「港区内禁止下列行为：」
-/
def check_23adc7135764_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_23adc7135764_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_23adc7135764_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_23adc7135764_27, and_assoc]
example : (check_23adc7135764_27 false false false false false false false, check_23adc7135764_27 false false false false false false true, check_23adc7135764_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第三十五条　违反本条例规定有下列行为之一的，由县级以上港口行政管理部门责令其限期改正；逾期不改正的，由作出限期改正决定的机关申请人民法院强制拆除违法建设的设施，并可处以1万元以上5万元以下的罚款；情节严重的，可依法注销其港口岸线使用许可：
（一）违反港口总体规划或者未经依法批准，在港区内建设建筑物、构筑物及其他设施的；
（二）未经依法批准使用港口岸线，擅自改变港口岸线使用范围、功能或者转让岸线使用权的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_23adc7135764_35 := inBand 1000000 5000000
theorem rule_23adc7135764_35 (fen : Nat) :
    check_23adc7135764_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_23adc7135764_35 999999, check_23adc7135764_35 1000000, check_23adc7135764_35 5000000, check_23adc7135764_35 5000001) =
    (false, true, true, false) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第三十六条　违反本条例规定有下列行为之一的，由县级以上港口行政管理部门责令其限期改正；逾期不改正的，由港口行政管理部门组织恢复、消除，所需费用由责任人承担，并处以3000元以上3万元以下的罚款；造成损失的，应当依法予以赔偿：
（一）未按规定清除港区内的废弃物、遗留物的；
（二）放置影响港口安全生产的障碍物；
（三）损坏港区内的公共标志、港口公用基础设施的；
（四）临时使用港口岸线期满，不及时拆除临时建筑设施的；
（五）未经批准擅自在港口规划区外设立港口设施的。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_23adc7135764_36 := inBand 300000 3000000
theorem rule_23adc7135764_36 (fen : Nat) :
    check_23adc7135764_36 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_23adc7135764_36 299999, check_23adc7135764_36 300000, check_23adc7135764_36 3000000, check_23adc7135764_36 3000001) =
    (false, true, true, false) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第三十七条　违反本条例第二十条规定，港口经营人明知船舶无经营资格、超越经营范围或者无船舶证书、无船员证书而为其提供港口服务的，由县级以上港口行政管理部门责令其立即改正，没收其违法所得；情节严重的，可处以3000元以上3万元以下的罚款。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_23adc7135764_37 := inBand 300000 3000000
theorem rule_23adc7135764_37 (fen : Nat) :
    check_23adc7135764_37 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_23adc7135764_37 299999, check_23adc7135764_37 300000, check_23adc7135764_37 3000000, check_23adc7135764_37 3000001) =
    (false, true, true, false) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第三十八条　违反本条例第二十六条规定，港口经营人不服从疏港指挥调度的，由县级以上港口行政管理部门予以警告；拒不服从的，对港口经营人或者责任人处以2000元以上2万元以下的罚款；造成严重后果的,可依法吊销其港口经营许可证。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_23adc7135764_38 := inBand 200000 2000000
theorem rule_23adc7135764_38 (fen : Nat) :
    check_23adc7135764_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_23adc7135764_38 199999, check_23adc7135764_38 200000, check_23adc7135764_38 2000000, check_23adc7135764_38 2000001) =
    (false, true, true, false) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第三十九条　违反本条例第二十九条规定，逾期未清除港口水域内的沉船、沉物、漂浮物，由县级以上港口行政管理部门、海事管理机构组织清除的，清除费用由沉船、沉物、漂浮物所有人或者责任人承担；所有人或者责任人拒不清除的，县级以上港口行政管理部门、海事管理机构可处以2000元以上2万元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_23adc7135764_39 := inBand 200000 2000000
theorem rule_23adc7135764_39 (fen : Nat) :
    check_23adc7135764_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_23adc7135764_39 199999, check_23adc7135764_39 200000, check_23adc7135764_39 2000000, check_23adc7135764_39 2000001) =
    (false, true, true, false) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第四十条　违反本条例第三十条规定，未按规定停泊或者未配备保证船舶停泊安全的值守人员的，由县级以上港口行政管理部门责令其改正；拒不改正的，县级以上港口行政管理部门、海事管理机构可对船舶所有人或者责任人处以2000元以上2万元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_23adc7135764_40 := inBand 200000 2000000
theorem rule_23adc7135764_40 (fen : Nat) :
    check_23adc7135764_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_23adc7135764_40 199999, check_23adc7135764_40 200000, check_23adc7135764_40 2000000, check_23adc7135764_40 2000001) =
    (false, true, true, false) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第四十一条　违反本条例第三十一条规定，由县级以上港口行政管理部门、海事管理机构责令其限期整改；拒不改正的，可处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_23adc7135764_41 := inBand 100000 1000000
theorem rule_23adc7135764_41 (fen : Nat) :
    check_23adc7135764_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_23adc7135764_41 99999, check_23adc7135764_41 100000, check_23adc7135764_41 1000000, check_23adc7135764_41 1000001) =
    (false, true, true, false) := by decide

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文
第十八条　本省严格控制占用湿地。
禁止占用国家重要湿地，国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目等除外。
建设项目选址、选线应当避让湿地，无法避让的应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。
建设项目规划选址、选线审批或者核准时，涉及省级重要湿地的，应当征求省人民政府林业草原主管部门的意见；涉及一般湿地的，应当按照管理权限，征求县（市、区）人民政府有关主管部门的意见。主管部门应当在十个工作日内出具意见。
建设项目确需临时占用湿地的，应当依照《中华人民共和国土地管理法》等有关法律法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
工作日数余量 · 「十个工作日内」
-/
def check_885e8e373a45_18 := remaining .workday 10
theorem rule_885e8e373a45_18 (used : Nat) :
    (∃ r : Int, check_885e8e373a45_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_885e8e373a45_18 .workday 9, check_885e8e373a45_18 .workday 10, check_885e8e373a45_18 .workday 11, check_885e8e373a45_18 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文
第二十四条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）破坏鱼类等水生生物洄游通道，破坏野生动植物的原生地、栖息地和迁徙通道；
（六）引进、释放或者丢弃外来物种；
（七）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_885e8e373a45_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_885e8e373a45_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_885e8e373a45_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_885e8e373a45_24, and_assoc]
example : (check_885e8e373a45_24 false false false false false false false, check_885e8e373a45_24 false false false false false false true, check_885e8e373a45_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文
第四十八条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_885e8e373a45_48 := reached 20241201
theorem rule_885e8e373a45_48 (d : Nat) (h : check_885e8e373a45_48 d) (later : Nat) (le : d ≤ later) :
    check_885e8e373a45_48 later := reached_later h le
example : ¬ check_885e8e373a45_48 20241130 ∧ check_885e8e373a45_48 20241201 := by
  unfold check_885e8e373a45_48 reached
  decide

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文
第二十一条　烟草专卖行政执法人员在执行公务时，应当遵守以下规定：
（一）执法时不得少于两名执法人员，并应当按照规定佩戴徽章，出示证件；
（二）收集证据时，可以采取抽样取证的方法；在证据可能灭失或者以后难以取得的情况下，经本级烟草专卖行政主管部门负责人批准，可以先行登记保存，并应当在七日内及时作出处理决定，在此期间，当事人或者有关人员不得销毁或者转移证据。
日数余量 · 「七日内」
-/
def check_faf0861f09f6_21 := remaining .day 7
theorem rule_faf0861f09f6_21 (used : Nat) :
    (∃ r : Int, check_faf0861f09f6_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_faf0861f09f6_21 .day 6, check_faf0861f09f6_21 .day 7, check_faf0861f09f6_21 .day 8, check_faf0861f09f6_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文
第二十八条　经营者违反本条例规定，无烟草专卖零售许可证经营烟草制品零售业务的，由县级以上烟草专卖行政主管部门责令停止经营烟草制品零售业务，没收违法所得，处违法经营总额百分之二十以上百分之五十以下的罚款；违法经营的烟草制品可以由县级以上烟草专卖行政主管部门按照市场批发价的百分之七十予以收购。烟草专卖零售经营者未亮证经营的，由县级以上烟草专卖行政主管部门责令改正；拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_faf0861f09f6_28 := inBand 5000 20000
theorem rule_faf0861f09f6_28 (fen : Nat) :
    check_faf0861f09f6_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_faf0861f09f6_28 4999, check_faf0861f09f6_28 5000, check_faf0861f09f6_28 20000, check_faf0861f09f6_28 20001) =
    (false, true, true, false) := by decide

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文
第三十条　违反本条例规定，利用自动售货机或者其他自动售货形式，销售或者变相销售烟草制品，或者通过信息网络销售烟草专卖品的，由县级以上烟草专卖行政主管部门责令改正，处三万元以上十万元以下的罚款。
取得烟草专卖零售许可证的单位或者个人利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品，或者通过信息网络销售烟草专卖品的，除按照本条第一款予以罚款外，责令持证人暂停烟草专卖业务、进行改正，拒不改正或者改正不符合要求的，依法吊销烟草专卖零售许可证。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_faf0861f09f6_30 := inBand 3000000 10000000
theorem rule_faf0861f09f6_30 (fen : Nat) :
    check_faf0861f09f6_30 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_faf0861f09f6_30 2999999, check_faf0861f09f6_30 3000000, check_faf0861f09f6_30 10000000, check_faf0861f09f6_30 10000001) =
    (false, true, true, false) := by decide

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文
第三十四条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_faf0861f09f6_34 := reached 20260501
theorem rule_faf0861f09f6_34 (d : Nat) (h : check_faf0861f09f6_34 d) (later : Nat) (le : d ≤ later) :
    check_faf0861f09f6_34 later := reached_later h le
example : ¬ check_faf0861f09f6_34 20260430 ∧ check_faf0861f09f6_34 20260501 := by
  unfold check_faf0861f09f6_34 reached
  decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第三十六条　燃气汽车加气站应当使用符合国家和省规定的站用设施设备，并按照规定安装、检验、使用、维护、修理；在显著位置公示车用燃气瓶充装和使用的安全注意事项；建立业务记录和站用设施设备档案，按照规定向相关部门报送统计资料。
燃气汽车加气站不得有下列行为：
（一）未经许可充装车用燃气瓶以外的其他装置；
（二）充装无使用登记证、与使用登记信息不一致、超出检验期限的车用燃气瓶；
（三）在燃气泄漏、燃气压力异常，附近发生火灾、雷击天气等危险情况下加气或者卸气；
（四）法律、法规关于燃气汽车加气站的其他禁止性行为。
禁止行为 · 「燃气汽车加气站不得有下列行为：」
-/
def check_ce5c5d4d2554_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ce5c5d4d2554_36 (x1 x2 x3 x4 : Bool) :
    check_ce5c5d4d2554_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ce5c5d4d2554_36, and_assoc]
example : (check_ce5c5d4d2554_36 false false false false, check_ce5c5d4d2554_36 false false false true, check_ce5c5d4d2554_36 true false false false) =
    (false, true, true) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第三十八条　燃气企业不得有下列行为：
（一）拒绝向燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）提供不符合国家质量标准的燃气；
（三）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（四）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（五）向个人或者未取得燃气经营许可的单位供应用于经营的燃气；
（六）在不具备安全条件的场所储存燃气；
（七）要求燃气用户购买其提供、指定的产品或者服务；
（八）擅自为非自有气瓶充装燃气；
（九）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（十）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十一）掺混二甲醚，向燃气用户配送工业丙烷、醇基燃料、生物质燃油等燃料；
（十二）法律、法规关于燃气经营的其他禁止性行为。
禁止行为 · 「燃气企业不得有下列行为：」
-/
def check_ce5c5d4d2554_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_ce5c5d4d2554_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_ce5c5d4d2554_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_ce5c5d4d2554_38, and_assoc]
example : (check_ce5c5d4d2554_38 false false false false false false false false false false false false, check_ce5c5d4d2554_38 false false false false false false false false false false false true, check_ce5c5d4d2554_38 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第四十五条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线，将连接管埋入墙内；
（三）在不具备安全条件的场所使用、储存燃气；
（四）盗用燃气、改变燃气用途或者转供燃气；
（五）安装、使用不符合气源要求或者国家明令淘汰的燃气燃烧器具、连接管、安全装置；
（六）擅自充装液化石油气、更换或者损坏气瓶及其气瓶配件、检验标志；
（七）擅自安装、改装、拆除户内燃气设施和计量装置；
（八）法律、法规规定的其他禁止性行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_ce5c5d4d2554_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ce5c5d4d2554_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ce5c5d4d2554_45 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ce5c5d4d2554_45, and_assoc]
example : (check_ce5c5d4d2554_45 false false false false false false false false, check_ce5c5d4d2554_45 false false false false false false false true, check_ce5c5d4d2554_45 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第六十五条　违反本条例第二十一条第三款规定，建设单位未在规定时间内向所在地城建档案管理机构移交燃气设施建设工程档案的，由所在地县（市、区）人民政府住房城乡建设主管部门责令限期移交，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ce5c5d4d2554_65 := inBand 1000000 5000000
theorem rule_ce5c5d4d2554_65 (fen : Nat) :
    check_ce5c5d4d2554_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ce5c5d4d2554_65 999999, check_ce5c5d4d2554_65 1000000, check_ce5c5d4d2554_65 5000000, check_ce5c5d4d2554_65 5000001) =
    (false, true, true, false) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第六十六条　违反本条例第二十二条第二款规定，未依法取得燃气经营许可从事燃气经营活动的，由县级以上地方人民政府燃气管理部门责令停止违法行为，情节轻微的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上三十万元以下的罚款；情节特别严重的，处三十万元以上五十万元以下的罚款。有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ce5c5d4d2554_66 := inBand 5000000 10000000
theorem rule_ce5c5d4d2554_66 (fen : Nat) :
    check_ce5c5d4d2554_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ce5c5d4d2554_66 4999999, check_ce5c5d4d2554_66 5000000, check_ce5c5d4d2554_66 10000000, check_ce5c5d4d2554_66 10000001) =
    (false, true, true, false) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第六十七条　违反本条例第三十四条第三款规定，燃气经营企业在经营区域内未直接向燃气用户销售配送瓶装燃气的，由县级以上地方人民政府燃气管理部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_ce5c5d4d2554_67 := inBand 1000000 10000000
theorem rule_ce5c5d4d2554_67 (fen : Nat) :
    check_ce5c5d4d2554_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ce5c5d4d2554_67 999999, check_ce5c5d4d2554_67 1000000, check_ce5c5d4d2554_67 10000000, check_ce5c5d4d2554_67 10000001) =
    (false, true, true, false) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第六十八条　违反本条例第五十三条第二款规定，毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志的，由县级以上地方人民政府燃气管理部门责令限期改正，恢复原状，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_ce5c5d4d2554_68 := inBand 50000 500000
theorem rule_ce5c5d4d2554_68 (fen : Nat) :
    check_ce5c5d4d2554_68 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ce5c5d4d2554_68 49999, check_ce5c5d4d2554_68 50000, check_ce5c5d4d2554_68 500000, check_ce5c5d4d2554_68 500001) =
    (false, true, true, false) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第七十条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_ce5c5d4d2554_70 := reached 20251001
theorem rule_ce5c5d4d2554_70 (d : Nat) (h : check_ce5c5d4d2554_70 d) (later : Nat) (le : d ≤ later) :
    check_ce5c5d4d2554_70 later := reached_later h le
example : ¬ check_ce5c5d4d2554_70 20250930 ∧ check_ce5c5d4d2554_70 20251001 := by
  unfold check_ce5c5d4d2554_70 reached
  decide

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文
第六十三条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_8e0aa98900ac_63 := reached 20251001
theorem rule_8e0aa98900ac_63 (d : Nat) (h : check_8e0aa98900ac_63 d) (later : Nat) (le : d ≤ later) :
    check_8e0aa98900ac_63 later := reached_later h le
example : ¬ check_8e0aa98900ac_63 20250930 ∧ check_8e0aa98900ac_63 20251001 := by
  unfold check_8e0aa98900ac_63 reached
  decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第十一条　新建物业按照下列规定划分物业服务区域：
（一）分期建设或者二个以上单位共同建设的整体规划项目，应当按照其整体规划建设项目确定的用地范围，划分为一个物业服务区域；
（二）住宅和非住宅等不同物业类型，具有独立的配套设施设备并能够独立管理的，可以划分为不同的物业服务区域。
建设单位应当在办理商品房预售许可或者现房销售前，持建设用地规划许可证、建设工程规划许可证、项目规划设计方案等资料，向项目所在地县（市、区）人民政府住房城乡建设主管部门办理物业服务区域备案。住房城乡建设主管部门应当自受理之日起二十日内予以备案。对不符合物业服务区域划分规定的，应当告知建设单位重新划分。经备案的物业服务区域，由县（市、区）人民政府住房城乡建设主管部门及时告知物业所在地街道办事处（乡镇人民政府）。
建设单位应当将经备案的物业服务区域以书面说明和图纸形式在房屋销售现场的显著位置公示。
日数余量 · 「自受理之日起二十日内」
-/
def check_c3961b007c34_11 := remaining .day 20
theorem rule_c3961b007c34_11 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c3961b007c34_11 .day 19, check_c3961b007c34_11 .day 20, check_c3961b007c34_11 .day 21, check_c3961b007c34_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第二十五条　符合本条例第二十四条规定应当召开首次业主大会会议情形之一的，建设单位应当在三十日内向物业所在地街道办事处（乡镇人民政府）提出设立业主大会的书面报告，并在物业服务区域内公告。建设单位提交的书面报告应当附筹备首次业主大会会议所需的下列资料：
（一）物业服务区域划分备案情况；
（二）物业服务区域内建筑物面积清册；
（三）包括专有部分面积、业主姓名和联系方式等内容的业主名册；
（四）建筑规划总平面图；
（五）物业服务用房、业主委员会用房配置证明；
（六）其他有关的文件资料。
建设单位未按时书面报告设立业主大会的，同一物业服务区域内二十名以上业主联名可以向物业所在地街道办事处（乡镇人民政府）提出设立业主大会的书面申请，并提供业主身份证明材料。
日数余量 · 「三十日内」
-/
def check_c3961b007c34_25 := remaining .day 30
theorem rule_c3961b007c34_25 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3961b007c34_25 .day 29, check_c3961b007c34_25 .day 30, check_c3961b007c34_25 .day 31, check_c3961b007c34_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第二十六条　街道办事处（乡镇人民政府）应当在收到设立业主大会的书面报告或者书面申请后十日内，向商品房销售主管部门、建设单位或者物业服务人核实是否符合召开首次业主大会会议的情形。符合的，应当在收到书面报告或者书面申请后三十日内指导成立业主大会筹备组，筹备召开首次业主大会会议；不符合的，应当告知原因，并在该物业服务区域显著位置公示。筹备组发布的通知或者公告，应当加盖街道办事处（乡镇人民政府）印章。
筹备组一般由业主代表和街道办事处（乡镇人民政府）、社区（村）党组织、居（村）民委员会、辖区公安派出所、建设单位代表组成。筹备组人数应当为单数，其中业主代表人数不低于筹备组总人数的二分之一。
筹备组中的业主代表由街道办事处（乡镇人民政府）根据业主自荐或者推荐确定，并在物业服务区域显著位置公示。筹备组组长由街道办事处（乡镇人民政府）、居（村）民委员会代表担任。
建设单位、业主、物业服务人应当对筹备组筹备工作和召开首次业主大会会议给予配合，不得阻扰。
日数余量 · 「三十日内」
-/
def check_c3961b007c34_26 := remaining .day 30
theorem rule_c3961b007c34_26 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3961b007c34_26 .day 29, check_c3961b007c34_26 .day 30, check_c3961b007c34_26 .day 31, check_c3961b007c34_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第二十八条　筹备组应当自公告成立之日起六个月内组织召开首次业主大会会议，逾期不能召开的，筹备组自行解散。
筹备组应当在业主委员会依法成立之日起十日内，将筹备经费的使用情况在物业服务区域显著位置公示，在向业主委员会移交筹备期间的全部资料后解散。
剩余筹备经费应当纳入业主共有资金账户。
日数余量 · 「十日内」
-/
def check_c3961b007c34_28 := remaining .day 10
theorem rule_c3961b007c34_28 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c3961b007c34_28 .day 9, check_c3961b007c34_28 .day 10, check_c3961b007c34_28 .day 11, check_c3961b007c34_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第三十二条　业主委员会是业主大会的执行机构，由业主大会选举产生，五人至十五人单数组成，每届任期不超过五年，具体任期由业主大会决定。业主委员会主任、副主任由本届业主委员会在其成员中推选产生。业主委员会成员出缺时，设有候补委员的，由候补委员依次递补。
业主委员会召开会议应当有过半数成员出席，作出的决定应当经全体成员过半数同意。
业主委员会的决定应当自作出之日起三日内在物业服务区域显著位置公告，并通过互联网方式告知业主。
日数余量 · 「自作出之日起三日内」
-/
def check_c3961b007c34_32 := remaining .day 3
theorem rule_c3961b007c34_32 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c3961b007c34_32 .day 2, check_c3961b007c34_32 .day 3, check_c3961b007c34_32 .day 4, check_c3961b007c34_32 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第三十五条　业主委员会应当自选举产生之日起三十日内持以下材料向物业所在地街道办事处（乡镇人民政府）备案：
（一）业主大会设立和业主委员会选举的情况；
（二）业主大会表决通过的管理规约、业主大会议事规则；
（三）业主大会决定的其他重大事项。
备案材料齐备的，街道办事处（乡镇人民政府）应当在收到备案材料十五个工作日内发出备案通知书，并抄送公安派出所、县（市、区）人民政府住房城乡建设主管部门。
业主委员会办理备案后，应当依法刻制业主大会、业主委员会印章。业主委员会持备案通知书、印章等向物业所在地县（市、区）人民政府市场监管部门申请办理业主大会社会信用代码登记，开设业主共有资金账户，在共有资金账户中设立业主委员会工作经费和补贴科目。
本条例施行前开设的业主委员会资金账户，按照前款规定依法变更为业主共有资金账户。
业主委员会应当将相关情况在物业服务区域显著位置公告。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_c3961b007c34_35 := remaining .day 30
theorem rule_c3961b007c34_35 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3961b007c34_35 .day 29, check_c3961b007c34_35 .day 30, check_c3961b007c34_35 .day 31, check_c3961b007c34_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第三十七条　业主委员会应当及时在物业服务区域显著位置和通过互联网方式公示下列事项，并将相关资料存档：
（一）管理规约、业主大会议事规则；
（二）业主大会和业主委员会的决定；
（三）物业服务合同；
（四）物业共有部分的使用和经营收益的收支情况；
（五）业主大会和业主委员会工作经费的收支情况；
（六）建筑物及其附属设施的维修资金的筹集、使用情况；
（七）业主委员会成员支付物业费、交存建筑物及其附属设施的维修资金等情况；
（八）法律、法规规定和管理规约约定的其他应当向业主公开的情况和资料。
前款第一项、第三项的事项应当持续公示；前款第二项的事项应当在作出决定之日起三日内公示，公示期不少于三十日；前款第四项至第八项的事项，应当每半年至少公示一次，公示期不少于三十日。
日数余量 · 「三日内」
-/
def check_c3961b007c34_37 := remaining .day 3
theorem rule_c3961b007c34_37 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c3961b007c34_37 .day 2, check_c3961b007c34_37 .day 3, check_c3961b007c34_37 .day 4, check_c3961b007c34_37 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第三十九条　业主大会、业主委员会应当依法履行职责。业主大会、业主委员会作出的决定违反法律、法规的，物业所在地的街道办事处（乡镇人民政府）或者县（市、区）人民政府住房城乡建设主管部门自收到投诉或者发现之日起三十日内，应当依法作出处理决定，并通告全体业主。
日数余量 · 「自收到投诉或者发现之日起三十日内」
-/
def check_c3961b007c34_39 := remaining .day 30
theorem rule_c3961b007c34_39 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3961b007c34_39 .day 29, check_c3961b007c34_39 .day 30, check_c3961b007c34_39 .day 31, check_c3961b007c34_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第四十一条　经专有部分面积占比百分之二十以上的业主且人数占比百分之二十以上的业主联名，可以向业主委员会提出罢免业主委员会部分成员的书面建议，业主委员会应当自收到罢免建议之日起三十日内提请业主大会表决。业主委员会未按时提请业主大会表决的，提出罢免建议的业主可以请求街道办事处（乡镇人民政府）责令限期召开业主大会会议；逾期未召开的，由街道办事处（乡镇人民政府）组织召开。
业主可以依照前款规定，向街道办事处（乡镇人民政府）提出罢免业主委员会全体成员的书面建议，街道办事处（乡镇人民政府）应当组织召开业主大会会议进行表决。
日数余量 · 「自收到罢免建议之日起三十日内」
-/
def check_c3961b007c34_41 := remaining .day 30
theorem rule_c3961b007c34_41 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3961b007c34_41 .day 29, check_c3961b007c34_41 .day 30, check_c3961b007c34_41 .day 31, check_c3961b007c34_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第四十五条　新一届业主委员会产生之日起十日内，上一届业主委员会应当在街道办事处（乡镇人民政府）监督下将其保管的有关凭证、档案等文件资料、印章及其他属于全体业主共有的财物，移交给新一届业主委员会。拒不移交的，新一届业主委员会可以请求街道办事处（乡镇人民政府）责令移交。有侵占公共财物、隐匿会计账簿等违法行为的，由公安机关依法调查、处理。
业主委员会任期届满，换届未产生新一届业主委员会的，原业主委员会应当向街道办事处（乡镇人民政府）指定单位移交前款资料，由指定单位代为保管。
日数余量 · 「十日内」
-/
def check_c3961b007c34_45 := remaining .day 10
theorem rule_c3961b007c34_45 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c3961b007c34_45 .day 9, check_c3961b007c34_45 .day 10, check_c3961b007c34_45 .day 11, check_c3961b007c34_45 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第五十三条　物业服务人不得有下列行为：
（一）违反物业服务合同减少服务内容，降低服务标准，擅自设置收费项目和提高收费标准；
（二）擅自利用业主共有部分开展经营活动；
（三）挪用、侵占、隐瞒业主共有部分收益；
（四）抬高、虚增、截留由业主支付的建筑物及其附属设施的维修资金、电梯检测维修费用以及业主共同支付的其他费用；
（五）泄露业主信息；
（六）强制业主通过指纹、人脸识别等生物信息方式使用共用设施设备；
（七）采取停止供水、供电、供气等方式催交物业费；
（八）与业主委员会成员串通，损害业主利益；
（九）其他损害业主合法权益的情形。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_c3961b007c34_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c3961b007c34_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c3961b007c34_53 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c3961b007c34_53, and_assoc]
example : (check_c3961b007c34_53 false false false false false false false false false, check_c3961b007c34_53 false false false false false false false false true, check_c3961b007c34_53 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第五十七条　物业服务人应当自物业承接后三十日内，将查验文件向物业所在地的县（市、区）人民政府住房城乡建设主管部门备案，并在物业服务区域显著位置公示，公示期不少于三十日。
日数余量 · 「三十日内」
-/
def check_c3961b007c34_57 := remaining .day 30
theorem rule_c3961b007c34_57 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3961b007c34_57 .day 29, check_c3961b007c34_57 .day 30, check_c3961b007c34_57 .day 31, check_c3961b007c34_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第六十九条　物业服务人拒不办理退出交接手续、拒绝退出物业服务区域的，业主可以请求县（市、区）人民政府住房城乡建设主管部门责令物业服务人限期移交、退出。县（市、区）人民政府住房城乡建设主管部门应当自收到请求之日起三个工作日内责令物业服务人限期移交、退出。物业服务人有破坏设施设备、毁坏账册或者物业服务档案等违法行为的，由公安机关依法调查、处理。
工作日数余量 · 「自收到请求之日起三个工作日内」
-/
def check_c3961b007c34_69 := remaining .workday 3
theorem rule_c3961b007c34_69 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_69 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c3961b007c34_69 .workday 2, check_c3961b007c34_69 .workday 3, check_c3961b007c34_69 .workday 4, check_c3961b007c34_69 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第七十条　经业主共同决定可以对物业服务区域内的建筑物及其附属设施实施自行管理。
实施自行管理的，由全体业主通过管理规约就管理事项、管理人、管理方式以及责任承担等共同作出约定并公示。
管理人应当自业主共同决定实施自行管理之日起三十日内，将相关材料抄报街道办事处（乡镇人民政府）和县（市、区）人民政府住房城乡建设主管部门。业主自行管理的，街道办事处（乡镇人民政府）和有关部门应当依法支持。
日数余量 · 「自业主共同决定实施自行管理之日起三十日内」
-/
def check_c3961b007c34_70 := remaining .day 30
theorem rule_c3961b007c34_70 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3961b007c34_70 .day 29, check_c3961b007c34_70 .day 30, check_c3961b007c34_70 .day 31, check_c3961b007c34_70 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第七十七条　业主转让、出租物业或者设立居住权的，应当将管理规约、物业服务收费标准等事项告知买受人、承租人或者居住权人，并自合同签订之日起十五日内，将物业转让、出租或者设立居住权的相关情况告知业主委员会和物业服务人。
日数余量 · 「自合同签订之日起十五日内」
-/
def check_c3961b007c34_77 := remaining .day 15
theorem rule_c3961b007c34_77 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c3961b007c34_77 .day 14, check_c3961b007c34_77 .day 15, check_c3961b007c34_77 .day 16, check_c3961b007c34_77 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第九十一条　申请使用建筑物及其附属设施的维修资金的紧急程序，按照下列规定进行：
（一）由业主委员会提出申请。未产生业主委员会或者业主委员会不履行职责的，居（村）民委员会应当根据业主的要求代为提出申请；
（二）县（市、区）人民政府住房城乡建设主管部门收到申请后，应当在三个工作日内作出审核决定并办理相关手续；
（三）建筑物及其附属设施的维修资金管理机构按照相关规定审核同意后，在建筑物及其附属设施的维修资金中直接列支；
（四）应急维修工程竣工验收后，组织维修的单位应当将使用维修资金总额及业主分摊情况在物业服务区域显著位置公示。
相关主体未及时提出申请，且已出现严重影响业主生活或者危及人身财产安全情形的，县（市、区）人民政府住房城乡建设主管部门、街道办事处（乡镇人民政府）应当组织代为维修，代为维修费用按照前款第三项、第四项规定在建筑物及其附属设施的维修资金中列支并公示。
工作日数余量 · 「三个工作日内」
-/
def check_c3961b007c34_91 := remaining .workday 3
theorem rule_c3961b007c34_91 (used : Nat) :
    (∃ r : Int, check_c3961b007c34_91 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c3961b007c34_91 .workday 2, check_c3961b007c34_91 .workday 3, check_c3961b007c34_91 .workday 4, check_c3961b007c34_91 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第九十九条　建设单位违反本条例规定，有下列行为之一的，由县级以上地方人民政府住房城乡建设主管部门予以处罚：
（一）违反本条例第二十五条规定，未按时报告设立业主大会的，或者违反本条例第二十九条规定，拒不承担首次业主大会会议筹备经费的，责令限期改正；逾期未改正的，处五万元以上十五万元以下罚款。
（二）违反本条例第五十六条关于物业承接查验规定的，责令限期改正；逾期未改正的，处三万元以上十万元以下罚款；给业主造成损害的，应当依法承担赔偿责任。
（三）违反本条例第八十五条规定，在保修期不履行保修义务或者拖延履行保修义务的，责令限期改正；逾期未改正的，处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_c3961b007c34_99 := inBand 5000000 15000000
theorem rule_c3961b007c34_99 (fen : Nat) :
    check_c3961b007c34_99 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_c3961b007c34_99 4999999, check_c3961b007c34_99 5000000, check_c3961b007c34_99 15000000, check_c3961b007c34_99 15000001) =
    (false, true, true, false) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第一百条　物业服务人违反本条例规定，有下列行为之一的，由县（市、区）人民政府住房城乡建设主管部门予以处罚：
（一）违反本条例第五十一条第三项规定，未按规定报送信用信息、统计报表等相关资料的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
（二）违反本条例第五十二条规定，未在物业服务区域显著位置公示相关信息的，给予警告，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
（三）违反本条例第五十三条规定，挪用、侵占、隐瞒业主共有部分收益的，责令改正，所得收益退还全体业主，并处所得收益二倍以下罚款；抬高、虚增、截留由业主支付的维修资金、电梯检测维修费用以及业主共同支付的其他费用的，责令改正，没收违法所得，依法赔偿相关损失，并处五万元以上二十万元以下罚款；采用停止供水、供电、供气等方式催交物业费的，责令立即改正，给予警告，并处二万元以上五万元以下罚款。
（四）违反本条例第五十六条关于物业承接查验规定的，责令限期改正；逾期未改正的，处三万元以上十万元以下罚款；给业主造成损害的，应当依法承担赔偿责任。
（五）违反本条例第五十七条、第五十九条、第六十五条规定之一，未按时将查验文件备案并公示，或者未按时将物业服务合同抄报街道办事处（乡镇人民政府）和县（市、区）人民政府住房城乡建设主管部门，或者未建立、保存相关档案和资料的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
（六）违反本条例第六十九条规定，经县（市、区）人民政府住房城乡建设主管部门责令限期移交、退出，逾期仍不移交或者退出的，对拒不移交有关资料或者财物的，对物业服务人予以通报，处一万元以上十万元以下罚款，对拒不退出物业服务区域的，自责令规定时间届满次日起处每日一万元罚款，且二年内不得承接新的物业项目。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c3961b007c34_100 := inBand 100000 500000
theorem rule_c3961b007c34_100 (fen : Nat) :
    check_c3961b007c34_100 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c3961b007c34_100 99999, check_c3961b007c34_100 100000, check_c3961b007c34_100 500000, check_c3961b007c34_100 500001) =
    (false, true, true, false) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第一百零一条　业主委员会成员未履行本条例规定相关职责的，由物业所在地街道办事处（乡镇人民政府）责令限期履行；逾期未履行的，予以通报。
业主委员会成员有违反本条例第三十八条规定行为之一的，由物业所在地的县级以上地方人民政府住房城乡建设主管部门给予警告，可处五千元以上二万元以下罚款，有违法所得的，没收违法所得。给业主造成损害的，应当承担相应的赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c3961b007c34_101 := inBand 500000 2000000
theorem rule_c3961b007c34_101 (fen : Nat) :
    check_c3961b007c34_101 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c3961b007c34_101 499999, check_c3961b007c34_101 500000, check_c3961b007c34_101 2000000, check_c3961b007c34_101 2000001) =
    (false, true, true, false) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第一百零二条　物业服务区域内有下列行为之一的，物业服务人应当及时采取合理措施制止，拒不改正的，物业服务人应当向有关部门报告并协助处理，有关部门按照下列规定予以处罚：
（一）违反本条例第七十四条第三项规定，侵占、损坏楼道、公共园林绿地等物业共有部分的，由县（市、区）人民政府住房城乡建设主管部门责令限期改正，恢复原状，给予警告；对个人可处一千元以上一万元以下罚款，对单位可处五万元以上二十万元以下罚款。
（二）违反本条例七十四条第九项规定，在公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电，用电梯轿厢运载电动自行车的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
（三）违反本条例七十四条第十一项规定，毁坏电梯及其安全保护装置、警示标志等相关设施设备的，由县（市、区）人民政府市场监管部门责令限期整改，并可对相关责任人处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c3961b007c34_102 := inBand 100000 1000000
theorem rule_c3961b007c34_102 (fen : Nat) :
    check_c3961b007c34_102 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c3961b007c34_102 99999, check_c3961b007c34_102 100000, check_c3961b007c34_102 1000000, check_c3961b007c34_102 1000001) =
    (false, true, true, false) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第一百零三条　供水、供电、供气等专业经营单位未按本条例第八十七条规定履行维修、养护、更新和改造等义务的，由县（市、区）人民政府住房城乡建设主管部门责令限期改正，逾期未改正的，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_c3961b007c34_103 := inBand 10000000 30000000
theorem rule_c3961b007c34_103 (fen : Nat) :
    check_c3961b007c34_103 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_c3961b007c34_103 9999999, check_c3961b007c34_103 10000000, check_c3961b007c34_103 30000000, check_c3961b007c34_103 30000001) =
    (false, true, true, false) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第一百零六条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_c3961b007c34_106 := reached 20220501
theorem rule_c3961b007c34_106 (d : Nat) (h : check_c3961b007c34_106 d) (later : Nat) (le : d ≤ later) :
    check_c3961b007c34_106 later := reached_later h le
example : ¬ check_c3961b007c34_106 20220430 ∧ check_c3961b007c34_106 20220501 := by
  unfold check_c3961b007c34_106 reached
  decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第二十三条　企业事业单位和其他生产经营者违法排放污染物，造成或者可能造成严重污染的，县级以上地方人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门，可以查封、扣押造成污染物排放的设施、设备。有下列情形之一的，应当查封、扣押造成污染物排放的设施、设备：
（一）未按照国家规定取得排污许可证排放污染物，被责令停止排污，拒不执行的；
（二）在饮用水水源一级、二级保护区或者自然保护区核心区、缓冲区违法排放、倾倒、处置污染物的；
（三）通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行污染防治设施等逃避监管的方式排放污染物的；
（四）较大、重大和特别重大突发环境事件发生后，未按照要求执行停产、停排措施，继续违法排放污染物的；
（五）已经造成严重污染的其他排污情形的。
任一情形 · 「有下列情形之一的，应当查封、扣押造成污染物排放的设施、设备：」
-/
def check_e344322d1fe5_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e344322d1fe5_23 (x1 x2 x3 x4 x5 : Bool) :
    check_e344322d1fe5_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e344322d1fe5_23, and_assoc]
example : (check_e344322d1fe5_23 false false false false false, check_e344322d1fe5_23 false false false false true, check_e344322d1fe5_23 true false false false false) =
    (false, true, true) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第七十九条　企业事业单位和其他生产经营者有下列行为之一的，由县级以上人民政府环境保护主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）未依法取得排污许可证排放污染物的；
（二）超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的；
（三）通过烟气旁路、暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不按照规定运行防治污染设施等逃避监管的方式排放污染物的。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_e344322d1fe5_79 := inBand 10000000 100000000
theorem rule_e344322d1fe5_79 (fen : Nat) :
    check_e344322d1fe5_79 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_e344322d1fe5_79 9999999, check_e344322d1fe5_79 10000000, check_e344322d1fe5_79 100000000, check_e344322d1fe5_79 100000001) =
    (false, true, true, false) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第八十条　企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出罚款处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）未依法取得排污许可证排放污染物的；
（二）超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的；
（三）通过烟气旁路、暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不按照规定运行防治污染设施等逃避监管的方式排放污染物的；
（四）违法排放、倾倒和处置含重金属的污染物、持久性有机污染物、危险废物等有毒物质的；
（五）排放法律法规规定禁止排放的污染物的；
（六）法律法规规定的其他实施按日连续处罚的行为。
任一情形 · 「企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出罚款处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_e344322d1fe5_80 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e344322d1fe5_80 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e344322d1fe5_80 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e344322d1fe5_80, and_assoc]
example : (check_e344322d1fe5_80 false false false false false false, check_e344322d1fe5_80 false false false false false true, check_e344322d1fe5_80 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第八十一条　建设单位未依法报批建设项目环境影响报告书、报告表，未依法重新报批或者报请重新审核环境影响报告书、报告表，擅自开工建设的，由县级以上环境保护主管部门责令停止建设，根据违法情节和危害后果，处建设项目总投资额百分之一以上百分之五以下的罚款，并可以责令恢复原状;对建设单位直接负责的主管人员和其他直接责任人员，依法给予行政处分。
建设项目环境影响报告书、报告表未经批准或者未经原审批部门重新审核同意，建设单位擅自开工建设的，依照前款的规定处罚、处分。
建设单位未依法备案建设项目环境影响登记表的，由县级以上环境保护主管部门责令备案，处五万元以下的罚款。
企业事业单位和其他生产经营者未落实环境影响评价文件提出的污染防治、生态保护等措施的，由县级以上地方人民政府环境保护主管部门责令改正，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_e344322d1fe5_81 := inBand 5000000 50000000
theorem rule_e344322d1fe5_81 (fen : Nat) :
    check_e344322d1fe5_81 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_e344322d1fe5_81 4999999, check_e344322d1fe5_81 5000000, check_e344322d1fe5_81 50000000, check_e344322d1fe5_81 50000001) =
    (false, true, true, false) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第八十二条　重点排污单位不公开或者不如实公开环境信息的，由县级以上地方人民政府环境保护主管部门责令公开，处一万元以上三万元以下罚款，并予以公告。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e344322d1fe5_82 := inBand 1000000 3000000
theorem rule_e344322d1fe5_82 (fen : Nat) :
    check_e344322d1fe5_82 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e344322d1fe5_82 999999, check_e344322d1fe5_82 1000000, check_e344322d1fe5_82 3000000, check_e344322d1fe5_82 3000001) =
    (false, true, true, false) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第八十三条　企业事业单位有下列情形之一的，由县级以上地方人民政府环境保护主管部门责令改正，可以处一万元以上三万元以下罚款：
（一）未按规定开展突发环境事件风险评估工作，确定风险等级的；
（二）未按规定开展环境安全隐患排查治理工作，建立隐患排查治理档案的；
（三）未按规定将突发环境事件应急预案备案的；
（四）未按规定开展突发环境事件应急培训，如实记录培训情况的；
（五）未按规定储备必要的环境应急装备和物资的；
（六）未按规定公开突发环境事件相关信息的。
任一情形 · 「企业事业单位有下列情形之一的，由县级以上地方人民政府环境保护主管部门责令改正，可以处一万元以上三万元以下罚款：」
-/
def check_e344322d1fe5_83 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e344322d1fe5_83 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e344322d1fe5_83 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e344322d1fe5_83, and_assoc]
example : (check_e344322d1fe5_83 false false false false false false, check_e344322d1fe5_83 false false false false false true, check_e344322d1fe5_83 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第八十四条　拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由县级以上地方人民政府确定的监督管理部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e344322d1fe5_84 := inBand 1000000 10000000
theorem rule_e344322d1fe5_84 (fen : Nat) :
    check_e344322d1fe5_84 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e344322d1fe5_84 999999, check_e344322d1fe5_84 1000000, check_e344322d1fe5_84 10000000, check_e344322d1fe5_84 10000001) =
    (false, true, true, false) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第八十六条　未采取相应防范措施，造成危险废物扬散、流失、渗漏或者造成其他环境污染的，由县级以上地方人民政府环境保护主管部门责令其停止违法行为，限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e344322d1fe5_86 := inBand 1000000 10000000
theorem rule_e344322d1fe5_86 (fen : Nat) :
    check_e344322d1fe5_86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e344322d1fe5_86 999999, check_e344322d1fe5_86 1000000, check_e344322d1fe5_86 10000000, check_e344322d1fe5_86 10000001) =
    (false, true, true, false) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第八十七条　工业企业排放噪声超过环境噪声排放标准的，由县级以上地方人民政府环境保护主管部门责令改正，处二万元以上十万元以下罚款。
在噪声敏感建筑物集中区域从事金属加工、石材加工、木材加工等活动产生的环境噪声超过排放标准的，由县级以上地方人民政府环境保护主管部门责令限期改正；逾期不改正的，对单位处一万元以上三万元以下罚款，对个人处五千元以上一万元以下罚款。
在居民楼、博物馆、图书馆和被核定为文物保护单位的建筑物内以及居民住宅区、学校、医院、机关等噪声敏感建筑物周围从事产生社会生活噪声污染活动的，由县级以上地方人民政府依法确定的主管部门责令改正，予以警告；拒不改正的，对个人处二百元以上五百元以下罚款，对单位处一万元以上三万元以下罚款。
高考、中考期间在噪声敏感区域从事产生环境噪声污染活动的，由所在地县级人民政府依法确定的主管部门责令改正，予以警告；拒不改正的，对个人处五百元的罚款，对单位处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e344322d1fe5_87 := inBand 2000000 10000000
theorem rule_e344322d1fe5_87 (fen : Nat) :
    check_e344322d1fe5_87 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e344322d1fe5_87 1999999, check_e344322d1fe5_87 2000000, check_e344322d1fe5_87 10000000, check_e344322d1fe5_87 10000001) =
    (false, true, true, false) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第八十八条　未经批准在环境噪声敏感建筑物集中区域进行产生环境噪声污染夜间建筑施工作业的，由所在地县级人民政府依法确定的主管部门责令改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_e344322d1fe5_88 := inBand 2000000 5000000
theorem rule_e344322d1fe5_88 (fen : Nat) :
    check_e344322d1fe5_88 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_e344322d1fe5_88 1999999, check_e344322d1fe5_88 2000000, check_e344322d1fe5_88 5000000, check_e344322d1fe5_88 5000001) =
    (false, true, true, false) := by decide

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文
第三十六条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_2bb447e90871_36 := reached 20220501
theorem rule_2bb447e90871_36 (d : Nat) (h : check_2bb447e90871_36 d) (later : Nat) (le : d ≤ later) :
    check_2bb447e90871_36 later := reached_later h le
example : ¬ check_2bb447e90871_36 20220430 ∧ check_2bb447e90871_36 20220501 := by
  unfold check_2bb447e90871_36 reached
  decide

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文
第二十四条　建设项目有下列情形之一的，生态环境主管部门应当对生态环境影响报告书、生态环境影响报告表作出不予批准的决定：
（一）建设项目类型及其选址、布局、规模等不符合生态环境法律法规规定和相关法定规划；
（二）所在区域、流域生态环境质量未达到生态环境质量标准，且建设项目拟采取的措施不能满足生态环境质量改善目标管理要求；
（三）建设项目采取的污染防治措施无法确保污染物排放达到排放标准，或者未采取必要措施预防和控制生态破坏；
（四）改建、扩建和技术改造项目，未针对项目原有环境污染和生态破坏提出有效防治措施；
（五）建设项目的生态环境影响报告书、生态环境影响报告表存在基础资料明显不实，内容存在重大缺陷、遗漏或者虚假，生态环境影响评价结论不正确或者不合理等严重质量问题。
任一情形 · 「建设项目有下列情形之一的，生态环境主管部门应当对生态环境影响报告书、生态环境影响报告表作出不予批准的决定：」
-/
def check_138321ee86d2_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_138321ee86d2_24 (x1 x2 x3 x4 x5 : Bool) :
    check_138321ee86d2_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_138321ee86d2_24, and_assoc]
example : (check_138321ee86d2_24 false false false false false, check_138321ee86d2_24 false false false false true, check_138321ee86d2_24 true false false false false) =
    (false, true, true) := by decide

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文
第三十三条　国家机关工作人员有下列情形之一的，由有权机关依法给予处理：
（一）在规划编制过程中未按规定编制生态环境影响报告书的；
（二）未按规定审批规划的；
（三）对实施后有明显环境影响的规划未及时组织环境影响跟踪评价的；
（四）违法批准建设项目生态环境影响评价文件的；
（五）组织生态环境影响评价时弄虚作假或者有失职行为，造成生态环境影响评价严重失实的；
（六）在审批、审核、备案等环节违法收取费用，索取、收受财物或者谋取其他不正当利益的。
任一情形 · 「国家机关工作人员有下列情形之一的，由有权机关依法给予处理：」
-/
def check_138321ee86d2_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_138321ee86d2_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_138321ee86d2_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_138321ee86d2_33, and_assoc]
example : (check_138321ee86d2_33 false false false false false false, check_138321ee86d2_33 false false false false false true, check_138321ee86d2_33 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文
第二十三条　禁止下列危害电信设施安全或者电信网络安全的行为：
（一）哄抢、盗窃、破坏、损毁电信设施；
（二）非法设置、使用伪基站等危害电信网络安全的设备；
（三）擅自改动、迁移、侵占、拆除他人的电信设施、切断电信设施电源或者擅自接入电信设施供电系统取电；
（四）在电信设施安全保护范围内取土、挖沟、掘坑、烧荒等；
（五）攀爬、进入电信设施；
（六）拆除、挪动、损坏或者涂改电信业务经营者设置的标识或者警示标志；
（七）其他危害电信设施安全或者电信网络安全的行为。
禁止行为 · 「禁止下列危害电信设施安全或者电信网络安全的行为：」
-/
def check_6a83c535926b_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6a83c535926b_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6a83c535926b_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6a83c535926b_23, and_assoc]
example : (check_6a83c535926b_23 false false false false false false false, check_6a83c535926b_23 false false false false false false true, check_6a83c535926b_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文
第三十五条　电信业务经营者违反本条例规定，有下列行为之一的，由省电信管理机构责令改正，根据情节轻重按照下列规定予以处罚：
（一）违反本条例第十三条第二、三款有关共建共享规定的，处一万元以上十万元以下的罚款；
（二）违反本条例第十八条第三款规定，将未经验收、验收不合格的电信设施接入公用电信网络的，处十万元以上三十万元以下的罚款；
（三）违反本条例第十九条第三款规定，电信业务经营者采取与住宅小区、商务楼宇、学校等的开发人、所有权人或者管理人签订含有排他性条款的协议等方式限制用户选择其他电信业务经营者依法开办的电信业务的，处十万元以上一百万元以下的罚款；
（四）违反本条例第二十二条规定，未履行电信设施管理和保护义务的，处一万元以上五万元以下的罚款。
任一情形 · 「电信业务经营者违反本条例规定，有下列行为之一的，由省电信管理机构责令改正，根据情节轻重按照下列规定予以处罚：」
-/
def check_6a83c535926b_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a83c535926b_35 (x1 x2 x3 x4 : Bool) :
    check_6a83c535926b_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a83c535926b_35, and_assoc]
example : (check_6a83c535926b_35 false false false false, check_6a83c535926b_35 false false false true, check_6a83c535926b_35 true false false false) =
    (false, true, true) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文
第三十六条　违反本条例第十九条第二款规定，住宅小区、商务楼宇、学校等的开发人、所有权人或者管理人采取向电信业务经营者直接或者变相收取入场费、接入费等方式阻止或者妨碍电信业务经营者向电信用户提供电信服务的，由省电信管理机构责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_6a83c535926b_36 := inBand 1000000 10000000
theorem rule_6a83c535926b_36 (fen : Nat) :
    check_6a83c535926b_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6a83c535926b_36 999999, check_6a83c535926b_36 1000000, check_6a83c535926b_36 10000000, check_6a83c535926b_36 10000001) =
    (false, true, true, false) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文
第三十九条　违反本条例第二十八条第三款规定，阻止执行特殊通信保障、应急通信保障、电信设施抢修任务的人员、车辆进入应急通信保障处置场所、电信设施抢修维护现场或者收取费用的，由省电信管理机构责令改正，对个人处一千元以上一万元以下的罚款，对单位处一万元以上十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6a83c535926b_39 := inBand 100000 1000000
theorem rule_6a83c535926b_39 (fen : Nat) :
    check_6a83c535926b_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6a83c535926b_39 99999, check_6a83c535926b_39 100000, check_6a83c535926b_39 1000000, check_6a83c535926b_39 1000001) =
    (false, true, true, false) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文
第四十五条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_6a83c535926b_45 := reached 20180501
theorem rule_6a83c535926b_45 (d : Nat) (h : check_6a83c535926b_45 d) (later : Nat) (le : d ≤ later) :
    check_6a83c535926b_45 later := reached_later h le
example : ¬ check_6a83c535926b_45 20180430 ∧ check_6a83c535926b_45 20180501 := by
  unfold check_6a83c535926b_45 reached
  decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第十六条　任何单位或者个人经县级以上地方人民政府电力管理部门批准并采取安全措施后，方可进行下列作业：
（一）在架空电力线路保护区内进行农田水利基本建设工程及打桩、钻探、开挖等作业；
（二）起重机械的任何部位进入架空电力线路保护区内进行施工；
（三）运输机械及其装载物小于导线距穿越物体之间的安全距离，通过架空电力线路保护区；
（四）在电力电缆线路保护区内进行作业。
电力管理部门应当征求相关部门和电力设施产权人的意见，并在自收到申请之日起十五日内作出是否批准的决定。
日数余量 · 「自收到申请之日起十五日内」
-/
def check_3d0f2a230e2c_16 := remaining .day 15
theorem rule_3d0f2a230e2c_16 (used : Nat) :
    (∃ r : Int, check_3d0f2a230e2c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3d0f2a230e2c_16 .day 14, check_3d0f2a230e2c_16 .day 15, check_3d0f2a230e2c_16 .day 16, check_3d0f2a230e2c_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第二十条　有下列紧急情况之一，电力设施产权人、管理人可以对林木先行修剪、砍伐或者采取其他处理措施，消除现实危险：
（一）生产作业、交通事故致使林木倾斜或者倒伏，危及电力设施安全的；
（二）自然生长林木已经造成放电、碰线或者森林火灾等安全事故；
（三）自然灾害或者突发事件造成林木危及电力设施安全的情形。
电力设施产权人应当在紧急情况结束之日起三十日内通知林木产权人、管理人，并按照有关规定补办相关手续。修剪、砍伐的林木归林木产权人所有。
日数余量 · 「三十日内」
-/
def check_3d0f2a230e2c_20 := remaining .day 30
theorem rule_3d0f2a230e2c_20 (used : Nat) :
    (∃ r : Int, check_3d0f2a230e2c_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3d0f2a230e2c_20 .day 29, check_3d0f2a230e2c_20 .day 30, check_3d0f2a230e2c_20 .day 31, check_3d0f2a230e2c_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第二十八条　供电人不得有下列行为：
（一）擅自中止供电；
（二）擅自设立收费项目或者更改收费标准；
（三）拒绝无偿为生活用电的用电人提供经检定合格的用电计量装置；
（四）其他损害用电人合法权益的行为。
禁止行为 · 「供电人不得有下列行为：」
-/
def check_3d0f2a230e2c_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3d0f2a230e2c_28 (x1 x2 x3 x4 : Bool) :
    check_3d0f2a230e2c_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3d0f2a230e2c_28, and_assoc]
example : (check_3d0f2a230e2c_28 false false false false, check_3d0f2a230e2c_28 false false false true, check_3d0f2a230e2c_28 true false false false) =
    (false, true, true) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第四十九条　违反本条例第十四条第六项至第十项规定，危害电力设施安全的，由电力管理部门责令改正；拒不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_3d0f2a230e2c_49 := inBand 100000 1000000
theorem rule_3d0f2a230e2c_49 (fen : Nat) :
    check_3d0f2a230e2c_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3d0f2a230e2c_49 99999, check_3d0f2a230e2c_49 100000, check_3d0f2a230e2c_49 1000000, check_3d0f2a230e2c_49 1000001) =
    (false, true, true, false) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第五十一条　电力设施产权人违反本条例规定，有下列情形之一的，由电力管理部门责令改正；情节严重的，并处以一万元以上五万元以下罚款：
（一）未制定电力设施突发事件应急预案的；
（二）末按规定对电力设施进行维护、检修而造成事故的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3d0f2a230e2c_51 := inBand 1000000 5000000
theorem rule_3d0f2a230e2c_51 (fen : Nat) :
    check_3d0f2a230e2c_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3d0f2a230e2c_51 999999, check_3d0f2a230e2c_51 1000000, check_3d0f2a230e2c_51 5000000, check_3d0f2a230e2c_51 5000001) =
    (false, true, true, false) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第五十三条　违反本条例第三十五条、第三十六条规定，供电人中止供电不符合法定情形或者中止供电未按要求履行公告义务的，由电力管理部门责令改正，给予警告；情节严重的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_3d0f2a230e2c_53 := inBand 500000 3000000
theorem rule_3d0f2a230e2c_53 (fen : Nat) :
    check_3d0f2a230e2c_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3d0f2a230e2c_53 499999, check_3d0f2a230e2c_53 500000, check_3d0f2a230e2c_53 3000000, check_3d0f2a230e2c_53 3000001) =
    (false, true, true, false) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第五十四条　供电人违反本条例第三十七条规定不按时恢复供电的，由电力管理部门责令改正，给予警告；情节严重的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3d0f2a230e2c_54 := inBand 1000000 3000000
theorem rule_3d0f2a230e2c_54 (fen : Nat) :
    check_3d0f2a230e2c_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3d0f2a230e2c_54 999999, check_3d0f2a230e2c_54 1000000, check_3d0f2a230e2c_54 3000000, check_3d0f2a230e2c_54 3000001) =
    (false, true, true, false) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第十八条　电梯安装、改造、修理竣工后，应当依法由电梯检验机构进行监督检验；电梯经监督检验合格后，方可交付使用。
电梯安装、改造、修理竣工后，电梯安装、改造、修理单位应当在验收后三十日内，将相关技术资料和文件移交电梯管理单位，并履行书面交付手续。
日数余量 · 「三十日内」
-/
def check_435a94e3f23a_18 := remaining .day 30
theorem rule_435a94e3f23a_18 (used : Nat) :
    (∃ r : Int, check_435a94e3f23a_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_435a94e3f23a_18 .day 29, check_435a94e3f23a_18 .day 30, check_435a94e3f23a_18 .day 31, check_435a94e3f23a_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第三十一条　电梯存在严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件，以及电梯所有权人确定注销的，电梯管理单位应当及时采取必要措施，消除电梯使用功能，并在消除使用功能后三十日内向原登记机关办理注销手续。
日数余量 · 「三十日内」
-/
def check_435a94e3f23a_31 := remaining .day 30
theorem rule_435a94e3f23a_31 (used : Nat) :
    (∃ r : Int, check_435a94e3f23a_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_435a94e3f23a_31 .day 29, check_435a94e3f23a_31 .day 30, check_435a94e3f23a_31 .day 31, check_435a94e3f23a_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第三十三条　电梯乘用人应当安全、文明使用电梯，遵守电梯安全使用说明、安全注意事项和警示标志的要求，不得有下列行为：
（一）乘用明示处于禁止使用状态下的电梯；
（二）采用非安全手段开启电梯层门、轿门，或者强行阻挡电梯层门、轿门正常关闭；
（三）拆除、损毁电梯部件及其附属设施、安全标识；
（四）倚靠电梯门或者扶梯扶手，在电梯内打闹、蹦跳、便溺、吸烟、乱扔垃圾以及在自动扶梯、自动人行道上攀爬、逆行，或者在出入口滞留；
（五）携带危险化学品或者易燃易爆物品进入电梯轿厢；
（六）携带电动自行车、电动摩托车或者其电池进入电梯轿厢；
（七）携带犬只的，未采取收紧牵引带、戴犬嘴套、装入犬袋或者犬笼等安全措施；
（八）非紧急状态下使用紧急停止装置；
（九）运载超重货物或者乘用超过额定载重量的电梯；
（十）法律法规规定的其他危及人身或者电梯安全的行为。
禁止行为 · 「电梯乘用人应当安全、文明使用电梯，遵守电梯安全使用说明、安全注意事项和警示标志的要求，不得有下列行为：」
-/
def check_435a94e3f23a_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_435a94e3f23a_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_435a94e3f23a_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_435a94e3f23a_33, and_assoc]
example : (check_435a94e3f23a_33 false false false false false false false false false false, check_435a94e3f23a_33 false false false false false false false false false true, check_435a94e3f23a_33 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第五十三条　违反本条例规定，电梯生产、经营单位有下列行为之一的，由县级以上地方人民政府市场监管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款：
（一）未对其制造的电梯的安全运行情况进行跟踪调查和了解的；
（二）通过更改软件程序、变更硬件设施、设置密码等技术屏障，影响电梯正常运行、维护保养、修理或者检验、检测的；
（三）对在质量保证期限内出现质量问题的电梯部件、安全保护装置，未予以免费修理或者更换的；
（四）未及时向电梯智慧监管系统上传制造、安装、改造、修理信息的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_435a94e3f23a_53 := inBand 1000000 5000000
theorem rule_435a94e3f23a_53 (fen : Nat) :
    check_435a94e3f23a_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_435a94e3f23a_53 999999, check_435a94e3f23a_53 1000000, check_435a94e3f23a_53 5000000, check_435a94e3f23a_53 5000001) =
    (false, true, true, false) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第五十四条　违反本条例规定，电梯管理单位有下列行为之一的，由县级以上地方人民政府市场监管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）未按时申请办理电梯使用登记事项变更手续，或者未书面交付电梯安全技术档案等资料的；
（二）未保证紧急报警装置、求助电话正常使用，或者无专人二十四小时值守的；
（三）在电梯增设设施设备或者广告，影响电梯使用安全的；
（四）电梯停用，未采取有效的停用保护措施、设置停用标志或者办理停用手续的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_435a94e3f23a_54 := inBand 1000000 3000000
theorem rule_435a94e3f23a_54 (fen : Nat) :
    check_435a94e3f23a_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_435a94e3f23a_54 999999, check_435a94e3f23a_54 1000000, check_435a94e3f23a_54 3000000, check_435a94e3f23a_54 3000001) =
    (false, true, true, false) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第五十五条　违反本条例规定，电梯维护保养单位有下列行为之一的，由县级以上地方人民政府市场监管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款：
（一）现场维护保养作业的人员少于二名的；
（二）发现事故隐患未及时书面通知电梯管理单位整改的；
（三）未设立二十四小时值班电话，或者接到故障通知后未及时对故障予以排除的；
（四）通过更改软件程序、变动硬件设施、设置密码等技术屏障，影响电梯正常运行、维护保养、修理或者检验、检测的；
（五）使用国家明令淘汰或者报废电梯的零部件的；
（六）未及时向电梯智慧监管系统上传维护保养信息的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_435a94e3f23a_55 := inBand 1000000 5000000
theorem rule_435a94e3f23a_55 (fen : Nat) :
    check_435a94e3f23a_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_435a94e3f23a_55 999999, check_435a94e3f23a_55 1000000, check_435a94e3f23a_55 5000000, check_435a94e3f23a_55 5000001) =
    (false, true, true, false) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第五十六条　违反本条例规定，电梯检验、检测机构有下列行为之一的，由县级以上地方人民政府市场监管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款：
（一）具有相应资格的现场检验、检测人员少于二名的；
（二）未对现场检验、检测过程进行音像记录的；
（三）电梯不符合安全技术规范要求，未书面告知电梯管理单位，或者未明确整改要求、期限的；
（四）未及时向电梯智慧监管系统上传检验、检测信息的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_435a94e3f23a_56 := inBand 1000000 5000000
theorem rule_435a94e3f23a_56 (fen : Nat) :
    check_435a94e3f23a_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_435a94e3f23a_56 999999, check_435a94e3f23a_56 1000000, check_435a94e3f23a_56 5000000, check_435a94e3f23a_56 5000001) =
    (false, true, true, false) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第五十八条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_435a94e3f23a_58 := reached 20260501
theorem rule_435a94e3f23a_58 (d : Nat) (h : check_435a94e3f23a_58 d) (later : Nat) (le : d ≤ later) :
    check_435a94e3f23a_58 later := reached_later h le
example : ¬ check_435a94e3f23a_58 20260430 ∧ check_435a94e3f23a_58 20260501 := by
  unfold check_435a94e3f23a_58 reached
  decide

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文
第二十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_1e9cd5f54d14_22 := reached 20230101
theorem rule_1e9cd5f54d14_22 (d : Nat) (h : check_1e9cd5f54d14_22 d) (later : Nat) (le : d ≤ later) :
    check_1e9cd5f54d14_22 later := reached_later h le
example : ¬ check_1e9cd5f54d14_22 20221231 ∧ check_1e9cd5f54d14_22 20230101 := by
  unfold check_1e9cd5f54d14_22 reached
  decide

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文
第六十五条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_679f42f8e08b_65 := reached 20240701
theorem rule_679f42f8e08b_65 (d : Nat) (h : check_679f42f8e08b_65 d) (later : Nat) (le : d ≤ later) :
    check_679f42f8e08b_65 later := reached_later h le
example : ¬ check_679f42f8e08b_65 20240630 ∧ check_679f42f8e08b_65 20240701 := by
  unfold check_679f42f8e08b_65 reached
  decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第十一条　登记管理机关应当自收到探矿权申请之日起40日内作出准予登记或不予登记的决定，并书面通知申请人。申请人应当自收到准予登记通知之日起30日内，到登记管理机关按规定缴纳探矿权有偿使用费和国家出资勘查形成的探矿权价款，办理登记手续，领取勘查许可证。逾期不办理的，视为放弃申请。
日数余量 · 「自收到探矿权申请之日起40日内」
-/
def check_0f49f4e0d995_11 := remaining .day 40
theorem rule_0f49f4e0d995_11 (used : Nat) :
    (∃ r : Int, check_0f49f4e0d995_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_0f49f4e0d995_11 .day 39, check_0f49f4e0d995_11 .day 40, check_0f49f4e0d995_11 .day 41, check_0f49f4e0d995_11 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第三十四条　未取得勘查许可证、采矿许可证擅自勘查、开采的，责令停止勘查、开采、没收违法所得，可并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0f49f4e0d995_34 := inBand 1000000 10000000
theorem rule_0f49f4e0d995_34 (fen : Nat) :
    check_0f49f4e0d995_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0f49f4e0d995_34 999999, check_0f49f4e0d995_34 1000000, check_0f49f4e0d995_34 10000000, check_0f49f4e0d995_34 10000001) =
    (false, true, true, false) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第三十五条　违反本条例规定，超越批准的勘查区块范围、矿区范围进行勘查、开采活动的，责令停止违法行为，没收违法所得，可并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0f49f4e0d995_35 := inBand 1000000 10000000
theorem rule_0f49f4e0d995_35 (fen : Nat) :
    check_0f49f4e0d995_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0f49f4e0d995_35 999999, check_0f49f4e0d995_35 1000000, check_0f49f4e0d995_35 10000000, check_0f49f4e0d995_35 10000001) =
    (false, true, true, false) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第三十七条　收购、运输违法采出矿产品的，没收矿产品和违法所得，可并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0f49f4e0d995_37 := inBand 1000000 10000000
theorem rule_0f49f4e0d995_37 (fen : Nat) :
    check_0f49f4e0d995_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0f49f4e0d995_37 999999, check_0f49f4e0d995_37 1000000, check_0f49f4e0d995_37 10000000, check_0f49f4e0d995_37 10000001) =
    (false, true, true, false) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第三十八条　不按规定办理勘察许可证、采矿许可证变更、延续或者注销登记手续的，给予警告，责令限期改正。
不按规定办理年检的，不按规定填报有关报表、资料的，拒绝接受监督检查或弄虚作假的，给予警告，责令限期改正；逾期不改正的，处2000元以上3万元以下罚款。
罚款区间 · 「2000元以上3万元以下罚款」
-/
def check_0f49f4e0d995_38 := inBand 200000 3000000
theorem rule_0f49f4e0d995_38 (fen : Nat) :
    check_0f49f4e0d995_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (check_0f49f4e0d995_38 199999, check_0f49f4e0d995_38 200000, check_0f49f4e0d995_38 3000000, check_0f49f4e0d995_38 3000001) =
    (false, true, true, false) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第三十九条　开采回采率、采矿贫化率和选矿回收率连续2年达不到规定指标要求的，责令限期达到；逾期达不到规定指标的，处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0f49f4e0d995_39 := inBand 500000 5000000
theorem rule_0f49f4e0d995_39 (fen : Nat) :
    check_0f49f4e0d995_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0f49f4e0d995_39 499999, check_0f49f4e0d995_39 500000, check_0f49f4e0d995_39 5000000, check_0f49f4e0d995_39 5000001) =
    (false, true, true, false) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第四十条　不按规定测绘矿山（井）采矿工程平面图或井上井下采矿工程对照图的，责令限期改正；逾期不改正的，处1000元以上2万元以下罚款。
罚款区间 · 「1000元以上2万元以下罚款」
-/
def check_0f49f4e0d995_40 := inBand 100000 2000000
theorem rule_0f49f4e0d995_40 (fen : Nat) :
    check_0f49f4e0d995_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_0f49f4e0d995_40 99999, check_0f49f4e0d995_40 100000, check_0f49f4e0d995_40 2000000, check_0f49f4e0d995_40 2000001) =
    (false, true, true, false) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第四十一条　因勘查、开采矿产资源造成矿山地质破坏或地质灾害的，责令限期恢复和治理，并处1万元以上10万元以下罚款；情节严重的，吊销勘查许可证、采矿许可证。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0f49f4e0d995_41 := inBand 1000000 10000000
theorem rule_0f49f4e0d995_41 (fen : Nat) :
    check_0f49f4e0d995_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0f49f4e0d995_41 999999, check_0f49f4e0d995_41 1000000, check_0f49f4e0d995_41 10000000, check_0f49f4e0d995_41 10000001) =
    (false, true, true, false) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第四十二条　擅自印制、伪造、冒用勘查许可证、采矿许可证的，没收印制、伪造、冒用的证件和违法所得，可并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0f49f4e0d995_42 := inBand 1000000 10000000
theorem rule_0f49f4e0d995_42 (fen : Nat) :
    check_0f49f4e0d995_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0f49f4e0d995_42 999999, check_0f49f4e0d995_42 1000000, check_0f49f4e0d995_42 10000000, check_0f49f4e0d995_42 10000001) =
    (false, true, true, false) := by decide

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文
第二十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_8b2d32049fc0_24 := reached 20250101
theorem rule_8b2d32049fc0_24 (d : Nat) (h : check_8b2d32049fc0_24 d) (later : Nat) (le : d ≤ later) :
    check_8b2d32049fc0_24 later := reached_later h le
example : ¬ check_8b2d32049fc0_24 20241231 ∧ check_8b2d32049fc0_24 20250101 := by
  unfold check_8b2d32049fc0_24 reached
  decide

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文
第四十九条　信用主体认为自身公共信用信息存在错误、遗漏，或者信息归集、应用过程中侵犯其合法权益的，可以向公共信用信息提供单位、社会信用信息工作机构提出异议申请，并提供相关依据和理由。
公共信用信息提供单位或者社会信用信息工作机构收到异议申请后，属于本单位处理范围的，应当自收到异议申请之日起三个工作日内进行审核并处理；需要其他单位协助核查信息的，应当自收到异议申请之日起五个工作日内进行核查并处理。处理结果应当自收到异议申请之日起十个工作日内书面通知异议申请人。异议处理需要进行检验、检测、检疫、鉴定或者专家评审的，所需时间不计入异议申请处理时间。
非公共信用信息的异议和其他救济，按照有关法律、法规规定办理。
工作日数余量 · 「自收到异议申请之日起三个工作日内」
-/
def check_cce8bf4aba01_49 := remaining .workday 3
theorem rule_cce8bf4aba01_49 (used : Nat) :
    (∃ r : Int, check_cce8bf4aba01_49 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_cce8bf4aba01_49 .workday 2, check_cce8bf4aba01_49 .workday 3, check_cce8bf4aba01_49 .workday 4, check_cce8bf4aba01_49 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文
第六十六条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_cce8bf4aba01_66 := reached 20231201
theorem rule_cce8bf4aba01_66 (d : Nat) (h : check_cce8bf4aba01_66 d) (later : Nat) (le : d ≤ later) :
    check_cce8bf4aba01_66 later := reached_later h le
example : ¬ check_cce8bf4aba01_66 20231130 ∧ check_cce8bf4aba01_66 20231201 := by
  unfold check_cce8bf4aba01_66 reached
  decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文
第三十九条　对依法可以提前解除强制隔离戒毒或者需要延长强制隔离戒毒期限的，由强制隔离戒毒场所提出意见，报强制隔离戒毒决定机关批准。
对依法可以变更强制隔离戒毒为社区戒毒的，由强制隔离戒毒场所提出建议，报强制隔离戒毒决定机关批准。
强制隔离戒毒决定机关应当自接到意见或者建议之日起七日内，作出是否批准的决定；不予批准的，应当书面说明原因。
日数余量 · 「自接到意见或者建议之日起七日内」
-/
def check_7458e3c7f8a3_39 := remaining .day 7
theorem rule_7458e3c7f8a3_39 (used : Nat) :
    (∃ r : Int, check_7458e3c7f8a3_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7458e3c7f8a3_39 .day 6, check_7458e3c7f8a3_39 .day 7, check_7458e3c7f8a3_39 .day 8, check_7458e3c7f8a3_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文
第四十六条　违反本条例第二十二条，邮政、快递、物流等经营单位发现客户委托运输、寄递疑似毒品或者非法委托运输、寄递易制毒化学品，未按照规定报告的，由公安机关给予警告，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7458e3c7f8a3_46 := inBand 1000000 5000000
theorem rule_7458e3c7f8a3_46 (fen : Nat) :
    check_7458e3c7f8a3_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7458e3c7f8a3_46 999999, check_7458e3c7f8a3_46 1000000, check_7458e3c7f8a3_46 5000000, check_7458e3c7f8a3_46 5000001) =
    (false, true, true, false) := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文
第四十七条　违反本条例第二十三条，公路、铁路、水路、航空等交通运输经营单位发现驾驶人员有吸毒行为，未按照规定停止其驾驶行为，调离驾驶岗位的，由公安机关给予警告；情节严重的，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7458e3c7f8a3_47 := inBand 1000000 5000000
theorem rule_7458e3c7f8a3_47 (fen : Nat) :
    check_7458e3c7f8a3_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7458e3c7f8a3_47 999999, check_7458e3c7f8a3_47 1000000, check_7458e3c7f8a3_47 5000000, check_7458e3c7f8a3_47 5000001) =
    (false, true, true, false) := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文
第四十八条　违反本条例第二十五条第一款，住宅、厂房等房屋的出租人、管理人、物业服务企业发现承租人或者出租房屋内有涉嫌毒品违法犯罪活动，未按照规定报告的，对个人按照《中华人民共和国治安管理处罚法》的相关规定予以处罚；对单位由公安机关给予警告，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7458e3c7f8a3_48 := inBand 1000000 5000000
theorem rule_7458e3c7f8a3_48 (fen : Nat) :
    check_7458e3c7f8a3_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7458e3c7f8a3_48 999999, check_7458e3c7f8a3_48 1000000, check_7458e3c7f8a3_48 5000000, check_7458e3c7f8a3_48 5000001) =
    (false, true, true, false) := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文
第四十九条　违反本条例第二十六条，汽车租赁企业发现承租人涉嫌利用租赁车辆进行毒品违法犯罪活动，未按照规定报告的，由公安机关给予警告，并处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_7458e3c7f8a3_49 := inBand 500000 1000000
theorem rule_7458e3c7f8a3_49 (fen : Nat) :
    check_7458e3c7f8a3_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7458e3c7f8a3_49 499999, check_7458e3c7f8a3_49 500000, check_7458e3c7f8a3_49 1000000, check_7458e3c7f8a3_49 1000001) =
    (false, true, true, false) := by decide

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文
第六十四条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_f741a7a60715_64 := reached 20250501
theorem rule_f741a7a60715_64 (d : Nat) (h : check_f741a7a60715_64 d) (later : Nat) (le : d ≤ later) :
    check_f741a7a60715_64 later := reached_later h le
example : ¬ check_f741a7a60715_64 20250430 ∧ check_f741a7a60715_64 20250501 := by
  unfold check_f741a7a60715_64 reached
  decide

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文
第三十一条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_04f118b6afa8_31 := reached 20240701
theorem rule_04f118b6afa8_31 (d : Nat) (h : check_04f118b6afa8_31 d) (later : Nat) (le : d ≤ later) :
    check_04f118b6afa8_31 later := reached_later h le
example : ¬ check_04f118b6afa8_31 20240630 ∧ check_04f118b6afa8_31 20240701 := by
  unfold check_04f118b6afa8_31 reached
  decide

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文
第四十九条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_626c251a338b_49 := reached 20200101
theorem rule_626c251a338b_49 (d : Nat) (h : check_626c251a338b_49 d) (later : Nat) (le : d ≤ later) :
    check_626c251a338b_49 later := reached_later h le
example : ¬ check_626c251a338b_49 20191231 ∧ check_626c251a338b_49 20200101 := by
  unfold check_626c251a338b_49 reached
  decide

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文
第五十五条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_0896c3aaf8a9_55 := reached 20210701
theorem rule_0896c3aaf8a9_55 (d : Nat) (h : check_0896c3aaf8a9_55 d) (later : Nat) (le : d ≤ later) :
    check_0896c3aaf8a9_55 later := reached_later h le
example : ¬ check_0896c3aaf8a9_55 20210630 ∧ check_0896c3aaf8a9_55 20210701 := by
  unfold check_0896c3aaf8a9_55 reached
  decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文
第三十条　县级以上地方各级人民政府统计机构履行监督检查职责时，有权要求被检查的单位和个人提供统计原始记录、统计台账及有关材料，在检查期内必要时可以按照程序登记保存有关的统计资料、会计资料和其他资料。被检查的单位和个人应当支持、协助统计检查机构或者统计检查员的工作，如实反映情况，提供证明材料，不得转移、隐匿、篡改、毁损统计资料。
县级以上地方各级人民政府统计机构有权向被检查的单位和个人发出统计检查查询书。被检查的单位和个人，在接到统计检查查询书之日起十五日内应当作出书面答复。逾期不答复的视为拒报。
日数余量 · 「十五日内」
-/
def check_931a7814ace7_30 := remaining .day 15
theorem rule_931a7814ace7_30 (used : Nat) :
    (∃ r : Int, check_931a7814ace7_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_931a7814ace7_30 .day 14, check_931a7814ace7_30 .day 15, check_931a7814ace7_30 .day 16, check_931a7814ace7_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文
第三十三条　统计调查对象有下列行为之一的，由县级以上地方人民政府统计机构责令改正，给予警告，可以予以通报；其直接负责的主管人员和其他直接责任人员属于国家工作人员的，由任免机关或者监察机关依法给予处分：
（一）拒绝提供统计资料或者经催报后仍未按时提供统计资料的；
（二）提供不真实或者不完整的统计资料的；
（三）拒绝答复或者不如实答复统计检查查询书的；
（四）拒绝、阻碍统计调查、统计检查的；
（五）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的。
企业事业单位或者其他组织有前款所列行为之一的，可以并处五万元以下的罚款；情节严重的，并处五万元以上二十万元以下的罚款。
个体工商户有本条第一款所列行为之一的，由县级以上地方人民政府统计机构责令改正，给予警告，可以并处一万元以下的罚款。
统计代理机构违反国家有关法律法规和统计制度，造成委托人统计管理混乱、损害国家和委托人利益的,伪造篡改委托单位提供的统计资料的，委托人故意向统计代理机构隐瞒真实情况或者委托人会同统计代理机构共同提供不真实统计资料的,应当承担法律责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_931a7814ace7_33 := inBand 5000000 20000000
theorem rule_931a7814ace7_33 (fen : Nat) :
    check_931a7814ace7_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_931a7814ace7_33 4999999, check_931a7814ace7_33 5000000, check_931a7814ace7_33 20000000, check_931a7814ace7_33 20000001) =
    (false, true, true, false) := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文
第三十五条　地方人民政府、政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关或者监察机关依法给予处分，并由县级以上地方人民政府统计机构予以通报：
（一）自行修改统计资料、编造虚假统计数据的；
（二）要求统计机构、统计人员或者其他机构、人员伪造、篡改统计资料的；
（三）对依法履行职责或者拒绝、抵制统计违法行为的统计人员打击报复的；
（四）对本地方、本部门、本单位发生的严重统计违法行为失察的。
任一情形 · 「地方人民政府、政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关或者监察机关依法给予处分，并由县级以上地方人民政府统计机构予以通报：」
-/
def check_931a7814ace7_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_931a7814ace7_35 (x1 x2 x3 x4 : Bool) :
    check_931a7814ace7_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_931a7814ace7_35, and_assoc]
example : (check_931a7814ace7_35 false false false false, check_931a7814ace7_35 false false false true, check_931a7814ace7_35 true false false false) =
    (false, true, true) := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文
第三十八条　国家机关以外的组织或者个人违反统计法律、行政法规和本条例的规定，擅自进行依法应当由国家机关实施的统计调查的，由人民政府统计机构责令改正，宣布其统计调查无效，没收违法统计资料，并可处以一千元以上、五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上、五万元以下罚款」
-/
def check_931a7814ace7_38 := inBand 100000 5000000
theorem rule_931a7814ace7_38 (fen : Nat) :
    check_931a7814ace7_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_931a7814ace7_38 99999, check_931a7814ace7_38 100000, check_931a7814ace7_38 5000000, check_931a7814ace7_38 5000001) =
    (false, true, true, false) := by decide

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文
第五十一条　违反本条例的规定，有下列行为之一的，由所在单位或上级主管部门给予批评教育或行政处分：
（一）目标主要负责人和责任人未按时完成绿化阶段目标或任期目标的；
（二）违法制定城市园林绿化用地面积规划指标经劝阻无效造成不良后果的；
（三）对责任区内乱砍滥伐林木、破坏园林绿地、破坏草场事件制止不力的；
（四）发生森林火灾和病虫鼠害组织扑救不及时造成重大损失的；
（五）在规划设计、苗木准备、组织施工、检查验收中弄虚作假，徇私舞弊的；
（六）挥霍浪费、挪用绿化资金的；
（七）擅自批准砍伐古树名木和天然原生珍贵树木的。
任一情形 · 「违反本条例的规定，有下列行为之一的，由所在单位或上级主管部门给予批评教育或行政处分：」
-/
def check_1da57659e7a6_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1da57659e7a6_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1da57659e7a6_51 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1da57659e7a6_51, and_assoc]
example : (check_1da57659e7a6_51 false false false false false false false, check_1da57659e7a6_51 false false false false false false true, check_1da57659e7a6_51 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文
第四十五条　违反本条例第十四条第三款规定的，由地方人民政府生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e9444439b58a_45 := inBand 500000 2000000
theorem rule_e9444439b58a_45 (fen : Nat) :
    check_e9444439b58a_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e9444439b58a_45 499999, check_e9444439b58a_45 500000, check_e9444439b58a_45 2000000, check_e9444439b58a_45 2000001) =
    (false, true, true, false) := by decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文
第四十七条　违反本条例第十七条第一项规定，单位在老鹰水库饮用水水源二级保护区库区水域范围内组织进行游泳、垂钓等污染饮用水水源的活动的，由地方人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。个人在老鹰水库饮用水水源一级、二级保护区库区水域范围内进行游泳、垂钓等污染饮用水水源的活动的，由地方人民政府生态环境主管部门责令停止违法行为，可以处二百元以上五百元以下罚款。
违反本条例第十七条第二项规定，在老鹰水库饮用水水源二级保护区的消落区内从事农作物种植或者畜禽、水产养殖活动的，由地方人民政府生态环境主管部门责令停止违法行为，处二百元以上五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e9444439b58a_47 := inBand 2000000 10000000
theorem rule_e9444439b58a_47 (fen : Nat) :
    check_e9444439b58a_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e9444439b58a_47 1999999, check_e9444439b58a_47 2000000, check_e9444439b58a_47 10000000, check_e9444439b58a_47 10000001) =
    (false, true, true, false) := by decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文
第四十八条　违反本条例规定有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人依法给予处理：
（一）未依法划定或者调整饮用水水源保护区、准保护区的；
（二）未依法制定老鹰水库饮用水水源保护具体实施方案的；
（三）违反老鹰水库饮用水水源保护要求编制用地规划和开展项目建设的；
（四）对老鹰水库饮用水水源保护区、准保护区内以及保护区和准保护区外调水设施沿线难以确定责任人的污染源，不采取有效措施及时处理的；
（五）不执行库区水资源调度方案的；
（六）对饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即启动应急预案，造成供水短缺的；
（七）对发生事故或者突发事件造成或者可能造成饮用水水源水质污染，未及时按照国家和省有关规定采取应急措施的。
任一情形 · 「违反本条例规定有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人依法给予处理：」
-/
def check_e9444439b58a_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e9444439b58a_48 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e9444439b58a_48 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e9444439b58a_48, and_assoc]
example : (check_e9444439b58a_48 false false false false false false false, check_e9444439b58a_48 false false false false false false true, check_e9444439b58a_48 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文
第三十二条　自然保护区管理机构违反本条例规定，拒绝环境保护行政主管部门或者自然保护区行政主管部门监督检查，拒不提供工作报表和环境质量情况报告等必要资料的，或者在被检查时弄虚作假的，由县级以上环境保护行政主管部门或者自然保护区行政主管部门责令限期改正，并处以一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_b90efb018fd0_32 := inBand 100000 300000
theorem rule_b90efb018fd0_32 (fen : Nat) :
    check_b90efb018fd0_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_b90efb018fd0_32 99999, check_b90efb018fd0_32 100000, check_b90efb018fd0_32 300000, check_b90efb018fd0_32 300001) =
    (false, true, true, false) := by decide

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文
第三十二条　禁止下列危害航道通航安全的行为：
（一）在航道内设置渔具或者水产养殖设施的；
（二）在航道和航道保护范围内倾倒砂石、泥土、垃圾以及其他废弃物的；
（三）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油、船舶维修、捕鱼等，影响通航建筑物正常运行的；
（四）在航道和航道保护范围内擅自建设码头、渡口、栈桥或者其他设施的；
（五）破坏航道整治建筑物等危害航道设施安全的；
（六）设置影响通航安全的电缆、缆绳或者其他设施的；
（七）其他危害航道通航安全的行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_ffaa3a4b6ce0_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ffaa3a4b6ce0_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ffaa3a4b6ce0_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ffaa3a4b6ce0_32, and_assoc]
example : (check_ffaa3a4b6ce0_32 false false false false false false false, check_ffaa3a4b6ce0_32 false false false false false false true, check_ffaa3a4b6ce0_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文
第四十二条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_ffaa3a4b6ce0_42 := reached 20260801
theorem rule_ffaa3a4b6ce0_42 (d : Nat) (h : check_ffaa3a4b6ce0_42 d) (later : Nat) (le : d ≤ later) :
    check_ffaa3a4b6ce0_42 later := reached_later h le
example : ¬ check_ffaa3a4b6ce0_42 20260731 ∧ check_ffaa3a4b6ce0_42 20260801 := by
  unfold check_ffaa3a4b6ce0_42 reached
  decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文
第二十条　蚕种冷库由省蚕种机构实行统一管理。蚕种冷库应当按照蚕种生产许可证核定的冷藏能力冷藏蚕种，对无生产许可证和经营许可证的单位不得发放蚕种。有下列情形之一的蚕种，不得允许入库：
（一）无蚕种生产许可证的单位生产的蚕种；
（二）无检验检疫合格证调入省内的蚕种。
任一情形 · 「有下列情形之一的蚕种，不得允许入库：」
-/
def check_d25c6b33b03c_20 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d25c6b33b03c_20 (x1 x2 : Bool) :
    check_d25c6b33b03c_20 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d25c6b33b03c_20]
example : (check_d25c6b33b03c_20 false false, check_d25c6b33b03c_20 false true, check_d25c6b33b03c_20 true false) =
    (false, true, true) := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文
第二十九条　违反本条例第十二条的规定，生产推广未经审定或者审定不合格蚕品种的，责令立即停止生产和推广，就地销毁蚕种，可处五千元以上三万元以下的罚款；拒不停止违法活动的，吊销许可证。
违反本条例第十二条的规定，更改蚕品种杂交组合型式的，责令就地销毁蚕种，可处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_d25c6b33b03c_29 := inBand 500000 3000000
theorem rule_d25c6b33b03c_29 (fen : Nat) :
    check_d25c6b33b03c_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_d25c6b33b03c_29 499999, check_d25c6b33b03c_29 500000, check_d25c6b33b03c_29 3000000, check_d25c6b33b03c_29 3000001) =
    (false, true, true, false) := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文
第三十二条　违反本条例第十九条的规定，不依照核定的生产种类和超过核定的生产数量组织生产蚕种的，没收违法生产的蚕种及其收入，可处三千元以上一万元以下的罚款。
违反本条例第十九条的规定，未经批准与无证生产单位或者个人联合制种的，吊销生产许可证，没收蚕种，并处一万元以上五万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_d25c6b33b03c_32 := inBand 300000 1000000
theorem rule_d25c6b33b03c_32 (fen : Nat) :
    check_d25c6b33b03c_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_d25c6b33b03c_32 299999, check_d25c6b33b03c_32 300000, check_d25c6b33b03c_32 1000000, check_d25c6b33b03c_32 1000001) =
    (false, true, true, false) := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文
第三十五条　违反本条例第二十七条的规定，安排无质量合格证的蚕种出入库，或者经营无质量合格证的蚕种的，没收蚕种，就地销毁，并处二万元以上八万元以下的罚款。
罚款区间 · 「二万元以上八万元以下的罚款」
-/
def check_d25c6b33b03c_35 := inBand 2000000 8000000
theorem rule_d25c6b33b03c_35 (fen : Nat) :
    check_d25c6b33b03c_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_d25c6b33b03c_35 1999999, check_d25c6b33b03c_35 2000000, check_d25c6b33b03c_35 8000000, check_d25c6b33b03c_35 8000001) =
    (false, true, true, false) := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文
第三十六条　违反本条例第二十八条的规定，拒不销毁检验不合格蚕种的，强制销毁蚕种，吊销许可证，并处二万元以上五万元以下的罚款。造成经济损失的，责令赔偿损失。构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d25c6b33b03c_36 := inBand 2000000 5000000
theorem rule_d25c6b33b03c_36 (fen : Nat) :
    check_d25c6b33b03c_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d25c6b33b03c_36 1999999, check_d25c6b33b03c_36 2000000, check_d25c6b33b03c_36 5000000, check_d25c6b33b03c_36 5000001) =
    (false, true, true, false) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第二十五条　行政执法监督机关实施行政执法监督时，发现地方性法规、地方政府规章有下列情形之一的，应当向地方性法规、地方政府规章的制定机关提出修改或者废止建议：
（一）与上位法相抵触的；
（二）与国家政策重大调整不相适应的；
（三）没有达到预期效果或者不适应经济社会发展要求的；
（四）不必要设立行政处罚或者行政处罚事项及种类、罚款数额不适当的；
（五）其他原因需要修改或者废止的。
任一情形 · 「行政执法监督机关实施行政执法监督时，发现地方性法规、地方政府规章有下列情形之一的，应当向地方性法规、地方政府规章的制定机关提出修改或者废止建议：」
-/
def check_1f564556526d_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1f564556526d_25 (x1 x2 x3 x4 x5 : Bool) :
    check_1f564556526d_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1f564556526d_25, and_assoc]
example : (check_1f564556526d_25 false false false false false, check_1f564556526d_25 false false false false true, check_1f564556526d_25 true false false false false) =
    (false, true, true) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第三十一条　行政执法监督机关发现被监督机关的行政执法行为存在违法或者不适当情形的，应当登记立案。对不属于本机关管辖的，应当在十日内移送有管辖权的行政执法监督机关。
行政执法监督机关受理行政执法投诉举报事项，对于符合行政复议、行政诉讼受理条件的，告知投诉举报人按照法定程序解决；根据有关事项的性质、程度和后果，需要即时监督的，应当登记立案。
对正在或者已经行政复议、行政诉讼等程序审查的事项，行政执法监督机关不予登记立案。
日数余量 · 「十日内」
-/
def check_1f564556526d_31 := remaining .day 10
theorem rule_1f564556526d_31 (used : Nat) :
    (∃ r : Int, check_1f564556526d_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1f564556526d_31 .day 9, check_1f564556526d_31 .day 10, check_1f564556526d_31 .day 11, check_1f564556526d_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第三十四条　被监督机关应当自收到行政执法监督通知书之日起三十日内，自行纠正违法或者不适当的行政执法行为，并将执行情况书面报告行政执法监督机关。
被监督机关对行政执法监督通知书有异议的，可以自收到行政执法监督通知书之日起十五日内，向行政执法监督机关申请复查，行政执法监督机关应当自收到申请之日起十五日内予以复查并答复。
被监督机关逾期不执行行政执法监督通知书的，行政执法监督机关可以根据法定权限和程序，结合行政执法行为的性质、程度等情况，分别作出责令限期履行、重新作出行政行为或者撤销等决定，并制发行政执法监督决定书。被监督机关应当自收到行政执法监督决定书之日起三十日内，将执行情况书面报告行政执法监督机关。
日数余量 · 「自收到行政执法监督通知书之日起三十日内」
-/
def check_1f564556526d_34 := remaining .day 30
theorem rule_1f564556526d_34 (used : Nat) :
    (∃ r : Int, check_1f564556526d_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1f564556526d_34 .day 29, check_1f564556526d_34 .day 30, check_1f564556526d_34 .day 31, check_1f564556526d_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第三十六条　被监督机关作出重大行政处罚和重大行政强制行为的，应当在作出决定之日起十五日内将作出的决定和必要的说明材料报行政执法监督机关备案。行政执法监督机关应当对备案的重大行政处罚和重大行政强制决定进行审查。
重大行政处罚和重大行政强制备案的具体范围和程序，由省人民政府规定。
日数余量 · 「十五日内」
-/
def check_1f564556526d_36 := remaining .day 15
theorem rule_1f564556526d_36 (used : Nat) :
    (∃ r : Int, check_1f564556526d_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1f564556526d_36 .day 14, check_1f564556526d_36 .day 15, check_1f564556526d_36 .day 16, check_1f564556526d_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第四十四条　行政执法监督机关和行政执法监督人员有下列情形之一的，由上级机关对行政执法监督机关给予通报批评、责令改正，由有权机关对有关责任人员依法给予处理：
（一）利用行政执法监督权为本单位或者个人谋取私利的；
（二）失职或者越权，造成严重后果的；
（三）拒不履行法定职责的；
（四）有其他违法情形的。
任一情形 · 「行政执法监督机关和行政执法监督人员有下列情形之一的，由上级机关对行政执法监督机关给予通报批评、责令改正，由有权机关对有关责任人员依法给予处理：」
-/
def check_1f564556526d_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1f564556526d_44 (x1 x2 x3 x4 : Bool) :
    check_1f564556526d_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1f564556526d_44, and_assoc]
example : (check_1f564556526d_44 false false false false, check_1f564556526d_44 false false false true, check_1f564556526d_44 true false false false) =
    (false, true, true) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第五十条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_1f564556526d_50 := reached 20210801
theorem rule_1f564556526d_50 (d : Nat) (h : check_1f564556526d_50 d) (later : Nat) (le : d ≤ later) :
    check_1f564556526d_50 later := reached_later h le
example : ¬ check_1f564556526d_50 20210731 ∧ check_1f564556526d_50 20210801 := by
  unfold check_1f564556526d_50 reached
  decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文
第十一条　使用计量器具不得有下列行为：
(一) 破坏计量器具准确度；
(二) 弄虚作假；
(三) 破坏计量检定封印；
(四) 使用超过检定、校准周期或检定、校准不合格的计量器具；
(五) 使用国家明令禁止使用的计量器具。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_1cb93e0d50bb_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1cb93e0d50bb_11 (x1 x2 x3 x4 x5 : Bool) :
    check_1cb93e0d50bb_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1cb93e0d50bb_11, and_assoc]
example : (check_1cb93e0d50bb_11 false false false false false, check_1cb93e0d50bb_11 false false false false true, check_1cb93e0d50bb_11 true false false false false) =
    (false, true, true) := by decide

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文
第三十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_5fe52c96f18d_30 := reached 20260501
theorem rule_5fe52c96f18d_30 (d : Nat) (h : check_5fe52c96f18d_30 d) (later : Nat) (le : d ≤ later) :
    check_5fe52c96f18d_30 later := reached_later h le
example : ¬ check_5fe52c96f18d_30 20260430 ∧ check_5fe52c96f18d_30 20260501 := by
  unfold check_5fe52c96f18d_30 reached
  decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文
第四十三条　赤水河流域禁止下列行为：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二）在水体清洗装贮过油类或者有毒有害污染物的车辆、容器、包装物；
（三）向水体排放、倾倒工业废渣、垃圾或者其他废弃物；
（四）在河道管理范围内倾倒、填埋、堆放、贮存、弃置、处理固体废弃物、畜禽污染物或者其他污染物；
（五）使用国家明令禁止使用的农药，向河道内丢弃农药、农药包装物；
（六）生产、销售含磷洗涤剂；
（七）在河道管理范围内建设妨碍行洪的建筑物、构筑物；
（八）法律、法规禁止的其他行为。
禁止行为 · 「赤水河流域禁止下列行为：」
-/
def check_f328f43bb027_43 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f328f43bb027_43 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f328f43bb027_43 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f328f43bb027_43, and_assoc]
example : (check_f328f43bb027_43 false false false false false false false false, check_f328f43bb027_43 false false false false false false false true, check_f328f43bb027_43 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文
第六十六条　违反本条例第十九条第二款规定，在赤水河流域水生生物保护区内从事生产性捕捞的，或者禁捕期间在赤水河流域其他水域从事天然渔业资源生产性捕捞的，由赤水河流域县级以上地方人民政府农业农村主管部门没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处一万元以上五万元以下罚款；采取电鱼、毒鱼、炸鱼等方式捕捞，或者有其他严重情节的，并处五万元以上五十万元以下罚款。
收购、加工、销售前款规定的渔获物的，由赤水河流域县级以上地方人民政府农业农村、市场监督管理等部门按照职责分工，没收渔获物及其制品和违法所得，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销相关生产经营许可证或者责令关闭。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f328f43bb027_66 := inBand 1000000 5000000
theorem rule_f328f43bb027_66 (fen : Nat) :
    check_f328f43bb027_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f328f43bb027_66 999999, check_f328f43bb027_66 1000000, check_f328f43bb027_66 5000000, check_f328f43bb027_66 5000001) =
    (false, true, true, false) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文
第六十七条　违反本条例第二十条规定，在赤水河流域未依法取得许可从事采砂活动，或者在禁止采砂区和禁止采砂期从事采砂活动的，由赤水河流域县级以上地方人民政府水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_f328f43bb027_67 := inBand 20000000 200000000
theorem rule_f328f43bb027_67 (fen : Nat) :
    check_f328f43bb027_67 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_f328f43bb027_67 19999999, check_f328f43bb027_67 20000000, check_f328f43bb027_67 200000000, check_f328f43bb027_67 200000001) =
    (false, true, true, false) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文
第六十八条　有下列行为之一的，由赤水河流域县级以上地方人民政府生态环境主管部门责令改正或者责令限制生产、停产整治，并处二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）未依法取得排污许可证排放水污染物的；
（二）违反排污许可证规定排放污染物的；
（三）超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的；
（四）利用渗井、渗坑、裂隙、溶洞、灌注，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的；
（五）未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水的。
有前款第二项、第四项行为之一，情节严重的，并处吊销排污许可证。
企业事业单位和其他生产经营者违法排放水污染物，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续违法排放水污染物或者拒绝、阻挠复查的，依照《中华人民共和国生态环境法典》的规定按日连续处罚。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def check_f328f43bb027_68 := inBand 20000000 100000000
theorem rule_f328f43bb027_68 (fen : Nat) :
    check_f328f43bb027_68 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_f328f43bb027_68 19999999, check_f328f43bb027_68 20000000, check_f328f43bb027_68 100000000, check_f328f43bb027_68 100000001) =
    (false, true, true, false) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文
第六十九条　违反本条例第四十三条第五项规定的，由赤水河流域县级人民政府农业农村主管部门责令改正，没收国家明令禁止使用的农药，农药使用者为单位的，并处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款。
使用国家明令禁止使用的农药，被责令改正，拒不改正的，由赤水河流域县级人民政府农业农村主管部门依照有关法律法规的规定予以处罚，并将案件移送公安机关，由公安机关依法处理。
违反本条例第四十三条第六项规定的，由赤水河流域县级以上地方人民政府市场监督管理部门责令改正；对生产含磷洗涤剂的，可以处一万元以上十万元以下罚款；对销售含磷洗涤剂的，可以处一千元以上一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f328f43bb027_69 := inBand 5000000 10000000
theorem rule_f328f43bb027_69 (fen : Nat) :
    check_f328f43bb027_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f328f43bb027_69 4999999, check_f328f43bb027_69 5000000, check_f328f43bb027_69 10000000, check_f328f43bb027_69 10000001) =
    (false, true, true, false) := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文
第十三条　野外（室外）跨市（州）转移使用放射性同位素和Ⅱ类以上射线装置的，应当于转移前五个工作日，向转入地市（州）人民政府生态环境主管部门提交使用计划和作业方案；使用结束后十个工作日内，应当向转入地市（州）人民政府生态环境主管部门提交辐射安全评估报告。
工作日数余量 · 「十个工作日内」
-/
def check_a693e8884dc3_13 := remaining .workday 10
theorem rule_a693e8884dc3_13 (used : Nat) :
    (∃ r : Int, check_a693e8884dc3_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a693e8884dc3_13 .workday 9, check_a693e8884dc3_13 .workday 10, check_a693e8884dc3_13 .workday 11, check_a693e8884dc3_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文
第四十九条　违反本条例第九条第三款规定，将本单位许可证出租、出借的，由地方人民政府生态环境主管部门责令改正，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，处三万元以上六万元以下罚款；情节特别严重的，处六万元以上十万元以下罚款；逾期不改正的，由原发证机关吊销许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a693e8884dc3_49 := inBand 1000000 3000000
theorem rule_a693e8884dc3_49 (fen : Nat) :
    check_a693e8884dc3_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a693e8884dc3_49 999999, check_a693e8884dc3_49 1000000, check_a693e8884dc3_49 3000000, check_a693e8884dc3_49 3000001) =
    (false, true, true, false) := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文
第五十条　违反本条例第十四条规定，野外（室外）使用放射性同位素和射线装置作业，未按规定设置放射性警示标志，或者未划定安全防护区域的，由地方人民政府生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_a693e8884dc3_50 := inBand 2000000 20000000
theorem rule_a693e8884dc3_50 (fen : Nat) :
    check_a693e8884dc3_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a693e8884dc3_50 1999999, check_a693e8884dc3_50 2000000, check_a693e8884dc3_50 20000000, check_a693e8884dc3_50 20000001) =
    (false, true, true, false) := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文
第五十一条　违反本条例第十六条规定，生产、销售、使用放射性同位素或者射线装置的单位，未对从业人员个人辐射剂量、工作场所进行监测的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_a693e8884dc3_51 := inBand 2000000 20000000
theorem rule_a693e8884dc3_51 (fen : Nat) :
    check_a693e8884dc3_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a693e8884dc3_51 1999999, check_a693e8884dc3_51 2000000, check_a693e8884dc3_51 20000000, check_a693e8884dc3_51 20000001) =
    (false, true, true, false) := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文
第五十三条　违反本条例第二十六条规定，随意堆放、掩埋、倾倒伴生放射性固体废物，或者将伴生放射性固体废物提供给不具备开发利用、贮存、处置条件的单位或者个人的，由生态环境主管部门责令停止违法行为，限期改正，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_a693e8884dc3_53 := inBand 10000000 100000000
theorem rule_a693e8884dc3_53 (fen : Nat) :
    check_a693e8884dc3_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a693e8884dc3_53 9999999, check_a693e8884dc3_53 10000000, check_a693e8884dc3_53 100000000, check_a693e8884dc3_53 100000001) =
    (false, true, true, false) := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文
第五十四条　违反本条例第二十九条第一款规定，伴生放射性矿开发利用场所及伴生放射性固体废物贮存场所等需要退役而未实施退役的，由地方人民政府生态环境主管部门责令停止违法行为，限期改正，处五万元以上五十万元以下的罚款。
违反本条例第二十九条第二款规定，未对报废射线装置去功能化处置的，由地方人民政府生态环境主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a693e8884dc3_54 := inBand 5000000 50000000
theorem rule_a693e8884dc3_54 (fen : Nat) :
    check_a693e8884dc3_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a693e8884dc3_54 4999999, check_a693e8884dc3_54 5000000, check_a693e8884dc3_54 50000000, check_a693e8884dc3_54 50000001) =
    (false, true, true, false) := by decide

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文
第四十六条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_1cce285f864f_46 := reached 20220901
theorem rule_1cce285f864f_46 (d : Nat) (h : check_1cce285f864f_46 d) (later : Nat) (le : d ≤ later) :
    check_1cce285f864f_46 later := reached_later h le
example : ¬ check_1cce285f864f_46 20220831 ∧ check_1cce285f864f_46 20220901 := by
  unfold check_1cce285f864f_46 reached
  decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第十五条　客运经营者不得有下列行为：
（一）坑骗旅客；
（二）擅自暂停、终止客运经营服务，拒载旅客；
（三）发车后站外揽客、途中甩客、擅自加价、恶意压价；
（四）擅自变更车辆或者将旅客交他人承运；
（五）堵站罢运等扰乱公共秩序的行为；
（六）法律法规规定的其他禁止性行为。
禁止行为 · 「客运经营者不得有下列行为：」
-/
def check_64d4165d6897_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_64d4165d6897_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_64d4165d6897_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_64d4165d6897_15, and_assoc]
example : (check_64d4165d6897_15 false false false false false false, check_64d4165d6897_15 false false false false false true, check_64d4165d6897_15 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第五十四条　县级以上地方人民政府交通运输行政主管部门、道路运输管理机构应当建立举报投诉制度，公开投诉电话、通信地址、电子邮件信箱，实行政务公开，接受社会监督。对公众的举报应当依法开展调查和处理，对公众的投诉应当在三十日内作出处理决定。
日数余量 · 「三十日内」
-/
def check_64d4165d6897_54 := remaining .day 30
theorem rule_64d4165d6897_54 (used : Nat) :
    (∃ r : Int, check_64d4165d6897_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_64d4165d6897_54 .day 29, check_64d4165d6897_54 .day 30, check_64d4165d6897_54 .day 31, check_64d4165d6897_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第五十九条　违反本条例规定，道路运输管理机构的工作人员有下列行为之一的，依法给予行政处分：
（一）不依照法定条件、程序和期限实施行政许可的；
（二）参与或者变相参与道路运输经营以及道路运输相关业务的；
（三）发现违法行为不及时查处的；
（四）违反规定拦截、检查正常行驶的道路运输车辆的；
（五）违法扣留运输车辆、道路运输证的；
（六）索取、收受他人财物，或者谋取其他利益的；
（七）其他违法行为。
任一情形 · 「违反本条例规定，道路运输管理机构的工作人员有下列行为之一的，依法给予行政处分：」
-/
def check_64d4165d6897_59 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_64d4165d6897_59 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_64d4165d6897_59 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_64d4165d6897_59, and_assoc]
example : (check_64d4165d6897_59 false false false false false false false, check_64d4165d6897_59 false false false false false false true, check_64d4165d6897_59 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第六十一条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，并处以五百元以上二千元以下的罚款；情节严重的，由原许可机关依法吊销相关经营许可和从业资格证件：
（一）班车、包车客运车辆每日单程运行里程超过四百公里（高速公路直达客运超过六百公里）未配备两名以上驾驶员的；
（二）机动车驾驶培训机构聘用无教练员证的人员从事机动车驾驶培训工作的；
（三）教练员不遵守驾驶培训作业规范、擅自缩短培训时间的；
（四）教练车未安装国家规定的监督教学活动设备的；
（五）货运代理、货运配载经营者将受理的货物交给不具备相应资格的承运人承运和承接应当办理而未办理准运手续的货运代理和货运配载业务的；
（六）道路运输经营者未按规定向道路运输管理机构报送相关统计资料的。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_64d4165d6897_61 := inBand 50000 200000
theorem rule_64d4165d6897_61 (fen : Nat) :
    check_64d4165d6897_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_64d4165d6897_61 49999, check_64d4165d6897_61 50000, check_64d4165d6897_61 200000, check_64d4165d6897_61 200001) =
    (false, true, true, false) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第六十二条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，并处以二千元以上五千元以下的罚款；情节严重的，由原许可机关依法吊销相关经营许可和从业资格证件：
（一）客运经营者坑骗旅客、拒载旅客、站外揽客、途中甩客、擅自加价、恶意压价、堵站罢运的；
（二）运输有毒、感染性、腐蚀性危险货物的车辆和运输危险货物的罐式专用车辆运输普通货物的；
（三）道路运输经营者聘用无相应从业资格证件的人员从事道路运输经营行为的；
（四）客货运输车辆的技术等级和客运车辆的类型等级不符合国家有关规定的；
（五）客货运输经营者未按规定安装卫星定位装置的；
（六）客货运输经营者、驾驶员未按规定使用卫星定位系统的；
（七）未经安全检查、安全检查不合格的客运包车载客运行的；
（八）机动车驾驶培训经营者未使用符合规定条件的教练员和教练车，未按照规定的教学大纲和培训教材进行培训的；
（九）机动车驾驶培训经营者、教练员不按规定使用国家规定的监督教学活动设备的；
（十）从事客车租赁经营未向道路运输管理机构备案的。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_64d4165d6897_62 := inBand 200000 500000
theorem rule_64d4165d6897_62 (fen : Nat) :
    check_64d4165d6897_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_64d4165d6897_62 199999, check_64d4165d6897_62 200000, check_64d4165d6897_62 500000, check_64d4165d6897_62 500001) =
    (false, true, true, false) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第六十三条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，没收违法所得，并处以五千元以上一万元以下的罚款；情节严重的，并处以一万元以上二万元以下的罚款，由原许可机关依法吊销相关经营许可和从业资格证件：
（一）使用经检测不合格的车辆从事客货运输经营的；
（二）道路旅客运输站（场）未按规定向客运经营者公布收费项目和费率，向旅客公布票价，未按规定收费和售票、强行搭售保险的；
（三）未按照有关技术标准进行机动车维修竣工质量检验、未如实提供检验结果证明的；
（四）向维修不合格的车辆发放机动车维修竣工出厂合格证的。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_64d4165d6897_63 := inBand 500000 1000000
theorem rule_64d4165d6897_63 (fen : Nat) :
    check_64d4165d6897_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_64d4165d6897_63 499999, check_64d4165d6897_63 500000, check_64d4165d6897_63 1000000, check_64d4165d6897_63 1000001) =
    (false, true, true, false) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第六十四条　违反本条例规定，未经许可从事公共汽车客运或者出租汽车客运的，由县级以上道路运输管理机构责令停止违法行为，没收违法所得，并处以一万元以上二万元以下的罚款；情节严重的，并处以二万元以上三万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_64d4165d6897_64 := inBand 1000000 2000000
theorem rule_64d4165d6897_64 (fen : Nat) :
    check_64d4165d6897_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_64d4165d6897_64 999999, check_64d4165d6897_64 1000000, check_64d4165d6897_64 2000000, check_64d4165d6897_64 2000001) =
    (false, true, true, false) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第六十八条　对违反本条例和其他道路运输法律法规规定的行为，道路运输管理机构在收集证据时，可以采取抽样取证的方法；在证据可能灭失或者以后难以取得的情况下，经道路运输管理机构负责人批准，可以先行登记保存，并应当在七日内及时作出处理决定，在此期间，当事人或者有关人员不得销毁或者转移证据。
当事人逾期不履行行政处罚决定的，作出行政处罚决定的道路运输管理机构可以采取下列措施：
（一）到期不缴纳罚款的，每日按罚款数额的百分之三加处罚款；
（二）根据法律规定，将查封、扣押的财物拍卖或者将冻结的存款划拨抵缴罚款；
（三）申请人民法院强制执行。
日数余量 · 「七日内」
-/
def check_64d4165d6897_68 := remaining .day 7
theorem rule_64d4165d6897_68 (used : Nat) :
    (∃ r : Int, check_64d4165d6897_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_64d4165d6897_68 .day 6, check_64d4165d6897_68 .day 7, check_64d4165d6897_68 .day 8, check_64d4165d6897_68 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文
第二十四条　具备按址投递条件的新用户，应当由新用户到所在地的邮政企业办理邮件投递登记手续。邮政企业应当自办理邮件投递登记手续之日起五个工作日内安排投递。不具备按址投递条件的用户，可与邮政企业协商，由邮政企业将邮件投递到双方商定的接收邮件的场所。
用户更改名称、变更地址的，应当事先通知当地邮政企业。
工作日数余量 · 「自办理邮件投递登记手续之日起五个工作日内」
-/
def check_128215ca4c03_24 := remaining .workday 5
theorem rule_128215ca4c03_24 (used : Nat) :
    (∃ r : Int, check_128215ca4c03_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_128215ca4c03_24 .workday 4, check_128215ca4c03_24 .workday 5, check_128215ca4c03_24 .workday 6, check_128215ca4c03_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
