import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十六条（节选）　新建的建筑物、构筑物应当符合固原北朝隋唐墓地文物保护总体规划的要求。
规划方案核对
-/
def check_0562b9d3673a_16 : Rule := ⟨.planning, "新建的建筑物、构筑物", "符合", "固原北朝隋唐墓地文物保护总体规划的要求", []⟩
theorem rule_0562b9d3673a_16 (e : Evidence) :
    review check_0562b9d3673a_16 e = .unmet ↔ gap check_0562b9d3673a_16 e :=
  gap_iff check_0562b9d3673a_16 e
example : tests check_0562b9d3673a_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第三条（节选）　河道管理保护应当坚持全面规划、保护优先、综合治理、属地管理、合理利用的原则，
并列原则核对
-/
def check_ffc351d45fd7_3 : Rule := ⟨.principles, "河道管理保护", "坚持", "全面规划", ["保护优先", "综合治理", "属地管理", "合理利用"]⟩
theorem rule_ffc351d45fd7_3 (e : Evidence) :
    review check_ffc351d45fd7_3 e = .unmet ↔ gap check_ffc351d45fd7_3 e :=
  gap_iff check_ffc351d45fd7_3 e
example : tests check_ffc351d45fd7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第九条（节选）　河道管理保护规划是河道管理、保护、开发、利用的依据，编制河道管理保护规划应当符合国土空间规划，
规划方案核对
-/
def check_ffc351d45fd7_9 : Rule := ⟨.planning, "河道管理保护规划是河道管理、保护、开发、利用的依据，编制河道管理保护规划", "符合", "国土空间规划", []⟩
theorem rule_ffc351d45fd7_9 (e : Evidence) :
    review check_ffc351d45fd7_9 e = .unmet ↔ gap check_ffc351d45fd7_9 e :=
  gap_iff check_ffc351d45fd7_9 e
example : tests check_ffc351d45fd7_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第十五条（节选）　在河道管理保护范围内新建跨河、穿河、临河等涉河建设项目，应当符合国家规定的防洪标准和有关技术要求。
标准规范核对
-/
def check_ffc351d45fd7_15 : Rule := ⟨.technical, "在河道管理保护范围内新建跨河、穿河、临河等涉河建设项目，", "符合", "国家规定的防洪标准和有关技术要求", []⟩
theorem rule_ffc351d45fd7_15 (e : Evidence) :
    review check_ffc351d45fd7_15 e = .unmet ↔ gap check_ffc351d45fd7_15 e :=
  gap_iff check_ffc351d45fd7_15 e
example : tests check_ffc351d45fd7_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第三条（节选）　清水河流域协同保护应当坚持生态优先、综合治理、因地制宜、协同推进的原则。
并列原则核对
-/
def check_d2570a9d85b9_3 : Rule := ⟨.principles, "清水河流域协同保护", "坚持", "生态优先", ["综合治理", "因地制宜", "协同推进"]⟩
theorem rule_d2570a9d85b9_3 (e : Evidence) :
    review check_d2570a9d85b9_3 e = .unmet ↔ gap check_d2570a9d85b9_3 e :=
  gap_iff check_d2570a9d85b9_3 e
example : tests check_d2570a9d85b9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
