import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第八条（节选）　发展和改革、民政、财政、自然资源和城乡建设、生态环境、交通运输、水利、旅游、应急管理、规划等主管部门应当根据有关法律法规的规定，按照市人民政府制定的部门工作权责清单履行各自职责，做好山体保护管理工作。
明示主体的整句履行义务
-/
def check_7adbee12c46d_8 : Rule :=
  ⟨"发展和改革、民政、财政、自然资源和城乡建设、生态环境、交通运输、水利、旅游、应急管理、规划等主管部门", "发展和改革、民政、财政、自然资源和城乡建设、生态环境、交通运输、水利、旅游、应急管理、规划等主管部门", "", "根据有关法律法规的规定，按照市人民政府制定的部门工作权责清单履行各自职责，做好山体保护管理工作", .duty⟩
theorem rule_7adbee12c46d_8 (e : Evidence) :
    review check_7adbee12c46d_8 e = outcome check_7adbee12c46d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7adbee12c46d_8.context = .yes ∧ e.party check_7adbee12c46d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7adbee12c46d_8.action = .yes ∧ qualification check_7adbee12c46d_8 e = .yes :=
  review_iff check_7adbee12c46d_8 e
example : tests check_7adbee12c46d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照省人民政府批准的饮用水水源保护区划定方案，在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，向社会公示饮用水水源一级保护区、二级保护区和准保护区的边界范围。
明示主体的整句履行义务
-/
def check_c55f873407d4_10 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "按照省人民政府批准的饮用水水源保护区划定方案，在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，向社会公示饮用水水源一级保护区、二级保护区和准保护区的边界范围", .duty⟩
theorem rule_c55f873407d4_10 (e : Evidence) :
    review check_c55f873407d4_10 e = outcome check_c55f873407d4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c55f873407d4_10.context = .yes ∧ e.party check_c55f873407d4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c55f873407d4_10.action = .yes ∧ qualification check_c55f873407d4_10 e = .yes :=
  review_iff check_c55f873407d4_10 e
example : tests check_c55f873407d4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第二十四条（节选）　卫生健康主管部门、生态环境主管部门应当责令医疗卫生机构和医疗废物集中处置单位加强医疗废物集中处置和医疗污水无害化处理，对医疗废物收集、运送、贮存、处置中的疾病防治工作和环境污染防治工作进行定期监督检查或者不定期抽查。
明示主体的整句履行义务
-/
def check_c55f873407d4_24 : Rule :=
  ⟨"卫生健康主管部门、生态环境主管部门", "卫生健康主管部门、生态环境主管部门", "", "责令医疗卫生机构和医疗废物集中处置单位加强医疗废物集中处置和医疗污水无害化处理，对医疗废物收集、运送、贮存、处置中的疾病防治工作和环境污染防治工作进行定期监督检查或者不定期抽查", .duty⟩
theorem rule_c55f873407d4_24 (e : Evidence) :
    review check_c55f873407d4_24 e = outcome check_c55f873407d4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c55f873407d4_24.context = .yes ∧ e.party check_c55f873407d4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c55f873407d4_24.action = .yes ∧ qualification check_c55f873407d4_24 e = .yes :=
  review_iff check_c55f873407d4_24 e
example : tests check_c55f873407d4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
