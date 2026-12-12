import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第十九条（节选）　农田防护林更新采伐应当坚持依法采伐、功能不减、适时更新、体系稳定的原则。
并列原则核对
-/
def check_e13c6e9a5fe4_19 : Rule := ⟨.principles, "农田防护林更新采伐", "坚持", "依法采伐", ["功能不减", "适时更新", "体系稳定"]⟩
theorem rule_e13c6e9a5fe4_19 (e : Evidence) :
    review check_e13c6e9a5fe4_19 e = .unmet ↔ gap check_e13c6e9a5fe4_19 e :=
  gap_iff check_e13c6e9a5fe4_19 e
example : tests check_e13c6e9a5fe4_19 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第四条（节选）　建筑垃圾处置应当遵循减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
并列原则核对
-/
def check_331d1c6e4aec_4 : Rule := ⟨.principles, "建筑垃圾处置", "遵循", "减量化", ["资源化", "无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_331d1c6e4aec_4 (e : Evidence) :
    review check_331d1c6e4aec_4 e = .unmet ↔ gap check_331d1c6e4aec_4 e :=
  gap_iff check_331d1c6e4aec_4 e
example : tests check_331d1c6e4aec_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第三十三条（节选）　建筑垃圾再生利用企业生产的再生利用产品应当符合国家标准、行业标准，
标准规范核对
-/
def check_331d1c6e4aec_33 : Rule := ⟨.technical, "建筑垃圾再生利用企业生产的再生利用产品", "符合", "国家标准、行业标准", []⟩
theorem rule_331d1c6e4aec_33 (e : Evidence) :
    review check_331d1c6e4aec_33 e = .unmet ↔ gap check_331d1c6e4aec_33 e :=
  gap_iff check_331d1c6e4aec_33 e
example : tests check_331d1c6e4aec_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第十一条（节选）　在本市生产、销售的电动自行车应当符合国家安全技术标准，
标准规范核对
-/
def check_dd769864939c_11 : Rule := ⟨.technical, "在本市生产、销售的电动自行车", "符合", "国家安全技术标准", []⟩
theorem rule_dd769864939c_11 (e : Evidence) :
    review check_dd769864939c_11 e = .unmet ↔ gap check_dd769864939c_11 e :=
  gap_iff check_dd769864939c_11 e
example : tests check_dd769864939c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第六条（节选）　锁阳城遗址的保护、管理和利用等各类专项规划，应当符合锁阳城遗址保护总体规划；
规划方案核对
-/
def check_a9636c9b0856_6 : Rule := ⟨.planning, "锁阳城遗址的保护、管理和利用等各类专项规划，", "符合", "锁阳城遗址保护总体规划", []⟩
theorem rule_a9636c9b0856_6 (e : Evidence) :
    review check_a9636c9b0856_6 e = .unmet ↔ gap check_a9636c9b0856_6 e :=
  gap_iff check_a9636c9b0856_6 e
example : tests check_a9636c9b0856_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第三条（节选）　饮用水水源地保护应当遵循科学规划、保护优先、综合治理、防治结合、属地管理、确保安全的原则。
并列原则核对
-/
def check_0d34ae0a35ec_3 : Rule := ⟨.principles, "饮用水水源地保护", "遵循", "科学规划", ["保护优先", "综合治理", "防治结合", "属地管理", "确保安全"]⟩
theorem rule_0d34ae0a35ec_3 (e : Evidence) :
    review check_0d34ae0a35ec_3 e = .unmet ↔ gap check_0d34ae0a35ec_3 e :=
  gap_iff check_0d34ae0a35ec_3 e
example : tests check_0d34ae0a35ec_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
