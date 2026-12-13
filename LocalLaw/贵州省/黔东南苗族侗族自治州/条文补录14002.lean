import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十二条（节选）　流域内各级人民政府及其有关行政主管部门、中小学应当加强㵲阳河流域管理保护宣传教育，普及生态环境保护知识，引导公众自觉遵守㵲阳河流域管理保护的有关法律法规。
同一义务下的连续要求记录
-/
def check_5a1b3fc336a1_12 : Rule :=
  ⟨"流域内各级人民政府及其有关行政主管部门、中小学", ["加强㵲阳河流域管理保护宣传教育", "普及生态环境保护知识", "引导公众自觉遵守㵲阳河流域管理保护的有关法律法规"]⟩
theorem rule_5a1b3fc336a1_12 (e : Evidence) :
    complete check_5a1b3fc336a1_12 e = true ↔ e.sameCase = true ∧ e.context check_5a1b3fc336a1_12.subject = .yes ∧
      (∃ a ∈ check_5a1b3fc336a1_12.actions, documented check_5a1b3fc336a1_12 e a = true) ∧
      ∀ a ∈ check_5a1b3fc336a1_12.actions, e.applicable a = .no ∨ documented check_5a1b3fc336a1_12 e a = true :=
  complete_iff check_5a1b3fc336a1_12 e
set_option maxRecDepth 4096 in
example : tests check_5a1b3fc336a1_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十三条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当遵守排污许可证的要求，按照规定运行和维护污染防治设施，建立生态环境管理制度，严格控制污染物排放。
同一义务下的连续要求记录
-/
def check_5a1b3fc336a1_43 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者", ["遵守排污许可证的要求", "按照规定运行和维护污染防治设施", "建立生态环境管理制度", "严格控制污染物排放"]⟩
theorem rule_5a1b3fc336a1_43 (e : Evidence) :
    complete check_5a1b3fc336a1_43 e = true ↔ e.sameCase = true ∧ e.context check_5a1b3fc336a1_43.subject = .yes ∧
      (∃ a ∈ check_5a1b3fc336a1_43.actions, documented check_5a1b3fc336a1_43 e a = true) ∧
      ∀ a ∈ check_5a1b3fc336a1_43.actions, e.applicable a = .no ∨ documented check_5a1b3fc336a1_43 e a = true :=
  complete_iff check_5a1b3fc336a1_43 e
set_option maxRecDepth 4096 in
example : tests check_5a1b3fc336a1_43 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十七条（节选）　住（用）户投放垃圾前应当进行初步分类，将易腐垃圾、可燃烧物等充分回收利用与减量化处理。
同一义务下的连续要求记录
-/
def check_1b92b0c33d88_17 : Rule :=
  ⟨"住（用）户投放垃圾前", ["进行初步分类", "将易腐垃圾、可燃烧物等充分回收利用与减量化处理"]⟩
theorem rule_1b92b0c33d88_17 (e : Evidence) :
    complete check_1b92b0c33d88_17 e = true ↔ e.sameCase = true ∧ e.context check_1b92b0c33d88_17.subject = .yes ∧
      (∃ a ∈ check_1b92b0c33d88_17.actions, documented check_1b92b0c33d88_17 e a = true) ∧
      ∀ a ∈ check_1b92b0c33d88_17.actions, e.applicable a = .no ∨ documented check_1b92b0c33d88_17 e a = true :=
  complete_iff check_1b92b0c33d88_17 e
set_option maxRecDepth 4096 in
example : tests check_1b92b0c33d88_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第六条（节选）　自治州和从江县、榕江县人民政府应当制定有利于月亮山梯田可持续发展的土地等政策，引导、帮助农民发展经济。
同一义务下的连续要求记录
-/
def check_97375c274624_6 : Rule :=
  ⟨"自治州和从江县、榕江县人民政府", ["制定有利于月亮山梯田可持续发展的土地等政策", "引导、帮助农民发展经济"]⟩
theorem rule_97375c274624_6 (e : Evidence) :
    complete check_97375c274624_6 e = true ↔ e.sameCase = true ∧ e.context check_97375c274624_6.subject = .yes ∧
      (∃ a ∈ check_97375c274624_6.actions, documented check_97375c274624_6 e a = true) ∧
      ∀ a ∈ check_97375c274624_6.actions, e.applicable a = .no ∨ documented check_97375c274624_6 e a = true :=
  complete_iff check_97375c274624_6 e
set_option maxRecDepth 4096 in
example : tests check_97375c274624_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十八条（节选）　梯田保护区范围内的土地征收、征用应当符合国家有关法律法规，并严格控制。
同一义务下的连续要求记录
-/
def check_97375c274624_18 : Rule :=
  ⟨"梯田保护区范围内的土地征收、征用", ["符合国家有关法律法规", "并严格控制"]⟩
theorem rule_97375c274624_18 (e : Evidence) :
    complete check_97375c274624_18 e = true ↔ e.sameCase = true ∧ e.context check_97375c274624_18.subject = .yes ∧
      (∃ a ∈ check_97375c274624_18.actions, documented check_97375c274624_18 e a = true) ∧
      ∀ a ∈ check_97375c274624_18.actions, e.applicable a = .no ∨ documented check_97375c274624_18 e a = true :=
  complete_iff check_97375c274624_18 e
set_option maxRecDepth 4096 in
example : tests check_97375c274624_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二十三条（节选）　自治州和从江县、榕江县人民政府应当加强梯田保护区范围内河道、坝塘、沟渠等水利设施的保护和建设，保障梯田水源，维护梯田的自然灌溉系统。
同一义务下的连续要求记录
-/
def check_97375c274624_23 : Rule :=
  ⟨"自治州和从江县、榕江县人民政府", ["加强梯田保护区范围内河道、坝塘、沟渠等水利设施的保护和建设", "保障梯田水源", "维护梯田的自然灌溉系统"]⟩
theorem rule_97375c274624_23 (e : Evidence) :
    complete check_97375c274624_23 e = true ↔ e.sameCase = true ∧ e.context check_97375c274624_23.subject = .yes ∧
      (∃ a ∈ check_97375c274624_23.actions, documented check_97375c274624_23 e a = true) ∧
      ∀ a ∈ check_97375c274624_23.actions, e.applicable a = .no ∨ documented check_97375c274624_23 e a = true :=
  complete_iff check_97375c274624_23 e
set_option maxRecDepth 4096 in
example : tests check_97375c274624_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二十六条（节选）　自治州和从江县、榕江县人民政府及相关部门应当按照国家有关规定，对梯田保护区范围内的开发利用项目给予支持，科学合理地进行道路交通、农田水利、电力等基础设施和服务设施建设。
同一义务下的连续要求记录
-/
def check_97375c274624_26 : Rule :=
  ⟨"自治州和从江县、榕江县人民政府及相关部门", ["按照国家有关规定", "对梯田保护区范围内的开发利用项目给予支持", "科学合理地进行道路交通、农田水利、电力等基础设施和服务设施建设"]⟩
theorem rule_97375c274624_26 (e : Evidence) :
    complete check_97375c274624_26 e = true ↔ e.sameCase = true ∧ e.context check_97375c274624_26.subject = .yes ∧
      (∃ a ∈ check_97375c274624_26.actions, documented check_97375c274624_26 e a = true) ∧
      ∀ a ∈ check_97375c274624_26.actions, e.applicable a = .no ∨ documented check_97375c274624_26 e a = true :=
  complete_iff check_97375c274624_26 e
set_option maxRecDepth 4096 in
example : tests check_97375c274624_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第三条（节选）　隆里古城的保护应当铸牢中华民族共同体意识，遵循科学规划、保护优先、合理利用的原则，保持历史真实性、风貌完整性、文化传承性和生活延续性。
同一义务下的连续要求记录
-/
def check_7f70057ee054_3 : Rule :=
  ⟨"隆里古城的保护", ["铸牢中华民族共同体意识", "遵循科学规划、保护优先、合理利用的原则", "保持历史真实性、风貌完整性、文化传承性和生活延续性"]⟩
theorem rule_7f70057ee054_3 (e : Evidence) :
    complete check_7f70057ee054_3 e = true ↔ e.sameCase = true ∧ e.context check_7f70057ee054_3.subject = .yes ∧
      (∃ a ∈ check_7f70057ee054_3.actions, documented check_7f70057ee054_3 e a = true) ∧
      ∀ a ∈ check_7f70057ee054_3.actions, e.applicable a = .no ∨ documented check_7f70057ee054_3 e a = true :=
  complete_iff check_7f70057ee054_3 e
set_option maxRecDepth 4096 in
example : tests check_7f70057ee054_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
