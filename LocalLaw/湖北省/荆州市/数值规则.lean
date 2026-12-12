import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文
第三十七条　违反本条例第二十三条第二款规定的，由相关部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0475832b7033d := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a0475832b7033d (fen : Nat) :
    fine_ff8081819ff541ea01a0475832b7033d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0475832b7033d 999999, fine_ff8081819ff541ea01a0475832b7033d 1000000, fine_ff8081819ff541ea01a0475832b7033d 5000000, fine_ff8081819ff541ea01a0475832b7033d 5000001) =
    (false, true, true, false) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文
第六十二条　市人民代表大会及其常务委员会制定的地方性法规，应当自公布之日起七日内，由常务委员会将有关备案材料报省人民代表大会常务委员会。
期限余量 · 「自公布之日起七日内」
-/
def left_ff8081819ff54ab801a0476132a775c2 := remaining .day 7
theorem rule_ff8081819ff54ab801a0476132a775c2 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0476132a775c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819ff54ab801a0476132a775c2 .day 6, left_ff8081819ff54ab801a0476132a775c2 .day 7, left_ff8081819ff54ab801a0476132a775c2 .day 8, left_ff8081819ff54ab801a0476132a775c2 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第十四条　在重点管理区内进行养犬登记的，养犬人应当自取得犬只狂犬病免疫证明之日起十日内，向公安机关申请养犬初始登记，登记有效期为一年。养犬人应当在登记有效期届满前三十日内申请办理年度登记。
期限余量 · 「自取得犬只狂犬病免疫证明之日起十日内」
-/
def left_ff8081819ff541ea01a0475974670378 := remaining .day 10
theorem rule_ff8081819ff541ea01a0475974670378 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0475974670378 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff541ea01a0475974670378 .day 9, left_ff8081819ff541ea01a0475974670378 .day 10, left_ff8081819ff541ea01a0475974670378 .day 11, left_ff8081819ff541ea01a0475974670378 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文
第三十一条　违反本条例第十七条第一项、第二项规定，运输车辆未采取密闭或者其他措施防止物料遗撒，或者未按照规定的路线和时间行驶的，由城市管理部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a047593cdc754c := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a047593cdc754c (fen : Nat) :
    fine_ff8081819ff54ab801a047593cdc754c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a047593cdc754c 199999, fine_ff8081819ff54ab801a047593cdc754c 200000, fine_ff8081819ff54ab801a047593cdc754c 2000000, fine_ff8081819ff54ab801a047593cdc754c 2000001) =
    (false, true, true, false) := by decide

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文
第五十条　违反本条例第二十八条第二款规定，排放不符合标准的水产养殖尾水的，由生态环境主管部门责令改正，处十万元以上一百万元以下罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a04758c2610350 := inBand 10000000 100000000
theorem rule_ff8081819ff541ea01a04758c2610350 (fen : Nat) :
    fine_ff8081819ff541ea01a04758c2610350 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a04758c2610350 9999999, fine_ff8081819ff541ea01a04758c2610350 10000000, fine_ff8081819ff541ea01a04758c2610350 100000000, fine_ff8081819ff541ea01a04758c2610350 100000001) =
    (false, true, true, false) := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文
第十三条　革命遗存实行名录保护。市文化和旅游部门应当编制革命遗存保护名录，报市人民政府批准。市人民政府应当自批准之日起三十日内将保护名录向社会公布。
保护名录应当明确革命遗存的名称、类型、详细地点、产权归属、文化内涵、保护范围、保护管理部门等事项。
已经公布为文物和烈士纪念设施的革命遗存直接列入保护名录。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff808081774c7a3d01774cd714be0048 := remaining .day 30
theorem rule_ff808081774c7a3d01774cd714be0048 (used : Nat) :
    (∃ r : Int, left_ff808081774c7a3d01774cd714be0048 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081774c7a3d01774cd714be0048 .day 29, left_ff808081774c7a3d01774cd714be0048 .day 30, left_ff808081774c7a3d01774cd714be0048 .day 31, left_ff808081774c7a3d01774cd714be0048 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文
第四十三条　违反本条例第十五条第一款的规定，由市长湖生态管理机构按照下列规定予以处罚：
（一）从事餐饮、住宿经营的，责令停止违法行为，没收违法所得，并处一千元以上五千元以下罚款。
（二）从事摆摊、设点经营的，责令停止违法行为；拒不改正的，没收违法所得，可以并处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a04759ad6b7557 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a04759ad6b7557 (fen : Nat) :
    fine_ff8081819ff54ab801a04759ad6b7557 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a04759ad6b7557 99999, fine_ff8081819ff54ab801a04759ad6b7557 100000, fine_ff8081819ff54ab801a04759ad6b7557 500000, fine_ff8081819ff54ab801a04759ad6b7557 500001) =
    (false, true, true, false) := by decide

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文
第二十条　违反本条例第十二条第一款规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由城市管理部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081819ff541ea01a047585b0b0346 := inBand 500000 5000000
theorem rule_ff8081819ff541ea01a047585b0b0346 (fen : Nat) :
    fine_ff8081819ff541ea01a047585b0b0346 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a047585b0b0346 499999, fine_ff8081819ff541ea01a047585b0b0346 500000, fine_ff8081819ff541ea01a047585b0b0346 5000000, fine_ff8081819ff541ea01a047585b0b0346 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
