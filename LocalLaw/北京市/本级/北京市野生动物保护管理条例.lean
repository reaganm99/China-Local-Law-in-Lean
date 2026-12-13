import Std

/- 《北京市野生动物保护管理条例》
国家库镜像公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市野生动物保护管理条例»

/- 原文 · 第三十六条
第三十六条　违反本条例第十五条第五项规定，以收容救护为名从事买卖野生动物及其制品的，没收野生动物及其制品、没收违法所得，并处野生动物及其制品价值二倍以上二十倍以下罚款。
违反本条例第十五条其他规定之一，未按照规定开展野生动物收容救护工作的，处一万元以上五万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 999999, amount36 1 1000000, amount36 1 5000000, amount36 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十七条
第三十七条　违反本条例第十六条第二款规定，擅自实施放生活动的，处二千元以上一万元以下罚款。
-/

/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 199999, amount37 1 200000, amount37 1 1000000, amount37 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十九条
第三十九条　违反本条例第二十四条规定，未按照规定从事人工繁育野生动物活动的，处二万元以上十万元以下罚款。
-/

/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 1999999, amount39 1 2000000, amount39 1 10000000, amount39 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十条
第四十条　违反本条例第二十六条第一款、第四款规定，食用或者为食用购买北京市重点保护水生野生动物及其制品的，责令停止违法行为，给予批评教育，没收野生动物及其制品；情节严重的，并处野生动物及其制品价值一倍以上五倍以下罚款。
违反本条例第二十六条第二款规定，以食用为目的猎捕在野外环境自然生长繁殖的北京市重点保护水生野生动物的，没收猎获物、猎捕工具和违法所得；情节严重的，并处猎获物价值一倍以上五倍以下罚款，没有猎获物或者猎获物价值不足二千元的，并处二千元以上一万元以下罚款。以食用为目的交易、运输在野外环境自然生长繁殖的北京市重点保护水生野生动物的，没收野生动物；情节严重的，并处野生动物价值一倍以上五倍以下罚款。
违反本条例第二十六条第三款、第二十七条规定，以食用为目的生产、经营使用北京市重点保护水生野生动物及其制品制作的食品的，给予批评教育，没收野生动物及其制品和违法所得；情节严重的，并处违法所得一倍以上十倍以下罚款。
-/

/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 199999, amount40 1 200000, amount40 1 1000000, amount40 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十一条
第四十一条　违反本条例第二十八条规定，为违法买卖陆生野生动物及其制品、列入名录水生野生动物及其制品提供交易服务，或者为违法买卖以陆生野生动物及其制品、列入名录水生野生动物及其制品为原材料制作的食品提供交易服务的，责令停止违法行为，限期改正，没收违法所得，并处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足五千元的，处一万元以上十万元以下罚款。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 999999, amount41 1 1000000, amount41 1 10000000, amount41 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市野生动物保护管理条例»


/- 《北京市野生动物保护管理条例》
北京市人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
-/

namespace LocalLaw.«北京市».«本级».«北京市野生动物保护管理条例».Extra27

/- 原文
第二十七条　酒楼、饭店、餐厅、民宿、会所、食堂等餐饮服务提供者，对禁止食用的野生动物及其制品不得购买、储存、加工、出售或者提供来料加工服务。
-/

/- 餐饮服务提供者禁交易范围。餐饮服务提供者不得购买、储存、加工、出售禁食野生动物和制品或提供来料加工 -/
def foodServiceWildlifeTransactionBan (foodServiceProvider prohibitedWildlifeOrProduct purchase storage processing sale clientSuppliedProcessing : Bool) : Bool :=
  foodServiceProvider && prohibitedWildlifeOrProduct && (purchase || storage || processing || sale || clientSuppliedProcessing)

theorem foodServiceWildlifeTransactionBanBoundary :
    foodServiceWildlifeTransactionBan true true true true true true true = true ∧ foodServiceWildlifeTransactionBan true false true true true true true = false := by decide

example : foodServiceWildlifeTransactionBan true true true true true true true = true := by decide
example : foodServiceWildlifeTransactionBan true false true true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市野生动物保护管理条例».Extra27
