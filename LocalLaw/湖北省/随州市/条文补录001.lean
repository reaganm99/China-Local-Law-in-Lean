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

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第二十一条　市人民代表大会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_fa2edce6597d_21 := remaining .day 15
theorem rule_fa2edce6597d_21 (used : Nat) :
    (∃ r : Int, check_fa2edce6597d_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fa2edce6597d_21 .day 14, check_fa2edce6597d_21 .day 15, check_fa2edce6597d_21 .day 16, check_fa2edce6597d_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第四十三条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。常务委员会的法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。法规解释的公布适用本条例第五章有关规定。
日数余量 · 「自公布之日起三十日内」
-/
def check_fa2edce6597d_43 := remaining .day 30
theorem rule_fa2edce6597d_43 (used : Nat) :
    (∃ r : Int, check_fa2edce6597d_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fa2edce6597d_43 .day 29, check_fa2edce6597d_43 .day 30, check_fa2edce6597d_43 .day 31, check_fa2edce6597d_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第四十七条　地方性法规经批准后，常务委员会应当发布公告予以公布，及时在常务委员会公报刊登，并自公告之日起十五日内在《随州日报》上刊登。
公布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
日数余量 · 「自公告之日起十五日内」
-/
def check_fa2edce6597d_47 := remaining .day 15
theorem rule_fa2edce6597d_47 (used : Nat) :
    (∃ r : Int, check_fa2edce6597d_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fa2edce6597d_47 .day 14, check_fa2edce6597d_47 .day 15, check_fa2edce6597d_47 .day 16, check_fa2edce6597d_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第五十二条　市人民代表大会及其常务委员会制定的地方性法规应当自公布之日起十五日内由常务委员会报省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「自公布之日起十五日内」
-/
def check_fa2edce6597d_52 := remaining .day 15
theorem rule_fa2edce6597d_52 (used : Nat) :
    (∃ r : Int, check_fa2edce6597d_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fa2edce6597d_52 .day 14, check_fa2edce6597d_52 .day 15, check_fa2edce6597d_52 .day 16, check_fa2edce6597d_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第十一条　符合首次业主大会会议召开法定条件的，建设单位应当书面报告物业主管部门；业主也可以向物业主管部门提出召开首次业主大会会议的书面报告；物业主管部门应当书面通知街道办事处、乡镇人民政府。
街道办事处、乡镇人民政府应当自收到通知之日起三十日内组织成立业主大会会议筹备组，并自筹备组成立之日起六十日内按照国家和省有关规定组织召开首次业主大会会议。
业主大会会议筹备组由街道党工委、办事处或者乡镇党委、人民政府和业主、居（村）民委员会、建设单位的代表组成，其中业主代表人数比例不低于二分之一；业主代表的产生方式由街道办事处、乡镇人民政府征求业主意见后确定。筹备组组长由街道党工委、办事处或者乡镇党委、人民政府的代表担任。
筹备组由五至十一人单数组成。具有本条例第十五条第二款所列情形之一的业主，不得参加筹备组。
筹备组应当自成立之日起三日内，将成员名单在住宅小区内显著位置公示，公示时间不得少于七日，可以同时通过电子信息技术的方式告知全体业主。业主对成员名单有异议的，由街道办事处、乡镇人民政府协调解决。
日数余量 · 「自收到通知之日起三十日内」
-/
def check_9f9e3262f5df_11 := remaining .day 30
theorem rule_9f9e3262f5df_11 (used : Nat) :
    (∃ r : Int, check_9f9e3262f5df_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9f9e3262f5df_11 .day 29, check_9f9e3262f5df_11 .day 30, check_9f9e3262f5df_11 .day 31, check_9f9e3262f5df_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第十四条　业主委员会由业主大会选举产生，依法履行职责，并接受业主大会的监督。
业主委员会由五至十一人单数组成，每届不超过五年，可以连选连任。业主委员会主任、副主任由业主委员会在业主委员会成员中推选产生。业主委员会成员、候补成员任期与业主委员会任期相同。
业主委员会候补成员与成员一并选举，人数不超过成员人数的二分之一。候补成员可以列席业主委员会会议，不具有表决权。任期内业主委员会成员出现空缺的，由候补成员按照得票多少的顺序递补剩余任期。
业主委员会任期届满六十日前，应当组织召开业主大会会议完成换届选举。逾期未完成的，街道办事处、乡镇人民政府应当组织召开业主大会会议选举产生新一届业主委员会。
业主委员会自任期届满之日起十日内，应当将保管的档案资料、印章以及其他属于业主共有的财物等移交新一届业主委员会。
日数余量 · 「自任期届满之日起十日内」
-/
def check_9f9e3262f5df_14 := remaining .day 10
theorem rule_9f9e3262f5df_14 (used : Nat) :
    (∃ r : Int, check_9f9e3262f5df_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9f9e3262f5df_14 .day 9, check_9f9e3262f5df_14 .day 10, check_9f9e3262f5df_14 .day 11, check_9f9e3262f5df_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第十五条　业主委员会成员、候补成员应当由热心公益事业、责任心强、具有一定组织能力的业主担任。
业主大会议事规则、管理规约可以规定，有下列情形之一，不得担任业主委员会成员、候补成员：
（一）违反管理规约，存在违规搭建建筑物和构筑物等物业不当使用行为且未改正的；
（二）本人、配偶及其直系亲属与本住宅小区提供物业服务的物业服务人有直接利害关系的；
（三）违反社会公德、职业道德、家庭美德，造成不良影响的；
（四）有法律、法规规定的其他不宜担任业主委员会成员的情形。
任一情形 · 「业主大会议事规则、管理规约可以规定，有下列情形之一，不得担任业主委员会成员、候补成员：」
-/
def check_9f9e3262f5df_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9f9e3262f5df_15 (x1 x2 x3 x4 : Bool) :
    check_9f9e3262f5df_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9f9e3262f5df_15, and_assoc]
example : (check_9f9e3262f5df_15 false false false false, check_9f9e3262f5df_15 false false false true, check_9f9e3262f5df_15 true false false false) =
    (false, true, true) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第十七条　有下列情形之一，业主委员会成员职务终止，由业主委员会予以公告：
（一）因物业转让、灭失等原因不再是业主的；
（二）有本条例第十五条规定不得担任业主委员会成员情形的；
（三）因疾病或者其他原因难以履行职责的；
（四）任职期间被依法追究刑事责任的；
（五）违反本条例第十六条禁止性规定的；
（六）以书面形式向业主大会、业主委员会或者居（村）民委员会提出辞职的；
（七）一年内无故缺席两次以上业主委员会会议或者一年内累计缺席业主委员会会议三分之一以上次数的；
（八）法律、法规规定和管理规约约定的其他情形。
业主委员会成员自职务终止之日起三日内应当将其保管的档案资料、印章以及其他属于业主共有的财物等移交业主委员会。
日数余量 · 「自职务终止之日起三日内」
-/
def check_9f9e3262f5df_17 := remaining .day 3
theorem rule_9f9e3262f5df_17 (used : Nat) :
    (∃ r : Int, check_9f9e3262f5df_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9f9e3262f5df_17 .day 2, check_9f9e3262f5df_17 .day 3, check_9f9e3262f5df_17 .day 4, check_9f9e3262f5df_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第二十条　业主大会、业主委员会作出的决定应当自作出之日起三日内在住宅小区内显著位置公布，公布期限不少于三十日，对业主具有约束力。
业主有权查阅业主大会会议、业主委员会会议资料、记录，有权就涉及自身利益的事项向业主委员会提出询问，业主委员会应当予以解释、答复。业主认为业主大会、业主委员会作出的决定侵害自己合法权益的，可以请求人民法院予以撤销。
业主大会、业主委员会作出的决定违反法律、法规的，物业主管部门、街道办事处、乡镇人民政府应当责令其限期改正或者予以撤销。
日数余量 · 「自作出之日起三日内」
-/
def check_9f9e3262f5df_20 := remaining .day 3
theorem rule_9f9e3262f5df_20 (used : Nat) :
    (∃ r : Int, check_9f9e3262f5df_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9f9e3262f5df_20 .day 2, check_9f9e3262f5df_20 .day 3, check_9f9e3262f5df_20 .day 4, check_9f9e3262f5df_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第二十二条　住宅小区有下列情形之一的，可以组建物业管理委员会：
（一）不具备条件成立业主大会；
（二）具备条件成立业主大会，但是确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会。
物业管理委员会作为临时代替业主委员会开展工作的机构，自业主委员会选举产生之日起停止履行职责，并在十日内与业主委员会办理交接手续。
日数余量 · 「十日内」
-/
def check_9f9e3262f5df_22 := remaining .day 10
theorem rule_9f9e3262f5df_22 (used : Nat) :
    (∃ r : Int, check_9f9e3262f5df_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9f9e3262f5df_22 .day 9, check_9f9e3262f5df_22 .day 10, check_9f9e3262f5df_22 .day 11, check_9f9e3262f5df_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第二十五条　建设单位应当依法与前期物业服务人对物业共用部位、共用设施设备等进行承接查验，并向前期物业服务人移交物业管理所必需的材料。
物业承接查验双方不得恶意串通，伪造有关文件、资料，隐瞒共用部位、共用设施设备的数量和质量不符合约定或者规定情形，损害业主利益。
物业承接查验应当在县（市、区）物业主管部门监督下进行，邀请部分业主参加。
承接查验后，建设单位应当与前期物业服务人签订承接查验协议，并及时向业主公布承接查验的结果。对于承接查验发现的问题，建设单位应当在签订承接查验协议之日起三十日内自行或者委托前期物业服务人整改。
前期物业服务人应当自承接查验完成之日起三十日内，依法向物业主管部门备案承接查验相关资料。
日数余量 · 「自承接查验完成之日起三十日内」
-/
def check_9f9e3262f5df_25 := remaining .day 30
theorem rule_9f9e3262f5df_25 (used : Nat) :
    (∃ r : Int, check_9f9e3262f5df_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9f9e3262f5df_25 .day 29, check_9f9e3262f5df_25 .day 30, check_9f9e3262f5df_25 .day 31, check_9f9e3262f5df_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第二十九条　物业服务人不得有下列行为：
（一）违反物业服务合同减少服务事项、降低物业服务标准；
（二）中断或者以限时限量等方式变相中断供水、供电、供气、供热、通信以及利用电梯、门禁控制系统限制车辆、人员出入等方式催交物业费；
（三）以指定装修人、限定装修材料或者其他不合理方式变相约束业主；
（四）擅自改变物业服务用房等业主共有部分的用途或者允许他人利用业主共有部位、共有设施设备从事广告、宣传、经营活动；
（五）擅自撤出住宅小区、停止物业服务；
（六）挪用、侵占业主公共收益；
（七）物业服务合同终止后，拒不撤出住宅小区或者拒不移交有关财物、档案、资料等；
（八）非法收集、使用、传输、买卖在物业服务活动中获取的业主、物业使用人的信息；
（九）法律、法规禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_9f9e3262f5df_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9f9e3262f5df_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9f9e3262f5df_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9f9e3262f5df_29, and_assoc]
example : (check_9f9e3262f5df_29 false false false false false false false false false, check_9f9e3262f5df_29 false false false false false false false false true, check_9f9e3262f5df_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第四十六条　违反本条例第二十五条第二款，建设单位和物业服务人在承接查验过程中侵害业主利益的，由物业主管部门责令限期改正，分别处五万元以上十万元以下罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9f9e3262f5df_46 := inBand 5000000 10000000
theorem rule_9f9e3262f5df_46 (fen : Nat) :
    check_9f9e3262f5df_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9f9e3262f5df_46 4999999, check_9f9e3262f5df_46 5000000, check_9f9e3262f5df_46 10000000, check_9f9e3262f5df_46 10000001) =
    (false, true, true, false) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第四十七条　物业服务人有下列行为之一，由物业主管部门按照下列规定处罚：
（一）违反本条例第二十九条第二项，中断或者以限时限量等方式变相中断供水、供电、供气、供热、通信以及利用电梯、门禁控制系统限制车辆、人员出入等方式催交物业费的，责令限期改正，处一万元以上五万元以下罚款；逾期未改正的，按照原处罚数额按日连续处罚；
（二）违反本条例第二十九条第六项，挪用、侵占公共收益的，责令退还，给予警告，并处被挪用或者侵占金额两倍罚款；
（三）违反本条例第三十条第一款，未按照规定在住宅小区内公示或者更新有关信息的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；
（四）违反本条例第三十四条第一款，原物业服务人未按照规定办理交接手续、拒不退出的，责令限期改正，处五万元以上十万元以下罚款；逾期未改正的，按照原处罚数额按日连续处罚。
任一情形 · 「物业服务人有下列行为之一，由物业主管部门按照下列规定处罚：」
-/
def check_9f9e3262f5df_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9f9e3262f5df_47 (x1 x2 x3 x4 : Bool) :
    check_9f9e3262f5df_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9f9e3262f5df_47, and_assoc]
example : (check_9f9e3262f5df_47 false false false false, check_9f9e3262f5df_47 false false false true, check_9f9e3262f5df_47 true false false false) =
    (false, true, true) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第四十八条　建设单位、物业服务人违反本条例第四十一条第一款、第三款，销售或者变相销售车位（库）的，由物业主管部门责令改正，退还违法所得，并处违法所得一倍以上三倍以下罚款；未按照规定出租车位（库）的，责令限期改正，没收违法所得，并处违法所得一倍以上三倍以下罚款。
建设单位违反本条例第四十一条第二款，以只售不租为由拒绝出租或者拒绝按月、按年等租期形式出租的，由物业主管部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9f9e3262f5df_48 := inBand 1000000 5000000
theorem rule_9f9e3262f5df_48 (fen : Nat) :
    check_9f9e3262f5df_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9f9e3262f5df_48 999999, check_9f9e3262f5df_48 1000000, check_9f9e3262f5df_48 5000000, check_9f9e3262f5df_48 5000001) =
    (false, true, true, false) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第五十一条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_9f9e3262f5df_51 := reached 20250701
theorem rule_9f9e3262f5df_51 (d : Nat) (h : check_9f9e3262f5df_51 d) (later : Nat) (le : d ≤ later) :
    check_9f9e3262f5df_51 later := reached_later h le
example : ¬ check_9f9e3262f5df_51 20250630 ∧ check_9f9e3262f5df_51 20250701 := by
  unfold check_9f9e3262f5df_51 reached
  decide

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文
第三十四条　违反本条例第十八条第一项、第二项规定的，由住房和城乡建设部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处70万元以上100万元以下的罚款，对个人并处7万元以上10万元以下的罚款。
罚款区间 · 「70万元以上100万元以下的罚款」
-/
def check_9c8f83b0b965_34 := inBand 70000000 100000000
theorem rule_9c8f83b0b965_34 (fen : Nat) :
    check_9c8f83b0b965_34 fen = true ↔ 70000000 ≤ fen ∧ fen - 70000000 ≤ 30000000 :=
  offset_iff 70000000 100000000 fen (by decide)
example : (check_9c8f83b0b965_34 69999999, check_9c8f83b0b965_34 70000000, check_9c8f83b0b965_34 100000000, check_9c8f83b0b965_34 100000001) =
    (false, true, true, false) := by decide

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文
第三十六条　违反本条例第二十七条第一款第一项、第二项规定的，由住房和城乡建设部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处5万元以上10万元以下的罚款，对个人并处1万元以上5万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_9c8f83b0b965_36 := inBand 5000000 10000000
theorem rule_9c8f83b0b965_36 (fen : Nat) :
    check_9c8f83b0b965_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9c8f83b0b965_36 4999999, check_9c8f83b0b965_36 5000000, check_9c8f83b0b965_36 10000000, check_9c8f83b0b965_36 10000001) =
    (false, true, true, false) := by decide

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文
第三十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_9c8f83b0b965_38 := reached 20200901
theorem rule_9c8f83b0b965_38 (d : Nat) (h : check_9c8f83b0b965_38 d) (later : Nat) (le : d ≤ later) :
    check_9c8f83b0b965_38 later := reached_later h le
example : ¬ check_9c8f83b0b965_38 20200831 ∧ check_9c8f83b0b965_38 20200901 := by
  unfold check_9c8f83b0b965_38 reached
  decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文
第十四条　古银杏树发生有害生物灾害、遭受人为损害或者雷击等自然损伤，出现了明显生长衰弱、濒危症状的，养护责任人应当及时采取措施并向所在地县（市、区）人民政府古银杏树主管部门报告，古银杏树主管部门应当在接到报告后3个工作日内采取抢救、复壮措施。
工作日数余量 · 「3个工作日内」
-/
def check_c530c4d65959_14 := remaining .workday 3
theorem rule_c530c4d65959_14 (used : Nat) :
    (∃ r : Int, check_c530c4d65959_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c530c4d65959_14 .workday 2, check_c530c4d65959_14 .workday 3, check_c530c4d65959_14 .workday 4, check_c530c4d65959_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文
第十五条　古银杏树死亡的，养护责任人应当及时向所在地县（市、区）人民政府古银杏树主管部门报告。古银杏树主管部门应当在接到报告后10个工作日内进行调查、核实，查明原因和责任。经确认死亡的，予以注销登记，并报上级古银杏树主管部门备案。
任何单位和个人不得擅自处理未经古银杏树主管部门确认死亡的古银杏树。
工作日数余量 · 「10个工作日内」
-/
def check_c530c4d65959_15 := remaining .workday 10
theorem rule_c530c4d65959_15 (used : Nat) :
    (∃ r : Int, check_c530c4d65959_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c530c4d65959_15 .workday 9, check_c530c4d65959_15 .workday 10, check_c530c4d65959_15 .workday 11, check_c530c4d65959_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文
第十六条　禁止下列损害古银杏树的行为：
（一）刻划钉钉，缠绕绳索铁丝，攀树折枝，剥损树皮，动土伤根；
（二）影响古银杏树正常生长的修枝、截枝行为；
（三）借用树干作支撑物或者悬挂物体；
（四）在树冠垂直投影外延5米范围内挖坑取土、采石、挖沙、淹渍或者封死地面、排烟、使用明火、堆放和倾倒有毒有害物质、铺管架线、修筑临时或者永久性建筑物；
（五）采伐、采挖、移植等采集行为；
（六）出售、收购等流转行为；
（七）法律、法规规定的其他损害行为。
禁止行为 · 「禁止下列损害古银杏树的行为：」
-/
def check_c530c4d65959_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c530c4d65959_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c530c4d65959_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c530c4d65959_16, and_assoc]
example : (check_c530c4d65959_16 false false false false false false false, check_c530c4d65959_16 false false false false false false true, check_c530c4d65959_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文
第二十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_c530c4d65959_29 := reached 20230701
theorem rule_c530c4d65959_29 (d : Nat) (h : check_c530c4d65959_29 d) (later : Nat) (le : d ≤ later) :
    check_c530c4d65959_29 later := reached_later h le
example : ¬ check_c530c4d65959_29 20230630 ∧ check_c530c4d65959_29 20230701 := by
  unfold check_c530c4d65959_29 reached
  decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第二十四条　违反本条例第十一条规定的，按下列规定处理：
（一）使用剧毒、高毒和高残留农药（含除草剂）的，由农业部门给予警告，责令改正；拒不改正的，公告违法单位名称和个人姓名；造成严重后果的，对个人可以并处一百元以上五百元以下的罚款，对农业生产经营组织可以并处一万元以上三万元以下的罚款；
（二）围栏围网养殖的，由农（渔）业部门责令限期拆除，没收违法所得；逾期不拆除的，由农（渔）业部门依法确定有关单位代为拆除，所需费用由违法行为人承担，并处一万元以上三万元以下的罚款；造成严重后果的，并处三万元以上五万元以下的罚款；
（三）投肥、投粪、投药养殖的，由生态环境部门责令停止违法行为，没收违法所得，并处五万元以上十万元以下的罚款；经处罚后，再次投肥、投粪、投药养殖的，处十万元以上三十万元以下的罚款，由发证机关吊销养殖证；
（四）使用炸鱼、毒鱼、电鱼等破坏渔业资源方法捕杀鱼类的，由农（渔）业部门没收违法所得，并处二千元以上一万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证，并处一万元以上三万元以下的罚款；情节特别严重的，可以没收渔船，并处三万元以上五万元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_2700e951775a_24 := inBand 10000 50000
theorem rule_2700e951775a_24 (fen : Nat) :
    check_2700e951775a_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2700e951775a_24 9999, check_2700e951775a_24 10000, check_2700e951775a_24 50000, check_2700e951775a_24 50001) =
    (false, true, true, false) := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第二十六条　违反本条例第十三条规定的，按下列规定处理：
（一）从事种植破坏饮用水水源所在地环境的，由农业部门责令停止违法行为，限期恢复原状；拒不停止违法行为，或者逾期仍未恢复原状的，农业部门可以指定有关组织代为履行，所需费用由违法者承担，并对其违法行为依据相关法律法规规定予以处罚；
（二）从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，处二万元以上十万元以下的罚款；个人进行游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，可以处三百元以上五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_2700e951775a_26 := inBand 2000000 10000000
theorem rule_2700e951775a_26 (fen : Nat) :
    check_2700e951775a_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2700e951775a_26 1999999, check_2700e951775a_26 2000000, check_2700e951775a_26 10000000, check_2700e951775a_26 10000001) =
    (false, true, true, false) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文
第四十七条　违反条例第十三条第二款规定，在行洪河道内种植阻碍行洪的林木和高秆作物的，由水行政主管部门责令停止违法行为，限期整改，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_df40b98d88bb_47 := inBand 1000000 5000000
theorem rule_df40b98d88bb_47 (fen : Nat) :
    check_df40b98d88bb_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_df40b98d88bb_47 999999, check_df40b98d88bb_47 1000000, check_df40b98d88bb_47 5000000, check_df40b98d88bb_47 5000001) =
    (false, true, true, false) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文
第四十八条　违反本条例第二十二条规定，建设项目的节水设施未建成或者未达到国家规定要求，擅自投入使用的，由市、县（市、区）人民政府水行政等主管部门按照各自职责责令停止使用，限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_df40b98d88bb_48 := inBand 5000000 10000000
theorem rule_df40b98d88bb_48 (fen : Nat) :
    check_df40b98d88bb_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_df40b98d88bb_48 4999999, check_df40b98d88bb_48 5000000, check_df40b98d88bb_48 10000000, check_df40b98d88bb_48 10000001) =
    (false, true, true, false) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文
第五十条　违反本条例第二十八条规定，在禁养区内从事畜禽规模养殖的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报市、县（市、区）人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_df40b98d88bb_50 := inBand 3000000 10000000
theorem rule_df40b98d88bb_50 (fen : Nat) :
    check_df40b98d88bb_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_df40b98d88bb_50 2999999, check_df40b98d88bb_50 3000000, check_df40b98d88bb_50 10000000, check_df40b98d88bb_50 10000001) =
    (false, true, true, false) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文
第五十三条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_df40b98d88bb_53 := reached 20250301
theorem rule_df40b98d88bb_53 (d : Nat) (h : check_df40b98d88bb_53 d) (later : Nat) (le : d ≤ later) :
    check_df40b98d88bb_53 later := reached_later h le
example : ¬ check_df40b98d88bb_53 20250228 ∧ check_df40b98d88bb_53 20250301 := by
  unfold check_df40b98d88bb_53 reached
  decide

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文
第三十六条　违反本条例第八条第五项规定，在公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量的，由公共场所管理者予以劝阻、制止；不听劝阻的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_33408a3b4faf_36 := inBand 20000 100000
theorem rule_33408a3b4faf_36 (fen : Nat) :
    check_33408a3b4faf_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_33408a3b4faf_36 19999, check_33408a3b4faf_36 20000, check_33408a3b4faf_36 100000, check_33408a3b4faf_36 100001) =
    (false, true, true, false) := by decide

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文
第三十八条　违反本条例第十一条第三项规定，对已竣工交付使用的建筑物进行室内装修活动，未按照规定在限定的作业时间内进行，或者未采取有效措施造成噪声污染的，由基层群众性自治组织、业主委员会或者物业服务人予以劝阻、制止；不听劝阻的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_33408a3b4faf_38 := inBand 20000 100000
theorem rule_33408a3b4faf_38 (fen : Nat) :
    check_33408a3b4faf_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_33408a3b4faf_38 19999, check_33408a3b4faf_38 20000, check_33408a3b4faf_38 100000, check_33408a3b4faf_38 100001) =
    (false, true, true, false) := by decide

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文
第三十九条　违反本条例第十七条第一款规定，按照下列规定予以处罚：
（一）未束犬链牵引、戴嘴套或者装入犬袋犬笼的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只；
（二）未即时清除犬粪且不听劝阻的，由城市管理执法部门责令予以清理或者清除；拒不清理或者清除的，处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_33408a3b4faf_39 := inBand 50000 100000
theorem rule_33408a3b4faf_39 (fen : Nat) :
    check_33408a3b4faf_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_33408a3b4faf_39 49999, check_33408a3b4faf_39 50000, check_33408a3b4faf_39 100000, check_33408a3b4faf_39 100001) =
    (false, true, true, false) := by decide

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文
第四十三条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_33408a3b4faf_43 := reached 20220701
theorem rule_33408a3b4faf_43 (d : Nat) (h : check_33408a3b4faf_43 d) (later : Nat) (le : d ≤ later) :
    check_33408a3b4faf_43 later := reached_later h le
example : ¬ check_33408a3b4faf_43 20220630 ∧ check_33408a3b4faf_43 20220701 := by
  unfold check_33408a3b4faf_43 reached
  decide

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文
第十条　在曾随文化遗址保护范围内，禁止下列行为：
（一）建坟、建窑、取土等改变遗址环境、地形地貌现状的；
（二）未经依法批准，擅自进行其他建设工程或者爆破、钻探、挖掘等作业的；
（三）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾的；
（四）涂污、刻划等损坏遗址景观、保护标志的；
（五）其他危害、破坏遗址的行为。
禁止行为 · 「在曾随文化遗址保护范围内，禁止下列行为：」
-/
def check_8fa10b9555eb_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8fa10b9555eb_10 (x1 x2 x3 x4 x5 : Bool) :
    check_8fa10b9555eb_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8fa10b9555eb_10, and_assoc]
example : (check_8fa10b9555eb_10 false false false false false, check_8fa10b9555eb_10 false false false false true, check_8fa10b9555eb_10 true false false false false) =
    (false, true, true) := by decide

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文
第十三条　任何单位和个人在建设工程或者生产活动中发现地下文物的，应当立即停止施工，采取有效措施保护现场，并及时向所在地县级人民政府文化和旅游部门报告。文化和旅游部门接到报告后，应当立即赶到现场察看，并在七日内提出处理意见。需要进行考古发掘的，在考古发掘结束前，施工单位不得擅自在考古发掘区域内继续施工或者进行生产活动。
日数余量 · 「七日内」
-/
def check_8fa10b9555eb_13 := remaining .day 7
theorem rule_8fa10b9555eb_13 (used : Nat) :
    (∃ r : Int, check_8fa10b9555eb_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8fa10b9555eb_13 .day 6, check_8fa10b9555eb_13 .day 7, check_8fa10b9555eb_13 .day 8, check_8fa10b9555eb_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文
第二十三条　违反本条例第十条规定的，按下列规定处理：
（一）建坟、建窑、取土等改变遗址环境、地形地貌现状的，由文化和旅游部门责令改正，没收违法所得，处一千元以上一万元以下的罚款；造成严重后果的，处一万元以上五万元以下的罚款；
（二）未经依法批准，擅自进行其他建设工程或者爆破、钻探、挖掘等作业的，由文化和旅游部门责令改正，给予警告；造成文物损坏或者其他严重后果的，对单位处五十万元以上五百万元以下的罚款，对个人处五万元以上五十万元以下的罚款，责令承担相关文物修缮和复原费用，由原发证机关降低资质等级；情节严重的，对单位可以处五百万元以上一千万元以下的罚款，由原发证机关吊销资质证书；
（三）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾的，由城市管理执法部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾的，由城市管理执法部门责令改正，处一百元以上一千元以下的罚款；
（四）涂污、刻划等损坏遗址景观尚不严重或损坏保护标志的，由文化和旅游部门给予警告，可以并处五百元以下的罚款。造成遗址景观损坏或者其他严重后果的，依照《中华人民共和国文物保护法》的有关规定处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_8fa10b9555eb_23 := inBand 100000 1000000
theorem rule_8fa10b9555eb_23 (fen : Nat) :
    check_8fa10b9555eb_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8fa10b9555eb_23 99999, check_8fa10b9555eb_23 100000, check_8fa10b9555eb_23 1000000, check_8fa10b9555eb_23 1000001) =
    (false, true, true, false) := by decide

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文
第二十五条　违反本条例第十二条规定，未经考古调查、勘探，擅自进行工程建设的，由文化和旅游部门责令改正，处五万元以上二十万元以下的罚款；造成严重后果的，处二十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_8fa10b9555eb_25 := inBand 5000000 20000000
theorem rule_8fa10b9555eb_25 (fen : Nat) :
    check_8fa10b9555eb_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8fa10b9555eb_25 4999999, check_8fa10b9555eb_25 5000000, check_8fa10b9555eb_25 20000000, check_8fa10b9555eb_25 20000001) =
    (false, true, true, false) := by decide

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文
第二十条　有下列情形之一的，应当及时调整撤除道路停车泊位：
（一）周边停车设施已能满足停车基本需求的；
（二）道路停车泊位影响行人、车辆正常通行的；
（三）道路需要改建、扩建及维修、养护的；
（四）其他需要撤除的情形。
任一情形 · 「有下列情形之一的，应当及时调整撤除道路停车泊位：」
-/
def check_daadd49ada24_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_daadd49ada24_20 (x1 x2 x3 x4 : Bool) :
    check_daadd49ada24_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_daadd49ada24_20, and_assoc]
example : (check_daadd49ada24_20 false false false false, check_daadd49ada24_20 false false false true, check_daadd49ada24_20 true false false false) =
    (false, true, true) := by decide

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文
第三十六条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_daadd49ada24_36 := reached 20190901
theorem rule_daadd49ada24_36 (d : Nat) (h : check_daadd49ada24_36 d) (later : Nat) (le : d ≤ later) :
    check_daadd49ada24_36 later := reached_later h le
example : ¬ check_daadd49ada24_36 20190831 ∧ check_daadd49ada24_36 20190901 := by
  unfold check_daadd49ada24_36 reached
  decide

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文
第十六条　电动自行车实行免费登记。
电动自行车所有人应当自购车之日起三十日内向公安机关交通管理部门申请登记上牌；登记上牌前，可以持有效购车发票或者其他合法来源凭证自购车之日起三十日内临时上道路行驶。
本条例施行前购买的电动自行车，已经取得号牌的，在本条例施行后继续有效。
本条例施行前购置的符合强制性国家标准的未登记上牌的电动自行车，自本条例施行之日起三个月内，电动自行车所有人应当向公安机关交通管理部门申请登记。
日数余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def check_fb02ac69ccf7_16 := remaining .day 30
theorem rule_fb02ac69ccf7_16 (used : Nat) :
    (∃ r : Int, check_fb02ac69ccf7_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fb02ac69ccf7_16 .day 29, check_fb02ac69ccf7_16 .day 30, check_fb02ac69ccf7_16 .day 31, check_fb02ac69ccf7_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文
第三十四条　违反本条例第八条规定，生产、销售的电动自行车及零部件不符合国家标准，由市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以上三倍以下罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照。
违反本条例第十条第一款规定，有拼装、改装、加装电动自行车的经营行为的，由市场监督管理部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_fb02ac69ccf7_34 := inBand 500000 5000000
theorem rule_fb02ac69ccf7_34 (fen : Nat) :
    check_fb02ac69ccf7_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fb02ac69ccf7_34 499999, check_fb02ac69ccf7_34 500000, check_fb02ac69ccf7_34 5000000, check_fb02ac69ccf7_34 5000001) =
    (false, true, true, false) := by decide

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文
第三十五条　违反本条例第十条第二款、第十九条、第二十条规定，不遵守道路通行规则，妨碍安全驾驶的，由公安机关交通管理部门责令改正，处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_fb02ac69ccf7_35 := inBand 2000 5000
theorem rule_fb02ac69ccf7_35 (fen : Nat) :
    check_fb02ac69ccf7_35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_fb02ac69ccf7_35 1999, check_fb02ac69ccf7_35 2000, check_fb02ac69ccf7_35 5000, check_fb02ac69ccf7_35 5001) =
    (false, true, true, false) := by decide

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文
第二十一条　违反本条例第七条第一款规定，探矿权人未及时对勘查区域进行清理或者未及时恢复受到破坏的地表植被的，由自然资源和城乡建设部门责令改正，可以处五万元以下罚款；拒不改正的，处五万元以上十万元以下罚款，由自然资源和城乡建设部门确定有关单位代为清理、恢复，所需费用由探矿权人承担。
违反本条例第七条第二款、第三款规定，采矿权人、非法开采行为人未依法履行矿山生态修复责任的，由自然资源和城乡建设部门责令限期改正，可以处矿区生态修复所需费用二倍以下罚款；拒不改正的，处矿区生态修复所需费用二倍以上五倍以下罚款，由责令限期改正的自然资源和城乡建设部门根据需要委托他人代为修复，所需费用由责任人承担。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_36ecfb962fd3_21 := inBand 5000000 10000000
theorem rule_36ecfb962fd3_21 (fen : Nat) :
    check_36ecfb962fd3_21 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_36ecfb962fd3_21 4999999, check_36ecfb962fd3_21 5000000, check_36ecfb962fd3_21 10000000, check_36ecfb962fd3_21 10000001) =
    (false, true, true, false) := by decide

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文
第二十三条　违反本条例第十四条规定，采矿权人、非法开采行为人、历史遗留矿山生态修复项目实施单位不履行管护责任的，由自然资源和城乡建设部门责令限期改正；逾期不改正的，由责令限期改正的自然资源和城乡建设部门委托他人管护，所需费用由责任人承担，处2万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_36ecfb962fd3_23 := inBand 2000000 5000000
theorem rule_36ecfb962fd3_23 (fen : Nat) :
    check_36ecfb962fd3_23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_36ecfb962fd3_23 1999999, check_36ecfb962fd3_23 2000000, check_36ecfb962fd3_23 5000000, check_36ecfb962fd3_23 5000001) =
    (false, true, true, false) := by decide

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文
第二十四条　违反本条例第十六条规定，采矿权人、非法开采行为人、历史遗留矿山生态修复项目实施单位拒绝、阻碍自然资源和城乡建设部门监督检查，或者在接受监督检查时弄虚作假的，由自然资源和城乡建设部门责令改正，处2万元以上5万元以下罚款；构成违反治安管理行为的，由公安机关依法予以治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_36ecfb962fd3_24 := inBand 2000000 5000000
theorem rule_36ecfb962fd3_24 (fen : Nat) :
    check_36ecfb962fd3_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_36ecfb962fd3_24 1999999, check_36ecfb962fd3_24 2000000, check_36ecfb962fd3_24 5000000, check_36ecfb962fd3_24 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
