import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第三十八条（节选）　建设单位、物业服务企业应当妥善保存业主信息资料，
办理程度核对
-/
def check_9df7081475d8_38 : Rule := ⟨"建设单位、物业服务企业", .quality, "妥善", "保存业主信息资料"⟩
theorem rule_9df7081475d8_38 (e : Evidence) :
    review check_9df7081475d8_38 e = .met ↔ fulfilled check_9df7081475d8_38 e :=
  met_iff check_9df7081475d8_38 e
example : tests check_9df7081475d8_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第十三条（节选）　制定立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_293e5007a7be_13 : Rule := ⟨"制定立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_293e5007a7be_13 (e : Evidence) :
    review check_293e5007a7be_13 e = .met ↔ fulfilled check_293e5007a7be_13 e :=
  met_iff check_293e5007a7be_13 e
example : tests check_293e5007a7be_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第十八条（节选）　有关专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规起草工作，
行动时效性核对
-/
def check_293e5007a7be_18 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规起草工作"⟩
theorem rule_293e5007a7be_18 (e : Evidence) :
    review check_293e5007a7be_18 e = .met ↔ fulfilled check_293e5007a7be_18 e :=
  met_iff check_293e5007a7be_18 e
example : tests check_293e5007a7be_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第二十六条（节选）　代表应当认真研究法规草案，
办理程度核对
-/
def check_293e5007a7be_26 : Rule := ⟨"代表", .quality, "认真", "研究法规草案"⟩
theorem rule_293e5007a7be_26 (e : Evidence) :
    review check_293e5007a7be_26 e = .met ↔ fulfilled check_293e5007a7be_26 e :=
  met_iff check_293e5007a7be_26 e
example : tests check_293e5007a7be_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第三十八条（节选）　建设工程项目应当优先保护、合理避让古树名木。
行动优先性核对
-/
def check_bd5ad874cf01_38 : Rule := ⟨"建设工程项目", .priority, "优先", "保护、合理避让古树名木"⟩
theorem rule_bd5ad874cf01_38 (e : Evidence) :
    review check_bd5ad874cf01_38 e = .met ↔ fulfilled check_bd5ad874cf01_38 e :=
  met_iff check_bd5ad874cf01_38 e
example : tests check_bd5ad874cf01_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第八条（节选）　生产经营单位的工会应当依法组织职工参与本单位安全生产工作的民主管理和民主监督，
行动合法性核对
-/
def check_e7605cb52c4c_8 : Rule := ⟨"生产经营单位的工会", .lawful, "依法", "组织职工参与本单位安全生产工作的民主管理和民主监督"⟩
theorem rule_e7605cb52c4c_8 (e : Evidence) :
    review check_e7605cb52c4c_8 e = .met ↔ fulfilled check_e7605cb52c4c_8 e :=
  met_iff check_e7605cb52c4c_8 e
example : tests check_e7605cb52c4c_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第十条（节选）　建设产生、贮存、利用、处置工业固体废物的项目，应当依法进行生态环境影响评价。
行动合法性核对
-/
def check_ba91a7143633_10 : Rule := ⟨"建设产生、贮存、利用、处置工业固体废物的项目，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_ba91a7143633_10 (e : Evidence) :
    review check_ba91a7143633_10 e = .met ↔ fulfilled check_ba91a7143633_10 e :=
  met_iff check_ba91a7143633_10 e
example : tests check_ba91a7143633_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第二十五条（节选）　报刊、广播、电视、网络等媒体，应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_8c9cd573149f_25 : Rule := ⟨"报刊、广播、电视、网络等媒体，", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_8c9cd573149f_25 (e : Evidence) :
    review check_8c9cd573149f_25 e = .met ↔ fulfilled check_8c9cd573149f_25 e :=
  met_iff check_8c9cd573149f_25 e
example : tests check_8c9cd573149f_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第十三条（节选）　编制土地利用总体规划、城乡规划、交通规划等，应当充分考虑旅游发展需要，
办理程度核对
-/
def check_7bd1d74e24e6_13 : Rule := ⟨"编制土地利用总体规划、城乡规划、交通规划等，", .quality, "充分", "考虑旅游发展需要"⟩
theorem rule_7bd1d74e24e6_13 (e : Evidence) :
    review check_7bd1d74e24e6_13 e = .met ↔ fulfilled check_7bd1d74e24e6_13 e :=
  met_iff check_7bd1d74e24e6_13 e
example : tests check_7bd1d74e24e6_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第三条（节选）　本市各级人民政府及其有关部门应当依法保护电子商务经营者公平参与市场竞争的权利，
行动合法性核对
-/
def check_6b46de890ed9_3 : Rule := ⟨"本市各级人民政府及其有关部门", .lawful, "依法", "保护电子商务经营者公平参与市场竞争的权利"⟩
theorem rule_6b46de890ed9_3 (e : Evidence) :
    review check_6b46de890ed9_3 e = .met ↔ fulfilled check_6b46de890ed9_3 e :=
  met_iff check_6b46de890ed9_3 e
example : tests check_6b46de890ed9_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
