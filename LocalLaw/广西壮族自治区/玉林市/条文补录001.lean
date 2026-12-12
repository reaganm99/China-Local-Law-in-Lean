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

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第三十七条　禁止在九洲江流域内从事下列行为：
（一）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（二）在九洲江干流、支流最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物；
（三）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（四）设置拦河渔具，使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞的；
（五）违反国家有关规定或者标准向水体排放含病原体的污水；
（六）其他对水体产生污染的行为。
禁止行为 · 「禁止在九洲江流域内从事下列行为：」
-/
def check_5958eb69a7e1_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5958eb69a7e1_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5958eb69a7e1_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5958eb69a7e1_37, and_assoc]
example : (check_5958eb69a7e1_37 false false false false false false, check_5958eb69a7e1_37 false false false false false true, check_5958eb69a7e1_37 true false false false false false) =
    (false, true, true) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第四十二条　违反本条例第十四条第二款规定，损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法赔偿损失，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_5958eb69a7e1_42 := inBand 100000 1000000
theorem rule_5958eb69a7e1_42 (fen : Nat) :
    check_5958eb69a7e1_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_5958eb69a7e1_42 99999, check_5958eb69a7e1_42 100000, check_5958eb69a7e1_42 1000000, check_5958eb69a7e1_42 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第四十三条　违反本条例第十五条第一款规定，在禁养区内从事畜禽养殖活动，禁养区内原有的畜禽养殖场、养殖小区不关闭或者不搬迁的，由县级以上环境保护行政主管部门责令停止违法行为，拒不停止违法行为的，处三万元以上十万元以下的罚款，并报县级以上人民政府责令关闭或者搬迁；在禁养区内从事畜禽养殖活动，禁养区内原有的养殖专业户不关闭或者不搬迁的，由所在地乡镇人民政府责令停止违法行为，拒不停止违法行为的，处三千元以上三万元以下的罚款，并报县级人民政府责令关闭或者搬迁。
违反本条例第十五条第二款规定，在限养区内新建、扩建畜禽养殖场、养殖小区的，由县级以上环境保护行政主管部门责令停止违法行为，处二万元以上八万元以下的罚款，拒不停止违法行为的，报县级以上人民政府责令拆除或者关闭；在限养区内迁入的养殖专业户，由所在地乡镇人民政府责令停止违法行为，处二千元以上二万元以下的罚款，拒不停止违法行为的，报县级人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_5958eb69a7e1_43 := inBand 3000000 10000000
theorem rule_5958eb69a7e1_43 (fen : Nat) :
    check_5958eb69a7e1_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_5958eb69a7e1_43 2999999, check_5958eb69a7e1_43 3000000, check_5958eb69a7e1_43 10000000, check_5958eb69a7e1_43 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第四十四条　违反本条例第十六条规定，畜禽养殖场、养殖小区有下列行为之一的，由县级以上环境保护行政主管部门进行处罚：
（一）未按照规定建设污染防治配套设施即投入生产、使用的；
（二）对畜禽粪便、废水和其他废弃物未进行无害化处理和综合利用的；
（三）排放污染物不符合国家和地方规定的排放标准的。
畜禽养殖场、养殖小区有前款第一项行为的，责令停止生产或者使用，处一万元以上十万元以下的罚款；有前款第二项行为的，处一万元以上十万元以下的罚款；有前款第三项行为的，责令改正，处五千元以上五万元以下的罚款，拒不改正的，实施按日连续处罚。
养殖专业户有第一款第二项行为的，由县级人民政府环境保护行政主管部门责令限期改正，逾期不改正，处五百元以上二千元以下的罚款。
对病死畜禽未进行无害化处理的，由动物卫生监督机构责令进行无害化处理，所需处理费用由违法行为人承担，处三千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_5958eb69a7e1_44 := inBand 500000 5000000
theorem rule_5958eb69a7e1_44 (fen : Nat) :
    check_5958eb69a7e1_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5958eb69a7e1_44 499999, check_5958eb69a7e1_44 500000, check_5958eb69a7e1_44 5000000, check_5958eb69a7e1_44 5000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第四十六条　违反本条例第二十四条第二款规定，重点排污单位未安装在线自动监测设备、未与环境保护行政主管部门联网或者设备未正常运行的，由县级以上环境保护主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
违反本条例第二十四条第三款规定，重点排污单位未如实向社会定期公开其排放主要污染物的种类、浓度、流量等环境信息的，由县级以上环境保护行政主管部门责令公开，处二万元以上十万元以下的罚款，并予以公告。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5958eb69a7e1_46 := inBand 2000000 20000000
theorem rule_5958eb69a7e1_46 (fen : Nat) :
    check_5958eb69a7e1_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5958eb69a7e1_46 1999999, check_5958eb69a7e1_46 2000000, check_5958eb69a7e1_46 20000000, check_5958eb69a7e1_46 20000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第四十七条　违反本条例第二十六条第一款规定，未经水行政主管部门同意，在九洲江干流、支流新建、改建、扩建入河排污口的，由水行政主管部门责令限期拆除，处二万元以上十万元以下的罚款；逾期不拆除的，由水行政主管部门强制拆除，所需费用由违法者承担，处十万元以上五十万元以下的罚款；情节严重的，可以责令停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_5958eb69a7e1_47 := inBand 2000000 10000000
theorem rule_5958eb69a7e1_47 (fen : Nat) :
    check_5958eb69a7e1_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5958eb69a7e1_47 1999999, check_5958eb69a7e1_47 2000000, check_5958eb69a7e1_47 10000000, check_5958eb69a7e1_47 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第四十八条　违反本条例第二十八条规定，九洲江流域内的企业事业单位和其他生产经营者有下列行为之一的，由县级以上人民政府环境保护行政主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款：
（一）不按照规定制定突发水污染事故应急预案的；
（二）水污染事故发生后，未及时启动突发水污染事故应急预案，采取有关应急措施的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_5958eb69a7e1_48 := inBand 2000000 10000000
theorem rule_5958eb69a7e1_48 (fen : Nat) :
    check_5958eb69a7e1_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5958eb69a7e1_48 1999999, check_5958eb69a7e1_48 2000000, check_5958eb69a7e1_48 10000000, check_5958eb69a7e1_48 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第五十条　违反本条例第三十七条规定，有下列行为之一的，由县级人民政府有关主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款：
（一）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物的；
（二）在九洲江干流、支流最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物的；
（三）在水体清洗装贮过油类或者有毒污染物的车辆和容器的；
（四）设置拦河渔具，使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞的；
（五）违反国家有关规定或者标准向水体排放含病原体的污水。
有前款第一、二、三、五项行为之一的，由县级人民政府环境保护主管部门处二万元以上二十万元以下的罚款；有前款第四项行为的，由县级以上渔业行政主管部门没收渔获物和违法所得，处五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5958eb69a7e1_50 := inBand 2000000 20000000
theorem rule_5958eb69a7e1_50 (fen : Nat) :
    check_5958eb69a7e1_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5958eb69a7e1_50 1999999, check_5958eb69a7e1_50 2000000, check_5958eb69a7e1_50 20000000, check_5958eb69a7e1_50 20000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第五十一条　违反本条例第三十九条规定，在九洲江干流、支流、源头、水库保护范围内的水体从事网箱养殖以及可能造成水域污染的其他养殖的，由县级以上渔业行政主管部门责令停止违法行为，对单位处二万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5958eb69a7e1_51 := inBand 2000000 10000000
theorem rule_5958eb69a7e1_51 (fen : Nat) :
    check_5958eb69a7e1_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5958eb69a7e1_51 1999999, check_5958eb69a7e1_51 2000000, check_5958eb69a7e1_51 10000000, check_5958eb69a7e1_51 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第五十二条　违反本条例第四十条第一款规定，在当地人民政府划定的重点保护河段河堤、河滩经营餐饮项目的，由县级人民政府食品药品监督管理部门、工商行政管理部门按照管理权限，责令停止违法行为，采取补救措施，没收违法所得，处二千元以上一万元以下罚款。
违反本条例第四十条第二款规定，九洲江沿岸餐饮单位将餐厨废弃物直接排入河流的，由县级人民政府环境保护行政主管部门对单位处五千元以上五万元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_5958eb69a7e1_52 := inBand 200000 1000000
theorem rule_5958eb69a7e1_52 (fen : Nat) :
    check_5958eb69a7e1_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5958eb69a7e1_52 199999, check_5958eb69a7e1_52 200000, check_5958eb69a7e1_52 1000000, check_5958eb69a7e1_52 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第五十五条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_5958eb69a7e1_55 := reached 20180101
theorem rule_5958eb69a7e1_55 (d : Nat) (h : check_5958eb69a7e1_55 d) (later : Nat) (le : d ≤ later) :
    check_5958eb69a7e1_55 later := reached_later h le
example : ¬ check_5958eb69a7e1_55 20171231 ∧ check_5958eb69a7e1_55 20180101 := by
  unfold check_5958eb69a7e1_55 reached
  decide

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文
第十九条　本规定自2025年7月1日起施行。
施行日 · 「本规定自2025年7月1日起施行。」
-/
def check_5098b20a3cfb_19 := reached 20250701
theorem rule_5098b20a3cfb_19 (d : Nat) (h : check_5098b20a3cfb_19 d) (later : Nat) (le : d ≤ later) :
    check_5098b20a3cfb_19 later := reached_later h le
example : ¬ check_5098b20a3cfb_19 20250630 ∧ check_5098b20a3cfb_19 20250701 := by
  unfold check_5098b20a3cfb_19 reached
  decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第三十七条　违反本条例第二十条第二款规定，擅自设置、移动、涂改或者损毁传统村落保护标志牌的，由市、县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_654e8fc2e62e_37 := inBand 1000000 5000000
theorem rule_654e8fc2e62e_37 (fen : Nat) :
    check_654e8fc2e62e_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_654e8fc2e62e_37 999999, check_654e8fc2e62e_37 1000000, check_654e8fc2e62e_37 5000000, check_654e8fc2e62e_37 5000001) =
    (false, true, true, false) := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第三十八条　违反本条例第二十二条第一项规定，在保护范围内擅自围填池塘、堵截河道的，由市、县（市、区）人民政府住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，可以委托有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_654e8fc2e62e_38 := inBand 5000000 10000000
theorem rule_654e8fc2e62e_38 (fen : Nat) :
    check_654e8fc2e62e_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_654e8fc2e62e_38 4999999, check_654e8fc2e62e_38 5000000, check_654e8fc2e62e_38 10000000, check_654e8fc2e62e_38 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第四十条　违反本条例第二十二条第三项规定，在通道、巷道倾倒渣土、垃圾，排放污水，堆放杂物的，由镇人民政府或者其委托的综合执法机构给予警告，并责令限期改正；逾期未改正的，对单位处五十元以上五百元以下罚款，对个人处五十元以下罚款；多次有上述行为的，对单位处五百元以上五千元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_654e8fc2e62e_40 := inBand 5000 50000
theorem rule_654e8fc2e62e_40 (fen : Nat) :
    check_654e8fc2e62e_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_654e8fc2e62e_40 4999, check_654e8fc2e62e_40 5000, check_654e8fc2e62e_40 50000, check_654e8fc2e62e_40 50001) =
    (false, true, true, false) := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第四十二条　违反本条例第二十二条第五项、第六项规定，在保护范围内擅自挖掘山体破坏传统格局和历史风貌，修建生产和储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的，由市、县（市、区）人民政府住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，住房和城乡建设主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下罚款，对个人并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_654e8fc2e62e_42 := inBand 50000000 100000000
theorem rule_654e8fc2e62e_42 (fen : Nat) :
    check_654e8fc2e62e_42 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_654e8fc2e62e_42 49999999, check_654e8fc2e62e_42 50000000, check_654e8fc2e62e_42 100000000, check_654e8fc2e62e_42 100000001) =
    (false, true, true, false) := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第四十三条　违反本条例第二十二条第七项规定，在传统村落保护范围内建设畜禽养殖场、养殖小区的，由县级以上人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_654e8fc2e62e_43 := inBand 3000000 10000000
theorem rule_654e8fc2e62e_43 (fen : Nat) :
    check_654e8fc2e62e_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_654e8fc2e62e_43 2999999, check_654e8fc2e62e_43 3000000, check_654e8fc2e62e_43 10000000, check_654e8fc2e62e_43 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第四十四条　违反本条例第二十三条第四款规定，在传统村落核心保护区内设置标识、广告牌等不符合传统村落保护发展规划要求的，由市、县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，处五百元以上两千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_654e8fc2e62e_44 := inBand 50000 200000
theorem rule_654e8fc2e62e_44 (fen : Nat) :
    check_654e8fc2e62e_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_654e8fc2e62e_44 49999, check_654e8fc2e62e_44 50000, check_654e8fc2e62e_44 200000, check_654e8fc2e62e_44 200001) =
    (false, true, true, false) := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第四十五条　市、县（市、区）人民政府有关部门、镇人民政府、街道办事处及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未按照规定组织编制、修改、公布传统村落保护发展规划的；
（二）未组织编制传统村落内历史建筑修缮计划，未制定传统村落保护具体实施方案的；
（三）未按照规划、计划和实施方案要求完成传统村落风貌整治和历史建筑抢救、修缮工作，造成传统村落格局破坏，或者历史建筑坍塌、损毁的；
（四）未按照规定落实传统村落消防安全责任的；
（五）未开展传统村落动态监测的；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「市、县（市、区）人民政府有关部门、镇人民政府、街道办事处及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_654e8fc2e62e_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_654e8fc2e62e_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_654e8fc2e62e_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_654e8fc2e62e_45, and_assoc]
example : (check_654e8fc2e62e_45 false false false false false false, check_654e8fc2e62e_45 false false false false false true, check_654e8fc2e62e_45 true false false false false false) =
    (false, true, true) := by decide

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文
第二十六条　违反本条例第十四条第二款规定，在北流河流域饮用水水源保护区新种植速生桉等轮伐期不足十年的用材林，或者在公益林区、风景名胜区、北流河源头及干流沿岸二百米范围内可视一面坡、水库倒水第一面坡内新种植轮伐期不足十年的速生桉等用材林的，由市、县（市）农业农村、林业等有关主管部门按照管理权限责令限期改正；逾期不改正的，按照种植面积对个人处每平方米五元以上十元以下罚款，对单位处每平方米十元以上五十元以下罚款。
罚款区间 · 「五元以上十元以下罚款」
-/
def check_2494185dbe1c_26 := inBand 500 1000
theorem rule_2494185dbe1c_26 (fen : Nat) :
    check_2494185dbe1c_26 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_2494185dbe1c_26 499, check_2494185dbe1c_26 500, check_2494185dbe1c_26 1000, check_2494185dbe1c_26 1001) =
    (false, true, true, false) := by decide

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文
第二十七条　违反本条例第十九条第二款规定的，依照以下规定进行处罚：
（一）禁养区内畜禽养殖场、养殖小区、牛蛙养殖场不关闭或者不搬迁，继续养殖的，由市生态环境主管部门及其派出机构责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报县（市）人民政府责令关闭或者拆除；
（二）禁养区内畜禽养殖专业户不关闭或者不搬迁，继续养殖的，由所在地镇人民政府责令停止违法行为；拒不停止违法行为的，处三千元以上三万元以下罚款，并报县（市）人民政府责令关闭或者拆除。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_2494185dbe1c_27 := inBand 3000000 10000000
theorem rule_2494185dbe1c_27 (fen : Nat) :
    check_2494185dbe1c_27 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2494185dbe1c_27 2999999, check_2494185dbe1c_27 3000000, check_2494185dbe1c_27 10000000, check_2494185dbe1c_27 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文
第二十八条　违反本条例第二十条第二款规定，依照以下规定进行处罚：
（一）限养区内新建、扩建畜禽养殖场、养殖小区、牛蛙养殖场的，由市生态环境主管部门及其派出机构责令停止违法行为；拒不停止违法行为的，处二万元以上八万元以下罚款，并报县（市）人民政府责令关闭或者拆除；
（二）畜禽养殖专业户迁入限养区的，由所在地镇人民政府责令停止违法行为；拒不停止违法行为的，处二千元以上二万元以下罚款，并报县（市）人民政府责令关闭或者拆除。
罚款区间 · 「二万元以上八万元以下罚款」
-/
def check_2494185dbe1c_28 := inBand 2000000 8000000
theorem rule_2494185dbe1c_28 (fen : Nat) :
    check_2494185dbe1c_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_2494185dbe1c_28 1999999, check_2494185dbe1c_28 2000000, check_2494185dbe1c_28 8000000, check_2494185dbe1c_28 8000001) =
    (false, true, true, false) := by decide

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文
第三十一条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_2494185dbe1c_31 := reached 20231001
theorem rule_2494185dbe1c_31 (d : Nat) (h : check_2494185dbe1c_31 d) (later : Nat) (le : d ≤ later) :
    check_2494185dbe1c_31 later := reached_later h le
example : ¬ check_2494185dbe1c_31 20230930 ∧ check_2494185dbe1c_31 20231001 := by
  unfold check_2494185dbe1c_31 reached
  decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文
第十四条　有下列情形之一的，市人民政府应当或者委托市生态环境主管部门会同有关部门约谈相关县（市、区）人民政府主要负责人：
（一）超过重点水污染物排放总量控制指标的；
（二）未完成年度水环境保护质量考核目标的；
（三）触犯生态保护红线，对水生态环境、生物多样性造成严重威胁和破坏的；
（四）法律法规规定约谈的其他情形。
任一情形 · 「有下列情形之一的，市人民政府应当或者委托市生态环境主管部门会同有关部门约谈相关县（市、区）人民政府主要负责人：」
-/
def check_1a77aa2fed82_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1a77aa2fed82_14 (x1 x2 x3 x4 : Bool) :
    check_1a77aa2fed82_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1a77aa2fed82_14, and_assoc]
example : (check_1a77aa2fed82_14 false false false false, check_1a77aa2fed82_14 false false false true, check_1a77aa2fed82_14 true false false false) =
    (false, true, true) := by decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文
第三十八条　违反本条例第十九条第二款规定，在南流江流域饮用水水源保护区、重点生态公益林区、风景名胜区、南流江源头及干流沿岸二百米范围内可视一面坡、水库倒水第一面坡内新种植轮伐期不足十年用材林的，由市、县（市、区）农业农村、林业等有关主管部门按照管理权限责令限期改正；逾期不改正，经催告仍不改正的，可以指定有清理能力的单位代为清理或者更换树种，所需费用由违法行为人承担，按照种植面积对个人处每平方米五元以上十元以下罚款，对单位处每平方米十元以上五十元以下罚款。
罚款区间 · 「五元以上十元以下罚款」
-/
def check_1a77aa2fed82_38 := inBand 500 1000
theorem rule_1a77aa2fed82_38 (fen : Nat) :
    check_1a77aa2fed82_38 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_1a77aa2fed82_38 499, check_1a77aa2fed82_38 500, check_1a77aa2fed82_38 1000, check_1a77aa2fed82_38 1001) =
    (false, true, true, false) := by decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文
第三十九条　违反本条例第二十二条第一款规定，在县级人民政府划定的重点保护河段河堤、河滩经营餐饮项目的，由市、县（市、区）市场监督管理部门责令停止违法行为，采取补救措施，没收违法所得，并处二千元以上一万元以下罚款。
违反本条例第二十二条第二款规定，南流江沿岸餐饮经营者将餐厨废弃物排入河流的，由市、县（市、区）生态环境主管部门对单位处五千元以上五万元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_1a77aa2fed82_39 := inBand 200000 1000000
theorem rule_1a77aa2fed82_39 (fen : Nat) :
    check_1a77aa2fed82_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1a77aa2fed82_39 199999, check_1a77aa2fed82_39 200000, check_1a77aa2fed82_39 1000000, check_1a77aa2fed82_39 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文
第四十条　违反本条例第二十五条规定，在南流江流域干流、支流、湖泊、水库和渠道等水体从事网箱养殖以及可能造成水环境污染的其他养殖的，由市、县（市、区）农业农村主管部门责令停止违法行为，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_1a77aa2fed82_40 := inBand 2000000 10000000
theorem rule_1a77aa2fed82_40 (fen : Nat) :
    check_1a77aa2fed82_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1a77aa2fed82_40 1999999, check_1a77aa2fed82_40 2000000, check_1a77aa2fed82_40 10000000, check_1a77aa2fed82_40 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文
第四十二条　违反本条例第二十八条第二款规定的，依照以下规定进行处罚：
（一）畜禽禁养区内畜禽养殖场、养殖小区不关闭或者不搬迁，继续养殖畜禽的，由市、县（市、区）生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报同级人民政府责令关闭或者拆除；
（二）畜禽禁养区内畜禽养殖专业户不关闭或者不搬迁，继续养殖畜禽的，由所在地镇人民政府责令停止违法行为；拒不停止违法行为的，处三千元以上三万元以下的罚款，并报县（市、区）人民政府责令关闭或者拆除。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_1a77aa2fed82_42 := inBand 3000000 10000000
theorem rule_1a77aa2fed82_42 (fen : Nat) :
    check_1a77aa2fed82_42 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1a77aa2fed82_42 2999999, check_1a77aa2fed82_42 3000000, check_1a77aa2fed82_42 10000000, check_1a77aa2fed82_42 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文
第四十三条　违反本条例第二十九条第二款规定的，依照以下规定进行处罚：
（一）畜禽限养区内新建、扩建畜禽养殖场、养殖小区的，由市、县（市、区）生态环境主管部门责令停止违法行为；拒不停止违法行为的，处二万元以上八万元以下的罚款，并报同级人民政府责令关闭或者拆除；
（二）畜禽养殖专业户迁入限养区的，由所在地镇人民政府责令停止违法行为；拒不停止违法行为的，处二千元以上二万元以下的罚款，并报县（市、区）人民政府责令关闭或者拆除。
罚款区间 · 「二万元以上八万元以下的罚款」
-/
def check_1a77aa2fed82_43 := inBand 2000000 8000000
theorem rule_1a77aa2fed82_43 (fen : Nat) :
    check_1a77aa2fed82_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_1a77aa2fed82_43 1999999, check_1a77aa2fed82_43 2000000, check_1a77aa2fed82_43 8000000, check_1a77aa2fed82_43 8000001) =
    (false, true, true, false) := by decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文
第四十四条　违反本条例第三十五条规定，向南流江流域水体排放、倾倒工业废渣或者其他废弃物，或者在水体最高水位线以下的滩地、岸坡堆放、存贮、掩埋工业废渣或者其他废弃物的，由市、县（市、区）生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，并处二万元以上二十万元以下的罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_1a77aa2fed82_44 := inBand 2000000 20000000
theorem rule_1a77aa2fed82_44 (fen : Nat) :
    check_1a77aa2fed82_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1a77aa2fed82_44 1999999, check_1a77aa2fed82_44 2000000, check_1a77aa2fed82_44 20000000, check_1a77aa2fed82_44 20000001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第三十六条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔口香糖残渣、瓜果皮核、纸屑、一次性餐具、塑料袋、食品包装物和烟头等废弃物；
（三）乱倒生活垃圾、污水，乱扔动物尸体；
（四）从建（构）筑物或者车辆上向外泼撒液体、抛掷废弃物；
（五）在城市道路、绿地、广场、垃圾收集器内焚烧树叶、垃圾或者其他废弃物；
（六）其他影响城市环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_cd9587d1fa35_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cd9587d1fa35_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cd9587d1fa35_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cd9587d1fa35_36, and_assoc]
example : (check_cd9587d1fa35_36 false false false false false false, check_cd9587d1fa35_36 false false false false false true, check_cd9587d1fa35_36 true false false false false false) =
    (false, true, true) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第五十三条　有下列行为之一的，责令限期改正；逾期不改正的，按照下列规定予以处罚：
（一）违反本条例第十五条第一项规定，不按照规定配备市容环境卫生设施或者未保持环境卫生设施整洁、完好的，对责任单位处五百元以上一千元以下罚款；
（二）违反本条例第十七条规定，未经批准在城市道路和街道两侧、广场等公共场所堆放砂石等物料、搭建建（构）筑物或者其他设施的，处五百元以上五千元以下罚款；
（三）违反本条例第二十条第二款规定，城市景观照明设施有污损、残缺、严重褪色、显示不完整或者其他影响市容情形，不及时清洁、维修或者更换的，处五百元以上一千元以下罚款；
（四）违反本条例第二十二条第一款规定，在主要街道、重点区域的公共场所上空新建架空管线设施的，处二千元以上二万元以下罚款。
（五）违反本条例第四十条规定，商品交易市场的所有权人或者管理人未按照规定在市场内划行归市、分类摆放的，未配备必要的密闭式垃圾收集容器的，不制止乱扔垃圾、乱排污水的，不监督在指定位置进行商品加工、处置的，不规范市场车辆停放的，不清除乱张贴、乱涂写、乱刻画、乱悬挂、乱堆放、乱搭盖的，不制止跨门槛、超摊位、占用公共通道经营的，由工商行政主管部门处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_cd9587d1fa35_53 := inBand 50000 500000
theorem rule_cd9587d1fa35_53 (fen : Nat) :
    check_cd9587d1fa35_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_cd9587d1fa35_53 49999, check_cd9587d1fa35_53 50000, check_cd9587d1fa35_53 500000, check_cd9587d1fa35_53 500001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第五十四条　有下列行为之一的，责令改正，并按照下列规定予以处罚：
（一）违反本条例第二十四条第二款、第三款规定，窨井盖移位、破损或者缺失的，所有权人或者管理人在发现或者接到报告通知后，未立即采取设置警示标志、护栏等临时防护措施的；或者未在24小时内予以正位、更换、补缺的；或者损坏、移位、挪用城市道路和其他公共场地上设置的窨井盖的，处二千元以上二万元以下罚款；
（二）违反本条例第二十九条第二款规定，在树木、地面、电杆、建（构）筑物或者其他设施上任意刻画、涂写、张贴、张挂的，处一百元以上五百元以下罚款；
（三）违反本条例第三十六条规定，乱倒生活垃圾、污水，乱扔动物尸体的，从建（构）筑物或者车辆上向外泼撒液体、抛掷废弃物的，在城市道路、绿地、广场、垃圾收集器内焚烧树叶、垃圾或者其他废弃物的，处二百元以上一千元以下罚款；
（四）违反本条例第三十七条规定，从事车辆清洗、维修等经营活动的单位和个人未采取措施，废水、废油等液态污染物外流，影响周围环境卫生的，处二百元以上一千元以下罚款；
（五）违反本条例第三十八条规定，在街道上从事家禽家畜屠宰、肉类和水产品加工等活动影响环境卫生的，处二百元以上一千元以下罚款。
任一情形 · 「有下列行为之一的，责令改正，并按照下列规定予以处罚：」
-/
def check_cd9587d1fa35_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cd9587d1fa35_54 (x1 x2 x3 x4 x5 : Bool) :
    check_cd9587d1fa35_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cd9587d1fa35_54, and_assoc]
example : (check_cd9587d1fa35_54 false false false false false, check_cd9587d1fa35_54 false false false false true, check_cd9587d1fa35_54 true false false false false) =
    (false, true, true) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第五十五条　有下列行为之一的，责令改正；拒不改正的，按照下列规定予以处罚：
（一）违反本条例第十八条第二款规定，空地或者建设工地临街一侧未设置围墙、围挡的，处五百元以上五千元以下罚款；
（二）违反本条例第四十一条规定，未在指定地点停放车辆的，未配备垃圾收集容器，乱扔垃圾、乱排污水的，未在指定位置进行商品加工、处置的，跨门槛、超摊位、占用公共通道经营的，由工商行政主管部门处二百元以上一千元以下罚款；
（三）违反本条例第四十三条第二款、第三款规定，早市、夜市摊点经营人收市时未将垃圾、污渍清理干净，临时饮食摊点经营人未放置垃圾桶等垃圾收集容器或者有油污、污水的未采取铺设防渗漏垫等有效措施防止油污、污水污染地面的，处二百元以上一千元以下罚款；
（四）违反本条例第四十四条第一款规定，餐饮服务经营人和机关、企业事业单位食堂等未将餐厨垃圾交由依法取得餐厨垃圾收运、处置许可的单位收集、运输的，处一千元以上一万元以下罚款；违反第二款规定，餐饮服务单位未建立餐厨垃圾收集处理情况台账，记录日产餐厨垃圾数量、处理时间和收购（集）单位的名称、地址、联系方式等信息，并保存至少两年的，处五百元以上五千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_cd9587d1fa35_55 := inBand 100000 1000000
theorem rule_cd9587d1fa35_55 (fen : Nat) :
    check_cd9587d1fa35_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_cd9587d1fa35_55 99999, check_cd9587d1fa35_55 100000, check_cd9587d1fa35_55 1000000, check_cd9587d1fa35_55 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第五十六条　有下列行为之一的，责令其停止违法行为，限期恢复原状、退还或者采取其他补救措施；逾期不改正的，按照下列规定予以处罚：
（一）违反本条例第十九条第一款规定，破坏、擅自占用公共绿地，擅自砍伐、移植、修剪树木，损坏花草、绿化设施和其他损坏城市绿化设施行为的，处二百元以上二千元以下罚款；
（二）违反本条例第二十三条第三款规定，未经批准占用、挖掘城市道路的，处二千元以上二万元以下罚款；
（三）违反本条例第四十五条规定，施工单位在施工过程中废水、泥浆流出场外、浸漫路面和堵塞管道的，造成路面破损未按照规定及时修复的，工程竣工时未平整现场、恢复路面的，处五百元以上五千元以下罚款；
（四）违反本条例第五十一条第二款规定，未经批准拆除、封闭环境卫生设施或者改变其用途以及未按照批准的拆迁方案进行拆迁的，处该设施建设费用百分之三十以下的罚款，但最高罚款不得超过一万元；违反第三款规定，侵占、损坏环境卫生设施及其附属设施的，处一百元以上一千元以下的罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_cd9587d1fa35_56 := inBand 20000 200000
theorem rule_cd9587d1fa35_56 (fen : Nat) :
    check_cd9587d1fa35_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_cd9587d1fa35_56 19999, check_cd9587d1fa35_56 20000, check_cd9587d1fa35_56 200000, check_cd9587d1fa35_56 200001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第五十七条　违反本条例第二十一条第一款规定，未经批准设置大型户外广告设施的，责令限期拆除；逾期不拆除的，依法予以拆除，处一千元以上一万元以下罚款。
违反本条例第二十一条第二款规定，户外广告设施设置不符合城市容貌标准的，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_cd9587d1fa35_57 := inBand 100000 1000000
theorem rule_cd9587d1fa35_57 (fen : Nat) :
    check_cd9587d1fa35_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_cd9587d1fa35_57 99999, check_cd9587d1fa35_57 100000, check_cd9587d1fa35_57 1000000, check_cd9587d1fa35_57 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第五十八条　违反本条例第二十六条第一款、第二款规定，占用人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事设摊经营活动的，超出门（窗）经营、作业以及摆放广告牌、灯箱或者展示商品的，责令改正；拒不改正的，可以扣押经营的物品和与违法行为有关的工具，处二百元以上一千元以下罚款。
违反本条例第二十六条第四款规定，经批准临时占用城市道路、公共场地举办文化、公益及商业等活动，未按照要求设置临时环境卫生设施的，或者在活动结束后未及时清除临时设施和废弃物的，责令改正，处五百元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_cd9587d1fa35_58 := inBand 20000 100000
theorem rule_cd9587d1fa35_58 (fen : Nat) :
    check_cd9587d1fa35_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cd9587d1fa35_58 19999, check_cd9587d1fa35_58 20000, check_cd9587d1fa35_58 100000, check_cd9587d1fa35_58 100001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第五十九条　违反本条例第二十七条第一款规定，在城市广场、绿地等未划定停车位置的区域停放车辆的，机动车处二百元以下罚款，非机动车处二十元以下罚款。
违反本条例第二十七条第二款规定，擅自占用城市公共区域设置停车场或者擅自施划、撤销停车泊位的，处五百元以上二千元以下罚款；阻碍或者设置障碍影响停车泊位的，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_cd9587d1fa35_59 := inBand 50000 200000
theorem rule_cd9587d1fa35_59 (fen : Nat) :
    check_cd9587d1fa35_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cd9587d1fa35_59 49999, check_cd9587d1fa35_59 50000, check_cd9587d1fa35_59 200000, check_cd9587d1fa35_59 200001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第六十二条　违反本条例第四十八条第二款规定，清掏化粪池随意倾倒粪便，或者造成下水道、管道堵塞以及江河污染的，责令维修、清理,处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_cd9587d1fa35_62 := inBand 100000 1000000
theorem rule_cd9587d1fa35_62 (fen : Nat) :
    check_cd9587d1fa35_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_cd9587d1fa35_62 99999, check_cd9587d1fa35_62 100000, check_cd9587d1fa35_62 1000000, check_cd9587d1fa35_62 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第六十三条　违反本条例第四十九条第一款规定，公共厕所和其他环境卫生设施未经验收或者验收不合格，主体工程即投入使用的，由城市市容和环境卫生行政主管部门责令停止使用、限期申请验收；逾期不申请验收的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_cd9587d1fa35_63 := inBand 100000 500000
theorem rule_cd9587d1fa35_63 (fen : Nat) :
    check_cd9587d1fa35_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cd9587d1fa35_63 99999, check_cd9587d1fa35_63 100000, check_cd9587d1fa35_63 500000, check_cd9587d1fa35_63 500001) =
    (false, true, true, false) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文
第十七条　禁止下列损坏城市绿化和绿化设施的行为：
（一）在城市绿地内排放污水或者倾倒废弃物；
（二）在城市绿地内种菜、放养家禽、家畜、宠物；
（三）攀折树木、剥损树皮、破坏植物根系；
（四）在城市绿地内硬化地面、打砖、挖坑、采石、取土；
（五）围圈树木，封、砌树穴（池），向树穴（池）倾倒热水、油污等妨害树木正常生长的物质；
（六）损坏树木支架、绿化带栏杆和绿化给排水等设施；
（七）其他损坏城市绿化以及绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化和绿化设施的行为：」
-/
def check_0b0dd09056fd_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0b0dd09056fd_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0b0dd09056fd_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0b0dd09056fd_17, and_assoc]
example : (check_0b0dd09056fd_17 false false false false false false false, check_0b0dd09056fd_17 false false false false false false true, check_0b0dd09056fd_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文
第二十二条　因自然灾害、突发事件、抢险救灾需要砍伐树木的，有关单位和个人可以先行移植或者砍伐，但应当在排除险情后五个工作日内到城市绿化行政主管部门补办相关手续。
工作日数余量 · 「五个工作日内」
-/
def check_0b0dd09056fd_22 := remaining .workday 5
theorem rule_0b0dd09056fd_22 (used : Nat) :
    (∃ r : Int, check_0b0dd09056fd_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0b0dd09056fd_22 .workday 4, check_0b0dd09056fd_22 .workday 5, check_0b0dd09056fd_22 .workday 6, check_0b0dd09056fd_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文
第二十七条　违反本条例第十七条规定，损坏城市绿化和绿化设施的，由城市绿化行政主管部门责令停止违法行为，对违反第一项至第三项规定的行为可以并处二百元以上二千元以下罚款；对违反第四项至第七项规定的行为可以并处五百元以上五千元以下罚款；造成损失的，应当依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_0b0dd09056fd_27 := inBand 20000 200000
theorem rule_0b0dd09056fd_27 (fen : Nat) :
    check_0b0dd09056fd_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_0b0dd09056fd_27 19999, check_0b0dd09056fd_27 20000, check_0b0dd09056fd_27 200000, check_0b0dd09056fd_27 200001) =
    (false, true, true, false) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文
第三十三条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_0b0dd09056fd_33 := reached 20221101
theorem rule_0b0dd09056fd_33 (d : Nat) (h : check_0b0dd09056fd_33 d) (later : Nat) (le : d ≤ later) :
    check_0b0dd09056fd_33 later := reached_later h le
example : ¬ check_0b0dd09056fd_33 20221031 ∧ check_0b0dd09056fd_33 20221101 := by
  unfold check_0b0dd09056fd_33 reached
  decide

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文
第二十二条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_64aa5dbb1016_22 := reached 20240701
theorem rule_64aa5dbb1016_22 (d : Nat) (h : check_64aa5dbb1016_22 d) (later : Nat) (le : d ≤ later) :
    check_64aa5dbb1016_22 later := reached_later h le
example : ¬ check_64aa5dbb1016_22 20240630 ∧ check_64aa5dbb1016_22 20240701 := by
  unfold check_64aa5dbb1016_22 reached
  decide

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文
第十八条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_52205bd049f5_18 := reached 20201101
theorem rule_52205bd049f5_18 (d : Nat) (h : check_52205bd049f5_18 d) (later : Nat) (le : d ≤ later) :
    check_52205bd049f5_18 later := reached_later h le
example : ¬ check_52205bd049f5_18 20201031 ∧ check_52205bd049f5_18 20201101 := by
  unfold check_52205bd049f5_18 reached
  decide

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文
第二十六条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_3d3bfb6d609e_26 := reached 20230501
theorem rule_3d3bfb6d609e_26 (d : Nat) (h : check_3d3bfb6d609e_26 d) (later : Nat) (le : d ≤ later) :
    check_3d3bfb6d609e_26 later := reached_later h le
example : ¬ check_3d3bfb6d609e_26 20230430 ∧ check_3d3bfb6d609e_26 20230501 := by
  unfold check_3d3bfb6d609e_26 reached
  decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文
第三十八条　法规案先交有关的专门委员会审议的，专门委员会应当在交办之日起六十日内完成审议，并提出报告。
审议报告的内容应当包括制定该法规的必要性，法规草案的可行性，有关方面在主要问题上的不同意见，有无执法主体和职责权限划分等未能协调一致的问题，有无需要研究的重大问题，本委员会对法规案是否列入常务委员会会议议程的意见。
日数余量 · 「六十日内」
-/
def check_ff8c0b74d175_38 := remaining .day 60
theorem rule_ff8c0b74d175_38 (used : Nat) :
    (∃ r : Int, check_ff8c0b74d175_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_ff8c0b74d175_38 .day 59, check_ff8c0b74d175_38 .day 60, check_ff8c0b74d175_38 .day 61, check_ff8c0b74d175_38 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文
第五十六条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准法规的书面报告、法规文本及其说明、有关资料的准备和报送工作，由常务委员会法制工作机构负责。
日数余量 · 「自通过之日起三十日内」
-/
def check_ff8c0b74d175_56 := remaining .day 30
theorem rule_ff8c0b74d175_56 (used : Nat) :
    (∃ r : Int, check_ff8c0b74d175_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ff8c0b74d175_56 .day 29, check_ff8c0b74d175_56 .day 30, check_ff8c0b74d175_56 .day 31, check_ff8c0b74d175_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文
第六十六条　市人民政府制定的规章，应当自公布之日起三十日内，报送市人民代表大会常务委员会备案，同时报国务院、自治区人民代表大会常务委员会和自治区人民政府备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_ff8c0b74d175_66 := remaining .day 30
theorem rule_ff8c0b74d175_66 (used : Nat) :
    (∃ r : Int, check_ff8c0b74d175_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ff8c0b74d175_66 .day 29, check_ff8c0b74d175_66 .day 30, check_ff8c0b74d175_66 .day 31, check_ff8c0b74d175_66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文
第三十二条　绩效管理工作机构、绩效管理考评单位及其工作人员有下列情形之一的，按照管理权限，由有关单位依法给予处理：
（一）不作为、慢作为、乱作为，严重影响绩效管理工作部署落实的；
（二）在绩效管理中徇私舞弊或者滥用职权的；
（三）在处理绩效管理方面的申诉或者投诉中失职，造成严重后果和恶劣影响的；
（四）有其他失职、渎职行为的。
任一情形 · 「绩效管理工作机构、绩效管理考评单位及其工作人员有下列情形之一的，按照管理权限，由有关单位依法给予处理：」
-/
def check_9e157b928472_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9e157b928472_32 (x1 x2 x3 x4 : Bool) :
    check_9e157b928472_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9e157b928472_32, and_assoc]
example : (check_9e157b928472_32 false false false false, check_9e157b928472_32 false false false true, check_9e157b928472_32 true false false false) =
    (false, true, true) := by decide

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文
第三十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_9e157b928472_34 := reached 20240101
theorem rule_9e157b928472_34 (d : Nat) (h : check_9e157b928472_34 d) (later : Nat) (le : d ≤ later) :
    check_9e157b928472_34 later := reached_later h le
example : ¬ check_9e157b928472_34 20231231 ∧ check_9e157b928472_34 20240101 := by
  unfold check_9e157b928472_34 reached
  decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第十二条　在苏烟水库饮用水水源二级保护区内，禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目或者设施；
（三）堆放、倾倒或者填埋化工原料、危险化学品、矿物油类以及有毒有害矿产品；
（四）建设垃圾填埋场、垃圾堆肥场、垃圾焚烧炉等垃圾处理设施；
（五）围垦；
（六）使用含磷洗涤用品；
（七）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（八）从事住宿、餐饮和农家乐等经营活动；
（九）新建、改建、扩建坟墓；
（十）毁林开垦、全垦整地、炼山；
（十一）丢弃或者掩埋畜禽尸体以及含病原体的其他废物；
（十二）法律法规规定的其他可能污染饮用水水源的行为。
禁止行为 · 「在苏烟水库饮用水水源二级保护区内，禁止下列行为：」
-/
def check_f9cf6eaa915d_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_f9cf6eaa915d_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_f9cf6eaa915d_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_f9cf6eaa915d_12, and_assoc]
example : (check_f9cf6eaa915d_12 false false false false false false false false false false false false, check_f9cf6eaa915d_12 false false false false false false false false false false false true, check_f9cf6eaa915d_12 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第十三条　在苏烟水库饮用水水源一级保护区内，除第十二条规定的禁止行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和饮用水水源保护无关的建设项目或者设施；
（二）堆放或者填埋工业固体废物、生活垃圾、医疗废物和其他废物；
（三）使用化肥或者其他可能污染饮用水水源的化学物品；
（四）停泊油船和危险化学品船舶；
（五）放生放养与饮用水水源保护无关的鱼、龟等动物；
（六）旅游、游泳、垂钓等活动；
（七）法律法规规定的其他可能污染饮用水水源的行为。
禁止行为 · 「在苏烟水库饮用水水源一级保护区内，除第十二条规定的禁止行为外，还禁止下列行为：」
-/
def check_f9cf6eaa915d_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f9cf6eaa915d_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f9cf6eaa915d_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f9cf6eaa915d_13, and_assoc]
example : (check_f9cf6eaa915d_13 false false false false false false false, check_f9cf6eaa915d_13 false false false false false false true, check_f9cf6eaa915d_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第二十二条　违反本条例第十一条第二款规定，损毁、涂改或者擅自移动苏烟水库饮用水水源保护区地理界标、宣传牌、警示标志或者防护设施的，由生态环境主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法赔偿损失，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f9cf6eaa915d_22 := inBand 100000 1000000
theorem rule_f9cf6eaa915d_22 (fen : Nat) :
    check_f9cf6eaa915d_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f9cf6eaa915d_22 99999, check_f9cf6eaa915d_22 100000, check_f9cf6eaa915d_22 1000000, check_f9cf6eaa915d_22 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第二十三条　有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在苏烟水库饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目或者设施的；
（二）在苏烟水库饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目或者设施的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_f9cf6eaa915d_23 := inBand 10000000 50000000
theorem rule_f9cf6eaa915d_23 (fen : Nat) :
    check_f9cf6eaa915d_23 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_f9cf6eaa915d_23 9999999, check_f9cf6eaa915d_23 10000000, check_f9cf6eaa915d_23 50000000, check_f9cf6eaa915d_23 50000001) =
    (false, true, true, false) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第二十四条　违反本条例规定，在苏烟水库饮用水水源保护区内围垦的，由水行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f9cf6eaa915d_24 := inBand 1000000 5000000
theorem rule_f9cf6eaa915d_24 (fen : Nat) :
    check_f9cf6eaa915d_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f9cf6eaa915d_24 999999, check_f9cf6eaa915d_24 1000000, check_f9cf6eaa915d_24 5000000, check_f9cf6eaa915d_24 5000001) =
    (false, true, true, false) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第二十七条　违反本条例第十三条第（三）项规定，在苏烟水库饮用水水源一级保护区内使用化肥或者其他可能污染水源的化学物品的，由农业农村、林业主管部门按照管理权限责令改正，有违法所得的没收违法所得，对个人处三千元以上五万元以下罚款，对单位处十万元以上二十万元以下罚款。
罚款区间 · 「三千元以上五万元以下罚款」
-/
def check_f9cf6eaa915d_27 := inBand 300000 5000000
theorem rule_f9cf6eaa915d_27 (fen : Nat) :
    check_f9cf6eaa915d_27 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_f9cf6eaa915d_27 299999, check_f9cf6eaa915d_27 300000, check_f9cf6eaa915d_27 5000000, check_f9cf6eaa915d_27 5000001) =
    (false, true, true, false) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第二十八条　违反本条例第十三条第（六）项规定，在苏烟水库饮用水水源一级保护区内组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；个人从事旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f9cf6eaa915d_28 := inBand 2000000 10000000
theorem rule_f9cf6eaa915d_28 (fen : Nat) :
    check_f9cf6eaa915d_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f9cf6eaa915d_28 1999999, check_f9cf6eaa915d_28 2000000, check_f9cf6eaa915d_28 10000000, check_f9cf6eaa915d_28 10000001) =
    (false, true, true, false) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第三十一条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_f9cf6eaa915d_31 := reached 20210601
theorem rule_f9cf6eaa915d_31 (d : Nat) (h : check_f9cf6eaa915d_31 d) (later : Nat) (le : d ≤ later) :
    check_f9cf6eaa915d_31 later := reached_later h le
example : ¬ check_f9cf6eaa915d_31 20210531 ∧ check_f9cf6eaa915d_31 20210601 := by
  unfold check_f9cf6eaa915d_31 reached
  decide

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文
第十六条　违反本条例第八条第一款、第九条、第十一条的规定，在禁止或者限制燃放烟花爆竹的区域、地点、时段燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款。
违反本条例第十二条规定，在禁止燃放烟花爆竹的区域或者地点销售烟花爆竹的，由应急管理部门责令停止销售活动，处二万元以上十万元以下罚款，并没收销售物品及违法所得。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_5d82162787d4_16 := inBand 10000 50000
theorem rule_5d82162787d4_16 (fen : Nat) :
    check_5d82162787d4_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5d82162787d4_16 9999, check_5d82162787d4_16 10000, check_5d82162787d4_16 50000, check_5d82162787d4_16 50001) =
    (false, true, true, false) := by decide

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文
第二十条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_5d82162787d4_20 := reached 20200101
theorem rule_5d82162787d4_20 (d : Nat) (h : check_5d82162787d4_20 d) (later : Nat) (le : d ≤ later) :
    check_5d82162787d4_20 later := reached_later h le
example : ¬ check_5d82162787d4_20 20191231 ∧ check_5d82162787d4_20 20200101 := by
  unfold check_5d82162787d4_20 reached
  decide

end LocalLaw.Supplement
