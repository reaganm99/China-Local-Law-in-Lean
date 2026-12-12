import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十九条（节选）　伏羲祭典活动应当遵守国家相关规定，
规定要求核对
-/
def check_ca3df2e419b8_29 : Rule := ⟨.provisions, "伏羲祭典活动", "遵守", "国家相关规定", []⟩
theorem rule_ca3df2e419b8_29 (e : Evidence) :
    review check_ca3df2e419b8_29 e = .unmet ↔ gap check_ca3df2e419b8_29 e :=
  gap_iff check_ca3df2e419b8_29 e
example : tests check_ca3df2e419b8_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十四条（节选）　大地湾遗址的展示利用，应当符合大地湾遗址保护规划，
规划方案核对
-/
def check_a1631e0166f2_24 : Rule := ⟨.planning, "大地湾遗址的展示利用，", "符合", "大地湾遗址保护规划", []⟩
theorem rule_a1631e0166f2_24 (e : Evidence) :
    review check_a1631e0166f2_24 e = .unmet ↔ gap check_a1631e0166f2_24 e :=
  gap_iff check_a1631e0166f2_24 e
example : tests check_a1631e0166f2_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十条（节选）　市、县（区）人民政府开展岸线治理修复，应当符合渭河流域水域岸线保护利用规划，
规划方案核对
-/
def check_0deb042d1e21_30 : Rule := ⟨.planning, "市、县（区）人民政府开展岸线治理修复，", "符合", "渭河流域水域岸线保护利用规划", []⟩
theorem rule_0deb042d1e21_30 (e : Evidence) :
    review check_0deb042d1e21_30 e = .unmet ↔ gap check_0deb042d1e21_30 e :=
  gap_iff check_0deb042d1e21_30 e
example : tests check_0deb042d1e21_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第三条（节选）　花牛苹果产业发展应当坚持市场导向、政府扶持、科技支撑、绿色发展、品牌引领、提质增效的原则，
并列原则核对
-/
def check_355c0388731a_3 : Rule := ⟨.principles, "花牛苹果产业发展", "坚持", "市场导向", ["政府扶持", "科技支撑", "绿色发展", "品牌引领", "提质增效"]⟩
theorem rule_355c0388731a_3 (e : Evidence) :
    review check_355c0388731a_3 e = .unmet ↔ gap check_355c0388731a_3 e :=
  gap_iff check_355c0388731a_3 e
example : tests check_355c0388731a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
