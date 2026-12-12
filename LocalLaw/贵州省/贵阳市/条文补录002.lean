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

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第四十五条　违反本条例第十条、第二十九条、第三十一条第二款规定之一的，由综合行政执法部门责令限期改正；逾期未改正的，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_2daf069caf0e_45 := inBand 1000000 3000000
theorem rule_2daf069caf0e_45 (fen : Nat) :
    check_2daf069caf0e_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2daf069caf0e_45 999999, check_2daf069caf0e_45 1000000, check_2daf069caf0e_45 3000000, check_2daf069caf0e_45 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第四十六条　燃气主管部门和其他有关主管部门的工作人
员，有下列行为之一的，依法给予处分：
（一）不按照规定的条件、程序和期限实施行政许可、行政审批的；
（二）不履行监督检查职责的；
（三）不及时查处违法行为或者包庇、纵容的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「燃气主管部门和其他有关主管部门的工作人员，有下列行为之一的，依法给予处分：」
-/
def check_2daf069caf0e_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2daf069caf0e_46 (x1 x2 x3 x4 : Bool) :
    check_2daf069caf0e_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2daf069caf0e_46, and_assoc]
example : (check_2daf069caf0e_46 false false false false, check_2daf069caf0e_46 false false false true, check_2daf069caf0e_46 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文
第十七条　环城林带内禁止下列行为：
（一）违法进行建设活动；
（二）擅自修枝、摘种、割脂、开矿、采石、挖砂、取土；
（三）捕鸟、狩猎、砍柴、挖树、刨根；
（四）铲土烧灰积肥、焚纸、烧香、倾倒垃圾废料；
（五）葬坟、设公墓、立墓碑、扩建原有坟墓和公墓；
（六）擅自移动或者损坏界碑、警示牌、封山育林标志及防火通道等管护设施；
（七）乱挖滥采野生植物；
（八）毁林、开荒；
（九）盗伐、滥伐林木；
（十）其他损害林木、林地的行为。
禁止行为 · 「环城林带内禁止下列行为：」
-/
def check_3fda07564dcd_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_3fda07564dcd_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_3fda07564dcd_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_3fda07564dcd_17, and_assoc]
example : (check_3fda07564dcd_17 false false false false false false false false false false, check_3fda07564dcd_17 false false false false false false false false false true, check_3fda07564dcd_17 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第二十五条　执行地的县级禁毒委员会自收到强制隔离戒毒场所传送的拟被责令社区康复人员名单后，应当在7日内核实完毕，反馈强制隔离戒毒场所，并且通知执行地乡（镇）人民政府、街道办事处、公安派出所作好接收准备。
日数余量 · 「7日内」
-/
def check_454554ce01c4_25 := remaining .day 7
theorem rule_454554ce01c4_25 (used : Nat) :
    (∃ r : Int, check_454554ce01c4_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_454554ce01c4_25 .day 6, check_454554ce01c4_25 .day 7, check_454554ce01c4_25 .day 8, check_454554ce01c4_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第二十九条　社区戒毒康复人员户籍所在地或者现居住地发生变化后，乡（镇）人民政府、街道办事处应当及时核实，需要变更社区戒毒康复执行地的，应当在核实后的15日内办理执行地变更手续，将社区戒毒康复人员及其有关材料移送变更后执行地乡（镇）人民政府、街道办事处，并且将变更、移送情况报作出责令社区戒毒康复决定的公安机关和所在地县级禁毒委员会。
变更后的执行地乡（镇）人民政府、街道办事处接收社区戒毒康复人员后，应当按照规定与其重新签订社区戒毒康复协议，继续执行社区戒毒康复。接收前的社区戒毒康复工作由原执行地乡（镇）人民政府、街道办事处负责。
日数余量 · 「15日内」
-/
def check_454554ce01c4_29 := remaining .day 15
theorem rule_454554ce01c4_29 (used : Nat) :
    (∃ r : Int, check_454554ce01c4_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_454554ce01c4_29 .day 14, check_454554ce01c4_29 .day 15, check_454554ce01c4_29 .day 16, check_454554ce01c4_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文
第六条　禁止下列行为：
（一）采用技术手段进行非医学需要的胎儿性别鉴定；
（二）选择性别的人工终止妊娠；
（三）药品生产、批发企业将终止妊娠的药品销售给未经批准施行终止妊娠手术的单位和个人；
（四）药品零售企业销售终止妊娠的药品。
禁止行为 · 「禁止下列行为：」
-/
def check_4eca6855f486_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4eca6855f486_6 (x1 x2 x3 x4 : Bool) :
    check_4eca6855f486_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4eca6855f486_6, and_assoc]
example : (check_4eca6855f486_6 false false false false, check_4eca6855f486_6 false false false true, check_4eca6855f486_6 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文
第十三条　有本规定第六条行为的，按照下列规定予以处罚：
（一）有第一项、第二项行为之一的，由县级以上人民政府卫生和计划生育行政主管部门处以警告，没收违法所得；违法所得1万元以上的，处以违法所得2倍以上6倍以下罚款；没有违法所得或者违法所得不足1万元的，处以1万元以上3万元以下罚款；情节严重的，吊销执业证书；
（二）有第三项、第四项行为之一的，由县级以上人民政府食品药品监督行政管理部门责令改正，处以警告，没收违法所得，并处违法销售的药品价值2倍以上5倍以下的罚款；情节严重的，吊销许可证。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_4eca6855f486_13 := inBand 1000000 3000000
theorem rule_4eca6855f486_13 (fen : Nat) :
    check_4eca6855f486_13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4eca6855f486_13 999999, check_4eca6855f486_13 1000000, check_4eca6855f486_13 3000000, check_4eca6855f486_13 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文
第四十六条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_8cbb6ac70293_46 := reached 20250901
theorem rule_8cbb6ac70293_46 (d : Nat) (h : check_8cbb6ac70293_46 d) (later : Nat) (le : d ≤ later) :
    check_8cbb6ac70293_46 later := reached_later h le
example : ¬ check_8cbb6ac70293_46 20250831 ∧ check_8cbb6ac70293_46 20250901 := by
  unfold check_8cbb6ac70293_46 reached
  decide

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文
第三十二条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_3df7a14eb5b1_32 := reached 20250801
theorem rule_3df7a14eb5b1_32 (d : Nat) (h : check_3df7a14eb5b1_32 d) (later : Nat) (le : d ≤ later) :
    check_3df7a14eb5b1_32 later := reached_later h le
example : ¬ check_3df7a14eb5b1_32 20250731 ∧ check_3df7a14eb5b1_32 20250801 := by
  unfold check_3df7a14eb5b1_32 reached
  decide

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文
第九条　统计调查对象有下列行为之一的，属于拒报：
（一）拒绝提供统计资料；
（二）经催报仍不在规定期限内报送统计资料；
（三）拒绝答复或者不如实答复统计检查查询书；
（四）拒绝、阻碍统计调查、统计检查。
任一情形 · 「统计调查对象有下列行为之一的，属于拒报：」
-/
def check_92c84456dc13_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_92c84456dc13_9 (x1 x2 x3 x4 : Bool) :
    check_92c84456dc13_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_92c84456dc13_9, and_assoc]
example : (check_92c84456dc13_9 false false false false, check_92c84456dc13_9 false false false true, check_92c84456dc13_9 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文
第十条　企业事业单位和其他组织有下列行为之一的，属于情节严重的统计违法行为：
（一）提供不真实、篡改统计资料数额较大或者差错比例较高；
（二）两年内再次发生提供不真实、转移、隐匿、篡改或者拒报统计资料；
（三）提供不真实、转移、隐匿、篡改、毁弃或者拒报统计资料，造成严重后果或者恶劣影响；
（四）使用暴力或者威胁的方法拒绝、阻碍统计调查、统计检查。
任一情形 · 「企业事业单位和其他组织有下列行为之一的，属于情节严重的统计违法行为：」
-/
def check_92c84456dc13_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_92c84456dc13_10 (x1 x2 x3 x4 : Bool) :
    check_92c84456dc13_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_92c84456dc13_10, and_assoc]
example : (check_92c84456dc13_10 false false false false, check_92c84456dc13_10 false false false true, check_92c84456dc13_10 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文
第十二条　统计行政执法人员不得有下列行为：
（一）不按法定权限、程序和要求执行公务；
（二）违反保密规定，泄露举报人或者案情；
（三）包庇、纵容统计违法行为；
（四）其他滥用职权、徇私舞弊的行为。
禁止行为 · 「统计行政执法人员不得有下列行为：」
-/
def check_92c84456dc13_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_92c84456dc13_12 (x1 x2 x3 x4 : Bool) :
    check_92c84456dc13_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_92c84456dc13_12, and_assoc]
example : (check_92c84456dc13_12 false false false false, check_92c84456dc13_12 false false false true, check_92c84456dc13_12 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文
第二十四条　除有关法律、法规规定的禁止性行为外，林地、绿地内还禁止下列行为：
（一）铲土烧灰积肥；
（二）焚纸烧香；
（三）倾倒生活垃圾；
（四）堆放物料；
（五）就树盖房、搭棚、做架。
禁止行为 · 「除有关法律、法规规定的禁止性行为外，林地、绿地内还禁止下列行为：」
-/
def check_43158a6b936e_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_43158a6b936e_24 (x1 x2 x3 x4 x5 : Bool) :
    check_43158a6b936e_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_43158a6b936e_24, and_assoc]
example : (check_43158a6b936e_24 false false false false false, check_43158a6b936e_24 false false false false true, check_43158a6b936e_24 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文
第三十三条　违反本条例第二十四条规定的，由综合行政执法部门按照以下规定处罚：
（一）有第一项、第二项和第四项行为之一的，责令改正，处以50元以上200元以下罚款；
（二）有第五项行为的，责令停止违法行为、限期清理或者拆除，处以500元以上5000元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_43158a6b936e_33 := inBand 5000 20000
theorem rule_43158a6b936e_33 (fen : Nat) :
    check_43158a6b936e_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_43158a6b936e_33 4999, check_43158a6b936e_33 5000, check_43158a6b936e_33 20000, check_43158a6b936e_33 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文
第三十四条　违反本条例第二十五条第一款规定的，由综合行政执法部门责令限期退还、恢复原状，可以并处每日每平方米30元以上100元以下的罚款，造成损失的，应当负赔偿责任。
罚款区间 · 「30元以上100元以下的罚款」
-/
def check_43158a6b936e_34 := inBand 3000 10000
theorem rule_43158a6b936e_34 (fen : Nat) :
    check_43158a6b936e_34 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 7000 :=
  offset_iff 3000 10000 fen (by decide)
example : (check_43158a6b936e_34 2999, check_43158a6b936e_34 3000, check_43158a6b936e_34 10000, check_43158a6b936e_34 10001) =
    (false, true, true, false) := by decide

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文
第五十一条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_84d00649208b_51 := reached 20220901
theorem rule_84d00649208b_51 (d : Nat) (h : check_84d00649208b_51 d) (later : Nat) (le : d ≤ later) :
    check_84d00649208b_51 later := reached_later h le
example : ¬ check_84d00649208b_51 20220831 ∧ check_84d00649208b_51 20220901 := by
  unfold check_84d00649208b_51 reached
  decide

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文
第二十条　违反本规定第八条第三项规定、第九条第一款规定有下列情形之一的，由综合行政执法部门或者乡镇人民政府责令改正，没收违法所得；拒不改正的，按照下列规定处以罚款：
（一）供水或者供电经营服务企业为违法建设提供相应服务的，处以1万元以上5万元以下罚款；
（二）任何单位或者个人承建违法建设项目的，对单位处以5万元以上30万元以下罚款；对个人处以5000元以上3万元以下罚款；
（三）单位或者个人为违法建设提供水、电接驳的，对单位处以1万元以上3万元以下罚款；对个人处以500元以上1000元以下罚款；
（四）单位或者个人利用违法建（构）筑物开展租赁活动的，按照每平方米处以20元以上100元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_00a22f5ba829_20 := inBand 1000000 5000000
theorem rule_00a22f5ba829_20 (fen : Nat) :
    check_00a22f5ba829_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_00a22f5ba829_20 999999, check_00a22f5ba829_20 1000000, check_00a22f5ba829_20 5000000, check_00a22f5ba829_20 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文
第二十一条　综合行政执法部门、乡镇人民政府和其他有关部门的工作人员在违法建设制止、查处等相关管理活动中有下列情形之一，尚不构成犯罪的，由其所在单位、上级主管部门或者监察机关依法给予处分：
（一）未履行日常巡查职责，或者发现违法建设不报告、不制止的；
（二）对查实的违法建设不依法处理的；
（三）未按照规定履行协助、配合职责，对属于本部门的职责推诿、拖延或者拒绝履行的；
（四）其他玩忽职守、滥用职权、徇私舞弊的情形。
任一情形 · 「综合行政执法部门、乡镇人民政府和其他有关部门的工作人员在违法建设制止、查处等相关管理活动中有下列情形之一，尚不构成犯罪的，由其所在单位、上级主管部门或者监察机关依法给予处分：」
-/
def check_00a22f5ba829_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_00a22f5ba829_21 (x1 x2 x3 x4 : Bool) :
    check_00a22f5ba829_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_00a22f5ba829_21, and_assoc]
example : (check_00a22f5ba829_21 false false false false, check_00a22f5ba829_21 false false false true, check_00a22f5ba829_21 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文
第二十三条　本规定自2023年7月15日起施行。
施行日 · 「本规定自2023年7月15日起施行。」
-/
def check_00a22f5ba829_23 := reached 20230715
theorem rule_00a22f5ba829_23 (d : Nat) (h : check_00a22f5ba829_23 d) (later : Nat) (le : d ≤ later) :
    check_00a22f5ba829_23 later := reached_later h le
example : ¬ check_00a22f5ba829_23 20230714 ∧ check_00a22f5ba829_23 20230715 := by
  unfold check_00a22f5ba829_23 reached
  decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第二十四条　有下列情形之一的车辆，不得上道路行驶：
（一）安装、使用不合格的排气管和照明装置的；
（二）安装、使用高音喇叭、大功率音箱、遮阳伞等妨碍交通安全装置的；
（三）在车身上粘贴、喷涂遮挡驾驶视线的文字、图案的；
（四）使用反光漆面改变已登记的车身颜色的；
（五）改装、改动电动自行车的电动机和限速、脚踏骑行装置，以及加装其他动力装置的；
（六）非机动车号牌未按照本条例第二十三条第一款规定补换，并被公安交通主管部门发现提示补换之日起20日内仍未补换的；
（七）伪造、变造和使用伪造、变造的非机动车行驶证、车架编码、号牌，以及使用其他非机动车行驶证、号牌的；
（八）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的车辆，不得上道路行驶：」
-/
def check_ff29260a9f8b_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ff29260a9f8b_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ff29260a9f8b_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ff29260a9f8b_24, and_assoc]
example : (check_ff29260a9f8b_24 false false false false false false false false, check_ff29260a9f8b_24 false false false false false false false true, check_ff29260a9f8b_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第五十一条　公安交通主管部门对道路交通技术监控设备记录的违法行为确认后，应当及时录入道路交通违法信息管理系统，向社会提供查询服务，并在录入信息之日起5日内通过移动互联网应用程序、手机短信或者邮寄等方式将违法时间、地点、事实和接受处理时限告知违法行为人、车辆所有人或者管理人。
公安交通主管部门开展车辆登记、驾驶证管理、路面执法和其他服务管理工作，能通过电子数据核验相关证件、标志、凭证的，涉及的单位或者个人可以免于提交。免于提交的清单应当向社会公布。
任何单位和个人不得伪造、变造或者使用伪造、变造的电子证件、标志和凭证。
日数余量 · 「5日内」
-/
def check_ff29260a9f8b_51 := remaining .day 5
theorem rule_ff29260a9f8b_51 (used : Nat) :
    (∃ r : Int, check_ff29260a9f8b_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ff29260a9f8b_51 .day 4, check_ff29260a9f8b_51 .day 5, check_ff29260a9f8b_51 .day 6, check_ff29260a9f8b_51 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第五十五条　违反本条例规定，有下列行为之一的，由交通主管部门责令改正，处以5000元以上1万元以下罚款；情节严重的，处以1万元以上3万元以下罚款：
（一）未将本企业基础信息、车辆或者营运相关信息录入相应信息系统，或者未接入监管平台的；
（二）未按规定投放互联网租赁自行车，未履行管理责任，或者未及时清理违规停放、存在安全隐患或者不能提供服务的自行车的。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_ff29260a9f8b_55 := inBand 500000 1000000
theorem rule_ff29260a9f8b_55 (fen : Nat) :
    check_ff29260a9f8b_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ff29260a9f8b_55 499999, check_ff29260a9f8b_55 500000, check_ff29260a9f8b_55 1000000, check_ff29260a9f8b_55 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第五十七条　违反本条例规定，有下列行为之一的，由公安交通主管部门责令改正，处以50元罚款：
（一）非机动车未按照规定登记领取牌证或者未安装号牌上道路行驶的；
（二）非机动车安装或者使用不合格的排气管或者照明等装置的；
（三）非机动车安装或者使用高音喇叭、大功率音箱或者遮阳伞等妨碍交通安全装置的；
（四）在车身上粘贴或者喷涂遮挡驾驶视线的文字或者图案的；
（五）非机动车未按照规定补换号牌上道路行驶的；
（六）伪造、变造或者使用伪造、变造的非机动车车架编码或者号牌，或者使用其他非机动车的行驶证或者号牌的；
（七）穿拖鞋、穿跟高四厘米以上的高跟鞋、赤脚、吸烟、使用头戴式耳机或者以手持方式使用电子设备等妨碍安全驾驶的；
（八）在车身上放置或者粘贴凸出车身外廓影响道路交通安全的物品的；
（九）叉车、场地观光旅游车、全地形车、沙滩车或者搬运车在道路上行驶的。
违反本条例规定，利用摩托车、残疾人机动轮椅车从事营运活动的，由交通主管部门责令停止违法行为，没收违法所得，处以5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_ff29260a9f8b_57 := inBand 500000 1000000
theorem rule_ff29260a9f8b_57 (fen : Nat) :
    check_ff29260a9f8b_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ff29260a9f8b_57 499999, check_ff29260a9f8b_57 500000, check_ff29260a9f8b_57 1000000, check_ff29260a9f8b_57 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第五十九条　违反本条例规定，有下列行为之一的，由公安交通主管部门责令改正，拒不改正或者再次违反规定的，对单位处以500元以上2000元以下罚款，对个人处以200元以上500元以下罚款：
（一）设置与交通信号灯、交通标志或者交通标线等相混淆的招牌、符号、图案或者其他影响指引交通行为的设施的；
（二）涂改道路交通安全设施的；
（三）设置干扰驾驶人视觉的灯源或者其他容易产生眩光或者反光效果的设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安交通主管部门责令改正，拒不改正或者再次违反规定的，对单位处以500元以上2000元以下罚款，对个人处以200元以上500元以下罚款：」
-/
def check_ff29260a9f8b_59 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ff29260a9f8b_59 (x1 x2 x3 : Bool) :
    check_ff29260a9f8b_59 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ff29260a9f8b_59, and_assoc]
example : (check_ff29260a9f8b_59 false false false, check_ff29260a9f8b_59 false false true, check_ff29260a9f8b_59 true false false) =
    (false, true, true) := by decide

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文
第十七条　阿哈水库生态保护区内禁止下列行为：
（一）围库造地、围垦河道等侵占水体或者缩小水面的行为；
（二）排放、倾倒、堆放、填埋工业废渣、城镇垃圾或者其他废弃物；
（三）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器；
（四）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行水污染防治设施等逃避监管的方式排放污染物；
（五）使用国家明令禁止的农药，丢弃农药、农药包装物，在河道内清洗施药器械；
（六）建设畜禽养殖场、养殖小区；
（七）法律、法规规定的其他禁止行为。
禁止行为 · 「阿哈水库生态保护区内禁止下列行为：」
-/
def check_97601d8be6a2_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_97601d8be6a2_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_97601d8be6a2_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_97601d8be6a2_17, and_assoc]
example : (check_97601d8be6a2_17 false false false false false false false, check_97601d8be6a2_17 false false false false false false true, check_97601d8be6a2_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文
第十八条　阿哈水库库区内除执行本条例第十七条规定外，还禁止下列行为：
（一）直接排放污水；
（二）放养、散养畜禽；
（三）从事围库、拦库和网箱水产养殖活动；
（四）向水体倾倒船舶垃圾或者排放船舶的残油、废油；
（五）使用乡镇自用船舶或者无船名船号、无船舶证书的船舶为垂钓、捕捞、旅游观光活动提供乘坐、载运服务。
禁止行为 · 「阿哈水库库区内除执行本条例第十七条规定外，还禁止下列行为：」
-/
def check_97601d8be6a2_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_97601d8be6a2_18 (x1 x2 x3 x4 x5 : Bool) :
    check_97601d8be6a2_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_97601d8be6a2_18, and_assoc]
example : (check_97601d8be6a2_18 false false false false false, check_97601d8be6a2_18 false false false false true, check_97601d8be6a2_18 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文
第二十七条　排污单位以拖延、围堵、滞留执法人员等方式拒绝、阻挠监督检查或者在接受监督检查时弄虚作假，或者拒不提供必要资料的，由管理机构或者生态环境主管部门按照职责分工责令改正，处以五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，处以五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_97601d8be6a2_27 := inBand 5000000 20000000
theorem rule_97601d8be6a2_27 (fen : Nat) :
    check_97601d8be6a2_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_97601d8be6a2_27 4999999, check_97601d8be6a2_27 5000000, check_97601d8be6a2_27 20000000, check_97601d8be6a2_27 20000001) =
    (false, true, true, false) := by decide

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文
第二十八条　有本条例第十七条行为之一的，按照下列规定处理：
（一）有第一项行为的，由管理机构或者水务主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处以五千元以上五万元以下罚款；既不恢复原状也不采取其他补救措施的，由水务主管部门代为恢复原状或者采取其他补救措施，所需费用由违法者承担；
（二）有第二项、第三项行为之一的，由管理机构、生态环境或者综合行政执法主管部门责令停止违法行为，依据有关法律、法规予以处罚；
（三）有第五项行为的，由管理机构或者县级人民政府农业农村主管部门责令改正，农药使用者为单位的，处以五万元以上十万元以下罚款，农药使用者为个人的，处以一万元以下罚款；
（四）有第六项行为的，由管理机构或者生态环境主管部门责令停止违法行为；拒不停止违法行为的，处以三万元以上十万元以下罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_97601d8be6a2_28 := inBand 500000 5000000
theorem rule_97601d8be6a2_28 (fen : Nat) :
    check_97601d8be6a2_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_97601d8be6a2_28 499999, check_97601d8be6a2_28 500000, check_97601d8be6a2_28 5000000, check_97601d8be6a2_28 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文
第二十九条　有本条例第十八条行为之一的，按照下列规定处理：
（一）有第二项、第三项行为之一的，由管理机构责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款；
（二）有第四项行为的，由管理机构责令停止违法行为，处以一万元以上十万元以下罚款；造成水污染的，责令限期采取治理措施消除污染，处以二万元以上二十万元以下罚款；
（三）有第五项行为的，由乡镇人民政府、街道办事处责令改正；拒不改正的，由乡镇人民政府、街道办事处提请交通运输主管部门给予警告，并处以五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_97601d8be6a2_29 := inBand 1000000 5000000
theorem rule_97601d8be6a2_29 (fen : Nat) :
    check_97601d8be6a2_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_97601d8be6a2_29 999999, check_97601d8be6a2_29 1000000, check_97601d8be6a2_29 5000000, check_97601d8be6a2_29 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文
第三十六条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_97601d8be6a2_36 := reached 20260815
theorem rule_97601d8be6a2_36 (d : Nat) (h : check_97601d8be6a2_36 d) (later : Nat) (le : d ≤ later) :
    check_97601d8be6a2_36 later := reached_later h le
example : ¬ check_97601d8be6a2_36 20260814 ∧ check_97601d8be6a2_36 20260815 := by
  unfold check_97601d8be6a2_36 reached
  decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第十一条　花溪区人民政府应当按照规定组织编制保护规划，与城市交通、市政、绿化、消防等专项规划相协调，并按照程序报请批准。
保护规划批准之日起30日内，花溪区人民政府应当向社会公布核心保护范围、建设控制地带和环境协调区，并在核心保护范围主要出入口设置标志牌。
日数余量 · 「30日内」
-/
def check_d95d3177fdf7_11 := remaining .day 30
theorem rule_d95d3177fdf7_11 (used : Nat) :
    (∃ r : Int, check_d95d3177fdf7_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d95d3177fdf7_11 .day 29, check_d95d3177fdf7_11 .day 30, check_d95d3177fdf7_11 .day 31, check_d95d3177fdf7_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第十四条　古镇管理机构应当在青岩古镇保护名录公布后3个月内，设置保护对象标志牌，并根据需要翻译成相应外文。
保护对象调整的，古镇管理机构应当在30日内完成标志牌的更新。
任何单位和个人不得擅自设置、制作、移动、涂改和摘除标志牌。
日数余量 · 「30日内」
-/
def check_d95d3177fdf7_14 := remaining .day 30
theorem rule_d95d3177fdf7_14 (used : Nat) :
    (∃ r : Int, check_d95d3177fdf7_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d95d3177fdf7_14 .day 29, check_d95d3177fdf7_14 .day 30, check_d95d3177fdf7_14 .day 31, check_d95d3177fdf7_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第十六条　青岩古镇保护范围内历史建筑、传统风貌建筑的保护和修缮，应当由保护责任人负责。
保护责任人按照下列规定明确：
（一）个人所有的，所有权人为保护责任人；
（二）集体所有的，集体经济组织或者村民委员会为保护责任人；
（三）国家所有的，管理单位为保护责任人；
（四）所有权不明，有实际使用人的，使用人为保护责任人；无实际使用人的，古镇管理机构为保护责任人。
对前款明确的保护责任人有异议的，可以向古镇管理机构提出复核申请。古镇管理机构应当自受理申请之日起5日内决定是否调整，并书面予以回复。
古镇管理机构可以对保护责任人的修缮给予经费补助。经费补助办法由花溪区人民政府制定。
日数余量 · 「自受理申请之日起5日内」
-/
def check_d95d3177fdf7_16 := remaining .day 5
theorem rule_d95d3177fdf7_16 (used : Nat) :
    (∃ r : Int, check_d95d3177fdf7_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d95d3177fdf7_16 .day 4, check_d95d3177fdf7_16 .day 5, check_d95d3177fdf7_16 .day 6, check_d95d3177fdf7_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第十七条　古镇管理机构应当对历史建筑、传统风貌建筑进行巡查，发现需要修缮的，应当在5日内通知保护责任人修缮。
历史建筑、传统风貌建筑存在损毁危险的，保护责任人有维护修缮能力的应当及时维护和修缮；保护责任人无维护修缮能力的，古镇管理机构和青岩镇人民政府应当采取措施进行保护。
日数余量 · 「5日内」
-/
def check_d95d3177fdf7_17 := remaining .day 5
theorem rule_d95d3177fdf7_17 (used : Nat) :
    (∃ r : Int, check_d95d3177fdf7_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d95d3177fdf7_17 .day 4, check_d95d3177fdf7_17 .day 5, check_d95d3177fdf7_17 .day 6, check_d95d3177fdf7_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第二十四条　环境协调区和建设控制地带除执行有关法律、法规规定外，禁止下列行为：
（一）在建筑物、构筑物、公共设施、树木等上面刻划、涂污、喷绘或者张贴广告；
（二）擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾和生活垃圾。
禁止行为 · 「环境协调区和建设控制地带除执行有关法律、法规规定外，禁止下列行为：」
-/
def check_d95d3177fdf7_24 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d95d3177fdf7_24 (x1 x2 : Bool) :
    check_d95d3177fdf7_24 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d95d3177fdf7_24]
example : (check_d95d3177fdf7_24 false false, check_d95d3177fdf7_24 false true, check_d95d3177fdf7_24 true false) =
    (false, true, true) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第二十五条　核心保护范围内除执行本条例第二十四条规定外，禁止下列行为：
（一）占用道路和公共场地摆摊设点从事经营活动；
（二）燃放烟花爆竹、孔明灯；
（三）放养犬类和其他畜禽；
（四）临街摆设酒席、晾晒衣物、乱堆乱放物品；
（五）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
禁止行为 · 「核心保护范围内除执行本条例第二十四条规定外，禁止下列行为：」
-/
def check_d95d3177fdf7_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d95d3177fdf7_25 (x1 x2 x3 x4 x5 : Bool) :
    check_d95d3177fdf7_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d95d3177fdf7_25, and_assoc]
example : (check_d95d3177fdf7_25 false false false false false, check_d95d3177fdf7_25 false false false false true, check_d95d3177fdf7_25 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第三十五条　违反本条例第十四条第三款规定，擅自设置、制作、移动、涂改或者摘除标志牌的，由古镇管理机构责令限期改正；逾期不改正的，对单位处以1万元以上5万元以下罚款，对个人处以1000元以上1万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_d95d3177fdf7_35 := inBand 1000000 5000000
theorem rule_d95d3177fdf7_35 (fen : Nat) :
    check_d95d3177fdf7_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d95d3177fdf7_35 999999, check_d95d3177fdf7_35 1000000, check_d95d3177fdf7_35 5000000, check_d95d3177fdf7_35 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第三十六条　违反本条例第十八条第二款规定，保护责任人未按照保护规划和导则的要求进行维护修缮，并未在施工现场公示维护修缮信息的，由古镇管理机构责令限期改正；逾期不改正的，对单位处以5000元以上5万元以下罚款，对个人处以1000元以上1万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_d95d3177fdf7_36 := inBand 500000 5000000
theorem rule_d95d3177fdf7_36 (fen : Nat) :
    check_d95d3177fdf7_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d95d3177fdf7_36 499999, check_d95d3177fdf7_36 500000, check_d95d3177fdf7_36 5000000, check_d95d3177fdf7_36 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第三十七条　违反本条例第二十二条、第二十三条规定，建设相关设施对保护对象可能造成影响未采取保护措施，或者举办相关活动，未在现场设置临时保护设施损害保护对象的，由古镇管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者未采取其他补救措施的，古镇管理机构可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处以5万元以上10万元以下的罚款，对个人并处以1万元以上5万以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_d95d3177fdf7_37 := inBand 5000000 10000000
theorem rule_d95d3177fdf7_37 (fen : Nat) :
    check_d95d3177fdf7_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d95d3177fdf7_37 4999999, check_d95d3177fdf7_37 5000000, check_d95d3177fdf7_37 10000000, check_d95d3177fdf7_37 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第三十八条　违反本条例第二十四条第一项、第二项规定，由古镇管理机构责令限期改正；逾期不改正的，按照下列规定处罚：
（一）在建筑物、构筑物、公共设施、树木等上面刻划或者涂污的，处以50元罚款；喷绘或者张贴广告的，处以100元以上1000元以下罚款；
（二）擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾和生活垃圾，按照有关法律法规的规定处罚。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_d95d3177fdf7_38 := inBand 10000 100000
theorem rule_d95d3177fdf7_38 (fen : Nat) :
    check_d95d3177fdf7_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_d95d3177fdf7_38 9999, check_d95d3177fdf7_38 10000, check_d95d3177fdf7_38 100000, check_d95d3177fdf7_38 100001) =
    (false, true, true, false) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第三十九条　违反本条例第二十五条第一项、第三项至第五项、第二十六条第一款规定，由古镇管理机构责令限期改正；逾期不改正的，按照下列规定处罚：
（一）占用道路或者占用公共场地摆摊设点从事经营活动的，处以20元以上200元以下罚款；
（二）放养犬类或者其他畜禽的，处以50元以上500元以下罚款；
（三）临街摆设酒席、晾晒衣物、乱堆乱放物品，或者在建筑物、构筑物上安装遮雨棚、遮阳棚、太阳能、水箱、安全栏网、空调等设施设备与青岩古镇风貌不协调的，处以100元以上1000元以下罚款；
（四）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传，按照有关法律法规的规定处罚。
罚款区间 · 「20元以上200元以下罚款」
-/
def check_d95d3177fdf7_39 := inBand 2000 20000
theorem rule_d95d3177fdf7_39 (fen : Nat) :
    check_d95d3177fdf7_39 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_d95d3177fdf7_39 1999, check_d95d3177fdf7_39 2000, check_d95d3177fdf7_39 20000, check_d95d3177fdf7_39 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第四十条　违反本条例第三十二条第二款规定，经营管理者不按照规范进行装饰装修的，由古镇管理机构责令限期改正；逾期不改正的，处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_d95d3177fdf7_40 := inBand 100000 500000
theorem rule_d95d3177fdf7_40 (fen : Nat) :
    check_d95d3177fdf7_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d95d3177fdf7_40 99999, check_d95d3177fdf7_40 100000, check_d95d3177fdf7_40 500000, check_d95d3177fdf7_40 500001) =
    (false, true, true, false) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第四十一条　违反本条例第三十三条第一款、第二款规定，限制、禁止进入建设控制地带或者核心保护范围的车辆擅自进入，允许进入的车辆未按照规定的时间、线路、速度行驶，或者未在规定地点停放车辆的，由古镇管理机构责令改正；拒不改正的，处以50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_d95d3177fdf7_41 := inBand 5000 20000
theorem rule_d95d3177fdf7_41 (fen : Nat) :
    check_d95d3177fdf7_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d95d3177fdf7_41 4999, check_d95d3177fdf7_41 5000, check_d95d3177fdf7_41 20000, check_d95d3177fdf7_41 20001) =
    (false, true, true, false) := by decide

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文
第二十六条　高新区管委会、有关主管部门及其工作人员，有下列情形之一，尚不构成犯罪的，由有关机关依法给予处分：
（一）不依法公开政务信息和本条例规定的有关事项的；
（二）不依法履行职责，或者滥用职权，损害企业、其他市场主体合法权益的；
（三）利用职权徇私舞弊，谋取非法利益的；
（四）其他违法行使职权的行为。
任一情形 · 「高新区管委会、有关主管部门及其工作人员，有下列情形之一，尚不构成犯罪的，由有关机关依法给予处分：」
-/
def check_fbb5fd33cf3d_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fbb5fd33cf3d_26 (x1 x2 x3 x4 : Bool) :
    check_fbb5fd33cf3d_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fbb5fd33cf3d_26, and_assoc]
example : (check_fbb5fd33cf3d_26 false false false false, check_fbb5fd33cf3d_26 false false false true, check_fbb5fd33cf3d_26 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
