import Std

/- 《北京市实施《中华人民共和国动物防疫法》办法》
国家库镜像公布日 2024-07-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国动物防疫法》办法»

/- 原文 · 第二十三条
第二十三条　违反本办法第十五条规定，未取得定点屠宰证从事牛、羊、鸡、鸭屠宰活动的，由农业农村部门责令关闭，没收动物、动物产品、屠宰工具和设备以及违法所得。屠宰鸡、鸭货值金额不足一千元的，并处五千元以上一万元以下罚款；货值金额一千元以上的，并处货值金额十倍以上二十倍以下罚款。屠宰牛、羊货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
牛、羊、鸡、鸭定点屠宰厂（场）出借、转让定点屠宰证的，由农业农村部门吊销定点屠宰证；有违法所得的，由农业农村部门没收违法所得，并处五万元以上十万元以下罚款。
-/

/-- 1 号「五千元以上一万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount23 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset23 (fen : Nat) :
    (amount23 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount23 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount23 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount23, decide_eq_true_eq] <;> omega

example : (amount23 1 499999, amount23 1 500000, amount23 1 1000000, amount23 1 1000001) =
    (false, true, true, false) := by decide
example : (amount23 2 4999999, amount23 2 5000000, amount23 2 10000000, amount23 2 10000001) =
    (false, true, true, false) := by decide
example : (amount23 3 4999999, amount23 3 5000000, amount23 3 10000000, amount23 3 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十四条
第二十四条　违反本办法第十七条规定，在本市禁止区域或者场所销售家畜家禽活体的，由市场监督管理部门责令改正，给予警告，没收经营的家畜家禽和器具；情节严重的，对销售者可以并处一千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount24 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset24 (fen : Nat) :
    (amount24 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount24, decide_eq_true_eq] <;> omega

example : (amount24 1 99999, amount24 1 100000, amount24 1 1000000, amount24 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十五条
第二十五条　违反本办法第十八条规定，动物展示、演出、比赛活动的举办者以及互动体验场所的经营者，未建立并执行免疫、消毒、无害化处理、疫情报告、应急预案等防疫制度，或者动物展示、演出、比赛活动的举办者未按照规定报告的，由农业农村部门责令改正，给予警告；情节严重的，并处一千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount25 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset25 (fen : Nat) :
    (amount25 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount25, decide_eq_true_eq] <;> omega

example : (amount25 1 99999, amount25 1 100000, amount25 1 1000000, amount25 1 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国动物防疫法》办法»
