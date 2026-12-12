import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第三条（节选）　历史文化名城保护应当坚持保护优先、统筹规划、合理利用的原则，
并列原则核对
-/
def check_645ab9e87136_3 : Rule := ⟨.principles, "历史文化名城保护", "坚持", "保护优先", ["统筹规划", "合理利用"]⟩
theorem rule_645ab9e87136_3 (e : Evidence) :
    review check_645ab9e87136_3 e = .unmet ↔ gap check_645ab9e87136_3 e :=
  gap_iff check_645ab9e87136_3 e
example : tests check_645ab9e87136_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、生态宜居、节约用地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_bfe44ea86808_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "生态宜居", "节约用地", "集约发展和先规划后建设"]⟩
theorem rule_bfe44ea86808_3 (e : Evidence) :
    review check_bfe44ea86808_3 e = .unmet ↔ gap check_bfe44ea86808_3 e :=
  gap_iff check_bfe44ea86808_3 e
example : tests check_bfe44ea86808_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第二十四条（节选）　公共信息栏设置应当符合规划和相关标准，
标准规范核对
-/
def check_3e34c64940f9_24 : Rule := ⟨.technical, "公共信息栏设置", "符合", "规划和相关标准", []⟩
theorem rule_3e34c64940f9_24 (e : Evidence) :
    review check_3e34c64940f9_24 e = .unmet ↔ gap check_3e34c64940f9_24 e :=
  gap_iff check_3e34c64940f9_24 e
example : tests check_3e34c64940f9_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第七条（节选）　编制本地区旅游发展规划，应当符合上一级旅游发展规划的要求。
规划方案核对
-/
def check_a1555adecda5_7 : Rule := ⟨.planning, "编制本地区旅游发展规划，", "符合", "上一级旅游发展规划的要求", []⟩
theorem rule_a1555adecda5_7 (e : Evidence) :
    review check_a1555adecda5_7 e = .unmet ↔ gap check_a1555adecda5_7 e :=
  gap_iff check_a1555adecda5_7 e
example : tests check_a1555adecda5_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三条（节选）　促进民营经济发展应当遵循鼓励、支持、引导的原则，
并列原则核对
-/
def check_ff4d8589746a_3 : Rule := ⟨.principles, "促进民营经济发展", "遵循", "鼓励", ["支持", "引导"]⟩
theorem rule_ff4d8589746a_3 (e : Evidence) :
    review check_ff4d8589746a_3 e = .unmet ↔ gap check_ff4d8589746a_3 e :=
  gap_iff check_ff4d8589746a_3 e
example : tests check_ff4d8589746a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第三条（节选）　汤河水库饮用水水源保护及管理工作应当遵循科学规划、保护优先、综合治理、持续改善、确保安全的原则。
并列原则核对
-/
def check_474d8c5b5e06_3 : Rule := ⟨.principles, "汤河水库饮用水水源保护及管理工作", "遵循", "科学规划", ["保护优先", "综合治理", "持续改善", "确保安全"]⟩
theorem rule_474d8c5b5e06_3 (e : Evidence) :
    review check_474d8c5b5e06_3 e = .unmet ↔ gap check_474d8c5b5e06_3 e :=
  gap_iff check_474d8c5b5e06_3 e
example : tests check_474d8c5b5e06_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第十二条（节选）　生活垃圾分类收集、转运、处置设施及场所建设应当符合国家相关法律、法规及技术标准，
标准规范核对
-/
def check_83e6d764a761_12 : Rule := ⟨.technical, "生活垃圾分类收集、转运、处置设施及场所建设", "符合", "国家相关法律、法规及技术标准", []⟩
theorem rule_83e6d764a761_12 (e : Evidence) :
    review check_83e6d764a761_12 e = .unmet ↔ gap check_83e6d764a761_12 e :=
  gap_iff check_83e6d764a761_12 e
example : tests check_83e6d764a761_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
