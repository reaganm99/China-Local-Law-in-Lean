import Std

/- 《北京市节水条例》
国家库镜像公布日 2022-11-25，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市节水条例»

/- 原文 · 第五十八条
第五十八条　违反本条例第二十一条第二款规定，供水单位未按照国家和本市有关规定对供水管网进行巡护、检查、维修、管理的，由水务部门责令限期改正，给予警告；逾期不改正的，处一万元以上十万元以下罚款；造成严重后果的，处十万元以上五十万元以下罚款。
-/

/-- 1 号「一万元以上十万元以下罚款」、2 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount58 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 999999, amount58 1 1000000, amount58 1 10000000, amount58 1 10000001) =
    (false, true, true, false) := by decide
example : (amount58 2 9999999, amount58 2 10000000, amount58 2 50000000, amount58 2 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十九条
第五十九条　违反本条例第二十五条第二款规定，建设单位或者施工单位未与公共供水单位商定并采取相应的保护措施的，由水务部门责令限期改正，给予警告；逾期不改正的，处二万元以上五万元以下罚款。
-/

/-- 1 号「二万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 1999999, amount59 1 2000000, amount59 1 5000000, amount59 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十一条
第六十一条　违反本条例第二十九条第三款规定，用水单位未依法取得临时用水指标擅自用水的，由水务部门责令限期改正，处二万元以上十万元以下罚款。
-/

/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount61 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset61 (fen : Nat) :
    (amount61 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount61, decide_eq_true_eq] <;> omega

example : (amount61 1 1999999, amount61 1 2000000, amount61 1 10000000, amount61 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十三条
第六十三条　违反本条例第三十二条第一款规定，有下列行为之一的，由水务部门责令停止违法行为，限期恢复原状或者采取其他补救措施并承担相关费用，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款：
（一）产生或者使用有毒有害物质的单位将其生产用水管网与供水管网直接连接的；
（二）将再生水、供暖等非饮用水管网与供水管网连接的；
（三）将雨水管网、污水管网、再生水管网混接的。
违反本条例第三十二条第二款规定，破坏或者损坏供水管网、雨水管网、污水管网、再生水管网及其附属设施的，由水务部门责令改正，恢复原状或者采取其他补救措施，处十万元以下罚款；造成严重后果的，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「五万元以上十万元以下罚款」、2 号「一万元以上五万元以下罚款」、3 号「十万元以上三十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 3 => decide (100000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount63 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount63 3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 4999999, amount63 1 5000000, amount63 1 10000000, amount63 1 10000001) =
    (false, true, true, false) := by decide
example : (amount63 2 999999, amount63 2 1000000, amount63 2 5000000, amount63 2 5000001) =
    (false, true, true, false) := by decide
example : (amount63 3 9999999, amount63 3 10000000, amount63 3 30000000, amount63 3 30000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十四条
第六十四条　违反本条例第三十五条第二款规定，园林绿化用水未采用节水灌溉方式或者未采取其他节水措施，造成浪费用水的，由水务部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
违反本条例第三十五条第三款规定，住宅小区、单位内部的景观用水使用地下水、自来水的，由水务部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」、2 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount64 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset64 (fen : Nat) :
    (amount64 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount64 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount64, decide_eq_true_eq] <;> omega

example : (amount64 1 999999, amount64 1 1000000, amount64 1 5000000, amount64 1 5000001) =
    (false, true, true, false) := by decide
example : (amount64 2 999999, amount64 2 1000000, amount64 2 3000000, amount64 2 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十五条
第六十五条　违反本条例第三十六条第一款、第二款规定，工业用水的重复利用率未达到强制性标准且未及时进行技术改造的，或者纯净水生产企业产水率不符合国家和本市有关规定的，由水务部门责令限期改正，处一万元以上十万元以下罚款。
违反本条例第三十六条第三款规定，以水为主要原料生成高纯度制剂的单位未回收利用生产后的尾水的，由水务部门责令限期改正，处一万元以上十万元以下罚款。
违反本条例第三十六条第四款规定，现场制售饮用水的单位或者个人未安装尾水回收设施对尾水进行利用的，由水务部门责令限期改正；逾期不改正的，责令拆除，处五千元以上二万元以下罚款；未按照规定备案的，由卫生健康部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
-/

/-- 1 号「一万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」、3 号「五千元以上二万元以下罚款」、4 号「一千元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 4 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount65 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount65 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) ∧
    (amount65 4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 999999, amount65 1 1000000, amount65 1 10000000, amount65 1 10000001) =
    (false, true, true, false) := by decide
example : (amount65 2 999999, amount65 2 1000000, amount65 2 10000000, amount65 2 10000001) =
    (false, true, true, false) := by decide
example : (amount65 3 499999, amount65 3 500000, amount65 3 2000000, amount65 3 2000001) =
    (false, true, true, false) := by decide
example : (amount65 4 99999, amount65 4 100000, amount65 4 500000, amount65 4 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十六条
第六十六条　违反本条例第三十七条第一款规定，服务业用水单位未按照规定安装、使用循环用水设施的，由水务部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 99999, amount66 1 100000, amount66 1 1000000, amount66 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十七条
第六十七条　违反本条例第三十八条规定，提供洗车服务的用水户未建设、使用循环用水设施或者未按照规定使用再生水的，由水务部门责令限期改正，给予警告；逾期不改正的，处一万元以上五万元以下罚款；未按照规定向水务部门报送已建成循环用水设施的登记表或者提供再生水供水合同的，由水务部门责令限期改正，给予警告；逾期不改正的，处一千元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 999999, amount67 1 1000000, amount67 1 5000000, amount67 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十八条
第六十八条　违反本条例第三十九条第一款规定，从园林绿化、环境卫生、消防等公共用水设施非法用水的，由水务部门责令停止违法行为，对单位处一万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款。
-/

/-- 1 号「一万元以上十万元以下罚款」、2 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount68 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset68 (fen : Nat) :
    (amount68 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount68 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount68, decide_eq_true_eq] <;> omega

example : (amount68 1 999999, amount68 1 1000000, amount68 1 10000000, amount68 1 10000001) =
    (false, true, true, false) := by decide
example : (amount68 2 99999, amount68 2 100000, amount68 2 1000000, amount68 2 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十九条
第六十九条　违反本条例第五十二条规定，供水单位、用水户擅自停止使用或者拆除水计量设施的，由水务部门责令限期改正，对单位处五千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款；破坏水计量设施准确度的，由水务部门责令限期改正，可以处二千元以下罚款。
-/

/-- 1 号「五千元以上二万元以下罚款」、2 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) ∧
    (amount69 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 499999, amount69 1 500000, amount69 1 2000000, amount69 1 2000001) =
    (false, true, true, false) := by decide
example : (amount69 2 49999, amount69 2 50000, amount69 2 500000, amount69 2 500001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市节水条例»
