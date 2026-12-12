import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文
第二十五条　市、县（区）人民政府及其有关部门应当在政府门户网站公布依法确需保留的证明事项清单，列明设定依据、索要单位、开具单位、办理指南等。新证明事项实施或者原有证明事项取消之日起七个工作日内，应当及时完成清单更新。加强证明的互认共享，不得重复向市场主体索要证明。
全面推行证明事项告知承诺制。有关部门应当科学编制告知承诺工作流程和办事指南，并对外公布。对承诺人的承诺履行情况进行核查，承诺人提供虚假承诺的，有关部门应当依法处理。
期限余量 · 「七个工作日内」
-/
def left_ff808181971b89730197c0010d457cc4 := remaining .workday 7
theorem rule_ff808181971b89730197c0010d457cc4 (used : Nat) :
    (∃ r : Int, left_ff808181971b89730197c0010d457cc4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181971b89730197c0010d457cc4 .workday 6, left_ff808181971b89730197c0010d457cc4 .workday 7, left_ff808181971b89730197c0010d457cc4 .workday 8, left_ff808181971b89730197c0010d457cc4 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文
第二十四条　任何单位和个人不得擅自占用城市园林绿地，确需临时占用的，应当依法办理临时占用手续。临时占用城市园林绿地期限不得超过一年，因特殊需要超过一年的，应当重新办理延期手续。占用期满后，临时占用人应当恢复原状或者向住房城乡建设主管部门交纳所需费用，由住房城乡建设主管部门组织恢复，并移交养护管理责任人。
因抢险救灾、交通管制、处理事故等紧急情况临时占用城市园林绿地的，应当在紧急情况解除后五日内向住房城乡建设主管部门补办手续。
期限余量 · 「五日内」
-/
def left_ff808181927f12760192b320e5de1974 := remaining .day 5
theorem rule_ff808181927f12760192b320e5de1974 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192b320e5de1974 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f12760192b320e5de1974 .day 4, left_ff808181927f12760192b320e5de1974 .day 5, left_ff808181927f12760192b320e5de1974 .day 6, left_ff808181927f12760192b320e5de1974 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文
第五十一条　违反本条例第十五条第六项规定，占用机动车、非机动车停放场点，擅自拆除、移动、遮蔽、损毁或者涂改停车设施设备和标识的，由市、县（区）人民政府有关主管部门责令改正，拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819ff54ab801a13e6675b93f94 := inBand 20000 100000
theorem rule_ff8081819ff54ab801a13e6675b93f94 (fen : Nat) :
    fine_ff8081819ff54ab801a13e6675b93f94 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a13e6675b93f94 19999, fine_ff8081819ff54ab801a13e6675b93f94 20000, fine_ff8081819ff54ab801a13e6675b93f94 100000, fine_ff8081819ff54ab801a13e6675b93f94 100001) =
    (false, true, true, false) := by decide

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文
第三十八条　违反本条例第三十二条第一项规定，向湖区水体倾倒船舶垃圾或者排放船舶的残油、废油的，由海事管理机构、渔业主管部门按照职责分工责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处五万元以上二十万元以下的罚款；逾期不采取治理措施的，海事管理机构、渔业主管部门按照职责分工可以指定有治理能力的单位代为治理，所需费用由船舶承担。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0427203e753e3 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a0427203e753e3 (fen : Nat) :
    fine_ff8081819ff54ab801a0427203e753e3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0427203e753e3 999999, fine_ff8081819ff54ab801a0427203e753e3 1000000, fine_ff8081819ff54ab801a0427203e753e3 10000000, fine_ff8081819ff54ab801a0427203e753e3 10000001) =
    (false, true, true, false) := by decide

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文
第三十七条　违反本条例第二十一条第五项、第六项规定，毁林开荒、采石取土、修坟立碑的，破坏、损毁红色革命遗址遗迹的，由市、县区人民政府文物主管部门责令停止违法行为，恢复原状或者限期拆除，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808081752b7d4301769287848f211e := inBand 500000 5000000
theorem rule_ff808081752b7d4301769287848f211e (fen : Nat) :
    fine_ff808081752b7d4301769287848f211e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808081752b7d4301769287848f211e 499999, fine_ff808081752b7d4301769287848f211e 500000, fine_ff808081752b7d4301769287848f211e 5000000, fine_ff808081752b7d4301769287848f211e 5000001) =
    (false, true, true, false) := by decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文
第四十三条　违反本条例第二十一条第四项规定，养殖畜禽的，由市、县区人民政府生态环境主管部门责令改正，拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff8081819ff54a6401a13e6aa760650e := inBand 5000 50000
theorem rule_ff8081819ff54a6401a13e6aa760650e (fen : Nat) :
    fine_ff8081819ff54a6401a13e6aa760650e fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a13e6aa760650e 4999, fine_ff8081819ff54a6401a13e6aa760650e 5000, fine_ff8081819ff54a6401a13e6aa760650e 50000, fine_ff8081819ff54a6401a13e6aa760650e 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
