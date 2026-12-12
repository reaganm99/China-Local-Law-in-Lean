import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第三条（节选）　发展供热事业应当坚持政府主导、企业经营、保障安全、规范服务、节能环保的原则。
并列原则核对
-/
def check_43aa2e61ea56_3 : Rule := ⟨.principles, "发展供热事业", "坚持", "政府主导", ["企业经营", "保障安全", "规范服务", "节能环保"]⟩
theorem rule_43aa2e61ea56_3 (e : Evidence) :
    review check_43aa2e61ea56_3 e = .unmet ↔ gap check_43aa2e61ea56_3 e :=
  gap_iff check_43aa2e61ea56_3 e
example : tests check_43aa2e61ea56_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三十二条（节选）　养老机构的设立应当符合国家和省有关规定，
规定要求核对
-/
def check_ea2533851d58_32 : Rule := ⟨.provisions, "养老机构的设立", "符合", "国家和省有关规定", []⟩
theorem rule_ea2533851d58_32 (e : Evidence) :
    review check_ea2533851d58_32 e = .unmet ↔ gap check_ea2533851d58_32 e :=
  gap_iff check_ea2533851d58_32 e
example : tests check_ea2533851d58_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第三条（节选）　城乡供水应当遵循统一规划、科学管理、保障供水、确保安全的原则，
并列原则核对
-/
def check_85f4f6db0340_3 : Rule := ⟨.principles, "城乡供水", "遵循", "统一规划", ["科学管理", "保障供水", "确保安全"]⟩
theorem rule_85f4f6db0340_3 (e : Evidence) :
    review check_85f4f6db0340_3 e = .unmet ↔ gap check_85f4f6db0340_3 e :=
  gap_iff check_85f4f6db0340_3 e
example : tests check_85f4f6db0340_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十三条（节选）　城乡供水工程使用的设施设备和管材、管件等应当符合国家产品质量和卫生标准要求。
规定要求核对
-/
def check_85f4f6db0340_13 : Rule := ⟨.provisions, "城乡供水工程使用的设施设备和管材、管件等", "符合", "国家产品质量和卫生标准要求", []⟩
theorem rule_85f4f6db0340_13 (e : Evidence) :
    review check_85f4f6db0340_13 e = .unmet ↔ gap check_85f4f6db0340_13 e :=
  gap_iff check_85f4f6db0340_13 e
example : tests check_85f4f6db0340_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第十四条（节选）　其他列入大运河文化遗产保护名录的大运河文化遗产，管理和保护要求应当符合国家和省有关规定。
规定要求核对
-/
def check_c277aa3a10cc_14 : Rule := ⟨.provisions, "其他列入大运河文化遗产保护名录的大运河文化遗产，管理和保护要求", "符合", "国家和省有关规定", []⟩
theorem rule_c277aa3a10cc_14 (e : Evidence) :
    review check_c277aa3a10cc_14 e = .unmet ↔ gap check_c277aa3a10cc_14 e :=
  gap_iff check_c277aa3a10cc_14 e
example : tests check_c277aa3a10cc_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
