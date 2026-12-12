import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十五条（节选）　在历史文化名城、名村内从事建设活动，应当符合历史文化名城、名村保护规划的要求。
规划方案核对
-/
def check_982e49a788dd_15 : Rule := ⟨.planning, "在历史文化名城、名村内从事建设活动，", "符合", "历史文化名城、名村保护规划的要求", []⟩
theorem rule_982e49a788dd_15 (e : Evidence) :
    review check_982e49a788dd_15 e = .unmet ↔ gap check_982e49a788dd_15 e :=
  gap_iff check_982e49a788dd_15 e
example : tests check_982e49a788dd_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第三条（节选）　城市供热应当遵循统一规划、分级负责、协调发展、节能环保、保障安全、规范服务的原则。
并列原则核对
-/
def check_6b3f4aedbbce_3 : Rule := ⟨.principles, "城市供热", "遵循", "统一规划", ["分级负责", "协调发展", "节能环保", "保障安全", "规范服务"]⟩
theorem rule_6b3f4aedbbce_3 (e : Evidence) :
    review check_6b3f4aedbbce_3 e = .unmet ↔ gap check_6b3f4aedbbce_3 e :=
  gap_iff check_6b3f4aedbbce_3 e
example : tests check_6b3f4aedbbce_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十条（节选）　新建、改建、扩建城市供热工程，应当符合城市供热专项规划，
规划方案核对
-/
def check_6b3f4aedbbce_10 : Rule := ⟨.planning, "新建、改建、扩建城市供热工程，", "符合", "城市供热专项规划", []⟩
theorem rule_6b3f4aedbbce_10 (e : Evidence) :
    review check_6b3f4aedbbce_10 e = .unmet ↔ gap check_6b3f4aedbbce_10 e :=
  gap_iff check_6b3f4aedbbce_10 e
example : tests check_6b3f4aedbbce_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第三条（节选）　城市更新工作应当遵循政府统筹、规划引领、市场运作、法治保障、绿色低碳、节水优先、稳妥推进的原则，
并列原则核对
-/
def check_cf8fad24ff9a_3 : Rule := ⟨.principles, "城市更新工作", "遵循", "政府统筹", ["规划引领", "市场运作", "法治保障", "绿色低碳", "节水优先", "稳妥推进"]⟩
theorem rule_cf8fad24ff9a_3 (e : Evidence) :
    review check_cf8fad24ff9a_3 e = .unmet ↔ gap check_cf8fad24ff9a_3 e :=
  gap_iff check_cf8fad24ff9a_3 e
example : tests check_cf8fad24ff9a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十一条（节选）　实施城中村更新改造，应当遵循政府主导、连片改造、合理补偿、安置先行、稳妥有序的原则。
并列原则核对
-/
def check_cf8fad24ff9a_21 : Rule := ⟨.principles, "实施城中村更新改造，", "遵循", "政府主导", ["连片改造", "合理补偿", "安置先行", "稳妥有序"]⟩
theorem rule_cf8fad24ff9a_21 (e : Evidence) :
    review check_cf8fad24ff9a_21 e = .unmet ↔ gap check_cf8fad24ff9a_21 e :=
  gap_iff check_cf8fad24ff9a_21 e
example : tests check_cf8fad24ff9a_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第十二条（节选）　在戈壁区域进行工程建设、旅游开发、生产经营活动，应当符合戈壁生态环境保护规划。
规划方案核对
-/
def check_5fe796f193c5_12 : Rule := ⟨.planning, "在戈壁区域进行工程建设、旅游开发、生产经营活动，", "符合", "戈壁生态环境保护规划", []⟩
theorem rule_5fe796f193c5_12 (e : Evidence) :
    review check_5fe796f193c5_12 e = .unmet ↔ gap check_5fe796f193c5_12 e :=
  gap_iff check_5fe796f193c5_12 e
example : tests check_5fe796f193c5_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第三条（节选）　经营主体政务服务工作应当遵循依法规范、公开透明、诚实守信、便捷高效的原则，
并列原则核对
-/
def check_b0f68332bc60_3 : Rule := ⟨.principles, "经营主体政务服务工作", "遵循", "依法规范", ["公开透明", "诚实守信", "便捷高效"]⟩
theorem rule_b0f68332bc60_3 (e : Evidence) :
    review check_b0f68332bc60_3 e = .unmet ↔ gap check_b0f68332bc60_3 e :=
  gap_iff check_b0f68332bc60_3 e
example : tests check_b0f68332bc60_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第七条（节选）　政务服务中心、便民服务中心（站）场地、设施、运行等应当符合国家、自治区有关标准和规范。
规定要求核对
-/
def check_b0f68332bc60_7 : Rule := ⟨.provisions, "政务服务中心、便民服务中心（站）场地、设施、运行等", "符合", "国家、自治区有关标准和规范", []⟩
theorem rule_b0f68332bc60_7 (e : Evidence) :
    review check_b0f68332bc60_7 e = .unmet ↔ gap check_b0f68332bc60_7 e :=
  gap_iff check_b0f68332bc60_7 e
example : tests check_b0f68332bc60_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第八条（节选）　湿地公园保护、建设、管理和利用应当符合湿地公园总体规划。
规划方案核对
-/
def check_593cb5228a2f_8 : Rule := ⟨.planning, "湿地公园保护、建设、管理和利用", "符合", "湿地公园总体规划", []⟩
theorem rule_593cb5228a2f_8 (e : Evidence) :
    review check_593cb5228a2f_8 e = .unmet ↔ gap check_593cb5228a2f_8 e :=
  gap_iff check_593cb5228a2f_8 e
example : tests check_593cb5228a2f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第十九条（节选）　举办大型群众性活动，应当遵守有关法律法规。
规定要求核对
-/
def check_593cb5228a2f_19 : Rule := ⟨.provisions, "举办大型群众性活动，", "遵守", "有关法律法规", []⟩
theorem rule_593cb5228a2f_19 (e : Evidence) :
    review check_593cb5228a2f_19 e = .unmet ↔ gap check_593cb5228a2f_19 e :=
  gap_iff check_593cb5228a2f_19 e
example : tests check_593cb5228a2f_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
