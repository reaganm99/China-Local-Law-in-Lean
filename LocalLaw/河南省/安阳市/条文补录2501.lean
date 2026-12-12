import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第十三条（节选）　城市新区开发、旧城区改造应当优先保障中小学校、幼儿园新建、改建、扩建用地。
行动优先性核对
-/
def check_1854fdbb75aa_13 : Rule := ⟨"城市新区开发、旧城区改造", .priority, "优先", "保障中小学校、幼儿园新建、改建、扩建用地"⟩
theorem rule_1854fdbb75aa_13 (e : Evidence) :
    review check_1854fdbb75aa_13 e = .met ↔ fulfilled check_1854fdbb75aa_13 e :=
  met_iff check_1854fdbb75aa_13 e
example : tests check_1854fdbb75aa_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第二十四条（节选）　市、县（市、区）人民政府进行城市新区开发、旧城区改造以及其他居住区项目建设，应当按照中小学校、幼儿园布局专项规划要求统筹配套建设中小学校、幼儿园。
行动与明示依据核对
-/
def check_1854fdbb75aa_24 : Rule := ⟨"市、县（市、区）人民政府进行城市新区开发、旧城区改造以及其他居住区项目建设，", .reference, "按照中小学校、幼儿园布局专项规划要求", "统筹配套建设中小学校、幼儿园"⟩
theorem rule_1854fdbb75aa_24 (e : Evidence) :
    review check_1854fdbb75aa_24 e = .met ↔ fulfilled check_1854fdbb75aa_24 e :=
  met_iff check_1854fdbb75aa_24 e
example : tests check_1854fdbb75aa_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二十九条（节选）　新建、改建、扩建向卫河水体排放污染物的建设项目和其他水上设施，应当依法进行生态环境影响评价，
行动合法性核对
-/
def check_47cf90c40795_29 : Rule := ⟨"新建、改建、扩建向卫河水体排放污染物的建设项目和其他水上设施，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_47cf90c40795_29 (e : Evidence) :
    review check_47cf90c40795_29 e = .met ↔ fulfilled check_47cf90c40795_29 e :=
  met_iff check_47cf90c40795_29 e
example : tests check_47cf90c40795_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第十五条（节选）　城市更新实施主体应当依据国土空间详细规划、城市更新片区策划方案编制城市更新项目实施方案，
行动与明示依据核对
-/
def check_5c2b80da91fe_15 : Rule := ⟨"城市更新实施主体", .reference, "依据国土空间详细规划、城市更新片区策划方案", "编制城市更新项目实施方案"⟩
theorem rule_5c2b80da91fe_15 (e : Evidence) :
    review check_5c2b80da91fe_15 e = .met ↔ fulfilled check_5c2b80da91fe_15 e :=
  met_iff check_5c2b80da91fe_15 e
example : tests check_5c2b80da91fe_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第二十条（节选）　城市规划和建设应当合理安排塔杆、管线等设施。
办理程度核对
-/
def check_8fc54c951ed8_20 : Rule := ⟨"城市规划和建设", .quality, "合理", "安排塔杆、管线等设施"⟩
theorem rule_8fc54c951ed8_20 (e : Evidence) :
    review check_8fc54c951ed8_20 e = .met ↔ fulfilled check_8fc54c951ed8_20 e :=
  met_iff check_8fc54c951ed8_20 e
example : tests check_8fc54c951ed8_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十条（节选）　居家社区养老服务设施应当优先设置于建筑物低层，
行动优先性核对
-/
def check_0f3e22b9d0dd_10 : Rule := ⟨"居家社区养老服务设施", .priority, "优先", "设置于建筑物低层"⟩
theorem rule_0f3e22b9d0dd_10 (e : Evidence) :
    review check_0f3e22b9d0dd_10 e = .met ↔ fulfilled check_0f3e22b9d0dd_10 e :=
  met_iff check_0f3e22b9d0dd_10 e
example : tests check_0f3e22b9d0dd_10 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第八条（节选）　国家机关、企业事业单位、人民团体、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_72fe52c6eb0c_8 : Rule := ⟨"国家机关、企业事业单位、人民团体、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_72fe52c6eb0c_8 (e : Evidence) :
    review check_72fe52c6eb0c_8 e = .met ↔ fulfilled check_72fe52c6eb0c_8 e :=
  met_iff check_72fe52c6eb0c_8 e
example : tests check_72fe52c6eb0c_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第九条（节选）　公共安全视频监控联网和应用应当严格设置使用权限，
办理程度核对
-/
def check_04113739a785_9 : Rule := ⟨"公共安全视频监控联网和应用", .quality, "严格", "设置使用权限"⟩
theorem rule_04113739a785_9 (e : Evidence) :
    review check_04113739a785_9 e = .met ↔ fulfilled check_04113739a785_9 e :=
  met_iff check_04113739a785_9 e
example : tests check_04113739a785_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
