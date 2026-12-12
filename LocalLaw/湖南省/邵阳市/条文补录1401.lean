import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第六条（节选）　重建、改建房屋，外装修、外装饰和修缮建筑物、构筑物、设置标识等，应当符合传统村落保护发展规划的要求，
规划方案核对
-/
def check_01c33a4a831a_6 : Rule := ⟨.planning, "重建、改建房屋，外装修、外装饰和修缮建筑物、构筑物、设置标识等，", "符合", "传统村落保护发展规划的要求", []⟩
theorem rule_01c33a4a831a_6 (e : Evidence) :
    review check_01c33a4a831a_6 e = .unmet ↔ gap check_01c33a4a831a_6 e :=
  gap_iff check_01c33a4a831a_6 e
example : tests check_01c33a4a831a_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第三条（节选）　村庄规划和村民建房应当遵循规划先行、先批后建、一户一宅、因地制宜、生态环保、集约节约的原则，
并列原则核对
-/
def check_d61771679628_3 : Rule := ⟨.principles, "村庄规划和村民建房", "遵循", "规划先行", ["先批后建", "一户一宅", "因地制宜", "生态环保", "集约节约"]⟩
theorem rule_d61771679628_3 (e : Evidence) :
    review check_d61771679628_3 e = .unmet ↔ gap check_d61771679628_3 e :=
  gap_iff check_d61771679628_3 e
example : tests check_d61771679628_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第九条（节选）　编制村庄规划，应当符合国家、省和市村庄规划编制规范要求，
规定要求核对
-/
def check_d61771679628_9 : Rule := ⟨.provisions, "编制村庄规划，", "符合", "国家、省和市村庄规划编制规范要求", []⟩
theorem rule_d61771679628_9 (e : Evidence) :
    review check_d61771679628_9 e = .unmet ↔ gap check_d61771679628_9 e :=
  gap_iff check_d61771679628_9 e
example : tests check_d61771679628_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
