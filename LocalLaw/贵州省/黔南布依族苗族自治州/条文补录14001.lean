import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三条（节选）　幼儿园规划建设应当坚持政府主导、城乡统筹、科学规划、合理布局、就近入园的原则，保证幼儿园规划建设与经济社会发展水平和学前教育需求相适应。
同一义务下的连续要求记录
-/
def check_25a9e8f2d5c8_3 : Rule :=
  ⟨"幼儿园规划建设", ["坚持政府主导、城乡统筹、科学规划、合理布局、就近入园的原则", "保证幼儿园规划建设与经济社会发展水平和学前教育需求相适应"]⟩
theorem rule_25a9e8f2d5c8_3 (e : Evidence) :
    complete check_25a9e8f2d5c8_3 e = true ↔ e.sameCase = true ∧ e.context check_25a9e8f2d5c8_3.subject = .yes ∧
      (∃ a ∈ check_25a9e8f2d5c8_3.actions, documented check_25a9e8f2d5c8_3 e a = true) ∧
      ∀ a ∈ check_25a9e8f2d5c8_3.actions, e.applicable a = .no ∨ documented check_25a9e8f2d5c8_3 e a = true :=
  complete_iff check_25a9e8f2d5c8_3 e
set_option maxRecDepth 4096 in
example : tests check_25a9e8f2d5c8_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十九条（节选）　自治州、县（市）人民政府应当按照幼儿园布局专项规划有序建设幼儿园，确保本行政区域内适龄儿童就近入园。
同一义务下的连续要求记录
-/
def check_25a9e8f2d5c8_19 : Rule :=
  ⟨"自治州、县（市）人民政府", ["按照幼儿园布局专项规划有序建设幼儿园", "确保本行政区域内适龄儿童就近入园"]⟩
theorem rule_25a9e8f2d5c8_19 (e : Evidence) :
    complete check_25a9e8f2d5c8_19 e = true ↔ e.sameCase = true ∧ e.context check_25a9e8f2d5c8_19.subject = .yes ∧
      (∃ a ∈ check_25a9e8f2d5c8_19.actions, documented check_25a9e8f2d5c8_19 e a = true) ∧
      ∀ a ∈ check_25a9e8f2d5c8_19.actions, e.applicable a = .no ∨ documented check_25a9e8f2d5c8_19 e a = true :=
  complete_iff check_25a9e8f2d5c8_19 e
set_option maxRecDepth 4096 in
example : tests check_25a9e8f2d5c8_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十八条（节选）　婴幼儿托育机构设置应当综合考虑城乡区域发展特点，根据经济社会发展水平、群众需求，科学规划，合理布局。
同一义务下的连续要求记录
-/
def check_25a9e8f2d5c8_28 : Rule :=
  ⟨"婴幼儿托育机构设置", ["综合考虑城乡区域发展特点", "根据经济社会发展水平、群众需求", "科学规划", "合理布局"]⟩
theorem rule_25a9e8f2d5c8_28 (e : Evidence) :
    complete check_25a9e8f2d5c8_28 e = true ↔ e.sameCase = true ∧ e.context check_25a9e8f2d5c8_28.subject = .yes ∧
      (∃ a ∈ check_25a9e8f2d5c8_28.actions, documented check_25a9e8f2d5c8_28 e a = true) ∧
      ∀ a ∈ check_25a9e8f2d5c8_28.actions, e.applicable a = .no ∨ documented check_25a9e8f2d5c8_28 e a = true :=
  complete_iff check_25a9e8f2d5c8_28 e
set_option maxRecDepth 4096 in
example : tests check_25a9e8f2d5c8_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第六条（节选）　自治州人民政府与流域内县级人民政府应当加强对樟江流域保护工作的领导，建立健全流域保护管理机制，建立综合协调机构。
同一义务下的连续要求记录
-/
def check_8afa5423811a_6 : Rule :=
  ⟨"自治州人民政府与流域内县级人民政府", ["加强对樟江流域保护工作的领导", "建立健全流域保护管理机制", "建立综合协调机构"]⟩
theorem rule_8afa5423811a_6 (e : Evidence) :
    complete check_8afa5423811a_6 e = true ↔ e.sameCase = true ∧ e.context check_8afa5423811a_6.subject = .yes ∧
      (∃ a ∈ check_8afa5423811a_6.actions, documented check_8afa5423811a_6 e a = true) ∧
      ∀ a ∈ check_8afa5423811a_6.actions, e.applicable a = .no ∨ documented check_8afa5423811a_6 e a = true :=
  complete_iff check_8afa5423811a_6 e
set_option maxRecDepth 4096 in
example : tests check_8afa5423811a_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第二十三条（节选）　自治州人民政府应当按照谁污染、谁治理的原则，建立完善樟江流域水环境质量管理制度。
同一义务下的连续要求记录
-/
def check_8afa5423811a_23 : Rule :=
  ⟨"自治州人民政府", ["按照谁污染、谁治理的原则", "建立完善樟江流域水环境质量管理制度"]⟩
theorem rule_8afa5423811a_23 (e : Evidence) :
    complete check_8afa5423811a_23 e = true ↔ e.sameCase = true ∧ e.context check_8afa5423811a_23.subject = .yes ∧
      (∃ a ∈ check_8afa5423811a_23.actions, documented check_8afa5423811a_23 e a = true) ∧
      ∀ a ∈ check_8afa5423811a_23.actions, e.applicable a = .no ∨ documented check_8afa5423811a_23 e a = true :=
  complete_iff check_8afa5423811a_23 e
set_option maxRecDepth 4096 in
example : tests check_8afa5423811a_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第二十二条（节选）　自治州和相关的县级人民政府应当以水书文献典籍、水书国际编码字符为依据，保护传承水书文字。
同一义务下的连续要求记录
-/
def check_73beec086c2f_22 : Rule :=
  ⟨"自治州和相关的县级人民政府", ["以水书文献典籍、水书国际编码字符为依据", "保护传承水书文字"]⟩
theorem rule_73beec086c2f_22 (e : Evidence) :
    complete check_73beec086c2f_22 e = true ↔ e.sameCase = true ∧ e.context check_73beec086c2f_22.subject = .yes ∧
      (∃ a ∈ check_73beec086c2f_22.actions, documented check_73beec086c2f_22 e a = true) ∧
      ∀ a ∈ check_73beec086c2f_22.actions, e.applicable a = .no ∨ documented check_73beec086c2f_22 e a = true :=
  complete_iff check_73beec086c2f_22 e
set_option maxRecDepth 4096 in
example : tests check_73beec086c2f_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十六条（节选）　涟江河道的管理应当服从流域保护规划，符合国家规定的防洪标准、通航标准和其他有关技术要求，维护堤防安全，保持河势稳定和行洪、航运通畅。
同一义务下的连续要求记录
-/
def check_045539edf29e_16 : Rule :=
  ⟨"涟江河道的管理", ["服从流域保护规划", "符合国家规定的防洪标准、通航标准和其他有关技术要求", "维护堤防安全", "保持河势稳定和行洪、航运通畅"]⟩
theorem rule_045539edf29e_16 (e : Evidence) :
    complete check_045539edf29e_16 e = true ↔ e.sameCase = true ∧ e.context check_045539edf29e_16.subject = .yes ∧
      (∃ a ∈ check_045539edf29e_16.actions, documented check_045539edf29e_16 e a = true) ∧
      ∀ a ∈ check_045539edf29e_16.actions, e.applicable a = .no ∨ documented check_045539edf29e_16 e a = true :=
  complete_iff check_045539edf29e_16 e
set_option maxRecDepth 4096 in
example : tests check_045539edf29e_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十七条（节选）　自治州人民政府水行政主管部门应当会同生态环境等行政主管部门制定基于生态流量保障的水量调度方案，确定涟江流域干流的合理流量和水库、水电站的下泄生态流量。
同一义务下的连续要求记录
-/
def check_045539edf29e_27 : Rule :=
  ⟨"自治州人民政府水行政主管部门", ["会同生态环境等行政主管部门制定基于生态流量保障的水量调度方案", "确定涟江流域干流的合理流量和水库、水电站的下泄生态流量"]⟩
theorem rule_045539edf29e_27 (e : Evidence) :
    complete check_045539edf29e_27 e = true ↔ e.sameCase = true ∧ e.context check_045539edf29e_27.subject = .yes ∧
      (∃ a ∈ check_045539edf29e_27.actions, documented check_045539edf29e_27 e a = true) ∧
      ∀ a ∈ check_045539edf29e_27.actions, e.applicable a = .no ∨ documented check_045539edf29e_27 e a = true :=
  complete_iff check_045539edf29e_27 e
set_option maxRecDepth 4096 in
example : tests check_045539edf29e_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
