import Std

/- 《北京市大气污染防治条例》
国家库镜像公布日 2018-03-30，施行日 2018-03-30
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市大气污染防治条例»

/- 原文 · 第九十一条
第九十一条　违反本条例第二十条第三款规定，有关排污单位拒不执行市人民政府责令停产、限产决定的，市或者区环境保护行政主管部门可以查封排污设施，处一万元以上十万元以下罚款；拒不执行停止工地土石方作业、建筑拆除施工或露天烧烤的应对措施的，由城市管理综合执法部门处一万元以上十万元以下罚款。
拒不执行机动车停驶和禁止燃放烟花爆竹的应对措施的，由公安机关依据有关规定予以处罚。
-/

/-- 1 号「一万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount91 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset91 (fen : Nat) :
    (amount91 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount91 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount91, decide_eq_true_eq] <;> omega

example : (amount91 1 999999, amount91 1 1000000, amount91 1 10000000, amount91 1 10000001) =
    (false, true, true, false) := by decide
example : (amount91 2 999999, amount91 2 1000000, amount91 2 10000000, amount91 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十二条
第九十二条　违反本条例第二十七条规定，向大气排放污染物不符合国家或本市大气污染物排放和控制标准的，由环境保护行政主管部门责令改正或者限制生产、停业整治，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；向大气排放污染物超过排放总量指标的，由环境保护行政主管部门责令停止排污，处十万元以上一百万元以下罚款。
-/

/-- 1 号「十万元以上一百万元以下罚款」、2 号「十万元以上一百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount92 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset92 (fen : Nat) :
    (amount92 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) ∧
    (amount92 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount92, decide_eq_true_eq] <;> omega

example : (amount92 1 9999999, amount92 1 10000000, amount92 1 100000000, amount92 1 100000001) =
    (false, true, true, false) := by decide
example : (amount92 2 9999999, amount92 2 10000000, amount92 2 100000000, amount92 2 100000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十三条
第九十三条　违反本条例第三十条规定，需要配套建设的大气污染防治设施未建成，主体工程正式投入生产或者使用的，由环境保护行政主管部门责令限期改正，处二十万元以上一百万元以下罚款；逾期不改正的，处一百万元以上二百万元以下罚款。
-/

/-- 1 号「二十万元以上一百万元以下罚款」、2 号「一百万元以上二百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount93 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (1000000 * 100 ≤ fen ∧ fen ≤ 2000000 * 100)
  | _ => false

theorem offset93 (fen : Nat) :
    (amount93 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount93 2 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 100000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount93, decide_eq_true_eq] <;> omega

example : (amount93 1 19999999, amount93 1 20000000, amount93 1 100000000, amount93 1 100000001) =
    (false, true, true, false) := by decide
example : (amount93 2 99999999, amount93 2 100000000, amount93 2 200000000, amount93 2 200000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十四条
第九十四条　违反本条例第三十一条规定，不正常使用大气污染防治设施的，由环境保护行政主管部门责令停止违法行为，限期改正，处五千元以上五万元以下罚款。
-/

/-- 1 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount94 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset94 (fen : Nat) :
    (amount94 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount94, decide_eq_true_eq] <;> omega

example : (amount94 1 499999, amount94 1 500000, amount94 1 5000000, amount94 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十五条
第九十五条　违反本条例第三十三条第一款规定，未按照规定设置大气污染物排放口的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
违反本条例第三十三条第二款规定，通过逃避监管的方式排放大气污染物的，由环境保护行政主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
-/

/-- 1 号「二万元以上二十万元以下罚款」、2 号「十万元以上一百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount95 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset95 (fen : Nat) :
    (amount95 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount95 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount95, decide_eq_true_eq] <;> omega

example : (amount95 1 1999999, amount95 1 2000000, amount95 1 20000000, amount95 1 20000001) =
    (false, true, true, false) := by decide
example : (amount95 2 9999999, amount95 2 10000000, amount95 2 100000000, amount95 2 100000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十六条
第九十六条　违反本条例第三十四条第一款规定，未按照规定公布或者保存监测数据的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
违反本条例第三十四条第二款规定，未按照规定设置监测点位或者采样平台的，由环境保护行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount96 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset96 (fen : Nat) :
    (amount96 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount96 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount96, decide_eq_true_eq] <;> omega

example : (amount96 1 1999999, amount96 1 2000000, amount96 1 20000000, amount96 1 20000001) =
    (false, true, true, false) := by decide
example : (amount96 2 999999, amount96 2 1000000, amount96 2 10000000, amount96 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十七条
第九十七条　违反本条例第三十五条规定，未按照规定安装大气污染物排放自动监控设备，或者自动监控设备未稳定运行、数据不准确的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
-/

/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount97 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset97 (fen : Nat) :
    (amount97 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount97, decide_eq_true_eq] <;> omega

example : (amount97 1 1999999, amount97 1 2000000, amount97 1 20000000, amount97 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十八条
第九十八条　违反本条例第四十二条规定，应当取得而未取得排污许可证排放污染物的，由环境保护行政主管部门责令停止排污，处十万元以上一百万元以下罚款；拒不停止排污的，环境保护行政主管部门可以查封排污设施。未按照排污许可证的规定排放污染物的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款。
-/

/-- 1 号「十万元以上一百万元以下罚款」、2 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount98 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset98 (fen : Nat) :
    (amount98 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) ∧
    (amount98 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount98, decide_eq_true_eq] <;> omega

example : (amount98 1 9999999, amount98 1 10000000, amount98 1 100000000, amount98 1 100000001) =
    (false, true, true, false) := by decide
example : (amount98 2 1999999, amount98 2 2000000, amount98 2 20000000, amount98 2 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十九条
第九十九条　违反本条例第四十六条第二款规定，在替代的排放量未削减完成前，建设项目投入生产的，由环境保护行政主管部门责令停止生产，处二万元以上二十万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount99 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset99 (fen : Nat) :
    (amount99 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount99, decide_eq_true_eq] <;> omega

example : (amount99 1 1999999, amount99 1 2000000, amount99 1 20000000, amount99 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百条
第一百条　违反本条例第五十条规定，在禁燃区内新建、扩建燃烧高污染燃料的设施的，或者在规定的期限届满后，继续燃用煤炭、重油、渣油等高污染燃料的，由环境保护行政主管部门没收燃用高污染燃料的设施，组织拆除燃煤供热锅炉，并处二万元以上二十万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount100 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset100 (fen : Nat) :
    (amount100 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount100, decide_eq_true_eq] <;> omega

example : (amount100 1 1999999, amount100 1 2000000, amount100 1 20000000, amount100 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百零一条
第一百零一条　违反本条例第五十一条规定，新建、扩建燃烧煤炭、重油、渣油设施或者燃用煤炭、重油、渣油的工业锅炉、炉窑、发电机组等设施未按照规定停止燃用高污染燃料的，由环境保护行政主管部门没收燃用高污染燃料的设施，组织拆除燃煤供热锅炉，并处二万元以上二十万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount101 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset101 (fen : Nat) :
    (amount101 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount101, decide_eq_true_eq] <;> omega

example : (amount101 1 1999999, amount101 1 2000000, amount101 1 20000000, amount101 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百零三条
第一百零三条　违反本条例第五十三条第一款规定，销售不符合标准的散煤及制品的，由质量技术监督、工商行政管理部门按照职责责令改正，停止销售，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款。
违反本条例第五十三条第三款规定，不使用清洁能源的，由环境保护行政主管部门责令限期改正，处一万元以上十万元以下罚款。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount103 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset103 (fen : Nat) :
    (amount103 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount103, decide_eq_true_eq] <;> omega

example : (amount103 1 999999, amount103 1 1000000, amount103 1 10000000, amount103 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百零五条
第一百零五条　违反本条例第五十六条第一款规定，未在密闭空间或者设备中进行产生含挥发性有机物废气的生产和服务活动或者未按规定安装并使用污染防治设施的，由环境保护行政主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
违反本条例第五十六条第二款规定，未按照本市有关规定安装油气回收装置或者不正常使用的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」、2 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount105 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset105 (fen : Nat) :
    (amount105 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount105 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount105, decide_eq_true_eq] <;> omega

example : (amount105 1 1999999, amount105 1 2000000, amount105 1 20000000, amount105 1 20000001) =
    (false, true, true, false) := by decide
example : (amount105 2 1999999, amount105 2 2000000, amount105 2 20000000, amount105 2 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百零六条
第一百零六条　违反本条例第五十七条规定，未按照规定使用低挥发性有机物含量涂料或者未按照要求记录、保存相关数据和信息、弄虚作假的，由环境保护行政主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
-/

/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount106 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset106 (fen : Nat) :
    (amount106 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount106, decide_eq_true_eq] <;> omega

example : (amount106 1 1999999, amount106 1 2000000, amount106 1 20000000, amount106 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百零七条
第一百零七条　违反本条例第五十八条规定，未采取措施减少物料泄漏或者对泄漏的物料未及时收集处理的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
-/

/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount107 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset107 (fen : Nat) :
    (amount107 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount107, decide_eq_true_eq] <;> omega

example : (amount107 1 1999999, amount107 1 2000000, amount107 1 20000000, amount107 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百零八条
第一百零八条　违反本条例第五十九条第一款规定，未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由环境保护行政主管部门责令限期改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
违反本条例第五十九条第二款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务、干洗、汽修等项目的，由城市管理综合执法部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下罚款。
-/

/-- 1 号「五千元以上五万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount108 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset108 (fen : Nat) :
    (amount108 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount108 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount108, decide_eq_true_eq] <;> omega

example : (amount108 1 499999, amount108 1 500000, amount108 1 5000000, amount108 1 5000001) =
    (false, true, true, false) := by decide
example : (amount108 2 999999, amount108 2 1000000, amount108 2 10000000, amount108 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百零九条
第一百零九条　违反本条例第六十条规定，未安装净化装置或者采取其他措施防止污染周边环境的，由环境保护行政主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount109 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset109 (fen : Nat) :
    (amount109 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount109, decide_eq_true_eq] <;> omega

example : (amount109 1 999999, amount109 1 1000000, amount109 1 10000000, amount109 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百一十条
第一百一十条　违反本条例第六十一条第一款规定，露天焚烧秸秆、树叶、枯草的，由城市管理综合执法部门责令改正，可以处五百元以上二千元以下罚款；露天焚烧垃圾、电子废物、油毡、橡胶、塑料、皮革、沥青的，由城市管理综合执法部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
违反本条例第六十一条第二款规定，在政府划定的禁止范围内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理综合执法部门责令改正，没收烧烤工具和违法所得，处五百元以上二万元以下罚款。
-/

/-- 1 号「五百元以上二千元以下罚款」、2 号「一万元以上十万元以下罚款」、3 号「五百元以上二千元以下罚款」、4 号「五百元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount110 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | 4 => decide (500 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset110 (fen : Nat) :
    (amount110 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) ∧
    (amount110 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount110 3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) ∧
    (amount110 4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount110, decide_eq_true_eq] <;> omega

example : (amount110 1 49999, amount110 1 50000, amount110 1 200000, amount110 1 200001) =
    (false, true, true, false) := by decide
example : (amount110 2 999999, amount110 2 1000000, amount110 2 10000000, amount110 2 10000001) =
    (false, true, true, false) := by decide
example : (amount110 3 49999, amount110 3 50000, amount110 3 200000, amount110 3 200001) =
    (false, true, true, false) := by decide
example : (amount110 4 49999, amount110 4 50000, amount110 4 2000000, amount110 4 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百一十二条
第一百一十二条　违反本条例第六十六条第一款规定，在用机动车排放污染物超过规定排放标准的，由环境保护行政主管部门责令改正，对机动车所有者或者使用者处三百元以上三千元以下罚款；逾期未进行机动车排放污染定期检测的，由环境保护行政主管部门责令改正，每超过一个检测周期处五百元罚款。
机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
-/

/-- 1 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount112 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset112 (fen : Nat) :
    (amount112 1 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  all_goals simp only [amount112, decide_eq_true_eq] <;> omega

example : (amount112 1 29999, amount112 1 30000, amount112 1 300000, amount112 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百一十三条
第一百一十三条　违反本条例第六十八条第一款规定，检验机构未按照规定进行检测的，由环境保护行政主管部门责令停止违法行为，限期改正，处五千元以上五万元以下罚款；情节严重的，由负责资质认定的部门取消其检验资格。
-/

/-- 1 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount113 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset113 (fen : Nat) :
    (amount113 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount113, decide_eq_true_eq] <;> omega

example : (amount113 1 499999, amount113 1 500000, amount113 1 5000000, amount113 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百一十四条
第一百一十四条　违反本条例第六十九条第一款规定，机动车和非道路移动机械所有者或者使用人拆除、闲置或者擅自更改排放污染控制装置的，由环境保护行政主管部门责令改正，处五千元以上一万元以下罚款。
违反本条例第六十九条第二款规定，机动车所有者或者使用者在车载排放诊断系统报警后，未对机动车进行维修，车辆行驶超过二百公里的，由环境保护行政主管部门处三百元罚款。
-/

/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount114 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset114 (fen : Nat) :
    (amount114 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount114, decide_eq_true_eq] <;> omega

example : (amount114 1 499999, amount114 1 500000, amount114 1 1000000, amount114 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百一十六条
第一百一十六条　违反本条例第七十四条第二款规定，在禁止区域内使用高排放非道路移动机械的，由环境保护行政主管部门责令停止违法行为，处五万元以上十万元以下罚款。
-/

/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount116 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset116 (fen : Nat) :
    (amount116 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount116, decide_eq_true_eq] <;> omega

example : (amount116 1 4999999, amount116 1 5000000, amount116 1 10000000, amount116 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百一十七条
第一百一十七条　违反本条例第七十八条规定，销售不符合国家或本市标准的车用燃料的，由工商行政主管部门责令停止销售，没收违法销售的产品，有违法所得的，没收违法所得，处违法销售金额一倍以上三倍以下的罚款；销售的车用油品不符合国家或本市车用油品清净性规定的，由环境保护行政主管部门责令限期改正违法行为，处一万元以上十万元以下罚款；情节严重的，由市商务行政主管部门吊销其经营资质。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount117 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset117 (fen : Nat) :
    (amount117 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount117, decide_eq_true_eq] <;> omega

example : (amount117 1 999999, amount117 1 1000000, amount117 1 10000000, amount117 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百一十九条
第一百一十九条　违反本条例第八十一条第一款规定的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount119 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset119 (fen : Nat) :
    (amount119 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount119, decide_eq_true_eq] <;> omega

example : (amount119 1 999999, amount119 1 1000000, amount119 1 10000000, amount119 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百二十条
第一百二十条　违反本条例第八十二条规定的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款；其中，对工业企业，由环境保护行政主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
-/

/-- 1 号「一万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount120 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset120 (fen : Nat) :
    (amount120 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount120 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount120, decide_eq_true_eq] <;> omega

example : (amount120 1 999999, amount120 1 1000000, amount120 1 10000000, amount120 1 10000001) =
    (false, true, true, false) := by decide
example : (amount120 2 999999, amount120 2 1000000, amount120 2 10000000, amount120 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百二十一条
第一百二十一条　违反本条例第八十三条规定的，由城市管理综合执法部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
-/

/-- 1 号「二千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount121 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset121 (fen : Nat) :
    (amount121 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  all_goals simp only [amount121, decide_eq_true_eq] <;> omega

example : (amount121 1 199999, amount121 1 200000, amount121 1 2000000, amount121 1 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百二十二条
第一百二十二条　违反本条例第八十四条规定的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount122 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset122 (fen : Nat) :
    (amount122 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount122, decide_eq_true_eq] <;> omega

example : (amount122 1 999999, amount122 1 1000000, amount122 1 10000000, amount122 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百二十三条
第一百二十三条　违反本条例第八十七条规定，在矿产资源开采过程中未采取措施防治扬尘污染的，由环境保护行政主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount123 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset123 (fen : Nat) :
    (amount123 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount123, decide_eq_true_eq] <;> omega

example : (amount123 1 999999, amount123 1 1000000, amount123 1 10000000, amount123 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百二十四条
第一百二十四条　违反本条例第八十八条第一款规定的，由住房城乡建设行政主管部门责令限期改正，处二万元以上二十万元以下罚款；逾期未改正的，责令停工整顿。
违反本条例第八十八条第二款规定，新建、扩建混凝土搅拌站的，由市住房城乡建设行政主管部门责令关闭；不符合环境治理规划的已建成企业在规定期限内未关闭的，由市住房城乡建设行政主管部门关闭，处五万元以上二十万元以下罚款。
-/

/-- 1 号「二万元以上二十万元以下罚款」、2 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount124 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset124 (fen : Nat) :
    (amount124 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount124 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount124, decide_eq_true_eq] <;> omega

example : (amount124 1 1999999, amount124 1 2000000, amount124 1 20000000, amount124 1 20000001) =
    (false, true, true, false) := by decide
example : (amount124 2 4999999, amount124 2 5000000, amount124 2 20000000, amount124 2 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市大气污染防治条例»
