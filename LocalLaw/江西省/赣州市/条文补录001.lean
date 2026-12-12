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

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文
第四十条　违反本条例规定，破坏已公布为不可移动文物的赣南客家围屋，有下列行为之一，尚不构成犯罪的，由县级以上人民政府文物主管部门责令改正，造成严重后果的，处五万元以上五十万元以下罚款：
（一）擅自在赣南客家围屋的保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；
（二）在赣南客家围屋的建设控制地带内进行建设工程，其工程设计方案未经文物主管部门同意，未报自然资源、住房和城乡建设主管部门批准，对赣南客家围屋的历史风貌造成破坏的；
（三）擅自迁移、拆除赣南客家围屋的；
（四）擅自修缮或者未按照经批准的方案实施修缮赣南客家围屋，明显改变原状的。
破坏第二类、第三类中未公布为不可移动文物的赣南客家围屋，有前款行为之一，尚不构成犯罪的，由县级人民政府文物主管部门责令改正，造成严重后果的，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_c6344acd3aa4_40 := inBand 5000000 50000000
theorem rule_c6344acd3aa4_40 (fen : Nat) :
    check_c6344acd3aa4_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c6344acd3aa4_40 4999999, check_c6344acd3aa4_40 5000000, check_c6344acd3aa4_40 50000000, check_c6344acd3aa4_40 50000001) =
    (false, true, true, false) := by decide

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文
第四十一条　违反本条例规定，在赣南客家围屋的保护范围内，有下列行为之一，造成损害尚不严重的，由县级人民政府文物主管部门或者公安机关给予警告，可以并处五十元以上二百元以下罚款：
（一）刻划、涂污、损坏赣南客家围屋的；
（二）刻划、涂污、损毁、擅自移动赣南客家围屋保护标志的；
（三）损坏赣南客家围屋保护设施的；
（四）毁林开荒、采石、取土的。
任一情形 · 「违反本条例规定，在赣南客家围屋的保护范围内，有下列行为之一，造成损害尚不严重的，由县级人民政府文物主管部门或者公安机关给予警告，可以并处五十元以上二百元以下罚款：」
-/
def check_c6344acd3aa4_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c6344acd3aa4_41 (x1 x2 x3 x4 : Bool) :
    check_c6344acd3aa4_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c6344acd3aa4_41, and_assoc]
example : (check_c6344acd3aa4_41 false false false false, check_c6344acd3aa4_41 false false false true, check_c6344acd3aa4_41 true false false false) =
    (false, true, true) := by decide

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文
第二十六条　任何单位和个人不得有下列行为：
（一）以赣南脐橙品牌销售非赣南脐橙；
（二）未经商标注册人许可，非赣南脐橙使用赣南脐橙地理标志证明商标；
（三）未经商标注册人许可，非赣南脐橙使用与赣南脐橙地理标志证明商标近似的商标；
（四）伪造、擅自制造赣南脐橙地理标志证明商标标识，或者销售伪造、擅自制造的赣南脐橙地理标志证明商标标识；
（五）故意为侵犯赣南脐橙地理标志证明商标专用权行为提供便利条件，帮助他人实施侵犯商标专用权；
（六）法律法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_b5b0f644db03_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b5b0f644db03_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b5b0f644db03_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b5b0f644db03_26, and_assoc]
example : (check_b5b0f644db03_26 false false false false false false, check_b5b0f644db03_26 false false false false false true, check_b5b0f644db03_26 true false false false false false) =
    (false, true, true) := by decide

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文
第三十七条　违反本条例第十五条第二款规定，未在有效隔离柑橘木虱等媒介的设施内进行规范生产的，由县级人民政府农业农村主管部门责令改正，没收违法所得和脐橙苗木；违法生产经营的货值金额不足一万元的，并处三千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款；可以吊销种子生产经营许可证。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_b5b0f644db03_37 := inBand 300000 3000000
theorem rule_b5b0f644db03_37 (fen : Nat) :
    check_b5b0f644db03_37 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_b5b0f644db03_37 299999, check_b5b0f644db03_37 300000, check_b5b0f644db03_37 3000000, check_b5b0f644db03_37 3000001) =
    (false, true, true, false) := by decide

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文
第四十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_b5b0f644db03_41 := reached 20240101
theorem rule_b5b0f644db03_41 (d : Nat) (h : check_b5b0f644db03_41 d) (later : Nat) (le : d ≤ later) :
    check_b5b0f644db03_41 later := reached_later h le
example : ¬ check_b5b0f644db03_41 20231231 ∧ check_b5b0f644db03_41 20240101 := by
  unfold check_b5b0f644db03_41 reached
  decide

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文
第十一条　本市行政区域内实行犬只狂犬病强制免疫制度。养犬人应当在下列期限内将饲养的犬只送至狂犬病免疫接种点接种狂犬病疫苗，并取得犬只狂犬病免疫证明：
（一）幼犬出生满九十日起十五日内；
（二）已经接种狂犬病疫苗的，有效期届满前三十日内；
（三）其他未接种狂犬病疫苗的，自养犬人取得犬只之日起十五日内。
日数余量 · 「自养犬人取得犬只之日起十五日内」
-/
def check_49e04f2055dd_11 := remaining .day 15
theorem rule_49e04f2055dd_11 (used : Nat) :
    (∃ r : Int, check_49e04f2055dd_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_49e04f2055dd_11 .day 14, check_49e04f2055dd_11 .day 15, check_49e04f2055dd_11 .day 16, check_49e04f2055dd_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文
第十三条　重点管理区内，养犬人应当向所在地公安机关申请登记，并承诺依法文明养犬。未办理养犬登记的，任何单位和个人不得养犬。
县（市、区）人民政府公安机关对养犬人的申请依法进行审核，符合规定的，应当予以登记，并自登记之日起五个工作日内免费核发养犬登记证和犬牌；不符合规定的，说明理由并告知处置方式。
任何单位和个人不得冒用、涂改、伪造、变造、转让、买卖养犬登记证、犬牌。
养犬登记证、犬牌损毁或者遗失的，养犬人应当及时申请补办并承担成本费用。
工作日数余量 · 「自登记之日起五个工作日内」
-/
def check_49e04f2055dd_13 := remaining .workday 5
theorem rule_49e04f2055dd_13 (used : Nat) :
    (∃ r : Int, check_49e04f2055dd_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_49e04f2055dd_13 .workday 4, check_49e04f2055dd_13 .workday 5, check_49e04f2055dd_13 .workday 6, check_49e04f2055dd_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文
第十六条　养犬登记实行有效期制度。养犬登记有效期为登记日至犬只狂犬病免疫有效期届满日。期满需要继续养犬的，养犬人应当在登记有效期届满前三十日内凭有效的犬只狂犬病免疫证明申请办理延续登记。
养犬人、养犬地址发生变更的，应当在变更之日起十五日内申请办理变更登记。
犬只遗失、死亡或者送交犬只收容救助场所的，养犬人应当自相关事项发生之日起十五日内申请办理注销登记。
日数余量 · 「自相关事项发生之日起十五日内」
-/
def check_49e04f2055dd_16 := remaining .day 15
theorem rule_49e04f2055dd_16 (used : Nat) :
    (∃ r : Int, check_49e04f2055dd_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_49e04f2055dd_16 .day 14, check_49e04f2055dd_16 .day 15, check_49e04f2055dd_16 .day 16, check_49e04f2055dd_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文
第二十一条　犬只收容救助场所收容的犬只，应当按照下列规定处置：
（一）对收容救助犬只可以识别身份的，及时通知养犬人携带有效证件自通知之日起十日内认领；养犬人无正当理由逾期未认领的，按照无主犬只处置。
（二）对收容救助犬只无法识别身份的，应当在养犬管理信息平台发布不少于十日的犬只招领公告；逾期无人认领的，按照无主犬只处置。
养犬人领回原所养犬只的，应当承担犬只在犬只收容救助场所产生的饲养、免疫、检验、诊疗等必要的费用。
符合养犬条件的单位和个人可以领养符合免疫要求的无主犬只，并及时办理养犬登记。
日数余量 · 「自通知之日起十日内」
-/
def check_49e04f2055dd_21 := remaining .day 10
theorem rule_49e04f2055dd_21 (used : Nat) :
    (∃ r : Int, check_49e04f2055dd_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_49e04f2055dd_21 .day 9, check_49e04f2055dd_21 .day 10, check_49e04f2055dd_21 .day 11, check_49e04f2055dd_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文
第二十八条　有下列行为之一的，由公安机关予以处罚：
（一）违反本条例第五条规定，在重点管理区内饲养、出售大型犬的，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款，并没收犬只。
（二）违反本条例第十二条至第十六条规定，在限养数量内未按照规定办理养犬登记的，责令限期改正；逾期不改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上五千元以下罚款。超过限养数量无法登记的，责令限期改正；逾期不改正的，每超养一只处五百元罚款，并没收超过限养数量的犬只。
（三）违反本条例第二十二条第三项至第六项规定的，责令改正；拒不改正的，处二百元以上一千元以下罚款。
（四）违反本条例第二十四条第一项规定，携带犬只出户未佩戴犬牌并采取束犬绳（链）牵引等措施的，责令改正；拒不改正的，处二百元以上一千元以下罚款。违反本条例第二十四条第三项规定，携带犬只乘坐电梯或者进入其他狭小封闭空间时，未采取佩戴嘴套、怀抱或者放入犬笼等有效安全措施的，责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_49e04f2055dd_28 := inBand 200000 500000
theorem rule_49e04f2055dd_28 (fen : Nat) :
    check_49e04f2055dd_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_49e04f2055dd_28 199999, check_49e04f2055dd_28 200000, check_49e04f2055dd_28 500000, check_49e04f2055dd_28 500001) =
    (false, true, true, false) := by decide

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文
第三十条　违反本条例第二十四条第四项规定，在重点管理区未及时清除犬只排泄粪便的，由城市管理部门责令予以清除；拒不清除的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_49e04f2055dd_30 := inBand 20000 50000
theorem rule_49e04f2055dd_30 (fen : Nat) :
    check_49e04f2055dd_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_49e04f2055dd_30 19999, check_49e04f2055dd_30 20000, check_49e04f2055dd_30 50000, check_49e04f2055dd_30 50001) =
    (false, true, true, false) := by decide

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文
第十九条　建房申请人向户口所在地集体经济组织或者村民委员会提交申请。集体经济组织或者村民委员会收到申请后，应当在十日内安排人员到现场查看，召开村民小组会议讨论，并将申请理由、拟用地位置和面积、建筑层数和高度、建筑色彩和风格、建筑朝向、相邻利害关系人意见、村民小组会议决定等情况在村民小组公示七日。符合申请条件的，村民委员会应当在公示期满后五个工作日内签署意见，报乡（镇）人民政府审批。
乡（镇）人民政府接受申请后，应当在十日内组织现场选址踏勘，经审核符合批准条件的，在接受申请后三十日内核发乡村建设规划许可证和农村宅基地批准书。不符合条件不予批准的，应当在十五日内书面告知建房申请人并说明理由。
农村住房建设涉及占用农用地的应当依法办理农用地转用审批手续，由乡（镇）人民政府报相关部门审批。
工作日数余量 · 「五个工作日内」
-/
def check_714b3f54f059_19 := remaining .workday 5
theorem rule_714b3f54f059_19 (used : Nat) :
    (∃ r : Int, check_714b3f54f059_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_714b3f54f059_19 .workday 4, check_714b3f54f059_19 .workday 5, check_714b3f54f059_19 .workday 6, check_714b3f54f059_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文
第二十六条　农村住房建设已经完成设计图纸要求、施工合同约定的各项内容，建房村民组织建筑施工企业或者农村建筑工匠对农村住房进行竣工验收，验收结果需参与验收各方签字确认。
竣工验收后，建房村民应当在十五日内将建筑施工企业或者农村建筑工匠基本情况、施工合同、设计图纸、竣工验收情况等建房资料报乡（镇）人民政府存档。
日数余量 · 「十五日内」
-/
def check_714b3f54f059_26 := remaining .day 15
theorem rule_714b3f54f059_26 (used : Nat) :
    (∃ r : Int, check_714b3f54f059_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_714b3f54f059_26 .day 14, check_714b3f54f059_26 .day 15, check_714b3f54f059_26 .day 16, check_714b3f54f059_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文
第四十条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_714b3f54f059_40 := reached 20230301
theorem rule_714b3f54f059_40 (d : Nat) (h : check_714b3f54f059_40 d) (later : Nat) (le : d ≤ later) :
    check_714b3f54f059_40 later := reached_later h le
example : ¬ check_714b3f54f059_40 20230228 ∧ check_714b3f54f059_40 20230301 := by
  unfold check_714b3f54f059_40 reached
  decide

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文
第二十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_c3134cfab60c_20 := reached 20250101
theorem rule_c3134cfab60c_20 (d : Nat) (h : check_c3134cfab60c_20 d) (later : Nat) (le : d ≤ later) :
    check_c3134cfab60c_20 later := reached_later h le
example : ¬ check_c3134cfab60c_20 20241231 ∧ check_c3134cfab60c_20 20250101 := by
  unfold check_c3134cfab60c_20 reached
  decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第二十六条　禁止下列影响市容环境卫生的行为：
（一）随地吐痰、便溺；
（二）对饲养的宠物排出的粪便不及时清理；
（三）在城市主要街道临街建筑的阳台或者窗外堆放、吊挂影响市容的物品；
（四）随意倾倒生活、餐厨污水；
（五）擅自占用公共场地堆放物料；
（六）其他影响市容环境卫生的行为。
禁止行为 · 「禁止下列影响市容环境卫生的行为：」
-/
def check_cbe634df6daf_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cbe634df6daf_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cbe634df6daf_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cbe634df6daf_26, and_assoc]
example : (check_cbe634df6daf_26 false false false false false false, check_cbe634df6daf_26 false false false false false true, check_cbe634df6daf_26 true false false false false false) =
    (false, true, true) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第四十二条　禁止在城市园林绿地实施下列行为：
（一）采摘花果、攀折树枝；
（二）未经批准砍伐、挖掘树木；
（三）攀爬、污损园林雕塑等景观设施；
（四）种菜、取土、焚烧；
（五）行驶、停放车辆；
（六）其他损坏城市园林设施和公共绿地的行为。
禁止行为 · 「禁止在城市园林绿地实施下列行为：」
-/
def check_cbe634df6daf_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cbe634df6daf_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cbe634df6daf_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cbe634df6daf_42, and_assoc]
example : (check_cbe634df6daf_42 false false false false false false, check_cbe634df6daf_42 false false false false false true, check_cbe634df6daf_42 true false false false false false) =
    (false, true, true) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第四十三条　城市公园应当保持干净整洁、设施完备、管理规范，不得有下列行为：
（一）清洗车辆、衣服等物品；
（二）放养、放生家禽家畜；
（三）擅自种植、采挖植物；
（四）在禁止区域游泳、垂钓、采砂、取土等；
（五）猎捕鸟兽或者以毒杀、电杀等灭绝性方式捕捞鱼类及其他野生动物；
（六）投放对生态环境可能产生不良影响的物种；
（七）其他影响生态、环境卫生和安全的行为。
禁止行为 · 「城市公园应当保持干净整洁、设施完备、管理规范，不得有下列行为：」
-/
def check_cbe634df6daf_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cbe634df6daf_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cbe634df6daf_43 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cbe634df6daf_43, and_assoc]
example : (check_cbe634df6daf_43 false false false false false false false, check_cbe634df6daf_43 false false false false false false true, check_cbe634df6daf_43 true false false false false false false) =
    (false, true, true) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第四十六条　在不影响行人、车辆通行的情况下，城市管理主管部门可以会同公安机关交通管理部门、自然资源主管部门施划临时停车泊位。在建筑退让红线公共服务区域范围内施划的，应当取得产权人或者业主委员会的同意。
其他任何单位和个人不得擅自在城市道路、建筑退让红线公共服务区域范围内设置临时停车泊位。不得擅自占用、损毁、撤除临时停车泊位及其附属设施，或者在临时停车泊位内设置停车障碍。
已施划的临时停车泊位影响交通的，公安机关交通管理部门提出意见后，城市管理主管部门应当在五个工作日内铲除临时停车泊位标线、撤除相关附属设施。
工作日数余量 · 「五个工作日内」
-/
def check_cbe634df6daf_46 := remaining .workday 5
theorem rule_cbe634df6daf_46 (used : Nat) :
    (∃ r : Int, check_cbe634df6daf_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_cbe634df6daf_46 .workday 4, check_cbe634df6daf_46 .workday 5, check_cbe634df6daf_46 .workday 6, check_cbe634df6daf_46 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第五十一条　城市管理部门发现违法行为无权处理的，应当在五个工作日内将案件和涉案材料、物品等一并移送有权处理的部门。受移送部门无正当理由不得拒绝，并自作出处理决定之日起五个工作日内通报移送部门。
城市管理部门发现违法行为涉嫌犯罪的，应当依法移送司法机关处理。
工作日数余量 · 「自作出处理决定之日起五个工作日内」
-/
def check_cbe634df6daf_51 := remaining .workday 5
theorem rule_cbe634df6daf_51 (used : Nat) :
    (∃ r : Int, check_cbe634df6daf_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_cbe634df6daf_51 .workday 4, check_cbe634df6daf_51 .workday 5, check_cbe634df6daf_51 .workday 6, check_cbe634df6daf_51 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十一条　违反本条例第十六条第一款第一项至四项规定，未按照规定设置实体围挡、出入口未进行硬化、对出场车辆未进行冲洗、对裸露场地未采取覆盖等防尘降尘措施的，由城市管理主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
违反本条例第十六条第一款第五项规定，将建筑垃圾交给未经核准的单位处置或者擅自处置建筑垃圾的，由城市管理主管部门责令限期改正，并处一万元以上十万元以下罚款。
违反本条例第十六条第一款第六项规定，未安装视频监控装置的，由城市管理主管部门责令限期安装；逾期未安装的，处五千元罚款。
违反本条例第十六条第一款第八项规定的，由城市管理主管部门责令限期改正；拒不改正的，处一千元以上五千元以下罚款。造成损失的，应当依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_cbe634df6daf_61 := inBand 100000 500000
theorem rule_cbe634df6daf_61 (fen : Nat) :
    check_cbe634df6daf_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cbe634df6daf_61 99999, check_cbe634df6daf_61 100000, check_cbe634df6daf_61 500000, check_cbe634df6daf_61 500001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十二条　违反本条例第十七条规定的，由城市管理主管部门责令限期改正，并对单位处五千元以上五万元以下罚款，对个人处二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_cbe634df6daf_62 := inBand 500000 5000000
theorem rule_cbe634df6daf_62 (fen : Nat) :
    check_cbe634df6daf_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cbe634df6daf_62 499999, check_cbe634df6daf_62 500000, check_cbe634df6daf_62 5000000, check_cbe634df6daf_62 5000001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十三条　违反本条例第十九条、第二十条规定的，由城市管理主管部门责令限期改正，可以处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_cbe634df6daf_63 := inBand 200000 2000000
theorem rule_cbe634df6daf_63 (fen : Nat) :
    check_cbe634df6daf_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_cbe634df6daf_63 199999, check_cbe634df6daf_63 200000, check_cbe634df6daf_63 2000000, check_cbe634df6daf_63 2000001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十四条　违反本条例第二十五条第二款规定，未采取临时防护措施的，由城市管理主管部门责令改正；未在规定时限内补装、更换或者正位的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_cbe634df6daf_64 := inBand 200000 2000000
theorem rule_cbe634df6daf_64 (fen : Nat) :
    check_cbe634df6daf_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_cbe634df6daf_64 199999, check_cbe634df6daf_64 200000, check_cbe634df6daf_64 2000000, check_cbe634df6daf_64 2000001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十五条　违反本条例第二十六条第一项至四项、第六项规定的，由城市管理主管部门责令其改正并采取补救措施，可以并处警告或者二十元以上一百元以下罚款。
违反本条例第二十六条第五项规定的，由城市管理主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处一千元以下罚款，但对个人非经营性行为的罚款不超过二百元。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_cbe634df6daf_65 := inBand 2000 10000
theorem rule_cbe634df6daf_65 (fen : Nat) :
    check_cbe634df6daf_65 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_cbe634df6daf_65 1999, check_cbe634df6daf_65 2000, check_cbe634df6daf_65 10000, check_cbe634df6daf_65 10001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十六条　违反本条例第二十八条第一款规定，户外广告设置不符合规划和城市容貌标准的，由城市管理主管部门责令限期改正或者拆除；逾期未改正或者未拆除的，处二百元以上三千元以下罚款。
违反前款规定，逾期未改正或者未拆除的，依法强制拆除。
罚款区间 · 「二百元以上三千元以下罚款」
-/
def check_cbe634df6daf_66 := inBand 20000 300000
theorem rule_cbe634df6daf_66 (fen : Nat) :
    check_cbe634df6daf_66 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_cbe634df6daf_66 19999, check_cbe634df6daf_66 20000, check_cbe634df6daf_66 300000, check_cbe634df6daf_66 300001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十七条　违反本条例第三十条第一款规定，在城市道路上散发广告宣传品的，由城市管理主管部门责令改正，可以并处警告、五十元以上二百元以下罚款。
违反本条例第三十条第一款规定擅自悬挂商业广告的或者第二款规定的，由城市管理主管部门责令限期清除，可以并处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_cbe634df6daf_67 := inBand 5000 20000
theorem rule_cbe634df6daf_67 (fen : Nat) :
    check_cbe634df6daf_67 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cbe634df6daf_67 4999, check_cbe634df6daf_67 5000, check_cbe634df6daf_67 20000, check_cbe634df6daf_67 20001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十八条　违反本条例第三十一条第一款规定，未经批准占道经营的，由城市管理主管部门给予警告、责令改正；拒不改正的，处一千元以下罚款。
违反本条例第三十一条第三款规定，未在规定区域和时段经营的，由城市管理主管部门责令停止违法行为；拒不停止的，可以暂扣其经营工具，处一百元以上五百元以下罚款。经营者在规定区域和时段经营，未按规定清扫、保洁的，处五十元罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_cbe634df6daf_68 := inBand 10000 50000
theorem rule_cbe634df6daf_68 (fen : Nat) :
    check_cbe634df6daf_68 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_cbe634df6daf_68 9999, check_cbe634df6daf_68 10000, check_cbe634df6daf_68 50000, check_cbe634df6daf_68 50001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第六十九条　违反本条例第三十三条规定，未采取密闭、包扎、覆盖等措施的，由城市管理主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。造成泄露、遗撒的，责令清理，并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_cbe634df6daf_69 := inBand 200000 2000000
theorem rule_cbe634df6daf_69 (fen : Nat) :
    check_cbe634df6daf_69 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_cbe634df6daf_69 199999, check_cbe634df6daf_69 200000, check_cbe634df6daf_69 2000000, check_cbe634df6daf_69 2000001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十条　违反本条例第三十四条第一款规定的，由城市管理主管部门处五千元以上三万元以下罚款。
违反本条例第三十四条第二款规定，运输车辆未正常使用车载定位装置的，由城市管理主管部门处二百元罚款；未按照规定的路线、时段密闭运输的，由城市管理主管部门处五百元以上一千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_cbe634df6daf_70 := inBand 500000 3000000
theorem rule_cbe634df6daf_70 (fen : Nat) :
    check_cbe634df6daf_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_cbe634df6daf_70 499999, check_cbe634df6daf_70 500000, check_cbe634df6daf_70 3000000, check_cbe634df6daf_70 3000001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十一条　违反本条例第三十五条第一项规定的，由公安机关予以批评教育，责令限期改正。
违反本条例第三十五条第二项规定，饲养的犬只夜间扰民的，由公安机关处警告；警告后不改正的，处二百元以上五百元以下罚款。
违反本条例第三十五条第二项规定未采取束犬链、戴嘴罩等措施，以及第三项、第四项规定的，由公安机关或者城市管理主管部门予以制止和批评教育，公安机关可以处二十元以上一百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_cbe634df6daf_71 := inBand 20000 50000
theorem rule_cbe634df6daf_71 (fen : Nat) :
    check_cbe634df6daf_71 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_cbe634df6daf_71 19999, check_cbe634df6daf_71 20000, check_cbe634df6daf_71 50000, check_cbe634df6daf_71 50001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十二条　违反本条例第三十六条第一款第一项至四项规定的，由政府有关部门责令改正，拒不改正的，处二百元以上五百元以下罚款。
违反本条例第三十六条第一款第五项规定，进行产生环境噪声污染的建筑施工作业的，由城市管理主管部门责令改正，处一万元以上十万元以下罚款，拒不改正的，可以责令暂停施工。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_cbe634df6daf_72 := inBand 20000 50000
theorem rule_cbe634df6daf_72 (fen : Nat) :
    check_cbe634df6daf_72 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_cbe634df6daf_72 19999, check_cbe634df6daf_72 20000, check_cbe634df6daf_72 50000, check_cbe634df6daf_72 50001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十三条　违反本条例第三十七条规定，未使用清洁能源的，由城市管理主管部门责令限期改正，处三千元以上三万元以下罚款；未安装油烟净化设施、未保持正常使用油烟净化等污染防治设施或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由城市管理主管部门责令改正，处五千元以上五万元以下罚款。拒不改正的，责令停业整治。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_cbe634df6daf_73 := inBand 300000 3000000
theorem rule_cbe634df6daf_73 (fen : Nat) :
    check_cbe634df6daf_73 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_cbe634df6daf_73 299999, check_cbe634df6daf_73 300000, check_cbe634df6daf_73 3000000, check_cbe634df6daf_73 3000001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十四条　违反本条例第三十八条规定的，由城市管理主管部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_cbe634df6daf_74 := inBand 1000000 10000000
theorem rule_cbe634df6daf_74 (fen : Nat) :
    check_cbe634df6daf_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cbe634df6daf_74 999999, check_cbe634df6daf_74 1000000, check_cbe634df6daf_74 10000000, check_cbe634df6daf_74 10000001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十五条　违反本条例第三十九条规定，在禁止燃放烟花爆竹的时段、区域燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，并处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
未及时清理燃放废弃物的，由城市管理主管部门责令清理；拒不清理的，处五十元以上二百元以下罚款。城市管理主管部门代为清理的，清理费用由违法者承担。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_cbe634df6daf_75 := inBand 10000 50000
theorem rule_cbe634df6daf_75 (fen : Nat) :
    check_cbe634df6daf_75 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_cbe634df6daf_75 9999, check_cbe634df6daf_75 10000, check_cbe634df6daf_75 50000, check_cbe634df6daf_75 50001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十八条　违反本条例第四十四条第一款第一项规定的，由城市管理主管部门责令停止违法行为，排除妨碍或者采取其他补救措施，可以处一千元以上五万元以下罚款；违反第一款第二项至四项规定的，由城市管理主管部门给予警告，责令其停止违法行为，排除妨碍或者采取其他补救措施，可以处五百元以上一万元以下罚款。
违反本条例第四十四条第二款规定，从事养殖、放牧、垂钓或者排放污水等可能污染饮用水水体活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。个人从事游泳、垂钓等活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「一千元以上五万元以下罚款」
-/
def check_cbe634df6daf_78 := inBand 100000 5000000
theorem rule_cbe634df6daf_78 (fen : Nat) :
    check_cbe634df6daf_78 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_cbe634df6daf_78 99999, check_cbe634df6daf_78 100000, check_cbe634df6daf_78 5000000, check_cbe634df6daf_78 5000001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第七十九条　违反本条例第四十六条第二款规定的，由城市管理主管部门责令限期改正，逾期未改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_cbe634df6daf_79 := inBand 50000 100000
theorem rule_cbe634df6daf_79 (fen : Nat) :
    check_cbe634df6daf_79 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_cbe634df6daf_79 49999, check_cbe634df6daf_79 50000, check_cbe634df6daf_79 100000, check_cbe634df6daf_79 100001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第八十条　违反本条例第四十七条规定，停放在临时停车泊位影响市容市貌超过七日的车辆，由城市管理主管部门责令车辆所有人或者使用人限期三日内驶离；逾期未驶离危害交通安全的，由城市管理主管部门将车辆移至其他场所，并告知车辆所有人或者使用人申领，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_cbe634df6daf_80 := inBand 20000 50000
theorem rule_cbe634df6daf_80 (fen : Nat) :
    check_cbe634df6daf_80 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_cbe634df6daf_80 19999, check_cbe634df6daf_80 20000, check_cbe634df6daf_80 50000, check_cbe634df6daf_80 50001) =
    (false, true, true, false) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第九条　有下列情形之一，影响交通安全的，相关责任单位应当及时维护，排除妨碍，消除影响：
（一）交通信号灯、交通标志、交通标线等道路交通设施缺失、破损或者设置不合理的；
（二）道路两侧照明不足的；
（三）交通标志、交通信号灯被遮挡的；
（四）路面管线设置不科学、窨井盖设置不安全、坑洼积水的；
（五）影响交通安全的其他情形。
任何单位和个人发现有影响交通安全情形的，有权向相关责任单位反映。有关责任单位接到反映后应当及时处理，并在十日内反馈办理情况。
日数余量 · 「十日内」
-/
def check_ea365291c51e_9 := remaining .day 10
theorem rule_ea365291c51e_9 (used : Nat) :
    (∃ r : Int, check_ea365291c51e_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ea365291c51e_9 .day 9, check_ea365291c51e_9 .day 10, check_ea365291c51e_9 .day 11, check_ea365291c51e_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第二十六条　有下列情形之一的，机动车驾驶人应当减速行驶，或者停车让行：
（一）行经人行横道；
（二）通过未设交通信号的路口；
（三）经过泥泞、积水道路；
（四）经过学校门口或者遇学生上、下校车；
（五）法律法规规定应当减速、让行的其他情形。
任一情形 · 「有下列情形之一的，机动车驾驶人应当减速行驶，或者停车让行：」
-/
def check_ea365291c51e_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ea365291c51e_26 (x1 x2 x3 x4 x5 : Bool) :
    check_ea365291c51e_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ea365291c51e_26, and_assoc]
example : (check_ea365291c51e_26 false false false false false, check_ea365291c51e_26 false false false false true, check_ea365291c51e_26 true false false false false) =
    (false, true, true) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第三十条　在道路上发生交通事故，仅造成轻微财产损失，并且基本事实清楚的，当事人应当在确保安全的情况下对现场拍照或者标划车辆位置后，将车辆移至不妨碍交通的安全地点，自行协商处理或者报警等候公安机关交通管理部门处理。
有下列情形之一的，当事人应当保护现场并立即报警：
（一）驾驶人未持有有效机动车驾驶证的；
（二）驾驶人有饮酒、服用国家管制的精神药品或者麻醉药品嫌疑的；
（三）机动车未悬挂号牌的；
（四）当事人不能自行移动车辆的；
（五）一方当事人离开现场的；
（六）车辆载运爆炸物品、易燃易爆化学物品以及具有毒害性、放射性、腐蚀性等危险物品或者传染病病源体的；
（七）碰撞建筑物、公共设施或者其他设施，并造成设施损坏的；
（八）有证据证明事故是由一方故意造成的；
（九）造成人身伤亡的；
（十）法律法规规定的其他情形。
任一情形 · 「有下列情形之一的，当事人应当保护现场并立即报警：」
-/
def check_ea365291c51e_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ea365291c51e_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ea365291c51e_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ea365291c51e_30, and_assoc]
example : (check_ea365291c51e_30 false false false false false false false false false false, check_ea365291c51e_30 false false false false false false false false false true, check_ea365291c51e_30 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第三十六条　违反本规定第十六条规定的，由公安机关交通管理部门按照下列规定处罚：
（一）驾驶拼装的机动车上道路行驶的，对车辆依法予以收缴、强制报废，对驾驶人处五百元以上一千元以下罚款，并吊销机动车驾驶证；
（二）驾驶擅自改装的机动车上道路行驶的，责令恢复原状，并对驾驶人处三百元以上五百元以下罚款；
（三）驾驶擅自改装的电动自行车上道路行驶的，责令恢复原状，并对驾驶人处五十元罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_ea365291c51e_36 := inBand 50000 100000
theorem rule_ea365291c51e_36 (fen : Nat) :
    check_ea365291c51e_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_ea365291c51e_36 49999, check_ea365291c51e_36 50000, check_ea365291c51e_36 100000, check_ea365291c51e_36 100001) =
    (false, true, true, false) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第四十九条　交通警察有下列行为之一的，依法给予处分：
（一）对不符合相应标准的车辆办理临时通行标志或者登记挂牌的；
（二）违法扣留车辆或者使用被依法扣留车辆的；
（三）当场收取罚款不开具罚款收据或者不如实填写罚款额的；
（四）交通执法中有其他不履行法定职责、违法违纪行为的。
任一情形 · 「交通警察有下列行为之一的，依法给予处分：」
-/
def check_ea365291c51e_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ea365291c51e_49 (x1 x2 x3 x4 : Bool) :
    check_ea365291c51e_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ea365291c51e_49, and_assoc]
example : (check_ea365291c51e_49 false false false false, check_ea365291c51e_49 false false false true, check_ea365291c51e_49 true false false false) =
    (false, true, true) := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第三十二条　违反本条例规定，建设单位有下列行为的，由住房和城乡建设、交通运输、水利等主管部门根据职责分工按照下列规定处理：
（一）未将扬尘污染防治费用作为不可竞争费用列入工程造价即开工建设的，责令停止施工。
（二）未建立扬尘污染防治检查制度，并定期组织检查的，责令改正；拒不改正的，处二千元以上一万元以下罚款。
（三）未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7c48223a669e_32 := inBand 200000 1000000
theorem rule_7c48223a669e_32 (fen : Nat) :
    check_7c48223a669e_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7c48223a669e_32 199999, check_7c48223a669e_32 200000, check_7c48223a669e_32 1000000, check_7c48223a669e_32 1000001) =
    (false, true, true, false) := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第三十三条　违反本条例规定，建设项目监理单位未将扬尘污染防治纳入工程监理细则的；对发现的扬尘污染行为，未及时要求施工单位改正，并报告建设单位及有关主管部门的，由住房和城乡建设、交通运输、水利等扬尘监督管理部门按照职责分工，责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7c48223a669e_33 := inBand 1000000 5000000
theorem rule_7c48223a669e_33 (fen : Nat) :
    check_7c48223a669e_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7c48223a669e_33 999999, check_7c48223a669e_33 1000000, check_7c48223a669e_33 5000000, check_7c48223a669e_33 5000001) =
    (false, true, true, false) := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第三十四条　违反本条例规定，施工单位有下列行为之一的，由住房和城乡建设、城市管理等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）未设置硬质围挡，或者未采取覆盖、分段作业、洒水喷淋抑尘、冲洗地面和车辆等有效防尘降尘措施的；
（二）建筑土方未及时清运，或者未采用密闭式防尘网遮盖的。
违反本条例规定，工程建设项目应当使用预拌混凝土而未使用，或者在国家规定禁止现场搅拌砂浆的区域内现场搅拌砂浆的，由工业和信息化主管部门责令施工单位限期改正，按照每立方米混凝土、砂浆处以一百元罚款，或者按照每吨袋装水泥处以三百元罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7c48223a669e_34 := inBand 1000000 10000000
theorem rule_7c48223a669e_34 (fen : Nat) :
    check_7c48223a669e_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7c48223a669e_34 999999, check_7c48223a669e_34 1000000, check_7c48223a669e_34 10000000, check_7c48223a669e_34 10000001) =
    (false, true, true, false) := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第三十五条　违反本条例规定，拆除建筑物、构筑物时未设置围挡，未采取持续加压喷淋等措施抑制扬尘产生的；爆破作业时，未在爆破作业区外围洒水喷湿的，由城市管理部门责令施工单位限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7c48223a669e_35 := inBand 1000000 5000000
theorem rule_7c48223a669e_35 (fen : Nat) :
    check_7c48223a669e_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7c48223a669e_35 999999, check_7c48223a669e_35 1000000, check_7c48223a669e_35 5000000, check_7c48223a669e_35 5000001) =
    (false, true, true, false) := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第三十六条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶，未采取密闭或者其他措施防止物料遗撒的，或者未按照规定路线行驶的，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
前款规定的处罚，市政道路范围内的由城市管理部门执法，其他公路由交通运输主管部门执法。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7c48223a669e_36 := inBand 200000 2000000
theorem rule_7c48223a669e_36 (fen : Nat) :
    check_7c48223a669e_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7c48223a669e_36 199999, check_7c48223a669e_36 200000, check_7c48223a669e_36 2000000, check_7c48223a669e_36 2000001) =
    (false, true, true, false) := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第三十七条　违反本条例规定，贮存易产生扬尘的煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等物料的堆场有下列情形之一的，由生态环境主管部门责令限期改正，处一万元以上五万元以下罚款；造成严重后果的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治：
（一）堆场的场地、路面未进行硬化处理，并保持路面整洁的；
（二）堆场周边未配备高于堆存物料的围挡、防风抑尘网等设施，大型堆场未配置车辆清洗专用设施的；
（三）对堆场物料未根据物料类别采取相应的覆盖、喷淋和围挡等防风抑尘措施的；
（四）露天装卸物料未采取密闭或者喷淋等抑尘措施；输送物料未在装料、卸料处配备吸尘、喷淋等防尘设施的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7c48223a669e_37 := inBand 1000000 5000000
theorem rule_7c48223a669e_37 (fen : Nat) :
    check_7c48223a669e_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7c48223a669e_37 999999, check_7c48223a669e_37 1000000, check_7c48223a669e_37 5000000, check_7c48223a669e_37 5000001) =
    (false, true, true, false) := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第三十九条　违反本条例规定，矿山企业未采取有效的扬尘污染防治措施的，由生态环境主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
违反本条例规定，石材加工经营者未采取有效的扬尘污染防治措施的，由生态环境主管部门责令改正；拒不改正的，对企业处一万元以上十万元以下罚款，对个人处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7c48223a669e_39 := inBand 500000 2000000
theorem rule_7c48223a669e_39 (fen : Nat) :
    check_7c48223a669e_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7c48223a669e_39 499999, check_7c48223a669e_39 500000, check_7c48223a669e_39 2000000, check_7c48223a669e_39 2000001) =
    (false, true, true, false) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文
第十六条　生产建设单位应当在可能造成水土流失的生产建设项目开工建设后的十个工作日内，向水行政主管部门书面报告开工信息；生产建设项目中的水土保持设施，应当与主体工程同时设计、同时施工、同时投产使用。
生产建设单位编制的水土保持方案经批准后，应当开展水土保持方案后续设计，并将其纳入工程主体设计和预算；水土保持设施建设应当纳入生产建设项目招投标和施工合同；生产建设项目竣工验收，应当验收水土保持设施，分期建设、分期投产使用的，其水土保持设施应当分期验收，未经验收或者验收不合格的，生产建设项目不得投产使用。
工作日数余量 · 「十个工作日内」
-/
def check_184970c0b804_16 := remaining .workday 10
theorem rule_184970c0b804_16 (used : Nat) :
    (∃ r : Int, check_184970c0b804_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_184970c0b804_16 .workday 9, check_184970c0b804_16 .workday 10, check_184970c0b804_16 .workday 11, check_184970c0b804_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文
第三十条　水行政主管部门或者其他依照本法规定行使监督管理权的部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可决定或者办理批准文件的；
（二）发现违法行为或者接到对违法行为的举报不予查处的；
（三）其他未依照本条例规定履行职责的。
任一情形 · 「水行政主管部门或者其他依照本法规定行使监督管理权的部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_184970c0b804_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_184970c0b804_30 (x1 x2 x3 : Bool) :
    check_184970c0b804_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_184970c0b804_30, and_assoc]
example : (check_184970c0b804_30 false false false, check_184970c0b804_30 false false true, check_184970c0b804_30 true false false) =
    (false, true, true) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文
第三十四条　违反本条例规定，生产建设单位有下列行为之一的，由市、县级人民政府水行政主管部门按照以下规定予以处罚：
（一）未开展水土保持方案后续设计或者未将其纳入工程主体设计和预算的，责令限期改正；逾期不改正的，处二万元以上十万元以下的罚款。
（二）水土保持设施建设未纳入生产建设项目招投标和施工合同的，责令限期改正；逾期不改正的，处二万元以上十万元以下的罚款。
（三）未按规定开展水土流失监测、水土保持工程施工监理的，责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
（四）未按照规定报告水土流失监测情况的，责令限期改正；逾期不改正的，处二千元以上五千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_184970c0b804_34 := inBand 1000000 5000000
theorem rule_184970c0b804_34 (fen : Nat) :
    check_184970c0b804_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_184970c0b804_34 999999, check_184970c0b804_34 1000000, check_184970c0b804_34 5000000, check_184970c0b804_34 5000001) =
    (false, true, true, false) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文
第三十五条　违反本条例第二十二条第二款的规定，由市、县级人民政府水行政主管部门责令停止违法行为，限期整改；逾期不整改的，对个人处一千元以上一万元以下的罚款，对单位处一万元以上五万元以下的罚款；造成水土保持设施损坏的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_184970c0b804_35 := inBand 100000 1000000
theorem rule_184970c0b804_35 (fen : Nat) :
    check_184970c0b804_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_184970c0b804_35 99999, check_184970c0b804_35 100000, check_184970c0b804_35 1000000, check_184970c0b804_35 1000001) =
    (false, true, true, false) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文
第三十九条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_184970c0b804_39 := reached 20200801
theorem rule_184970c0b804_39 (d : Nat) (h : check_184970c0b804_39 d) (later : Nat) (le : d ≤ later) :
    check_184970c0b804_39 later := reached_later h le
example : ¬ check_184970c0b804_39 20200731 ∧ check_184970c0b804_39 20200801 := by
  unfold check_184970c0b804_39 reached
  decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第二十四条　燃气燃烧器具安装、维修经营者应当按照国家标准和规范安装并指导用户正确使用燃气燃烧器具，并建立健全用户档案，不得有下列行为：
（一）安装或者使用不符合国家标准的燃气燃烧器具和配件；
（二）擅自移动燃气计量装置和管道燃气设施；
（三）维修使用年限已届满的燃气燃烧器具。
禁止行为 · 「燃气燃烧器具安装、维修经营者应当按照国家标准和规范安装并指导用户正确使用燃气燃烧器具，并建立健全用户档案，不得有下列行为：」
-/
def check_0193af348d4b_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0193af348d4b_24 (x1 x2 x3 : Bool) :
    check_0193af348d4b_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0193af348d4b_24, and_assoc]
example : (check_0193af348d4b_24 false false false, check_0193af348d4b_24 false false true, check_0193af348d4b_24 true false false) =
    (false, true, true) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第三十条　任何单位和个人不得有下列行为：
（一）毁损、盗窃燃气设施；
（二）擅自开启、关闭户外管道燃气阀门；
（三）阻挠燃气经营者的正常燃气工程施工及维修作业；
（四）改变埋有管道燃气设施的路面承重状况；
（五）用燃气管道作为负重支架或者接地引线；
（六）在不具备安全条件的场所使用、储存燃气；
（七）改变燃气用途或者转供燃气；
（八）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_0193af348d4b_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0193af348d4b_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0193af348d4b_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0193af348d4b_30, and_assoc]
example : (check_0193af348d4b_30 false false false false false false false false, check_0193af348d4b_30 false false false false false false false true, check_0193af348d4b_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第三十五条　违反本条例第十六条第三项、第二十条第二款第四项规定，超出燃气经营者公示的服务项目、收费标准收费的，由市、县（市、区）人民政府市场监督管理部门责令燃气经营者改正，没收违法所得，可以并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_0193af348d4b_35 := inBand 100000 500000
theorem rule_0193af348d4b_35 (fen : Nat) :
    check_0193af348d4b_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0193af348d4b_35 99999, check_0193af348d4b_35 100000, check_0193af348d4b_35 500000, check_0193af348d4b_35 500001) =
    (false, true, true, false) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第三十七条　违反本条例第二十二条第一款第五项至第十项规定的，由市、县（市、区）人民政府燃气主管部门责令限期改正；逾期不改正的，对个人可以处二百元以上一千元以下罚款，对单位可以处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_0193af348d4b_37 := inBand 20000 100000
theorem rule_0193af348d4b_37 (fen : Nat) :
    check_0193af348d4b_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0193af348d4b_37 19999, check_0193af348d4b_37 20000, check_0193af348d4b_37 100000, check_0193af348d4b_37 100001) =
    (false, true, true, false) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第三十八条　违反本条例第二十六条第一款规定的，由市、县（市、区）人民政府燃气主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0193af348d4b_38 := inBand 1000000 10000000
theorem rule_0193af348d4b_38 (fen : Nat) :
    check_0193af348d4b_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0193af348d4b_38 999999, check_0193af348d4b_38 1000000, check_0193af348d4b_38 10000000, check_0193af348d4b_38 10000001) =
    (false, true, true, false) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第三十九条　违反本条例第三十一条规定，建设工程施工范围内有地下燃气管线等重要燃气设施，建设单位未会同施工单位与管道燃气经营者共同制定燃气设施保护方案，或者建设单位、施工单位未采取相应的安全保护措施的，由市、县（市、区）人民政府燃气主管部门责令改正，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0193af348d4b_39 := inBand 1000000 10000000
theorem rule_0193af348d4b_39 (fen : Nat) :
    check_0193af348d4b_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0193af348d4b_39 999999, check_0193af348d4b_39 1000000, check_0193af348d4b_39 10000000, check_0193af348d4b_39 10000001) =
    (false, true, true, false) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第四十三条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_0193af348d4b_43 := reached 20210801
theorem rule_0193af348d4b_43 (d : Nat) (h : check_0193af348d4b_43 d) (later : Nat) (le : d ≤ later) :
    check_0193af348d4b_43 later := reached_later h le
example : ¬ check_0193af348d4b_43 20210731 ∧ check_0193af348d4b_43 20210801 := by
  unfold check_0193af348d4b_43 reached
  decide

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文
第二十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_393ad164f86e_21 := reached 20260101
theorem rule_393ad164f86e_21 (d : Nat) (h : check_393ad164f86e_21 d) (later : Nat) (le : d ≤ later) :
    check_393ad164f86e_21 later := reached_later h le
example : ¬ check_393ad164f86e_21 20251231 ∧ check_393ad164f86e_21 20260101 := by
  unfold check_393ad164f86e_21 reached
  decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文
第三十六条　调解组织收到当事人调解申请的，应当在三个工作日内决定是否受理，法律、法规另有规定的除外；决定受理的，及时答复当事人；不予受理的，应当书面通知当事人并说明理由。
当事人可以自行约定调解期限，没有约定的，调解期限为自受理申请之日起三十日内。法律、法规另有规定的除外。
调解期限届满未达成调解协议的，应当终止调解；当事人同意延期调解的，可以继续调解。
工作日数余量 · 「三个工作日内」
-/
def check_12aaa2da370d_36 := remaining .workday 3
theorem rule_12aaa2da370d_36 (used : Nat) :
    (∃ r : Int, check_12aaa2da370d_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_12aaa2da370d_36 .workday 2, check_12aaa2da370d_36 .workday 3, check_12aaa2da370d_36 .workday 4, check_12aaa2da370d_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文
第四十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_12aaa2da370d_48 := reached 20260101
theorem rule_12aaa2da370d_48 (d : Nat) (h : check_12aaa2da370d_48 d) (later : Nat) (le : d ≤ later) :
    check_12aaa2da370d_48 later := reached_later h le
example : ¬ check_12aaa2da370d_48 20251231 ∧ check_12aaa2da370d_48 20260101 := by
  unfold check_12aaa2da370d_48 reached
  decide

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文
第三十五条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_ebc53005dcdc_35 := reached 20240501
theorem rule_ebc53005dcdc_35 (d : Nat) (h : check_ebc53005dcdc_35 d) (later : Nat) (le : d ≤ later) :
    check_ebc53005dcdc_35 later := reached_later h le
example : ¬ check_ebc53005dcdc_35 20240430 ∧ check_ebc53005dcdc_35 20240501 := by
  unfold check_ebc53005dcdc_35 reached
  decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文
第五十一条　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会自通过之日起三十日内向省人民代表大会常务委员会提出报请批准的报告和法规文本，并且附送有关说明及参阅资料。
日数余量 · 「自通过之日起三十日内」
-/
def check_b2672f70f034_51 := remaining .day 30
theorem rule_b2672f70f034_51 (used : Nat) :
    (∃ r : Int, check_b2672f70f034_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b2672f70f034_51 .day 29, check_b2672f70f034_51 .day 30, check_b2672f70f034_51 .day 31, check_b2672f70f034_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文
第五十六条　常务委员会法制工作机构会同有关专门委员会和常务委员会有关工作机构研究拟订法规解释草案，由常务委员会主任会议决定提请常务委员会会议审议。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，应当自通过之日起三十日内报请省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
日数余量 · 「自通过之日起三十日内」
-/
def check_b2672f70f034_56 := remaining .day 30
theorem rule_b2672f70f034_56 (used : Nat) :
    (∃ r : Int, check_b2672f70f034_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b2672f70f034_56 .day 29, check_b2672f70f034_56 .day 30, check_b2672f70f034_56 .day 31, check_b2672f70f034_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第十五条　禁止下列破坏饮用水水源的行为：
（一）向水体排放油类、酸液、碱液；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（三）向水体排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水；
（四）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（五）在江河、湖泊、渠道、水库最高水位线以下的滩地和坡岸堆放、存贮固体废弃物和其他污染物；
（六）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（七）炸鱼、毒鱼、电鱼；
（八）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列破坏饮用水水源的行为：」
-/
def check_a65a7667c67c_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a65a7667c67c_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a65a7667c67c_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a65a7667c67c_15, and_assoc]
example : (check_a65a7667c67c_15 false false false false false false false false, check_a65a7667c67c_15 false false false false false false false true, check_a65a7667c67c_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第十六条　在饮用水水源准保护区内除适用本条例第十五条规定外，还禁止下列行为：
（一）新建、扩建化工、制药、造纸、酿造、冶炼、农药、制革、印染、染料、水泥、电镀、火电等对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）使用剧毒、高毒、高残留农药，滥用化肥；
（三）不及时回收肥料等农业投入品的包装物和难降解的残留废弃农膜等；
（四）破坏水源涵养林、护岸林、湿地和水源保护相关植被；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内除适用本条例第十五条规定外，还禁止下列行为：」
-/
def check_a65a7667c67c_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a65a7667c67c_16 (x1 x2 x3 x4 x5 : Bool) :
    check_a65a7667c67c_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a65a7667c67c_16, and_assoc]
example : (check_a65a7667c67c_16 false false false false false, check_a65a7667c67c_16 false false false false true, check_a65a7667c67c_16 true false false false false) =
    (false, true, true) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第十七条　在饮用水水源二级保护区内除适用本条例第十五条、第十六条的规定外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）从事洗车、餐饮经营活动；
（四）建设畜禽养殖场、养殖小区；
（五）使用农药，丢弃农药、农药包装物；
（六）取土、采矿、采石、采砂；
（七）建造墓地；
（八）丢弃、掩埋动物尸体；
（九）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源二级保护区内除适用本条例第十五条、第十六条的规定外，还禁止下列行为：」
-/
def check_a65a7667c67c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a65a7667c67c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a65a7667c67c_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a65a7667c67c_17, and_assoc]
example : (check_a65a7667c67c_17 false false false false false false false false false, check_a65a7667c67c_17 false false false false false false false false true, check_a65a7667c67c_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第十八条　在饮用水水源一级保护区内除适用本条例第十五条、第十六条、第十七条的规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）停靠与取水和保护水源无关的船舶；
（三）从事网箱养殖、拦网养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（四）捕捞作业；
（五）散养、放养畜禽；
（六）种植农作物；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源一级保护区内除适用本条例第十五条、第十六条、第十七条的规定外，还禁止下列行为：」
-/
def check_a65a7667c67c_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a65a7667c67c_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a65a7667c67c_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a65a7667c67c_18, and_assoc]
example : (check_a65a7667c67c_18 false false false false false false false, check_a65a7667c67c_18 false false false false false false true, check_a65a7667c67c_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十条　各级人民政府和有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分：
（一）未按照规定设置地理界标、警示标志、隔离防护设施、视频监控设备的；
（二）未按照规定对穿越饮用水水源保护区、准保护区的交通设施或者运输危险化学品的车辆、船舶进行监督管理的；
（三）未按照规定履行饮用水水源巡查、水质监测职责的；
（四）未及时依法处置和调查饮用水水源污染事故的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府和有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分：」
-/
def check_a65a7667c67c_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a65a7667c67c_30 (x1 x2 x3 x4 x5 : Bool) :
    check_a65a7667c67c_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a65a7667c67c_30, and_assoc]
example : (check_a65a7667c67c_30 false false false false false, check_a65a7667c67c_30 false false false false true, check_a65a7667c67c_30 true false false false false) =
    (false, true, true) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十一条　违反本条例规定，损毁、擅自移动饮用水水源保护区、准保护区地理界标和警示标志的，由县级以上人民政府生态环境主管部门责令限期改正，处五百元以上二千元以下罚款。
故意损毁隔离防护设施和视频监控设备的，由公安机关依法给予处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_a65a7667c67c_31 := inBand 50000 200000
theorem rule_a65a7667c67c_31 (fen : Nat) :
    check_a65a7667c67c_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a65a7667c67c_31 49999, check_a65a7667c67c_31 50000, check_a65a7667c67c_31 200000, check_a65a7667c67c_31 200001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令改正，限期采取治理措施，消除污染，处十万元以上一百万元以下的罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）向水体排放油类、酸液、碱液的；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下的；
（三）向水体排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水的。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_a65a7667c67c_32 := inBand 10000000 100000000
theorem rule_a65a7667c67c_32 (fen : Nat) :
    check_a65a7667c67c_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a65a7667c67c_32 9999999, check_a65a7667c67c_32 10000000, check_a65a7667c67c_32 100000000, check_a65a7667c67c_32 100000001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令改正，限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物的；
（二）在江河、湖泊、渠道、水库最高水位线以下的滩地和坡岸堆放、存贮固体废弃物和其他污染物的；
（三）在水体清洗装贮过油类或者有毒污染物的车辆和容器的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_a65a7667c67c_33 := inBand 2000000 20000000
theorem rule_a65a7667c67c_33 (fen : Nat) :
    check_a65a7667c67c_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a65a7667c67c_33 1999999, check_a65a7667c67c_33 2000000, check_a65a7667c67c_33 20000000, check_a65a7667c67c_33 20000001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令改正，限期采取治理措施，消除污染，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a65a7667c67c_34 := inBand 10000000 50000000
theorem rule_a65a7667c67c_34 (fen : Nat) :
    check_a65a7667c67c_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a65a7667c67c_34 9999999, check_a65a7667c67c_34 10000000, check_a65a7667c67c_34 50000000, check_a65a7667c67c_34 50000001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令改正，限期采取治理措施，消除污染，处以罚款：
（一）在饮用水水源保护区从事洗车、餐饮经营活动，或者在饮用水水源一级保护区从事网箱养殖、拦网养殖的，处二万元以上十万元以下罚款。
（二）在饮用水水源保护区建设畜禽养殖场、养殖小区的，处十万元以上五十万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。在饮用水水源一级保护区内散养、放养畜禽的，处五百元以下罚款。
（三）在饮用水水源保护区丢弃、掩埋动物尸体的，对单位处一万元以上五万元以下罚款，对个人处一千元以下罚款；情节严重的，对单位处五万元以上十万元以下罚款，对个人处一千元以上五千元以下罚款。
（四）在饮用水水源一级保护区内组织进行旅游、游泳、垂钓或者其他可能污染饮用水水体的活动的，处二万元以上十万元以下罚款；个人实施上述活动的，处五百元以下罚款。
（五）在饮用水水源一级保护区内种植农作物的，对个人处每平方米二元以下的罚款、对单位处每平方米十元以下的罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a65a7667c67c_35 := inBand 10000000 50000000
theorem rule_a65a7667c67c_35 (fen : Nat) :
    check_a65a7667c67c_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a65a7667c67c_35 9999999, check_a65a7667c67c_35 10000000, check_a65a7667c67c_35 50000000, check_a65a7667c67c_35 50000001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十六条　违反本条例规定，在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a65a7667c67c_36 := inBand 10000000 50000000
theorem rule_a65a7667c67c_36 (fen : Nat) :
    check_a65a7667c67c_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a65a7667c67c_36 9999999, check_a65a7667c67c_36 10000000, check_a65a7667c67c_36 50000000, check_a65a7667c67c_36 50000001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第三十七条　违反本条例规定，在饮用水水源准保护区使用剧毒、高毒、高残留农药，或者滥用化肥的，由县级以上人民政府农业农村主管部门给予警告;造成严重后果的，对农业生产经营组织处一万元以上三万元以下罚款，对个人处一千元以上三千元以下罚款。
在饮用水水源保护区内使用农药，或者在饮用水水源保护区、河道内丢弃农药、农药包装物，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款。
在饮用水水源保护区、准保护区不及时回收肥料等农业投入品的包装物或者难降解的残留废弃农膜的，由县级以上人民政府农业农村主管部门责令改正；逾期不改正造成饮用水水源污染的，处二百元以上二千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a65a7667c67c_37 := inBand 1000000 3000000
theorem rule_a65a7667c67c_37 (fen : Nat) :
    check_a65a7667c67c_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a65a7667c67c_37 999999, check_a65a7667c67c_37 1000000, check_a65a7667c67c_37 3000000, check_a65a7667c67c_37 3000001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第四十一条　违反本条例规定，在饮用水水源一级保护区内停靠与取水或者保护水源无关的船舶的，由县级以上人民政府交通运输主管部门责令立即驶离，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a65a7667c67c_41 := inBand 100000 1000000
theorem rule_a65a7667c67c_41 (fen : Nat) :
    check_a65a7667c67c_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a65a7667c67c_41 99999, check_a65a7667c67c_41 100000, check_a65a7667c67c_41 1000000, check_a65a7667c67c_41 1000001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第四十二条　违反本条例规定，未经批准或者未采取相应的防止污染措施，运输危险化学品的车辆、船舶进入饮用水水源保护区、准保护区的，由公安机关、交通运输主管部门按照各自职责责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a65a7667c67c_42 := inBand 5000000 10000000
theorem rule_a65a7667c67c_42 (fen : Nat) :
    check_a65a7667c67c_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a65a7667c67c_42 4999999, check_a65a7667c67c_42 5000000, check_a65a7667c67c_42 10000000, check_a65a7667c67c_42 10000001) =
    (false, true, true, false) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第四十五条　本条例自2019年12月1日起施行。
施行日 · 「本条例自2019年12月1日起施行。」
-/
def check_a65a7667c67c_45 := reached 20191201
theorem rule_a65a7667c67c_45 (d : Nat) (h : check_a65a7667c67c_45 d) (later : Nat) (le : d ≤ later) :
    check_a65a7667c67c_45 later := reached_later h le
example : ¬ check_a65a7667c67c_45 20191130 ∧ check_a65a7667c67c_45 20191201 := by
  unfold check_a65a7667c67c_45 reached
  decide

end LocalLaw.Supplement
