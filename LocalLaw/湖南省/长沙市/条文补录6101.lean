import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第十条（节选）　管理中心负责本市行政区域内住房公积金的日常管理和运作，其职责是：（一）编制、执行住房公积金的归集、使用计划；（二）负责记载职工住房公积金的缴存、提取、使用等情况；
列举前两项归类核对
-/
def check_1d3b17c1168b_10 : Rule :=
  ⟨"管理中心负责本市行政区域内住房公积金的日常管理和运作，其职责是", .member, "编制、执行住房公积金的归集、使用计划", "负责记载职工住房公积金的缴存、提取、使用等情况"⟩
theorem rule_1d3b17c1168b_10 (e : Evidence) (i : Position) :
    review check_1d3b17c1168b_10 e i = .listed ↔
    e.applies check_1d3b17c1168b_10 i (words check_1d3b17c1168b_10 i) = .yes ∧
    e.fact check_1d3b17c1168b_10 i (words check_1d3b17c1168b_10 i) = .yes :=
  positive_iff check_1d3b17c1168b_10 e i
example : tests check_1d3b17c1168b_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第三条（节选）　历史文化名城的保护要突出楚汉名城、革命胜地、湖湘文化、山水洲城的人文和自然特色，保护的主要内容：（一）历史文化风貌保护区和历史文化街区、村镇；（二）文物和历史建筑、重要历史遗址（迹）及其周围相协调的环境；
列举前两项归类核对
-/
def check_8cd18d6a2722_3 : Rule :=
  ⟨"历史文化名城的保护要突出楚汉名城、革命胜地、湖湘文化、山水洲城的人文和自然特色，保护的主要内容", .member, "历史文化风貌保护区和历史文化街区、村镇", "文物和历史建筑、重要历史遗址（迹）及其周围相协调的环境"⟩
theorem rule_8cd18d6a2722_3 (e : Evidence) (i : Position) :
    review check_8cd18d6a2722_3 e i = .listed ↔
    e.applies check_8cd18d6a2722_3 i (words check_8cd18d6a2722_3 i) = .yes ∧
    e.fact check_8cd18d6a2722_3 i (words check_8cd18d6a2722_3 i) = .yes :=
  positive_iff check_8cd18d6a2722_3 e i
example : tests check_8cd18d6a2722_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第五条（节选）　大围山区域管理机构的主要职责是：（一）组织实施大围山区域生态和人文资源保护规划；（二）组织实施大围山区域生态和人文资源具体保护措施；
列举前两项归类核对
-/
def check_23dc8af0ed94_5 : Rule :=
  ⟨"大围山区域管理机构的主要职责是", .member, "组织实施大围山区域生态和人文资源保护规划", "组织实施大围山区域生态和人文资源具体保护措施"⟩
theorem rule_23dc8af0ed94_5 (e : Evidence) (i : Position) :
    review check_23dc8af0ed94_5 e i = .listed ↔
    e.applies check_23dc8af0ed94_5 i (words check_23dc8af0ed94_5 i) = .yes ∧
    e.fact check_23dc8af0ed94_5 i (words check_23dc8af0ed94_5 i) = .yes :=
  positive_iff check_23dc8af0ed94_5 e i
example : tests check_23dc8af0ed94_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十五条（节选）　居家养老服务主要包括下列内容：（一）托养、助餐、助浴、助行、助洁、助购、助医等生活照料服务；（二）健康管理、保健康复、家庭护理等健康服务；
列举前两项归类核对
-/
def check_74641ee329ee_15 : Rule :=
  ⟨"居家养老服务主要包括下列内容", .member, "托养、助餐、助浴、助行、助洁、助购、助医等生活照料服务", "健康管理、保健康复、家庭护理等健康服务"⟩
theorem rule_74641ee329ee_15 (e : Evidence) (i : Position) :
    review check_74641ee329ee_15 e i = .listed ↔
    e.applies check_74641ee329ee_15 i (words check_74641ee329ee_15 i) = .yes ∧
    e.fact check_74641ee329ee_15 i (words check_74641ee329ee_15 i) = .yes :=
  positive_iff check_74641ee329ee_15 e i
example : tests check_74641ee329ee_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第二十二条（节选）　在用非道路移动机械的，不得有以下行为：（一）使用排放不合格的非道路移动机械；（二）在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械；
列举前两项禁止核对
-/
def check_007f4facfc71_22 : Rule :=
  ⟨"在用非道路移动机械的，不得有以下行为", .ban, "使用排放不合格的非道路移动机械", "在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械"⟩
theorem rule_007f4facfc71_22 (e : Evidence) (i : Position) :
    review check_007f4facfc71_22 e i = .prohibited ↔
    e.applies check_007f4facfc71_22 i (words check_007f4facfc71_22 i) = .yes ∧
    e.fact check_007f4facfc71_22 i (words check_007f4facfc71_22 i) = .yes :=
  positive_iff check_007f4facfc71_22 e i
example : tests check_007f4facfc71_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第十六条（节选）　炭河里遗址保护范围及建设控制地带内的保护对象包括：（一）宫殿遗址、城墙遗址、城壕遗址、墓葬区及其他珍贵文物出土点等不可移动文物；（二）青铜器、陶器等地下埋藏文物或者馆藏的可移动文物；
列举前两项归类核对
-/
def check_fe561022b93d_16 : Rule :=
  ⟨"炭河里遗址保护范围及建设控制地带内的保护对象包括", .member, "宫殿遗址、城墙遗址、城壕遗址、墓葬区及其他珍贵文物出土点等不可移动文物", "青铜器、陶器等地下埋藏文物或者馆藏的可移动文物"⟩
theorem rule_fe561022b93d_16 (e : Evidence) (i : Position) :
    review check_fe561022b93d_16 e i = .listed ↔
    e.applies check_fe561022b93d_16 i (words check_fe561022b93d_16 i) = .yes ∧
    e.fact check_fe561022b93d_16 i (words check_fe561022b93d_16 i) = .yes :=
  positive_iff check_fe561022b93d_16 e i
example : tests check_fe561022b93d_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第六条（节选）　行政执法监督的主要内容：（一）行政执法主体的合法性；（二）规范性文件的合法性；
列举前两项归类核对
-/
def check_ad31adc68c0c_6 : Rule :=
  ⟨"行政执法监督的主要内容", .member, "行政执法主体的合法性", "规范性文件的合法性"⟩
theorem rule_ad31adc68c0c_6 (e : Evidence) (i : Position) :
    review check_ad31adc68c0c_6 e i = .listed ↔
    e.applies check_ad31adc68c0c_6 i (words check_ad31adc68c0c_6 i) = .yes ∧
    e.fact check_ad31adc68c0c_6 i (words check_ad31adc68c0c_6 i) = .yes :=
  positive_iff check_ad31adc68c0c_6 e i
example : tests check_ad31adc68c0c_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
