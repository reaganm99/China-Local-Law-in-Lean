import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文
第十七条　出租人应当自签订房屋租赁合同之日起三十日内，到出租房所在地的住房城乡建设部门办理出租房租赁登记备案。
公安机关在办理流动人口居住登记时，应当告知出租人及时办理出租房租赁登记备案。
期限余量 · 「自签订房屋租赁合同之日起三十日内」
-/
def left_ff808181927f09310193c8dbd88c774c := remaining .day 30
theorem rule_ff808181927f09310193c8dbd88c774c (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193c8dbd88c774c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f09310193c8dbd88c774c .day 29, left_ff808181927f09310193c8dbd88c774c .day 30, left_ff808181927f09310193c8dbd88c774c .day 31, left_ff808181927f09310193c8dbd88c774c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文
第四十七条　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会在通过后十五日内报请自治区人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_ff808181971b8973019787572bb31d5b := remaining .day 15
theorem rule_ff808181971b8973019787572bb31d5b (used : Nat) :
    (∃ r : Int, left_ff808181971b8973019787572bb31d5b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181971b8973019787572bb31d5b .day 14, left_ff808181971b8973019787572bb31d5b .day 15, left_ff808181971b8973019787572bb31d5b .day 16, left_ff808181971b8973019787572bb31d5b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第五十三条　违反第三十四条规定的，责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817fd9859b01804a72a4a52b03 := inBand 500000 5000000
theorem rule_ff8081817fd9859b01804a72a4a52b03 (fen : Nat) :
    fine_ff8081817fd9859b01804a72a4a52b03 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817fd9859b01804a72a4a52b03 499999, fine_ff8081817fd9859b01804a72a4a52b03 500000, fine_ff8081817fd9859b01804a72a4a52b03 5000000, fine_ff8081817fd9859b01804a72a4a52b03 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
