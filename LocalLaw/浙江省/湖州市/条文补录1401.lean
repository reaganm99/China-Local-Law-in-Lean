import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第八条（节选）　自产食用农产品销售者等应当遵守食品安全、市容和环境卫生、经营管理秩序等规定。
规定要求核对
-/
def check_c6dcdc1f69a7_8 : Rule := ⟨.provisions, "自产食用农产品销售者等", "遵守", "食品安全、市容和环境卫生、经营管理秩序等规定", []⟩
theorem rule_c6dcdc1f69a7_8 (e : Evidence) :
    review check_c6dcdc1f69a7_8 e = .unmet ↔ gap check_c6dcdc1f69a7_8 e :=
  gap_iff check_c6dcdc1f69a7_8 e
example : tests check_c6dcdc1f69a7_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第七条（节选）　行政村（社区）级公共体育健身设施的建设，应当符合国土空间详细规划和相关专项规划，
规划方案核对
-/
def check_62ccfc1bdc97_7 : Rule := ⟨.planning, "行政村（社区）级公共体育健身设施的建设，", "符合", "国土空间详细规划和相关专项规划", []⟩
theorem rule_62ccfc1bdc97_7 (e : Evidence) :
    review check_62ccfc1bdc97_7 e = .unmet ↔ gap check_62ccfc1bdc97_7 e :=
  gap_iff check_62ccfc1bdc97_7 e
example : tests check_62ccfc1bdc97_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第三条（节选）　太湖溇港遗产保护应当遵循科学规划、保护优先、活态传承、合理利用的原则，
并列原则核对
-/
def check_4757eb847b6e_3 : Rule := ⟨.principles, "太湖溇港遗产保护", "遵循", "科学规划", ["保护优先", "活态传承", "合理利用"]⟩
theorem rule_4757eb847b6e_3 (e : Evidence) :
    review check_4757eb847b6e_3 e = .unmet ↔ gap check_4757eb847b6e_3 e :=
  gap_iff check_4757eb847b6e_3 e
example : tests check_4757eb847b6e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第十条（节选）　依法在核心保护区内建设的必要基础设施和公共服务设施，应当符合太湖溇港遗产保护利用专项规划的要求。
规划方案核对
-/
def check_4757eb847b6e_10 : Rule := ⟨.planning, "依法在核心保护区内建设的必要基础设施和公共服务设施，", "符合", "太湖溇港遗产保护利用专项规划的要求", []⟩
theorem rule_4757eb847b6e_10 (e : Evidence) :
    review check_4757eb847b6e_10 e = .unmet ↔ gap check_4757eb847b6e_10 e :=
  gap_iff check_4757eb847b6e_10 e
example : tests check_4757eb847b6e_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第三条（节选）　客运出租汽车管理应当遵循统筹规划、公平竞争、安全便捷、低碳环保、数字赋能的原则，
并列原则核对
-/
def check_7a0e1e066337_3 : Rule := ⟨.principles, "客运出租汽车管理", "遵循", "统筹规划", ["公平竞争", "安全便捷", "低碳环保", "数字赋能"]⟩
theorem rule_7a0e1e066337_3 (e : Evidence) :
    review check_7a0e1e066337_3 e = .unmet ↔ gap check_7a0e1e066337_3 e :=
  gap_iff check_7a0e1e066337_3 e
example : tests check_7a0e1e066337_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第十六条（节选）　新建居家养老服务用房应当符合老年人照料设施建筑设计要求和绿色建筑标准，
标准规范核对
-/
def check_0f1d40b64078_16 : Rule := ⟨.technical, "新建居家养老服务用房", "符合", "老年人照料设施建筑设计要求和绿色建筑标准", []⟩
theorem rule_0f1d40b64078_16 (e : Evidence) :
    review check_0f1d40b64078_16 e = .unmet ↔ gap check_0f1d40b64078_16 e :=
  gap_iff check_0f1d40b64078_16 e
example : tests check_0f1d40b64078_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第十四条（节选）　桑基鱼塘系统保护区域内依法进行交通、能源、水利等基础设施以及文化旅游项目建设的，应当符合桑基鱼塘系统保护与发展专项规划，
规划方案核对
-/
def check_84f01610e703_14 : Rule := ⟨.planning, "桑基鱼塘系统保护区域内依法进行交通、能源、水利等基础设施以及文化旅游项目建设的，", "符合", "桑基鱼塘系统保护与发展专项规划", []⟩
theorem rule_84f01610e703_14 (e : Evidence) :
    review check_84f01610e703_14 e = .unmet ↔ gap check_84f01610e703_14 e :=
  gap_iff check_84f01610e703_14 e
example : tests check_84f01610e703_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第八条（节选）　电梯机房、井道、底坑等土建工程应当符合建设工程质量要求，
标准规范核对
-/
def check_f53673ae11d6_8 : Rule := ⟨.technical, "电梯机房、井道、底坑等土建工程", "符合", "建设工程质量要求", []⟩
theorem rule_f53673ae11d6_8 (e : Evidence) :
    review check_f53673ae11d6_8 e = .unmet ↔ gap check_f53673ae11d6_8 e :=
  gap_iff check_f53673ae11d6_8 e
example : tests check_f53673ae11d6_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
