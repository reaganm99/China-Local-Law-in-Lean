import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文
第七十条　市人民代表大会及其常务委员会制定的地方性法规要求市人民政府及其有关部门对专门事项作出配套的具体规定的，市人民政府及其有关部门应当自该法规施行之日起一年内作出规定，地方性法规对配套的具体规定制定期限另有规定的，从其规定。市人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向常务委员会书面说明情况。
市人民政府及其有关部门应当自配套的具体规定发布之日起三十日内报常务委员会备案。
市人民政府及其有关部门不得将被授予的权力转授给其他机关、组织，制定的规定不得与市地方性法规相抵触。
期限余量 · 「自配套的具体规定发布之日起三十日内」
-/
def left_ff808181927f0e7b0196a3543bac279e := remaining .day 30
theorem rule_ff808181927f0e7b0196a3543bac279e (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196a3543bac279e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0196a3543bac279e .day 29, left_ff808181927f0e7b0196a3543bac279e .day 30, left_ff808181927f0e7b0196a3543bac279e .day 31, left_ff808181927f0e7b0196a3543bac279e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文
第二十六条　违反本条例第二十二条规定的，由住建部门责令限期改正，赔偿损失，并处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff80818199e72aa4019a0060b330485b := inBand 500000 1000000
theorem rule_ff80818199e72aa4019a0060b330485b (fen : Nat) :
    fine_ff80818199e72aa4019a0060b330485b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff80818199e72aa4019a0060b330485b 499999, fine_ff80818199e72aa4019a0060b330485b 500000, fine_ff80818199e72aa4019a0060b330485b 1000000, fine_ff80818199e72aa4019a0060b330485b 1000001) =
    (false, true, true, false) := by decide

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文
第三十三条　违反本条例第二十四条规定，不准许进入公园的车辆擅自进入，或者准许进入公园的车辆未按照公园管理单位的规定行驶、停放的，公园管理单位应当立即制止；拒不改正的，由城市管理综合执法部门处以50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def fine_ff8080816e885374016e91e2060570d5 := inBand 5000 20000
theorem rule_ff8080816e885374016e91e2060570d5 (fen : Nat) :
    fine_ff8080816e885374016e91e2060570d5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816e885374016e91e2060570d5 4999, fine_ff8080816e885374016e91e2060570d5 5000, fine_ff8080816e885374016e91e2060570d5 20000, fine_ff8080816e885374016e91e2060570d5 20001) =
    (false, true, true, false) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文
第四十二条　违反本条例环境卫生管理规定，有下列行为之一的，由县（市、区）城市管理行政主管部门按照以下规定处理：
（一）违反本条例第三十条规定，工程完工后，施工单位未及时清理的，责令限期清理；逾期未清理的，处以五百元以上二千元以下罚款；
（二）违反本条例第三十一条规定，燃放烟花爆竹产生的废弃物，活动组织者未即时清除的，责令立即改正；拒不改正的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80818199e72d6e019a0063c2e450c1 := inBand 20000 100000
theorem rule_ff80818199e72d6e019a0063c2e450c1 (fen : Nat) :
    fine_ff80818199e72d6e019a0063c2e450c1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818199e72d6e019a0063c2e450c1 19999, fine_ff80818199e72d6e019a0063c2e450c1 20000, fine_ff80818199e72d6e019a0063c2e450c1 100000, fine_ff80818199e72d6e019a0063c2e450c1 100001) =
    (false, true, true, false) := by decide

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文
第十一条　在城市禁止区域内焚烧祭祀用品的，由城市管理综合执法部门责令改正，可以处五百元以上二千元以下罚款。
在城市禁止区域内抛撒祭祀用品的，由城市管理综合执法部门责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819ff54a6401a143a0c8531379 := inBand 10000 100000
theorem rule_ff8081819ff54a6401a143a0c8531379 (fen : Nat) :
    fine_ff8081819ff54a6401a143a0c8531379 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a143a0c8531379 9999, fine_ff8081819ff54a6401a143a0c8531379 10000, fine_ff8081819ff54a6401a143a0c8531379 100000, fine_ff8081819ff54a6401a143a0c8531379 100001) =
    (false, true, true, false) := by decide

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文
第二十六条　违反本条例规定，单位存放煤矸石未采取防燃措施的，由县级以上人民政府生态环境等主管部门按照职责分工责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a143a189386ab8 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a143a189386ab8 (fen : Nat) :
    fine_ff8081819ff54ab801a143a189386ab8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a143a189386ab8 999999, fine_ff8081819ff54ab801a143a189386ab8 1000000, fine_ff8081819ff54ab801a143a189386ab8 10000000, fine_ff8081819ff54ab801a143a189386ab8 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
