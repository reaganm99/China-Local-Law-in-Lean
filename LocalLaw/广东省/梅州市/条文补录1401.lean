import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第十七条（节选）　负责农村生活垃圾清扫、收集、运输和处理等工作的专业企业应当执行环卫作业标准，
标准规范核对
-/
def check_cf4c0f4f1741_17 : Rule := ⟨.technical, "负责农村生活垃圾清扫、收集、运输和处理等工作的专业企业", "执行", "环卫作业标准", []⟩
theorem rule_cf4c0f4f1741_17 (e : Evidence) :
    review check_cf4c0f4f1741_17 e = .unmet ↔ gap check_cf4c0f4f1741_17 e :=
  gap_iff check_cf4c0f4f1741_17 e
example : tests check_cf4c0f4f1741_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第三十一条（节选）　环境卫生设施和质量，应当符合国家和省规定的城市环境卫生标准。
标准规范核对
-/
def check_e4f9fb83b21e_31 : Rule := ⟨.technical, "环境卫生设施和质量，", "符合", "国家和省规定的城市环境卫生标准", []⟩
theorem rule_e4f9fb83b21e_31 (e : Evidence) :
    review check_e4f9fb83b21e_31 e = .unmet ↔ gap check_e4f9fb83b21e_31 e :=
  gap_iff check_e4f9fb83b21e_31 e
example : tests check_e4f9fb83b21e_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第九条（节选）　海绵城市专项规划应当遵循国土空间总体规划，
规划方案核对
-/
def check_28e0f18d3994_9 : Rule := ⟨.planning, "海绵城市专项规划", "遵循", "国土空间总体规划", []⟩
theorem rule_28e0f18d3994_9 (e : Evidence) :
    review check_28e0f18d3994_9 e = .unmet ↔ gap check_28e0f18d3994_9 e :=
  gap_iff check_28e0f18d3994_9 e
example : tests check_28e0f18d3994_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
