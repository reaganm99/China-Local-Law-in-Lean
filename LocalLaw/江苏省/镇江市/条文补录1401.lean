import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第七条（节选）　农村公路规划应当符合国民经济和社会发展规划、城乡规划、土地利用总体规划、生态环境保护规划，
规划方案核对
-/
def check_55469f52a95f_7 : Rule := ⟨.planning, "农村公路规划", "符合", "国民经济和社会发展规划、城乡规划、土地利用总体规划、生态环境保护规划", []⟩
theorem rule_55469f52a95f_7 (e : Evidence) :
    review check_55469f52a95f_7 e = .unmet ↔ gap check_55469f52a95f_7 e :=
  gap_iff check_55469f52a95f_7 e
example : tests check_55469f52a95f_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第四条（节选）　农贸市场经营活动应当遵循自愿公平、诚实信用、守法经营、文明经营的原则。
并列原则核对
-/
def check_2b7ce37ec522_4 : Rule := ⟨.principles, "农贸市场经营活动", "遵循", "自愿公平", ["诚实信用", "守法经营", "文明经营"]⟩
theorem rule_2b7ce37ec522_4 (e : Evidence) :
    review check_2b7ce37ec522_4 e = .unmet ↔ gap check_2b7ce37ec522_4 e :=
  gap_iff check_2b7ce37ec522_4 e
example : tests check_2b7ce37ec522_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第三条（节选）　山体保护应当坚持生态优先、永续利用、损害担责的原则。
并列原则核对
-/
def check_f497d4000a5c_3 : Rule := ⟨.principles, "山体保护", "坚持", "生态优先", ["永续利用", "损害担责"]⟩
theorem rule_f497d4000a5c_3 (e : Evidence) :
    review check_f497d4000a5c_3 e = .unmet ↔ gap check_f497d4000a5c_3 e :=
  gap_iff check_f497d4000a5c_3 e
example : tests check_f497d4000a5c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第八条（节选）　山体保护总体规划应当符合国土空间规划，
规划方案核对
-/
def check_f497d4000a5c_8 : Rule := ⟨.planning, "山体保护总体规划", "符合", "国土空间规划", []⟩
theorem rule_f497d4000a5c_8 (e : Evidence) :
    review check_f497d4000a5c_8 e = .unmet ↔ gap check_f497d4000a5c_8 e :=
  gap_iff check_f497d4000a5c_8 e
example : tests check_f497d4000a5c_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第二十四条（节选）　修复治理山体应当遵循生态修复、因山施治、防灾减灾的原则。
并列原则核对
-/
def check_f497d4000a5c_24 : Rule := ⟨.principles, "修复治理山体", "遵循", "生态修复", ["因山施治", "防灾减灾"]⟩
theorem rule_f497d4000a5c_24 (e : Evidence) :
    review check_f497d4000a5c_24 e = .unmet ↔ gap check_f497d4000a5c_24 e :=
  gap_iff check_f497d4000a5c_24 e
example : tests check_f497d4000a5c_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第十六条（节选）　工业废水处理产生的污泥资源化利用和无害化处置应当符合国家和省有关规定。
规定要求核对
-/
def check_422cbb0e73f5_16 : Rule := ⟨.provisions, "工业废水处理产生的污泥资源化利用和无害化处置", "符合", "国家和省有关规定", []⟩
theorem rule_422cbb0e73f5_16 (e : Evidence) :
    review check_422cbb0e73f5_16 e = .unmet ↔ gap check_422cbb0e73f5_16 e :=
  gap_iff check_422cbb0e73f5_16 e
example : tests check_422cbb0e73f5_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第二十一条（节选）　房屋装饰装修应当符合相关技术标准和工程质量标准，
标准规范核对
-/
def check_c5fafa6f8ab2_21 : Rule := ⟨.technical, "房屋装饰装修", "符合", "相关技术标准和工程质量标准", []⟩
theorem rule_c5fafa6f8ab2_21 (e : Evidence) :
    review check_c5fafa6f8ab2_21 e = .unmet ↔ gap check_c5fafa6f8ab2_21 e :=
  gap_iff check_c5fafa6f8ab2_21 e
example : tests check_c5fafa6f8ab2_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第二十条（节选）　档案馆建设应当符合国家有关标准规范，
规定要求核对
-/
def check_4b1b80d56c97_20 : Rule := ⟨.provisions, "档案馆建设", "符合", "国家有关标准规范", []⟩
theorem rule_4b1b80d56c97_20 (e : Evidence) :
    review check_4b1b80d56c97_20 e = .unmet ↔ gap check_4b1b80d56c97_20 e :=
  gap_iff check_4b1b80d56c97_20 e
example : tests check_4b1b80d56c97_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第十三条（节选）　既有住宅加装电梯应当遵循政府引导、业主自愿、充分协商、保障安全的原则，
并列原则核对
-/
def check_e68a25aa4d11_13 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "政府引导", ["业主自愿", "充分协商", "保障安全"]⟩
theorem rule_e68a25aa4d11_13 (e : Evidence) :
    review check_e68a25aa4d11_13 e = .unmet ↔ gap check_e68a25aa4d11_13 e :=
  gap_iff check_e68a25aa4d11_13 e
example : tests check_e68a25aa4d11_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
