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

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文
第二十四条　禁止下列危害历史建筑的行为：
（一）擅自迁移、拆除历史建筑；
（二）损坏历史建筑承重结构、擅自拆卸历史建筑构件；
（三）在历史建筑上设置不符合历史建筑保护要求的广告、条幅、电子显示屏等物品；
（四）在历史建筑上刻划、涂污；
（五）擅自移动、涂改或者损毁历史建筑保护标志；
（六）其他影响历史建筑安全和风貌的行为。
禁止行为 · 「禁止下列危害历史建筑的行为：」
-/
def check_7f35c026810a_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7f35c026810a_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7f35c026810a_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7f35c026810a_24, and_assoc]
example : (check_7f35c026810a_24 false false false false false false, check_7f35c026810a_24 false false false false false true, check_7f35c026810a_24 true false false false false false) =
    (false, true, true) := by decide

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文
第二十七条　违反本条例第十六条第二款规定，未经批准对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由市、县（市）人民政府有关主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_7f35c026810a_27 := inBand 5000000 10000000
theorem rule_7f35c026810a_27 (fen : Nat) :
    check_7f35c026810a_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7f35c026810a_27 4999999, check_7f35c026810a_27 5000000, check_7f35c026810a_27 10000000, check_7f35c026810a_27 10000001) =
    (false, true, true, false) := by decide

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文
第二十八条　违反本条例第二十四条第一项、第二项规定，擅自迁移、拆除或者损坏历史建筑的，由市、县（市）人民政府有关主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十四条第三项规定，在历史建筑上设置不符合历史建筑保护要求的广告、条幅、电子显示屏等物品的，由市、县（市、区）人民政府城市管理部门依法给予处罚。
违反本条例第二十四条第四项规定，在历史建筑上刻划、涂污的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_7f35c026810a_28 := inBand 20000000 50000000
theorem rule_7f35c026810a_28 (fen : Nat) :
    check_7f35c026810a_28 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_7f35c026810a_28 19999999, check_7f35c026810a_28 20000000, check_7f35c026810a_28 50000000, check_7f35c026810a_28 50000001) =
    (false, true, true, false) := by decide

/- 《九江市城区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906
原文
第十二条　在禁止燃放烟花爆竹的时间、地点和区域或者以禁止的方式燃放烟花爆竹的，由公安机关处一百元以上五百元以下罚款；不听劝阻，继续燃放，阻碍行政机关依法执行公务，情节严重的，由公安机关处五日以上十日以下拘留。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b46401139f2b_12 := inBand 10000 50000
theorem rule_b46401139f2b_12 (fen : Nat) :
    check_b46401139f2b_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b46401139f2b_12 9999, check_b46401139f2b_12 10000, check_b46401139f2b_12 50000, check_b46401139f2b_12 50001) =
    (false, true, true, false) := by decide

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文
第八条　城市养犬实行免费登记制度。
本条例所称个人养犬，是指自然人养犬；自然人以外的主体养犬为单位养犬。
个人养犬初始登记应当符合以下条件：
（一）具有完全民事行为能力；
（二）具有本市固定住所，租住房屋的，应当征得出租人和合租人的同意；
（三）所养犬只已取得合法有效的犬只免疫证明；
（四）所养犬只符合规定的种类和数量；
（五）法律、法规规定的其他条件。
单位养犬初始登记应当符合以下条件：
（一）具有仓储护卫等合理用途需要；
（二）有健全的养犬管理制度，专人负责管理；
（三）有犬笼、犬舍、围墙等圈养设施；
（四）所养犬只已取得合法有效的犬只免疫证明；
（五）所养犬只符合规定的种类；
（六）法律、法规规定的其他条件。
饲养进口犬只的，应当符合法律、法规和国家有关规定。
个人和单位应当自饲养犬只之日或者幼犬出生满三个月起三十日内，向所在地公安机关申请养犬初始登记。养犬人提交的材料齐全、符合法定形式的，公安机关应当受理申请；申请材料不齐全或者不符合法定形式的，公安机关应当当场一次性告知养犬人需要补正的全部内容，养犬人按照要求提交全部补正申请材料的，公安机关应当受理申请。
公安机关应当自受理之日起五日内，对符合条件的，予以登记，发放犬牌，录入犬只身份识别信息；对不符合条件的，不予登记并书面说明理由。
养犬人应当自知道不符合登记条件之日起十五日内，或者自超限额幼犬出生之日起三个月内，将犬只转让符合养犬登记条件的个人或者单位饲养、迁出城市管理区、送交收容救助场所等。
携带未在本市登记的犬只进入城市管理区的，应当持合法有效的犬只免疫证明。自携犬进入城市管理区之日起一年内累计停留时间超过两个月的，养犬人应当在本市办理初始登记。
日数余量 · 「自受理之日起五日内」
-/
def check_b2a8e073894f_8 := remaining .day 5
theorem rule_b2a8e073894f_8 (used : Nat) :
    (∃ r : Int, check_b2a8e073894f_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b2a8e073894f_8 .day 4, check_b2a8e073894f_8 .day 5, check_b2a8e073894f_8 .day 6, check_b2a8e073894f_8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文
第九条　登记的养犬地址、联系方式发生变更的，养犬人应当自变更之日起三十日内申请变更登记。
具有下列情形之一的，养犬人应当在三十日内申请注销登记：
（一）将犬只转让、迁出或者送交收容救助场所的；
（二）犬只死亡或者丢失的。
任一情形 · 「具有下列情形之一的，养犬人应当在三十日内申请注销登记：」
-/
def check_b2a8e073894f_9 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b2a8e073894f_9 (x1 x2 : Bool) :
    check_b2a8e073894f_9 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b2a8e073894f_9]
example : (check_b2a8e073894f_9 false false, check_b2a8e073894f_9 false true, check_b2a8e073894f_9 true false) =
    (false, true, true) := by decide

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文
第十八条　违反本条例第十四条第一款第二项至第四项规定的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b2a8e073894f_18 := inBand 20000 50000
theorem rule_b2a8e073894f_18 (fen : Nat) :
    check_b2a8e073894f_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b2a8e073894f_18 19999, check_b2a8e073894f_18 20000, check_b2a8e073894f_18 50000, check_b2a8e073894f_18 50001) =
    (false, true, true, false) := by decide

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文
第二十一条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_b2a8e073894f_21 := reached 20250301
theorem rule_b2a8e073894f_21 (d : Nat) (h : check_b2a8e073894f_21 d) (later : Nat) (le : d ≤ later) :
    check_b2a8e073894f_21 later := reached_later h le
example : ¬ check_b2a8e073894f_21 20250228 ∧ check_b2a8e073894f_21 20250301 := by
  unfold check_b2a8e073894f_21 reached
  decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文
第二十九条　违反本条例第二十一条第二款规定，建设单位未自建设工程竣工验收之日起六个月内报送有关竣工验收资料的，由市、县（市）人民政府住房和城乡建设主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_dc5044daa8a9_29 := inBand 1000000 5000000
theorem rule_dc5044daa8a9_29 (fen : Nat) :
    check_dc5044daa8a9_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dc5044daa8a9_29 999999, check_dc5044daa8a9_29 1000000, check_dc5044daa8a9_29 5000000, check_dc5044daa8a9_29 5000001) =
    (false, true, true, false) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文
第三十条　违反本条例第二十五条第一款规定，施工单位不履行保修义务或者拖延履行保修义务的，由市、县（市、区）人民政府住房和城乡建设主管部门责令改正，处十万元以上二十万元以下罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_dc5044daa8a9_30 := inBand 10000000 20000000
theorem rule_dc5044daa8a9_30 (fen : Nat) :
    check_dc5044daa8a9_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_dc5044daa8a9_30 9999999, check_dc5044daa8a9_30 10000000, check_dc5044daa8a9_30 20000000, check_dc5044daa8a9_30 20000001) =
    (false, true, true, false) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文
第三十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_dc5044daa8a9_33 := reached 20240501
theorem rule_dc5044daa8a9_33 (d : Nat) (h : check_dc5044daa8a9_33 d) (later : Nat) (le : d ≤ later) :
    check_dc5044daa8a9_33 later := reached_later h le
example : ¬ check_dc5044daa8a9_33 20240430 ∧ check_dc5044daa8a9_33 20240501 := by
  unfold check_dc5044daa8a9_33 reached
  decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第二十九条　任何单位和个人不得有下列行为：
（一）擅自开挖城市道路或者占用城市道路施工作业；
（二）占用城市道路、广场维修和清洗车辆；
（三）在城市道路两侧的护栏、电杆、树木、绿篱、花坛、景观小品、健身器械等处晾晒衣物或者吊挂搭放物品；
（四）在城市干道、住宅楼、杆柱之间设置架空管线；
（五）直接向城市路面排放污水，倾倒淤泥、垃圾；
（六）擅自在区人民政府及管委会规定的区域和时段外露天烧烤食品或者为露天烧烤食品提供场地；
（七）在人口集中的路段或者区域焚烧沥青、油毡、橡胶、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_61f000019b6e_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_61f000019b6e_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_61f000019b6e_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_61f000019b6e_29, and_assoc]
example : (check_61f000019b6e_29 false false false false false false false, check_61f000019b6e_29 false false false false false false true, check_61f000019b6e_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第三十四条　任何单位和个人不得有下列行为：
（一）擅自占用城市道路及公共场地设置停车场或者施划停车泊位；
（二）在依法施划的停车泊位以外的城市道路及周边区域违法停放机动车辆；
（三）以设锁、长期停放废弃车辆或者非机动车等方式占用依法施划的公共停车泊位；
（四）擅自拆除、移动、损毁和涂改道路停车设施、设备、泊位标识。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_61f000019b6e_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_61f000019b6e_34 (x1 x2 x3 x4 : Bool) :
    check_61f000019b6e_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_61f000019b6e_34, and_assoc]
example : (check_61f000019b6e_34 false false false false, check_61f000019b6e_34 false false false true, check_61f000019b6e_34 true false false false) =
    (false, true, true) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第四十二条　任何单位和个人不得有下列行为：
（一）侵占公园绿地或者擅自改变其用途；
（二）在公园绿地上行驶、停放车辆；
（三）在公园绿地上摆摊设点、销售商品；
（四）向公园绿地内抛撒杂物、攀摘公共树木的枝叶花果、践踏公园绿地；
（五）擅自砍伐、迁移城市树木；
（六）其他损坏园林设施、残害绿化树木的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_61f000019b6e_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_61f000019b6e_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_61f000019b6e_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_61f000019b6e_42, and_assoc]
example : (check_61f000019b6e_42 false false false false false false, check_61f000019b6e_42 false false false false false true, check_61f000019b6e_42 true false false false false false) =
    (false, true, true) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第四十六条　违反本条例第十四条规定的，由城市管理执法部门责令限期改正；逾期不改正的，代为清除，清除费用由违法行为人承担，可处五十元以上五百元以下罚款；侵犯他人合法权益的，依法承担赔偿责任。
违反本条例第十五条规定，产权所有人、使用权人或者管理人不及时对出现的破损、污迹进行处理的，由城市管理执法部门责令限期改正；逾期不改正的，可委托专业企业按照规定代为整修、清洁，整修、清洁费用由产权所有人、使用权人或者管理人承担。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_61f000019b6e_46 := inBand 5000 50000
theorem rule_61f000019b6e_46 (fen : Nat) :
    check_61f000019b6e_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_61f000019b6e_46 4999, check_61f000019b6e_46 5000, check_61f000019b6e_46 50000, check_61f000019b6e_46 50001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第五十条　违反本条例第二十二条第一项、第二项规定设置户外广告的，由城市管理执法部门责令限期拆除，可处二百元以上一千元以下罚款。
违反前款规定，逾期不拆除的，依法强制拆除。
违反本条例第二十二条第三项、第四项规定设置户外广告与标识的，由城市管理执法部门依照本条例第四十五条第一款、第二款规定处罚。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_61f000019b6e_50 := inBand 20000 100000
theorem rule_61f000019b6e_50 (fen : Nat) :
    check_61f000019b6e_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_61f000019b6e_50 19999, check_61f000019b6e_50 20000, check_61f000019b6e_50 100000, check_61f000019b6e_50 100001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第五十二条　违反本条例第二十四条规定，有关单位和个人擅自改变人行道标界或者在人行道上设置设施妨碍行人通行的，由城市管理执法部门责令限期改正，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_61f000019b6e_52 := inBand 20000 200000
theorem rule_61f000019b6e_52 (fen : Nat) :
    check_61f000019b6e_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_61f000019b6e_52 19999, check_61f000019b6e_52 20000, check_61f000019b6e_52 200000, check_61f000019b6e_52 200001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第五十四条　违反本条例第二十六条规定，道路附属公共设施未按照要求设置的，由城市管理执法部门责令改正，所有权人或者维护单位应当限期维修、更换、撤设；逾期未改正影响市容或者妨碍道路视距的，可处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_61f000019b6e_54 := inBand 20000 100000
theorem rule_61f000019b6e_54 (fen : Nat) :
    check_61f000019b6e_54 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_61f000019b6e_54 19999, check_61f000019b6e_54 20000, check_61f000019b6e_54 100000, check_61f000019b6e_54 100001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第五十五条　违反本条例第二十七条第一款规定设置建筑物前分界设施的，由城市管理执法部门责令改正，处五百元以上二千元以下罚款；分界设施出现损毁、污染不及时修复、清理的，由城市管理执法部门责令限期改正，可处二百元以上一千元以下罚款；闲置用地、预留地或者其他待建用地临街一侧未设置临时围挡的，由城市管理执法部门责令产权所有人或者使用权人限期改正，可处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_61f000019b6e_55 := inBand 50000 200000
theorem rule_61f000019b6e_55 (fen : Nat) :
    check_61f000019b6e_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_61f000019b6e_55 49999, check_61f000019b6e_55 50000, check_61f000019b6e_55 200000, check_61f000019b6e_55 200001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第五十六条　违反本条例第二十八条第一款规定，堆放物料、停放废弃机械设备、摆摊设点或者超出门、窗进行店外经营的，由城市管理执法部门责令改正，可处二百元以上一千元以下罚款。
违反本条例第二十八条第二款规定，临时占用人行道举办文化、商业活动未及时清除、清理场地的，由城市管理执法部门责令改正，处二百元以上二千元以下罚款。
对在城市道路及其他公共场所堆放、停放影响市容的物品无法确认其所有人和管理人的，城市管理执法部门应当在公共媒体以及物品所在地发布公告，督促物品所有人或者管理人履行责任。公告期间届满无人认领的，城市管理执法部门可以对违法堆放、停放的物品予以清除。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_61f000019b6e_56 := inBand 20000 100000
theorem rule_61f000019b6e_56 (fen : Nat) :
    check_61f000019b6e_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_61f000019b6e_56 19999, check_61f000019b6e_56 20000, check_61f000019b6e_56 100000, check_61f000019b6e_56 100001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第五十七条　违反本条例第二十九条第一项、第二项规定，擅自开挖城市道路、占用城市道路施工作业或者占用城市道路、广场维修和清洗车辆的，由城市管理执法部门处二千元以上二万元以下罚款。
违反本条例第二十九条第三项规定晾晒、吊挂、搭放物品的，由城市管理执法部门责令改正，可处二十元以上五十元以下罚款。
违反本条例第二十九条第四项规定设置架空管线的，由城市管理执法部门责令限期改正，可处三百元以上三千元以下罚款。
违反本条例第二十九条第五项规定排放污水、倾倒淤泥或者垃圾的，由城市管理执法部门责令改正，对单位处五千元以上五万元以下罚款，对个人处二百元以下罚款。
违反本条例第二十九条第六项规定露天烧烤或者提供烧烤场地的，由城市管理执法部门责令改正，可处五百元以上五千元以下罚款。
违反本条例第二十九条第七项规定焚烧产生有毒有害恶臭气体的，由城市管理执法部门责令限期改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_61f000019b6e_57 := inBand 200000 2000000
theorem rule_61f000019b6e_57 (fen : Nat) :
    check_61f000019b6e_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_61f000019b6e_57 199999, check_61f000019b6e_57 200000, check_61f000019b6e_57 2000000, check_61f000019b6e_57 2000001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第五十八条　违反本条例第三十条规定，未按照规定方式运输，沿途泄漏遗撒造成污染的，由城市管理执法部门责令经营者或者车辆驾驶人员立即清除，处二千元以上二万元以下罚款；拒不清除的，车辆不得上道路行驶。
违反本条例第三十一条第二款规定，渣土运输车辆未按照指定的路线、时间行驶的，由城市管理执法部门对经营者或者车辆驾驶人员处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_61f000019b6e_58 := inBand 200000 2000000
theorem rule_61f000019b6e_58 (fen : Nat) :
    check_61f000019b6e_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_61f000019b6e_58 199999, check_61f000019b6e_58 200000, check_61f000019b6e_58 2000000, check_61f000019b6e_58 2000001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第五十九条　违反本条例第三十三条第一款规定，擅自施划停车泊位，挤占人行道、盲道妨碍行人通行的，由城市管理执法部门责令违法行为人予以改正，处二百元以上二千元以下罚款。
违反本条例第三十三条第二款规定，在人行道及外侧合法施划的停车泊位的产权所有人、使用权人或者管理人不及时维护修整的，由城市管理执法部门责令限期整改，逾期未整改的，撤销施划并清除施划标识。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_61f000019b6e_59 := inBand 20000 200000
theorem rule_61f000019b6e_59 (fen : Nat) :
    check_61f000019b6e_59 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_61f000019b6e_59 19999, check_61f000019b6e_59 20000, check_61f000019b6e_59 200000, check_61f000019b6e_59 200001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第六十条　违反本条例第三十四条第一项、第四项规定，擅自占用城市道路、公共场地设置停车场、施划停车泊位的，或者破坏停车设施、设备、泊位标识的，处二百元以上二千元以下罚款。
违反本条例第三十四条第二项、第三项规定，违法停放机动车或者以禁止方式占用停车泊位的，责令整改，处二十元以上二百元以下罚款，长期停放废弃车辆拒不整改的，可拖移车辆。
前两款处罚，违法行为发生在城市道路人行道周边区域的，由城市管理执法部门负责处罚；违法行为发生在城市道路主道、辅道的，由公安交通管理部门依法处理。依法需要对违法行为人驾驶证扣分或者暂扣、吊销驾驶证的，由公安交通管理部门统一处理。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_61f000019b6e_60 := inBand 20000 200000
theorem rule_61f000019b6e_60 (fen : Nat) :
    check_61f000019b6e_60 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_61f000019b6e_60 19999, check_61f000019b6e_60 20000, check_61f000019b6e_60 200000, check_61f000019b6e_60 200001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第六十一条　违反本条例第三十五条、第三十六条规定，在城市主、次干道两侧工地不设置封闭围挡或者围挡外侧至城市道路之间的地面不作必要覆盖影响市容，施工泥浆直排市政排水管网或者施工污水漫溢场外的，由城市管理执法部门责令改正，处一万元以上十万元以下罚款。其他情形的，由建设、国土部门依法处理。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_61f000019b6e_61 := inBand 1000000 10000000
theorem rule_61f000019b6e_61 (fen : Nat) :
    check_61f000019b6e_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_61f000019b6e_61 999999, check_61f000019b6e_61 1000000, check_61f000019b6e_61 10000000, check_61f000019b6e_61 10000001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第六十二条　违反本条例第三十七条第一款规定，对施工单位随意倾倒、堆放建筑垃圾的，或者违反本条例第三十八条规定，在工程竣工后未及时作清场处理的，由城市管理执法部门责令限期改正，处五千元以上五万元以下罚款。
违反本条例第三十七条第二款规定，车辆带泥在城区行驶的，由城市管理执法部门依照本条例第五十八条第一款规定处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_61f000019b6e_62 := inBand 500000 5000000
theorem rule_61f000019b6e_62 (fen : Nat) :
    check_61f000019b6e_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_61f000019b6e_62 499999, check_61f000019b6e_62 500000, check_61f000019b6e_62 5000000, check_61f000019b6e_62 5000001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第六十三条　违反本条例第三十九条第二款、第四十条第一款规定，在城区河湖水域及滨岸违法设置水上设施、建设建（构）筑物或者阻断、隔离河湖水域水面的，由城市管理执法部门依照本条例第四十五条规定处罚。
违反本条例第四十条第二款规定违法养殖的，由城市管理执法部门责令改正，可处一千元以上一万元以下罚款；违法垂钓的，由城市管理执法部门没收违法所得，处二百元以上五百元以下罚款。
违反本条例第四十条第三款规定，向城区河湖水域及滨岸倾倒生产生活和建筑垃圾的，由城市管理执法部门依照本条例第六十二条第一款规定处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_61f000019b6e_63 := inBand 100000 1000000
theorem rule_61f000019b6e_63 (fen : Nat) :
    check_61f000019b6e_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_61f000019b6e_63 99999, check_61f000019b6e_63 100000, check_61f000019b6e_63 1000000, check_61f000019b6e_63 1000001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第六十四条　违反本条例第四十二条第一项规定，侵占、损坏城市绿化用地或者擅自改变其用途的，由城市管理执法部门责令限期退还绿化用地，恢复原状，赔偿损失，处每平方米二十元以上一百元以下罚款。
违反本条例第四十二条第二项规定，在城市绿地上行驶、停放车辆的，由城市管理执法部门责令改正，处二十元以上二百元以下罚款；拒不改正的，可拖移车辆。
违反本条例第四十二条第三项规定，擅自在城市绿地上摆摊设点、销售商品的，由城市管理执法部门责令改正；拒不改正的，可扣押物品,处一百元以上五百元以下罚款。
违反本条例第四十二条第四项规定，向城市绿地内抛撒杂物、攀摘公共树木的枝叶花果、践踏城市绿地的，由城市管理执法部门责令恢复原状，赔偿损失，处二十元以上一百元以下罚款。
违反本条例第四十二条第五项、第六项规定，擅自砍伐、迁移城市树木或者以其他方式损坏园林设施、残害绿化树木的，由城市管理执法部门责令停止侵害，处五百元以上二千元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_61f000019b6e_64 := inBand 2000 20000
theorem rule_61f000019b6e_64 (fen : Nat) :
    check_61f000019b6e_64 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_61f000019b6e_64 1999, check_61f000019b6e_64 2000, check_61f000019b6e_64 20000, check_61f000019b6e_64 20001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第六十六条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_61f000019b6e_66 := reached 20180501
theorem rule_61f000019b6e_66 (d : Nat) (h : check_61f000019b6e_66 d) (later : Nat) (le : d ≤ later) :
    check_61f000019b6e_66 later := reached_later h le
example : ¬ check_61f000019b6e_66 20180430 ∧ check_61f000019b6e_66 20180501 := by
  unfold check_61f000019b6e_66 reached
  decide

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文
第二十六条　违反本条例第十二条第一款规定的，由城市管理执法部门责令停止违法行为，限期改正，对单位处以五千元以上五万元以下的罚款。个人有以上行为的，处以二百元以下的罚款。
违反本条例第十二条第二款规定的，由环境保护管理部门责令停止违法行为，限期采取治理措施，消除污染，处以二万元以上二十万元以下的罚款；逾期不采取治理措施的，环境保护管理部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本条例第十二条第三款规定的，由环境保护管理部门责令停止违法行为，限期采取治理措施，消除污染，处以十万元以上一百万元以下的罚款；逾期不采取治理措施的，环境保护管理部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a29c84314523_26 := inBand 500000 5000000
theorem rule_a29c84314523_26 (fen : Nat) :
    check_a29c84314523_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a29c84314523_26 499999, check_a29c84314523_26 500000, check_a29c84314523_26 5000000, check_a29c84314523_26 5000001) =
    (false, true, true, false) := by decide

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文
第二十二条　禁止下列损害城市绿地及绿化设施的行为：
（一）在树干上刻划、钉钉、缠绕、拴系拉线等损伤树木的行为；
（二）在城市绿地内饲养家畜家禽、种植蔬菜及其他农作物；
（三）擅自攀爬、移动、刻画、涂污或者损坏围栏、标识牌等绿化设施；
（四）其他损坏城市绿地及绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿地及绿化设施的行为：」
-/
def check_f39c8fc309c3_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f39c8fc309c3_22 (x1 x2 x3 x4 : Bool) :
    check_f39c8fc309c3_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f39c8fc309c3_22, and_assoc]
example : (check_f39c8fc309c3_22 false false false false, check_f39c8fc309c3_22 false false false true, check_f39c8fc309c3_22 true false false false) =
    (false, true, true) := by decide

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文
第二十三条　违反本条例第十条规定，建设单位未在城市绿化主管部门指定的地点按所缺面积补足绿化用地的，责令限期改正，处每平方米二十元以上一百元以下的罚款。
罚款区间 · 「二十元以上一百元以下的罚款」
-/
def check_f39c8fc309c3_23 := inBand 2000 10000
theorem rule_f39c8fc309c3_23 (fen : Nat) :
    check_f39c8fc309c3_23 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_f39c8fc309c3_23 1999, check_f39c8fc309c3_23 2000, check_f39c8fc309c3_23 10000, check_f39c8fc309c3_23 10001) =
    (false, true, true, false) := by decide

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文
第二十四条　违反本条例第十八条规定，擅自占用城市绿地或者临时占用城市绿地期限届满后未及时恢复原状的，由城市绿化主管部门责令限期退还，恢复原状，可以并处每平方米二十元以上一百元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上一百元以下的罚款」
-/
def check_f39c8fc309c3_24 := inBand 2000 10000
theorem rule_f39c8fc309c3_24 (fen : Nat) :
    check_f39c8fc309c3_24 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_f39c8fc309c3_24 1999, check_f39c8fc309c3_24 2000, check_f39c8fc309c3_24 10000, check_f39c8fc309c3_24 10001) =
    (false, true, true, false) := by decide

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文
第二十五条　违反本条例第十九条规定，擅自砍伐或者移植城市树木的，由城市绿化主管部门责令停止侵害，可以并处五百元以上二千元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_f39c8fc309c3_25 := inBand 50000 200000
theorem rule_f39c8fc309c3_25 (fen : Nat) :
    check_f39c8fc309c3_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f39c8fc309c3_25 49999, check_f39c8fc309c3_25 50000, check_f39c8fc309c3_25 200000, check_f39c8fc309c3_25 200001) =
    (false, true, true, false) := by decide

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文
第二十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_f39c8fc309c3_28 := reached 20250101
theorem rule_f39c8fc309c3_28 (d : Nat) (h : check_f39c8fc309c3_28 d) (later : Nat) (le : d ≤ later) :
    check_f39c8fc309c3_28 later := reached_later h le
example : ¬ check_f39c8fc309c3_28 20241231 ∧ check_f39c8fc309c3_28 20250101 := by
  unfold check_f39c8fc309c3_28 reached
  decide

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文
第十条　市、县（市、区）人民政府应当定期组织公安机关交通管理、住房和城乡建设、交通运输、城市管理等部门研究分析城市道路交通拥堵发生的情况和原因，有下列情形之一的，及时制定疏解城市道路交通拥堵方案并组织实施：
（一）城市道路通行条件不能满足通行需要，机动车道、非机动车道、人行道、交通安全设施、城市道路停车泊位设置不合理的；
（二）城市公交车、客运班线的行驶线路和站点设置不合理的；
（三）交通信号灯设置和配时不合理的；
（四）城市道路限速设置不合理的；
（五）其他导致城市道路交通拥堵的情况。
任一情形 · 「市、县（市、区）人民政府应当定期组织公安机关交通管理、住房和城乡建设、交通运输、城市管理等部门研究分析城市道路交通拥堵发生的情况和原因，有下列情形之一的，及时制定疏解城市道路交通拥堵方案并组织实施：」
-/
def check_b8255bb92e67_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b8255bb92e67_10 (x1 x2 x3 x4 x5 : Bool) :
    check_b8255bb92e67_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b8255bb92e67_10, and_assoc]
example : (check_b8255bb92e67_10 false false false false false, check_b8255bb92e67_10 false false false false true, check_b8255bb92e67_10 true false false false false) =
    (false, true, true) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第三十四条　违反本条例第十八条第一项规定，随地吐痰、便溺以及乱扔烟头、纸屑、果皮、包装盒（袋）等废弃物的，由城市管理部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d3719e2a9378_34 := inBand 5000 20000
theorem rule_d3719e2a9378_34 (fen : Nat) :
    check_d3719e2a9378_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d3719e2a9378_34 4999, check_d3719e2a9378_34 5000, check_d3719e2a9378_34 20000, check_d3719e2a9378_34 20001) =
    (false, true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第三十五条　违反本条例第十八条第二项规定，在城区街道、广场、公园等公共场所和居民区举行娱乐、健身、集会、商业促销等产生环境噪声、干扰他人正常生活的活动，由公安机关责令改正，给予警告；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d3719e2a9378_35 := inBand 20000 50000
theorem rule_d3719e2a9378_35 (fen : Nat) :
    check_d3719e2a9378_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d3719e2a9378_35 19999, check_d3719e2a9378_35 20000, check_d3719e2a9378_35 50000, check_d3719e2a9378_35 50001) =
    (false, true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第三十七条　违反本条例第十八条第四项规定，违法违规张贴、涂写的，由城市管理部门责令清洗、改正，可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d3719e2a9378_37 := inBand 20000 100000
theorem rule_d3719e2a9378_37 (fen : Nat) :
    check_d3719e2a9378_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d3719e2a9378_37 19999, check_d3719e2a9378_37 20000, check_d3719e2a9378_37 100000, check_d3719e2a9378_37 100001) =
    (false, true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第三十八条　违反本条例第十八条第五项规定，露天焚烧落叶、秸秆等产生烟尘污染的物质的，由城市管理部门责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_d3719e2a9378_38 := inBand 50000 200000
theorem rule_d3719e2a9378_38 (fen : Nat) :
    check_d3719e2a9378_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d3719e2a9378_38 49999, check_d3719e2a9378_38 50000, check_d3719e2a9378_38 200000, check_d3719e2a9378_38 200001) =
    (false, true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第四十一条　违反本条例第十八条第八项规定，有下列情形之一的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款；经责令改正拒不改正的，强制执行，所需费用由违法行为人承担：
（一）占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为的；
（二）占用、堵塞、封闭消防车通道，妨碍消防车通行的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d3719e2a9378_41 := inBand 500000 5000000
theorem rule_d3719e2a9378_41 (fen : Nat) :
    check_d3719e2a9378_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d3719e2a9378_41 499999, check_d3719e2a9378_41 500000, check_d3719e2a9378_41 5000000, check_d3719e2a9378_41 5000001) =
    (false, true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第四十四条　违反本条例第十八条第十一项规定，未取得导游证或者不具备领队条件而从事导游、领队活动的，由旅游主管部门责令改正，没收违法所得，并处一千元以上一万元以下罚款，予以公告。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d3719e2a9378_44 := inBand 100000 1000000
theorem rule_d3719e2a9378_44 (fen : Nat) :
    check_d3719e2a9378_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d3719e2a9378_44 99999, check_d3719e2a9378_44 100000, check_d3719e2a9378_44 1000000, check_d3719e2a9378_44 1000001) =
    (false, true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第四十七条　违反本条例第二十三条规定，在城市管理区携犬出户，有下列情形之一的，由公安机关给予警告；警告后不改正的，处二百元以上五百元以下罚款：
（一）由非完全民事行为能力人牵领的；
（二）不挂犬牌、不束犬绳（链）的；
（三）携工作犬、导盲犬之外的犬只乘坐公共交通工具，进入国家机关、学校、医院、商场等场所以及设有犬类禁入标识的区域的。
不即时清理犬只排泄物的，由城市管理部门责令改正；拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d3719e2a9378_47 := inBand 20000 50000
theorem rule_d3719e2a9378_47 (fen : Nat) :
    check_d3719e2a9378_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d3719e2a9378_47 19999, check_d3719e2a9378_47 20000, check_d3719e2a9378_47 50000, check_d3719e2a9378_47 50001) =
    (false, true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第五十一条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_d3719e2a9378_51 := reached 20201001
theorem rule_d3719e2a9378_51 (d : Nat) (h : check_d3719e2a9378_51 d) (later : Nat) (le : d ≤ later) :
    check_d3719e2a9378_51 later := reached_later h le
example : ¬ check_d3719e2a9378_51 20200930 ∧ check_d3719e2a9378_51 20201001 := by
  unfold check_d3719e2a9378_51 reached
  decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文
第二十五条　违反本条例第十八条第二款规定，水利工程管理单位、经营管理者未将生态用水调度纳入日常运行调度规程的，由县级以上人民政府水行政主管部门责令停止违法行为，给予警告，并处一万元以上十万元以下罚款；情节严重的，并处十万元以上五十万元以下罚款。
违反本条例第十八条第四款规定，水利工程管理单位、经营管理者不服从防汛抗旱指挥机构或者应急救援指挥机构调度指挥的，由县级以上人民政府水行政主管部门责令限期改正；拒不改正的，处一万元以上三万元以下罚款，并依法采取强制措施保证水利工程安全正常运行。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_100dfc0d8cc8_25 := inBand 1000000 10000000
theorem rule_100dfc0d8cc8_25 (fen : Nat) :
    check_100dfc0d8cc8_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_100dfc0d8cc8_25 999999, check_100dfc0d8cc8_25 1000000, check_100dfc0d8cc8_25 10000000, check_100dfc0d8cc8_25 10000001) =
    (false, true, true, false) := by decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文
第二十七条　违反本条例第二十三条第一款第一项、第二项、第四项和第二款规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，处一万元以上五万元以下罚款。
违反本条例第二十三条第一款第三项、第五项规定，在水库内筑坝拦汊、填占水库，或者在水利工程管理范围内开渠、挖塘、打井、爆破、葬坟、采石、取土的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，处五万元以上十万元以下罚款；有违法所得的，没收违法所得。
违反本条例第二十三条第一款第六项规定，擅自移动、破坏水利工程标志的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状，处二百元以上一千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_100dfc0d8cc8_27 := inBand 1000000 5000000
theorem rule_100dfc0d8cc8_27 (fen : Nat) :
    check_100dfc0d8cc8_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_100dfc0d8cc8_27 999999, check_100dfc0d8cc8_27 1000000, check_100dfc0d8cc8_27 5000000, check_100dfc0d8cc8_27 5000001) =
    (false, true, true, false) := by decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文
第三十条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_100dfc0d8cc8_30 := reached 20220101
theorem rule_100dfc0d8cc8_30 (d : Nat) (h : check_100dfc0d8cc8_30 d) (later : Nat) (le : d ≤ later) :
    check_100dfc0d8cc8_30 later := reached_later h le
example : ¬ check_100dfc0d8cc8_30 20211231 ∧ check_100dfc0d8cc8_30 20220101 := by
  unfold check_100dfc0d8cc8_30 reached
  decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第十条　在业主、业主大会选聘物业服务人之前，由住宅物业的建设单位选聘物业服务人实行前期物业管理。住宅物业的建设单位应当在新建房屋出售之前，制定临时管理规约，通过招标投标的方式与选聘的物业服务人签订前期物业服务合同。投标人少于三个或者面积少于二万平方米的物业管理区域，经物业所在地的县（市、区）人民政府（管委会）住房和城乡建设主管部门批准，可以采用协议方式选聘物业服务人。
建设单位、物业服务人应当自签订前期物业服务合同和制定临时管理规约之日起十日内，向物业所在地住房和城乡建设主管部门备案。
前期物业服务合同和临时管理规约应当作为新建房屋买卖合同附件。
前期物业服务合同可以约定期限，一般不超过二年。未约定合同期限或者合同期限届满前，业主委员会或者业主与新物业服务人订立的物业服务合同生效的，前期物业服务合同终止。
日数余量 · 「自签订前期物业服务合同和制定临时管理规约之日起十日内」
-/
def check_5bcb7bb5ae93_10 := remaining .day 10
theorem rule_5bcb7bb5ae93_10 (used : Nat) :
    (∃ r : Int, check_5bcb7bb5ae93_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5bcb7bb5ae93_10 .day 9, check_5bcb7bb5ae93_10 .day 10, check_5bcb7bb5ae93_10 .day 11, check_5bcb7bb5ae93_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第二十一条　暂时不具备成立业主大会条件，或者已成立业主大会但未能成立业主委员会，或者业主委员会已成立但不履行职责超过三个月的，物业所在地街道办事处、乡镇人民政府可以组织成立物业管理委员会作为临时机构代行业主委员会职责，组织业主共同决定物业管理事项。
物业管理委员会代行业主委员会职责一般不超过三年。物业管理委员会履职期间，物业所在地街道办事处、乡镇人民政府对能够成立业主大会的，应当及时指导筹备成立；能够选举业主委员会的，应当及时指导选举产生。物业管理委员会应当自业主委员会选举产生之日起停止履行职责，并在七日内与业主委员会办理相关资料及财物移交手续后解散。
日数余量 · 「七日内」
-/
def check_5bcb7bb5ae93_21 := remaining .day 7
theorem rule_5bcb7bb5ae93_21 (used : Nat) :
    (∃ r : Int, check_5bcb7bb5ae93_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5bcb7bb5ae93_21 .day 6, check_5bcb7bb5ae93_21 .day 7, check_5bcb7bb5ae93_21 .day 8, check_5bcb7bb5ae93_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第二十三条　物业管理委员会讨论、决定物业管理公共事项应当召开委员会会议。会议由主任或者由主任委托副主任召集和主持，三分之一以上成员提出召开物业管理委员会会议的，主任应当组织召开会议。会议召开七日前在物业管理区域内显著位置以书面形式公告会议议程，听取业主的意见和建议。
物业管理委员会决定事项，应当经全体成员半数以上签字同意通过，并在决定作出之日起三日内以书面形式在物业管理区域内显著位置公示十日。
日数余量 · 「三日内」
-/
def check_5bcb7bb5ae93_23 := remaining .day 3
theorem rule_5bcb7bb5ae93_23 (used : Nat) :
    (∃ r : Int, check_5bcb7bb5ae93_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5bcb7bb5ae93_23 .day 2, check_5bcb7bb5ae93_23 .day 3, check_5bcb7bb5ae93_23 .day 4, check_5bcb7bb5ae93_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第二十八条　物业服务人不得有下列行为：
（一）擅自改变物业管理区域内公共建筑、物业服务用房以及其他共用部位和共用设施设备的用途；
（二）擅自利用物业共用部位、共用设施设备设立停车位、设置广告牌等进行经营活动；
（三）挪用住宅专项维修资金；
（四）将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（五）物业交接完成前停止物业服务；
（六）擅自增加收费项目、提高收费标准或者重复收费；
（七）借装修管理便利，约束或者变相约束业主，接受其指定的装修人、装修材料；
（八）非法限制业主进出物业管理区域、楼栋，骚扰、恐吓、打击报复业主，停止供电、供水、供热、供燃气；
（九）泄露业主信息；
（十）拖欠应承担的园林绿化用水、消防用水、公共照明用电、垃圾清运等费用；
（十一）法律、法规和管理规约禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_5bcb7bb5ae93_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_5bcb7bb5ae93_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_5bcb7bb5ae93_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_5bcb7bb5ae93_28, and_assoc]
example : (check_5bcb7bb5ae93_28 false false false false false false false false false false false, check_5bcb7bb5ae93_28 false false false false false false false false false false true, check_5bcb7bb5ae93_28 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第三十二条　物业服务人退出物业管理区域的，应当撤出物业服务人员，并向业主委员会或者物业管理委员会移交下列资料和财物：
（一）本条例第十一条第三款规定的资料；
（二）利用物业共用部位、共用设施设备经营的收支明细账目和结余资金；
（三）物业服务用房和物业服务期间业主出资配置的固定设施设备；物业服务期间改造、维修、保养有关物业形成的技术资料；
（四）业主名册，房屋装饰装修管理资料；
（五）预收（代收）的物业费、装修保证金、垃圾清运费等相关费用；
（六）其它应当移交的资料和财物。
新选聘的物业服务人承接物业时，业主委员会或者物业管理委员会应当向物业服务人移交前款规定的资料和财物，不得拒交。新选聘的物业服务人自物业交接之日起三十日内，将交接情况向物业所在地住房和城乡建设主管部门和街道办事处、乡镇人民政府备案。
日数余量 · 「自物业交接之日起三十日内」
-/
def check_5bcb7bb5ae93_32 := remaining .day 30
theorem rule_5bcb7bb5ae93_32 (used : Nat) :
    (∃ r : Int, check_5bcb7bb5ae93_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5bcb7bb5ae93_32 .day 29, check_5bcb7bb5ae93_32 .day 30, check_5bcb7bb5ae93_32 .day 31, check_5bcb7bb5ae93_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第四十六条　建设单位违反本条例规定，按照下列规定给予处罚：
（一）违反本条例第十条第一款规定，住宅物业的建设单位未通过招标投标的方式选聘物业服务人或者未经批准，擅自采用协议方式选聘物业服务人的，由住房和城乡建设主管部门责令限期改正，给予警告，可以并处十万元以下罚款。
（二）违反本条例第十一条第一款规定，建设单位在新建物业交付使用十五日前，未与前期物业服务人完成对物业共有部位、共用设施设备的承接查验工作的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
（三）违反本条例第三十六条第三款规定，建设单位出售或者变相出售人民防空工程停车位、储藏室的，由人民防空主管部门给予警告，责令限期改正，处一万元以上三万元以下罚款。造成损失的，应当依法赔偿损失。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5bcb7bb5ae93_46 := inBand 2000000 10000000
theorem rule_5bcb7bb5ae93_46 (fen : Nat) :
    check_5bcb7bb5ae93_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5bcb7bb5ae93_46 1999999, check_5bcb7bb5ae93_46 2000000, check_5bcb7bb5ae93_46 10000000, check_5bcb7bb5ae93_46 10000001) =
    (false, true, true, false) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第四十七条　物业服务人违反本条例规定，按照下列规定给予处罚：
（一）违反本条例第二十七条第四项、第三十四条第二款、第三十五条第三款的规定，发现物业管理区域内有违法行为不予劝阻、制止，或者不按照规定报告的，由有关部门处五百元以上五千元以下罚款。
（二）违反本条例第三十一条第二款规定，物业服务合同终止后，物业服务人拒不退出的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
（三）违反本条例第三十三条规定，未在物业管理区域内显著位置公示相关信息或者公示的相关信息失实的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_5bcb7bb5ae93_47 := inBand 50000 500000
theorem rule_5bcb7bb5ae93_47 (fen : Nat) :
    check_5bcb7bb5ae93_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_5bcb7bb5ae93_47 49999, check_5bcb7bb5ae93_47 50000, check_5bcb7bb5ae93_47 500000, check_5bcb7bb5ae93_47 500001) =
    (false, true, true, false) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第四十八条　违反本条例第十条第二款、第二十五条第三款规定，建设单位、物业服务人未按时将前期物业服务合同、物业服务合同和临时管理规约报送备案的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_5bcb7bb5ae93_48 := inBand 500000 1000000
theorem rule_5bcb7bb5ae93_48 (fen : Nat) :
    check_5bcb7bb5ae93_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5bcb7bb5ae93_48 499999, check_5bcb7bb5ae93_48 500000, check_5bcb7bb5ae93_48 1000000, check_5bcb7bb5ae93_48 1000001) =
    (false, true, true, false) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第五十条　违反本条例第三十四条规定，按照下列规定给予处罚：
（一）损坏或者擅自变动房屋承重结构、主体结构的，由住房和城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款。
（二）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定，占用地上或者地下空间违法搭建建筑物、构筑物的，由城市管理部门责令停止建设；尚可采取改正措施消除影响的，限期改正，处违法搭建建筑物、构筑物造价百分之五以上百分之十以下罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处违法搭建建筑物、构筑物造价百分之十以下罚款。
（三）排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由县级以上地方人民政府确定的监督管理部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5bcb7bb5ae93_50 := inBand 5000000 10000000
theorem rule_5bcb7bb5ae93_50 (fen : Nat) :
    check_5bcb7bb5ae93_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5bcb7bb5ae93_50 4999999, check_5bcb7bb5ae93_50 5000000, check_5bcb7bb5ae93_50 10000000, check_5bcb7bb5ae93_50 10000001) =
    (false, true, true, false) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文
第四十一条　列入市人民代表大会常务委员会会议议程的地方性法规案，有下列情形之一的，由市人民代表大会常务委员会主任会议向市人民代表大会常务委员会报告，该地方性法规案的审议即行终止：
（一）在交付表决前，提案人要求撤回并说明理由，经市人民代表大会常务委员会主任会议同意的；
（二）因各方面对制定该地方性法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年的；
（三）因暂不付表决经过两年没有再列入市人民代表大会常务委员会会议审议的。
任一情形 · 「列入市人民代表大会常务委员会会议议程的地方性法规案，有下列情形之一的，由市人民代表大会常务委员会主任会议向市人民代表大会常务委员会报告，该地方性法规案的审议即行终止：」
-/
def check_ea03e2b1a720_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ea03e2b1a720_41 (x1 x2 x3 : Bool) :
    check_ea03e2b1a720_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ea03e2b1a720_41, and_assoc]
example : (check_ea03e2b1a720_41 false false false, check_ea03e2b1a720_41 false false true, check_ea03e2b1a720_41 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
