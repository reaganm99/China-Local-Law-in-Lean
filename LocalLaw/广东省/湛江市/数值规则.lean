import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文
第二十三条　实行开办企业“一网通办、一窗通取”模式，申请人可以通过“一网通”平台一次性申请办理开办企业涉及业务，在本市任意政务服务大厅“一窗通办”窗口领取营业执照、印章、发票等资料。材料齐全、符合法定形式的，有关部门应当当场办结；不能当场办结的，应当在一个工作日内办结。
期限余量 · 「一个工作日内」
-/
def left_ff808181809e382201809e7bf77f010f := remaining .workday 1
theorem rule_ff808181809e382201809e7bf77f010f (used : Nat) :
    (∃ r : Int, left_ff808181809e382201809e7bf77f010f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181809e382201809e7bf77f010f .workday 0, left_ff808181809e382201809e7bf77f010f .workday 1, left_ff808181809e382201809e7bf77f010f .workday 2, left_ff808181809e382201809e7bf77f010f .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文
第三十五条　违反本条例第二十八条第三款规定，携带犬只进入设有禁止性标志公园的，由公园管理机构责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5bb688822730168f07af75913b7 := inBand 5000 20000
theorem rule_2c90e5bb688822730168f07af75913b7 (fen : Nat) :
    fine_2c90e5bb688822730168f07af75913b7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5bb688822730168f07af75913b7 4999, fine_2c90e5bb688822730168f07af75913b7 5000, fine_2c90e5bb688822730168f07af75913b7 20000, fine_2c90e5bb688822730168f07af75913b7 20001) =
    (false, true, true, false) := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文
第三十条　违反本条例第十一条第二款规定，擅自设置、移动、涂改或者损毁历史建筑保护标志的，由自然资源主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817cbadfae017cc1aab75e22fb := inBand 1000000 5000000
theorem rule_ff8081817cbadfae017cc1aab75e22fb (fen : Nat) :
    fine_ff8081817cbadfae017cc1aab75e22fb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817cbadfae017cc1aab75e22fb 999999, fine_ff8081817cbadfae017cc1aab75e22fb 1000000, fine_ff8081817cbadfae017cc1aab75e22fb 5000000, fine_ff8081817cbadfae017cc1aab75e22fb 5000001) =
    (false, true, true, false) := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文
第五十一条　违反本条例第二十三条、第三十五条、第三十六条、第三十七条的规定，未按照垃圾分类规定投放生活垃圾，或者未按照规定投放体积较大的废弃物品的，责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081817e8f9846017e94847bcd2b62 := inBand 10000 50000
theorem rule_ff8081817e8f9846017e94847bcd2b62 (fen : Nat) :
    fine_ff8081817e8f9846017e94847bcd2b62 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817e8f9846017e94847bcd2b62 9999, fine_ff8081817e8f9846017e94847bcd2b62 10000, fine_ff8081817e8f9846017e94847bcd2b62 50000, fine_ff8081817e8f9846017e94847bcd2b62 50001) =
    (false, true, true, false) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文
第四十条　违反本条例第二十条规定的，由水务部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_2c90e5bb6a291f86016bdb87a38f30b0 := inBand 2000000 10000000
theorem rule_2c90e5bb6a291f86016bdb87a38f30b0 (fen : Nat) :
    fine_2c90e5bb6a291f86016bdb87a38f30b0 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5bb6a291f86016bdb87a38f30b0 1999999, fine_2c90e5bb6a291f86016bdb87a38f30b0 2000000, fine_2c90e5bb6a291f86016bdb87a38f30b0 10000000, fine_2c90e5bb6a291f86016bdb87a38f30b0 10000001) =
    (false, true, true, false) := by decide

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文
第三十五条　生活垃圾分类投放管理责任人违反本条例第十五条规定的，由市、县（市、区）城市管理和综合执法部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081818c24e05b018ce6f184e15c80 := inBand 100000 1000000
theorem rule_ff8081818c24e05b018ce6f184e15c80 (fen : Nat) :
    fine_ff8081818c24e05b018ce6f184e15c80 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818c24e05b018ce6f184e15c80 99999, fine_ff8081818c24e05b018ce6f184e15c80 100000, fine_ff8081818c24e05b018ce6f184e15c80 1000000, fine_ff8081818c24e05b018ce6f184e15c80 1000001) =
    (false, true, true, false) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第十三条　本条例施行前购买的电动自行车，所有人应当在本条例施行之日起六个月内申请登记。
本条例施行后新购买的电动自行车，所有人应当自购车之日起三十日内申请登记。
期限余量 · 「自购车之日起三十日内」
-/
def left_ff808081736bb19d0173eafde7d7392e := remaining .day 30
theorem rule_ff808081736bb19d0173eafde7d7392e (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173eafde7d7392e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736bb19d0173eafde7d7392e .day 29, left_ff808081736bb19d0173eafde7d7392e .day 30, left_ff808081736bb19d0173eafde7d7392e .day 31, left_ff808081736bb19d0173eafde7d7392e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文
第十七条　违反本条例第十一条第二款规定，在红树林湿地内挖塘的，由县级以上人民政府自然资源等有关部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，按照破坏湿地面积，处每平方米一千元以上一万元以下罚款；对红树林造成毁坏的，责令限期补种成活毁坏株数一倍以上三倍以下的红树林，无法确定毁坏株数的，按照相同区域同类树种生长密度计算株数。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818d1708e0018d5e6ad55e0f35 := inBand 100000 1000000
theorem rule_ff8081818d1708e0018d5e6ad55e0f35 (fen : Nat) :
    fine_ff8081818d1708e0018d5e6ad55e0f35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818d1708e0018d5e6ad55e0f35 99999, fine_ff8081818d1708e0018d5e6ad55e0f35 100000, fine_ff8081818d1708e0018d5e6ad55e0f35 1000000, fine_ff8081818d1708e0018d5e6ad55e0f35 1000001) =
    (false, true, true, false) := by decide

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文
第三十三条　违反本条例第二十三条规定，养殖专业户、畜禽散养户未采取有效措施，导致畜禽粪便、污水渗漏、溢流、散落的，由鹤地水库管理机构责令限期改正，并处一千元以上五千元以下罚款；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80808177e75f880178fdb362cd5270 := inBand 100000 500000
theorem rule_ff80808177e75f880178fdb362cd5270 (fen : Nat) :
    fine_ff80808177e75f880178fdb362cd5270 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80808177e75f880178fdb362cd5270 99999, fine_ff80808177e75f880178fdb362cd5270 100000, fine_ff80808177e75f880178fdb362cd5270 500000, fine_ff80808177e75f880178fdb362cd5270 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
