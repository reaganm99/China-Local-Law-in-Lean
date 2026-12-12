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

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第五十二条　违反本条例第十九条规定，非管理人员操作河道上的涵闸闸门、排涝泵站等防洪除涝设施，干扰河道管理单位的正常工作的，经批评教育拒不改正的，县级以上人民政府水行政主管部门可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_01dab53e3469_52 := inBand 1000000 5000000
theorem rule_01dab53e3469_52 (fen : Nat) :
    check_01dab53e3469_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_01dab53e3469_52 999999, check_01dab53e3469_52 1000000, check_01dab53e3469_52 5000000, check_01dab53e3469_52 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第五十三条　违反本条例第二十五条规定，修建开发水利、防治水害、整治河道的各类工程和跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线等建筑物及设施，未经对其工程建设方案审查同意，或者未按照审查批准的位置、界限进行建设的，由县级以上人民政府水行政主管部门责令其停止违法行为，补办审查同意手续;工程设施建设严重影响防洪的，责令其限期拆除；逾期不拆除的，强行拆除，所需费用由建设单位承担;影响行洪但尚可采取补救措施的，责令其限期采取补救措施，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01dab53e3469_53 := inBand 1000000 10000000
theorem rule_01dab53e3469_53 (fen : Nat) :
    check_01dab53e3469_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01dab53e3469_53 999999, check_01dab53e3469_53 1000000, check_01dab53e3469_53 10000000, check_01dab53e3469_53 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第五十四条　违反本条例第二十六条规定，堤防上修建涵闸、泵站和埋设的穿堤管道、缆线等建筑物及设施不符合工程安全要求的，由县级以上人民政府水行政主管部门责令其限期改正；逾期不改正的，强行拆除，所需费用由建设单位承担，可以处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_01dab53e3469_54 := inBand 5000000 10000000
theorem rule_01dab53e3469_54 (fen : Nat) :
    check_01dab53e3469_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_01dab53e3469_54 4999999, check_01dab53e3469_54 5000000, check_01dab53e3469_54 10000000, check_01dab53e3469_54 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第十五条　犯罪嫌疑人、被告人有下列情形之一，没有委托辩护人的，不受经济困难条件限制，本人及其法定代理人或者近亲属可以申请法律援助：
（一）有证据证明犯罪嫌疑人、被告人属于一级或者二级智力残疾的；
（二）共同犯罪案件中，其他犯罪嫌疑人、被告人已经委托辩护人的；
（三）人民检察院抗诉的；
（四）案件有重大社会影响的；
（五）法律、法规规定的其他情形。
任一情形 · 「犯罪嫌疑人、被告人有下列情形之一，没有委托辩护人的，不受经济困难条件限制，本人及其法定代理人或者近亲属可以申请法律援助：」
-/
def check_b04da6b8ebff_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b04da6b8ebff_15 (x1 x2 x3 x4 x5 : Bool) :
    check_b04da6b8ebff_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b04da6b8ebff_15, and_assoc]
example : (check_b04da6b8ebff_15 false false false false false, check_b04da6b8ebff_15 false false false false true, check_b04da6b8ebff_15 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第十六条　犯罪嫌疑人、被告人符合下列情形之一，没有委托辩护人的，人民法院、人民检察院、公安机关应当自知悉该情形之日起三日内，书面通知所在地同级司法行政部门所属法律援助机构指派律师为其提供辩护：
(一)未成年人；
(二)盲、聋、哑人；
(三)尚未完全丧失辨认或者控制自己行为能力的精神病人；
(四)可能被判处无期徒刑、死刑的人。
省高级人民法院复核死刑案件，被告人没有委托辩护人的，应当在开庭十五日前书面通知所在地同级司法行政部门所属法律援助机构指派律师为其提供辩护。
属于本条例第十五条第二至四项情形以及被告人行为可能不构成犯罪，没有委托辩护人的，人民法院可以在开庭十五日前书面通知所在地同级司法行政部门所属法律援助机构指派律师为其提供法律援助。
日数余量 · 「自知悉该情形之日起三日内」
-/
def check_b04da6b8ebff_16 := remaining .day 3
theorem rule_b04da6b8ebff_16 (used : Nat) :
    (∃ r : Int, check_b04da6b8ebff_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b04da6b8ebff_16 .day 2, check_b04da6b8ebff_16 .day 3, check_b04da6b8ebff_16 .day 4, check_b04da6b8ebff_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第二十四条　申请人无法向法律援助机构提出申请的，可以按照下列规定申请：
（一）申请人为无民事行为能力人或者限制民事行为能力人的，由其法定代理人代为申请。申请人无法定代理人或者其法定代理人不履行申请义务的，由其住所地村（居）民委员会或者法律、法规规定的其他组织或者人员代为申请。
（二）申请人为被羁押的犯罪嫌疑人、被告人、服刑人员、强制隔离戒毒人员的，可以通过办理案件的人民法院、人民检察院、公安机关或者所在的监狱、看守所、强制隔离戒毒所转交申请，也可以由其法定代理人、近亲属代为申请。
人民法院、人民检察院、公安机关、监狱、看守所、强制隔离戒毒所收到法律援助申请后，应当在二十四小时内转交或者告知有受理权的法律援助机构，并于三日内通知申请人的法定代理人、近亲属或者其委托的其他人员协助向法律援助机构提供有关证件、证明等材料；无法通知的，应当在转交申请时一并告知法律援助机构。
日数余量 · 「三日内」
-/
def check_b04da6b8ebff_24 := remaining .day 3
theorem rule_b04da6b8ebff_24 (used : Nat) :
    (∃ r : Int, check_b04da6b8ebff_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b04da6b8ebff_24 .day 2, check_b04da6b8ebff_24 .day 3, check_b04da6b8ebff_24 .day 4, check_b04da6b8ebff_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第二十七条　法律援助机构应当自受理申请之日起七日内进行审查，并根据不同情形作出如下处理：
（一）对申请材料齐全、权利主张合法、事实清楚、证据充分的，作出给予法律援助的决定；
（二）对申请材料不齐全或者内容不清楚的，一次性告知申请人作出补充或者说明，申请人补充材料的时间不计入审查期限；申请人未按照要求补充材料或者作出说明的，视为撤回申请；
（三）对不符合法律援助条件的，应当制作不予法律援助决定书，载明不予法律援助的理由及申请人提出异议的权利和时限，发送申请人。
日数余量 · 「自受理申请之日起七日内」
-/
def check_b04da6b8ebff_27 := remaining .day 7
theorem rule_b04da6b8ebff_27 (used : Nat) :
    (∃ r : Int, check_b04da6b8ebff_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b04da6b8ebff_27 .day 6, check_b04da6b8ebff_27 .day 7, check_b04da6b8ebff_27 .day 8, check_b04da6b8ebff_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第二十九条　申请人对法律援助机构作出不予法律援助的决定有异议的，可以自收到决定之日起五日内向主管该法律援助机构的司法行政部门提出，司法行政部门应当在收到异议之日起五日内进行审查。经审查认为申请人符合法律援助条件的，应当以书面形式责令法律援助机构及时对该申请人提供法律援助，同时书面告知申请人；认为申请人不符合法律援助条件的，应当维持法律援助机构不予法律援助的决定，书面告知申请人并说明理由。
日数余量 · 「自收到决定之日起五日内」
-/
def check_b04da6b8ebff_29 := remaining .day 5
theorem rule_b04da6b8ebff_29 (used : Nat) :
    (∃ r : Int, check_b04da6b8ebff_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b04da6b8ebff_29 .day 4, check_b04da6b8ebff_29 .day 5, check_b04da6b8ebff_29 .day 6, check_b04da6b8ebff_29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第三十一条　符合本条例规定的法律援助条件，且有下列情形之一的，法律援助机构可以先行提供法律援助。
（一）距法定时效届满不足七日，需要及时提起诉讼、行政复议或者申请仲裁的；
（二）需要立即申请财产保全、证据保全或者先予执行的；
（三）有其他紧急或者特殊情形的。
法律援助机构先行给予法律援助的，受援人应当在七日内补交规定的申请材料。
日数余量 · 「七日内」
-/
def check_b04da6b8ebff_31 := remaining .day 7
theorem rule_b04da6b8ebff_31 (used : Nat) :
    (∃ r : Int, check_b04da6b8ebff_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b04da6b8ebff_31 .day 6, check_b04da6b8ebff_31 .day 7, check_b04da6b8ebff_31 .day 8, check_b04da6b8ebff_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第三十二条　法律援助机构对于决定给予法律援助的事项，应当按下列时限指派法律援助人员办理：
(一)民事、行政法律援助事项，应当自作出给予法律援助决定之日起七日内指派；
(二)刑事法律援助事项，应当自作出给予法律援助决定之日起三日内指派；
(三)人民法院、人民检察院、公安机关依法通知法律援助的案件，法律援助机构应当自收到通知辩护公函、通知代理公函之日起三日内指派，并函告人民法院、人民检察院、公安机关。
日数余量 · 「自作出给予法律援助决定之日起七日内」
-/
def check_b04da6b8ebff_32 := remaining .day 7
theorem rule_b04da6b8ebff_32 (used : Nat) :
    (∃ r : Int, check_b04da6b8ebff_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b04da6b8ebff_32 .day 6, check_b04da6b8ebff_32 .day 7, check_b04da6b8ebff_32 .day 8, check_b04da6b8ebff_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第三十七条　有下列情形之一的，人民法院、人民检察院、公安机关应当在五日内将相关法律文书副本送达承办法律援助人员，或者书面告知承办法律援助人员：
（一）公安机关撤销案件或者移送审查起诉的；
（二）人民检察院作出提起公诉、不起诉、刑事申诉复查、国家赔偿或者撤销案件决定的；
（三）人民法院终止审理或者作出裁决的；
（四）人民法院、人民检察院、公安机关将案件移送其他机关办理的。
公安机关的起诉意见书,人民检察院的起诉书、不起诉决定书、刑事申诉复查决定书、刑事申诉复查通知书以及国家赔偿相关法律文书,人民法院的判决书、裁定书等法律文书,应当载明作出指派的法律援助机构名称、承办律师姓名及其所属单位等情况。
日数余量 · 「五日内」
-/
def check_b04da6b8ebff_37 := remaining .day 5
theorem rule_b04da6b8ebff_37 (used : Nat) :
    (∃ r : Int, check_b04da6b8ebff_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b04da6b8ebff_37 .day 4, check_b04da6b8ebff_37 .day 5, check_b04da6b8ebff_37 .day 6, check_b04da6b8ebff_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文
第四十六条　违反本条例第三十七条规定，损毁、破坏测绘地理信息基础设施，或者从事危害测绘地理信息基础设施安全和使用效能活动的，由县级以上人民政府测绘地理信息主管部门给予警告，责令改正，可以并处五万元以上十万元以下罚款；情节严重的，可以并处十万元以上二十万元以下罚款；对其直接负责的主管人员和其他直接责任人员，依法给予处分；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6d08c8f9923f_46 := inBand 5000000 10000000
theorem rule_6d08c8f9923f_46 (fen : Nat) :
    check_6d08c8f9923f_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6d08c8f9923f_46 4999999, check_6d08c8f9923f_46 5000000, check_6d08c8f9923f_46 10000000, check_6d08c8f9923f_46 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第二十五条　采用网络、电视、电话、邮购等方式销售商品的，消费者自收到商品之日起七日内要求退货的，无需说明理由，经营者应当予以退货。法律法规另有规定的，从其规定。
消费者对已经验货签收的商品要求退货的，应当保持商品完好无污损。经营者不得以消费者拆封查验商品为由拒绝退货。
经营者自收到退回的商品之日起七日内，应当返还消费者支付的商品价款。退货的运费由消费者承担；双方另有约定的，从其约定。
日数余量 · 「自收到商品之日起七日内」
-/
def check_e9cd50e8c94a_25 := remaining .day 7
theorem rule_e9cd50e8c94a_25 (used : Nat) :
    (∃ r : Int, check_e9cd50e8c94a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e9cd50e8c94a_25 .day 6, check_e9cd50e8c94a_25 .day 7, check_e9cd50e8c94a_25 .day 8, check_e9cd50e8c94a_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第二十八条　经营者应当在国家规定或者经营者承诺的期限内，依法履行修理、重作、更换、退货、退款、补足商品数量、赔偿损失等义务。
国家未规定或者经营者未向消费者承诺履行修理、重作、更换、退货、退款、补足商品数量、赔偿损失等义务期限的，经营者应当自接到消费者向其提出履行义务要求之日起十五日内依法履行义务。
经营者应当自接到消费者协会、行政部门以及其他法定调解组织处理消费争议的通知之日起十五日内作出答复。
经营者对消费者的合法要求，不得有下列故意拖延或者无理拒绝的情形：
自国家规定或者经营者承诺的履行义务期限届满之日起超过十五日，无正当理由拒不履行义务的；
国家未规定或者经营者未承诺履行义务期限的，自接到消费者提出履行义务要求之日起超过十五日，无正当理由拒不履行义务的；
自接到消费者协会、行政部门以及其他法定调解组织处理消费争议的通知之日起超过十五日，不作答复的；
侵害消费者合法权益的事实清楚，证据确凿，不需要鉴定就可以确认为质量问题，却要求进行鉴定解决消费争议的；
（五）其他故意拖延或者无理拒绝的情形。
日数余量 · 「自接到消费者向其提出履行义务要求之日起十五日内」
-/
def check_e9cd50e8c94a_28 := remaining .day 15
theorem rule_e9cd50e8c94a_28 (used : Nat) :
    (∃ r : Int, check_e9cd50e8c94a_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e9cd50e8c94a_28 .day 14, check_e9cd50e8c94a_28 .day 15, check_e9cd50e8c94a_28 .day 16, check_e9cd50e8c94a_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第三十八条　从事餐饮服务的经营者，应当为消费者提供卫生、安全的就餐消费环境，不得有下列行为：
（一）提供收费的或者不符合卫生安全标准的餐具；
（二）销售不符合国家产品质量以及食品安全标准的食品；
（三）拒绝消费者自带酒水或者加收费用；
（四）设置最低消费；
（五）在餐饮价格外收取房间费、空调费、餐位费、消毒餐具费等设施设备的使用费用；
（六）其他损害消费者合法权益的行为。
禁止行为 · 「从事餐饮服务的经营者，应当为消费者提供卫生、安全的就餐消费环境，不得有下列行为：」
-/
def check_e9cd50e8c94a_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e9cd50e8c94a_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e9cd50e8c94a_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e9cd50e8c94a_38, and_assoc]
example : (check_e9cd50e8c94a_38 false false false false false false, check_e9cd50e8c94a_38 false false false false false true, check_e9cd50e8c94a_38 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第四十条　从事开发建设商品房的经营者，应当向消费者书面明示商品房的准确位置、建筑面积、套内面积、公摊面积、建筑和装饰装修标准、质保期限、配套设施、交房日期、单价、总价、产权办理、前期物业管理、售后服务、保修责任、保修范围、保修期限、《住宅质量保证书》《住宅使用说明书》，在其经营场所的醒目位置明示《建设用地规划许可证》《建设工程规划许可证》《商品房销售〈预售〉许可证》《国有土地使用证》《建筑工程施工许可证》等事项，不得有下列行为：
（一）向消费者进行虚假的或者误导性宣传；
（二）将未经验收合格的商品房交付使用；
（三）在合同约定以外加收或者变相收取其他费用；
（四）所售面积与实际面积不符且面积误差比绝对值超百分之三；
（五）将设定抵押或者其他权利受限制的房屋对外出售；
（六）故意拖延或者无理拒绝履行法律、法规规定或者合同约定的义务；
（七）其他损害消费者合法权益的行为。
禁止行为 · 「从事开发建设商品房的经营者，应当向消费者书面明示商品房的准确位置、建筑面积、套内面积、公摊面积、建筑和装饰装修标准、质保期限、配套设施、交房日期、单价、总价、产权办理、前期物业管理、售后服务、保修责任、保修范围、保修期限、《住宅质量保证书》《住宅使用说明书》，在其经营场所的醒目位置明示《建设用地规划许可证》《建设工程规划许可证》《商品房销售〈预售〉许可证》《国有土地使用证》《建筑工程施工许可证》等事项，不得有下列行为：」
-/
def check_e9cd50e8c94a_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e9cd50e8c94a_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e9cd50e8c94a_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e9cd50e8c94a_40, and_assoc]
example : (check_e9cd50e8c94a_40 false false false false false false false, check_e9cd50e8c94a_40 false false false false false false true, check_e9cd50e8c94a_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第五十六条　有关行政部门、消费者协会以及其他消费者组织应当在接到消费者投诉之日起七个工作日内决定是否受理，并及时告知消费者。受理投诉后，应当在六十日内（不包括检测鉴定时间）完成调查和调解工作。对争议情况复杂的投诉，调查调解期限可适当延长，延长的期限不得超过三十日。
消费争议已由其他部门或组织受理调解的，现受理单位应当终止调解。
消费者协会认为经营者有损害消费者合法权益的违法行为的，应当书面报告有关行政部门。有关行政部门应当及时处理，并将处理结果反馈消费者协会。
工作日数余量 · 「七个工作日内」
-/
def check_e9cd50e8c94a_56 := remaining .workday 7
theorem rule_e9cd50e8c94a_56 (used : Nat) :
    (∃ r : Int, check_e9cd50e8c94a_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e9cd50e8c94a_56 .workday 6, check_e9cd50e8c94a_56 .workday 7, check_e9cd50e8c94a_56 .workday 8, check_e9cd50e8c94a_56 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第六十三条　经营者有下列情形之一，除承担相应的民事责任外，其他有关法律、法规对行政处罚机关和处罚种类、幅度已有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由市场监督管理部门责令改正；拒不改正的，可以根据情节单处或者并处警告、五百元以上三万元以下的罚款；情节严重的，责令停业整顿：
违反本条例第十八条规定，未按照规定出具购货凭证、服务单据或者消费明细的；
（二）违反本条例第二十条规定，在标价之外加价出售商品或者提供服务的；
（三）违反本条例第二十二条规定，将包装物的重量作为商品计价依据的；
（四）违反本条例第二十三条规定，未按照规定标明真实名称和标记的；
（五）违反本条例第二十六条第二款规定，发送商业性信息，未经消费者同意增加消费者费用的；
（六）违反本条例第三十八条规定，拒绝自带酒水或者加收费用，设置最低消费，收取房间费、空调费、餐位费、消毒餐具费等不合理费用的；
（七） 违反本条例第四十一条规定，未如实告知消费者相关情况的。
罚款区间 · 「五百元以上三万元以下的罚款」
-/
def check_e9cd50e8c94a_63 := inBand 50000 3000000
theorem rule_e9cd50e8c94a_63 (fen : Nat) :
    check_e9cd50e8c94a_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 2950000 :=
  offset_iff 50000 3000000 fen (by decide)
example : (check_e9cd50e8c94a_63 49999, check_e9cd50e8c94a_63 50000, check_e9cd50e8c94a_63 3000000, check_e9cd50e8c94a_63 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第六十四条　经营者有下列情形之一，除承担相应的民事责任外，其他有关法律、法规对行政处罚机关和处罚种类、幅度已有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由市场监督管理部门责令改正，情节较轻的，可以单处或者并处警告、没收违法所得、处违法所得一倍以上五倍以下的罚款，没有违法所得或者违法所得无法计算的，处五万元以下的罚款；情节较重的，可以单处或者并处没收违法所得、处违法所得五倍以上十倍以下的罚款，没有违法所得或者违法所得无法计算的，处五万元以上五十万元以下的罚款；情节严重的，责令停业整顿：
（一）违反本条例第十七条规定，强迫消费者购买商品或者接受服务的，或者违背消费者的意愿搭售商品、服务或者附加其他不合理的条件的，或者提供可选择性服务未事先征得消费者同意的；
（二）违反本条例第二十一条规定，提供商品或者服务有欺诈行为的；
（三）违反本条例第二十八条规定，对消费者的合法要求故意拖延或者无理拒绝的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_e9cd50e8c94a_64 := inBand 5000000 50000000
theorem rule_e9cd50e8c94a_64 (fen : Nat) :
    check_e9cd50e8c94a_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_e9cd50e8c94a_64 4999999, check_e9cd50e8c94a_64 5000000, check_e9cd50e8c94a_64 50000000, check_e9cd50e8c94a_64 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第二十条　国务院公安部门规定的大型人员密集场所和特殊建设工程的建设单位应当按照国家和省有关规定，将消防设计文件报送公安机关消防机构审核。
除前款规定外的其他需要进行消防设计的建设工程，建设单位应当按照有关规定，自取得施工许可之日起七个工作日内，将消防设计文件报公安机关消防机构备案。公安机关消防机构应当对备案的建设工程消防设计文件进行抽查，经依法抽查不合格的，应当通知建设单位停止施工。
工作日数余量 · 「自取得施工许可之日起七个工作日内」
-/
def check_25a3e998ed82_20 := remaining .workday 7
theorem rule_25a3e998ed82_20 (used : Nat) :
    (∃ r : Int, check_25a3e998ed82_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_25a3e998ed82_20 .workday 6, check_25a3e998ed82_20 .workday 7, check_25a3e998ed82_20 .workday 8, check_25a3e998ed82_20 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第五十九条　建设单位未依法将消防设计文件报公安机关消防机构备案，或者在竣工后未依法报公安机关消防机构备案的，责令限期改正，并处五百元以上五千元以下罚款；逾期不改正的，公安机关消防机构应当在备案期限届满之日起五日内，责令其停止施工、使用，并函告同级住房和城乡建设行政主管部门。
经公安机关消防机构备案抽查合格的建设工程消防设计修改后，未重新向公安机关消防机构备案的，依照前款的规定处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_25a3e998ed82_59 := inBand 50000 500000
theorem rule_25a3e998ed82_59 (fen : Nat) :
    check_25a3e998ed82_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_25a3e998ed82_59 49999, check_25a3e998ed82_59 50000, check_25a3e998ed82_59 500000, check_25a3e998ed82_59 500001) =
    (false, true, true, false) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第六十条　灭火器维修单位未按国家标准、行业标准维修灭火器的，责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_25a3e998ed82_60 := inBand 100000 500000
theorem rule_25a3e998ed82_60 (fen : Nat) :
    check_25a3e998ed82_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_25a3e998ed82_60 99999, check_25a3e998ed82_60 100000, check_25a3e998ed82_60 500000, check_25a3e998ed82_60 500001) =
    (false, true, true, false) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第六十一条　未按照本条例规定参加消防安全培训的，责令其参加培训；拒不参加的，对单位处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_25a3e998ed82_61 := inBand 100000 500000
theorem rule_25a3e998ed82_61 (fen : Nat) :
    check_25a3e998ed82_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_25a3e998ed82_61 99999, check_25a3e998ed82_61 100000, check_25a3e998ed82_61 500000, check_25a3e998ed82_61 500001) =
    (false, true, true, false) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第六十二条　单位有下列行为之一的，责令改正，处一千元以上五千元以下罚款；个人有下列行为之一的，处警告或者三百元以上五百元以下罚款：
（一）在防火卷帘下摆放或者设置影响其功能的障碍物的；
（二）将常闭式防火门处于开启状态的；
（三）改变防火防烟分区的；
（四）违反本条例规定使用明火作业的；
（五）消防安全重点岗位人员脱岗、漏岗或者未履行消防安全职责的；
（六）在室内燃放烟花爆竹的；
（七）在人员集中区域或者河沟、下水道内倾倒液化石油气、汽油等易燃易爆化学气体、液体的；
（八）在可燃商品的储存、销售场所使用电炉、电褥子等电热器具的；
（九）燃放孔明灯的。
任一情形 · 「个人有下列行为之一的，处警告或者三百元以上五百元以下罚款：」
-/
def check_25a3e998ed82_62 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_25a3e998ed82_62 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_25a3e998ed82_62 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_25a3e998ed82_62, and_assoc]
example : (check_25a3e998ed82_62 false false false false false false false false false, check_25a3e998ed82_62 false false false false false false false false true, check_25a3e998ed82_62 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第六十三条　烧荒或者焚烧庄稼秸秆等室外用火时，行为人未落实防火安全看管防护措施的，责令改正，处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_25a3e998ed82_63 := inBand 5000 20000
theorem rule_25a3e998ed82_63 (fen : Nat) :
    check_25a3e998ed82_63 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_25a3e998ed82_63 4999, check_25a3e998ed82_63 5000, check_25a3e998ed82_63 20000, check_25a3e998ed82_63 20001) =
    (false, true, true, false) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第六十五条　单位未履行消防安全职责，导致火灾发生或者损失扩大的，处五千元以上五万元以下罚款。
单位存在火灾隐患经公安机关消防机构、公安派出所通知后，不及时采取措施消除，导致火灾发生或者损失扩大的，依照前款规定从重处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_25a3e998ed82_65 := inBand 500000 5000000
theorem rule_25a3e998ed82_65 (fen : Nat) :
    check_25a3e998ed82_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_25a3e998ed82_65 499999, check_25a3e998ed82_65 500000, check_25a3e998ed82_65 5000000, check_25a3e998ed82_65 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文
第八条　清真食品的生产、经营者应当具备下列条件：
（一）生产、经营清真食品企业的法定代表人或者生产经营活动的负责人中，有具有清真饮食习惯的民族的人员；
（二）生产、经营清真食品的企业有一定比例的具有清真饮食习惯的民族的从业人员；
（三）原材料采购、主要烹饪、仓库保管等关键岗位的从业人员，由具有清真饮食习惯的民族的人员担任；
（四）有清真食品专用的运输车辆、计量器具、生产工具、储藏容器和加工、出售场地；
（五）从事清真食品生产、经营的个体工商户，是具有清真饮食习惯的民族的人员。
全部条件 · 「清真食品的生产、经营者应当具备下列条件：」
-/
def check_218f4dce1bfa_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_218f4dce1bfa_8 (x1 x2 x3 x4 x5 : Bool) :
    check_218f4dce1bfa_8 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_218f4dce1bfa_8, and_assoc]
example : (check_218f4dce1bfa_8 true true true true true, check_218f4dce1bfa_8 true true true true false, check_218f4dce1bfa_8 false true true true true) =
    (true, false, false) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文
第八条　申请养殖证应当具备下列条件：有固定的生产场地，水源充足；生产条件和设施符合渔业养殖技术规程的要求；有与渔业养殖相适应的专业技术人员。渔业行政主管部门应当自受理养殖申请之日起二十日内作出是否提交本级人民政府核发养殖证的意见。县级以上人民政府应当自收到渔业行政主管部门的意见之日起十日内核发养殖证；不予核发养殖证的，应当书面告知申请人。
日数余量 · 「自受理养殖申请之日起二十日内」
-/
def check_cd30c5ab4628_8 := remaining .day 20
theorem rule_cd30c5ab4628_8 (used : Nat) :
    (∃ r : Int, check_cd30c5ab4628_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_cd30c5ab4628_8 .day 19, check_cd30c5ab4628_8 .day 20, check_cd30c5ab4628_8 .day 21, check_cd30c5ab4628_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文
第十三条　申领水产苗种生产许可证，必须具备下列条件：
（一）有固定的生产场地，水源充足，水质符合渔业用水标准；
（二）生产条件和设施符合水产苗种生产技术操作规程的要求；
（三）有与水产苗种生产质量检验相适应的专业技术人员；
（四）繁殖用亲体来源于原种场、良种场，符合质量标准，群体达到一定数量。
县级以上人民政府渔业行政主管部门应当自受理之日起二十日内对申请人提交的材料进行审查，并经现场考核后，核发水产苗种生产许可证；不予核发水产苗种生产许可证的，应当书面告知申请人。
日数余量 · 「自受理之日起二十日内」
-/
def check_cd30c5ab4628_13 := remaining .day 20
theorem rule_cd30c5ab4628_13 (used : Nat) :
    (∃ r : Int, check_cd30c5ab4628_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_cd30c5ab4628_13 .day 19, check_cd30c5ab4628_13 .day 20, check_cd30c5ab4628_13 .day 21, check_cd30c5ab4628_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文
第四十五条　违反本条例第九条规定，使用国有的水域、滩涂从事养殖生产，无正当理由荒芜水域、滩涂一年以上的，由核发养殖证的机关责令限期开发利用；逾期仍未开发利用的，吊销养殖证，可以并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_cd30c5ab4628_45 := inBand 100000 300000
theorem rule_cd30c5ab4628_45 (fen : Nat) :
    check_cd30c5ab4628_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_cd30c5ab4628_45 99999, check_cd30c5ab4628_45 100000, check_cd30c5ab4628_45 300000, check_cd30c5ab4628_45 300001) =
    (false, true, true, false) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文
第四十六条　偷捕、抢夺他人养殖的水产品的，或者破坏他人养殖水体、养殖设施的，没收偷捕工具，处以五百元以上二千元以下罚款；情节严重的处以二千元以上一万元以下罚款；造成他人损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_cd30c5ab4628_46 := inBand 50000 200000
theorem rule_cd30c5ab4628_46 (fen : Nat) :
    check_cd30c5ab4628_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cd30c5ab4628_46 49999, check_cd30c5ab4628_46 50000, check_cd30c5ab4628_46 200000, check_cd30c5ab4628_46 200001) =
    (false, true, true, false) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文
第四十七条　违反本条例第十七条规定，未依法取得捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，并处一千元以上三千元以下罚款；情节严重的，并可以没收渔具和渔船。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_cd30c5ab4628_47 := inBand 100000 300000
theorem rule_cd30c5ab4628_47 (fen : Nat) :
    check_cd30c5ab4628_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_cd30c5ab4628_47 99999, check_cd30c5ab4628_47 100000, check_cd30c5ab4628_47 300000, check_cd30c5ab4628_47 300001) =
    (false, true, true, false) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文
第四十八条　违反本条例第二十三条、第二十四条、第二十五条和第二十七条规定，有下列行为之一的，没收渔获物和违法所得，并按下列规定处以罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船：
（一）违反禁渔区、禁渔期规定进行捕捞的，处以二百元以上一千元以下罚款；
（二）使用炸鱼、电鱼等方法进行捕捞的，处以二千元以上一万元以下罚款；使用毒鱼方法捕捞的，处以五千元以上二万元以下罚款；
（三）使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞的，处以三百元以上一千元以下罚款；
（四）制造、销售禁用渔具的，处以一千元以上五千元以下罚款；
（五）渔获物中幼鱼数量超过规定比例的，处以二百元至一千元罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_cd30c5ab4628_48 := inBand 20000 100000
theorem rule_cd30c5ab4628_48 (fen : Nat) :
    check_cd30c5ab4628_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cd30c5ab4628_48 19999, check_cd30c5ab4628_48 20000, check_cd30c5ab4628_48 100000, check_cd30c5ab4628_48 100001) =
    (false, true, true, false) := by decide

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文
第三十六条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_09d8848d4898_36 := reached 20261101
theorem rule_09d8848d4898_36 (d : Nat) (h : check_09d8848d4898_36 d) (later : Nat) (le : d ≤ later) :
    check_09d8848d4898_36 later := reached_later h le
example : ¬ check_09d8848d4898_36 20261031 ∧ check_09d8848d4898_36 20261101 := by
  unfold check_09d8848d4898_36 reached
  decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第十二条　燃气工程竣工后，建设单位应当依法组织竣工验收。未经验收或者验收不合格的，不得投入使用。
建设单位应当在燃气工程竣工验收合格之日起十五日内，向燃气管理部门以及其他有关部门备案。
日数余量 · 「十五日内」
-/
def check_9211ee88d043_12 := remaining .day 15
theorem rule_9211ee88d043_12 (used : Nat) :
    (∃ r : Int, check_9211ee88d043_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9211ee88d043_12 .day 14, check_9211ee88d043_12 .day 15, check_9211ee88d043_12 .day 16, check_9211ee88d043_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第十三条　设立燃气经营企业应当具备下列条件：
（一）有符合国家标准的燃气气源；
（二）有符合国家标准的经营燃气设备；
（三）有与燃气经营规模相适应的资金；
（四）有符合城市规划要求的经营场所；
（五）有掌握相关技术的管理人员和具备专业资格的从业人员；
（六）有防泄漏、防火、防爆的安全管理措施和制度；
（七）有与供气规模相适应的抢险、抢修队伍及装备；
（八）法律、法规和技术标准规定的其他条件。
全部条件 · 「设立燃气经营企业应当具备下列条件：」
-/
def check_9211ee88d043_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_9211ee88d043_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9211ee88d043_13 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_9211ee88d043_13, and_assoc]
example : (check_9211ee88d043_13 true true true true true true true true, check_9211ee88d043_13 true true true true true true true false, check_9211ee88d043_13 false true true true true true true true) =
    (true, false, false) := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第二十一条　禁止在燃气设施安全保护范围内，从事下列行为：
（一）修建建筑物、构筑物；
（二）堆放物料，倾倒、排放腐蚀性液体；
（三）擅自挖沟渠、挖沙取土、打桩或者顶进作业；
（四）在燃气设施上牵挂电线、绳索；
（五）擅自开启或者关闭燃气管道公共阀门；
（六）从事爆破作业；
（七）擅自移动、覆盖、涂改、拆除或者损坏燃气设施的安全警示标志；
（八）其他危及燃气设施安全的行为。
禁止行为 · 「禁止在燃气设施安全保护范围内，从事下列行为：」
-/
def check_9211ee88d043_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9211ee88d043_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9211ee88d043_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9211ee88d043_21, and_assoc]
example : (check_9211ee88d043_21 false false false false false false false false, check_9211ee88d043_21 false false false false false false false true, check_9211ee88d043_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第三十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府燃气管理部门责令限期改正；逾期拒不改正的，处五百元以上一千元以下的罚款：
（一）在燃气设施上牵挂电线、绳索的；
（二）擅自开启或者关闭燃气管道公共阀门的；
（三）移动、覆盖、涂改、拆除或者损坏燃气设施的安全警示标志的；
（四）未取得岗位证书，从事燃气安装、维修活动的。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_9211ee88d043_32 := inBand 50000 100000
theorem rule_9211ee88d043_32 (fen : Nat) :
    check_9211ee88d043_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9211ee88d043_32 49999, check_9211ee88d043_32 50000, check_9211ee88d043_32 100000, check_9211ee88d043_32 100001) =
    (false, true, true, false) := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第三十四条　违反本条例规定的，有下列行为之一的，由县级以上人民政府燃气管理部门责令改正；拒不改正的，处三千元以上一万元以下的罚款：
（一）燃气经营企业用不合格的液化石油气钢瓶充装液化石油气的；
（二）燃气经营企业用液化石油气钢瓶相互转充液化石油气的；
（三）在燃气设施安全保护范围内，修建建筑物、构筑物的；
（四）在燃气设施安全保护范围内，堆放物料，倾倒、排放腐蚀性液体的；
（五）在燃气设施安全保护范围内，擅自挖沟渠、挖沙取土、打桩或者顶进作业的；
（六）在燃气设施安全保护范围内，从事爆破作业的。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_9211ee88d043_34 := inBand 300000 1000000
theorem rule_9211ee88d043_34 (fen : Nat) :
    check_9211ee88d043_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9211ee88d043_34 299999, check_9211ee88d043_34 300000, check_9211ee88d043_34 1000000, check_9211ee88d043_34 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第三十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府燃气管理部门责令限期改正；逾期拒不改正的，没收违法所得，并处一万元以上五万元以下的罚款：
（一）燃气工程项目未经燃气管理部门审查同意的；
（二）未取得燃气经营许可证擅自经营燃气的；
（三）用液化石油气槽车直接向液化石油气钢瓶充装液化石油气的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9211ee88d043_35 := inBand 1000000 5000000
theorem rule_9211ee88d043_35 (fen : Nat) :
    check_9211ee88d043_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9211ee88d043_35 999999, check_9211ee88d043_35 1000000, check_9211ee88d043_35 5000000, check_9211ee88d043_35 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第二十四条　一个物业管理区域内，已交付业主的专有部分面积占比百分之五十以上的，可以成立业主大会。
建设单位应当在具备成立业主大会条件之日起三十日内向物业所在地的街道办事处、乡镇人民政府报送筹备首次业主大会会议所需的建筑物面积清册、业主名册、规划总平面图、交付使用共用设施设备证明、物业服务用房配置证明等资料。
日数余量 · 「三十日内」
-/
def check_98bb4f2a7df6_24 := remaining .day 30
theorem rule_98bb4f2a7df6_24 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_98bb4f2a7df6_24 .day 29, check_98bb4f2a7df6_24 .day 30, check_98bb4f2a7df6_24 .day 31, check_98bb4f2a7df6_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第二十五条　符合成立业主大会条件的，百分之五以上的业主、专有部分面积占比百分之五以上的业主、居（村）民委员会或者建设单位，可以向物业所在地的街道办事处、乡镇人民政府提出筹备成立业主大会的书面申请。
街道办事处、乡镇人民政府应当在收到书面申请后六十日内，组织成立首次业主大会会议筹备组。
日数余量 · 「六十日内」
-/
def check_98bb4f2a7df6_25 := remaining .day 60
theorem rule_98bb4f2a7df6_25 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_98bb4f2a7df6_25 .day 59, check_98bb4f2a7df6_25 .day 60, check_98bb4f2a7df6_25 .day 61, check_98bb4f2a7df6_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第二十六条　首次业主大会会议筹备组成员由业主代表，街道办事处、乡镇人民政府代表，社区党组织、居（村）民委员会代表和建设单位代表组成。筹备组成员人数应当为单数，其中业主代表人数不低于筹备组总人数的二分之一。业主代表的产生由物业所在地的街道办事处、乡镇人民政府组织业主推荐后确定。筹备组组长由街道办事处、乡镇人民政府指派的代表担任。
筹备组应当自成立之日起七日内，将其成员名单和工作职责，在物业管理区域内显著位置进行不少于七日的公示。业主对筹备组成员有异议的，由街道办事处、乡镇人民政府协调解决。
筹备组正式工作前，街道办事处、乡镇人民政府应当会同县（市、区）人民政府物业主管部门，对筹备组成员进行培训。
日数余量 · 「自成立之日起七日内」
-/
def check_98bb4f2a7df6_26 := remaining .day 7
theorem rule_98bb4f2a7df6_26 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_98bb4f2a7df6_26 .day 6, check_98bb4f2a7df6_26 .day 7, check_98bb4f2a7df6_26 .day 8, check_98bb4f2a7df6_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第二十七条　首次业主大会会议筹备组成员应当符合下列条件：
（一）具有完全民事行为能力；
（二）本人、配偶及其近亲属未在为本物业管理区域提供服务的物业服务人处任职；
（三）无非法收受建设单位、物业服务人或者其他利害关系人提供的利益、报酬或者向其索取利益、报酬的行为；
（四）法律、法规规定的其他条件。
全部条件 · 「首次业主大会会议筹备组成员应当符合下列条件：」
-/
def check_98bb4f2a7df6_27 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_98bb4f2a7df6_27 (x1 x2 x3 x4 : Bool) :
    check_98bb4f2a7df6_27 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_98bb4f2a7df6_27, and_assoc]
example : (check_98bb4f2a7df6_27 true true true true, check_98bb4f2a7df6_27 true true true false, check_98bb4f2a7df6_27 false true true true) =
    (true, false, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第二十九条　筹备组应当自组成之日起九十日内完成筹备工作，组织召开首次业主大会会议。
首次业主大会会议应当表决业主大会议事规则、管理规约，并选举业主委员会。
业主大会自首次业主大会会议审议通过业主大会议事规则、管理规约之日起成立。
首次业主大会会议未能选举产生业主委员会的，筹备组应当自会议结束之日起七日内，持首次业主大会会议记录和会议决定、业主大会议事规则、管理规约，向物业所在地的街道办事处、乡镇人民政府备案，并向业主公开业主大会决定、业主大会议事规则和管理规约。
首次业主大会会议选举产生业主委员会的，按照本条例第四十六条规定备案。
日数余量 · 「自组成之日起九十日内」
-/
def check_98bb4f2a7df6_29 := remaining .day 90
theorem rule_98bb4f2a7df6_29 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_98bb4f2a7df6_29 .day 89, check_98bb4f2a7df6_29 .day 90, check_98bb4f2a7df6_29 .day 91, check_98bb4f2a7df6_29 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第三十六条　业主大会会议分为定期会议和临时会议。业主大会定期会议应当按照业主大会议事规则的规定召开。
有下列情形之一的，业主委员会应当及时组织召集业主大会临时会议：
（一）经专有部分面积占比百分之二十以上的业主且人数占比百分之二十以上的业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
任一情形 · 「有下列情形之一的，业主委员会应当及时组织召集业主大会临时会议：」
-/
def check_98bb4f2a7df6_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_98bb4f2a7df6_36 (x1 x2 x3 : Bool) :
    check_98bb4f2a7df6_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_98bb4f2a7df6_36, and_assoc]
example : (check_98bb4f2a7df6_36 false false false, check_98bb4f2a7df6_36 false false true, check_98bb4f2a7df6_36 true false false) =
    (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第四十二条　业主委员会由五至十一名成员单数组成。业主委员会每届任期不超过五年，可以连选连任。业主委员会成员具有同等表决权。
业主委员会应当自选举产生之日起七日内，召开首次业主委员会会议，推选业主委员会主任和副主任，并在推选完成之日起三日内，在物业管理区域内显著位置对业主委员会主任、副主任和其他成员的名单进行不少于七日的公告。
日数余量 · 「自选举产生之日起七日内」
-/
def check_98bb4f2a7df6_42 := remaining .day 7
theorem rule_98bb4f2a7df6_42 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_98bb4f2a7df6_42 .day 6, check_98bb4f2a7df6_42 .day 7, check_98bb4f2a7df6_42 .day 8, check_98bb4f2a7df6_42 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第四十六条　业主委员会应当自选举产生之日起三十日内，持下列资料向物业所在地的街道办事处、乡镇人民政府备案：
（一）首次业主大会会议记录和会议决定；
（二）业主大会议事规则；
（三）管理规约；
（四）业主委员会首次会议记录和会议决定；
（五）业主委员会成员和候补成员的名单、联系方式、基本情况。
街道办事处、乡镇人民政府对以上资料进行核实，符合要求的，五个工作日内予以备案，并出具业主大会、业主委员会备案证明。
业主委员会可以持备案证明申请业主大会统一社会信用代码证书，向金融机构申请开立账户，并申请刻制业主大会印章和业主委员会印章。
备案内容发生变更的，业主委员会应当自变更之日起三十日内，向原备案机关备案。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_98bb4f2a7df6_46 := remaining .day 30
theorem rule_98bb4f2a7df6_46 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_98bb4f2a7df6_46 .day 29, check_98bb4f2a7df6_46 .day 30, check_98bb4f2a7df6_46 .day 31, check_98bb4f2a7df6_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第四十八条　业主委员会应当按照业主大会议事规则的规定以及业主大会的决定召开会议。经三分之一以上业主委员会成员提议，应当在七日内召开业主委员会会议。
业主委员会会议由主任召集和主持。主任因故不能履行职责的，可以委托副主任召集和主持。
业主委员会主任、副主任无正当理由不召集业主委员会会议的，业主委员会其他成员或者业主可以请求物业所在地的居（村）民委员会、街道办事处、乡镇人民政府责令限期召集；逾期仍未召集的，由居（村）民委员会、街道办事处、乡镇人民政府组织召集，并重新推选业主委员会主任、副主任。
业主委员会会议应当有过半数的成员出席，作出的决定必须经全体成员过半数同意。会议决定应当由出席会议的业主委员会成员签字确认，未出席会议的业主委员会成员签字无效。业主委员会应当自作出决定之日起三日内，将会议决定在物业管理区域内显著位置公告。
业主委员会成员不得委托代理人参加业主委员会会议。
日数余量 · 「七日内」
-/
def check_98bb4f2a7df6_48 := remaining .day 7
theorem rule_98bb4f2a7df6_48 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_98bb4f2a7df6_48 .day 6, check_98bb4f2a7df6_48 .day 7, check_98bb4f2a7df6_48 .day 8, check_98bb4f2a7df6_48 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五十一条　业主委员会成员、候补成员有下列情形之一时，其成员资格自行终止，并由业主委员会向业主公告：
（一）因物业转让、灭失等原因不再是业主的；
（二）丧失民事行为能力的；
（三）以书面形式向业主委员会提出辞职的；
（四）法律、法规以及管理规约规定的其他情形。
任一情形 · 「业主委员会成员、候补成员有下列情形之一时，其成员资格自行终止，并由业主委员会向业主公告：」
-/
def check_98bb4f2a7df6_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_98bb4f2a7df6_51 (x1 x2 x3 x4 : Bool) :
    check_98bb4f2a7df6_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_98bb4f2a7df6_51, and_assoc]
example : (check_98bb4f2a7df6_51 false false false false, check_98bb4f2a7df6_51 false false false true, check_98bb4f2a7df6_51 true false false false) =
    (false, true, true) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五十三条　业主委员会任期届满前三个月，应当召开业主大会会议进行换届选举。
业主委员会在规定时间内不组织换届选举的，在物业所在地的街道办事处、乡镇人民政府的指导和监督下，由居（村）民委员会组织换届选举工作。
业主委员会任期届满后，作出的决定不具有法律效力。
业主委员会应当将其保管的财务凭证、印章、业主名册、会议记录和会议决定等档案资料以及业主共有的其他财物，自新一届业主委员会履职之日起十日内予以移交。不按时移交的，新一届业主委员会可以请求居（村）民委员会、街道办事处、乡镇人民政府督促其移交；仍拒不移交的，新一届业主委员会可以请求公安机关予以协助。
业主委员会成员任期内资格终止的，应当自资格终止之日起三日内，向业主委员会移交其保管的前款规定的资料和财物。
日数余量 · 「自新一届业主委员会履职之日起十日内」
-/
def check_98bb4f2a7df6_53 := remaining .day 10
theorem rule_98bb4f2a7df6_53 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_98bb4f2a7df6_53 .day 9, check_98bb4f2a7df6_53 .day 10, check_98bb4f2a7df6_53 .day 11, check_98bb4f2a7df6_53 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五十七条　物业管理委员会会议由主任或者主任委托的副主任召集和主持。三分之一以上的成员提议召开物业管理委员会会议的，应当组织召开会议。
物业管理委员会会议应当有过半数成员出席。物业管理委员会成员不得委托代理人参加会议。会议作出的决定应当经全体成员过半数同意，并由出席会议的物业管理委员会成员签字确认，未出席会议的物业管理委员会成员签字无效。
物业管理委员会应当自作出决定之日起三日内，将会议决定在物业管理区域内显著位置公告。
日数余量 · 「自作出决定之日起三日内」
-/
def check_98bb4f2a7df6_57 := remaining .day 3
theorem rule_98bb4f2a7df6_57 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_98bb4f2a7df6_57 .day 2, check_98bb4f2a7df6_57 .day 3, check_98bb4f2a7df6_57 .day 4, check_98bb4f2a7df6_57 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五十九条　已成立业主大会并选举产生业主委员会的，或者因客观原因致使物业管理委员会无法存续的，物业所在地的街道办事处、乡镇人民政府应当在三十日内解散物业管理委员会，并在物业管理区域内显著位置公告。
日数余量 · 「三十日内」
-/
def check_98bb4f2a7df6_59 := remaining .day 30
theorem rule_98bb4f2a7df6_59 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_98bb4f2a7df6_59 .day 29, check_98bb4f2a7df6_59 .day 30, check_98bb4f2a7df6_59 .day 31, check_98bb4f2a7df6_59 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第六十条　新建物业出售前，建设单位应当选聘前期物业服务人，签订书面的前期物业服务合同。
前期物业服务合同签订之日起十五日内，建设单位应当将前期物业服务合同报送物业所在地的街道办事处、乡镇人民政府备案。
日数余量 · 「十五日内」
-/
def check_98bb4f2a7df6_60 := remaining .day 15
theorem rule_98bb4f2a7df6_60 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_98bb4f2a7df6_60 .day 14, check_98bb4f2a7df6_60 .day 15, check_98bb4f2a7df6_60 .day 16, check_98bb4f2a7df6_60 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第六十九条　物业服务人应当自物业交接后三十日内，持下列文件向物业所在地的街道办事处、乡镇人民政府备案：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验记录；
（六）交接记录；
（七）其他与承接查验有关的文件。
日数余量 · 「三十日内」
-/
def check_98bb4f2a7df6_69 := remaining .day 30
theorem rule_98bb4f2a7df6_69 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_98bb4f2a7df6_69 .day 29, check_98bb4f2a7df6_69 .day 30, check_98bb4f2a7df6_69 .day 31, check_98bb4f2a7df6_69 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第七十八条　业主大会成立后，应当根据业主大会的决定选择物业管理方式、选聘物业服务人。
业主大会决定采用招投标方式选聘物业服务人的，由业主委员会依法组织招标。
物业服务合同应当采用书面形式，内容一般包括服务事项、服务质量、服务费用的标准和收取办法、专项维修资金的使用、物业服务用房的使用和管理、服务期限、服务交接、违约责任等条款。物业服务人公开作出的有利于业主的服务承诺，为物业服务合同的组成部分。
物业服务人应当自物业服务合同签订之日起十五日内，将物业服务合同报送物业所在地的街道办事处、乡镇人民政府备案。
物业服务合同示范文本由省人民政府物业主管部门会同省市场监督管理部门制定。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_98bb4f2a7df6_78 := remaining .day 15
theorem rule_98bb4f2a7df6_78 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_78 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_98bb4f2a7df6_78 .day 14, check_98bb4f2a7df6_78 .day 15, check_98bb4f2a7df6_78 .day 16, check_98bb4f2a7df6_78 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第八十条　物业服务企业应当指派物业项目负责人。物业项目负责人应当在到岗之日起三日内，到物业项目所在地的居（村）民委员会报到，在居（村）民委员会的指导和监督下参与社区治理工作。
物业项目负责人的履职情况记入物业服务信用档案。
日数余量 · 「三日内」
-/
def check_98bb4f2a7df6_80 := remaining .day 3
theorem rule_98bb4f2a7df6_80 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_98bb4f2a7df6_80 .day 2, check_98bb4f2a7df6_80 .day 3, check_98bb4f2a7df6_80 .day 4, check_98bb4f2a7df6_80 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第八十一条　物业服务人应当在物业管理区域内显著位置向业主公开下列信息并及时更新，并可以通过互联网等方式告知业主：
（一）物业服务企业的营业执照或者其他管理人的基本情况、物业项目负责人的基本情况、联系方式、服务投诉电话；
（二）物业服务事项、负责人员、质量要求、收费项目、收费标准等；
（三）上一年度物业服务合同履行情况；
（四）上一年度专项维修资金使用情况；
（五）上一年度利用业主共有部分发布广告、停车等经营与收益情况；
（六）上一年度公共水电费用以及分摊详细情况；
（七）电梯、消防、水、电、气、暖等设施设备日常维护保养单位的名称和联系方式；
（八）其他应当公开的信息。
物业服务人应当定期将前款第三项至第六项规定的事项，向业主大会、业主委员会报告。
业主对公开内容有异议的，物业服务人应当在七日内予以答复。
日数余量 · 「七日内」
-/
def check_98bb4f2a7df6_81 := remaining .day 7
theorem rule_98bb4f2a7df6_81 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_81 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_98bb4f2a7df6_81 .day 6, check_98bb4f2a7df6_81 .day 7, check_98bb4f2a7df6_81 .day 8, check_98bb4f2a7df6_81 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第九十九条　物业保修期满后，发生以下严重危及人身、房屋安全等紧急情况，需要立即使用专项维修资金的，由业主委员会或者居（村）民委员会提出应急使用方案，也可以由相关业主、物业服务人提出应急使用方案经业主委员会或者居（村）民委员会同意，向物业主管部门书面提出资金使用申请：
（一）屋顶、外墙体防水损坏造成严重渗漏的；
（二）电梯出现故障危及人身安全的；
（三）楼体外立面有脱落危险的；
（四）共用消防设施设备出现故障，不能正常使用的；
（五）公共护（围）栏破损严重，危及人身、财产安全的；
（六）共用排水设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身、财产安全的；
（七）发生其他严重危及人身、房屋安全紧急情况的。
物业主管部门应当自收到应急维修资金使用申请之日起两日内完成审核。维修工程竣工验收后，物业主管部门应当将维修资金使用情况在物业管理区域内显著位置进行不少于七日的公告。
日数余量 · 「自收到应急维修资金使用申请之日起两日内」
-/
def check_98bb4f2a7df6_99 := remaining .day 2
theorem rule_98bb4f2a7df6_99 (used : Nat) :
    (∃ r : Int, check_98bb4f2a7df6_99 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_98bb4f2a7df6_99 .day 1, check_98bb4f2a7df6_99 .day 2, check_98bb4f2a7df6_99 .day 3, check_98bb4f2a7df6_99 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百零四条　违反本条例第十六条规定，建设单位在物业管理区域内未按照规定配置物业服务用房的，由县级以上人民政府物业主管部门责令限期改正，给予警告，没收违法所得，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_98bb4f2a7df6_104 := inBand 10000000 50000000
theorem rule_98bb4f2a7df6_104 (fen : Nat) :
    check_98bb4f2a7df6_104 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_98bb4f2a7df6_104 9999999, check_98bb4f2a7df6_104 10000000, check_98bb4f2a7df6_104 50000000, check_98bb4f2a7df6_104 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百零五条　违反本条例第十七条第三款规定，未经业主大会决定或者业主共同决定，改变物业服务用房用途的，由县级以上人民政府物业主管部门责令限期改正，给予警告，处一万元以上十万元以下的罚款；转让和抵押物业服务用房的，由县级以上人民政府物业主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下的罚款，对个人处一千元以上一万元以下的罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主共同决定使用；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_98bb4f2a7df6_105 := inBand 1000000 10000000
theorem rule_98bb4f2a7df6_105 (fen : Nat) :
    check_98bb4f2a7df6_105 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_98bb4f2a7df6_105 999999, check_98bb4f2a7df6_105 1000000, check_98bb4f2a7df6_105 10000000, check_98bb4f2a7df6_105 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百零六条　违反本条例第十八条第二款规定，未经业主大会决定或者业主共同决定，改变共有部分用途、利用共有部分从事经营活动或者处分共有部分的，由县级以上人民政府物业主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下的罚款，对个人处一千元以上一万元以下的罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主共同决定使用；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_98bb4f2a7df6_106 := inBand 5000000 20000000
theorem rule_98bb4f2a7df6_106 (fen : Nat) :
    check_98bb4f2a7df6_106 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_98bb4f2a7df6_106 4999999, check_98bb4f2a7df6_106 5000000, check_98bb4f2a7df6_106 20000000, check_98bb4f2a7df6_106 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百零八条　违反本条例第二十四条第二款规定，建设单位未按照规定将全部资料报送街道办事处、乡镇人民政府的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_98bb4f2a7df6_108 := inBand 1000000 5000000
theorem rule_98bb4f2a7df6_108 (fen : Nat) :
    check_98bb4f2a7df6_108 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_98bb4f2a7df6_108 999999, check_98bb4f2a7df6_108 1000000, check_98bb4f2a7df6_108 5000000, check_98bb4f2a7df6_108 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百零九条　违反本条例第六十一条第一款规定，建设单位未按照规定将临时管理规约报送备案的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_98bb4f2a7df6_109 := inBand 500000 1000000
theorem rule_98bb4f2a7df6_109 (fen : Nat) :
    check_98bb4f2a7df6_109 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_98bb4f2a7df6_109 499999, check_98bb4f2a7df6_109 500000, check_98bb4f2a7df6_109 1000000, check_98bb4f2a7df6_109 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十一条　违反本条例规定，建设单位、物业服务人未按照规定履行承接查验义务的，按照以下规定给予处罚：
（一）违反本条例第六十六条第二款规定，建设单位要求物业服务人承接未经查验或者不符合交付使用条件的物业，或者物业服务人承接未经查验的物业的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
（二）违反本条例第六十七条第三款规定，建设单位未整改的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
（三）违反本条例第六十八条规定，建设单位不移交有关资料的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
（四）违反本条例第七十条第一款规定，物业服务人未建立物业承接查验档案，并妥善保管的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处五千以上一万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_98bb4f2a7df6_111 := inBand 1000000 3000000
theorem rule_98bb4f2a7df6_111 (fen : Nat) :
    check_98bb4f2a7df6_111 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_98bb4f2a7df6_111 999999, check_98bb4f2a7df6_111 1000000, check_98bb4f2a7df6_111 3000000, check_98bb4f2a7df6_111 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十三条　违反本条例第七十六条第一款第一项至第五项规定，物业服务人提供物业服务未遵守相关规定的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_98bb4f2a7df6_113 := inBand 100000 500000
theorem rule_98bb4f2a7df6_113 (fen : Nat) :
    check_98bb4f2a7df6_113 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_98bb4f2a7df6_113 99999, check_98bb4f2a7df6_113 100000, check_98bb4f2a7df6_113 500000, check_98bb4f2a7df6_113 500001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十四条　违反本条例第七十六条第二款规定，物业服务人采取停止供电、供水、供热、供燃气以及限制业主进出小区、入户的方式催交物业费的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_98bb4f2a7df6_114 := inBand 500000 3000000
theorem rule_98bb4f2a7df6_114 (fen : Nat) :
    check_98bb4f2a7df6_114 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_98bb4f2a7df6_114 499999, check_98bb4f2a7df6_114 500000, check_98bb4f2a7df6_114 3000000, check_98bb4f2a7df6_114 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十五条　违反本条例第八十条第一款规定，物业项目负责人未按照规定报到的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_98bb4f2a7df6_115 := inBand 100000 500000
theorem rule_98bb4f2a7df6_115 (fen : Nat) :
    check_98bb4f2a7df6_115 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_98bb4f2a7df6_115 99999, check_98bb4f2a7df6_115 100000, check_98bb4f2a7df6_115 500000, check_98bb4f2a7df6_115 500001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十六条　违反本条例第八十一条第一款规定，物业服务人未按照规定在物业管理区域内显著位置公开相关信息的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_98bb4f2a7df6_116 := inBand 100000 500000
theorem rule_98bb4f2a7df6_116 (fen : Nat) :
    check_98bb4f2a7df6_116 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_98bb4f2a7df6_116 99999, check_98bb4f2a7df6_116 100000, check_98bb4f2a7df6_116 500000, check_98bb4f2a7df6_116 500001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十七条　违反本条例第八十二条规定，物业服务人未按照规定建立、保存物业服务档案和资料的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_98bb4f2a7df6_117 := inBand 100000 500000
theorem rule_98bb4f2a7df6_117 (fen : Nat) :
    check_98bb4f2a7df6_117 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_98bb4f2a7df6_117 99999, check_98bb4f2a7df6_117 100000, check_98bb4f2a7df6_117 500000, check_98bb4f2a7df6_117 500001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十八条　违反本条例第八十三条规定，物业服务人拒不移交有关资料、财物，或者损坏、隐匿、销毁有关资料、财物，或者拒不退出物业管理区域的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，对拒不移交有关资料、财物的，处一万元以上十万元以下的罚款；对损坏、隐匿、销毁有关资料、财物的，处五万元以上二十万元以下的罚款；对拒不退出物业管理区域的，自规定时间届满次日起，处每日一万元的罚款；给业主造成损失的，依法承担赔偿责任。
物业服务人有违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_98bb4f2a7df6_118 := inBand 1000000 10000000
theorem rule_98bb4f2a7df6_118 (fen : Nat) :
    check_98bb4f2a7df6_118 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_98bb4f2a7df6_118 999999, check_98bb4f2a7df6_118 1000000, check_98bb4f2a7df6_118 10000000, check_98bb4f2a7df6_118 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百一十九条　违反本条例第八十四条规定，物业服务合同终止前，原物业服务人擅自退出物业管理区域，停止物业服务，或者物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人未继续处理物业服务事项的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_98bb4f2a7df6_119 := inBand 3000000 10000000
theorem rule_98bb4f2a7df6_119 (fen : Nat) :
    check_98bb4f2a7df6_119 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_98bb4f2a7df6_119 2999999, check_98bb4f2a7df6_119 3000000, check_98bb4f2a7df6_119 10000000, check_98bb4f2a7df6_119 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百二十条　违反本条例规定，在物业管理区域内有下列行为的，按照以下规定给予处罚：
（一）违反本条例第八十八条第一款第一项规定，擅自变动建筑主体和承重结构的，由县级以上人民政府建设部门责令改正，处五万元以上十万元以下的罚款；
（二）违反本条例第八十八条第一款第二项规定，违法搭建建筑物、构筑物或者私挖地下空间的，由城市管理综合执法部门责令改正，并依法给予处罚；
（三）违反本条例第八十八条第一款第三项规定，占用、堵塞、封闭消防车通道、疏散通道、安全出口，损毁消防设施设备的，由县级以上人民政府消防救援机构责令改正，对单位处五千元以上五万元以下的罚款，对个人处警告或者五百元以下的罚款；
（四）违反本条例第八十八条第一款第四项规定，违反规定制造、储存、使用、处置爆炸性、毒害性、放射性、腐蚀性物质或者传染病病原体等危险物质的，由公安机关依法予以处罚；
（五）违反本条例第八十八条第一款第五项规定，违反规定制造噪声干扰他人正常生活的，由公安机关依法予以处罚；
（六）违反本条例第八十八条第一款第六项规定，侵占、毁坏公共绿地、树木和绿化设施的，由县级以上人民政府城市绿化部门责令改正，处二百元以上二千元以下的罚款；
（七）违反本条例第八十八条第一款第七项规定，饲养动物干扰他人正常生活或者放任动物恐吓他人的，由公安机关依法予以处罚；
（八）违反本条例第八十八条第一款第八项规定，从建筑物中抛掷物品的，由公安机关依法予以处罚；
（九）违反本条例第八十八条第一款第九项规定，违反规定出租房屋的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_98bb4f2a7df6_120 := inBand 5000000 10000000
theorem rule_98bb4f2a7df6_120 (fen : Nat) :
    check_98bb4f2a7df6_120 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_98bb4f2a7df6_120 4999999, check_98bb4f2a7df6_120 5000000, check_98bb4f2a7df6_120 10000000, check_98bb4f2a7df6_120 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第一百二十一条　违反本条例第九十三条第二款规定，建设单位将未出售或者未附赠的车位、车库出租给本物业管理区域外的其他使用人、每次租赁期限超过一年的，由县级人民政府确定的物业主管部门或者街道办事处、乡镇人民政府责令限期改正；逾期不改正的，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_98bb4f2a7df6_121 := inBand 3000000 10000000
theorem rule_98bb4f2a7df6_121 (fen : Nat) :
    check_98bb4f2a7df6_121 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_98bb4f2a7df6_121 2999999, check_98bb4f2a7df6_121 3000000, check_98bb4f2a7df6_121 10000000, check_98bb4f2a7df6_121 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文
第二十五条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_470db5baf8b0_25 := reached 20220901
theorem rule_470db5baf8b0_25 (d : Nat) (h : check_470db5baf8b0_25 d) (later : Nat) (le : d ≤ later) :
    check_470db5baf8b0_25 later := reached_later h le
example : ¬ check_470db5baf8b0_25 20220831 ∧ check_470db5baf8b0_25 20220901 := by
  unfold check_470db5baf8b0_25 reached
  decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文
第五十条　有下列情形之一的，省人民政府生态环境主管部门应当暂停审批该区域新增重点污染物排放总量的建设项目环境影响评价报告书、报告表： 
（一）未完成环境质量改善目标的；
（二）重点污染物排放量超过总量控制指标的；
（三）法律法规规定的其他情形。
任一情形 · 「有下列情形之一的，省人民政府生态环境主管部门应当暂停审批该区域新增重点污染物排放总量的建设项目环境影响评价报告书、报告表：」
-/
def check_e8d0998cc9fc_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e8d0998cc9fc_50 (x1 x2 x3 : Bool) :
    check_e8d0998cc9fc_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e8d0998cc9fc_50, and_assoc]
example : (check_e8d0998cc9fc_50 false false false, check_e8d0998cc9fc_50 false false true, check_e8d0998cc9fc_50 true false false) =
    (false, true, true) := by decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文
第七十六条　违反本条例第三十六条第二款、第三款规定，需要配套建设的环境保护设施未建成、未经验收或者验收不合格，建设项目即投入生产或者使用的，由生态环境主管部门责令限期改正，处二十万元以上一百万元以下的罚款；逾期不改正的，处一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他责任人员，处五万元以上二十万元以下的罚款；造成重大环境污染或者生态破坏的，责令停止生产或者使用，或者报经有批准权的人民政府批准，责令关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_e8d0998cc9fc_76 := inBand 20000000 100000000
theorem rule_e8d0998cc9fc_76 (fen : Nat) :
    check_e8d0998cc9fc_76 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_e8d0998cc9fc_76 19999999, check_e8d0998cc9fc_76 20000000, check_e8d0998cc9fc_76 100000000, check_e8d0998cc9fc_76 100000001) =
    (false, true, true, false) := by decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文
第七十七条　违反本条例第三十九条规定，重点排污单位有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）未按照规定安装、使用污染物排放自动监测设备，或者未按照规定与生态环境主管部门联网，并保障自动监测设备正常运行的；
（二）未按照规定进行人工监测并保存原始监测记录的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_e8d0998cc9fc_77 := inBand 2000000 20000000
theorem rule_e8d0998cc9fc_77 (fen : Nat) :
    check_e8d0998cc9fc_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_e8d0998cc9fc_77 1999999, check_e8d0998cc9fc_77 2000000, check_e8d0998cc9fc_77 20000000, check_e8d0998cc9fc_77 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文
第七十九条　违反本条例第四十二条规定，企业事业单位未依法编制突发生态环境事件应急预案，或者突发生态环境事件发生后，未及时启动突发生态环境事件应急预案的，由生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_e8d0998cc9fc_79 := inBand 2000000 10000000
theorem rule_e8d0998cc9fc_79 (fen : Nat) :
    check_e8d0998cc9fc_79 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e8d0998cc9fc_79 1999999, check_e8d0998cc9fc_79 2000000, check_e8d0998cc9fc_79 10000000, check_e8d0998cc9fc_79 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文
第三十七条　违反本条例规定，有下列情形之一，可能引发传染病流行，对人体健康造成损害的，由县级以上卫生监督机构责令限期改正，处一万元以上三万元以下罚款；情节严重，已造成传染病流行的，处三万元以上五万元以下罚款，涉水产品生产企业由原许可机关依法吊销涉水产品卫生许可:
（一）集中式供水单位、二次供水单位供应的饮用水不符合国家卫生标准和卫生规范的；
（二）涉水产品不符合国家卫生标准和卫生规范的；
（三）饮用水使用单位违反法律、法规以及卫生规范的规定，造成供水管网污染的。
个人违反第三项规定的，处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b95ea75c776f_37 := inBand 1000000 3000000
theorem rule_b95ea75c776f_37 (fen : Nat) :
    check_b95ea75c776f_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b95ea75c776f_37 999999, check_b95ea75c776f_37 1000000, check_b95ea75c776f_37 3000000, check_b95ea75c776f_37 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文
第三十八条　违反本条例规定，有下列情形之一的，由县级以上卫生监督机构责令限期改正，处一万元以上三万元以下罚款:
（一）集中式供水单位未取得卫生许可擅自供水的；
（二）供水设施不符合卫生规范以及建筑给水排水设计规范要求的；
（三）生产、销售、使用的涉水产品无卫生许可的；
（四）集中式供水单位未按照规定进行消毒和水质检测的；
（五）二次供水单位未按照规定对贮水设施进行清洗、消毒并进行水质检测的；
（六）集中式供水单位、二次供水单位的水质检测结果不符合相应标准时，未及时采取有效措施的；
（七）生产饮用水化学处理剂时使用第二十八条第二款规定的禁用原料的；
（八）新建、改建、扩建水处理设备、设施、管网投产前或者水处理设备、设施、管网经过维修后，未经水质检测合格即开始供水的；
（九）农村饮用水安全工程设施建成后，未经水质检测合格即开始供水的；
（十）造成饮用水污染，供水设施的管理责任单位、污染责任单位对卫生监督机构采取的临时控制措施拒不执行的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b95ea75c776f_38 := inBand 1000000 3000000
theorem rule_b95ea75c776f_38 (fen : Nat) :
    check_b95ea75c776f_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b95ea75c776f_38 999999, check_b95ea75c776f_38 1000000, check_b95ea75c776f_38 3000000, check_b95ea75c776f_38 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文
第二十六条　从事下列作业或者活动，应当经县级以上人民政府电力管理部门批准，并采取安全措施后方可进行：
（一）在架空电力线路保护区内进行农田水利基本建设工程及打桩、钻探、开挖等作业；
（二）起重机械、升降机械的任何部位进入架空电力线路保护区施工；
（三）小于导线距穿越物体之间的安全距离，通过架空电力线路保护区；
（四）在电力电缆线路保护区内作业。
电力管理部门应当在十个工作日内，作出是否批准的决定。
工作日数余量 · 「十个工作日内」
-/
def check_d70b7ebaa6e2_26 := remaining .workday 10
theorem rule_d70b7ebaa6e2_26 (used : Nat) :
    (∃ r : Int, check_d70b7ebaa6e2_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d70b7ebaa6e2_26 .workday 9, check_d70b7ebaa6e2_26 .workday 10, check_d70b7ebaa6e2_26 .workday 11, check_d70b7ebaa6e2_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文
第四十六条　县级以上人民政府电力管理部门及其他相关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违法实施行政许可；
（二）对盗窃、危害电力设施行为不依法查处；
（三）对电力企业违反本条例的行为不依法查处；
（四）从电力设施保护监督管理工作中谋取非法利益；
（五）其他玩忽职守、滥用职权、徇私舞弊行为。
任一情形 · 「县级以上人民政府电力管理部门及其他相关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d70b7ebaa6e2_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d70b7ebaa6e2_46 (x1 x2 x3 x4 x5 : Bool) :
    check_d70b7ebaa6e2_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d70b7ebaa6e2_46, and_assoc]
example : (check_d70b7ebaa6e2_46 false false false false false, check_d70b7ebaa6e2_46 false false false false true, check_d70b7ebaa6e2_46 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第十条　申请设立畜禽屠宰厂应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的用水供应条件；
（二）有符合国家规定的设施设备和运载工具；
（三）有依法取得健康证明的屠宰技术人员；
（四）有与屠宰规模相适应、经考核合格的兽医卫生检验人员；
（五）依法取得动物防疫条件合格证明和其他法律法规规定的证明文件。
全部条件 · 「申请设立畜禽屠宰厂应当具备下列条件：」
-/
def check_4345d502c9a6_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_4345d502c9a6_10 (x1 x2 x3 x4 x5 : Bool) :
    check_4345d502c9a6_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_4345d502c9a6_10, and_assoc]
example : (check_4345d502c9a6_10 true true true true true, check_4345d502c9a6_10 true true true true false, check_4345d502c9a6_10 false true true true true) =
    (true, false, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第十五条　畜禽屠宰厂迁址新建、原址重建的，应当重新申请畜禽屠宰证书。
畜禽屠宰厂名称、法定代表人（负责人）或者生产地址名称（实际生产地址未发生变化）改变的，应当在经营主体登记机关办理变更登记手续后十五个工作日内，向原发证机关申请办理变更畜禽屠宰证书。
畜禽屠宰证书依法应当注销的，或者畜禽屠宰厂报告不再从事畜禽屠宰活动的，原发证机关应当办理注销手续，收回畜禽屠宰证书，并向社会公布。
工作日数余量 · 「十五个工作日内」
-/
def check_4345d502c9a6_15 := remaining .workday 15
theorem rule_4345d502c9a6_15 (used : Nat) :
    (∃ r : Int, check_4345d502c9a6_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_4345d502c9a6_15 .workday 14, check_4345d502c9a6_15 .workday 15, check_4345d502c9a6_15 .workday 16, check_4345d502c9a6_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第四十四条　违反本条例第十七条第三款规定，农村小型畜禽屠宰场点超出本地市场范围供应畜禽产品的，由县级以上人民政府畜禽屠宰主管部门责令其限期改正；逾期不改正的，处以五千元以上一万元以下的罚款；情节严重的，由发证机关吊销其小型畜禽屠宰证书。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_4345d502c9a6_44 := inBand 500000 1000000
theorem rule_4345d502c9a6_44 (fen : Nat) :
    check_4345d502c9a6_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4345d502c9a6_44 499999, check_4345d502c9a6_44 500000, check_4345d502c9a6_44 1000000, check_4345d502c9a6_44 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第四十五条　违反本条例规定，畜禽屠宰厂有下列情形之一，由县级以上人民政府畜禽屠宰主管部门责令改正，给予警告；拒不改正的，责令停业整顿，处以五千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处以二万元以上五万元以下的罚款；情节严重的，由发证机关吊销畜禽屠宰证书：
（一）屠宰畜禽未遵守国家规定的操作规程、技术要求和畜禽屠宰质量管理规范以及消毒技术规范的；
（二）未按照规定建立并遵守肉品品质检验管理制度的；
（三）未按照规定建立并遵守畜禽进厂查验登记制度、畜禽产品出厂记录制度的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_4345d502c9a6_45 := inBand 500000 5000000
theorem rule_4345d502c9a6_45 (fen : Nat) :
    check_4345d502c9a6_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4345d502c9a6_45 499999, check_4345d502c9a6_45 500000, check_4345d502c9a6_45 5000000, check_4345d502c9a6_45 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第四十七条　违反本条例第二十六条第一款规定，畜禽屠宰厂出厂销售未经肉品品质检验或者经肉品品质检验不合格的畜禽产品的，由县级以上人民政府畜禽屠宰主管部门责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处以十万元以上十五万元以下的罚款；货值金额一万元以上的，并处以货值金额十五倍以上三十倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处以五万元以上十万元以下的罚款；情节严重的，由发证机关吊销其畜禽屠宰证书。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_4345d502c9a6_47 := inBand 10000000 15000000
theorem rule_4345d502c9a6_47 (fen : Nat) :
    check_4345d502c9a6_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_4345d502c9a6_47 9999999, check_4345d502c9a6_47 10000000, check_4345d502c9a6_47 15000000, check_4345d502c9a6_47 15000001) =
    (false, true, true, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第四十八条　违反本条例第二十六条第二款规定，畜禽屠宰经营者对经检验不合格的畜禽产品未按照国家有关规定处理的，由县级以上人民政府畜禽屠宰主管部门责令改正，给予警告；拒不改正的，责令停业整顿，并处以五千元以上五万元以下罚款，对直接负责的主管人员和其他直接责任人员处以二千元以上二万元以下罚款；情节严重的，责令关闭，由发证机关依法吊销畜禽屠宰证书。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4345d502c9a6_48 := inBand 500000 5000000
theorem rule_4345d502c9a6_48 (fen : Nat) :
    check_4345d502c9a6_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4345d502c9a6_48 499999, check_4345d502c9a6_48 500000, check_4345d502c9a6_48 5000000, check_4345d502c9a6_48 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第五十条　违反本条例第二十九条规定，为未经定点或者许可从事畜禽屠宰活动的单位和个人提供屠宰场所或者畜禽产品存储设施，或者为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所的，由县级以上人民政府畜禽屠宰主管部门责令改正，没收违法所得，并处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4345d502c9a6_50 := inBand 5000000 10000000
theorem rule_4345d502c9a6_50 (fen : Nat) :
    check_4345d502c9a6_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4345d502c9a6_50 4999999, check_4345d502c9a6_50 5000000, check_4345d502c9a6_50 10000000, check_4345d502c9a6_50 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第五十一条　违反本条例第三十一条规定，畜禽屠宰厂运输畜禽产品未使用专用运载工具或者运载方式不符合规定的，由县级以上人民政府畜禽屠宰主管部门责令改正，给予警告；拒不改正的，责令停产停业，并处以一万元以上五万元以下的罚款；情节严重的，由发证机关吊销其畜禽屠宰证书。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4345d502c9a6_51 := inBand 1000000 5000000
theorem rule_4345d502c9a6_51 (fen : Nat) :
    check_4345d502c9a6_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4345d502c9a6_51 999999, check_4345d502c9a6_51 1000000, check_4345d502c9a6_51 5000000, check_4345d502c9a6_51 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第五十六条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_4345d502c9a6_56 := reached 20260501
theorem rule_4345d502c9a6_56 (d : Nat) (h : check_4345d502c9a6_56 d) (later : Nat) (le : d ≤ later) :
    check_4345d502c9a6_56 later := reached_later h le
example : ¬ check_4345d502c9a6_56 20260430 ∧ check_4345d502c9a6_56 20260501 := by
  unfold check_4345d502c9a6_56 reached
  decide

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文
第五十八条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_ac3a896e93af_58 := reached 20240901
theorem rule_ac3a896e93af_58 (d : Nat) (h : check_ac3a896e93af_58 d) (later : Nat) (le : d ≤ later) :
    check_ac3a896e93af_58 later := reached_later h le
example : ¬ check_ac3a896e93af_58 20240831 ∧ check_ac3a896e93af_58 20240901 := by
  unfold check_ac3a896e93af_58 reached
  decide

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文
第十六条　矿产资源储量须按照下列规定申报登记:
（一）探矿权人勘查获得的矿产资源储量，自备案之日起30日内，持勘查许可证、矿产资源储量备案证明向省地质矿产主管部门申报登记。
（二）采矿权申请人开办矿山需占用的矿产资源储量，应当在办理采矿许可证之前，持矿产资源储量备案证明、地质矿产主管部门对矿区范围的批准文件、有关主管部门对矿山建设项目的批准文件向授予其采矿权的地质矿产主管部门申报登记。
（三）建设项目压覆矿产资源储量的，建设单位应当自国务院授权部门批准之日起30日内，持建设项目的批准文件、压覆矿产资源储量的批准文件向省地质矿产主管部门申报登记。
（四）在采矿许可证有效期间停办矿山时，尚有未采尽的矿产资源储量的，采矿权人应当自未采尽的矿产资源储量备案之日起15日内，向授予其采矿权的地质矿产主管部门申报登记。
日数余量 · 「自备案之日起30日内」
-/
def check_958672ca2485_16 := remaining .day 30
theorem rule_958672ca2485_16 (used : Nat) :
    (∃ r : Int, check_958672ca2485_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_958672ca2485_16 .day 29, check_958672ca2485_16 .day 30, check_958672ca2485_16 .day 31, check_958672ca2485_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文
第二十条　矿山闭坑的，采矿权人应当向省地质矿产主管部门提出闭坑地质报告；闭坑地质报告被批准的，采矿权人应当自被批准之日起15日内，到原申报登记矿产资源储量的地质矿产主管部门注销登记的矿产资源储量。
注销范围内残留的矿产资源储量有可能复采的，必须采取以备复采的有效保护措施。
日数余量 · 「自被批准之日起15日内」
-/
def check_958672ca2485_20 := remaining .day 15
theorem rule_958672ca2485_20 (used : Nat) :
    (∃ r : Int, check_958672ca2485_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_958672ca2485_20 .day 14, check_958672ca2485_20 .day 15, check_958672ca2485_20 .day 16, check_958672ca2485_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文
第二十六条　对未按本条例规定申报登记矿产资源储量或擅自更改、注销矿产资源储量的，由县级以上人民政府地质矿产主管部门责令改正，处以5000元以上20000元以下罚款。情节严重的，由原发证的地质矿产主管部门吊销采矿许可证。
罚款区间 · 「5000元以上20000元以下罚款」
-/
def check_958672ca2485_26 := inBand 500000 2000000
theorem rule_958672ca2485_26 (fen : Nat) :
    check_958672ca2485_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_958672ca2485_26 499999, check_958672ca2485_26 500000, check_958672ca2485_26 2000000, check_958672ca2485_26 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第十七条　探矿权人因故撤销勘查项目或已完成勘查工作的，应当向勘查登记管理机关报告，并按国家有关规定报送有关资料，办理注销登记手续。自勘查许可证注销之日起90日内，原探矿权人不得申请已经注销的区块范围内的探矿权。
探矿权人完成勘查工作后必须编制勘查报告，并在勘查报告批准后3个月内到省地质矿产主管部门办理探明储量登记，并按国家有关规定汇交地质勘查报告或其他有价值的勘查资料。
勘查报告和其他有价值的勘查资料按国家有关规定实行有偿使用。
日数余量 · 「自勘查许可证注销之日起90日内」
-/
def check_14d6367da2ce_17 := remaining .day 90
theorem rule_14d6367da2ce_17 (used : Nat) :
    (∃ r : Int, check_14d6367da2ce_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_14d6367da2ce_17 .day 89, check_14d6367da2ce_17 .day 90, check_14d6367da2ce_17 .day 91, check_14d6367da2ce_17 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第二十八条　采矿登记管理机关应在受理采矿权申请之日起40日内作出准予登记或不准予登记的决定，并通知采矿权申请人。准予登记的，采矿权申请人应当在收到通知之日起30日内到采矿登记管理机关办理登记手续。
严禁擅自印制、伪造采矿许可证。
转让采矿权的，应当按国务院有关规定办理转让审批手续。
日数余量 · 「40日内」
-/
def check_14d6367da2ce_28 := remaining .day 40
theorem rule_14d6367da2ce_28 (used : Nat) :
    (∃ r : Int, check_14d6367da2ce_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_14d6367da2ce_28 .day 39, check_14d6367da2ce_28 .day 40, check_14d6367da2ce_28 .day 41, check_14d6367da2ce_28 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文
第三十七条　违反本条例第十五条规定，邮政、快递和物流等经营单位发现客户委托运输、寄递疑似毒品或者非法委托运输、寄递易制毒化学品，未按照规定报告的，由公安机关给予警告，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d544f69c1a05_37 := inBand 1000000 5000000
theorem rule_d544f69c1a05_37 (fen : Nat) :
    check_d544f69c1a05_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d544f69c1a05_37 999999, check_d544f69c1a05_37 1000000, check_d544f69c1a05_37 5000000, check_d544f69c1a05_37 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文
第三十八条　违反本条例第十七条第一款规定，房屋、场地出租人、管理人、物业服务企业违反本条例的规定，发现出租房屋、场地内有涉毒违法犯罪活动未报告的，对个人按照《中华人民共和国治安管理处罚法》的相关规定予以处罚；对单位由公安机关给予警告，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_d544f69c1a05_38 := inBand 50000 200000
theorem rule_d544f69c1a05_38 (fen : Nat) :
    check_d544f69c1a05_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d544f69c1a05_38 49999, check_d544f69c1a05_38 50000, check_d544f69c1a05_38 200000, check_d544f69c1a05_38 200001) =
    (false, true, true, false) := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文
第四十条　违反本条例第十八条第一款规定，单位或者个人制作、发布、传播、转载、链接涉毒违法信息的，由公安机关处五日以下拘留，可以并处一万元以上十万元以下罚款；情节较重的，处五日以上十五日以下拘留，可以并处五万元以上五十万元以下罚款。
违反本条例第十八条第二款规定，互联网服务提供者及网络空间的创建者、管理者发现他人利用互联网、网络空间进行涉毒违法犯罪活动，未向公安机关报告并采取停止传播、保存记录等措施的，由公安机关责令改正，给予警告，没收违法所得；拒不改正或者情节严重的，处十万元以上五十万元以下罚款，并可以责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证或者吊销营业执照，对直接负责的主管人员和其他责任人员处一万元以上十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_d544f69c1a05_40 := inBand 5000000 50000000
theorem rule_d544f69c1a05_40 (fen : Nat) :
    check_d544f69c1a05_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d544f69c1a05_40 4999999, check_d544f69c1a05_40 5000000, check_d544f69c1a05_40 50000000, check_d544f69c1a05_40 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文
第四十二条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_d544f69c1a05_42 := reached 20220901
theorem rule_d544f69c1a05_42 (d : Nat) (h : check_d544f69c1a05_42 d) (later : Nat) (le : d ≤ later) :
    check_d544f69c1a05_42 later := reached_later h le
example : ¬ check_d544f69c1a05_42 20220831 ∧ check_d544f69c1a05_42 20220901 := by
  unfold check_d544f69c1a05_42 reached
  decide

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文
第六十六条　违反本条例规定，国家机关、科学技术项目承担单位及其工作人员有下列情形之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）限制、压制科技创新活动的；
（二）侵害科研单位和科学技术人员知识产权等合法权益的；
（三）滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「违反本条例规定，国家机关、科学技术项目承担单位及其工作人员有下列情形之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_513a1b55672b_66 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_513a1b55672b_66 (x1 x2 x3 : Bool) :
    check_513a1b55672b_66 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_513a1b55672b_66, and_assoc]
example : (check_513a1b55672b_66 false false false, check_513a1b55672b_66 false false true, check_513a1b55672b_66 true false false) =
    (false, true, true) := by decide

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文
第六十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_513a1b55672b_69 := reached 20250101
theorem rule_513a1b55672b_69 (d : Nat) (h : check_513a1b55672b_69 d) (later : Nat) (le : d ≤ later) :
    check_513a1b55672b_69 later := reached_later h le
example : ¬ check_513a1b55672b_69 20241231 ∧ check_513a1b55672b_69 20250101 := by
  unfold check_513a1b55672b_69 reached
  decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文
第八条　从事粮食收购的经营者（以下简称粮食收购者），应当具备与其收购品种、数量相适应的能力。
从事粮食收购的企业（以下简称粮食收购企业）应当在收购前向收购地的县级人民政府粮食和储备主管部门备案企业名称、地址、负责人以及仓储设施等信息。备案内容发生变化的应当在市场监督管理部门变更登记完成之日起五个工作日内变更备案。
大豆的收购不适用本条第二款的规定。
工作日数余量 · 「五个工作日内」
-/
def check_48e77c1b2f4f_8 := remaining .workday 5
theorem rule_48e77c1b2f4f_8 (used : Nat) :
    (∃ r : Int, check_48e77c1b2f4f_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_48e77c1b2f4f_8 .workday 4, check_48e77c1b2f4f_8 .workday 5, check_48e77c1b2f4f_8 .workday 6, check_48e77c1b2f4f_8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文
第五十一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_48e77c1b2f4f_51 := reached 20241001
theorem rule_48e77c1b2f4f_51 (d : Nat) (h : check_48e77c1b2f4f_51 d) (later : Nat) (le : d ≤ later) :
    check_48e77c1b2f4f_51 later := reached_later h le
example : ¬ check_48e77c1b2f4f_51 20240930 ∧ check_48e77c1b2f4f_51 20241001 := by
  unfold check_48e77c1b2f4f_51 reached
  decide

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文
第二十四条　红色资源保护管理禁止下列行为：
（一）刻划、涂污、损坏红色资源；
（二）擅自改建、扩建、迁移、拆除不可移动红色资源；
（三）擅自新建、原址重建纪念设施或者场所；
（四）擅自设置、移动、涂污、损毁保护标识和纪念标识；
（五）歪曲、丑化、亵渎、否定红色资源；
（六）其他违反法律、法规规定的行为。
禁止行为 · 「红色资源保护管理禁止下列行为：」
-/
def check_72d025b3457e_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_72d025b3457e_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_72d025b3457e_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_72d025b3457e_24, and_assoc]
example : (check_72d025b3457e_24 false false false false false false, check_72d025b3457e_24 false false false false false true, check_72d025b3457e_24 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文
第五十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_72d025b3457e_56 := reached 20240101
theorem rule_72d025b3457e_56 (d : Nat) (h : check_72d025b3457e_56 d) (later : Nat) (le : d ≤ later) :
    check_72d025b3457e_56 later := reached_later h le
example : ¬ check_72d025b3457e_56 20231231 ∧ check_72d025b3457e_56 20240101 := by
  unfold check_72d025b3457e_56 reached
  decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文
第三十八条　省、市、州人民政府统计机构可以对所辖行政区域统计机构和组织实施统计调查项目的政府有关部门进行统计工作巡查；县（市、区）人民政府统计机构可以对本级人民政府有关部门和乡镇人民政府、街道办事处进行统计工作巡查。
统计工作巡查主要包括下列内容：
（一）统计法律、法规、规章的执行情况；
（二）国家和省统计制度的执行情况，地方统计调查项目审批与管理的执行情况；
（三）统计数据质量和统计基础工作情况，统计数据公布制度的建立情况；
（四）统计工作的其他情况。
县级以上人民政府统计机构在统计工作巡查中发现问题的，应当要求被巡查单位及时纠正，并在巡查结束后三十日内，向被巡查单位出具巡查情况通报，对其在统计工作中存在的问题提出整改意见。
日数余量 · 「三十日内」
-/
def check_b0296096f321_38 := remaining .day 30
theorem rule_b0296096f321_38 (used : Nat) :
    (∃ r : Int, check_b0296096f321_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b0296096f321_38 .day 29, check_b0296096f321_38 .day 30, check_b0296096f321_38 .day 31, check_b0296096f321_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文
第四十三条　违反本条例第八条第二款、第三十六条规定，作为统计调查对象的国家机关、企业事业单位或者其他组织有下列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以予以通报；其直接负责的主管人员和其他直接责任人员属于国家工作人员的，由任免机关或者监察机关依法给予处分：
（一）拒绝提供统计资料或者经催报后仍未按时提供统计资料的；
（二）提供不真实或者不完整的统计资料的；
（三）拒绝、阻碍统计调查、统计检查的；
（四）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的。
企业事业单位或者其他组织有前款所列行为之一的，可以并处五万元以下罚款；情节严重的，并处五万元以上二十万元以下罚款。
个体工商户有本条第一款所列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以并处一万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b0296096f321_43 := inBand 5000000 20000000
theorem rule_b0296096f321_43 (fen : Nat) :
    check_b0296096f321_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b0296096f321_43 4999999, check_b0296096f321_43 5000000, check_b0296096f321_43 20000000, check_b0296096f321_43 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文
第四十八条　违反本条例第十五条第三款、第二十一条第一款规定，建设单位有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门责令改正，并按照以下规定予以处罚；造成损失的，依法承担赔偿责任：
（一）明示或者暗示其委托的单位违反绿色建筑等级要求进行项目设计、施工、监理的，处二十万元以上五十万元以下罚款；
（二）对不符合绿色建筑标准的建筑出具工程竣工验收报告的，处民用建筑项目合同价款百分之二以上百分之四以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_f4c0d6af6ef0_48 := inBand 20000000 50000000
theorem rule_f4c0d6af6ef0_48 (fen : Nat) :
    check_f4c0d6af6ef0_48 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_f4c0d6af6ef0_48 19999999, check_f4c0d6af6ef0_48 20000000, check_f4c0d6af6ef0_48 50000000, check_f4c0d6af6ef0_48 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文
第四十九条　违反本条例第十六条第一款规定，设计单位未按照绿色建筑等级要求进行设计并提供绿色建筑专篇，或者设计文件中选用的建筑材料、建筑构配件、设施设备不符合绿色建筑标准要求的，由县级以上人民政府住房和城乡建设主管部门责令改正，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_f4c0d6af6ef0_49 := inBand 10000000 30000000
theorem rule_f4c0d6af6ef0_49 (fen : Nat) :
    check_f4c0d6af6ef0_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_f4c0d6af6ef0_49 9999999, check_f4c0d6af6ef0_49 10000000, check_f4c0d6af6ef0_49 30000000, check_f4c0d6af6ef0_49 30000001) =
    (false, true, true, false) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文
第五十一条　违反本条例第十八条第一款规定，施工单位未按照绿色建筑专项施工方案要求进行施工的，由县级以上人民政府住房和城乡建设主管部门责令改正，处民用建筑项目合同价款百分之二以上百分之四以下罚款；造成损失的，依法承担赔偿责任。
施工单位使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、供暖制冷系统、照明设备、非传统水源利用设施、可再生能源利用设施、节水器具等建筑材料、建筑构配件和设施设备的，由县级以上人民政府住房和城乡建设主管部门责令改正，处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_f4c0d6af6ef0_51 := inBand 10000000 20000000
theorem rule_f4c0d6af6ef0_51 (fen : Nat) :
    check_f4c0d6af6ef0_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_f4c0d6af6ef0_51 9999999, check_f4c0d6af6ef0_51 10000000, check_f4c0d6af6ef0_51 20000000, check_f4c0d6af6ef0_51 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文
第五十三条　违反本条例第二十二条规定，房地产开发企业未在售楼现场明示，或者未在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明绿色建筑等级、主要技术措施以及相关设施设备的保修期限、保护要求等内容的，由县级以上人民政府住房和城乡建设主管部门责令改正；逾期未改正的，处三万元以上五万元以下罚款；对以上信息作虚假宣传的，由县级以上人民政府住房和城乡建设主管部门责令改正，处五万元以上二十万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_f4c0d6af6ef0_53 := inBand 3000000 5000000
theorem rule_f4c0d6af6ef0_53 (fen : Nat) :
    check_f4c0d6af6ef0_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_f4c0d6af6ef0_53 2999999, check_f4c0d6af6ef0_53 3000000, check_f4c0d6af6ef0_53 5000000, check_f4c0d6af6ef0_53 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文
第五十六条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_f4c0d6af6ef0_56 := reached 20240901
theorem rule_f4c0d6af6ef0_56 (d : Nat) (h : check_f4c0d6af6ef0_56 d) (later : Nat) (le : d ≤ later) :
    check_f4c0d6af6ef0_56 later := reached_later h le
example : ¬ check_f4c0d6af6ef0_56 20240831 ∧ check_f4c0d6af6ef0_56 20240901 := by
  unfold check_f4c0d6af6ef0_56 reached
  decide

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文
第十条　执法机关依法收缴的罚没收入属于财政收入，必须全部上缴国库。罚没收入的缴库办法，按照下列规定执行：
（一）依照法律规定由当事人自行到罚没款代收机构缴纳的罚款，执法机关应当监督缴纳；执法人员依法当场收缴的罚款，执法机关应当自收到款项之日起二日内缴入罚没款代收机构；人民法院依照生效判决收缴的罚金，应当自收到款项之日起二日内缴入罚没款代收机构；
（二）没收的款项，应当自没收之日起二日内缴入罚没款代收机构；
（三）执法机关处理没收物品的变价款，应当自收到款项之日起二日内缴入罚没款代收机构；财政部门委托拍卖机构拍卖没收物品的变价款，由拍卖机构自收到款项之日起二日内缴入罚没款代收机构；
（四）罚没款代收机构应当及时收取罚没款，并在当日办理上缴国库手续。
日数余量 · 「自没收之日起二日内」
-/
def check_f01f6b2c7517_10 := remaining .day 2
theorem rule_f01f6b2c7517_10 (used : Nat) :
    (∃ r : Int, check_f01f6b2c7517_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_f01f6b2c7517_10 .day 1, check_f01f6b2c7517_10 .day 2, check_f01f6b2c7517_10 .day 3, check_f01f6b2c7517_10 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文
第十一条　执法机关对依法应当退还的罚没财物，已经上缴国库的，由执法机关向同级财政部门提出退库申请，财政部门应当自收到申请之日起二日内进行审核，经审核无误后办理退库手续。执法机关应当自收到退库款之日起二日内将款项运还当事人。罚没款代收机构不得从代收的罚没款中直接冲退。
日数余量 · 「自收到申请之日起二日内」
-/
def check_f01f6b2c7517_11 := remaining .day 2
theorem rule_f01f6b2c7517_11 (used : Nat) :
    (∃ r : Int, check_f01f6b2c7517_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_f01f6b2c7517_11 .day 1, check_f01f6b2c7517_11 .day 2, check_f01f6b2c7517_11 .day 3, check_f01f6b2c7517_11 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文
第二十一条　禁止在耕作中实施下列行为：
（一）使用不符合国家农田灌溉水质标准的废水和污水灌溉的；
（二）使用未经无害化处理或者虽经处理仍不符合国家规定标准的固体废物作肥料的；
（三）施用应当登记而未登记的肥料或者超过规定范围使用农药的；
（四）其他危害耕地质量的行为。
禁止行为 · 「禁止在耕作中实施下列行为：」
-/
def check_aed8d7f8c4bc_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_aed8d7f8c4bc_21 (x1 x2 x3 x4 : Bool) :
    check_aed8d7f8c4bc_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_aed8d7f8c4bc_21, and_assoc]
example : (check_aed8d7f8c4bc_21 false false false false, check_aed8d7f8c4bc_21 false false false true, check_aed8d7f8c4bc_21 true false false false) =
    (false, true, true) := by decide

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文
第三十八条　违反本条例第二十条规定，生产、销售应当登记而未登记的肥料，由县级以上农业农村主管部门责令停止违法行为，没收违法产品，并处以违法所得一倍以上三倍以下罚款；没有违法所得的，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_aed8d7f8c4bc_38 := inBand 300000 1000000
theorem rule_aed8d7f8c4bc_38 (fen : Nat) :
    check_aed8d7f8c4bc_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_aed8d7f8c4bc_38 299999, check_aed8d7f8c4bc_38 300000, check_aed8d7f8c4bc_38 1000000, check_aed8d7f8c4bc_38 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文
第三十九条　违反本条例第三十一条第二款规定，损坏或者擅自变动耕地质量监测点永久性标志的，由县级以上人民政府农业农村主管部门责令及时恢复原状，并处以五百元以上一千元以下罚款；损坏或者擅自变动监测点基础设施的，并处以一千元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_aed8d7f8c4bc_39 := inBand 50000 100000
theorem rule_aed8d7f8c4bc_39 (fen : Nat) :
    check_aed8d7f8c4bc_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_aed8d7f8c4bc_39 49999, check_aed8d7f8c4bc_39 50000, check_aed8d7f8c4bc_39 100000, check_aed8d7f8c4bc_39 100001) =
    (false, true, true, false) := by decide

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文
第三十七条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_0cf2fb8e93ea_37 := reached 20190701
theorem rule_0cf2fb8e93ea_37 (d : Nat) (h : check_0cf2fb8e93ea_37 d) (later : Nat) (le : d ≤ later) :
    check_0cf2fb8e93ea_37 later := reached_later h le
example : ¬ check_0cf2fb8e93ea_37 20190630 ∧ check_0cf2fb8e93ea_37 20190701 := by
  unfold check_0cf2fb8e93ea_37 reached
  decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文
第十三条　生产、经营种牛及其遗传材料不得有下列行为：
（一）未取得种畜禽生产经营许可证或者违反种畜禽生产经营许可证的规定进行生产经营活动；
（二）伪造、变造、转让、租借种畜禽生产经营许可证；
（三）以其他品种冒充所经营品种；
（四）以不符合种用标准肉牛冒充种牛；
（五）销售未经批准进口的遗传材料；
（六）销售时未附具系谱信息材料、检疫证明、质量检测报告；
（七）法律法规规定的其他违法情形。
禁止行为 · 「生产、经营种牛及其遗传材料不得有下列行为：」
-/
def check_e6a6128832ef_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e6a6128832ef_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e6a6128832ef_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e6a6128832ef_13, and_assoc]
example : (check_e6a6128832ef_13 false false false false false false false, check_e6a6128832ef_13 false false false false false false true, check_e6a6128832ef_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文
第二十条　违反本条例规定，未取得种畜禽生产经营许可证或者违反种畜禽生产经营许可证的规定从事生产经营活动，或者伪造、变造、转让、租借种畜禽生产经营许可证的，由县级以上人民政府畜牧兽医主管部门责令停止违法行为，收缴伪造、变造的种畜禽生产经营许可证，没收种牛及其遗传材料和违法所得；违法所得在三万元以上的，并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足三万元的，处三千元以上三万元以下罚款。违反种畜禽生产经营许可证的规定生产经营或者转让、租借种畜禽生产经营许可证，情节严重的，并处吊销种畜禽生产经营许可证。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_e6a6128832ef_20 := inBand 300000 3000000
theorem rule_e6a6128832ef_20 (fen : Nat) :
    check_e6a6128832ef_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_e6a6128832ef_20 299999, check_e6a6128832ef_20 300000, check_e6a6128832ef_20 3000000, check_e6a6128832ef_20 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文
第二十条　违反本条例的规定，有下列行为之一的单位和个人，由自然保护区管理机构责令其改正，并可以根据不同情节处以１００元以上５０００元以下罚款：
（一）未经批准进入自然保护区或者在自然保护区内不服从管理机构管理的；
（二）经批准在自然保护区内从事科学研究、教学实习和标本采集的单位和个人，在活动结束后不向自然保护区管理机构提交成果副本的；
（三）擅自移动或者破坏自然保护区界标的。
任一情形 · 「违反本条例的规定，有下列行为之一的单位和个人，由自然保护区管理机构责令其改正，并可以根据不同情节处以１００元以上５０００元以下罚款：」
-/
def check_28637dc7c46c_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_28637dc7c46c_20 (x1 x2 x3 : Bool) :
    check_28637dc7c46c_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_28637dc7c46c_20, and_assoc]
example : (check_28637dc7c46c_20 false false false, check_28637dc7c46c_20 false false true, check_28637dc7c46c_20 true false false) =
    (false, true, true) := by decide

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文
第二十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护行政主管部门按以下规定处罚：
（一）在自然保护区及外围保护地带擅自进行项目建设的，责令其停止违法行为，限期拆除，恢复原状，并按国家有关规定给予处罚；
（二）自然保护区内及其外围保护地带的建设项目，其环境污染防治设施未建成或未达到国家要求即投入生产或使用的，由审批该建设项目环境影响报告书的环境保护行政主管部门责令其停止生产或使用，可以并处１００００元以上１０００００元以下罚款；
（三）对已建成的生产设施和其他建设项目其污染物排放超过国家和省规定排放标准的，应当限期治理，逾期未完成治理任务的，除按有关规定加收超标准排污费外，可根据情节的轻重处１００００元以上１０００００元以下罚款，或者由作出限期治理决定的人民政府责令其停业、关闭。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护行政主管部门按以下规定处罚：」
-/
def check_28637dc7c46c_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_28637dc7c46c_22 (x1 x2 x3 : Bool) :
    check_28637dc7c46c_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_28637dc7c46c_22, and_assoc]
example : (check_28637dc7c46c_22 false false false, check_28637dc7c46c_22 false false true, check_28637dc7c46c_22 true false false) =
    (false, true, true) := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文
第四十八条　违反本条例第二十一条规定，县级以上疾病预防控制机构和医疗机构有下列情形之一的，由县级以上人民政府卫生主管部门责令限期改正，通报批评；逾期不改正的，处五千元以上二万元以下罚款；对负有责任的主管人员依法给予处分：
（一）未按规定设立艾滋病筛查实验室或者检测点的；
（二）设立的艾滋病筛查实验室或者检测点达不到规定要求的；
（三）艾滋病筛查实验室或者检测点未经确定开展艾滋病检测工作的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_5bf8b144e547_48 := inBand 500000 2000000
theorem rule_5bf8b144e547_48 (fen : Nat) :
    check_5bf8b144e547_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5bf8b144e547_48 499999, check_5bf8b144e547_48 500000, check_5bf8b144e547_48 2000000, check_5bf8b144e547_48 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第二十二条　新建、改建、扩建的建设项目，建设单位应当制定节水措施方案，配套建设节水设施。节水措施方案应当报节约用水主管部门会同相关主管部门审核。
节水设施应当与主体工程同时设计、同时施工、同时投产。
节水设施或者单项节水工程竣工后，建设单位应当在十五个工作日内向当地人民政府节约用水主管部门提出验收申请，经有关节约用水主管部门组织验收合格后，方可投入使用。
工作日数余量 · 「十五个工作日内」
-/
def check_79cf5b887d7a_22 := remaining .workday 15
theorem rule_79cf5b887d7a_22 (used : Nat) :
    (∃ r : Int, check_79cf5b887d7a_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_79cf5b887d7a_22 .workday 14, check_79cf5b887d7a_22 .workday 15, check_79cf5b887d7a_22 .workday 16, check_79cf5b887d7a_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第三十七条　新建洗车、洗浴、水上娱乐和游泳等场所，应当配套建设节水设施，并在节水设施竣工后十五个工作日内，报经有关节约用水主管部门及其节约用水管理机构验收合格后，方可办理用水手续。
现有经营洗车、洗浴、水上娱乐和游泳的用水户，应当按照有关节约用水主管部门及其节约用水管理机构规定期限安装节水设施。
工作日数余量 · 「十五个工作日内」
-/
def check_79cf5b887d7a_37 := remaining .workday 15
theorem rule_79cf5b887d7a_37 (used : Nat) :
    (∃ r : Int, check_79cf5b887d7a_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_79cf5b887d7a_37 .workday 14, check_79cf5b887d7a_37 .workday 15, check_79cf5b887d7a_37 .workday 16, check_79cf5b887d7a_37 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十一条　违反本条例第十四条、第十五条规定，未按规定报送下一年度用水计划申请或者调整用水计划未获批准而擅自增加用水的，责令限期改正，并处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_79cf5b887d7a_51 := inBand 200000 500000
theorem rule_79cf5b887d7a_51 (fen : Nat) :
    check_79cf5b887d7a_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_79cf5b887d7a_51 199999, check_79cf5b887d7a_51 200000, check_79cf5b887d7a_51 500000, check_79cf5b887d7a_51 500001) =
    (false, true, true, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十二条　违反本条例第十六条第一款规定，临时使用市政公共供水未办理手续的，责令停止违法行为，限五个工作日内补办临时用水手续；逾期不补办的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_79cf5b887d7a_52 := inBand 200000 500000
theorem rule_79cf5b887d7a_52 (fen : Nat) :
    check_79cf5b887d7a_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_79cf5b887d7a_52 199999, check_79cf5b887d7a_52 200000, check_79cf5b887d7a_52 500000, check_79cf5b887d7a_52 500001) =
    (false, true, true, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十三条　违反本条例第十七条第一款规定，未安装计量设施的，处五千元以上二万元以下罚款；计量设施不能正常运行的，责令改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_79cf5b887d7a_53 := inBand 500000 2000000
theorem rule_79cf5b887d7a_53 (fen : Nat) :
    check_79cf5b887d7a_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_79cf5b887d7a_53 499999, check_79cf5b887d7a_53 500000, check_79cf5b887d7a_53 2000000, check_79cf5b887d7a_53 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十五条　违反本条例第二十三条第一款规定，生产、销售、生产经营过程中使用国家明令淘汰的用水器具的，责令限期改正，并处三千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_79cf5b887d7a_55 := inBand 300000 2000000
theorem rule_79cf5b887d7a_55 (fen : Nat) :
    check_79cf5b887d7a_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_79cf5b887d7a_55 299999, check_79cf5b887d7a_55 300000, check_79cf5b887d7a_55 2000000, check_79cf5b887d7a_55 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十七条　违反本条例第三十二条规定，未采取节水措施或者未将尾水回收利用的，责令限期改正；逾期不改正的，处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_79cf5b887d7a_57 := inBand 300000 1000000
theorem rule_79cf5b887d7a_57 (fen : Nat) :
    check_79cf5b887d7a_57 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_79cf5b887d7a_57 299999, check_79cf5b887d7a_57 300000, check_79cf5b887d7a_57 1000000, check_79cf5b887d7a_57 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十九条　违反本条例第三十六条规定，供水和用水单位及用水设施产权单位未建立健全供水管网技术档案或者管网跑水、漏水未及时修复的，给予警告，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_79cf5b887d7a_59 := inBand 50000 200000
theorem rule_79cf5b887d7a_59 (fen : Nat) :
    check_79cf5b887d7a_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_79cf5b887d7a_59 49999, check_79cf5b887d7a_59 50000, check_79cf5b887d7a_59 200000, check_79cf5b887d7a_59 200001) =
    (false, true, true, false) := by decide

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文
第五十二条　违反本条例第十六条规定，从事节能咨询、设计、评估、检测、审计、认证等服务的机构违反国家规定提供虚假信息的，由发展改革部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_208942c30fe6_52 := inBand 5000000 10000000
theorem rule_208942c30fe6_52 (fen : Nat) :
    check_208942c30fe6_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_208942c30fe6_52 4999999, check_208942c30fe6_52 5000000, check_208942c30fe6_52 10000000, check_208942c30fe6_52 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文
第五十三条　违反本条例第四十五条规定，重点用能单位未按照规定报送能源利用状况报告或者报告内容不实的，由发展改革部门责令限期改正;逾期不改正的，对重点用能单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_208942c30fe6_53 := inBand 1000000 5000000
theorem rule_208942c30fe6_53 (fen : Nat) :
    check_208942c30fe6_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_208942c30fe6_53 999999, check_208942c30fe6_53 1000000, check_208942c30fe6_53 5000000, check_208942c30fe6_53 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文
第二十三条　禁止在草原上实施下列行为：
（一）开垦草原，种植粮食作物、经济作物、药材、林木等的；
（二）在天然草原上种植一年生牧草和饲料作物的；
（三）在荒漠、半荒漠和严重退化、沙化、盐碱化、石漠化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动的；
（四）非法占用草原，改变草原用途，进行非草原保护和草原畜牧业建设的；
（五）毁坏围栏、草原保护标志、灌溉、防火、防灾等草原建设设施的；
（六）未经批准在草原上取土、采砂、采石的；
（七）在天然草原上剥取草皮、挖取草炭的；
（八）向草原倾倒生活垃圾、工程废料、残土、废渣等废物的；
（九）在草原上排放污水、非草食性牲畜粪便的；
（十）在禁牧草原上放牧牲畜的；
（十一）在草原上使用剧毒、高残留以及可能导致二次中毒的农药的；
（十二）其他破坏草原的行为。
禁止行为 · 「禁止在草原上实施下列行为：」
-/
def check_85509be71e2d_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_85509be71e2d_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_85509be71e2d_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_85509be71e2d_23, and_assoc]
example : (check_85509be71e2d_23 false false false false false false false false false false false false, check_85509be71e2d_23 false false false false false false false false false false false true, check_85509be71e2d_23 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文
第四十一条　县级以上人民政府草原主管部门负责本行政区域内的草原承包合同管理。
草原承包合同签订后，或者发生变更后，发包方应当在三十日内将签订后或者变更后的承包合同向县级人民政府草原主管部门备案。
日数余量 · 「三十日内」
-/
def check_85509be71e2d_41 := remaining .day 30
theorem rule_85509be71e2d_41 (used : Nat) :
    (∃ r : Int, check_85509be71e2d_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_85509be71e2d_41 .day 29, check_85509be71e2d_41 .day 30, check_85509be71e2d_41 .day 31, check_85509be71e2d_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文
第四十二条　草原承包经营权可以按照自愿、有偿的原则依法转让。转让的受让方必须具有从事畜牧业生产的能力，并履行草原保护、建设和按照转让合同约定的用途合理利用草原的义务。
经发包方同意，原承包方可以将全部或者部分草原的承包经营权转让给本集体经济组织的其他家庭或联户，合同期限不得超过原承包合同剩余的期限。
草原承包经营权转让的，发包人应当在三十日内向县级人民政府草原主管部门备案。
日数余量 · 「三十日内」
-/
def check_85509be71e2d_42 := remaining .day 30
theorem rule_85509be71e2d_42 (used : Nat) :
    (∃ r : Int, check_85509be71e2d_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_85509be71e2d_42 .day 29, check_85509be71e2d_42 .day 30, check_85509be71e2d_42 .day 31, check_85509be71e2d_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文
第四十六条　违反本条例规定，有下列行为之一的，由县级以上人民政府草原主管部门或者草原监督管理机构责令停止违法行为，限期恢复草原植被，没收非法财物和违法所得，并按下列规定处罚；给草原所有者或者使用者造成损失的，依法承担赔偿责任。
（一）违反本条例第二十三条第一项、第二项的规定，开垦草原，种植粮食作物、经济作物、药材、林木等，在天然草原上种植一年生牧草和饲料作物的，处以违法所得一倍以上五倍以下的罚款；没有违法所得的，处以每平方米四元的罚款，罚款总额最高不得超过五万元；
（二）违反本条例第二十三条第三项的规定，在荒漠、半荒漠和严重退化、沙化、盐碱化、石漠化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动的，可以并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以并处每千克鲜物质五十元以上一百元以下的罚款，罚款总额最高不得超过五万元；
（三）违反本条例第二十三条第四项的规定，非法占用草原，改变草原用途，进行非草原保护和草原畜牧业建设的，限期拆除在非法使用的草原上新建的建筑物和其他设施，并处以草原被非法使用前三年平均产值六倍以上十二倍以下的罚款；
（四）违反本条例第二十三条第五项的规定，毁坏围栏、草原保护标志、灌溉、防火、防灾等草原建设设施的，责令限期恢复，并处一万元以下的罚款；
（五）违反本条例第二十三条第六项的规定，未经批准在草原上取土、采砂、采石的，可以并处违法所得一倍以上二倍以下的罚款；没有违法所得的，可以并处二万元以下的罚款；
（六）违反本条例第二十三条第七项的规定，在天然草原上剥取草皮、挖取草炭的，处以每平方米五十元的罚款；
（七）违反本条例第二十三条第十项的规定，在禁牧草原上放牧牲畜的，处以每羊单位五十元的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_85509be71e2d_46 := inBand 5000 10000
theorem rule_85509be71e2d_46 (fen : Nat) :
    check_85509be71e2d_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_85509be71e2d_46 4999, check_85509be71e2d_46 5000, check_85509be71e2d_46 10000, check_85509be71e2d_46 10001) =
    (false, true, true, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第三十七条　对有证据证明可能存在安全隐患的药品生产、经营和药品使用单位使用药品等活动，药品监督管理部门根据监督检查情况应当采取告诫、约谈、限期整改以及暂停生产、销售、使用、进口等措施，并及时公布检查处理结果。
药品监督管理部门依法采取暂停生产、销售、使用、进口等措施，当事人对安全隐患进行排查、整改后，提出恢复生产、销售、使用、进口申请的，药品监督管理部门应当在七个工作日内进行检查，安全隐患确已消除的，应当告知当事人恢复生产、销售、使用、进口等活动。
工作日数余量 · 「七个工作日内」
-/
def check_2ec210b2fe84_37 := remaining .workday 7
theorem rule_2ec210b2fe84_37 (used : Nat) :
    (∃ r : Int, check_2ec210b2fe84_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_2ec210b2fe84_37 .workday 6, check_2ec210b2fe84_37 .workday 7, check_2ec210b2fe84_37 .workday 8, check_2ec210b2fe84_37 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第四十六条　违反本条例第十条第二款规定，药品上市许可持有人、药品生产企业生产药品使用的原料药或者中药材、中药饮片未按照规定进行检验的，责令限期改正，给予警告；逾期不改正的，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款，责令停产停业整顿直至吊销药品批准证明文件、药品生产许可证，对法定代表人、主要负责人、直接负责的主管人员和其他责任人员，没收违法行为发生期间自本单位所获收入，并处所获收入百分之十以上百分之五十以下的罚款，十年直至终身禁止从事药品生产经营等活动。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_2ec210b2fe84_46 := inBand 10000000 50000000
theorem rule_2ec210b2fe84_46 (fen : Nat) :
    check_2ec210b2fe84_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2ec210b2fe84_46 9999999, check_2ec210b2fe84_46 10000000, check_2ec210b2fe84_46 50000000, check_2ec210b2fe84_46 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第五十条　违反本条例第十九条第二款规定，药品上市许可持有人、药品生产企业、药品经营企业、医疗机构未在药品说明书规定的冷冻、冷藏条件下运输药品的，责令限期改正，给予警告；逾期不改正的，处五千元以上二万元以下的罚款；有关药品经依法确认属于假劣药品的，按照《中华人民共和国药品管理法》有关规定予以处罚。
违反本条例第十九条第二款规定，药品上市许可持有人、药品生产企业、药品经营企业、医疗机构未在药品说明书规定的冷冻、冷藏条件下储存药品的，责令限期改正，给予警告；逾期不改正的，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款，责令停产停业整顿直至吊销药品生产许可证、药品经营许可证、医疗机构执业许可证；有关药品经依法确认属于假劣药品的，按照《中华人民共和国药品管理法》有关规定予以处罚。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_2ec210b2fe84_50 := inBand 500000 2000000
theorem rule_2ec210b2fe84_50 (fen : Nat) :
    check_2ec210b2fe84_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2ec210b2fe84_50 499999, check_2ec210b2fe84_50 500000, check_2ec210b2fe84_50 2000000, check_2ec210b2fe84_50 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第五十四条　违反本条例第二十七条规定，医疗机构配制制剂未遵守制剂配制质量管理规范的，责令限期改正，给予警告；逾期不改正的，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款，责令停产停业整顿直至吊销医疗机构制剂配制许可证，对法定代表人、主要负责人、直接负责的主管人员和其他责任人员，没收违法行为发生期间自本单位所获收入，并处所获收入百分之十以上百分之五十以下的罚款，十年直至终身禁止从事药品生产经营等活动。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_2ec210b2fe84_54 := inBand 10000000 50000000
theorem rule_2ec210b2fe84_54 (fen : Nat) :
    check_2ec210b2fe84_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2ec210b2fe84_54 9999999, check_2ec210b2fe84_54 10000000, check_2ec210b2fe84_54 50000000, check_2ec210b2fe84_54 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文
第十四条　行政复议机关应当自收到行政复议申请之日起五个工作日内，对符合受理条件的，向申请人发送《受理通知书》；对不符合受理条件的，向申请人发送《不予受理决定书》；对不属于本机关受理的，向申请人发送《行政复议告知书》。
工作日数余量 · 「自收到行政复议申请之日起五个工作日内」
-/
def check_f7e7571aa064_14 := remaining .workday 5
theorem rule_f7e7571aa064_14 (used : Nat) :
    (∃ r : Int, check_f7e7571aa064_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f7e7571aa064_14 .workday 4, check_f7e7571aa064_14 .workday 5, check_f7e7571aa064_14 .workday 6, check_f7e7571aa064_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文
第十五条　法制机构受理行政复议申请后，应当自行政复议申请受理之日起七个工作日内，向被申请人发送《提出答复通知书》和行政复议申请书副本或者行政复议申请笔录复印件，被申请人应当自收到上述材料之日起十个工作日内提出书面答复。
被申请人的书面答复应当载明下列内容:
（一）被申请人的名称、地址、法定代表人姓名、职务等；
（二）被申请人作出具体行政行为的事实、证据及法律依据；
（三）对申请人的行政复议请求、事实、理由的答辩和举证；
（四）答辩结论；
（五）答复的时间，被申请人的印章。
工作日数余量 · 「自行政复议申请受理之日起七个工作日内」
-/
def check_f7e7571aa064_15 := remaining .workday 7
theorem rule_f7e7571aa064_15 (used : Nat) :
    (∃ r : Int, check_f7e7571aa064_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f7e7571aa064_15 .workday 6, check_f7e7571aa064_15 .workday 7, check_f7e7571aa064_15 .workday 8, check_f7e7571aa064_15 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文
第十九条　申请人对行政复议机关不予受理的决定不服，向该行政复议机关的上级行政机关提出申诉的，上级行政机关应当自接到申诉之日起五个工作日内，对行政复议机关不予受理的理由进行审查，并按照下列规定处理:
（一）认为不予受理理由正当的，告知申请人；
（二）认为不予受理理由不正当的，责令行政复议机关受理。
工作日数余量 · 「自接到申诉之日起五个工作日内」
-/
def check_f7e7571aa064_19 := remaining .workday 5
theorem rule_f7e7571aa064_19 (used : Nat) :
    (∃ r : Int, check_f7e7571aa064_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f7e7571aa064_19 .workday 4, check_f7e7571aa064_19 .workday 5, check_f7e7571aa064_19 .workday 6, check_f7e7571aa064_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文
第三十四条　行政复议机关收到审查申请后，有权处理的，应当自收到审查申请之日起三十日内依法予以处理；无权处理的，应当自收到审查申请之日起七个工作日内制发《规范性文件转送函》，转送至有权处理的行政机关处理。
日数余量 · 「自收到审查申请之日起三十日内」
-/
def check_f7e7571aa064_34 := remaining .day 30
theorem rule_f7e7571aa064_34 (used : Nat) :
    (∃ r : Int, check_f7e7571aa064_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f7e7571aa064_34 .day 29, check_f7e7571aa064_34 .day 30, check_f7e7571aa064_34 .day 31, check_f7e7571aa064_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文
第三十六条　本省行政区域内有权处理的行政机关应当在三十日内将处理结论书面告知行政复议机关。
日数余量 · 「三十日内」
-/
def check_f7e7571aa064_36 := remaining .day 30
theorem rule_f7e7571aa064_36 (used : Nat) :
    (∃ r : Int, check_f7e7571aa064_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f7e7571aa064_36 .day 29, check_f7e7571aa064_36 .day 30, check_f7e7571aa064_36 .day 31, check_f7e7571aa064_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文
第四十三条　接受处理建议的行政机关应当依照有关法律、法规以及本条例的规定，自收到《处理建议书》之日起六十日内对违法行为人作出追究行政责任的处理决定，并将处理情况告知提出处理建议的法制机构。
日数余量 · 「自收到《处理建议书》之日起六十日内」
-/
def check_f7e7571aa064_43 := remaining .day 60
theorem rule_f7e7571aa064_43 (used : Nat) :
    (∃ r : Int, check_f7e7571aa064_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f7e7571aa064_43 .day 59, check_f7e7571aa064_43 .day 60, check_f7e7571aa064_43 .day 61, check_f7e7571aa064_43 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文
第三十条　行政执法部门和行政执法人员对《行政执法监督意见书》有异议的，可以自收到《行政执法监督意见书》之日起十五个工作日内，向作出该处理的行政执法监督机关申请复查，行政执法监督机关应当自收到申请之日起十五个工作日内予以复查并答复。
行政执法部门和行政执法人员也可以向上一级行政执法监督机关申请复查。
工作日数余量 · 「自收到《行政执法监督意见书》之日起十五个工作日内」
-/
def check_bf93147cfd79_30 := remaining .workday 15
theorem rule_bf93147cfd79_30 (used : Nat) :
    (∃ r : Int, check_bf93147cfd79_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_bf93147cfd79_30 .workday 14, check_bf93147cfd79_30 .workday 15, check_bf93147cfd79_30 .workday 16, check_bf93147cfd79_30 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文
第七条　有下列行为之一的，应当确认为见义勇为行为：
（一）同正在危害国家安全、公共安全或者扰乱公共秩序的违法犯罪行为做斗争的；
（二）同正在侵害国家、集体财产或者他人生命财产安全的违法犯罪行为做斗争的；
（三）遇有重大灾害事故奋力排险抢救（救灾、救人），保护国家、集体财产或者他人生命财产安全的；
（四）依法应当确认为见义勇为行为的其他行为。
任一情形 · 「有下列行为之一的，应当确认为见义勇为行为：」
-/
def check_3fee857051a3_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3fee857051a3_7 (x1 x2 x3 x4 : Bool) :
    check_3fee857051a3_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3fee857051a3_7, and_assoc]
example : (check_3fee857051a3_7 false false false false, check_3fee857051a3_7 false false false true, check_3fee857051a3_7 true false false false) =
    (false, true, true) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第十五条　法定计量检定机构（含授权机构）应当在20个工作日内完成计量检定工作（需要修理的时间除外）。逾期未完成检定的，受检方可依法要求检定方赔偿由此造成的经济损失。
工作日数余量 · 「20个工作日内」
-/
def check_b7724ec948d2_15 := remaining .workday 20
theorem rule_b7724ec948d2_15 (used : Nat) :
    (∃ r : Int, check_b7724ec948d2_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_b7724ec948d2_15 .workday 19, check_b7724ec948d2_15 .workday 20, check_b7724ec948d2_15 .workday 21, check_b7724ec948d2_15 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第二十八条　违反本条例第十四条规定，出具的检测结果无效，给当事人造成损失的，责令赔偿。情节轻微的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款，并可吊销相应的资质证书。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b7724ec948d2_28 := inBand 100000 500000
theorem rule_b7724ec948d2_28 (fen : Nat) :
    check_b7724ec948d2_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b7724ec948d2_28 99999, check_b7724ec948d2_28 100000, check_b7724ec948d2_28 500000, check_b7724ec948d2_28 500001) =
    (false, true, true, false) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第三十六条　违反本条例规定，电磁辐射项目防护设施未建成或者未经验收合格，主体工程即投入生产、使用的或者擅自闲置、拆除辐射项目防护设施的，由审批环境影响评价文件的环境保护行政主管部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_480a04fad682_36 := inBand 1000000 5000000
theorem rule_480a04fad682_36 (fen : Nat) :
    check_480a04fad682_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_480a04fad682_36 999999, check_480a04fad682_36 1000000, check_480a04fad682_36 5000000, check_480a04fad682_36 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第三十七条　电磁辐射项目未编制环评文件，或者环境影响评价文件未经环境保护行政主管部门批准，擅自开工建设的，由审批环境影响评价文件的环境保护行政主管部门责令停止违法行为，限期补办手续或者恢复原状，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_480a04fad682_37 := inBand 1000000 10000000
theorem rule_480a04fad682_37 (fen : Nat) :
    check_480a04fad682_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_480a04fad682_37 999999, check_480a04fad682_37 1000000, check_480a04fad682_37 10000000, check_480a04fad682_37 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第三十九条　违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护行政主管部门或者其他有关部门依据职权责令限期改正；逾期不改正的，责令停产停业，并处二万元以上十万元以下罚款：
（一）不按照规定设置放射性标识、标志、中文警示说明的；
（二）不按照规定建立健全安全保卫制度和制定事故应急处理工作预案的；
（三）不按照规定报告放射源丢失、被盗或者放射性污染事故的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_480a04fad682_39 := inBand 2000000 10000000
theorem rule_480a04fad682_39 (fen : Nat) :
    check_480a04fad682_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_480a04fad682_39 1999999, check_480a04fad682_39 2000000, check_480a04fad682_39 10000000, check_480a04fad682_39 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第四十条　违反本条例规定，对产生的放射性固体废物不按国家规定进行处置的，由审批该单位环境影响评价文件的环境保护行政主管部门责令停止违法行为，限期改正；逾期不改正的，指定有处理能力的单位代为处置，所需费用由产生放射性废物的单位承担，可以并处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_480a04fad682_40 := inBand 5000000 20000000
theorem rule_480a04fad682_40 (fen : Nat) :
    check_480a04fad682_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_480a04fad682_40 4999999, check_480a04fad682_40 5000000, check_480a04fad682_40 20000000, check_480a04fad682_40 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第四十一条　违反本条例规定，放射性项目防护设施未建成或者未经验收合格，主体工程即投入生产、使用的或者擅自闲置、拆除放射性项目防护设施的，由审批环境影响评价文件的环境保护行政主管部门责令改正，并处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_480a04fad682_41 := inBand 5000000 20000000
theorem rule_480a04fad682_41 (fen : Nat) :
    check_480a04fad682_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_480a04fad682_41 4999999, check_480a04fad682_41 5000000, check_480a04fad682_41 20000000, check_480a04fad682_41 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，限期改正，并处十万元以上二十万元以下罚款：
（一）向环境排放不得排放的放射性废气、废液的；
（二）不按照规定的方式排放放射性废液，利用渗井、渗坑、天然裂隙、溶洞或者国家禁止的其他方式排放放射性废液的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，限期改正，并处十万元以上二十万元以下罚款：」
-/
def check_480a04fad682_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_480a04fad682_42 (x1 x2 : Bool) :
    check_480a04fad682_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_480a04fad682_42]
example : (check_480a04fad682_42 false false, check_480a04fad682_42 false true, check_480a04fad682_42 true false) =
    (false, true, true) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第四十三条　造成放射性环境污染事故的，由县级以上人民政府环境保护行政主管部门或者其他依照法律规定行使环境监督管理权的部门，根据所造成的危害，按有关法律规定予以处罚；对造成电磁辐射污染事故的，由省人民政府环境保护行政主管部门处一万元以上三万元以下罚款。对负直接责任的有关主管人员和直接责任人员，由其所在单位或者上级行政主管部门给予纪律处分；构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_480a04fad682_43 := inBand 1000000 3000000
theorem rule_480a04fad682_43 (fen : Nat) :
    check_480a04fad682_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_480a04fad682_43 999999, check_480a04fad682_43 1000000, check_480a04fad682_43 3000000, check_480a04fad682_43 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第四十五条　本条例自2004年9月1日起施行。
施行日 · 「本条例自2004年9月1日起施行。」
-/
def check_480a04fad682_45 := reached 20040901
theorem rule_480a04fad682_45 (d : Nat) (h : check_480a04fad682_45 d) (later : Nat) (le : d ≤ later) :
    check_480a04fad682_45 later := reached_later h le
example : ¬ check_480a04fad682_45 20040831 ∧ check_480a04fad682_45 20040901 := by
  unfold check_480a04fad682_45 reached
  decide

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文
第三十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_002ece5ef011_38 := reached 20260101
theorem rule_002ece5ef011_38 (d : Nat) (h : check_002ece5ef011_38 d) (later : Nat) (le : d ≤ later) :
    check_002ece5ef011_38 later := reached_later h le
example : ¬ check_002ece5ef011_38 20251231 ∧ check_002ece5ef011_38 20260101 := by
  unfold check_002ece5ef011_38 reached
  decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十条　违反本条例第三十二条第一款、第二款规定，企业事业单位和其他生产经营者未依法取得排污许可证排放水污染物，超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的，由县级以上人民政府生态环境主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第三十二条第三款规定，企业事业单位和其他生产经营者未按照国家有关规定设置排污口的，由县级以上人民政府生态环境主管部门责令限期拆除，并处二万元以上十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，并处十万元以上五十万元以下罚款；情节严重的，可以责令停产整治。
违反本条例第三十二条第四款规定，在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，并处十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，并处五十万元以上一百万元以下罚款，并可以责令停产整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_219ff7648ca9_80 := inBand 2000000 10000000
theorem rule_219ff7648ca9_80 (fen : Nat) :
    check_219ff7648ca9_80 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_219ff7648ca9_80 1999999, check_219ff7648ca9_80 2000000, check_219ff7648ca9_80 10000000, check_219ff7648ca9_80 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十二条　违反本条例第三十五条第二款规定，流域内工业集聚区污水集中处理设施运营单位擅自停运污水处理设施的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十五条第三款规定，工业集聚区内向污水集中处理设施排放工业废水的企业未按照国家有关规定进行预处理的，由县级以上人民政府生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_219ff7648ca9_82 := inBand 10000000 50000000
theorem rule_219ff7648ca9_82 (fen : Nat) :
    check_219ff7648ca9_82 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_219ff7648ca9_82 9999999, check_219ff7648ca9_82 10000000, check_219ff7648ca9_82 50000000, check_219ff7648ca9_82 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十三条　违反本条例第三十六条规定，企业事业单位和其他生产经营者未按照国家有关规定和监测规范，对所排放的水污染物自行监测或者未保存原始监测记录；重点排污单位未按照规定安装水污染物排放自动监测设备，未按照规定与生态环境主管部门的监控设备联网，或者未保证监测设备正常运行的，由县级以上人民政府生态环境主管部门责令限期改正，并处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_219ff7648ca9_83 := inBand 2000000 20000000
theorem rule_219ff7648ca9_83 (fen : Nat) :
    check_219ff7648ca9_83 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_219ff7648ca9_83 1999999, check_219ff7648ca9_83 2000000, check_219ff7648ca9_83 20000000, check_219ff7648ca9_83 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十五条　违反本条例第四十二条规定，企业事业单位和其他生产经营者不按照规定制定水污染事故的应急方案，或者水污染事故发生后，未及时启动水污染事故的应急方案，采取有关应急措施的，由县级以上人民政府生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_219ff7648ca9_85 := inBand 2000000 10000000
theorem rule_219ff7648ca9_85 (fen : Nat) :
    check_219ff7648ca9_85 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_219ff7648ca9_85 1999999, check_219ff7648ca9_85 2000000, check_219ff7648ca9_85 10000000, check_219ff7648ca9_85 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十六条　违反本条例第四十六条规定，规模化畜禽养殖场（小区）未建设畜禽养殖废弃物配套处理设施，未保证正常运行，未实现废弃物资源化利用或者达标排放的，由县级以上人民政府生态环境主管部门责令限期治理；逾期未完成治理的，由县级以上人民政府责令关闭，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_219ff7648ca9_86 := inBand 5000000 10000000
theorem rule_219ff7648ca9_86 (fen : Nat) :
    check_219ff7648ca9_86 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_219ff7648ca9_86 4999999, check_219ff7648ca9_86 5000000, check_219ff7648ca9_86 10000000, check_219ff7648ca9_86 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十七条　违反本条例第四十九条第一款规定，城镇污水集中处理设施的运营单位或者污泥处理处置单位，处理处置后的污泥不符合国家标准的，由城镇排水主管部门责令限期采取治理措施，给予警告；造成严重后果的，处十万元以上二十万元以下罚款；逾期不采取治理措施的，城镇排水主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本条例第四十九条第二款规定，擅自倾倒、堆放、丢弃、遗撒污泥的，由城镇排水主管部门责令停止违法行为，限期采取治理措施，给予警告；造成严重后果的，对单位处十万元以上五十万元以下罚款，对个人处二万元以上十万元以下罚款；逾期不采取治理措施的，城镇排水主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_219ff7648ca9_87 := inBand 10000000 20000000
theorem rule_219ff7648ca9_87 (fen : Nat) :
    check_219ff7648ca9_87 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_219ff7648ca9_87 9999999, check_219ff7648ca9_87 10000000, check_219ff7648ca9_87 20000000, check_219ff7648ca9_87 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十八条　违反本条例第五十三条规定，以填埋方式进行垃圾处理，未采取防渗漏措施的，由县级以上人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，并处二万元以上二十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_219ff7648ca9_88 := inBand 2000000 20000000
theorem rule_219ff7648ca9_88 (fen : Nat) :
    check_219ff7648ca9_88 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_219ff7648ca9_88 1999999, check_219ff7648ca9_88 2000000, check_219ff7648ca9_88 20000000, check_219ff7648ca9_88 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
