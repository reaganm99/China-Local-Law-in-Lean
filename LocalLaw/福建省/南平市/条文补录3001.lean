import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第九条（节选）　保护名录应当明确廊桥名称、地理位置、保护级别、保护范围、建设控制地带、环境协调区、附属物、管理人等事项。
明确事项核对
-/
def check_9abaa1212eef_9 : Rule := ⟨"保护名录", .specify, none, "明确", "廊桥名称、地理位置、保护级别、保护范围、建设控制地带、环境协调区、附属物、管理人等事项", []⟩
theorem rule_9abaa1212eef_9 (e : Evidence) :
    review check_9abaa1212eef_9 e = .unmet ↔ deficient check_9abaa1212eef_9 e :=
  gap_iff check_9abaa1212eef_9 e
example : tests check_9abaa1212eef_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第十条（节选）　保护名录应当明确保护对象的名称、类型、地理位置、历史文化价值、保护级别、保护范围、责任单位等事项。
明确事项核对
-/
def check_9db674fea313_10 : Rule := ⟨"保护名录", .specify, none, "明确", "保护对象的名称、类型、地理位置、历史文化价值、保护级别、保护范围、责任单位等事项", []⟩
theorem rule_9db674fea313_10 (e : Evidence) :
    review check_9db674fea313_10 e = .unmet ↔ deficient check_9db674fea313_10 e :=
  gap_iff check_9db674fea313_10 e
example : tests check_9db674fea313_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第十三条（节选）　发展和改革、自然资源、住房和城乡建设等部门供应城市建设用地和项目立项时，应当明确海绵城市建设内容和指标要求，
明确事项核对
-/
def check_fe51e9f285c0_13 : Rule := ⟨"发展和改革、自然资源、住房和城乡建设等部门供应城市建设用地和项目立项时，", .specify, none, "明确", "海绵城市建设内容和指标要求", []⟩
theorem rule_fe51e9f285c0_13 (e : Evidence) :
    review check_fe51e9f285c0_13 e = .unmet ↔ deficient check_fe51e9f285c0_13 e :=
  gap_iff check_fe51e9f285c0_13 e
example : tests check_fe51e9f285c0_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第十三条（节选）　保护协议应当包括双方的权利和义务，
明确事项核对
-/
def check_d39b0398f916_13 : Rule := ⟨"保护协议", .specify, none, "包括", "双方的权利和义务", []⟩
theorem rule_d39b0398f916_13 (e : Evidence) :
    review check_d39b0398f916_13 e = .unmet ↔ deficient check_d39b0398f916_13 e :=
  gap_iff check_d39b0398f916_13 e
example : tests check_d39b0398f916_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
