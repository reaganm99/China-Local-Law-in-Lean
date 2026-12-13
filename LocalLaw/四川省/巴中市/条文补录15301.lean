import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十六条（节选）　再生资源回收点、农资销售单位、其他生活垃圾收储转运站回收的有害垃圾、农业生产废弃物应当按照国家规定交有关专业机构处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3b3ec594ca7_26 : Rule :=
  ⟨"再生资源回收点、农资销售单位、其他生活垃圾收储转运站回收的有害垃圾、农业生产废弃物", "本分句依上下文确定的适用主体", "", "按照国家规定交有关专业机构处理", .duty⟩
theorem rule_d3b3ec594ca7_26 (e : Evidence) :
    review check_d3b3ec594ca7_26 e = outcome check_d3b3ec594ca7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3b3ec594ca7_26.context = .yes ∧ e.party check_d3b3ec594ca7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3b3ec594ca7_26.action = .yes ∧ qualification check_d3b3ec594ca7_26 e = .yes :=
  review_iff check_d3b3ec594ca7_26 e
example : tests check_d3b3ec594ca7_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内施行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a86a5b2b49ea_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内施行", .choice⟩
theorem rule_a86a5b2b49ea_9 (e : Evidence) :
    review check_a86a5b2b49ea_9 e = outcome check_a86a5b2b49ea_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a86a5b2b49ea_9.context = .yes ∧ e.party check_a86a5b2b49ea_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a86a5b2b49ea_9.action = .yes ∧ qualification check_a86a5b2b49ea_9 e = .yes :=
  review_iff check_a86a5b2b49ea_9 e
example : tests check_a86a5b2b49ea_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十六条（节选）　施工活动造成污水处理设施损坏的，应当依法赔偿或者修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fde7b61664bb_26 : Rule :=
  ⟨"施工活动造成污水处理设施损坏的，", "本分句依上下文确定的适用主体", "依法", "赔偿或者修复", .duty⟩
theorem rule_fde7b61664bb_26 (e : Evidence) :
    review check_fde7b61664bb_26 e = outcome check_fde7b61664bb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_fde7b61664bb_26.context = .yes ∧ e.party check_fde7b61664bb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fde7b61664bb_26.action = .yes ∧ qualification check_fde7b61664bb_26 e = .yes :=
  review_iff check_fde7b61664bb_26 e
example : tests check_fde7b61664bb_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十五条（节选）　新建城市主干路、次干路，应当规划建设非机动车道；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_489506208185_15 : Rule :=
  ⟨"新建城市主干路、次干路，", "本分句依上下文确定的适用主体", "", "规划建设非机动车道", .duty⟩
theorem rule_489506208185_15 (e : Evidence) :
    review check_489506208185_15 e = outcome check_489506208185_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_489506208185_15.context = .yes ∧ e.party check_489506208185_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_489506208185_15.action = .yes ∧ qualification check_489506208185_15 e = .yes :=
  review_iff check_489506208185_15 e
example : tests check_489506208185_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十五条（节选）　容易引发道路交通拥堵的医院、学校、商场、宾馆、车站、机场、码头、旅游景点等场所的经营或者管理单位，应当协助公安机关交通管理部门维护交通秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_489506208185_45 : Rule :=
  ⟨"容易引发道路交通拥堵的医院、学校、商场、宾馆、车站、机场、码头、旅游景点等场所的经营或者管理单位，", "本分句依上下文确定的适用主体", "", "协助公安机关交通管理部门维护交通秩序", .duty⟩
theorem rule_489506208185_45 (e : Evidence) :
    review check_489506208185_45 e = outcome check_489506208185_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_489506208185_45.context = .yes ∧ e.party check_489506208185_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_489506208185_45.action = .yes ∧ qualification check_489506208185_45 e = .yes :=
  review_iff check_489506208185_45 e
example : tests check_489506208185_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
