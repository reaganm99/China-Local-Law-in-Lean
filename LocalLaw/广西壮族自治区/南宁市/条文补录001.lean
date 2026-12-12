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

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文
第十九条　五象岭核心保护区和综合利用区范围内禁止下列行为：
（一）采矿、开垦、破坏湿地，擅自挖山取土、非法弃土以及其他改变地形地貌的行为；
（二）倾倒、焚烧垃圾或者其他废弃物；
（三）燃放烟花爆竹及在非指定范围野外用火；
（四）采挖植物、采割松脂；
（五）捕捉、猎杀野生动物；
（六）法律、法规禁止的其他行为。
禁止行为 · 「五象岭核心保护区和综合利用区范围内禁止下列行为：」
-/
def check_ae646ead47a4_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ae646ead47a4_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ae646ead47a4_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ae646ead47a4_19, and_assoc]
example : (check_ae646ead47a4_19 false false false false false false, check_ae646ead47a4_19 false false false false false true, check_ae646ead47a4_19 true false false false false false) =
    (false, true, true) := by decide

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文
第二十一条　违反本条例第十三条规定，未在指定区域举办活动的，由五象岭保护管理机构责令停止活动，对主办者处一万元以上五万元以下罚款，有违法所得的，没收违法所得；造成生态环境破坏的，责令限期恢复原状或者采取其他补救措施，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；情节特别严重的，处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ae646ead47a4_21 := inBand 1000000 5000000
theorem rule_ae646ead47a4_21 (fen : Nat) :
    check_ae646ead47a4_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ae646ead47a4_21 999999, check_ae646ead47a4_21 1000000, check_ae646ead47a4_21 5000000, check_ae646ead47a4_21 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文
第二十二条　违反本条例第十七条规定，不按照专项施工方案进行施工的，由五象岭保护管理机构责令停工，处五千元以上五万元以下罚款；施工结束后不恢复生态环境的，责令限期恢复原状或者采取其他补救措施，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款；情节特别严重的，处二十万元以上五十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_ae646ead47a4_22 := inBand 500000 5000000
theorem rule_ae646ead47a4_22 (fen : Nat) :
    check_ae646ead47a4_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ae646ead47a4_22 499999, check_ae646ead47a4_22 500000, check_ae646ead47a4_22 5000000, check_ae646ead47a4_22 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文
第二十三条　违反本条例第十八条第一款规定，新建、改建、扩建坟墓的，由五象岭保护管理机构责令停止违法行为或者限期迁移，处每座坟墓五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ae646ead47a4_23 := inBand 500000 2000000
theorem rule_ae646ead47a4_23 (fen : Nat) :
    check_ae646ead47a4_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ae646ead47a4_23 499999, check_ae646ead47a4_23 500000, check_ae646ead47a4_23 2000000, check_ae646ead47a4_23 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第四十二条　道路停车位收费主体有下列情形之一的，停车位停放者有权拒付停车费用：
（一）不按照规定收费标准收取停车费的；
（二）不按照要求设置公示牌或者公示内容不全的；
（三）工作人员不佩戴统一标识和工作牌证的；
（四）拒绝提供税务部门统一监制的发票的。
任一情形 · 「道路停车位收费主体有下列情形之一的，停车位停放者有权拒付停车费用：」
-/
def check_22daafd5699d_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22daafd5699d_42 (x1 x2 x3 x4 : Bool) :
    check_22daafd5699d_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22daafd5699d_42, and_assoc]
example : (check_22daafd5699d_42 false false false false, check_22daafd5699d_42 false false false true, check_22daafd5699d_42 true false false false) =
    (false, true, true) := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第四十四条　违反本条例第十四条规定，公共停车场、专用停车场建设有下列情形之一的，由公安机关交通管理部门责令限期改正；逾期不改正的，按照下列规定处以罚款：
（一）违反第一项规定，未按照规范设置交通安全管理设施的，处一千元以上一万元以下罚款；
（二）违反第四项规定，未设置视频监控、出入口控制、车辆识别等安全技术防范系统或者系统不能正常运行的，处二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_22daafd5699d_44 := inBand 100000 1000000
theorem rule_22daafd5699d_44 (fen : Nat) :
    check_22daafd5699d_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_22daafd5699d_44 99999, check_22daafd5699d_44 100000, check_22daafd5699d_44 1000000, check_22daafd5699d_44 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第四十七条　违反本条例第三十一条第三款规定的，由公安机关交通管理部门或者城市管理综合行政执法部门按照各自权限责令改正或者恢复原状，并按照下列规定进行处罚：
（一）在道路范围内设置停车位、停车指示标志的，处二百元以上二千元以下罚款；逾期不履行的，依法实施代履行；
（二）引导他人占用道路非停车位区域停放机动车的，按照现场停车数处每辆车五百元罚款；
（三）引导他人占用道路非停车位区域停放非机动车的，按照现场停车数处每辆车五十元罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_22daafd5699d_47 := inBand 20000 200000
theorem rule_22daafd5699d_47 (fen : Nat) :
    check_22daafd5699d_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_22daafd5699d_47 19999, check_22daafd5699d_47 20000, check_22daafd5699d_47 200000, check_22daafd5699d_47 200001) =
    (false, true, true, false) := by decide

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文
第四十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_3a54d505a63c_43 := reached 20230101
theorem rule_3a54d505a63c_43 (d : Nat) (h : check_3a54d505a63c_43 d) (later : Nat) (le : d ≤ later) :
    check_3a54d505a63c_43 later := reached_later h le
example : ¬ check_3a54d505a63c_43 20221231 ∧ check_3a54d505a63c_43 20230101 := by
  unfold check_3a54d505a63c_43 reached
  decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文
第三十八条　公园内不得有下列行为：
（一）在建（构）筑物、园内其他设施和树木、山石等自然景物上乱涂写、乱刻划、乱张贴；
（二）随意堆放杂物、随地吐痰、便溺，乱扔果皮、果核、烟头、口香糖、塑料袋等废弃物；
（三）在非指定区域使用轮滑、滑板、平衡车等滑行；
（四）燃放烟花爆竹、孔明灯；
（五）在非指定区域游泳、烧烤、垂钓、宿营等；
（六）焚烧树枝树叶、垃圾及其他杂物；
（七）排放污水、废水；
（八）采挖植物，攀折花果，损毁草坪、树木；
（九）捕捞、捕捉动物，放生外来物种，恐吓、投打、伤害动物或者在非投喂区投喂动物；
（十）携带除导盲犬、扶助犬外的犬只进入非指定区域，携带公园管理机构禁止的其他宠物入园；
（十一）非法携带易燃易爆物品及其他危险品；
（十二）其他影响公园景观和环境卫生，或者妨碍他人游览、休憩的行为。
禁止行为 · 「公园内不得有下列行为：」
-/
def check_53f630ee850d_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_53f630ee850d_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_53f630ee850d_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_53f630ee850d_38, and_assoc]
example : (check_53f630ee850d_38 false false false false false false false false false false false false, check_53f630ee850d_38 false false false false false false false false false false false true, check_53f630ee850d_38 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文
第四十条　违反本条例第十六条第一款规定，公园内设置水、电、燃气、通信等管线，影响公园景观的，由城市管理综合行政执法机关或者县园林绿化行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_53f630ee850d_40 := inBand 1000000 5000000
theorem rule_53f630ee850d_40 (fen : Nat) :
    check_53f630ee850d_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_53f630ee850d_40 999999, check_53f630ee850d_40 1000000, check_53f630ee850d_40 5000000, check_53f630ee850d_40 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文
第四十一条　违反本条例第三十条第一款规定，未经公园管理机构书面同意就利用公园场地或者设施举办活动的，由城市管理综合行政执法机关或者县园林绿化行政主管部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_53f630ee850d_41 := inBand 100000 500000
theorem rule_53f630ee850d_41 (fen : Nat) :
    check_53f630ee850d_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_53f630ee850d_41 99999, check_53f630ee850d_41 100000, check_53f630ee850d_41 500000, check_53f630ee850d_41 500001) =
    (false, true, true, false) := by decide

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文
第四十二条　违反本条例规定，有下列行为之一的，政府管理的公园，由公园管理机构按下列规定进行处罚；非政府管理的公园由城市管理综合行政执法机关或者县园林绿化行政主管部门进行处罚：
（一）车辆未经准许进入公园或者经准许进入公园后不按指定路线行驶、不按指定地点停放的，责令改正；拒不改正的，对非机动车辆驾驶人处二十元以上五十元以下罚款，对机动车辆驾驶人处五十元罚款。
（二）未经准许在公园内摆摊设点，游商兜售，发放商业广告传单、宣传品的，处一百元以上五百元以下罚款，没收广告宣传单、宣传品。
（三）随地吐痰、便溺，乱扔果皮、果核、烟头、口香糖、塑料袋等废弃物的，处二十元以上五十元以下罚款；随意堆放杂物的，责令改正；拒不改正的，处五十元以上五百元以下罚款。
（四）在非指定区域使用轮滑、滑板、平衡车等滑行的，责令改正；拒不改正的，处五十元罚款。
（五）在非指定区域游泳、烧烤、垂钓、宿营的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
（六）焚烧树枝树叶等产生烟尘污染的物质的，责令改正，可以处五百元以上二千元以下的罚款。
（七）采挖植物，攀折花木，损毁草坪、树木，捕捞、捕捉动物、放生外来物种，恐吓、投打、伤害动物或者在非投喂区投喂动物的，处二百元以上二千元以下罚款。
（八）携带公园管理机构禁止的宠物入园的，责令改正，处一百元罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_53f630ee850d_42 := inBand 10000 50000
theorem rule_53f630ee850d_42 (fen : Nat) :
    check_53f630ee850d_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_53f630ee850d_42 9999, check_53f630ee850d_42 10000, check_53f630ee850d_42 50000, check_53f630ee850d_42 50001) =
    (false, true, true, false) := by decide

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文
第十八条　公益林范围内禁止下列行为：
（一）开垦、采石、采砂、采土；
（二）建坟立墓；
（三）采挖树蔸，破坏植被；
（四）在禁火区吸烟、烧香、点烛、燃放烟花爆竹；
（五）移动或者损毁监测仪器、公告牌、标志等护林设施。
禁止行为 · 「公益林范围内禁止下列行为：」
-/
def check_849f0217b32c_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_849f0217b32c_18 (x1 x2 x3 x4 x5 : Bool) :
    check_849f0217b32c_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_849f0217b32c_18, and_assoc]
example : (check_849f0217b32c_18 false false false false false, check_849f0217b32c_18 false false false false true, check_849f0217b32c_18 true false false false false) =
    (false, true, true) := by decide

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文
第二十九条　违反本条例第十八条规定，由市、县（区）林业行政主管部门按下列规定处罚：
（一）开垦对森林、林木尚未造成毁坏的，责令停止违法行为，限期恢复原状，并可处非法开垦林地每平方米10元以下罚款；开垦、采石、采砂、采土对森林、林木造成毁坏的，责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木和处毁坏林木价值一倍以上五倍以下的罚款；
（二）建坟立墓的，责令其停止违法行为，限期恢复原状，并可处被毁坏林地每平方米100元以上500元以下罚款；
（三）乱采滥挖树蔸的，责令停止违法行为，补种毁坏株数一倍至三倍的树木，可以处毁坏林木价值一倍至五倍的罚款；拒不补种树木或者补种不符合国家有关规定的，由县级以上人民政府林业主管部门组织代为补种，所需费用由违法者支付；
（四）在禁火区内吸烟、烧香、点烛的，处以50元以上300元以下罚款；
（五）在禁火区内燃放烟花爆竹的，处以200元以上1000元以下罚款；
（六）故意移动或损毁监测设施、公告牌、标志的，责令恢复原状，依法赔偿损失。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_849f0217b32c_29 := inBand 10000 50000
theorem rule_849f0217b32c_29 (fen : Nat) :
    check_849f0217b32c_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_849f0217b32c_29 9999, check_849f0217b32c_29 10000, check_849f0217b32c_29 50000, check_849f0217b32c_29 50001) =
    (false, true, true, false) := by decide

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文
第三十条　违反本条例第十九条规定，采挖公益林区内古树名木、珍贵树种向林区外移植、销售的，由市、县（区）林业行政主管部门责令停止违法行为，没收实物，并可处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_849f0217b32c_30 := inBand 100000 500000
theorem rule_849f0217b32c_30 (fen : Nat) :
    check_849f0217b32c_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_849f0217b32c_30 99999, check_849f0217b32c_30 100000, check_849f0217b32c_30 500000, check_849f0217b32c_30 500001) =
    (false, true, true, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第九条　重点管理区内个人养犬应当符合下列条件：
（一）有完全民事行为能力；
（二）有固定住所；
（三）近三年内无遗弃、虐待犬只行为记录。
全部条件 · 「重点管理区内个人养犬应当符合下列条件：」
-/
def check_858182c09009_9 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_858182c09009_9 (x1 x2 x3 : Bool) :
    check_858182c09009_9 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_858182c09009_9, and_assoc]
example : (check_858182c09009_9 true true true, check_858182c09009_9 true true false, check_858182c09009_9 false true true) =
    (true, false, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第十条　重点管理区内单位养犬应当符合下列条件：
（一）用于文物场所、仓库、施工场地看护或者其他合理用途；
（二）有健全的养犬管理制度，配备有管理人员；
（三）有犬笼、犬舍、围墙等圈养设施。
全部条件 · 「重点管理区内单位养犬应当符合下列条件：」
-/
def check_858182c09009_10 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_858182c09009_10 (x1 x2 x3 : Bool) :
    check_858182c09009_10 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_858182c09009_10, and_assoc]
example : (check_858182c09009_10 true true true, check_858182c09009_10 true true false, check_858182c09009_10 false true true) =
    (true, false, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第十二条　公安机关应当自收到养犬申请之日起十个工作日内对符合条件的犬只予以登记，并自登记之日起十日内发放养犬登记证和犬只标识牌，给犬只设置电子识别标识；对不符合条件的，不予登记并说明理由；对超过限养数量的，应当同时告知申请人三日内自行处置或者送至犬只收容救助场所。受理单位申请的，还应当进行实地核查。
公安机关在发放养犬登记证时，应当同时书面告知养犬人养犬管理规定、文明养犬要求。
禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证件。
工作日数余量 · 「自收到养犬申请之日起十个工作日内」
-/
def check_858182c09009_12 := remaining .workday 10
theorem rule_858182c09009_12 (used : Nat) :
    (∃ r : Int, check_858182c09009_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_858182c09009_12 .workday 9, check_858182c09009_12 .workday 10, check_858182c09009_12 .workday 11, check_858182c09009_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第十四条　养犬登记证有效期为一年。养犬登记证期满需继续养犬的，应当在有效期满十日前，持有效的犬只免疫证明和养犬登记证申请办理延续登记。
养犬人有下列情形之一的，应当自相关事项发生之日起十五日内，持养犬登记证件及相关材料申请办理变更或者注销登记：
（一）养犬地、养犬人变更的，申请办理变更登记；
（二）犬只死亡、失踪的，申请办理注销登记；放弃饲养的，将犬只送交犬只收容救助场所，并申请办理注销登记。
养犬人未按照规定办理延续或者注销登记，或者犬只免疫有效期满未对犬只进行狂犬病免疫接种的，由公安机关注销其养犬登记证。
养犬登记证被注销后继续在本市饲养该犬只的，应当重新申请办理养犬登记并按照规定补交养犬管理服务费。
日数余量 · 「自相关事项发生之日起十五日内」
-/
def check_858182c09009_14 := remaining .day 15
theorem rule_858182c09009_14 (used : Nat) :
    (∃ r : Int, check_858182c09009_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_858182c09009_14 .day 14, check_858182c09009_14 .day 15, check_858182c09009_14 .day 16, check_858182c09009_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第十九条　重点管理区内的单位、个人应当自养犬之日起五日内告知物业服务企业或者其他物业管理单位；未实施物业管理的，告知养犬地村（居）民委员会。
物业服务企业、其他物业管理单位或者村（居）民委员会可以向属地公安派出所申请提供本区域犬只登记信息，并在住宅小区或者村（居）委会所在地显著位置公示小区内犬只登记情况。属地公安派出所应当在十五日内提供。
对本区域内未依法办理登记的犬只，物业服务企业、其他物业管理单位或者村（居）民委员会应当及时报告属地公安派出所。对未依法办理登记和免疫的犬只，可以拒绝其进入本区域。
日数余量 · 「自养犬之日起五日内」
-/
def check_858182c09009_19 := remaining .day 5
theorem rule_858182c09009_19 (used : Nat) :
    (∃ r : Int, check_858182c09009_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_858182c09009_19 .day 4, check_858182c09009_19 .day 5, check_858182c09009_19 .day 6, check_858182c09009_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第二十八条　犬只收容救助场所对收容的犬只应当采取必要的免疫和医疗措施。
犬只收容救助场所对收容救助的流浪犬，能确定犬主的，应当通知犬主三日内认领；犬主逾期不认领的，作无主犬只处理。无法通知犬主或者不能确定犬主，且七日内无人认领的，作无主犬只处理。
犬只收容救助场所应当建立犬只领养制度，对收容救助的没收犬只、无主犬只和按照规定送交的其他犬只，允许单位和个人按照规定领养；自收容之日起六十日内无人领养的，按照有关规定处理。
日数余量 · 「自收容之日起六十日内」
-/
def check_858182c09009_28 := remaining .day 60
theorem rule_858182c09009_28 (used : Nat) :
    (∃ r : Int, check_858182c09009_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_858182c09009_28 .day 59, check_858182c09009_28 .day 60, check_858182c09009_28 .day 61, check_858182c09009_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第二十九条　政府支持和鼓励有条件的民间动物保护组织、社会团体开展流浪、弃养犬只的收容救助工作。
开展流浪、弃养犬只收容救助工作的民间动物保护组织和社会团体，应当在开展收容救助工作后五个工作日内持相关材料报属地公安机关备案。
收容救助的犬只应当依法办理养犬登记，免缴养犬管理服务费。
单位和个人领养被收容救助犬只的，应当办理变更登记，缴纳养犬管理服务费。民间动物保护组织、社会团体在办理领养手续时可以向领养人收取适当的犬只饲养、护理等成本费用。
禁止宰杀收容救助的犬只和将收容救助的犬只用于经营活动。
工作日数余量 · 「五个工作日内」
-/
def check_858182c09009_29 := remaining .workday 5
theorem rule_858182c09009_29 (used : Nat) :
    (∃ r : Int, check_858182c09009_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_858182c09009_29 .workday 4, check_858182c09009_29 .workday 5, check_858182c09009_29 .workday 6, check_858182c09009_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第三十条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：
（一）在禁止养犬区内饲养犬只或者在重点管理区内超数量饲养犬只的，责令限期改正，处每只一千元罚款；逾期不改正的，没收犬只。
（二）在重点管理区内繁殖、经营、饲养危险犬只的，责令限期改正，处每只五千元罚款；逾期不改正的，没收犬只。
（三）未经登记（含延续登记）养犬的，责令限期改正，处每只五百元罚款；逾期不改正的，没收犬只。
（四）不依法办理变更登记的，责令限期改正，可以处每只三百元罚款。未办理注销登记的，责令限期改正；拒不改正的，处每只一百元罚款。
（五）伪造、变造、涂改、冒用、转让、买卖养犬登记证件的，没收登记证件和违法所得，并处五百元以上二千元以下罚款。
（六）单位或者个人运送犬只途经重点管理区，未将犬只装入犬笼或者在重点管理区内停留超过二十四小时的，处五百元以上二千元以下罚款；情节严重的，没收犬只。
（七）民间动物保护组织和社会团体开展流浪、弃养犬只的收容救助工作不报公安机关备案或者收容救助犬只不依法办理养犬登记的，责令限期改正；拒不改正的，处二百元以上五百元以下罚款；宰杀收容救助的犬只或者将收容救助的犬只用于经营活动的，处一千元以上一万元以下罚款，并没收违法所得、动物产品和收容救助的其他犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_858182c09009_30 := inBand 20000 50000
theorem rule_858182c09009_30 (fen : Nat) :
    check_858182c09009_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_858182c09009_30 19999, check_858182c09009_30 20000, check_858182c09009_30 50000, check_858182c09009_30 50001) =
    (false, true, true, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第三十一条　违反本条例第十六条规定，有下列行为之一的，按照下列规定处理：
（一）在重点管理区内放任犬只自行出户或者在一般管理区内对攻击性强的烈性犬只不进行圈养或者拴养的，由公安机关或者乡（镇）人民政府责令改正，拒不改正的，属单位的，处以三百元以上一千元以下罚款，属个人的，处一百元以上五百元以下罚款；情节严重的，没收犬只。
（二）饲养犬只产生明显异味或者其他损害公共环境卫生的污染物，不及时清理的，由城市管理综合行政执法部门或者县人民政府确定的管理部门责令改正，拒不改正的，属单位的，处以三百元以上一千元以下罚款，属个人的，处一百元以上三百元以下罚款。
（三）遗弃、虐待犬只的，由公安机关或者乡（镇）人民政府处二百元以上五百元以下罚款；虐待犬只情节严重的，没收犬只。
（四）在住宅小区公共区域内饲养犬只的，由公安机关或者乡（镇）人民政府处五百元以上二千元以下罚款；情节严重的，没收犬只。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_858182c09009_31 := inBand 10000 50000
theorem rule_858182c09009_31 (fen : Nat) :
    check_858182c09009_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_858182c09009_31 9999, check_858182c09009_31 10000, check_858182c09009_31 50000, check_858182c09009_31 50001) =
    (false, true, true, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第三十二条　违反本条例第十七条第一项至第四项、第十八条第一款规定的，由公安机关或者乡（镇）人民政府责令改正，处一百元以上五百元以下罚款；造成严重后果的，没收犬只。其中违法携带犬只进入风景名胜区、政府管理的公园的，由管理机构进行处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_858182c09009_32 := inBand 10000 50000
theorem rule_858182c09009_32 (fen : Nat) :
    check_858182c09009_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_858182c09009_32 9999, check_858182c09009_32 10000, check_858182c09009_32 50000, check_858182c09009_32 50001) =
    (false, true, true, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第三十三条　违反本条例第二十四条第二款规定，不按照要求建立并保存病死犬只处理台账和记录的，由农业农村行政主管部门责令改正，并处三百元以上一千元以下罚款。
违反本条例第二十五条第二款规定，不及时报告未登记犬只的，由公安机关责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_858182c09009_33 := inBand 30000 100000
theorem rule_858182c09009_33 (fen : Nat) :
    check_858182c09009_33 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_858182c09009_33 29999, check_858182c09009_33 30000, check_858182c09009_33 100000, check_858182c09009_33 100001) =
    (false, true, true, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第三十五条　扣押犬只的期限为十日，扣押期间送交犬只收容救助场所临时收容救助。扣押依法解除后五日内，当事人不领回犬只的，由犬只收容救助场所按照本条例第二十八条第二款规定处理。
没收的犬只，由犬只收容救助场所收容救助。
日数余量 · 「五日内」
-/
def check_858182c09009_35 := remaining .day 5
theorem rule_858182c09009_35 (used : Nat) :
    (∃ r : Int, check_858182c09009_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_858182c09009_35 .day 4, check_858182c09009_35 .day 5, check_858182c09009_35 .day 6, check_858182c09009_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文
第二十七条　违反本条例第十九条规定，市场开办者未指定人员负责病媒生物预防控制工作，或者未完善和落实防范、消除病媒生物制度和措施的，由卫生健康主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2a2244430007_27 := inBand 100000 1000000
theorem rule_2a2244430007_27 (fen : Nat) :
    check_2a2244430007_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2a2244430007_27 99999, check_2a2244430007_27 100000, check_2a2244430007_27 1000000, check_2a2244430007_27 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文
第二十八条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_2a2244430007_28 := reached 20241101
theorem rule_2a2244430007_28 (d : Nat) (h : check_2a2244430007_28 d) (later : Nat) (le : d ≤ later) :
    check_2a2244430007_28 later := reached_later h le
example : ¬ check_2a2244430007_28 20241031 ∧ check_2a2244430007_28 20241101 := by
  unfold check_2a2244430007_28 reached
  decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第十一条　取得巡游车客运经营权并符合下列条件的企业，应当自经营权取得之日起十五日内向市、县交通运输主管部门提出申请，取得巡游车客运经营许可后方可从事经营活动：
（一）配备与经营规模相适应的经营场所、停车场地、车辆、驾驶员、管理人员，车辆产权归本企业所有；
（二）有健全的经营管理、安全管理、服务质量保障等制度；
（三）法律、法规规定的其他条件。
日数余量 · 「自经营权取得之日起十五日内」
-/
def check_402b60b11e76_11 := remaining .day 15
theorem rule_402b60b11e76_11 (used : Nat) :
    (∃ r : Int, check_402b60b11e76_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_402b60b11e76_11 .day 14, check_402b60b11e76_11 .day 15, check_402b60b11e76_11 .day 16, check_402b60b11e76_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第十六条　从事网约车客运经营的，应当符合下列条件，向市交通运输主管部门提出申请并取得网约车客运经营许可：
（一）具有企业法人资格；
（二）有国家、自治区规定的线上线下服务能力；
（三）具有与经营规模、注册车辆数量、驾驶员人数相适应的组织机构、信息系统、专职管理人员和安全生产、服务质量管理等能力；
（四）网络服务平台数据接入市交通运输主管部门的行业监管平台；
（五）法律、法规规定的其他条件。
取得网约车客运经营许可的企业应当自取得经营许可之日起十五日内，与市交通运输主管部门签订经营协议，并自协议签订之日起六个月内按照协议约定提供网约车经营服务。
日数余量 · 「自取得经营许可之日起十五日内」
-/
def check_402b60b11e76_16 := remaining .day 15
theorem rule_402b60b11e76_16 (used : Nat) :
    (∃ r : Int, check_402b60b11e76_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_402b60b11e76_16 .day 14, check_402b60b11e76_16 .day 15, check_402b60b11e76_16 .day 16, check_402b60b11e76_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第二十三条　出租汽车驾驶员不得有下列行为：
（一）异地经营；
（二）未经乘客同意搭载其他乘客同行；
（三）无正当理由拒载或者中断服务；
（四）将巡游车交给无从业资格证的人员营运，将网约车交给他人营运；
（五）网约车在巡游车专用停靠站或者上下客站候客；
（六）网约车巡游揽客、固定线路揽客等不经网约车平台揽客，或者通过未取得经营许可的网络平台提供网约车营运服务。
禁止行为 · 「出租汽车驾驶员不得有下列行为：」
-/
def check_402b60b11e76_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_402b60b11e76_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_402b60b11e76_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_402b60b11e76_23, and_assoc]
example : (check_402b60b11e76_23 false false false false false false, check_402b60b11e76_23 false false false false false true, check_402b60b11e76_23 true false false false false false) =
    (false, true, true) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第二十五条　出租汽车驾驶员有下列情形之一的，乘客可以拒付运费：
（一）不使用、不按照规定使用计程计价设备，不按照计程计价设备或者网约车平台显示的价格收费的；
（二）不按照规定提供出租汽车客运发票的；
（三）因车辆或者驾驶员原因无法完成营运的。
任一情形 · 「出租汽车驾驶员有下列情形之一的，乘客可以拒付运费：」
-/
def check_402b60b11e76_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_402b60b11e76_25 (x1 x2 x3 : Bool) :
    check_402b60b11e76_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_402b60b11e76_25, and_assoc]
example : (check_402b60b11e76_25 false false false, check_402b60b11e76_25 false false true, check_402b60b11e76_25 true false false) =
    (false, true, true) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第三十四条　巡游车车辆营运期限为八年，从车辆初始登记之日起计算。
巡游车车辆的营运期限届满，巡游车企业应当停止该车辆的营运，自车辆停止营运之日起五个工作日内，清除车身营运标志，拆除营运设施，向市、县交通运输主管部门交回相关营运证件及标志，并到公安机关交通管理部门办理相关手续。
在经营权期限内，巡游车企业需更新车辆的，应当到市、县交通运输主管部门办理更新手续。更新后的车辆可以在剩余的经营权期限内继续营运。不按照前款规定对巡游车作出处理的，不得办理车辆更新手续。
工作日数余量 · 「自车辆停止营运之日起五个工作日内」
-/
def check_402b60b11e76_34 := remaining .workday 5
theorem rule_402b60b11e76_34 (used : Nat) :
    (∃ r : Int, check_402b60b11e76_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_402b60b11e76_34 .workday 4, check_402b60b11e76_34 .workday 5, check_402b60b11e76_34 .workday 6, check_402b60b11e76_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第四十五条　出租汽车企业应当建立投诉受理制度，公布投诉方式和监督电话，即时受理乘客咨询、投诉、遗失物查找等事宜，并在受理投诉后七日内做出答复处理。
网约车企业应当实行投诉冻结机制，对乘客投诉涉及安全或者拒载等重大服务质量问题未核查处理的，不得向被投诉驾驶员派单。
日数余量 · 「七日内」
-/
def check_402b60b11e76_45 := remaining .day 7
theorem rule_402b60b11e76_45 (used : Nat) :
    (∃ r : Int, check_402b60b11e76_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_402b60b11e76_45 .day 6, check_402b60b11e76_45 .day 7, check_402b60b11e76_45 .day 8, check_402b60b11e76_45 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第四十六条　乘客认为出租汽车企业及其从业人员侵害其合法权益的，可以向市、县交通运输主管部门投诉。
市、县交通运输主管部门受理乘客投诉后，应当及时调查处理，并在受理之日起七个工作日内将调查处理结果书面答复投诉人；情况复杂的，应当在十五个工作日内书面答复投诉人。
市、县交通运输主管部门将投诉资料移送被投诉企业办理的，被投诉企业应当自接到移送的投诉资料之日起七日内将办理情况书面报交通运输主管部门。
工作日数余量 · 「七个工作日内」
-/
def check_402b60b11e76_46 := remaining .workday 7
theorem rule_402b60b11e76_46 (used : Nat) :
    (∃ r : Int, check_402b60b11e76_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_402b60b11e76_46 .workday 6, check_402b60b11e76_46 .workday 7, check_402b60b11e76_46 .workday 8, check_402b60b11e76_46 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第四十八条　违反本条例第十九条第一款规定，未取得出租汽车驾驶员从业资格证驾驶出租汽车从事营运活动的，由交通运输主管部门责令停止违法行为，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_402b60b11e76_48 := inBand 300000 1000000
theorem rule_402b60b11e76_48 (fen : Nat) :
    check_402b60b11e76_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_402b60b11e76_48 299999, check_402b60b11e76_48 300000, check_402b60b11e76_48 1000000, check_402b60b11e76_48 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第四十九条　巡游车企业有下列行为之一的，由交通运输主管部门责令改正，按照以下规定处罚：
（一）违反第十一条第一项规定，使用不属于本企业法人财产的巡游车营运的，按照每辆车辆处二千元以上二万元以下罚款；情节严重的，吊销巡游车客运经营许可证；
（二）违反本条例第三十四条第二款规定，巡游车车辆营运期限届满仍继续营运的，按照每辆车辆处三千元以上一万元以下罚款；未清除车身营运标志、拆除营运设施，或者未交回相关营运证件及标志的，责令改正，按照每辆车辆处五百元以上一千元以下罚款。
任一情形 · 「巡游车企业有下列行为之一的，由交通运输主管部门责令改正，按照以下规定处罚：」
-/
def check_402b60b11e76_49 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_402b60b11e76_49 (x1 x2 : Bool) :
    check_402b60b11e76_49 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_402b60b11e76_49]
example : (check_402b60b11e76_49 false false, check_402b60b11e76_49 false true, check_402b60b11e76_49 true false) =
    (false, true, true) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第五十条　网约车企业违反本条例第三十八条第一项至第三项规定和第三十九条规定的，由交通运输主管部门责令限期改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；情节特别严重的，责令停业整顿或者吊销网约车客运经营许可证。
网约车企业不具备本条例第十六条规定条件的，责令停业整顿；整顿不合格的，撤销网约车客运经营许可。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_402b60b11e76_50 := inBand 500000 1000000
theorem rule_402b60b11e76_50 (fen : Nat) :
    check_402b60b11e76_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_402b60b11e76_50 499999, check_402b60b11e76_50 500000, check_402b60b11e76_50 1000000, check_402b60b11e76_50 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第五十一条　出租汽车企业有下列情形之一的，由交通运输主管部门按照下列规定进行处罚：
（一）违反本条例第二十一条第一项规定，未建立健全车辆和驾驶员档案或者不按照要求报送安全和行业稳定的资料和信息的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；
（二）违反本条例第二十一条第二项规定，将车辆交给无从业资格证的人员营运的，责令改正，处一千元以上五千元以下罚款；
（三）违反本条例第二十六条第二款规定，向出租汽车驾驶员收取或者变相收取手续费、发票费、高额抵押金或者保证金的，责令退还所收费用，处二千元以上二万元以下罚款。
任一情形 · 「出租汽车企业有下列情形之一的，由交通运输主管部门按照下列规定进行处罚：」
-/
def check_402b60b11e76_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_402b60b11e76_51 (x1 x2 x3 : Bool) :
    check_402b60b11e76_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_402b60b11e76_51, and_assoc]
example : (check_402b60b11e76_51 false false false, check_402b60b11e76_51 false false true, check_402b60b11e76_51 true false false) =
    (false, true, true) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第五十二条　违反本条例规定，出租汽车车辆有下列情形之一的，由交通运输主管部门责令改正、停止营运，并按照每辆车辆处五百元以上二千元以下罚款：
（一）违反本条例第十五条第一款、第十八条规定，车辆不符合规定标准的；
（二）违反本条例第二十九条规定，不符合车辆一级技术等级要求仍继续营运的。
违反本条例第十五条第二款规定，未取得巡游车车辆营运证的机动车设置巡游车顶灯、空车待租标示、计程计价设备等营运设施、标志或者类似的设施、标志的，处一万元以上三万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_402b60b11e76_52 := inBand 50000 200000
theorem rule_402b60b11e76_52 (fen : Nat) :
    check_402b60b11e76_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_402b60b11e76_52 49999, check_402b60b11e76_52 50000, check_402b60b11e76_52 200000, check_402b60b11e76_52 200001) =
    (false, true, true, false) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第五十三条　出租汽车驾驶员有下列情形之一的，由交通运输主管部门责令改正，按照下列规定进行处罚：
（一）违反本条例第二十三条第一项至第五项规定的，处二百元以上三千元以下罚款；
（二）违反本条例第二十三条第六项规定的，处一千元以上一万元以下罚款；情节严重的，吊销从业资格证；
（三）违反本条例第三十三条第二款规定，计程计价设备达到检定周期或者失准时未停止载客的，处二百元以上一千元以下罚款；
（四）违反本条例第三十五条第三款规定，在巡游车停靠站候客时不依次排队、不按序发车，离车招揽乘客的，处一千元以上三千元以下罚款。
违反本条例第三十五条第三款规定，出租汽车驾驶员欺行霸市、强行拉客的，除公安机关依法处罚外，情节严重的，由交通运输主管部门吊销从业资格证。
罚款区间 · 「二百元以上三千元以下罚款」
-/
def check_402b60b11e76_53 := inBand 20000 300000
theorem rule_402b60b11e76_53 (fen : Nat) :
    check_402b60b11e76_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_402b60b11e76_53 19999, check_402b60b11e76_53 20000, check_402b60b11e76_53 300000, check_402b60b11e76_53 300001) =
    (false, true, true, false) := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文
第二十九条　历史建筑保护责任人应当履行下列责任：
（一）按照历史建筑保护方案（图则）的要求对历史建筑进行日常管理、维护修缮以及安全防护；
（二）保护历史建筑的立面造型、结构体系、色调、基本平面布局和特色内部装饰等体现历史建筑核心价值的元素；
（三）出租、出借历史建筑时，应当与承租人、使用人书面约定历史建筑的保护责任；
（四）法律、法规规定的其他责任。
历史建筑有损毁危险的，保护责任人应当立即报告所在地的县（市、区）人民政府住房和城乡建设部门，并采取保护措施。
保护责任人发生变更的，原保护责任人应当在变更发生之日起三十日内告知县（市、区）人民政府住房和城乡建设部门。
日数余量 · 「三十日内」
-/
def check_341b2698eb44_29 := remaining .day 30
theorem rule_341b2698eb44_29 (used : Nat) :
    (∃ r : Int, check_341b2698eb44_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_341b2698eb44_29 .day 29, check_341b2698eb44_29 .day 30, check_341b2698eb44_29 .day 31, check_341b2698eb44_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文
第三十三条　历史建筑保护范围内禁止下列行为：
（一）在建筑物上刻划、涂污；
（二）在建筑物内堆放易燃、易爆和腐蚀性的物品；
（三）违法搭建建筑物、构筑物；
（四）拆改体现历史建筑核心价值的元素、特色构件等；
（五）损坏建筑主体承重结构或者其他危害建筑物结构安全的行为；
（六）其他影响历史建筑保护的行为。
禁止行为 · 「历史建筑保护范围内禁止下列行为：」
-/
def check_341b2698eb44_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_341b2698eb44_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_341b2698eb44_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_341b2698eb44_33, and_assoc]
example : (check_341b2698eb44_33 false false false false false false, check_341b2698eb44_33 false false false false false true, check_341b2698eb44_33 true false false false false false) =
    (false, true, true) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第九条　管廊工程设计应当符合有关标准和规范的要求，积极推广应用新工艺、新材料和新设备。
管廊建设单位应当就管廊工程的设计方案征求管廊运营、管线等相关单位的意见，相关单位应当在七个工作日内答复。
工作日数余量 · 「七个工作日内」
-/
def check_a61a62e2ed06_9 := remaining .workday 7
theorem rule_a61a62e2ed06_9 (used : Nat) :
    (∃ r : Int, check_a61a62e2ed06_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_a61a62e2ed06_9 .workday 6, check_a61a62e2ed06_9 .workday 7, check_a61a62e2ed06_9 .workday 8, check_a61a62e2ed06_9 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第十条　城市新区、各类园区、成片开发区域的新建道路，应当根据功能需求同步建设管廊。
老城区应当结合旧城更新、道路改造、河道治理、地下空间开发、给排水以及其他市政管网改造项目等，因地制宜、统筹安排管廊建设。
有下列情形之一的，应当优先建设管廊：
（一）交通流量较大和管线密集的城市主干道；
（二）地下轨道交通、地下综合体等地段；
（三）城市高强度开发区、重要公共空间；
（四）主要道路交叉口、道路与铁路的交叉处。
任一情形 · 「有下列情形之一的，应当优先建设管廊：」
-/
def check_a61a62e2ed06_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a61a62e2ed06_10 (x1 x2 x3 x4 : Bool) :
    check_a61a62e2ed06_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a61a62e2ed06_10, and_assoc]
example : (check_a61a62e2ed06_10 false false false false, check_a61a62e2ed06_10 false false false true, check_a61a62e2ed06_10 true false false false) =
    (false, true, true) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第二十一条　因建设工程施工需要移动、改建管廊的，建设单位应当进行评估，并依法办理相关手续。自然资源部门在办理建设工程规划许可前应当征求管廊主管部门的意见，管廊主管部门应当在三个工作日内答复。
经批准移动、改建管廊的，管廊运营单位应当及时通知相关管线单位，移动、改建管廊所产生的费用由工程建设单位承担。
工作日数余量 · 「三个工作日内」
-/
def check_a61a62e2ed06_21 := remaining .workday 3
theorem rule_a61a62e2ed06_21 (used : Nat) :
    (∃ r : Int, check_a61a62e2ed06_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a61a62e2ed06_21 .workday 2, check_a61a62e2ed06_21 .workday 3, check_a61a62e2ed06_21 .workday 4, check_a61a62e2ed06_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第二十三条　在管廊安全控制区内，除应急抢险以外，进行影响管廊安全的施工作业的，作业单位应当制定安全防护方案和监测方案；施工作业对管廊安全影响较大或者管廊建设、运营单位认为有必要的，作业单位应当委托有资质的机构进行安全评估；安全防护方案、监测方案和安全评估报告应当在施工前抄送管廊建设或者运营单位。施工作业需要办理建设工程规划许可的，自然资源部门应当在许可前征求管廊主管部门的意见，管廊主管部门应当在三个工作日内答复。
前款所称的施工作业包括：
（一）新建、改建、扩建或者拆除建（构）筑物；
（二）敷设管线、地面堆载、基坑开挖、爆破、桩基础施工、顶进、灌浆、锚杆、钻探；
（三）修建塘堰（围堰）、开挖河道水渠；
（四）在过江（河、湖）管廊周围实施河道疏浚、清淤、吹填等活动；
（五）大幅度增加或者减少载荷的活动；
（六）其他可能危害管廊安全的施工作业。
在管廊安全保护区内，除必需的市政、交通、环卫、园林、国防、人防工程和对允许保留的建（构）筑物进行必要维修以外，不得进行建设活动。
工作日数余量 · 「三个工作日内」
-/
def check_a61a62e2ed06_23 := remaining .workday 3
theorem rule_a61a62e2ed06_23 (used : Nat) :
    (∃ r : Int, check_a61a62e2ed06_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a61a62e2ed06_23 .workday 2, check_a61a62e2ed06_23 .workday 3, check_a61a62e2ed06_23 .workday 4, check_a61a62e2ed06_23 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第二十六条　禁止下列危害管廊安全的行为：
（一）擅自占用管廊或者损坏管廊；
（二）在管廊安全控制区和管廊内堆（排）放易燃、易爆或者有腐蚀性的危险化学品；
（三）向管廊内或者在管廊内堆放垃圾、杂物，倾倒或者排放污水、建筑泥浆，在管廊的人员出入口、通风口、吊装口堆放物品；
（四）覆盖、涂改、移动、损坏管廊的边界标识、安全警示标识和工程质量责任永久性标牌等标识、标牌；
（五）擅自开启孔口盖板；
（六）擅自进入管廊；
（七）其他危害管廊安全的行为。
禁止行为 · 「禁止下列危害管廊安全的行为：」
-/
def check_a61a62e2ed06_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a61a62e2ed06_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a61a62e2ed06_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a61a62e2ed06_26, and_assoc]
example : (check_a61a62e2ed06_26 false false false false false false false, check_a61a62e2ed06_26 false false false false false false true, check_a61a62e2ed06_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十一条　违反本条例第十二条第三款规定，未按照规定设置工程质量责任永久性标牌的，由城市管理综合行政执法机关或者县管廊主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a61a62e2ed06_31 := inBand 500000 2000000
theorem rule_a61a62e2ed06_31 (fen : Nat) :
    check_a61a62e2ed06_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a61a62e2ed06_31 499999, check_a61a62e2ed06_31 500000, check_a61a62e2ed06_31 2000000, check_a61a62e2ed06_31 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十二条　违反本条例第十四条规定，未在规定时间内移交相关资料，或者移交的相关资料不真实、不准确、不完整的，由城市管理综合行政执法机关或者县管廊主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a61a62e2ed06_32 := inBand 1000000 10000000
theorem rule_a61a62e2ed06_32 (fen : Nat) :
    check_a61a62e2ed06_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a61a62e2ed06_32 999999, check_a61a62e2ed06_32 1000000, check_a61a62e2ed06_32 10000000, check_a61a62e2ed06_32 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十四条　违反本条例第十八条第一项至第三项、第五项至第九项规定，未履行相应义务的，由城市管理综合行政执法机关或者县管廊主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a61a62e2ed06_34 := inBand 1000000 10000000
theorem rule_a61a62e2ed06_34 (fen : Nat) :
    check_a61a62e2ed06_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a61a62e2ed06_34 999999, check_a61a62e2ed06_34 1000000, check_a61a62e2ed06_34 10000000, check_a61a62e2ed06_34 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十五条　违反本条例第十九条规定，未履行相应义务的，由城市管理综合行政执法机关或者县管廊主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a61a62e2ed06_35 := inBand 1000000 10000000
theorem rule_a61a62e2ed06_35 (fen : Nat) :
    check_a61a62e2ed06_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a61a62e2ed06_35 999999, check_a61a62e2ed06_35 1000000, check_a61a62e2ed06_35 10000000, check_a61a62e2ed06_35 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十六条　违反本条例第二十条规定，未征求管廊运营单位意见或者事先未与相邻管线单位协商一致进行管线变更的，由城市管理综合行政执法机关或者县管廊主管部门责令改正，处一万元以上三万元以下罚款；未经管廊运营单位同意擅自移动、改建管廊附属设施的，责令改正，处三万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a61a62e2ed06_36 := inBand 1000000 3000000
theorem rule_a61a62e2ed06_36 (fen : Nat) :
    check_a61a62e2ed06_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a61a62e2ed06_36 999999, check_a61a62e2ed06_36 1000000, check_a61a62e2ed06_36 3000000, check_a61a62e2ed06_36 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十七条　违反本条例第十八条第四项、第二十二条第二款规定，未在管廊的人员出入口、通风口、吊装口外部设立安全警示标识，或者未在管廊安全保护区、安全控制区的显著位置设置边界标识或者安全警示标识的，由城市管理综合行政执法机关或者县管廊主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a61a62e2ed06_37 := inBand 500000 2000000
theorem rule_a61a62e2ed06_37 (fen : Nat) :
    check_a61a62e2ed06_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a61a62e2ed06_37 499999, check_a61a62e2ed06_37 500000, check_a61a62e2ed06_37 2000000, check_a61a62e2ed06_37 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十八条　违反本条例第二十三条第一款规定，未按照规定抄送安全防护方案、监测方案或者安全评估报告的，由城市管理综合行政执法机关或者县管廊主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
违反本条例第二十三条第三款规定，在管廊安全保护区内进行建设活动的，由城市管理综合行政执法机关或者县管廊主管部门责令改正，处三万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_a61a62e2ed06_38 := inBand 10000000 20000000
theorem rule_a61a62e2ed06_38 (fen : Nat) :
    check_a61a62e2ed06_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a61a62e2ed06_38 9999999, check_a61a62e2ed06_38 10000000, check_a61a62e2ed06_38 20000000, check_a61a62e2ed06_38 20000001) =
    (false, true, true, false) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十九条　违反本条例第二十六条规定，实施危害管廊安全的行为的，由城市管理综合行政执法机关或者县管廊主管部门责令改正，按照以下规定处罚：
（一）违反第一项、第二项规定的，处三万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款；
（二）违反第三项规定的，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款；
（三）违反第四项、第五项规定的，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；
（四）违反第六项规定的，处一千元罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a61a62e2ed06_39 := inBand 10000000 50000000
theorem rule_a61a62e2ed06_39 (fen : Nat) :
    check_a61a62e2ed06_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a61a62e2ed06_39 9999999, check_a61a62e2ed06_39 10000000, check_a61a62e2ed06_39 50000000, check_a61a62e2ed06_39 50000001) =
    (false, true, true, false) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文
第十七条　根据常务委员会立法计划安排提请常务委员会审议的法规案，应当在常务委员会会议举行的二十日前按照本条例第十六条规定的要求，将法规草案相关材料提交常务委员会办事机构，常务委员会办事机构应当在一个工作日内将相关材料送有关的专门委员会审查。
经审查，材料不齐全的，限期补充材料。未在常务委员会会议召开二十日前提交相关材料的，有关的专门委员会可以向主任会议建议暂不列入本次常务委员会会议议程。
工作日数余量 · 「一个工作日内」
-/
def check_1cf7b48db569_17 := remaining .workday 1
theorem rule_1cf7b48db569_17 (used : Nat) :
    (∃ r : Int, check_1cf7b48db569_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_1cf7b48db569_17 .workday 0, check_1cf7b48db569_17 .workday 1, check_1cf7b48db569_17 .workday 2, check_1cf7b48db569_17 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文
第五十四条　地方性法规应当自批准之日起三十日内在市人民代表大会常务委员会公报和南宁人大网以及南宁日报上发布公告予以公布，并自公布之日起十日内将有关材料送自治区人民代表大会常务委员会。
在常务委员会公报上刊登的地方性法规文本为标准文本。
法规公布和报送备案的具体工作由常务委员会法制工作机构负责。
日数余量 · 「自批准之日起三十日内」
-/
def check_1cf7b48db569_54 := remaining .day 30
theorem rule_1cf7b48db569_54 (used : Nat) :
    (∃ r : Int, check_1cf7b48db569_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1cf7b48db569_54 .day 29, check_1cf7b48db569_54 .day 30, check_1cf7b48db569_54 .day 31, check_1cf7b48db569_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文
第五十九条　地方性法规解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在解释后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_1cf7b48db569_59 := remaining .day 30
theorem rule_1cf7b48db569_59 (used : Nat) :
    (∃ r : Int, check_1cf7b48db569_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1cf7b48db569_59 .day 29, check_1cf7b48db569_59 .day 30, check_1cf7b48db569_59 .day 31, check_1cf7b48db569_59 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文
第六十三条　地方性法规规定有关国家机关对专门事项作出配套规定的，除法规对制定期限另有规定外，有关国家机关应当自地方性法规施行之日起一年内作出规定，并自公布后三十日内报常务委员会备案。
有关国家机关未能在期限内作出配套规定的，应当向主任会议报告并说明情况。
日数余量 · 「三十日内」
-/
def check_1cf7b48db569_63 := remaining .day 30
theorem rule_1cf7b48db569_63 (used : Nat) :
    (∃ r : Int, check_1cf7b48db569_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1cf7b48db569_63 .day 29, check_1cf7b48db569_63 .day 30, check_1cf7b48db569_63 .day 31, check_1cf7b48db569_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第十三条　城乡容貌和环境卫生责任区的责任人应当履行下列义务：
（一）按规定配备环境卫生设施，并保持整洁、完好。
（二）保证责任区内的建（构）筑物和设施、场地符合城乡容貌和环境卫生标准。
（三）对责任区内违反城乡容貌和环境卫生管理规定的行为予以制止。
责任人违反前款第一项规定的，责令限期改正。逾期不改正的，城市建成区范围内的处五百元以上二千元以下罚款，乡（镇）建成区范围内的处二百元以上一千元以下罚款。
承担城乡容貌和环境卫生责任的相关行政机关或者事业单位不履行相关义务的，责令限期改正，可以对直接负责的主管人员和直接责任人给予行政处分。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_51533e75f860_13 := inBand 50000 200000
theorem rule_51533e75f860_13 (fen : Nat) :
    check_51533e75f860_13 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_51533e75f860_13 49999, check_51533e75f860_13 50000, check_51533e75f860_13 200000, check_51533e75f860_13 200001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第十四条　新（改、扩）建建筑物上的安全网、空调设施托架等设施应当按照容貌标准设置。建（构）筑物顶部和临街立面不得设置影响容貌的遮雨（阳）棚。违反规定的，责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
建（构）筑物顶部应当保持整洁，不得堆放杂物。主、次干道临街建筑物的外走廊、阳台外和窗外不得晾晒、吊挂和堆放有碍市容的物品。违反规定的，责令限期改正；逾期不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_51533e75f860_14 := inBand 10000 100000
theorem rule_51533e75f860_14 (fen : Nat) :
    check_51533e75f860_14 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_51533e75f860_14 9999, check_51533e75f860_14 10000, check_51533e75f860_14 100000, check_51533e75f860_14 100001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第十五条　新（改、扩）建建设项目需要设立分界的，应当以绿篱、花坛、栅栏、透景围栏或者半透景围墙等形式分界并保持整洁美观。
新（改、扩）建道路绿化带内的泥土高度应低于道路侧缘石。
公共绿地内的垃圾杂物应当及时清除。违反规定的，责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_51533e75f860_15 := inBand 5000 50000
theorem rule_51533e75f860_15 (fen : Nat) :
    check_51533e75f860_15 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_51533e75f860_15 4999, check_51533e75f860_15 5000, check_51533e75f860_15 50000, check_51533e75f860_15 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第十六条　设置导向牌、指路标志牌、区域地图和街道里巷牌、门牌等标识牌应当符合相关标准，并保持整齐、醒目和完好；配套使用少数民族文字、外国文字的，应当符合规范。违反规定的，责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_51533e75f860_16 := inBand 10000 50000
theorem rule_51533e75f860_16 (fen : Nat) :
    check_51533e75f860_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_51533e75f860_16 9999, check_51533e75f860_16 10000, check_51533e75f860_16 50000, check_51533e75f860_16 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第十七条　设置景观照明设施、户外广告设施应当符合有关规定并保持完好，出现破（污）损、断亮或者其他影响容貌的情形的，应当及时清洁、维修或者更换。违反规定的，责令限期改正；逾期不改正的，城市建成区范围内的处三百元以上一千元以下罚款；乡（镇）建成区范围内的处一百元以上五百元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_51533e75f860_17 := inBand 30000 100000
theorem rule_51533e75f860_17 (fen : Nat) :
    check_51533e75f860_17 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_51533e75f860_17 29999, check_51533e75f860_17 30000, check_51533e75f860_17 100000, check_51533e75f860_17 100001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第十八条　道路及其附属设施的容貌应当符合下列要求，违反规定的，责令限期改正；逾期不改正的，城市建成区范围内的处五百元以上二千元以下罚款，乡（镇）建成区范围内的处一百元以上五百元以下罚款：
（一）路面平整，路缘石、无障碍设施完好，出现缺损的，应当及时修复；
（二）路面干净整洁，口香糖残渣、瓜果皮核、纸屑、烟头、污水、油垢、粪便等垃圾应当及时清除；
（三）道路的隔离墩、防护栏、防护墙等设施整洁完好；出现破（污）损的，应当及时清洗、修复、更换。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_51533e75f860_18 := inBand 50000 200000
theorem rule_51533e75f860_18 (fen : Nat) :
    check_51533e75f860_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_51533e75f860_18 49999, check_51533e75f860_18 50000, check_51533e75f860_18 200000, check_51533e75f860_18 200001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十条　道路和其他公共场地上设置的井盖应当保持完好、正位。出现破损、移位或者丢失的，应当及时设置警示标志、护栏等临时防护措施并在24小时内维修更换。违反规定的，责令限期改正，处每处五百元以上三千元以下罚款。
供电、通信、交通、消防等公共设施应当保持完好；出现破损、缺失的，应当及时维修、更换。违反规定的，责令限期改正；逾期不改正的，城市建成区范围内的处一千元以上一万元以下罚款，乡（镇）建成区范围内的处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_51533e75f860_20 := inBand 50000 300000
theorem rule_51533e75f860_20 (fen : Nat) :
    check_51533e75f860_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_51533e75f860_20 49999, check_51533e75f860_20 50000, check_51533e75f860_20 300000, check_51533e75f860_20 300001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十一条　道路两旁或者其他公共场所设置的体育器械、报刊亭、城市雕塑等设施应当保持整洁美观、使用安全。出现破（污）损的，应当及时清洁、维修或者更换。违反规定的，责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_51533e75f860_21 := inBand 10000 50000
theorem rule_51533e75f860_21 (fen : Nat) :
    check_51533e75f860_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_51533e75f860_21 9999, check_51533e75f860_21 10000, check_51533e75f860_21 50000, check_51533e75f860_21 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十二条　禁止占道摆摊设点、沿街叫卖。违反规定的，处一百元以上一千元以下罚款；对无照经营经劝阻无效的，可以扣押从事无照经营活动的工具、设备、原材料、产品（商品）等财物，并没收违法所得。
城乡容貌环境卫生行政主管部门、乡（镇）人民政府可以在道路两侧统一规划设置应季瓜果销售和修（补）鞋等与群众日常生活密切相关的临时摊点。临时摊点应当按照规定的地点和时段有序经营，保持经营场地清洁。违反规定的，责令改正，处五十元以上五百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_51533e75f860_22 := inBand 10000 100000
theorem rule_51533e75f860_22 (fen : Nat) :
    check_51533e75f860_22 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_51533e75f860_22 9999, check_51533e75f860_22 10000, check_51533e75f860_22 100000, check_51533e75f860_22 100001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十四条　住宅小区应当保持环境整洁卫生，不得乱扔垃圾，不得占用公共场所堆放杂物。违反规定的，责令改正，对乱扔垃圾、乱堆杂物的处五十元以上二百元以下罚款，对不及时清扫保洁的处一百元以上一千元以下罚款。
住宅小区内的车辆应当在划定的车位内有序停放，不得堵塞道路。违反规定的，责令改正，对机动车处一百元罚款，对非机动车处二十元罚款。
不得擅自占用住宅小区内的道路、公共场地或者其他共用部位、共用设施设备摆摊设点经营。违反规定的，由住房行政主管部门或者其委托的部门按照有关规定进行处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_51533e75f860_24 := inBand 5000 20000
theorem rule_51533e75f860_24 (fen : Nat) :
    check_51533e75f860_24 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_51533e75f860_24 4999, check_51533e75f860_24 5000, check_51533e75f860_24 20000, check_51533e75f860_24 20001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十五条　禁止在道路及其他公共场所的护栏、路牌、电杆、路灯杆等设施上晾晒物品。违反规定的，责令立即改正；拒不改正的，可以扣押晾晒的物品，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_51533e75f860_25 := inBand 5000 20000
theorem rule_51533e75f860_25 (fen : Nat) :
    check_51533e75f860_25 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_51533e75f860_25 4999, check_51533e75f860_25 5000, check_51533e75f860_25 20000, check_51533e75f860_25 20001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十六条　禁止擅自在道路规划红线或者现状道路边线与建筑物外缘之间的开放式场地进行经营、作业、摆放广告牌、灯箱，或者展示商品、堆放物品；禁止临街店铺跨门槛、窗经营。违反规定的，责令改正；拒不改正的，可以扣押经营物品和与违法行为有关的工具，处二百元以上一千元以下罚款。
前款所称的跨门槛、窗经营是指在店铺门、窗垂直投影线以外进行的经营活动。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_51533e75f860_26 := inBand 20000 100000
theorem rule_51533e75f860_26 (fen : Nat) :
    check_51533e75f860_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_51533e75f860_26 19999, check_51533e75f860_26 20000, check_51533e75f860_26 100000, check_51533e75f860_26 100001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十七条　城乡容貌环境卫生行政主管部门、乡（镇）人民政府应当按照规划及便民原则，在公共场所设置公共信息栏。
禁止在道路、建（构）筑物、设施上乱涂写、乱刻画、乱张贴或者乱悬挂。违反规定的，责令清除，并对违法行为人按每处一百元以上一千元以下处以罚款；指使他人涂写、刻画、张贴的，按照对违法行为人的罚款数额的五倍处以罚款。
禁止在公共场所散发广告传单。违反规定的，责令改正，处一百元以上五百元以下罚款，并没收广告传单。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_51533e75f860_27 := inBand 10000 50000
theorem rule_51533e75f860_27 (fen : Nat) :
    check_51533e75f860_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_51533e75f860_27 9999, check_51533e75f860_27 10000, check_51533e75f860_27 50000, check_51533e75f860_27 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十八条　公共水域的容貌应当符合下列要求，违反规定的，责令改正，城市建成区范围内的处五百元以上一千元以下罚款，乡（镇）建成区范围内的处一百元以上五百元以下罚款：
（一）水面无漂浮垃圾、杂物；
（二）驳岸、护栏、涵闸、泵站、亲水平台等设施外观与周围环境相协调，无违章悬挂物品，无存积污物、垃圾；
（三）重点地区临河驳岸的排水口设置在隐蔽处或者采取措施遮挡，保持驳岸立面整洁；
（四）停泊船只保持外观容貌整洁。
连接城市公共水域的雨水管道应当在其入口处设置拦污栅或者沉沙井，防止垃圾排入。违反规定的，责令改正，城市建成区范围内的处五百元以上五千元以下罚款，乡（镇）建成区范围内的处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_51533e75f860_28 := inBand 50000 100000
theorem rule_51533e75f860_28 (fen : Nat) :
    check_51533e75f860_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_51533e75f860_28 49999, check_51533e75f860_28 50000, check_51533e75f860_28 100000, check_51533e75f860_28 100001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第二十九条　禁止下列影响环境卫生整洁的行为，违反规定的，责令改正，城市建成区范围内的处五十元以上五百元以下罚款，乡（镇）建成区范围内的处二十元以上二百元以下罚款：
（一）随地吐痰、便溺；
（二）随地乱丢口香糖残渣、瓜果皮核、纸屑、食品包装物和烟头等废弃物；
（三）从建（构）筑物或者车辆内向外泼水、抛掷废弃物；
（四）乱倒（扔）生活垃圾、污水、粪便、动物尸体等废弃物；
（五）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（六）在道路或者公共场所抛撒或者焚烧冥器、冥钞等丧葬
用品。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_51533e75f860_29 := inBand 5000 50000
theorem rule_51533e75f860_29 (fen : Nat) :
    check_51533e75f860_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_51533e75f860_29 4999, check_51533e75f860_29 5000, check_51533e75f860_29 50000, check_51533e75f860_29 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十条　禁止在临街庭院的围墙外违规搭建厕所、禽畜围栏以及堆放垃圾、杂物和粪肥。违反规定的，责令限期改正；逾期不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_51533e75f860_30 := inBand 5000 20000
theorem rule_51533e75f860_30 (fen : Nat) :
    check_51533e75f860_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_51533e75f860_30 4999, check_51533e75f860_30 5000, check_51533e75f860_30 20000, check_51533e75f860_30 20001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十一条　从事机动车辆清洗、维修等经营活动的，应当采取措施防止污水、废油外流，避免影响周围环境卫生。违反规定的，责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_51533e75f860_31 := inBand 10000 100000
theorem rule_51533e75f860_31 (fen : Nat) :
    check_51533e75f860_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_51533e75f860_31 9999, check_51533e75f860_31 10000, check_51533e75f860_31 100000, check_51533e75f860_31 100001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十二条　城市建成区、县人民政府所在地的镇建成区范围内，禁止施工车辆轮胎带泥在道路行驶，污染道路；城市建成区、乡（镇）建成区范围内车辆自身的燃油、润滑油、液压油等液体物质和运输的建筑垃圾及其他散体、流体物质，不得泄（遗、撒）漏污染道路。违反规定的，可以扣押车辆并责令立即清理，不能自行清理的，代为清理，清理费用由责任人承担，并按照被污染道路面积处以每平方米十五元以上四十元以下罚款。
在城市建成区、县人民政府所在地的镇建成区范围内，从事建筑垃圾运输活动应当依法取得建筑垃圾处置许可。违反规定的，责令改正，可以扣押车辆，对个人处二千元以上一万元以下罚款，对单位处五千元以上三万元以下罚款。
罚款区间 · 「十五元以上四十元以下罚款」
-/
def check_51533e75f860_32 := inBand 1500 4000
theorem rule_51533e75f860_32 (fen : Nat) :
    check_51533e75f860_32 fen = true ↔ 1500 ≤ fen ∧ fen - 1500 ≤ 2500 :=
  offset_iff 1500 4000 fen (by decide)
example : (check_51533e75f860_32 1499, check_51533e75f860_32 1500, check_51533e75f860_32 4000, check_51533e75f860_32 4001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十三条　城市建成区、县人民政府所在地的镇建成区范围内，除因教学、科研等特殊需要饲养的以外，不得饲养家禽家畜；其他乡（镇）建成区范围内不得放养家禽家畜。违反规定的，责令限期处理。逾期不处理的，予以没收，对个人处五十元以上五百元以下罚款，对养殖专业户处五百元以上二千元以下罚款。
居民饲养信鸽应当符合体育行政部门的有关规定，具备相应的条件，并采取措施防止影响城乡容貌和环境卫生。违反规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
居民饲养宠物不得影响环境卫生，对宠物在公共场所产生的粪便应当立即自行清除。违反规定的，责令立即清除；拒不清除的，处二百元罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_51533e75f860_33 := inBand 5000 50000
theorem rule_51533e75f860_33 (fen : Nat) :
    check_51533e75f860_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_51533e75f860_33 4999, check_51533e75f860_33 5000, check_51533e75f860_33 50000, check_51533e75f860_33 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十五条　收购废旧物品的经营者应当对收购的废旧物品采取围挡、遮盖等措施，不得污染周围环境卫生。违反规定的，责令限期改正；逾期不改正或者造成污染的，城市建成区范围内的处三百元以上一千元以下罚款，乡（镇）建成区范围内的处一百元以上五百元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_51533e75f860_35 := inBand 30000 100000
theorem rule_51533e75f860_35 (fen : Nat) :
    check_51533e75f860_35 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_51533e75f860_35 29999, check_51533e75f860_35 30000, check_51533e75f860_35 100000, check_51533e75f860_35 100001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十七条　农贸市场的经营管理者应当履行下列义务，违反规定的，由工商行政管理部门责令改正，处五百元以上五千元以下罚款：
（一）市场内商品划行归市、分类摆卖；
（二）根据市场垃圾量设置密闭式垃圾收集容器，垃圾日产日清；
（三）制止乱扔垃圾、乱排污水，保持市场干净整洁；
（四）划定停车区域，安排专人管理，规范市场车辆停放，确保市场出入口道路畅通；
（五）清除市场内的乱张贴、乱涂写、乱刻画、乱悬挂、乱堆放、乱搭盖；
（六）制止跨门槛、超摊位、占用公共通道经营。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_51533e75f860_37 := inBand 50000 500000
theorem rule_51533e75f860_37 (fen : Nat) :
    check_51533e75f860_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_51533e75f860_37 49999, check_51533e75f860_37 50000, check_51533e75f860_37 500000, check_51533e75f860_37 500001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十八条　农贸市场的经营者应当履行下列义务，违反规定的，由工商行政管理部门责令改正，处五十元以上五百元以下罚款：
（一）在指定地点有序停放车辆;
（二）配备垃圾收集容器，不乱扔垃圾、乱排污水，保持摊位和经营场所的整洁;
（三）不跨门槛、超摊位、占用公共通道经营。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_51533e75f860_38 := inBand 5000 50000
theorem rule_51533e75f860_38 (fen : Nat) :
    check_51533e75f860_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_51533e75f860_38 4999, check_51533e75f860_38 5000, check_51533e75f860_38 50000, check_51533e75f860_38 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十九条　宾馆、饭店、餐馆、单位食堂等餐饮服务单位应当将餐厨垃圾交由专门单位收集、运输，不得排入城市排水管道、公共厕所，不得与其它垃圾混倒。违反规定的，责令改正，对城市建成区范围内的处五千元以上三万元以下罚款，对乡（镇）建成区范围内的处五百元以上二千元以下罚款。
餐饮服务单位应当建立餐厨垃圾收集处理情况台账，记录日产餐厨垃圾数量、处理时间和收购（集）单位的名称、地址、联系方式等，并保存至少两年。违反规定的，责令改正，对城市建成区范围内的处三千元以上一万元以下罚款，对乡（镇）建成区范围内的处五百元以上二千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_51533e75f860_39 := inBand 500000 3000000
theorem rule_51533e75f860_39 (fen : Nat) :
    check_51533e75f860_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_51533e75f860_39 499999, check_51533e75f860_39 500000, check_51533e75f860_39 3000000, check_51533e75f860_39 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第四十条　定点规划设置的早市、夜市摊点应当定点经营并保持摊位整洁，收市时将垃圾清理干净。产生油污、污水的饮食摊点应当采取铺设防渗漏垫、放置垃圾桶等措施防止污染。违反规定的，责令改正，处二百元以上一千元以下罚款。情节严重的，处一千元以上五千元以下罚款，并吊销临时占用道路许可证。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_51533e75f860_40 := inBand 20000 100000
theorem rule_51533e75f860_40 (fen : Nat) :
    check_51533e75f860_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_51533e75f860_40 19999, check_51533e75f860_40 20000, check_51533e75f860_40 100000, check_51533e75f860_40 100001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第四十一条　在道路管理范围内维修、清疏排水管道、沟渠，栽培、修剪树木花卉，或者维修、更换路灯、电线杆及其他公共设施所产生的废弃物，作业单位在作业结束后应当立即清理。违反规定的，责令限期清理；逾期不清理的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_51533e75f860_41 := inBand 20000 200000
theorem rule_51533e75f860_41 (fen : Nat) :
    check_51533e75f860_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_51533e75f860_41 19999, check_51533e75f860_41 20000, check_51533e75f860_41 200000, check_51533e75f860_41 200001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第四十五条　村庄应当逐步实行生活垃圾分类收集、运输和处理。
生活垃圾应当倾倒在垃圾容器内或者垃圾集中堆放点，不得乱倒、乱放。违反规定的，责令限期清理，对单位处五十元以上五百元以下罚款，对个人处五十元以下罚款；情节严重的，对单位处五百元以上五千元以下罚款，对个人处五十元以上二百元以下罚款。
村民房前屋后应当保持整洁、干净。秸秆、柴草、杂物应当堆放整齐。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_51533e75f860_45 := inBand 5000 50000
theorem rule_51533e75f860_45 (fen : Nat) :
    check_51533e75f860_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_51533e75f860_45 4999, check_51533e75f860_45 5000, check_51533e75f860_45 50000, check_51533e75f860_45 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第四十六条　农药瓶、化肥包装物及废弃农用塑料薄膜、秧盘等各种农业生产废弃物应当在指定地点分类集中存放，不得随意丢弃。违反规定的，责令限期清理，对单位处五十元以上五百元以下罚款，对个人处五十元以下罚款；情节严重的，对单位处五百元以上五千元以下罚款，对个人处五十元以上二百元以下罚款。
乡（镇）人民政府应当对农药瓶等有毒有害农业生产废弃物统一回收、进行无害化处理，并对具体回收者给予适当奖励。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_51533e75f860_46 := inBand 5000 50000
theorem rule_51533e75f860_46 (fen : Nat) :
    check_51533e75f860_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_51533e75f860_46 4999, check_51533e75f860_46 5000, check_51533e75f860_46 50000, check_51533e75f860_46 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第五十一条　环境卫生设施的管理和使用单位应当做好环境卫生设施的维修、保养工作，保持其整洁、完好。
任何单位和个人不得侵占、损坏、封闭和擅自拆除环境卫生设施及其附属设施或者改变其使用性质。因建设需要拆除的，建设单位应当向市、县（区）城乡容貌环境卫生行政主管部门或者乡（镇）人民政府申请并提交拆除、重建方案，经批准后按先建后拆、拆一建一的原则，重建环境卫生设施。违反规定的，责令其恢复原状或者赔偿损失，对单位可以并处一千元以上一万元以下罚款，对个人可以并处十元以上一百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_51533e75f860_51 := inBand 100000 1000000
theorem rule_51533e75f860_51 (fen : Nat) :
    check_51533e75f860_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_51533e75f860_51 99999, check_51533e75f860_51 100000, check_51533e75f860_51 1000000, check_51533e75f860_51 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第二十五条　计划用水单位月均用水量在5000立方米以上的应当每三年、月均用水量在5000立方米以下的应当每五年进行一次水平衡测试。生产规模、产品结构或者工艺流程发生变化的，应当重新进行测试。
水平衡测试报告应当在测试后二十个工作日内报送供水节水行政主管部门备案。测试结果不符合节水要求的，应当进行整改。
工作日数余量 · 「二十个工作日内」
-/
def check_517714ca337b_25 := remaining .workday 20
theorem rule_517714ca337b_25 (used : Nat) :
    (∃ r : Int, check_517714ca337b_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_517714ca337b_25 .workday 19, check_517714ca337b_25 .workday 20, check_517714ca337b_25 .workday 21, check_517714ca337b_25 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第三十一条　违反本条例第九条第一款规定，未按照要求配套建设二次供水设施的，由供水节水行政主管部门责令限期改正，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_517714ca337b_31 := inBand 3000000 10000000
theorem rule_517714ca337b_31 (fen : Nat) :
    check_517714ca337b_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_517714ca337b_31 2999999, check_517714ca337b_31 3000000, check_517714ca337b_31 10000000, check_517714ca337b_31 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第三十二条　违反本条例第十条第一款规定，未按照要求检测或者检测不合格进行供水的，由卫生健康行政主管部门处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_517714ca337b_32 := inBand 500000 2000000
theorem rule_517714ca337b_32 (fen : Nat) :
    check_517714ca337b_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_517714ca337b_32 499999, check_517714ca337b_32 500000, check_517714ca337b_32 2000000, check_517714ca337b_32 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第三十三条　违反本条例第十三条规定，供水水质不符合国家规定标准的，由供水节水行政主管部门处三万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款，经县级以上人民政府批准，可以责令其停业整顿。不按照规定开展水质检测及贮水设施消毒的，由供水节水行政主管部门责令其限期改正；逾期不改的，处五千元以上三万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_517714ca337b_33 := inBand 3000000 5000000
theorem rule_517714ca337b_33 (fen : Nat) :
    check_517714ca337b_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_517714ca337b_33 2999999, check_517714ca337b_33 3000000, check_517714ca337b_33 5000000, check_517714ca337b_33 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第三十四条　违反本条例规定，有下列情形之一的，由供水节水行政主管部门责令改正，并按照以下规定予以处罚：
（一）擅自停止供水的，处一万元以上三万元以下罚款；
（二）管网供水水压不符合国家规定标准的，处一万元以上三万元以下罚款；
（三）未按照规定编制本企业供水应急预案并报备案的，责令限期改正；逾期不改的，处五千元以上二万元以下罚款；
（四）未按照规定履行停水通知义务的，处五千元以上一万元以下罚款；
（五）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的，处五千元以上二万元以下罚款。
有前款第一项、第二项、第四项、第五项所列行为之一，情节严重的，经县级以上人民政府批准，可以责令其停业整顿。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_517714ca337b_34 := inBand 500000 1000000
theorem rule_517714ca337b_34 (fen : Nat) :
    check_517714ca337b_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_517714ca337b_34 499999, check_517714ca337b_34 500000, check_517714ca337b_34 1000000, check_517714ca337b_34 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第三十五条　违反本条例第十九条和第二十条第一款规定的，由供水节水行政主管部门责令改正，对个人处五百元以上三千元以下罚款，对单位处一千元以上一万元以下罚款；情节严重的，对个人处三千元以上一万元以下罚款，对单位处一万元以上五万元以下罚款。
违反本条例第二十条规定造成水量损失的，应当按照实际损失水量缴交水费。实际损失水量不能计量的，按照产生水量损失的管道口径正常压力下流量和实际时间计收水费。
违反本条例第二十条第二款规定的，由供水节水行政主管部门责令违法单位限期改正，处五万元以上十万元以下罚款。
违反本条例第二十条第一款第一项、第三项、第四项、第五项和第二款规定，情节严重的，经县级以上人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_517714ca337b_35 := inBand 50000 300000
theorem rule_517714ca337b_35 (fen : Nat) :
    check_517714ca337b_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_517714ca337b_35 49999, check_517714ca337b_35 50000, check_517714ca337b_35 300000, check_517714ca337b_35 300001) =
    (false, true, true, false) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第三十六条　违反本条例第二十七条规定，新（改、扩）建建设项目使用国家、自治区明令淘汰的用水设施、设备和器具的，由供水节水行政主管部门责令停止使用，限期改正，按照每件（套）处一百元以上三百元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_517714ca337b_36 := inBand 10000 30000
theorem rule_517714ca337b_36 (fen : Nat) :
    check_517714ca337b_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_517714ca337b_36 9999, check_517714ca337b_36 10000, check_517714ca337b_36 30000, check_517714ca337b_36 30001) =
    (false, true, true, false) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第三十七条　违反本条例第二十八条规定，未按照要求采取节水措施或者未按照要求使用再生水的，由供水节水行政主管部门责令其限期改正，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_517714ca337b_37 := inBand 300000 3000000
theorem rule_517714ca337b_37 (fen : Nat) :
    check_517714ca337b_37 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_517714ca337b_37 299999, check_517714ca337b_37 300000, check_517714ca337b_37 3000000, check_517714ca337b_37 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文
第十六条　本规定自2024年9月1日起施行。
施行日 · 「本规定自2024年9月1日起施行。」
-/
def check_fc0bdabb3c50_16 := reached 20240901
theorem rule_fc0bdabb3c50_16 (d : Nat) (h : check_fc0bdabb3c50_16 d) (later : Nat) (le : d ≤ later) :
    check_fc0bdabb3c50_16 later := reached_later h le
example : ¬ check_fc0bdabb3c50_16 20240831 ∧ check_fc0bdabb3c50_16 20240901 := by
  unfold check_fc0bdabb3c50_16 reached
  decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文
第十八条　违反本条例第十条规定，在城市桥梁安全保护区范围内从事禁止行为的，由市政设施行政主管部门给予警告，责令限期改正或者承担代为清除、修复费用，损坏市政设施的，应当承担赔偿责任，可并处二百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3146eda80855_18 := inBand 20000 200000
theorem rule_3146eda80855_18 (fen : Nat) :
    check_3146eda80855_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3146eda80855_18 19999, check_3146eda80855_18 20000, check_3146eda80855_18 200000, check_3146eda80855_18 200001) =
    (false, true, true, false) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文
第十九条　违反本条例第十一条规定，擅自在城市桥梁安全保护区范围内从事牵拉、吊装、打桩、挖掘、地下（水下）管道顶进、爆破作业的，由市政设施行政主管部门责令限期改正，并可处一万元以上三万元以下罚款；造成桥梁设施损坏的，应当承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3146eda80855_19 := inBand 1000000 3000000
theorem rule_3146eda80855_19 (fen : Nat) :
    check_3146eda80855_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3146eda80855_19 999999, check_3146eda80855_19 1000000, check_3146eda80855_19 3000000, check_3146eda80855_19 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文
第二十三条　本条例自2011年3月1日起施行。
施行日 · 「本条例自2011年3月1日起施行。」
-/
def check_3146eda80855_23 := reached 20110301
theorem rule_3146eda80855_23 (d : Nat) (h : check_3146eda80855_23 d) (later : Nat) (le : d ≤ later) :
    check_3146eda80855_23 later := reached_later h le
example : ¬ check_3146eda80855_23 20110228 ∧ check_3146eda80855_23 20110301 := by
  unfold check_3146eda80855_23 reached
  decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第十九条　城市轨道交通的规划红线中线两侧各六十米范围为规划控制区。规划控制区内的建设项目可能影响城市轨道交通安全的，自然资源主管部门在作出行政许可前应当组织评估，并征求市交通运输行政主管部门的意见，市交通运输行政主管部门应当在三个工作日内反馈意见。
工作日数余量 · 「三个工作日内」
-/
def check_809b243de5be_19 := remaining .workday 3
theorem rule_809b243de5be_19 (used : Nat) :
    (∃ r : Int, check_809b243de5be_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_809b243de5be_19 .workday 2, check_809b243de5be_19 .workday 3, check_809b243de5be_19 .workday 4, check_809b243de5be_19 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第二十二条　在城市轨道交通保护区内进行影响轨道交通安全的下列施工作业活动的，作业单位应当制定安全防护方案和监测方案；施工作业对城市轨道交通安全影响较大、城市轨道交通建设或者运营单位认为有必要的，作业单位应当委托有资质的机构进行安全评估；安全防护方案、监测方案和安全评估报告应当在开工前抄送城市轨道交通建设或者运营单位。相关作业需办理有关行政许可的，许可部门在许可前应当征求市交通运输行政主管部门的意见，市交通运输行政主管部门应当在三个工作日内反馈意见：
（一）新建、改建、扩建或者拆除建（构）筑物；
（二）敷设管廊（线）、地面堆载、基坑开挖、爆破、桩基础施工、顶进、灌浆、锚杆、钻探；
（三）修建塘堰（围堰）、开挖河道水渠；
（四）在过江（河、湖）隧道周围实施河道疏浚、清淤、吹填、船舶下锚停靠等活动；
（五）跨越或者穿越城市轨道交通设施的施工作业；
（六）大面积增加或者减少载荷以及其他可能危害城市轨道交通设施安全的作业活动。
在城市轨道交通重点保护区内，除必需的市政、交通、环卫、园林、国防、人防工程和对允许保留的建（构）筑物进行必要维修外，不得进行其他建设活动。
工作日数余量 · 「三个工作日内」
-/
def check_809b243de5be_22 := remaining .workday 3
theorem rule_809b243de5be_22 (used : Nat) :
    (∃ r : Int, check_809b243de5be_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_809b243de5be_22 .workday 2, check_809b243de5be_22 .workday 3, check_809b243de5be_22 .workday 4, check_809b243de5be_22 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第二十六条　禁止下列危害城市轨道交通设施安全的行为：
（一）损毁城市轨道交通设施；
（二）在高架线路、桥梁上钻孔打眼，私搭电线及其他承力绳索、设置附着物；
（三）在地面轨道线路上擅自开设平交道口、平交过道；
（四）其他危害城市轨道交通设施安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通设施安全的行为：」
-/
def check_809b243de5be_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_809b243de5be_26 (x1 x2 x3 x4 : Bool) :
    check_809b243de5be_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_809b243de5be_26, and_assoc]
example : (check_809b243de5be_26 false false false false, check_809b243de5be_26 false false false true, check_809b243de5be_26 true false false false) =
    (false, true, true) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第三十三条　禁止下列危害城市轨道交通运营安全的行为：
（一）非法拦截列车；
（二）擅自操作有警示标志的按钮、开关装置，或者在非紧急状态下动用应急装置、安全装置等；
（三）损毁或者擅自遮盖、移动各类标志标识、设备等；
（四）损毁和干扰机电设备、电缆、通信、信号、自动售检票系统；
（五）在轨道上放置障碍物，向城市轨道交通列车（机车）、维修工程车以及其他设施投掷物品；
（六）擅自进入行车区域、隧道、控制室、驾驶室等禁止进入的非公共区域；
（七）攀爬、跨越、毁坏围墙、栅栏、栏杆、闸机；
（八）干扰车门、屏蔽门（安全门）、闸机开关，强行上下列车、进出闸门；
（九）在运行的自动扶梯上逆行等危险乘梯行为；
（十）越过黄色安全线侯车或者倚靠屏蔽门（安全门）；
（十一）追逐、打闹或者使用滑板、滑轮等器械进行滑行等；
（十二）其他影响城市轨道交通运营安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通运营安全的行为：」
-/
def check_809b243de5be_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_809b243de5be_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_809b243de5be_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_809b243de5be_33, and_assoc]
example : (check_809b243de5be_33 false false false false false false false false false false false false, check_809b243de5be_33 false false false false false false false false false false false true, check_809b243de5be_33 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第四十三条　违反本条例第二十条第二款规定，不符合运营条件擅自投入运营的，由市交通运输行政主管部门责令限期整改，并对城市轨道交通运营单位处以二万元以上三万元以下的罚款，同时对其主要负责人处以一万元以下的罚款；有严重安全隐患的，应当责令暂停运营。
罚款区间 · 「二万元以上三万元以下的罚款」
-/
def check_809b243de5be_43 := inBand 2000000 3000000
theorem rule_809b243de5be_43 (fen : Nat) :
    check_809b243de5be_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_809b243de5be_43 1999999, check_809b243de5be_43 2000000, check_809b243de5be_43 3000000, check_809b243de5be_43 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第四十四条　违反本条例第二十二条第一款规定，未按照规定制定安全防护方案、监测方案、进行安全评估，并将方案、报告抄报城市轨道交通建设、运营单位的，由城市管理综合行政执法部门责令限期改正，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
违反本条例第二十二条第二款规定，在重点保护区范围内进行建设活动的，由城市管理综合行政执法部门责令限期改正，处一万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_809b243de5be_44 := inBand 500000 3000000
theorem rule_809b243de5be_44 (fen : Nat) :
    check_809b243de5be_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_809b243de5be_44 499999, check_809b243de5be_44 500000, check_809b243de5be_44 3000000, check_809b243de5be_44 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第四十五条　违反本条例第二十六条规定，实施危害城市轨道交通设施安全的行为的，由市交通运输行政主管部门责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_809b243de5be_45 := inBand 1000000 5000000
theorem rule_809b243de5be_45 (fen : Nat) :
    check_809b243de5be_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_809b243de5be_45 999999, check_809b243de5be_45 1000000, check_809b243de5be_45 5000000, check_809b243de5be_45 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第四十六条　违反本条例第二十八条规定，城市轨道交通运营单位未按照规定将城市轨道交通行车组织方案、客运组织方案、运行调整方案报送备案，或者未按照规定报送城市轨道交通运行情况报告及运行指标统计数据的，由市交通运输行政主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_809b243de5be_46 := inBand 1000000 10000000
theorem rule_809b243de5be_46 (fen : Nat) :
    check_809b243de5be_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_809b243de5be_46 999999, check_809b243de5be_46 1000000, check_809b243de5be_46 10000000, check_809b243de5be_46 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第四十七条　违反本条例第二十九条规定的，由市交通运输行政主管部门责令限期改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_809b243de5be_47 := inBand 100000 1000000
theorem rule_809b243de5be_47 (fen : Nat) :
    check_809b243de5be_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_809b243de5be_47 99999, check_809b243de5be_47 100000, check_809b243de5be_47 1000000, check_809b243de5be_47 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第五十条　违反本条例第三十四条第一款规定的，由城市轨道交通运营单位按照下列规定进行处理：
（一）有第一项至第三项行为的，责令改正；拒不改正的，处五十元以上五百元以下罚款；
（二）有第四项至第六项行为的，可拒绝其乘车；已乘车的，责令下车，并可处五十元以上五百元以下罚款；
（三）有第七项至第九项行为的，责令改正；拒不改正的，处五十元以上五百元以下罚款。
违反本条例第三十四条第二款规定的，由市交通运输行政主管部门责令改正，处五十元以上五百元以下罚款。
违反本条例第三十四条第三款规定，在城市轨道交通保护区内种植影响行车安全和瞭望的树木的，由城市管理综合行政执法部门责令限期改正；拒不改正的，依法实施代履行，并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_809b243de5be_50 := inBand 50000 500000
theorem rule_809b243de5be_50 (fen : Nat) :
    check_809b243de5be_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_809b243de5be_50 49999, check_809b243de5be_50 50000, check_809b243de5be_50 500000, check_809b243de5be_50 500001) =
    (false, true, true, false) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第五十一条　违反本条例第三十五条规定，商场、宾馆等单位在城市轨道交通运营时段擅自关闭与城市轨道交通结合使用的通道、出入口的，由市交通运输行政主管部门责令改正，处五百元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_809b243de5be_51 := inBand 50000 500000
theorem rule_809b243de5be_51 (fen : Nat) :
    check_809b243de5be_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_809b243de5be_51 49999, check_809b243de5be_51 50000, check_809b243de5be_51 500000, check_809b243de5be_51 500001) =
    (false, true, true, false) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第十五条　有下列情形之一的污水，排水单位和个人应当建设污水处理设施，对污水进行预处理，达标后方可排入公共污水管网：
（一）含重金属、生物制品或者其他难以生化降解物质的；
（二）含有毒、有害、易燃、易爆物质或者放射性物质的；
（三）含强酸、强碱等腐蚀性物质的；
（四）医疗卫生机构产生的；
（五）其他可能危害城镇排水设施和公共安全的。
任一情形 · 「有下列情形之一的污水，排水单位和个人应当建设污水处理设施，对污水进行预处理，达标后方可排入公共污水管网：」
-/
def check_67da9d6cf326_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_67da9d6cf326_15 (x1 x2 x3 x4 x5 : Bool) :
    check_67da9d6cf326_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_67da9d6cf326_15, and_assoc]
example : (check_67da9d6cf326_15 false false false false false, check_67da9d6cf326_15 false false false false true, check_67da9d6cf326_15 true false false false false) =
    (false, true, true) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第二十九条　违反本条例第七条第二款规定，建设单位未办理接入城镇排水与污水处理设施手续擅自接入的，责令限期改正，并处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_67da9d6cf326_29 := inBand 1000000 5000000
theorem rule_67da9d6cf326_29 (fen : Nat) :
    check_67da9d6cf326_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_67da9d6cf326_29 999999, check_67da9d6cf326_29 1000000, check_67da9d6cf326_29 5000000, check_67da9d6cf326_29 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第三十条　违反本条例第八条规定，新建、改建、扩建建设工程未配套建设排水与污水处理设施，或者配套建设的排水与污水处理设施未与主体工程同时规划设计、同时施工、同时验收投入使用的，责令限期改正，并处五万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_67da9d6cf326_30 := inBand 5000000 10000000
theorem rule_67da9d6cf326_30 (fen : Nat) :
    check_67da9d6cf326_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_67da9d6cf326_30 4999999, check_67da9d6cf326_30 5000000, check_67da9d6cf326_30 10000000, check_67da9d6cf326_30 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第三十一条　违反本条例第九条规定，建设单位有下列情形之一的，责令限期改正，并处五万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任：
（一）新建、改建、扩建建设工程未按照城镇排水与污水处理规划建设雨水、污水分流排放设施的；
（二）新建、改建、扩建建设工程将污水管道直接接入河道、湖泊、水库等的；
（三）新建住宅的楼顶公共屋面排水管道未接入住宅小区内部雨水管网的；
（四）新建住宅的阳台、露台排水管道未接入住宅小区内部污水管网的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_67da9d6cf326_31 := inBand 5000000 10000000
theorem rule_67da9d6cf326_31 (fen : Nat) :
    check_67da9d6cf326_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_67da9d6cf326_31 4999999, check_67da9d6cf326_31 5000000, check_67da9d6cf326_31 10000000, check_67da9d6cf326_31 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第三十二条　违反本条例第十条规定，建设单位未按照要求进行竣工测量的，责令限期改正，并处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_67da9d6cf326_32 := inBand 1000000 5000000
theorem rule_67da9d6cf326_32 (fen : Nat) :
    check_67da9d6cf326_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_67da9d6cf326_32 999999, check_67da9d6cf326_32 1000000, check_67da9d6cf326_32 5000000, check_67da9d6cf326_32 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第三十三条　违反本条例第十六条规定，未按照相关技术规范建设相应的隔油池、毛发收集池、沉砂池等预处理设施的，由生态环境主管部门责令限期改正；逾期不改正的，对单位处二万元以上二十万元以下罚款，对个人处一千元以上一万元以下罚款；情节严重的，限制开展生产经营活动或者责令停业整顿；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_67da9d6cf326_33 := inBand 2000000 20000000
theorem rule_67da9d6cf326_33 (fen : Nat) :
    check_67da9d6cf326_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_67da9d6cf326_33 1999999, check_67da9d6cf326_33 2000000, check_67da9d6cf326_33 20000000, check_67da9d6cf326_33 20000001) =
    (false, true, true, false) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第三十四条　违反本条例第十七条第二款规定，损毁或者擅自关闭、移动、拆除、闲置在线监测系统或者设备，或者篡改、伪造、瞒报监控数据的，责令限期改正，并处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治；造成损失的，依法承担赔偿责任。其中，列入重点排污单位名录的，由生态环境主管部门依法进行处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_67da9d6cf326_34 := inBand 2000000 20000000
theorem rule_67da9d6cf326_34 (fen : Nat) :
    check_67da9d6cf326_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_67da9d6cf326_34 1999999, check_67da9d6cf326_34 2000000, check_67da9d6cf326_34 20000000, check_67da9d6cf326_34 20000001) =
    (false, true, true, false) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第三十五条　违反本条例第十九条第一款规定，城镇污水处理设施维护运营单位擅自减少污水处理的，责令限期改正；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十九条第二款规定，在发现管道断裂、堵塞、污水外溢，井盖、雨水篦子丢失，井盖、井座损坏、下陷等事件时未采取围蔽或者其他警示措施，或者未在二小时内实施疏通、维修、更换设施和清洁地面等措施的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_67da9d6cf326_35 := inBand 10000000 50000000
theorem rule_67da9d6cf326_35 (fen : Nat) :
    check_67da9d6cf326_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_67da9d6cf326_35 9999999, check_67da9d6cf326_35 10000000, check_67da9d6cf326_35 50000000, check_67da9d6cf326_35 50000001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第三十二条　在大明山内举办大型群众性活动，应当依法报公安机关批准。涉及自然保护区的，公安机关在批准前应当征求大明山保护管理机构的意见。
公安机关作出的行政许可决定，应当同时抄送大明山保护管理机构和相关县（区）生态环境主管部门。
活动举办单位应当落实环境保护措施，在活动结束后五日内拆除临时搭建的设施，并清理现场、恢复环境。
日数余量 · 「五日内」
-/
def check_594d0714b7a3_32 := remaining .day 5
theorem rule_594d0714b7a3_32 (used : Nat) :
    (∃ r : Int, check_594d0714b7a3_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_594d0714b7a3_32 .day 4, check_594d0714b7a3_32 .day 5, check_594d0714b7a3_32 .day 6, check_594d0714b7a3_32 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第三十六条　自然保护区、自然保护小区和旅游景区（点）内禁止下列行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、饮料包装等废弃物；
（二）破坏景物和公用设施；
（三）在建（构）筑物、标识（牌）、树木上乱涂写、乱刻画、乱张贴、乱悬挂等；
（四）销售、燃放烟花爆竹或者孔明灯，在非指定区域野外用火、焚烧香蜡纸烛；
（五）非法揽客、非旅游景区（点）经营者擅自圈占景点收费；
（六）其他影响环境卫生、旅游安全和秩序的行为。
禁止行为 · 「自然保护区、自然保护小区和旅游景区（点）内禁止下列行为：」
-/
def check_594d0714b7a3_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_594d0714b7a3_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_594d0714b7a3_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_594d0714b7a3_36, and_assoc]
example : (check_594d0714b7a3_36 false false false false false false, check_594d0714b7a3_36 false false false false false true, check_594d0714b7a3_36 true false false false false false) =
    (false, true, true) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十条　违反本条例第二十一条第一款规定，引进外来物种的，由大明山保护管理机构没收外来物种和违法所得，并处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_594d0714b7a3_40 := inBand 200000 1000000
theorem rule_594d0714b7a3_40 (fen : Nat) :
    check_594d0714b7a3_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_594d0714b7a3_40 199999, check_594d0714b7a3_40 200000, check_594d0714b7a3_40 1000000, check_594d0714b7a3_40 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十一条　违反本条例第二十八条规定，开展活动破坏自然资源和生态环境的，由大明山保护管理机构或者县（区）有关行政主管部门责令限期恢复原状或者采取其他补救措施，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；情节特别严重的，处十万元以上五十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_594d0714b7a3_41 := inBand 200000 2000000
theorem rule_594d0714b7a3_41 (fen : Nat) :
    check_594d0714b7a3_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_594d0714b7a3_41 199999, check_594d0714b7a3_41 200000, check_594d0714b7a3_41 2000000, check_594d0714b7a3_41 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十二条　违反本条例第二十九条第二款、第三款规定的，由大明山保护管理机构、乡（镇）人民政府或者其委托的乡镇综合执法机构责令改正，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_594d0714b7a3_42 := inBand 50000 300000
theorem rule_594d0714b7a3_42 (fen : Nat) :
    check_594d0714b7a3_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_594d0714b7a3_42 49999, check_594d0714b7a3_42 50000, check_594d0714b7a3_42 300000, check_594d0714b7a3_42 300001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十三条　违反本条例第三十条第一款规定，机动车辆不按照指定线路行驶或者不在规定地点停放的，由大明山保护管理机构或者公安机关交通管理部门责令改正，处警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_594d0714b7a3_43 := inBand 2000 20000
theorem rule_594d0714b7a3_43 (fen : Nat) :
    check_594d0714b7a3_43 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_594d0714b7a3_43 1999, check_594d0714b7a3_43 2000, check_594d0714b7a3_43 20000, check_594d0714b7a3_43 20001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十四条　违反本条例第三十二条第三款规定，不落实环境保护措施或者活动结束后五日内不拆除临时搭建设施、不清理现场或者恢复环境的，由大明山保护管理机构或者县（区）生态环境主管部门处五千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_594d0714b7a3_44 := inBand 500000 2000000
theorem rule_594d0714b7a3_44 (fen : Nat) :
    check_594d0714b7a3_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_594d0714b7a3_44 499999, check_594d0714b7a3_44 500000, check_594d0714b7a3_44 2000000, check_594d0714b7a3_44 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十五条　违反本条例第三十三条第一款规定，设置高杆广告的，由大明山保护管理机构或者县（区）户外广告设置行政主管部门责令限期拆除，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
违反本条例第三十三条第二款规定，未经批准设置其他户外广告的，由大明山保护管理机构或者县（区）户外广告设置行政主管部门责令限期改正，属于条幅、充气物的，处二百元以上二千元以下罚款；属其他类型的，按违法设置的户外广告面积每平方米处一百元以上五百元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_594d0714b7a3_45 := inBand 1000000 5000000
theorem rule_594d0714b7a3_45 (fen : Nat) :
    check_594d0714b7a3_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_594d0714b7a3_45 999999, check_594d0714b7a3_45 1000000, check_594d0714b7a3_45 5000000, check_594d0714b7a3_45 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十六条　违反本条例第三十四条规定，运输车辆未按规定采取密闭或者覆盖等措施的，由大明山保护管理机构或者县（区）城乡容貌环境卫生行政主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_594d0714b7a3_46 := inBand 200000 2000000
theorem rule_594d0714b7a3_46 (fen : Nat) :
    check_594d0714b7a3_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_594d0714b7a3_46 199999, check_594d0714b7a3_46 200000, check_594d0714b7a3_46 2000000, check_594d0714b7a3_46 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十七条　违反本条例第三十六条规定的，按下列规定进行处罚：
（一）违反第一项规定的，由大明山保护管理机构、乡（镇）人民政府或者其委托的乡镇综合执法机构责令改正，处五十元以上二百元以下罚款。
（二）违反第三项规定的，由大明山保护管理机构、乡（镇）人民政府或者其委托的乡镇综合执法机构责令清除，没收与违法行为有关的物品，处五十元以上五百元以下罚款；指使他人张贴、刻画、涂写、悬挂的，按对违法行为人的罚款数额的五倍处以罚款。
（三）违反第五项规定的，由大明山保护管理机构或者县（区）文化广电和旅游行政主管部门责令改正，对单位处二千元以上二万元以下罚款，情节严重的，处二万元以上五万元以下罚款；对个人处五百元以上一千元以下罚款，情节严重的，处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_594d0714b7a3_47 := inBand 5000 20000
theorem rule_594d0714b7a3_47 (fen : Nat) :
    check_594d0714b7a3_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_594d0714b7a3_47 4999, check_594d0714b7a3_47 5000, check_594d0714b7a3_47 20000, check_594d0714b7a3_47 20001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第四十八条　违反本条例第三十七条第一款规定，新（改、扩）建坟墓的，由大明山保护管理机构或者县（区）民政主管部门责令停止违法行为或者限期迁移，处每座坟墓五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_594d0714b7a3_48 := inBand 500000 2000000
theorem rule_594d0714b7a3_48 (fen : Nat) :
    check_594d0714b7a3_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_594d0714b7a3_48 499999, check_594d0714b7a3_48 500000, check_594d0714b7a3_48 2000000, check_594d0714b7a3_48 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第三十三条　在湿地公园内举办活动的，应当在管理机构指定的区域内进行，不得破坏自然资源和生态环境。
活动举办者应当落实环境保护措施，在活动结束后五日内，拆除临时搭建的设施，并清理现场、恢复环境。
日数余量 · 「五日内」
-/
def check_73f5c7c48a90_33 := remaining .day 5
theorem rule_73f5c7c48a90_33 (used : Nat) :
    (∃ r : Int, check_73f5c7c48a90_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_73f5c7c48a90_33 .day 4, check_73f5c7c48a90_33 .day 5, check_73f5c7c48a90_33 .day 6, check_73f5c7c48a90_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第三十五条　除饮用水水源保护和水库管理法律、法规规定的禁止行为外，湿地公园内还禁止下列行为：
（一）燃放烟花爆竹或者燃放许愿灯、孔明灯等使用明火的灯具；
（二）损坏树木或者擅自采摘湿地公园管护的花草、果实；
（三）使用网箱、拦网进行水产养殖；
（四）其他破坏湿地公园资源和生态环境的行为。
禁止行为 · 「除饮用水水源保护和水库管理法律、法规规定的禁止行为外，湿地公园内还禁止下列行为：」
-/
def check_73f5c7c48a90_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_73f5c7c48a90_35 (x1 x2 x3 x4 : Bool) :
    check_73f5c7c48a90_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_73f5c7c48a90_35, and_assoc]
example : (check_73f5c7c48a90_35 false false false false, check_73f5c7c48a90_35 false false false true, check_73f5c7c48a90_35 true false false false) =
    (false, true, true) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第三十七条　违反本条例第十六条规定，擅自设置户外广告的，由城市管理综合行政执法部门责令清除或者拆除，属于条幅、充气物等广告的，处二百元以上二千元以下罚款；属于其他类型广告的，按照违法设置的户外广告面积每平方米处一百元以上五百元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_73f5c7c48a90_37 := inBand 20000 200000
theorem rule_73f5c7c48a90_37 (fen : Nat) :
    check_73f5c7c48a90_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_73f5c7c48a90_37 19999, check_73f5c7c48a90_37 20000, check_73f5c7c48a90_37 200000, check_73f5c7c48a90_37 200001) =
    (false, true, true, false) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第三十八条　违反本条例第十八条第二款规定，擅自移动、损坏地理界标、宣传牌等保护标识以及安全防护设施的，由管理机构责令停止违法行为，恢复原状或者采取其他补救措施，处一千元以上一万元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_73f5c7c48a90_38 := inBand 100000 1000000
theorem rule_73f5c7c48a90_38 (fen : Nat) :
    check_73f5c7c48a90_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_73f5c7c48a90_38 99999, check_73f5c7c48a90_38 100000, check_73f5c7c48a90_38 1000000, check_73f5c7c48a90_38 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第三十九条　违反本条例第二十六条规定，未经管理机构同意放生动物的，由林业行政主管部门责令停止违法行为或者采取其他补救措施，处五百元以上三千元以下罚款；情节严重的，处三千元以上二万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_73f5c7c48a90_39 := inBand 50000 300000
theorem rule_73f5c7c48a90_39 (fen : Nat) :
    check_73f5c7c48a90_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_73f5c7c48a90_39 49999, check_73f5c7c48a90_39 50000, check_73f5c7c48a90_39 300000, check_73f5c7c48a90_39 300001) =
    (false, true, true, false) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第四十条　违反本条例第三十条第二款规定，在湿地公园内新增燃油机动船的，由生态环境主管部门予以扣押，可处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_73f5c7c48a90_40 := inBand 100000 1000000
theorem rule_73f5c7c48a90_40 (fen : Nat) :
    check_73f5c7c48a90_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_73f5c7c48a90_40 99999, check_73f5c7c48a90_40 100000, check_73f5c7c48a90_40 1000000, check_73f5c7c48a90_40 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第四十二条　违反本条例第三十三条第一款规定，不在指定区域举办活动的，由管理机构责令改正，可处二百元以上二千元以下罚款；举办活动破坏自然资源和生态环境的，由林业行政主管部门或者管理机构责令限期恢复原状或者采取其他补救措施，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；情节特别严重的，处十万元以上五十万元以下罚款。
违反本条例第三十三条第二款规定，不按照规定落实环境保护措施、拆除临时搭建设施、清理现场或者恢复环境的，由管理机构责令改正，处五千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_73f5c7c48a90_42 := inBand 20000 200000
theorem rule_73f5c7c48a90_42 (fen : Nat) :
    check_73f5c7c48a90_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_73f5c7c48a90_42 19999, check_73f5c7c48a90_42 20000, check_73f5c7c48a90_42 200000, check_73f5c7c48a90_42 200001) =
    (false, true, true, false) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第四十三条　违反本条例第三十五条第二项规定，损坏树木或者擅自采摘湿地公园管护的花草、果实的，由管理机构责令停止违法行为、限期改正、恢复原状或者采取其他补救措施，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_73f5c7c48a90_43 := inBand 5000 50000
theorem rule_73f5c7c48a90_43 (fen : Nat) :
    check_73f5c7c48a90_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_73f5c7c48a90_43 4999, check_73f5c7c48a90_43 5000, check_73f5c7c48a90_43 50000, check_73f5c7c48a90_43 50001) =
    (false, true, true, false) := by decide

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文
第二十条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_ee41caa27c41_20 := reached 20250501
theorem rule_ee41caa27c41_20 (d : Nat) (h : check_ee41caa27c41_20 d) (later : Nat) (le : d ≤ later) :
    check_ee41caa27c41_20 later := reached_later h le
example : ¬ check_ee41caa27c41_20 20250430 ∧ check_ee41caa27c41_20 20250501 := by
  unfold check_ee41caa27c41_20 reached
  decide

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文
第十九条　本规定自2024年5月1日起施行。
施行日 · 「本规定自2024年5月1日起施行。」
-/
def check_add27807f3fc_19 := reached 20240501
theorem rule_add27807f3fc_19 (d : Nat) (h : check_add27807f3fc_19 d) (later : Nat) (le : d ≤ later) :
    check_add27807f3fc_19 later := reached_later h le
example : ¬ check_add27807f3fc_19 20240430 ∧ check_add27807f3fc_19 20240501 := by
  unfold check_add27807f3fc_19 reached
  decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第十九条　在城市桥梁管理范围内不得有下列行为：
（一）采砂挖土、堆放物料、倾倒废弃物；
（二）占用桥面，在桥面停放车辆、试车和设摊点；
（三）行驶履带车、铁轮车；
（四）占用桥梁设施或修建影响桥梁功能与安全的建筑物、构筑物；
（五）进行危及桥梁设施安全的作业；
（六）擅自张贴、悬挂标语或广告；
（七）损害、侵占、盗窃桥梁设施的其它行为。
禁止行为 · 「在城市桥梁管理范围内不得有下列行为：」
-/
def check_8307063fe04e_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8307063fe04e_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8307063fe04e_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8307063fe04e_19, and_assoc]
example : (check_8307063fe04e_19 false false false false false false false, check_8307063fe04e_19 false false false false false false true, check_8307063fe04e_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第二十四条　在城市排水设施管理范围内不得有下列行为：
（一）擅自圈占、覆盖、拆除、改建、堵塞、损坏排水沟、下水道、排水泵站、污水处理厂等排水设施；
（二）在公共下水道、排水明沟及其附属设施上，修建任何建筑物和设置各种管线；
（三）擅自排放超过规定排放标准的污水或将施工污水、营业性洗车污水直接排入城市排水设施；
（四）向城市排水设施排放或泄漏腐蚀性、放射性、易燃、易爆等有毒有害物品；
（五）向排水设施倾倒垃圾、废渣及其它杂物。
禁止行为 · 「在城市排水设施管理范围内不得有下列行为：」
-/
def check_8307063fe04e_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8307063fe04e_24 (x1 x2 x3 x4 x5 : Bool) :
    check_8307063fe04e_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8307063fe04e_24, and_assoc]
example : (check_8307063fe04e_24 false false false false false, check_8307063fe04e_24 false false false false true, check_8307063fe04e_24 true false false false false) =
    (false, true, true) := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第三十二条　在城市道路照明设施管理范围内不得有下列行为：
（一）迁移、拆除、改动道路照明设施；
（二）接用、切断道路照明设施电源；
（三）在道路照明设施上架设、安装、悬挂、张贴广告、标牌、灯箱、条幅等以及其它非道路照明使用的线路和设施；
（四）在道路照明设施周围3米内搭棚围栏、堆放杂物、挖坑取土、建造建筑物体、倾倒有腐蚀性的废渣（液）及使用明火作业；
（五）破坏或盗窃道路照明设施器材；
（六）其它有损道路照明设施运行的行为。
禁止行为 · 「在城市道路照明设施管理范围内不得有下列行为：」
-/
def check_8307063fe04e_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8307063fe04e_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8307063fe04e_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8307063fe04e_32, and_assoc]
example : (check_8307063fe04e_32 false false false false false false, check_8307063fe04e_32 false false false false false true, check_8307063fe04e_32 true false false false false false) =
    (false, true, true) := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第三十七条　违反本条例第七条、第十九条、第二十四条、第三十二条规定的，责令其限期改正或承担代为清除费用，赔偿修复费，并可按照下列规定处以罚款：
（一）情节轻微的，处以五十元以上五百元以下的罚款；
（二）情节较重的，处以五百元以上五千元以下罚款；
（三）情节严重的，处以五千元以上三万元以下或者修复费三至五倍的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_8307063fe04e_37 := inBand 5000 50000
theorem rule_8307063fe04e_37 (fen : Nat) :
    check_8307063fe04e_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_8307063fe04e_37 4999, check_8307063fe04e_37 5000, check_8307063fe04e_37 50000, check_8307063fe04e_37 50001) =
    (false, true, true, false) := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第三十八条　违反本条例第八条、第十条、第十二条、第二十条、第二十二条、第二十六条、第三十一条、第三十三条规定的，责令其限期纠正，并处以五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_8307063fe04e_38 := inBand 50000 300000
theorem rule_8307063fe04e_38 (fen : Nat) :
    check_8307063fe04e_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_8307063fe04e_38 49999, check_8307063fe04e_38 50000, check_8307063fe04e_38 300000, check_8307063fe04e_38 300001) =
    (false, true, true, false) := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第四十四条　当事人对行政处罚决定不服的，可以在接到处罚决定书之日起十五日内向作出处罚决定的机关的上一级机关申请复议；当事人也可以在接到处罚决定书之日起三个月内直接向人民法院起诉。
复议机关应当在接到复议申请之日起六十日内作出复议决定。当事人对复议决定不服的，可以在接到复议决定之日起十五日内向人民法院起诉。复议机关逾期不作出复议决定的，当事人可以在复议期满之日起十五日内向人民法院起诉。
当事人逾期不申请复议也不向人民法院起诉，又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
日数余量 · 「六十日内」
-/
def check_8307063fe04e_44 := remaining .day 60
theorem rule_8307063fe04e_44 (used : Nat) :
    (∃ r : Int, check_8307063fe04e_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8307063fe04e_44 .day 59, check_8307063fe04e_44 .day 60, check_8307063fe04e_44 .day 61, check_8307063fe04e_44 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文
第二十二条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_7f8e15064049_22 := reached 20230901
theorem rule_7f8e15064049_22 (d : Nat) (h : check_7f8e15064049_22 d) (later : Nat) (le : d ≤ later) :
    check_7f8e15064049_22 later := reached_later h le
example : ¬ check_7f8e15064049_22 20230831 ∧ check_7f8e15064049_22 20230901 := by
  unfold check_7f8e15064049_22 reached
  decide

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文
第十八条　负有扬尘污染防治监督管理职责的部门应当建立投诉举报制度，向社会公开投诉举报电话、电子邮箱、微信公众号等受理方式。接到投诉、举报后，应当在十五日内依法处理；属于其他管理部门职责范围的，应当在七日内书面转交有监管职责的部门处置，并明确告知投诉人、举报人。
接受举报的部门应当为举报人保密，举报内容经查证属实的，应当按照有关规定给予举报人奖励。
日数余量 · 「十五日内」
-/
def check_24ad716a342c_18 := remaining .day 15
theorem rule_24ad716a342c_18 (used : Nat) :
    (∃ r : Int, check_24ad716a342c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_24ad716a342c_18 .day 14, check_24ad716a342c_18 .day 15, check_24ad716a342c_18 .day 16, check_24ad716a342c_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文
第二十一条　违反本条例第十条第五项规定，随意倾倒、抛撒或者堆放物料的，由城市管理综合行政执法部门和县级人民政府确定的主管部门责令改正，并处以罚款。其中，随意倾倒、抛撒或者堆放生活垃圾的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款；随意倾倒、抛撒或者堆放水泥、石灰、石膏、砂石、矿石、建筑垃圾、渣土、土方、灰浆、煤炭、煤矸石、煤渣、煤灰等散装、流体物料的，对单位处十万元以上一百万元以下罚款，对个人处五百元以上五千元以下罚款。
违反本条例第十条第六项规定，未按照规定安装卫星定位系统或者卫星定位系统未正常运行的，由负有扬尘污染防治监督管理职责的部门按照职责责令改正，拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_24ad716a342c_21 := inBand 5000000 50000000
theorem rule_24ad716a342c_21 (fen : Nat) :
    check_24ad716a342c_21 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_24ad716a342c_21 4999999, check_24ad716a342c_21 5000000, check_24ad716a342c_21 50000000, check_24ad716a342c_21 50000001) =
    (false, true, true, false) := by decide

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文
第二十二条　企业事业单位和其他生产经营者有下列情形之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）建设工程施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染的；
（二）随意倾倒、抛撒或者堆放物料的。
任一情形 · 「企业事业单位和其他生产经营者有下列情形之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_24ad716a342c_22 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_24ad716a342c_22 (x1 x2 : Bool) :
    check_24ad716a342c_22 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_24ad716a342c_22]
example : (check_24ad716a342c_22 false false, check_24ad716a342c_22 false true, check_24ad716a342c_22 true false) =
    (false, true, true) := by decide

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文
第二十三条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_24ad716a342c_23 := reached 20220101
theorem rule_24ad716a342c_23 (d : Nat) (h : check_24ad716a342c_23 d) (later : Nat) (le : d ≤ later) :
    check_24ad716a342c_23 later := reached_later h le
example : ¬ check_24ad716a342c_23 20211231 ∧ check_24ad716a342c_23 20220101 := by
  unfold check_24ad716a342c_23 reached
  decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第十四条　古镇保护范围内禁止下列行为：
（一）擅自挖掘、围填、覆盖、堵截河塘沟渠；
（二）擅自新建、改建、扩建建筑物、构筑物或者其他设施；
（三）擅自拆除、故意损毁历史建筑的门、窗、牌、匾、坊以及其他装饰构件；擅自改变历史建筑的外立面风貌，破墙添窗、开门；
（四）侵占、损坏或者擅自移动、拆除公共设施；
（五）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾、秸秆以及其他产生有毒有害烟尘和恶臭气体的物质；
（六）在公共场所、田间倾倒渣土、垃圾，排放污水，堆放杂物，丢弃农药、化肥包装物和农业废弃物、动物尸体；
（七）在建筑物、构筑物、公共设施和树木上刻划、涂污；
（八）开山、采石、开矿、取土等破坏传统格局和历史风貌的活动；
（九）法律、法规禁止的其他行为。
禁止行为 · 「古镇保护范围内禁止下列行为：」
-/
def check_7983f969d207_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7983f969d207_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7983f969d207_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7983f969d207_14, and_assoc]
example : (check_7983f969d207_14 false false false false false false false false false, check_7983f969d207_14 false false false false false false false false true, check_7983f969d207_14 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第十五条　除本条例第十四条规定的禁止行为外，核心保护区内还禁止下列行为：
（一）在建筑物顶部、阳台、平台、外走廊及窗外吊挂、堆放有碍古镇风貌的物品；
（二）在建筑物顶部和临街立面使用反光材料，设置钢架房、铁皮房、水塔、太阳能设施、安全网或者遮雨（阳）棚；
（三）新建、改建、扩建坟墓；
（四）放养犬只和其他畜禽；
（五）采用高音喇叭或者其他发出高噪声的方式招揽顾客；
（六）占用道路摆摊设点从事经营活动。
禁止行为 · 「除本条例第十四条规定的禁止行为外，核心保护区内还禁止下列行为：」
-/
def check_7983f969d207_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7983f969d207_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7983f969d207_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7983f969d207_15, and_assoc]
example : (check_7983f969d207_15 false false false false false false, check_7983f969d207_15 false false false false false true, check_7983f969d207_15 true false false false false false) =
    (false, true, true) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第十六条　在古镇保护范围的水域内禁止下列行为：
（一）设置障碍物，停靠无船名船号、无船舶证书、无船籍港等情形的船舶、漂浮设施等；
（二）采砂、滞留采砂机具；
（三）向河道、池塘等水体直接排放粪便、污水，丢弃动物尸体，倾倒垃圾和其他废弃物；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在古镇保护范围的水域内禁止下列行为：」
-/
def check_7983f969d207_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7983f969d207_16 (x1 x2 x3 x4 : Bool) :
    check_7983f969d207_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7983f969d207_16, and_assoc]
example : (check_7983f969d207_16 false false false false, check_7983f969d207_16 false false false true, check_7983f969d207_16 true false false false) =
    (false, true, true) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第十九条　古镇保护范围内历史建筑的保护由保护责任人负责。保护责任人按照下列规定确定：
（一）个人所有的，所有权人为保护责任人；
（二）集体所有的，农村集体经济组织或者村民委员会为保护责任人；
（三）国家所有的，管理单位为保护责任人；
（四）所有权不明，有实际使用人的，实际使用人为保护责任人；无实际使用人的，古镇保护管理机构为保护责任人。
古镇保护管理机构应当与相关保护责任人签订保护责任书，明确保护要求和相关权利义务。保护责任人变更的，古镇保护管理机构应当在变更后三十日内与承继人另行签订保护责任书。
日数余量 · 「三十日内」
-/
def check_7983f969d207_19 := remaining .day 30
theorem rule_7983f969d207_19 (used : Nat) :
    (∃ r : Int, check_7983f969d207_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7983f969d207_19 .day 29, check_7983f969d207_19 .day 30, check_7983f969d207_19 .day 31, check_7983f969d207_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第二十一条　古镇保护管理机构应当对历史建筑进行巡查，发现需要修缮的，应当在五日内通知保护责任人。
保护责任人应当按照古镇保护规划和外部修缮技术导则维护和修缮历史建筑，并承担维护和修缮费用；古镇保护管理机构应当会同有关部门向其提供规划方案设计、施工现场指导和技术援助。
江南区人民政府可以对历史建筑的维护和修缮给予补助，具体办法由江南区人民政府另行制定。
日数余量 · 「五日内」
-/
def check_7983f969d207_21 := remaining .day 5
theorem rule_7983f969d207_21 (used : Nat) :
    (∃ r : Int, check_7983f969d207_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7983f969d207_21 .day 4, check_7983f969d207_21 .day 5, check_7983f969d207_21 .day 6, check_7983f969d207_21 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第三十二条　违反本条例第十条第二款规定，损毁或者擅自设置、移动、涂改标识的，由城市管理综合行政执法部门责令改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7983f969d207_32 := inBand 1000000 5000000
theorem rule_7983f969d207_32 (fen : Nat) :
    check_7983f969d207_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7983f969d207_32 999999, check_7983f969d207_32 1000000, check_7983f969d207_32 5000000, check_7983f969d207_32 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第三十三条　违反本条例第十五条规定，在核心保护区内有下列情形之一的，由城市管理综合行政执法部门责令改正；逾期不改正的，按照以下规定处以罚款：
（一）在建筑物顶部、阳台、平台、外走廊及窗外吊挂、堆放有碍古镇风貌的物品的，处五十元以上二百元以下罚款；
（二）在建筑物顶部和临街立面使用反光材料，设置钢架房、铁皮房、水塔、太阳能设施、安全网或者遮雨（阳）棚的，处一百元以上一千元以下罚款；
（三）放养犬只的，对单位处三百元以上一千元以下罚款，对个人处一百元以上三百元以下罚款；放养其他畜禽的，处五十元以上五百元以下罚款。
违反本条例第十五条第三项规定，在核心保护区内新建、改建、扩建坟墓的，由江南区民政主管部门责令停止违法行为或者限期迁移，处每座坟墓五千元以上二万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7983f969d207_33 := inBand 5000 20000
theorem rule_7983f969d207_33 (fen : Nat) :
    check_7983f969d207_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7983f969d207_33 4999, check_7983f969d207_33 5000, check_7983f969d207_33 20000, check_7983f969d207_33 20001) =
    (false, true, true, false) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第三十六条　违反本条例第二十八条第一款规定，举办非大型群众性活动未按照规定在现场设置必要的临时保护设施或者活动结束后未及时清除临时设施恢复原状的，由城市管理综合行政执法部门责令改正，逾期不改正的，处二百元以上二千元以下罚款。对古镇历史建筑造成损坏的，按照有关法律法规规定进行处罚；对古镇非历史建筑和公共服务设施造成损坏的，依法予以赔偿，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7983f969d207_36 := inBand 20000 200000
theorem rule_7983f969d207_36 (fen : Nat) :
    check_7983f969d207_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7983f969d207_36 19999, check_7983f969d207_36 20000, check_7983f969d207_36 200000, check_7983f969d207_36 200001) =
    (false, true, true, false) := by decide

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文
第二十二条　一般保护区内禁止下列行为：
（一）储存爆炸、易燃、放射性、毒害性、腐蚀性物品或者其他危险物品；
（二）焚烧产生有毒有害烟尘和恶臭气体的物质；
（三）刻划、涂污或者破坏文物以及文物保护标识、设施；
（四）在建（构）筑物、公用设施、树木等上乱张贴、乱涂写、乱刻画、乱悬挂；
（五）在非指定区域野外用火、烧烤、焚烧香蜡纸烛、燃放烟花爆竹等；
（六）随地吐痰、便溺，乱扔垃圾和废弃物；
（七）法律、法规禁止的其他行为。
禁止行为 · 「一般保护区内禁止下列行为：」
-/
def check_7ffb79c0b015_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7ffb79c0b015_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7ffb79c0b015_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7ffb79c0b015_22, and_assoc]
example : (check_7ffb79c0b015_22 false false false false false false false, check_7ffb79c0b015_22 false false false false false false true, check_7ffb79c0b015_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文
第二十八条　违反本条例第十九条第二款规定，在服务网点以外开展活动或者乱搭乱建设施、乱摆放物品的，由昆仑关管理机构责令改正；拒不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_7ffb79c0b015_28 := inBand 50000 300000
theorem rule_7ffb79c0b015_28 (fen : Nat) :
    check_7ffb79c0b015_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_7ffb79c0b015_28 49999, check_7ffb79c0b015_28 50000, check_7ffb79c0b015_28 300000, check_7ffb79c0b015_28 300001) =
    (false, true, true, false) := by decide

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文
第二十九条　违反本条例第二十条规定，开展活动造成生态环境污染或者破坏的，由昆仑关管理机构责令限期恢复原状或者采取其他补救措施，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7ffb79c0b015_29 := inBand 5000000 20000000
theorem rule_7ffb79c0b015_29 (fen : Nat) :
    check_7ffb79c0b015_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7ffb79c0b015_29 4999999, check_7ffb79c0b015_29 5000000, check_7ffb79c0b015_29 20000000, check_7ffb79c0b015_29 20000001) =
    (false, true, true, false) := by decide

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文
第三十条　违反本条例第二十一条第二款规定，新建、扩建坟墓的，由昆仑关管理机构责令停止违法行为或者限期迁移，按每座坟墓处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7ffb79c0b015_30 := inBand 500000 2000000
theorem rule_7ffb79c0b015_30 (fen : Nat) :
    check_7ffb79c0b015_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7ffb79c0b015_30 499999, check_7ffb79c0b015_30 500000, check_7ffb79c0b015_30 2000000, check_7ffb79c0b015_30 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文
第六条　生态环境主管部门应当建立机动车和非道路移动机械排气污染监督举报制度。受理投诉、举报后，应当及时调查处理，并在接到投诉、举报之日起十五个工作日内将处理结果告知投诉人、举报人。
工作日数余量 · 「十五个工作日内」
-/
def check_3e0acf13b01c_6 := remaining .workday 15
theorem rule_3e0acf13b01c_6 (used : Nat) :
    (∃ r : Int, check_3e0acf13b01c_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_3e0acf13b01c_6 .workday 14, check_3e0acf13b01c_6 .workday 15, check_3e0acf13b01c_6 .workday 16, check_3e0acf13b01c_6 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文
第二十三条　违反本条例第十条规定，由市场监督管理部门按以下规定处罚：
（一）未依法通过资质认定的机动车排放检验机构向社会出具具有证明作用数据、结果的，责令改正，处一万元以上三万元以下罚款。
（二）机动车排放检验机构使用未经检定（校准）合格的计量器具，或者未按照规定对计量器具进行检定（校准）的，责令改正，处一千元罚款。
（三）机动车排放检验机构未按照资质认定部门要求参加能力验证或者比对，责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3e0acf13b01c_23 := inBand 1000000 3000000
theorem rule_3e0acf13b01c_23 (fen : Nat) :
    check_3e0acf13b01c_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3e0acf13b01c_23 999999, check_3e0acf13b01c_23 1000000, check_3e0acf13b01c_23 3000000, check_3e0acf13b01c_23 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文
第二十五条　违反本条例第十一条规定，机动车排放检验机构在检测过程中弄虚作假，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_3e0acf13b01c_25 := inBand 10000000 50000000
theorem rule_3e0acf13b01c_25 (fen : Nat) :
    check_3e0acf13b01c_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_3e0acf13b01c_25 9999999, check_3e0acf13b01c_25 10000000, check_3e0acf13b01c_25 50000000, check_3e0acf13b01c_25 50000001) =
    (false, true, true, false) := by decide

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文
第二十八条　违反本条例第十九条规定，出租、出借超过国家排放标准或者排放黑烟等可见污染物非道路移动机械的，由生态环境主管部门责令限期改正，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3e0acf13b01c_28 := inBand 20000 200000
theorem rule_3e0acf13b01c_28 (fen : Nat) :
    check_3e0acf13b01c_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3e0acf13b01c_28 19999, check_3e0acf13b01c_28 20000, check_3e0acf13b01c_28 200000, check_3e0acf13b01c_28 200001) =
    (false, true, true, false) := by decide

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文
第十八条　本规定自2021年7月1日起施行。
施行日 · 「本规定自2021年7月1日起施行。」
-/
def check_760497c8118b_18 := reached 20210701
theorem rule_760497c8118b_18 (d : Nat) (h : check_760497c8118b_18 d) (later : Nat) (le : d ≤ later) :
    check_760497c8118b_18 later := reached_later h le
example : ¬ check_760497c8118b_18 20210630 ∧ check_760497c8118b_18 20210701 := by
  unfold check_760497c8118b_18 reached
  decide

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文
第二十八条　在水库保护范围内，禁止下列行为：
（一）擅自建设住宅、宾馆、饭店、酒店、度假村、疗养院等建（构）筑物；
（二）擅自设置排污口；
（三）设置废物回收场、垃圾填埋场、有毒有害物品仓库；
（四）设置剧毒物质或者危险化学品贮存、输送设施；
（五）爆破、打井、钻探、采矿（含砂、石）、取土、挖掘、修坟；
（六）倾倒、堆放、掩埋垃圾、渣土和废弃物；
（七）清洗装贮过油类、有毒污染物的车辆和物品。
禁止行为 · 「在水库保护范围内，禁止下列行为：」
-/
def check_1577178cee66_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1577178cee66_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1577178cee66_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1577178cee66_28, and_assoc]
example : (check_1577178cee66_28 false false false false false false false, check_1577178cee66_28 false false false false false false true, check_1577178cee66_28 true false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
