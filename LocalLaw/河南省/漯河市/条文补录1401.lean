import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第二十三条（节选）　中小学校、幼儿园建筑设计应当符合国家和省规定的设计规范和建设标准，
标准规范核对
-/
def check_582952536ed1_23 : Rule := ⟨.technical, "中小学校、幼儿园建筑设计", "符合", "国家和省规定的设计规范和建设标准", []⟩
theorem rule_582952536ed1_23 (e : Evidence) :
    review check_582952536ed1_23 e = .unmet ↔ gap check_582952536ed1_23 e :=
  gap_iff check_582952536ed1_23 e
example : tests check_582952536ed1_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第十一条（节选）　城市生活垃圾分类设施的建设应当符合国家和省有关标准、技术规范。
标准规范核对
-/
def check_7c1199979800_11 : Rule := ⟨.technical, "城市生活垃圾分类设施的建设", "符合", "国家和省有关标准、技术规范", []⟩
theorem rule_7c1199979800_11 (e : Evidence) :
    review check_7c1199979800_11 e = .unmet ↔ gap check_7c1199979800_11 e :=
  gap_iff check_7c1199979800_11 e
example : tests check_7c1199979800_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第十五条（节选）　风景区内噪声排放应当符合国家标准，
标准规范核对
-/
def check_0db1a9cfba58_15 : Rule := ⟨.technical, "风景区内噪声排放", "符合", "国家标准", []⟩
theorem rule_0db1a9cfba58_15 (e : Evidence) :
    review check_0db1a9cfba58_15 e = .unmet ↔ gap check_0db1a9cfba58_15 e :=
  gap_iff check_0db1a9cfba58_15 e
example : tests check_0db1a9cfba58_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第十四条（节选）　修建开发水利、防治水害、整治河湖的各类工程和跨河、穿河、穿堤、临河的码头、道路、渡口、管道、缆线等建（构）筑物及设施，应当符合河湖保护与管理规划，
规划方案核对
-/
def check_dca7a61bd553_14 : Rule := ⟨.planning, "修建开发水利、防治水害、整治河湖的各类工程和跨河、穿河、穿堤、临河的码头、道路、渡口、管道、缆线等建（构）筑物及设施，", "符合", "河湖保护与管理规划", []⟩
theorem rule_dca7a61bd553_14 (e : Evidence) :
    review check_dca7a61bd553_14 e = .unmet ↔ gap check_dca7a61bd553_14 e :=
  gap_iff check_dca7a61bd553_14 e
example : tests check_dca7a61bd553_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第三十条（节选）　河湖治理应当符合河湖相关专业规划，
规划方案核对
-/
def check_dca7a61bd553_30 : Rule := ⟨.planning, "河湖治理", "符合", "河湖相关专业规划", []⟩
theorem rule_dca7a61bd553_30 (e : Evidence) :
    review check_dca7a61bd553_30 e = .unmet ↔ gap check_dca7a61bd553_30 e :=
  gap_iff check_dca7a61bd553_30 e
example : tests check_dca7a61bd553_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
