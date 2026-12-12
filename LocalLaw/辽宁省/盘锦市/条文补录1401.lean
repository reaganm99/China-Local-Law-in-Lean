import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第四条（节选）　城镇绿化应当坚持因地制宜、生态优先、科学建绿、政府主导、特色引领的原则，
并列原则核对
-/
def check_31bcd5be220a_4 : Rule := ⟨.principles, "城镇绿化", "坚持", "因地制宜", ["生态优先", "科学建绿", "政府主导", "特色引领"]⟩
theorem rule_31bcd5be220a_4 (e : Evidence) :
    review check_31bcd5be220a_4 e = .unmet ↔ gap check_31bcd5be220a_4 e :=
  gap_iff check_31bcd5be220a_4 e
example : tests check_31bcd5be220a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十九条（节选）　新建、扩建和改建单台燃煤锅炉应当符合国家和省有关规定和相关规划。
规划方案核对
-/
def check_cd7a6bbd4b11_19 : Rule := ⟨.planning, "新建、扩建和改建单台燃煤锅炉", "符合", "国家和省有关规定和相关规划", []⟩
theorem rule_cd7a6bbd4b11_19 (e : Evidence) :
    review check_cd7a6bbd4b11_19 e = .unmet ↔ gap check_cd7a6bbd4b11_19 e :=
  gap_iff check_cd7a6bbd4b11_19 e
example : tests check_cd7a6bbd4b11_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十一条（节选）　非道路移动机械向大气排放污染物，应当符合国家规定的排放标准；
标准规范核对
-/
def check_cd7a6bbd4b11_31 : Rule := ⟨.technical, "非道路移动机械向大气排放污染物，", "符合", "国家规定的排放标准", []⟩
theorem rule_cd7a6bbd4b11_31 (e : Evidence) :
    review check_cd7a6bbd4b11_31 e = .unmet ↔ gap check_cd7a6bbd4b11_31 e :=
  gap_iff check_cd7a6bbd4b11_31 e
example : tests check_cd7a6bbd4b11_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第八条（节选）　设计文件应当符合国家规定的设计深度要求，
规定要求核对
-/
def check_8dc7d9afe504_8 : Rule := ⟨.provisions, "设计文件", "符合", "国家规定的设计深度要求", []⟩
theorem rule_8dc7d9afe504_8 (e : Evidence) :
    review check_8dc7d9afe504_8 e = .unmet ↔ gap check_8dc7d9afe504_8 e :=
  gap_iff check_8dc7d9afe504_8 e
example : tests check_8dc7d9afe504_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第二十二条（节选）　利用湿地资源应当坚持谁开发谁保护、谁破坏谁修复、谁受益谁补偿、谁污染谁治理的原则。
并列原则核对
-/
def check_5cacc39e9402_22 : Rule := ⟨.principles, "利用湿地资源", "坚持", "谁开发谁保护", ["谁破坏谁修复", "谁受益谁补偿", "谁污染谁治理"]⟩
theorem rule_5cacc39e9402_22 (e : Evidence) :
    review check_5cacc39e9402_22 e = .unmet ↔ gap check_5cacc39e9402_22 e :=
  gap_iff check_5cacc39e9402_22 e
example : tests check_5cacc39e9402_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
