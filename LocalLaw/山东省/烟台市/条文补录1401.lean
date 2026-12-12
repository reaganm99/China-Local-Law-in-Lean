import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第四条（节选）　停车管理工作应当遵循政府主导、统筹规划、市场调节、社会共治、便民高效的原则。
并列原则核对
-/
def check_1bd7a1e7e2e0_4 : Rule := ⟨.principles, "停车管理工作", "遵循", "政府主导", ["统筹规划", "市场调节", "社会共治", "便民高效"]⟩
theorem rule_1bd7a1e7e2e0_4 (e : Evidence) :
    review check_1bd7a1e7e2e0_4 e = .unmet ↔ gap check_1bd7a1e7e2e0_4 e :=
  gap_iff check_1bd7a1e7e2e0_4 e
example : tests check_1bd7a1e7e2e0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第三十二条（节选）　实行市场调节价管理的，经营者应当遵循公平、合理和诚实信用的原则，
并列原则核对
-/
def check_1bd7a1e7e2e0_32 : Rule := ⟨.principles, "实行市场调节价管理的，经营者", "遵循", "公平", ["合理和诚实信用"]⟩
theorem rule_1bd7a1e7e2e0_32 (e : Evidence) :
    review check_1bd7a1e7e2e0_32 e = .unmet ↔ gap check_1bd7a1e7e2e0_32 e :=
  gap_iff check_1bd7a1e7e2e0_32 e
example : tests check_1bd7a1e7e2e0_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十条（节选）　公共图书馆的新建、改建和扩建，应当符合国家公共图书馆建设标准。
标准规范核对
-/
def check_0c6c2b6f14c4_10 : Rule := ⟨.technical, "公共图书馆的新建、改建和扩建，", "符合", "国家公共图书馆建设标准", []⟩
theorem rule_0c6c2b6f14c4_10 (e : Evidence) :
    review check_0c6c2b6f14c4_10 e = .unmet ↔ gap check_0c6c2b6f14c4_10 e :=
  gap_iff check_0c6c2b6f14c4_10 e
example : tests check_0c6c2b6f14c4_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十二条（节选）　公共图书馆提供的文献信息，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_0c6c2b6f14c4_42 : Rule := ⟨.provisions, "公共图书馆提供的文献信息，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_0c6c2b6f14c4_42 (e : Evidence) :
    review check_0c6c2b6f14c4_42 e = .unmet ↔ gap check_0c6c2b6f14c4_42 e :=
  gap_iff check_0c6c2b6f14c4_42 e
example : tests check_0c6c2b6f14c4_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十五条（节选）　新建、改建和扩建居住区、公共场所等应当符合国家无障碍设施工程建设标准。
标准规范核对
-/
def check_bd1639866ec0_15 : Rule := ⟨.technical, "新建、改建和扩建居住区、公共场所等", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_bd1639866ec0_15 (e : Evidence) :
    review check_bd1639866ec0_15 e = .unmet ↔ gap check_bd1639866ec0_15 e :=
  gap_iff check_bd1639866ec0_15 e
example : tests check_bd1639866ec0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第三条（节选）　养马岛生态环境保护应当遵循保护优先、科学规划、合理开发、永续利用的原则。
并列原则核对
-/
def check_9f80de44b6b3_3 : Rule := ⟨.principles, "养马岛生态环境保护", "遵循", "保护优先", ["科学规划", "合理开发", "永续利用"]⟩
theorem rule_9f80de44b6b3_3 (e : Evidence) :
    review check_9f80de44b6b3_3 e = .unmet ↔ gap check_9f80de44b6b3_3 e :=
  gap_iff check_9f80de44b6b3_3 e
example : tests check_9f80de44b6b3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第三条（节选）　城市供水应当遵循统一规划、科学管理、保障供给、确保安全的原则，
并列原则核对
-/
def check_331ac3496683_3 : Rule := ⟨.principles, "城市供水", "遵循", "统一规划", ["科学管理", "保障供给", "确保安全"]⟩
theorem rule_331ac3496683_3 (e : Evidence) :
    review check_331ac3496683_3 e = .unmet ↔ gap check_331ac3496683_3 e :=
  gap_iff check_331ac3496683_3 e
example : tests check_331ac3496683_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二十二条（节选）　房屋安全鉴定程序、方法和鉴定报告的制作，应当符合国家、行业标准和规范，
规定要求核对
-/
def check_07aa9b60418a_22 : Rule := ⟨.provisions, "房屋安全鉴定程序、方法和鉴定报告的制作，", "符合", "国家、行业标准和规范", []⟩
theorem rule_07aa9b60418a_22 (e : Evidence) :
    review check_07aa9b60418a_22 e = .unmet ↔ gap check_07aa9b60418a_22 e :=
  gap_iff check_07aa9b60418a_22 e
example : tests check_07aa9b60418a_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第三条（节选）　促进民营经济发展应当坚持公平竞争、扶持引导、优化环境、保障权益的原则。
并列原则核对
-/
def check_e5b0635233d0_3 : Rule := ⟨.principles, "促进民营经济发展", "坚持", "公平竞争", ["扶持引导", "优化环境", "保障权益"]⟩
theorem rule_e5b0635233d0_3 (e : Evidence) :
    review check_e5b0635233d0_3 e = .unmet ↔ gap check_e5b0635233d0_3 e :=
  gap_iff check_e5b0635233d0_3 e
example : tests check_e5b0635233d0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第三条（节选）　海岸带保护应当遵循保护优先、海陆统筹、统一规划、严格监管的原则。
并列原则核对
-/
def check_3b89890049c7_3 : Rule := ⟨.principles, "海岸带保护", "遵循", "保护优先", ["海陆统筹", "统一规划", "严格监管"]⟩
theorem rule_3b89890049c7_3 (e : Evidence) :
    review check_3b89890049c7_3 e = .unmet ↔ gap check_3b89890049c7_3 e :=
  gap_iff check_3b89890049c7_3 e
example : tests check_3b89890049c7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第三条（节选）　海洋牧场的发展应当遵循生态优先、科学规划、有序开发和协同管理的原则。
并列原则核对
-/
def check_2775d25e9fc9_3 : Rule := ⟨.principles, "海洋牧场的发展", "遵循", "生态优先", ["科学规划", "有序开发和协同管理"]⟩
theorem rule_2775d25e9fc9_3 (e : Evidence) :
    review check_2775d25e9fc9_3 e = .unmet ↔ gap check_2775d25e9fc9_3 e :=
  gap_iff check_2775d25e9fc9_3 e
example : tests check_2775d25e9fc9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三十一条（节选）　养殖尾水排放应当符合相关污染物排放标准，
标准规范核对
-/
def check_e4c982dcb40d_31 : Rule := ⟨.technical, "养殖尾水排放", "符合", "相关污染物排放标准", []⟩
theorem rule_e4c982dcb40d_31 (e : Evidence) :
    review check_e4c982dcb40d_31 e = .unmet ↔ gap check_e4c982dcb40d_31 e :=
  gap_iff check_e4c982dcb40d_31 e
example : tests check_e4c982dcb40d_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第三条（节选）　芝罘岛生态环境保护应当遵循保护优先、科学规划、合理开发、综合治理的原则。
并列原则核对
-/
def check_80597f13aeed_3 : Rule := ⟨.principles, "芝罘岛生态环境保护", "遵循", "保护优先", ["科学规划", "合理开发", "综合治理"]⟩
theorem rule_80597f13aeed_3 (e : Evidence) :
    review check_80597f13aeed_3 e = .unmet ↔ gap check_80597f13aeed_3 e :=
  gap_iff check_80597f13aeed_3 e
example : tests check_80597f13aeed_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
