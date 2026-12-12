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

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文
第三十一条　违反本规定第十九条第一款规定，权属单位未按照规定封井或者回填的，由市水务局执法总队、区水务行政管理部门责令限期改正，处十万元以上五十万元以下的罚款；不具备封井或者回填能力的，由水务行政管理部门或者其委托的没有利害关系的第三人依法封井或者回填，所需费用由权属单位承担。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_fd9a52212196_31 := inBand 10000000 50000000
theorem rule_fd9a52212196_31 (fen : Nat) :
    check_fd9a52212196_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_fd9a52212196_31 9999999, check_fd9a52212196_31 10000000, check_fd9a52212196_31 50000000, check_fd9a52212196_31 50000001) =
    (false, true, true, false) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文
第三十二条　建设单位填堵河道不符合本规定第二十二条第二款要求的，由市水务局执法总队、区水务行政管理部门责令限期改正或者采取其他补救措施，可以处一万元以上五万元以下的罚款；逾期不改正或者不采取其他补救措施的，由水务行政管理部门或者其委托的没有利害关系的第三人依法代为改正或者采取其他补救措施，所需费用由建设单位承担。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_fd9a52212196_32 := inBand 1000000 5000000
theorem rule_fd9a52212196_32 (fen : Nat) :
    check_fd9a52212196_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fd9a52212196_32 999999, check_fd9a52212196_32 1000000, check_fd9a52212196_32 5000000, check_fd9a52212196_32 5000001) =
    (false, true, true, false) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文
第四十二条　违反本条例第十八条、第十九条规定，由市水务执法总队或者区河道行政主管部门责令其停止施工，限期改正或者采取其他补救措施，并可处以一千元以上五万元以下的罚款。
罚款区间 · 「一千元以上五万元以下的罚款」
-/
def check_b15b03ef2e8b_42 := inBand 100000 5000000
theorem rule_b15b03ef2e8b_42 (fen : Nat) :
    check_b15b03ef2e8b_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_b15b03ef2e8b_42 99999, check_b15b03ef2e8b_42 100000, check_b15b03ef2e8b_42 5000000, check_b15b03ef2e8b_42 5000001) =
    (false, true, true, false) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文
第四十四条　违反本条例第三十四条规定，由市水务执法总队、区河道行政主管部门或者乡（镇）水利机构责令其停止违法行为，限期改正，并可处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b15b03ef2e8b_44 := inBand 1000000 5000000
theorem rule_b15b03ef2e8b_44 (fen : Nat) :
    check_b15b03ef2e8b_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b15b03ef2e8b_44 999999, check_b15b03ef2e8b_44 1000000, check_b15b03ef2e8b_44 5000000, check_b15b03ef2e8b_44 5000001) =
    (false, true, true, false) := by decide

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文
第十二条　取得涉及测绘的《工程勘察证书》的单位，可以在核定范围内从事测绘活动。
《工程勘察证书》的发证机关应当在发出涉及测绘的《工程勘察证书》后三十日内，向市测绘管理部门备案。
日数余量 · 「三十日内」
-/
def check_8babb139263a_12 := remaining .day 30
theorem rule_8babb139263a_12 (used : Nat) :
    (∃ r : Int, check_8babb139263a_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8babb139263a_12 .day 29, check_8babb139263a_12 .day 30, check_8babb139263a_12 .day 31, check_8babb139263a_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文
第十四条　申请测绘资格应当具备下列条件：
（一）有规定数量的专业技术人员、技术工人和质量检验人员；
（二）有相应的仪器设备和设施，主要仪器设备有计量检定合格证书；
（三）有固定的工作场所；
（四）有技术、质量与资料管理制度。
全部条件 · 「申请测绘资格应当具备下列条件：」
-/
def check_8babb139263a_14 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_8babb139263a_14 (x1 x2 x3 x4 : Bool) :
    check_8babb139263a_14 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_8babb139263a_14, and_assoc]
example : (check_8babb139263a_14 true true true true, check_8babb139263a_14 true true true false, check_8babb139263a_14 false true true true) =
    (true, false, false) := by decide

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文
第三十二条　建造永久性测量标志的单位，施工前应当按照有关规定向市测绘管理部门提出申请。
市测绘管理部门应当在收到建造永久性测量标志的申请后三十日内作出审批决定。
任何单位和个人不得阻止测绘单位依法使用测量标志用地和在建筑物上建造测量标志。
日数余量 · 「三十日内」
-/
def check_8babb139263a_32 := remaining .day 30
theorem rule_8babb139263a_32 (used : Nat) :
    (∃ r : Int, check_8babb139263a_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8babb139263a_32 .day 29, check_8babb139263a_32 .day 30, check_8babb139263a_32 .day 31, check_8babb139263a_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第三十九条　经营者采用网络、电视、电话、邮购、上门推销等方式销售商品，消费者有权自收到商品之日起七日内退货，且无需说明理由，但下列商品除外：
（一）消费者定作的；
（二）鲜活易腐的；
（三）在线下载或者消费者拆封的音像制品、计算机软件等数字化商品；
（四）交付的报纸、期刊。
除前款所列以外其他根据商品性质不宜退货的商品，经营者应当通过设置提示程序、采取技术手段等措施，以显著方式告知消费者，供消费者在购买结算前进行确认。
消费者退货的，应当保持商品完好，有奖品、赠品的，消费者应当同时返还获得的奖品、赠品或者等值价款。经营者应当自收到退回商品之日起七日内返还消费者支付的商品价款。退回商品的运费由消费者承担；经营者和消费者另有约定的，按照约定。
消费者为检查、试用商品而拆封且商品本身不污不损的，属于前款规定的商品完好。国家另有规定的，从其规定。
鼓励实体店经营者根据经营商品性质，作出线下购物无理由退货服务承诺。
日数余量 · 「自收到商品之日起七日内」
-/
def check_f4f5dee5a30b_39 := remaining .day 7
theorem rule_f4f5dee5a30b_39 (used : Nat) :
    (∃ r : Int, check_f4f5dee5a30b_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f4f5dee5a30b_39 .day 6, check_f4f5dee5a30b_39 .day 7, check_f4f5dee5a30b_39 .day 8, check_f4f5dee5a30b_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第六十一条　消保委应当及时受理消费者的投诉。消保委受理投诉后，应当及时开展调解，经营者应当予以配合。调解应当在受理消费者投诉之日起六十日内完成，但双方同意继续调解的，可以延长调解期限。不属于受理范围的，应当及时向消费者作出说明。
经消保委调解达成协议的，根据消费争议双方的要求，消保委可以制作调解协议书；调解不成的，消保委应当告知当事人其他解决途径。
消保委在处理消费投诉过程中，发现该消费争议已由其他组织受理或者调解的，可以终止处理。
消保委在处理消费投诉过程中，发现经营者存在损害消费者合法权益的违法行为的，可以书面告知有关行政管理部门。有关行政管理部门应当及时处理，并将处理结果书面告知消保委。
日数余量 · 「六十日内」
-/
def check_f4f5dee5a30b_61 := remaining .day 60
theorem rule_f4f5dee5a30b_61 (used : Nat) :
    (∃ r : Int, check_f4f5dee5a30b_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f4f5dee5a30b_61 .day 59, check_f4f5dee5a30b_61 .day 60, check_f4f5dee5a30b_61 .day 61, check_f4f5dee5a30b_61 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第六十二条　消费者可以就消费争议向有关行政管理部门提出投诉。
有关行政管理部门收到消费者投诉后，应当在七个工作日内予以处理并告知消费者，对于不属于本部门管辖的，应当及时告知消费者并作出说明。消费争议双方同意调解的，有关行政管理部门应当组织调解，并在受理消费者投诉之日起六十日内终结调解。未能达成调解协议的，终止调解。国家另有规定的，从其规定。
有关行政管理部门可以通过书面、电话、短信或者其他信息化手段，告知消费者受理情况、调解结果等信息。
有关行政管理部门在处理投诉过程中发现经营者有违法行为的，应当依法作出处理。
工作日数余量 · 「七个工作日内」
-/
def check_f4f5dee5a30b_62 := remaining .workday 7
theorem rule_f4f5dee5a30b_62 (used : Nat) :
    (∃ r : Int, check_f4f5dee5a30b_62 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f4f5dee5a30b_62 .workday 6, check_f4f5dee5a30b_62 .workday 7, check_f4f5dee5a30b_62 .workday 8, check_f4f5dee5a30b_62 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第七十八条　经营者违反本条例第四十条第一款规定，未以显著方式公示抽取规则、商品或者服务分布、提供数量、抽取概率等关键信息的，由有关行政管理部门处三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款。
经营者违反本条例第四十条第二款规定，实施篡改抽取概率、改变抽取结果等行为的，由有关行政管理部门依照《中华人民共和国消费者权益保护法》第五十六条的规定进行处罚。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_f4f5dee5a30b_78 := inBand 3000000 10000000
theorem rule_f4f5dee5a30b_78 (fen : Nat) :
    check_f4f5dee5a30b_78 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f4f5dee5a30b_78 2999999, check_f4f5dee5a30b_78 3000000, check_f4f5dee5a30b_78 10000000, check_f4f5dee5a30b_78 10000001) =
    (false, true, true, false) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第八十条　网络直播营销平台违反本条例第四十三条第二款规定，未提供有关记录以及其他必要的信息、数据等的，由有关行政管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下的罚款；情节严重的，责令停业整顿，并处十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_f4f5dee5a30b_80 := inBand 2000000 10000000
theorem rule_f4f5dee5a30b_80 (fen : Nat) :
    check_f4f5dee5a30b_80 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f4f5dee5a30b_80 1999999, check_f4f5dee5a30b_80 2000000, check_f4f5dee5a30b_80 10000000, check_f4f5dee5a30b_80 10000001) =
    (false, true, true, false) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第八十四条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_f4f5dee5a30b_84 := reached 20220801
theorem rule_f4f5dee5a30b_84 (d : Nat) (h : check_f4f5dee5a30b_84 d) (later : Nat) (le : d ≤ later) :
    check_f4f5dee5a30b_84 later := reached_later h le
example : ¬ check_f4f5dee5a30b_84 20220731 ∧ check_f4f5dee5a30b_84 20220801 := by
  unfold check_f4f5dee5a30b_84 reached
  decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第十七条　依法确定的消防安全重点单位除应当履行本条例第十六条规定的责任外，还应当履行下列消防安全责任：
（一）确定消防安全管理人，组织实施本单位的消防安全管理工作；
（二）建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；
（三）实行每日防火巡查，并建立巡查记录；
（四）对员工进行消防安全培训，管理本单位的专职消防队、志愿消防队；
（五）自行或者委托符合国家规定条件的消防技术服务机构定期开展消防安全评估，并自评估完成之日起五个工作日内将评估报告报所在地消防救援机构备案。
人员密集场所被确定为消防安全重点单位的，应当根据实际需要适当增加配置消防安全管理人员，加强消防安全管理。
工作日数余量 · 「自评估完成之日起五个工作日内」
-/
def check_7fa2c991aff9_17 := remaining .workday 5
theorem rule_7fa2c991aff9_17 (used : Nat) :
    (∃ r : Int, check_7fa2c991aff9_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7fa2c991aff9_17 .workday 4, check_7fa2c991aff9_17 .workday 5, check_7fa2c991aff9_17 .workday 6, check_7fa2c991aff9_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第六十九条　人员密集场所在营业、使用期间进行电焊、气焊、气割、砂轮切割、油漆等具有火灾危险的施工、维修作业的，由消防救援机构处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7fa2c991aff9_69 := inBand 500000 5000000
theorem rule_7fa2c991aff9_69 (fen : Nat) :
    check_7fa2c991aff9_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7fa2c991aff9_69 499999, check_7fa2c991aff9_69 500000, check_7fa2c991aff9_69 5000000, check_7fa2c991aff9_69 5000001) =
    (false, true, true, false) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第七十条　违反本条例规定，有下列行为之一的，由消防救援机构处警告或者二千元以上二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款：
（一）搭建临时建筑物、构筑物或者改变建筑物用途不符合消防安全要求的；
（二）建筑物施工高度超过二十四米，施工单位没有随施工进度落实消防水源的；
（三）组织未成年人参加火灾扑救的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7fa2c991aff9_70 := inBand 200000 2000000
theorem rule_7fa2c991aff9_70 (fen : Nat) :
    check_7fa2c991aff9_70 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7fa2c991aff9_70 199999, check_7fa2c991aff9_70 200000, check_7fa2c991aff9_70 2000000, check_7fa2c991aff9_70 2000001) =
    (false, true, true, false) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第七十二条　物业服务企业违反本条例第十八条第一款第二项规定，未建立消防档案或者记载消防档案内容不规范的，由消防救援机构责令限期改正；逾期不改正的，给予警告；情节严重的，处五百元以上二千元以下罚款。
物业服务企业违反本条例第十八条第一款第三项规定，未按照规定在管理区域内设置消防安全标志的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7fa2c991aff9_72 := inBand 50000 200000
theorem rule_7fa2c991aff9_72 (fen : Nat) :
    check_7fa2c991aff9_72 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7fa2c991aff9_72 49999, check_7fa2c991aff9_72 50000, check_7fa2c991aff9_72 200000, check_7fa2c991aff9_72 200001) =
    (false, true, true, false) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第七十三条　单位专职消防队的组建单位违反本条例第五十二条规定，未按照有关规定建设固定营房，配备消防人员、消防车辆、器材装备或者擅自撤销单位专职消防队的，由消防救援机构责令限期改正；逾期不改正的，对单位专职消防队的组建单位处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7fa2c991aff9_73 := inBand 500000 2000000
theorem rule_7fa2c991aff9_73 (fen : Nat) :
    check_7fa2c991aff9_73 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7fa2c991aff9_73 499999, check_7fa2c991aff9_73 500000, check_7fa2c991aff9_73 2000000, check_7fa2c991aff9_73 2000001) =
    (false, true, true, false) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第七十六条　住房城乡建设管理部门、消防救援机构的工作人员执行职务，应当自觉接受社会监督。任何单位和个人都有权对住房城乡建设管理部门、消防救援机构的工作人员在执法中的违法行为进行检举、控告。收到检举、控告的机关，应当按照职责及时查处。
住房城乡建设管理部门、消防救援机构的工作人员在消防工作中滥用职权、玩忽职守、徇私舞弊，有下列行为之一，尚不构成犯罪的，依法给予处分：
（一）对不符合消防安全要求的消防设计文件、建设工程、场所准予审查合格、消防验收合格、消防安全检查合格的；
（二）无故拖延消防设计审查、消防验收、消防安全检查，不在法定期限内履行职责的；
（三）发现火灾隐患不及时通知有关单位或者个人改正的；
（四）利用消防设计审查、消防验收和消防安全检查谋取利益的；
（五）利用职务为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位的；
（六）将消防车、消防艇以及消防器材、装备和设施用于与消防和应急救援无关的事项的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「住房城乡建设管理部门、消防救援机构的工作人员在消防工作中滥用职权、玩忽职守、徇私舞弊，有下列行为之一，尚不构成犯罪的，依法给予处分：」
-/
def check_7fa2c991aff9_76 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7fa2c991aff9_76 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7fa2c991aff9_76 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7fa2c991aff9_76, and_assoc]
example : (check_7fa2c991aff9_76 false false false false false false false, check_7fa2c991aff9_76 false false false false false false true, check_7fa2c991aff9_76 true false false false false false false) =
    (false, true, true) := by decide

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文
第十一条　申领清真标志牌的，应当具备下列条件：
（一）生产和经营的场地、设备、设施符合清真要求；
（二）主要管理人员和职工中，有适当比例的食用清真食品的少数民族公民；
（三）企业的负责人和个体工商户应当接受清真食品行业培训，并取得合格证书；
（四）企业的负责人、承包人或者承租人一般应当是食用清真食品的少数民族公民，个体工商户应当是食用清真食品的少数民族公民。
全部条件 · 「申领清真标志牌的，应当具备下列条件：」
-/
def check_75d74e810280_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_75d74e810280_11 (x1 x2 x3 x4 : Bool) :
    check_75d74e810280_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_75d74e810280_11, and_assoc]
example : (check_75d74e810280_11 true true true true, check_75d74e810280_11 true true true false, check_75d74e810280_11 false true true true) =
    (true, false, false) := by decide

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文
第二十六条　生产、经营清真食品的企业和个体工商户，有下列情形之一的，由市或者区、县民族事务行政主管部门责令限期改正，并可予以下列处罚：
（一）违反本条例第十四条、第十六条规定的，处以五十元以上五百元以下罚款；
（二）违反本条例第十五条、第十七条规定的，处以一百元以上一千元以下罚款；
（三）违反本条例第九条第二款、第十条第二款、第十八条第二款、第十九条规定的，处以两百元以上两千元以下罚款。
有前款所列情形之一，情节严重的，市或者区、县民族事务行政主管部门可以暂扣或者吊销其清真标志牌。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_75d74e810280_26 := inBand 5000 50000
theorem rule_75d74e810280_26 (fen : Nat) :
    check_75d74e810280_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_75d74e810280_26 4999, check_75d74e810280_26 5000, check_75d74e810280_26 50000, check_75d74e810280_26 50001) =
    (false, true, true, false) := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文
第二十五条　违反本条例第十三条第二款规定，超出经营许可证规定的许可经营范围、有效期或者在经营许可证规定的经营场所外经营烟花爆竹的，由相对集中行使行政处罚权的公安部门责令停止非法经营活动，没收非法经营的烟花爆竹及违法所得，对烟花爆竹批发企业、零售经营者处二万元以上十万元以下的罚款。
违反本条例第十三条第三款规定，采购、销售的烟花爆竹不符合本市关于准予经营的烟花爆竹规格、品种规定的，由相对集中行使行政处罚权的公安部门责令停止非法经营活动，没收非法经营的烟花爆竹及违法所得，对烟花爆竹批发企业处二万元以上十万元以下的罚款，对烟花爆竹零售经营者处一千元以上五千元以下的罚款；情节严重的，依法吊销烟花爆竹经营许可证。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_0ff6f9b14ffd_25 := inBand 100000 500000
theorem rule_0ff6f9b14ffd_25 (fen : Nat) :
    check_0ff6f9b14ffd_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0ff6f9b14ffd_25 99999, check_0ff6f9b14ffd_25 100000, check_0ff6f9b14ffd_25 500000, check_0ff6f9b14ffd_25 500001) =
    (false, true, true, false) := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文
第二十六条　违反本条例第十六条规定，非法储存烟花爆竹的，由公安部门没收非法储存的烟花爆竹及违法所得，处五千元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_0ff6f9b14ffd_26 := inBand 500000 5000000
theorem rule_0ff6f9b14ffd_26 (fen : Nat) :
    check_0ff6f9b14ffd_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0ff6f9b14ffd_26 499999, check_0ff6f9b14ffd_26 500000, check_0ff6f9b14ffd_26 5000000, check_0ff6f9b14ffd_26 5000001) =
    (false, true, true, false) := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文
第二十八条　违反本条例，有下列情形之一的，由公安部门责令改正，没收其烟花爆竹，处一百元以上二百元以下的罚款；情节严重的，处二百元以上五百元以下的罚款：
（一）违反本条例第二十条规定，在禁止燃放的区域内燃放烟花爆竹的；
（二）违反本条例第二十一条规定，在重污染天气期间燃放烟花爆竹的；
（三）违反本条例第二十三条规定，不遵守安全燃放要求的。
单位违反本条例第二十一条规定，在重污染天气期间燃放烟花爆竹的，除对单位进行处罚外，环保等有关部门还可以对单位主要负责人和直接责任人员处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_0ff6f9b14ffd_28 := inBand 10000 20000
theorem rule_0ff6f9b14ffd_28 (fen : Nat) :
    check_0ff6f9b14ffd_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0ff6f9b14ffd_28 9999, check_0ff6f9b14ffd_28 10000, check_0ff6f9b14ffd_28 20000, check_0ff6f9b14ffd_28 20001) =
    (false, true, true, false) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第二十条　燃气企业不得有下列行为：
（一）拒绝向供气范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）回收非自有气瓶或者擅自为非自有气瓶充装燃气；
（八）用燃气贮罐、槽车罐体直接充装气瓶，用气瓶相互倒灌液化石油气，或者在燃气车辆加气站内充装非车用气瓶；
（九）销售未经许可的充装单位充装的瓶装燃气，或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（十）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十一）其他危及公共安全或者损害燃气用户利益的行为。
禁止行为 · 「燃气企业不得有下列行为：」
-/
def check_177d5a71248a_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_177d5a71248a_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_177d5a71248a_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_177d5a71248a_20, and_assoc]
example : (check_177d5a71248a_20 false false false false false false false false false false false, check_177d5a71248a_20 false false false false false false false false false false true, check_177d5a71248a_20 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第三十二条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、迁移或者拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气；
（七）改变燃气用途或者转供燃气；
（八）无正当理由拒绝安全检查，或者拒不整改用气安全隐患；
（九）倒灌液化石油气或者倾倒液化石油气残液，损坏瓶体及附件；
（十）擅自变更瓶装燃气用气场所，或者出借、借用瓶装燃气；
（十一）其他危及公共安全的用气行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_177d5a71248a_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_177d5a71248a_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_177d5a71248a_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_177d5a71248a_32, and_assoc]
example : (check_177d5a71248a_32 false false false false false false false false false false false, check_177d5a71248a_32 false false false false false false false false false false true, check_177d5a71248a_32 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第五十五条　违反本条例规定，燃气企业有下列行为之一的，由住房城乡建设管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）回收非自有气瓶的；
（二）用燃气贮罐、槽车罐体直接充装气瓶，用气瓶相互倒灌液化石油气，或者在燃气车辆加气站内充装非车用气瓶的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_177d5a71248a_55 := inBand 1000000 10000000
theorem rule_177d5a71248a_55 (fen : Nat) :
    check_177d5a71248a_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_177d5a71248a_55 999999, check_177d5a71248a_55 1000000, check_177d5a71248a_55 10000000, check_177d5a71248a_55 10000001) =
    (false, true, true, false) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第五十六条　违反本条例规定，燃气企业有下列行为之一的，由住房城乡建设管理部门责令限期改正，处一万元以上十万元以下罚款：
（一）未建立配送服务信息系统的；
（二）未对气瓶相关环节的信息进行识别和追溯，或者未将相关信息与监管信息系统联网的；
（三）未在首次向燃气用户供气前进行检查的。
违反本条例第二十七条规定，燃气企业未按照要求处理燃气用户报修的，由住房城乡建设管理部门责令改正，处三千元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_177d5a71248a_56 := inBand 1000000 10000000
theorem rule_177d5a71248a_56 (fen : Nat) :
    check_177d5a71248a_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_177d5a71248a_56 999999, check_177d5a71248a_56 1000000, check_177d5a71248a_56 10000000, check_177d5a71248a_56 10000001) =
    (false, true, true, false) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第五十九条　违反本条例规定，有下列行为之一的，由住房城乡建设管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）在燃气设施保护范围内抛锚、拖锚、掏沙、挖泥的；
（二）在高压、超高压燃气管道设施控制范围内进行爆破作业或者动用明火的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_177d5a71248a_59 := inBand 5000000 10000000
theorem rule_177d5a71248a_59 (fen : Nat) :
    check_177d5a71248a_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_177d5a71248a_59 4999999, check_177d5a71248a_59 5000000, check_177d5a71248a_59 10000000, check_177d5a71248a_59 10000001) =
    (false, true, true, false) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第六十条　违反本条例第四十一条规定，建设单位从事相关活动未与燃气企业共同制定燃气设施保护方案，采取相应安全保护措施的，由住房城乡建设管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第四十三条第一款规定，建设单位未向施工单位进行现场和技术资料交底的，由住房城乡建设管理部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_177d5a71248a_60 := inBand 1000000 10000000
theorem rule_177d5a71248a_60 (fen : Nat) :
    check_177d5a71248a_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_177d5a71248a_60 999999, check_177d5a71248a_60 1000000, check_177d5a71248a_60 10000000, check_177d5a71248a_60 10000001) =
    (false, true, true, false) := by decide

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文
第二十二条　病媒生物预防控制服务机构应当在依法向有关登记管理机关办理登记手续后三十日内，向所在地的区卫生健康部门备案。区卫生健康部门应当向社会公布本行政区域内病媒生物预防控制服务机构备案信息，并加强监督管理。
病媒生物预防控制服务机构应当按照国家和本市有关标准、规范开展病媒生物预防控制活动，其从业人员应当具有病媒生物预防控制相关知识和技能。
病媒生物预防控制相关行业组织应当加强行业自律，制定并实施相关行业规范，依法开展专业培训、服务质量评估和等级评定等工作。
日数余量 · 「三十日内」
-/
def check_998b11a0c8b4_22 := remaining .day 30
theorem rule_998b11a0c8b4_22 (used : Nat) :
    (∃ r : Int, check_998b11a0c8b4_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_998b11a0c8b4_22 .day 29, check_998b11a0c8b4_22 .day 30, check_998b11a0c8b4_22 .day 31, check_998b11a0c8b4_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文
第四十八条　违反本条例第二十二条第一款规定，病媒生物预防控制服务机构未按照要求办理备案手续的，由卫生健康部门责令改正。
违反本条例第二十二条第二款规定，病媒生物预防控制服务机构未按照国家和本市有关技术规范开展病媒生物预防控制活动的，由卫生健康部门责令改正，逾期不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_998b11a0c8b4_48 := inBand 200000 2000000
theorem rule_998b11a0c8b4_48 (fen : Nat) :
    check_998b11a0c8b4_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_998b11a0c8b4_48 199999, check_998b11a0c8b4_48 200000, check_998b11a0c8b4_48 2000000, check_998b11a0c8b4_48 2000001) =
    (false, true, true, false) := by decide

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文
第五十一条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_998b11a0c8b4_51 := reached 20231101
theorem rule_998b11a0c8b4_51 (d : Nat) (h : check_998b11a0c8b4_51 d) (later : Nat) (le : d ≤ later) :
    check_998b11a0c8b4_51 later := reached_later h le
example : ¬ check_998b11a0c8b4_51 20231031 ∧ check_998b11a0c8b4_51 20231101 := by
  unfold check_998b11a0c8b4_51 reached
  decide

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文
第六条　申请开办旅馆，应当依法向公安机关申领特种行业许可证。经批准开业的旅馆，其布局设施发生变化的，应当在十五日内向原发证的公安机关报告。
经营旅馆的，应当落实住宿登记、访客管理、财物寄存和日常巡查等安全管理要求，并建立或者配备与其经营规模相适应的保安部门或者保安人员。
日数余量 · 「十五日内」
-/
def check_645beb1a974f_6 := remaining .day 15
theorem rule_645beb1a974f_6 (used : Nat) :
    (∃ r : Int, check_645beb1a974f_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_645beb1a974f_6 .day 14, check_645beb1a974f_6 .day 15, check_645beb1a974f_6 .day 16, check_645beb1a974f_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文
第二十一条　违反本条例第六条第一款规定，旅馆布局设施变化未按照规定报告的，由公安机关责令改正，处警告或者一千元以上一万元以下罚款。
违反本条例第六条第二款规定，未落实访客管理、财物寄存和日常巡查等安全管理要求的，由公安机关责令改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_645beb1a974f_21 := inBand 1000000 3000000
theorem rule_645beb1a974f_21 (fen : Nat) :
    check_645beb1a974f_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_645beb1a974f_21 999999, check_645beb1a974f_21 1000000, check_645beb1a974f_21 3000000, check_645beb1a974f_21 3000001) =
    (false, true, true, false) := by decide

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文
第二十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_645beb1a974f_26 := reached 20260101
theorem rule_645beb1a974f_26 (d : Nat) (h : check_645beb1a974f_26 d) (later : Nat) (le : d ≤ later) :
    check_645beb1a974f_26 later := reached_later h le
example : ¬ check_645beb1a974f_26 20251231 ∧ check_645beb1a974f_26 20260101 := by
  unfold check_645beb1a974f_26 reached
  decide

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文
第三十一条　伪造、涂改、出租、买卖、转借完成献血计划证书或者无偿献血证书的，由市或者区卫生健康部门没收该证件，并处以五百元以上五千元以下的罚款。
雇佣他人冒名献血的，市或者区卫生健康部门对单位处以一万元以上五万元以下的罚款，情节严重的，处以五万元以上十万元以下的罚款；对个人处以一千元以上五千元以下的罚款，情节严重的，处以五千元以上一万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_467b73f31d73_31 := inBand 50000 500000
theorem rule_467b73f31d73_31 (fen : Nat) :
    check_467b73f31d73_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_467b73f31d73_31 49999, check_467b73f31d73_31 50000, check_467b73f31d73_31 500000, check_467b73f31d73_31 500001) =
    (false, true, true, false) := by decide

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文
第三十二条　违反本条例规定，有下列行为之一的，由市或者区卫生健康部门予以取缔，没收违法所得，可以并处一万元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）出售无偿献血的血液的；
（三）非法组织他人出卖血液的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_467b73f31d73_32 := inBand 1000000 5000000
theorem rule_467b73f31d73_32 (fen : Nat) :
    check_467b73f31d73_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_467b73f31d73_32 999999, check_467b73f31d73_32 1000000, check_467b73f31d73_32 5000000, check_467b73f31d73_32 5000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第三十三条　本市实行重点污染物排放总量控制制度。
市生态环境部门应当根据国家核定的本市重点污染物排放总量目标，结合本市环境容量以及经济、社会发展水平，拟定本市重点污染物排放总量控制计划，报市人民政府批准后组织实施。市生态环境部门可以根据本市环境保护的需要，制定国家未作规定的其他污染物的排放总量控制计划，报市人民政府批准后组织实施。
区生态环境部门应当根据本市重点污染物排放总量控制计划，结合本辖区实际情况，拟订本辖区重点污染物排放总量控制实施方案，经区人民政府批准后组织实施，并在批准后十五日内报市生态环境部门备案。
日数余量 · 「十五日内」
-/
def check_5065a928fc91_33 := remaining .day 15
theorem rule_5065a928fc91_33 (used : Nat) :
    (∃ r : Int, check_5065a928fc91_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5065a928fc91_33 .day 14, check_5065a928fc91_33 .day 15, check_5065a928fc91_33 .day 16, check_5065a928fc91_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第四十七条　有下列情形之一的，市生态环境部门应当会同相关行政管理部门约谈区人民政府主要负责人，约谈情况向社会公开：
（一）未完成环境质量改善目标的；
（二）贯彻实施国家和本市重大环境保护、绿色发展政策措施不力的；
（三）未完成重大污染治理任务的；
（四）发生严重环境污染事故或者对生态破坏事件处置不力的；
（五）其他依法应当约谈的情形。
任一情形 · 「有下列情形之一的，市生态环境部门应当会同相关行政管理部门约谈区人民政府主要负责人，约谈情况向社会公开：」
-/
def check_5065a928fc91_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5065a928fc91_47 (x1 x2 x3 x4 x5 : Bool) :
    check_5065a928fc91_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5065a928fc91_47, and_assoc]
example : (check_5065a928fc91_47 false false false false false, check_5065a928fc91_47 false false false false true, check_5065a928fc91_47 true false false false false) =
    (false, true, true) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第六十一条　排放噪声的单位和个人应当采取有效措施，使其排放的噪声符合国家和本市规定的噪声排放标准。
除抢修、抢险外，在噪声敏感建筑物集中区域禁止夜间从事产生噪声的建筑施工作业。但因混凝土连续浇筑等原因，确需在夜间从事建筑施工作业的，施工单位应当在施工作业前，向所在地区生态环境部门提出申请。区生态环境部门应当在三个工作日内出具证明，并书面通知申请人；不予出具的，应当说明理由。取得证明的施工单位应当在施工作业现场的显著位置公示或者以其他方式公告附近居民。
市人民政府或者其授权的部门可以在中高考、全市性重大活动等期间，规定一定区域禁止从事产生噪声污染的施工作业。
社会生活噪声和交通噪声的污染防治按照国家和本市有关规定执行。
工作日数余量 · 「三个工作日内」
-/
def check_5065a928fc91_61 := remaining .workday 3
theorem rule_5065a928fc91_61 (used : Nat) :
    (∃ r : Int, check_5065a928fc91_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_5065a928fc91_61 .workday 2, check_5065a928fc91_61 .workday 3, check_5065a928fc91_61 .workday 4, check_5065a928fc91_61 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第七十五条　企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）未按要求取得排污许可证，违法排放污染物的；
（二）超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的；
（三）违反法律、法规规定，无组织排放大气污染物的；
（四）不正常运行环境保护设施，违法排放污染物的；
（五）通过暗管、渗井、渗坑、裂隙、溶洞、雨水排放口等逃避监管的方式排放污染物的；
（六）违反建设项目管理制度，主体工程投入生产或者使用且排放污染物的；
（七）擅自倾倒危险废物，或者对危险废物未采取相应防范措施，造成危险废物渗漏或者造成其他环境污染的；
（八）违反放射性污染防治规定，生产、销售、使用、转让、进口、贮存放射性同位素或者射线装置的；
（九）法律、法规规定的其他实施按日连续处罚的行为。
任一情形 · 「企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_5065a928fc91_75 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5065a928fc91_75 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5065a928fc91_75 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5065a928fc91_75, and_assoc]
example : (check_5065a928fc91_75 false false false false false false false false false, check_5065a928fc91_75 false false false false false false false false true, check_5065a928fc91_75 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第七十六条　违反本条例第三十四条第三款规定，排污单位超过规定的总量指标限值排放污染物的，由市或者区生态环境部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_5065a928fc91_76 := inBand 10000000 100000000
theorem rule_5065a928fc91_76 (fen : Nat) :
    check_5065a928fc91_76 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_5065a928fc91_76 9999999, check_5065a928fc91_76 10000000, check_5065a928fc91_76 100000000, check_5065a928fc91_76 100000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第七十九条　违反本条例第四十一条第二款、第三款规定，有下列行为之一的，由生态环境、住房城乡建设、交通等行政管理部门按照职责分工责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）未按照规定安装、使用污染物排放自动监测设备，或者未按照规定与生态环境部门联网，并保证监测设备正常运行的；
（二）未按照规定进行排污监测并保存原始监测记录的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5065a928fc91_79 := inBand 2000000 20000000
theorem rule_5065a928fc91_79 (fen : Nat) :
    check_5065a928fc91_79 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5065a928fc91_79 1999999, check_5065a928fc91_79 2000000, check_5065a928fc91_79 20000000, check_5065a928fc91_79 20000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十条　违反本条例第四十二条第二款规定，突发环境事件应急预案未向生态环境部门备案的，由市或者区生态环境部门责令限期改正，可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_5065a928fc91_80 := inBand 1000000 3000000
theorem rule_5065a928fc91_80 (fen : Nat) :
    check_5065a928fc91_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5065a928fc91_80 999999, check_5065a928fc91_80 1000000, check_5065a928fc91_80 3000000, check_5065a928fc91_80 3000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十一条　违反本条例第四十九条第一款、第二款规定，未制定操作规程或者未按照规定及时报告的，由市或者区生态环境部门责令限期改正，处五千元以上五万元以下的罚款；未停止生产经营活动的，处二万元以上二十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_5065a928fc91_81 := inBand 500000 5000000
theorem rule_5065a928fc91_81 (fen : Nat) :
    check_5065a928fc91_81 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5065a928fc91_81 499999, check_5065a928fc91_81 500000, check_5065a928fc91_81 5000000, check_5065a928fc91_81 5000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十三条　违反本条例第五十三条规定，拒不执行暂停或者限制生产措施的，由生态环境部门处二万元以上二十万元以下的罚款；拒不执行扬尘管控措施的，由住房城乡建设、交通等有关行政管理部门或者城管执法部门依据各自职责处一万元以上十万元以下的罚款；拒不执行机动车管控措施的，由公安机关依照有关规定予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5065a928fc91_83 := inBand 2000000 20000000
theorem rule_5065a928fc91_83 (fen : Nat) :
    check_5065a928fc91_83 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5065a928fc91_83 1999999, check_5065a928fc91_83 2000000, check_5065a928fc91_83 20000000, check_5065a928fc91_83 20000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十四条　违反本条例第五十四条第二款规定，未在委托合同中明确承运单位或者个人不得使用高污染机动车运输的，由交通行政管理部门责令改正，处二百元以上二千元以下的罚款。
违反本条例第五十四条第三款规定，船舶进入上海港口国家确定的船舶大气污染排放控制区，使用不符合要求的燃油的，或者不按照要求使用岸电的，由海事部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_5065a928fc91_84 := inBand 20000 200000
theorem rule_5065a928fc91_84 (fen : Nat) :
    check_5065a928fc91_84 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5065a928fc91_84 19999, check_5065a928fc91_84 20000, check_5065a928fc91_84 200000, check_5065a928fc91_84 200001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十五条　违反本条例第五十五条第一款规定，扬尘排放不符合本市扬尘控制标准的，由区生态环境部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5065a928fc91_85 := inBand 1000000 10000000
theorem rule_5065a928fc91_85 (fen : Nat) :
    check_5065a928fc91_85 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5065a928fc91_85 999999, check_5065a928fc91_85 1000000, check_5065a928fc91_85 10000000, check_5065a928fc91_85 10000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十六条　违反本条例第五十六条第四款规定，通过雨水排放口排放污水或者生产性污水外运处理的，由市或者区生态环境部门责令改正，处二万元以上二十万元以下的罚款。
违反本条例第五十六条第五款规定，在长江流域水上运输剧毒化学品和国家规定禁止通过内河运输的其他危险化学品的，由海事部门责令改正，没收违法所得，并处二十万元以上二百万元以下的罚款，对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，责令停业整顿，或者吊销相关许可证。
违反本条例第五十六条第五款规定，运输前款规定以外的危险化学品进入太浦河饮用水水源保护区水域的，由海事部门责令改正，处十万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5065a928fc91_86 := inBand 2000000 20000000
theorem rule_5065a928fc91_86 (fen : Nat) :
    check_5065a928fc91_86 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5065a928fc91_86 1999999, check_5065a928fc91_86 2000000, check_5065a928fc91_86 20000000, check_5065a928fc91_86 20000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十七条　违反本条例第五十七条第一款规定，未承担修复责任的，由市或者区生态环境部门责令修复，处二十万元以上一百万元以下的罚款；拒不修复的，可以代为履行修复义务，相关修复费用由责任人承担。
违反本条例第五十七条第二款规定，未按照规定定期对土壤和地下水进行监测，并报告监测结果，未采取风险防范措施或者未采取污染物隔离、阻断等治理措施的，由市或者区生态环境部门责令改正，处二万元以上二十万元以下的罚款。
违反本条例第五十七条第三款规定，未按照要求进行防渗处理的，由市或者区生态环境部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_5065a928fc91_87 := inBand 20000000 100000000
theorem rule_5065a928fc91_87 (fen : Nat) :
    check_5065a928fc91_87 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_5065a928fc91_87 19999999, check_5065a928fc91_87 20000000, check_5065a928fc91_87 100000000, check_5065a928fc91_87 100000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十八条　违反本条例第五十九条规定，有下列情形之一的，由市生态环境部门责令限期改正，处一万元以上十万元以下的罚款；造成环境危害的，责令消除影响，处十万元以上五十万元以下的罚款：
（一）微生物菌剂提供单位未进行环境安全评价提供微生物菌剂的；
（二）微生物菌剂应用单位擅自使用未通过环境安全评价的微生物菌剂的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5065a928fc91_88 := inBand 1000000 10000000
theorem rule_5065a928fc91_88 (fen : Nat) :
    check_5065a928fc91_88 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5065a928fc91_88 999999, check_5065a928fc91_88 1000000, check_5065a928fc91_88 10000000, check_5065a928fc91_88 10000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第八十九条　违反本条例第六十条第二款规定，产生单位在资源化再利用前未组织技术论证或者未向生态环境部门备案的，由市或者区生态环境部门责令停止违法行为，限期改正，处一万元以上十万元以下的罚款。再利用单位接收未经备案的危险废物或者未按照备案的再利用方案进行综合利用的，由市或者区生态环境部门责令停止违法行为，限期改正，处二万元以上二十万元以下的罚款。
违反本条例第六十条第四款规定，将危险废物提供或者委托给无危险废物经营许可证的单位或者个人收集、贮存、利用、处置，或者擅自倾倒、堆放或者在运输过程中沿途丢弃、遗撒危险废物的，由市或者区生态环境部门责令改正，没收违法所得，处所需处置费用三倍以上五倍以下的罚款，所需处置费用不足二十万元的，按二十万元计算；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5065a928fc91_89 := inBand 1000000 10000000
theorem rule_5065a928fc91_89 (fen : Nat) :
    check_5065a928fc91_89 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5065a928fc91_89 999999, check_5065a928fc91_89 1000000, check_5065a928fc91_89 10000000, check_5065a928fc91_89 10000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第九十条　违反本条例第六十一条第一款规定，工业企业噪声超过国家和本市规定的噪声排放标准的，由市或者区生态环境部门责令改正或者限制生产、停产整治，并处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第六十一条第二款、第三款规定，未按照规定取得证明从事施工作业，或者在禁止施工的特定期间从事施工作业的，由所在地区生态环境部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5065a928fc91_90 := inBand 2000000 20000000
theorem rule_5065a928fc91_90 (fen : Nat) :
    check_5065a928fc91_90 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5065a928fc91_90 1999999, check_5065a928fc91_90 2000000, check_5065a928fc91_90 20000000, check_5065a928fc91_90 20000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第九十一条　违反本条例第六十二条第一款规定，有下列行为之一的，由市或者区生态环境部门责令改正，处一万元以上十万元以下的罚款：
（一）在中心城区或者其他人口集中区域设立商用辐照装置、γ探伤源库的；
（二）在居民住宅楼、商住综合楼内生产、使用、贮存放射性同位素或者Ⅰ类、Ⅱ类射线装置的；
（三）将含放射源探伤装置存放在居民住宅楼、商住综合楼以及其他公共场所的。
违反本条例第六十二条第二款规定，从事生产、销售、使用、转让、进口、贮存放射性同位素或者射线装置的活动的，由市或者区生态环境部门按照法律、法规和规章的规定处理；对于可能严重危害社会安全的，责令立即停止相关作业活动。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5065a928fc91_91 := inBand 1000000 10000000
theorem rule_5065a928fc91_91 (fen : Nat) :
    check_5065a928fc91_91 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5065a928fc91_91 999999, check_5065a928fc91_91 1000000, check_5065a928fc91_91 10000000, check_5065a928fc91_91 10000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第九十二条　违反本条例第六十三条规定，致使环境中的电场、磁场不符合国家的规定和防护要求的，由市或者区生态环境部门责令限期改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5065a928fc91_92 := inBand 1000000 10000000
theorem rule_5065a928fc91_92 (fen : Nat) :
    check_5065a928fc91_92 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5065a928fc91_92 999999, check_5065a928fc91_92 1000000, check_5065a928fc91_92 10000000, check_5065a928fc91_92 10000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第九十三条　违反本条例第六十六条第二款规定，设置直接射向住宅居室窗户的投光、激光等景观照明，或者在外滩、北外滩和小陆家嘴地区投射不符合控制要求的，由城管执法部门责令限期改正或者拆除；逾期不改正或者拆除的，处五千元以上五万元以下的罚款。
违反本条例第六十六条第三款规定，施工单位未采取有效的遮蔽光照措施的，由城管执法部门责令改正，可以处一万元以上五万元以下的罚款；拒不改正的，可以责令暂停施工。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_5065a928fc91_93 := inBand 500000 5000000
theorem rule_5065a928fc91_93 (fen : Nat) :
    check_5065a928fc91_93 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5065a928fc91_93 499999, check_5065a928fc91_93 500000, check_5065a928fc91_93 5000000, check_5065a928fc91_93 5000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第九十四条　违反本条例第六十八条规定，排污单位未按照要求公开环境信息的，由生态环境部门或者其他负有环境保护监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5065a928fc91_94 := inBand 2000000 20000000
theorem rule_5065a928fc91_94 (fen : Nat) :
    check_5065a928fc91_94 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5065a928fc91_94 1999999, check_5065a928fc91_94 2000000, check_5065a928fc91_94 20000000, check_5065a928fc91_94 20000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第九十六条　为排污单位或者个人提供生产经营场所的出租人，应当配合负有环境保护监督管理职责的部门对出租场所内违反本条例规定的行为开展执法检查，提供承租人的有关信息。出租人拒不配合的，由负有环境保护监督管理职责的部门处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_5065a928fc91_96 := inBand 200000 2000000
theorem rule_5065a928fc91_96 (fen : Nat) :
    check_5065a928fc91_96 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5065a928fc91_96 199999, check_5065a928fc91_96 200000, check_5065a928fc91_96 2000000, check_5065a928fc91_96 2000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第九十七条　违反本条例规定，排污单位有下列违法排污行为之一的，除依照有关法律法规规定予以处罚外，生态环境等有关行政管理部门还可以对单位主要负责人和直接责任人员处一万元以上十万元以下的罚款：
（一）超过污染物排放标准或者超过重点污染物排放总量控制指标的；
（二）未取得排污许可证排放污染物的；
（三）被生态环境部门责令限产、停产整治，拒不执行的；
（四）擅自倾倒危险废物或者通过暗管、渗井、渗坑、裂隙、溶洞等方式排放污染物的；
（五）发生环境污染事故的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5065a928fc91_97 := inBand 1000000 10000000
theorem rule_5065a928fc91_97 (fen : Nat) :
    check_5065a928fc91_97 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5065a928fc91_97 999999, check_5065a928fc91_97 1000000, check_5065a928fc91_97 10000000, check_5065a928fc91_97 10000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第九十八条　环境影响评价机构、环境监测机构、环境安全评价机构以及从事环境监测设备和防治污染设施维护、运营等第三方机构，未按照法律、法规和相关技术规范的要求提供有关环境服务活动，或者在有关环境服务活动中弄虚作假的，由生态环境部门和其他负有环境保护监督管理职责的部门责令停业整顿，处十万元以上五十万元以下的罚款，并对其主要负责人处一万元以上十万元以下的罚款。对造成的环境污染和生态破坏负有责任的，除依照有关法律、法规规定予以处罚外，还应当与造成环境污染和生态破坏的其他责任者承担连带责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_5065a928fc91_98 := inBand 10000000 50000000
theorem rule_5065a928fc91_98 (fen : Nat) :
    check_5065a928fc91_98 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5065a928fc91_98 9999999, check_5065a928fc91_98 10000000, check_5065a928fc91_98 50000000, check_5065a928fc91_98 50000001) =
    (false, true, true, false) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文
第五十六条　违反本条例第二十条第二款规定，农贸市场、标准化菜场未按照标准配置湿垃圾就地处理设施的，由市场监管部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
违反本条例第二十二条第二款规定，餐饮服务提供者或者餐饮配送服务提供者主动向消费者提供一次性筷子、调羹等餐具的，由市场监管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
违反本条例第二十二条第三款规定，旅馆经营单位主动向消费者提供客房一次性日用品的，由文化旅游部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_247de5fb2342_56 := inBand 500000 5000000
theorem rule_247de5fb2342_56 (fen : Nat) :
    check_247de5fb2342_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_247de5fb2342_56 499999, check_247de5fb2342_56 500000, check_247de5fb2342_56 5000000, check_247de5fb2342_56 5000001) =
    (false, true, true, false) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文
第五十七条　单位违反本条例第二十四条第一款规定，未将生活垃圾分别投放至相应收集容器的，由城管执法部门责令立即改正；拒不改正的，处五千元以上五万元以下罚款。
个人违反本条例第二十四条第一款规定，将有害垃圾与可回收物、湿垃圾、干垃圾混合投放，或者将湿垃圾与可回收物、干垃圾混合投放的，由城管执法部门责令立即改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_247de5fb2342_57 := inBand 500000 5000000
theorem rule_247de5fb2342_57 (fen : Nat) :
    check_247de5fb2342_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_247de5fb2342_57 499999, check_247de5fb2342_57 500000, check_247de5fb2342_57 5000000, check_247de5fb2342_57 5000001) =
    (false, true, true, false) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文
第六十条　收集、运输单位不遵守相关规定的，由城管执法部门按照下列规定处罚：
（一）违反本条例第三十条第一项规定，未使用专用车辆、船舶，未清晰标示所运输生活垃圾的类别、未实行密闭运输或者未安装在线监测系统的，责令限期改正；逾期不改正的，处五千元以上五万元以下罚款；情节严重的，吊销其生活垃圾经营服务许可证。
（二）违反本条例第三十条第二项规定，将已分类投放的生活垃圾混合收集、运输，或者将危险废物、工业固体废物、建筑垃圾等混入生活垃圾的，责令限期改正；逾期不改正的，处五千元以上五万元以下罚款；情节严重的，吊销其生活垃圾经营服务许可证。
（三）违反本条例第三十条第三项规定，未按照要求将生活垃圾运输至符合条件的转运场所的，责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_247de5fb2342_60 := inBand 1000000 10000000
theorem rule_247de5fb2342_60 (fen : Nat) :
    check_247de5fb2342_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_247de5fb2342_60 999999, check_247de5fb2342_60 1000000, check_247de5fb2342_60 10000000, check_247de5fb2342_60 10000001) =
    (false, true, true, false) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文
第六十二条　违反本条例规定，各级人民政府、有关行政管理部门及其工作人员有下列行为之一的，由所在单位或者其上级主管部门依法对直接负责的主管人员和其他直接责任人员给予处分：
（一）未按照规定履行生活垃圾源头减量以及分类投放、收集、运输、处置、利用的监督管理职责的；
（二）未按照要求落实生活垃圾处理设施建设的；
（三）接到相关投诉、举报，未依法调查处理的；
（四）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「违反本条例规定，各级人民政府、有关行政管理部门及其工作人员有下列行为之一的，由所在单位或者其上级主管部门依法对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_247de5fb2342_62 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_247de5fb2342_62 (x1 x2 x3 x4 : Bool) :
    check_247de5fb2342_62 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_247de5fb2342_62, and_assoc]
example : (check_247de5fb2342_62 false false false false, check_247de5fb2342_62 false false false true, check_247de5fb2342_62 true false false false) =
    (false, true, true) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文
第六十五条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_247de5fb2342_65 := reached 20190701
theorem rule_247de5fb2342_65 (d : Nat) (h : check_247de5fb2342_65 d) (later : Nat) (le : d ≤ later) :
    check_247de5fb2342_65 later := reached_later h le
example : ¬ check_247de5fb2342_65 20190630 ∧ check_247de5fb2342_65 20190701 := by
  unfold check_247de5fb2342_65 reached
  decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文
第三十六条　信息主体认为社会信用信息的归集、采集、保存或者提供存在错误、遗漏等情形或者侵犯其商业秘密、个人隐私和其他个人信息等合法权益的,可以向市公共信用信息服务中心、信用服务机构等提出异议。
信息主体向市公共信用信息服务中心提出异议的，市公共信用信息服务中心应当在收到异议材料之日起的一个工作日内作出异议标注，并作出以下处理：
（一）属于市公共信用信息服务中心更正范围的，应当在收到异议材料之日起的五个工作日内作出是否更正的决定；
（二）属于信用信息提供单位更正范围的，应当在收到异议材料之日起的二个工作日内转交信用信息提供单位办理，信用信息提供单位应当在收到转交的异议材料之日起的五个工作日内作出是否更正的决定并告知市公共信用信息服务中心，市公共信用信息服务中心应当及时将处理结果告知异议提出人。
信息主体向信用服务机构提出异议的，信用服务机构应当在收到异议材料之日起的一个工作日内作出异议标注，并在七个工作日内作出是否更正的决定,并及时将处理结果和信息来源书面告知异议提出人；作出不予更正决定的，应当说明理由。
工作日数余量 · 「二个工作日内」
-/
def check_a75a1106ebe2_36 := remaining .workday 2
theorem rule_a75a1106ebe2_36 (used : Nat) :
    (∃ r : Int, check_a75a1106ebe2_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_a75a1106ebe2_36 .workday 1, check_a75a1106ebe2_36 .workday 2, check_a75a1106ebe2_36 .workday 3, check_a75a1106ebe2_36 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文
第三十七条　信息主体的公共信用信息向市公共信用信息服务平台归集后，据以认定其失信状态的具体行政行为被行政机关撤销或者被复议机关决定撤销、人民法院判决撤销的，原失信信息提供单位应当及时书面告知市公共信用信息服务中心，市公共信用信息服务中心应当在收到该书面告知之日起的三个工作日内在数据库中删除该信息。
工作日数余量 · 「三个工作日内」
-/
def check_a75a1106ebe2_37 := remaining .workday 3
theorem rule_a75a1106ebe2_37 (used : Nat) :
    (∃ r : Int, check_a75a1106ebe2_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a75a1106ebe2_37 .workday 2, check_a75a1106ebe2_37 .workday 3, check_a75a1106ebe2_37 .workday 4, check_a75a1106ebe2_37 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文
第三十八条　在失信信息查询期限内，信息主体通过主动履行义务、申请延期、自主解释等方式减少失信损失，消除不利影响的，原失信信息提供单位可以向市公共信用信息服务中心出具信用修复记录的书面证明，市公共信用信息服务平台应当在收到该书面证明之日起的三个工作日内在平台查询界面上删除该失信信息。
工作日数余量 · 「三个工作日内」
-/
def check_a75a1106ebe2_38 := remaining .workday 3
theorem rule_a75a1106ebe2_38 (used : Nat) :
    (∃ r : Int, check_a75a1106ebe2_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a75a1106ebe2_38 .workday 2, check_a75a1106ebe2_38 .workday 3, check_a75a1106ebe2_38 .workday 4, check_a75a1106ebe2_38 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文
第五十六条　本条例自2017年10月1日起施行。
施行日 · 「本条例自2017年10月1日起施行。」
-/
def check_a75a1106ebe2_56 := reached 20171001
theorem rule_a75a1106ebe2_56 (d : Nat) (h : check_a75a1106ebe2_56 d) (later : Nat) (le : d ≤ later) :
    check_a75a1106ebe2_56 later := reached_later h le
example : ¬ check_a75a1106ebe2_56 20170930 ∧ check_a75a1106ebe2_56 20171001 := by
  unfold check_a75a1106ebe2_56 reached
  decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第五十条　违反本条例第十五条规定，制作广播电视节目、举办文艺演出、播出电影、电视剧、广播电视节目时，不遵守国家对有吸毒等违法犯罪行为人员的限制性规定的，由文化综合执法机构责令改正，处十万元以上二十万元以下的罚款。
违反本条例第十五条规定，不遵守国家对有吸毒等违法犯罪行为人员的限制性规定，播出、发布有吸毒等违法犯罪行为的人员代言的商业广告的，由市场监督管理部门责令停止发布广告，并在相应范围内消除影响。知道或者应当知道代言人为有吸毒等违法犯罪行为的人员，仍然播出、发布由其代言的商业广告的，由市场监督管理部门处广告费用一倍以上三倍以下的罚款，广告费用无法计算或者明显偏低的，处十万元以上二十万元以下的罚款；情节严重的，处广告费用三倍以上五倍以下的罚款，广告费用无法计算或者明显偏低的，处二十万元以上一百万元以下的罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_65323869b786_50 := inBand 20000000 100000000
theorem rule_65323869b786_50 (fen : Nat) :
    check_65323869b786_50 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_65323869b786_50 19999999, check_65323869b786_50 20000000, check_65323869b786_50 100000000, check_65323869b786_50 100000001) =
    (false, true, true, false) := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第五十一条　违反本条例第十八条第二款规定，申请生产国家规定的第一类中的药品类易制毒化学品的企业，未在仓储场所等重点区域设置电视监控设施或者未与公安机关建立联网报警装置，导致未及时发现易制毒化学品丢失、被盗、被抢的，由公安机关责令改正，对企业法定代表人给予警告；拒不改正的，对企业处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_65323869b786_51 := inBand 1000000 5000000
theorem rule_65323869b786_51 (fen : Nat) :
    check_65323869b786_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_65323869b786_51 999999, check_65323869b786_51 1000000, check_65323869b786_51 5000000, check_65323869b786_51 5000001) =
    (false, true, true, false) := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第五十七条　违反本条例第三十条规定，房屋出租人、管理人、物业服务企业发现出租房屋内有毒品违法活动，未向公安机关报告的，对个人按照《中华人民共和国治安管理处罚法》的相关规定予以处罚；对单位由公安机关予以警告，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_65323869b786_57 := inBand 1000000 5000000
theorem rule_65323869b786_57 (fen : Nat) :
    check_65323869b786_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_65323869b786_57 999999, check_65323869b786_57 1000000, check_65323869b786_57 5000000, check_65323869b786_57 5000001) =
    (false, true, true, false) := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第五十八条　违反本条例第三十一条第一款规定，三年内有吸毒行为或者解除强制隔离戒毒未满三年，或者长期服用依赖性精神药品成瘾尚未戒除的人员驾驶机动车的，由公安机关进行调查核实，发现有应当注销驾驶证情形的，依法注销驾驶证；驾驶其他交通运输工具的，由相关主管部门按照有关规定处理。
违反本条例第三十一条第三款规定，交通运输企业未建立驾驶人员涉毒筛查制度的，由交通管理部门责令改正，予以警告，处五千元以上二万元以下的罚款；交通运输企业发现驾驶人员有吸毒行为，未责令其停止驾驶并向相关部门报告的，由交通管理部门责令改正，予以警告，处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款，并可以吊销相关许可证。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_65323869b786_58 := inBand 500000 2000000
theorem rule_65323869b786_58 (fen : Nat) :
    check_65323869b786_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_65323869b786_58 499999, check_65323869b786_58 500000, check_65323869b786_58 2000000, check_65323869b786_58 2000001) =
    (false, true, true, false) := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文
第四十九条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_9e25e61ea8fc_49 := reached 20231101
theorem rule_9e25e61ea8fc_49 (d : Nat) (h : check_9e25e61ea8fc_49 d) (later : Nat) (le : d ≤ later) :
    check_9e25e61ea8fc_49 later := reached_later h le
example : ¬ check_9e25e61ea8fc_49 20231031 ∧ check_9e25e61ea8fc_49 20231101 := by
  unfold check_9e25e61ea8fc_49 reached
  decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文
第六十九条　心理咨询机构有下列情形之一的，由卫生计生部门责令改正，给予警告，并处以五千元以上三万元以下的罚款；有违法所得的，没收违法所得；情节严重的，责令暂停三个月以上一年以下执业活动：
（一）违反本条例第二十五条第三款规定，安排不符合从业要求的人员提供心理咨询服务的；
（二）违反本条例第二十六条第一款规定，提供心理咨询服务的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_fa1fa3a5574d_69 := inBand 500000 3000000
theorem rule_fa1fa3a5574d_69 (fen : Nat) :
    check_fa1fa3a5574d_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fa1fa3a5574d_69 499999, check_fa1fa3a5574d_69 500000, check_fa1fa3a5574d_69 3000000, check_fa1fa3a5574d_69 3000001) =
    (false, true, true, false) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文
第七十一条　精神卫生医疗机构及其工作人员有下列情形之一的，由卫生计生部门责令改正，并处以五千元以上三万元以下的罚款；对有关医务人员，责令暂停六个月以上一年以下执业活动；情节严重的，依法吊销有关医务人员的执业证书；主管部门或者所在单位应当对直接负责的主管人员和其他直接责任人员依法给予或者责令给予降低岗位等级、撤职或者开除的处分：
（一）违反本条例第三十二条第一款、第三十七条第二款、第四十二条第二款和第三款规定，安排不符合要求的精神科执业医师进行精神障碍诊断、再次诊断、出具医学诊断证明、医学诊断证明复核的；
（二）违反本条例第四十五条规定，对精神障碍患者进行诊断、再次诊断、出具医学诊断证明、复核、会诊和医学鉴定的；
（三）违反本条例第四十八条第二款规定，未经精神障碍患者或者其监护人书面同意，擅自进行涉及精神障碍患者个人的医学教学、科研等活动的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_fa1fa3a5574d_71 := inBand 500000 3000000
theorem rule_fa1fa3a5574d_71 (fen : Nat) :
    check_fa1fa3a5574d_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fa1fa3a5574d_71 499999, check_fa1fa3a5574d_71 500000, check_fa1fa3a5574d_71 3000000, check_fa1fa3a5574d_71 3000001) =
    (false, true, true, false) := by decide

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文
第五十八条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_37432314a98e_58 := reached 20210701
theorem rule_37432314a98e_58 (d : Nat) (h : check_37432314a98e_58 d) (later : Nat) (le : d ≤ later) :
    check_37432314a98e_58 later := reached_later h le
example : ¬ check_37432314a98e_58 20210630 ∧ check_37432314a98e_58 20210701 := by
  unfold check_37432314a98e_58 reached
  decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第二十二条　公共绿地和含有配套绿化、立体绿化的建设项目，组织该建设项目竣工验收的单位，应当通知市或者区绿化管理部门参加验收。建设单位应当在验收合格之日起十五个工作日内，将公共绿地、立体绿化建设项目的竣工图和验收结果报送市绿化管理部门办理竣工验收备案手续。含有配套绿化的建设项目，统一由建设管理部门办理竣工验收备案手续。
工作日数余量 · 「十五个工作日内」
-/
def check_56ed3d6c96c9_22 := remaining .workday 15
theorem rule_56ed3d6c96c9_22 (used : Nat) :
    (∃ r : Int, check_56ed3d6c96c9_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_56ed3d6c96c9_22 .workday 14, check_56ed3d6c96c9_22 .workday 15, check_56ed3d6c96c9_22 .workday 16, check_56ed3d6c96c9_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第二十八条　建设、养护单位申请迁移树木的，应当提交下列材料：
（一）拟迁移树木的品种、数量、规格、位置、权属人意见等材料。其中，建设项目需要迁移树木的，还应当提交相关用地批文、扩初设计批复；道路拓宽需要迁移树木的，还应当提供道路红线图、综合管线剖面图。
（二）树木迁移方案和技术措施。
迁移下列树木，应当向市绿化管理部门提出申请：
（一）公共绿地上胸径在二十五厘米以上的树木，其他绿地上胸径在四十五厘米以上的树木；
（二）十株以上的行道树。
迁移前款规定以外的树木，应当向区绿化管理部门提出申请。
市和区绿化管理部门应当自受理申请之日起十五个工作日内作出审批决定；不予批准的，应当书面说明理由。
铁路、河道管理范围内树木的迁移，分别由铁路、水务管理部门按照规定审批。经审批同意的，铁路、水务管理部门应当将准予树木迁移的情况告知市绿化管理部门。
树木迁移，施工单位应当在适宜树木生长的季节按照移植技术规程进行。树木迁移后一年内未成活的，建设、养护单位应当补植相应的树木。
工作日数余量 · 「自受理申请之日起十五个工作日内」
-/
def check_56ed3d6c96c9_28 := remaining .workday 15
theorem rule_56ed3d6c96c9_28 (used : Nat) :
    (∃ r : Int, check_56ed3d6c96c9_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_56ed3d6c96c9_28 .workday 14, check_56ed3d6c96c9_28 .workday 15, check_56ed3d6c96c9_28 .workday 16, check_56ed3d6c96c9_28 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第三十条　养护单位申请砍伐树木，应当提交下列材料：
（一）拟砍伐树木的品种、数量、规格、位置、权属人意见；
（二）树木补植计划或者补救措施。
砍伐下列树木，应当向市绿化管理部门提出申请：
（一）公共绿地上的树木和行道树；
（二）其他绿地上十株以上或者胸径在二十五厘米以上的树木。
砍伐前款规定以外的树木，应当向区绿化管理部门提出申请。
市和区绿化管理部门应当自受理申请之日起十五个工作日内作出审批决定；不予批准的，应当书面说明理由。
铁路用地范围内树木的砍伐，由铁路管理部门按照规定审批。
经批准同意砍伐的，申请人应当补植树木或者采取其他补救措施。
工作日数余量 · 「自受理申请之日起十五个工作日内」
-/
def check_56ed3d6c96c9_30 := remaining .workday 15
theorem rule_56ed3d6c96c9_30 (used : Nat) :
    (∃ r : Int, check_56ed3d6c96c9_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_56ed3d6c96c9_30 .workday 14, check_56ed3d6c96c9_30 .workday 15, check_56ed3d6c96c9_30 .workday 16, check_56ed3d6c96c9_30 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第三十二条　建成的绿地不得擅自占用。因城市规划调整或者城市基础设施建设确需占用的，应当向市绿化管理部门提出申请，并提交占用绿地面积、补偿措施、地形图、权属人意见、相关用地批文、扩初设计批复等材料。其中，道路拓宽占用绿地的，还应当提供道路红线图、综合管线剖面图。
市绿化管理部门应当自受理申请之日起二十个工作日内作出审批决定；不予批准的，应当书面说明理由。
占用公共绿地的，应当在所占绿地周边地区补建相应面积的绿地，确不具备补建条件的，应当向市绿化管理部门缴纳绿化补偿费和绿地易地补偿费。绿化补偿费和绿地易地补偿费应当上缴市财政，并专门用于绿化建设、养护和管理。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_56ed3d6c96c9_32 := remaining .workday 20
theorem rule_56ed3d6c96c9_32 (used : Nat) :
    (∃ r : Int, check_56ed3d6c96c9_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_56ed3d6c96c9_32 .workday 19, check_56ed3d6c96c9_32 .workday 20, check_56ed3d6c96c9_32 .workday 21, check_56ed3d6c96c9_32 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第三十七条　禁止下列损坏绿化和绿化设施的行为：
（一）偷盗、践踏、损毁树木花草；
（二）借用树木作为支撑物或者固定物、在树木上悬挂广告牌；
（三）在树旁和绿地内倾倒垃圾或者有害废渣废水、堆放杂物；
（四）在绿地内擅自设置广告、搭建建筑物、构筑物；
（五）在绿地内取土、焚烧；
（六）其他损坏绿化或者绿化设施的行为。
禁止行为 · 「禁止下列损坏绿化和绿化设施的行为：」
-/
def check_56ed3d6c96c9_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_56ed3d6c96c9_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_56ed3d6c96c9_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_56ed3d6c96c9_37, and_assoc]
example : (check_56ed3d6c96c9_37 false false false false false false, check_56ed3d6c96c9_37 false false false false false true, check_56ed3d6c96c9_37 true false false false false false) =
    (false, true, true) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第四十二条　违反本条例第二十三条第五款规定，养护单位未按养护技术标准进行养护的，由市或者区绿化管理部门责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_56ed3d6c96c9_42 := inBand 200000 2000000
theorem rule_56ed3d6c96c9_42 (fen : Nat) :
    check_56ed3d6c96c9_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_56ed3d6c96c9_42 199999, check_56ed3d6c96c9_42 200000, check_56ed3d6c96c9_42 2000000, check_56ed3d6c96c9_42 2000001) =
    (false, true, true, false) := by decide

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文
第四十二条　违反本条例第十八条第四款规定，建设单位明示或者暗示建设工程设计、施工、监理单位违反绿色建筑要求进行设计、施工、监理的，由住房城乡建设管理部门或者其他有关部门按照职责分工责令改正，处二十万元以上五十万元以下的罚款。
违反本条例第二十二条第一款规定，建设单位对绿色建筑专篇内容查验不合格的建设项目出具竣工验收报告的，由住房城乡建设管理部门或者其他有关部门按照职责分工责令改正，处工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_83b95ecc25f1_42 := inBand 20000000 50000000
theorem rule_83b95ecc25f1_42 (fen : Nat) :
    check_83b95ecc25f1_42 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_83b95ecc25f1_42 19999999, check_83b95ecc25f1_42 20000000, check_83b95ecc25f1_42 50000000, check_83b95ecc25f1_42 50000001) =
    (false, true, true, false) := by decide

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文
第四十四条　违反本条例第二十九条第二款规定，相关建筑所有权人或者使用权人未按照要求报送相关数据的，由住房城乡建设管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款；有篡改、伪造数据或者其他弄虚作假行为的，处五万元以上十万元以下的罚款。
违反本条例第二十九条第四款规定，相关建筑所有权人未制定绿色改造方案并予以实施的，由住房城乡建设管理部门责令限期改正；逾期不改正的，处五万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_83b95ecc25f1_44 := inBand 1000000 5000000
theorem rule_83b95ecc25f1_44 (fen : Nat) :
    check_83b95ecc25f1_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_83b95ecc25f1_44 999999, check_83b95ecc25f1_44 1000000, check_83b95ecc25f1_44 5000000, check_83b95ecc25f1_44 5000001) =
    (false, true, true, false) := by decide

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文
第二十三条　单位对卫生行政管理部门的抽查测定结果有异议的，可以在接到测定报告之日起十五日内，向市卫生行政管理部门的监测鉴定委员会申请复核。
日数余量 · 「十五日内」
-/
def check_7e65e32e17f3_23 := remaining .day 15
theorem rule_7e65e32e17f3_23 (used : Nat) :
    (∃ r : Int, check_7e65e32e17f3_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7e65e32e17f3_23 .day 14, check_7e65e32e17f3_23 .day 15, check_7e65e32e17f3_23 .day 16, check_7e65e32e17f3_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文
第二十九条　禁止下列危害航道通航安全的行为：
（一）在航道保护范围内挖土；
（二）在航道岸线外六米范围内堆放容易滑泻的物品；
（三）法律、行政法规禁止的其他行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_3b2b686147cd_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3b2b686147cd_29 (x1 x2 x3 : Bool) :
    check_3b2b686147cd_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3b2b686147cd_29, and_assoc]
example : (check_3b2b686147cd_29 false false false, check_3b2b686147cd_29 false false true, check_3b2b686147cd_29 true false false) =
    (false, true, true) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文
第三十八条　市、区交通行政管理部门和其他有关行政管理部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级主管部门依法给予处分：
（一）未依法履行航道建设、养护、保护等职责的；
（二）未依法审核航道通航条件影响评价的；
（三）未依法调查处理有关危害航道通航安全行为的投诉、举报，致使公共利益受到严重损害的；
（四）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「市、区交通行政管理部门和其他有关行政管理部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级主管部门依法给予处分：」
-/
def check_3b2b686147cd_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3b2b686147cd_38 (x1 x2 x3 x4 : Bool) :
    check_3b2b686147cd_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3b2b686147cd_38, and_assoc]
example : (check_3b2b686147cd_38 false false false false, check_3b2b686147cd_38 false false false true, check_3b2b686147cd_38 true false false false) =
    (false, true, true) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文
第四十条　违反本条例第二十九条规定，在航道保护范围内挖土，在航道岸线外六米范围内堆放容易滑泻的物品的，由市、区交通行政管理部门责令改正，对单位处五千元以上五万元以下罚款；对个人处二百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3b2b686147cd_40 := inBand 500000 5000000
theorem rule_3b2b686147cd_40 (fen : Nat) :
    check_3b2b686147cd_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3b2b686147cd_40 499999, check_3b2b686147cd_40 500000, check_3b2b686147cd_40 5000000, check_3b2b686147cd_40 5000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第四十九条　违反本条例第十四条第二款规定，船舶设置生活垃圾等分类收集容器，不符合本市市容环境卫生管理相关标准的，由城管执法部门责令改正，处三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_9a97b3fe4cc8_49 := inBand 30000 300000
theorem rule_9a97b3fe4cc8_49 (fen : Nat) :
    check_9a97b3fe4cc8_49 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_9a97b3fe4cc8_49 29999, check_9a97b3fe4cc8_49 30000, check_9a97b3fe4cc8_49 300000, check_9a97b3fe4cc8_49 300001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十条　违反本条例第十五条第一款规定，未按照规定接收靠泊船舶水污染物的，由船舶污染防治主管部门责令改正，处二万元以上十万元以下罚款。
违反本条例第十五条第一款规定，未向船方出具符合要求的接收单证的，由船舶污染防治主管部门责令改正，处二千元以上二万元以下罚款。
违反本条例第十五条第三款规定，港口经营人未查看接收单证或者未按照要求记录的，由交通行政管理部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_9a97b3fe4cc8_50 := inBand 2000000 10000000
theorem rule_9a97b3fe4cc8_50 (fen : Nat) :
    check_9a97b3fe4cc8_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9a97b3fe4cc8_50 1999999, check_9a97b3fe4cc8_50 2000000, check_9a97b3fe4cc8_50 10000000, check_9a97b3fe4cc8_50 10000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十一条　违反本条例第十六条第二款规定，船舶污染物接收、转运单位将船舶水污染物移交不具备相应资质的单位处置的，由船舶污染防治主管部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_9a97b3fe4cc8_51 := inBand 500000 5000000
theorem rule_9a97b3fe4cc8_51 (fen : Nat) :
    check_9a97b3fe4cc8_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_9a97b3fe4cc8_51 499999, check_9a97b3fe4cc8_51 500000, check_9a97b3fe4cc8_51 5000000, check_9a97b3fe4cc8_51 5000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十二条　违反本条例第十七条第二款规定，向禁止排放水域排放生活污水、含油污水的，由船舶污染防治主管部门责令改正，处二万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_9a97b3fe4cc8_52 := inBand 2000000 5000000
theorem rule_9a97b3fe4cc8_52 (fen : Nat) :
    check_9a97b3fe4cc8_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_9a97b3fe4cc8_52 1999999, check_9a97b3fe4cc8_52 2000000, check_9a97b3fe4cc8_52 5000000, check_9a97b3fe4cc8_52 5000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十三条　违反本条例第十八条规定，相关船舶在本市长江干流、黄浦江及其他内河通航水域停泊、作业的，由船舶污染防治主管部门责令改正，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_9a97b3fe4cc8_53 := inBand 300000 3000000
theorem rule_9a97b3fe4cc8_53 (fen : Nat) :
    check_9a97b3fe4cc8_53 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_9a97b3fe4cc8_53 299999, check_9a97b3fe4cc8_53 300000, check_9a97b3fe4cc8_53 3000000, check_9a97b3fe4cc8_53 3000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十四条　违反本条例第二十条第一款规定，内河船舶直接通往舷外的生活污水排放管路、阀门未铅封或者盲断的，由船舶污染防治主管部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9a97b3fe4cc8_54 := inBand 100000 1000000
theorem rule_9a97b3fe4cc8_54 (fen : Nat) :
    check_9a97b3fe4cc8_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9a97b3fe4cc8_54 99999, check_9a97b3fe4cc8_54 100000, check_9a97b3fe4cc8_54 1000000, check_9a97b3fe4cc8_54 1000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十五条　违反本条例第二十一条第二款规定，未使用规定的监督管理信息系统或者联单填报不符合要求的，由船舶污染防治主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_9a97b3fe4cc8_55 := inBand 200000 2000000
theorem rule_9a97b3fe4cc8_55 (fen : Nat) :
    check_9a97b3fe4cc8_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9a97b3fe4cc8_55 199999, check_9a97b3fe4cc8_55 200000, check_9a97b3fe4cc8_55 2000000, check_9a97b3fe4cc8_55 2000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十七条　违反本条例第二十八条第一款规定，拒绝向具备受电设施的船舶提供岸电的，由交通行政管理部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_9a97b3fe4cc8_57 := inBand 2000000 10000000
theorem rule_9a97b3fe4cc8_57 (fen : Nat) :
    check_9a97b3fe4cc8_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9a97b3fe4cc8_57 1999999, check_9a97b3fe4cc8_57 2000000, check_9a97b3fe4cc8_57 10000000, check_9a97b3fe4cc8_57 10000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十八条　违反本条例第三十四条第二款规定，未采取措施回收有毒有害气体的，由船舶污染防治主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9a97b3fe4cc8_58 := inBand 1000000 10000000
theorem rule_9a97b3fe4cc8_58 (fen : Nat) :
    check_9a97b3fe4cc8_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9a97b3fe4cc8_58 999999, check_9a97b3fe4cc8_58 1000000, check_9a97b3fe4cc8_58 10000000, check_9a97b3fe4cc8_58 10000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十九条　违反本条例第四十条第二款规定，在本市内河通航水域或者海洋自然保护区等特别保护区域使用消油剂的，由船舶污染防治主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9a97b3fe4cc8_59 := inBand 1000000 5000000
theorem rule_9a97b3fe4cc8_59 (fen : Nat) :
    check_9a97b3fe4cc8_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9a97b3fe4cc8_59 999999, check_9a97b3fe4cc8_59 1000000, check_9a97b3fe4cc8_59 5000000, check_9a97b3fe4cc8_59 5000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第六十二条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_9a97b3fe4cc8_62 := reached 20230301
theorem rule_9a97b3fe4cc8_62 (d : Nat) (h : check_9a97b3fe4cc8_62 d) (later : Nat) (le : d ≤ later) :
    check_9a97b3fe4cc8_62 later := reached_later h le
example : ¬ check_9a97b3fe4cc8_62 20230228 ∧ check_9a97b3fe4cc8_62 20230301 := by
  unfold check_9a97b3fe4cc8_62 reached
  decide

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文
第四十一条　违反本条例第十五条规定，用水单位未履行相关义务的，由水务部门责令限期改正，并按照下列规定予以处理：
（一）未按照要求进行水平衡测试的，处一万元以上五万元以下的罚款；
（二）未按照要求备案，逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_00e95d6e8d64_41 := inBand 1000000 5000000
theorem rule_00e95d6e8d64_41 (fen : Nat) :
    check_00e95d6e8d64_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_00e95d6e8d64_41 999999, check_00e95d6e8d64_41 1000000, check_00e95d6e8d64_41 5000000, check_00e95d6e8d64_41 5000001) =
    (false, true, true, false) := by decide

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文
第四十二条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_00e95d6e8d64_42 := reached 20251101
theorem rule_00e95d6e8d64_42 (d : Nat) (h : check_00e95d6e8d64_42 d) (later : Nat) (le : d ≤ later) :
    check_00e95d6e8d64_42 later := reached_later h le
example : ¬ check_00e95d6e8d64_42 20251031 ∧ check_00e95d6e8d64_42 20251101 := by
  unfold check_00e95d6e8d64_42 reached
  decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文
第六十九条　违反本条例第二十四条规定，无偿或者低价向本单位职工提供能源或者对能源消费实行包费制的，由市或者区相关行政管理部门责令限期改正；逾期不改正的，处以五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_0ed908e1adff_69 := inBand 5000000 20000000
theorem rule_0ed908e1adff_69 (fen : Nat) :
    check_0ed908e1adff_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0ed908e1adff_69 4999999, check_0ed908e1adff_69 5000000, check_0ed908e1adff_69 20000000, check_0ed908e1adff_69 20000001) =
    (false, true, true, false) := by decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文
第七十条　违反本条例第二十八条规定，从事节能咨询、设计、评估、检测、审计、认证等服务的机构提供虚假信息的，由市或者区相关行政管理部门责令改正，没收违法所得，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0ed908e1adff_70 := inBand 5000000 10000000
theorem rule_0ed908e1adff_70 (fen : Nat) :
    check_0ed908e1adff_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0ed908e1adff_70 4999999, check_0ed908e1adff_70 5000000, check_0ed908e1adff_70 10000000, check_0ed908e1adff_70 10000001) =
    (false, true, true, false) := by decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文
第七十一条　违反本条例第五十条规定，重点用能单位未按规定报送能源利用状况报告或者报告内容不实的，由市相关行政管理部门责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0ed908e1adff_71 := inBand 1000000 5000000
theorem rule_0ed908e1adff_71 (fen : Nat) :
    check_0ed908e1adff_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0ed908e1adff_71 999999, check_0ed908e1adff_71 1000000, check_0ed908e1adff_71 5000000, check_0ed908e1adff_71 5000001) =
    (false, true, true, false) := by decide

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文
第五十四条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_0b9a2e7e1cb4_54 := reached 20250301
theorem rule_0b9a2e7e1cb4_54 (d : Nat) (h : check_0b9a2e7e1cb4_54 d) (later : Nat) (le : d ≤ later) :
    check_0b9a2e7e1cb4_54 later := reached_later h le
example : ¬ check_0b9a2e7e1cb4_54 20250228 ∧ check_0b9a2e7e1cb4_54 20250301 := by
  unfold check_0b9a2e7e1cb4_54 reached
  decide

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文
第三十五条　违反本条例第二十一条规定，定量包装商品未按照规定真实、清晰地标注商品的净含量的，或者净含量的规格、数列选择不符合国家规定的，责令其停止生产，限期改正；逾期不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_65e3201e740e_35 := inBand 100000 1000000
theorem rule_65e3201e740e_35 (fen : Nat) :
    check_65e3201e740e_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_65e3201e740e_35 99999, check_65e3201e740e_35 100000, check_65e3201e740e_35 1000000, check_65e3201e740e_35 1000001) =
    (false, true, true, false) := by decide

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文
第三十七条　违反本条例第二十七条规定，向社会出具检测数据的检测机构未经计量认证的，责令其停止相关活动，限期改正，没收违法所得，并可处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_65e3201e740e_37 := inBand 100000 1000000
theorem rule_65e3201e740e_37 (fen : Nat) :
    check_65e3201e740e_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_65e3201e740e_37 99999, check_65e3201e740e_37 100000, check_65e3201e740e_37 1000000, check_65e3201e740e_37 1000001) =
    (false, true, true, false) := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文
第四十一条　禁止下列危害轨道交通设施的行为：
（一）非紧急状态下动用紧急或者安全装置；
（二）损坏车辆、轨道、路基等设施和隧道、高架、车站及其附属设施；
（三）干扰机电设备和通信信号系统；
（四）损坏轨道交通设施的其他行为。
禁止行为 · 「禁止下列危害轨道交通设施的行为：」
-/
def check_a0188ff8101d_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a0188ff8101d_41 (x1 x2 x3 x4 : Bool) :
    check_a0188ff8101d_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a0188ff8101d_41, and_assoc]
example : (check_a0188ff8101d_41 false false false false, check_a0188ff8101d_41 false false false true, check_a0188ff8101d_41 true false false false) =
    (false, true, true) := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文
第四十八条　违反本条例规定，轨道交通企业有下列行为之一的，由市交通行政管理部门按照下列规定予以处罚：
（一）违反第十四条规定，轨道交通建设不符合运营功能配置规范的，未配置安全可靠的运营、服务设施或者未建设完善的安全监测和施救保障系统的，责令限期改正，处二万元以上二十万元以下罚款。
（二）违反第十六条、第三十六条规定，未管理和维护好轨道交通设施的，责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
（三）违反第十七条规定，未按照国家有关标准和本市有关规定设置、维护轨道交通导向标志、安全标志等运营服务标志的，责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
（四）违反第二十条、第二十一条规定，未按规定公布或者告示有关事项，或者未按要求向乘客提供信息服务的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
（五）违反第二十二条规定，未按规定采取管理措施的，责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
（六）违反第二十四条规定，有关工作人员无证上岗或者工作人员未规范服务的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
（七）违反第二十五条规定，在禁止设置区域内设置商业网点或者设置、维护广告设施、商业网点不符合规定的，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_a0188ff8101d_48 := inBand 2000000 20000000
theorem rule_a0188ff8101d_48 (fen : Nat) :
    check_a0188ff8101d_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a0188ff8101d_48 1999999, check_a0188ff8101d_48 2000000, check_a0188ff8101d_48 20000000, check_a0188ff8101d_48 20000001) =
    (false, true, true, false) := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文
第五十条　违反本条例第三十八条第一款规定，未经同意或者未按照同意的作业方案在安全保护区内作业的，由市交通行政管理部门责令限期改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_a0188ff8101d_50 := inBand 2000000 20000000
theorem rule_a0188ff8101d_50 (fen : Nat) :
    check_a0188ff8101d_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a0188ff8101d_50 1999999, check_a0188ff8101d_50 2000000, check_a0188ff8101d_50 20000000, check_a0188ff8101d_50 20000001) =
    (false, true, true, false) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第二十六条　现场发现的道路交通违法行为，公安机关未当场作出行政处罚决定的，应当出具《道路交通安全违法行为处理通知书》或者《公安交通管理行政强制措施凭证》。当事人应当在接到上述通知书、凭证之日起十五日内接受调查、处理。当事人逾期未接受调查、处理，违法事实清楚的，公安机关可以依法作出行政处罚决定。
日数余量 · 「十五日内」
-/
def check_6554fedcb342_26 := remaining .day 15
theorem rule_6554fedcb342_26 (used : Nat) :
    (∃ r : Int, check_6554fedcb342_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6554fedcb342_26 .day 14, check_6554fedcb342_26 .day 15, check_6554fedcb342_26 .day 16, check_6554fedcb342_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第二十八条　公安机关应当为单位和个人查询道路交通违法、机动车驾驶证审验、变更机动车登记信息等提供便利。
机动车所有人、管理人和驾驶人应当经常查询车辆或者其本人交通安全记录；登记的通讯地址、电话等联系方式发生变更的，应当在变更之日起三十日内向公安机关备案。
日数余量 · 「三十日内」
-/
def check_6554fedcb342_28 := remaining .day 30
theorem rule_6554fedcb342_28 (used : Nat) :
    (∃ r : Int, check_6554fedcb342_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6554fedcb342_28 .day 29, check_6554fedcb342_28 .day 30, check_6554fedcb342_28 .day 31, check_6554fedcb342_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第四十三条　本市道路停车泊位的设置实行总量控制，并建立道路停车泊位动态调整机制。本市外环线以内一般不再新增全天性道路停车泊位，逐步减少现有全天性道路停车泊位。本市外环线以内，有下列情形之一的，可以设置时段性道路停车泊位：
（一）停车泊位与停车需求矛盾突出的住宅小区，其周边道路具备夜间等时段性停车条件的；
（二）停车需求集中但现有停车资源无法满足的中小学、幼儿园和医院，其周边道路条件允许的；
（三）夜间停车需求集中但现有停车资源无法满足的商业街区，其周边道路条件允许的；
（四）停车资源严重不足区域的人行道范围内，条件允许且不影响行人正常行走的。
任一情形 · 「本市外环线以内，有下列情形之一的，可以设置时段性道路停车泊位：」
-/
def check_6554fedcb342_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6554fedcb342_43 (x1 x2 x3 x4 : Bool) :
    check_6554fedcb342_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6554fedcb342_43, and_assoc]
example : (check_6554fedcb342_43 false false false false, check_6554fedcb342_43 false false false true, check_6554fedcb342_43 true false false false) =
    (false, true, true) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第五十八条　有下列情形之一的，相关信息纳入本市公共信用信息服务平台：
（一）实施严重道路交通违法行为，依法被处以暂扣机动车驾驶证、吊销机动车驾驶证、拘留等行政处罚的；
（二）由他人替代记分、替代他人记分或者介绍替代记分的；
（三）发生交通事故后逃逸的；
（四）一年内有五次以上道路交通违法逾期不履行处罚决定的。
任一情形 · 「有下列情形之一的，相关信息纳入本市公共信用信息服务平台：」
-/
def check_6554fedcb342_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6554fedcb342_58 (x1 x2 x3 x4 : Bool) :
    check_6554fedcb342_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6554fedcb342_58, and_assoc]
example : (check_6554fedcb342_58 false false false false, check_6554fedcb342_58 false false false true, check_6554fedcb342_58 true false false false) =
    (false, true, true) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第七十三条　违反本条例第十三条第三款规定，擅自设置交通标志、标线等交通设施的，由交通行政管理部门、城管执法部门以及公安机关依据各自职责处二百元以上二千元以下罚款，并责令立即恢复原状，拒不恢复的代为恢复，所需费用由违法行为人承担。
违反本条例第十七条规定，未遵守横跨道路的管道、横幅设置规定的，由公安机关责令改正，对个人处二百元以上一千元以下罚款，或者对单位处二千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_6554fedcb342_73 := inBand 20000 200000
theorem rule_6554fedcb342_73 (fen : Nat) :
    check_6554fedcb342_73 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_6554fedcb342_73 19999, check_6554fedcb342_73 20000, check_6554fedcb342_73 200000, check_6554fedcb342_73 200001) =
    (false, true, true, false) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第七十四条　违反本条例第十九条第一款规定，非机动车未按规定注册登记的，由公安机关处五十元以上二百元以下罚款；其他通行工具未按规定注册登记的，由公安机关处一百元以上一千元以下罚款。
违反本条例第二十三条第一款规定，销售未纳入产品目录的电动自行车、残疾人机动（电动）轮椅车的，由工商行政管理部门处五千元以上五万元以下罚款。
违反本条例第二十三条第三款规定，使用伪造、变造的非机动车号牌、行车执照或者使用其他非机动车的号牌、行车执照的，由公安机关处二百元以上一千元以下罚款。
违反本条例第二十四条第二款规定，教练员酒后教练机动车的，由公安机关处五百元以上三千元以下罚款，并处暂扣六个月机动车驾驶证，情节严重的，并处吊销机动车驾驶证。
违反本条例第二十五条第二款规定，由他人替代记分的，由公安机关处五百元以上二千元以下罚款；替代他人记分的，由公安机关处一千元以上五千元以下罚款，情节严重的，并处暂扣一个月以上三个月以下机动车驾驶证；介绍替代记分的，由公安机关处二千元以上二万元以下罚款。替代他人记分或者介绍替代记分有违法所得的，没收违法所得。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_6554fedcb342_74 := inBand 5000 20000
theorem rule_6554fedcb342_74 (fen : Nat) :
    check_6554fedcb342_74 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6554fedcb342_74 4999, check_6554fedcb342_74 5000, check_6554fedcb342_74 20000, check_6554fedcb342_74 20001) =
    (false, true, true, false) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第七十五条　违反本条例有关机动车通行管理规定的下列行为，由公安机关依据下列规定处罚：
（一）违反本条例第三十条第二款、第三十二条规定，未遵守以通知、决定等方式明示的交通管理措施，未遵守城市快速路限行规定的，处二十元以上二百元以下罚款；
（二）违反本条例第三十四条第（二）项、第（四）项规定，驾驶机动车一次连续变换两条车道，在高速公路上行驶时超过座位数搭载乘客的，处警告或者五十元以上二百元以下罚款；
（三）违反本条例第三十七条规定，在配有安全带的座位就座时未使用安全带的，对机动车乘坐人处警告或者二十元以上五十元以下罚款；
（四）违反本条例第三十一条、第四十六条第三款规定，驾驶机动车未遵守交通标志、标线指示的，依据违反交通标志、标线的规定处罚；
（五）违反本条例第四十七条规定，现场发现机动车违法临时停车的，公安机关可以口头警告，令其立即驶离，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处二十元以上二百元以下罚款，并可以将该机动车拖移至不妨碍交通的地点或者公安机关指定的地点停放；
（六）违反本条例第四十七条规定，交通技术监控设备记录机动车违法临时停车的，公安机关设置的警示牌、电子标识等给予的警告或者推送的即时信息视为警告、令其立即驶离，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处二十元以上二百元以下罚款。
违反本条例第三十四条第（四）项规定，公共汽（电）车在高速公路上行驶时超过座位数搭载乘客的，由交通行政管理部门对车辆单位处五百元以上五千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_6554fedcb342_75 := inBand 5000 20000
theorem rule_6554fedcb342_75 (fen : Nat) :
    check_6554fedcb342_75 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6554fedcb342_75 4999, check_6554fedcb342_75 5000, check_6554fedcb342_75 20000, check_6554fedcb342_75 20001) =
    (false, true, true, false) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第七十六条　违反本条例第三十五条第一款第（四）项、第四十五条第二款规定，驾驶残疾人机动（电动）轮椅车未随身携带本市残疾人证，在道路上停放非机动车未使用非机动车道路停放点的，由公安机关处警告或者二十元以上五十元以下罚款。
违反本条例第三十五条第一款第（五）项规定，驾驶残疾人机动（电动）轮椅车载人或者驾驶其他非机动车违反国家和本市有关规定载人的，由公安机关处二十元以上五十元以下罚款；驾驶非机动车从事客运活动的，按照有关规定处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_6554fedcb342_76 := inBand 100000 500000
theorem rule_6554fedcb342_76 (fen : Nat) :
    check_6554fedcb342_76 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6554fedcb342_76 99999, check_6554fedcb342_76 100000, check_6554fedcb342_76 500000, check_6554fedcb342_76 500001) =
    (false, true, true, false) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第七十八条　违反本条例第五十九条第一款规定，机关、企业、事业单位、社会组织未履行交通安全管理义务的，由公安机关或者交通行政管理部门责令改正，必要时可以责令停业整顿；造成重大交通事故的，处二千元以上一万元以下罚款；造成特大交通事故的，处一万元以上十万元以下罚款；对交通安全专职人员和其他直接责任人员，处警告或者二百元以上一千元以下罚款。
违反本条例第五十九条第三款规定，运输建筑垃圾、工程渣土的车辆未按照核定的路线、时间运输建筑垃圾、工程渣土的，责令改正，对驾驶人处五十元以上二百元以下罚款，可以并处暂扣一个月以上三个月以下机动车驾驶证；对车辆单位处五百元以上二千元以下罚款。
违反本条例第六十条规定，提供召车信息的服务商未向交通行政管理部门提供客运服务驾驶人和车辆信息的，由交通行政管理部门责令改正，处三万元以上十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6554fedcb342_78 := inBand 200000 1000000
theorem rule_6554fedcb342_78 (fen : Nat) :
    check_6554fedcb342_78 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6554fedcb342_78 199999, check_6554fedcb342_78 200000, check_6554fedcb342_78 1000000, check_6554fedcb342_78 1000001) =
    (false, true, true, false) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文
第六条　从事机动车综合性能检测、公共停车场（库）经营的，应当在取得营业执照后十五日内，向市运输管理处或者所在地的区道路运输管理机构备案。
日数余量 · 「十五日内」
-/
def check_2306ce51d710_6 := remaining .day 15
theorem rule_2306ce51d710_6 (used : Nat) :
    (∃ r : Int, check_2306ce51d710_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2306ce51d710_6 .day 14, check_2306ce51d710_6 .day 15, check_2306ce51d710_6 .day 16, check_2306ce51d710_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文
第十四条　本市对客运班线实行有期限经营，经营期限为四年到八年。市运输管理处应当根据班线客运经营者的资质条件、服务质量等确定相应的经营期限。
班线客运经营者依法取得客运班线经营权后，应当在一百二十日内正式营运。超过规定期限六十日未营运的，视为放弃客运班线经营权。
客运班线经营期限届满需要延续经营的，班线客运经营者应当在届满六十日前向原审批机关提出申请。
日数余量 · 「一百二十日内」
-/
def check_2306ce51d710_14 := remaining .day 120
theorem rule_2306ce51d710_14 (used : Nat) :
    (∃ r : Int, check_2306ce51d710_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 120 :=
  remaining_iff .day 120 used
example : (check_2306ce51d710_14 .day 119, check_2306ce51d710_14 .day 120, check_2306ce51d710_14 .day 121, check_2306ce51d710_14 .workday 120) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文
第三十五条　违反本条例第十七条第二款规定，在市野生动物栖息地内从事开挖取土、阻断水源等破坏野生动物栖息地行为的，由野生动物保护主管部门责令限期改正或者责令采取其他补救措施；逾期不改正或者未采取其他补救措施的，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
违反本条例第十七条第二款规定，在市野生动物栖息地内破坏、损毁有关保护、监测和科普等设施设备的，由野生动物保护主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_60f84f94d5f0_35 := inBand 100000 1000000
theorem rule_60f84f94d5f0_35 (fen : Nat) :
    check_60f84f94d5f0_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_60f84f94d5f0_35 99999, check_60f84f94d5f0_35 100000, check_60f84f94d5f0_35 1000000, check_60f84f94d5f0_35 1000001) =
    (false, true, true, false) := by decide

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文
第三十六条　违反本条例第二十四条第三款规定，人工繁育地方重点保护野生动物未按照要求备案，或者终止人工繁育活动未报送野生动物处置方案的，由野生动物保护主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
违反本条例第二十四条第四款规定，在禁设区域设立陆生野生动物人工繁育场所的，由野生动物保护主管部门责令关闭场所，并处一千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_60f84f94d5f0_36 := inBand 50000 200000
theorem rule_60f84f94d5f0_36 (fen : Nat) :
    check_60f84f94d5f0_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_60f84f94d5f0_36 49999, check_60f84f94d5f0_36 50000, check_60f84f94d5f0_36 200000, check_60f84f94d5f0_36 200001) =
    (false, true, true, false) := by decide

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文
第三十七条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_60f84f94d5f0_37 := reached 20231001
theorem rule_60f84f94d5f0_37 (d : Nat) (h : check_60f84f94d5f0_37 d) (later : Nat) (le : d ≤ later) :
    check_60f84f94d5f0_37 later := reached_later h le
example : ¬ check_60f84f94d5f0_37 20230930 ∧ check_60f84f94d5f0_37 20231001 := by
  unfold check_60f84f94d5f0_37 reached
  decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文
第三十九条　违反本条例第十七条第一款规定，未经同意或者未签订安全协议，在铁路线路安全保护区内从事相关活动，或者违反保证铁路安全的相关标准和施工安全规范，影响铁路运输安全的，由铁路安全监管部门责令改正，可以处十万元以下罚款。
违反本条例第十七条第二款规定，作业单位未按照要求备案的，由铁路安全监管部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3e5067337c17_39 := inBand 1000000 3000000
theorem rule_3e5067337c17_39 (fen : Nat) :
    check_3e5067337c17_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3e5067337c17_39 999999, check_3e5067337c17_39 1000000, check_3e5067337c17_39 3000000, check_3e5067337c17_39 3000001) =
    (false, true, true, false) := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文
第四十条　违反本条例第十九条规定，施工单位未按照规定停止施工、采取相应的安全处置措施的，由铁路安全监管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3e5067337c17_40 := inBand 1000000 5000000
theorem rule_3e5067337c17_40 (fen : Nat) :
    check_3e5067337c17_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3e5067337c17_40 999999, check_3e5067337c17_40 1000000, check_3e5067337c17_40 5000000, check_3e5067337c17_40 5000001) =
    (false, true, true, false) := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文
第四十一条　违反本条例第二十条、第二十七条规定，实施危害铁路安全的行为的，由公安机关责令改正，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3e5067337c17_41 := inBand 1000000 5000000
theorem rule_3e5067337c17_41 (fen : Nat) :
    check_3e5067337c17_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3e5067337c17_41 999999, check_3e5067337c17_41 1000000, check_3e5067337c17_41 5000000, check_3e5067337c17_41 5000001) =
    (false, true, true, false) := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文
第四十二条　有下列情形之一的，相关信息依法纳入本市公共信用信息服务平台：
（一）擅自在铁路线路安全保护区内从事相关活动被依法处罚的；
（二）违反安全防护距离有关规定，在铁路线路两侧建造、设立生产、加工、储存或者销售易燃、易爆或者放射性物品等危险物品的场所、仓库的；
（三）实施严重危害铁路运营安全的其他行为的。
任一情形 · 「有下列情形之一的，相关信息依法纳入本市公共信用信息服务平台：」
-/
def check_3e5067337c17_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3e5067337c17_42 (x1 x2 x3 : Bool) :
    check_3e5067337c17_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3e5067337c17_42, and_assoc]
example : (check_3e5067337c17_42 false false false, check_3e5067337c17_42 false false true, check_3e5067337c17_42 true false false) =
    (false, true, true) := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文
第四十六条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_3e5067337c17_46 := reached 20210301
theorem rule_3e5067337c17_46 (d : Nat) (h : check_3e5067337c17_46 d) (later : Nat) (le : d ≤ later) :
    check_3e5067337c17_46 later := reached_later h le
example : ¬ check_3e5067337c17_46 20210228 ∧ check_3e5067337c17_46 20210301 := by
  unfold check_3e5067337c17_46 reached
  decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文
第四十九条　违反本条例规定，有下列行为之一的，由水行政主管部门责令限期改正，可以处二千元以上二万元以下罚款，情节严重的，可以处二万元以上五万元以下罚款：
（一）新建防汛工程设施，未经验收或者虽经验收但不符合防汛安全和运行条件而擅自投入使用的；
（二）未按照规定进行防汛工程设施养护、运行的；
（三）投入使用的防汛工程设施，未按照规定进行安全鉴定的；
（四）地下公共工程未进行防汛影响专项论证的；
（五）未按照规定预先降低河道、排水管道的水位的。
任一情形 · 「违反本条例规定，有下列行为之一的，由水行政主管部门责令限期改正，可以处二千元以上二万元以下罚款，情节严重的，可以处二万元以上五万元以下罚款：」
-/
def check_80cb2a349fed_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_80cb2a349fed_49 (x1 x2 x3 x4 x5 : Bool) :
    check_80cb2a349fed_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_80cb2a349fed_49, and_assoc]
example : (check_80cb2a349fed_49 false false false false false, check_80cb2a349fed_49 false false false false true, check_80cb2a349fed_49 true false false false false) =
    (false, true, true) := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文
第五十一条　违反本条例规定，危害防汛墙安全的，由水行政主管部门责令改正，可以处五千元以上五万元以下罚款。
违反本条例规定，利用防汛墙岸段从事装卸作业，不按照防汛要求对防汛墙进行加固或者改造的，由水行政主管部门责令限期改正，可以处一万元以上五万元以下罚款；逾期不改正的，由水行政主管部门责令停止作业，并可代为加固或者改造防汛墙，所需费用由违法者承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_80cb2a349fed_51 := inBand 500000 5000000
theorem rule_80cb2a349fed_51 (fen : Nat) :
    check_80cb2a349fed_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_80cb2a349fed_51 499999, check_80cb2a349fed_51 500000, check_80cb2a349fed_51 5000000, check_80cb2a349fed_51 5000001) =
    (false, true, true, false) := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文
第五十二条　违反本条例规定，危害海塘安全的，由水行政主管部门责令改正，可以处五百元以上五千元以下罚款，情节严重的，可以处五千元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_80cb2a349fed_52 := inBand 50000 500000
theorem rule_80cb2a349fed_52 (fen : Nat) :
    check_80cb2a349fed_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_80cb2a349fed_52 49999, check_80cb2a349fed_52 50000, check_80cb2a349fed_52 500000, check_80cb2a349fed_52 500001) =
    (false, true, true, false) := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文
第五十四条　违反本条例规定，工程设施建设方案未经水行政主管部门审查同意，在河道管理范围内建设跨河、穿河、穿堤、临河的工程设施的，责令停止违法行为，补办审查同意或者审查批准手续；工程设施建设严重影响防汛的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由建设单位承担；影响防汛但尚可采取补救措施的，责令限期采取补救措施，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_80cb2a349fed_54 := inBand 1000000 10000000
theorem rule_80cb2a349fed_54 (fen : Nat) :
    check_80cb2a349fed_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_80cb2a349fed_54 999999, check_80cb2a349fed_54 1000000, check_80cb2a349fed_54 10000000, check_80cb2a349fed_54 10000001) =
    (false, true, true, false) := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第十五条　集体协商双方的任何一方均可以向对方以书面形式提出进行集体协商的建议。另一方在收到集体协商建议书之日起十五日内应当给予书面答复，拒绝集体协商的，应当有正当的理由。
集体协商的任何一方因下列事项向对方提出集体协商建议的，另一方不得拒绝或者拖延：
（一）需要裁减人员二十人以上或者裁减不足二十人但占企业职工总数百分之十以上的；
（二）劳动纠纷导致群体性停工、上访的；
（三）生产过程中发现存在重大事故隐患或者职业危害的。
日数余量 · 「十五日内」
-/
def check_1a6e6038a7bd_15 := remaining .day 15
theorem rule_1a6e6038a7bd_15 (used : Nat) :
    (∃ r : Int, check_1a6e6038a7bd_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1a6e6038a7bd_15 .day 14, check_1a6e6038a7bd_15 .day 15, check_1a6e6038a7bd_15 .day 16, check_1a6e6038a7bd_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第十七条　集体协商双方在正式协商前应当进行下列准备工作：
（一）自双方同意集体协商之日起十五日内产生协商代表，并书面告知对方；
（二）协商确定集体协商的时间、地点；
（三）搜集与本次集体协商议题有关的情况和资料；
（四）听取各有关方面对本次集体协商的意见和建议；
（五）了解与集体协商议题有关的法律、法规和其他有关规定；
（六）草拟集体协商议题的解决方案；
（七）其他需要准备的工作。
日数余量 · 「自双方同意集体协商之日起十五日内」
-/
def check_1a6e6038a7bd_17 := remaining .day 15
theorem rule_1a6e6038a7bd_17 (used : Nat) :
    (∃ r : Int, check_1a6e6038a7bd_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1a6e6038a7bd_17 .day 14, check_1a6e6038a7bd_17 .day 15, check_1a6e6038a7bd_17 .day 16, check_1a6e6038a7bd_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第二十三条　集体合同草案经职工代表大会或者全体职工讨论通过后，由职工一方的首席代表将讨论通过的情况书面告知企业一方。企业自收到书面告知之日起十日内，负责将集体合同报送市或者区、县人力资源社会保障部门。
企业报送集体合同时，应当提交下列材料：
（一）由协商双方首席代表签署的集体合同文本；
（二）协商双方及其代表的基本情况；
（三）集体协商过程的情况说明；
（四）职工代表大会或者全体职工讨论通过集体合同草案情况的报告。
人力资源社会保障部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效。
日数余量 · 「自收到书面告知之日起十日内」
-/
def check_1a6e6038a7bd_23 := remaining .day 10
theorem rule_1a6e6038a7bd_23 (used : Nat) :
    (∃ r : Int, check_1a6e6038a7bd_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1a6e6038a7bd_23 .day 9, check_1a6e6038a7bd_23 .day 10, check_1a6e6038a7bd_23 .day 11, check_1a6e6038a7bd_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第十九条　下列非机动车可以上道路行驶：
（一）经本市公安机关登记上牌的电动自行车、残疾人机动（电动）轮椅车、人力三轮车；
（二）符合国家标准的自行车、残疾人手摇轮椅车；
（三）市人民政府规定可以通行的其他非机动车。
新购车辆应当登记上牌的，驾驶人可以持购车凭证在购车后十五日内临时通行。
禁止前两款规定以外的其他非机动车上道路行驶。
日数余量 · 「十五日内」
-/
def check_6ce655c35f24_19 := remaining .day 15
theorem rule_6ce655c35f24_19 (used : Nat) :
    (∃ r : Int, check_6ce655c35f24_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6ce655c35f24_19 .day 14, check_6ce655c35f24_19 .day 15, check_6ce655c35f24_19 .day 16, check_6ce655c35f24_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第三十条　本市对互联网租赁自行车实行总量调控。
市交通管理部门应当根据城市空间承载能力、停放设施资源、出行需求特征等因素，建立互联网租赁自行车总量调控管理机制。
市交通管理部门负责建立互联网租赁自行车行业信息服务平台，会同公安、城管执法等部门实施互联网租赁自行车服务质量评价制度，并根据评价结果，对互联网租赁自行车运营企业的车辆投放数量进行动态调整。
互联网租赁自行车运营企业应当遵循总量调控和动态调整机制要求，有序投放和回收车辆。符合总量调控要求在本市初次投放或者新增投放车辆的，互联网租赁自行车运营企业应当在投放运营前三十日，向市交通管理部门备案车辆投放方案，并按照要求提交相关基本信息。按照动态调整机制要求回收车辆的，互联网租赁自行车运营企业应当自收到市交通管理部门通知之日起三十日内，完成相关车辆回收工作。
互联网租赁自行车运营企业应当在投放运营或者回收车辆时，按照要求将投放运营或者回收车辆的信息数据同步传输至互联网租赁自行车行业信息服务平台。
日数余量 · 「自行车运营企业应当自收到市交通管理部门通知之日起三十日内」
-/
def check_6ce655c35f24_30 := remaining .day 30
theorem rule_6ce655c35f24_30 (used : Nat) :
    (∃ r : Int, check_6ce655c35f24_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6ce655c35f24_30 .day 29, check_6ce655c35f24_30 .day 30, check_6ce655c35f24_30 .day 31, check_6ce655c35f24_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第四十二条　违反本条例第十二条规定，从事拼装、加装、改装非机动车经营性活动或者销售拼装、加装、改装的非机动车的，由市场监管部门处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_6ce655c35f24_42 := inBand 500000 5000000
theorem rule_6ce655c35f24_42 (fen : Nat) :
    check_6ce655c35f24_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6ce655c35f24_42 499999, check_6ce655c35f24_42 500000, check_6ce655c35f24_42 5000000, check_6ce655c35f24_42 5000001) =
    (false, true, true, false) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第四十三条　违反本条例第十三条第一款、第十六条、第十九条第三款、第二十条第三款规定，驾驶无号牌的非机动车上道路行驶，专用号牌电动自行车未按规定进行安全技术检查，驾驶禁止通行的非机动车上道路行驶，或者未按规定使用悬挂专用号牌的电动自行车的，由公安机关处五十元以上二百元以下罚款。
违反本条例第二十条第一款、第二十一条第一款、第二十二条、第二十七条第一款有关非机动车号牌使用、通行、停放等管理规定的，由公安机关处警告或者二十元以上五十元以下罚款。
违反本条例第二十条第二款规定，伪造、变造或者使用伪造、变造的非机动车号牌，或者使用其他车辆的非机动车号牌的，由公安机关处二百元以上五百元以下罚款；情节严重的，处五百元以上一千元以下罚款。
违反本条例第二十一条第二款规定，驾驶加装动力装置的自行车、人力三轮车上道路行驶的，由公安机关责令改正，处五十元罚款；驾驶其他拼装、加装、改装的非机动车上道路行驶的，由公安机关责令改正，处五十元以上二百元以下罚款。
公安机关实施上述行政处罚，应当坚持处罚与教育相结合，对于情节轻微的非机动车道路交通违法行为，给予教育、口头警告后放行。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_6ce655c35f24_43 := inBand 2000 5000
theorem rule_6ce655c35f24_43 (fen : Nat) :
    check_6ce655c35f24_43 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_6ce655c35f24_43 1999, check_6ce655c35f24_43 2000, check_6ce655c35f24_43 5000, check_6ce655c35f24_43 5001) =
    (false, true, true, false) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第四十四条　违反本条例第二十九条第一款规定，私拉电线和插座为电动自行车及其蓄电池充电的，由城管执法部门责令改正，可处五十元以上二百元以下罚款。
违反本条例第二十九条第二款规定的，按照下列规定处理：
（一）在建筑物首层门厅、共用走道、楼梯间、楼道等共用部位违规停放、放置电动自行车及其蓄电池，或者为电动自行车及其蓄电池充电的，由城管执法部门按照《上海市住宅物业管理规定》的有关规定处理；
（二）在疏散通道、安全出口、消防车通道及其两侧影响通行的区域违规停放、放置电动自行车及其蓄电池，或者为电动自行车及其蓄电池充电的，由消防救援机构按照《中华人民共和国消防法》的有关规定处理；
（三）在人员密集场所室内区域违规停放、放置电动自行车及其蓄电池，或者为电动自行车及其蓄电池充电的，由消防救援机构对人员密集场所责令改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；
（四）在居住建筑的室内区域违规停放、放置电动自行车及其蓄电池，或者为电动自行车及其蓄电池充电的，由城管执法部门责令改正，可处二百元以上五百元以下罚款。
违反本条例第二十九条第三款规定，携带电动自行车或者其蓄电池进入电梯轿厢的，由城管执法部门、消防救援机构按照职责分工，处二百元以上五百元以下罚款。
违反本条例第二十九条第一款、第二款、第三款规定，过失引起火灾，尚不构成犯罪的，按照《中华人民共和国消防法》的有关规定予以处罚；构成犯罪的，依法追究刑事责任；造成他人人身损害或者财产损失的，依法承担民事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_6ce655c35f24_44 := inBand 5000 20000
theorem rule_6ce655c35f24_44 (fen : Nat) :
    check_6ce655c35f24_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6ce655c35f24_44 4999, check_6ce655c35f24_44 5000, check_6ce655c35f24_44 20000, check_6ce655c35f24_44 20001) =
    (false, true, true, false) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第四十五条　违反本条例第三十条第四款、第五款规定，互联网租赁自行车运营企业未按规定备案、投放运营或者回收车辆，或者未按要求向互联网租赁自行车行业信息服务平台传输信息数据的，由交通管理部门责令改正，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
违反本条例第三十一条第二款规定，互联网租赁自行车运营企业对违规停放的车辆未及时清理的，由城管执法部门责令改正，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
违反本条例第三十二条规定，使用电动自行车从事快递、外卖等网约配送活动的企业未按规定履行交通安全管理义务的，由公安机关或者邮政管理、市场监管部门责令改正，处一万元以上十万元以下罚款；拒不改正或者造成交通事故致人死亡且负主要责任以上的，处十万元以上五十万元以下罚款，并可责令停业整顿；对交通安全专职人员或者其他直接责任人员，由公安机关处警告或者二百元以上一千元以下罚款。驾驶人因执行工作任务发生交通事故，造成人身损害、财产损失的，其所属的使用电动自行车从事快递、外卖等网约配送活动的企业依法承担相应的责任。
违反本条例第三十七条第一款规定，非机动车生产者、销售者未按规定处置属于危险废物的废旧电池的，由生态环境部门依据相关法律规定作出处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6ce655c35f24_45 := inBand 1000000 10000000
theorem rule_6ce655c35f24_45 (fen : Nat) :
    check_6ce655c35f24_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6ce655c35f24_45 999999, check_6ce655c35f24_45 1000000, check_6ce655c35f24_45 10000000, check_6ce655c35f24_45 10000001) =
    (false, true, true, false) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第四十八条　违反本条例规定，相关行政管理部门有下列行为之一的，由其上级机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分：
（一）不依法履行非机动车生产、销售监督管理职责，不依法查处违法生产、销售非机动车行为的；
（二）不依法履行非机动车登记、通行管理职责，不依法查处非机动车违法通行行为的；
（三）不依法履行非机动车停放、充电安全管理职责，不依法查处非机动车违法停放、充电行为的；
（四）无法定依据或者违反法定程序执法的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，相关行政管理部门有下列行为之一的，由其上级机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_6ce655c35f24_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6ce655c35f24_48 (x1 x2 x3 x4 x5 : Bool) :
    check_6ce655c35f24_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6ce655c35f24_48, and_assoc]
example : (check_6ce655c35f24_48 false false false false false, check_6ce655c35f24_48 false false false false true, check_6ce655c35f24_48 true false false false false) =
    (false, true, true) := by decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文
第十四条　市、区政府应当加强对财政政策的管理，在其制定的地方重大财政政策发布前，应当向本级人大常委会报告；地方重大财政政策发布后，应当及时报本级人大常委会备案。
市、区政府财政部门制定的重大财政收支政策文件应当在发布后的十五日内送本级人大财经委、人大常委会预算工委。
日数余量 · 「十五日内」
-/
def check_9b22b1f1488f_14 := remaining .day 15
theorem rule_9b22b1f1488f_14 (used : Nat) :
    (∃ r : Int, check_9b22b1f1488f_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9b22b1f1488f_14 .day 14, check_9b22b1f1488f_14 .day 15, check_9b22b1f1488f_14 .day 16, check_9b22b1f1488f_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文
第四十九条　市、区人大常委会批准本级决算后，政府财政部门应当在二十日内向本级各部门批复决算，同时将批复的部门决算送本级人大财经委、人大常委会预算工委。
市、区政府应当及时汇总下一级政府的决算，报上一级政府和本级人大常委会备案。上级政府对报送备案的决算认为同法律、行政法规相抵触或者不适当，需要撤销批准该项决算的决议的，应当提请本级人大常委会审议决定。
日数余量 · 「二十日内」
-/
def check_9b22b1f1488f_49 := remaining .day 20
theorem rule_9b22b1f1488f_49 (used : Nat) :
    (∃ r : Int, check_9b22b1f1488f_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_9b22b1f1488f_49 .day 19, check_9b22b1f1488f_49 .day 20, check_9b22b1f1488f_49 .day 21, check_9b22b1f1488f_49 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第五十一条　禁止在食用农产品生产经营活动中从事下列行为：
（一）使用国家禁止使用的农业投入品；
（二）超范围或者超剂量使用国家限制使用的农业投入品；
（三）收获、屠宰、捕捞未达到安全间隔期、休药期的食用农产品；
（四）对畜禽、畜禽产品灌注水或者其他物质；
（五）在食用农产品生产、销售、贮存和运输过程中添加可能危害人体健康的物质；
（六）法律、法规、规章规定的其他禁止行为。
禁止行为 · 「禁止在食用农产品生产经营活动中从事下列行为：」
-/
def check_aabc3adf7d85_51 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_aabc3adf7d85_51 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_aabc3adf7d85_51 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_aabc3adf7d85_51, and_assoc]
example : (check_aabc3adf7d85_51 false false false false false false, check_aabc3adf7d85_51 false false false false false true, check_aabc3adf7d85_51 true false false false false false) =
    (false, true, true) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第五十四条　网络食品经营者应当依法取得食品生产经营许可，并按照规定在自建交易网站首页或者网络食品交易第三方平台经营活动主页面的醒目位置，公示其电子营业执照、食品生产经营许可电子证书、从业人员健康证明、食品安全量化分级管理等信息。相关信息应当完整、真实、清晰，发生变化的，应当在十日内更新。
鼓励入网餐饮服务提供者在自建交易网站首页或者网络食品交易第三方平台经营活动主页面的醒目位置，以视频形式实时公开食品加工制作现场。网络食品交易第三方平台应当为入网餐饮服务提供者以视频形式实时公开食品加工制作现场提供技术支持。
日数余量 · 「十日内」
-/
def check_aabc3adf7d85_54 := remaining .day 10
theorem rule_aabc3adf7d85_54 (used : Nat) :
    (∃ r : Int, check_aabc3adf7d85_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_aabc3adf7d85_54 .day 9, check_aabc3adf7d85_54 .day 10, check_aabc3adf7d85_54 .day 11, check_aabc3adf7d85_54 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第五十九条　食品生产加工小作坊从事食品生产加工活动，应当具备下列条件：
（一）有与生产加工的食品品种、数量相适应的生产加工场所，环境整洁，并与有毒、有害场所以及其他污染源保持规定的安全距离；
（二）有与生产加工的食品品种、数量相适应的生产加工和卫生、污水及废弃物处理设备或者设施；
（三）有保证食品安全的规章制度；
（四）有合理的设备布局和工艺流程。
全部条件 · 「食品生产加工小作坊从事食品生产加工活动，应当具备下列条件：」
-/
def check_aabc3adf7d85_59 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_aabc3adf7d85_59 (x1 x2 x3 x4 : Bool) :
    check_aabc3adf7d85_59 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_aabc3adf7d85_59, and_assoc]
example : (check_aabc3adf7d85_59 true true true true, check_aabc3adf7d85_59 true true true false, check_aabc3adf7d85_59 false true true true) =
    (true, false, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第八十七条　任何组织或者个人发现食品生产经营中的违法行为，可以通过网络、电话等渠道向市场监督管理、农业农村等部门投诉、举报。
市场监督管理、农业农村等部门接到投诉、举报，对属于本部门职责的，应当受理并在法定期限内及时答复、核实、处理；对不属于本部门职责的，应当在两个工作日内移交有权处理的部门，并书面通知投诉、举报人。有权处理的部门应当在法定期限内及时处理，不得推诿；属于食品安全事故的，应当依法进行处置。
有关部门应当对举报人的信息予以保密，保护举报人的合法权益；对举报经查证属实、为查处食品安全违法案件提供线索和证据的举报人，按照有关规定给予奖励。
工作日数余量 · 「两个工作日内」
-/
def check_aabc3adf7d85_87 := remaining .workday 2
theorem rule_aabc3adf7d85_87 (used : Nat) :
    (∃ r : Int, check_aabc3adf7d85_87 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_aabc3adf7d85_87 .workday 1, check_aabc3adf7d85_87 .workday 2, check_aabc3adf7d85_87 .workday 3, check_aabc3adf7d85_87 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第九十一条　违反本条例第三十四条规定，有下列情形之一的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证或者准许生产证：
（一）提供食品和食用农产品贮存、运输服务的经营者，未依法查验相关文件，并留存其复印件，或者未按照规定做好进出库记录、运输记录的；
（二）贮存、运输、陈列有特殊温度、湿度控制要求的食品和食用农产品的，未进行全程温度、湿度监控的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_aabc3adf7d85_91 := inBand 500000 5000000
theorem rule_aabc3adf7d85_91 (fen : Nat) :
    check_aabc3adf7d85_91 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_aabc3adf7d85_91 499999, check_aabc3adf7d85_91 500000, check_aabc3adf7d85_91 5000000, check_aabc3adf7d85_91 5000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第九十二条　违反本条例第二十三条规定，食品生产经营者向下列生产经营者采购食品、食品添加剂用于生产经营的，由市场监督管理部门没收违法采购和生产经营的食品、食品添加剂，并处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证或者准许生产证：
（一）未依法取得相关许可证件或者相关许可证件超过有效期限的生产经营者；
（二）超出许可类别和经营项目从事生产经营活动的生产经营者。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_aabc3adf7d85_92 := inBand 500000 5000000
theorem rule_aabc3adf7d85_92 (fen : Nat) :
    check_aabc3adf7d85_92 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_aabc3adf7d85_92 499999, check_aabc3adf7d85_92 500000, check_aabc3adf7d85_92 5000000, check_aabc3adf7d85_92 5000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第九十三条　违反本条例第二十四条第一款规定，生产经营下列食品、食品添加剂的，由市场监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证或者准许生产证：
（一）以有毒有害动植物为原料的食品；
（二）以废弃食用油脂加工制作的食品；
（三）市人民政府为防病和控制重大食品安全风险等特殊需要明令禁止生产经营的食品、食品添加剂。
小型餐饮服务提供者违反本条例第二十四条第一款规定，生产经营禁止生产经营的食品的，由市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处一万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，吊销许可证或者告知乡镇人民政府、街道办事处注销临时备案。
明知从事前数款规定的违法行为，仍为其提供生产经营场所或者其他条件的，由市场监督管理部门责令停止违法行为，没收违法所得，并处十万元以上二十万元以下罚款。
违反本条例第二十四条第二款规定，使用禁止生产经营的食品、食品添加剂、食品相关产品作为原料，用于食品、食品添加剂、食品相关产品生产经营的，由市场监督管理部门没收违法所得和违法生产经营的食品、食品添加剂、食品相关产品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂、食品相关产品货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证或者准许生产证。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_aabc3adf7d85_93 := inBand 10000000 15000000
theorem rule_aabc3adf7d85_93 (fen : Nat) :
    check_aabc3adf7d85_93 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_aabc3adf7d85_93 9999999, check_aabc3adf7d85_93 10000000, check_aabc3adf7d85_93 15000000, check_aabc3adf7d85_93 15000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第九十五条　违反本条例第二十七条、第三十一条、第三十二条、第三十六条、第三十九条规定，有下列情形之一的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证或者准许生产证：
（一）高风险食品生产经营企业未建立并执行主要原料和食品供应商检查评价制度的；
（二）食品生产经营者未按照规定培训、考核关键环节操作人员及其他相关从业人员的；
（三）食品生产经营者的负责人、食品安全管理人员、关键环节操作人员及其他相关从业人员监督抽查考核不合格的；
（四）食品生产经营者安排未取得健康证明或者患有国务院卫生行政部门制定的规定中的疾病的人员从事直接接触入口食品工作的；
（五）食品生产经营者未按照规定执行食品生产经营场所卫生规范制度，从业人员未保持着装清洁的；
（六）大型超市卖场、中央厨房、集体用餐配送单位未按照规定做好抽样检验及相关记录的；
（七）餐饮服务提供者向消费者提供不符合有关食品安全标准和要求的餐具、饮具的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_aabc3adf7d85_95 := inBand 500000 5000000
theorem rule_aabc3adf7d85_95 (fen : Nat) :
    check_aabc3adf7d85_95 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_aabc3adf7d85_95 499999, check_aabc3adf7d85_95 500000, check_aabc3adf7d85_95 5000000, check_aabc3adf7d85_95 5000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第九十六条　违反本条例第三十三条第一款规定，食品生产经营者委托不符合要求的企业生产食品的，由市场监督管理部门责令限期改正，没收违法所得和违法生产的食品；违法生产的食品货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证。
违反本条例第三十三条第三款规定，受委托企业未在受委托生产的食品的标签中标明有关信息的，由市场监督管理部门责令改正，给予警告；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_aabc3adf7d85_96 := inBand 500000 5000000
theorem rule_aabc3adf7d85_96 (fen : Nat) :
    check_aabc3adf7d85_96 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_aabc3adf7d85_96 499999, check_aabc3adf7d85_96 500000, check_aabc3adf7d85_96 5000000, check_aabc3adf7d85_96 5000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第九十七条　违反本条例第三十五条规定，食用农产品批发交易市场、标准化菜市场未执行相关规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；造成严重后果的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_aabc3adf7d85_97 := inBand 500000 5000000
theorem rule_aabc3adf7d85_97 (fen : Nat) :
    check_aabc3adf7d85_97 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_aabc3adf7d85_97 499999, check_aabc3adf7d85_97 500000, check_aabc3adf7d85_97 5000000, check_aabc3adf7d85_97 5000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第九十八条　违反本条例第四十一条第一款第一项规定，安排未依法取得健康证明的配送人员从事餐饮配送服务的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款。
违反本条例第四十一条第一款第二项、第三项和第四项规定，从事餐饮配送服务有下列情形之一的，由市场监督管理部门责令改正，给予警告；拒不改正的，责令停产停业，处五千元以上五万元以下罚款；情节严重的，吊销许可证：
（一）配送膳食的箱（包）未予专用，或者未定期进行清洁、消毒的；
（二）不符合保证食品安全所需的温度等特殊要求的；
（三）未使用符合食品安全标准的餐具、饮具、容器和包装材料。
违反本条例第四十一条第二款规定，餐饮服务提供者对配送的直接入口食品，未使用封签或者未使用具备封签功能的食品包装物予以封口的，由市场监督管理部门责令改正；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第五十六条规定，从事网络交易食品配送的网络食品经营者、网络食品交易第三方平台提供者、物流配送企业未遵守本条例第四十一条规定的，由市场监督管理部门按照本条第一款、第二款的规定进行处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_aabc3adf7d85_98 := inBand 20000 50000
theorem rule_aabc3adf7d85_98 (fen : Nat) :
    check_aabc3adf7d85_98 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_aabc3adf7d85_98 19999, check_aabc3adf7d85_98 20000, check_aabc3adf7d85_98 50000, check_aabc3adf7d85_98 50001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第九十九条　违反本条例第四十二条第三款规定，在食品展销会上经营散装生食水产品或者散装熟食卤味的，由区市场监督管理部门处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_aabc3adf7d85_99 := inBand 500000 5000000
theorem rule_aabc3adf7d85_99 (fen : Nat) :
    check_aabc3adf7d85_99 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_aabc3adf7d85_99 499999, check_aabc3adf7d85_99 500000, check_aabc3adf7d85_99 5000000, check_aabc3adf7d85_99 5000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第一百条　违反本条例第四十五条第二款、第三款规定，小型餐饮服务提供者未依法取得食品经营许可或者未办理临时备案从事食品经营活动的，由市场监督管理部门没收违法所得、违法经营的食品和用于违法经营的工具、设备、原料等物品；违法经营的食品货值金额不足一万元的，并处一万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
明知从事前款规定的违法行为，仍为其提供生产经营场所或者其他条件的，由市场监督管理部门责令停止违法行为，没收违法所得，并处五万元以上十万元以下罚款。
除本条第一款和本条例第九十三条第二款、第一百零六条第二款规定情形外，小型餐饮服务提供者从事食品经营活动不符合食品安全法律、法规、规章和标准要求的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证或者告知所在地乡镇人民政府、街道办事处，由其注销临时备案。
小型餐饮服务提供者违反环境保护、房屋管理、消防安全、市容环境卫生管理等法律、法规、规章规定的，由相关部门依法进行处理，并将信息告知所在地的乡镇人民政府、街道办事处，由其注销临时备案。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_aabc3adf7d85_100 := inBand 1000000 5000000
theorem rule_aabc3adf7d85_100 (fen : Nat) :
    check_aabc3adf7d85_100 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_aabc3adf7d85_100 999999, check_aabc3adf7d85_100 1000000, check_aabc3adf7d85_100 5000000, check_aabc3adf7d85_100 5000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第一百零一条　违反本条例第五十一条规定，在食用农产品生产经营活动中，有下列行为之一的，由农业农村部门、市场监督管理部门按照各自职责，责令停止违法行为，没收违法所得、违法生产经营的食用农产品和用于违法生产经营的工具、设备等物品，并对没收的食用农产品进行无害化处理；违法生产经营的食用农产品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证：
（一）对畜禽、畜禽产品灌注水或者其他物质；
（二）在食用农产品生产、销售、贮存和运输过程中添加可能危害人体健康的物质。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_aabc3adf7d85_101 := inBand 5000000 10000000
theorem rule_aabc3adf7d85_101 (fen : Nat) :
    check_aabc3adf7d85_101 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_aabc3adf7d85_101 4999999, check_aabc3adf7d85_101 5000000, check_aabc3adf7d85_101 10000000, check_aabc3adf7d85_101 10000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第一百零五条　违反本条例第二十四条、第六十五条、第六十六条、第六十七条规定，食品摊贩经营禁止生产经营的食品，不符合经营条件和要求，或者未按照规定保留相关票据凭证的，由区市场监督管理部门责令改正，给予警告；拒不改正的，处五十元以上五百元以下罚款；对不符合食品安全标准和要求的食品，应当予以没收；情节严重的，告知乡镇人民政府、街道办事处注销登记。
区市场监督管理部门可以暂扣食品摊贩经营的符合食品安全标准和要求的食品以及与违法行为有关的工具，要求其在规定期限内到指定地点接受处理。区市场监督管理部门对暂扣的食品与相关工具应当妥善保管，并在食品摊贩接受处理后及时返还。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_aabc3adf7d85_105 := inBand 5000 50000
theorem rule_aabc3adf7d85_105 (fen : Nat) :
    check_aabc3adf7d85_105 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_aabc3adf7d85_105 4999, check_aabc3adf7d85_105 5000, check_aabc3adf7d85_105 50000, check_aabc3adf7d85_105 50001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第一百零六条　违反本条例第六十九条规定，食品生产经营者造成食物中毒等食品安全事故的，由市场监督管理部门没收违法所得、违法生产经营的食品以及用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证或者准许生产证。
小型餐饮服务提供者、食品摊贩造成食物中毒等食品安全事故的，由市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处一万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，吊销许可证或者告知乡镇人民政府、街道办事处注销临时备案、登记。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_aabc3adf7d85_106 := inBand 5000000 10000000
theorem rule_aabc3adf7d85_106 (fen : Nat) :
    check_aabc3adf7d85_106 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_aabc3adf7d85_106 4999999, check_aabc3adf7d85_106 5000000, check_aabc3adf7d85_106 10000000, check_aabc3adf7d85_106 10000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第一百零八条　违反本条例第八十三条规定，取得食品、食品添加剂、食品相关产品生产许可的生产企业、取得准许生产证的食品生产加工小作坊以及取得食品经营许可的经营企业，在许可有效期内连续停止生产经营一年以上，恢复生产经营前未向所在地的区市场监督管理部门报告的，由区市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证或者准许生产证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_aabc3adf7d85_108 := inBand 500000 5000000
theorem rule_aabc3adf7d85_108 (fen : Nat) :
    check_aabc3adf7d85_108 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_aabc3adf7d85_108 499999, check_aabc3adf7d85_108 500000, check_aabc3adf7d85_108 5000000, check_aabc3adf7d85_108 5000001) =
    (false, true, true, false) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第一百一十一条　违反本条例规定，拒绝、阻挠、干涉有关部门、机构及其工作人员依法开展食品安全监督检查事故调查处理、流行病学调查、风险监测和风险评估的，由有关主管部门按照各自职责分工责令停产停业，并处二千元以上五万元以下罚款；情节严重的，吊销许可证；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_aabc3adf7d85_111 := inBand 200000 5000000
theorem rule_aabc3adf7d85_111 (fen : Nat) :
    check_aabc3adf7d85_111 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_aabc3adf7d85_111 199999, check_aabc3adf7d85_111 200000, check_aabc3adf7d85_111 5000000, check_aabc3adf7d85_111 5000001) =
    (false, true, true, false) := by decide

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文
第二十七条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令停止违法行为，限期改正，并按照下列规定进行处罚：
（一）违反本条例第十条第二款规定，移动或者损毁饮用水水源保护区界标或者警示标志的，处一万元以上二万元以下的罚款。
（二）违反本条例第十二条第一款第三项、第四项规定，设置固体废物贮存、堆放场所或者设置畜禽养殖场、养殖小区的，报请同级人民政府责令限期拆除；逾期不拆除的，可以代为拆除，所需费用由违法行为人承担。
（三）违反本条例第十二条第一款第六项、第七项、第八项、第十一项，第十四条第一款第三项规定，从事污染饮用水水源活动的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法行为人承担。
（四）违反本条例第十二条第一款第十项规定，从事投饵养殖、逾期不改正的，可以报请同级人民政府责令限期拆除，并可以处五万元以上十万元以下的罚款。
（五）违反本条例第十四条第一款第二项规定，设置危险废物、生活垃圾堆放场所或者处置场所的，报请同级人民政府责令限期拆除；逾期不拆除的，可以代为拆除，所需费用由违法行为人承担。
（六）违反本条例第十四条第一款第四项规定，向水体排放含重金属、病原体、油类、酸碱类污水等有毒有害物质的，责令限期采取治理措施，消除污染，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法行为人承担。
（七）违反本条例第十四条第一款第五项规定，堆放、倾倒和填埋固体废物的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法行为人承担。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_7cffcf441d6c_27 := inBand 1000000 2000000
theorem rule_7cffcf441d6c_27 (fen : Nat) :
    check_7cffcf441d6c_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_7cffcf441d6c_27 999999, check_7cffcf441d6c_27 1000000, check_7cffcf441d6c_27 2000000, check_7cffcf441d6c_27 2000001) =
    (false, true, true, false) := by decide

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文
第三十条　违反本条例第十二条第一款第五项规定，进行危险品水上过驳作业的，由海事行政管理部门责令改正，并可以处二万元以上十万元以下的罚款。
违反本条例第十二条第一款第九项规定，冲洗船舶甲板或者向水体排放船舶洗舱水、压舱水的，由海事行政管理部门责令停止违法行为，并可以处二万元以上五万元以下的罚款。
违反本条例第十九条第一款规定，船舶在青草沙饮用水水源、陈行饮用水水源、崇明东风西沙饮用水水源一级保护区水域航行或者停泊的，由交通运输主管部门或者海事管理机构按照职责责令驶离该区域，并处二万元以上二十万元以下罚款。违反本条例第十九条第一款、第二款规定，运输相关危险化学品或者危险废物（除废矿物油以外）的船舶在禁止航行的区域航行或者停泊的，由交通运输主管部门或者海事管理机构按照职责责令改正，没收违法所得，并处二十万元以上二百万元以下罚款，对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；情节严重的，责令停业整顿，或者吊销相关许可证。
违反本条例第十九条第三款、第四款规定，未按规定向海事行政管理部门报告或者未按规定配备相关设施设备的，由海事行政管理部门责令改正，并可以处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_7cffcf441d6c_30 := inBand 2000000 5000000
theorem rule_7cffcf441d6c_30 (fen : Nat) :
    check_7cffcf441d6c_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_7cffcf441d6c_30 1999999, check_7cffcf441d6c_30 2000000, check_7cffcf441d6c_30 5000000, check_7cffcf441d6c_30 5000001) =
    (false, true, true, false) := by decide

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文
第四十八条　滨水公共空间内禁止下列行为：
（一）损坏安全标识和指示标识、水上救助器材、公共艺术品等设施；
（二）非机动车进入非市政道路的漫步道、跑步道；
（三）带动力的非机动车、人力三轮车进入非市政道路的骑行道；
（四）沿岸捕捞；
（五）擅自设摊经营、兜售物品；
（六）涂写、刻画，张贴、散发小广告；
（七）晾晒影响市容的物品；
（八）法律、法规规定的影响公共秩序、公共安全、市容环境等的其他禁止行为。
禁止行为 · 「滨水公共空间内禁止下列行为：」
-/
def check_4eb9d9312d05_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4eb9d9312d05_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4eb9d9312d05_48 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4eb9d9312d05_48, and_assoc]
example : (check_4eb9d9312d05_48 false false false false false false false false, check_4eb9d9312d05_48 false false false false false false false true, check_4eb9d9312d05_48 true false false false false false false false) =
    (false, true, true) := by decide

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文
第五十六条　违反本条例第四十七条规定，开展垂钓、放风筝、烧烤、跳广场舞、滑板、轮滑、无人机飞行活动不符合特定区域、时间段或者活动秩序要求的，由城管执法部门或者镇人民政府、街道办事处按照职责责令改正；拒不改正的，处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_4eb9d9312d05_56 := inBand 5000 50000
theorem rule_4eb9d9312d05_56 (fen : Nat) :
    check_4eb9d9312d05_56 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_4eb9d9312d05_56 4999, check_4eb9d9312d05_56 5000, check_4eb9d9312d05_56 50000, check_4eb9d9312d05_56 50001) =
    (false, true, true, false) := by decide

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文
第五十九条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_4eb9d9312d05_59 := reached 20220101
theorem rule_4eb9d9312d05_59 (d : Nat) (h : check_4eb9d9312d05_59 d) (later : Nat) (le : d ≤ later) :
    check_4eb9d9312d05_59 later := reached_later h le
example : ¬ check_4eb9d9312d05_59 20211231 ∧ check_4eb9d9312d05_59 20220101 := by
  unfold check_4eb9d9312d05_59 reached
  decide

end LocalLaw.Supplement
