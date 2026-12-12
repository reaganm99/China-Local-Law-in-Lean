import Std

/- 《北京市实施《中华人民共和国文物保护法》办法》
国家库镜像公布日 2019-11-27，施行日 2019-11-27
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国文物保护法》办法»

/- 原文 · 第二十八条
第二十八条　有下列行为之一的，由市或者区文物部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款：
（一）违反本办法第十三条第一款规定，擅自变更修缮方案修缮不可移动文物，明显改变文物原状的；
（二）违反本办法第十三条第二款规定，对文物建筑进行装修，不符合文物建筑装修标准，对文物建筑造成破坏的；
（三）违反本办法第十四条第一款规定，安装、使用自动报警、灭火、避雷等设施对文物建筑造成破坏的；
（四）违反本办法第十四条第二款规定，遇有危及文物安全的重大险情，未及时采取措施或者未向文物部门报告的。
-/

/-- 1 号「五万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount28 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset28 (fen : Nat) :
    (amount28 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount28, decide_eq_true_eq] <;> omega

example : (amount28 1 4999999, amount28 1 5000000, amount28 1 50000000, amount28 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十九条
第二十九条　违反本办法第十六条的规定，举办者擅自举办活动或者更改活动计划，由原批准的文物部门责令改正，没收违法所得，并处十万元以上二十万元以下的罚款。
-/

/-- 1 号「十万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount29 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset29 (fen : Nat) :
    (amount29 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  all_goals simp only [amount29, decide_eq_true_eq] <;> omega

example : (amount29 1 9999999, amount29 1 10000000, amount29 1 20000000, amount29 1 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国文物保护法》办法»
