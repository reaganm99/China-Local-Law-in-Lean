import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十条（节选）　新建民用建筑应当符合建筑节能强制性标准。
标准规范核对
-/
def check_48a761f06ac4_10 : Rule := ⟨.technical, "新建民用建筑", "符合", "建筑节能强制性标准", []⟩
theorem rule_48a761f06ac4_10 (e : Evidence) :
    review check_48a761f06ac4_10 e = .unmet ↔ gap check_48a761f06ac4_10 e :=
  gap_iff check_48a761f06ac4_10 e
example : tests check_48a761f06ac4_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十五条（节选）　对特定区域的保护、利用和管理，应当符合法律、法规和特定区域规划的要求。
规划方案核对
-/
def check_d85671a16a8c_15 : Rule := ⟨.planning, "对特定区域的保护、利用和管理，", "符合", "法律、法规和特定区域规划的要求", []⟩
theorem rule_d85671a16a8c_15 (e : Evidence) :
    review check_d85671a16a8c_15 e = .unmet ↔ gap check_d85671a16a8c_15 e :=
  gap_iff check_d85671a16a8c_15 e
example : tests check_d85671a16a8c_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第十四条（节选）　城镇建（构）筑物、市政公用设施、环卫设施、园林绿化、广告标识、公共场所以及其他场所、设施，应当符合城镇容貌标准。
标准规范核对
-/
def check_0321c164980a_14 : Rule := ⟨.technical, "城镇建（构）筑物、市政公用设施、环卫设施、园林绿化、广告标识、公共场所以及其他场所、设施，", "符合", "城镇容貌标准", []⟩
theorem rule_0321c164980a_14 (e : Evidence) :
    review check_0321c164980a_14 e = .unmet ↔ gap check_0321c164980a_14 e :=
  gap_iff check_0321c164980a_14 e
example : tests check_0321c164980a_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第二十五条（节选）　在城镇中设置中小型户外广告、门店招牌应当符合户外广告设置规划和管理规定。
规定要求核对
-/
def check_0321c164980a_25 : Rule := ⟨.provisions, "在城镇中设置中小型户外广告、门店招牌", "符合", "户外广告设置规划和管理规定", []⟩
theorem rule_0321c164980a_25 (e : Evidence) :
    review check_0321c164980a_25 e = .unmet ↔ gap check_0321c164980a_25 e :=
  gap_iff check_0321c164980a_25 e
example : tests check_0321c164980a_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三条（节选）　大气污染防治应当坚持生态优先、源头控制、防治结合、精准治理、科技支撑的原则。
并列原则核对
-/
def check_e9af02c37e22_3 : Rule := ⟨.principles, "大气污染防治", "坚持", "生态优先", ["源头控制", "防治结合", "精准治理", "科技支撑"]⟩
theorem rule_e9af02c37e22_3 (e : Evidence) :
    review check_e9af02c37e22_3 e = .unmet ↔ gap check_e9af02c37e22_3 e :=
  gap_iff check_e9af02c37e22_3 e
example : tests check_e9af02c37e22_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第三条（节选）　电力事业发展应当坚持统筹规划、安全高效、清洁低碳、适度超前、保障民生、服务便利的原则。
并列原则核对
-/
def check_a47a0798b4f2_3 : Rule := ⟨.principles, "电力事业发展", "坚持", "统筹规划", ["安全高效", "清洁低碳", "适度超前", "保障民生", "服务便利"]⟩
theorem rule_a47a0798b4f2_3 (e : Evidence) :
    review check_a47a0798b4f2_3 e = .unmet ↔ gap check_a47a0798b4f2_3 e :=
  gap_iff check_a47a0798b4f2_3 e
example : tests check_a47a0798b4f2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第三十六条（节选）　在发电厂、变电站、换流站上空和架空电力线路保护区内从事无人驾驶航空器飞行以及相关活动，应当遵守无人驾驶航空器飞行管理相关规定。
规定要求核对
-/
def check_a47a0798b4f2_36 : Rule := ⟨.provisions, "在发电厂、变电站、换流站上空和架空电力线路保护区内从事无人驾驶航空器飞行以及相关活动，", "遵守", "无人驾驶航空器飞行管理相关规定", []⟩
theorem rule_a47a0798b4f2_36 (e : Evidence) :
    review check_a47a0798b4f2_36 e = .unmet ↔ gap check_a47a0798b4f2_36 e :=
  gap_iff check_a47a0798b4f2_36 e
example : tests check_a47a0798b4f2_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十三条（节选）　保护责任人修缮红色文化物质资源保护单位，应当遵循不改变原状、最小干预的原则，
并列原则核对
-/
def check_8f262eb76525_23 : Rule := ⟨.principles, "保护责任人修缮红色文化物质资源保护单位，", "遵循", "不改变原状", ["最小干预"]⟩
theorem rule_8f262eb76525_23 (e : Evidence) :
    review check_8f262eb76525_23 e = .unmet ↔ gap check_8f262eb76525_23 e :=
  gap_iff check_8f262eb76525_23 e
example : tests check_8f262eb76525_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十六条（节选）　红色文化物质资源的利用应当符合红色文化物质资源保护专项规划，
规划方案核对
-/
def check_8f262eb76525_26 : Rule := ⟨.planning, "红色文化物质资源的利用", "符合", "红色文化物质资源保护专项规划", []⟩
theorem rule_8f262eb76525_26 (e : Evidence) :
    review check_8f262eb76525_26 e = .unmet ↔ gap check_8f262eb76525_26 e :=
  gap_iff check_8f262eb76525_26 e
example : tests check_8f262eb76525_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第五条（节选）　蒙山的保护应当遵循保护优先、科学规划、严格管理、永续利用的原则。
并列原则核对
-/
def check_211ac0401dbe_5 : Rule := ⟨.principles, "蒙山的保护", "遵循", "保护优先", ["科学规划", "严格管理", "永续利用"]⟩
theorem rule_211ac0401dbe_5 (e : Evidence) :
    review check_211ac0401dbe_5 e = .unmet ↔ gap check_211ac0401dbe_5 e :=
  gap_iff check_211ac0401dbe_5 e
example : tests check_211ac0401dbe_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十六条（节选）　蒙山保护范围内的建设项目，应当符合蒙山保护总体规划和蒙山风景名胜区规划的要求，
规划方案核对
-/
def check_211ac0401dbe_16 : Rule := ⟨.planning, "蒙山保护范围内的建设项目，", "符合", "蒙山保护总体规划和蒙山风景名胜区规划的要求", []⟩
theorem rule_211ac0401dbe_16 (e : Evidence) :
    review check_211ac0401dbe_16 e = .unmet ↔ gap check_211ac0401dbe_16 e :=
  gap_iff check_211ac0401dbe_16 e
example : tests check_211ac0401dbe_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
