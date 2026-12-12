import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文
第四十二条　违反本条例第三十六条第三款规定，船只擅自进入水系的，由交通运输行政主管部门责令停止违法行为；拒不停止违法行为的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff541ea01a06f58626555d2 := inBand 10000 50000
theorem rule_ff8081819ff541ea01a06f58626555d2 (fen : Nat) :
    fine_ff8081819ff541ea01a06f58626555d2 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f58626555d2 9999, fine_ff8081819ff541ea01a06f58626555d2 10000, fine_ff8081819ff541ea01a06f58626555d2 50000, fine_ff8081819ff541ea01a06f58626555d2 50001) =
    (false, true, true, false) := by decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第三十三条　在乡、村庄规划区内村民使用集体土地进行住宅建设的，应当持下列材料向乡镇人民政府申请核发乡村建设规划许可证：
（一）乡村建设规划许可申请书；
（二）申请人身份证及户口簿；
（三）村民委员会意见；
（四）房屋设计方案或者简要设计说明；
（五）法律、法规规定的其他材料。
经审查符合规划的，乡镇人民政府应当自接到申请之日起十日内核发乡村建设规划许可证。
村民在乡、村庄规划区内使用原有宅基地进行住宅建设的，按照省有关规定执行。
期限余量 · 「自接到申请之日起十日内」
-/
def left_ff8081819b697220019b9cc971603837 := remaining .day 10
theorem rule_ff8081819b697220019b9cc971603837 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b9cc971603837 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819b697220019b9cc971603837 .day 9, left_ff8081819b697220019b9cc971603837 .day 10, left_ff8081819b697220019b9cc971603837 .day 11, left_ff8081819b697220019b9cc971603837 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第五十条　违反本条例第三十四条规定，车轮带泥运行，影响环境卫生的，责令立即清除，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819ff54a6401a06f5c6d142473 := inBand 20000 100000
theorem rule_ff8081819ff54a6401a06f5c6d142473 (fen : Nat) :
    fine_ff8081819ff54a6401a06f5c6d142473 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a06f5c6d142473 19999, fine_ff8081819ff54a6401a06f5c6d142473 20000, fine_ff8081819ff54a6401a06f5c6d142473 100000, fine_ff8081819ff54a6401a06f5c6d142473 100001) =
    (false, true, true, false) := by decide

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文
第二十六条　违反本条例第二十四条第二项规定，擅自关闭建筑垃圾消纳场的，由市、县（市、区）人民政府环境卫生主管部门责令改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a06f6891105646 := inBand 5000000 10000000
theorem rule_ff8081819ff541ea01a06f6891105646 (fen : Nat) :
    fine_ff8081819ff541ea01a06f6891105646 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f6891105646 4999999, fine_ff8081819ff541ea01a06f6891105646 5000000, fine_ff8081819ff541ea01a06f6891105646 10000000, fine_ff8081819ff541ea01a06f6891105646 10000001) =
    (false, true, true, false) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第三十二条　违反本条例第二十四条第一款规定，擅自砍伐城市树木的，责令停止侵害，并处每株五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a06f6cd8ec5671 := inBand 50000 500000
theorem rule_ff8081819ff541ea01a06f6cd8ec5671 (fen : Nat) :
    fine_ff8081819ff541ea01a06f6cd8ec5671 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f6cd8ec5671 49999, fine_ff8081819ff541ea01a06f6cd8ec5671 50000, fine_ff8081819ff541ea01a06f6cd8ec5671 500000, fine_ff8081819ff541ea01a06f6cd8ec5671 500001) =
    (false, true, true, false) := by decide

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文
第三十六条　物业服务企业违反本条例第十二条第三项、第四项规定的，由消防救援机构责令限期改正；逾期不改正的，处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081818364d9f6018383260f775232 := inBand 200000 500000
theorem rule_ff8081818364d9f6018383260f775232 (fen : Nat) :
    fine_ff8081818364d9f6018383260f775232 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081818364d9f6018383260f775232 199999, fine_ff8081818364d9f6018383260f775232 200000, fine_ff8081818364d9f6018383260f775232 500000, fine_ff8081818364d9f6018383260f775232 500001) =
    (false, true, true, false) := by decide

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文
第三十五条　下列处罚由公安机关实施：
（一）违反本条例第十条第四项规定的，处以五十元罚款；
（二）违反本条例第十条第七项规定的，责令驶离；拒不驶离或者驾驶员不在现场的，处以二十元以上二百元以下罚款；
（三）违反本条例第十条第八项规定的，责令驶离；拒不驶离或者无法驶离的，处以二百元罚款；
（四）违反本条例第十二条第一项规定，在物业管理区域内饲养列入禁养名录的犬只的，由公安机关没收犬只，并处五千元以上一万元以下罚款；
（五）违反本条例第十七条规定的，予以说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff80818198a7eafa0198efa09e7c58ed := inBand 2000 20000
theorem rule_ff80818198a7eafa0198efa09e7c58ed (fen : Nat) :
    fine_ff80818198a7eafa0198efa09e7c58ed fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff80818198a7eafa0198efa09e7c58ed 1999, fine_ff80818198a7eafa0198efa09e7c58ed 2000, fine_ff80818198a7eafa0198efa09e7c58ed 20000, fine_ff80818198a7eafa0198efa09e7c58ed 20001) =
    (false, true, true, false) := by decide

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文
第二十七条　违反本条例第二十六条第一款第三项规定的，由水行政主管部门责令停止违法行为；拒不改正的，处一百元的罚款。
违反本条例第二十六条第一款第七项规定的，由水行政主管部门责令改正；拒不改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a06f5a688d470c := inBand 20000 100000
theorem rule_ff8081819ff54ab801a06f5a688d470c (fen : Nat) :
    fine_ff8081819ff54ab801a06f5a688d470c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f5a688d470c 19999, fine_ff8081819ff54ab801a06f5a688d470c 20000, fine_ff8081819ff54ab801a06f5a688d470c 100000, fine_ff8081819ff54ab801a06f5a688d470c 100001) =
    (false, true, true, false) := by decide

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文
第三十四条　违反本条例第十三条第三款规定，破坏或者擅自移动钧瓷文化资源保护标志的，由文化广电和旅游主管部门责令恢复原状或者采取其他补救措施，处二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff80818190734f1d0190a0aa54d860e3 := inBand 20000 50000
theorem rule_ff80818190734f1d0190a0aa54d860e3 (fen : Nat) :
    fine_ff80818190734f1d0190a0aa54d860e3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818190734f1d0190a0aa54d860e3 19999, fine_ff80818190734f1d0190a0aa54d860e3 20000, fine_ff80818190734f1d0190a0aa54d860e3 50000, fine_ff80818190734f1d0190a0aa54d860e3 50001) =
    (false, true, true, false) := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文
第四十条　违反本条例第三十一条第二款规定，危害供热设施安全的，由集中供热行政执法部门责令限期改正，对单位处一万元以上五万元以下的罚款，对个人处五百元以上五千元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181971b83ab0197ab0e30175bd9 := inBand 1000000 5000000
theorem rule_ff808181971b83ab0197ab0e30175bd9 (fen : Nat) :
    fine_ff808181971b83ab0197ab0e30175bd9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181971b83ab0197ab0e30175bd9 999999, fine_ff808181971b83ab0197ab0e30175bd9 1000000, fine_ff808181971b83ab0197ab0e30175bd9 5000000, fine_ff808181971b83ab0197ab0e30175bd9 5000001) =
    (false, true, true, false) := by decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文
第二十三条　违反本条例第十四条规定，餐厨垃圾产生者和收集、运输、处理企业未落实台账和联单管理有关要求的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a06f6afb044768 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a06f6afb044768 (fen : Nat) :
    fine_ff8081819ff54ab801a06f6afb044768 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f6afb044768 99999, fine_ff8081819ff54ab801a06f6afb044768 100000, fine_ff8081819ff54ab801a06f6afb044768 500000, fine_ff8081819ff54ab801a06f6afb044768 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
