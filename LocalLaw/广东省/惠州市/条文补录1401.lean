import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第六条（节选）　电网专项规划应当遵循国土空间总体规划，
规划方案核对
-/
def check_8f5ab9f310b9_6 : Rule := ⟨.planning, "电网专项规划", "遵循", "国土空间总体规划", []⟩
theorem rule_8f5ab9f310b9_6 (e : Evidence) :
    review check_8f5ab9f310b9_6 e = .unmet ↔ gap check_8f5ab9f310b9_6 e :=
  gap_iff check_8f5ab9f310b9_6 e
example : tests check_8f5ab9f310b9_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第十二条（节选）　安全标志应当符合设置标准，
标准规范核对
-/
def check_8f5ab9f310b9_12 : Rule := ⟨.technical, "安全标志", "符合", "设置标准", []⟩
theorem rule_8f5ab9f310b9_12 (e : Evidence) :
    review check_8f5ab9f310b9_12 e = .unmet ↔ gap check_8f5ab9f310b9_12 e :=
  gap_iff check_8f5ab9f310b9_12 e
example : tests check_8f5ab9f310b9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第三条（节选）　历史文化名城的保护应当遵循科学规划、严格保护、分类管理、合理利用的原则，
并列原则核对
-/
def check_635bac02ae35_3 : Rule := ⟨.principles, "历史文化名城的保护", "遵循", "科学规划", ["严格保护", "分类管理", "合理利用"]⟩
theorem rule_635bac02ae35_3 (e : Evidence) :
    review check_635bac02ae35_3 e = .unmet ↔ gap check_635bac02ae35_3 e :=
  gap_iff check_635bac02ae35_3 e
example : tests check_635bac02ae35_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第十一条（节选）　罗浮山风景名胜区及其外围保护地带内的城乡建设和发展应当符合风景名胜区规划要求，
规划方案核对
-/
def check_2f0eb137315d_11 : Rule := ⟨.planning, "罗浮山风景名胜区及其外围保护地带内的城乡建设和发展", "符合", "风景名胜区规划要求", []⟩
theorem rule_2f0eb137315d_11 (e : Evidence) :
    review check_2f0eb137315d_11 e = .unmet ↔ gap check_2f0eb137315d_11 e :=
  gap_iff check_2f0eb137315d_11 e
example : tests check_2f0eb137315d_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第二十七条（节选）　罗浮山风景名胜区内宗教活动场所的管理和宗教活动的开展，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_2f0eb137315d_27 : Rule := ⟨.provisions, "罗浮山风景名胜区内宗教活动场所的管理和宗教活动的开展，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_2f0eb137315d_27 (e : Evidence) :
    review check_2f0eb137315d_27 e = .unmet ↔ gap check_2f0eb137315d_27 e :=
  gap_iff check_2f0eb137315d_27 e
example : tests check_2f0eb137315d_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第九条（节选）　惠州西湖风景名胜区总体规划的编制应当坚持保护优先、开发服从保护的原则，
并列原则核对
-/
def check_ac2da1bd71ad_9 : Rule := ⟨.principles, "惠州西湖风景名胜区总体规划的编制", "坚持", "保护优先", ["开发服从保护"]⟩
theorem rule_ac2da1bd71ad_9 (e : Evidence) :
    review check_ac2da1bd71ad_9 e = .unmet ↔ gap check_ac2da1bd71ad_9 e :=
  gap_iff check_ac2da1bd71ad_9 e
example : tests check_ac2da1bd71ad_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第十条（节选）　惠州西湖风景名胜区详细规划应当符合风景名胜区总体规划，
规划方案核对
-/
def check_ac2da1bd71ad_10 : Rule := ⟨.planning, "惠州西湖风景名胜区详细规划", "符合", "风景名胜区总体规划", []⟩
theorem rule_ac2da1bd71ad_10 (e : Evidence) :
    review check_ac2da1bd71ad_10 e = .unmet ↔ gap check_ac2da1bd71ad_10 e :=
  gap_iff check_ac2da1bd71ad_10 e
example : tests check_ac2da1bd71ad_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
