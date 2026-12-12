import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第十三条（节选）　测量成果应当符合国家城市地下管线探测技术规程的要求。
规定要求核对
-/
def check_cb9c55c4cc90_13 : Rule := ⟨.provisions, "测量成果", "符合", "国家城市地下管线探测技术规程的要求", []⟩
theorem rule_cb9c55c4cc90_13 (e : Evidence) :
    review check_cb9c55c4cc90_13 e = .unmet ↔ gap check_cb9c55c4cc90_13 e :=
  gap_iff check_cb9c55c4cc90_13 e
example : tests check_cb9c55c4cc90_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第十九条（节选）　在建设项目用地规划和工程规划管理过程中，应当遵守国土空间详细规划，
规划方案核对
-/
def check_01a0ac92ed24_19 : Rule := ⟨.planning, "在建设项目用地规划和工程规划管理过程中，", "遵守", "国土空间详细规划", []⟩
theorem rule_01a0ac92ed24_19 (e : Evidence) :
    review check_01a0ac92ed24_19 e = .unmet ↔ gap check_01a0ac92ed24_19 e :=
  gap_iff check_01a0ac92ed24_19 e
example : tests check_01a0ac92ed24_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第二十六条（节选）　建筑物的风格、高度、色调、体量、用材和工艺手法等应当符合御窑厂遗址保护规划的要求，
规划方案核对
-/
def check_8e12f0863989_26 : Rule := ⟨.planning, "建筑物的风格、高度、色调、体量、用材和工艺手法等", "符合", "御窑厂遗址保护规划的要求", []⟩
theorem rule_8e12f0863989_26 (e : Evidence) :
    review check_8e12f0863989_26 e = .unmet ↔ gap check_8e12f0863989_26 e :=
  gap_iff check_8e12f0863989_26 e
example : tests check_8e12f0863989_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第二十九条（节选）　在御窑厂遗址保护范围内设置的服务项目，应当符合御窑厂遗址保护规划的要求，
规划方案核对
-/
def check_8e12f0863989_29 : Rule := ⟨.planning, "在御窑厂遗址保护范围内设置的服务项目，", "符合", "御窑厂遗址保护规划的要求", []⟩
theorem rule_8e12f0863989_29 (e : Evidence) :
    review check_8e12f0863989_29 e = .unmet ↔ gap check_8e12f0863989_29 e :=
  gap_iff check_8e12f0863989_29 e
example : tests check_8e12f0863989_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第三条（节选）　景德镇市瓷业文化遗产保护应当遵循统一规划、统一管理、挖掘价值、有效利用、分级负责、统筹协调的原则。
并列原则核对
-/
def check_aead137d30ba_3 : Rule := ⟨.principles, "景德镇市瓷业文化遗产保护", "遵循", "统一规划", ["统一管理", "挖掘价值", "有效利用", "分级负责", "统筹协调"]⟩
theorem rule_aead137d30ba_3 (e : Evidence) :
    review check_aead137d30ba_3 e = .unmet ↔ gap check_aead137d30ba_3 e :=
  gap_iff check_aead137d30ba_3 e
example : tests check_aead137d30ba_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第二十二条（节选）　快递、外卖等配送单位使用的配送车辆应当符合机动车国家安全技术标准和非机动车国家标准。
标准规范核对
-/
def check_25e421d70eb8_22 : Rule := ⟨.technical, "快递、外卖等配送单位使用的配送车辆", "符合", "机动车国家安全技术标准和非机动车国家标准", []⟩
theorem rule_25e421d70eb8_22 (e : Evidence) :
    review check_25e421d70eb8_22 e = .unmet ↔ gap check_25e421d70eb8_22 e :=
  gap_iff check_25e421d70eb8_22 e
example : tests check_25e421d70eb8_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第九条（节选）　风景名胜区的保护、利用和管理应当符合经国务院批准的总体规划和依据总体规划编制的详细规划。
规划方案核对
-/
def check_c261f9d6802e_9 : Rule := ⟨.planning, "风景名胜区的保护、利用和管理", "符合", "经国务院批准的总体规划和依据总体规划编制的详细规划", []⟩
theorem rule_c261f9d6802e_9 (e : Evidence) :
    review check_c261f9d6802e_9 e = .unmet ↔ gap check_c261f9d6802e_9 e :=
  gap_iff check_c261f9d6802e_9 e
example : tests check_c261f9d6802e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第十一条（节选）　市、浮梁县人民政府有关部门编制城乡规划和专项规划涉及风景名胜区以及外围保护地带的，应当符合风景名胜区规划，
规划方案核对
-/
def check_c261f9d6802e_11 : Rule := ⟨.planning, "市、浮梁县人民政府有关部门编制城乡规划和专项规划涉及风景名胜区以及外围保护地带的，", "符合", "风景名胜区规划", []⟩
theorem rule_c261f9d6802e_11 (e : Evidence) :
    review check_c261f9d6802e_11 e = .unmet ↔ gap check_c261f9d6802e_11 e :=
  gap_iff check_c261f9d6802e_11 e
example : tests check_c261f9d6802e_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第十二条（节选）　风景名胜区内建筑物和构筑物的布局、高度、体量、造型、风格、色调，应当符合风景名胜区规划，
规划方案核对
-/
def check_c261f9d6802e_12 : Rule := ⟨.planning, "风景名胜区内建筑物和构筑物的布局、高度、体量、造型、风格、色调，", "符合", "风景名胜区规划", []⟩
theorem rule_c261f9d6802e_12 (e : Evidence) :
    review check_c261f9d6802e_12 e = .unmet ↔ gap check_c261f9d6802e_12 e :=
  gap_iff check_c261f9d6802e_12 e
example : tests check_c261f9d6802e_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三十二条（节选）　风景名胜区内涉及自然资源保护、利用、管理和文物保护的，还应当执行有关法律、法规的规定。
规定要求核对
-/
def check_c261f9d6802e_32 : Rule := ⟨.provisions, "风景名胜区内涉及自然资源保护、利用、管理和文物保护的，还", "执行", "有关法律、法规的规定", []⟩
theorem rule_c261f9d6802e_32 (e : Evidence) :
    review check_c261f9d6802e_32 e = .unmet ↔ gap check_c261f9d6802e_32 e :=
  gap_iff check_c261f9d6802e_32 e
example : tests check_c261f9d6802e_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
