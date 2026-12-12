import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文
第二十四条　违反本条例第十一条第二款规定的，由吉木萨尔县人民政府文物行政部门责令改正，停止违法行为，拒不改正的，对个人处一千元以上一万元以下罚款；对单位处五千元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181927f0e7b0196d2450c95770a := inBand 100000 1000000
theorem rule_ff808181927f0e7b0196d2450c95770a (fen : Nat) :
    fine_ff808181927f0e7b0196d2450c95770a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b0196d2450c95770a 99999, fine_ff808181927f0e7b0196d2450c95770a 100000, fine_ff808181927f0e7b0196d2450c95770a 1000000, fine_ff808181927f0e7b0196d2450c95770a 1000001) =
    (false, true, true, false) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第三十二条　建设单位在取得建设工程规划许可后3日内，应当在项目建设现场醒目位置设立工程公示牌，在建设工程竣工规划核实前应当保持公示牌完整。公示牌应载有以下内容：
（一）建设工程规划许可证载明内容；
（二）建设项目名称、建设规模及主要指标；
（三）建设单位及其负责人；
（四）建设工程总平面图和立面效果图；
（五）投诉举报受理单位和受理途径；
（六）城乡规划主管部门要求的其他内容。
自治州、县（市）人民政府城乡规划主管部门应当对公示情况进行监督检查。
期限余量 · 「3日内」
-/
def left_4028abcc6127779301612826db9c697e := remaining .day 3
theorem rule_4028abcc6127779301612826db9c697e (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612826db9c697e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612826db9c697e .day 2, left_4028abcc6127779301612826db9c697e .day 3, left_4028abcc6127779301612826db9c697e .day 4, left_4028abcc6127779301612826db9c697e .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
