import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第八条（节选）　自治州、县（市）人民政府文物行政部门及其他有关部门应当加强对文物保护工作的宣传教育，普及文物保护知识，增强公众文物保护意识。
同一义务下的连续要求记录
-/
def check_af0ef165764b_8 : Rule :=
  ⟨"自治州、县（市）人民政府文物行政部门及其他有关部门", ["加强对文物保护工作的宣传教育", "普及文物保护知识", "增强公众文物保护意识"]⟩
theorem rule_af0ef165764b_8 (e : Evidence) :
    complete check_af0ef165764b_8 e = true ↔ e.sameCase = true ∧ e.context check_af0ef165764b_8.subject = .yes ∧
      (∃ a ∈ check_af0ef165764b_8.actions, documented check_af0ef165764b_8 e a = true) ∧
      ∀ a ∈ check_af0ef165764b_8.actions, e.applicable a = .no ∨ documented check_af0ef165764b_8 e a = true :=
  complete_iff check_af0ef165764b_8 e
set_option maxRecDepth 4096 in
example : tests check_af0ef165764b_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十七条（节选）　自治州文物行政部门应当会同相关部门建立文物保护专家咨询制度，为地方文物保护工作提供政策、法律咨询和文物保护专业技术支持。
同一义务下的连续要求记录
-/
def check_af0ef165764b_17 : Rule :=
  ⟨"自治州文物行政部门", ["会同相关部门建立文物保护专家咨询制度", "为地方文物保护工作提供政策、法律咨询和文物保护专业技术支持"]⟩
theorem rule_af0ef165764b_17 (e : Evidence) :
    complete check_af0ef165764b_17 e = true ↔ e.sameCase = true ∧ e.context check_af0ef165764b_17.subject = .yes ∧
      (∃ a ∈ check_af0ef165764b_17.actions, documented check_af0ef165764b_17 e a = true) ∧
      ∀ a ∈ check_af0ef165764b_17.actions, e.applicable a = .no ∨ documented check_af0ef165764b_17 e a = true :=
  complete_iff check_af0ef165764b_17 e
set_option maxRecDepth 4096 in
example : tests check_af0ef165764b_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第四条（节选）　自治州、县（市）承担红色资源保护传承指导工作的机构应当建立红色资源保护传承专家委员会，对红色资源认定、保护、管理、传承等事项提供咨询、论证、评审等意见。
同一义务下的连续要求记录
-/
def check_2f393b72f51d_4 : Rule :=
  ⟨"自治州、县（市）承担红色资源保护传承指导工作的机构", ["建立红色资源保护传承专家委员会", "对红色资源认定、保护、管理、传承等事项提供咨询、论证、评审等意见"]⟩
theorem rule_2f393b72f51d_4 (e : Evidence) :
    complete check_2f393b72f51d_4 e = true ↔ e.sameCase = true ∧ e.context check_2f393b72f51d_4.subject = .yes ∧
      (∃ a ∈ check_2f393b72f51d_4.actions, documented check_2f393b72f51d_4 e a = true) ∧
      ∀ a ∈ check_2f393b72f51d_4.actions, e.applicable a = .no ∨ documented check_2f393b72f51d_4 e a = true :=
  complete_iff check_2f393b72f51d_4 e
set_option maxRecDepth 4096 in
example : tests check_2f393b72f51d_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第十七条（节选）　自治州、县（市）人民政府应当建立红色资源数据库，加强数字化建设及成果运用，推进共建共享。
同一义务下的连续要求记录
-/
def check_2f393b72f51d_17 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立红色资源数据库", "加强数字化建设及成果运用", "推进共建共享"]⟩
theorem rule_2f393b72f51d_17 (e : Evidence) :
    complete check_2f393b72f51d_17 e = true ↔ e.sameCase = true ∧ e.context check_2f393b72f51d_17.subject = .yes ∧
      (∃ a ∈ check_2f393b72f51d_17.actions, documented check_2f393b72f51d_17 e a = true) ∧
      ∀ a ∈ check_2f393b72f51d_17.actions, e.applicable a = .no ∨ documented check_2f393b72f51d_17 e a = true :=
  complete_iff check_2f393b72f51d_17 e
set_option maxRecDepth 4096 in
example : tests check_2f393b72f51d_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十二条（节选）　自治州各级人民政府应当将红色文化纳入公共文化服务体系，依托当地红色资源优势常态化开展传承弘扬工作，发挥红色资源铸魂育人的社会功能。
同一义务下的连续要求记录
-/
def check_2f393b72f51d_32 : Rule :=
  ⟨"自治州各级人民政府", ["将红色文化纳入公共文化服务体系", "依托当地红色资源优势常态化开展传承弘扬工作", "发挥红色资源铸魂育人的社会功能"]⟩
theorem rule_2f393b72f51d_32 (e : Evidence) :
    complete check_2f393b72f51d_32 e = true ↔ e.sameCase = true ∧ e.context check_2f393b72f51d_32.subject = .yes ∧
      (∃ a ∈ check_2f393b72f51d_32.actions, documented check_2f393b72f51d_32 e a = true) ∧
      ∀ a ∈ check_2f393b72f51d_32.actions, e.applicable a = .no ∨ documented check_2f393b72f51d_32 e a = true :=
  complete_iff check_2f393b72f51d_32 e
set_option maxRecDepth 4096 in
example : tests check_2f393b72f51d_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十五条（节选）　自治州、县（市）各级各类干部培训机构应当将红色文化纳入教育内容，依托红色资源开发培训课程，组织开展主题教育。
同一义务下的连续要求记录
-/
def check_2f393b72f51d_35 : Rule :=
  ⟨"自治州、县（市）各级各类干部培训机构", ["将红色文化纳入教育内容", "依托红色资源开发培训课程", "组织开展主题教育"]⟩
theorem rule_2f393b72f51d_35 (e : Evidence) :
    complete check_2f393b72f51d_35 e = true ↔ e.sameCase = true ∧ e.context check_2f393b72f51d_35.subject = .yes ∧
      (∃ a ∈ check_2f393b72f51d_35.actions, documented check_2f393b72f51d_35 e a = true) ∧
      ∀ a ∈ check_2f393b72f51d_35.actions, e.applicable a = .no ∨ documented check_2f393b72f51d_35 e a = true :=
  complete_iff check_2f393b72f51d_35 e
set_option maxRecDepth 4096 in
example : tests check_2f393b72f51d_35 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十六条（节选）　自治州、县（市）人民政府教育部门应当指导各级各类学校将红色文化纳入教育内容，通过课堂教学、现场教学、体验教学、实践教学等方式，开展革命传统教育、爱国主义教育、中华民族共同体意识教育。
同一义务下的连续要求记录
-/
def check_2f393b72f51d_36 : Rule :=
  ⟨"自治州、县（市）人民政府教育部门", ["指导各级各类学校将红色文化纳入教育内容", "通过课堂教学、现场教学、体验教学、实践教学等方式", "开展革命传统教育、爱国主义教育、中华民族共同体意识教育"]⟩
theorem rule_2f393b72f51d_36 (e : Evidence) :
    complete check_2f393b72f51d_36 e = true ↔ e.sameCase = true ∧ e.context check_2f393b72f51d_36.subject = .yes ∧
      (∃ a ∈ check_2f393b72f51d_36.actions, documented check_2f393b72f51d_36 e a = true) ∧
      ∀ a ∈ check_2f393b72f51d_36.actions, e.applicable a = .no ∨ documented check_2f393b72f51d_36 e a = true :=
  complete_iff check_2f393b72f51d_36 e
set_option maxRecDepth 4096 in
example : tests check_2f393b72f51d_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十八条（节选）　各级综合性博物馆应当结合实际，开展红色资源文化主题展览和流动展览。
同一义务下的连续要求记录
-/
def check_2f393b72f51d_38 : Rule :=
  ⟨"各级综合性博物馆", ["结合实际", "开展红色资源文化主题展览和流动展览"]⟩
theorem rule_2f393b72f51d_38 (e : Evidence) :
    complete check_2f393b72f51d_38 e = true ↔ e.sameCase = true ∧ e.context check_2f393b72f51d_38.subject = .yes ∧
      (∃ a ∈ check_2f393b72f51d_38.actions, documented check_2f393b72f51d_38 e a = true) ∧
      ∀ a ∈ check_2f393b72f51d_38.actions, e.applicable a = .no ∨ documented check_2f393b72f51d_38 e a = true :=
  complete_iff check_2f393b72f51d_38 e
set_option maxRecDepth 4096 in
example : tests check_2f393b72f51d_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
