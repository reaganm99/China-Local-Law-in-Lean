import Std

/- 《北京市小规模食品生产经营管理规定》
国家库镜像公布日 2018-12-27，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市小规模食品生产经营管理规定»

/- 原文 · 第二十二条
第二十二条　小作坊违反本规定第九条第二款规定、小餐饮店违反本规定第十条规定，未取得许可从事食品生产经营活动的，由市场监督管理部门没收违法所得和违法生产经营的食品以及违法生产经营的工具、设备、原料等物品，并处5000元以上5万元以下罚款；情节严重的，并处5万元以上10万元以下罚款。
小食杂店违反本规定第十一条规定，未取得备案从事食品经营活动的，由市场监督管理部门责令停止违法经营活动、限期改正；逾期拒不改正的，没收违法所得和违法经营的食品，并处2000元以上5000元以下罚款；情节严重的，并处5000元以上5万元以下罚款。
食品摊贩违反本规定第十二条第二款规定，未取得备案从事食品经营活动的，由城管执法部门依照相关法律、法规予以处罚。
-/

/-- 1 号「5000元以上5万元以下罚款」、2 号「5万元以上10万元以下罚款」、3 号「2000元以上5000元以下罚款」、4 号「5000元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount22 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 4 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset22 (fen : Nat) :
    (amount22 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount22 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount22 3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) ∧
    (amount22 4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount22, decide_eq_true_eq] <;> omega

example : (amount22 1 499999, amount22 1 500000, amount22 1 5000000, amount22 1 5000001) =
    (false, true, true, false) := by decide
example : (amount22 2 4999999, amount22 2 5000000, amount22 2 10000000, amount22 2 10000001) =
    (false, true, true, false) := by decide
example : (amount22 3 199999, amount22 3 200000, amount22 3 500000, amount22 3 500001) =
    (false, true, true, false) := by decide
example : (amount22 4 499999, amount22 4 500000, amount22 4 5000000, amount22 4 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十三条
第二十三条　小规模食品生产经营者以欺骗、贿赂等不正当手段取得许可或者备案的，由市场监督管理部门或者城管执法部门对小作坊、小餐饮店、小食杂店处5000元以上5万元以下罚款，对食品摊贩处2000元以上5000元以下罚款，并由原许可部门撤销许可；当事人在3年内不得再次申请许可。
-/

/-- 1 号「5000元以上5万元以下罚款」、2 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount23 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset23 (fen : Nat) :
    (amount23 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount23 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount23, decide_eq_true_eq] <;> omega

example : (amount23 1 499999, amount23 1 500000, amount23 1 5000000, amount23 1 5000001) =
    (false, true, true, false) := by decide
example : (amount23 2 199999, amount23 2 200000, amount23 2 500000, amount23 2 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十四条
第二十四条　小作坊、小食杂店违反本规定第八条第二款规定，超出许可或备案载明的生产经营范围从事食品生产经营活动的，由市场监督管理部门对小作坊、小食杂店依照本规定第二十二条的规定处理。
小餐饮店违反本规定第八条第二款规定，超出许可载明的经营范围从事食品经营活动的，由市场监督管理部门责令停止违法经营活动、限期改正；逾期拒不改正的，没收违法所得和违法经营的食品以及违法经营的工具、设备、原料等物品；并处2000元以上1万元以下罚款；情节严重的，并处1万元以上5万元以下罚款。
食品摊贩违反本规定第八条第二款规定，超出备案载明的经营区域、经营时段从事食品生产经营活动的，由城管执法部门依照相关法律、法规予以处罚。
-/

/-- 1 号「2000元以上1万元以下罚款」、2 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount24 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset24 (fen : Nat) :
    (amount24 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount24 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount24, decide_eq_true_eq] <;> omega

example : (amount24 1 199999, amount24 1 200000, amount24 1 1000000, amount24 1 1000001) =
    (false, true, true, false) := by decide
example : (amount24 2 999999, amount24 2 1000000, amount24 2 5000000, amount24 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十五条
第二十五条　小规模食品生产经营者违反本规定第十三条第一项至第五项规定，尚不构成犯罪的，由市场监督管理部门或者城管执法部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足1万元的，并处10万元以上15万元以下罚款；货值金额1万元以上的，并处货值金额15倍以上30倍以下罚款；情节严重的，吊销许可证，并可以按照相关法律规定，由公安机关对其直接负责的主管人员和其他直接责任人员处以相关行政处罚。
-/

/-- 1 号「10万元以上15万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount25 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 150000 * 100)
  | _ => false

theorem offset25 (fen : Nat) :
    (amount25 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000) := by
  all_goals simp only [amount25, decide_eq_true_eq] <;> omega

example : (amount25 1 9999999, amount25 1 10000000, amount25 1 15000000, amount25 1 15000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十六条
第二十六条　小规模食品生产经营者违反本规定第十三条第六项至第十一项，第十七条第七项、第八项，第十九条第五项，第二十条第二项规定，尚不构成犯罪的，由市场监督管理部门或者城管执法部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；对小作坊、小餐饮店、小食杂店并处5000元以上5万元以下罚款，对食品摊贩并处5000元以上1万元以下罚款；情节严重的，由原许可部门吊销许可证。
-/

/-- 1 号「5000元以上5万元以下罚款」、2 号「5000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount26 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset26 (fen : Nat) :
    (amount26 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount26 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount26, decide_eq_true_eq] <;> omega

example : (amount26 1 499999, amount26 1 500000, amount26 1 5000000, amount26 1 5000001) =
    (false, true, true, false) := by decide
example : (amount26 2 499999, amount26 2 500000, amount26 2 1000000, amount26 2 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十七条
第二十七条　小规模食品生产经营者违反本规定第十三条第十二项、第十三项，第十六条第二款规定的，由市场监督管理部门或者城管执法部门没收违法所得和违法生产经营的食品，并可以没收违法生产经营的工具、设备、原料等物品；对小作坊、小餐饮店、小食杂店并处2000元以上1万元以下罚款，对食品摊贩并处1000元以上5000元以下罚款；情节严重的，责令停产停业，直至由原许可部门吊销许可证。
-/

/-- 1 号「2000元以上1万元以下罚款」、2 号「1000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount27 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset27 (fen : Nat) :
    (amount27 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount27 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount27, decide_eq_true_eq] <;> omega

example : (amount27 1 199999, amount27 1 200000, amount27 1 1000000, amount27 1 1000001) =
    (false, true, true, false) := by decide
example : (amount27 2 99999, amount27 2 100000, amount27 2 500000, amount27 2 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十八条
第二十八条　小规模食品生产经营者违反本规定第十三条第十四项至第十六项，第十五条，第十六条第一款、第十七条第一项至第六项，第十八条第一项至第六项，第十九条第一项至第四项规定的，由市场监督管理部门或者城管执法部门责令限期改正；逾期拒不改正的，对小作坊、小餐饮店、小食杂店处1000元以上5000元以下罚款，对食品摊贩处500元以上2000元以下罚款；情节严重的，责令停产停业，直至由原许可部门吊销许可证。
-/

/-- 1 号「1000元以上5000元以下罚款」、2 号「500元以上2000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount28 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset28 (fen : Nat) :
    (amount28 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount28 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount28, decide_eq_true_eq] <;> omega

example : (amount28 1 99999, amount28 1 100000, amount28 1 500000, amount28 1 500001) =
    (false, true, true, false) := by decide
example : (amount28 2 49999, amount28 2 50000, amount28 2 200000, amount28 2 200001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十九条
第二十九条　小规模食品生产经营者违反本规定第十四条、第十八条第七项、第二十条第一项规定的，由市场监督管理部门或者城管执法部门责令限期改正；逾期拒不改正的，对小作坊、小餐饮店、小食杂店处500元以上1000元以下罚款，对食品摊贩处200元以上500元以下罚款。
-/

/-- 1 号「500元以上1000元以下罚款」、2 号「200元以上500元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount29 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | 2 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset29 (fen : Nat) :
    (amount29 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000) ∧
    (amount29 2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount29, decide_eq_true_eq] <;> omega

example : (amount29 1 49999, amount29 1 50000, amount29 1 100000, amount29 1 100001) =
    (false, true, true, false) := by decide
example : (amount29 2 19999, amount29 2 20000, amount29 2 50000, amount29 2 50001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市小规模食品生产经营管理规定»
