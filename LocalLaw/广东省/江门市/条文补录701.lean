import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府及有关部门做好侨乡广府菜传承发展工作。
乡镇和街道职责
-/
def check_a0ddec8975c2_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府及有关部门做好侨乡广府菜传承发展工作", false⟩
theorem rule_a0ddec8975c2_4 (xs : List Entry) :
    review check_a0ddec8975c2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0ddec8975c2_4 x :=
  witness _ _
example : tests check_a0ddec8975c2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第九条（节选）　各级人民政府以及公安、消防救援、住房城乡建设、市场监管等有关部门应当按照职责加强出租屋安全管理法律、法规的宣传，组织开展出租屋安全教育，提高公民、法人和其他组织的安全意识。
各级职责
-/
def check_acdd724711be_9 : Rule := ⟨.localLevels, "各级人民政府以及公安、消防救援、住房城乡建设、市场监管等有关部门", "按照职责加强出租屋安全管理法律、法规的宣传，组织开展出租屋安全教育，提高公民、法人和其他组织的安全意识", false⟩
theorem rule_acdd724711be_9 (xs : List Entry) :
    review check_acdd724711be_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_acdd724711be_9 x :=
  witness _ _
example : tests check_acdd724711be_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第七条（节选）　居民委员会、村民委员会应当协助人民政府开展市容和环境卫生管理工作，组织居民、村民制定维护市容和环境卫生的公约，动员居民、村民积极参加市容和环境卫生维护工作。
村居委员会职责
-/
def check_d5a316941c3b_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助人民政府开展市容和环境卫生管理工作，组织居民、村民制定维护市容和环境卫生的公约，动员居民、村民积极参加市容和环境卫生维护工作", false⟩
theorem rule_d5a316941c3b_7 (xs : List Entry) :
    review check_d5a316941c3b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5a316941c3b_7 x :=
  witness _ _
example : tests check_d5a316941c3b_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第三十四条（节选）　任何单位和个人不得随意倾倒、抛撒、焚烧或者堆放生活垃圾。
普遍禁止
-/
def check_d5a316941c3b_34 : Rule := ⟨.publicActors, "任何单位和个人", "随意倾倒、抛撒、焚烧或者堆放生活垃圾", true⟩
theorem rule_d5a316941c3b_34 (xs : List Entry) :
    review check_d5a316941c3b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5a316941c3b_34 x :=
  witness _ _
example : tests check_d5a316941c3b_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第十条（节选）　县级以上人民政府应当根据公共利益以及规划实施、城市风貌提升的需要，有计划地推进既有建筑外立面的改造提升。
县级以上职责
-/
def check_46c3ea00d35f_10 : Rule := ⟨.countyUp, "县级以上人民政府", "根据公共利益以及规划实施、城市风貌提升的需要，有计划地推进既有建筑外立面的改造提升", false⟩
theorem rule_46c3ea00d35f_10 (xs : List Entry) :
    review check_46c3ea00d35f_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46c3ea00d35f_10 x :=
  witness _ _
example : tests check_46c3ea00d35f_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第三十二条（节选）　县级以上人民政府、精神文明建设办公室以及有关部门应当深化文明创建活动，将社会主义核心价值观、中华民族传统美德贯穿到文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动和道德模范评选全过程。
县级以上职责
-/
def check_a3288ac936e8_32 : Rule := ⟨.countyUp, "县级以上人民政府、精神文明建设办公室以及有关部门", "深化文明创建活动，将社会主义核心价值观、中华民族传统美德贯穿到文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动和道德模范评选全过程", false⟩
theorem rule_a3288ac936e8_32 (xs : List Entry) :
    review check_a3288ac936e8_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3288ac936e8_32 x :=
  witness _ _
example : tests check_a3288ac936e8_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第九条（节选）　任何单位和个人不得随意倾倒、丢弃新会柑肉，防止污染环境，影响环境卫生。
普遍禁止
-/
def check_ff05701a1763_9 : Rule := ⟨.publicActors, "任何单位和个人", "随意倾倒、丢弃新会柑肉，防止污染环境，影响环境卫生", true⟩
theorem rule_ff05701a1763_9 (xs : List Entry) :
    review check_ff05701a1763_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff05701a1763_9 x :=
  witness _ _
example : tests check_ff05701a1763_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第十条（节选）　任何单位和个人不得侵占和破坏新会柑天然种质资源。
普遍禁止
-/
def check_ff05701a1763_10 : Rule := ⟨.publicActors, "任何单位和个人", "侵占和破坏新会柑天然种质资源", true⟩
theorem rule_ff05701a1763_10 (xs : List Entry) :
    review check_ff05701a1763_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff05701a1763_10 x :=
  witness _ _
example : tests check_ff05701a1763_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第四条（节选）　村民委员会、居民委员会应当在气象主管机构和有关部门的指导下，做好气象灾害防御知识宣传、气象灾害应急演练，并协助镇人民政府、街道办事处做好预警信息传播、应急处置和灾情收集报告等气象灾害防御工作。
村居委员会职责
-/
def check_253c90111840_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "在气象主管机构和有关部门的指导下，做好气象灾害防御知识宣传、气象灾害应急演练，并协助镇人民政府、街道办事处做好预警信息传播、应急处置和灾情收集报告等气象灾害防御工作", false⟩
theorem rule_253c90111840_4 (xs : List Entry) :
    review check_253c90111840_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_253c90111840_4 x :=
  witness _ _
example : tests check_253c90111840_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第六条（节选）　各级人民政府、有关部门应当采取多种形式，向社会宣传普及气象灾害防御法律法规和科普知识，组织开展培训、演练，加强气象科普场馆或者设施的建设，提高公众的防灾减灾意识和能力。
各级职责
-/
def check_253c90111840_6 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "采取多种形式，向社会宣传普及气象灾害防御法律法规和科普知识，组织开展培训、演练，加强气象科普场馆或者设施的建设，提高公众的防灾减灾意识和能力", false⟩
theorem rule_253c90111840_6 (xs : List Entry) :
    review check_253c90111840_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_253c90111840_6 x :=
  witness _ _
example : tests check_253c90111840_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十五条（节选）　各级人民政府及有关部门应当对气象灾害防御重点区域开展日常检查和临灾专项检查，及时发现和消除隐患。
各级职责
-/
def check_253c90111840_15 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "对气象灾害防御重点区域开展日常检查和临灾专项检查，及时发现和消除隐患", false⟩
theorem rule_253c90111840_15 (xs : List Entry) :
    review check_253c90111840_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_253c90111840_15 x :=
  witness _ _
example : tests check_253c90111840_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
