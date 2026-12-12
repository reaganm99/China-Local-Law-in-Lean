import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三条（节选）　历史建筑和历史文化街区的保护和管理，应当遵循科学规划、有效保护、合理利用、规范管理的原则，
并列原则核对
-/
def check_082a4fa46c50_3 : Rule := ⟨.principles, "历史建筑和历史文化街区的保护和管理，", "遵循", "科学规划", ["有效保护", "合理利用", "规范管理"]⟩
theorem rule_082a4fa46c50_3 (e : Evidence) :
    review check_082a4fa46c50_3 e = .unmet ↔ gap check_082a4fa46c50_3 e :=
  gap_iff check_082a4fa46c50_3 e
example : tests check_082a4fa46c50_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第十九条（节选）　架空平台绿化的覆土层应当符合国家、省、市有关规定，
规定要求核对
-/
def check_5ac078019551_19 : Rule := ⟨.provisions, "架空平台绿化的覆土层", "符合", "国家、省、市有关规定", []⟩
theorem rule_5ac078019551_19 (e : Evidence) :
    review check_5ac078019551_19 e = .unmet ↔ gap check_5ac078019551_19 e :=
  gap_iff check_5ac078019551_19 e
example : tests check_5ac078019551_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第三条（节选）　村庄的规划建设管理工作应当坚持政府主导、规划先行、因地制宜、节约集约、村民自治、生态宜居的原则。
并列原则核对
-/
def check_ff5879871bbb_3 : Rule := ⟨.principles, "村庄的规划建设管理工作", "坚持", "政府主导", ["规划先行", "因地制宜", "节约集约", "村民自治", "生态宜居"]⟩
theorem rule_ff5879871bbb_3 (e : Evidence) :
    review check_ff5879871bbb_3 e = .unmet ↔ gap check_ff5879871bbb_3 e :=
  gap_iff check_ff5879871bbb_3 e
example : tests check_ff5879871bbb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第十五条（节选）　乡（镇）企业、村庄公共设施和公益事业建设以及村民住宅建设应当符合村庄规划。
规划方案核对
-/
def check_ff5879871bbb_15 : Rule := ⟨.planning, "乡（镇）企业、村庄公共设施和公益事业建设以及村民住宅建设", "符合", "村庄规划", []⟩
theorem rule_ff5879871bbb_15 (e : Evidence) :
    review check_ff5879871bbb_15 e = .unmet ↔ gap check_ff5879871bbb_15 e :=
  gap_iff check_ff5879871bbb_15 e
example : tests check_ff5879871bbb_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第二十五条（节选）　村民建设住宅，应当符合村庄规划，
规划方案核对
-/
def check_ff5879871bbb_25 : Rule := ⟨.planning, "村民建设住宅，", "符合", "村庄规划", []⟩
theorem rule_ff5879871bbb_25 (e : Evidence) :
    review check_ff5879871bbb_25 e = .unmet ↔ gap check_ff5879871bbb_25 e :=
  gap_iff check_ff5879871bbb_25 e
example : tests check_ff5879871bbb_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十三条（节选）　村（居）民户厕和农村中小学校、乡（镇）卫生院、农村集贸市场等公共场所公厕的建设，应当符合国家和本省关于农村户厕建设规范的要求。
规定要求核对
-/
def check_5665a8b31a23_23 : Rule := ⟨.provisions, "村（居）民户厕和农村中小学校、乡（镇）卫生院、农村集贸市场等公共场所公厕的建设，", "符合", "国家和本省关于农村户厕建设规范的要求", []⟩
theorem rule_5665a8b31a23_23 (e : Evidence) :
    review check_5665a8b31a23_23 e = .unmet ↔ gap check_5665a8b31a23_23 e :=
  gap_iff check_5665a8b31a23_23 e
example : tests check_5665a8b31a23_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
