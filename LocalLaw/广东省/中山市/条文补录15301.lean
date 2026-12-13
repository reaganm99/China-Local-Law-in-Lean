import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第五十三条（节选）　符合条件的人才，可以在入户、子女入学、配偶就业、医疗保障、住房安居以及创新创业等方面享受相关优惠政策和便利化服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc1e4a14e134_53 : Rule :=
  ⟨"符合条件的人才，", "本分句依上下文确定的适用主体", "", "在入户、子女入学、配偶就业、医疗保障、住房安居以及创新创业等方面享受相关优惠政策和便利化服务", .choice⟩
theorem rule_cc1e4a14e134_53 (e : Evidence) :
    review check_cc1e4a14e134_53 e = outcome check_cc1e4a14e134_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc1e4a14e134_53.context = .yes ∧ e.party check_cc1e4a14e134_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc1e4a14e134_53.action = .yes ∧ qualification check_cc1e4a14e134_53 e = .yes :=
  review_iff check_cc1e4a14e134_53 e
example : tests check_cc1e4a14e134_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第三十一条（节选）　市人民政府及其科技等有关部门组织实施科技创新、成果转化、技术改造等项目，应当根据中山的产业优势、市场主体需求，与科研机构、高等学校以及其他组织通过合作共建新型研发机构、科技创新平台和公共技术服务平台等，共同开展成果应用与推广、标准研究与制定等活动，为促进科研机构与市场主体科技成果转化提供服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29b4573f3cc0_31 : Rule :=
  ⟨"市人民政府及其科技等有关部门组织实施科技创新、成果转化、技术改造等项目，", "本分句依上下文确定的适用主体", "", "根据中山的产业优势、市场主体需求，与科研机构、高等学校以及其他组织通过合作共建新型研发机构、科技创新平台和公共技术服务平台等，共同开展成果应用与推广、标准研究与制定等活动，为促进科研机构与市场主体科技成果转化提供服务", .duty⟩
theorem rule_29b4573f3cc0_31 (e : Evidence) :
    review check_29b4573f3cc0_31 e = outcome check_29b4573f3cc0_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_29b4573f3cc0_31.context = .yes ∧ e.party check_29b4573f3cc0_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29b4573f3cc0_31.action = .yes ∧ qualification check_29b4573f3cc0_31 e = .yes :=
  review_iff check_29b4573f3cc0_31 e
example : tests check_29b4573f3cc0_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十八条（节选）　市公安机关交通管理部门在划设道路临时停车泊位时，应当会同市住房和城乡建设主管部门、市残疾人联合会等社会团体和单位，按照国家、省的有关规定，设置、标明无障碍停车泊位并配备无障碍设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0c272dc9683_18 : Rule :=
  ⟨"市公安机关交通管理部门在划设道路临时停车泊位时，", "本分句依上下文确定的适用主体", "", "会同市住房和城乡建设主管部门、市残疾人联合会等社会团体和单位，按照国家、省的有关规定，设置、标明无障碍停车泊位并配备无障碍设施", .duty⟩
theorem rule_f0c272dc9683_18 (e : Evidence) :
    review check_f0c272dc9683_18 e = outcome check_f0c272dc9683_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0c272dc9683_18.context = .yes ∧ e.party check_f0c272dc9683_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0c272dc9683_18.action = .yes ∧ qualification check_f0c272dc9683_18 e = .yes :=
  review_iff check_f0c272dc9683_18 e
example : tests check_f0c272dc9683_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第七条（节选）　市人民代表大会常务委员会编制立法规划和年度立法计划，应当向市人民代表大会代表、本市选出的居住本市的省人民代表大会代表、居住本市的全国人民代表大会代表、有关单位、基层立法联系点以及公众征集立法项目建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b88b5d80b6ad_7 : Rule :=
  ⟨"市人民代表大会常务委员会编制立法规划和年度立法计划，", "本分句依上下文确定的适用主体", "", "向市人民代表大会代表、本市选出的居住本市的省人民代表大会代表、居住本市的全国人民代表大会代表、有关单位、基层立法联系点以及公众征集立法项目建议", .duty⟩
theorem rule_b88b5d80b6ad_7 (e : Evidence) :
    review check_b88b5d80b6ad_7 e = outcome check_b88b5d80b6ad_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b88b5d80b6ad_7.context = .yes ∧ e.party check_b88b5d80b6ad_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b88b5d80b6ad_7.action = .yes ∧ qualification check_b88b5d80b6ad_7 e = .yes :=
  review_iff check_b88b5d80b6ad_7 e
example : tests check_b88b5d80b6ad_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第五十六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以协同省或者其他设区的市制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b88b5d80b6ad_56 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "协同省或者其他设区的市制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_b88b5d80b6ad_56 (e : Evidence) :
    review check_b88b5d80b6ad_56 e = outcome check_b88b5d80b6ad_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_b88b5d80b6ad_56.context = .yes ∧ e.party check_b88b5d80b6ad_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b88b5d80b6ad_56.action = .yes ∧ qualification check_b88b5d80b6ad_56 e = .yes :=
  review_iff check_b88b5d80b6ad_56 e
example : tests check_b88b5d80b6ad_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第二十六条（节选）　生活垃圾治理应当遵循减量化、资源化、无害化的原则，实行生活垃圾分类投放、分类收集、分类运输和分类处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1efbe0267573_26 : Rule :=
  ⟨"生活垃圾治理", "生活垃圾治理", "", "遵循减量化、资源化、无害化的原则，实行生活垃圾分类投放、分类收集、分类运输和分类处置", .duty⟩
theorem rule_1efbe0267573_26 (e : Evidence) :
    review check_1efbe0267573_26 e = outcome check_1efbe0267573_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1efbe0267573_26.context = .yes ∧ e.party check_1efbe0267573_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1efbe0267573_26.action = .yes ∧ qualification check_1efbe0267573_26 e = .yes :=
  review_iff check_1efbe0267573_26 e
example : tests check_1efbe0267573_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第十七条（节选）　市生态环境主管部门负责全市农业面源污染防治的监督指导工作，应当会同市农业农村主管部门制定并组织实施本市农业面源污染综合防治方案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0789d8a85d8_17 : Rule :=
  ⟨"市生态环境主管部门负责全市农业面源污染防治的监督指导工作，", "本分句依上下文确定的适用主体", "", "会同市农业农村主管部门制定并组织实施本市农业面源污染综合防治方案", .duty⟩
theorem rule_a0789d8a85d8_17 (e : Evidence) :
    review check_a0789d8a85d8_17 e = outcome check_a0789d8a85d8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0789d8a85d8_17.context = .yes ∧ e.party check_a0789d8a85d8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0789d8a85d8_17.action = .yes ∧ qualification check_a0789d8a85d8_17 e = .yes :=
  review_iff check_a0789d8a85d8_17 e
example : tests check_a0789d8a85d8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
