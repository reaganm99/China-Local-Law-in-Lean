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

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第十三条　乡（镇）人民政府应当对本行政区域内的传统村落进行普查，推动符合条件的传统村落村（居）民委员会申报工作的进行。
对符合本条例第十一条规定条件的村落，由所在地乡（镇）人民政府组织村（居）民委员会向县（区）住房和城乡建设主管部门提出申请，并经县（区）人民政府同意，由县（区）住房和城乡建设主管部门向市住房和城乡建设主管部门申报。经市住房和城乡建设主管部门会同自然资源和规划、文化广电和旅游等主管部门组织专家评审后，向社会进行公示，公示时间不得少于七个工作日。公示期满后报市人民政府批准。
柳州传统村落经批准后，市人民政府应当自批准之日起二十个工作日内向社会公布。
柳州传统村落的评审认定程序和评价指标体系，由市住房和城乡建设主管部门会同自然资源和规划、文化广电和旅游等主管部门制定。
申报中国传统村落、广西传统村落，按照国家、自治区规定的程序与条件，从已批准公布的柳州传统村落名录中推荐。
工作日数余量 · 「自批准之日起二十个工作日内」
-/
def check_26db3c0682d0_13 := remaining .workday 20
theorem rule_26db3c0682d0_13 (used : Nat) :
    (∃ r : Int, check_26db3c0682d0_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_26db3c0682d0_13 .workday 19, check_26db3c0682d0_13 .workday 20, check_26db3c0682d0_13 .workday 21, check_26db3c0682d0_13 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第二十八条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿、取土、毁林开荒等破坏传统格局和历史风貌的行为；
（二）擅自占用保护发展规划确定保留的林地、耕地、湿地、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在重点保护传统建筑上刻划、涂污；
（五）移动、损毁重点保护传统建筑；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_26db3c0682d0_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_26db3c0682d0_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_26db3c0682d0_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_26db3c0682d0_28, and_assoc]
example : (check_26db3c0682d0_28 false false false false false false, check_26db3c0682d0_28 false false false false false true, check_26db3c0682d0_28 true false false false false false) =
    (false, true, true) := by decide

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第四十五条　违反本条例第二十五条规定，在传统村落核心保护区和建设控制地带修缮、外部装饰装修建（构）筑物，或者在传统村落核心保护区内设置标识、户外广告，不符合传统村落保护发展规划要求，并与传统村落整体风貌不相协调的，由县（区）住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_26db3c0682d0_45 := inBand 100000 1000000
theorem rule_26db3c0682d0_45 (fen : Nat) :
    check_26db3c0682d0_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_26db3c0682d0_45 99999, check_26db3c0682d0_45 100000, check_26db3c0682d0_45 1000000, check_26db3c0682d0_45 1000001) =
    (false, true, true, false) := by decide

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第四十六条　违反本条例第二十七条规定，擅自设置、移动、涂改或者损毁标志牌的，由县（区）住房和城乡建设主管部门责令限期改正；逾期不改正的，处五百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_26db3c0682d0_46 := inBand 50000 100000
theorem rule_26db3c0682d0_46 (fen : Nat) :
    check_26db3c0682d0_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_26db3c0682d0_46 49999, check_26db3c0682d0_46 50000, check_26db3c0682d0_46 100000, check_26db3c0682d0_46 100001) =
    (false, true, true, false) := by decide

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第四十七条　违反本条例第二十八条第（四）项规定，在重点保护传统建筑上刻划、涂污等损害传统建筑的，由县（区）住房和城乡建设部门责令恢复原状，可处五十元以上二百元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十八条第（五）项规定，移动、损毁重点保护传统建筑的，由县（区）住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，处一万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_26db3c0682d0_47 := inBand 5000 20000
theorem rule_26db3c0682d0_47 (fen : Nat) :
    check_26db3c0682d0_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_26db3c0682d0_47 4999, check_26db3c0682d0_47 5000, check_26db3c0682d0_47 20000, check_26db3c0682d0_47 20001) =
    (false, true, true, false) := by decide

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第四十九条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_26db3c0682d0_49 := reached 20200601
theorem rule_26db3c0682d0_49 (d : Nat) (h : check_26db3c0682d0_49 d) (later : Nat) (le : d ≤ later) :
    check_26db3c0682d0_49 later := reached_later h le
example : ¬ check_26db3c0682d0_49 20200531 ∧ check_26db3c0682d0_49 20200601 := by
  unfold check_26db3c0682d0_49 reached
  decide

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文
第二十九条　公园广场内禁止下列行为：
（一）在建（构）筑物、各类设施设备和树木、山石等自然景物上乱涂写、乱刻划、乱张贴；
（二）随地吐痰、便溺，乱扔果皮、果核、烟头、口香糖、塑料袋等废弃物；
（三）焚烧树枝树叶、垃圾及其他杂物；
（四）乱倒垃圾、渣土、粪便、污水；
（五）在规定的禁止区域内进行轮滑、滑板、平衡车、放风筝、游泳、垂钓、宿营等活动；
（六）燃放烟花爆竹、放孔明灯；
（七）未经准许摆摊设点，兜售商品，发放商业广告传单、宣传品；
（八）采挖植物，采摘花果，损毁草坪、树木；
（九）捕捉、投打、伤害动物或者在非投喂区投喂动物；
（十）打赤膊、在公共座椅上躺卧等其他影响景观和环境卫生，或者妨碍他人游览、休憩的行为。
禁止行为 · 「公园广场内禁止下列行为：」
-/
def check_fdcc39418e9d_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_fdcc39418e9d_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_fdcc39418e9d_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_fdcc39418e9d_29, and_assoc]
example : (check_fdcc39418e9d_29 false false false false false false false false false false, check_fdcc39418e9d_29 false false false false false false false false false true, check_fdcc39418e9d_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文
第三十二条　违反本条例第二十四条规定，有下列情形之一的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上五百元以下的罚款，对单位可以处二千元以上二万元以下的罚款：
（一）在非健身、娱乐活动区域和每日十二时至十四时三十分、二十二时至次日六时，开展使用乐器、音响器材的活动和歌唱、抽打陀螺、甩响鞭等产生噪声干扰周围生活环境的活动的；
（二）在非禁止时段和区域内开展广场舞、歌唱等健身、娱乐活动，所产生的噪声超过该区域环境噪声排放限值的。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_fdcc39418e9d_32 := inBand 20000 50000
theorem rule_fdcc39418e9d_32 (fen : Nat) :
    check_fdcc39418e9d_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_fdcc39418e9d_32 19999, check_fdcc39418e9d_32 20000, check_fdcc39418e9d_32 50000, check_fdcc39418e9d_32 50001) =
    (false, true, true, false) := by decide

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文
第三十三条　违反本条例第二十五条规定，携带犬类或者其他具有攻击性、恐吓性的宠物进入历史名园、纪念性公园、儿童公园或者携带宠物进入公园广场未采取牵引等措施进行有效管护的，由公安机关给予警告，或者处一百元以上五百元以下罚款；情节严重的，没收所携带宠物。
未及时清理宠物产生的排泄物的，由城市管理执法主管部门责令清除，处五十元罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_fdcc39418e9d_33 := inBand 10000 50000
theorem rule_fdcc39418e9d_33 (fen : Nat) :
    check_fdcc39418e9d_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_fdcc39418e9d_33 9999, check_fdcc39418e9d_33 10000, check_fdcc39418e9d_33 50000, check_fdcc39418e9d_33 50001) =
    (false, true, true, false) := by decide

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文
第三十五条　违反本条例第二十九条规定，由城市管理执法主管部门按以下规定进行处罚：
（一）违反第五项规定在禁止区域内进行轮滑、滑板、平衡车、放风筝、游泳、垂钓、宿营等活动的，责令改正；拒不改正的，处五十元以上二百元以下的罚款；
（二）违反第六项规定放孔明灯的，处一百元的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_fdcc39418e9d_35 := inBand 5000 20000
theorem rule_fdcc39418e9d_35 (fen : Nat) :
    check_fdcc39418e9d_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_fdcc39418e9d_35 4999, check_fdcc39418e9d_35 5000, check_fdcc39418e9d_35 20000, check_fdcc39418e9d_35 20001) =
    (false, true, true, false) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第十七条　开办农贸市场，应当具备下列条件：
（一）符合农贸市场专项规划；
（二）有符合农贸市场建设规范的场所、设施；
（三）有从事市场经营服务管理的机构或者人员；
（四）法律、法规规定的其他条件。
全部条件 · 「开办农贸市场，应当具备下列条件：」
-/
def check_6182c57cd7c0_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6182c57cd7c0_17 (x1 x2 x3 x4 : Bool) :
    check_6182c57cd7c0_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6182c57cd7c0_17, and_assoc]
example : (check_6182c57cd7c0_17 true true true true, check_6182c57cd7c0_17 true true true false, check_6182c57cd7c0_17 false true true true) =
    (true, false, false) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第三十一条　农贸市场开办者违反本条例第十九条第一款规定的，由市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
农贸市场开办者违反本条例第十九条第二款规定的，由市场监督管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6182c57cd7c0_31 := inBand 100000 1000000
theorem rule_6182c57cd7c0_31 (fen : Nat) :
    check_6182c57cd7c0_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6182c57cd7c0_31 99999, check_6182c57cd7c0_31 100000, check_6182c57cd7c0_31 1000000, check_6182c57cd7c0_31 1000001) =
    (false, true, true, false) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第三十三条　违反本条例第二十三条规定，农贸市场开办者有下列情形之一的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款：
（一）未明确场内经营者的食品安全管理责任，未组织食品安全知识培训；
（二）对无法提供相关文件的食用农产品，未经检验检测合格允许入场销售。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6182c57cd7c0_33 := inBand 500000 3000000
theorem rule_6182c57cd7c0_33 (fen : Nat) :
    check_6182c57cd7c0_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6182c57cd7c0_33 499999, check_6182c57cd7c0_33 500000, check_6182c57cd7c0_33 3000000, check_6182c57cd7c0_33 3000001) =
    (false, true, true, false) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第三十四条　农贸市场开办者违反本条例第二十五条第二项规定的，由市场监督管理部门责令改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_6182c57cd7c0_34 := inBand 10000 100000
theorem rule_6182c57cd7c0_34 (fen : Nat) :
    check_6182c57cd7c0_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_6182c57cd7c0_34 9999, check_6182c57cd7c0_34 10000, check_6182c57cd7c0_34 100000, check_6182c57cd7c0_34 100001) =
    (false, true, true, false) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第三十五条　农贸市场开办者违反本条例第二十七条第一款规定的，由农业农村主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
场内经营者违反本条例第二十七条第二款规定的，由市场监督管理部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_6182c57cd7c0_35 := inBand 300000 3000000
theorem rule_6182c57cd7c0_35 (fen : Nat) :
    check_6182c57cd7c0_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_6182c57cd7c0_35 299999, check_6182c57cd7c0_35 300000, check_6182c57cd7c0_35 3000000, check_6182c57cd7c0_35 3000001) =
    (false, true, true, false) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第三十六条　场内经营者违反本条例第二十九条第五项至第七项规定的，由市场监督管理部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_6182c57cd7c0_36 := inBand 5000 20000
theorem rule_6182c57cd7c0_36 (fen : Nat) :
    check_6182c57cd7c0_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6182c57cd7c0_36 4999, check_6182c57cd7c0_36 5000, check_6182c57cd7c0_36 20000, check_6182c57cd7c0_36 20001) =
    (false, true, true, false) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第三十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_6182c57cd7c0_39 := reached 20230701
theorem rule_6182c57cd7c0_39 (d : Nat) (h : check_6182c57cd7c0_39 d) (later : Nat) (le : d ≤ later) :
    check_6182c57cd7c0_39 later := reached_later h le
example : ¬ check_6182c57cd7c0_39 20230630 ∧ check_6182c57cd7c0_39 20230701 := by
  unfold check_6182c57cd7c0_39 reached
  decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文
第二十六条　历史文化名城保护建立保护责任人制度。保护责任人按照下列规定确定：
（一）历史城区的保护责任人为市人民政府。
（二）历史文化街区、历史地段的保护责任人为所在地的区人民政府。
（三）历史建筑属于国有历史建筑的，其代管人为保护责任人；没有代管人的，其使用权人为保护责任人；代管人、使用权人均不明确的，历史建筑所在地的住房和城乡建设主管部门为保护责任人。历史建筑属于非国有历史建筑的，其所有权人为保护责任人；所有权人下落不明、无法与所有权人取得联系或者房屋权属不明晰的，使用权人是保护责任人；所有权人下落不明、无法与所有权人取得联系或者房屋权属不明晰的，使用权人不明或者无使用权人的，代管人为保护责任人；所有权人、使用权人、代管人均不明确的，历史建筑所在地的住房和城乡建设主管部门为保护责任人。
区人民政府应当明确历史建筑的保护责任人，并书面告知。单位或者个人对保护责任人的确定提出异议的应当在书面告知送达后三十日内提出，区人民政府应当根据实际情况决定是否调整。
日数余量 · 「三十日内」
-/
def check_9134ee6f3886_26 := remaining .day 30
theorem rule_9134ee6f3886_26 (used : Nat) :
    (∃ r : Int, check_9134ee6f3886_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9134ee6f3886_26 .day 29, check_9134ee6f3886_26 .day 30, check_9134ee6f3886_26 .day 31, check_9134ee6f3886_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文
第三十九条　在历史城区、历史文化街区、历史地段、历史建筑保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
（三）修建生产和储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在建筑内堆放易燃、易爆、放射性、毒害性、腐蚀性的物品；
（五）燃放烟花爆竹、燃放孔明灯等产生或者使用明火且不可控制的空中漂移物；
（六）在历史建筑上刻划、涂污等；
（七）违法搭建建筑物、构筑物；
（八）擅自改变建筑外部结构和风貌；
（九）损坏建筑承重结构、危害建筑安全；
（十）临街建筑设置突出墙体的安全网；
（十一）对保护对象可能造成破坏性影响的其他行为。
禁止行为 · 「在历史城区、历史文化街区、历史地段、历史建筑保护范围内禁止下列行为：」
-/
def check_9134ee6f3886_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_9134ee6f3886_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_9134ee6f3886_39 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_9134ee6f3886_39, and_assoc]
example : (check_9134ee6f3886_39 false false false false false false false false false false false, check_9134ee6f3886_39 false false false false false false false false false false true, check_9134ee6f3886_39 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文
第五十三条　违反本条例第四十二条规定，擅自设置、移动、涂改或者损毁保护标志的，由城市管理执法主管部门责令限期改正，逾期不改正的，对单位处以一万元以上五万元以下的罚款，对个人处以一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9134ee6f3886_53 := inBand 1000000 5000000
theorem rule_9134ee6f3886_53 (fen : Nat) :
    check_9134ee6f3886_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9134ee6f3886_53 999999, check_9134ee6f3886_53 1000000, check_9134ee6f3886_53 5000000, check_9134ee6f3886_53 5000001) =
    (false, true, true, false) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文
第五十六条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_9134ee6f3886_56 := reached 20210501
theorem rule_9134ee6f3886_56 (d : Nat) (h : check_9134ee6f3886_56 d) (later : Nat) (le : d ≤ later) :
    check_9134ee6f3886_56 later := reached_later h le
example : ¬ check_9134ee6f3886_56 20210430 ∧ check_9134ee6f3886_56 20210501 := by
  unfold check_9134ee6f3886_56 reached
  decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文
第九条　市规划行政主管部门应当划定各类绿地范围的控制线(以下简称绿线)，向社会公布，接受公众监督。
城市绿线不得擅自调整。确需调整的，市规划行政主管部门应当按照原批准程序审批。因调整绿线而减少的绿地面积，应当同步落实新的规划绿地予以补足。
绿线调整完成后，市规划行政主管部门应当在十个工作日内将调整结果送市城市绿化行政主管部门备案。
工作日数余量 · 「十个工作日内」
-/
def check_ee089d6b8452_9 := remaining .workday 10
theorem rule_ee089d6b8452_9 (used : Nat) :
    (∃ r : Int, check_ee089d6b8452_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ee089d6b8452_9 .workday 9, check_ee089d6b8452_9 .workday 10, check_ee089d6b8452_9 .workday 11, check_ee089d6b8452_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文
第二十八条　在应对自然灾害、突发事件、抢险救灾时需要砍伐树木的，有关部门或者单位可以先行砍伐树木，但应当在险情排除后五个工作日内补办相关手续。
工作日数余量 · 「五个工作日内」
-/
def check_ee089d6b8452_28 := remaining .workday 5
theorem rule_ee089d6b8452_28 (used : Nat) :
    (∃ r : Int, check_ee089d6b8452_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ee089d6b8452_28 .workday 4, check_ee089d6b8452_28 .workday 5, check_ee089d6b8452_28 .workday 6, check_ee089d6b8452_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文
第三十九条　城市绿化行政主管部门、城市管理执法主管部门应当向社会公开咨询、投诉和举报的电话、信箱或者电子邮件地址。
任何单位和个人有权对损害城市绿化以及绿化设施的行为进行劝阻、投诉和举报。
城市绿化行政主管部门、城市管理执法主管部门应当自接到投诉举报之日起七个工作日内核查、处理。对实名举报的，查处部门应当及时告知处理结果，并为举报人保密。
工作日数余量 · 「自接到投诉举报之日起七个工作日内」
-/
def check_ee089d6b8452_39 := remaining .workday 7
theorem rule_ee089d6b8452_39 (used : Nat) :
    (∃ r : Int, check_ee089d6b8452_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ee089d6b8452_39 .workday 6, check_ee089d6b8452_39 .workday 7, check_ee089d6b8452_39 .workday 8, check_ee089d6b8452_39 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文
第四十一条　违反本条例规定，有下列行为之一的，由城市绿化行政主管部门予以处罚：
（一）建设项目绿化用地面积占建设工程总用地面积的比例达不到批准标准的，责令限期改正；逾期仍达不到规定或者批准标准的，按相差面积所在区域基准地价的三倍以上五倍以下处以罚款；
（二）建设单位未按规定将绿化工程相关竣工验收材料报市城市绿化行政主管部门备案的，责令限期改正；逾期不改正的，处以五千元罚款；
（三）擅自改变城市绿化用地性质的，责令限期改正，并按每平方米二百元以上五百元以下处以罚款；
（四）未经批准或者超越批准期限占用城市绿地的，责令限期改正，恢复原状，造成损失的应当赔偿损失，并按每平方米每日三十元以上一百五十元以下处以罚款；
（五）违反规定修剪树木的，按照每株二百元以上二千元以下处以罚款；
（六）擅自砍伐树木的，责令停止侵害，依法赔偿损失，并按被砍伐树木价值的三倍以上五倍以下处以罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市绿化行政主管部门予以处罚：」
-/
def check_ee089d6b8452_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ee089d6b8452_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ee089d6b8452_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ee089d6b8452_41, and_assoc]
example : (check_ee089d6b8452_41 false false false false false false, check_ee089d6b8452_41 false false false false false true, check_ee089d6b8452_41 true false false false false false) =
    (false, true, true) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文
第四十二条　违反本条例第三十二条规定的，由城市绿化行政主管部门责令停止侵害、限期改正、造成损失的承担赔偿责任，按照以下规定处以罚款：
（一）有第一项、第二项规定行为之一的，给予警告或者处以二百元以上二千元以下罚款；
（二）有第三项至第五项规定行为之一的，处以五百元以上五千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_ee089d6b8452_42 := inBand 20000 200000
theorem rule_ee089d6b8452_42 (fen : Nat) :
    check_ee089d6b8452_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ee089d6b8452_42 19999, check_ee089d6b8452_42 20000, check_ee089d6b8452_42 200000, check_ee089d6b8452_42 200001) =
    (false, true, true, false) := by decide

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文
第五条　开展垂钓活动禁止下列行为：
（一）违法搭建钓鱼棚（台）等临时构筑物；
（二）在航道内使用船艇、排筏以及其他水上漂浮设施等工具进行垂钓；
（三）使用延绳钓等对水生生物资源破坏较大的钓具进行垂钓；
（四）使用含有毒有害物质的钓饵、窝料和添加剂；
（五）其他法律法规禁止的垂钓行为。
禁止行为 · 「开展垂钓活动禁止下列行为：」
-/
def check_c07b507d3d43_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c07b507d3d43_5 (x1 x2 x3 x4 x5 : Bool) :
    check_c07b507d3d43_5 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c07b507d3d43_5, and_assoc]
example : (check_c07b507d3d43_5 false false false false false, check_c07b507d3d43_5 false false false false true, check_c07b507d3d43_5 true false false false false) =
    (false, true, true) := by decide

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文
第十二条　违反本规定第四条第一款第二项、第三项规定的，由渔业行政主管部门或者市城市管理综合执法主管部门按照职责分工责令停止违法行为，没收钓获物，可以并处一百元以上五百元以下罚款；情节严重的，没收钓获物，并处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_c07b507d3d43_12 := inBand 10000 50000
theorem rule_c07b507d3d43_12 (fen : Nat) :
    check_c07b507d3d43_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c07b507d3d43_12 9999, check_c07b507d3d43_12 10000, check_c07b507d3d43_12 50000, check_c07b507d3d43_12 50001) =
    (false, true, true, false) := by decide

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文
第三十四条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_3d6189a46710_34 := reached 20240801
theorem rule_3d6189a46710_34 (d : Nat) (h : check_3d6189a46710_34 d) (later : Nat) (le : d ≤ later) :
    check_3d6189a46710_34 later := reached_later h le
example : ¬ check_3d6189a46710_34 20240731 ∧ check_3d6189a46710_34 20240801 := by
  unfold check_3d6189a46710_34 reached
  decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第二十三条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_adef084d0f67_23 := reached 20240301
theorem rule_adef084d0f67_23 (d : Nat) (h : check_adef084d0f67_23 d) (later : Nat) (le : d ≤ later) :
    check_adef084d0f67_23 later := reached_later h le
example : ¬ check_adef084d0f67_23 20240229 ∧ check_adef084d0f67_23 20240301 := by
  unfold check_adef084d0f67_23 reached
  decide

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文
第三十四条　违反本条例第三十条规定，由公安机关交通管理部门、城市管理综合执法部门根据各自权限按照下列规定处理：
（一）违反第一项规定，擅自设置地桩、地锁或者其他障碍物影响道路停车泊位使用的，责令限期清除，并处二百元以上五百元以下罚款；
（二）违反第二项规定，擅自设置、撤除道路停车泊位的，责令限期恢复原状，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_892e1d1ea7c3_34 := inBand 20000 50000
theorem rule_892e1d1ea7c3_34 (fen : Nat) :
    check_892e1d1ea7c3_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_892e1d1ea7c3_34 19999, check_892e1d1ea7c3_34 20000, check_892e1d1ea7c3_34 50000, check_892e1d1ea7c3_34 50001) =
    (false, true, true, false) := by decide

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文
第三十五条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_892e1d1ea7c3_35 := reached 20220801
theorem rule_892e1d1ea7c3_35 (d : Nat) (h : check_892e1d1ea7c3_35 d) (later : Nat) (le : d ≤ later) :
    check_892e1d1ea7c3_35 later := reached_later h le
example : ¬ check_892e1d1ea7c3_35 20220731 ∧ check_892e1d1ea7c3_35 20220801 := by
  unfold check_892e1d1ea7c3_35 reached
  decide

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文
第五十二条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_5515cb2c5de3_52 := reached 20221101
theorem rule_5515cb2c5de3_52 (d : Nat) (h : check_5515cb2c5de3_52 d) (later : Nat) (le : d ≤ later) :
    check_5515cb2c5de3_52 later := reached_later h le
example : ¬ check_5515cb2c5de3_52 20221031 ∧ check_5515cb2c5de3_52 20221101 := by
  unfold check_5515cb2c5de3_52 reached
  decide

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文
第五十二条　违反本条例第二十七条规定，在禁养区内建设、经营畜禽养殖场或者养殖小区的，由市生态环境部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报市人民政府责令关闭或者拆除。畜禽养殖专业户在禁养区内从事畜禽养殖活动的，由所在地乡镇人民政府责令停止违法行为；拒不停止违法行为的，处三千元以上三万元以下的罚款，并报上一级人民政府责令关闭或者拆除。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_ced97e37df00_52 := inBand 3000000 10000000
theorem rule_ced97e37df00_52 (fen : Nat) :
    check_ced97e37df00_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_ced97e37df00_52 2999999, check_ced97e37df00_52 3000000, check_ced97e37df00_52 10000000, check_ced97e37df00_52 10000001) =
    (false, true, true, false) := by decide

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文
第五十三条　违反本条例第二十八条第二款规定，未按照规定对染疫畜禽和病害畜禽养殖废弃物进行无害化处理的，由市、县（区）农业农村主管部门责令无害化处理，所需处理费用由违法行为人承担，可以处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_ced97e37df00_53 := inBand 100000 300000
theorem rule_ced97e37df00_53 (fen : Nat) :
    check_ced97e37df00_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_ced97e37df00_53 99999, check_ced97e37df00_53 100000, check_ced97e37df00_53 300000, check_ced97e37df00_53 300001) =
    (false, true, true, false) := by decide

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文
第五十五条　违反本条例第四十六条第一款规定，在柳江干流以及汇入柳江干流大埔电站至红花电站河段支流的水体从事网箱养殖的，由市、县（区）农业农村主管部门责令停止违法行为；拒不停止违法行为的，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_ced97e37df00_55 := inBand 2000000 10000000
theorem rule_ced97e37df00_55 (fen : Nat) :
    check_ced97e37df00_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ced97e37df00_55 1999999, check_ced97e37df00_55 2000000, check_ced97e37df00_55 10000000, check_ced97e37df00_55 10000001) =
    (false, true, true, false) := by decide

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文
第七条　任何单位和个人不得有下列行为：
（一）在建筑物的首层门厅、疏散通道、安全出口、楼梯间、消防车通道及消防车登高作业场地等影响消防通道畅通的区域停放电动车，或者为电动车、电动车蓄电池充电；
（二）在标准层二楼以上建筑物专有部分为电动车、电动车蓄电池充电；
（三）违反安全用电要求乱拉电线和插座为电动车、电动车蓄电池充电；
（四）携带电动车或者电动车蓄电池进入电梯轿厢；
（五）在不符合消防安全条件的地下车库、地下室、半地下室内以及架空层设置电动车停放、充电场所及充电设施，或者停放电动车、为电动车充电。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_75b5ee52b50e_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_75b5ee52b50e_7 (x1 x2 x3 x4 x5 : Bool) :
    check_75b5ee52b50e_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_75b5ee52b50e_7, and_assoc]
example : (check_75b5ee52b50e_7 false false false false false, check_75b5ee52b50e_7 false false false false true, check_75b5ee52b50e_7 true false false false false) =
    (false, true, true) := by decide

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文
第十一条　本规定自2024年11月1日起施行。
施行日 · 「本规定自2024年11月1日起施行。」
-/
def check_75b5ee52b50e_11 := reached 20241101
theorem rule_75b5ee52b50e_11 (d : Nat) (h : check_75b5ee52b50e_11 d) (later : Nat) (le : d ≤ later) :
    check_75b5ee52b50e_11 later := reached_later h le
example : ¬ check_75b5ee52b50e_11 20241031 ∧ check_75b5ee52b50e_11 20241101 := by
  unfold check_75b5ee52b50e_11 reached
  decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文
第二十九条　市人民代表大会通过的地方性法规，常务委员会应当在三十日内报请自治区人民代表大会常务委员会批准，经批准后由常务委员会发布公告予以公布。
日数余量 · 「三十日内」
-/
def check_625dff11d637_29 := remaining .day 30
theorem rule_625dff11d637_29 (used : Nat) :
    (∃ r : Int, check_625dff11d637_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_625dff11d637_29 .day 29, check_625dff11d637_29 .day 30, check_625dff11d637_29 .day 31, check_625dff11d637_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文
第四十八条　常务委员会通过的地方性法规，应当在三十日内报请自治区人民代表大会常务委员会批准，经批准后由常务委员会发布公告予以公布。
日数余量 · 「三十日内」
-/
def check_625dff11d637_48 := remaining .day 30
theorem rule_625dff11d637_48 (used : Nat) :
    (∃ r : Int, check_625dff11d637_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_625dff11d637_48 .day 29, check_625dff11d637_48 .day 30, check_625dff11d637_48 .day 31, check_625dff11d637_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文
第五十二条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
地方性法规解释通过后三十日内，由常务委员会发布公告予以公布，报自治区人民代表大会常务委员会备案。
对市人民代表大会制定的地方性法规的解释，还应当向下一次市人民代表大会会议报告。
日数余量 · 「三十日内」
-/
def check_625dff11d637_52 := remaining .day 30
theorem rule_625dff11d637_52 (used : Nat) :
    (∃ r : Int, check_625dff11d637_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_625dff11d637_52 .day 29, check_625dff11d637_52 .day 30, check_625dff11d637_52 .day 31, check_625dff11d637_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文
第五十四条　市人民政府规章的制定程序按照国务院的有关规定执行。
市人民政府规章应当在公布后的三十日内，报国务院、自治区人民代表大会常务委员会、自治区人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_625dff11d637_54 := remaining .day 30
theorem rule_625dff11d637_54 (used : Nat) :
    (∃ r : Int, check_625dff11d637_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_625dff11d637_54 .day 29, check_625dff11d637_54 .day 30, check_625dff11d637_54 .day 31, check_625dff11d637_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文
第六十七条　地方性法规明确要求有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自地方性法规施行之日起一年内制定，并将配套规定自公布之日起三十日内报市人民代表大会常务委员会备案。地方性法规对配套的具体规定制定期限另有规定的，从其规定。有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
日数余量 · 「自公布之日起三十日内」
-/
def check_625dff11d637_67 := remaining .day 30
theorem rule_625dff11d637_67 (used : Nat) :
    (∃ r : Int, check_625dff11d637_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_625dff11d637_67 .day 29, check_625dff11d637_67 .day 30, check_625dff11d637_67 .day 31, check_625dff11d637_67 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文
第二十六条　莲花山保护范围内，禁止下列行为：
（一）采石、开矿，擅自挖山取土、非法弃土等破坏地形、地貌的行为；
（二）毁林开垦、毁林采种和违反操作技术规程采脂、挖笋、掘根、剥树皮等毁林行为；
（三）露天烧烤食品或者为露天烧烤食品提供场地；
（四）破坏野生动植物生息繁衍场所及生存条件；
（五）倾倒、焚烧垃圾或者其他废弃物；
（六）违规燃放烟花爆竹和野外用火；
（七）损坏、擅自移动界桩或者其他边界标识；
（八）法律、法规禁止的其他行为。
禁止行为 · 「莲花山保护范围内，禁止下列行为：」
-/
def check_eea38aadb2d2_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_eea38aadb2d2_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_eea38aadb2d2_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_eea38aadb2d2_26, and_assoc]
example : (check_eea38aadb2d2_26 false false false false false false false false, check_eea38aadb2d2_26 false false false false false false false true, check_eea38aadb2d2_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文
第三十一条　有下列行为之一的，按照以下规定处理：
（一）违反本条例第十五条规定，由于建设活动导致莲花山保护范围内自然资源和人文景观的原有风貌受到破坏的，由莲花山保护管理机构责令限期改正，恢复原状；不能恢复原状的，责令赔偿损失，可以并处一千元以上三万元以下罚款。
（二）违反本条例第二十三条规定，新建、扩建坟墓的，由莲花山保护管理机构责令停止违法行为或者限期迁移，可以处每座坟墓五千元以上二万元以下罚款。
（三）违反本条例第二十六条第四、五、六、七项规定，由莲花山保护管理机构责令改正，可以处五百元以上五千元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_eea38aadb2d2_31 := inBand 100000 3000000
theorem rule_eea38aadb2d2_31 (fen : Nat) :
    check_eea38aadb2d2_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_eea38aadb2d2_31 99999, check_eea38aadb2d2_31 100000, check_eea38aadb2d2_31 3000000, check_eea38aadb2d2_31 3000001) =
    (false, true, true, false) := by decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文
第三十三条　违反本条例规定，在莲花山保护范围内实施违法建设活动的，由城乡规划主管部门责令停止建设、限期拆除，可以对个人处五万元以上十万元以下罚款，对单位处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_eea38aadb2d2_33 := inBand 5000000 10000000
theorem rule_eea38aadb2d2_33 (fen : Nat) :
    check_eea38aadb2d2_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_eea38aadb2d2_33 4999999, check_eea38aadb2d2_33 5000000, check_eea38aadb2d2_33 10000000, check_eea38aadb2d2_33 10000001) =
    (false, true, true, false) := by decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文
第三十四条　有下列行为之一的，按照以下规定处理：
（一）违反本条例第二十五条第二款规定，不按规定的地点、时限有序经营的，由市容环境卫生主管部门责令改正；拒不改正的，处五百元以上三千元以下罚款。
（二）违反本条例第二十六条第三项规定，在莲花山保护范围内露天烧烤或者为露天烧烤食品提供场地的，由市容环境卫生主管部门责令改正,没收烧烤工具和违法所得,并处五百元以上二万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_eea38aadb2d2_34 := inBand 50000 300000
theorem rule_eea38aadb2d2_34 (fen : Nat) :
    check_eea38aadb2d2_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_eea38aadb2d2_34 49999, check_eea38aadb2d2_34 50000, check_eea38aadb2d2_34 300000, check_eea38aadb2d2_34 300001) =
    (false, true, true, false) := by decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文
第三十五条　违反本条例第二十六条第一项规定，破坏地形、地貌的，由国土资源主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，可以并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_eea38aadb2d2_35 := inBand 5000000 50000000
theorem rule_eea38aadb2d2_35 (fen : Nat) :
    check_eea38aadb2d2_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_eea38aadb2d2_35 4999999, check_eea38aadb2d2_35 5000000, check_eea38aadb2d2_35 50000000, check_eea38aadb2d2_35 50000001) =
    (false, true, true, false) := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文
第十四条　在餐厨垃圾产生、收集、运输、处置过程中禁止下列行为：
（一）随意倾倒、抛撒、堆放餐厨垃圾；
（二）在运输过程中沿途丢弃、遗撒餐厨垃圾；
（三）以餐厨垃圾为原料生产加工食品或者作为食物对外销售；
（四）使用未经无害化处理的餐厨垃圾作为畜禽饲料；
（五）利用废弃食用油脂生产食用油；
（六）法律、法规规定的其他行为。
禁止行为 · 「在餐厨垃圾产生、收集、运输、处置过程中禁止下列行为：」
-/
def check_fc52fb5af7e9_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fc52fb5af7e9_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fc52fb5af7e9_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fc52fb5af7e9_14, and_assoc]
example : (check_fc52fb5af7e9_14 false false false false false false, check_fc52fb5af7e9_14 false false false false false true, check_fc52fb5af7e9_14 true false false false false false) =
    (false, true, true) := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文
第二十条　餐厨垃圾产生者违反本规定第十一条第一项规定，未将餐厨垃圾与其他城市生活垃圾分类收集投放的，由城市管理执法主管部门责令限期改正；逾期不改正的，对单位处五千元以上五万元以下的罚款，对个人处二百元以下的罚款；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处二百元以上五百元以下的罚款。
违反本规定第十一条第二项规定，未使用符合标准的餐厨垃圾全密闭专用收集容器，并保持容器完好、密闭、整洁的，由城市管理执法主管部门责令限期改正；逾期不改正的，对单位处一千元以上五千元以下的罚款，对个人处二百元以上五百元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_fc52fb5af7e9_20 := inBand 500000 5000000
theorem rule_fc52fb5af7e9_20 (fen : Nat) :
    check_fc52fb5af7e9_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fc52fb5af7e9_20 499999, check_fc52fb5af7e9_20 500000, check_fc52fb5af7e9_20 5000000, check_fc52fb5af7e9_20 5000001) =
    (false, true, true, false) := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文
第二十四条　本规定自2022年4月1日起施行。
施行日 · 「本规定自2022年4月1日起施行。」
-/
def check_fc52fb5af7e9_24 := reached 20220401
theorem rule_fc52fb5af7e9_24 (d : Nat) (h : check_fc52fb5af7e9_24 d) (later : Nat) (le : d ≤ later) :
    check_fc52fb5af7e9_24 later := reached_later h le
example : ¬ check_fc52fb5af7e9_24 20220331 ∧ check_fc52fb5af7e9_24 20220401 := by
  unfold check_fc52fb5af7e9_24 reached
  decide

end LocalLaw.Supplement
