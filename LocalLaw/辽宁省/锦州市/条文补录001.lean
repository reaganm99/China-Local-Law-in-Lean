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

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文
第十五条　有下列情形之一的项目，可以优先列入年度立法计划：
（一）涉及推动本市高质量发展或者重点领域、新兴领域等亟需法规规范的；
（二）涉及重大民生事项或者社会关注度较高，亟需法规规范的；
（三）相应的法律、行政法规、省地方性法规已作修改，或者本市现行地方性法规已经不适应高质量发展需要，亟待修改的；
（四）其他需要优先列入的情形。
任一情形 · 「有下列情形之一的项目，可以优先列入年度立法计划：」
-/
def check_66e50e816a9c_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_66e50e816a9c_15 (x1 x2 x3 x4 : Bool) :
    check_66e50e816a9c_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_66e50e816a9c_15, and_assoc]
example : (check_66e50e816a9c_15 false false false false, check_66e50e816a9c_15 false false false true, check_66e50e816a9c_15 true false false false) =
    (false, true, true) := by decide

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文
第二十条　违反本条例第十一条规定，森林防火区内的有关单位或者个人拒绝接受森林防火检查或者接到森林火灾隐患整改通知书逾期不消除火灾隐患的，由市、县（市、区）人民政府林业主管部门责令改正，给予警告，对个人并处五百元以上二千元以下罚款，对单位并处五千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_05dff3cf953a_20 := inBand 50000 200000
theorem rule_05dff3cf953a_20 (fen : Nat) :
    check_05dff3cf953a_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_05dff3cf953a_20 49999, check_05dff3cf953a_20 50000, check_05dff3cf953a_20 200000, check_05dff3cf953a_20 200001) =
    (false, true, true, false) := by decide

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文
第二十一条　违反本条例第十二条规定，森林防火期内未经批准擅自在森林防火区内野外用火的，由市、县（市、区）人民政府林业主管部门责令停止违法行为，给予警告，对个人并处五百元以上三千元以下罚款，对单位并处三万元以上五万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_05dff3cf953a_21 := inBand 50000 300000
theorem rule_05dff3cf953a_21 (fen : Nat) :
    check_05dff3cf953a_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_05dff3cf953a_21 49999, check_05dff3cf953a_21 50000, check_05dff3cf953a_21 300000, check_05dff3cf953a_21 300001) =
    (false, true, true, false) := by decide

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文
第八条　禁止任何单位和个人从事下列行为：
（一）拼装电动自行车；
（二）改装电动自行车的动力装置或者拆除、改装限速装置；
（三）在电动自行车上加装挂架、伞、蓬等装置，改动电动自行车外形结构、尺寸；
（四）在电动自行车上加装高分贝喇叭、音响等产生噪音污染或者影响通行安全的设备；
（五）其他影响电动自行车通行安全的拼装、改装行为。
禁止行为 · 「禁止任何单位和个人从事下列行为：」
-/
def check_ffa451c7b02c_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ffa451c7b02c_8 (x1 x2 x3 x4 x5 : Bool) :
    check_ffa451c7b02c_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ffa451c7b02c_8, and_assoc]
example : (check_ffa451c7b02c_8 false false false false false, check_ffa451c7b02c_8 false false false false true, check_ffa451c7b02c_8 true false false false false) =
    (false, true, true) := by decide

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文
第十五条　违反本条例第八条规定，从事经营性改装电动自行车活动的，由市场监督管理部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ffa451c7b02c_15 := inBand 200000 2000000
theorem rule_ffa451c7b02c_15 (fen : Nat) :
    check_ffa451c7b02c_15 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ffa451c7b02c_15 199999, check_ffa451c7b02c_15 200000, check_ffa451c7b02c_15 2000000, check_ffa451c7b02c_15 2000001) =
    (false, true, true, false) := by decide

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文
第三十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_5de7790272c4_31 := reached 20240101
theorem rule_5de7790272c4_31 (d : Nat) (h : check_5de7790272c4_31 d) (later : Nat) (le : d ≤ later) :
    check_5de7790272c4_31 later := reached_later h le
example : ¬ check_5de7790272c4_31 20231231 ∧ check_5de7790272c4_31 20240101 := by
  unfold check_5de7790272c4_31 reached
  decide

end LocalLaw.Supplement
