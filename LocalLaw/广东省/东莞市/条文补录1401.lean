import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第四条（节选）　城中村改造应当坚持政府主导、公益优先、规划先行、市场运作、产城融合、共建共享的原则。
并列原则核对
-/
def check_6f9e7ad19338_4 : Rule := ⟨.principles, "城中村改造", "坚持", "政府主导", ["公益优先", "规划先行", "市场运作", "产城融合", "共建共享"]⟩
theorem rule_6f9e7ad19338_4 (e : Evidence) :
    review check_6f9e7ad19338_4 e = .unmet ↔ gap check_6f9e7ad19338_4 e :=
  gap_iff check_6f9e7ad19338_4 e
example : tests check_6f9e7ad19338_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十五条（节选）　本市建筑物、构筑物和其他设施的规划、设计、建造等应当符合城市容貌标准。
标准规范核对
-/
def check_fa0e74f8f417_15 : Rule := ⟨.technical, "本市建筑物、构筑物和其他设施的规划、设计、建造等", "符合", "城市容貌标准", []⟩
theorem rule_fa0e74f8f417_15 (e : Evidence) :
    review check_fa0e74f8f417_15 e = .unmet ↔ gap check_fa0e74f8f417_15 e :=
  gap_iff check_fa0e74f8f417_15 e
example : tests check_fa0e74f8f417_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第二十条（节选）　在城市道路、公共广场以及其他公共场所设置的各种井盖、沟盖等设施应当符合国家规定的质量标准和技术规范。
标准规范核对
-/
def check_fa0e74f8f417_20 : Rule := ⟨.technical, "在城市道路、公共广场以及其他公共场所设置的各种井盖、沟盖等设施", "符合", "国家规定的质量标准和技术规范", []⟩
theorem rule_fa0e74f8f417_20 (e : Evidence) :
    review check_fa0e74f8f417_20 e = .unmet ↔ gap check_fa0e74f8f417_20 e :=
  gap_iff check_fa0e74f8f417_20 e
example : tests check_fa0e74f8f417_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第十一条（节选）　设置户外广告设施应当符合户外广告规划、户外广告设施和招牌设置技术规范的要求。
规定要求核对
-/
def check_4e484efeb2e1_11 : Rule := ⟨.provisions, "设置户外广告设施", "符合", "户外广告规划、户外广告设施和招牌设置技术规范的要求", []⟩
theorem rule_4e484efeb2e1_11 (e : Evidence) :
    review check_4e484efeb2e1_11 e = .unmet ↔ gap check_4e484efeb2e1_11 e :=
  gap_iff check_4e484efeb2e1_11 e
example : tests check_4e484efeb2e1_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第十一条（节选）　生产、进口、销售和使用含挥发性有机物的原辅材料和产品，其挥发性有机物含量应当符合国家和省规定的限值标准。
标准规范核对
-/
def check_f323c20a92b8_11 : Rule := ⟨.technical, "生产、进口、销售和使用含挥发性有机物的原辅材料和产品，其挥发性有机物含量", "符合", "国家和省规定的限值标准", []⟩
theorem rule_f323c20a92b8_11 (e : Evidence) :
    review check_f323c20a92b8_11 e = .unmet ↔ gap check_f323c20a92b8_11 e :=
  gap_iff check_f323c20a92b8_11 e
example : tests check_f323c20a92b8_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第二十四条（节选）　受委托机构，应当遵守生态环境保护法律、法规和相关技术规范的要求，
规定要求核对
-/
def check_f323c20a92b8_24 : Rule := ⟨.provisions, "受委托机构，", "遵守", "生态环境保护法律、法规和相关技术规范的要求", []⟩
theorem rule_f323c20a92b8_24 (e : Evidence) :
    review check_f323c20a92b8_24 e = .unmet ↔ gap check_f323c20a92b8_24 e :=
  gap_iff check_f323c20a92b8_24 e
example : tests check_f323c20a92b8_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第十条（节选）　本市行政区域内生产、销售的电动自行车和进口的电动自行车设计最高时速、整车质量、外形尺寸、防火阻燃性能等应当符合现行国家标准。
标准规范核对
-/
def check_005da758baf8_10 : Rule := ⟨.technical, "本市行政区域内生产、销售的电动自行车和进口的电动自行车设计最高时速、整车质量、外形尺寸、防火阻燃性能等", "符合", "现行国家标准", []⟩
theorem rule_005da758baf8_10 (e : Evidence) :
    review check_005da758baf8_10 e = .unmet ↔ gap check_005da758baf8_10 e :=
  gap_iff check_005da758baf8_10 e
example : tests check_005da758baf8_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第三条（节选）　茅洲河流域协同保护应当坚持生态优先、绿色发展、科学规划、综合施策的原则，
并列原则核对
-/
def check_5f2ea196e95c_3 : Rule := ⟨.principles, "茅洲河流域协同保护", "坚持", "生态优先", ["绿色发展", "科学规划", "综合施策"]⟩
theorem rule_5f2ea196e95c_3 (e : Evidence) :
    review check_5f2ea196e95c_3 e = .unmet ↔ gap check_5f2ea196e95c_3 e :=
  gap_iff check_5f2ea196e95c_3 e
example : tests check_5f2ea196e95c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第九条（节选）　茅洲河流域水污染物排放应当执行国家和地方生态环境标准，
标准规范核对
-/
def check_5f2ea196e95c_9 : Rule := ⟨.technical, "茅洲河流域水污染物排放", "执行", "国家和地方生态环境标准", []⟩
theorem rule_5f2ea196e95c_9 (e : Evidence) :
    review check_5f2ea196e95c_9 e = .unmet ↔ gap check_5f2ea196e95c_9 e :=
  gap_iff check_5f2ea196e95c_9 e
example : tests check_5f2ea196e95c_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第九条（节选）　评审工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_3dc571c50201_9 : Rule := ⟨.principles, "评审工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_3dc571c50201_9 (e : Evidence) :
    review check_3dc571c50201_9 e = .unmet ↔ gap check_3dc571c50201_9 e :=
  gap_iff check_3dc571c50201_9 e
example : tests check_3dc571c50201_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
