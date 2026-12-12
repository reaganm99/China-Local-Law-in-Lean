import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第五十二条　业主委员会应当与业主大会依法选聘的物业服务企业签订物业服务合同。
物业服务企业应当自物业服务合同签订之日起三十日内，将物业服务合同报县（区）物业管理行政主管部门备案。
期限余量 · 「自物业服务合同签订之日起三十日内」
-/
def left_ff80818199e72d6e019a571755613266 := remaining .day 30
theorem rule_ff80818199e72d6e019a571755613266 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a571755613266 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72d6e019a571755613266 .day 29, left_ff80818199e72d6e019a571755613266 .day 30, left_ff80818199e72d6e019a571755613266 .day 31, left_ff80818199e72d6e019a571755613266 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第十五条　公安机关应当自收到养犬登记申请之日起七个工作日内完成审核。符合条件的，予以登记并及时发放养犬登记证、犬牌；不符合条件的，不予登记，说明理由，并告知养犬人十日内将犬只自行妥善处置或者送交犬只留检机构。
养犬登记证、犬牌损毁或者遗失的，养犬人应当在十五日内申请补办。
期限余量 · 「自收到养犬登记申请之日起七个工作日内」
-/
def left_ff80818194a5cf2901954150da2226ea := remaining .workday 7
theorem rule_ff80818194a5cf2901954150da2226ea (used : Nat) :
    (∃ r : Int, left_ff80818194a5cf2901954150da2226ea .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818194a5cf2901954150da2226ea .workday 6, left_ff80818194a5cf2901954150da2226ea .workday 7, left_ff80818194a5cf2901954150da2226ea .workday 8, left_ff80818194a5cf2901954150da2226ea .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文
第二十五条　违反本条例第十一条第二款规定，擅自移动、损毁重要农村水体管护标志的，由县（区）水行政主管部门责令停止违法行为，恢复原状，可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819c46fcc5019c97bf2bf5283d := inBand 20000 100000
theorem rule_ff8081819c46fcc5019c97bf2bf5283d (fen : Nat) :
    fine_ff8081819c46fcc5019c97bf2bf5283d fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819c46fcc5019c97bf2bf5283d 19999, fine_ff8081819c46fcc5019c97bf2bf5283d 20000, fine_ff8081819c46fcc5019c97bf2bf5283d 100000, fine_ff8081819c46fcc5019c97bf2bf5283d 100001) =
    (false, true, true, false) := by decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文
第三十条　违反本条例第十八条第一项规定，农贸市场开办者未配置符合标准的视频安防监控设施、防冲撞装置，或者未保持相关设施、装置正常运行的，由公安机关责令限期改正，给予警告；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181927f127601941bab2a8e7cdc := inBand 50000 200000
theorem rule_ff808181927f127601941bab2a8e7cdc (fen : Nat) :
    fine_ff808181927f127601941bab2a8e7cdc fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181927f127601941bab2a8e7cdc 49999, fine_ff808181927f127601941bab2a8e7cdc 50000, fine_ff808181927f127601941bab2a8e7cdc 200000, fine_ff808181927f127601941bab2a8e7cdc 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第五十八条　市人民代表大会及其常务委员会制定的地方性法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff8081818f19d70e018f61f6bfea5ad9 := remaining .day 15
theorem rule_ff8081818f19d70e018f61f6bfea5ad9 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f61f6bfea5ad9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d70e018f61f6bfea5ad9 .day 14, left_ff8081818f19d70e018f61f6bfea5ad9 .day 15, left_ff8081818f19d70e018f61f6bfea5ad9 .day 16, left_ff8081818f19d70e018f61f6bfea5ad9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文
第三十条　违反本条例第十六条规定，在古黄河、西民便河河道管理范围内的堤顶或者河道迎水坡上种植农作物的，由水行政主管部门责令停止违法行为，限期改正或者采取其他补救措施，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff54a6401a08509cbd61121 := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a08509cbd61121 (fen : Nat) :
    fine_ff8081819ff54a6401a08509cbd61121 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08509cbd61121 999999, fine_ff8081819ff54a6401a08509cbd61121 1000000, fine_ff8081819ff54a6401a08509cbd61121 3000000, fine_ff8081819ff54a6401a08509cbd61121 3000001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文
第十九条　违反本条例第十三条第一款第一项至第五项规定，不遵守城市快速路通行规定的，由公安机关交通管理部门对驾驶人处二百元罚款。
违反本条例第十三条第一款第六项规定，在城市快速路上下人员、装卸货物的，由公安机关交通管理部门对驾驶人处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181971b89730197c4c5949b12ad := inBand 50000 200000
theorem rule_ff808181971b89730197c4c5949b12ad (fen : Nat) :
    fine_ff808181971b89730197c4c5949b12ad fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181971b89730197c4c5949b12ad 49999, fine_ff808181971b89730197c4c5949b12ad 50000, fine_ff808181971b89730197c4c5949b12ad 200000, fine_ff808181971b89730197c4c5949b12ad 200001) =
    (false, true, true, false) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第三十条　管线工程竣工后，管线工程建设单位应当组织竣工验收。管线工程竣工验收合格后，方可交付使用。
自管线工程竣工验收合格之日起十五日内，管线工程建设单位应当将竣工验收情况报管线行业主管部门备案。
期限余量 · 「自管线工程竣工验收合格之日起十五日内」
-/
def left_ff8081817e008eb5017e0ac6e9242abb := remaining .day 15
theorem rule_ff8081817e008eb5017e0ac6e9242abb (used : Nat) :
    (∃ r : Int, left_ff8081817e008eb5017e0ac6e9242abb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817e008eb5017e0ac6e9242abb .day 14, left_ff8081817e008eb5017e0ac6e9242abb .day 15, left_ff8081817e008eb5017e0ac6e9242abb .day 16, left_ff8081817e008eb5017e0ac6e9242abb .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第二十九条　申请临时占用城市绿地的，应当提交下列资料：
（一）申请书；
（二）拟占用绿地的位置、面积、附着物等情况；
（三）工程立项或者用地、规划等有效证明文件；
（四）绿地恢复承诺书。
绿化行政主管部门应当对申报资料进行审核，现场核实拟占用绿地情况，并自受理之日起五个工作日内作出是否许可的决定。不予许可的，应当书面说明理由。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_4028abcc61277793016127c4be650593 := remaining .workday 5
theorem rule_4028abcc61277793016127c4be650593 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c4be650593 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127c4be650593 .workday 4, left_4028abcc61277793016127c4be650593 .workday 5, left_4028abcc61277793016127c4be650593 .workday 6, left_4028abcc61277793016127c4be650593 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文
第十三条　任何单位和个人发现疑似为大运河文化遗产的建（构）筑物、设施场所、遗迹遗存等，应当及时向文化广电和旅游（文物）部门报告。
文化广电和旅游（文物）部门收到报告后，应当立即开展调查，并在七个工作日内提出处理意见。经初步认定具有保护价值的，应当确定为预先保护对象，并自确定之日起七个工作日内向所有权人、使用人发出预先保护通知，参照大运河文化遗产保护要求采取相应的保护措施。
预先保护通知发出之日起六十日内，市文化广电和旅游（文物）部门应当会同有关部门决定是否列入保护名录；经认定列入保护名录的，市文化广电和旅游（文物）部门应当及时告知所有权人、使用人。预先保护期届满未列入保护名录的，预先保护失效。
期限余量 · 「自确定之日起七个工作日内」
-/
def left_ff8081818c24df58018ca4d2928a4f3f := remaining .workday 7
theorem rule_ff8081818c24df58018ca4d2928a4f3f (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018ca4d2928a4f3f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818c24df58018ca4d2928a4f3f .workday 6, left_ff8081818c24df58018ca4d2928a4f3f .workday 7, left_ff8081818c24df58018ca4d2928a4f3f .workday 8, left_ff8081818c24df58018ca4d2928a4f3f .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文
第五十五条　生产经营单位违反本条例第十七条第二款规定，未按规定设置安全生产管理机构或者配备安全生产管理人员的，责令限期改正，处一万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80818188c8adb801892a1869575318 := inBand 1000000 10000000
theorem rule_ff80818188c8adb801892a1869575318 (fen : Nat) :
    fine_ff80818188c8adb801892a1869575318 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818188c8adb801892a1869575318 999999, fine_ff80818188c8adb801892a1869575318 1000000, fine_ff80818188c8adb801892a1869575318 10000000, fine_ff80818188c8adb801892a1869575318 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文
第三十三条　违反本条例第十二条第三项规定，产生工业固体废物的单位未按照有关标准和程序识别工业固体废物和副产品，将工业固体废物按照副产品进行使用、流通的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0850a389837c5 := inBand 10000000 100000000
theorem rule_ff8081819ff541ea01a0850a389837c5 (fen : Nat) :
    fine_ff8081819ff541ea01a0850a389837c5 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0850a389837c5 9999999, fine_ff8081819ff541ea01a0850a389837c5 10000000, fine_ff8081819ff541ea01a0850a389837c5 100000000, fine_ff8081819ff541ea01a0850a389837c5 100000001) =
    (false, true, true, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第二十五条　任何单位和个人不得伪造、涂改或者以出租、出借、倒卖等形式非法转让户外广告设施设置许可证。
设置者名称变更的，自市场监督管理部门核准变更之日起三十日内向管理部门备案。
期限余量 · 「自市场监督管理部门核准变更之日起三十日内」
-/
def left_ff808181927f093101941ba9de786e30 := remaining .day 30
theorem rule_ff808181927f093101941ba9de786e30 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101941ba9de786e30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f093101941ba9de786e30 .day 29, left_ff808181927f093101941ba9de786e30 .day 30, left_ff808181927f093101941ba9de786e30 .day 31, left_ff808181927f093101941ba9de786e30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第三十条　违反本条例第十条规定，建设工程施工单位未采取扬尘防治措施的，由住房和城乡建设、交通运输、水利等主管部门根据各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a0850831543792 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a0850831543792 (fen : Nat) :
    fine_ff8081819ff541ea01a0850831543792 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0850831543792 999999, fine_ff8081819ff541ea01a0850831543792 1000000, fine_ff8081819ff541ea01a0850831543792 10000000, fine_ff8081819ff541ea01a0850831543792 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文
第四十一条　违反本条例第十七条第一项规定，在丧事活动中进行淫秽、色情表演的，由文化和旅游部门责令停止违法行为，没收违法所得，并处以违法所得八倍以上十倍以下罚款；构成违反治安管理行为的，由公安机关依法予以治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本条例第十七条第二项规定，在城市街道两侧、居民小区、公园广场以及绿化带内焚烧祭祀物品的，由城市管理部门责令纠正违法行为，可以处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181927f093101941baaa5466e31 := inBand 5000 20000
theorem rule_ff808181927f093101941baaa5466e31 (fen : Nat) :
    fine_ff808181927f093101941baaa5466e31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181927f093101941baaa5466e31 4999, fine_ff808181927f093101941baaa5466e31 5000, fine_ff808181927f093101941baaa5466e31 20000, fine_ff808181927f093101941baaa5466e31 20001) =
    (false, true, true, false) := by decide

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文
第四十八条　违反本条例第四十三条规定，未取得旅行社业务经营许可从事旅行社经营业务的，由旅游主管部门或者市场监督管理部门责令改正，没收违法所得，并处以一万元以上十万元以下罚款；违法所得十万元以上的，并处以违法所得一倍以上五倍以下罚款；对有关责任人员，处以二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_2c90e5b96a292396016a68eb341a0771 := inBand 1000000 10000000
theorem rule_2c90e5b96a292396016a68eb341a0771 (fen : Nat) :
    fine_2c90e5b96a292396016a68eb341a0771 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5b96a292396016a68eb341a0771 999999, fine_2c90e5b96a292396016a68eb341a0771 1000000, fine_2c90e5b96a292396016a68eb341a0771 10000000, fine_2c90e5b96a292396016a68eb341a0771 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文
第三十一条　违反本条例第二十六条第六项规定，使用有毒、有污染的成井管材或者填料用于地下水取水工程建设的，由水行政主管部门责令停止违法行为，限期采取补救措施，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a08508c9761103 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a08508c9761103 (fen : Nat) :
    fine_ff8081819ff54a6401a08508c9761103 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08508c9761103 4999999, fine_ff8081819ff54a6401a08508c9761103 5000000, fine_ff8081819ff54a6401a08508c9761103 10000000, fine_ff8081819ff54a6401a08508c9761103 10000001) =
    (false, true, true, false) := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文
第四十九条　违反本条例第十七条规定，既有建筑未按照规定设置消防车通道、消防车登高操作场地标识的，由消防监管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819b697249019b739ad4d70456 := inBand 100000 500000
theorem rule_ff8081819b697249019b739ad4d70456 (fen : Nat) :
    fine_ff8081819b697249019b739ad4d70456 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819b697249019b739ad4d70456 99999, fine_ff8081819b697249019b739ad4d70456 100000, fine_ff8081819b697249019b739ad4d70456 500000, fine_ff8081819b697249019b739ad4d70456 500001) =
    (false, true, true, false) := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文
第四十三条　违反本条例第二十六条规定，生活垃圾收集、运输单位将已分类投放的生活垃圾混合收集、运输的，由城市管理部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a0850aa9302b27 := inBand 500000 5000000
theorem rule_ff8081819ff54ab801a0850aa9302b27 (fen : Nat) :
    fine_ff8081819ff54ab801a0850aa9302b27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0850aa9302b27 499999, fine_ff8081819ff54ab801a0850aa9302b27 500000, fine_ff8081819ff54ab801a0850aa9302b27 5000000, fine_ff8081819ff54ab801a0850aa9302b27 5000001) =
    (false, true, true, false) := by decide

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文
第四十五条　社会信用主体的公共信用信息向公共信用信息共享平台归集后，据以认定其信用状况的具有法律效力的文书被依法撤销、变更或者确认无效的，原公共信用信息提供单位应当自撤销、变更或者确认无效的法律文书生效之日起三个工作日内书面告知公共信用信息工作机构。公共信用信息工作机构应当在收到该书面告知之日起的两个工作日内撤销或者变更该信息。
期限余量 · 「自撤销、变更或者确认无效的法律文书生效之日起三个工作日内」
-/
def left_ff8081817e00906b017e0acaf98929ad := remaining .workday 3
theorem rule_ff8081817e00906b017e0acaf98929ad (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e0acaf98929ad .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081817e00906b017e0acaf98929ad .workday 2, left_ff8081817e00906b017e0acaf98929ad .workday 3, left_ff8081817e00906b017e0acaf98929ad .workday 4, left_ff8081817e00906b017e0acaf98929ad .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文
第二十条　对确需废弃的窨井，窨井盖维护管理责任主体应当在废弃之日起十日内拆除、封填，进行无害化、消险处理，将相关信息和资料报送相关行业主管部门，同步报送至数字化城市管理监督指挥机构，由数字化城市管理监督指挥机构上传至城市运行管理服务平台。
期限余量 · 「十日内」
-/
def left_ff80818199e72c4f019a571236992287 := remaining .day 10
theorem rule_ff80818199e72c4f019a571236992287 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a571236992287 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818199e72c4f019a571236992287 .day 9, left_ff80818199e72c4f019a571236992287 .day 10, left_ff80818199e72c4f019a571236992287 .day 11, left_ff80818199e72c4f019a571236992287 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文
第三十九条　违反本条例第十六条第一款第八项规定，在骆马湖湖区内圈圩养殖的，由水行政等主管部门按照各自职责责令停止违法行为，限期拆除并恢复原状，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff541ea01a0850947c937ab := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a0850947c937ab (fen : Nat) :
    fine_ff8081819ff541ea01a0850947c937ab fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0850947c937ab 999999, fine_ff8081819ff541ea01a0850947c937ab 1000000, fine_ff8081819ff541ea01a0850947c937ab 5000000, fine_ff8081819ff541ea01a0850947c937ab 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
