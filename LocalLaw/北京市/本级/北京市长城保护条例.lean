import Std

/- 《北京市长城保护条例》
国家库镜像公布日 2025-11-28，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市长城保护条例»

/- 原文 · 第二十二条
第二十二条　禁止在长城上从事下列活动：
（一）取土、取砖（石）或者种植作物；
（二）刻划、涂污；
（三）用火；
（四）架设、安装与长城保护无关的设施、设备；
（五）驾驶交通工具，或者利用交通工具等跨越长城；
（六）展示可能损坏长城的器具；
（七）有组织地在未辟为参观游览区的长城举行活动；
（八）文物保护有关法律、行政法规禁止的其他活动。
禁止在长城本体外种植对长城本体造成挤压或者破坏的树木。
违反本条第一款第一项、第二项，以及第四项至第七项规定的，依照有关法律、行政法规给予处罚。
违反本条第一款第三项和第二款规定的，由区文物部门责令改正，给予警告；情节严重的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上五千元以下的罚款。
-/

/-- 1 号「一万元以上五万元以下的罚款」、2 号「一千元以上五千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount22 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset22 (fen : Nat) :
    (amount22 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount22 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount22, decide_eq_true_eq] <;> omega

example : (amount22 1 999999, amount22 1 1000000, amount22 1 5000000, amount22 1 5000001) =
    (false, true, true, false) := by decide
example : (amount22 2 99999, amount22 2 100000, amount22 2 500000, amount22 2 500001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市长城保护条例»
