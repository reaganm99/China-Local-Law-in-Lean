import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第六十一条（节选）　立法后评估应当遵循客观真实、公开透明、公众参与和科学规范的原则。
并列原则核对
-/
def check_51f6c3c38542_61 : Rule := ⟨.principles, "立法后评估", "遵循", "客观真实", ["公开透明", "公众参与和科学规范"]⟩
theorem rule_51f6c3c38542_61 (e : Evidence) :
    review check_51f6c3c38542_61 e = .unmet ↔ gap check_51f6c3c38542_61 e :=
  gap_iff check_51f6c3c38542_61 e
example : tests check_51f6c3c38542_61 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十二条（节选）　业主、物业使用人封闭阳台以及安装空调外机、太阳能热水器、防盗网、遮阳棚等设施的，应当遵守管理规约、临时管理规约和物业管理的有关规定，
规定要求核对
-/
def check_a18a1f7e6601_32 : Rule := ⟨.provisions, "业主、物业使用人封闭阳台以及安装空调外机、太阳能热水器、防盗网、遮阳棚等设施的，", "遵守", "管理规约、临时管理规约和物业管理的有关规定", []⟩
theorem rule_a18a1f7e6601_32 (e : Evidence) :
    review check_a18a1f7e6601_32 e = .unmet ↔ gap check_a18a1f7e6601_32 e :=
  gap_iff check_a18a1f7e6601_32 e
example : tests check_a18a1f7e6601_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当遵守法律、法规和文明行为规范，
规定要求核对
-/
def check_bfd708fa97c9_7 : Rule := ⟨.provisions, "国家机关、企业事业单位、社会团体、其他组织和个人", "遵守", "法律、法规和文明行为规范", []⟩
theorem rule_bfd708fa97c9_7 (e : Evidence) :
    review check_bfd708fa97c9_7 e = .unmet ↔ gap check_bfd708fa97c9_7 e :=
  gap_iff check_bfd708fa97c9_7 e
example : tests check_bfd708fa97c9_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第十条（节选）　赫哲族鱼皮技艺代表性传承人的权利和义务，应当符合国家和省的相关规定。
规定要求核对
-/
def check_deaf38dfb11d_10 : Rule := ⟨.provisions, "赫哲族鱼皮技艺代表性传承人的权利和义务，", "符合", "国家和省的相关规定", []⟩
theorem rule_deaf38dfb11d_10 (e : Evidence) :
    review check_deaf38dfb11d_10 e = .unmet ↔ gap check_deaf38dfb11d_10 e :=
  gap_iff check_deaf38dfb11d_10 e
example : tests check_deaf38dfb11d_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
