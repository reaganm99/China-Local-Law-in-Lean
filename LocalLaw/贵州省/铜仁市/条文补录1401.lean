import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第十三条（节选）　传统村落保护发展规划应当符合国土空间总体规划，
规划方案核对
-/
def check_04718a3f0212_13 : Rule := ⟨.planning, "传统村落保护发展规划", "符合", "国土空间总体规划", []⟩
theorem rule_04718a3f0212_13 (e : Evidence) :
    review check_04718a3f0212_13 e = .unmet ↔ gap check_04718a3f0212_13 e :=
  gap_iff check_04718a3f0212_13 e
example : tests check_04718a3f0212_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第三条（节选）　农村饮用水管理应当遵循政府主导、村民自治、规范管理、保障安全的原则。
并列原则核对
-/
def check_d65ba0f938fb_3 : Rule := ⟨.principles, "农村饮用水管理", "遵循", "政府主导", ["村民自治", "规范管理", "保障安全"]⟩
theorem rule_d65ba0f938fb_3 (e : Evidence) :
    review check_d65ba0f938fb_3 e = .unmet ↔ gap check_d65ba0f938fb_3 e :=
  gap_iff check_d65ba0f938fb_3 e
example : tests check_d65ba0f938fb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第十三条（节选）　三级保护区内，各类建设项目应当符合梵净山保护规划，
规划方案核对
-/
def check_8ecb6571db9f_13 : Rule := ⟨.planning, "三级保护区内，各类建设项目", "符合", "梵净山保护规划", []⟩
theorem rule_8ecb6571db9f_13 (e : Evidence) :
    review check_8ecb6571db9f_13 e = .unmet ↔ gap check_8ecb6571db9f_13 e :=
  gap_iff check_8ecb6571db9f_13 e
example : tests check_8ecb6571db9f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第三条（节选）　电动摩托车管理工作应当坚持分类管理、消化存量、调控增量、规范通行、方便群众、保障安全的原则。
并列原则核对
-/
def check_a1ac5bac45f4_3 : Rule := ⟨.principles, "电动摩托车管理工作", "坚持", "分类管理", ["消化存量", "调控增量", "规范通行", "方便群众", "保障安全"]⟩
theorem rule_a1ac5bac45f4_3 (e : Evidence) :
    review check_a1ac5bac45f4_3 e = .unmet ↔ gap check_a1ac5bac45f4_3 e :=
  gap_iff check_a1ac5bac45f4_3 e
example : tests check_a1ac5bac45f4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第十八条（节选）　不可移动红色遗址遗迹的修缮应当遵循不改变原状、最小干预的原则，
并列原则核对
-/
def check_810167d00c5b_18 : Rule := ⟨.principles, "不可移动红色遗址遗迹的修缮", "遵循", "不改变原状", ["最小干预"]⟩
theorem rule_810167d00c5b_18 (e : Evidence) :
    review check_810167d00c5b_18 e = .unmet ↔ gap check_810167d00c5b_18 e :=
  gap_iff check_810167d00c5b_18 e
example : tests check_810167d00c5b_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第三条（节选）　大江沿岸建设管理应当坚持保护优先、规划引领、合理利用、严格监管的原则。
并列原则核对
-/
def check_fb2863c7aff1_3 : Rule := ⟨.principles, "大江沿岸建设管理", "坚持", "保护优先", ["规划引领", "合理利用", "严格监管"]⟩
theorem rule_fb2863c7aff1_3 (e : Evidence) :
    review check_fb2863c7aff1_3 e = .unmet ↔ gap check_fb2863c7aff1_3 e :=
  gap_iff check_fb2863c7aff1_3 e
example : tests check_fb2863c7aff1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第八条（节选）　大江沿岸建设项目应当符合大江沿岸建设规划，
规划方案核对
-/
def check_fb2863c7aff1_8 : Rule := ⟨.planning, "大江沿岸建设项目", "符合", "大江沿岸建设规划", []⟩
theorem rule_fb2863c7aff1_8 (e : Evidence) :
    review check_fb2863c7aff1_8 e = .unmet ↔ gap check_fb2863c7aff1_8 e :=
  gap_iff check_fb2863c7aff1_8 e
example : tests check_fb2863c7aff1_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第十一条（节选）　大江沿岸农村村民新建住宅应当符合一户一宅规定和用地限额标准，
标准规范核对
-/
def check_fb2863c7aff1_11 : Rule := ⟨.technical, "大江沿岸农村村民新建住宅", "符合", "一户一宅规定和用地限额标准", []⟩
theorem rule_fb2863c7aff1_11 (e : Evidence) :
    review check_fb2863c7aff1_11 e = .unmet ↔ gap check_fb2863c7aff1_11 e :=
  gap_iff check_fb2863c7aff1_11 e
example : tests check_fb2863c7aff1_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
