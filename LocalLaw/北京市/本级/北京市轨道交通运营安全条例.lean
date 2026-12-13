import Std

/- 《北京市轨道交通运营安全条例》
国家库镜像，施行日 2015-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市轨道交通运营安全条例»

/- 原文 · 第五十四条
第五十四条　违反本条例第十二条第二款的规定，未申请综合评审或者综合评审不符合试运营条件擅自投入试运营的，由市交通行政主管部门处2万元以上20万元以下罚款；对主要负责人处5000元以上2万元以下罚款。
-/

/-- 1 号「2万元以上20万元以下罚款」、2 号「5000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount54 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 1999999, amount54 1 2000000, amount54 1 20000000, amount54 1 20000001) =
    (false, true, true, false) := by decide
example : (amount54 2 499999, amount54 2 500000, amount54 2 2000000, amount54 2 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十五条
第五十五条　违反本条例第十三条第一款的规定，未按照规定对设备设施运行情况和运营状况进行安全监控的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
-/

/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 1999999, amount55 1 2000000, amount55 1 10000000, amount55 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十六条
第五十六条　违反本条例第十四条第一款的规定，未申请综合评审或者经综合评审不符合正式运营条件擅自投入正式运营的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
-/

/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 1999999, amount56 1 2000000, amount56 1 10000000, amount56 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十七条
第五十七条　违反本条例第十六条的规定，采用不符合相关标准的设备设施，或者未督促生产者、销售者或者安装者采取措施消除缺陷的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
-/

/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 1999999, amount57 1 2000000, amount57 1 10000000, amount57 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十八条
第五十八条　违反本条例第十七条第一款的规定，影响安全标志和乘客导向标识的识别、设备设施的使用和检修，挤占疏散通道的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
违反本条例第十七条第二款规定的，由城管执法部门依法予以处理。
-/

/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 1999999, amount58 1 2000000, amount58 1 10000000, amount58 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十九条
第五十九条　违反本条例第十九条第一款的规定，作业单位未经运营单位同意擅自施工影响轨道交通安全的，由市交通行政主管部门责令限期改正，并可对单位处3万元以上30万元以下的罚款，对个人处2000元以上2万元以下的罚款；拒不改正的，市交通行政主管部门可依法查封违法施工作业场所、扣押违法施工作业工具。单位实施以上违法行为的，可对主要负责人依法处2000元以上2万元以下罚款。
违反本条例第十九条第一款的规定，作业单位未经相关行政主管部门许可或者未按照许可要求作业的，运营单位有权制止，并报告相关行政主管部门依法予以处理。
-/

/-- 1 号「3万元以上30万元以下的罚款」、2 号「2000元以上2万元以下的罚款」、3 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 3 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000) ∧
    (amount59 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) ∧
    (amount59 3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 2999999, amount59 1 3000000, amount59 1 30000000, amount59 1 30000001) =
    (false, true, true, false) := by decide
example : (amount59 2 199999, amount59 2 200000, amount59 2 2000000, amount59 2 2000001) =
    (false, true, true, false) := by decide
example : (amount59 3 199999, amount59 3 200000, amount59 3 2000000, amount59 3 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十条
第六十条　违反本条例第二十条的规定，在作业过程中或者作业结束后出现危及或者可能危及运营安全情形，作业单位未停止作业或者采取补救措施消除影响的，由市交通行政主管部门责令限期改正，并可对单位处2万元以上20万元以下的罚款，对个人处1000元以上1万元以下的罚款。单位实施以上违法行为的，可对主要负责人依法处1000元以上1万元以下罚款。
-/

/-- 1 号「2万元以上20万元以下的罚款」、2 号「1000元以上1万元以下的罚款」、3 号「1000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount60 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount60 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 1999999, amount60 1 2000000, amount60 1 20000000, amount60 1 20000001) =
    (false, true, true, false) := by decide
example : (amount60 2 99999, amount60 2 100000, amount60 2 1000000, amount60 2 1000001) =
    (false, true, true, false) := by decide
example : (amount60 3 99999, amount60 3 100000, amount60 3 1000000, amount60 3 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十一条
第六十一条　违反本条例第二十三条第一款规定，使用高架桥下空间危害轨道交通运营安全的，产权单位有权制止，由市交通行政主管部门责令限期改正，并可对单位处1万元以上5万元以下的罚款，对个人处500元以上2000元以下的罚款；单位实施以上违法行为的，可对主要负责人依法处2000元以上5000元以下罚款。
-/

/-- 1 号「1万元以上5万元以下的罚款」、2 号「500元以上2000元以下的罚款」、3 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount61 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | 3 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset61 (fen : Nat) :
    (amount61 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount61 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) ∧
    (amount61 3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount61, decide_eq_true_eq] <;> omega

example : (amount61 1 999999, amount61 1 1000000, amount61 1 5000000, amount61 1 5000001) =
    (false, true, true, false) := by decide
example : (amount61 2 49999, amount61 2 50000, amount61 2 200000, amount61 2 200001) =
    (false, true, true, false) := by decide
example : (amount61 3 199999, amount61 3 200000, amount61 3 500000, amount61 3 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十二条
第六十二条　违反本条例第二十五条第二款的规定，未及时修剪、清除或者改移种植物，危及轨道交通运营安全的，由市交通行政主管部门责令限期改正，并可对单位处2000元以上5000元以下的罚款，对个人处2000元以下的罚款；逾期不改正的，市交通行政主管部门可以依法实施代履行。
-/

/-- 1 号「2000元以上5000元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount62 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset62 (fen : Nat) :
    (amount62 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount62, decide_eq_true_eq] <;> omega

example : (amount62 1 199999, amount62 1 200000, amount62 1 500000, amount62 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十三条
第六十三条　违反本条例第二十六条第一款的规定，妨碍行车瞭望或侵入轨道交通线路限界，由市交通行政主管部门责令限期改正，并可对单位处5000元以上5万元以下的罚款，对个人处2000元以上5000元以下的罚款。逾期不改正的，市交通行政主管部门可以依法代履行。单位实施以上违法行为的，可对主要负责人依法处2000元以上5000元以下罚款。
-/

/-- 1 号「5000元以上5万元以下的罚款」、2 号「2000元以上5000元以下的罚款」、3 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 3 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount63 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) ∧
    (amount63 3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 499999, amount63 1 500000, amount63 1 5000000, amount63 1 5000001) =
    (false, true, true, false) := by decide
example : (amount63 2 199999, amount63 2 200000, amount63 2 500000, amount63 2 500001) =
    (false, true, true, false) := by decide
example : (amount63 3 199999, amount63 3 200000, amount63 3 500000, amount63 3 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十四条
第六十四条　违反本条例第二十七条规定，危害轨道交通设备设施安全的，轨道交通产权单位和运营单位有权予以制止，由市交通行政主管部门责令改正，并可以对单位处1万元以上5万元以下的罚款，对个人处500元以上2000元以下的罚款；违反治安管理的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「1万元以上5万元以下的罚款」、2 号「500元以上2000元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount64 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset64 (fen : Nat) :
    (amount64 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount64 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount64, decide_eq_true_eq] <;> omega

example : (amount64 1 999999, amount64 1 1000000, amount64 1 5000000, amount64 1 5000001) =
    (false, true, true, false) := by decide
example : (amount64 2 49999, amount64 2 50000, amount64 2 200000, amount64 2 200001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十五条
第六十五条　违反本条例第三十条规定，运营单位未履行安全运营职责的，由市交通行政管理部门责令限期改正，逾期不改正的，处2万元以上10万元以下罚款，可以对主要负责人依法处2000元以上5000元以下罚款。
-/

/-- 1 号「2万元以上10万元以下罚款」、2 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount65 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 1999999, amount65 1 2000000, amount65 1 10000000, amount65 1 10000001) =
    (false, true, true, false) := by decide
example : (amount65 2 199999, amount65 2 200000, amount65 2 500000, amount65 2 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十六条
第六十六条　违反本条例第三十一条第一款规定，运营单位未按规定开展从业人员安全教育的，由市交通行政管理部门责令限期改正，逾期不改正的，处2000元以上2万元以下罚款，可以对主要负责人处2000元以上5000元以下罚款。
-/

/-- 1 号「2000元以上2万元以下罚款」、2 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) ∧
    (amount66 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 199999, amount66 1 200000, amount66 1 2000000, amount66 1 2000001) =
    (false, true, true, false) := by decide
example : (amount66 2 199999, amount66 2 200000, amount66 2 500000, amount66 2 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十七条
第六十七条　违反本条例第三十三条的规定，未按照规定提供信息服务的，由市交通行政主管部门责令限期改正；逾期不改正的，处2000元以上5000元以下罚款。
-/

/-- 1 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 199999, amount67 1 200000, amount67 1 500000, amount67 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十八条
第六十八条　违反本条例第三十四条规定，未按规定制定、执行安全防护方案的，由市交通行政管理部门责令限期改正，逾期不改正的，处2万元以上10万元以下罚款，可以对主要负责人依法处2000元以上5000元以下罚款。
-/

/-- 1 号「2万元以上10万元以下罚款」、2 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount68 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset68 (fen : Nat) :
    (amount68 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount68 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount68, decide_eq_true_eq] <;> omega

example : (amount68 1 1999999, amount68 1 2000000, amount68 1 10000000, amount68 1 10000001) =
    (false, true, true, false) := by decide
example : (amount68 2 199999, amount68 2 200000, amount68 2 500000, amount68 2 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十九条
第六十九条　违反本条例第四十三条第一项至第十项规定的，运营单位有权制止；违反治安管理的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
违反本条例第四十三条第十一项至第十五项规定的，运营单位有权制止，由市交通行政主管部门予以警告，并可处50元以上1000元以下罚款。
违反本条例第四十三条第十六项规定的，运营单位有权制止，由市交通行政主管部门没收派发的广告等物品，处100元以上1000元以下罚款；情节严重的，处1000元以上1万元以下罚款。
-/

/-- 1 号「50元以上1000元以下罚款」、2 号「100元以上1000元以下罚款」、3 号「1000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | 2 => decide (100 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000) ∧
    (amount69 2 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000) ∧
    (amount69 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 4999, amount69 1 5000, amount69 1 100000, amount69 1 100001) =
    (false, true, true, false) := by decide
example : (amount69 2 9999, amount69 2 10000, amount69 2 100000, amount69 2 100001) =
    (false, true, true, false) := by decide
example : (amount69 3 99999, amount69 3 100000, amount69 3 1000000, amount69 3 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十条
第七十条　违反本条例第四十七条的规定，运营单位未按照规定组织开展应急演练，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
-/

/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount70 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset70 (fen : Nat) :
    (amount70 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount70, decide_eq_true_eq] <;> omega

example : (amount70 1 1999999, amount70 1 2000000, amount70 1 10000000, amount70 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十一条
第七十一条　违反本条例第五十条的规定，未按照规定发布信息的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
-/

/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount71 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset71 (fen : Nat) :
    (amount71 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount71, decide_eq_true_eq] <;> omega

example : (amount71 1 1999999, amount71 1 2000000, amount71 1 10000000, amount71 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市轨道交通运营安全条例»


/- 《北京市轨道交通运营安全条例》
北京市人民代表大会常务委员会 · 施行日 2015-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
-/

namespace LocalLaw.«北京市».«本级».«北京市轨道交通运营安全条例».Extra9

/- 原文
第九条　轨道交通车站、地面线路、高架线路、安全检查点、站前广场和车厢等场所应当安装视频监控系统；通风亭、冷却塔和变电站等部位应当安装视频监控系统，并合理设置防盗报警系统、防护栏或者防护网等物理防护设施。
-/

/- 适用场所与抽象防护义务。所列轨道交通运营场所应依法配置监控，部分所列部位另有防护义务 -/
def railOperatingSiteSecurityDuty (listedRailTransitSite monitoringCompliance additionalProtectionCategory protectionCompliance : Bool) : Bool :=
  listedRailTransitSite && monitoringCompliance && (!additionalProtectionCategory || protectionCompliance)

theorem railOperatingSiteSecurityDutyBoundary :
    railOperatingSiteSecurityDuty true true true true = true ∧ railOperatingSiteSecurityDuty true true true false = false := by decide

example : railOperatingSiteSecurityDuty true true true true = true := by decide
example : railOperatingSiteSecurityDuty true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市轨道交通运营安全条例».Extra9
