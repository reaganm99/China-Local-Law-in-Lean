import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第三条（节选）　发展清洁能源产业应当坚持生态优先、规划引领、创新驱动、协同发展的原则。
并列原则核对
-/
def check_aa407425dced_3 : Rule := ⟨.principles, "发展清洁能源产业", "坚持", "生态优先", ["规划引领", "创新驱动", "协同发展"]⟩
theorem rule_aa407425dced_3 (e : Evidence) :
    review check_aa407425dced_3 e = .unmet ↔ gap check_aa407425dced_3 e :=
  gap_iff check_aa407425dced_3 e
example : tests check_aa407425dced_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第七条（节选）　清洁能源产业发展相关规划应当符合国土空间规划、区域规划、生态环境保护规划等的要求，
规定要求核对
-/
def check_aa407425dced_7 : Rule := ⟨.provisions, "清洁能源产业发展相关规划", "符合", "国土空间规划、区域规划、生态环境保护规划等的要求", []⟩
theorem rule_aa407425dced_7 (e : Evidence) :
    review check_aa407425dced_7 e = .unmet ↔ gap check_aa407425dced_7 e :=
  gap_iff check_aa407425dced_7 e
example : tests check_aa407425dced_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第三条（节选）　城镇集中供热用热应当坚持政府主导、科学规划、民生优先、保障安全、节能环保的原则。
并列原则核对
-/
def check_9c863a61df97_3 : Rule := ⟨.principles, "城镇集中供热用热", "坚持", "政府主导", ["科学规划", "民生优先", "保障安全", "节能环保"]⟩
theorem rule_9c863a61df97_3 (e : Evidence) :
    review check_9c863a61df97_3 e = .unmet ↔ gap check_9c863a61df97_3 e :=
  gap_iff check_9c863a61df97_3 e
example : tests check_9c863a61df97_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第十六条（节选）　快递从业人员应当遵守道路交通安全法律法规，
规定要求核对
-/
def check_8bb3989fbee3_16 : Rule := ⟨.provisions, "快递从业人员", "遵守", "道路交通安全法律法规", []⟩
theorem rule_8bb3989fbee3_16 (e : Evidence) :
    review check_8bb3989fbee3_16 e = .unmet ↔ gap check_8bb3989fbee3_16 e :=
  gap_iff check_8bb3989fbee3_16 e
example : tests check_8bb3989fbee3_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二十条（节选）　在库区水域从事水产养殖的，应当符合国家和本省相关规定，
规定要求核对
-/
def check_cc3f7da3c0f6_20 : Rule := ⟨.provisions, "在库区水域从事水产养殖的，", "符合", "国家和本省相关规定", []⟩
theorem rule_cc3f7da3c0f6_20 (e : Evidence) :
    review check_cc3f7da3c0f6_20 e = .unmet ↔ gap check_cc3f7da3c0f6_20 e :=
  gap_iff check_cc3f7da3c0f6_20 e
example : tests check_cc3f7da3c0f6_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
