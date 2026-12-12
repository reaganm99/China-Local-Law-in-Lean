import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第十一条（节选）　农村住房建设选址应当符合村庄规划，
规划方案核对
-/
def check_714b3f54f059_11 : Rule := ⟨.planning, "农村住房建设选址", "符合", "村庄规划", []⟩
theorem rule_714b3f54f059_11 (e : Evidence) :
    review check_714b3f54f059_11 e = .unmet ↔ gap check_714b3f54f059_11 e :=
  gap_iff check_714b3f54f059_11 e
example : tests check_714b3f54f059_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第十五条（节选）　安装防盗网、护栏等防护设施，应当符合国家、省规定的城市容貌标准，
标准规范核对
-/
def check_cbe634df6daf_15 : Rule := ⟨.technical, "安装防盗网、护栏等防护设施，", "符合", "国家、省规定的城市容貌标准", []⟩
theorem rule_cbe634df6daf_15 (e : Evidence) :
    review check_cbe634df6daf_15 e = .unmet ↔ gap check_cbe634df6daf_15 e :=
  gap_iff check_cbe634df6daf_15 e
example : tests check_cbe634df6daf_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第四十一条（节选）　城市绿化设计、建设、管理、养护应当符合国家规定的有关规范。
规定要求核对
-/
def check_cbe634df6daf_41 : Rule := ⟨.provisions, "城市绿化设计、建设、管理、养护", "符合", "国家规定的有关规范", []⟩
theorem rule_cbe634df6daf_41 (e : Evidence) :
    review check_cbe634df6daf_41 e = .unmet ↔ gap check_cbe634df6daf_41 e :=
  gap_iff check_cbe634df6daf_41 e
example : tests check_cbe634df6daf_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第二十九条（节选）　投放的共享车辆应当符合国家标准，
标准规范核对
-/
def check_ea365291c51e_29 : Rule := ⟨.technical, "投放的共享车辆", "符合", "国家标准", []⟩
theorem rule_ea365291c51e_29 (e : Evidence) :
    review check_ea365291c51e_29 e = .unmet ↔ gap check_ea365291c51e_29 e :=
  gap_iff check_ea365291c51e_29 e
example : tests check_ea365291c51e_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十七条（节选）　从事水土保持方案编制及水土保持监测、监理、技术评估、规划编制等技术服务的机构，应当遵守有关法律法规、技术标准、规程规范，
规定要求核对
-/
def check_184970c0b804_27 : Rule := ⟨.provisions, "从事水土保持方案编制及水土保持监测、监理、技术评估、规划编制等技术服务的机构，", "遵守", "有关法律法规、技术标准、规程规范", []⟩
theorem rule_184970c0b804_27 (e : Evidence) :
    review check_184970c0b804_27 e = .unmet ↔ gap check_184970c0b804_27 e :=
  gap_iff check_184970c0b804_27 e
example : tests check_184970c0b804_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第三条（节选）　本市燃气工作应当遵循统筹规划、保障安全、配套建设、规范服务、确保供应、高效便民、节能环保的原则。
并列原则核对
-/
def check_0193af348d4b_3 : Rule := ⟨.principles, "本市燃气工作", "遵循", "统筹规划", ["保障安全", "配套建设", "规范服务", "确保供应", "高效便民", "节能环保"]⟩
theorem rule_0193af348d4b_3 (e : Evidence) :
    review check_0193af348d4b_3 e = .unmet ↔ gap check_0193af348d4b_3 e :=
  gap_iff check_0193af348d4b_3 e
example : tests check_0193af348d4b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第十四条（节选）　饮用水水源保护区、准保护区的水质应当符合国家规定的标准。
标准规范核对
-/
def check_a65a7667c67c_14 : Rule := ⟨.technical, "饮用水水源保护区、准保护区的水质", "符合", "国家规定的标准", []⟩
theorem rule_a65a7667c67c_14 (e : Evidence) :
    review check_a65a7667c67c_14 e = .unmet ↔ gap check_a65a7667c67c_14 e :=
  gap_iff check_a65a7667c67c_14 e
example : tests check_a65a7667c67c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
