import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第三条（节选）　九华黄精产业发展应当遵循科学规划、品牌引领、科技支撑、绿色高效的原则，
并列原则核对
-/
def check_0d26eba84595_3 : Rule := ⟨.principles, "九华黄精产业发展", "遵循", "科学规划", ["品牌引领", "科技支撑", "绿色高效"]⟩
theorem rule_0d26eba84595_3 (e : Evidence) :
    review check_0d26eba84595_3 e = .unmet ↔ gap check_0d26eba84595_3 e :=
  gap_iff check_0d26eba84595_3 e
example : tests check_0d26eba84595_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第二十条（节选）　既有住宅加装电梯应当符合建筑结构安全、消防安全等规定和技术要求。
标准规范核对
-/
def check_2f5904455293_20 : Rule := ⟨.technical, "既有住宅加装电梯", "符合", "建筑结构安全、消防安全等规定和技术要求", []⟩
theorem rule_2f5904455293_20 (e : Evidence) :
    review check_2f5904455293_20 e = .unmet ↔ gap check_2f5904455293_20 e :=
  gap_iff check_2f5904455293_20 e
example : tests check_2f5904455293_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第十五条（节选）　城市中的建筑物、构筑物、道路、园林绿化、照明、水域、广告标识等公共设施、公共场所以及居住区等建设与管理，应当符合国家相关标准，
标准规范核对
-/
def check_9ddf1a8e5ec8_15 : Rule := ⟨.technical, "城市中的建筑物、构筑物、道路、园林绿化、照明、水域、广告标识等公共设施、公共场所以及居住区等建设与管理，", "符合", "国家相关标准", []⟩
theorem rule_9ddf1a8e5ec8_15 (e : Evidence) :
    review check_9ddf1a8e5ec8_15 e = .unmet ↔ gap check_9ddf1a8e5ec8_15 e :=
  gap_iff check_9ddf1a8e5ec8_15 e
example : tests check_9ddf1a8e5ec8_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第四条（节选）　河道采砂应当坚持生态优先、科学规划、总量控制、有序开采、严格监管、确保安全的原则。
并列原则核对
-/
def check_5d04df693b27_4 : Rule := ⟨.principles, "河道采砂", "坚持", "生态优先", ["科学规划", "总量控制", "有序开采", "严格监管", "确保安全"]⟩
theorem rule_5d04df693b27_4 (e : Evidence) :
    review check_5d04df693b27_4 e = .unmet ↔ gap check_5d04df693b27_4 e :=
  gap_iff check_5d04df693b27_4 e
example : tests check_5d04df693b27_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十一条（节选）　建设项目规划设计方案、施工图设计文件应当符合海绵城市建设技术规范和标准。
标准规范核对
-/
def check_6f9b970f7a58_11 : Rule := ⟨.technical, "建设项目规划设计方案、施工图设计文件", "符合", "海绵城市建设技术规范和标准", []⟩
theorem rule_6f9b970f7a58_11 (e : Evidence) :
    review check_6f9b970f7a58_11 e = .unmet ↔ gap check_6f9b970f7a58_11 e :=
  gap_iff check_6f9b970f7a58_11 e
example : tests check_6f9b970f7a58_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
