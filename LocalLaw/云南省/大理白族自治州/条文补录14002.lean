import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第四条（节选）　民宿的管理和促进应当坚持生态优先、文化为根、以人为本、突出特色、社会参与、融合发展的原则，实现经济效益、社会效益和生态效益相统一。
同一义务下的连续要求记录
-/
def check_49f3d306932f_4 : Rule :=
  ⟨"民宿的管理和促进", ["坚持生态优先、文化为根、以人为本、突出特色、社会参与、融合发展的原则", "实现经济效益、社会效益和生态效益相统一"]⟩
theorem rule_49f3d306932f_4 (e : Evidence) :
    complete check_49f3d306932f_4 e = true ↔ e.sameCase = true ∧ e.context check_49f3d306932f_4.subject = .yes ∧
      (∃ a ∈ check_49f3d306932f_4.actions, documented check_49f3d306932f_4 e a = true) ∧
      ∀ a ∈ check_49f3d306932f_4.actions, e.applicable a = .no ∨ documented check_49f3d306932f_4 e a = true :=
  complete_iff check_49f3d306932f_4 e
set_option maxRecDepth 4096 in
example : tests check_49f3d306932f_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十六条（节选）　自治州、县（市）人民政府及其文化行政主管部门应当将非物质文化遗产列为本地旅游宣传内容，支持、指导有条件的代表性项目保护责任单位、代表性传承人开展文化观光游、文化体验游、文化休闲游等特色文化旅游。
同一义务下的连续要求记录
-/
def check_c2540e3171f2_26 : Rule :=
  ⟨"自治州、县（市）人民政府及其文化行政主管部门", ["将非物质文化遗产列为本地旅游宣传内容", "支持、指导有条件的代表性项目保护责任单位、代表性传承人开展文化观光游、文化体验游、文化休闲游等特色文化旅游"]⟩
theorem rule_c2540e3171f2_26 (e : Evidence) :
    complete check_c2540e3171f2_26 e = true ↔ e.sameCase = true ∧ e.context check_c2540e3171f2_26.subject = .yes ∧
      (∃ a ∈ check_c2540e3171f2_26.actions, documented check_c2540e3171f2_26 e a = true) ∧
      ∀ a ∈ check_c2540e3171f2_26.actions, e.applicable a = .no ∨ documented check_c2540e3171f2_26 e a = true :=
  complete_iff check_c2540e3171f2_26 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十七条（节选）　自治州、县（市）人民政府及其相关部门应当采取措施，对非物质文化遗产代表性项目所需的濒危原材料予以科学保护。
同一义务下的连续要求记录
-/
def check_c2540e3171f2_27 : Rule :=
  ⟨"自治州、县（市）人民政府及其相关部门", ["采取措施", "对非物质文化遗产代表性项目所需的濒危原材料予以科学保护"]⟩
theorem rule_c2540e3171f2_27 (e : Evidence) :
    complete check_c2540e3171f2_27 e = true ↔ e.sameCase = true ∧ e.context check_c2540e3171f2_27.subject = .yes ∧
      (∃ a ∈ check_c2540e3171f2_27.actions, documented check_c2540e3171f2_27 e a = true) ∧
      ∀ a ∈ check_c2540e3171f2_27.actions, e.applicable a = .no ∨ documented check_c2540e3171f2_27 e a = true :=
  complete_iff check_c2540e3171f2_27 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十八条（节选）　报刊、广播、电视、网络等媒体应当做好非物质文化遗产保护的知识普及和宣传工作，提高全社会的保护意识。
同一义务下的连续要求记录
-/
def check_c2540e3171f2_28 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体", ["做好非物质文化遗产保护的知识普及和宣传工作", "提高全社会的保护意识"]⟩
theorem rule_c2540e3171f2_28 (e : Evidence) :
    complete check_c2540e3171f2_28 e = true ↔ e.sameCase = true ∧ e.context check_c2540e3171f2_28.subject = .yes ∧
      (∃ a ∈ check_c2540e3171f2_28.actions, documented check_c2540e3171f2_28 e a = true) ∧
      ∀ a ∈ check_c2540e3171f2_28.actions, e.applicable a = .no ∨ documented check_c2540e3171f2_28 e a = true :=
  complete_iff check_c2540e3171f2_28 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三十三条（节选）　自治州、县（市）人民政府应当对国家文化行政主管部门命名的具有特色鲜明、群众喜闻乐见并广泛参与的中国民间文化艺术之乡，实行区域性重点保护。
同一义务下的连续要求记录
-/
def check_c2540e3171f2_33 : Rule :=
  ⟨"自治州、县（市）人民政府", ["对国家文化行政主管部门命名的具有特色鲜明、群众喜闻乐见并广泛参与的中国民间文化艺术之乡", "实行区域性重点保护"]⟩
theorem rule_c2540e3171f2_33 (e : Evidence) :
    complete check_c2540e3171f2_33 e = true ↔ e.sameCase = true ∧ e.context check_c2540e3171f2_33.subject = .yes ∧
      (∃ a ∈ check_c2540e3171f2_33.actions, documented check_c2540e3171f2_33 e a = true) ∧
      ∀ a ∈ check_c2540e3171f2_33.actions, e.applicable a = .no ∨ documented check_c2540e3171f2_33 e a = true :=
  complete_iff check_c2540e3171f2_33 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三十六条（节选）　自治州、县（市）人民政府应当建立非物质文化遗产保护工作考评制度，定期对本行政区域内非物质文化遗产保护工作开展情况及专项资金使用情况进行检查。
同一义务下的连续要求记录
-/
def check_c2540e3171f2_36 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立非物质文化遗产保护工作考评制度", "定期对本行政区域内非物质文化遗产保护工作开展情况及专项资金使用情况进行检查"]⟩
theorem rule_c2540e3171f2_36 (e : Evidence) :
    complete check_c2540e3171f2_36 e = true ↔ e.sameCase = true ∧ e.context check_c2540e3171f2_36.subject = .yes ∧
      (∃ a ∈ check_c2540e3171f2_36.actions, documented check_c2540e3171f2_36 e a = true) ∧
      ∀ a ∈ check_c2540e3171f2_36.actions, e.applicable a = .no ∨ documented check_c2540e3171f2_36 e a = true :=
  complete_iff check_c2540e3171f2_36 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
