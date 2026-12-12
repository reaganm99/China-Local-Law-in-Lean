import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第十六条（节选）　12345热线工作应当执行国家标准、规范，
规定要求核对
-/
def check_fd39b590c43e_16 : Rule := ⟨.provisions, "12345热线工作", "执行", "国家标准、规范", []⟩
theorem rule_fd39b590c43e_16 (e : Evidence) :
    review check_fd39b590c43e_16 e = .unmet ↔ gap check_fd39b590c43e_16 e :=
  gap_iff check_fd39b590c43e_16 e
example : tests check_fd39b590c43e_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三条（节选）　发展供热事业应当遵循政府主导、企业经营、保障安全、节能环保的原则。
并列原则核对
-/
def check_b895a1a5951d_3 : Rule := ⟨.principles, "发展供热事业", "遵循", "政府主导", ["企业经营", "保障安全", "节能环保"]⟩
theorem rule_b895a1a5951d_3 (e : Evidence) :
    review check_b895a1a5951d_3 e = .unmet ↔ gap check_b895a1a5951d_3 e :=
  gap_iff check_b895a1a5951d_3 e
example : tests check_b895a1a5951d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、严格保护、合理利用的原则，
并列原则核对
-/
def check_25ca18dd5896_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["严格保护", "合理利用"]⟩
theorem rule_25ca18dd5896_3 (e : Evidence) :
    review check_25ca18dd5896_3 e = .unmet ↔ gap check_25ca18dd5896_3 e :=
  gap_iff check_25ca18dd5896_3 e
example : tests check_25ca18dd5896_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十九条（节选）　种植行道树应当符合交通通行、道路照明、电力运行、管线安全等规范要求。
规定要求核对
-/
def check_4dd4e4997210_19 : Rule := ⟨.provisions, "种植行道树", "符合", "交通通行、道路照明、电力运行、管线安全等规范要求", []⟩
theorem rule_4dd4e4997210_19 (e : Evidence) :
    review check_4dd4e4997210_19 e = .unmet ↔ gap check_4dd4e4997210_19 e :=
  gap_iff check_4dd4e4997210_19 e
example : tests check_4dd4e4997210_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第四条（节选）　海岸带的保护、利用与管理应当遵循科学规划、生态优先、绿色发展、陆海统筹、严格管理的原则。
并列原则核对
-/
def check_52b38420a9d9_4 : Rule := ⟨.principles, "海岸带的保护、利用与管理", "遵循", "科学规划", ["生态优先", "绿色发展", "陆海统筹", "严格管理"]⟩
theorem rule_52b38420a9d9_4 (e : Evidence) :
    review check_52b38420a9d9_4 e = .unmet ↔ gap check_52b38420a9d9_4 e :=
  gap_iff check_52b38420a9d9_4 e
example : tests check_52b38420a9d9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第十四条（节选）　编制海岸带保护专项规划应当遵循国土空间规划，
规划方案核对
-/
def check_52b38420a9d9_14 : Rule := ⟨.planning, "编制海岸带保护专项规划", "遵循", "国土空间规划", []⟩
theorem rule_52b38420a9d9_14 (e : Evidence) :
    review check_52b38420a9d9_14 e = .unmet ↔ gap check_52b38420a9d9_14 e :=
  gap_iff check_52b38420a9d9_14 e
example : tests check_52b38420a9d9_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第三条（节选）　海洋牧场的发展应当遵循生态优先、科学规划、有序开发和协同管理的原则。
并列原则核对
-/
def check_ffb29b320ede_3 : Rule := ⟨.principles, "海洋牧场的发展", "遵循", "生态优先", ["科学规划", "有序开发和协同管理"]⟩
theorem rule_ffb29b320ede_3 (e : Evidence) :
    review check_ffb29b320ede_3 e = .unmet ↔ gap check_ffb29b320ede_3 e :=
  gap_iff check_ffb29b320ede_3 e
example : tests check_ffb29b320ede_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十九条（节选）　海洋牧场建设应当符合海洋生态环境保护规划和生态环境保护标准，
标准规范核对
-/
def check_ffb29b320ede_19 : Rule := ⟨.technical, "海洋牧场建设", "符合", "海洋生态环境保护规划和生态环境保护标准", []⟩
theorem rule_ffb29b320ede_19 (e : Evidence) :
    review check_ffb29b320ede_19 e = .unmet ↔ gap check_ffb29b320ede_19 e :=
  gap_iff check_ffb29b320ede_19 e
example : tests check_ffb29b320ede_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二十六条（节选）　在海洋牧场开发、建设和经营过程中，从事可能影响航行和公共设施安全的水上水下活动，应当遵守相关法律、法规的规定。
规定要求核对
-/
def check_ffb29b320ede_26 : Rule := ⟨.provisions, "在海洋牧场开发、建设和经营过程中，从事可能影响航行和公共设施安全的水上水下活动，", "遵守", "相关法律、法规的规定", []⟩
theorem rule_ffb29b320ede_26 (e : Evidence) :
    review check_ffb29b320ede_26 e = .unmet ↔ gap check_ffb29b320ede_26 e :=
  gap_iff check_ffb29b320ede_26 e
example : tests check_ffb29b320ede_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十二条（节选）　城市已建区域在开展城市更新、道路改扩建、水环境综合治理以及工业园区、企业厂区、老旧小区改造等工作时，应当遵循因地制宜、施工简便、经济实用的原则，
并列原则核对
-/
def check_4d56495935c9_12 : Rule := ⟨.principles, "城市已建区域在开展城市更新、道路改扩建、水环境综合治理以及工业园区、企业厂区、老旧小区改造等工作时，", "遵循", "因地制宜", ["施工简便", "经济实用"]⟩
theorem rule_4d56495935c9_12 (e : Evidence) :
    review check_4d56495935c9_12 e = .unmet ↔ gap check_4d56495935c9_12 e :=
  gap_iff check_4d56495935c9_12 e
example : tests check_4d56495935c9_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十条（节选）　既有建筑的外墙保温系统改造应当符合现行国家工程建设消防技术标准。
标准规范核对
-/
def check_7e65bc0b89c6_30 : Rule := ⟨.technical, "既有建筑的外墙保温系统改造", "符合", "现行国家工程建设消防技术标准", []⟩
theorem rule_7e65bc0b89c6_30 (e : Evidence) :
    review check_7e65bc0b89c6_30 e = .unmet ↔ gap check_7e65bc0b89c6_30 e :=
  gap_iff check_7e65bc0b89c6_30 e
example : tests check_7e65bc0b89c6_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十二条（节选）　用于居住的出租房屋应当符合消防安全要求，
规定要求核对
-/
def check_7e65bc0b89c6_32 : Rule := ⟨.provisions, "用于居住的出租房屋", "符合", "消防安全要求", []⟩
theorem rule_7e65bc0b89c6_32 (e : Evidence) :
    review check_7e65bc0b89c6_32 e = .unmet ↔ gap check_7e65bc0b89c6_32 e :=
  gap_iff check_7e65bc0b89c6_32 e
example : tests check_7e65bc0b89c6_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第二十一条（节选）　既有多层住宅增设电梯应当遵循业主自愿、充分协商、政府指导、确保安全的原则，
并列原则核对
-/
def check_979647aa11db_21 : Rule := ⟨.principles, "既有多层住宅增设电梯", "遵循", "业主自愿", ["充分协商", "政府指导", "确保安全"]⟩
theorem rule_979647aa11db_21 (e : Evidence) :
    review check_979647aa11db_21 e = .unmet ↔ gap check_979647aa11db_21 e :=
  gap_iff check_979647aa11db_21 e
example : tests check_979647aa11db_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第十四条（节选）　既有建筑增设电梯应当符合规划、建设、安全、消防等法律法规、技术规范以及相关标准要求。
规定要求核对
-/
def check_fc4a37c559f5_14 : Rule := ⟨.provisions, "既有建筑增设电梯", "符合", "规划、建设、安全、消防等法律法规、技术规范以及相关标准要求", []⟩
theorem rule_fc4a37c559f5_14 (e : Evidence) :
    review check_fc4a37c559f5_14 e = .unmet ↔ gap check_fc4a37c559f5_14 e :=
  gap_iff check_fc4a37c559f5_14 e
example : tests check_fc4a37c559f5_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第二十三条（节选）　剧毒、高毒农药的运输、仓储应当遵守国家、省有关规定。
规定要求核对
-/
def check_0f345feee653_23 : Rule := ⟨.provisions, "剧毒、高毒农药的运输、仓储", "遵守", "国家、省有关规定", []⟩
theorem rule_0f345feee653_23 (e : Evidence) :
    review check_0f345feee653_23 e = .unmet ↔ gap check_0f345feee653_23 e :=
  gap_iff check_0f345feee653_23 e
example : tests check_0f345feee653_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十条（节选）　红色文化资源的修缮、修复，应当遵循尊重原貌、最小干预的原则。
并列原则核对
-/
def check_0aed0c475d80_20 : Rule := ⟨.principles, "红色文化资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_0aed0c475d80_20 (e : Evidence) :
    review check_0aed0c475d80_20 e = .unmet ↔ gap check_0aed0c475d80_20 e :=
  gap_iff check_0aed0c475d80_20 e
example : tests check_0aed0c475d80_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第十六条（节选）　快递、外卖配送车辆驾驶人应当遵守道路交通安全法律、法规的规定，
规定要求核对
-/
def check_3b38080ff161_16 : Rule := ⟨.provisions, "快递、外卖配送车辆驾驶人", "遵守", "道路交通安全法律、法规的规定", []⟩
theorem rule_3b38080ff161_16 (e : Evidence) :
    review check_3b38080ff161_16 e = .unmet ↔ gap check_3b38080ff161_16 e :=
  gap_iff check_3b38080ff161_16 e
example : tests check_3b38080ff161_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第四条（节选）　青州古城的保护，应当遵循科学规划、保护优先、严格管理、合理利用的原则。
并列原则核对
-/
def check_b4d17d614b45_4 : Rule := ⟨.principles, "青州古城的保护，", "遵循", "科学规划", ["保护优先", "严格管理", "合理利用"]⟩
theorem rule_b4d17d614b45_4 (e : Evidence) :
    review check_b4d17d614b45_4 e = .unmet ↔ gap check_b4d17d614b45_4 e :=
  gap_iff check_b4d17d614b45_4 e
example : tests check_b4d17d614b45_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
