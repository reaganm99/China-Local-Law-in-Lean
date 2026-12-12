import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第二十六条（节选）　荔枝农业文化遗产核心保护区的开发建设，应当符合遗产保护与发展规划要求，
规划方案核对
-/
def check_d84363101a41_26 : Rule := ⟨.planning, "荔枝农业文化遗产核心保护区的开发建设，", "符合", "遗产保护与发展规划要求", []⟩
theorem rule_d84363101a41_26 (e : Evidence) :
    review check_d84363101a41_26 e = .unmet ↔ gap check_d84363101a41_26 e :=
  gap_iff check_d84363101a41_26 e
example : tests check_d84363101a41_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第十八条（节选）　城市中的建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等的容貌建设与管理，应当符合城市设计的要求和容貌标准。
标准规范核对
-/
def check_7b314c82ae9d_18 : Rule := ⟨.technical, "城市中的建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等的容貌建设与管理，", "符合", "城市设计的要求和容貌标准", []⟩
theorem rule_7b314c82ae9d_18 (e : Evidence) :
    review check_7b314c82ae9d_18 e = .unmet ↔ gap check_7b314c82ae9d_18 e :=
  gap_iff check_7b314c82ae9d_18 e
example : tests check_7b314c82ae9d_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第四十四条（节选）　村民住宅建筑外观、建筑风格应当符合村庄规划要求，
规划方案核对
-/
def check_666a5303770d_44 : Rule := ⟨.planning, "村民住宅建筑外观、建筑风格", "符合", "村庄规划要求", []⟩
theorem rule_666a5303770d_44 (e : Evidence) :
    review check_666a5303770d_44 e = .unmet ↔ gap check_666a5303770d_44 e :=
  gap_iff check_666a5303770d_44 e
example : tests check_666a5303770d_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十九条（节选）　雷电防护装置检测单位及其人员从事雷电防护装置检测活动，应当遵守国家和地方有关技术规范和标准。
标准规范核对
-/
def check_ed55f0012df8_29 : Rule := ⟨.technical, "雷电防护装置检测单位及其人员从事雷电防护装置检测活动，", "遵守", "国家和地方有关技术规范和标准", []⟩
theorem rule_ed55f0012df8_29 (e : Evidence) :
    review check_ed55f0012df8_29 e = .unmet ↔ gap check_ed55f0012df8_29 e :=
  gap_iff check_ed55f0012df8_29 e
example : tests check_ed55f0012df8_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第八条（节选）　规划布点应当遵循保障安全、统一规划、合理布局、总量控制、适度竞争的原则。
并列原则核对
-/
def check_e8afcb552413_8 : Rule := ⟨.principles, "规划布点", "遵循", "保障安全", ["统一规划", "合理布局", "总量控制", "适度竞争"]⟩
theorem rule_e8afcb552413_8 (e : Evidence) :
    review check_e8afcb552413_8 e = .unmet ↔ gap check_e8afcb552413_8 e :=
  gap_iff check_e8afcb552413_8 e
example : tests check_e8afcb552413_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第七条（节选）　从事畜禽养殖以及畜禽养殖废弃物综合利用和无害化处理活动，应当符合国家有关畜禽养殖污染防治的要求，
规定要求核对
-/
def check_4f70fd66c3ac_7 : Rule := ⟨.provisions, "从事畜禽养殖以及畜禽养殖废弃物综合利用和无害化处理活动，", "符合", "国家有关畜禽养殖污染防治的要求", []⟩
theorem rule_4f70fd66c3ac_7 (e : Evidence) :
    review check_4f70fd66c3ac_7 e = .unmet ↔ gap check_4f70fd66c3ac_7 e :=
  gap_iff check_4f70fd66c3ac_7 e
example : tests check_4f70fd66c3ac_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第四条（节选）　生态公园的保护和管理，应当遵循科学规划、保护优先、合理利用、综合治理的原则。
并列原则核对
-/
def check_1bec510dfbeb_4 : Rule := ⟨.principles, "生态公园的保护和管理，", "遵循", "科学规划", ["保护优先", "合理利用", "综合治理"]⟩
theorem rule_1bec510dfbeb_4 (e : Evidence) :
    review check_1bec510dfbeb_4 e = .unmet ↔ gap check_1bec510dfbeb_4 e :=
  gap_iff check_1bec510dfbeb_4 e
example : tests check_1bec510dfbeb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第十一条（节选）　建设方案应当符合生态公园专项规划。
规划方案核对
-/
def check_1bec510dfbeb_11 : Rule := ⟨.planning, "建设方案", "符合", "生态公园专项规划", []⟩
theorem rule_1bec510dfbeb_11 (e : Evidence) :
    review check_1bec510dfbeb_11 e = .unmet ↔ gap check_1bec510dfbeb_11 e :=
  gap_iff check_1bec510dfbeb_11 e
example : tests check_1bec510dfbeb_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
