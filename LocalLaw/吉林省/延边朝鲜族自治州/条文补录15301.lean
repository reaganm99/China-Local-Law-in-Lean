import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十二条（节选）　县（市）人民政府应当设立犬只留检场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bac08cd5f46c_22 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "设立犬只留检场所", .duty⟩
theorem rule_bac08cd5f46c_22 (e : Evidence) :
    review check_bac08cd5f46c_22 e = outcome check_bac08cd5f46c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bac08cd5f46c_22.context = .yes ∧ e.party check_bac08cd5f46c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bac08cd5f46c_22.action = .yes ∧ qualification check_bac08cd5f46c_22 e = .yes :=
  review_iff check_bac08cd5f46c_22 e
example : tests check_bac08cd5f46c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第十三条（节选）　生产经营单位可以设置专职安全生产分管负责人，协助本单位主要负责人履行安全生产管理职责。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_13 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "设置专职安全生产分管负责人，协助本单位主要负责人履行安全生产管理职责", .choice⟩
theorem rule_485532ed9ccc_13 (e : Evidence) :
    review check_485532ed9ccc_13 e = outcome check_485532ed9ccc_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_13.context = .yes ∧ e.party check_485532ed9ccc_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_13.action = .yes ∧ qualification check_485532ed9ccc_13 e = .yes :=
  review_iff check_485532ed9ccc_13 e
example : tests check_485532ed9ccc_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第十四条（节选）　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，应当按照规定设置安全生产管理机构或者配备专职安全生产管理人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_14 : Rule :=
  ⟨"矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，", "本分句依上下文确定的适用主体", "", "按照规定设置安全生产管理机构或者配备专职安全生产管理人员", .duty⟩
theorem rule_485532ed9ccc_14 (e : Evidence) :
    review check_485532ed9ccc_14 e = outcome check_485532ed9ccc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_14.context = .yes ∧ e.party check_485532ed9ccc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_14.action = .yes ∧ qualification check_485532ed9ccc_14 e = .yes :=
  review_iff check_485532ed9ccc_14 e
example : tests check_485532ed9ccc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第十六条（节选）　劳务派遣单位应当对被派遣劳动者进行必要的安全生产教育和培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_16 : Rule :=
  ⟨"劳务派遣单位", "劳务派遣单位", "", "对被派遣劳动者进行必要的安全生产教育和培训", .duty⟩
theorem rule_485532ed9ccc_16 (e : Evidence) :
    review check_485532ed9ccc_16 e = outcome check_485532ed9ccc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_16.context = .yes ∧ e.party check_485532ed9ccc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_16.action = .yes ∧ qualification check_485532ed9ccc_16 e = .yes :=
  review_iff check_485532ed9ccc_16 e
example : tests check_485532ed9ccc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第十九条（节选）　矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目，应当按照国家有关规定进行安全评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_19 : Rule :=
  ⟨"矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目，", "本分句依上下文确定的适用主体", "", "按照国家有关规定进行安全评价", .duty⟩
theorem rule_485532ed9ccc_19 (e : Evidence) :
    review check_485532ed9ccc_19 e = outcome check_485532ed9ccc_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_19.context = .yes ∧ e.party check_485532ed9ccc_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_19.action = .yes ∧ qualification check_485532ed9ccc_19 e = .yes :=
  review_iff check_485532ed9ccc_19 e
example : tests check_485532ed9ccc_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十条（节选）　安全设备的设计、制造、安装、使用、检测、维修、改造和报废，应当符合国家标准或者行业标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_20 : Rule :=
  ⟨"安全设备的设计、制造、安装、使用、检测、维修、改造和报废，", "本分句依上下文确定的适用主体", "", "符合国家标准或者行业标准", .duty⟩
theorem rule_485532ed9ccc_20 (e : Evidence) :
    review check_485532ed9ccc_20 e = outcome check_485532ed9ccc_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_20.context = .yes ∧ e.party check_485532ed9ccc_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_20.action = .yes ∧ qualification check_485532ed9ccc_20 e = .yes :=
  review_iff check_485532ed9ccc_20 e
example : tests check_485532ed9ccc_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十二条（节选）　警示标志应当载明危险物品的名称、种类、数量和安全须知等注意事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_22 : Rule :=
  ⟨"警示标志", "警示标志", "", "载明危险物品的名称、种类、数量和安全须知等注意事项", .duty⟩
theorem rule_485532ed9ccc_22 (e : Evidence) :
    review check_485532ed9ccc_22 e = outcome check_485532ed9ccc_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_22.context = .yes ∧ e.party check_485532ed9ccc_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_22.action = .yes ∧ qualification check_485532ed9ccc_22 e = .yes :=
  review_iff check_485532ed9ccc_22 e
example : tests check_485532ed9ccc_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十七条（节选）　生产经营单位委托其他单位、个人从事危险作业或者承揽作业的，应当确认其具备安全生产条件及相应资质；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_27 : Rule :=
  ⟨"生产经营单位委托其他单位、个人从事危险作业或者承揽作业的，", "本分句依上下文确定的适用主体", "", "确认其具备安全生产条件及相应资质", .duty⟩
theorem rule_485532ed9ccc_27 (e : Evidence) :
    review check_485532ed9ccc_27 e = outcome check_485532ed9ccc_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_27.context = .yes ∧ e.party check_485532ed9ccc_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_27.action = .yes ∧ qualification check_485532ed9ccc_27 e = .yes :=
  review_iff check_485532ed9ccc_27 e
example : tests check_485532ed9ccc_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十八条（节选）　承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，并对其作出的安全评价、认证、检测、检验结果的合法性、真实性负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_28 : Rule :=
  ⟨"承担安全评价、认证、检测、检验职责的机构", "承担安全评价、认证、检测、检验职责的机构", "", "具备国家规定的资质条件，并对其作出的安全评价、认证、检测、检验结果的合法性、真实性负责", .duty⟩
theorem rule_485532ed9ccc_28 (e : Evidence) :
    review check_485532ed9ccc_28 e = outcome check_485532ed9ccc_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_28.context = .yes ∧ e.party check_485532ed9ccc_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_28.action = .yes ∧ qualification check_485532ed9ccc_28 e = .yes :=
  review_iff check_485532ed9ccc_28 e
example : tests check_485532ed9ccc_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三十九条（节选）　生产安全事故发生后，事故现场有关人员应当立即向本单位负责人报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_39 : Rule :=
  ⟨"生产安全事故发生后", "事故现场有关人员", "立即", "向本单位负责人报告", .duty⟩
theorem rule_485532ed9ccc_39 (e : Evidence) :
    review check_485532ed9ccc_39 e = outcome check_485532ed9ccc_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_39.context = .yes ∧ e.party check_485532ed9ccc_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_39.action = .yes ∧ qualification check_485532ed9ccc_39 e = .yes :=
  review_iff check_485532ed9ccc_39 e
example : tests check_485532ed9ccc_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四十一条（节选）　在法定期限内，因事故伤亡人数或者直接经济损失变化导致事故等级发生变化的，应当按照变化后的事故等级组织事故调查组进行调查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_41 : Rule :=
  ⟨"在法定期限内，因事故伤亡人数或者直接经济损失变化导致事故等级发生变化的，", "本分句依上下文确定的适用主体", "", "按照变化后的事故等级组织事故调查组进行调查", .duty⟩
theorem rule_485532ed9ccc_41 (e : Evidence) :
    review check_485532ed9ccc_41 e = outcome check_485532ed9ccc_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_41.context = .yes ∧ e.party check_485532ed9ccc_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_41.action = .yes ∧ qualification check_485532ed9ccc_41 e = .yes :=
  review_iff check_485532ed9ccc_41 e
example : tests check_485532ed9ccc_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四十三条（节选）　事故调查中发现涉嫌犯罪的，事故调查组应当及时将有关材料或者其复印件移交司法机关处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485532ed9ccc_43 : Rule :=
  ⟨"事故调查中发现涉嫌犯罪的，事故调查组", "本分句依上下文确定的适用主体", "及时", "将有关材料或者其复印件移交司法机关处理", .duty⟩
theorem rule_485532ed9ccc_43 (e : Evidence) :
    review check_485532ed9ccc_43 e = outcome check_485532ed9ccc_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_43.context = .yes ∧ e.party check_485532ed9ccc_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_43.action = .yes ∧ qualification check_485532ed9ccc_43 e = .yes :=
  review_iff check_485532ed9ccc_43 e
example : tests check_485532ed9ccc_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
