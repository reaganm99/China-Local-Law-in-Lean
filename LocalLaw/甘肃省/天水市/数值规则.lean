import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文
第五十一条　市人民代表大会及其常务委员会制定的地方性法规，应当自通过之日起三十日内，由常务委员会报请省人民代表大会常务委员会批准。
报请批准地方性法规的书面报告、地方性法规文本及其说明、有关资料的准备和具体报送工作，由常务委员会法制工作机构负责。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff80818191d60d410191db29f9411235 := remaining .day 30
theorem rule_ff80818191d60d410191db29f9411235 (used : Nat) :
    (∃ r : Int, left_ff80818191d60d410191db29f9411235 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818191d60d410191db29f9411235 .day 29, left_ff80818191d60d410191db29f9411235 .day 30, left_ff80818191d60d410191db29f9411235 .day 31, left_ff80818191d60d410191db29f9411235 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第二十条　养犬登记证、免疫证明及智能犬牌毁损、遗失的，养犬人应当自毁损、遗失之日起十五日内申请补办。
期限余量 · 「自毁损、遗失之日起十五日内」
-/
def left_ff808181798d3c3b01799dda1b350cdf := remaining .day 15
theorem rule_ff808181798d3c3b01799dda1b350cdf (used : Nat) :
    (∃ r : Int, left_ff808181798d3c3b01799dda1b350cdf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181798d3c3b01799dda1b350cdf .day 14, left_ff808181798d3c3b01799dda1b350cdf .day 15, left_ff808181798d3c3b01799dda1b350cdf .day 16, left_ff808181798d3c3b01799dda1b350cdf .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文
第十八条　违反本条例第十一条第二款规定，擅自处理死亡古树名木的，每株处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_2c90e5bb6a291f86016afc561ad5146a := inBand 20000 200000
theorem rule_2c90e5bb6a291f86016afc561ad5146a (fen : Nat) :
    fine_2c90e5bb6a291f86016afc561ad5146a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_2c90e5bb6a291f86016afc561ad5146a 19999, fine_2c90e5bb6a291f86016afc561ad5146a 20000, fine_2c90e5bb6a291f86016afc561ad5146a 200000, fine_2c90e5bb6a291f86016afc561ad5146a 200001) =
    (false, true, true, false) := by decide

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文
第十三条　有本条例第十二条行为之一的，依照下列规定给予处罚：
（一）违反本条例第十二条第一项和第二项规定的，责令停止违法行为，采取补救措施，依照《甘肃省实施〈中华人民共和国水法〉办法》第五十五条的规定处罚；
（二）违反本条例第十二条第三项规定的，责令停止违法行为，采取补救措施，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款；
（三）违反本条例第十二条第四项规定的，责令停止违法行为，采取补救措施，处三百元以上三千元以下罚款；情节严重的，处三千元以上一万元以下罚款；
（四）违反本条例第十二条第五项规定的，责令纠正违法行为，采取补救措施，处警告或者二百元以上二千元以下罚款；
（五）违反本条例第十二条第六项、第七项规定的，依照有关法律法规规定予以处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808081736ba7420173d64578492e83 := inBand 100000 500000
theorem rule_ff808081736ba7420173d64578492e83 (fen : Nat) :
    fine_ff808081736ba7420173d64578492e83 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808081736ba7420173d64578492e83 99999, fine_ff808081736ba7420173d64578492e83 100000, fine_ff808081736ba7420173d64578492e83 500000, fine_ff808081736ba7420173d64578492e83 500001) =
    (false, true, true, false) := by decide

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文
第十八条　市、县（区）人民政府住房和城乡建设部门应当协调相关行业部门加强海绵城市建设验收管理工作。
海绵城市建设工程项目竣工后，建设单位应当将海绵城市工程设施纳入建设工程项目联合验收，竣工验收报告中应当写明海绵城市建设项目实施情况。未经验收或者验收不合格的，不得交付使用。
建设单位应当自建设工程竣工验收合格之日起十五日内，将建设工程竣工验收报告和其他相关文件报送备案机关备案；在竣工验收合格后三个月内，应当将包括海绵城市建设工程内容的档案资料报送城建档案管理机构。档案资料缺失或者不符合要求的，应当限期补充。
期限余量 · 「自建设工程竣工验收合格之日起十五日内」
-/
def left_ff8081819ff54ab801a0667d377b190e := remaining .day 15
theorem rule_ff8081819ff54ab801a0667d377b190e (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0667d377b190e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a0667d377b190e .day 14, left_ff8081819ff54ab801a0667d377b190e .day 15, left_ff8081819ff54ab801a0667d377b190e .day 16, left_ff8081819ff54ab801a0667d377b190e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
