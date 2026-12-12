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

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第十八条　市人民代表大会及其常务委员会制定的地方性法规要求市人民政府及其有关部门对专门事项作出配套的具体规定的，市人民政府及其有关部门应当自该法规施行之日起一年内作出规定，地方性法规对配套的具体规定制定期限另有规定的，从其规定。市人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向常务委员会书面说明情况。
市人民政府及其有关部门被授予的权力不得转授给其他机关、组织，其制定的规定不得同市地方性法规相抵触。
市人民政府及其有关部门应当自配套的具体规定发布之日起七日内报常务委员会备案。
日数余量 · 「自配套的具体规定发布之日起七日内」
-/
def check_b2cfa1cf6481_18 := remaining .day 7
theorem rule_b2cfa1cf6481_18 (used : Nat) :
    (∃ r : Int, check_b2cfa1cf6481_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b2cfa1cf6481_18 .day 6, check_b2cfa1cf6481_18 .day 7, check_b2cfa1cf6481_18 .day 8, check_b2cfa1cf6481_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第六十四条　市人民代表大会及其常务委员会通过的地方性法规，应当在通过之日起15日内报省人民代表大会常务委员会批准。
省人民代表大会常务委员会会议审议后退回修改的，依照本条例第四章、第五章的规定对修改内容进行审议和表决后，再报请省人民代表大会常务委员会批准。
日数余量 · 「15日内」
-/
def check_b2cfa1cf6481_64 := remaining .day 15
theorem rule_b2cfa1cf6481_64 (used : Nat) :
    (∃ r : Int, check_b2cfa1cf6481_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b2cfa1cf6481_64 .day 14, check_b2cfa1cf6481_64 .day 15, check_b2cfa1cf6481_64 .day 16, check_b2cfa1cf6481_64 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第六十五条　市人民代表大会及其常务委员会制定、修改、废止、解释的地方性法规，应当在批准后7个工作日内报省人民代表大会常务委员会备案。
常务委员会应当按要求提交备案所需材料，并同时报送相关电子文本。
工作日数余量 · 「7个工作日内」
-/
def check_b2cfa1cf6481_65 := remaining .workday 7
theorem rule_b2cfa1cf6481_65 (used : Nat) :
    (∃ r : Int, check_b2cfa1cf6481_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b2cfa1cf6481_65 .workday 6, check_b2cfa1cf6481_65 .workday 7, check_b2cfa1cf6481_65 .workday 8, check_b2cfa1cf6481_65 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第七十四条　市人民政府制定的规章应当在公布后30日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
市人民政府应当按要求提交备案所需材料，并同时报送相关电子文本。
日数余量 · 「30日内」
-/
def check_b2cfa1cf6481_74 := remaining .day 30
theorem rule_b2cfa1cf6481_74 (used : Nat) :
    (∃ r : Int, check_b2cfa1cf6481_74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b2cfa1cf6481_74 .day 29, check_b2cfa1cf6481_74 .day 30, check_b2cfa1cf6481_74 .day 31, check_b2cfa1cf6481_74 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文
第三十二条　违反本条例第二十五条第一款规定，由公园广场行政主管部门给予警告，责令改正；拒不改正的，处以二百元以上五百元以下罚款。
违反本条例第二十五条第二款规定，由公园广场行政主管部门给予警告，责令改正；拒不改正的，处以一百元罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2908e4d3bf54_32 := inBand 20000 50000
theorem rule_2908e4d3bf54_32 (fen : Nat) :
    check_2908e4d3bf54_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2908e4d3bf54_32 19999, check_2908e4d3bf54_32 20000, check_2908e4d3bf54_32 50000, check_2908e4d3bf54_32 50001) =
    (false, true, true, false) := by decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文
第三十三条　违反本条例第二十六条规定，由公园广场行政主管部门责令改正；拒不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_2908e4d3bf54_33 := inBand 200000 1000000
theorem rule_2908e4d3bf54_33 (fen : Nat) :
    check_2908e4d3bf54_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2908e4d3bf54_33 199999, check_2908e4d3bf54_33 200000, check_2908e4d3bf54_33 1000000, check_2908e4d3bf54_33 1000001) =
    (false, true, true, false) := by decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文
第三十四条　违反本条例第二十九条第二至七、十项规定的，由公园广场行政主管部门或相关部门依据法律、法规予以处罚。
违反本条例第二十九条第一、八、九项规定的，由公园广场行政主管部门给予警告，并责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_2908e4d3bf54_34 := inBand 5000 20000
theorem rule_2908e4d3bf54_34 (fen : Nat) :
    check_2908e4d3bf54_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2908e4d3bf54_34 4999, check_2908e4d3bf54_34 5000, check_2908e4d3bf54_34 20000, check_2908e4d3bf54_34 20001) =
    (false, true, true, false) := by decide

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文
第二十条　禁止从事影响农村人居环境卫生的下列行为：
（一）故意损毁、盗取农村人居环境卫生设施设备；
（二）随意丢弃和焚烧农药、化肥、农用薄膜等农业投入品废弃物；
（三）随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾；
（四）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾、炉灰等；
（五）随意排放污水；
（六）随意丢弃病死畜禽；
（七）随意倾倒畜禽粪便；
（八）乱堆乱放秸秆、杂物；
（九）法律、法规规定的其他影响农村人居环境卫生的行为。
禁止行为 · 「禁止从事影响农村人居环境卫生的下列行为：」
-/
def check_82cd2ca53bbc_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_82cd2ca53bbc_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_82cd2ca53bbc_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_82cd2ca53bbc_20, and_assoc]
example : (check_82cd2ca53bbc_20 false false false false false false false false false, check_82cd2ca53bbc_20 false false false false false false false false true, check_82cd2ca53bbc_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文
第十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_8b0888674abe_18 := reached 20240101
theorem rule_8b0888674abe_18 (d : Nat) (h : check_8b0888674abe_18 d) (later : Nat) (le : d ≤ later) :
    check_8b0888674abe_18 later := reached_later h le
example : ¬ check_8b0888674abe_18 20231231 ∧ check_8b0888674abe_18 20240101 := by
  unfold check_8b0888674abe_18 reached
  decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第四十四条　城市、镇规划区内临时建设应当办理临时用地、临时工程规划审批手续，但建设项目用地范围内因施工需要的临时建设除外。
临时建设的建筑物不得超过二层，不得办理房屋产权登记，不得擅自改变使用性质或者转让。
城乡基础设施、公共服务设施和公共安全设施建设项目因施工需要搭建的工棚、库房、管理用房、围墙等临时建筑的使用期限至建设项目竣工之日止。其他临时建筑的使用期限不得超过二年且不得开发、利用地下空间，不得妨碍城市交通和公共安全，不得影响城市景观和周围建筑物的使用，不得影响近期建设规划和控制性详细规划的实施。确需延长使用期限的，建设单位或者个人应当在使用期满三十日前向城市、县城乡规划主管部门提出申请，经批准可以延续一次，延续期限不得超过一年。
临时建筑应当在批准的使用期限内自行拆除。因城市、镇规划建设需要提前拆除的，应当在接到原批准机关通知之日起三十日内自行拆除。需要恢复场地原貌的，应当按照要求恢复。建设项目用地范围内因施工需要进行的临时建设，应当在规划条件核实前自行拆除。
日数余量 · 「三十日内」
-/
def check_f83da281729f_44 := remaining .day 30
theorem rule_f83da281729f_44 (used : Nat) :
    (∃ r : Int, check_f83da281729f_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f83da281729f_44 .day 29, check_f83da281729f_44 .day 30, check_f83da281729f_44 .day 31, check_f83da281729f_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第四十八条　取得建设工程规划许可证或乡村建设规划许可证的建设单位或个人，应当在建设工程开工前按照规划许可内容放线，并向城乡规划主管部门提交放线报告，申请验线。
市、县城乡规划主管部门在接到申请人规划验线核实申请材料之日起五日内完成验线核实。未经验线，不得开工。
日数余量 · 「五日内」
-/
def check_f83da281729f_48 := remaining .day 5
theorem rule_f83da281729f_48 (used : Nat) :
    (∃ r : Int, check_f83da281729f_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f83da281729f_48 .day 4, check_f83da281729f_48 .day 5, check_f83da281729f_48 .day 6, check_f83da281729f_48 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第四十九条　在建设工程竣工后，建设单位应当于九十日内向城乡规划主管部门申请规划条件核实。
规划条件确定应当同步建设的基础设施、公共服务设施和其他设施以及临时建筑的拆除情况，应当一并核实。
申请规划条件核实前，建设单位或者个人应当委托具有相应资质的测绘单位对建设工程进行工程竣工测量。工程竣工测量成果应当作为规划条件核实的依据。
日数余量 · 「九十日内」
-/
def check_f83da281729f_49 := remaining .day 90
theorem rule_f83da281729f_49 (used : Nat) :
    (∃ r : Int, check_f83da281729f_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_f83da281729f_49 .day 89, check_f83da281729f_49 .day 90, check_f83da281729f_49 .day 91, check_f83da281729f_49 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第五十条　城乡规划主管部门经核实对符合规划条件的，应当自受理申请之日起十五日内出具建设工程规划条件核实确认书。
未取得建设工程竣工规划核实确认书的，建设单位或者个人不得组织竣工验收，建设主管部门不得予以竣工验收备案。
建设单位应当在竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料，并按照国家有关档案管理的规定，及时向市、县城建档案馆移交建设工程档案资料。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_f83da281729f_50 := remaining .day 15
theorem rule_f83da281729f_50 (used : Nat) :
    (∃ r : Int, check_f83da281729f_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f83da281729f_50 .day 14, check_f83da281729f_50 .day 15, check_f83da281729f_50 .day 16, check_f83da281729f_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第六十一条　违反本条例规定，建设单位或者个人有下列情形之一的，由市、县城市管理综合执法部门按照以下规定给予处罚：
(一)未依法办理建设工程规划审批手续，擅自进行地下空间开发建设，或者擅自改变经规划审批的地下空间的使用功能、层数和面积，以及在经规划核实合格后的建筑内擅自新建地下建筑物、构筑物的，责令停止建设，限期改正，并处违法建设工程造价一倍的罚款；
(二)擅自变更经批准的城市设计或者建设工程设计方案所确定的建筑物造型、色彩的，责令限期恢复原状，并处二万元以上五万元以下的罚款；
(三)未经市、县城乡规划主管部门验线核准，擅自开工的，责令限期改正，补办相关手续，可以并处三万元的罚款；
(四)未在建设项目施工现场设置建设项目工程规划许可公告牌或者公示内容不符合规定的，责令限期改正；逾期未改正的，对建设单位处以三万元的罚款。
任一情形 · 「违反本条例规定，建设单位或者个人有下列情形之一的，由市、县城市管理综合执法部门按照以下规定给予处罚：」
-/
def check_f83da281729f_61 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f83da281729f_61 (x1 x2 x3 x4 : Bool) :
    check_f83da281729f_61 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f83da281729f_61, and_assoc]
example : (check_f83da281729f_61 false false false false, check_f83da281729f_61 false false false true, check_f83da281729f_61 true false false false) =
    (false, true, true) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第六十二条　建设单位或者个人有下列情形之一的，由所在地市、县人民政府城市管理综合执法部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：
(一)未经批准进行临时建设的；
(二)未按照批准内容进行临时建设的；
(三)临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列情形之一的，由所在地市、县人民政府城市管理综合执法部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：」
-/
def check_f83da281729f_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f83da281729f_62 (x1 x2 x3 : Bool) :
    check_f83da281729f_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f83da281729f_62, and_assoc]
example : (check_f83da281729f_62 false false false, check_f83da281729f_62 false false true, check_f83da281729f_62 true false false) =
    (false, true, true) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第六十五条　建设单位或者个人在批准的临时建设期限内，违反规定转让临时建设用地、临时建筑物、构筑物，或者擅自改变临时建设用地性质、临时建筑物、构筑物使用性质的，由城市管理综合执法部门责令限期改正，没收违法收入，并处一万元以上三万元以下罚款；逾期未改正的，吊销临时建设用地规划许可证、临时建设工程规划许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f83da281729f_65 := inBand 1000000 3000000
theorem rule_f83da281729f_65 (fen : Nat) :
    check_f83da281729f_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f83da281729f_65 999999, check_f83da281729f_65 1000000, check_f83da281729f_65 3000000, check_f83da281729f_65 3000001) =
    (false, true, true, false) := by decide

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文
第十三条　本规定自2022年7月1日起施行。
施行日 · 「本规定自2022年7月1日起施行。」
-/
def check_1231b0edbeaa_13 := reached 20220701
theorem rule_1231b0edbeaa_13 (d : Nat) (h : check_1231b0edbeaa_13 d) (later : Nat) (le : d ≤ later) :
    check_1231b0edbeaa_13 later := reached_later h le
example : ¬ check_1231b0edbeaa_13 20220630 ∧ check_1231b0edbeaa_13 20220701 := by
  unfold check_1231b0edbeaa_13 reached
  decide

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文
第二十九条　本办法自2022年10月1日起施行。
施行日 · 「本办法自2022年10月1日起施行。」
-/
def check_1f9db7944e8a_29 := reached 20221001
theorem rule_1f9db7944e8a_29 (d : Nat) (h : check_1f9db7944e8a_29 d) (later : Nat) (le : d ≤ later) :
    check_1f9db7944e8a_29 later := reached_later h le
example : ¬ check_1f9db7944e8a_29 20220930 ∧ check_1f9db7944e8a_29 20221001 := by
  unfold check_1f9db7944e8a_29 reached
  decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文
第二十二条　为加强居民住宅区公共区域的消防安全管理，任何单位和个人禁止实施下列行为：
（一）利用管道井、楼梯间及前室、连廊设置储物柜或堆放物品，占用避难设施等影响消防安全；
（二）在防火间距、消防车通道、疏散通道、前室、屋顶疏散平台等部位搭建建（构）筑物，妨碍火灾扑救、疏散逃生或者影响消防设施完整使用；
（三）擅自改变物业管理区域内按照规划建设的公共建筑和共用设施用途；
（四）法律、法规规定的其他影响居民住宅区消防安全的行为。
禁止行为 · 「为加强居民住宅区公共区域的消防安全管理，任何单位和个人禁止实施下列行为：」
-/
def check_c95a34ffa890_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c95a34ffa890_22 (x1 x2 x3 x4 : Bool) :
    check_c95a34ffa890_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c95a34ffa890_22, and_assoc]
example : (check_c95a34ffa890_22 false false false false, check_c95a34ffa890_22 false false false true, check_c95a34ffa890_22 true false false false) =
    (false, true, true) := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文
第二十三条　单位违反本条例第二十条第一项至第四项规定的，由消防救援机构责令改正，处五千元以上五万元以下罚款；个人违反本条例第二十条第一项至第四项规定的，由消防救援机构处警告或者五百元以下罚款；对第二项至第四项规定，经责令改正拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c95a34ffa890_23 := inBand 500000 5000000
theorem rule_c95a34ffa890_23 (fen : Nat) :
    check_c95a34ffa890_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c95a34ffa890_23 499999, check_c95a34ffa890_23 500000, check_c95a34ffa890_23 5000000, check_c95a34ffa890_23 5000001) =
    (false, true, true, false) := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文
第二十八条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_c95a34ffa890_28 := reached 20251001
theorem rule_c95a34ffa890_28 (d : Nat) (h : check_c95a34ffa890_28 d) (later : Nat) (le : d ≤ later) :
    check_c95a34ffa890_28 later := reached_later h le
example : ¬ check_c95a34ffa890_28 20250930 ∧ check_c95a34ffa890_28 20251001 := by
  unfold check_c95a34ffa890_28 reached
  decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文
第三十一条　违反本条例第二十五条第一款规定，在污水收集管网覆盖的区域，新设置生活污水入河排污口的，除《中华人民共和国生态环境法典》第一千一百零九条第二款规定外，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_b1c99735ff53_31 := inBand 2000000 10000000
theorem rule_b1c99735ff53_31 (fen : Nat) :
    check_b1c99735ff53_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b1c99735ff53_31 1999999, check_b1c99735ff53_31 2000000, check_b1c99735ff53_31 10000000, check_b1c99735ff53_31 10000001) =
    (false, true, true, false) := by decide

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文
第十二条　禁止任何单位和个人从事下列行为：
（一）利用餐厨垃圾提炼加工食用油脂；
（二）以餐厨垃圾及其加工物作为原料加工制作食品；
（三）利用未经无害化处理的餐厨垃圾饲喂畜禽；
（四）法律、法规规定的其他行为。
禁止行为 · 「禁止任何单位和个人从事下列行为：」
-/
def check_98797d239613_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_98797d239613_12 (x1 x2 x3 x4 : Bool) :
    check_98797d239613_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_98797d239613_12, and_assoc]
example : (check_98797d239613_12 false false false false, check_98797d239613_12 false false false true, check_98797d239613_12 true false false false) =
    (false, true, true) := by decide

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文
第十四条　在饮用水水源一级保护区内，除遵守本条例第十条规定外，禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事养殖畜禽、耕种；
（三）旅游、游泳、垂钓、水上训练、露营、野炊等其他可能污染饮用水水源的活动；
（四）堆放工业废渣、生活垃圾和其他废弃物；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「在饮用水水源一级保护区内，除遵守本条例第十条规定外，禁止下列行为：」
-/
def check_3fd96715f185_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3fd96715f185_14 (x1 x2 x3 x4 x5 : Bool) :
    check_3fd96715f185_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3fd96715f185_14, and_assoc]
example : (check_3fd96715f185_14 false false false false false, check_3fd96715f185_14 false false false false true, check_3fd96715f185_14 true false false false false) =
    (false, true, true) := by decide

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文
第二十三条　违反本条例规定有下列行为之一的，由农业农村行政主管部门按照下列规定处罚：
（一）在水源保护区内使用电力、炸药、毒品捕杀鱼类的，没收渔获物和违法所得，处以五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
（二）在水源保护区内丢弃、掩埋动物尸体的，责令无害化处理，所需处理费用由违法行为人承担，可以处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_3fd96715f185_23 := inBand 100000 300000
theorem rule_3fd96715f185_23 (fen : Nat) :
    check_3fd96715f185_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_3fd96715f185_23 99999, check_3fd96715f185_23 100000, check_3fd96715f185_23 300000, check_3fd96715f185_23 300001) =
    (false, true, true, false) := by decide

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文
第二十七条　违反本条例规定，破坏、擅自移动饮用水水源保护区地理界标、警示标志和防护隔离设施的，由水行政主管部门责令停止违法行为，限期恢复原状；情节严重的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_3fd96715f185_27 := inBand 200000 1000000
theorem rule_3fd96715f185_27 (fen : Nat) :
    check_3fd96715f185_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3fd96715f185_27 199999, check_3fd96715f185_27 200000, check_3fd96715f185_27 1000000, check_3fd96715f185_27 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
