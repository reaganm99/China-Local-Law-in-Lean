import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文
第二十三条　违反本补充规定第十四条第一款规定，由自治州、县（市）人民政府水行政主管部门责令停止违法行为，恢复原貌，清除在河道内堆积的砂石、废弃物或者采取其他补救措施，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808172b5f24f0173503d56c04cd7 := inBand 1000000 5000000
theorem rule_ff80808172b5f24f0173503d56c04cd7 (fen : Nat) :
    fine_ff80808172b5f24f0173503d56c04cd7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808172b5f24f0173503d56c04cd7 999999, fine_ff80808172b5f24f0173503d56c04cd7 1000000, fine_ff80808172b5f24f0173503d56c04cd7 5000000, fine_ff80808172b5f24f0173503d56c04cd7 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
