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

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文
第十九条　在山体保护范围内禁止下列行为：
（一）擅自改变山体用途性质或者超出批准范围占用山体的；
（二）擅自开山采石、探矿采矿的；
（三）擅自挖砂取土、毁林开荒种植农作物等破坏山体植被的；
（四）擅自倾倒、堆放、丢弃建筑渣土等废弃物的；
（五）乱砍滥伐林木的；
（六）乱搭乱建建筑物的；
（七）违法排放污染物的；
（八）擅自移动、损毁山体保护标志的；
（九）未取得建设工程规划许可证或者违反建设工程规划许可证规定进行建设的；
（十）其他对山体生态环境构成破坏的行为。
禁止行为 · 「在山体保护范围内禁止下列行为：」
-/
def check_7adbee12c46d_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_7adbee12c46d_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_7adbee12c46d_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_7adbee12c46d_19, and_assoc]
example : (check_7adbee12c46d_19 false false false false false false false false false false, check_7adbee12c46d_19 false false false false false false false false false true, check_7adbee12c46d_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第二十二条　市人民代表大会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_e85621a53e60_22 := remaining .day 15
theorem rule_e85621a53e60_22 (used : Nat) :
    (∃ r : Int, check_e85621a53e60_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e85621a53e60_22 .day 14, check_e85621a53e60_22 .day 15, check_e85621a53e60_22 .day 16, check_e85621a53e60_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第四十二条　常务委员会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_e85621a53e60_42 := remaining .day 15
theorem rule_e85621a53e60_42 (used : Nat) :
    (∃ r : Int, check_e85621a53e60_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e85621a53e60_42 .day 14, check_e85621a53e60_42 .day 15, check_e85621a53e60_42 .day 16, check_e85621a53e60_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第四十六条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。常务委员会的法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。法规解释的公布适用本条例第五章有关规定。
日数余量 · 「自公布之日起三十日内」
-/
def check_e85621a53e60_46 := remaining .day 30
theorem rule_e85621a53e60_46 (used : Nat) :
    (∃ r : Int, check_e85621a53e60_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e85621a53e60_46 .day 29, check_e85621a53e60_46 .day 30, check_e85621a53e60_46 .day 31, check_e85621a53e60_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第十三条　建设单位在办理商品房预售许可或者现房销售备案前，应当采取招投标方式公开选聘前期物业服务人；投标人少于三个或者住宅面积不超过三万平方米的，经房屋主管部门批准，可以采取协议方式选聘。
建设单位应当与选聘的物业服务人签订前期物业服务合同，自合同签订之日起十五日内向房屋主管部门备案。前期物业服务合同期限届满前，业主委员会或者业主与新物业服务人签订的物业服务合同生效的，前期物业服务合同终止。
房屋主管部门应当在前期物业服务合同备案后十五日内通过物业管理综合信息平台，将建设工程规划许可证和红线图标明的共用部位、共用设施设备资料推送至街道办事处、乡镇人民政府。共用部位、共用设施设备配建平面图应当作为房屋销售合同附件，告知房产买受人。
日数余量 · 「自合同签订之日起十五日内」
-/
def check_2c1429b4073b_13 := remaining .day 15
theorem rule_2c1429b4073b_13 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2c1429b4073b_13 .day 14, check_2c1429b4073b_13 .day 15, check_2c1429b4073b_13 .day 16, check_2c1429b4073b_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第十四条　建设单位应当严格按照规划要求和合同约定完成物业配套设施建设，向业主和前期物业服务人交付权属明确、资料完整、质量合格、功能完备、配套齐全的物业。
物业交付使用十五日前，建设单位应当在房屋主管部门的指导监督下，与前期物业服务人完成物业共用部位、共用设施设备的承接查验，并移交承接查验资料，签订承接查验协议。对于承接查验发现的问题，建设单位应当在签订承接查验协议之日起三十日内自行或者委托前期物业服务人整改。承接查验协议应当作为前期物业服务合同的补充内容，向业主公开。物业承接查验应当邀请业主代表参加。
房屋主管部门应当通知物业所在地街道办事处、乡镇人民政府派员参加。物业承接查验双方不得通过恶意串通，伪造有关文件、资料，隐瞒共用部位、共用设施设备不符合约定或者规定情形等方式，损害业主利益。
前期物业服务人应当自承接查验完成之日起三十日内向房屋主管部门备案。
房屋承接查验管理办法由市房屋主管部门制定。
日数余量 · 「自承接查验完成之日起三十日内」
-/
def check_2c1429b4073b_14 := remaining .day 30
theorem rule_2c1429b4073b_14 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2c1429b4073b_14 .day 29, check_2c1429b4073b_14 .day 30, check_2c1429b4073b_14 .day 31, check_2c1429b4073b_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第十七条　符合首次业主大会会议召开条件的，建设单位应当在三十日内书面报告区、县（市）房屋主管部门，业主也可以向区、县（市）房屋主管部门提出书面报告。建设单位、业主均未提出申请的，市房屋主管部门应当将符合首次业主大会会议召开条件的住宅小区书面通知所在地的区房屋主管部门。
区、县（市）房屋主管部门收到书面报告或者通知的，应当在五个工作日内书面通知街道办事处、乡镇人民政府。街道办事处、乡镇人民政府应当在收到通知之日起三十日内组织成立业主大会会议筹备组，并自筹备组成立之日起六十日内组织召开首次业主大会会议。
工作日数余量 · 「五个工作日内」
-/
def check_2c1429b4073b_17 := remaining .workday 5
theorem rule_2c1429b4073b_17 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2c1429b4073b_17 .workday 4, check_2c1429b4073b_17 .workday 5, check_2c1429b4073b_17 .workday 6, check_2c1429b4073b_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第十八条　筹备组由街道党工委、办事处或者乡镇党委、人民政府和业主、居（村）民委员会、建设单位的代表组成，其中业主代表人数比例不低于二分之一。筹备组由五至十一人单数组成，组长由街道党工委、办事处或者乡镇党委、人民政府的代表担任。
筹备组应当自成立之日起三日内，将成员名单在物业区域内显著位置公示，公示时间不得少于七日，可以同时通过电子信息技术的方式告知全体业主。业主对成员名单有异议的，由街道办事处、乡镇人民政府协调解决。
首次业主大会会议的筹备经费由建设单位按照物业区域总建筑面积每平方米零点二元且总额不低于一万元、不高于五万元的标准承担；老旧住宅小区首次业主大会会议的筹备经费由县（市、区）人民政府承担。
日数余量 · 「自成立之日起三日内」
-/
def check_2c1429b4073b_18 := remaining .day 3
theorem rule_2c1429b4073b_18 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2c1429b4073b_18 .day 2, check_2c1429b4073b_18 .day 3, check_2c1429b4073b_18 .day 4, check_2c1429b4073b_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第二十一条　业主委员会由业主大会选举产生，由五至十一人单数组成，每届任期不超过五年，可以连选连任。业主委员会应当自选举产生之日起七日内召开首次会议，推选业主委员会主任和副主任。
业主委员会可以设立候补委员，人数不得超过委员人数的二分之一，与委员一并选举。候补委员可以列席业主委员会会议，不具有表决权。业主委员会任期内出现缺员时，由候补委员按照选举得票数顺序递补。
业主大会可以根据业主委员会委员的工作情况，决定给予其适当补贴。业主大会可以授权业主委员会聘请专职人员承担日常事务，明确其工作职责和薪酬标准。
日数余量 · 「自选举产生之日起七日内」
-/
def check_2c1429b4073b_21 := remaining .day 7
theorem rule_2c1429b4073b_21 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2c1429b4073b_21 .day 6, check_2c1429b4073b_21 .day 7, check_2c1429b4073b_21 .day 8, check_2c1429b4073b_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第二十三条　业主委员会委员、候补委员应当由遵纪守法、公正廉洁、热心公益事业、责任心强的业主担任，其候选人可以由业主自荐、十名以上业主联名推荐，或者由社区（村）党组织、居（村）民委员会推荐。
业主委员会应当自选举产生之日起三十日内，将业主大会决议和业主委员会委员、候补委员名单向房屋主管部门和街道办事处、乡镇人民政府备案。业主委员会应当每年向业主大会述职。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_2c1429b4073b_23 := remaining .day 30
theorem rule_2c1429b4073b_23 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2c1429b4073b_23 .day 29, check_2c1429b4073b_23 .day 30, check_2c1429b4073b_23 .day 31, check_2c1429b4073b_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第二十六条　业主委员会任期届满六十日前，应当组织召开业主大会会议，完成换届选举。逾期未完成的，街道办事处、乡镇人民政府应当组织召开业主大会会议完成换届选举。
业主委员会自任期届满之日起十日内，应当将其保管的印章、档案资料、财务资料以及其他属于业主共有的财物，移交给新一届业主委员会。新一届业主委员会未产生的，移交给居（村）民委员会代管。
业主委员会委员职务在任期内终止的，应当自职务终止之日起三日内将其保管的前款所列财物移交业主委员会。
违反前款规定拒不移交的，街道办事处、乡镇人民政府应当责令其移交，公安机关应当依法协助。
日数余量 · 「自任期届满之日起十日内」
-/
def check_2c1429b4073b_26 := remaining .day 10
theorem rule_2c1429b4073b_26 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2c1429b4073b_26 .day 9, check_2c1429b4073b_26 .day 10, check_2c1429b4073b_26 .day 11, check_2c1429b4073b_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第二十七条　业主大会、业主委员会作出的决定对业主具有法律约束力，并应当自作出之日起三日内在物业区域内显著位置公布，公布期限不少于三十日。
业主有权查阅业主大会会议、业主委员会会议资料、记录，有权就涉及自身利益的事项向业主委员会提出询问，业主委员会应当予以解释、答复。业主认为业主大会、业主委员会作出的决定侵害自己合法权益的，可以请求人民法院予以撤销。
业主大会、业主委员会作出的决定违反法律法规的，房屋主管部门、街道办事处、乡镇人民政府应当责令其限期改正或者予以撤销。
日数余量 · 「自作出之日起三日内」
-/
def check_2c1429b4073b_27 := remaining .day 3
theorem rule_2c1429b4073b_27 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2c1429b4073b_27 .day 2, check_2c1429b4073b_27 .day 3, check_2c1429b4073b_27 .day 4, check_2c1429b4073b_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第三十一条　鼓励业主大会采取招投标的方式选聘物业服务人。业主委员会应当与业主大会决定选聘的物业服务人签订书面物业服务合同。物业服务人应当自物业服务合同签订之日起十五日内，将物业服务合同报房屋主管部门备案。
物业服务实行项目负责人制度。除物业服务合同另有约定外，项目负责人只能在一个物业区域任职。物业服务人更换项目负责人的，应当及时告知业主委员会并予以公示。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_2c1429b4073b_31 := remaining .day 15
theorem rule_2c1429b4073b_31 (used : Nat) :
    (∃ r : Int, check_2c1429b4073b_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2c1429b4073b_31 .day 14, check_2c1429b4073b_31 .day 15, check_2c1429b4073b_31 .day 16, check_2c1429b4073b_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第三十三条　物业服务人不得有下列行为：
（一）违反物业服务合同减少服务事项、降低服务标准；
（二）擅自扩大收费范围、重复收费、捆绑收费；
（三）中断或者以限时限量等方式变相中断供水、供电、供气、供热、通信以及利用电梯、门禁控制系统限制车辆、人员出入等方式催缴物业费；
（四）以指定装修人、限定装修材料或者其他不合理方式变相约束业主；
（五）擅自改变业主共有部分的用途或者允许他人利用业主共用部位、场所、设施设备从事广告、宣传、经营等活动；
（六）擅自撤出住宅小区、停止物业服务；
（七）挪用、侵占业主公共收益、专项维修资金；
（八）物业服务合同终止后，拒不撤出住宅小区或者拒不移交有关财物、档案、资料等；
（九）非法收集、使用、提供、传输、买卖在物业服务活动中获取的业主、物业使用人的信息；
（十）将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（十一）法律法规禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_2c1429b4073b_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_2c1429b4073b_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_2c1429b4073b_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_2c1429b4073b_33, and_assoc]
example : (check_2c1429b4073b_33 false false false false false false false false false false false, check_2c1429b4073b_33 false false false false false false false false false false true, check_2c1429b4073b_33 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第五十三条　建设单位有下列行为之一的，由房屋主管部门或者政府指定的其他部门依照下列规定处罚：
（一）违反本条例第十条第一款规定，未按照规定配置物业服务用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
（二）违反本条例第十三条第二款，未按照规定备案前期物业服务合同的，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
（三）违反本条例第十七条第一款，符合首次业主大会会议召开条件，未按照规定报告的，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_2c1429b4073b_53 := inBand 10000000 50000000
theorem rule_2c1429b4073b_53 (fen : Nat) :
    check_2c1429b4073b_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2c1429b4073b_53 9999999, check_2c1429b4073b_53 10000000, check_2c1429b4073b_53 50000000, check_2c1429b4073b_53 50000001) =
    (false, true, true, false) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第五十四条　违反本条例第十四条第二款、第四款，建设单位、物业服务人未履行物业承接查验义务或者未报备承接查验资料的，由房屋主管部门或者政府指定的其他部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
违反本条例第十四条第三款，建设单位和物业服务人在承接查验过程中侵害业主利益的，由房屋主管部门或者政府指定的其他部门，责令限期改正，分别处五万元以上十万元以下的罚款；给业主造成损失的，依法承担赔偿责任。
违反本条例第二十二条，物业服务人未按照规定向业主委员会移交相关档案、资料、公共收益、办公用房或者未按照规定报告共用部位、共用设施设备使用、经营和收益情况的，由房屋主管部门或者政府指定的其他部门，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2c1429b4073b_54 := inBand 5000000 10000000
theorem rule_2c1429b4073b_54 (fen : Nat) :
    check_2c1429b4073b_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2c1429b4073b_54 4999999, check_2c1429b4073b_54 5000000, check_2c1429b4073b_54 10000000, check_2c1429b4073b_54 10000001) =
    (false, true, true, false) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第五十五条　物业服务人有下列行为之一的，由房屋主管部门或者政府指定的其他部门，依照下列规定处罚：
（一）违反本条例第二十九条第一款，未单独开设公共收益银行账户的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
（二）违反本条例第三十三条第一项、第三项，减少服务事项、降低服务标准，严重影响业主和物业使用人正常生活的，由房屋主管部门责令限期改正，处一万元以上三万元以下的罚款；中断或者以限时限量等方式变相中断供水、供电、供气、供热、通信以及利用电梯、门禁控制系统限制车辆、人员出入等方式催缴物业费的，责令限期改正，处一万元以上五万元以下罚款；逾期未改正的，按照原处罚数额按日连续处罚。
（三）违反本条例第三十三条第七项，挪用、侵占业主公共收益、专项维修资金的，责令限期退还，给予警告，没收违法所得，可以并处被挪用或者侵占金额二倍以下的罚款。
（四）违反本条例第三十四条，未按照规定在住宅小区内公示或者更新有关信息的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
（五）违反本条例第三十九条第一款，物业服务人未按照规定办理交接手续、拒不退出的，责令限期改正，处五万元以上十万元以下罚款；逾期未改正的，按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_2c1429b4073b_55 := inBand 1000000 3000000
theorem rule_2c1429b4073b_55 (fen : Nat) :
    check_2c1429b4073b_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2c1429b4073b_55 999999, check_2c1429b4073b_55 1000000, check_2c1429b4073b_55 3000000, check_2c1429b4073b_55 3000001) =
    (false, true, true, false) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第五十六条　违反本条例第四十三条规定的，由有关部门依照下列规定予以查处；危害房屋安全的，由房屋主管部门或者政府指定的其他部门，依法予以处理：
（一）有第一项、第二项所列行为之一的，由建设行政主管部门、装饰装修行业主管部门依法予以处理；
（二）有第三项所列行为的，由城管执法部门、街道办事处、乡镇人民政府、装饰装修行业主管部门按照规定职责依法予以处理；
（三）有第四项所列行为之一的，由城管执法部门责令限期改正；逾期不改正的，处三千元以上三万元以下罚款；
（四）有第五项所列行为之一的，由城管执法部门、街道办事处、乡镇人民政府按照各自职责依法予以处理；
（五）有第六项至第十五项所列行为之一的，由房屋主管部门或者政府指定的其他部门、公安、生态环境、城管执法、自然资源和城乡建设、消防救援等部门按照各自职责依法予以处理。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_2c1429b4073b_56 := inBand 300000 3000000
theorem rule_2c1429b4073b_56 (fen : Nat) :
    check_2c1429b4073b_56 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_2c1429b4073b_56 299999, check_2c1429b4073b_56 300000, check_2c1429b4073b_56 3000000, check_2c1429b4073b_56 3000001) =
    (false, true, true, false) := by decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文
第三十二条　违反本条例第十四条第一款规定，畜禽养殖专业户未建设相应的污染防治配套设施，也未委托专业机构对畜禽养殖废弃物进行综合利用和无害化处理，或者建设的污染防治配套设施未正常运行的，由生态环境主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款。
违反本条例第十四条第二款规定，畜禽养殖专业户未及时收集、贮存、清运畜禽养殖废弃物，导致畜禽养殖废弃物渗出、泄漏的，由生态环境主管部门责令限期改正；逾期未改正的，处五百元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。排放畜禽养殖废弃物不符合有关排放标准的，由生态环境主管部门依法予以处理。
违反本条例第十四条第三款规定，畜禽养殖专业户未建立畜禽养殖记录的，或者记载内容不完整、不真实的，由农业农村主管部门责令限期改正；逾期未改正的，处五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_2fa121d39c19_32 := inBand 200000 1000000
theorem rule_2fa121d39c19_32 (fen : Nat) :
    check_2fa121d39c19_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2fa121d39c19_32 199999, check_2fa121d39c19_32 200000, check_2fa121d39c19_32 1000000, check_2fa121d39c19_32 1000001) =
    (false, true, true, false) := by decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文
第三十三条　违反本条例第十五条规定，畜禽养殖散户未建设与饲养规模相适应的畜禽粪污收集、贮存等设施，也未采取畜禽粪污就地就近消纳或者交由专业机构代为处理等资源化利用措施的，由生态环境主管部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_2fa121d39c19_33 := inBand 50000 200000
theorem rule_2fa121d39c19_33 (fen : Nat) :
    check_2fa121d39c19_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2fa121d39c19_33 49999, check_2fa121d39c19_33 50000, check_2fa121d39c19_33 200000, check_2fa121d39c19_33 200001) =
    (false, true, true, false) := by decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文
第三十四条　违反本条例第十六条规定，对染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品未按照规定处置的，由农业农村主管部门责令限期处理；逾期未处理的，由农业农村主管部门委托有关单位代为处理，所需费用由违法行为人承担，处五千元以上五万元以下罚款。对病死或者死因不明的畜禽尸体未按照规定处置的，由农业农村主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_2fa121d39c19_34 := inBand 500000 5000000
theorem rule_2fa121d39c19_34 (fen : Nat) :
    check_2fa121d39c19_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2fa121d39c19_34 499999, check_2fa121d39c19_34 500000, check_2fa121d39c19_34 5000000, check_2fa121d39c19_34 5000001) =
    (false, true, true, false) := by decide

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文
第十条　禁止盗挖、哄抢、非法买卖、非法出境恐龙化石、破坏恐龙地质遗迹。
任何单位和个人都有权对恐龙地质遗迹的保护管理提出意见和建议，有权对盗挖、哄抢、非法买卖、非法出境恐龙化石、破坏恐龙地质遗迹等行为进行制止、举报。
自然资源主管部门应当向社会公布举报电话、电子邮箱、通信地址等信息，明确受理范围和职责。接到举报后，应当核查处理或者依法移交举报事项。对实名举报的，办理单位应当在处理完毕后五个工作日内回复举报人，并对举报人的信息予以保密。
工作日数余量 · 「五个工作日内」
-/
def check_3641c42cccde_10 := remaining .workday 5
theorem rule_3641c42cccde_10 (used : Nat) :
    (∃ r : Int, check_3641c42cccde_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3641c42cccde_10 .workday 4, check_3641c42cccde_10 .workday 5, check_3641c42cccde_10 .workday 6, check_3641c42cccde_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文
第十五条　开展区域地质调查或者科研单位、高等院校等因科学研究、教学需要，使用手持非机械工具在地表进行挖掘极少量恐龙化石标本等零星采集的，不得对地表和其他资源造成影响，且应当在采集活动开始前将采集时间、采集地点、采集数量等情况依法书面告知具有管理权限的自然资源主管部门。
采集单位应当在地质调查、科研教学活动结束后三十日内，将采集的恐龙化石移交给采集地的县（市、区）自然资源主管部门指定的收藏单位收藏。采集活动中，采集地的县（市、区）自然资源主管部门应当组织人员到现场管理，并在零星采集活动结束后做好记录。
日数余量 · 「三十日内」
-/
def check_3641c42cccde_15 := remaining .day 30
theorem rule_3641c42cccde_15 (used : Nat) :
    (∃ r : Int, check_3641c42cccde_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3641c42cccde_15 .day 29, check_3641c42cccde_15 .day 30, check_3641c42cccde_15 .day 31, check_3641c42cccde_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第十条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）妨碍交通设施、交通标志正常使用的；
（三）妨碍无障碍设施使用的；
（四）利用行道树或者侵占城市公共绿地、河道的；
（五）利用消防安全设施，妨碍消防车通行以及影响逃生、应急救援和登高扑救的；
（六）利用危房、违法建筑或者危及建（构）筑物及其设施安全的；
（七）在国家机关、文物保护单位、优秀历史建筑、风景名胜区等建筑控制地带内的；
（八）法律法规禁止设置的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_cc817380cd62_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_cc817380cd62_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_cc817380cd62_10 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_cc817380cd62_10, and_assoc]
example : (check_cc817380cd62_10 false false false false false false false false, check_cc817380cd62_10 false false false false false false false true, check_cc817380cd62_10 true false false false false false false false) =
    (false, true, true) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第十一条　设置户外广告有下列情形之一的，除遵守本条例第九条的规定外，还应当符合道路交通安全管理、城市市容和环境卫生管理等法律法规的规定：
（一）利用人行天桥、隧道、涵洞、铁（公）路桥等市政公共设施的；
（二）利用沿街建筑橱窗面向户外书写、悬挂、张贴的；
（三）建筑物楼顶以单体字块形式设置表明本单位或者楼宇名称、字号、标志的；
（四）以举牌、摆牌、散发等形式或者使用无人机、滑翔伞、动力伞、飞艇、气球等低空飞行物的。
任一情形 · 「设置户外广告有下列情形之一的，除遵守本条例第九条的规定外，还应当符合道路交通安全管理、城市市容和环境卫生管理等法律法规的规定：」
-/
def check_cc817380cd62_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cc817380cd62_11 (x1 x2 x3 x4 : Bool) :
    check_cc817380cd62_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cc817380cd62_11, and_assoc]
example : (check_cc817380cd62_11 false false false false, check_cc817380cd62_11 false false false true, check_cc817380cd62_11 true false false false) =
    (false, true, true) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第十七条　大型户外广告的设置期限不超过三年，电子显示装置的设置期限不超过六年。
期限届满后需要继续设置的，设置人应当于期限届满三十日前向城市管理执法主管部门申请延期，城市管理执法主管部门应当在期限届满前作出是否准予延续的决定，逾期未作出决定的，视为准予延续；期满后不再设置或者申请延期未获得批准的，设置人应当于期限届满之日起七日内自行拆除。
建设项目用地范围内设置的围墙（挡）广告，设置期限不得超过项目建设期。
日数余量 · 「七日内」
-/
def check_cc817380cd62_17 := remaining .day 7
theorem rule_cc817380cd62_17 (used : Nat) :
    (∃ r : Int, check_cc817380cd62_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cc817380cd62_17 .day 6, check_cc817380cd62_17 .day 7, check_cc817380cd62_17 .day 8, check_cc817380cd62_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第二十条　大型以外的其他户外广告和招牌应当按照专项规划和技术规范等要求设置，并在设置完成后十五日内，报设置地县（市、区）城市管理执法主管部门登记备案。
日数余量 · 「十五日内」
-/
def check_cc817380cd62_20 := remaining .day 15
theorem rule_cc817380cd62_20 (used : Nat) :
    (∃ r : Int, check_cc817380cd62_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cc817380cd62_20 .day 14, check_cc817380cd62_20 .day 15, check_cc817380cd62_20 .day 16, check_cc817380cd62_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第二十三条　招牌设置人发生搬迁、变更、歇业、解散、注销等情形的，应当在十五日内自行拆除原设置招牌。
日数余量 · 「十五日内」
-/
def check_cc817380cd62_23 := remaining .day 15
theorem rule_cc817380cd62_23 (used : Nat) :
    (∃ r : Int, check_cc817380cd62_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cc817380cd62_23 .day 14, check_cc817380cd62_23 .day 15, check_cc817380cd62_23 .day 16, check_cc817380cd62_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第三十六条　违反本条例，有下列行为之一的，由城市管理执法主管部门按照下列规定予以处理：
（一）未经许可擅自设置或者不按照批准的位置、形式、规格、数量、材质、照明亮度、音量分贝、标示文号等要求设置大型户外广告的，责令设置人限期改正或者自行拆除，逾期未履行的，按照广告幅面面积每平方米一千元的标准处罚款，但最高不得超过二万元；
（二）其他户外广告和招牌，设置后不按照规定登记备案的或者不按照专项规划和技术规范等要求设置的，责令设置人限期改正或者自行拆除，逾期未履行的，处一千元以上三千元以下罚款；
（三）户外广告和招牌存在较大安全隐患或者期限届满后应当拆除而未拆除的，责令设置人限期改正，逾期不改正的，对大型户外广告设置人，处一万元以上二万元以下罚款；对其他户外广告和招牌设置人，处一千元以上三千元以下罚款。
任一情形 · 「违反本条例，有下列行为之一的，由城市管理执法主管部门按照下列规定予以处理：」
-/
def check_cc817380cd62_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cc817380cd62_36 (x1 x2 x3 : Bool) :
    check_cc817380cd62_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cc817380cd62_36, and_assoc]
example : (check_cc817380cd62_36 false false false, check_cc817380cd62_36 false false true, check_cc817380cd62_36 true false false) =
    (false, true, true) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第三十八条　违反本条例，擅自转让大型户外广告设置许可的，由城市管理执法主管部门吊销该许可；对该许可列明的设置人，没有违法所得的，由城市管理执法主管部门处二万元以上三万元以下罚款。有违法所得的，没收违法所得，并处违法所得二倍以上三倍以下罚款，但最高不得超过十五万元。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_cc817380cd62_38 := inBand 2000000 3000000
theorem rule_cc817380cd62_38 (fen : Nat) :
    check_cc817380cd62_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_cc817380cd62_38 1999999, check_cc817380cd62_38 2000000, check_cc817380cd62_38 3000000, check_cc817380cd62_38 3000001) =
    (false, true, true, false) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第四十条　违反本条例，在人口集中地区和其他依法需要特殊保护的区域内，从事露天喷漆、喷砂、制作玻璃钢以及其他散发有毒有害烟尘、恶臭气体的户外广告和招牌作业的，由县（市、区）人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_cc817380cd62_40 := inBand 1000000 10000000
theorem rule_cc817380cd62_40 (fen : Nat) :
    check_cc817380cd62_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cc817380cd62_40 999999, check_cc817380cd62_40 1000000, check_cc817380cd62_40 10000000, check_cc817380cd62_40 10000001) =
    (false, true, true, false) := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第三十七条　违反本条例规定，有下列情形之一的，由住房、城乡建设、城市管理执法、交通运输等主管部门根据职责分工责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）违反第十四条第一项规定，未在工地周边设置围挡的；
（二）违反第十四条第二项、第六项规定，未对工地内的裸露山体、土地、物料及未能及时清运的工程渣土等建筑垃圾、建筑土方进行覆盖的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9ac9a2dbc9d8_37 := inBand 1000000 5000000
theorem rule_9ac9a2dbc9d8_37 (fen : Nat) :
    check_9ac9a2dbc9d8_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9ac9a2dbc9d8_37 999999, check_9ac9a2dbc9d8_37 1000000, check_9ac9a2dbc9d8_37 5000000, check_9ac9a2dbc9d8_37 5000001) =
    (false, true, true, false) := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第三十九条　违反本条例第二十一条规定，物料运输车辆未按照规定的路线、时间行驶或者未在规定的场地倾倒物料的，由城市管理执法主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_9ac9a2dbc9d8_39 := inBand 200000 2000000
theorem rule_9ac9a2dbc9d8_39 (fen : Nat) :
    check_9ac9a2dbc9d8_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9ac9a2dbc9d8_39 199999, check_9ac9a2dbc9d8_39 200000, check_9ac9a2dbc9d8_39 2000000, check_9ac9a2dbc9d8_39 2000001) =
    (false, true, true, false) := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第四十一条　国家机关及其工作人员有下列情形之一的，责令改正，对负有责任的领导人员和直接责任人员依法给予处分：
（一）未依法履行扬尘污染防治监管职责或者履行监管职责不力，造成大气污染事故的；
（二）发现或者接到举报未及时查处扬尘污染违法行为的；
（三）对扬尘污染违法行为未依法实施行政处罚的；
（四）未依法发布重污染天气预警、采取应急措施的；
（五）未依法发布扬尘污染监测信息或者发布虚假的监测信息的；
（六）篡改、伪造或者指使篡改、伪造扬尘污染监测数据的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「国家机关及其工作人员有下列情形之一的，责令改正，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_9ac9a2dbc9d8_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9ac9a2dbc9d8_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9ac9a2dbc9d8_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9ac9a2dbc9d8_41, and_assoc]
example : (check_9ac9a2dbc9d8_41 false false false false false false false, check_9ac9a2dbc9d8_41 false false false false false false true, check_9ac9a2dbc9d8_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第四十四条　违反本条例第九条第五项规定，从建（构）筑物中抛掷物品的，由物业服务人予以劝阻、制止；构成犯罪的，依法追究刑事责任。
物业服务人未宣传告知、未采取安全保障措施、发现抛物行为未予以劝阻的，由住房主管部门责令改正；拒不改正的，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_5a029a726531_44 := inBand 1000000 2000000
theorem rule_5a029a726531_44 (fen : Nat) :
    check_5a029a726531_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_5a029a726531_44 999999, check_5a029a726531_44 1000000, check_5a029a726531_44 2000000, check_5a029a726531_44 2000001) =
    (false, true, true, false) := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第四十五条　违反本条例第九条第六项规定，在公共场所开展文体休闲活动，未遵守场所管理规定，未采取有效措施造成噪声污染的，由公安机关对活动组织者或者违法行为人说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_5a029a726531_45 := inBand 20000 100000
theorem rule_5a029a726531_45 (fen : Nat) :
    check_5a029a726531_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5a029a726531_45 19999, check_5a029a726531_45 20000, check_5a029a726531_45 100000, check_5a029a726531_45 100001) =
    (false, true, true, false) := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第四十七条　违反本条例第十条第五项规定，在禁烟场所吸烟的，由经营管理者或者物业服务人予以劝阻、制止；违法行为人不听劝阻的，由对该禁烟场所负有监督管理职责的相关主管部门责令改正，并处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_5a029a726531_47 := inBand 2000 20000
theorem rule_5a029a726531_47 (fen : Nat) :
    check_5a029a726531_47 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_5a029a726531_47 1999, check_5a029a726531_47 2000, check_5a029a726531_47 20000, check_5a029a726531_47 20001) =
    (false, true, true, false) := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第四十八条　违反本条例第十六条第一款第一项规定，养犬人未为犬只进行狂犬病免疫接种的，由畜牧兽医主管部门责令限期改正。
违反本条例第十六条第一款规定，有下列行为之一的，由城市管理执法主管部门责令予以清理或者清除，可以并处警告、二十元以上二百元以下罚款：
（一）携犬只外出时未即时清除犬粪且不听劝阻的；
（二）随意丢弃或者自行掩埋犬只尸体的。
违反本条例第十六条第一款规定，有下列行为之一的，由公安机关依照下列规定处罚：
（一）不办理养犬登记证的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款；
（二）携犬只外出未束犬链（绳）牵引的，责令改正；拒不改正的，处五百元以上一千元以下罚款；
（三）在市、县（市、区）建成区内饲养烈性犬、大型犬或者携烈性犬、大型犬进入的，责令改正；拒不改正的，处五千元以上一万元以下罚款；
（四）在机关、学校、医疗机构、集体宿舍等不适宜养犬的区域内养犬或者携犬只进入的，责令改正；拒不改正的，处五百元以上一千元以下罚款；
（五）有违反本条例第十六条第一款规定的其他不文明养犬行为的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_5a029a726531_48 := inBand 2000 20000
theorem rule_5a029a726531_48 (fen : Nat) :
    check_5a029a726531_48 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_5a029a726531_48 1999, check_5a029a726531_48 2000, check_5a029a726531_48 20000, check_5a029a726531_48 20001) =
    (false, true, true, false) := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第四十九条　违反本条例第十八条第二款规定，在市、县（市、区）建成区内擅自毁绿种菜或者折树枝、摘花果的，由经营管理者、物业服务人或者居（村）民委员会予以劝阻、制止；违法行为人不听劝阻或者已造成损害的，由城市管理执法或者林业主管部门按照管理职责责令恢复原状，并视情节轻重处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_5a029a726531_49 := inBand 20000 200000
theorem rule_5a029a726531_49 (fen : Nat) :
    check_5a029a726531_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5a029a726531_49 19999, check_5a029a726531_49 20000, check_5a029a726531_49 200000, check_5a029a726531_49 200001) =
    (false, true, true, false) := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第五十条　违反本条例第二十三条规定，在已交付的房屋室内进行装饰装修作业，未在限定作业时间内，或者未采取有效措施造成噪声污染的，由物业服务人或者居（村）民委员会予以劝阻、制止；不听劝阻的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_5a029a726531_50 := inBand 20000 100000
theorem rule_5a029a726531_50 (fen : Nat) :
    check_5a029a726531_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5a029a726531_50 19999, check_5a029a726531_50 20000, check_5a029a726531_50 100000, check_5a029a726531_50 100001) =
    (false, true, true, false) := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第五十一条　违反本条例第二十四条规定，互联网租赁非机动车运营企业未落实管理责任，车辆乱停乱放较为严重的，由城市管理执法主管部门责令其限期改正；逾期不改正的，处二千元以上五千元以下罚款；交通运输主管部门可以根据企业改正情况，按照规定控制其投放总量。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_5a029a726531_51 := inBand 200000 500000
theorem rule_5a029a726531_51 (fen : Nat) :
    check_5a029a726531_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_5a029a726531_51 199999, check_5a029a726531_51 200000, check_5a029a726531_51 500000, check_5a029a726531_51 500001) =
    (false, true, true, false) := by decide

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文
第十六条　在武当山古建筑群保护范围和建设控制地带内，禁止下列行为：
（一）损毁文物保护设施；
（二）存储易燃易爆物品；
（三）野炊、燃放孔明灯、燃放烟花爆竹；
（四）在设有禁止烟火标志区域内吸烟、烧纸、焚香；
（五）乱倒垃圾、排放污水；
（六）其他有损文物安全的行为。
禁止行为 · 「在武当山古建筑群保护范围和建设控制地带内，禁止下列行为：」
-/
def check_9e6c0abf6ecb_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e6c0abf6ecb_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e6c0abf6ecb_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e6c0abf6ecb_16, and_assoc]
example : (check_9e6c0abf6ecb_16 false false false false false false, check_9e6c0abf6ecb_16 false false false false false true, check_9e6c0abf6ecb_16 true false false false false false) =
    (false, true, true) := by decide

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文
第二十三条　违反本条例第十四条第二款的规定，由古建筑群所在地文物行政部门责令改正；造成文物损坏尚能修复的，处五万元以上三十万元以下的罚款，并承担文物修复费用；造成文物损坏不能修复、尚不构成犯罪的，处三十万元以上五十万元以下的罚款，并依法承担相应的民事责任。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def check_9e6c0abf6ecb_23 := inBand 5000000 30000000
theorem rule_9e6c0abf6ecb_23 (fen : Nat) :
    check_9e6c0abf6ecb_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_9e6c0abf6ecb_23 4999999, check_9e6c0abf6ecb_23 5000000, check_9e6c0abf6ecb_23 30000000, check_9e6c0abf6ecb_23 30000001) =
    (false, true, true, false) := by decide

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文
第二十五条　违反本条例第十六条第（一）项的规定，由古建筑群所在地文物行政部门责令恢复原状，并依法承担相应的民事责任；
违反第（二）项的规定，由古建筑群所在地公安机关责令改正；拒不改正的，对违法单位处五千元以上五万元以下的罚款；
违反第（三）、（四）、（五）项的规定，由古建筑群所在地综合执法部门责令改正，视其情节，可以并处五十元以上五百元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_9e6c0abf6ecb_25 := inBand 500000 5000000
theorem rule_9e6c0abf6ecb_25 (fen : Nat) :
    check_9e6c0abf6ecb_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_9e6c0abf6ecb_25 499999, check_9e6c0abf6ecb_25 500000, check_9e6c0abf6ecb_25 5000000, check_9e6c0abf6ecb_25 5000001) =
    (false, true, true, false) := by decide

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文
第二十六条　武当山古建筑群管理使用单位违反本条例第十九条第（二）、（三）项的规定，尚不构成犯罪的，由古建筑群所在地文物行政部门责令改正，可以并处二万元以下的罚款，有违法所得的，没收违法所得；
违反第（一）、（四）、（五）、（六）、（七）、（八）项的规定，由古建筑群所在地文物行政部门责令改正，视其情节，可以并处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_9e6c0abf6ecb_26 := inBand 50000 500000
theorem rule_9e6c0abf6ecb_26 (fen : Nat) :
    check_9e6c0abf6ecb_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9e6c0abf6ecb_26 49999, check_9e6c0abf6ecb_26 50000, check_9e6c0abf6ecb_26 500000, check_9e6c0abf6ecb_26 500001) =
    (false, true, true, false) := by decide

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文
第三十条　本条例自2017年9月15日起施行。
施行日 · 「本条例自2017年9月15日起施行。」
-/
def check_9e6c0abf6ecb_30 := reached 20170915
theorem rule_9e6c0abf6ecb_30 (d : Nat) (h : check_9e6c0abf6ecb_30 d) (later : Nat) (le : d ≤ later) :
    check_9e6c0abf6ecb_30 later := reached_later h le
example : ¬ check_9e6c0abf6ecb_30 20170914 ∧ check_9e6c0abf6ecb_30 20170915 := by
  unfold check_9e6c0abf6ecb_30 reached
  decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第二十一条　管道燃气经营者应当为燃气用户安装符合国家标准的燃气计量装置，并按照符合国家价格政策的气价和燃气计量装置数据结算收费。
管道燃气经营者应当按照规定期限检查燃气计量装置。非用户原因造成损坏的，居民用户的燃气计量装置维修、更换费用由管道燃气经营者承担。鼓励管道燃气经营者为居民用户逐步更换智能互联燃气计量装置和远程阀控，实现远程抄表和远程紧急切断。
居民用户对管道燃气计量装置准确度有异议的，可以直接委托法定的计量检定机构检定，也可以向管道燃气经营者提出检定要求。管道燃气经营者应当在接到要求之日起十日内，委托法定的计量检定机构检定。
日数余量 · 「十日内」
-/
def check_0a8b83b4af27_21 := remaining .day 10
theorem rule_0a8b83b4af27_21 (used : Nat) :
    (∃ r : Int, check_0a8b83b4af27_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0a8b83b4af27_21 .day 9, check_0a8b83b4af27_21 .day 10, check_0a8b83b4af27_21 .day 11, check_0a8b83b4af27_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第三十七条　管道燃气用户不得有下列行为：
（一）改变燃气用途或者转供燃气；
（二）擅自开启或者关闭燃气管道上的公共阀门；
（三）擅自安装、改装、迁移、拆除、修理燃气设施和燃气计量装置；
（四）将燃气管道作为负重支架或者接地引线；
（五）法律、法规禁止的其他行为。
禁止行为 · 「管道燃气用户不得有下列行为：」
-/
def check_0a8b83b4af27_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0a8b83b4af27_37 (x1 x2 x3 x4 x5 : Bool) :
    check_0a8b83b4af27_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0a8b83b4af27_37, and_assoc]
example : (check_0a8b83b4af27_37 false false false false false, check_0a8b83b4af27_37 false false false false true, check_0a8b83b4af27_37 true false false false false) =
    (false, true, true) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第三十八条　瓶装燃气用户不得有下列行为：
（一）在不具备安全条件的场所使用、储存燃气；
（二）自行拆卸、维修、改装气瓶阀门，或者摔砸、倒置、横卧气瓶；
（三）曝晒或者使用明火、电热带、蒸汽、热水等方式给气瓶加热；
（四）擅自倾倒气瓶残液或者用气瓶互相倒罐；
（五）更改、破坏气瓶的信息化识别及检验标识；
（六）法律、法规禁止的其他行为。
禁止行为 · 「瓶装燃气用户不得有下列行为：」
-/
def check_0a8b83b4af27_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0a8b83b4af27_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0a8b83b4af27_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0a8b83b4af27_38, and_assoc]
example : (check_0a8b83b4af27_38 false false false false false false, check_0a8b83b4af27_38 false false false false false true, check_0a8b83b4af27_38 true false false false false false) =
    (false, true, true) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第四十八条　违反本条例规定，燃气经营者有下列行为之一的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，或者未对燃气用户的燃气设施定期进行安全检查；
（二）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（三）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（四）在不具备安全条件的场所储存燃气；
（五）拒绝向符合用气条件的单位或者个人供气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0a8b83b4af27_48 := inBand 1000000 10000000
theorem rule_0a8b83b4af27_48 (fen : Nat) :
    check_0a8b83b4af27_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0a8b83b4af27_48 999999, check_0a8b83b4af27_48 1000000, check_0a8b83b4af27_48 10000000, check_0a8b83b4af27_48 10000001) =
    (false, true, true, false) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第四十九条　违反本条例第三十七条第一项至第四项、第三十八条第一项至第四项规定的，由燃气主管部门责令限期改正；逾期不改正的，对单位可以处一万元以上十万元以下罚款，对个人可以处五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0a8b83b4af27_49 := inBand 1000000 10000000
theorem rule_0a8b83b4af27_49 (fen : Nat) :
    check_0a8b83b4af27_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0a8b83b4af27_49 999999, check_0a8b83b4af27_49 1000000, check_0a8b83b4af27_49 10000000, check_0a8b83b4af27_49 10000001) =
    (false, true, true, false) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第五十一条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_0a8b83b4af27_51 := reached 20250301
theorem rule_0a8b83b4af27_51 (d : Nat) (h : check_0a8b83b4af27_51 d) (later : Nat) (le : d ≤ later) :
    check_0a8b83b4af27_51 later := reached_later h le
example : ¬ check_0a8b83b4af27_51 20250228 ∧ check_0a8b83b4af27_51 20250301 := by
  unfold check_0a8b83b4af27_51 reached
  decide

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文
第五十七条　违反本条例，未依法取得许可从事采砂活动，或者在禁止采砂区和禁止采砂期从事采砂活动的，由水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_c55f873407d4_57 := inBand 20000000 200000000
theorem rule_c55f873407d4_57 (fen : Nat) :
    check_c55f873407d4_57 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_c55f873407d4_57 19999999, check_c55f873407d4_57 20000000, check_c55f873407d4_57 200000000, check_c55f873407d4_57 200000001) =
    (false, true, true, false) := by decide

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文
第五十八条　违反本条例，损害城市绿化的，由城市管理执法主管部门按照下列规定予以处罚：
（一）擅自占用城市绿化用地的，责令限期退还、恢复原状，按照实际占用期限处每日每平方米一百元罚款；逾期不改正的，依法强制拆除在绿地上建设的建筑物、构筑物以及相关设施，并自逾期之日起处每日每平方米二百元罚款；
（二）损坏城市绿化设施的，责令停止侵害，并处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款；
（三）擅自砍伐、移植城市树木的，责令赔偿损失，并处赔偿金额三倍以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_c55f873407d4_58 := inBand 50000 200000
theorem rule_c55f873407d4_58 (fen : Nat) :
    check_c55f873407d4_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c55f873407d4_58 49999, check_c55f873407d4_58 50000, check_c55f873407d4_58 200000, check_c55f873407d4_58 200001) =
    (false, true, true, false) := by decide

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文
第十六条　政府有关部门、受委托的服务机构及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由主管机关或者监察机关视情节轻重依法给予处分：
（一）违反本条例规定擅自发放与社会保障卡功能重复的卡证的；
（二）泄露或者违法查询、使用持卡人个人信息的；
（三）非法扣押持卡人社会保障卡的；
（四）在办理社会保障卡一卡通服务管理事项中存在推诿、拖延等情形的；
（五）违反本条例规定的其他行为。
任一情形 · 「政府有关部门、受委托的服务机构及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由主管机关或者监察机关视情节轻重依法给予处分：」
-/
def check_60a17cdb9197_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_60a17cdb9197_16 (x1 x2 x3 x4 x5 : Bool) :
    check_60a17cdb9197_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_60a17cdb9197_16, and_assoc]
example : (check_60a17cdb9197_16 false false false false false, check_60a17cdb9197_16 false false false false true, check_60a17cdb9197_16 true false false false false) =
    (false, true, true) := by decide

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文
第十九条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_60a17cdb9197_19 := reached 20230301
theorem rule_60a17cdb9197_19 (d : Nat) (h : check_60a17cdb9197_19 d) (later : Nat) (le : d ≤ later) :
    check_60a17cdb9197_19 later := reached_later h le
example : ¬ check_60a17cdb9197_19 20230228 ∧ check_60a17cdb9197_19 20230301 := by
  unfold check_60a17cdb9197_19 reached
  decide

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文
第十九条　违反本条例规定，未取得采矿权开采绿松石矿产资源的，由县级自然资源主管部门责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下罚款；没有采出矿产品或者违法采出的矿产品市场价值不足十万元的，并处十万元以上一百万元以下罚款；拒不停止违法行为的，可以责令停业整顿。
超出采矿权登记的开采区域开采绿松石矿产资源的，依照前款规定处罚；拒不停止违法行为，情节严重的，县级自然资源主管部门申报原矿业权出让部门可以吊销其采矿许可证。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_b0528f446874_19 := inBand 10000000 100000000
theorem rule_b0528f446874_19 (fen : Nat) :
    check_b0528f446874_19 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_b0528f446874_19 9999999, check_b0528f446874_19 10000000, check_b0528f446874_19 100000000, check_b0528f446874_19 100000001) =
    (false, true, true, false) := by decide

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文
第二十条　违反本条例规定，采矿权人未取得采矿许可证进行绿松石矿产资源开采作业的，由县级自然资源主管部门责令改正；拒不改正的，没收直接用于违法开采的工具、设备以及违法采出的矿产品，处违法采出的矿产品市场价值一倍以上三倍以下罚款，没有采出矿产品或者违法采出的矿产品市场价值不足十万元的，处十万元以上五十万元以下罚款，并可以责令停业整顿。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_b0528f446874_20 := inBand 10000000 50000000
theorem rule_b0528f446874_20 (fen : Nat) :
    check_b0528f446874_20 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b0528f446874_20 9999999, check_b0528f446874_20 10000000, check_b0528f446874_20 50000000, check_b0528f446874_20 50000001) =
    (false, true, true, false) := by decide

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文
第二十一条　违反本条例第八条第五项规定，绿松石采矿权人造成矿山地质环境破坏或者诱发地质灾害的，由自然资源主管部门责令限期治理恢复；逾期不治理恢复或者治理不符合要求的，由责令限期治理恢复的自然资源主管部门组织治理，所需费用由采矿权人承担，处十万元以上五十万元以下罚款；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_b0528f446874_21 := inBand 10000000 50000000
theorem rule_b0528f446874_21 (fen : Nat) :
    check_b0528f446874_21 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b0528f446874_21 9999999, check_b0528f446874_21 10000000, check_b0528f446874_21 50000000, check_b0528f446874_21 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
