import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十七条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5618bb46c001_17 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5618bb46c001_17 (e : Evidence) :
    review check_5618bb46c001_17 e = .met ↔ fulfilled check_5618bb46c001_17 e :=
  met_iff check_5618bb46c001_17 e
example : tests check_5618bb46c001_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三十五条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5618bb46c001_35 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5618bb46c001_35 (e : Evidence) :
    review check_5618bb46c001_35 e = .met ↔ fulfilled check_5618bb46c001_35 e :=
  met_iff check_5618bb46c001_35 e
example : tests check_5618bb46c001_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十二条（节选）　自治州人民政府有关部门提出的立法建议项目，应当听取有关单位、社会组织、管理相对人和利益相关群体代表等方面的意见建议，
听取职责核对
-/
def check_5618bb46c001_52 : Rule := ⟨"自治州人民政府有关部门提出的立法建议项目，", .procedure, "听取", "有关单位、社会组织、管理相对人和利益相关群体代表等方面的意见建议"⟩
theorem rule_5618bb46c001_52 (e : Evidence) :
    review check_5618bb46c001_52 e = .met ↔ fulfilled check_5618bb46c001_52 e :=
  met_iff check_5618bb46c001_52 e
example : tests check_5618bb46c001_52 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第十一条（节选）　天池管委会应当加强统筹协调，
加强工作力度核对
-/
def check_0ca042374963_11 : Rule := ⟨"天池管委会", .strengthen, "加强", "统筹协调"⟩
theorem rule_0ca042374963_11 (e : Evidence) :
    review check_0ca042374963_11 e = .met ↔ fulfilled check_0ca042374963_11 e :=
  met_iff check_0ca042374963_11 e
example : tests check_0ca042374963_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二十三条（节选）　阜康市人民政府、天池管委会应当加强天山天池风景名胜区保护管理信息化、数字化、智能化建设，
加强工作力度核对
-/
def check_0ca042374963_23 : Rule := ⟨"阜康市人民政府、天池管委会", .strengthen, "加强", "天山天池风景名胜区保护管理信息化、数字化、智能化建设"⟩
theorem rule_0ca042374963_23 (e : Evidence) :
    review check_0ca042374963_23 e = .met ↔ fulfilled check_0ca042374963_23 e :=
  met_iff check_0ca042374963_23 e
example : tests check_0ca042374963_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
