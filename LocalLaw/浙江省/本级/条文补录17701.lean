import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第十七条（节选）　从事农产品贮存、运输的，贮存、运输和装卸农产品的容器、工具和设备应当安全、无害，保持清洁，防止污染，并符合保证农产品质量安全所需的温度、湿度等特殊要求，不得将农产品与有毒、有害物品一同贮存、运输。
相邻行为分别核对义务与禁止
-/
def check_4523d33a27a3_17 : Rule :=
  ⟨⟨"从事农产品贮存、运输的，贮存、运输和装卸农产品的容器、工具和设备", .duty, "安全、无害，保持清洁，防止污染，并符合保证农产品质量安全所需的温度、湿度等特殊要求"⟩, ⟨"", .ban, "将农产品与有毒、有害物品一同贮存、运输"⟩⟩
theorem rule_4523d33a27a3_17 (a b : Evidence) :
    review check_4523d33a27a3_17 a b =
      (interpret check_4523d33a27a3_17.first.mode .yes, interpret check_4523d33a27a3_17.second.mode .yes) ↔
      (a.applies check_4523d33a27a3_17.first = .yes ∧ a.occurrence check_4523d33a27a3_17.first = .yes) ∧
      (b.applies check_4523d33a27a3_17.second = .yes ∧ b.occurrence check_4523d33a27a3_17.second = .yes) :=
  review_iff check_4523d33a27a3_17 a b
example : tests check_4523d33a27a3_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第二十五条（节选）　农药经营者应当如实记录农药购买者身份和产品名称、购买时间、数量、施用范围等信息，正确说明农药使用范围、防治对象、使用方法、安全间隔期和存放要求等注意事项，不得误导农药使用者增加用药种类、用药次数和用药量。
相邻行为分别核对义务与禁止
-/
def check_25fcea670052_25 : Rule :=
  ⟨⟨"农药经营者", .duty, "如实记录农药购买者身份和产品名称、购买时间、数量、施用范围等信息，正确说明农药使用范围、防治对象、使用方法、安全间隔期和存放要求等注意事项"⟩, ⟨"", .ban, "误导农药使用者增加用药种类、用药次数和用药量"⟩⟩
theorem rule_25fcea670052_25 (a b : Evidence) :
    review check_25fcea670052_25 a b =
      (interpret check_25fcea670052_25.first.mode .yes, interpret check_25fcea670052_25.second.mode .yes) ↔
      (a.applies check_25fcea670052_25.first = .yes ∧ a.occurrence check_25fcea670052_25.first = .yes) ∧
      (b.applies check_25fcea670052_25.second = .yes ∧ b.occurrence check_25fcea670052_25.second = .yes) :=
  review_iff check_25fcea670052_25 a b
example : tests check_25fcea670052_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第十四条（节选）　餐饮业经营者对食材的产地、品质和价格（计量单位）不得作引人误解的表示，对消费者选定的酒水菜品及价款，下单前应当经消费者确认;
相邻行为分别核对禁止与义务
-/
def check_6e24f15f4f76_14 : Rule :=
  ⟨⟨"餐饮业经营者对食材的产地、品质和价格（计量单位）", .ban, "作引人误解的表示，对消费者选定的酒水菜品及价款"⟩, ⟨"下单前", .duty, "经消费者确认"⟩⟩
theorem rule_6e24f15f4f76_14 (a b : Evidence) :
    review check_6e24f15f4f76_14 a b =
      (interpret check_6e24f15f4f76_14.first.mode .yes, interpret check_6e24f15f4f76_14.second.mode .yes) ↔
      (a.applies check_6e24f15f4f76_14.first = .yes ∧ a.occurrence check_6e24f15f4f76_14.first = .yes) ∧
      (b.applies check_6e24f15f4f76_14.second = .yes ∧ b.occurrence check_6e24f15f4f76_14.second = .yes) :=
  review_iff check_6e24f15f4f76_14 a b
example : tests check_6e24f15f4f76_14 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第二十一条（节选）　审计机关进行审计时，有权对被审计单位信息系统的安全性、可靠性、经济性进行检查，但应当避免对被审计单位的信息系统及其数据造成损害。
相邻行为分别核对权利与义务
-/
def check_0c47ceb99515_21 : Rule :=
  ⟨⟨"审计机关进行审计时，", .right, "对被审计单位信息系统的安全性、可靠性、经济性进行检查"⟩, ⟨"但", .duty, "避免对被审计单位的信息系统及其数据造成损害"⟩⟩
theorem rule_0c47ceb99515_21 (a b : Evidence) :
    review check_0c47ceb99515_21 a b =
      (interpret check_0c47ceb99515_21.first.mode .yes, interpret check_0c47ceb99515_21.second.mode .yes) ↔
      (a.applies check_0c47ceb99515_21.first = .yes ∧ a.occurrence check_0c47ceb99515_21.first = .yes) ∧
      (b.applies check_0c47ceb99515_21.second = .yes ∧ b.occurrence check_0c47ceb99515_21.second = .yes) :=
  review_iff check_0c47ceb99515_21 a b
example : tests check_0c47ceb99515_21 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十五条（节选）　检验机构在本省行政区域内设立的代表处、办事处等机构，可以从事与其检验服务相关的推广活动，但不得直接开展检验服务活动。
相邻行为分别核对可选行为与禁止
-/
def check_07db8d648960_15 : Rule :=
  ⟨⟨"检验机构在本省行政区域内设立的代表处、办事处等机构，", .option, "从事与其检验服务相关的推广活动"⟩, ⟨"但", .ban, "直接开展检验服务活动"⟩⟩
theorem rule_07db8d648960_15 (a b : Evidence) :
    review check_07db8d648960_15 a b =
      (interpret check_07db8d648960_15.first.mode .yes, interpret check_07db8d648960_15.second.mode .yes) ↔
      (a.applies check_07db8d648960_15.first = .yes ∧ a.occurrence check_07db8d648960_15.first = .yes) ∧
      (b.applies check_07db8d648960_15.second = .yes ∧ b.occurrence check_07db8d648960_15.second = .yes) :=
  review_iff check_07db8d648960_15 a b
example : tests check_07db8d648960_15 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第十二条（节选）　单位和个人应当践行绿色低碳生活方式，减少生活垃圾产生，养成生活垃圾分类习惯，依法履行生活垃圾分类投放义务，并有权对违反生活垃圾管理规定的单位和个人进行举报。
相邻行为分别核对义务与权利
-/
def check_8356279fe0f8_12 : Rule :=
  ⟨⟨"单位和个人", .duty, "践行绿色低碳生活方式，减少生活垃圾产生，养成生活垃圾分类习惯，依法履行生活垃圾分类投放义务"⟩, ⟨"并", .right, "对违反生活垃圾管理规定的单位和个人进行举报"⟩⟩
theorem rule_8356279fe0f8_12 (a b : Evidence) :
    review check_8356279fe0f8_12 a b =
      (interpret check_8356279fe0f8_12.first.mode .yes, interpret check_8356279fe0f8_12.second.mode .yes) ↔
      (a.applies check_8356279fe0f8_12.first = .yes ∧ a.occurrence check_8356279fe0f8_12.first = .yes) ∧
      (b.applies check_8356279fe0f8_12.second = .yes ∧ b.occurrence check_8356279fe0f8_12.second = .yes) :=
  review_iff check_8356279fe0f8_12 a b
example : tests check_8356279fe0f8_12 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第十条（节选）　任何单位、个人不得侵占、损坏或者擅自拆除院前医疗急救设施设备，不得擅自改变其功能、用途。
相邻行为分别核对禁止与禁止
-/
def check_eadb481e1c82_10 : Rule :=
  ⟨⟨"任何单位、个人", .ban, "侵占、损坏或者擅自拆除院前医疗急救设施设备"⟩, ⟨"", .ban, "擅自改变其功能、用途"⟩⟩
theorem rule_eadb481e1c82_10 (a b : Evidence) :
    review check_eadb481e1c82_10 a b =
      (interpret check_eadb481e1c82_10.first.mode .yes, interpret check_eadb481e1c82_10.second.mode .yes) ↔
      (a.applies check_eadb481e1c82_10.first = .yes ∧ a.occurrence check_eadb481e1c82_10.first = .yes) ∧
      (b.applies check_eadb481e1c82_10.second = .yes ∧ b.occurrence check_eadb481e1c82_10.second = .yes) :=
  review_iff check_eadb481e1c82_10 a b
example : tests check_eadb481e1c82_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
