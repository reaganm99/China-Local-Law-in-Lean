import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第三条（节选）　保护区实行科学规划、统一管理、保护优先、适度利用的原则，
多项原则分项复核
-/
def check_8ea69aa23dd1_3 : Rule :=
  ⟨"保护区", "实行", "科学规划", "统一管理", ["保护优先", "适度利用"]⟩
theorem rule_8ea69aa23dd1_3 (e : Evidence) :
    review check_8ea69aa23dd1_3 e = .met ↔ confirmed check_8ea69aa23dd1_3 e :=
  met_iff check_8ea69aa23dd1_3 e
example : tests check_8ea69aa23dd1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第三条（节选）　出租汽车管理遵循统筹规划、规范有序、安全便捷、节能低碳的原则。
多项原则分项复核
-/
def check_f6201bbfb285_3 : Rule :=
  ⟨"出租汽车管理", "遵循", "统筹规划", "规范有序", ["安全便捷", "节能低碳"]⟩
theorem rule_f6201bbfb285_3 (e : Evidence) :
    review check_f6201bbfb285_3 e = .met ↔ confirmed check_f6201bbfb285_3 e :=
  met_iff check_f6201bbfb285_3 e
example : tests check_f6201bbfb285_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、奖惩结合、政府主导、社会共治的原则，
多项原则分项复核
-/
def check_93f0a4f444e3_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "奖惩结合", ["政府主导", "社会共治"]⟩
theorem rule_93f0a4f444e3_3 (e : Evidence) :
    review check_93f0a4f444e3_3 e = .met ↔ confirmed check_93f0a4f444e3_3 e :=
  met_iff check_93f0a4f444e3_3 e
example : tests check_93f0a4f444e3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第三条（节选）　风景区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_c9b5e131215f_3 : Rule :=
  ⟨"风景区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_c9b5e131215f_3 (e : Evidence) :
    review check_c9b5e131215f_3 e = .met ↔ confirmed check_c9b5e131215f_3 e :=
  met_iff check_c9b5e131215f_3 e
example : tests check_c9b5e131215f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第四条（节选）　船舶污染物管理实行源头减量、达标排放、分类管理、科学利用、无害化处置的原则。
多项原则分项复核
-/
def check_490b523c692c_4 : Rule :=
  ⟨"船舶污染物管理", "实行", "源头减量", "达标排放", ["分类管理", "科学利用", "无害化处置"]⟩
theorem rule_490b523c692c_4 (e : Evidence) :
    review check_490b523c692c_4 e = .met ↔ confirmed check_490b523c692c_4 e :=
  met_iff check_490b523c692c_4 e
example : tests check_490b523c692c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第九条（节选）　物业管理区域的划分应当考虑物业的共用设施设备、建筑规模、社区建设等因素，并遵循相对集中、便于管理的原则，
并列原则分项复核
-/
def check_74c4a0b62f43_9 : Rule :=
  ⟨"物业管理区域的划分应当考虑物业的共用设施设备、建筑规模、社区建设等因素，并", "遵循", "相对集中", "便于管理", []⟩
theorem rule_74c4a0b62f43_9 (e : Evidence) :
    review check_74c4a0b62f43_9 e = .met ↔ confirmed check_74c4a0b62f43_9 e :=
  met_iff check_74c4a0b62f43_9 e
example : tests check_74c4a0b62f43_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
