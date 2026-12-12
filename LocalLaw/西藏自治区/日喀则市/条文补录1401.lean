import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第三条（节选）　制定、实施和修改城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_0ad143170747_3 : Rule := ⟨.principles, "制定、实施和修改城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_0ad143170747_3 (e : Evidence) :
    review check_0ad143170747_3 e = .unmet ↔ gap check_0ad143170747_3 e :=
  gap_iff check_0ad143170747_3 e
example : tests check_0ad143170747_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第十一条（节选）　编制和实施城乡规划，应当符合法律、法规以及国家、自治区标准技术规范。
标准规范核对
-/
def check_0ad143170747_11 : Rule := ⟨.technical, "编制和实施城乡规划，", "符合", "法律、法规以及国家、自治区标准技术规范", []⟩
theorem rule_0ad143170747_11 (e : Evidence) :
    review check_0ad143170747_11 e = .unmet ↔ gap check_0ad143170747_11 e :=
  gap_iff check_0ad143170747_11 e
example : tests check_0ad143170747_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第十五条（节选）　修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_0ad143170747_15 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_0ad143170747_15 (e : Evidence) :
    review check_0ad143170747_15 e = .unmet ↔ gap check_0ad143170747_15 e :=
  gap_iff check_0ad143170747_15 e
example : tests check_0ad143170747_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第二十条（节选）　城市、乡（镇）的新区开发与旧城区改建，应当符合城市、乡（镇）的总体规划和控制性详细规划。
规划方案核对
-/
def check_0ad143170747_20 : Rule := ⟨.planning, "城市、乡（镇）的新区开发与旧城区改建，", "符合", "城市、乡（镇）的总体规划和控制性详细规划", []⟩
theorem rule_0ad143170747_20 (e : Evidence) :
    review check_0ad143170747_20 e = .unmet ↔ gap check_0ad143170747_20 e :=
  gap_iff check_0ad143170747_20 e
example : tests check_0ad143170747_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第十三条（节选）　建设生活垃圾处理设施、场所，应当符合国家规定的环境保护和环境卫生标准，
标准规范核对
-/
def check_1dd3474418d0_13 : Rule := ⟨.technical, "建设生活垃圾处理设施、场所，", "符合", "国家规定的环境保护和环境卫生标准", []⟩
theorem rule_1dd3474418d0_13 (e : Evidence) :
    review check_1dd3474418d0_13 e = .unmet ↔ gap check_1dd3474418d0_13 e :=
  gap_iff check_1dd3474418d0_13 e
example : tests check_1dd3474418d0_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第四十三条（节选）　油烟排风管道设置应当符合相关行业标准，
标准规范核对
-/
def check_1dd3474418d0_43 : Rule := ⟨.technical, "油烟排风管道设置", "符合", "相关行业标准", []⟩
theorem rule_1dd3474418d0_43 (e : Evidence) :
    review check_1dd3474418d0_43 e = .unmet ↔ gap check_1dd3474418d0_43 e :=
  gap_iff check_1dd3474418d0_43 e
example : tests check_1dd3474418d0_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第九条（节选）　城镇供水工程使用的设备、管材和器具，应当符合国家标准。
标准规范核对
-/
def check_ce05725505c1_9 : Rule := ⟨.technical, "城镇供水工程使用的设备、管材和器具，", "符合", "国家标准", []⟩
theorem rule_ce05725505c1_9 (e : Evidence) :
    review check_ce05725505c1_9 e = .unmet ↔ gap check_ce05725505c1_9 e :=
  gap_iff check_ce05725505c1_9 e
example : tests check_ce05725505c1_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第四条（节选）　河道采砂应当遵循生态优先、科学规划、严格控制、规范开采、确保安全、依法监管的原则。
并列原则核对
-/
def check_014df20eb905_4 : Rule := ⟨.principles, "河道采砂", "遵循", "生态优先", ["科学规划", "严格控制", "规范开采", "确保安全", "依法监管"]⟩
theorem rule_014df20eb905_4 (e : Evidence) :
    review check_014df20eb905_4 e = .unmet ↔ gap check_014df20eb905_4 e :=
  gap_iff check_014df20eb905_4 e
example : tests check_014df20eb905_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第四条（节选）　物业管理应当遵循公开、公平、公正、诚信的原则，
并列原则核对
-/
def check_b6f896f333dd_4 : Rule := ⟨.principles, "物业管理", "遵循", "公开", ["公平", "公正", "诚信"]⟩
theorem rule_b6f896f333dd_4 (e : Evidence) :
    review check_b6f896f333dd_4 e = .unmet ↔ gap check_b6f896f333dd_4 e :=
  gap_iff check_b6f896f333dd_4 e
example : tests check_b6f896f333dd_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十七条（节选）　物业服务区域的划分，应当符合法律法规的规定，
规定要求核对
-/
def check_b6f896f333dd_17 : Rule := ⟨.provisions, "物业服务区域的划分，", "符合", "法律法规的规定", []⟩
theorem rule_b6f896f333dd_17 (e : Evidence) :
    review check_b6f896f333dd_17 e = .unmet ↔ gap check_b6f896f333dd_17 e :=
  gap_iff check_b6f896f333dd_17 e
example : tests check_b6f896f333dd_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十九条（节选）　物业服务区域内的通信、消防、电梯、文化体育、环卫、邮政、社区服务等附属设施设备的配置应当符合国家技术标准和专业技术规范。
标准规范核对
-/
def check_b6f896f333dd_19 : Rule := ⟨.technical, "物业服务区域内的通信、消防、电梯、文化体育、环卫、邮政、社区服务等附属设施设备的配置", "符合", "国家技术标准和专业技术规范", []⟩
theorem rule_b6f896f333dd_19 (e : Evidence) :
    review check_b6f896f333dd_19 e = .unmet ↔ gap check_b6f896f333dd_19 e :=
  gap_iff check_b6f896f333dd_19 e
example : tests check_b6f896f333dd_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十二条（节选）　雅鲁藏布江水资源开发利用应当符合水资源保护规划，
规划方案核对
-/
def check_9b3688ca4533_12 : Rule := ⟨.planning, "雅鲁藏布江水资源开发利用", "符合", "水资源保护规划", []⟩
theorem rule_9b3688ca4533_12 (e : Evidence) :
    review check_9b3688ca4533_12 e = .unmet ↔ gap check_9b3688ca4533_12 e :=
  gap_iff check_9b3688ca4533_12 e
example : tests check_9b3688ca4533_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
