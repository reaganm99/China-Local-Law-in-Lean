import Std

/- 《北京市河湖保护管理条例》
国家库镜像公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市河湖保护管理条例»

/- 原文 · 第三十八条
第三十八条　违反本条例第十九条规定，由水行政主管部门责令停止违法行为，排除阻碍或者采取其他补救措施，有第（一）项规定行为的，处一万元以上五万元以下罚款；有其他项规定行为的，可以处五万元以下罚款，有违法所得的，没收违法所得。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 999999, amount38 1 1000000, amount38 1 5000000, amount38 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十九条
第三十九条　违反本条例第二十条规定，未经水行政主管部门批准，擅自在河湖管理范围、保护范围内从事以下活动的，由水行政主管部门按照管辖权限责令停止违法行为，限期补办行政许可手续，并按以下规定予以处罚；逾期未能取得行政许可手续的，责令限期恢复原状，赔偿损失或者采取补救措施。逾期不恢复原状的，按程序依法强制清除，所需费用由当事人承担：
（一）围河、挖筑鱼塘、挖坑开槽、勘探或者设立线杆、线塔、无线通信塔、标识，或者建设临时性建筑物、构筑物的，处一万元以上五万元以下的罚款；
（二）设置固定停车场所的，处五万元以下的罚款；
（三）修路，或者修建园林小品、管理房及其附属设施的，处一万元以上十万元以下的罚款；
（四）取土、开采地下资源、进行考古发掘的，可以处一万元以上五万元以下的罚款；
（五）河道改线、开挖人工湖泊的，处一万元以上五万元以下的罚款；
（六）爆破、打井、挖窖、挖取沙土、堆放物料的，依照水、防洪、水污染防治、水土保持等法律、法规的有关规定进行处罚。
-/

/-- 1 号「一万元以上五万元以下的罚款」、2 号「一万元以上十万元以下的罚款」、3 号「一万元以上五万元以下的罚款」、4 号「一万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 4 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount39 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount39 3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount39 4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 999999, amount39 1 1000000, amount39 1 5000000, amount39 1 5000001) =
    (false, true, true, false) := by decide
example : (amount39 2 999999, amount39 2 1000000, amount39 2 10000000, amount39 2 10000001) =
    (false, true, true, false) := by decide
example : (amount39 3 999999, amount39 3 1000000, amount39 3 5000000, amount39 3 5000001) =
    (false, true, true, false) := by decide
example : (amount39 4 999999, amount39 4 1000000, amount39 4 5000000, amount39 4 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十条
第四十条　违反本条例第二十一条规定，建设单位的工程建设方案未经水行政主管部门同意擅自开工的，由水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
建设单位未按照经批准的工程建设方案修建工程设施，影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪，但尚可采取补救措施的，责令限期采取补救措施；逾期不采取补救措施或者未达到要求的，由水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
-/

/-- 1 号「一万元以上十万元以下的罚款」、2 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount40 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 999999, amount40 1 1000000, amount40 1 10000000, amount40 1 10000001) =
    (false, true, true, false) := by decide
example : (amount40 2 999999, amount40 2 1000000, amount40 2 10000000, amount40 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十一条
第四十一条　违反本条例第二十三条规定，非河湖工程及相关设施不符合河湖保护管理标准规范，且产权单位或者管理单位未按规定及时改正的，由水行政主管部门按照管辖权限责令限期改正或者采取补救措施，可以处一万元以上十万元以下的罚款。
-/

/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 999999, amount41 1 1000000, amount41 1 10000000, amount41 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十二条
第四十二条　违反本条例第二十四条规定，毁坏或者拆除保护名录中的河道、水域和水工建筑物、构筑物、遗址的，由水行政主管部门按照管辖权限责令其停止违法行为，限期恢复原状，处十万元以上五十万元以下的罚款。
-/

/-- 1 号「十万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount42 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset42 (fen : Nat) :
    (amount42 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount42, decide_eq_true_eq] <;> omega

example : (amount42 1 9999999, amount42 1 10000000, amount42 1 50000000, amount42 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十三条
第四十三条　违反本条例第二十八条第一款规定，未经水行政主管部门批准，擅自在河湖管理范围内新建、改建或者扩大排水口的，由水行政主管部门按照管辖权限责令停止违法行为，限期恢复原状，处五万元以上十万元以下的罚款。
-/

/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount43 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset43 (fen : Nat) :
    (amount43 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount43, decide_eq_true_eq] <;> omega

example : (amount43 1 4999999, amount43 1 5000000, amount43 1 10000000, amount43 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十四条
第四十四条　违反本条例第三十一条第一款规定，开展水上旅游项目或者其他利用活动时使用以柴油、汽油为动力的游船的，由水行政主管部门按照管辖权限责令停止违法行为，限期改正，处八千元以上八万元以下的罚款；造成损失的，依法赔偿损失或者采取补救措施。
违反本条例第三十一条第二款规定，未经批准擅自进行开发利用活动的，由水行政主管部门按照管辖权限责令停止违法行为，限期改正，处二万元以上十万元以下的罚款。
-/

/-- 1 号「八千元以上八万元以下的罚款」、2 号「二万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (8000 * 100 ≤ fen ∧ fen ≤ 80000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 800000 ≤ fen ∧ fen - 800000 ≤ 7200000) ∧
    (amount44 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 799999, amount44 1 800000, amount44 1 8000000, amount44 1 8000001) =
    (false, true, true, false) := by decide
example : (amount44 2 1999999, amount44 2 2000000, amount44 2 10000000, amount44 2 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市河湖保护管理条例»
