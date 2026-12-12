import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第三条（节选）　历史文化街区和历史建筑的保护应当遵循科学规划、保护优先、严格管理、合理利用的原则，
并列原则核对
-/
def check_0e2108622560_3 : Rule := ⟨.principles, "历史文化街区和历史建筑的保护", "遵循", "科学规划", ["保护优先", "严格管理", "合理利用"]⟩
theorem rule_0e2108622560_3 (e : Evidence) :
    review check_0e2108622560_3 e = .unmet ↔ gap check_0e2108622560_3 e :=
  gap_iff check_0e2108622560_3 e
example : tests check_0e2108622560_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第十五条（节选）　历史文化街区建设控制地带内的新建建筑物、构筑物，应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_0e2108622560_15 : Rule := ⟨.provisions, "历史文化街区建设控制地带内的新建建筑物、构筑物，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_0e2108622560_15 (e : Evidence) :
    review check_0e2108622560_15 e = .unmet ↔ gap check_0e2108622560_15 e :=
  gap_iff check_0e2108622560_15 e
example : tests check_0e2108622560_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第三十二条（节选）　利用历史文化街区和历史建筑应当坚持科学、合理和可持续发展的原则，
并列原则核对
-/
def check_0e2108622560_32 : Rule := ⟨.principles, "利用历史文化街区和历史建筑", "坚持", "科学", ["合理和可持续发展"]⟩
theorem rule_0e2108622560_32 (e : Evidence) :
    review check_0e2108622560_32 e = .unmet ↔ gap check_0e2108622560_32 e :=
  gap_iff check_0e2108622560_32 e
example : tests check_0e2108622560_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第十六条（节选）　城市建筑物、构筑物、道路、园林绿化、公共设施、广告标识、公共场所、城市水域、居住区等的容貌建设与管理，应当符合本市的城市容貌标准。
标准规范核对
-/
def check_d5a316941c3b_16 : Rule := ⟨.technical, "城市建筑物、构筑物、道路、园林绿化、公共设施、广告标识、公共场所、城市水域、居住区等的容貌建设与管理，", "符合", "本市的城市容貌标准", []⟩
theorem rule_d5a316941c3b_16 (e : Evidence) :
    review check_d5a316941c3b_16 e = .unmet ↔ gap check_d5a316941c3b_16 e :=
  gap_iff check_d5a316941c3b_16 e
example : tests check_d5a316941c3b_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第十九条（节选）　建筑外立面责任人应当遵守城市容貌标准和建筑外立面管理规定，
规定要求核对
-/
def check_46c3ea00d35f_19 : Rule := ⟨.provisions, "建筑外立面责任人", "遵守", "城市容貌标准和建筑外立面管理规定", []⟩
theorem rule_46c3ea00d35f_19 (e : Evidence) :
    review check_46c3ea00d35f_19 e = .unmet ↔ gap check_46c3ea00d35f_19 e :=
  gap_iff check_46c3ea00d35f_19 e
example : tests check_46c3ea00d35f_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二十六条（节选）　设置临时性户外广告设施，应当符合城市容貌标准和安全要求，
规定要求核对
-/
def check_4b2525276af1_26 : Rule := ⟨.provisions, "设置临时性户外广告设施，", "符合", "城市容貌标准和安全要求", []⟩
theorem rule_4b2525276af1_26 (e : Evidence) :
    review check_4b2525276af1_26 e = .unmet ↔ gap check_4b2525276af1_26 e :=
  gap_iff check_4b2525276af1_26 e
example : tests check_4b2525276af1_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第二十二条（节选）　海丝史迹的利用应当符合海丝史迹保护规划，
规划方案核对
-/
def check_a943fb54a33d_22 : Rule := ⟨.planning, "海丝史迹的利用", "符合", "海丝史迹保护规划", []⟩
theorem rule_a943fb54a33d_22 (e : Evidence) :
    review check_a943fb54a33d_22 e = .unmet ↔ gap check_a943fb54a33d_22 e :=
  gap_iff check_a943fb54a33d_22 e
example : tests check_a943fb54a33d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第四条（节选）　门楼号牌管理应当遵循规范管理、方便群众、尊重历史、相对稳定的原则。
并列原则核对
-/
def check_27c11633c76a_4 : Rule := ⟨.principles, "门楼号牌管理", "遵循", "规范管理", ["方便群众", "尊重历史", "相对稳定"]⟩
theorem rule_27c11633c76a_4 (e : Evidence) :
    review check_27c11633c76a_4 e = .unmet ↔ gap check_27c11633c76a_4 e :=
  gap_iff check_27c11633c76a_4 e
example : tests check_27c11633c76a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
