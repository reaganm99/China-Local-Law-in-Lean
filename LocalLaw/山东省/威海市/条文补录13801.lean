import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第十六条（节选）　公共厕所附近可以设置临时道路停车泊位。
适用语境与选择办理
-/
def check_b1f0c753829c_16 : Rule :=
  ⟨"公共厕所附近", "公共厕所附近", "", "设置临时道路停车泊位", .choice⟩
theorem rule_b1f0c753829c_16 (e : Evidence) :
    review check_b1f0c753829c_16 e = outcome check_b1f0c753829c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f0c753829c_16.context = .yes ∧ e.party check_b1f0c753829c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f0c753829c_16.action = .yes ∧ qualification check_b1f0c753829c_16 e = .yes :=
  review_iff check_b1f0c753829c_16 e
example : tests check_b1f0c753829c_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治威海建设。
适用语境与履行义务
-/
def check_8dabf71afec6_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治威海建设", .duty⟩
theorem rule_8dabf71afec6_3 (e : Evidence) :
    review check_8dabf71afec6_3 e = outcome check_8dabf71afec6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dabf71afec6_3.context = .yes ∧ e.party check_8dabf71afec6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dabf71afec6_3.action = .yes ∧ qualification check_8dabf71afec6_3 e = .yes :=
  review_iff check_8dabf71afec6_3 e
example : tests check_8dabf71afec6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十条（节选）　市、区（县级市）人民政府应当根据经济社会发展水平，逐步增加基本公共服务内容，扩大服务对象范围，提高服务标准。
适用语境与履行义务
-/
def check_f9d788f9021c_20 : Rule :=
  ⟨"市、区（县级市）人民政府", "市、区（县级市）人民政府", "", "根据经济社会发展水平，逐步增加基本公共服务内容，扩大服务对象范围，提高服务标准", .duty⟩
theorem rule_f9d788f9021c_20 (e : Evidence) :
    review check_f9d788f9021c_20 e = outcome check_f9d788f9021c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9d788f9021c_20.context = .yes ∧ e.party check_f9d788f9021c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9d788f9021c_20.action = .yes ∧ qualification check_f9d788f9021c_20 e = .yes :=
  review_iff check_f9d788f9021c_20 e
example : tests check_f9d788f9021c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十三条（节选）　市人民政府应当根据生活垃圾分类产生的有害垃圾数量和种类，制定有害垃圾处理方案，提高有害垃圾资源化利用水平。
适用语境与履行义务
-/
def check_4bcd00716b3e_13 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "根据生活垃圾分类产生的有害垃圾数量和种类，制定有害垃圾处理方案，提高有害垃圾资源化利用水平", .duty⟩
theorem rule_4bcd00716b3e_13 (e : Evidence) :
    review check_4bcd00716b3e_13 e = outcome check_4bcd00716b3e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bcd00716b3e_13.context = .yes ∧ e.party check_4bcd00716b3e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bcd00716b3e_13.action = .yes ∧ qualification check_4bcd00716b3e_13 e = .yes :=
  review_iff check_4bcd00716b3e_13 e
example : tests check_4bcd00716b3e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十八条（节选）　城市建成区可以设置早市、夜市、季节性农副产品临时经营摊点。
适用语境与选择办理
-/
def check_a351da003a05_48 : Rule :=
  ⟨"城市建成区", "城市建成区", "", "设置早市、夜市、季节性农副产品临时经营摊点", .choice⟩
theorem rule_a351da003a05_48 (e : Evidence) :
    review check_a351da003a05_48 e = outcome check_a351da003a05_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a351da003a05_48.context = .yes ∧ e.party check_a351da003a05_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a351da003a05_48.action = .yes ∧ qualification check_a351da003a05_48 e = .yes :=
  review_iff check_a351da003a05_48 e
example : tests check_a351da003a05_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
