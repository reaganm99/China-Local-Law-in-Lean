import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第十七条（节选）　建设、勘察、设计、施工、工程监理等单位应当执行海绵城市建设各项技术标准，
标准规范核对
-/
def check_a9f786702985_17 : Rule := ⟨.technical, "建设、勘察、设计、施工、工程监理等单位", "执行", "海绵城市建设各项技术标准", []⟩
theorem rule_a9f786702985_17 (e : Evidence) :
    review check_a9f786702985_17 e = .unmet ↔ gap check_a9f786702985_17 e :=
  gap_iff check_a9f786702985_17 e
example : tests check_a9f786702985_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第十二条（节选）　既有住宅加装电梯应当遵循保障安全、政府引导、业主自愿、方便生活的原则，
并列原则核对
-/
def check_3c3275fb22f5_12 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "保障安全", ["政府引导", "业主自愿", "方便生活"]⟩
theorem rule_3c3275fb22f5_12 (e : Evidence) :
    review check_3c3275fb22f5_12 e = .unmet ↔ gap check_3c3275fb22f5_12 e :=
  gap_iff check_3c3275fb22f5_12 e
example : tests check_3c3275fb22f5_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第三条（节选）　节约用水应当坚持节水优先、统筹规划、合理配置、总量控制、定额管理、集约高效的原则。
并列原则核对
-/
def check_3c866d3e024b_3 : Rule := ⟨.principles, "节约用水", "坚持", "节水优先", ["统筹规划", "合理配置", "总量控制", "定额管理", "集约高效"]⟩
theorem rule_3c866d3e024b_3 (e : Evidence) :
    review check_3c866d3e024b_3 e = .unmet ↔ gap check_3c866d3e024b_3 e :=
  gap_iff check_3c866d3e024b_3 e
example : tests check_3c866d3e024b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第三条（节选）　衡水湖水质保护应当坚持保护优先、科学规划、统筹协调、防治结合的原则。
并列原则核对
-/
def check_d15d64d8fec7_3 : Rule := ⟨.principles, "衡水湖水质保护", "坚持", "保护优先", ["科学规划", "统筹协调", "防治结合"]⟩
theorem rule_d15d64d8fec7_3 (e : Evidence) :
    review check_d15d64d8fec7_3 e = .unmet ↔ gap check_d15d64d8fec7_3 e :=
  gap_iff check_d15d64d8fec7_3 e
example : tests check_d15d64d8fec7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第二十六条（节选）　从事捕捞作业的单位和个人应当遵守国家、省、市有关禁渔期和禁渔区等保护渔业资源的规定和渔船作业规范。
规定要求核对
-/
def check_d15d64d8fec7_26 : Rule := ⟨.provisions, "从事捕捞作业的单位和个人", "遵守", "国家、省、市有关禁渔期和禁渔区等保护渔业资源的规定和渔船作业规范", []⟩
theorem rule_d15d64d8fec7_26 (e : Evidence) :
    review check_d15d64d8fec7_26 e = .unmet ↔ gap check_d15d64d8fec7_26 e :=
  gap_iff check_d15d64d8fec7_26 e
example : tests check_d15d64d8fec7_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
