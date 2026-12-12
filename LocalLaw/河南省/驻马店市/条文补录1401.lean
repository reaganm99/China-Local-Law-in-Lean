import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十六条（节选）　中小学校、幼儿园建设应当符合国家、省规定的设计、建设标准。
标准规范核对
-/
def check_2e9d104412a2_26 : Rule := ⟨.technical, "中小学校、幼儿园建设", "符合", "国家、省规定的设计、建设标准", []⟩
theorem rule_2e9d104412a2_26 (e : Evidence) :
    review check_2e9d104412a2_26 e = .unmet ↔ gap check_2e9d104412a2_26 e :=
  gap_iff check_2e9d104412a2_26 e
example : tests check_2e9d104412a2_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第十八条（节选）　供餐单位采购食品及原料应当遵循安全、健康、符合营养需要的原则，
并列原则核对
-/
def check_1074fba9df06_18 : Rule := ⟨.principles, "供餐单位采购食品及原料", "遵循", "安全", ["健康", "符合营养需要"]⟩
theorem rule_1074fba9df06_18 (e : Evidence) :
    review check_1074fba9df06_18 e = .unmet ↔ gap check_1074fba9df06_18 e :=
  gap_iff check_1074fba9df06_18 e
example : tests check_1074fba9df06_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第二十二条（节选）　供餐单位用水应当符合国家规定的生活饮用水卫生标准。
标准规范核对
-/
def check_1074fba9df06_22 : Rule := ⟨.technical, "供餐单位用水", "符合", "国家规定的生活饮用水卫生标准", []⟩
theorem rule_1074fba9df06_22 (e : Evidence) :
    review check_1074fba9df06_22 e = .unmet ↔ gap check_1074fba9df06_22 e :=
  gap_iff check_1074fba9df06_22 e
example : tests check_1074fba9df06_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化、便利化的原则，
并列原则核对
-/
def check_d031c4f9c2b2_3 : Rule := ⟨.principles, "优化营商环境", "坚持", "市场化", ["法治化", "国际化", "便利化"]⟩
theorem rule_d031c4f9c2b2_3 (e : Evidence) :
    review check_d031c4f9c2b2_3 e = .unmet ↔ gap check_d031c4f9c2b2_3 e :=
  gap_iff check_d031c4f9c2b2_3 e
example : tests check_d031c4f9c2b2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三条（节选）　城市供水应当遵循合理开发、综合利用、保障民生、节约用水的原则，
并列原则核对
-/
def check_065526bfbc6a_3 : Rule := ⟨.principles, "城市供水", "遵循", "合理开发", ["综合利用", "保障民生", "节约用水"]⟩
theorem rule_065526bfbc6a_3 (e : Evidence) :
    review check_065526bfbc6a_3 e = .unmet ↔ gap check_065526bfbc6a_3 e :=
  gap_iff check_065526bfbc6a_3 e
example : tests check_065526bfbc6a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十六条（节选）　城市供水工程建设使用的设备、管材、配件等，应当符合有关质量、卫生标准和技术规范。
标准规范核对
-/
def check_065526bfbc6a_16 : Rule := ⟨.technical, "城市供水工程建设使用的设备、管材、配件等，", "符合", "有关质量、卫生标准和技术规范", []⟩
theorem rule_065526bfbc6a_16 (e : Evidence) :
    review check_065526bfbc6a_16 e = .unmet ↔ gap check_065526bfbc6a_16 e :=
  gap_iff check_065526bfbc6a_16 e
example : tests check_065526bfbc6a_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第二十四条（节选）　城市供水的水质应当符合国家规定的标准。
标准规范核对
-/
def check_065526bfbc6a_24 : Rule := ⟨.technical, "城市供水的水质", "符合", "国家规定的标准", []⟩
theorem rule_065526bfbc6a_24 (e : Evidence) :
    review check_065526bfbc6a_24 e = .unmet ↔ gap check_065526bfbc6a_24 e :=
  gap_iff check_065526bfbc6a_24 e
example : tests check_065526bfbc6a_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第二十八条（节选）　城市供水设施应当符合保障水质安全的要求。
规定要求核对
-/
def check_065526bfbc6a_28 : Rule := ⟨.provisions, "城市供水设施", "符合", "保障水质安全的要求", []⟩
theorem rule_065526bfbc6a_28 (e : Evidence) :
    review check_065526bfbc6a_28 e = .unmet ↔ gap check_065526bfbc6a_28 e :=
  gap_iff check_065526bfbc6a_28 e
example : tests check_065526bfbc6a_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第三条（节选）　城市公共汽车客运应当坚持政府主导、统筹规划、优先发展、绿色环保、安全便捷、服务公众的原则。
并列原则核对
-/
def check_a33f5a33cc2b_3 : Rule := ⟨.principles, "城市公共汽车客运", "坚持", "政府主导", ["统筹规划", "优先发展", "绿色环保", "安全便捷", "服务公众"]⟩
theorem rule_a33f5a33cc2b_3 (e : Evidence) :
    review check_a33f5a33cc2b_3 e = .unmet ↔ gap check_a33f5a33cc2b_3 e :=
  gap_iff check_a33f5a33cc2b_3 e
example : tests check_a33f5a33cc2b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第三十六条（节选）　城市照明设施应当符合国家安全、节能和环保规定，
规定要求核对
-/
def check_6bfc63f50cca_36 : Rule := ⟨.provisions, "城市照明设施", "符合", "国家安全、节能和环保规定", []⟩
theorem rule_6bfc63f50cca_36 (e : Evidence) :
    review check_6bfc63f50cca_36 e = .unmet ↔ gap check_6bfc63f50cca_36 e :=
  gap_iff check_6bfc63f50cca_36 e
example : tests check_6bfc63f50cca_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第三条（节选）　燃气工作应当遵循规划先行、城乡统筹、安全高效、规范服务、权责分明、损害担责的原则。
并列原则核对
-/
def check_7a125f218c58_3 : Rule := ⟨.principles, "燃气工作", "遵循", "规划先行", ["城乡统筹", "安全高效", "规范服务", "权责分明", "损害担责"]⟩
theorem rule_7a125f218c58_3 (e : Evidence) :
    review check_7a125f218c58_3 e = .unmet ↔ gap check_7a125f218c58_3 e :=
  gap_iff check_7a125f218c58_3 e
example : tests check_7a125f218c58_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第十三条（节选）　加装电梯的方案设计应当符合规划、建设、安全、消防等方面的法律、法规以及技术规范、标准的规定。
规定要求核对
-/
def check_a070b3695fb3_13 : Rule := ⟨.provisions, "加装电梯的方案设计", "符合", "规划、建设、安全、消防等方面的法律、法规以及技术规范、标准的规定", []⟩
theorem rule_a070b3695fb3_13 (e : Evidence) :
    review check_a070b3695fb3_13 e = .unmet ↔ gap check_a070b3695fb3_13 e :=
  gap_iff check_a070b3695fb3_13 e
example : tests check_a070b3695fb3_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
