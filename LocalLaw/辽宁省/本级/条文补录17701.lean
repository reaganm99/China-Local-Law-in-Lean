import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第十七条（节选）　农产品生产经营者不得使用国家禁用的农药、兽药或者其他有毒有害物质，不得违反农产品质量安全标准和国家有关规定超剂量、超范围使用农业投入品。
相邻行为分别核对禁止与禁止
-/
def check_eb0bbe4c8b6d_17 : Rule :=
  ⟨⟨"农产品生产经营者", .ban, "使用国家禁用的农药、兽药或者其他有毒有害物质"⟩, ⟨"", .ban, "违反农产品质量安全标准和国家有关规定超剂量、超范围使用农业投入品"⟩⟩
theorem rule_eb0bbe4c8b6d_17 (a b : Evidence) :
    review check_eb0bbe4c8b6d_17 a b =
      (interpret check_eb0bbe4c8b6d_17.first.mode .yes, interpret check_eb0bbe4c8b6d_17.second.mode .yes) ↔
      (a.applies check_eb0bbe4c8b6d_17.first = .yes ∧ a.occurrence check_eb0bbe4c8b6d_17.first = .yes) ∧
      (b.applies check_eb0bbe4c8b6d_17.second = .yes ∧ b.occurrence check_eb0bbe4c8b6d_17.second = .yes) :=
  review_iff check_eb0bbe4c8b6d_17 a b
example : tests check_eb0bbe4c8b6d_17 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十二条（节选）　应当安装技防系统的新建、改建、扩建建设工程，建设单位应当将技防系统与建设工程同步设计、同步施工、同步验收，并在建设工程验收结论中说明技防系统的验收情况。
相邻行为分别核对义务与义务
-/
def check_e126017d3aba_12 : Rule :=
  ⟨⟨"", .duty, "安装技防系统的新建、改建、扩建建设工程"⟩, ⟨"建设单位", .duty, "将技防系统与建设工程同步设计、同步施工、同步验收，并在建设工程验收结论中说明技防系统的验收情况"⟩⟩
theorem rule_e126017d3aba_12 (a b : Evidence) :
    review check_e126017d3aba_12 a b =
      (interpret check_e126017d3aba_12.first.mode .yes, interpret check_e126017d3aba_12.second.mode .yes) ↔
      (a.applies check_e126017d3aba_12.first = .yes ∧ a.occurrence check_e126017d3aba_12.first = .yes) ∧
      (b.applies check_e126017d3aba_12.second = .yes ∧ b.occurrence check_e126017d3aba_12.second = .yes) :=
  review_iff check_e126017d3aba_12 a b
example : tests check_e126017d3aba_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第八条（节选）　医疗保健机构必须单独设立婚前医学检查门诊，按照国务院卫生行政部门规定的项目开展婚前医学检查，执行省财政、物价部门制定的医疗机构收费项目和标准，不得减少或者增加检查项目和提高收费标准。
相邻行为分别核对义务与禁止
-/
def check_e4c371b8f299_8 : Rule :=
  ⟨⟨"医疗保健机构", .duty, "单独设立婚前医学检查门诊，按照国务院卫生行政部门规定的项目开展婚前医学检查，执行省财政、物价部门制定的医疗机构收费项目和标准"⟩, ⟨"", .ban, "减少或者增加检查项目和提高收费标准"⟩⟩
theorem rule_e4c371b8f299_8 (a b : Evidence) :
    review check_e4c371b8f299_8 a b =
      (interpret check_e4c371b8f299_8.first.mode .yes, interpret check_e4c371b8f299_8.second.mode .yes) ↔
      (a.applies check_e4c371b8f299_8.first = .yes ∧ a.occurrence check_e4c371b8f299_8.first = .yes) ∧
      (b.applies check_e4c371b8f299_8.second = .yes ∧ b.occurrence check_e4c371b8f299_8.second = .yes) :=
  review_iff check_e4c371b8f299_8 a b
example : tests check_e4c371b8f299_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十七条（节选）　因教学、科研以及其他特殊需要经批准饲养的，应当实行圈养，不得扰民和影响卫生。
相邻行为分别核对义务与禁止
-/
def check_e67428e3329d_17 : Rule :=
  ⟨⟨"因教学、科研以及其他特殊需要经批准饲养的，", .duty, "实行圈养"⟩, ⟨"", .ban, "扰民和影响卫生"⟩⟩
theorem rule_e67428e3329d_17 (a b : Evidence) :
    review check_e67428e3329d_17 a b =
      (interpret check_e67428e3329d_17.first.mode .yes, interpret check_e67428e3329d_17.second.mode .yes) ↔
      (a.applies check_e67428e3329d_17.first = .yes ∧ a.occurrence check_e67428e3329d_17.first = .yes) ∧
      (b.applies check_e67428e3329d_17.second = .yes ∧ b.occurrence check_e67428e3329d_17.second = .yes) :=
  review_iff check_e67428e3329d_17 a b
example : tests check_e67428e3329d_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第十五条（节选）　移民管理机构在出入边境地区的交通要道上，可以根据国务院主管部门批准建设边境检查站，根据工作需要设立临时执勤点（卡），对出入人员和交通运输工具等进行通行检查，所在地人民政府应当给予支持。
相邻行为分别核对可选行为与义务
-/
def check_3f707828146f_15 : Rule :=
  ⟨⟨"移民管理机构在出入边境地区的交通要道上，", .option, "根据国务院主管部门批准建设边境检查站，根据工作需要设立临时执勤点（卡），对出入人员和交通运输工具等进行通行检查"⟩, ⟨"所在地人民政府", .duty, "给予支持"⟩⟩
theorem rule_3f707828146f_15 (a b : Evidence) :
    review check_3f707828146f_15 a b =
      (interpret check_3f707828146f_15.first.mode .yes, interpret check_3f707828146f_15.second.mode .yes) ↔
      (a.applies check_3f707828146f_15.first = .yes ∧ a.occurrence check_3f707828146f_15.first = .yes) ∧
      (b.applies check_3f707828146f_15.second = .yes ∧ b.occurrence check_3f707828146f_15.second = .yes) :=
  review_iff check_3f707828146f_15 a b
example : tests check_3f707828146f_15 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第二十九条（节选）　旅客应当持有效客票乘车，遵守乘车秩序，爱护公共设施，不得携带危险品或者污染环境的物品进站、乘车。
相邻行为分别核对义务与禁止
-/
def check_6d5bdf5144eb_29 : Rule :=
  ⟨⟨"旅客", .duty, "持有效客票乘车，遵守乘车秩序，爱护公共设施"⟩, ⟨"", .ban, "携带危险品或者污染环境的物品进站、乘车"⟩⟩
theorem rule_6d5bdf5144eb_29 (a b : Evidence) :
    review check_6d5bdf5144eb_29 a b =
      (interpret check_6d5bdf5144eb_29.first.mode .yes, interpret check_6d5bdf5144eb_29.second.mode .yes) ↔
      (a.applies check_6d5bdf5144eb_29.first = .yes ∧ a.occurrence check_6d5bdf5144eb_29.first = .yes) ∧
      (b.applies check_6d5bdf5144eb_29.second = .yes ∧ b.occurrence check_6d5bdf5144eb_29.second = .yes) :=
  review_iff check_6d5bdf5144eb_29 a b
example : tests check_6d5bdf5144eb_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第十八条（节选）　省、市、县人民政府应当组织金融监管、公安、网络信息管理、财政、市场监督管理等有关部门建立突发事件处置机制，制定本地区地方金融从业机构相关风险事件、突发事件等处置预案，必要时可以协调驻辽金融管理部门协助处置。
相邻行为分别核对义务与可选行为
-/
def check_319c27a2b260_18 : Rule :=
  ⟨⟨"省、市、县人民政府", .duty, "组织金融监管、公安、网络信息管理、财政、市场监督管理等有关部门建立突发事件处置机制，制定本地区地方金融从业机构相关风险事件、突发事件等处置预案"⟩, ⟨"必要时", .option, "协调驻辽金融管理部门协助处置"⟩⟩
theorem rule_319c27a2b260_18 (a b : Evidence) :
    review check_319c27a2b260_18 a b =
      (interpret check_319c27a2b260_18.first.mode .yes, interpret check_319c27a2b260_18.second.mode .yes) ↔
      (a.applies check_319c27a2b260_18.first = .yes ∧ a.occurrence check_319c27a2b260_18.first = .yes) ∧
      (b.applies check_319c27a2b260_18.second = .yes ∧ b.occurrence check_319c27a2b260_18.second = .yes) :=
  review_iff check_319c27a2b260_18 a b
example : tests check_319c27a2b260_18 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
