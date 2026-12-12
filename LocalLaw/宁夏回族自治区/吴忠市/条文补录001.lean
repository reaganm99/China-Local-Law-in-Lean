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

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第二十一条　建设停车场或者设置、施划停车泊位，不得有下列行为：
（一）占用盲道以及无障碍坡道；
（二）占用、堵塞、封闭疏散通道、安全出口；
（三）占用、堵塞、封闭消防通道，妨碍消防车通行；
（四）妨碍非机动车道、人行道通行；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「建设停车场或者设置、施划停车泊位，不得有下列行为：」
-/
def check_566527715ce2_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_566527715ce2_21 (x1 x2 x3 x4 x5 : Bool) :
    check_566527715ce2_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_566527715ce2_21, and_assoc]
example : (check_566527715ce2_21 false false false false false, check_566527715ce2_21 false false false false true, check_566527715ce2_21 true false false false false) =
    (false, true, true) := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第二十二条　公共停车场、向社会提供停车服务的专用停车场的经营者，应当在办理完相关手续之日起十五日内到所在地城市管理主管部门备案。具体备案办法由城市管理主管部门依法制定。
日数余量 · 「十五日内」
-/
def check_566527715ce2_22 := remaining .day 15
theorem rule_566527715ce2_22 (used : Nat) :
    (∃ r : Int, check_566527715ce2_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_566527715ce2_22 .day 14, check_566527715ce2_22 .day 15, check_566527715ce2_22 .day 16, check_566527715ce2_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第四十一条　违反本条例第二十二条规定，开办公共停车场和向社会提供经营服务的专用停车场未在规定的期限内备案的，由市、县（市、区）人民政府城市管理主管部门责令改正，拒不改正的，可以对停车场经营者或者相关责任人处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_566527715ce2_41 := inBand 100000 500000
theorem rule_566527715ce2_41 (fen : Nat) :
    check_566527715ce2_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_566527715ce2_41 99999, check_566527715ce2_41 100000, check_566527715ce2_41 500000, check_566527715ce2_41 500001) =
    (false, true, true, false) := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第四十七条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_566527715ce2_47 := reached 20231101
theorem rule_566527715ce2_47 (d : Nat) (h : check_566527715ce2_47 d) (later : Nat) (le : d ≤ later) :
    check_566527715ce2_47 later := reached_later h le
example : ¬ check_566527715ce2_47 20231031 ∧ check_566527715ce2_47 20231101 := by
  unfold check_566527715ce2_47 reached
  decide

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文
第二十六条　公民应当遵守城乡容貌秩序，爱护环境卫生，不得有下列行为：
（一）在公共场所随地吐痰、擤鼻涕、大小便，随意吐口香糖、瓜子壳，乱扔烟头、纸屑、果皮（核）、饮料瓶、塑料袋、一次性餐具、废旧电池等废弃物；
（二）从建筑物、构筑物或者机动车内向外抛物、泼水、吐痰等；
（三）在公共绿地攀花折枝、毁坏草坪或者侵占公共绿地、损坏绿化设施；
（四）在禁止区域内露天烧烤；
（五）在禁止吸烟的场所内吸烟；
（六）其他损害城乡容貌或者环境卫生的行为。
禁止行为 · 「公民应当遵守城乡容貌秩序，爱护环境卫生，不得有下列行为：」
-/
def check_0ed34c737008_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0ed34c737008_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0ed34c737008_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0ed34c737008_26, and_assoc]
example : (check_0ed34c737008_26 false false false false false false, check_0ed34c737008_26 false false false false false true, check_0ed34c737008_26 true false false false false false) =
    (false, true, true) := by decide

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文
第五十一条　违反本条例第二十二条第二款规定，擅自张贴、喷涂、刻画信息的，责令改正，限期清理，予以警告；拒不改正的，处以一百元以上一千元以下罚款；情节严重的，处以五百元以上二千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_0ed34c737008_51 := inBand 10000 100000
theorem rule_0ed34c737008_51 (fen : Nat) :
    check_0ed34c737008_51 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_0ed34c737008_51 9999, check_0ed34c737008_51 10000, check_0ed34c737008_51 100000, check_0ed34c737008_51 100001) =
    (false, true, true, false) := by decide

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文
第五十四条　违反本条例第三十七条第三款规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_0ed34c737008_54 := inBand 10000000 100000000
theorem rule_0ed34c737008_54 (fen : Nat) :
    check_0ed34c737008_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_0ed34c737008_54 9999999, check_0ed34c737008_54 10000000, check_0ed34c737008_54 100000000, check_0ed34c737008_54 100000001) =
    (false, true, true, false) := by decide

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文
第四十三条　违反本条例第十四条第七项规定，驾驶出租车拒载、甩客或者故意绕行欺骗乘客的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_04fb399c6b68_43 := inBand 20000 200000
theorem rule_04fb399c6b68_43 (fen : Nat) :
    check_04fb399c6b68_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_04fb399c6b68_43 19999, check_04fb399c6b68_43 20000, check_04fb399c6b68_43 200000, check_04fb399c6b68_43 200001) =
    (false, true, true, false) := by decide

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文
第四十九条　本条例自2019年11月1日起施行。
施行日 · 「本条例自2019年11月1日起施行。」
-/
def check_04fb399c6b68_49 := reached 20191101
theorem rule_04fb399c6b68_49 (d : Nat) (h : check_04fb399c6b68_49 d) (later : Nat) (le : d ≤ later) :
    check_04fb399c6b68_49 later := reached_later h le
example : ¬ check_04fb399c6b68_49 20191031 ∧ check_04fb399c6b68_49 20191101 := by
  unfold check_04fb399c6b68_49 reached
  decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文
第二十六条　依法批准的村庄规划未经法定程序不得修改。
有下列情形之一的，乡镇人民政府可以依法修改村庄规划：
（一）上位规划发生变化，影响村庄规划实施的；
（二）因重大建设项目实施确需修改的；
（三）村民委员会提出修改建议确有必要修改的；
（四）经乡镇人民政府评估确需修改的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，乡镇人民政府可以依法修改村庄规划：」
-/
def check_d03d68c0bed9_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d03d68c0bed9_26 (x1 x2 x3 x4 x5 : Bool) :
    check_d03d68c0bed9_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d03d68c0bed9_26, and_assoc]
example : (check_d03d68c0bed9_26 false false false false false, check_d03d68c0bed9_26 false false false false true, check_d03d68c0bed9_26 true false false false false) =
    (false, true, true) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文
第三十八条　村域内进行公共设施、公益事业和企业建设的，经村民会议或者村民代表会议讨论同意，由建设单位或者个人向乡镇人民政府提出书面申请。
乡镇人民政府自受理申请之日起七日内将申请材料报送县级人民政府自然资源部门办理乡村建设规划许可证。申请符合村庄规划的，县级人民政府自然资源部门自收到申请材料之日起十日内核发乡村建设规划许可证；不符合村庄规划的，不予核发，书面告知申请人并说明理由。
县级人民政府自然资源部门依法对取得乡村建设规划许可证的公共设施、公益事业和企业建设项目进行定位放线、验线并出具验线确认手续。
县级人民政府自然资源部门自收到申请之日起五日内验线。
新庄点建设的规划许可以及验线按照前款规定办理。
日数余量 · 「自受理申请之日起七日内」
-/
def check_d03d68c0bed9_38 := remaining .day 7
theorem rule_d03d68c0bed9_38 (used : Nat) :
    (∃ r : Int, check_d03d68c0bed9_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d03d68c0bed9_38 .day 6, check_d03d68c0bed9_38 .day 7, check_d03d68c0bed9_38 .day 8, check_d03d68c0bed9_38 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文
第三十九条　依法取得规划许可的建设项目，建设单位或者个人按照建筑工程限额规定，向县级人民政府住房和城乡建设部门申请办理建筑工程施工许可证。申请符合条件的，县级人民政府住房和城乡建设部门自收到申请材料之日起七日内核发建筑工程施工许可证；不符合申请条件的，不予核发，书面告知申请人并说明理由。
建设单位或者个人自工程竣工验收合格之日起十五日内，向县级人民政府住房和城乡建设部门申请办理竣工验收备案。
县级人民政府住房和城乡建设部门对其核发建筑工程施工许可证的建设项目质量和安全进行监督管理。
日数余量 · 「自收到申请材料之日起七日内」
-/
def check_d03d68c0bed9_39 := remaining .day 7
theorem rule_d03d68c0bed9_39 (used : Nat) :
    (∃ r : Int, check_d03d68c0bed9_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d03d68c0bed9_39 .day 6, check_d03d68c0bed9_39 .day 7, check_d03d68c0bed9_39 .day 8, check_d03d68c0bed9_39 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文
第六十一条　违反本条例第四十九条第二款规定，建设单位或者个人未取得验线确认手续擅自施工的，由县级人民政府自然资源部门责令停止建设，限期改正；逾期不改正的，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_d03d68c0bed9_61 := inBand 200000 500000
theorem rule_d03d68c0bed9_61 (fen : Nat) :
    check_d03d68c0bed9_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_d03d68c0bed9_61 199999, check_d03d68c0bed9_61 200000, check_d03d68c0bed9_61 500000, check_d03d68c0bed9_61 500001) =
    (false, true, true, false) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文
第六十四条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_d03d68c0bed9_64 := reached 20210101
theorem rule_d03d68c0bed9_64 (d : Nat) (h : check_d03d68c0bed9_64 d) (later : Nat) (le : d ≤ later) :
    check_d03d68c0bed9_64 later := reached_later h le
example : ¬ check_d03d68c0bed9_64 20201231 ∧ check_d03d68c0bed9_64 20210101 := by
  unfold check_d03d68c0bed9_64 reached
  decide

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文
第十六条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_bc29fc91a236_16 := reached 20250901
theorem rule_bc29fc91a236_16 (d : Nat) (h : check_bc29fc91a236_16 d) (later : Nat) (le : d ≤ later) :
    check_bc29fc91a236_16 later := reached_later h le
example : ¬ check_bc29fc91a236_16 20250831 ∧ check_bc29fc91a236_16 20250901 := by
  unfold check_bc29fc91a236_16 reached
  decide

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文
第二十四条　违反本条例第十七条规定，海绵城市设施运行维护责任人未履行维护职责，造成海绵城市设施损坏或者无法发挥正常功能的，由市、县级人民政府住房和城乡建设部门或者交通运输、水务、城市管理、综合执法等部门依据职责责令限期改正；逾期拒不改正或者造成严重后果的，对单位处以五千元以上五万元以下罚款，对个人处以二千元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_437c84a13893_24 := inBand 500000 5000000
theorem rule_437c84a13893_24 (fen : Nat) :
    check_437c84a13893_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_437c84a13893_24 499999, check_437c84a13893_24 500000, check_437c84a13893_24 5000000, check_437c84a13893_24 5000001) =
    (false, true, true, false) := by decide

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文
第二十五条　违反本条例第十八条第一款规定，擅自占用、改动、拆除或者损坏海绵城市设施的，由市、县级人民政府住房和城乡建设部门或者交通运输、水务、城市管理、综合执法等部门依据职责责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不改正的，对单位处以五千元以上五万元以下罚款，对个人处以二百元以上二千元以下罚款；造成严重后果的，对单位处以五万元以上十万元以下罚款，对个人处以二千元以上五千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_437c84a13893_25 := inBand 500000 5000000
theorem rule_437c84a13893_25 (fen : Nat) :
    check_437c84a13893_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_437c84a13893_25 499999, check_437c84a13893_25 500000, check_437c84a13893_25 5000000, check_437c84a13893_25 5000001) =
    (false, true, true, false) := by decide

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文
第二十五条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_53c37b4b4f46_25 := reached 20251101
theorem rule_53c37b4b4f46_25 (d : Nat) (h : check_53c37b4b4f46_25 d) (later : Nat) (le : d ≤ later) :
    check_53c37b4b4f46_25 later := reached_later h le
example : ¬ check_53c37b4b4f46_25 20251031 ∧ check_53c37b4b4f46_25 20251101 := by
  unfold check_53c37b4b4f46_25 reached
  decide

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文
第三十八条　违反本条例，有下列行为之一的，由县级人民政府文化行政主管部门责令整改，给予警告，并处二百元以上二千元以下罚款；造成红色文化遗址严重损坏的，处二千元以上二万元以下罚款：
（一）擅自改变红色文化遗址用途的；
（二）在红色文化遗址及其保护范围内排放污染物，倾倒、焚烧垃圾或者其它废弃物的；
（三）在红色文化遗址及其保护范围内采石、采矿、爆破、毁林、开荒、挖掘、取土、射击、狩猎、圈养的。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7dbe70dc532a_38 := inBand 20000 200000
theorem rule_7dbe70dc532a_38 (fen : Nat) :
    check_7dbe70dc532a_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7dbe70dc532a_38 19999, check_7dbe70dc532a_38 20000, check_7dbe70dc532a_38 200000, check_7dbe70dc532a_38 200001) =
    (false, true, true, false) := by decide

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文
第三十九条　违反本条例，有下列情形之一的，由县级人民政府文化行政主管部门责令改正，给予警告，并处二千元以上二万元以下罚款；造成严重后果的，处二万元以上二十万元以下罚款：
（一）实施建设项目，对红色文化遗址造成破坏的；
（二）擅自迁移或者拆除红色文化遗址的；
（三）擅自修缮红色文化遗址明显改变原状的；
（四）在红色文化遗址保护范围和建设控制地带内为烈士以外的其他人修建纪念设施或者坟墓的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7dbe70dc532a_39 := inBand 200000 2000000
theorem rule_7dbe70dc532a_39 (fen : Nat) :
    check_7dbe70dc532a_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7dbe70dc532a_39 199999, check_7dbe70dc532a_39 200000, check_7dbe70dc532a_39 2000000, check_7dbe70dc532a_39 2000001) =
    (false, true, true, false) := by decide

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文
第四十二条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_7dbe70dc532a_42 := reached 20180101
theorem rule_7dbe70dc532a_42 (d : Nat) (h : check_7dbe70dc532a_42 d) (later : Nat) (le : d ≤ later) :
    check_7dbe70dc532a_42 later := reached_later h le
example : ¬ check_7dbe70dc532a_42 20171231 ∧ check_7dbe70dc532a_42 20180101 := by
  unfold check_7dbe70dc532a_42 reached
  decide

end LocalLaw.Supplement
