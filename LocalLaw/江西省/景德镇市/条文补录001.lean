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

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文
第二十条　有下列行为之一，引人误认为是“景德镇制”陶瓷的，均属混淆行为：
（一）擅自使用与“景德镇制”陶瓷产品名称、包装、装潢等相同或者近似的标识；
（二）擅自使用“景德镇制”陶瓷数字化管理系统域名主体部分、网站名称、网页；
（三）其他足以引人误认为是“景德镇制”陶瓷的混淆行为。
任一情形 · 「有下列行为之一，引人误认为是“景德镇制”陶瓷的，均属混淆行为：」
-/
def check_efecfacbb795_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_efecfacbb795_20 (x1 x2 x3 : Bool) :
    check_efecfacbb795_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_efecfacbb795_20, and_assoc]
example : (check_efecfacbb795_20 false false false, check_efecfacbb795_20 false false true, check_efecfacbb795_20 true false false) =
    (false, true, true) := by decide

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文
第二十四条　违反本条例第十八条第一款规定，“景德镇制”陶瓷专用标识使用人转让、赠与、出借“景德镇制”陶瓷专用标识的，由市场监督管理部门责令限期改正；逾期不改正的，可以对个人处五百元以上五千元以下的罚款，对单位处五千元以上五万元以下的罚款。
违反本条例第十八条第二款规定，由市场监督管理部门责令停止违法行为，没收伪造、擅自制造的“景德镇制”陶瓷专用标识及工具，违法所得五万元以上的，可以处违法所得五倍以下的罚款；没有违法所得或者违法所得不足五万元的，可以处二十万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_efecfacbb795_24 := inBand 50000 500000
theorem rule_efecfacbb795_24 (fen : Nat) :
    check_efecfacbb795_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_efecfacbb795_24 49999, check_efecfacbb795_24 50000, check_efecfacbb795_24 500000, check_efecfacbb795_24 500001) =
    (false, true, true, false) := by decide

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文
第二十七条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_efecfacbb795_27 := reached 20240501
theorem rule_efecfacbb795_27 (d : Nat) (h : check_efecfacbb795_27 d) (later : Nat) (le : d ≤ later) :
    check_efecfacbb795_27 later := reached_later h le
example : ¬ check_efecfacbb795_27 20240430 ∧ check_efecfacbb795_27 20240501 := by
  unfold check_efecfacbb795_27 reached
  decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第十五条　地下管线工程建设单位应当按照地下管线工程年度建设计划安排项目建设，未列入地下管线工程年度建设计划的，有关单位不得组织实施。
因地下管线应急抢修等特殊原因实施的地下管线工程，建设单位应当在工程完工后五个工作日内书面报告县级以上人民政府住房和城乡建设主管部门。
工作日数余量 · 「五个工作日内」
-/
def check_cb9c55c4cc90_15 := remaining .workday 5
theorem rule_cb9c55c4cc90_15 (used : Nat) :
    (∃ r : Int, check_cb9c55c4cc90_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_cb9c55c4cc90_15 .workday 4, check_cb9c55c4cc90_15 .workday 5, check_cb9c55c4cc90_15 .workday 6, check_cb9c55c4cc90_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第二十六条　地下管线工程竣工后，建设单位应当依法组织竣工验收。竣工验收合格之日起十五日内，将建设工程竣工验收报告和规划、消防、环保等部门出具的认可文件或者准许使用文件报县级以上人民政府住房和城乡建设主管部门或者其他有关部门备案。未经竣工验收或者验收不合格的，不得交付使用。
日数余量 · 「十五日内」
-/
def check_cb9c55c4cc90_26 := remaining .day 15
theorem rule_cb9c55c4cc90_26 (used : Nat) :
    (∃ r : Int, check_cb9c55c4cc90_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cb9c55c4cc90_26 .day 14, check_cb9c55c4cc90_26 .day 15, check_cb9c55c4cc90_26 .day 16, check_cb9c55c4cc90_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第四十二条　在综合管廊安全保护区范围内，禁止从事下列行为：
（一）损坏、占用管廊及其附属设施；
（二）擅自开启、通过各类孔口盖板进入管廊；
（三）法律、法规规定的其他危害管廊安全的行为。
禁止行为 · 「在综合管廊安全保护区范围内，禁止从事下列行为：」
-/
def check_cb9c55c4cc90_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cb9c55c4cc90_42 (x1 x2 x3 : Bool) :
    check_cb9c55c4cc90_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cb9c55c4cc90_42, and_assoc]
example : (check_cb9c55c4cc90_42 false false false, check_cb9c55c4cc90_42 false false true, check_cb9c55c4cc90_42 true false false) =
    (false, true, true) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第四十四条　地下管线工程建设单位应当将地下管线工程覆土前竣工测量成果报送地下管线管理机构进行信息资料录入备案。
地下管线工程竣工验收三个月内，地下管线工程建设单位应当向县级以上人民政府住房和城乡建设主管部门移交相应的档案信息资料。
地下管线迁移、变更、废弃的，地下管线权属单位应当将迁移、变更、废弃部分的地下管线档案信息资料修改、补充到本单位的地下管线信息系统，并在迁移、变更、废弃之日起六十日内，将修改后的专业图及有关档案信息资料移交县级以上人民政府住房和城乡建设主管部门。
地下管线入廊后，综合管廊运营单位应当将相关档案信息资料报送县级以上人民政府住房和城乡建设主管部门。
地下管线工程建设单位、地下管线权属单位以及综合管廊运营单位报送、移交的档案信息资料应当符合建设工程文件归档整理规范以及地下管线综合管理信息系统录入要求。
日数余量 · 「六十日内」
-/
def check_cb9c55c4cc90_44 := remaining .day 60
theorem rule_cb9c55c4cc90_44 (used : Nat) :
    (∃ r : Int, check_cb9c55c4cc90_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_cb9c55c4cc90_44 .day 59, check_cb9c55c4cc90_44 .day 60, check_cb9c55c4cc90_44 .day 61, check_cb9c55c4cc90_44 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第四十八条　违反本条例第十二条规定，未经县级以上人民政府自然资源和规划主管部门验线或者验线不合格继续建设的，由县级以上人民政府自然资源和规划主管部门责令限期改正。逾期不改正的，由县级以上人民政府自然资源和规划主管部门对建设单位处五千元以上两万元以下的罚款。
罚款区间 · 「五千元以上两万元以下的罚款」
-/
def check_cb9c55c4cc90_48 := inBand 500000 2000000
theorem rule_cb9c55c4cc90_48 (fen : Nat) :
    check_cb9c55c4cc90_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cb9c55c4cc90_48 499999, check_cb9c55c4cc90_48 500000, check_cb9c55c4cc90_48 2000000, check_cb9c55c4cc90_48 2000001) =
    (false, true, true, false) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第四十九条　违反本条例第十六条规定，地下管线工程建设单位的施工图设计文件未经审查或者审查不合格，擅自施工的，由县级以上人民政府住房和城乡建设主管部门责令改正，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_cb9c55c4cc90_49 := inBand 20000000 50000000
theorem rule_cb9c55c4cc90_49 (fen : Nat) :
    check_cb9c55c4cc90_49 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_cb9c55c4cc90_49 19999999, check_cb9c55c4cc90_49 20000000, check_cb9c55c4cc90_49 50000000, check_cb9c55c4cc90_49 50000001) =
    (false, true, true, false) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第五十一条　违反本条例第三十二条规定，危及地下管线安全或者妨碍地下管线正常使用的，由县级以上人民政府住房和城乡建设主管部门责令限期改正，恢复原状或者采取其他补救措施；逾期不改正或者造成严重后果的，对单位处五万元以上二十万元以下的罚款，对个人处五千元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_cb9c55c4cc90_51 := inBand 5000000 20000000
theorem rule_cb9c55c4cc90_51 (fen : Nat) :
    check_cb9c55c4cc90_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_cb9c55c4cc90_51 4999999, check_cb9c55c4cc90_51 5000000, check_cb9c55c4cc90_51 20000000, check_cb9c55c4cc90_51 20000001) =
    (false, true, true, false) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第五十三条　违反本条例第四十一条第二款规定，未依法办理相关手续，在综合管廊安全控制区内从事限制活动的，由县级以上人民政府住房和城乡建设主管部门责令停止违法行为，恢复原状；拒不改正的，处一万元以上五万元以下的罚款；造成严重后果的，处五万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cb9c55c4cc90_53 := inBand 1000000 5000000
theorem rule_cb9c55c4cc90_53 (fen : Nat) :
    check_cb9c55c4cc90_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cb9c55c4cc90_53 999999, check_cb9c55c4cc90_53 1000000, check_cb9c55c4cc90_53 5000000, check_cb9c55c4cc90_53 5000001) =
    (false, true, true, false) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第五十四条　违反本条例第四十二条规定，在综合管廊安全保护区范围内从事禁止活动的，由县级以上人民政府住房和城乡建设主管部门责令停止违法行为，恢复原状；拒不改正的，处一万元以上五万元以下的罚款；造成严重后果的，处五万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cb9c55c4cc90_54 := inBand 1000000 5000000
theorem rule_cb9c55c4cc90_54 (fen : Nat) :
    check_cb9c55c4cc90_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cb9c55c4cc90_54 999999, check_cb9c55c4cc90_54 1000000, check_cb9c55c4cc90_54 5000000, check_cb9c55c4cc90_54 5000001) =
    (false, true, true, false) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第五十五条　违反本条例第四十四条规定，地下管线工程建设单位未移交地下管线工程档案信息资料的，由县级以上人民政府住房和城乡建设主管部门责令限期改正，逾期不改正的，对地下管线工程建设单位处一万元以上十万元以下的罚款；对单位直接负责的主管人员和其他直接责任人员，处单位罚款数额的百分之五以上百分之十以下的罚款；因地下管线工程建设单位未移交地下管线工程档案，造成地下管线工程施工单位在施工中损坏地下管线的，地下管线工程建设单位依法承担相应的责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_cb9c55c4cc90_55 := inBand 1000000 10000000
theorem rule_cb9c55c4cc90_55 (fen : Nat) :
    check_cb9c55c4cc90_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cb9c55c4cc90_55 999999, check_cb9c55c4cc90_55 1000000, check_cb9c55c4cc90_55 10000000, check_cb9c55c4cc90_55 10000001) =
    (false, true, true, false) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第五十七条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_cb9c55c4cc90_57 := reached 20210501
theorem rule_cb9c55c4cc90_57 (d : Nat) (h : check_cb9c55c4cc90_57 d) (later : Nat) (le : d ≤ later) :
    check_cb9c55c4cc90_57 later := reached_later h le
example : ¬ check_cb9c55c4cc90_57 20210430 ∧ check_cb9c55c4cc90_57 20210501 := by
  unfold check_cb9c55c4cc90_57 reached
  decide

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文
第十三条　经批准的城市山体保护专项规划任何单位和个人不得擅自改变。
有下列情形之一，确需修改的，由编制机关提出修改方案，按照本条例第十二条规定的程序进行修改：
（一）国土空间总体规划发生变更的；
（二）因省级以上项目建设确需修改的；
（三）经评估确需修改规划的其他情形。
任一情形 · 「有下列情形之一，确需修改的，由编制机关提出修改方案，按照本条例第十二条规定的程序进行修改：」
-/
def check_01a0ac92ed24_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_01a0ac92ed24_13 (x1 x2 x3 : Bool) :
    check_01a0ac92ed24_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_01a0ac92ed24_13, and_assoc]
example : (check_01a0ac92ed24_13 false false false, check_01a0ac92ed24_13 false false true, check_01a0ac92ed24_13 true false false) =
    (false, true, true) := by decide

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文
第十六条　城市山体保护范围内禁止下列行为：
（一）侵占城市山体或者擅自改变城市山体用途性质；
（二）未经规划许可或者违反规划许可修建建筑物、构筑物；
（三）擅自采矿、采石、挖砂、取土；
（四）盗伐、滥伐林木；
（五）采伐、毁坏古树名木和国家列入保护名录的野生植物，猎捕、危害列入保护名录的野生动物；
（六）毁林开垦、毁林采种和违反操作技术规程采脂、挖笋、掘根、剥树皮及过度修枝；
（七）违反森林防火规定，烧荒、烧杂物、野炊等野外用火；
（八）擅自开垦林地；
（九）新建、扩建、改建坟墓；
（十）随意倾倒、抛撒、堆放、填埋生活垃圾和建筑垃圾；
（十一）擅自设置户外广告；
（十二）其他损害城市山体及其生态环境的行为。
禁止行为 · 「城市山体保护范围内禁止下列行为：」
-/
def check_01a0ac92ed24_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_01a0ac92ed24_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_01a0ac92ed24_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_01a0ac92ed24_16, and_assoc]
example : (check_01a0ac92ed24_16 false false false false false false false false false false false false, check_01a0ac92ed24_16 false false false false false false false false false false false true, check_01a0ac92ed24_16 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文
第二十七条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_01a0ac92ed24_27 := reached 20241201
theorem rule_01a0ac92ed24_27 (d : Nat) (h : check_01a0ac92ed24_27 d) (later : Nat) (le : d ≤ later) :
    check_01a0ac92ed24_27 later := reached_later h le
example : ¬ check_01a0ac92ed24_27 20241130 ∧ check_01a0ac92ed24_27 20241201 := by
  unfold check_01a0ac92ed24_27 reached
  decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第二十条　禁止下列破坏城市绿化的行为：
（一）毁损、擅自占用城市绿地或者改变城市绿化规划用地性质；
（二）损害、砍伐、擅自移植古树名木、绿化树木；
（三）损害、擅自采摘、挖掘花坛、绿篱、草坪等花草植被；
（四）污损花箱、街景小品、雕塑、护栏、喷淋亮化等设施；
（五）违规在绿地、风景林地内设摊经营、堆放物料、种植蔬菜、晾晒物品，倾倒垃圾、化学物品以及液化气残渣；
（六）其他破坏城市绿化的行为。
禁止行为 · 「禁止下列破坏城市绿化的行为：」
-/
def check_b059d200837b_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b059d200837b_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b059d200837b_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b059d200837b_20, and_assoc]
example : (check_b059d200837b_20 false false false false false false, check_b059d200837b_20 false false false false false true, check_b059d200837b_20 true false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第二十五条　禁止下列有碍公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）随意丢弃果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；
（三）随意倾倒生活垃圾、污水、粪便，或者将厨余垃圾等油腻物泼洒、排放在人行道、下水道；
（四）在露天场所和垃圾收集容器内焚烧树叶、木柴、垃圾或者其他废弃物；
（五）踩踏或者污损候车亭、宣传栏、值勤岗亭、报刊亭、电话亭、休息椅、体育锻炼器材等公共设施；
（六）宠物携带人不清理宠物在公共场所产生的排泄物；
（七）法律、法规规定的其他影响公共环境卫生的行为。
禁止行为 · 「禁止下列有碍公共环境卫生的行为：」
-/
def check_b059d200837b_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b059d200837b_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b059d200837b_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b059d200837b_25, and_assoc]
example : (check_b059d200837b_25 false false false false false false false, check_b059d200837b_25 false false false false false false true, check_b059d200837b_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第四十五条　辖区责任人不履行本条例第八条规定的辖区责任的，由城市管理部门责令其限期改正；逾期不改正的，对个人处一百元以上五百元以下罚款，对单位处五百元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b059d200837b_45 := inBand 10000 50000
theorem rule_b059d200837b_45 (fen : Nat) :
    check_b059d200837b_45 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b059d200837b_45 9999, check_b059d200837b_45 10000, check_b059d200837b_45 50000, check_b059d200837b_45 50001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第四十六条　违反本条例第十一条规定，临街建筑物和构筑物的容貌不符合要求的，由城市管理部门责令限期改正；逾期不改正的，依法清理或者拆除，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b059d200837b_46 := inBand 20000 100000
theorem rule_b059d200837b_46 (fen : Nat) :
    check_b059d200837b_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b059d200837b_46 19999, check_b059d200837b_46 20000, check_b059d200837b_46 100000, check_b059d200837b_46 100001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第四十七条　违反本条例道路和公共场所容貌管理规定的，由城市管理部门责令其限期改正，并按照下列规定予以处罚：
（一）违反第十三条第二款规定，逾期未修复、更换的，处五百元以上五千元以下罚款。
（二）违反第十四条规定，未及时清理淤泥、污物，未依照原样及相关道路规范修复路面，逾期未改正的，按照污染、损坏面积处每平方米五百元罚款，罚款总额不得超过二万元；作业完毕后未及时拆除、清理临时设施，逾期未改正的，处二万元以下罚款。
（三）违反第十七条第一款和第二款规定，逾期未改正的，处一百元以上五百元以下罚款。
（四）违反第十七条第三款规定，逾期未改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上五千元以下罚款。
（五）违反第十八条定点设置、限时经营等规定从事摊点经营，逾期未改正的，处一百元以上五百元以下罚款。
违反第十四条规定进行道路施工作业，逾期未改正，经催告仍不改正，其后果已经或者将危害交通安全、造成环境污染或者破坏自然资源的，由城市管理部门组织修缮，所需费用由施工单位承担；违反规定摆放、吊挂、晾晒物品拒不改正的，可以暂扣摆放、吊挂、晾晒的物品以及工具；违反规定进行店外经营、作业或者展示商品，在道路路缘石设置接坡，未经审批占用街道两侧和公共场所，逾期未改正的，依法清理或者拆除。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b059d200837b_47 := inBand 5000 20000
theorem rule_b059d200837b_47 (fen : Nat) :
    check_b059d200837b_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b059d200837b_47 4999, check_b059d200837b_47 5000, check_b059d200837b_47 20000, check_b059d200837b_47 20001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第四十九条　违反本条例第二十条规定，由城市管理部门责令限期改正，并按照下列规定予以处罚：
（一）违反第一项规定，责令限期退还绿化用地，恢复原状，赔偿损失，并可处每平方米五十元至二百元罚款。
（二）违反第二项规定，损害、砍伐、擅自移植古树名木的，依照《江西省古树名木保护条例》的有关规定处罚；损害、砍伐、擅自移植绿化树木的，责令停止侵害，赔偿损失，并可处赔偿额二倍以下罚款；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
（三）违反第三项至第五项规定，责令限期整改恢复绿地、设施原状，赔偿损失，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b059d200837b_49 := inBand 20000 100000
theorem rule_b059d200837b_49 (fen : Nat) :
    check_b059d200837b_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b059d200837b_49 19999, check_b059d200837b_49 20000, check_b059d200837b_49 100000, check_b059d200837b_49 100001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第五十条　违反本条例户外广告和标识管理规定的，由城市管理部门责令限期改正，并按照下列规定予以处罚：
（一）违反第二十一条第一款规定擅自设置大型户外广告，处一千元以上五千元以下罚款；
（二）违反第二十一条第一款规定，设置人未尽日常维护和保养义务，逾期未改正的，处二百元以上二千元以下罚款；
（三）违反第二十一条第三款规定，逾期不清除的，处五百元以上二千元以下罚款；
（四）违反第二十二条第一款规定，逾期未改正的，处二百元以上一千元以下罚款。标有通信方式的，城市管理部门可以将违法事实告知有关通信运营商或者互联网服务提供商，由其根据服务协议处理。
违反规定设置户外广告设施和标识，逾期未改正的，依法拆除；违反规定张贴、悬挂、刻画、涂写，无法确定行为人的，由城市管理部门组织清理。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b059d200837b_50 := inBand 100000 500000
theorem rule_b059d200837b_50 (fen : Nat) :
    check_b059d200837b_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b059d200837b_50 99999, check_b059d200837b_50 100000, check_b059d200837b_50 500000, check_b059d200837b_50 500001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第五十一条　违反本条例第二十三条规定，由城市管理部门责令限期改正，并按照下列规定予以处罚：
（一）违反第二款规定，擅自迁移、拆除、利用城市照明设施的，对个人处二百元以上一千元以下罚款，对单位处一千元以上三万元以下罚款；造成损失的，行为人应当依法承担赔偿责任；
（二）违反第三款规定，在城市景观照明中有过度照明等超能耗标准行为的，处一千元以上三万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b059d200837b_51 := inBand 20000 100000
theorem rule_b059d200837b_51 (fen : Nat) :
    check_b059d200837b_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b059d200837b_51 19999, check_b059d200837b_51 20000, check_b059d200837b_51 100000, check_b059d200837b_51 100001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第五十二条　违反本条例公共场所环境卫生管理规定的，由城市管理部门责令其限期改正，并按照下列规定予以处罚：
（一）违反第二十五条第一项至第三项、第五项至第七项规定的，处二十元以上一百元以下罚款；
（二）违反第二十六条规定饲养家畜家禽影响市容和环境卫生的，按照饲养数量处每只（头）五十元罚款；
（三）违反第二十七条第二款规定，影响城市市容和环境卫生的，处二百元以上一千元以下罚款。
违反本条例第二十五条第四项规定的，按照《中华人民共和国大气污染防治法》等规定处罚。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_b059d200837b_52 := inBand 2000 10000
theorem rule_b059d200837b_52 (fen : Nat) :
    check_b059d200837b_52 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_b059d200837b_52 1999, check_b059d200837b_52 2000, check_b059d200837b_52 10000, check_b059d200837b_52 10001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第五十三条　违反本条例垃圾管理规定的，由城市管理部门责令其限期改正，并按照下列规定予以处罚：
（一）违反第三十条规定，单位和个人未按照要求将生活垃圾投入对应容器，情节严重的，对个人处一百元以上五百元以下罚款，对单位处五万元以上五十万元以下罚款。
（二）违反本条例第三十二条规定，生活垃圾分类投放管理责任人未履行责任，逾期不改正的，处五百元以上五千元以下罚款。
（三）违反本条例第三十五条规定，逾期不改正，运输工具未按照国家、省有关规定保持密闭、整洁、完好的，处二千元以上二万元以下罚款；未按照要求收集、运输生活垃圾做到日产日清，或者将已分类投放的生活垃圾混合收集、运输的，处五千元以上三万元以下罚款，情节严重的，处三万元以上五万元以下罚款；随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液的，处五万元以上五十万元以下罚款；未建立或者伪造管理台账的，处五百元以上五千元以下罚款，情节严重的，处五千元以上二万元以下罚款。
（四）违反本条例第三十六条第一项、第二项、第四项规定，逾期不改正的，对未按照规定配备生活垃圾管理员、操作员和处理设施，保持生活垃圾处理设施正常运转的生活垃圾处理单位，处三万元以上十万元以下罚款；对未按照规定接收生活垃圾，将已分类的生活垃圾混合处理的生活垃圾处理单位，处三万元以上十万元以下罚款；对未建立台账定期记录生活垃圾处理数量、类别、去向和处理过程中产生的废物，或者未按照国家和本省有关规定向市、县（市、区）人民政府市容和环境卫生主管部门报送台账信息的生活垃圾处理单位，处二千元以上二万元以下罚款，情节严重的，处二万元以上三万元以下罚款。
（五）违反第三十八条规定的，对个人处二百元以下罚款，对单位处五千元以上五万元以下罚款。
（六）违反第三十九条规定，未按照规定时段、线路运输至指定地点，对运输单位处二百元以上二千元以下罚款；未安装行驶及装卸记录仪或者定位终端设备，对运输单位处一千元罚款；未采取密闭或者其他措施防止遗撒、飞扬造成污染的，对运输单位处五千元以上五万元以下罚款；逾期未改正，可以扣押车辆至指定场所。造成道路或者环境污染的，行为人应当立即清除污染；行为人未立即清除污染的，由所在地市容和环境卫生主管部门组织清除，清除费用由行为人承担。
违反规定运输垃圾，逾期不改正的，运输车辆不得上道路行驶。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b059d200837b_53 := inBand 10000 50000
theorem rule_b059d200837b_53 (fen : Nat) :
    check_b059d200837b_53 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b059d200837b_53 9999, check_b059d200837b_53 10000, check_b059d200837b_53 50000, check_b059d200837b_53 50001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第五十四条　违反本条例第四十四条规定的，由城市管理部门责令其恢复原状或者补建；逾期未恢复原状或者未补建的，按照重置价格赔偿损失，并处五千元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b059d200837b_54 := inBand 500000 2000000
theorem rule_b059d200837b_54 (fen : Nat) :
    check_b059d200837b_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b059d200837b_54 499999, check_b059d200837b_54 500000, check_b059d200837b_54 2000000, check_b059d200837b_54 2000001) =
    (false, true, true, false) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第五十八条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_b059d200837b_58 := reached 20241201
theorem rule_b059d200837b_58 (d : Nat) (h : check_b059d200837b_58 d) (later : Nat) (le : d ≤ later) :
    check_b059d200837b_58 later := reached_later h le
example : ¬ check_b059d200837b_58 20241130 ∧ check_b059d200837b_58 20241201 := by
  unfold check_b059d200837b_58 reached
  decide

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文
第十八条　市、县（区）人民法院、人民检察院、公安机关、海关和市场监督管理部门依法没收的与御窑厂遗址有关的文物应当登记造册，妥善保管，结案后三十个工作日内无偿移交文物行政部门，由文物行政部门指定的国有文物收藏单位收藏。
工作日数余量 · 「三十个工作日内」
-/
def check_8e12f0863989_18 := remaining .workday 30
theorem rule_8e12f0863989_18 (used : Nat) :
    (∃ r : Int, check_8e12f0863989_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_8e12f0863989_18 .workday 29, check_8e12f0863989_18 .workday 30, check_8e12f0863989_18 .workday 31, check_8e12f0863989_18 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文
第二十一条　在御窑厂遗址保护范围内禁止下列行为：
（一）在文物或者保护设施上涂写、刻划、张贴、攀爬；
（二）擅自移动、拆除、损毁保护标志、界桩和其他文物保护设施；
（三）违反规定取土、打井、挖建沟渠、深翻土地等改变历史风貌和地形地貌的行为；
（四）存放易燃、易爆、放射性、腐蚀性等危害遗址安全的物品；
（五）违反规定倾倒、堆放垃圾或者排放污水；
（六）其他有损遗址保护的行为。
禁止行为 · 「在御窑厂遗址保护范围内禁止下列行为：」
-/
def check_8e12f0863989_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8e12f0863989_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8e12f0863989_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8e12f0863989_21, and_assoc]
example : (check_8e12f0863989_21 false false false false false false, check_8e12f0863989_21 false false false false false true, check_8e12f0863989_21 true false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文
第三十三条　违反本条例第二十一条第一项至第三项、第六项规定，造成损害尚不严重的，由公安机关或者文物所在单位责令停止违法行为，恢复原状，可以并处二百元以下的罚款；违反第四项规定的，由公安机关依照《中华人民共和国治安管理处罚法》处罚；违反第五项规定的，由市容和环境卫生主管部门责令限期改正，并处二十元以上一百元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_8e12f0863989_33 := inBand 2000 10000
theorem rule_8e12f0863989_33 (fen : Nat) :
    check_8e12f0863989_33 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_8e12f0863989_33 1999, check_8e12f0863989_33 2000, check_8e12f0863989_33 10000, check_8e12f0863989_33 10001) =
    (false, true, true, false) := by decide

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文
第三十五条　违反本条例第二十八条规定，出租人在御窑厂遗址保护范围和建设控制地带内出租房屋不按时报送备案的，由城市管理部门责令限期改正；个人逾期不改正的，处一千元以下的罚款；单位逾期不改正的，处一千元以上一万元以下的罚款。出租人明知承租人利用出租房屋进行盗掘等有损遗址保护的犯罪活动，不向公安机关报告的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_8e12f0863989_35 := inBand 100000 1000000
theorem rule_8e12f0863989_35 (fen : Nat) :
    check_8e12f0863989_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8e12f0863989_35 99999, check_8e12f0863989_35 100000, check_8e12f0863989_35 1000000, check_8e12f0863989_35 1000001) =
    (false, true, true, false) := by decide

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文
第三十八条　本条例自2018年 5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_8e12f0863989_38 := reached 20180501
theorem rule_8e12f0863989_38 (d : Nat) (h : check_8e12f0863989_38 d) (later : Nat) (le : d ≤ later) :
    check_8e12f0863989_38 later := reached_later h le
example : ¬ check_8e12f0863989_38 20180430 ∧ check_8e12f0863989_38 20180501 := by
  unfold check_8e12f0863989_38 reached
  decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第九条　禁止下列影响公共环境的不文明行为：
（一）在禁止吸烟的场所吸烟；
（二）随地吐痰、便溺，乱扔烟头、塑料袋、果皮纸屑等废弃物；
（三）擅自在建筑物、构筑物、树木或者其他设施上张贴、悬挂宣传品，或者任意刻画、涂写等；
（四）损毁草坪、绿篱、花卉、树木等公共绿地和绿化设施；
（五）损毁路面井盖、照明、环境卫生设施，踩踏、涂污、损毁候车亭、休息椅、健身器材等公共设施；
（六）运输垃圾以及其他散装物料，未采取遮盖、封闭、喷淋、围挡等措施导致遗撒、泄漏的；
（七）在公共场所开展娱乐、健身、经营、宣传等活动时，使用音响器材产生的噪声超过规定的排放标准；
（八）违反规定饲养家禽、家畜；
（九）法律、法规禁止的其他影响公共环境的行为。
禁止行为 · 「禁止下列影响公共环境的不文明行为：」
-/
def check_1a007cf594d0_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1a007cf594d0_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1a007cf594d0_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1a007cf594d0_9, and_assoc]
example : (check_1a007cf594d0_9 false false false false false false false false false, check_1a007cf594d0_9 false false false false false false false false true, check_1a007cf594d0_9 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第十条　禁止下列影响生态环境的不文明行为：
（一）向河流、水库、湖泊、地热水等水体及水源区保护范围内倾倒、抛撒垃圾、违反规定排放污水；
（二）在饮用水水源一级保护区内从事旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（三）违反规定在露天场所和垃圾收集容器内焚烧树叶、木柴、垃圾或者其他废弃物；
（四）违反规定燃放烟花爆竹；
（五）法律、法规禁止的其他影响生态环境的行为。
禁止行为 · 「禁止下列影响生态环境的不文明行为：」
-/
def check_1a007cf594d0_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1a007cf594d0_10 (x1 x2 x3 x4 x5 : Bool) :
    check_1a007cf594d0_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1a007cf594d0_10, and_assoc]
example : (check_1a007cf594d0_10 false false false false false, check_1a007cf594d0_10 false false false false true, check_1a007cf594d0_10 true false false false false) =
    (false, true, true) := by decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第十一条　禁止下列影响公共秩序的不文明行为：
（一）在公共场所聚众闹事，侮辱、谩骂、威胁、殴打他人；
（二）编造、发布和传播虚假信息、低俗淫秽信息以及损害他人合法权益的信息；
（三）观看文艺演出、体育比赛、展览、电影，参加游园、集会等公共活动时不服从现场管理；
（四）办理婚丧嫁娶事宜时，妨碍道路交通、占用公共区域；
（五）饲养宠物干扰他人正常生活，或者携带宠物出户不采取必要的安全措施，随意遗弃宠物；
（六）法律、法规禁止的其他影响公共秩序的行为。
禁止行为 · 「禁止下列影响公共秩序的不文明行为：」
-/
def check_1a007cf594d0_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1a007cf594d0_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1a007cf594d0_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1a007cf594d0_11, and_assoc]
example : (check_1a007cf594d0_11 false false false false false false, check_1a007cf594d0_11 false false false false false true, check_1a007cf594d0_11 true false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第十二条　禁止下列影响交通安全的不文明行为：
（一）驾驶机动车不按照规定使用灯光和喇叭、随意变道、抢道、追逐，不礼让行人，积水路段不减速；
（二）驾驶车辆时吸烟，或者以手持方式使用移动通讯工具；
（三）驾驶或者乘坐车辆时向车外抛掷物品；
（四）驾驶电动自行车和其他非机动车不按照规定在非机动车道上行驶，任意占用机动车道、人行道行驶，违反规定载人载物；
（五）车辆不按照规定地点停放，占用消防通道、应急通道以及人行道、盲道等；
（六）行人不按照交通信号指示通行，随意横穿道路，跨越、倚坐道路隔离设施；
（七）不避让执行紧急任务的警车、救护车、消防车、工程救险车等优先通行车辆；
（八）在车行道上拦车、停留或者向过往车辆散发小广告、兜售花卉、饰品等物品；
（九）乘坐公共交通工具时占座、霸座，强迫他人让座，干扰客运车辆驾驶人正常驾驶；
（十）丢弃、损坏或者不按照规定停放互联网租赁交通工具；
（十一）法律、法规禁止的其他影响交通安全的行为。
禁止行为 · 「禁止下列影响交通安全的不文明行为：」
-/
def check_1a007cf594d0_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1a007cf594d0_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1a007cf594d0_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1a007cf594d0_12, and_assoc]
example : (check_1a007cf594d0_12 false false false false false false false false false false false, check_1a007cf594d0_12 false false false false false false false false false false true, check_1a007cf594d0_12 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第十三条　禁止下列不文明旅游行为：
（一）违反旅游目的地社会风俗、民族生活习惯；
（二）涂污、损毁古窑址、古里弄等文物古迹、旅游公共设施；
（三）采挖、攀折景区植物，损害景区原貌，伤害或者违规投喂动物；
（四）强拉他人拍照、合影；
（五）擅自到未开放的区域或者危险区域游玩；
（六）法律、法规禁止的其他不文明旅游行为。
禁止行为 · 「禁止下列不文明旅游行为：」
-/
def check_1a007cf594d0_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1a007cf594d0_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1a007cf594d0_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1a007cf594d0_13, and_assoc]
example : (check_1a007cf594d0_13 false false false false false false, check_1a007cf594d0_13 false false false false false true, check_1a007cf594d0_13 true false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第十四条　禁止下列不文明经营行为：
（一）违反规定在道路、广场、人行天桥、地下通道等公共场所摆摊设点、兜售物品；
（二）擅自在城市道路进行商业广告巡游宣传；
（三）营运车辆在公共场所高声揽客或者强行载客；
（四）通过电话、短信等方式向不特定人发送商业信息，干扰他人正常生活；
（五）法律、法规禁止的其他不文明经营行为。
禁止行为 · 「禁止下列不文明经营行为：」
-/
def check_1a007cf594d0_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1a007cf594d0_14 (x1 x2 x3 x4 x5 : Bool) :
    check_1a007cf594d0_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1a007cf594d0_14, and_assoc]
example : (check_1a007cf594d0_14 false false false false false, check_1a007cf594d0_14 false false false false true, check_1a007cf594d0_14 true false false false false) =
    (false, true, true) := by decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第十五条　禁止下列影响社区生活的不文明行为：
（一）违反规定搭建建筑物、构筑物；
（二）擅自占用公共区域内道路、场地；
（三）在公共楼道、屋面堆放物品；
（四）损坏、侵占、移动公共设施；
（五）装饰装修房屋影响他人生活；
（六）不按照规定停放车辆；
（七）在建筑物的疏散通道、安全出口、楼梯间存放电动自行车或者给电动自行车充电；
（八）法律、法规禁止的其他影响社区生活的行为。
禁止行为 · 「禁止下列影响社区生活的不文明行为：」
-/
def check_1a007cf594d0_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1a007cf594d0_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1a007cf594d0_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1a007cf594d0_15, and_assoc]
example : (check_1a007cf594d0_15 false false false false false false false false, check_1a007cf594d0_15 false false false false false false false true, check_1a007cf594d0_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文
第三十条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_1a007cf594d0_30 := reached 20210101
theorem rule_1a007cf594d0_30 (d : Nat) (h : check_1a007cf594d0_30 d) (later : Nat) (le : d ≤ later) :
    check_1a007cf594d0_30 later := reached_later h le
example : ¬ check_1a007cf594d0_30 20201231 ∧ check_1a007cf594d0_30 20210101 := by
  unfold check_1a007cf594d0_30 reached
  decide

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文
第九条　重大公共活动中确需举办焰火晚会或者其他大型焰火燃放活动的，主办方应当按照分级管理的规定，向公安机关提出许可申请，取得《焰火燃放许可证》。
公安机关作出准予许可决定的，应当在作出许可决定后三日内，将许可燃放的时间、地点、种类、规格、数量向社会公告。
焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员，应当按照焰火燃放安全规程和经许可的燃放作业方案进行燃放作业。
日数余量 · 「三日内」
-/
def check_6c6e73124e11_9 := remaining .day 3
theorem rule_6c6e73124e11_9 (used : Nat) :
    (∃ r : Int, check_6c6e73124e11_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6c6e73124e11_9 .day 2, check_6c6e73124e11_9 .day 3, check_6c6e73124e11_9 .day 4, check_6c6e73124e11_9 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文
第十三条　违反本条例规定，未经许可举办焰火晚会以及其他大型焰火燃放活动，或者违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安机关责令停止燃放，对责任单位处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6c6e73124e11_13 := inBand 1000000 3000000
theorem rule_6c6e73124e11_13 (fen : Nat) :
    check_6c6e73124e11_13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6c6e73124e11_13 999999, check_6c6e73124e11_13 1000000, check_6c6e73124e11_13 3000000, check_6c6e73124e11_13 3000001) =
    (false, true, true, false) := by decide

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文
第十七条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_6c6e73124e11_17 := reached 20200101
theorem rule_6c6e73124e11_17 (d : Nat) (h : check_6c6e73124e11_17 d) (later : Nat) (le : d ≤ later) :
    check_6c6e73124e11_17 later := reached_later h le
example : ¬ check_6c6e73124e11_17 20191231 ∧ check_6c6e73124e11_17 20200101 := by
  unfold check_6c6e73124e11_17 reached
  decide

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文
第九条　瓷业文化遗产保护区划内，禁止下列行为：
（一）刻划、涂污、损毁、破坏、掩埋或者擅自移动、拆除、挖掘遗产和保护设施、保护标志、界桩；
（二）违法排放污染物；
（三）引进与当地生态环境不相协调的外来生物物种；
（四）新建、改建、扩建不符合瓷业文化遗产保护管理规划的建筑物、构筑物或者设施；
（五）其他破坏瓷业文化遗产的行为。
禁止行为 · 「瓷业文化遗产保护区划内，禁止下列行为：」
-/
def check_aead137d30ba_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_aead137d30ba_9 (x1 x2 x3 x4 x5 : Bool) :
    check_aead137d30ba_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_aead137d30ba_9, and_assoc]
example : (check_aead137d30ba_9 false false false false false, check_aead137d30ba_9 false false false false true, check_aead137d30ba_9 true false false false false) =
    (false, true, true) := by decide

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文
第十条　瓷业文化遗产区内，禁止下列行为：
（一）存放爆炸性、易燃性、放射性、毒害性、腐蚀性等危险物品；
（二）新建、改建、扩建坟墓；
（三）采石、采砂、毁林、损毁或者修改水道等破坏历史风貌和生态环境的行为。
禁止行为 · 「瓷业文化遗产区内，禁止下列行为：」
-/
def check_aead137d30ba_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_aead137d30ba_10 (x1 x2 x3 : Bool) :
    check_aead137d30ba_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_aead137d30ba_10, and_assoc]
example : (check_aead137d30ba_10 false false false, check_aead137d30ba_10 false false true, check_aead137d30ba_10 true false false) =
    (false, true, true) := by decide

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文
第二十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_aead137d30ba_22 := reached 20250501
theorem rule_aead137d30ba_22 (d : Nat) (h : check_aead137d30ba_22 d) (later : Nat) (le : d ≤ later) :
    check_aead137d30ba_22 later := reached_later h le
example : ¬ check_aead137d30ba_22 20250430 ∧ check_aead137d30ba_22 20250501 := by
  unfold check_aead137d30ba_22 reached
  decide

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文
第二十七条　违反本条例第十六条第四项规定的，由公安机关交通管理部门责令改正，并处二百元以上五百元以下罚款。
违反本条例第十六条第六项规定驾驶应当注册登记但未登记的非机动车上道路行驶的，由公安机关交通管理部门处三十元罚款，并告知当事人补办相应手续；驾驶未登记的机动车上道路行驶的，由公安机关交通管理部门扣留车辆，并处二百元罚款。
违反本条例第十六条第七项规定的，由公安机关交通管理部门处警告或者二十元罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_25e421d70eb8_27 := inBand 20000 50000
theorem rule_25e421d70eb8_27 (fen : Nat) :
    check_25e421d70eb8_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_25e421d70eb8_27 19999, check_25e421d70eb8_27 20000, check_25e421d70eb8_27 50000, check_25e421d70eb8_27 50001) =
    (false, true, true, false) := by decide

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文
第三十条　违反本条例第二十一条第二款规定，互联网电动自行车租赁企业未按照国家、本省和本市有关规定投放车辆的，由城市管理部门责令改正；拒不改正的，可以限制车辆投放，并处五万元以上十万元以下罚款。
违反本条例第二十一条第三款规定，互联网电动自行车租赁企业未履行车辆检测、维护和停放管理责任的，由城市管理部门责令改正，拒不改正的，处一万元以上五万元以下罚款。对未及时清理违规停放、存在安全隐患、不能提供服务的互联网租赁自行车，城市管理部门可以移至不妨碍交通的指定场所，并告知互联网电动自行车租赁企业。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_25e421d70eb8_30 := inBand 5000000 10000000
theorem rule_25e421d70eb8_30 (fen : Nat) :
    check_25e421d70eb8_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_25e421d70eb8_30 4999999, check_25e421d70eb8_30 5000000, check_25e421d70eb8_30 10000000, check_25e421d70eb8_30 10000001) =
    (false, true, true, false) := by decide

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文
第四十八条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_1b8a3df69929_48 := reached 20220101
theorem rule_1b8a3df69929_48 (d : Nat) (h : check_1b8a3df69929_48 d) (later : Nat) (le : d ≤ later) :
    check_1b8a3df69929_48 later := reached_later h le
example : ¬ check_1b8a3df69929_48 20211231 ∧ check_1b8a3df69929_48 20220101 := by
  unfold check_1b8a3df69929_48 reached
  decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第十六条　在风景名胜区三级保护区内，禁止下列行为：
（一）违反风景名胜区规划设立各类开发区；
（二）建设破坏景观、污染环境、妨碍游览的项目和设施；
（三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（四）开山、开矿、采石、开荒、修坟立碑、烧砖瓦、非法采集景观石等破坏景观、植被和地形地貌的活动；
（五）在景物、设施上刻划、涂污；
（六）乱扔垃圾；
（七）在禁烟禁火区吸烟、焚香烧纸、燃放烟花爆竹，在非指定地点野炊以及其他违规用火活动；
（八）其他违反法律法规的行为。
禁止行为 · 「在风景名胜区三级保护区内，禁止下列行为：」
-/
def check_c261f9d6802e_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c261f9d6802e_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c261f9d6802e_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c261f9d6802e_16, and_assoc]
example : (check_c261f9d6802e_16 false false false false false false false false, check_c261f9d6802e_16 false false false false false false false true, check_c261f9d6802e_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第十七条　在风景名胜区二级保护区内，禁止下列行为：
（一）本条例第十六条所列的行为；
（二）建造非必要的游览服务设施以及与居民生活无关的基础设施。
禁止行为 · 「在风景名胜区二级保护区内，禁止下列行为：」
-/
def check_c261f9d6802e_17 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c261f9d6802e_17 (x1 x2 : Bool) :
    check_c261f9d6802e_17 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c261f9d6802e_17]
example : (check_c261f9d6802e_17 false false, check_c261f9d6802e_17 false true, check_c261f9d6802e_17 true false) =
    (false, true, true) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第十九条　在瑶里古镇内，禁止下列行为：
（一）本条例第十八条所列的行为；
（二）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（三）占用保护规划确定保留的园林绿地、河湖水系、道路等；
（四）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（五）在历史建筑上刻划、涂污。
禁止行为 · 「在瑶里古镇内，禁止下列行为：」
-/
def check_c261f9d6802e_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c261f9d6802e_19 (x1 x2 x3 x4 x5 : Bool) :
    check_c261f9d6802e_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c261f9d6802e_19, and_assoc]
example : (check_c261f9d6802e_19 false false false false false, check_c261f9d6802e_19 false false false false true, check_c261f9d6802e_19 true false false false false) =
    (false, true, true) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第四十一条　违反本条例规定，有下列行为之一的，由风景名胜区管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：
（一）在风景名胜区内进行开山、开矿、采石等破坏景观、植被和地形地貌的活动的；
（二）在风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的;
（三）在一级保护区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物的。
县级以上地方人民政府及其有关主管部门批准实施本条第一款规定的行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分;构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_c261f9d6802e_41 := inBand 50000000 100000000
theorem rule_c261f9d6802e_41 (fen : Nat) :
    check_c261f9d6802e_41 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_c261f9d6802e_41 49999999, check_c261f9d6802e_41 50000000, check_c261f9d6802e_41 100000000, check_c261f9d6802e_41 100000001) =
    (false, true, true, false) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第四十二条　违反本条例规定，在瑶里古镇内有下列行为之一的，由浮梁县人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）开山、采石、开矿等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等的；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_c261f9d6802e_42 := inBand 50000000 100000000
theorem rule_c261f9d6802e_42 (fen : Nat) :
    check_c261f9d6802e_42 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_c261f9d6802e_42 49999999, check_c261f9d6802e_42 50000000, check_c261f9d6802e_42 100000000, check_c261f9d6802e_42 100000001) =
    (false, true, true, false) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第四十三条　违反本条例规定，在风景名胜区内有下列行为之一的，由风景名胜区管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，并按以下规定进行处罚：
（一）个人在风景名胜区内进行开荒、修坟立碑、烧砖瓦、非法采集景观石等破坏景观、植被和地形地貌活动的，没收违法所得，并处一千元以上一万元以下罚款；
（二）未经风景名胜区管委会审核，擅自进行第二十五条规定活动的，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款；
（三）经批准的建设活动未按照本条例第二十八条要求施工，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，处二万元以上十万元以下罚款;逾期未恢复原状或者采取有效措施的，责令停止施工。
任一情形 · 「违反本条例规定，在风景名胜区内有下列行为之一的，由风景名胜区管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，并按以下规定进行处罚：」
-/
def check_c261f9d6802e_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c261f9d6802e_43 (x1 x2 x3 : Bool) :
    check_c261f9d6802e_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c261f9d6802e_43, and_assoc]
example : (check_c261f9d6802e_43 false false false, check_c261f9d6802e_43 false false true, check_c261f9d6802e_43 true false false) =
    (false, true, true) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第四十五条　违反本条例规定，在风景名胜区内有下列行为之一的，按以下规定进行处罚：
（一）擅自移动或者破坏、损毁风景名胜区的界碑、界桩的，由风景名胜区管委会责令停止违法行为、恢复原状，处五十元以上二百元以下罚款；
（二）在景物、设施上刻划、涂污的，由风景名胜区管委会责令恢复原状或者采取其他补救措施，处五十元罚款；刻划、涂污或者以其他方式故意损坏国家保护的文物、名胜古迹的，按照治安管理处罚法的有关规定予以处罚，构成犯罪的，依法追究刑事责任；
（三）在历史建筑上刻划、涂污的，由浮梁县人民政府城乡规划主管部门责令恢复原状或者采取其他补救措施，处五十元罚款；
（四）乱扔垃圾的，由风景名胜区管委会处五十元罚款；
（五）在森林防火区外的禁烟禁火区吸烟、焚香烧纸和在非指定地点野炊以及其他违规用火的，由风景名胜区管委会责令停止违法行为，处一百元以上五百元以下罚款；
（六）在森林防火区外的禁烟禁火区燃放烟花爆竹的，由浮梁县人民政府公安机关责令停止燃放，处一百元以上五百元以下罚款。
在风景名胜区森林防火区内违规用火的，按照《森林防火条例》《江西省森林防火条例》等法律、法规的规定进行处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c261f9d6802e_45 := inBand 5000 20000
theorem rule_c261f9d6802e_45 (fen : Nat) :
    check_c261f9d6802e_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c261f9d6802e_45 4999, check_c261f9d6802e_45 5000, check_c261f9d6802e_45 20000, check_c261f9d6802e_45 20001) =
    (false, true, true, false) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第四十七条　违反本条例第二十一条第四款规定，损坏或者擅自迁移、拆除历史建筑的，由县级以上人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得;造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款;造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_c261f9d6802e_47 := inBand 20000000 50000000
theorem rule_c261f9d6802e_47 (fen : Nat) :
    check_c261f9d6802e_47 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_c261f9d6802e_47 19999999, check_c261f9d6802e_47 20000000, check_c261f9d6802e_47 50000000, check_c261f9d6802e_47 50000001) =
    (false, true, true, false) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第四十八条　违反本条例规定，在瑶里古镇内，未经城乡规划主管部门会同同级文物主管部门批准，有下列行为之一的，由浮梁县人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得;造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款;造成损失的，依法承担赔偿责任：
（一）拆除历史建筑以外的建筑物、构筑物或者其他设施的；
（二）对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的。
有关单位或者个人进行本条例第二十六条规定的活动，或者经批准进行本条第一款规定的活动，但是在活动过程中对传统格局、历史风貌或者历史建筑构成破坏性影响的，依照本条第一款规定予以处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c261f9d6802e_48 := inBand 5000000 10000000
theorem rule_c261f9d6802e_48 (fen : Nat) :
    check_c261f9d6802e_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c261f9d6802e_48 4999999, check_c261f9d6802e_48 5000000, check_c261f9d6802e_48 10000000, check_c261f9d6802e_48 10000001) =
    (false, true, true, false) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第四十九条　违反本条例第三十八条规定，在瑶里古镇内有下列行为之一的，由浮梁县人民政府市容和环境卫生主管部门责令限期改正，并按以下规定进行处罚：
（一）占用公共活动场所摆设摊点、乱放杂物，逾期未改正的，处一百元以上五百元以下罚款；
（二）设置与古镇历史风貌不协调的广告、招牌以及其他户外设施，逾期未改正的，依法清理或者拆除，处二百元以上一千元以下罚款。
任一情形 · 「违反本条例第三十八条规定，在瑶里古镇内有下列行为之一的，由浮梁县人民政府市容和环境卫生主管部门责令限期改正，并按以下规定进行处罚：」
-/
def check_c261f9d6802e_49 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c261f9d6802e_49 (x1 x2 : Bool) :
    check_c261f9d6802e_49 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c261f9d6802e_49]
example : (check_c261f9d6802e_49 false false, check_c261f9d6802e_49 false true, check_c261f9d6802e_49 true false) =
    (false, true, true) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第五十三条　本条例自2019年11月1日起施行。
施行日 · 「本条例自2019年11月1日起施行。」
-/
def check_c261f9d6802e_53 := reached 20191101
theorem rule_c261f9d6802e_53 (d : Nat) (h : check_c261f9d6802e_53 d) (later : Nat) (le : d ≤ later) :
    check_c261f9d6802e_53 later := reached_later h le
example : ¬ check_c261f9d6802e_53 20191031 ∧ check_c261f9d6802e_53 20191101 := by
  unfold check_c261f9d6802e_53 reached
  decide

end LocalLaw.Supplement
