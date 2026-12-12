import Std

/- 《北京市旅游条例》
国家库镜像公布日 2017-05-26，施行日 2017-08-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市旅游条例»

/- 原文 · 第六十六条
第六十六条　旅行社违反本条例第二十五条第一款规定，未通过旅游公共信息和咨询平台向旅游行政部门进行团队旅游信息备案的，由旅游行政部门责令改正，处以5000元以上5万元以下罚款，并可以责令停业整顿；情节严重的，吊销旅行社业务经营许可证。
旅游客运经营者及其车辆驾驶人员违反本条例第二十五条第二款规定，未按照旅游电子行程单提供交通服务的，由交通行政部门对旅游客运经营者处以2000元罚款。
-/

/-- 1 号「5000元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 499999, amount66 1 500000, amount66 1 5000000, amount66 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十七条
第六十七条　导游未按照本条例第二十六条规定向市旅游行政部门申请变更、换发导游证而在本市执业的，由旅游行政部门责令改正，处以1000元以上1万元以下罚款，并予以公告。
-/

/-- 1 号「1000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 99999, amount67 1 100000, amount67 1 1000000, amount67 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十一条
第七十一条　景区违反本条例第三十四条规定，未设置区域界限标识、服务设施标识、游览导向标识，对具有危险性的区域和项目未设立明显的安全警示标识或者未采取必要的防护措施的，由景区主管部门责令改正；情节严重的，责令停业整顿，并处以2万元以上20万元以下罚款。
-/

/-- 1 号「2万元以上20万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount71 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset71 (fen : Nat) :
    (amount71 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount71, decide_eq_true_eq] <;> omega

example : (amount71 1 1999999, amount71 1 2000000, amount71 1 20000000, amount71 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十四条
第七十四条　旅游客运经营者违反本条例第四十一条第一款规定，承运电子行程单以外的旅游者的，由交通行政部门责令改正，对旅游客运经营者处以1000元以上3000元以下罚款。
旅游客运经营者违反本条例第四十一条第二款规定，为未在旅游公共信息和咨询平台进行团队旅游信息备案的旅行社、未取得旅行社经营许可的单位或者个人提供交通服务的，由交通行政部门对旅游客运经营者处以5000元以上1万元以下罚款；情节严重的，并责令相关车辆停止运营、暂扣车辆营运证，期限不得超过三十日。
-/

/-- 1 号「1000元以上3000元以下罚款」、2 号「5000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount74 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset74 (fen : Nat) :
    (amount74 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) ∧
    (amount74 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount74, decide_eq_true_eq] <;> omega

example : (amount74 1 99999, amount74 1 100000, amount74 1 300000, amount74 1 300001) =
    (false, true, true, false) := by decide
example : (amount74 2 499999, amount74 2 500000, amount74 2 1000000, amount74 2 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十五条
第七十五条　旅游购物场所、另行付费旅游项目经营场所违反本条例第四十四条规定，未向团队旅游者之外的社会公众开放的，由工商行政管理部门责令改正，并处以5000元以上5万元以下罚款；情节严重的，责令停业整顿。
-/

/-- 1 号「5000元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount75 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset75 (fen : Nat) :
    (amount75 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount75, decide_eq_true_eq] <;> omega

example : (amount75 1 499999, amount75 1 500000, amount75 1 5000000, amount75 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十八条
第七十八条　网络交易平台经营者违反本条例第四十九条第一款规定，未经审核允许旅行社在平台从事相关经营活动的，由工商行政管理部门予以警告，责令改正；拒不改正的，处以1万元以上3万元以下罚款。
-/

/-- 1 号「1万元以上3万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount78 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset78 (fen : Nat) :
    (amount78 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount78, decide_eq_true_eq] <;> omega

example : (amount78 1 999999, amount78 1 1000000, amount78 1 3000000, amount78 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十条
第八十条　单位和个人违反本条例第五十三条规定，《中华人民共和国旅游法》《中华人民共和国治安管理处罚法》《中华人民共和国道路运输条例》等有关法律、法规以及本条例规定法律责任的，从其规定；没有规定的，按照本条规定处罚。
违反本条例第五十三条规定的，由旅游、工商、交通、城管执法等有关行政部门责令改正，没收违法所得，并处以1万元以上10万元以下罚款；违法所得10万元以上的，并处违法所得1倍以上5倍以下罚款；对有关责任人员，处以2000元以上2万元以下罚款；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「1万元以上10万元以下罚款」、2 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount80 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset80 (fen : Nat) :
    (amount80 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount80 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount80, decide_eq_true_eq] <;> omega

example : (amount80 1 999999, amount80 1 1000000, amount80 1 10000000, amount80 1 10000001) =
    (false, true, true, false) := by decide
example : (amount80 2 199999, amount80 2 200000, amount80 2 2000000, amount80 2 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十一条
第八十一条　旅馆业经营者及其从业人员违反本条例第五十四条规定，为非法一日游经营活动提供便利的，由旅游行政部门责令改正，对旅馆业经营者处以1万元以上10万元以下罚款，对有关责任人员处以2000元以上2万元以下罚款。
-/

/-- 1 号「1万元以上10万元以下罚款」、2 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount81 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset81 (fen : Nat) :
    (amount81 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount81 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount81, decide_eq_true_eq] <;> omega

example : (amount81 1 999999, amount81 1 1000000, amount81 1 10000000, amount81 1 10000001) =
    (false, true, true, false) := by decide
example : (amount81 2 199999, amount81 2 200000, amount81 2 2000000, amount81 2 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市旅游条例»
