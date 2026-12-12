import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ce7feb9a3e25_19 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ce7feb9a3e25_19 (e : Evidence) :
    review check_ce7feb9a3e25_19 e = .met ↔ fulfilled check_ce7feb9a3e25_19 e :=
  met_iff check_ce7feb9a3e25_19 e
example : tests check_ce7feb9a3e25_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第二十条（节选）　代表应当听取人民群众的意见和建议，
听取职责核对
-/
def check_ce7feb9a3e25_20 : Rule := ⟨"代表", .procedure, "听取", "人民群众的意见和建议"⟩
theorem rule_ce7feb9a3e25_20 (e : Evidence) :
    review check_ce7feb9a3e25_20 e = .met ↔ fulfilled check_ce7feb9a3e25_20 e :=
  met_iff check_ce7feb9a3e25_20 e
example : tests check_ce7feb9a3e25_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第三十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ce7feb9a3e25_38 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ce7feb9a3e25_38 (e : Evidence) :
    review check_ce7feb9a3e25_38 e = .met ↔ fulfilled check_ce7feb9a3e25_38 e :=
  met_iff check_ce7feb9a3e25_38 e
example : tests check_ce7feb9a3e25_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第十条（节选）　自然资源和规划部门组织编制国土空间规划，应当统筹考虑城市生活垃圾分类处置设施的用地需要。
统筹职责核对
-/
def check_8aaffd0a314c_10 : Rule := ⟨"自然资源和规划部门组织编制国土空间规划，", .coordination, "统筹", "考虑城市生活垃圾分类处置设施的用地需要"⟩
theorem rule_8aaffd0a314c_10 (e : Evidence) :
    review check_8aaffd0a314c_10 e = .met ↔ fulfilled check_8aaffd0a314c_10 e :=
  met_iff check_8aaffd0a314c_10 e
example : tests check_8aaffd0a314c_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十一条（节选）　设施经营管理单位应当加强日常管理维护，
加强工作力度核对
-/
def check_7e89b130f6b0_21 : Rule := ⟨"设施经营管理单位", .strengthen, "加强", "日常管理维护"⟩
theorem rule_7e89b130f6b0_21 (e : Evidence) :
    review check_7e89b130f6b0_21 e = .met ↔ fulfilled check_7e89b130f6b0_21 e :=
  met_iff check_7e89b130f6b0_21 e
example : tests check_7e89b130f6b0_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十四条（节选）　市、县（区）精神文明建设指导委员会，市、县（区）人民政府及其有关部门应当组织指导制定市民公约，
组织职责核对
-/
def check_7e89b130f6b0_24 : Rule := ⟨"市、县（区）精神文明建设指导委员会，市、县（区）人民政府及其有关部门", .coordination, "组织", "指导制定市民公约"⟩
theorem rule_7e89b130f6b0_24 (e : Evidence) :
    review check_7e89b130f6b0_24 e = .met ↔ fulfilled check_7e89b130f6b0_24 e :=
  met_iff check_7e89b130f6b0_24 e
example : tests check_7e89b130f6b0_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第八条（节选）　市、县（区）人民政府编制国土空间规划、详细规划和相关专项规划，应当统筹兼顾相关旅游项目、基础设施的空间布局和建设用地需求。
统筹职责核对
-/
def check_d62a4ddcdbe3_8 : Rule := ⟨"市、县（区）人民政府编制国土空间规划、详细规划和相关专项规划，", .coordination, "统筹", "兼顾相关旅游项目、基础设施的空间布局和建设用地需求"⟩
theorem rule_d62a4ddcdbe3_8 (e : Evidence) :
    review check_d62a4ddcdbe3_8 e = .met ↔ fulfilled check_d62a4ddcdbe3_8 e :=
  met_iff check_d62a4ddcdbe3_8 e
example : tests check_d62a4ddcdbe3_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第九条（节选）　集中式饮用水水源地的确定应当统筹地表水和地下水资源，
统筹职责核对
-/
def check_c3ea6ddcb00c_9 : Rule := ⟨"集中式饮用水水源地的确定", .coordination, "统筹", "地表水和地下水资源"⟩
theorem rule_c3ea6ddcb00c_9 (e : Evidence) :
    review check_c3ea6ddcb00c_9 e = .met ↔ fulfilled check_c3ea6ddcb00c_9 e :=
  met_iff check_c3ea6ddcb00c_9 e
example : tests check_c3ea6ddcb00c_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十五条（节选）　市、县（区）人民政府应当组织有关部门定期对饮用水水源水质进行监测和评估，
组织职责核对
-/
def check_c3ea6ddcb00c_15 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "有关部门定期对饮用水水源水质进行监测和评估"⟩
theorem rule_c3ea6ddcb00c_15 (e : Evidence) :
    review check_c3ea6ddcb00c_15 e = .met ↔ fulfilled check_c3ea6ddcb00c_15 e :=
  met_iff check_c3ea6ddcb00c_15 e
example : tests check_c3ea6ddcb00c_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第二十四条（节选）　市、县（区）人民政府应当统筹兼顾饮用水水源保护、使用等各方利益，
统筹职责核对
-/
def check_c3ea6ddcb00c_24 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "兼顾饮用水水源保护、使用等各方利益"⟩
theorem rule_c3ea6ddcb00c_24 (e : Evidence) :
    review check_c3ea6ddcb00c_24 e = .met ↔ fulfilled check_c3ea6ddcb00c_24 e :=
  met_iff check_c3ea6ddcb00c_24 e
example : tests check_c3ea6ddcb00c_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
