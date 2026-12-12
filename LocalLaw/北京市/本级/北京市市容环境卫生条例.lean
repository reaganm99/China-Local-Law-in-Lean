import Std

/- 《北京市市容环境卫生条例》
国家库镜像公布日 2021-09-24，施行日 2021-09-24
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市市容环境卫生条例»

/- 原文 · 第二十四条
第二十四条　市容环境卫生责任区的具体范围和责任要求，由区城市管理部门书面告知责任人。
市容环境卫生责任人应当按照规定的要求履行维护市容环境卫生责任。违反规定的，责令改正，并处二百元以上一千元以下罚款。
-/

/-- 1 号「二百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount24 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset24 (fen : Nat) :
    (amount24 1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000) := by
  all_goals simp only [amount24, decide_eq_true_eq] <;> omega

example : (amount24 1 19999, amount24 1 20000, amount24 1 100000, amount24 1 100001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十六条
第二十六条　建筑物、构筑物的容貌应当符合以下规定：
（一）建筑物、构筑物的体量、造型、色调和风格应当与周围景观相协调。
（二）不得擅自改变建筑物原设计风格、色调。
（三）不得擅自在临街的建筑物上插挂彩旗、加装灯饰以及其他装饰物。
（四）建筑物、构筑物外立面应当保持整洁和完好，并按照本市有关规定定期粉刷、修饰。
（五）建筑物顶部、外走廊等应当保持整洁、无堆物堆料；主要街道两侧和重点地区的建筑物的顶部、阳台外和窗外不得设置不符合容貌景观标准的设施，不得吊挂、晾晒和摆放物品，平台、阳台内堆放的物品不得超出护栏的高度，并保持整洁。主要街道和重点地区的范围由市人民政府确定并公布。
（六）新建、改建建筑物，应当按照设计标准统一设置阳台和窗户的护栏、空调设备托架、公用电视接收系统等设施；现有建筑物设置的护栏、空调设备托架、公用电视接收系统等设施没有达到要求的，应当逐步改装或者拆除。
违反前款第（三）项、第（五）项规定的，责令限期改正；逾期不改正的，强制拆除或者清除，并可处五十元以上五百元以下罚款。违反前款第（四）项规定的，由区人民政府责令限期改正；逾期不改正的，委托专业企业按照规定代为粉刷、修饰，所需费用由责任人承担；对不支付费用的，可以依法申请人民法院执行。
-/

/-- 1 号「五十元以上五百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount26 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset26 (fen : Nat) :
    (amount26 1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000) := by
  all_goals simp only [amount26, decide_eq_true_eq] <;> omega

example : (amount26 1 4999, amount26 1 5000, amount26 1 50000, amount26 1 50001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十七条
第二十七条　对未经批准建设的影响市容的建筑物、构筑物或者其他设施，由城市管理综合执法部门责令限期拆除；逾期未拆除的，经市或者区人民政府批准后，予以强制拆除，并可对建筑物按照建筑面积处每平方米三百元以上三千元以下罚款，可对构筑物、其他设施处工程造价一倍的罚款。
对未经批准正在建设的影响市容的建筑物、构筑物或者其他设施，城市管理综合执法部门可以查封、暂扣其施工工具和设备，并依照前款规定予以处理。
未经批准建设的影响市容的建筑物、构筑物或者其他设施，无法确定其所有人和管理人的，城市管理综合执法部门应当在公共媒体以及建筑物、构筑物或者其他设施的所在地发布公告，督促所有权人或者管理人改正违法行为。公告期间不得少于十五日。公告期间届满，未改正违法行为的，由城市管理综合执法部门报经市或者区人民政府批准后予以强制拆除。
对未经批准建设的影响市容的建筑物、构筑物或者其他设施，供水、供电、供气、供热等企业不得提供服务；从事经营活动的，有关主管部门不得办理相关证照。对参与建设的工程设计单位和施工单位，由规划自然资源、住房和城乡建设主管部门依照有关规定予以处理。
-/

/-- 1 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount27 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset27 (fen : Nat) :
    (amount27 1 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  all_goals simp only [amount27, decide_eq_true_eq] <;> omega

example : (amount27 1 29999, amount27 1 30000, amount27 1 300000, amount27 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十一条
第三十一条　在道路上设置的井盖、雨箅，应当保持完好。出现损坏、丢失、移位的，所有权人或者维护管理单位应当立即采取设置警示标志、护栏等临时防护措施并及时维修、更换。
违反前款规定的，责令改正，并可处二百元以上二千元以下罚款。公路范围内违法行为的行政处罚由交通行政管理部门依法负责实施。
-/

/-- 1 号「二百元以上二千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount31 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset31 (fen : Nat) :
    (amount31 1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000) := by
  all_goals simp only [amount31, decide_eq_true_eq] <;> omega

example : (amount31 1 19999, amount31 1 20000, amount31 1 200000, amount31 1 200001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十四条
第三十四条　在道路及其他公共场所设置的交通、电信、邮政、电力、环境卫生等各类设施，应当保持完好和整洁美观。出现破旧、污损或者丢失的，所有权人或者维护单位应当及时维修、更换、清洗或者补设。违反规定的，责令限期改正，并可处五百元以上五千元以下罚款。
-/

/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount34 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset34 (fen : Nat) :
    (amount34 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount34, decide_eq_true_eq] <;> omega

example : (amount34 1 49999, amount34 1 50000, amount34 1 500000, amount34 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十五条
第三十五条　任何单位和个人不得擅自占用城市道路、人行过街桥、人行地下过街通道及其他公共场所堆物堆料、摆摊设点，影响市容环境卫生。
经批准临时占用城市道路、广场等公共场所举办文化、商业等活动的，应当保持公共场所整洁，举办单位应当按照要求设置环境卫生设施，及时清除产生的垃圾等废弃物；举办活动结束，应当及时清除设置的设施。
临街的商业、饮食业等行业的经营者不得超出门、窗进行店外经营。
机动车、非机动车辆应当按照规定停放。
违反第一款规定的，责令改正，没收违法所得和非法财物，并可处五百元以上五千元以下的罚款；对在城市道路及其他公共场所堆放的影响市容的物品无法确认其所有人和管理人的，城市管理综合执法部门应当在公共媒体以及物品所在地发布公告，督促物品所有人或者管理人履行责任。公告期间不得少于七日。公告期间届满无人认领的，城市管理综合执法部门可以对违法堆放的物品予以清除。违反第二款规定的，责令改正，并可处一千元以上一万元以下罚款。违反第三款规定的，责令改正，并可处三百元以上三千元以下罚款。
-/

/-- 1 号「五百元以上五千元以下的罚款」、2 号「一千元以上一万元以下罚款」、3 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 3 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount35 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount35 3 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 49999, amount35 1 50000, amount35 1 500000, amount35 1 500001) =
    (false, true, true, false) := by decide
example : (amount35 2 99999, amount35 2 100000, amount35 2 1000000, amount35 2 1000001) =
    (false, true, true, false) := by decide
example : (amount35 3 29999, amount35 3 30000, amount35 3 300000, amount35 3 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十六条
第三十六条　禁止在城市道路及其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物或者吊挂物品。
违反前款规定的，责令改正，并可处二十元以上五十元以下罚款。公路范围内违法行为的行政处罚由交通行政管理部门依法负责实施。
-/

/-- 1 号「二十元以上五十元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20 * 100 ≤ fen ∧ fen ≤ 50 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 1999, amount36 1 2000, amount36 1 5000, amount36 1 5001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十八条
第三十八条　本市对户外广告设施实行统一规划。户外广告应当按照设置专业规划的规定进行设置，并应当符合户外广告设施安全技术标准。
违反规定的，由城市管理综合执法部门责令限期拆除，逾期未拆除的，强制拆除，并可处一万元以上十万元以下罚款。无法确定其所有人和管理人的，城市管理综合执法部门应当在公共媒体以及户外广告的所在地发布公告，督促所有权人或者管理人改正违法行为。公告期间不得少于十五日。公告期间届满，未改正违法行为的，由城市管理综合执法部门予以强制拆除。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 999999, amount38 1 1000000, amount38 1 10000000, amount38 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十九条
第三十九条　机关、团体、部队、院校、企事业单位和其他组织及个体工商户的名称、字号、标志等牌匾标识，应当按照本市牌匾标识设置规范规定的位置、体量、数量等要求进行设置，与周围景观相协调。违反规定的，由城市管理综合执法部门责令限期改正，逾期不改正的，予以强制拆除，并可处五百元以上五千元以下罚款。
牌匾标识的设置应当牢固安全、整洁美观，照明和显亮设施功能完好，不断亮、不残损。牌匾标识画面污损、字体残缺、灯光显示不完整等影响市容的，应当及时维修或者更换。违反规定的，责令停止使用，限期修复，并可处五百元以上五千元以下罚款。
-/

/-- 1 号「五百元以上五千元以下罚款」、2 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount39 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 49999, amount39 1 50000, amount39 1 500000, amount39 1 500001) =
    (false, true, true, false) := by decide
example : (amount39 2 49999, amount39 2 50000, amount39 2 500000, amount39 2 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十一条
第四十一条　任何人不得擅自在公共场所散发、悬挂、张贴宣传品、广告，不得在建筑物、构筑物等处刻画、涂写、喷涂标语及宣传品、广告。违反规定的，责令清除，没收非法财物和违法所得，并处一百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款。
擅自利用或者组织张贴、涂写、刻画、喷涂、散发标语、宣传品和广告进行宣传的，没收非法财物和违法所得，并处一万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。
-/

/-- 1 号「一百元以上一千元以下罚款」、2 号「一千元以上一万元以下罚款」、3 号「一万元以上十万元以下罚款」、4 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 3 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 4 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000) ∧
    (amount41 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount41 3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount41 4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 9999, amount41 1 10000, amount41 1 100000, amount41 1 100001) =
    (false, true, true, false) := by decide
example : (amount41 2 99999, amount41 2 100000, amount41 2 1000000, amount41 2 1000001) =
    (false, true, true, false) := by decide
example : (amount41 3 999999, amount41 3 1000000, amount41 3 10000000, amount41 3 10000001) =
    (false, true, true, false) := by decide
example : (amount41 4 9999999, amount41 4 10000000, amount41 4 50000000, amount41 4 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十三条
第四十三条　本市夜景照明规划区域内的建筑物、构筑物、道路、广场、绿地等，应当按照规划要求建设夜景照明设施。
夜景照明建设方案，应当按照规定经区城市管理部门审核同意后，方可实施。
本市对夜景照明设施实行供用电优惠政策，鼓励夜景照明设施的建设和开启。
违反第一款、第二款规定，未按照规划要求建设夜景照明设施、夜景照明建设方案未经行政许可或者夜景照明设施未按照许可要求进行设置的，责令限期改正，逾期不改正的，处五百元以上五千元以下罚款。
-/

/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount43 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset43 (fen : Nat) :
    (amount43 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount43, decide_eq_true_eq] <;> omega

example : (amount43 1 49999, amount43 1 50000, amount43 1 500000, amount43 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十四条
第四十四条　夜景照明和路灯照明的设置单位或者管理单位应当加强照明设施的维护管理，做到整洁美观、使用安全，并达到规定的标准和要求。
夜景照明和路灯照明设施损坏、断亮的，应当及时维修或者更换。夜景照明和路灯照明的设置单位或者管理单位应当按照规定开闭夜景照明和路灯照明设施。违反规定的，责令限期改正；逾期不改正的，可处五百元以上一千元以下罚款。
-/

/-- 1 号「五百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000) := by
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 49999, amount44 1 50000, amount44 1 100000, amount44 1 100001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十五条
第四十五条　道路及其他公共场所的专业清扫保洁责任单位应当按照作业规范和环境卫生标准要求，定时清扫，及时保洁。违反规定的，责令改正，并可处一百元以上一千元以下罚款。
-/

/-- 1 号「一百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 9999, amount45 1 10000, amount45 1 100000, amount45 1 100001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十六条
第四十六条　城镇地区内新建、改建、扩建建设工程应当按照规定设置围挡、临时厕所和垃圾收集设施。建设工程施工或者拆除作业期间，应当采取措施防止尘土飞扬、污水流溢；产生的建筑垃圾应当日产日清；对需要回填的土方，应当进行苫盖。建设工程竣工后，施工单位或者建设单位应当及时清除弃物弃料和围挡、临时厕所、垃圾收集设施及其他临时建筑设施。违反规定的，责令限期改正，并处二千元以上二万元以下罚款。
-/

/-- 1 号「二千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 199999, amount46 1 200000, amount46 1 2000000, amount46 1 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十七条
第四十七条　维修、清疏排水管道、沟渠，维修、更换路灯、电线杆及其他公共设施所产生的废弃物，作业单位应当按照规定及时清除，不得乱堆乱放。违反规定的，责令限期清理，并可处五百元以上五千元以下罚款。
-/

/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 49999, amount47 1 50000, amount47 1 500000, amount47 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十八条
第四十八条　城市绿地管理养护单位应当保持绿地整洁。在道路两侧栽培、修剪树木或者花卉等作业所产生的枝叶、泥土，作业单位应当及时清除，不得乱堆乱放。违反规定的，责令限期改正，并可处五百元以上五千元以下罚款。
-/

/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 49999, amount48 1 50000, amount48 1 500000, amount48 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十条
第五十条　不得占用道路、绿地等公共场所从事车辆清洗、维修等业务。
进行车辆清洗、维修的，应当保持场所整洁，采取措施防止污水流溢、废弃物向外散落。
违反第一款、第二款规定的，责令改正，并处五十元以上三百元以下罚款；情节严重的，处三百元以上三千元以下罚款。
-/

/-- 1 号「五十元以上三百元以下罚款」、2 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50 * 100 ≤ fen ∧ fen ≤ 300 * 100)
  | 2 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000) ∧
    (amount50 2 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 4999, amount50 1 5000, amount50 1 30000, amount50 1 30001) =
    (false, true, true, false) := by decide
example : (amount50 2 29999, amount50 2 30000, amount50 2 300000, amount50 2 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十一条
第五十一条　收购废旧物品的经营者应当保持收购场所整洁，不得乱堆乱放、焚烧废旧物品。废旧物品存储场所的经营者应当对收购废旧物品采取围挡、遮盖等措施，不得污染周围环境。违反规定的，责令限期改正，并处三百元以上三千元以下罚款。
-/

/-- 1 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 29999, amount51 1 30000, amount51 1 300000, amount51 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十三条
第五十三条　禁止在城镇地区饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜；因教学、科研以及其他特殊需要饲养的，按照有关规定执行。违反规定的，责令限期改正，并可按照每只（头）处二十元以上五十元以下罚款。
禁止在居民住宅楼房的顶部、阳台外和窗外搭建鸽舍。饲养鸽子应当采取有效措施防止影响市容环境卫生。影响市容环境卫生的，责令限期改正，并处五十元以上五百元以下罚款；严重影响市容环境卫生和周围居民正常生活的，可以责令拆除鸽舍。
-/

/-- 1 号「二十元以上五十元以下罚款」、2 号「五十元以上五百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20 * 100 ≤ fen ∧ fen ≤ 50 * 100)
  | 2 => decide (50 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000) ∧
    (amount53 2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 1999, amount53 1 2000, amount53 1 5000, amount53 1 5001) =
    (false, true, true, false) := by decide
example : (amount53 2 4999, amount53 2 5000, amount53 2 50000, amount53 2 50001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十五条
第五十五条　设置建筑垃圾、渣土消纳场所的，应当向城市管理部门提出申请，经许可后，方可设置。违反规定的，责令改正，并处五千元以上一万元以下罚款。
-/

/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 499999, amount55 1 500000, amount55 1 1000000, amount55 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十七条
第五十七条　新建、改建、扩建公共厕所，应当符合本市环境卫生设施建设定额指标的规定和公共厕所建设标准。现有公共厕所不符合公共厕所建设标准的，由所在地区人民政府负责制定改造方案，逐步达到规定标准。
公共厕所的维护管理责任人，应当按照国家和本市的有关标准对公共厕所进行维护和管理，确保公共厕所正常使用。违反规定，不能保证公共厕所正常使用的，责令限期改正，并可处五百元以上三千元以下罚款。
本市鼓励商场、饭店、旅馆、体育场（馆）、停车场等公共建筑和公共场所的附属式公共厕所对外开放。
-/

/-- 1 号「五百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000) := by
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 49999, amount57 1 50000, amount57 1 300000, amount57 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十八条
第五十八条　对厕所的粪便应当排入污水处理系统或者贮（化）粪池。
城镇地区内负有清掏粪便责任的单位应当及时清掏，对清掏的粪便密闭运输，并倾倒在指定的消纳场所。
违反第一款、第二款规定的，责令改正，并处一千元以上二千元以下罚款；其中违反第二款规定，随意倾倒粪便的，处五千元以上五万元以下罚款。
-/

/-- 1 号「一千元以上二千元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000) ∧
    (amount58 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 99999, amount58 1 100000, amount58 1 200000, amount58 1 200001) =
    (false, true, true, false) := by decide
example : (amount58 2 499999, amount58 2 500000, amount58 2 5000000, amount58 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十条
第六十条　建设环境卫生设施应当严格按照规划批准的内容进行，保证工程质量。规划自然资源主管部门审批时，应当征求城市管理部门的意见。
新建、改建、扩建建设工程竣工后，其配套环境卫生设施应当由城市管理部门验收；验收合格后，方可投入使用。
违反第二款规定，环境卫生设施未经验收或者验收不合格擅自投入使用的，责令限期改正，并处五千元以上三万元以下罚款。
-/

/-- 1 号「五千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000) := by
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 499999, amount60 1 500000, amount60 1 3000000, amount60 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十一条
第六十一条　禁止任何单位和个人占用、损毁环境卫生设施。
任何单位和个人不得擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途。因市政工程、房屋拆迁等确需拆除、迁移或者停用环境卫生设施的，应当提前报告城市管理部门，并按照规定重建或者补建。
违反第一款规定的，责令恢复原状或者赔偿损失，并处五百元以上三千元以下罚款；违反第二款规定的，责令改正，并可处五千元以上五万元以下罚款。
-/

/-- 1 号「五百元以上三千元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount61 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset61 (fen : Nat) :
    (amount61 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000) ∧
    (amount61 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount61, decide_eq_true_eq] <;> omega

example : (amount61 1 49999, amount61 1 50000, amount61 1 300000, amount61 1 300001) =
    (false, true, true, false) := by decide
example : (amount61 2 499999, amount61 2 500000, amount61 2 5000000, amount61 2 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市市容环境卫生条例»
