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

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第十一条　市、县（区）中心城区原则上不得设置临时农贸市场。因农贸市场网点缺失，确需设置临时农贸市场的，经市场监督管理部门会同自然资源、住房城乡建设、城市管理等部门论证通过后，方可设立。
临时农贸市场的使用期限不得超过两年；使用期满之日起三十日内，开办者应当自行拆除。使用期满后需要继续使用的，应当经原批准部门同意后，方可继续使用，但继续使用期限不得超过一年。
日数余量 · 「三十日内」
-/
def check_70c63090629f_11 := remaining .day 30
theorem rule_70c63090629f_11 (used : Nat) :
    (∃ r : Int, check_70c63090629f_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_70c63090629f_11 .day 29, check_70c63090629f_11 .day 30, check_70c63090629f_11 .day 31, check_70c63090629f_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第二十七条　市场开办者违反本条例第十条规定，擅自改变农贸市场土地用途的，由自然资源部门责令限期恢复。逾期不恢复的，责令交还土地，并处违法使用土地每平方米十元以上三十元以下罚款。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_70c63090629f_27 := inBand 1000 3000
theorem rule_70c63090629f_27 (fen : Nat) :
    check_70c63090629f_27 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_70c63090629f_27 999, check_70c63090629f_27 1000, check_70c63090629f_27 3000, check_70c63090629f_27 3001) =
    (false, true, true, false) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第二十八条　市场经营管理者违反本条例第十九条规定，有下列行为之一的，由市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款：
（一）市场基本设施损坏应当维修而未及时维修的；
（二）未在显著位置设置公示栏，公布应当公布的信息的；
（三）未按照农贸市场建设标准设置商品分类经营区域和市场摊位的；
（四）未设置合格的复检计量器具的；
（五）未定期开展市场内病媒生物防治工作的；
（六）未安装视频安防设施且有效运行或者保存视频监控数据不满六十日的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_70c63090629f_28 := inBand 100000 1000000
theorem rule_70c63090629f_28 (fen : Nat) :
    check_70c63090629f_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_70c63090629f_28 99999, check_70c63090629f_28 100000, check_70c63090629f_28 1000000, check_70c63090629f_28 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第二十九条　市场经营管理者违反本条例第十九条第三项规定，有下列行为之一的，由城市管理部门责令改正；拒不改正的，处五百元以上五千元以下罚款：
（一）未制止场内经营者超出摊（店）范围、占用公共通道经营的；
（二）未履行保洁义务，市场内存在乱挂乱吊、乱堆乱放、积水外溢、垃圾散落等情况的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_70c63090629f_29 := inBand 50000 500000
theorem rule_70c63090629f_29 (fen : Nat) :
    check_70c63090629f_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_70c63090629f_29 49999, check_70c63090629f_29 50000, check_70c63090629f_29 500000, check_70c63090629f_29 500001) =
    (false, true, true, false) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第三十二条　违反本条例第二十四条规定，擅自在农贸市场周边公共区域占道经营、摆摊设点的，由城市管理部门责令改正，拒不改正的，可以扣押经营物品及与违法行为有关的工具，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_70c63090629f_32 := inBand 10000 100000
theorem rule_70c63090629f_32 (fen : Nat) :
    check_70c63090629f_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_70c63090629f_32 9999, check_70c63090629f_32 10000, check_70c63090629f_32 100000, check_70c63090629f_32 100001) =
    (false, true, true, false) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第三十三条　市场开办者、市场经营管理者违反本条例第二十五条规定，在实施影响经营的市场升级改造、维修等行为时，未提前三十日告知场内经营者的，由市场监督管理部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_70c63090629f_33 := inBand 100000 1000000
theorem rule_70c63090629f_33 (fen : Nat) :
    check_70c63090629f_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_70c63090629f_33 99999, check_70c63090629f_33 100000, check_70c63090629f_33 1000000, check_70c63090629f_33 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文
第十五条　市、县（区）人民政府应当将在普查中发现并经专家论证认为具有保护价值且存在损毁危险的建筑物、构筑物确定为预先保护对象。
任何单位和个人发现有保护价值且存在损毁危险的建筑物、构筑物，可以向所在地住房城乡建设主管部门报告。住房城乡建设主管部门接到报告后，应当在两日内组织初步勘验，并出具勘验报告；经勘验认定有保护价值且存在损毁危险的，应当报告所在地的县（区）人民政府。县（区）人民政府应当在接到报告后的七日内组织调查和专家论证，经核实具有保护价值且存在损毁危险的，应当确定为预先保护对象并划定保护范围，同时采取预先保护措施。
县（区）人民政府应当在确定预先保护对象之日起两日内，向所有权人、使用人或者代管人发出预先保护通知，并告知乡（镇）人民政府、街道办事处派员到现场开展日常巡查和保护。所在地乡镇人民政府、街道办事处应当对预先保护对象及范围予以公告。
预先保护期由县（区）人民政府确定，最长不超过十二个月，逾期则预先保护自行失效。
预先保护范围为具有保护价值的建筑物、构筑物本身及必要的风貌协调区。
日数余量 · 「七日内」
-/
def check_cea88217bc4f_15 := remaining .day 7
theorem rule_cea88217bc4f_15 (used : Nat) :
    (∃ r : Int, check_cea88217bc4f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cea88217bc4f_15 .day 6, check_cea88217bc4f_15 .day 7, check_cea88217bc4f_15 .day 8, check_cea88217bc4f_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文
第四十二条　违反本条例第十六条第一款规定，损坏、拆除预先保护对象的，由城市管理主管部门责令停止违法行为、限期恢复原状或者采取补救措施；造成严重后果的，对单位并处一万元以上五万元以下的罚款，对个人并处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cea88217bc4f_42 := inBand 1000000 5000000
theorem rule_cea88217bc4f_42 (fen : Nat) :
    check_cea88217bc4f_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cea88217bc4f_42 999999, check_cea88217bc4f_42 1000000, check_cea88217bc4f_42 5000000, check_cea88217bc4f_42 5000001) =
    (false, true, true, false) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文
第四十四条　违反本条例第三十六条第四款规定，损坏或者擅自迁移、拆除历史建筑的，由城市管理主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处十万元以上二十万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_cea88217bc4f_44 := inBand 10000000 20000000
theorem rule_cea88217bc4f_44 (fen : Nat) :
    check_cea88217bc4f_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_cea88217bc4f_44 9999999, check_cea88217bc4f_44 10000000, check_cea88217bc4f_44 20000000, check_cea88217bc4f_44 20000001) =
    (false, true, true, false) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文
第四十五条　违反本条例第三十七条规定，未经住房城乡建设主管部门会同同级文物行政主管部门批准，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由城市管理主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上五万元以下的罚款，对个人并处一千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cea88217bc4f_45 := inBand 1000000 5000000
theorem rule_cea88217bc4f_45 (fen : Nat) :
    check_cea88217bc4f_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cea88217bc4f_45 999999, check_cea88217bc4f_45 1000000, check_cea88217bc4f_45 5000000, check_cea88217bc4f_45 5000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第七条　个人饲养犬只的，每户不得超过二只。饲养的犬只生育幼犬的，养犬人应当自幼犬出生之日起九十日内，自行妥善处理超过限养数量的犬只。
禁止饲养烈性犬等危险犬只。危险犬只的品种名录和标准，由市公安机关会同农业农村、城市管理部门确定并向社会公布。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_70207eab974d_7 := remaining .day 90
theorem rule_70207eab974d_7 (used : Nat) :
    (∃ r : Int, check_70207eab974d_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_70207eab974d_7 .day 89, check_70207eab974d_7 .day 90, check_70207eab974d_7 .day 91, check_70207eab974d_7 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第九条　本市依法对饲养的犬只实施狂犬病全面免疫。养犬人应当在以下期限内，为犬只免疫接种狂犬病疫苗，取得犬只狂犬病免疫证明：
（一）幼犬自出生满九十日起十五日内；
（二）已经免疫的犬只在免疫有效期届满前；
（三）其他未实施狂犬病免疫接种的犬只，自养犬人取得犬只之日起十五日内。
县（区）农业农村部门应当按照合理布局、方便接种的原则设置狂犬病免疫点，并向社会公布。
日数余量 · 「自养犬人取得犬只之日起十五日内」
-/
def check_70207eab974d_9 := remaining .day 15
theorem rule_70207eab974d_9 (used : Nat) :
    (∃ r : Int, check_70207eab974d_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_70207eab974d_9 .day 14, check_70207eab974d_9 .day 15, check_70207eab974d_9 .day 16, check_70207eab974d_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第十条　养犬人应当在取得犬只狂犬病免疫证明之日起十五日内向所在县（区）公安机关申请办理养犬登记。对符合条件的，予以登记并发放养犬登记证和犬只标识牌；对不符合条件的，不予登记并书面说明理由。
养犬人因违反本规定两年内累计受到行政处罚三次以上或者放任犬只伤害他人的，三年内不予办理养犬登记。
养犬登记证、犬只标识牌损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内申请补办。
日数余量 · 「自损毁或者遗失之日起十五日内」
-/
def check_70207eab974d_10 := remaining .day 15
theorem rule_70207eab974d_10 (used : Nat) :
    (∃ r : Int, check_70207eab974d_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_70207eab974d_10 .day 14, check_70207eab974d_10 .day 15, check_70207eab974d_10 .day 16, check_70207eab974d_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第十一条　申请养犬登记的，应当符合下列条件：
（一）个人养犬的，具有完全民事行为能力，且在本市有固定居所；
（二）单位养犬的，有文物场所、仓库、施工场地等看护需求或者其他合理用途，配置犬笼、犬舍、围墙等圈养设施，配备管理人员看管犬只；
（三）所养犬只符合规定的数量和品种，并取得有效的犬只狂犬病免疫证明。
全部条件 · 「申请养犬登记的，应当符合下列条件：」
-/
def check_70207eab974d_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_70207eab974d_11 (x1 x2 x3 : Bool) :
    check_70207eab974d_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_70207eab974d_11, and_assoc]
example : (check_70207eab974d_11 true true true, check_70207eab974d_11 true true false, check_70207eab974d_11 false true true) =
    (true, false, false) := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第十三条　养犬登记证有效期根据犬只狂犬病免疫有效期确定。有效期满需继续饲养犬只的，养犬人应当在有效期届满前三十日内申请办理延续登记。未办理的，注销养犬登记证。
有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，申请办理变更或者注销登记：
（一）养犬人、养犬场所发生变更；
（二）将犬只转让、赠与他人或者送交犬只收容救助场所；
（三）犬只死亡、失踪；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，申请办理变更或者注销登记：」
-/
def check_70207eab974d_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_70207eab974d_13 (x1 x2 x3 x4 : Bool) :
    check_70207eab974d_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_70207eab974d_13, and_assoc]
example : (check_70207eab974d_13 false false false false, check_70207eab974d_13 false false false true, check_70207eab974d_13 true false false false) =
    (false, true, true) := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第二十三条　违反本规定第十六条第一项规定，放任犬只自行出户的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_70207eab974d_23 := inBand 20000 50000
theorem rule_70207eab974d_23 (fen : Nat) :
    check_70207eab974d_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_70207eab974d_23 19999, check_70207eab974d_23 20000, check_70207eab974d_23 50000, check_70207eab974d_23 50001) =
    (false, true, true, false) := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第二十四条　违反本规定第十七条规定，有下列行为之一的，由公安机关责令改正，处以警告，或者处一百元以上五百元以下罚款：
（一）未为犬只佩戴犬只标识牌；
（二）未由完全民事行为能力人使用长度不超过1.5米的犬绳（链）牵领；
（三）在公共楼道、电梯等狭窄空间或者人员密集场所未采取收紧犬绳（链）并为犬只佩戴嘴套或者将犬只装入犬笼（袋）等安全措施。
任一情形 · 「违反本规定第十七条规定，有下列行为之一的，由公安机关责令改正，处以警告，或者处一百元以上五百元以下罚款：」
-/
def check_70207eab974d_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_70207eab974d_24 (x1 x2 x3 : Bool) :
    check_70207eab974d_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_70207eab974d_24, and_assoc]
example : (check_70207eab974d_24 false false false, check_70207eab974d_24 false false true, check_70207eab974d_24 true false false) =
    (false, true, true) := by decide

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文
第二十五条　违反本规定第十八条第一款规定，携带犬只进入禁入区域、场所的，由公安机关责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_70207eab974d_25 := inBand 10000 50000
theorem rule_70207eab974d_25 (fen : Nat) :
    check_70207eab974d_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_70207eab974d_25 9999, check_70207eab974d_25 10000, check_70207eab974d_25 50000, check_70207eab974d_25 50001) =
    (false, true, true, false) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第十八条　管线单位应当按照地下管线年度建设计划组织实施地下管线建设。未列入地下管线年度建设计划的，不得开工建设。
因地下管线应急抢修等原因实施的地下管线工程，不能纳入地下管线年度建设计划管理的，建设单位应当在工程完工后五个工作日内书面报告城市管理主管部门。
工作日数余量 · 「五个工作日内」
-/
def check_aff1c7d77bbf_18 := remaining .workday 5
theorem rule_aff1c7d77bbf_18 (used : Nat) :
    (∃ r : Int, check_aff1c7d77bbf_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_aff1c7d77bbf_18 .workday 4, check_aff1c7d77bbf_18 .workday 5, check_aff1c7d77bbf_18 .workday 6, check_aff1c7d77bbf_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第三十五条　禁止下列危及地下管线安全的行为：
（一）违法压占地下管线及其养护通道进行建设；
（二）擅自移动、覆盖、涂改、拆除或者损坏地下管线设施的相关标识和示踪装置；
（三）在地下管线保护范围内倾倒垃圾，排放污水、施工浊水、腐蚀性液体、气体，堆放易燃、易爆、有腐蚀性的物质，种植深根性植物；
（四）违法挪移、改装、接驳或者损坏地下管线；
（五）法律、法规规定的其他行为。
禁止行为 · 「禁止下列危及地下管线安全的行为：」
-/
def check_aff1c7d77bbf_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_aff1c7d77bbf_35 (x1 x2 x3 x4 x5 : Bool) :
    check_aff1c7d77bbf_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_aff1c7d77bbf_35, and_assoc]
example : (check_aff1c7d77bbf_35 false false false false false, check_aff1c7d77bbf_35 false false false false true, check_aff1c7d77bbf_35 true false false false false) =
    (false, true, true) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第四十二条　违反本条例第十五条规定，地下管线工程建设单位未经竣工测量将地下管线工程覆土，致使无法进行竣工测量的，由城市管理主管部门处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_aff1c7d77bbf_42 := inBand 200000 2000000
theorem rule_aff1c7d77bbf_42 (fen : Nat) :
    check_aff1c7d77bbf_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_aff1c7d77bbf_42 199999, check_aff1c7d77bbf_42 200000, check_aff1c7d77bbf_42 2000000, check_aff1c7d77bbf_42 2000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第四十三条　违反本条例第二十六条第一项规定，地下管线工程建设单位未向地下管线工程设计、施工单位提供地下管线现状资料的，由城市管理主管部门责令限期改正；逾期未改正的，处二千元以上二万元以下的罚款。
违反本条例第二十六条第四项规定，地下管线工程建设单位未与既有管线单位签订保护协议，制定并落实既有地下管线保护措施的，由城市管理主管部门责令限期改正；逾期未改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_aff1c7d77bbf_43 := inBand 200000 2000000
theorem rule_aff1c7d77bbf_43 (fen : Nat) :
    check_aff1c7d77bbf_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_aff1c7d77bbf_43 199999, check_aff1c7d77bbf_43 200000, check_aff1c7d77bbf_43 2000000, check_aff1c7d77bbf_43 2000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第四十四条　违反本条例第二十七条第一项、第二项、第四项规定，地下管线工程施工单位未履行相应职责的，由城市管理主管部门责令限期改正，可以处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_aff1c7d77bbf_44 := inBand 2000000 5000000
theorem rule_aff1c7d77bbf_44 (fen : Nat) :
    check_aff1c7d77bbf_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_aff1c7d77bbf_44 1999999, check_aff1c7d77bbf_44 2000000, check_aff1c7d77bbf_44 5000000, check_aff1c7d77bbf_44 5000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第四十五条　违反本条例第三十一条第二项、第三项规定，管线单位未履行相应职责的，由城市管理主管部门责令限期改正，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_aff1c7d77bbf_45 := inBand 2000000 5000000
theorem rule_aff1c7d77bbf_45 (fen : Nat) :
    check_aff1c7d77bbf_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_aff1c7d77bbf_45 1999999, check_aff1c7d77bbf_45 2000000, check_aff1c7d77bbf_45 5000000, check_aff1c7d77bbf_45 5000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第四十六条　违反本条例第三十四条第二款规定，管线单位未及时拆除废弃地下管线消除安全隐患的，由城市管理主管部门责令限期改正；逾期未改正的，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_aff1c7d77bbf_46 := inBand 2000000 5000000
theorem rule_aff1c7d77bbf_46 (fen : Nat) :
    check_aff1c7d77bbf_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_aff1c7d77bbf_46 1999999, check_aff1c7d77bbf_46 2000000, check_aff1c7d77bbf_46 5000000, check_aff1c7d77bbf_46 5000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第四十八条　违反本条例第三十八条第二款规定，管线单位未按照规定向城建档案管理主管部门报送变化信息且未移交相关资料的，由城市管理主管部门责令改正，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_aff1c7d77bbf_48 := inBand 500000 1000000
theorem rule_aff1c7d77bbf_48 (fen : Nat) :
    check_aff1c7d77bbf_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_aff1c7d77bbf_48 499999, check_aff1c7d77bbf_48 500000, check_aff1c7d77bbf_48 1000000, check_aff1c7d77bbf_48 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第五十一条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_aff1c7d77bbf_51 := reached 20231101
theorem rule_aff1c7d77bbf_51 (d : Nat) (h : check_aff1c7d77bbf_51 d) (later : Nat) (le : d ≤ later) :
    check_aff1c7d77bbf_51 later := reached_later h le
example : ¬ check_aff1c7d77bbf_51 20231031 ∧ check_aff1c7d77bbf_51 20231101 := by
  unfold check_aff1c7d77bbf_51 reached
  decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第二十三条　任何单位和个人不得擅自砍伐城市树木，但法律、法规另有规定的除外。有下列情形之一，且无移植价值的树木，经城市绿化行政主管部门批准后可以砍伐，但应当按照国家有关规定补植树木或者采取其他补救措施：
（一）已经死亡的；
（二）发生检疫性病虫害或者其他严重病虫害的；
（三）城市建设或者城市基础设施维护需要的；
（四）严重影响居住采光、居住安全的；
（五）对人身安全、交通安全或者公共设施运行安全构成威胁的；
（六）法律、法规规定的其他情形。
在应对自然灾害、突发事件、抢险救灾时需要砍伐城市树木的，有关部门或者单位可以先行砍伐树木，但应当在险情排除后五个工作日内补办相关手续。
工作日数余量 · 「五个工作日内」
-/
def check_0905b5692c5c_23 := remaining .workday 5
theorem rule_0905b5692c5c_23 (used : Nat) :
    (∃ r : Int, check_0905b5692c5c_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0905b5692c5c_23 .workday 4, check_0905b5692c5c_23 .workday 5, check_0905b5692c5c_23 .workday 6, check_0905b5692c5c_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第二十九条　禁止下列损坏城市绿化和绿化设施的行为：
（一）损坏树木花草、绿篱和草坪；
（二）在城市绿地内硬化地面、打砖、挖坑、采石、取土或者焚烧物料；
（三）在城市绿地内停放车辆、堆放杂物、排放污水或者倾倒废弃物；
（四）围圈树木；
（五）损坏树木支架、绿化带栏杆和绿化供排水等设施；
（六）其他损坏城市绿化以及绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化和绿化设施的行为：」
-/
def check_0905b5692c5c_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0905b5692c5c_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0905b5692c5c_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0905b5692c5c_29, and_assoc]
example : (check_0905b5692c5c_29 false false false false false false, check_0905b5692c5c_29 false false false false false true, check_0905b5692c5c_29 true false false false false false) =
    (false, true, true) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第三十二条　任何单位和个人都有权对破坏绿化的行为进行制止、投诉和举报。
城市绿化行政主管部门应当向社会公布统一受理投诉、举报的电话、信箱或者电子邮件地址。城市绿化行政主管部门接到投诉、举报后应当调查处理，并在受理之日起十五日内将处理情况书面答复投诉人、举报人。
日数余量 · 「十五日内」
-/
def check_0905b5692c5c_32 := remaining .day 15
theorem rule_0905b5692c5c_32 (used : Nat) :
    (∃ r : Int, check_0905b5692c5c_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0905b5692c5c_32 .day 14, check_0905b5692c5c_32 .day 15, check_0905b5692c5c_32 .day 16, check_0905b5692c5c_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第三十四条　违反本条例第二十条第二项至第四项规定，绿地养护责任人未履行养护责任或者养护不当造成绿地严重损害的，由城市绿化行政主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_0905b5692c5c_34 := inBand 200000 1000000
theorem rule_0905b5692c5c_34 (fen : Nat) :
    check_0905b5692c5c_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0905b5692c5c_34 199999, check_0905b5692c5c_34 200000, check_0905b5692c5c_34 1000000, check_0905b5692c5c_34 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第三十五条　违反城市绿化规划建设管理规定，有下列行为之一的，由城市绿化行政主管部门予以处罚：
（一）违反本条例第十一条规定，建设工程项目绿地率达不到规定标准的，责令限期改正；逾期仍达不到规定或者批准标准的，按相差面积所在区域基准地价的三倍以上五倍以下处以罚款；
（二）违反本条例第二十一条第一款规定，擅自改变城市绿化用地性质的，责令限期改正，并按每平方米二百元以上五百元以下处以罚款；
（三）违反本条例第二十二条规定，未经批准或者超越批准期限占用城市绿地的，责令限期退还、恢复原状，可以按照占用的绿地面积处每平方米三百元以上六百元以下罚款；造成损失的，应当依法承担赔偿责任；
（四）违反本条例第二十三条规定，擅自砍伐城市树木的，责令停止侵害，可以并处五百元以上五千元以下罚款；造成损失的，应当依法承担赔偿责任。
任一情形 · 「违反城市绿化规划建设管理规定，有下列行为之一的，由城市绿化行政主管部门予以处罚：」
-/
def check_0905b5692c5c_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0905b5692c5c_35 (x1 x2 x3 x4 : Bool) :
    check_0905b5692c5c_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0905b5692c5c_35, and_assoc]
example : (check_0905b5692c5c_35 false false false false, check_0905b5692c5c_35 false false false true, check_0905b5692c5c_35 true false false false) =
    (false, true, true) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第三十九条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_0905b5692c5c_39 := reached 20210301
theorem rule_0905b5692c5c_39 (d : Nat) (h : check_0905b5692c5c_39 d) (later : Nat) (le : d ≤ later) :
    check_0905b5692c5c_39 later := reached_later h le
example : ¬ check_0905b5692c5c_39 20210228 ∧ check_0905b5692c5c_39 20210301 := by
  unfold check_0905b5692c5c_39 reached
  decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文
第八条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用；
（三）在国家机关、文物保护单位、风景名胜区等的建筑控制地带设置；
（四）妨碍生产或者人民生活，损害市容市貌；
（五）在市、县（区）人民政府禁止设置户外广告的区域设置。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_dbce7bd39cdd_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dbce7bd39cdd_8 (x1 x2 x3 x4 x5 : Bool) :
    check_dbce7bd39cdd_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dbce7bd39cdd_8, and_assoc]
example : (check_dbce7bd39cdd_8 false false false false false, check_dbce7bd39cdd_8 false false false false true, check_dbce7bd39cdd_8 true false false false false) =
    (false, true, true) := by decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文
第十一条　城市管理主管部门自受理设置大型户外广告申请之日起，对符合条件的，应当在十个工作日内予以许可，并核发大型户外广告设置许可；对不符合条件的，不予许可，并书面告知理由。
因举办文化、旅游、体育、公益活动或者商品交易会、展销会、开业庆典等活动，需要设置临时大型户外广告的，设置人应当在活动举办五个工作日前，向活动所在地的城市管理主管部门提出申请。城市管理主管部门应当在收到申请之日起三个工作日内作出许可或者不予许可的决定。
工作日数余量 · 「十个工作日内」
-/
def check_dbce7bd39cdd_11 := remaining .workday 10
theorem rule_dbce7bd39cdd_11 (used : Nat) :
    (∃ r : Int, check_dbce7bd39cdd_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_dbce7bd39cdd_11 .workday 9, check_dbce7bd39cdd_11 .workday 10, check_dbce7bd39cdd_11 .workday 11, check_dbce7bd39cdd_11 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文
第十六条　违反本条例第八条规定设置户外广告的，由城市管理主管部门处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_dbce7bd39cdd_16 := inBand 100000 1000000
theorem rule_dbce7bd39cdd_16 (fen : Nat) :
    check_dbce7bd39cdd_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_dbce7bd39cdd_16 99999, check_dbce7bd39cdd_16 100000, check_dbce7bd39cdd_16 1000000, check_dbce7bd39cdd_16 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文
第十七条　违反本条例第十条第一款规定，未经许可擅自设置大型户外广告（含临时大型户外广告）的，由城市管理主管部门责令其停止违法行为，限期拆除、清理或者采取其他补救措施，并可处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_dbce7bd39cdd_17 := inBand 100000 1000000
theorem rule_dbce7bd39cdd_17 (fen : Nat) :
    check_dbce7bd39cdd_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_dbce7bd39cdd_17 99999, check_dbce7bd39cdd_17 100000, check_dbce7bd39cdd_17 1000000, check_dbce7bd39cdd_17 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文
第十八条　违反本条例第十二条第二款、第三款规定，设置人未在规定期限内拆除、清理大型户外广告、临时大型户外广告的，由城市管理主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_dbce7bd39cdd_18 := inBand 50000 500000
theorem rule_dbce7bd39cdd_18 (fen : Nat) :
    check_dbce7bd39cdd_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_dbce7bd39cdd_18 49999, check_dbce7bd39cdd_18 50000, check_dbce7bd39cdd_18 500000, check_dbce7bd39cdd_18 500001) =
    (false, true, true, false) := by decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文
第十九条　本条例自2025年2月1日起施行。
施行日 · 「本条例自2025年2月1日起施行。」
-/
def check_dbce7bd39cdd_19 := reached 20250201
theorem rule_dbce7bd39cdd_19 (d : Nat) (h : check_dbce7bd39cdd_19 d) (later : Nat) (le : d ≤ later) :
    check_dbce7bd39cdd_19 later := reached_later h le
example : ¬ check_dbce7bd39cdd_19 20250131 ∧ check_dbce7bd39cdd_19 20250201 := by
  unfold check_dbce7bd39cdd_19 reached
  decide

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文
第二十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_611785c54e3e_25 := reached 20260101
theorem rule_611785c54e3e_25 (d : Nat) (h : check_611785c54e3e_25 d) (later : Nat) (le : d ≤ later) :
    check_611785c54e3e_25 later := reached_later h le
example : ¬ check_611785c54e3e_25 20251231 ∧ check_611785c54e3e_25 20260101 := by
  unfold check_611785c54e3e_25 reached
  decide

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文
第二十六条　本条例自2023年10月15日起施行。
施行日 · 「本条例自2023年10月15日起施行。」
-/
def check_40c11a770837_26 := reached 20231015
theorem rule_40c11a770837_26 (d : Nat) (h : check_40c11a770837_26 d) (later : Nat) (le : d ≤ later) :
    check_40c11a770837_26 later := reached_later h le
example : ¬ check_40c11a770837_26 20231014 ∧ check_40c11a770837_26 20231015 := by
  unfold check_40c11a770837_26 reached
  decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文
第三十五条　向常务委员会提出的法规案，先交有关的专门委员会审议的，有关的专门委员会应当在交办之日起六十日内完成审议，并提出报告。
审议报告的内容应当包括制定该法规的必要性，法规草案的可行性，有关方面在主要问题上的不同意见，有无执法主体和职责权限划分等未能协调一致的问题，有无需要研究的重大问题，本委员会对法规案是否列入常务委员会会议议程的意见。
日数余量 · 「六十日内」
-/
def check_89df44f09412_35 := remaining .day 60
theorem rule_89df44f09412_35 (used : Nat) :
    (∃ r : Int, check_89df44f09412_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_89df44f09412_35 .day 59, check_89df44f09412_35 .day 60, check_89df44f09412_35 .day 61, check_89df44f09412_35 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文
第六十四条　地方性法规明确要求有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自地方性法规施行之日起一年内作出规定，并将配套规定自公布之日起三十日内报市人民代表大会常务委员会备案。地方性法规对配套的具体规定制定期限另有规定的，从其规定。有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
日数余量 · 「自公布之日起三十日内」
-/
def check_89df44f09412_64 := remaining .day 30
theorem rule_89df44f09412_64 (used : Nat) :
    (∃ r : Int, check_89df44f09412_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_89df44f09412_64 .day 29, check_89df44f09412_64 .day 30, check_89df44f09412_64 .day 31, check_89df44f09412_64 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文
第十条　相关单位及个人应当遵守下列规定：
（一）对未取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的在建工程项目，经防控查处机关书面告知后，供水、供电、运输建筑垃圾、出售预拌混凝土等相关单位及个人不得提供服务；依法无需取得相关许可证的，不适用本项规定。
（二）对未按照建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的规定进行建设的在建工程项目，防控查处机关应当书面告知供水、供电、运输建筑垃圾、出售预拌混凝土等相关单位及个人，相关单位及个人应当在三个工作日内停止服务。
（三）施工单位不得为没有取得或者违反建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的建设工程施工。
（四）不得将没有规划许可证或者不动产登记证明的建筑物、构筑物作为生产经营场所使用。
工作日数余量 · 「三个工作日内」
-/
def check_feb7e2f8412a_10 := remaining .workday 3
theorem rule_feb7e2f8412a_10 (used : Nat) :
    (∃ r : Int, check_feb7e2f8412a_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_feb7e2f8412a_10 .workday 2, check_feb7e2f8412a_10 .workday 3, check_feb7e2f8412a_10 .workday 4, check_feb7e2f8412a_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文
第十九条　违反本条例第十条规定，供水、供电、运输建筑垃圾、出售预拌混凝土等相关单位及个人为违法建设提供服务的，由防控查处机关对单位处一万元以上三万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_feb7e2f8412a_19 := inBand 1000000 3000000
theorem rule_feb7e2f8412a_19 (fen : Nat) :
    check_feb7e2f8412a_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_feb7e2f8412a_19 999999, check_feb7e2f8412a_19 1000000, check_feb7e2f8412a_19 3000000, check_feb7e2f8412a_19 3000001) =
    (false, true, true, false) := by decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文
第二十条　违反本条例第十条规定，施工单位承接违法建设项目施工的，由防控查处机关会同同级住房和城乡建设部门给予警告，没收违法所得；情节严重的，可以责令停业整顿、降低资质等级，并处十万元以上三十万元以下罚款，对直接责任人员给予警告，并处五千元以上五万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_feb7e2f8412a_20 := inBand 10000000 30000000
theorem rule_feb7e2f8412a_20 (fen : Nat) :
    check_feb7e2f8412a_20 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_feb7e2f8412a_20 9999999, check_feb7e2f8412a_20 10000000, check_feb7e2f8412a_20 30000000, check_feb7e2f8412a_20 30000001) =
    (false, true, true, false) := by decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文
第二十一条　违反本条例第十条规定，自用或者向他人提供违法建筑物、构筑物作为生产经营场所的，由防控查处机关责令改正，没收违法所得，并处五千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款。承租人明知没有规划许可证或者不动产登记证明的建筑物、构筑物仍使用该场所作为生产经营场所的，由防控查处机关责令改正，没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_feb7e2f8412a_21 := inBand 500000 2000000
theorem rule_feb7e2f8412a_21 (fen : Nat) :
    check_feb7e2f8412a_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_feb7e2f8412a_21 499999, check_feb7e2f8412a_21 500000, check_feb7e2f8412a_21 2000000, check_feb7e2f8412a_21 2000001) =
    (false, true, true, false) := by decide

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文
第十八条　在禁止燃放烟花爆竹的区域、地点、时间之外燃放烟花爆竹，应当按照燃放说明正确、安全燃放，不得有下列行为：
（一）向行人、车辆、建（构）筑物、动植物、人员密集场所、地下管网投掷点燃的烟花爆竹；
（二）在建（构）筑物内和公共走廊、楼梯、阳台、屋顶燃放烟花爆竹；
（三）妨碍行人、车辆安全通行和影响交通秩序；
（四）采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
禁止行为 · 「在禁止燃放烟花爆竹的区域、地点、时间之外燃放烟花爆竹，应当按照燃放说明正确、安全燃放，不得有下列行为：」
-/
def check_e6f6df3e5137_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e6f6df3e5137_18 (x1 x2 x3 x4 : Bool) :
    check_e6f6df3e5137_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e6f6df3e5137_18, and_assoc]
example : (check_e6f6df3e5137_18 false false false false, check_e6f6df3e5137_18 false false false true, check_e6f6df3e5137_18 true false false false) =
    (false, true, true) := by decide

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文
第二十六条　违反本条例第八条、第九条、第十条、第十一条、第十四条、第十八条规定，在禁止燃放烟花爆竹的区域、地点、时间燃放烟花爆竹的，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由市、县（区）人民政府公安部门责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e6f6df3e5137_26 := inBand 10000 50000
theorem rule_e6f6df3e5137_26 (fen : Nat) :
    check_e6f6df3e5137_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e6f6df3e5137_26 9999, check_e6f6df3e5137_26 10000, check_e6f6df3e5137_26 50000, check_e6f6df3e5137_26 50001) =
    (false, true, true, false) := by decide

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文
第二十八条　违反本条例第二十三条规定，在禁止燃放烟花爆竹的区域、地点或者时间，提供庆典、宴席、殡仪等服务的经营者为服务对象提供烟花爆竹燃放服务的，由市、县（区）人民政府公安部门责令停止违法行为，对提供烟花爆竹燃放服务的经营者处五百元以上二千元以下罚款；对未履行劝阻或者报告义务，并发生燃放烟花爆竹行为的，由市、县（区）人民政府公安部门予以警告，可以处一百元以上三百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e6f6df3e5137_28 := inBand 50000 200000
theorem rule_e6f6df3e5137_28 (fen : Nat) :
    check_e6f6df3e5137_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e6f6df3e5137_28 49999, check_e6f6df3e5137_28 50000, check_e6f6df3e5137_28 200000, check_e6f6df3e5137_28 200001) =
    (false, true, true, false) := by decide

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文
第三十条　本条例自2023年12月15日起施行。
施行日 · 「本条例自2023年12月15日起施行。」
-/
def check_e6f6df3e5137_30 := reached 20231215
theorem rule_e6f6df3e5137_30 (d : Nat) (h : check_e6f6df3e5137_30 d) (later : Nat) (le : d ≤ later) :
    check_e6f6df3e5137_30 later := reached_later h le
example : ¬ check_e6f6df3e5137_30 20231214 ∧ check_e6f6df3e5137_30 20231215 := by
  unfold check_e6f6df3e5137_30 reached
  decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第十七条　古镇保护范围内禁止下列行为：
（一）擅自挖掘、围填、覆盖、堵截河道或者池塘；
（二）擅自新建、改建、扩建建筑物、构筑物或者其他设施；
（三）拆除、损毁历史建筑物、历史构筑物；
（四）擅自拆除、故意损毁历史建筑物、构筑物中的门、窗、牌、匾、坊以及其他装饰构件；擅自改变历史建筑物、构筑物的外墙立面风貌，破墙添窗、开门；
（五）在历史建筑物、历史构筑物上刻划、涂污；
（六）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾、秸杆以及其他产生有毒有害烟尘和恶臭气体的物质；
（七）在街道、巷道倾倒渣土、垃圾，排放污水，堆放杂物，丢弃畜禽尸体；
（八）向水井、沟渠、池塘、河流等水体直接排放畜禽养殖粪便、污水，丢弃畜禽尸体，倾倒其他废弃物；
（九）在河道内使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
（十）燃放烟花爆竹和孔明灯；
（十一）其他有损古镇保护的行为。
禁止行为 · 「古镇保护范围内禁止下列行为：」
-/
def check_ce885d2d1320_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_ce885d2d1320_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_ce885d2d1320_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_ce885d2d1320_17, and_assoc]
example : (check_ce885d2d1320_17 false false false false false false false false false false false, check_ce885d2d1320_17 false false false false false false false false false false true, check_ce885d2d1320_17 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第三十条　违反本条例第九条第二款规定，擅自设置、移动、涂改或者损毁保护标志标识的，由市人民政府城乡规划主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ce885d2d1320_30 := inBand 1000000 5000000
theorem rule_ce885d2d1320_30 (fen : Nat) :
    check_ce885d2d1320_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ce885d2d1320_30 999999, check_ce885d2d1320_30 1000000, check_ce885d2d1320_30 5000000, check_ce885d2d1320_30 5000001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第三十一条　违反本条例第十五条第二款规定，在非指定地点倾倒、抛撒或者堆放建筑垃圾的，由黄姚镇人民政府责令限期改正；逾期未改正的，对单位处一千元以上一万元以下罚款，对个人处二十元以上二百元以下罚款；情节严重的，对单位处一万元以上五万元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ce885d2d1320_31 := inBand 100000 1000000
theorem rule_ce885d2d1320_31 (fen : Nat) :
    check_ce885d2d1320_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ce885d2d1320_31 99999, check_ce885d2d1320_31 100000, check_ce885d2d1320_31 1000000, check_ce885d2d1320_31 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第三十二条　违反本条例第十七条第一项、第四项规定，在古镇保护区范围内擅自围填、覆盖、堵截河道或者池塘，擅自拆除、故意损毁历史建筑物、构筑物中的门、窗、牌、匾、坊以及其他装饰构件，改变历史建筑物、构筑物的外墙立面风貌，破墙添窗、开门的，由市人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，可以委托有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_ce885d2d1320_32 := inBand 5000000 10000000
theorem rule_ce885d2d1320_32 (fen : Nat) :
    check_ce885d2d1320_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ce885d2d1320_32 4999999, check_ce885d2d1320_32 5000000, check_ce885d2d1320_32 10000000, check_ce885d2d1320_32 10000001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第三十三条　违反本条例第十七条第二项规定，在核心保护区擅自新建、改建、扩建建筑物的，由古镇管理机构责令停止建设，限期拆除，并处五十万元以上一百万元以下罚款。在核心保护区擅自新建、改建、扩建构筑物或者其他设施以及在建设控制地带、环境协调区擅自新建、改建、扩建建筑物、构筑物或者其他设施的，由古镇管理机构责令停止建设，限期拆除，对单位并处二十万元以上五十万元以下罚款，对个人并处二万元以上五万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_ce885d2d1320_33 := inBand 50000000 100000000
theorem rule_ce885d2d1320_33 (fen : Nat) :
    check_ce885d2d1320_33 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_ce885d2d1320_33 49999999, check_ce885d2d1320_33 50000000, check_ce885d2d1320_33 100000000, check_ce885d2d1320_33 100000001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第三十五条　违反本条例第十七条第七项规定，在街道、巷道倾倒渣土、垃圾，排放污水，堆放杂物，丢弃畜禽尸体的，由黄姚镇人民政府给予警告，并责令限期改正；逾期未改正的，对单位处五十元以上五百元以下罚款，对个人处五十元以下罚款；多次有上述行为的，对单位处五百元以上五千元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ce885d2d1320_35 := inBand 5000 50000
theorem rule_ce885d2d1320_35 (fen : Nat) :
    check_ce885d2d1320_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ce885d2d1320_35 4999, check_ce885d2d1320_35 5000, check_ce885d2d1320_35 50000, check_ce885d2d1320_35 50001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第三十七条　违反本条例第十七条第九项规定，在河道内使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞的，由昭平县人民政府渔业行政主管部门没收渔获物和违法所得，并处二千元以上一万元以下罚款。
违反本条例第十七条第十项规定，在核心保护区范围内燃放烟花爆竹的，由当地公安机关责令停止燃放，处一百元以上五百元以下罚款；在保护区范围内燃放孔明灯的，由当地公安消防机构处警告或五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_ce885d2d1320_37 := inBand 200000 1000000
theorem rule_ce885d2d1320_37 (fen : Nat) :
    check_ce885d2d1320_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ce885d2d1320_37 199999, check_ce885d2d1320_37 200000, check_ce885d2d1320_37 1000000, check_ce885d2d1320_37 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第三十八条　违反本条例第十八条规定，在核心保护区放养家禽家畜的，由古镇管理机构责令其限期处理，逾期不处理的予以没收，并可处以五十元以上五百元以下罚款。
在核心保护区范围放养犬只的，由当地公安机关责令其限期处理，并处一百元以上五百元以下罚款；逾期不处理的，没收犬只。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ce885d2d1320_38 := inBand 5000 50000
theorem rule_ce885d2d1320_38 (fen : Nat) :
    check_ce885d2d1320_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ce885d2d1320_38 4999, check_ce885d2d1320_38 5000, check_ce885d2d1320_38 50000, check_ce885d2d1320_38 50001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第三十九条　违反本条例第二十一条第二款规定，擅自张贴布告、通告、墙报、标语和海报等宣传品的，由古镇管理机构责令限期改正违法行为，采取补救措施；拒不改正的，并处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_ce885d2d1320_39 := inBand 5000 10000
theorem rule_ce885d2d1320_39 (fen : Nat) :
    check_ce885d2d1320_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_ce885d2d1320_39 4999, check_ce885d2d1320_39 5000, check_ce885d2d1320_39 10000, check_ce885d2d1320_39 10001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第四十条　违反本条例第二十二条第二项、第三项、第四项、第五项规定，在核心保护区的建筑物顶部、阳台、平台外走廊及窗外堆放、吊挂有碍市容的物品，在建筑物临街面超出建筑物墙体设置安全网或者吊挂物品，擅自设置遮雨（阳）棚（伞），擅自在街道、巷道进行露天餐饮、商品摆卖等占道经营活动的，由古镇管理机构责令改正违法行为，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_ce885d2d1320_40 := inBand 5000 20000
theorem rule_ce885d2d1320_40 (fen : Nat) :
    check_ce885d2d1320_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ce885d2d1320_40 4999, check_ce885d2d1320_40 5000, check_ce885d2d1320_40 20000, check_ce885d2d1320_40 20001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第四十二条　古镇保护与管理有关职能部门的工作人员违反本条例规定，有下列情形之一的，依法给予处分：
（一）擅自调整、改变或者拒不执行经批准的保护规划和保护详细规划的；
（二）不依法履行相关审批职责的；
（三）不依法履行古镇保护和监管职责的；
（四）不依法查处破坏古镇行为的；
（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「古镇保护与管理有关职能部门的工作人员违反本条例规定，有下列情形之一的，依法给予处分：」
-/
def check_ce885d2d1320_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce885d2d1320_42 (x1 x2 x3 x4 x5 : Bool) :
    check_ce885d2d1320_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce885d2d1320_42, and_assoc]
example : (check_ce885d2d1320_42 false false false false false, check_ce885d2d1320_42 false false false false true, check_ce885d2d1320_42 true false false false false) =
    (false, true, true) := by decide

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文
第十九条　本规定自2025年8月1日起施行。
施行日 · 「本规定自2025年8月1日起施行。」
-/
def check_9547c38a30c2_19 := reached 20250801
theorem rule_9547c38a30c2_19 (d : Nat) (h : check_9547c38a30c2_19 d) (later : Nat) (le : d ≤ later) :
    check_9547c38a30c2_19 later := reached_later h le
example : ¬ check_9547c38a30c2_19 20250731 ∧ check_9547c38a30c2_19 20250801 := by
  unfold check_9547c38a30c2_19 reached
  decide

end LocalLaw.Supplement
