import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第十一条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_9b09218cc756_11 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_9b09218cc756_11 (e : Evidence) :
    review check_9b09218cc756_11 e = .met ↔ fulfilled check_9b09218cc756_11 e :=
  met_iff check_9b09218cc756_11 e
example : tests check_9b09218cc756_11 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第五条（节选）　市、县（市、区）人民政府应当依法建立健全市容和环境卫生工作责任区制度。
行动合法性核对
-/
def check_51bfe6fd98bd_5 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "建立健全市容和环境卫生工作责任区制度"⟩
theorem rule_51bfe6fd98bd_5 (e : Evidence) :
    review check_51bfe6fd98bd_5 e = .met ↔ fulfilled check_51bfe6fd98bd_5 e :=
  met_iff check_51bfe6fd98bd_5 e
example : tests check_51bfe6fd98bd_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第五条（节选）　市、县（市）人民政府编制国土空间总体规划时，应当充分考虑本行政区域内自然地貌形态、气象条件，
办理程度核对
-/
def check_ff0cf2901f4f_5 : Rule := ⟨"市、县（市）人民政府编制国土空间总体规划时，", .quality, "充分", "考虑本行政区域内自然地貌形态、气象条件"⟩
theorem rule_ff0cf2901f4f_5 (e : Evidence) :
    review check_ff0cf2901f4f_5 e = .met ↔ fulfilled check_ff0cf2901f4f_5 e :=
  met_iff check_ff0cf2901f4f_5 e
example : tests check_ff0cf2901f4f_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第七条（节选）　企业事业单位、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_801df106f9dd_7 : Rule := ⟨"企业事业单位、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_801df106f9dd_7 (e : Evidence) :
    review check_801df106f9dd_7 e = .met ↔ fulfilled check_801df106f9dd_7 e :=
  met_iff check_801df106f9dd_7 e
example : tests check_801df106f9dd_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十九条（节选）　报刊、广播、电视、网络等公共媒体应当积极宣传文明行为规范，
办理程度核对
-/
def check_801df106f9dd_29 : Rule := ⟨"报刊、广播、电视、网络等公共媒体", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_801df106f9dd_29 (e : Evidence) :
    review check_801df106f9dd_29 e = .met ↔ fulfilled check_801df106f9dd_29 e :=
  met_iff check_801df106f9dd_29 e
example : tests check_801df106f9dd_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金华市租赁厂房消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
原文节选
第七条（节选）　同一建筑由两个以上单位使用的，一方临时进行电焊、气焊等具有火灾危险作业的，应当按照规定办理单位内部动火审签手续，
行动与明示依据核对
-/
def check_742a06ddc224_7 : Rule := ⟨"同一建筑由两个以上单位使用的，一方临时进行电焊、气焊等具有火灾危险作业的，", .reference, "按照规定", "办理单位内部动火审签手续"⟩
theorem rule_742a06ddc224_7 (e : Evidence) :
    review check_742a06ddc224_7 e = .met ↔ fulfilled check_742a06ddc224_7 e :=
  met_iff check_742a06ddc224_7 e
example : tests check_742a06ddc224_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
