import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文
第十七条　违反本条例第九条第一款第二项规定，在二级保护区水库消落区从事农作物种植或者畜禽、水产养殖的，由生态环境主管部门责令停止违法行为，可以处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081819ff54a6401a0424d77620cac := inBand 20000 50000
theorem rule_ff8081819ff54a6401a0424d77620cac (fen : Nat) :
    fine_ff8081819ff54a6401a0424d77620cac fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a0424d77620cac 19999, fine_ff8081819ff54a6401a0424d77620cac 20000, fine_ff8081819ff54a6401a0424d77620cac 50000, fine_ff8081819ff54a6401a0424d77620cac 50001) =
    (false, true, true, false) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第二十九条　城市管理主管部门和相关行政主管部门应当将权力事项、执法依据、执法程序、处罚标准、工作流程等信息向社会公开，并公布投诉举报电话及其他监督方式，主动接受社会监督。
对投诉、举报事项，受理部门应当及时组织调查核实，自接到投诉、举报之日起十五个工作日内将处理情况反馈投诉人、举报人，并为其保密。对不属于本部门职责范围内的投诉、举报事项，应当及时移送相关行政主管部门处理，并将移送情况告知投诉人、举报人。
期限余量 · 「自接到投诉、举报之日起十五个工作日内」
-/
def left_ff8081819ff54ab801a0424d76ff5257 := remaining .workday 15
theorem rule_ff8081819ff54ab801a0424d76ff5257 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0424d76ff5257 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819ff54ab801a0424d76ff5257 .workday 14, left_ff8081819ff54ab801a0424d76ff5257 .workday 15, left_ff8081819ff54ab801a0424d76ff5257 .workday 16, left_ff8081819ff54ab801a0424d76ff5257 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文
第四十四条　违反本条例第二十四条第二款规定，未对原辅料、半成品等实施封闭储存、围挡覆盖、密闭输送、系统收集的，并未采取措施对生产经营过程中的粉尘排放进行有效治理的，由生态环境主管部门责令改正，处二万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a13e79250e3a48 := inBand 2000000 5000000
theorem rule_ff808181a0bc9b0a01a13e79250e3a48 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13e79250e3a48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13e79250e3a48 1999999, fine_ff808181a0bc9b0a01a13e79250e3a48 2000000, fine_ff808181a0bc9b0a01a13e79250e3a48 5000000, fine_ff808181a0bc9b0a01a13e79250e3a48 5000001) =
    (false, true, true, false) := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第二十一条　物业服务合同期限届满前，业主委员会应当组织召开业主大会会议，对是否续聘物业服务人进行表决。
业主大会决定续聘的，应当重新签订物业服务合同。
业主大会决定不再续聘、双方未约定交接期限的，自物业服务合同终止之日起十五日内，原物业服务人应当与业主组织、新聘物业服务人共同进行物业承接查验，依法办理移交手续。
期限余量 · 「自物业服务合同终止之日起十五日内」
-/
def left_ff808181927f0e7b01940646ce42216e := remaining .day 15
theorem rule_ff808181927f0e7b01940646ce42216e (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01940646ce42216e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b01940646ce42216e .day 14, left_ff808181927f0e7b01940646ce42216e .day 15, left_ff808181927f0e7b01940646ce42216e .day 16, left_ff808181927f0e7b01940646ce42216e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文
第二十五条　侵占、破坏绵竹年画相关资料、实物、建（构）筑物、场所的，尚不构成犯罪的，由文化主管部门责令改正，给予警告，可以并处二千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_2c90e5b96c128b4c016e01b3ee33533a := inBand 2000000 10000000
theorem rule_2c90e5b96c128b4c016e01b3ee33533a (fen : Nat) :
    fine_2c90e5b96c128b4c016e01b3ee33533a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016e01b3ee33533a 1999999, fine_2c90e5b96c128b4c016e01b3ee33533a 2000000, fine_2c90e5b96c128b4c016e01b3ee33533a 10000000, fine_2c90e5b96c128b4c016e01b3ee33533a 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
