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

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第三十三条　违反本条例规定，擅自移动或者损毁界桩、界碑、界标、警示标志和限高、限宽、限重标志的，由县级以上水行政主管部门责令停止违法行为，限期恢复原状，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_09c65fb6cccb_33 := inBand 50000 100000
theorem rule_09c65fb6cccb_33 (fen : Nat) :
    check_09c65fb6cccb_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_09c65fb6cccb_33 49999, check_09c65fb6cccb_33 50000, check_09c65fb6cccb_33 100000, check_09c65fb6cccb_33 100001) =
    (false, true, true, false) := by decide

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文
第二十九条　有下列情形之一的，由市、县（市、区）民族事务行政主管部门责令限期改正；情节严重的，按照下列规定给予处罚，并可暂扣或者吊销其《清真食品准营证》：
（一）违反本条例第九条第三款规定的，处以500元以上1000元以下罚款；
（二）违反本条例第十四条第一款规定的，处以200元以上500元以下罚款；
（三）违反本条例第十四条第二款规定的，处以500元以上800元以下罚款；
（四）违反本条例第十六条、第十八条第一款规定的，处以1000元以上5000元以下罚款；
（五）违反本条例第十七条规定的，处以500元以上1000元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_9134a8b2eaa8_29 := inBand 20000 50000
theorem rule_9134a8b2eaa8_29 (fen : Nat) :
    check_9134a8b2eaa8_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9134a8b2eaa8_29 19999, check_9134a8b2eaa8_29 20000, check_9134a8b2eaa8_29 50000, check_9134a8b2eaa8_29 50001) =
    (false, true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第十一条　建设单位应当组织燃气工程竣工验收，未经验收或者验收不合格的，不得交付使用。
建设单位应当按照国家有关规定，在燃气工程竣工验收合格之日起15日内将竣工验收情况报燃气管理部门备案，并在项目建设竣工验收后6个月内向城建档案管理机构移交项目建设档案。
日数余量 · 「15日内」
-/
def check_e1db376a4822_11 := remaining .day 15
theorem rule_e1db376a4822_11 (used : Nat) :
    (∃ r : Int, check_e1db376a4822_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e1db376a4822_11 .day 14, check_e1db376a4822_11 .day 15, check_e1db376a4822_11 .day 16, check_e1db376a4822_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第十四条　从事燃气经营活动的，应当依法取得市燃气管理部门颁发的燃气经营许可证，按照许可的范围、期限和规模从事燃气经营活动。
申请燃气经营许可，应当具备下列条件：
（一）符合燃气专项规划；
（二）有稳定的符合国家标准的燃气气源；
（三）有与经营规模相适应并符合安全条件的固定场所和设施；
（四）有健全的安全管理和事故抢修应急制度；
（五）有资质的安全评价机构出具的设施安全评价报告；
（六）有与经营规模相适应的具有相关从业资格的经营管理人员、安全管理人员、专业维护人员、抢险抢修队伍和设备；
（七）法律、法规规定的其他条件。
全部条件 · 「申请燃气经营许可，应当具备下列条件：」
-/
def check_e1db376a4822_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_e1db376a4822_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e1db376a4822_14 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_e1db376a4822_14, and_assoc]
example : (check_e1db376a4822_14 true true true true true true true, check_e1db376a4822_14 true true true true true true false, check_e1db376a4822_14 false true true true true true true) =
    (true, false, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第十五条　设立瓶装燃气供应站，应当依法取得所在地县（市、区）燃气管理部门颁发的燃气供应许可证。
申请瓶装燃气供应许可，应当具备下列条件：
（一）有本市燃气经营许可证；
（二）有与经营规模相适应并符合安全条件的固定场所和设施；
（三）有健全的安全管理和用户服务制度；
（四）有与经营规模相适应的专业技术人员和其他具有相应资格的人员；
（五）法律、法规规定的其他条件。
全部条件 · 「申请瓶装燃气供应许可，应当具备下列条件：」
-/
def check_e1db376a4822_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_e1db376a4822_15 (x1 x2 x3 x4 x5 : Bool) :
    check_e1db376a4822_15 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_e1db376a4822_15, and_assoc]
example : (check_e1db376a4822_15 true true true true true, check_e1db376a4822_15 true true true true false, check_e1db376a4822_15 false true true true true) =
    (true, false, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第二十三条　任何单位和个人禁止下列行为：
（一）盗用燃气，损坏燃气设施；
（二）在卧室等不具备安全用气条件的场所使用燃气；
（三）擅自拆卸、安装、改装、包裹燃气设施和燃气计量器具；
（四）将燃气器具和设施作为负重支架或者电器设施的接地导体；
（五）管道燃气用户首次通气自行点火或者擅自过户；
（六）擅自倒灌瓶装燃气，倾倒残液和拆修瓶阀等附件；
（七）倒、卧、加热燃气气瓶，自行改换燃气气瓶检验标记和漆色；
（八）用胶管过墙或者穿门窗使用燃气，软管连接时使用三通接头形成两个支管；
（九）违反国家、行业规范和标准要求储存、放置燃气器具；公共用户、工业用户在设置管道燃气计量器具房间内堆放杂物，或者将其挪作他用；
（十）使用不符合技术标准的燃气器具和设施。
禁止行为 · 「任何单位和个人禁止下列行为：」
-/
def check_e1db376a4822_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e1db376a4822_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e1db376a4822_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e1db376a4822_23, and_assoc]
example : (check_e1db376a4822_23 false false false false false false false false false false, check_e1db376a4822_23 false false false false false false false false false true, check_e1db376a4822_23 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第二十六条　从事燃气燃烧器具安装维修的，应当依法取得市燃气管理部门颁发的燃气燃烧器具安装维修许可证。
申请燃气燃烧器具安装维修许可证，应当具备下列条件：
（一）有完善的安全管理制度、质量控制制度、操作规程、客户服务制度；
（二）有与经营规模相适应的固定场所，必要的专业设备和安装维修工具；
（三）有经培训合格的专业技术人员和操作人员；
（四）有与燃气燃烧器具生产厂家签订的安装维修委托书；
（五）有安装、报修、维修、抢修等工作流程及服务电话，全天24小时值班人员；
（六）法律、法规规定的其他条件。
全部条件 · 「申请燃气燃烧器具安装维修许可证，应当具备下列条件：」
-/
def check_e1db376a4822_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_e1db376a4822_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e1db376a4822_26 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_e1db376a4822_26, and_assoc]
example : (check_e1db376a4822_26 true true true true true true, check_e1db376a4822_26 true true true true true false, check_e1db376a4822_26 false true true true true true) =
    (true, false, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第二十八条　市、县（市、区）燃气管理部门应当会同规划、安全监管等部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
燃气经营者应当按照国家标准，规范设置明显的燃气设施安全警示标志。
在燃气设施保护范围内，禁止下列行为：
（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
（二）堆放物料，倾倒、排放腐蚀性物质或者易燃易爆的液体、气体；
（三）毁损、覆盖、涂改、擅自拆除或者移动燃气设施的安全警示标志；
（四）在燃气设施上牵挂电线、设置广告标牌等；
（五）进行爆破、取土等作业或者动用明火；
（六）放置易燃易爆危险物品或者种植深根植物；
（七）损坏、危害燃气设施的其他行为。
禁止行为 · 「在燃气设施保护范围内，禁止下列行为：」
-/
def check_e1db376a4822_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e1db376a4822_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e1db376a4822_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e1db376a4822_28, and_assoc]
example : (check_e1db376a4822_28 false false false false false false false, check_e1db376a4822_28 false false false false false false true, check_e1db376a4822_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第三十七条　违反本条例第十五条第一款规定的，由燃气管理部门责令停止违法行为，没收违法所得，并处3万元以上5万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_e1db376a4822_37 := inBand 3000000 5000000
theorem rule_e1db376a4822_37 (fen : Nat) :
    check_e1db376a4822_37 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_e1db376a4822_37 2999999, check_e1db376a4822_37 3000000, check_e1db376a4822_37 5000000, check_e1db376a4822_37 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第三十九条　违反本条例第十九条第一项、第三项、第五项至七项规定之一的，由燃气管理部门处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_e1db376a4822_39 := inBand 1000000 5000000
theorem rule_e1db376a4822_39 (fen : Nat) :
    check_e1db376a4822_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e1db376a4822_39 999999, check_e1db376a4822_39 1000000, check_e1db376a4822_39 5000000, check_e1db376a4822_39 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第四十条　违反本条例第二十条第一项、第三项和第四项规定之一的，由燃气管理部门处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_e1db376a4822_40 := inBand 1000000 5000000
theorem rule_e1db376a4822_40 (fen : Nat) :
    check_e1db376a4822_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e1db376a4822_40 999999, check_e1db376a4822_40 1000000, check_e1db376a4822_40 5000000, check_e1db376a4822_40 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第四十一条　违反本条例第二十三条第五项至九项规定之一的，由燃气管理部门责令限期改正，逾期不改的，对个人处以200元以上1000元以下罚款，对单位处以1000元以上5000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_e1db376a4822_41 := inBand 20000 100000
theorem rule_e1db376a4822_41 (fen : Nat) :
    check_e1db376a4822_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e1db376a4822_41 19999, check_e1db376a4822_41 20000, check_e1db376a4822_41 100000, check_e1db376a4822_41 100001) =
    (false, true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第四十二条　违反本条例第二十七条第一项、第二项、第四项和第六项规定之一的，由燃气管理部门处以3000元以上5000元以下罚款。
罚款区间 · 「3000元以上5000元以下罚款」
-/
def check_e1db376a4822_42 := inBand 300000 500000
theorem rule_e1db376a4822_42 (fen : Nat) :
    check_e1db376a4822_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_e1db376a4822_42 299999, check_e1db376a4822_42 300000, check_e1db376a4822_42 500000, check_e1db376a4822_42 500001) =
    (false, true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第四十三条　违反本条例第二十八条第三款第四项规定的，由燃气管理部门处以3000元以上5000元以下罚款。
罚款区间 · 「3000元以上5000元以下罚款」
-/
def check_e1db376a4822_43 := inBand 300000 500000
theorem rule_e1db376a4822_43 (fen : Nat) :
    check_e1db376a4822_43 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_e1db376a4822_43 299999, check_e1db376a4822_43 300000, check_e1db376a4822_43 500000, check_e1db376a4822_43 500001) =
    (false, true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第四十四条　违反本条例第三十一条规定的，由燃气管理部门责令限期改正，逾期不改的，对个人处以100元以上300元以下罚款，对单位处以1000元以上3000元以下罚款。
罚款区间 · 「100元以上300元以下罚款」
-/
def check_e1db376a4822_44 := inBand 10000 30000
theorem rule_e1db376a4822_44 (fen : Nat) :
    check_e1db376a4822_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_e1db376a4822_44 9999, check_e1db376a4822_44 10000, check_e1db376a4822_44 30000, check_e1db376a4822_44 30001) =
    (false, true, true, false) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第四十五条　违反本条例第三十二条第二款规定的，由燃气管理部门责令限期改正，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_e1db376a4822_45 := inBand 1000000 3000000
theorem rule_e1db376a4822_45 (fen : Nat) :
    check_e1db376a4822_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e1db376a4822_45 999999, check_e1db376a4822_45 1000000, check_e1db376a4822_45 3000000, check_e1db376a4822_45 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文
第四十三条　单位违反本条例第三十五条第一款规定，致使其单位区域内的病媒生物密度超过国家标准规定范围的，由县（市、区）卫生健康主管部门处1000元以上5000元以下的罚款。
单位或者个人违反本条例第三十五条第三款规定，在开展病媒生物预防控制时使用不符合国家规定的药物和器械的，由县（市、区）卫生健康主管部门对单位处1000元以上5000元以下的罚款，对个人处200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_52a38d29d67c_43 := inBand 20000 100000
theorem rule_52a38d29d67c_43 (fen : Nat) :
    check_52a38d29d67c_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_52a38d29d67c_43 19999, check_52a38d29d67c_43 20000, check_52a38d29d67c_43 100000, check_52a38d29d67c_43 100001) =
    (false, true, true, false) := by decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文
第四十四条　病媒生物预防控制有偿服务机构违反本条例第三十七条第二款规定，在病媒生物预防控制服务过程中所采取的预防控制措施不符合相应的技术标准和操作规程的，由县（市、区）卫生健康主管部门责令改正，拒不改正的，处1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_52a38d29d67c_44 := inBand 100000 500000
theorem rule_52a38d29d67c_44 (fen : Nat) :
    check_52a38d29d67c_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_52a38d29d67c_44 99999, check_52a38d29d67c_44 100000, check_52a38d29d67c_44 500000, check_52a38d29d67c_44 500001) =
    (false, true, true, false) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第十九条　业主委员会的名称、委员、业主大会议事规则和管理规约发生变更的，业主委员会应当在三十日内向乡（镇）人民政府、街道办事处办理变更备案手续。
日数余量 · 「三十日内」
-/
def check_d9b6de488bcc_19 := remaining .day 30
theorem rule_d9b6de488bcc_19 (used : Nat) :
    (∃ r : Int, check_d9b6de488bcc_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d9b6de488bcc_19 .day 29, check_d9b6de488bcc_19 .day 30, check_d9b6de488bcc_19 .day 31, check_d9b6de488bcc_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第三十二条　建设单位与前期物业服务人应当在县（市、区）住房城乡建设部门的指导和监督下，共同确认物业管理区域，对物业管理区域内的共用部位、共用设施设备进行查验，确认现场查验结果，形成查验记录，签订物业承接查验协议，并向业主公开查验结果。
承接查验协议应当对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出约定。对于承接查验发现的问题，建设单位应当在三十日内予以整改，或者委托前期物业服务人整改。
建设单位以及前期物业服务人，应当自合同终止之日起三十日内向业主委员会移交物业管理区域内物业共有部分、共用设施设备和承接查验档案，前期物业服务人应当全程参与并配合。县（市、区）住房城乡建设部门、乡（镇）人民政府、街道办事处应当对移交验收过程进行指导和协调。
日数余量 · 「自合同终止之日起三十日内」
-/
def check_d9b6de488bcc_32 := remaining .day 30
theorem rule_d9b6de488bcc_32 (used : Nat) :
    (∃ r : Int, check_d9b6de488bcc_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d9b6de488bcc_32 .day 29, check_d9b6de488bcc_32 .day 30, check_d9b6de488bcc_32 .day 31, check_d9b6de488bcc_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第四十四条　业主共同决定解聘物业服务人的，物业服务人应当自接到通知之日起三十日内履行交接义务，并且退出物业管理区域。物业服务人不得以业主欠交物业服务费用、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。物业服务人拒不移交有关资料或者财物的，或者拒不退出物业管理区域的，业主委员会可以向乡（镇）人民政府、街道办事处、县（市、区）住房城乡建设部门报告，可以向辖区内公安机关请求协助，要求物业服务人退出物业管理区域。
原物业服务人应当在办理交接至退出物业管理区域期间，维持正常的物业管理秩序，并如实告知物业的使用和管理状况。
原物业服务人违反前款规定的，不得请求业主支付物业服务合同终止后的物业服务费用；造成业主损失的，应当赔偿损失。
新物业服务人不得强行接管物业。按照约定承接物业时，应当对共用部位、共用设施设备进行查验。
日数余量 · 「自接到通知之日起三十日内」
-/
def check_d9b6de488bcc_44 := remaining .day 30
theorem rule_d9b6de488bcc_44 (used : Nat) :
    (∃ r : Int, check_d9b6de488bcc_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d9b6de488bcc_44 .day 29, check_d9b6de488bcc_44 .day 30, check_d9b6de488bcc_44 .day 31, check_d9b6de488bcc_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第五十六条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_d9b6de488bcc_56 := reached 20220601
theorem rule_d9b6de488bcc_56 (d : Nat) (h : check_d9b6de488bcc_56 d) (later : Nat) (le : d ≤ later) :
    check_d9b6de488bcc_56 later := reached_later h le
example : ¬ check_d9b6de488bcc_56 20220531 ∧ check_d9b6de488bcc_56 20220601 := by
  unfold check_d9b6de488bcc_56 reached
  decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第七条　从事旅馆业、公章刻制业经营的，应当依法取得公安机关颁发的特种行业许可证。
申领特种行业许可证，应当向经营所在地县级公安机关提供下列材料：
（一）营业执照；
（二）经营场所的合法证明材料；
（三）经营场所地理位置和内部结构平面示意图；
（四）法定代表人或者负责人和从业人员的身份证明；
（五）落实安全技术防范措施的材料；
（六）依法需要提交的其他材料。
特种行业许可证核发实行告知承诺管理。申请人提交规定材料，作出符合条件的书面承诺，公安机关当场核发特种行业许可证。
申请人选择不采用告知承诺方式办理，材料齐全、符合条件的，公安机关应当在5个工作日内核发特种行业许可证。
工作日数余量 · 「5个工作日内」
-/
def check_d2131391aadc_7 := remaining .workday 5
theorem rule_d2131391aadc_7 (used : Nat) :
    (∃ r : Int, check_d2131391aadc_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d2131391aadc_7 .workday 4, check_d2131391aadc_7 .workday 5, check_d2131391aadc_7 .workday 6, check_d2131391aadc_7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第八条　从事寄售业、开锁服务业等特种行业以及营业性休闲服务场所、营业性康体服务场所经营的，应当在取得营业执照之日起15日内，向所在地县级公安机关备案，并提供下列材料：
（一）营业执照和有关部门的许可证；
（二）经营场所地理位置和内部结构平面示意图；
（三）法定代表人或者负责人和从业人员的身份证明。
日数余量 · 「15日内」
-/
def check_d2131391aadc_8 := remaining .day 15
theorem rule_d2131391aadc_8 (used : Nat) :
    (∃ r : Int, check_d2131391aadc_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d2131391aadc_8 .day 14, check_d2131391aadc_8 .day 15, check_d2131391aadc_8 .day 16, check_d2131391aadc_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第二十条　违反本条例第十二条第三项、第十七条第二款规定，为色情、卖淫、嫖娼、赌博、吸毒、传播淫秽物品等违法犯罪活动提供条件，有关法律、法规未作出规定的，责令限期改正，没收违法所得和非法财物，可以对经营者处1万元以上2万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_d2131391aadc_20 := inBand 1000000 2000000
theorem rule_d2131391aadc_20 (fen : Nat) :
    check_d2131391aadc_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_d2131391aadc_20 999999, check_d2131391aadc_20 1000000, check_d2131391aadc_20 2000000, check_d2131391aadc_20 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第二十一条　违反本条例第十三条第二款、第十四条第一项和第三项、第十五条规定的，责令限期改正，可以对经营者处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_d2131391aadc_21 := inBand 50000 200000
theorem rule_d2131391aadc_21 (fen : Nat) :
    check_d2131391aadc_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d2131391aadc_21 49999, check_d2131391aadc_21 50000, check_d2131391aadc_21 200000, check_d2131391aadc_21 200001) =
    (false, true, true, false) := by decide

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文
第二十七条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_3ec540925055_27 := reached 20180901
theorem rule_3ec540925055_27 (d : Nat) (h : check_3ec540925055_27 d) (later : Nat) (le : d ≤ later) :
    check_3ec540925055_27 later := reached_later h le
example : ¬ check_3ec540925055_27 20180831 ∧ check_3ec540925055_27 20180901 := by
  unfold check_3ec540925055_27 reached
  decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第三十八条　违反本条例规定，未遵守国家有关禁止、限制生产、销售不可降解塑料袋等一次性塑料制品的规定的，由市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额一倍以上三倍以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销许可证。
违反本条例规定，未遵守国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定，由商务、邮政等主管部门责令改正，对企业事业单位处1万元以上10万元以下的罚款，对其他生产经营者处500元以上5000元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_8e05d4791ce3_38 := inBand 1000000 10000000
theorem rule_8e05d4791ce3_38 (fen : Nat) :
    check_8e05d4791ce3_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8e05d4791ce3_38 999999, check_8e05d4791ce3_38 1000000, check_8e05d4791ce3_38 10000000, check_8e05d4791ce3_38 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第三十九条　生产经营者违反本条例规定，未遵守限制商品过度包装的强制性标准的，由市场监管部门责令改正；拒不改正的，处2000元以上2万元以下罚款；情节严重的，处2万元以上10万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_8e05d4791ce3_39 := inBand 200000 2000000
theorem rule_8e05d4791ce3_39 (fen : Nat) :
    check_8e05d4791ce3_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8e05d4791ce3_39 199999, check_8e05d4791ce3_39 200000, check_8e05d4791ce3_39 2000000, check_8e05d4791ce3_39 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第四十条　单位和个人违反本条例规定，由城市管理部门按照下列规定进行处罚：
（一）未在指定地点分类投放生活垃圾的，责令改正，拒不改正的，对单位处5万元以上50万元以下罚款，对个人处50元以上200元以下罚款；
（二）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，对单位责令停止违法行为，采取治理措施消除污染，没收违法所得，并处10万元以上100万元以下罚款，对个人责令改正，处100元以上1000元以下罚款；
（三）在城市规划区内将装修垃圾等建筑垃圾混入生活垃圾的，责令限期改正，对单位没收违法所得，并处10万元以上100万元以下罚款，对个人处100元以上1000元以下罚款。
依据前款规定应当受到罚款处罚的个人，经教育、劝诫后自觉履行法定义务，并自愿参加生活垃圾分类等社区服务活动的，可以依法从轻、减轻或者不予处罚。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_8e05d4791ce3_40 := inBand 5000000 50000000
theorem rule_8e05d4791ce3_40 (fen : Nat) :
    check_8e05d4791ce3_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8e05d4791ce3_40 4999999, check_8e05d4791ce3_40 5000000, check_8e05d4791ce3_40 50000000, check_8e05d4791ce3_40 50000001) =
    (false, true, true, false) := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第四十一条　管理责任人违反本条例规定，未按照相关规定设置和管理生活垃圾分类收集容器的，由城市管理部门责令限期改正，并可处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_8e05d4791ce3_41 := inBand 50000 500000
theorem rule_8e05d4791ce3_41 (fen : Nat) :
    check_8e05d4791ce3_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8e05d4791ce3_41 49999, check_8e05d4791ce3_41 50000, check_8e05d4791ce3_41 500000, check_8e05d4791ce3_41 500001) =
    (false, true, true, false) := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第四十三条　从事生活垃圾经营性清扫、收集、运输的单位违反本条例规定，有下列行为之一的，由城市管理部门按照下列规定进行处罚：
（一）未按照环境卫生作业标准和作业规范，在规定的时间内及时清扫、收运生活垃圾的；
（二）清扫、收运生活垃圾后，未对生活垃圾收集设施及时保洁、复位，清理作业场地，保持生活垃圾收集设施和周边环境的干净整洁的；
（三）用于收集、运输生活垃圾的车辆、船舶未做到密闭、完好、整洁的；
有前款行为之一的，责令限期改正，并可处5000元以上3万元以下罚款。
任一情形 · 「从事生活垃圾经营性清扫、收集、运输的单位违反本条例规定，有下列行为之一的，由城市管理部门按照下列规定进行处罚：」
-/
def check_8e05d4791ce3_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8e05d4791ce3_43 (x1 x2 x3 : Bool) :
    check_8e05d4791ce3_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8e05d4791ce3_43, and_assoc]
example : (check_8e05d4791ce3_43 false false false, check_8e05d4791ce3_43 false false true, check_8e05d4791ce3_43 true false false) =
    (false, true, true) := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第四十四条　生活垃圾经营性处置单位违反本条例规定，有下列行为之一，由城市管理部门责令限期改正，并可处3万元以上10万元以下罚款；造成损失的，依法承担赔偿责任：
（一）未按照国家有关规定和技术标准，处置生活垃圾的；
（二）未按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染的；
（三）未按照城市管理部门规定的时间和要求接收生活垃圾的；
（四）未按照要求配备生活垃圾处置设备、设施，保证设施、设备运行良好的；
（五）未保证生活垃圾处置站、场（厂）环境整洁的；
（六）未按照要求配备合格的管理人员及操作人员的；
（七）未按照要求对每日收运、进出场站、处置的生活垃圾进行计量，将统计数据和报表报送所在地城市管理部门的；
（八）未按照要求定期进行水、气、土壤等环境影响监测，对生活垃圾处理设施的性能和环保指标进行检测、评价，向所在地城市管理部门报告检测、评价结果的。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_8e05d4791ce3_44 := inBand 3000000 10000000
theorem rule_8e05d4791ce3_44 (fen : Nat) :
    check_8e05d4791ce3_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_8e05d4791ce3_44 2999999, check_8e05d4791ce3_44 3000000, check_8e05d4791ce3_44 10000000, check_8e05d4791ce3_44 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第十条　生猪定点屠宰厂（场）选址，应当符合下列条件：
（一）云南省生猪屠宰行业发展规划要求；
（二）与居民生活区、学校、医院等公共场所的距离符合国家和省的规定；
（三）远离产生污染源的工业企业或者其他场所、受污染的水体以及虫害大量孳生的场所；
（四）长江、滇池、阳宗海、牛栏江、饮用水水源保护区等生态环境保护相关要求；
（五）法律、法规规定的其他条件。
全部条件 · 「生猪定点屠宰厂（场）选址，应当符合下列条件：」
-/
def check_a2b58e7ec9d4_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_a2b58e7ec9d4_10 (x1 x2 x3 x4 x5 : Bool) :
    check_a2b58e7ec9d4_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_a2b58e7ec9d4_10, and_assoc]
example : (check_a2b58e7ec9d4_10 true true true true true, check_a2b58e7ec9d4_10 true true true true false, check_a2b58e7ec9d4_10 false true true true true) =
    (true, false, false) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第十一条　生猪定点屠宰厂（场）的设置，应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的水源条件；
（二）有符合国家规定要求的待宰间、屠宰间、急宰间、检验室以及生猪屠宰设备和运载工具；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的兽医卫生检验人员；
（五）有符合国家规定要求的检验设备、消毒设施以及符合环境保护要求的污染防治设施；
（六）有病害生猪及生猪产品无害化处理设施或者无害化处理委托协议；
（七）依法取得动物防疫条件合格证。
全部条件 · 「生猪定点屠宰厂（场）的设置，应当具备下列条件：」
-/
def check_a2b58e7ec9d4_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_a2b58e7ec9d4_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a2b58e7ec9d4_11 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_a2b58e7ec9d4_11, and_assoc]
example : (check_a2b58e7ec9d4_11 true true true true true true true, check_a2b58e7ec9d4_11 true true true true true true false, check_a2b58e7ec9d4_11 false true true true true true true) =
    (true, false, false) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第四十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_a2b58e7ec9d4_41 := reached 20250101
theorem rule_a2b58e7ec9d4_41 (d : Nat) (h : check_a2b58e7ec9d4_41 d) (later : Nat) (le : d ≤ later) :
    check_a2b58e7ec9d4_41 later := reached_later h le
example : ¬ check_a2b58e7ec9d4_41 20241231 ∧ check_a2b58e7ec9d4_41 20250101 := by
  unfold check_a2b58e7ec9d4_41 reached
  decide

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文
第三十八条　单位或者个人有下列情形之一的，自确定之日起三年内，凡申请政府资助项目、申报政府奖励、参与政府项目招标和本行政区域有关展会活动的，市、县（市、区）人民政府有关部门或者展会组织者不予受理：
（一）侵犯知识产权构成犯罪的；
（二）侵犯知识产权受到行政处罚，且后果严重的；
（三）以虚假知识产权材料骗取政府项目、资金、奖励的；
（四）拒不执行知识产权行政处理决定和司法裁决的。
任一情形 · 「单位或者个人有下列情形之一的，自确定之日起三年内，凡申请政府资助项目、申报政府奖励、参与政府项目招标和本行政区域有关展会活动的，市、县（市、区）人民政府有关部门或者展会组织者不予受理：」
-/
def check_6932ab7639aa_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6932ab7639aa_38 (x1 x2 x3 x4 : Bool) :
    check_6932ab7639aa_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6932ab7639aa_38, and_assoc]
example : (check_6932ab7639aa_38 false false false false, check_6932ab7639aa_38 false false false true, check_6932ab7639aa_38 true false false false) =
    (false, true, true) := by decide

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文
第十四条　在石寨山大遗址保护范围内禁止下列行为：
（一）擅自进行无人机航拍、遥感探测、开渠、打井、深翻土地、垦荒、建坟、立碑等作业；
（二）种植危害地下文物安全的植物；
（三）破坏、损毁、涂污文物本体及文物保护单位标志、界桩等附属设施，擅自移动、拆除文物保护设施；
（四）危害石寨山大遗址安全和法律、法规禁止的其他行为。
禁止行为 · 「在石寨山大遗址保护范围内禁止下列行为：」
-/
def check_f78206499c73_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f78206499c73_14 (x1 x2 x3 x4 : Bool) :
    check_f78206499c73_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f78206499c73_14, and_assoc]
example : (check_f78206499c73_14 false false false false, check_f78206499c73_14 false false false true, check_f78206499c73_14 true false false false) =
    (false, true, true) := by decide

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文
第二十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_f78206499c73_25 := reached 20250501
theorem rule_f78206499c73_25 (d : Nat) (h : check_f78206499c73_25 d) (later : Nat) (le : d ≤ later) :
    check_f78206499c73_25 later := reached_later h le
example : ¬ check_f78206499c73_25 20250430 ∧ check_f78206499c73_25 20250501 := by
  unfold check_f78206499c73_25 reached
  decide

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文
第三十三条　违反本条例第十七条规定的，由石林风景名胜区管理机构没收所销售、运输、购买的石景和违法所得；销售者和购买者恶意串通的，分别并处5万元以上15万元以下罚款。明知是本条例禁止销售、购买的石景而运输的，对运输者并处5000元以上2万元以下罚款。
罚款区间 · 「5万元以上15万元以下罚款」
-/
def check_55771e4f3040_33 := inBand 5000000 15000000
theorem rule_55771e4f3040_33 (fen : Nat) :
    check_55771e4f3040_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_55771e4f3040_33 4999999, check_55771e4f3040_33 5000000, check_55771e4f3040_33 15000000, check_55771e4f3040_33 15000001) =
    (false, true, true, false) := by decide

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文
第三十五条　违反本条例第三十条规定的，由石林风景名胜区管理机构责令改正，处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_55771e4f3040_35 := inBand 5000 20000
theorem rule_55771e4f3040_35 (fen : Nat) :
    check_55771e4f3040_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_55771e4f3040_35 4999, check_55771e4f3040_35 5000, check_55771e4f3040_35 20000, check_55771e4f3040_35 20001) =
    (false, true, true, false) := by decide

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文
第四十七条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_b32455d340b4_47 := reached 20220701
theorem rule_b32455d340b4_47 (d : Nat) (h : check_b32455d340b4_47 d) (later : Nat) (le : d ≤ later) :
    check_b32455d340b4_47 later := reached_later h le
example : ¬ check_b32455d340b4_47 20220630 ∧ check_b32455d340b4_47 20220701 := by
  unfold check_b32455d340b4_47 reached
  decide

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文
第五十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_9a320f1e1525_51 := reached 20250101
theorem rule_9a320f1e1525_51 (d : Nat) (h : check_9a320f1e1525_51 d) (later : Nat) (le : d ≤ later) :
    check_9a320f1e1525_51 later := reached_later h le
example : ¬ check_9a320f1e1525_51 20241231 ∧ check_9a320f1e1525_51 20250101 := by
  unfold check_9a320f1e1525_51 reached
  decide

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文
第十三条　赡养人应当履行对老年人精神上慰藉的义务，营造和睦关爱的家庭氛围。家庭成员应当尊重老年人的生活方式、关心老年人的精神需求。
家庭成员应当经常看望或者以电话、网络、书信等方式问候与家庭成员分开居住或者入住养老机构的老年人；对于赡养人连续3个月无故未看望的，老年人或者老年人入住的养老机构可以向老年人的赡养人所在单位、居住地的村（居）民委员会提出要求或者建议，收到要求或者建议的单位、村（居）民委员会应当在5个工作日内督促老年人的赡养人前往看望。
工作日数余量 · 「5个工作日内」
-/
def check_5e3c948f57b0_13 := remaining .workday 5
theorem rule_5e3c948f57b0_13 (used : Nat) :
    (∃ r : Int, check_5e3c948f57b0_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5e3c948f57b0_13 .workday 4, check_5e3c948f57b0_13 .workday 5, check_5e3c948f57b0_13 .workday 6, check_5e3c948f57b0_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文
第五十一条　市、县（市、区）人民政府及其有关部门对有下列行为之一的，可以将其纳入社会诚信体系进行管理：
（一）对老年人负有赡养、扶养义务而拒绝赡养、扶养的；
（二）歧视、侮辱、虐待或者遗弃老年人的；
（三）干涉老年人婚姻自由的；
（四）侵害老年人财产权利、居住权利的；
（五）不按照规定给予护理时间的；
（六）其他严重损害老年人权益的。
任一情形 · 「市、县（市、区）人民政府及其有关部门对有下列行为之一的，可以将其纳入社会诚信体系进行管理：」
-/
def check_5e3c948f57b0_51 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5e3c948f57b0_51 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5e3c948f57b0_51 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5e3c948f57b0_51, and_assoc]
example : (check_5e3c948f57b0_51 false false false false false false, check_5e3c948f57b0_51 false false false false false true, check_5e3c948f57b0_51 true false false false false false) =
    (false, true, true) := by decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文
第十六条　节能行政主管部门和相关部门在监督管理中发现重点用能单位有下列情形之一的，应当开展现场调查，责令实施能源审计：
（一）未实现上年度节能目标的；
（二）对能源计量数据、统计数据弄虚作假的；
（三）能源利用效率明显低于同行业平均水平的；
（四）节能管理制度不健全、节能措施不落实的；
（五）其他严重违反节能降耗规定的行为。
任一情形 · 「节能行政主管部门和相关部门在监督管理中发现重点用能单位有下列情形之一的，应当开展现场调查，责令实施能源审计：」
-/
def check_961704906fb9_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_961704906fb9_16 (x1 x2 x3 x4 x5 : Bool) :
    check_961704906fb9_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_961704906fb9_16, and_assoc]
example : (check_961704906fb9_16 false false false false false, check_961704906fb9_16 false false false false true, check_961704906fb9_16 true false false false false) =
    (false, true, true) := by decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文
第四十条　违反本条例第二十条第二款规定，节能服务机构提供虚假信息的，按管理权限由节能行政主管部门责令改正，没收违法所得，并处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_961704906fb9_40 := inBand 5000000 10000000
theorem rule_961704906fb9_40 (fen : Nat) :
    check_961704906fb9_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_961704906fb9_40 4999999, check_961704906fb9_40 5000000, check_961704906fb9_40 10000000, check_961704906fb9_40 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文
第四十一条　违反本条例第二十一条规定，重点用能单位未设立能源管理和能源计量岗位、确定能源管理和能源计量人员的，由节能行政主管部门责令限期改正；逾期不改正的，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_961704906fb9_41 := inBand 1000000 3000000
theorem rule_961704906fb9_41 (fen : Nat) :
    check_961704906fb9_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_961704906fb9_41 999999, check_961704906fb9_41 1000000, check_961704906fb9_41 3000000, check_961704906fb9_41 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文
第四十二条　违反本条例第二十四条规定的，由住房和城乡建设行政主管部门责令建设单位停止建设，限期整改；逾期未整改的，处以20万元以上50万元以下罚款。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_961704906fb9_42 := inBand 20000000 50000000
theorem rule_961704906fb9_42 (fen : Nat) :
    check_961704906fb9_42 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_961704906fb9_42 19999999, check_961704906fb9_42 20000000, check_961704906fb9_42 50000000, check_961704906fb9_42 50000001) =
    (false, true, true, false) := by decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文
第四十三条　违反本条例第二十五条规定的，由住房和城乡建设行政主管部门责令限期整改；逾期未整改的，责令停止销售，处以3万元以上5万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_961704906fb9_43 := inBand 3000000 5000000
theorem rule_961704906fb9_43 (fen : Nat) :
    check_961704906fb9_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_961704906fb9_43 2999999, check_961704906fb9_43 3000000, check_961704906fb9_43 5000000, check_961704906fb9_43 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第三十九条　机动车驾驶人不得有下列行为：
（一）持有本人两本以上《中华人民共和国机动车驾驶证》；
（二）使用失效的驾驶证；
（三）驾驶机动车在禁行时间内或者禁行的道路上行驶；
（四）在实习期内驾驶牵引车或者被牵引车；
（五）持地方驾驶证驾驶军队、武警号牌机动车；
（六）驾驶非法改装的机动车上道路行驶。
禁止行为 · 「机动车驾驶人不得有下列行为：」
-/
def check_fbea430a187b_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fbea430a187b_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fbea430a187b_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fbea430a187b_39, and_assoc]
example : (check_fbea430a187b_39 false false false false false false, check_fbea430a187b_39 false false false false false true, check_fbea430a187b_39 true false false false false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第四十条　单位和个人不得有下列行为：
（一）转借、涂改、挪用、重领、冒领机动车号牌、行驶证、驾驶证及其他交通管理证件；
（二）伪造、变造或者使用伪造、变造的交通管理证件；
（三）利用虚假手续申办与交通管理有关的业务；
（四）使用有关交通管理的失效证件。
禁止行为 · 「单位和个人不得有下列行为：」
-/
def check_fbea430a187b_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fbea430a187b_40 (x1 x2 x3 x4 : Bool) :
    check_fbea430a187b_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fbea430a187b_40, and_assoc]
example : (check_fbea430a187b_40 false false false false, check_fbea430a187b_40 false false false true, check_fbea430a187b_40 true false false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第四十四条　驾驶非机动车不得有下列行为：
（一）在人行道、人行横道、过街通道、广场、步行街区等路段骑行；
（二）进入高速公路、城市快速路、立交桥、高架桥或者其他封闭的专用车道；
（三）逆向行驶；
（四）加装遮阳伞、雨篷等妨碍交通安全的装置；
（五）拼装或者擅自改装电动自行车，拆除限速装置；
（六）在电动自行车上安装并使用高分贝喇叭、音响等设备；
（七）违反载人、载物规定；
（八）牵引其他轮式工具。
禁止行为 · 「驾驶非机动车不得有下列行为：」
-/
def check_fbea430a187b_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fbea430a187b_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fbea430a187b_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fbea430a187b_44, and_assoc]
example : (check_fbea430a187b_44 false false false false false false false false, check_fbea430a187b_44 false false false false false false false true, check_fbea430a187b_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第五十条　相关行政管理部门应当定期研究分析道路交通拥堵发生的情况和原因，有下列情形之一，及时制定疏解道路交通拥堵方案并组织实施：
（一）道路通行条件不能满足通行需要，机动车道、非机动车道、人行道、交通安全设施、道路停车泊位设置不合理的；
（二）公共汽车、长途汽车的行驶线路和站点设置不合理的。
任一情形 · 「相关行政管理部门应当定期研究分析道路交通拥堵发生的情况和原因，有下列情形之一，及时制定疏解道路交通拥堵方案并组织实施：」
-/
def check_fbea430a187b_50 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fbea430a187b_50 (x1 x2 : Bool) :
    check_fbea430a187b_50 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fbea430a187b_50]
example : (check_fbea430a187b_50 false false, check_fbea430a187b_50 false true, check_fbea430a187b_50 true false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十一条　驾驶电动自行车有下列情形之一的，处50元罚款：
（一）未按规定登记，未悬挂电动自行车号牌或者故意遮挡、污损号牌的；
（二）违反交通信号灯或者不服从交通警察、交通协管员指挥、管理的；
（三）逆向行驶或者驶入高速公路、城市快速路、高架桥及立交桥上层、步行街或者其他禁止电动自行车通行区域的；
（四）在设置有非机动车道的道路上驶入机动车道的；
（五）在人行道、人行横道、过街天桥或者过街地下通道以及横过机动车道时不下车推行的；
（六）违反规定载人、载物的；
（七）加装遮阳伞、雨篷或者使用高分贝喇叭、音响等设备的；
（八）牵引其他轮式工具；
（九）违反规定停放电动自行车，影响车辆、行人通行的。
任一情形 · 「驾驶电动自行车有下列情形之一的，处50元罚款：」
-/
def check_fbea430a187b_71 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_fbea430a187b_71 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_fbea430a187b_71 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_fbea430a187b_71, and_assoc]
example : (check_fbea430a187b_71 false false false false false false false false false, check_fbea430a187b_71 false false false false false false false false true, check_fbea430a187b_71 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十三条　驾驶营运客车有下列行为之一的，处100元罚款：
（一）公共汽车不按规定进出站点的；
（二）公共汽车在交叉路口遇放行信号不能进入前方站点，不在本车道停止线内等候的；
（三）城市客运出租汽车不按规定上下乘客的；
（四）不按规定时间、路线行驶的；
（五）在道路上停车等候、沿街揽客或者在站点外上下乘客的；
（六）其他营运客车挤占公共汽车站点的。
任一情形 · 「驾驶营运客车有下列行为之一的，处100元罚款：」
-/
def check_fbea430a187b_73 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fbea430a187b_73 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fbea430a187b_73 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fbea430a187b_73, and_assoc]
example : (check_fbea430a187b_73 false false false false false false, check_fbea430a187b_73 false false false false false true, check_fbea430a187b_73 true false false false false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十四条　机动车驾驶人有下列行为之一的，处200元罚款：
（一）持地方驾驶证驾驶军队、武警号牌机动车的；
（二）使用失效的与交通管理有关的证件的；
（三）在禁行时间内或者禁行的道路上行驶的；
（四）骑线行驶或者占用快速车道低速行驶的。
任一情形 · 「机动车驾驶人有下列行为之一的，处200元罚款：」
-/
def check_fbea430a187b_74 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fbea430a187b_74 (x1 x2 x3 x4 : Bool) :
    check_fbea430a187b_74 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fbea430a187b_74, and_assoc]
example : (check_fbea430a187b_74 false false false false, check_fbea430a187b_74 false false false true, check_fbea430a187b_74 true false false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十五条　机动车教练员在教学期间有下列行为之一的，处200元罚款：
（一）教练车不按指定路线、时间行驶的；
（二）教练车搭乘与教学无关人员的；
（三）不按规定安装教练员能够控制车辆安全行驶的必要装置的。
任一情形 · 「机动车教练员在教学期间有下列行为之一的，处200元罚款：」
-/
def check_fbea430a187b_75 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fbea430a187b_75 (x1 x2 x3 : Bool) :
    check_fbea430a187b_75 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fbea430a187b_75, and_assoc]
example : (check_fbea430a187b_75 false false false, check_fbea430a187b_75 false false true, check_fbea430a187b_75 true false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十六条　机动车发生故障或者交通事故时有下列行为之一的，处200元罚款：
（一）发生交通事故未按规定撤离现场的；
（二）车辆发生故障不及时移开的；
（三）不按规定设置警告标志的。
任一情形 · 「机动车发生故障或者交通事故时有下列行为之一的，处200元罚款：」
-/
def check_fbea430a187b_76 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fbea430a187b_76 (x1 x2 x3 : Bool) :
    check_fbea430a187b_76 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fbea430a187b_76, and_assoc]
example : (check_fbea430a187b_76 false false false, check_fbea430a187b_76 false false true, check_fbea430a187b_76 true false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十七条　有下列行为之一的，处200元以上1000元以下罚款，可以并处吊销机动车驾驶证：
（一）利用虚假手续申办与交通管理有关业务的；
（二）同一车辆拥有两本（副）以上机动车行驶证、号牌或者其他证件的；
（三）转借、涂改、挪用、重领、冒领机动车号牌、行驶证、驾驶证及其他交通管理证件的；
（四）伪造、变造或者使用伪造、变造除机动车登记证书、号牌、行驶证、驾驶证以外的其他交通管理证件的；
（五）低速载货汽车、三轮汽车、拖拉机从事经营性客运活动的；
（六）机动车教练员饮酒后从事教学活动的；
（七）叉车、挖掘机、装载机以及景区、企业内部使用的车辆上道路行驶的；
（八）在处理交通违法过程中，伪造、隐匿证据或者提供虚假证言，妨碍公安机关交通管理部门依法办案的。
任一情形 · 「有下列行为之一的，处200元以上1000元以下罚款，可以并处吊销机动车驾驶证：」
-/
def check_fbea430a187b_77 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fbea430a187b_77 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fbea430a187b_77 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fbea430a187b_77, and_assoc]
example : (check_fbea430a187b_77 false false false false false false false false, check_fbea430a187b_77 false false false false false false false true, check_fbea430a187b_77 true false false false false false false false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第七十八条　发生交通事故有下列情形之一的，处1000元以上2000元以下罚款，并处吊销机动车驾驶证：
（一）破坏、伪造道路交通事故现场的；
（二）隐瞒交通事故事实的；
（三）故意毁灭证据或提供伪证的；
（四）顶替或者冒充肇事驾驶人的；
（五）为达到非法目的制造道路交通事故的。
强迫、指使他人实施上述行为之一的，依照前款规定处罚。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_fbea430a187b_78 := inBand 100000 200000
theorem rule_fbea430a187b_78 (fen : Nat) :
    check_fbea430a187b_78 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_fbea430a187b_78 99999, check_fbea430a187b_78 100000, check_fbea430a187b_78 200000, check_fbea430a187b_78 200001) =
    (false, true, true, false) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第八十三条　他人替代记分的，由公安机关交通管理部门处500元以上1000元以下罚款；替代他人记分的，处1000元以上2000元以下罚款，情节严重的，并处暂扣1个月以上3个月以下机动车驾驶证；介绍替代记分的，处2000元以上1万元以下罚款。替代他人记分或者介绍替代记分有违法所得的，没收违法所得。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_fbea430a187b_83 := inBand 50000 100000
theorem rule_fbea430a187b_83 (fen : Nat) :
    check_fbea430a187b_83 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_fbea430a187b_83 49999, check_fbea430a187b_83 50000, check_fbea430a187b_83 100000, check_fbea430a187b_83 100001) =
    (false, true, true, false) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第八十四条　驾驶摩托车从事经营性客运活动的，由公安机关交通管理部门扣留车辆，处200元以上1000元以下罚款；再次被查获的，收缴车辆，并处吊销机动车驾驶证。
驾驶电动自行车从事经营性客运活动的，由公安机关交通管理部门扣留车辆，处200元以上500元以下罚款；再次被查获的，对电动自行车予以收缴后销毁。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_fbea430a187b_84 := inBand 20000 100000
theorem rule_fbea430a187b_84 (fen : Nat) :
    check_fbea430a187b_84 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_fbea430a187b_84 19999, check_fbea430a187b_84 20000, check_fbea430a187b_84 100000, check_fbea430a187b_84 100001) =
    (false, true, true, false) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第八十五条　机动车驾驶人有下列情形之一的，吊销机动车驾驶证：
（一）吸食、注射毒品或者服用依赖性精神药品成瘾未戒除的；
（二）持有本人两本以上《中华人民共和国机动车驾驶证》的。
任一情形 · 「机动车驾驶人有下列情形之一的，吊销机动车驾驶证：」
-/
def check_fbea430a187b_85 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fbea430a187b_85 (x1 x2 : Bool) :
    check_fbea430a187b_85 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fbea430a187b_85]
example : (check_fbea430a187b_85 false false, check_fbea430a187b_85 false true, check_fbea430a187b_85 true false) =
    (false, true, true) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第八十六条　擅自占用、移动、撤除、污损、毁坏交通信号灯、交通标志、标线或者其他交通设施的，处200元以上1000元以下罚款，造成损失的，依法赔偿。
擅自设置、占用、撤销道路停车泊位，或者在停车泊位内设置停车障碍的，由公安机关交通管理部门责令恢复原状，处1000元以上5000元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_fbea430a187b_86 := inBand 20000 100000
theorem rule_fbea430a187b_86 (fen : Nat) :
    check_fbea430a187b_86 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_fbea430a187b_86 19999, check_fbea430a187b_86 20000, check_fbea430a187b_86 100000, check_fbea430a187b_86 100001) =
    (false, true, true, false) := by decide

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文
第三十二条　本条例自2018年7月1日起施行。
施行日 · 「本条例自2018年7月1日起施行。」
-/
def check_7574ffbe1e09_32 := reached 20180701
theorem rule_7574ffbe1e09_32 (d : Nat) (h : check_7574ffbe1e09_32 d) (later : Nat) (le : d ≤ later) :
    check_7574ffbe1e09_32 later := reached_later h le
example : ¬ check_7574ffbe1e09_32 20180630 ∧ check_7574ffbe1e09_32 20180701 := by
  unfold check_7574ffbe1e09_32 reached
  decide

end LocalLaw.Supplement
