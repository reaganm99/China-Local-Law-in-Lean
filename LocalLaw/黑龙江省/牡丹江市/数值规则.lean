import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文
第十三条　业主委员会执行业主大会的决定事项，依法履行有关职责。业主委员会会议应当有半数以上的业主委员会成员出席，业主委员会成员不得委托他人参加会议。
业主委员会作出的决定，应当经半数以上的业主委员会成员签字同意。业主委员会应当自作出决定之日起三日内，将会议情况以及决定事项在物业管理区域内显著位置公示，公示期不少于七日。
期限余量 · 「自作出决定之日起三日内」
-/
def left_ff80818180e0a5d00180f3fbb34d29a3 := remaining .day 3
theorem rule_ff80818180e0a5d00180f3fbb34d29a3 (used : Nat) :
    (∃ r : Int, left_ff80818180e0a5d00180f3fbb34d29a3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818180e0a5d00180f3fbb34d29a3 .day 2, left_ff80818180e0a5d00180f3fbb34d29a3 .day 3, left_ff80818180e0a5d00180f3fbb34d29a3 .day 4, left_ff80818180e0a5d00180f3fbb34d29a3 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文
第三十六条　违反本条例规定，擅自占用城市绿地、临时占用城市绿地超过批准期限或者期满后未恢复原状的，由城市绿化行政主管部门责令限期退还、恢复原状，并处所占绿地每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a1438f633868e2 := inBand 50000 100000
theorem rule_ff8081819ff54ab801a1438f633868e2 (fen : Nat) :
    fine_ff8081819ff54ab801a1438f633868e2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a1438f633868e2 49999, fine_ff8081819ff54ab801a1438f633868e2 50000, fine_ff8081819ff54ab801a1438f633868e2 100000, fine_ff8081819ff54ab801a1438f633868e2 100001) =
    (false, true, true, false) := by decide

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文
第三十五条　违反本条例规定，擅自修缮不可移动红色文化遗存明显改变原状的，由市、县（市）人民政府文化行政主管部门予以警告，责令限期改正；拒不改正或者造成严重后果的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80808176f4df37017705110c751d0f := inBand 500000 2000000
theorem rule_ff80808176f4df37017705110c751d0f (fen : Nat) :
    fine_ff80808176f4df37017705110c751d0f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80808176f4df37017705110c751d0f 499999, fine_ff80808176f4df37017705110c751d0f 500000, fine_ff80808176f4df37017705110c751d0f 2000000, fine_ff80808176f4df37017705110c751d0f 2000001) =
    (false, true, true, false) := by decide

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文
第二十四条　餐厨废弃物处置企业违反本条例规定，未保持餐厨废弃物处置设施、设备正常运行，或者未按国家有关规定和标准处置餐厨废弃物的，由市人民政府环境卫生主管部门责令改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a1438e0e3b68cf := inBand 5000000 10000000
theorem rule_ff8081819ff54ab801a1438e0e3b68cf (fen : Nat) :
    fine_ff8081819ff54ab801a1438e0e3b68cf fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a1438e0e3b68cf 4999999, fine_ff8081819ff54ab801a1438e0e3b68cf 5000000, fine_ff8081819ff54ab801a1438e0e3b68cf 10000000, fine_ff8081819ff54ab801a1438e0e3b68cf 10000001) =
    (false, true, true, false) := by decide

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文
第二十四条　违反本条例第十六条规定，有关单位和个人的自用船舶未在指定水域航行的，由镜泊湖风景名胜区管理机构责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a1439160416916 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a1439160416916 (fen : Nat) :
    fine_ff8081819ff54ab801a1439160416916 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a1439160416916 99999, fine_ff8081819ff54ab801a1439160416916 100000, fine_ff8081819ff54ab801a1439160416916 500000, fine_ff8081819ff54ab801a1439160416916 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
