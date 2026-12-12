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

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文
第二十九条　市人民代表大会通过的法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_e2c60e2ae236_29 := remaining .day 15
theorem rule_e2c60e2ae236_29 (used : Nat) :
    (∃ r : Int, check_e2c60e2ae236_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e2c60e2ae236_29 .day 14, check_e2c60e2ae236_29 .day 15, check_e2c60e2ae236_29 .day 16, check_e2c60e2ae236_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文
第四十九条　常务委员会通过的法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_e2c60e2ae236_49 := remaining .day 15
theorem rule_e2c60e2ae236_49 (used : Nat) :
    (∃ r : Int, check_e2c60e2ae236_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e2c60e2ae236_49 .day 14, check_e2c60e2ae236_49 .day 15, check_e2c60e2ae236_49 .day 16, check_e2c60e2ae236_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文
第五十三条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
常务委员会通过的法规解释，应当自公布之日起七日内，由常务委员会报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起七日内」
-/
def check_e2c60e2ae236_53 := remaining .day 7
theorem rule_e2c60e2ae236_53 (used : Nat) :
    (∃ r : Int, check_e2c60e2ae236_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e2c60e2ae236_53 .day 6, check_e2c60e2ae236_53 .day 7, check_e2c60e2ae236_53 .day 8, check_e2c60e2ae236_53 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文
第六十三条　市人民代表大会及其常务委员会制定的法规，应当自公布之日起七日内，由常务委员会将有关备案材料报省人民代表大会常务委员会。
日数余量 · 「自公布之日起七日内」
-/
def check_e2c60e2ae236_63 := remaining .day 7
theorem rule_e2c60e2ae236_63 (used : Nat) :
    (∃ r : Int, check_e2c60e2ae236_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e2c60e2ae236_63 .day 6, check_e2c60e2ae236_63 .day 7, check_e2c60e2ae236_63 .day 8, check_e2c60e2ae236_63 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文
第四十条　违反本条例第十四条规定，损坏、侵占农村生活垃圾分类收集、运输设施和场所的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令改正，对单位处2千元以上1万元以下罚款，对个人处200元以上1千元以下罚款。
违反本条例第十四条规定，擅自关闭、闲置、拆除农村生活垃圾分类处置设施和场所的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令改正，对单位处10万元以上100万元以下罚款，并没收违法所得。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_1e8ce9ade0f5_40 := inBand 10000000 100000000
theorem rule_1e8ce9ade0f5_40 (fen : Nat) :
    check_1e8ce9ade0f5_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_1e8ce9ade0f5_40 9999999, check_1e8ce9ade0f5_40 10000000, check_1e8ce9ade0f5_40 100000000, check_1e8ce9ade0f5_40 100000001) =
    (false, true, true, false) := by decide

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文
第四十二条　违反本条例第二十条规定，随意倾倒、抛撒、堆放或者焚烧农村生活垃圾的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令停止违法行为，采取治理措施消除污染，没收违法所得，并处10万元以上100万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人随意倾倒、抛撒、堆放或者焚烧农村生活垃圾的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令改正，处100元以上1千元以下罚款。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_1e8ce9ade0f5_42 := inBand 10000000 100000000
theorem rule_1e8ce9ade0f5_42 (fen : Nat) :
    check_1e8ce9ade0f5_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_1e8ce9ade0f5_42 9999999, check_1e8ce9ade0f5_42 10000000, check_1e8ce9ade0f5_42 100000000, check_1e8ce9ade0f5_42 100000001) =
    (false, true, true, false) := by decide

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文
第四十三条　违反本条例第二十三条第二项规定，在运输过程中沿途丢弃、遗撒生活垃圾的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令停止违法行为，采取治理措施消除污染，没收违法所得，并处10万元以上100万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人在运输过程中沿途丢弃、遗撒生活垃圾的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令改正，处100元以上1千元以下罚款。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_1e8ce9ade0f5_43 := inBand 10000000 100000000
theorem rule_1e8ce9ade0f5_43 (fen : Nat) :
    check_1e8ce9ade0f5_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_1e8ce9ade0f5_43 9999999, check_1e8ce9ade0f5_43 10000000, check_1e8ce9ade0f5_43 100000000, check_1e8ce9ade0f5_43 100000001) =
    (false, true, true, false) := by decide

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文
第四十四条　违反本条例第二十七条规定，将已经分类的农村生活垃圾混合收集、混合运输的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令改正，对生活垃圾收集、运输单位处5千元以上3万元以下罚款。
违反本条例第二十七条规定，将已经分类的农村生活垃圾混合处置的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令改正，对生活垃圾处置单位处3万元以上10万元以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_1e8ce9ade0f5_44 := inBand 3000000 10000000
theorem rule_1e8ce9ade0f5_44 (fen : Nat) :
    check_1e8ce9ade0f5_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1e8ce9ade0f5_44 2999999, check_1e8ce9ade0f5_44 3000000, check_1e8ce9ade0f5_44 10000000, check_1e8ce9ade0f5_44 10000001) =
    (false, true, true, false) := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文
第十二条　古桂花树遭受林业有害生物侵害、自然损害、人为损害，或者生长衰弱、濒危的，养护责任人应当及时向古桂花树主管部门报告。古桂花树主管部门应当在接到报告后三个工作日内采取林业有害生物防治、树洞防腐修补、树体支撑加固等复壮、抢救或者治理措施。
古桂花树死亡的，养护责任人应当及时向古桂花树主管部门报告。古桂花树主管部门应当在接到报告后十个工作日内进行现场调查、核实，查明原因和责任，确认死亡的，应当注销档案，于三个工作日内报上级主管部门备案，并通知养护责任人。
任何单位和个人不得擅自处理未经古桂花树主管部门确认死亡并注销档案的古桂花树。
工作日数余量 · 「十个工作日内」
-/
def check_1d395759dc42_12 := remaining .workday 10
theorem rule_1d395759dc42_12 (used : Nat) :
    (∃ r : Int, check_1d395759dc42_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1d395759dc42_12 .workday 9, check_1d395759dc42_12 .workday 10, check_1d395759dc42_12 .workday 11, check_1d395759dc42_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文
第三十二条　违反本条例第二十一条第三项至第五项规定，实施损害古桂花树行为的，由古桂花树主管部门进行批评教育，责令限期改正；情节轻微的，处五百元以上一千元以下罚款；造成一级保护古桂花树严重损害的，每株处二万元以上三万元以下罚款，造成二级保护古桂花树严重损害的，每株处一万元以上二万元以下罚款，造成三级保护古桂花树严重损害的，每株处五千元以上一万元以下罚款；造成古桂花树死亡的，处古桂花树价值三倍以上五倍以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_1d395759dc42_32 := inBand 50000 100000
theorem rule_1d395759dc42_32 (fen : Nat) :
    check_1d395759dc42_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1d395759dc42_32 49999, check_1d395759dc42_32 50000, check_1d395759dc42_32 100000, check_1d395759dc42_32 100001) =
    (false, true, true, false) := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文
第三十六条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_1d395759dc42_36 := reached 20221101
theorem rule_1d395759dc42_36 (d : Nat) (h : check_1d395759dc42_36 d) (later : Nat) (le : d ≤ later) :
    check_1d395759dc42_36 later := reached_later h le
example : ¬ check_1d395759dc42_36 20221031 ∧ check_1d395759dc42_36 20221101 := by
  unfold check_1d395759dc42_36 reached
  decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第二十七条　古民居核心保护范围内禁止下列行为：
（一）进行爆破、钻探、挖掘等作业；
（二）在古民居内堆放易燃、易爆、放射性和腐蚀性等危险品；
（三）在古民居上刻划、涂污；
（四）其他可能对古民居造成破坏性影响的活动。
禁止行为 · 「古民居核心保护范围内禁止下列行为：」
-/
def check_d2cb3a6c9dc7_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d2cb3a6c9dc7_27 (x1 x2 x3 x4 : Bool) :
    check_d2cb3a6c9dc7_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d2cb3a6c9dc7_27, and_assoc]
example : (check_d2cb3a6c9dc7_27 false false false false, check_d2cb3a6c9dc7_27 false false false true, check_d2cb3a6c9dc7_27 true false false false) =
    (false, true, true) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第二十八条　古民居建设控制地带内禁止下列行为：
（一）开山、采石、开矿等活动；
（二）占用保护规划确定保留的园林绿地、河流水系、道路等；
（三）其他可能破坏古民居传统格局和历史风貌的活动。
禁止行为 · 「古民居建设控制地带内禁止下列行为：」
-/
def check_d2cb3a6c9dc7_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d2cb3a6c9dc7_28 (x1 x2 x3 : Bool) :
    check_d2cb3a6c9dc7_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d2cb3a6c9dc7_28, and_assoc]
example : (check_d2cb3a6c9dc7_28 false false false, check_d2cb3a6c9dc7_28 false false true, check_d2cb3a6c9dc7_28 true false false) =
    (false, true, true) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第四十二条　违反本条例规定，在古民居核心保护范围和建设控制地带内有下列行为之一的，由县（市、区）城市管理、城乡规划、住房和城乡建设、国土资源、水利、交通等相关部门依法予以处罚：
（一）进行爆破、钻探、挖掘等作业的；
（二）进行开山、采石、开矿等活动的；
（三）占用保护规划确定保留的园林绿地、河流水系、道路的；
（四）其他可能破坏古民居传统格局和历史风貌活动的。
任一情形 · 「违反本条例规定，在古民居核心保护范围和建设控制地带内有下列行为之一的，由县（市、区）城市管理、城乡规划、住房和城乡建设、国土资源、水利、交通等相关部门依法予以处罚：」
-/
def check_d2cb3a6c9dc7_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d2cb3a6c9dc7_42 (x1 x2 x3 x4 : Bool) :
    check_d2cb3a6c9dc7_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d2cb3a6c9dc7_42, and_assoc]
example : (check_d2cb3a6c9dc7_42 false false false false, check_d2cb3a6c9dc7_42 false false false true, check_d2cb3a6c9dc7_42 true false false false) =
    (false, true, true) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第四十四条　违反本条例规定，在古民居内堆放易燃、易爆、放射性或者腐蚀性等危险品的，由县（市、区）公安消防机构责令停止违法行为、限期改正；情节严重的，对单位处1万元以上5万元以下的罚款，对个人处2000元以上1万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_d2cb3a6c9dc7_44 := inBand 1000000 5000000
theorem rule_d2cb3a6c9dc7_44 (fen : Nat) :
    check_d2cb3a6c9dc7_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d2cb3a6c9dc7_44 999999, check_d2cb3a6c9dc7_44 1000000, check_d2cb3a6c9dc7_44 5000000, check_d2cb3a6c9dc7_44 5000001) =
    (false, true, true, false) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第四十五条　违反本条例规定，擅自设置、移动、涂改或者损毁古民居保护标识的，由县（市、区）人民政府文物行政主管部门责令限期改正；逾期不改正的，对单位处1000元以上5000元以下的罚款，对个人处200元以上1000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_d2cb3a6c9dc7_45 := inBand 100000 500000
theorem rule_d2cb3a6c9dc7_45 (fen : Nat) :
    check_d2cb3a6c9dc7_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d2cb3a6c9dc7_45 99999, check_d2cb3a6c9dc7_45 100000, check_d2cb3a6c9dc7_45 500000, check_d2cb3a6c9dc7_45 500001) =
    (false, true, true, false) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第四十六条　违反本条例规定，损毁、拆除预先保护对象的，由县（市、区）人民政府文物行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位处5万元以上10万元以下的罚款，对个人处1万元以上5万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_d2cb3a6c9dc7_46 := inBand 5000000 10000000
theorem rule_d2cb3a6c9dc7_46 (fen : Nat) :
    check_d2cb3a6c9dc7_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d2cb3a6c9dc7_46 4999999, check_d2cb3a6c9dc7_46 5000000, check_d2cb3a6c9dc7_46 10000000, check_d2cb3a6c9dc7_46 10000001) =
    (false, true, true, false) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第四十七条　违反本条例规定，修缮古民居改变或者破坏原有建筑的布局、结构和装饰的，由县（市、区）人民政府文物行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位处5万元以上10万元以下的罚款，对个人处5000元以上2万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_d2cb3a6c9dc7_47 := inBand 5000000 10000000
theorem rule_d2cb3a6c9dc7_47 (fen : Nat) :
    check_d2cb3a6c9dc7_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d2cb3a6c9dc7_47 4999999, check_d2cb3a6c9dc7_47 5000000, check_d2cb3a6c9dc7_47 10000000, check_d2cb3a6c9dc7_47 10000001) =
    (false, true, true, false) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第四十八条　违反本条例规定，拆分买卖古民居及其构件的，由县（市、区）人民政府文物行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位处5万元以上10万元以下的罚款，对个人处1万元以上5万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_d2cb3a6c9dc7_48 := inBand 5000000 10000000
theorem rule_d2cb3a6c9dc7_48 (fen : Nat) :
    check_d2cb3a6c9dc7_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d2cb3a6c9dc7_48 4999999, check_d2cb3a6c9dc7_48 5000000, check_d2cb3a6c9dc7_48 10000000, check_d2cb3a6c9dc7_48 10000001) =
    (false, true, true, false) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第四十九条　违反本条例规定，擅自迁移、拆除古民居的，由县（市、区）人民政府文物行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位处10万元以上30万元以下的罚款，对个人处2万元以上10万元以下的罚款。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_d2cb3a6c9dc7_49 := inBand 10000000 30000000
theorem rule_d2cb3a6c9dc7_49 (fen : Nat) :
    check_d2cb3a6c9dc7_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_d2cb3a6c9dc7_49 9999999, check_d2cb3a6c9dc7_49 10000000, check_d2cb3a6c9dc7_49 30000000, check_d2cb3a6c9dc7_49 30000001) =
    (false, true, true, false) := by decide

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文
第三十二条　违反本条例规定，开发利用地热资源的单位和个人有下列行为之一的，由市、县（市、区）人民政府国土资源行政主管部门、水行政主管部门依据职权责令限期改正；逾期不改正的，处2万元以上10万元以下罚款；有违法所得的，并处没收违法所得：
（一）拒绝安装计量设施或者节水设施的；
（二）故意破坏计量设施或者节水设施的；
（三）计量设施或者节水设施发生故障隐瞒不报的。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_78057e6cea68_32 := inBand 2000000 10000000
theorem rule_78057e6cea68_32 (fen : Nat) :
    check_78057e6cea68_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_78057e6cea68_32 1999999, check_78057e6cea68_32 2000000, check_78057e6cea68_32 10000000, check_78057e6cea68_32 10000001) =
    (false, true, true, false) := by decide

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文
第三十三条　违反本条例规定，采矿权人开采地热资源超过核定日开采量的，由市、县（市、区）人民政府国土资源行政主管部门依据职权责令改正，超过核定日开采量不足5%的，处2万元以下罚款；超过核定日开采量5%以上不足10%的，处2万元以上5万元以下罚款；超过核定日开采量10%以上的，处5万元以上10万元以下罚款；超过核定日开采量20%以上的，并责令停止开采取水；拒不改正或者情节严重的，由发证机关吊销采矿许可证、取水许可证。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_78057e6cea68_33 := inBand 2000000 5000000
theorem rule_78057e6cea68_33 (fen : Nat) :
    check_78057e6cea68_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_78057e6cea68_33 1999999, check_78057e6cea68_33 2000000, check_78057e6cea68_33 5000000, check_78057e6cea68_33 5000001) =
    (false, true, true, false) := by decide

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文
第三十四条　违反本条例规定，开发利用地热资源的单位和个人有下列行为之一的，由所在地环境保护行政主管部门依法予以处罚：
（一）未达到国家或者地方规定的排放标准排放地热污水的；
（二）利用渗井、渗坑、裂隙、溶洞或者无防止渗漏措施的沟渠、坑塘等排放、输送和存贮地热污水的；
（三）私设暗管或者采取其他规避监管的方式排放地热污水的。
任一情形 · 「违反本条例规定，开发利用地热资源的单位和个人有下列行为之一的，由所在地环境保护行政主管部门依法予以处罚：」
-/
def check_78057e6cea68_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_78057e6cea68_34 (x1 x2 x3 : Bool) :
    check_78057e6cea68_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_78057e6cea68_34, and_assoc]
example : (check_78057e6cea68_34 false false false, check_78057e6cea68_34 false false true, check_78057e6cea68_34 true false false) =
    (false, true, true) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文
第二十一条　山体保护线内禁止下列行为：
（一）擅自新建、扩建、改建建筑物、构筑物；
（二）毁林开垦、采石、采砂、取土、采矿等破坏山体的完整性和原貌；
（三）新建、扩建、改建坟墓；
（四）擅自砍伐林木、采种、采脂、掘根、剥树皮等损毁树木、野生植物；
（五）倾倒、堆放、填埋垃圾和渣土；
（六）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（七）烧荒、烧秸秆、野炊等野外用火；
（八）其他侵占、破坏山体的行为。
禁止行为 · 「山体保护线内禁止下列行为：」
-/
def check_a8a6ce332521_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a8a6ce332521_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a8a6ce332521_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a8a6ce332521_21, and_assoc]
example : (check_a8a6ce332521_21 false false false false false false false false, check_a8a6ce332521_21 false false false false false false false true, check_a8a6ce332521_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文
第三十二条　违反本条例规定，在山体保护线内烧荒、烧秸秆、野炊等野外用火的，由林业主管部门责令停止违法行为，对个人处500元以上3000元以下罚款，对单位处1万元以上5万元以下罚款。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_a8a6ce332521_32 := inBand 50000 300000
theorem rule_a8a6ce332521_32 (fen : Nat) :
    check_a8a6ce332521_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_a8a6ce332521_32 49999, check_a8a6ce332521_32 50000, check_a8a6ce332521_32 300000, check_a8a6ce332521_32 300001) =
    (false, true, true, false) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文
第三十三条　违反本条例规定，对破损山体不予修复治理的，由林业主管部门责令限期修复治理。逾期不修复治理或者修复治理未达到规定要求的，由林业主管部门组织修复治理，所需费用由修复治理责任人承担，并对修复治理责任人处修复治理费用一倍以上三倍以下的罚款；引发地质灾害的，由国土资源主管部门依法处理。
修复治理工程未建成、未经验收或者验收不合格，建设项目投入使用的，由林业主管部门责令停止使用，并处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_a8a6ce332521_33 := inBand 2000000 10000000
theorem rule_a8a6ce332521_33 (fen : Nat) :
    check_a8a6ce332521_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a8a6ce332521_33 1999999, check_a8a6ce332521_33 2000000, check_a8a6ce332521_33 10000000, check_a8a6ce332521_33 10000001) =
    (false, true, true, false) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文
第三十四条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_a8a6ce332521_34 := reached 20190701
theorem rule_a8a6ce332521_34 (d : Nat) (h : check_a8a6ce332521_34 d) (later : Nat) (le : d ≤ later) :
    check_a8a6ce332521_34 later := reached_later h le
example : ¬ check_a8a6ce332521_34 20190630 ∧ check_a8a6ce332521_34 20190701 := by
  unfold check_a8a6ce332521_34 reached
  decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文
第四十二条　有下列情形之一的，城市管理相关单位可以书面通知具有相应法定职权的有关单位协助：
（一）单独行使职权不能实现管理目的的；
（二）所需要的证据资料为有关单位所掌握的；
（三）需要有关单位依法对专门性问题进行认定或者作出技术鉴定的；
（四）需要请求协助的其他情形。
有关单位应当履行协助义务，不能提供协助的，应当在两个工作日内书面回复城市管理相关单位并说明理由。
工作日数余量 · 「两个工作日内」
-/
def check_750efd66a66d_42 := remaining .workday 2
theorem rule_750efd66a66d_42 (used : Nat) :
    (∃ r : Int, check_750efd66a66d_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_750efd66a66d_42 .workday 1, check_750efd66a66d_42 .workday 2, check_750efd66a66d_42 .workday 3, check_750efd66a66d_42 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文
第四十九条　有下列行为之一的，由城市管理执法部门或者有行政处罚权的街道办事处、乡镇人民政府按照下列规定处理：
（一）违反本条例第十二条第二款规定，建筑物、构筑物外立面有明显污迹、残损、脱落，其所有人、使用人或者管理人未及时清洁、整修的，责令限期改正；逾期不改正的，可以处一百元以上五百元以下罚款；
（二）违反本条例第十五条规定，在城市树木、地面、建筑物、构筑物和其他公共设施上刻画、涂写，或者未经批准在城市建筑物、构筑物和其他公共设施上张挂、张贴条幅等宣传品的，责令予以清理或者清除，可以并处警告、一百元以上二百元以下罚款；
（三）违反本条例第二十五条第三款规定，管线维护单位修复、更换受损管线未同时清除废弃管线的，责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；
（四）违反本条例第三十七条第一款规定，在城市建成区饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家畜家禽的，责令限期处理；逾期不处理的，没收家畜家禽；
（五）违反本条例第三十七条第三款规定，在城市公共区域或者住宅小区业主共有区域种植蔬菜等农作物的，责令限期清除；逾期不清除的，予以强制清除，可以处一百元以上五百元以下罚款。
任一情形 · 「有下列行为之一的，由城市管理执法部门或者有行政处罚权的街道办事处、乡镇人民政府按照下列规定处理：」
-/
def check_750efd66a66d_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_750efd66a66d_49 (x1 x2 x3 x4 x5 : Bool) :
    check_750efd66a66d_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_750efd66a66d_49, and_assoc]
example : (check_750efd66a66d_49 false false false false false, check_750efd66a66d_49 false false false false true, check_750efd66a66d_49 true false false false false) =
    (false, true, true) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文
第五十条　违反本条例第二十六条第三款规定，供水、供电、供气、通信、有线电视等管线接入雨水、污水管网的，由城市管理执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处警告；逾期不恢复原状、采取补救措施，或者造成严重后果的，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_750efd66a66d_50 := inBand 10000000 30000000
theorem rule_750efd66a66d_50 (fen : Nat) :
    check_750efd66a66d_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_750efd66a66d_50 9999999, check_750efd66a66d_50 10000000, check_750efd66a66d_50 30000000, check_750efd66a66d_50 30000001) =
    (false, true, true, false) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文
第五十二条　 违反本条例第三十三条规定，互联网租赁自行车运营企业有下列行为之一的，由城市管理执法部门按照下列规定处理：
（一）投放的车辆超过所取得的运营配额，或者不符合国家相关技术标准的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款，并可以按照有关规定减少或者取消车辆运营配额；
（二）未在规定时间内清理随意停放、丢弃或者不能正常使用车辆的，责令限期改正；逾期不改正的，每辆车处一百元罚款，并可以按照有关规定减少或者取消车辆运营配额。
任一情形 · 「违反本条例第三十三条规定，互联网租赁自行车运营企业有下列行为之一的，由城市管理执法部门按照下列规定处理：」
-/
def check_750efd66a66d_52 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_750efd66a66d_52 (x1 x2 : Bool) :
    check_750efd66a66d_52 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_750efd66a66d_52]
example : (check_750efd66a66d_52 false false, check_750efd66a66d_52 false true, check_750efd66a66d_52 true false) =
    (false, true, true) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文
第五十四条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_750efd66a66d_54 := reached 20221001
theorem rule_750efd66a66d_54 (d : Nat) (h : check_750efd66a66d_54 d) (later : Nat) (le : d ≤ later) :
    check_750efd66a66d_54 later := reached_later h le
example : ¬ check_750efd66a66d_54 20220930 ∧ check_750efd66a66d_54 20221001 := by
  unfold check_750efd66a66d_54 reached
  decide

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文
第五十一条　违反本条例第十五条规定，按照下列规定处理：
（一）未按照规定定期为犬只免疫接种狂犬病疫苗的，由农业农村部门责令限期改正，可以处二百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构等代为接种，所需费用由违法行为人承担；
（二）携带犬只出户未采取系犬绳（链）牵引等安全措施的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只；
（三）携带犬只出户未即时清除犬只粪便的，由城市管理执法部门或者有行政处罚权的街道办事处、乡镇人民政府责令予以清除，可以并处警告、五十元以上二百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_fadb820f5d6d_51 := inBand 20000 100000
theorem rule_fadb820f5d6d_51 (fen : Nat) :
    check_fadb820f5d6d_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_fadb820f5d6d_51 19999, check_fadb820f5d6d_51 20000, check_fadb820f5d6d_51 100000, check_fadb820f5d6d_51 100001) =
    (false, true, true, false) := by decide

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文
第五十六条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_fadb820f5d6d_56 := reached 20221001
theorem rule_fadb820f5d6d_56 (d : Nat) (h : check_fadb820f5d6d_56 d) (later : Nat) (le : d ≤ later) :
    check_fadb820f5d6d_56 later := reached_later h le
example : ¬ check_fadb820f5d6d_56 20220930 ∧ check_fadb820f5d6d_56 20221001 := by
  unfold check_fadb820f5d6d_56 reached
  decide

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文
第八条　实施主体应当向县（市、区）人民政府住房主管部门提出加装电梯申请。
县（市、区）人民政府住房主管部门应当在收到加装电梯申请后十个工作日内，组织有关乡镇人民政府、街道办事处以及自然资源和规划、城乡建设、城市管理执法等部门和供水、排水、燃气、电力、通信、广播电视等单位进行现场踏勘，并就加装电梯的可行性、安全性等出具初步审查意见。
工作日数余量 · 「十个工作日内」
-/
def check_d9457914818a_8 := remaining .workday 10
theorem rule_d9457914818a_8 (used : Nat) :
    (∃ r : Int, check_d9457914818a_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d9457914818a_8 .workday 9, check_d9457914818a_8 .workday 10, check_d9457914818a_8 .workday 11, check_d9457914818a_8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文
第十三条　实施主体收到公示意见后，应当向县（市、区）人民政府住房主管部门提出联合审查申请，并提供加装电梯设计方案等资料。
县（市、区）人民政府住房主管部门应当在收到联合审查申请后十个工作日内，组织有关乡镇人民政府、街道办事处以及自然资源和规划、城乡建设、城市管理执法、市场监督管理等部门和供水、排水、燃气、电力、通信、广播电视等单位按照有关规定进行联合审查，并出具联合审查意见。
工作日数余量 · 「十个工作日内」
-/
def check_d9457914818a_13 := remaining .workday 10
theorem rule_d9457914818a_13 (used : Nat) :
    (∃ r : Int, check_d9457914818a_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d9457914818a_13 .workday 9, check_d9457914818a_13 .workday 10, check_d9457914818a_13 .workday 11, check_d9457914818a_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文
第二十条　电梯使用管理单位应当在电梯投入使用前或者投入使用后三十日内，向县（市、区）人民政府市场监督管理部门办理使用登记，取得使用登记证书，并将登记标志置于电梯的显著位置。
电梯使用管理单位应当依法履行电梯安全管理职责，与具备相应资质的单位签订维护保养协议，并派员对作业过程进行现场监督，保证电梯使用安全。
电梯维护保养单位应当依法履行建立维护保养档案、排查安全隐患、做好作业现场安全防护措施、实施应急救援等义务，并对其维护保养的电梯的安全性能负责。
日数余量 · 「三十日内」
-/
def check_d9457914818a_20 := remaining .day 30
theorem rule_d9457914818a_20 (used : Nat) :
    (∃ r : Int, check_d9457914818a_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d9457914818a_20 .day 29, check_d9457914818a_20 .day 30, check_d9457914818a_20 .day 31, check_d9457914818a_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文
第三十条　违反本条例第十条第二款规定，在淦河流域生产、销售含磷洗涤用品的，由市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额一倍以上三倍以下罚款。服务业经营者以及工业企业使用含磷洗涤用品的，由生态环境主管部门责令停止使用，给予警告，并处二千元以上一万元以下罚款；情节严重的，并处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_a89886fb643f_30 := inBand 200000 1000000
theorem rule_a89886fb643f_30 (fen : Nat) :
    check_a89886fb643f_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a89886fb643f_30 199999, check_a89886fb643f_30 200000, check_a89886fb643f_30 1000000, check_a89886fb643f_30 1000001) =
    (false, true, true, false) := by decide

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文
第三十一条　违反本条例第十一条第二款规定，由农业农村主管部门按照下列规定处理：
（一）在淦河流域销售剧毒、高毒、高残留农药及其混剂的，责令停止销售，没收违法经营的农药及其混剂、违法所得和用于违法经营的工具、设备等，违法销售的农药及其混剂货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；
（二）在淦河流域使用剧毒、高毒、高残留农药及其混剂，使用者为单位的，处五万元以上十万元以下罚款；使用者为个人的，处五百元以上二千元以下罚款，情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_a89886fb643f_31 := inBand 500000 5000000
theorem rule_a89886fb643f_31 (fen : Nat) :
    check_a89886fb643f_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a89886fb643f_31 499999, check_a89886fb643f_31 500000, check_a89886fb643f_31 5000000, check_a89886fb643f_31 5000001) =
    (false, true, true, false) := by decide

/- 《咸宁市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b
原文
第十一条　在禁止燃放烟花爆竹的区域，单位燃放烟花爆竹的，由公安部门责令停止燃放，处500元罚款；个人燃放烟花爆竹的，由公安部门责令停止燃放，予以批评教育，处100元以上500元以下罚款。
国家工作人员燃放烟花爆竹的，除依照前款予以处罚外，并由相关单位依据职权给予批评教育、责令书面检查、通报批评等处理。
未成年人燃放烟花爆竹的，除依法予以处罚外，并责令监护人对其加以管教。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_dfb7c87b5ac0_11 := inBand 10000 50000
theorem rule_dfb7c87b5ac0_11 (fen : Nat) :
    check_dfb7c87b5ac0_11 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_dfb7c87b5ac0_11 9999, check_dfb7c87b5ac0_11 10000, check_dfb7c87b5ac0_11 50000, check_dfb7c87b5ac0_11 50001) =
    (false, true, true, false) := by decide

/- 《咸宁市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b
原文
第十七条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_dfb7c87b5ac0_17 := reached 20180101
theorem rule_dfb7c87b5ac0_17 (d : Nat) (h : check_dfb7c87b5ac0_17 d) (later : Nat) (le : d ≤ later) :
    check_dfb7c87b5ac0_17 later := reached_later h le
example : ¬ check_dfb7c87b5ac0_17 20171231 ∧ check_dfb7c87b5ac0_17 20180101 := by
  unfold check_dfb7c87b5ac0_17 reached
  decide

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文
第二十条　禁止在西凉湖流域从事下列行为：
（一）非法侵占河湖水域或者违法利用、占用河湖岸线；
（二）违法新建、改建、扩大排污口；
（三）在河流、湖泊、水库管理范围内倾倒、填埋、堆放、弃置、处理固体废物；
（四）销售和使用剧毒、高毒、高残留农药及其混剂；
（五）在开放水域养殖、投放外来物种或者其他非本地物种种质资源；
（六）在河流、湖泊、水库围栏围网养殖、投肥（粪）养殖；
（七）使用添加激素类药品及其他禁用药品的渔用饲料，将原料药直接添加到饲料或者用于水产养殖；
（八）在禁渔区、禁渔期非法捕捞；
（九）违法猎捕、运输、交易野生动物或者破坏野生动物栖息地；
（十）其他损害生态环境的行为。
禁止行为 · 「禁止在西凉湖流域从事下列行为：」
-/
def check_d9d13e4a2565_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_d9d13e4a2565_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_d9d13e4a2565_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_d9d13e4a2565_20, and_assoc]
example : (check_d9d13e4a2565_20 false false false false false false false false false false, check_d9d13e4a2565_20 false false false false false false false false false true, check_d9d13e4a2565_20 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文
第二十三条　违反本条例第二十条第四项规定，由农业农村主管部门按照下列规定处理：
（一）在西凉湖流域销售剧毒、高毒、高残留农药及其混剂的，责令停止销售，没收违法经营的农药及其混剂、违法所得和用于违法经营的工具、设备等，违法销售的农药及其混剂货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；
（二）在西凉湖流域使用剧毒、高毒、高残留农药及其混剂，使用者为单位的，处五万元以上十万元以下罚款；使用者为个人的，处五百元以上二千元以下罚款，情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d9d13e4a2565_23 := inBand 500000 5000000
theorem rule_d9d13e4a2565_23 (fen : Nat) :
    check_d9d13e4a2565_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d9d13e4a2565_23 499999, check_d9d13e4a2565_23 500000, check_d9d13e4a2565_23 5000000, check_d9d13e4a2565_23 5000001) =
    (false, true, true, false) := by decide

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文
第二十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_d9d13e4a2565_25 := reached 20240301
theorem rule_d9d13e4a2565_25 (d : Nat) (h : check_d9d13e4a2565_25 d) (later : Nat) (le : d ≤ later) :
    check_d9d13e4a2565_25 later := reached_later h le
example : ¬ check_d9d13e4a2565_25 20240229 ∧ check_d9d13e4a2565_25 20240301 := by
  unfold check_d9d13e4a2565_25 reached
  decide

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文
第五十一条　违反本条例第二十二条规定，在陆水流域河道管理范围内制（洗）砂的，由水行政主管部门责令停止违法行为，扣押制（洗）砂机具及设施，没收违法所得和所制（洗）砂石；违法制（洗）砂石货值金额不足1万元的，并处1万元以上5万元以下罚款；货值金额1万元以上的，并处货值金额五倍以上十倍以下罚款。在其他区域从事制（洗）砂活动未办理审批手续、未进行环境影响评价，或者对生态环境造成污染、破坏的，由市场监督管理、自然资源和规划、生态环境等主管部门依法予以查处。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_4f9ed77475b2_51 := inBand 1000000 5000000
theorem rule_4f9ed77475b2_51 (fen : Nat) :
    check_4f9ed77475b2_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4f9ed77475b2_51 999999, check_4f9ed77475b2_51 1000000, check_4f9ed77475b2_51 5000000, check_4f9ed77475b2_51 5000001) =
    (false, true, true, false) := by decide

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文
第五十二条　违反本条例第二十七条第二款规定，在陆水流域销售剧毒、高毒、高残留农药及其混剂的，由农业农村主管部门责令停止销售，没收违法所得和违法经营的农药以及用于违法经营的工具、设备等，违法销售的农药货值金额不足1万元的，并处5千元以上5万元以下罚款，货值金额1万元以上的，并处货值金额五倍以上十倍以下罚款。使用剧毒、高毒、高残留农药及其混剂，使用者为单位的，处5万元以上10万元以下罚款；使用者为个人的，处500元以上2千元以下罚款，情节严重的，处2千元以上1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_4f9ed77475b2_52 := inBand 5000000 10000000
theorem rule_4f9ed77475b2_52 (fen : Nat) :
    check_4f9ed77475b2_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4f9ed77475b2_52 4999999, check_4f9ed77475b2_52 5000000, check_4f9ed77475b2_52 10000000, check_4f9ed77475b2_52 10000001) =
    (false, true, true, false) := by decide

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文
第五十四条　违反本条例第三十条第四款规定，在陆水流域生产、销售含磷洗涤用品的，由市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额一倍以上三倍以下罚款。服务业经营者以及工业企业使用含磷洗涤用品的，由生态环境主管部门予以警告，责令停止使用，处2千元以上1万元以下罚款；情节严重的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_4f9ed77475b2_54 := inBand 1000000 3000000
theorem rule_4f9ed77475b2_54 (fen : Nat) :
    check_4f9ed77475b2_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4f9ed77475b2_54 999999, check_4f9ed77475b2_54 1000000, check_4f9ed77475b2_54 3000000, check_4f9ed77475b2_54 3000001) =
    (false, true, true, false) := by decide

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文
第五十八条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_4f9ed77475b2_58 := reached 20211001
theorem rule_4f9ed77475b2_58 (d : Nat) (h : check_4f9ed77475b2_58 d) (later : Nat) (le : d ≤ later) :
    check_4f9ed77475b2_58 later := reached_later h le
example : ¬ check_4f9ed77475b2_58 20210930 ∧ check_4f9ed77475b2_58 20211001 := by
  unfold check_4f9ed77475b2_58 reached
  decide

end LocalLaw.Supplement
