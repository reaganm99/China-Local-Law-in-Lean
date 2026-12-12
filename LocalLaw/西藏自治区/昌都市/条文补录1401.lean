import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第二十六条（节选）　夜景照明建设方案，应当符合夜景照明规划要求、有关技术规范和标准。
标准规范核对
-/
def check_aca150766727_26 : Rule := ⟨.technical, "夜景照明建设方案，", "符合", "夜景照明规划要求、有关技术规范和标准", []⟩
theorem rule_aca150766727_26 (e : Evidence) :
    review check_aca150766727_26 e = .unmet ↔ gap check_aca150766727_26 e :=
  gap_iff check_aca150766727_26 e
example : tests check_aca150766727_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四十七条（节选）　建设生活垃圾等废弃物处理设施，应当符合环境保护的要求和技术标准。
标准规范核对
-/
def check_aca150766727_47 : Rule := ⟨.technical, "建设生活垃圾等废弃物处理设施，", "符合", "环境保护的要求和技术标准", []⟩
theorem rule_aca150766727_47 (e : Evidence) :
    review check_aca150766727_47 e = .unmet ↔ gap check_aca150766727_47 e :=
  gap_iff check_aca150766727_47 e
example : tests check_aca150766727_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第六条（节选）　河道采砂规划应当符合国土空间总体规划，
规划方案核对
-/
def check_0bb8b763f17f_6 : Rule := ⟨.planning, "河道采砂规划", "符合", "国土空间总体规划", []⟩
theorem rule_0bb8b763f17f_6 (e : Evidence) :
    review check_0bb8b763f17f_6 e = .unmet ↔ gap check_0bb8b763f17f_6 e :=
  gap_iff check_0bb8b763f17f_6 e
example : tests check_0bb8b763f17f_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第三条（节选）　芒康盐井古盐田保护工作应当遵循保护优先、科学规划、活态传承、合理利用、分级管理的原则。
并列原则核对
-/
def check_32a775fc5d39_3 : Rule := ⟨.principles, "芒康盐井古盐田保护工作", "遵循", "保护优先", ["科学规划", "活态传承", "合理利用", "分级管理"]⟩
theorem rule_32a775fc5d39_3 (e : Evidence) :
    review check_32a775fc5d39_3 e = .unmet ↔ gap check_32a775fc5d39_3 e :=
  gap_iff check_32a775fc5d39_3 e
example : tests check_32a775fc5d39_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第十条（节选）　在芒康盐井古盐田建设控制地带内建设工程项目，应当符合芒康盐井古盐田保护规划，
规划方案核对
-/
def check_32a775fc5d39_10 : Rule := ⟨.planning, "在芒康盐井古盐田建设控制地带内建设工程项目，", "符合", "芒康盐井古盐田保护规划", []⟩
theorem rule_32a775fc5d39_10 (e : Evidence) :
    review check_32a775fc5d39_10 e = .unmet ↔ gap check_32a775fc5d39_10 e :=
  gap_iff check_32a775fc5d39_10 e
example : tests check_32a775fc5d39_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第十八条（节选）　参观人员应当遵守景区管理规定，
规定要求核对
-/
def check_32a775fc5d39_18 : Rule := ⟨.provisions, "参观人员", "遵守", "景区管理规定", []⟩
theorem rule_32a775fc5d39_18 (e : Evidence) :
    review check_32a775fc5d39_18 e = .unmet ↔ gap check_32a775fc5d39_18 e :=
  gap_iff check_32a775fc5d39_18 e
example : tests check_32a775fc5d39_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
