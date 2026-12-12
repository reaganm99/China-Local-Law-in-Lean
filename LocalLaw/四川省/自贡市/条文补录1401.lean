import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、保护优先、合理利用、传承发展的原则，
并列原则核对
-/
def check_336cf44b95eb_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["保护优先", "合理利用", "传承发展"]⟩
theorem rule_336cf44b95eb_3 (e : Evidence) :
    review check_336cf44b95eb_3 e = .unmet ↔ gap check_336cf44b95eb_3 e :=
  gap_iff check_336cf44b95eb_3 e
example : tests check_336cf44b95eb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第二十九条（节选）　在历史文化街区、历史文化名镇、历史文化名村的建设控制地带内进行新建、扩建等建设活动，应当符合国土空间详细规划和保护规划确定的建设控制要求，
规定要求核对
-/
def check_336cf44b95eb_29 : Rule := ⟨.provisions, "在历史文化街区、历史文化名镇、历史文化名村的建设控制地带内进行新建、扩建等建设活动，", "符合", "国土空间详细规划和保护规划确定的建设控制要求", []⟩
theorem rule_336cf44b95eb_29 (e : Evidence) :
    review check_336cf44b95eb_29 e = .unmet ↔ gap check_336cf44b95eb_29 e :=
  gap_iff check_336cf44b95eb_29 e
example : tests check_336cf44b95eb_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三十一条（节选）　传统村落内各种建筑的翻建、改建、修缮、扩建和整体装饰应当符合村规划和保护规划要求，
规划方案核对
-/
def check_336cf44b95eb_31 : Rule := ⟨.planning, "传统村落内各种建筑的翻建、改建、修缮、扩建和整体装饰", "符合", "村规划和保护规划要求", []⟩
theorem rule_336cf44b95eb_31 (e : Evidence) :
    review check_336cf44b95eb_31 e = .unmet ↔ gap check_336cf44b95eb_31 e :=
  gap_iff check_336cf44b95eb_31 e
example : tests check_336cf44b95eb_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第四条（节选）　山体保护应当坚持科学规划、保护优先、合理利用的原则。
并列原则核对
-/
def check_4fb45ad8b517_4 : Rule := ⟨.principles, "山体保护", "坚持", "科学规划", ["保护优先", "合理利用"]⟩
theorem rule_4fb45ad8b517_4 (e : Evidence) :
    review check_4fb45ad8b517_4 e = .unmet ↔ gap check_4fb45ad8b517_4 e :=
  gap_iff check_4fb45ad8b517_4 e
example : tests check_4fb45ad8b517_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十三条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_ae10cae5e257_63 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_ae10cae5e257_63 (e : Evidence) :
    review check_ae10cae5e257_63 e = .unmet ↔ gap check_ae10cae5e257_63 e :=
  gap_iff check_ae10cae5e257_63 e
example : tests check_ae10cae5e257_63 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第十四条（节选）　进入施工现场的建筑材料、设备、建筑构配件、预拌混凝土（砂浆）、建筑制品和建筑装饰装修材料，应当符合国家、行业规定的质量标准。
标准规范核对
-/
def check_873902405857_14 : Rule := ⟨.technical, "进入施工现场的建筑材料、设备、建筑构配件、预拌混凝土（砂浆）、建筑制品和建筑装饰装修材料，", "符合", "国家、行业规定的质量标准", []⟩
theorem rule_873902405857_14 (e : Evidence) :
    review check_873902405857_14 e = .unmet ↔ gap check_873902405857_14 e :=
  gap_iff check_873902405857_14 e
example : tests check_873902405857_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第十三条（节选）　建设停车楼、机械式立体停车场，应当符合用地、建设、经营等方面相关法律、法规要求和技术标准。
标准规范核对
-/
def check_dea53478dd04_13 : Rule := ⟨.technical, "建设停车楼、机械式立体停车场，", "符合", "用地、建设、经营等方面相关法律、法规要求和技术标准", []⟩
theorem rule_dea53478dd04_13 (e : Evidence) :
    review check_dea53478dd04_13 e = .unmet ↔ gap check_dea53478dd04_13 e :=
  gap_iff check_dea53478dd04_13 e
example : tests check_dea53478dd04_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第三条（节选）　物业管理应当遵循公开、公平、公正、诚信的原则，
并列原则核对
-/
def check_7e556fc8ed1b_3 : Rule := ⟨.principles, "物业管理", "遵循", "公开", ["公平", "公正", "诚信"]⟩
theorem rule_7e556fc8ed1b_3 (e : Evidence) :
    review check_7e556fc8ed1b_3 e = .unmet ↔ gap check_7e556fc8ed1b_3 e :=
  gap_iff check_7e556fc8ed1b_3 e
example : tests check_7e556fc8ed1b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第八条（节选）　养殖专业户和散养户从事畜禽养殖、处置养殖废弃物应当符合国家和地方有关畜禽养殖污染防治的要求，
规定要求核对
-/
def check_a80637c54d00_8 : Rule := ⟨.provisions, "养殖专业户和散养户从事畜禽养殖、处置养殖废弃物", "符合", "国家和地方有关畜禽养殖污染防治的要求", []⟩
theorem rule_a80637c54d00_8 (e : Evidence) :
    review check_a80637c54d00_8 e = .unmet ↔ gap check_a80637c54d00_8 e :=
  gap_iff check_a80637c54d00_8 e
example : tests check_a80637c54d00_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
