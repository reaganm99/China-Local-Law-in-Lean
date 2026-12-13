import Std

/- 《北京市生活垃圾管理条例》
国家库镜像公布日 2020-09-25，施行日 2020-09-25
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市生活垃圾管理条例»

/- 原文 · 第六十六条
第六十六条　违反本条例第二十六条第一款规定，超市、商场、集贸市场等商品零售场所使用超薄塑料袋的，由市场监督管理部门责令立即改正，处一万元以上五万元以下罚款；再次违反规定的，处五万元以上十万元以下罚款。
违反本条例第二十六条第二款规定，餐饮经营者、餐饮配送服务提供者或者旅馆经营单位主动向消费者提供一次性用品的，由城市管理综合执法部门责令立即改正，处五千元以上一万元以下罚款；再次违反规定的，处一万元以上五万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「五千元以上一万元以下罚款」、4 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 4 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount66 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount66 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount66 4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 999999, amount66 1 1000000, amount66 1 5000000, amount66 1 5000001) =
    (false, true, true, false) := by decide
example : (amount66 2 4999999, amount66 2 5000000, amount66 2 10000000, amount66 2 10000001) =
    (false, true, true, false) := by decide
example : (amount66 3 499999, amount66 3 500000, amount66 3 1000000, amount66 3 1000001) =
    (false, true, true, false) := by decide
example : (amount66 4 999999, amount66 4 1000000, amount66 4 5000000, amount66 4 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十七条
第六十七条　违反本条例第三十二条规定，再生资源回收经营者未分类贮存物品的，由区城市管理综合执法部门责令限期改正，处一千元以上五千元以下罚款；再次违反规定的，处五千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上五千元以下罚款」、2 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount67 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 99999, amount67 1 100000, amount67 1 500000, amount67 1 500001) =
    (false, true, true, false) := by decide
example : (amount67 2 499999, amount67 2 500000, amount67 2 1000000, amount67 2 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十八条
第六十八条　单位违反本条例第三十四条第一款规定，由城市管理综合执法部门责令立即改正，情节严重的，处五万元以上五十万元以下罚款。
个人违反本条例第三十四条规定，由生活垃圾分类管理责任人进行劝阻；对拒不听从劝阻的，生活垃圾分类管理责任人应当向城市管理综合执法部门报告，由城市管理综合执法部门给予书面警告；再次违反规定的，处五十元以上二百元以下罚款。
依据前款规定应当受到处罚的个人，自愿参加生活垃圾分类等社区服务活动的，不予行政处罚。
-/

/-- 1 号「五万元以上五十万元以下罚款」、2 号「五十元以上二百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount68 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (50 * 100 ≤ fen ∧ fen ≤ 200 * 100)
  | _ => false

theorem offset68 (fen : Nat) :
    (amount68 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) ∧
    (amount68 2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount68, decide_eq_true_eq] <;> omega

example : (amount68 1 4999999, amount68 1 5000000, amount68 1 50000000, amount68 1 50000001) =
    (false, true, true, false) := by decide
example : (amount68 2 4999, amount68 2 5000, amount68 2 20000, amount68 2 20001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十九条
第六十九条　生活垃圾分类管理责任人违反本条例第三十六条第一款第（一）项、第（二）项、第（三）项、第（四）项、第（六）项规定的，由城市管理综合执法部门责令立即改正，处三千元以上三万元以下罚款。
违反本条例第三十六条第一款第（五）项规定，生活垃圾分类管理责任人将生活垃圾交由未经许可或者备案的企业和个人进行处置的，由城市管理综合执法部门责令立即改正，处一万元以上十万元以下罚款。
-/

/-- 1 号「三千元以上三万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) ∧
    (amount69 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 299999, amount69 1 300000, amount69 1 3000000, amount69 1 3000001) =
    (false, true, true, false) := by decide
example : (amount69 2 999999, amount69 2 1000000, amount69 2 10000000, amount69 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十条
第七十条　违反本条例第三十八条第一款规定，生活垃圾分类管理责任人未办理生活垃圾排放登记或者登记信息虚假的，由城市管理综合执法部门责令立即改正，处一千元以上五千元以下罚款。
违反本条例第三十八条第二款规定，生活垃圾分类管理责任人未建立生活垃圾管理台账，或者不如实记录责任范围内生活垃圾排放情况的，由城市管理综合执法部门责令立即改正，处一千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上五千元以下罚款」、2 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount70 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset70 (fen : Nat) :
    (amount70 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount70 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount70, decide_eq_true_eq] <;> omega

example : (amount70 1 99999, amount70 1 100000, amount70 1 500000, amount70 1 500001) =
    (false, true, true, false) := by decide
example : (amount70 2 99999, amount70 2 100000, amount70 2 1000000, amount70 2 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十一条
第七十一条　生活垃圾收集、运输单位违反本条例第四十五条第一款第（一）项规定的，由城市管理综合执法部门责令限期改正，处一万元以上三万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾收集、运输经营许可证。
生活垃圾收集、运输单位违反本条例第四十五条第一款第（二）项规定的，由城市管理综合执法部门责令清除，处五万元以上五十万元以下罚款，没收违法所得；情节严重的，由城市管理综合执法部门吊销生活垃圾收集、运输经营许可证。
生活垃圾收集、运输单位违反本条例第四十五条第一款第（三）项规定的，由城市管理综合执法部门责令限期改正，处一千元以上一万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾收集、运输经营许可证。
-/

/-- 1 号「一万元以上三万元以下罚款」、2 号「五万元以上五十万元以下罚款」、3 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount71 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset71 (fen : Nat) :
    (amount71 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount71 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) ∧
    (amount71 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount71, decide_eq_true_eq] <;> omega

example : (amount71 1 999999, amount71 1 1000000, amount71 1 3000000, amount71 1 3000001) =
    (false, true, true, false) := by decide
example : (amount71 2 4999999, amount71 2 5000000, amount71 2 50000000, amount71 2 50000001) =
    (false, true, true, false) := by decide
example : (amount71 3 99999, amount71 3 100000, amount71 3 1000000, amount71 3 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十二条
第七十二条　违反本条例第四十六条第一款规定，生活垃圾集中转运、处理设施未按照要求接收生活垃圾，或者未进行分类处理的，由城市管理综合执法部门责令限期改正，处五万元以上十万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾处理经营许可证或者渣土消纳场所许可证。
-/

/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount72 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset72 (fen : Nat) :
    (amount72 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount72, decide_eq_true_eq] <;> omega

example : (amount72 1 4999999, amount72 1 5000000, amount72 1 10000000, amount72 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十三条
第七十三条　建设工程的建设单位、拆除工程的承担单位违反本条例第四十七条第一款规定处理建筑垃圾的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount73 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset73 (fen : Nat) :
    (amount73 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount73, decide_eq_true_eq] <;> omega

example : (amount73 1 999999, amount73 1 1000000, amount73 1 10000000, amount73 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十四条
第七十四条　餐饮服务单位违反本条例第四十八条第二款规定收集、处理厨余垃圾的，由城市管理综合执法部门处十万元以上一百万元以下罚款，没收违法所得。
违反本条例第四十八条第三款规定，使用未经无害化处理的厨余垃圾饲养畜禽，或者生产、销售、使用以厨余废弃食用油脂为原料的食用油的，由农业农村、市场监督管理等部门依据各自职责依法予以查处；构成犯罪的，依法追究刑事责任。
无资质的单位和个人违反本条例第四十八条第三款规定收集、运输厨余垃圾的，由城市管理综合执法部门暂扣其车辆，没收违法收运的厨余垃圾及其容器，处一万元以上十万元以下罚款。违反道路交通安全法律、法规关于道路通行规定，上道路行驶的车辆，由公安机关交通管理部门依法予以查处。
-/

/-- 1 号「十万元以上一百万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount74 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset74 (fen : Nat) :
    (amount74 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) ∧
    (amount74 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount74, decide_eq_true_eq] <;> omega

example : (amount74 1 9999999, amount74 1 10000000, amount74 1 100000000, amount74 1 100000001) =
    (false, true, true, false) := by decide
example : (amount74 2 999999, amount74 2 1000000, amount74 2 10000000, amount74 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十五条
第七十五条　违反本条例第五十二条第一款第（一）项、第（二）项规定的，由城市管理综合执法部门责令生活垃圾集中转运、处理设施的运行管理单位限期改正，处三万元以上十万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾处理经营许可证；由于排放未达到标准，给单位和个人造成损失的，应当依法进行赔偿。
违反本条例第五十二条第一款第（三）项、第（四）项、第（六）项规定的，由城市管理综合执法部门责令生活垃圾集中转运、处理设施的运行管理单位限期改正，处十万元以上一百万元以下罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
违反本条例第五十二条第一款第（五）项规定的，由城市管理综合执法部门责令生活垃圾集中转运、处理设施的运行管理单位限期改正，处一千元以上一万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾处理经营许可证。
违反本条例第五十二条第一款第（七）项规定的，由城市管理综合执法部门责令生活垃圾集中转运、处理设施的运行管理单位立即改正，处二千元罚款；拒不改正的，处五千元以上三万元以下罚款。
-/

/-- 1 号「三万元以上十万元以下罚款」、2 号「十万元以上一百万元以下罚款」、3 号「一千元以上一万元以下罚款」、4 号「五千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount75 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 4 => decide (5000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset75 (fen : Nat) :
    (amount75 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) ∧
    (amount75 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) ∧
    (amount75 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount75 4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount75, decide_eq_true_eq] <;> omega

example : (amount75 1 2999999, amount75 1 3000000, amount75 1 10000000, amount75 1 10000001) =
    (false, true, true, false) := by decide
example : (amount75 2 9999999, amount75 2 10000000, amount75 2 100000000, amount75 2 100000001) =
    (false, true, true, false) := by decide
example : (amount75 3 99999, amount75 3 100000, amount75 3 1000000, amount75 3 1000001) =
    (false, true, true, false) := by decide
example : (amount75 4 499999, amount75 4 500000, amount75 4 3000000, amount75 4 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市生活垃圾管理条例»


/- 《北京市生活垃圾管理条例》
北京市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-09-25
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
-/

namespace LocalLaw.«北京市».«本级».«北京市生活垃圾管理条例».Extra17

/- 原文
第十七条　本市对生活垃圾集中转运、处理设施建设、运行及周边环境保护建设，给予资金、土地等方面的支持与保障。
-/

/- 集中转运处理设施及周边保护保障。对集中转运处理设施建设运行及周边环境保护建设给予财政和用地等保障 -/
def municipalHouseholdWasteFacilitySupport (coveredWasteFacilityOrNearbyEnvironmentalProject construction operations fundingSupport landSupport : Bool) : Bool :=
  coveredWasteFacilityOrNearbyEnvironmentalProject && (construction || operations) && (fundingSupport || landSupport)

theorem municipalHouseholdWasteFacilitySupportBoundary :
    municipalHouseholdWasteFacilitySupport true true true true true = true ∧ municipalHouseholdWasteFacilitySupport false true true true true = false := by decide

example : municipalHouseholdWasteFacilitySupport true true true true true = true := by decide
example : municipalHouseholdWasteFacilitySupport false true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市生活垃圾管理条例».Extra17
