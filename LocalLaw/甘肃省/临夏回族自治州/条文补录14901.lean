import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第二十二条（节选）　公安部门应当完善养犬登记档案，配合农业农村部门做好犬只电子标识的植入和信息管理，做到共享，服务公众。
明示主体的整句履行义务
-/
def check_3ff74e0b5e16_22 : Rule :=
  ⟨"公安部门", "公安部门", "", "完善养犬登记档案，配合农业农村部门做好犬只电子标识的植入和信息管理，做到共享，服务公众", .duty⟩
theorem rule_3ff74e0b5e16_22 (e : Evidence) :
    review check_3ff74e0b5e16_22 e = outcome check_3ff74e0b5e16_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff74e0b5e16_22.context = .yes ∧ e.party check_3ff74e0b5e16_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff74e0b5e16_22.action = .yes ∧ qualification check_3ff74e0b5e16_22 e = .yes :=
  review_iff check_3ff74e0b5e16_22 e
example : tests check_3ff74e0b5e16_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十一条（节选）　县（市）人民政府公安机关交通管理部门可以根据法律、法规规定和城市道路交通状况，在客运站点、公共交通枢纽、商业聚集区、学校、幼儿园、医疗机构、公共服务机构等人员聚集区域的道路两侧，设置即停即走区域，用于机动车临时停靠上下乘客。
明示主体的整句选择办理
-/
def check_2801b7164ddf_31 : Rule :=
  ⟨"县（市）人民政府公安机关交通管理部门", "县（市）人民政府公安机关交通管理部门", "", "根据法律、法规规定和城市道路交通状况，在客运站点、公共交通枢纽、商业聚集区、学校、幼儿园、医疗机构、公共服务机构等人员聚集区域的道路两侧，设置即停即走区域，用于机动车临时停靠上下乘客", .choice⟩
theorem rule_2801b7164ddf_31 (e : Evidence) :
    review check_2801b7164ddf_31 e = outcome check_2801b7164ddf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_31.context = .yes ∧ e.party check_2801b7164ddf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_31.action = .yes ∧ qualification check_2801b7164ddf_31 e = .yes :=
  review_iff check_2801b7164ddf_31 e
example : tests check_2801b7164ddf_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十四条（节选）　自治州、县（市）人民政府教育部门应当依法将黄河文化融入中小学教育教学过程，培养青少年对黄河文化的认同感、自豪感和保护传承的使命感，铸牢中华民族共同体意识。
明示主体的整句履行义务
-/
def check_0ad06c494d1c_24 : Rule :=
  ⟨"自治州、县（市）人民政府教育部门", "自治州、县（市）人民政府教育部门", "", "依法将黄河文化融入中小学教育教学过程，培养青少年对黄河文化的认同感、自豪感和保护传承的使命感，铸牢中华民族共同体意识", .duty⟩
theorem rule_0ad06c494d1c_24 (e : Evidence) :
    review check_0ad06c494d1c_24 e = outcome check_0ad06c494d1c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_24.context = .yes ∧ e.party check_0ad06c494d1c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_24.action = .yes ∧ qualification check_0ad06c494d1c_24 e = .yes :=
  review_iff check_0ad06c494d1c_24 e
example : tests check_0ad06c494d1c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
