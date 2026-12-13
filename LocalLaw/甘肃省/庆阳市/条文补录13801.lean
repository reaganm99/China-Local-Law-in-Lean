import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三条（节选）　市人民代表大会及其常务委员会的立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心的发展思想，坚持和发展全过程人民民主，倡导和弘扬社会主义核心价值观，遵循法制统一的原则，突出地方特色，依照法定权限和程序开展。
适用语境与履行义务
-/
def check_ccda66aa0b63_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会的立法", "市人民代表大会及其常务委员会的立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心的发展思想，坚持和发展全过程人民民主，倡导和弘扬社会主义核心价值观，遵循法制统一的原则，突出地方特色，依照法定权限和程序开展", .duty⟩
theorem rule_ccda66aa0b63_3 (e : Evidence) :
    review check_ccda66aa0b63_3 e = outcome check_ccda66aa0b63_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccda66aa0b63_3.context = .yes ∧ e.party check_ccda66aa0b63_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccda66aa0b63_3.action = .yes ∧ qualification check_ccda66aa0b63_3 e = .yes :=
  review_iff check_ccda66aa0b63_3 e
example : tests check_ccda66aa0b63_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第八条（节选）　停车设施专项规划应当统筹地上地下空间，合理布局停车设施，明确控制目标和建设时序，并将停车设施与城市交通枢纽紧密衔接。
适用语境与履行义务
-/
def check_75c11ec3df8f_8 : Rule :=
  ⟨"停车设施专项规划", "停车设施专项规划", "", "统筹地上地下空间，合理布局停车设施，明确控制目标和建设时序，并将停车设施与城市交通枢纽紧密衔接", .duty⟩
theorem rule_75c11ec3df8f_8 (e : Evidence) :
    review check_75c11ec3df8f_8 e = outcome check_75c11ec3df8f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_75c11ec3df8f_8.context = .yes ∧ e.party check_75c11ec3df8f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75c11ec3df8f_8.action = .yes ∧ qualification check_75c11ec3df8f_8 e = .yes :=
  review_iff check_75c11ec3df8f_8 e
example : tests check_75c11ec3df8f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第二十九条（节选）　在物业管理区域内，业主大会、业主委员会应当积极配合相关居民委员会依法履行自治管理职责，支持居民委员会开展工作，并接受其指导和监督。
适用语境与履行义务
-/
def check_e39cb1f0f207_29 : Rule :=
  ⟨"在物业管理区域内", "业主大会、业主委员会", "", "积极配合相关居民委员会依法履行自治管理职责，支持居民委员会开展工作，并接受其指导和监督", .duty⟩
theorem rule_e39cb1f0f207_29 (e : Evidence) :
    review check_e39cb1f0f207_29 e = outcome check_e39cb1f0f207_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e39cb1f0f207_29.context = .yes ∧ e.party check_e39cb1f0f207_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e39cb1f0f207_29.action = .yes ∧ qualification check_e39cb1f0f207_29 e = .yes :=
  review_iff check_e39cb1f0f207_29 e
example : tests check_e39cb1f0f207_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第十条（节选）　在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库的周边，土地所有权人、使用权人或者相关管理单位应当营造植物保护带。
适用语境与履行义务
-/
def check_56798317ad8d_10 : Rule :=
  ⟨"在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库的周边", "土地所有权人、使用权人或者相关管理单位", "", "营造植物保护带", .duty⟩
theorem rule_56798317ad8d_10 (e : Evidence) :
    review check_56798317ad8d_10 e = outcome check_56798317ad8d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_56798317ad8d_10.context = .yes ∧ e.party check_56798317ad8d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56798317ad8d_10.action = .yes ∧ qualification check_56798317ad8d_10 e = .yes :=
  review_iff check_56798317ad8d_10 e
example : tests check_56798317ad8d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第十四条（节选）　董志塬区域内固沟保塬、海绵城市设施的所有权人或者使用权人应当加强对设施的管理与维护，落实管护责任，保障其功能正常发挥。
适用语境与履行义务
-/
def check_56798317ad8d_14 : Rule :=
  ⟨"董志塬区域内固沟保塬、海绵城市设施的所有权人或者使用权人", "董志塬区域内固沟保塬、海绵城市设施的所有权人或者使用权人", "", "加强对设施的管理与维护，落实管护责任，保障其功能正常发挥", .duty⟩
theorem rule_56798317ad8d_14 (e : Evidence) :
    review check_56798317ad8d_14 e = outcome check_56798317ad8d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_56798317ad8d_14.context = .yes ∧ e.party check_56798317ad8d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56798317ad8d_14.action = .yes ∧ qualification check_56798317ad8d_14 e = .yes :=
  review_iff check_56798317ad8d_14 e
example : tests check_56798317ad8d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
