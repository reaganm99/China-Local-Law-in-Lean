import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文
第四十条　市人民代表大会及其常务委员会通过的地方性法规，自通过之日起30日内，由常务委员会报请省人民代表大会常务委员会批准。报请批准时应当提交报请批准的书面报告、地方性法规文本以及草案的说明、审议意见报告、审议结果报告。
期限余量 · 「自通过之日起30日内」
-/
def left_ff808181927f12760196577967d36895 := remaining .day 30
theorem rule_ff808181927f12760196577967d36895 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196577967d36895 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760196577967d36895 .day 29, left_ff808181927f12760196577967d36895 .day 30, left_ff808181927f12760196577967d36895 .day 31, left_ff808181927f12760196577967d36895 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第二十五条　违反本条例第十二条第二款规定的，由负责和顺古镇保护和管理的机构责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，有关部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对个人并处1万元以上5万元以下的罚款，对单位并处5万元以上10万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_ff808181799df4000179ad2f0f801497 := inBand 1000000 5000000
theorem rule_ff808181799df4000179ad2f0f801497 (fen : Nat) :
    fine_ff808181799df4000179ad2f0f801497 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181799df4000179ad2f0f801497 999999, fine_ff808181799df4000179ad2f0f801497 1000000, fine_ff808181799df4000179ad2f0f801497 5000000, fine_ff808181799df4000179ad2f0f801497 5000001) =
    (false, true, true, false) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第二十九条　违反本条例第十七条规定的，责令限期改正，处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_2c90e5b96c128b4c016cf518367a1f8e := inBand 50000 500000
theorem rule_2c90e5b96c128b4c016cf518367a1f8e (fen : Nat) :
    fine_2c90e5b96c128b4c016cf518367a1f8e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5b96c128b4c016cf518367a1f8e 49999, fine_2c90e5b96c128b4c016cf518367a1f8e 50000, fine_2c90e5b96c128b4c016cf518367a1f8e 500000, fine_2c90e5b96c128b4c016cf518367a1f8e 500001) =
    (false, true, true, false) := by decide

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文
第二十八条　违反本条例第二十三条规定的，责令停止违法行为，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_4028abcc61277793016128309f7a7429 := inBand 1000000 5000000
theorem rule_4028abcc61277793016128309f7a7429 (fen : Nat) :
    fine_4028abcc61277793016128309f7a7429 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128309f7a7429 999999, fine_4028abcc61277793016128309f7a7429 1000000, fine_4028abcc61277793016128309f7a7429 5000000, fine_4028abcc61277793016128309f7a7429 5000001) =
    (false, true, true, false) := by decide

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文
第十七条　违反本条例第十三条规定的，由龙陵县文物行政主管部门会同公安机关追缴文物；情节严重的，处5000元以上5万元以下的罚款。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_2c90e5b965c6ae13016684ab6c2b05b3 := inBand 500000 5000000
theorem rule_2c90e5b965c6ae13016684ab6c2b05b3 (fen : Nat) :
    fine_2c90e5b965c6ae13016684ab6c2b05b3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5b965c6ae13016684ab6c2b05b3 499999, fine_2c90e5b965c6ae13016684ab6c2b05b3 500000, fine_2c90e5b965c6ae13016684ab6c2b05b3 5000000, fine_2c90e5b965c6ae13016684ab6c2b05b3 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
