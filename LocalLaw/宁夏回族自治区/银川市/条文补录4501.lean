import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第九条（节选）　市自然资源主管部门应当会同市文物、住房和城乡建设、园林、水务、民政等有关部门，根据本条例第八条规定的内容，提出制定历史文化名城保护对象名录的建议，征求县（市）区人民政府、利害关系人、专家以及社会公众意见，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_c0619fd4103b_9 : Rule := ⟨"市自然资源主管部门应当会同市文物、住房和城乡建设、园林、水务、民政等有关部门，根据本条例第八条规定的内容，提出制定历史文化名城保护对象名录的建议，征求县（市）区人民政府、利害关系人、专家以及社会公众意见，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_c0619fd4103b_9 (e : Evidence) : review check_c0619fd4103b_9 e = .met ↔ inOrder check_c0619fd4103b_9 e :=
  ordered_iff check_c0619fd4103b_9 e
example : tests check_c0619fd4103b_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第九条（节选）　市、县（市）城市供水节水主管部门应当按照国土空间总体规划，会同同级自然资源主管部门编制供水工程专项规划，报本级人民政府审批后实施。
报批后单项程序核对
-/
def check_148f56f02fb0_9 : Rule := ⟨"市、县（市）城市供水节水主管部门应当按照国土空间总体规划，会同同级自然资源主管部门编制供水工程专项规划，", "报", "本级人民政府", .examination, .implement, none⟩
theorem rule_148f56f02fb0_9 (e : Evidence) : review check_148f56f02fb0_9 e = .met ↔ inOrder check_148f56f02fb0_9 e :=
  ordered_iff check_148f56f02fb0_9 e
example : tests check_148f56f02fb0_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十四条（节选）　市住房保障主管部门、县（市）负责住房保障的部门应当对本辖区内既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等组织调查统计和分析，制定既有建筑节能改造计划，明确节能改造的目标、范围和要求，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_7a9044e63150_24 : Rule := ⟨"市住房保障主管部门、县（市）负责住房保障的部门应当对本辖区内既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等组织调查统计和分析，制定既有建筑节能改造计划，明确节能改造的目标、范围和要求，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_7a9044e63150_24 (e : Evidence) : review check_7a9044e63150_24 e = .met ↔ inOrder check_7a9044e63150_24 e :=
  ordered_iff check_7a9044e63150_24 e
example : tests check_7a9044e63150_24 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十条（节选）　智慧城市发展总体规划由市智慧城市大数据主管部门会同有关部门根据国家、自治区信息化和信息产业发展的相关要求组织编制，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_92b08fe211a7_10 : Rule := ⟨"智慧城市发展总体规划由市智慧城市大数据主管部门会同有关部门根据国家、自治区信息化和信息产业发展的相关要求组织编制，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_92b08fe211a7_10 (e : Evidence) : review check_92b08fe211a7_10 e = .met ↔ inOrder check_92b08fe211a7_10 e :=
  ordered_iff check_92b08fe211a7_10 e
example : tests check_92b08fe211a7_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
