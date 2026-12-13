import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十一条（节选）　责任疫情报告人发现甲类和乙类传染病病人、病原携带者、疑似传染病病人及监测区内的丙类传染病病人时，必须按照《传染病防治法实施办法》第三十五条规定的时限向发病地卫生防疫机构报告疫情。
条文明列的对象与对应事项
-/
-- 仅核对第一句规定的报告时限来源和接收机关，适用病例分类由外部核实，另句例外另计。第一项取「责任疫情报告人」这类主体或条件，第二项取「第三十五条规定的时限」这类对应事项。
def listedPair_2393661c19f3_21 (scope item : String) : Bool :=
  (["责任疫情报告人"] : List String).contains scope && (["第三十五条规定的时限", "发病地卫生防疫机构"] : List String).contains item
theorem rule_2393661c19f3_21 (s i : String) :
    listedPair_2393661c19f3_21 s i = true ↔ s ∈ (["责任疫情报告人"] : List String) ∧ i ∈ (["第三十五条规定的时限", "发病地卫生防疫机构"] : List String) := by
  simp only [listedPair_2393661c19f3_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2393661c19f3_21 "责任疫情报告人" "第三十五条规定的时限" = true := by decide
example : listedPair_2393661c19f3_21 "责任疫情报告人" "发病地卫生防疫机构" = true := by decide
example : listedPair_2393661c19f3_21 "责任疫情报告人" "未列事项" = false := by decide
example : listedPair_2393661c19f3_21 "未列对象" "发病地卫生防疫机构" = false := by decide

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十九条（节选）　（二）核事故应急，是指核事故应急预案制定、应急设施建设、应急物资储备、
条文明列的对象与对应事项
-/
-- 仅核对第二项明列的三项应急管理工作，不推断技术要求。第一项取「核事故应急」这类主体或条件，第二项取「核事故应急预案制定」这类对应事项。
def listedPair_933d4736365f_39 (scope item : String) : Bool :=
  (["核事故应急"] : List String).contains scope && (["核事故应急预案制定", "应急设施建设", "应急物资储备"] : List String).contains item
theorem rule_933d4736365f_39 (s i : String) :
    listedPair_933d4736365f_39 s i = true ↔ s ∈ (["核事故应急"] : List String) ∧ i ∈ (["核事故应急预案制定", "应急设施建设", "应急物资储备"] : List String) := by
  simp only [listedPair_933d4736365f_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_933d4736365f_39 "核事故应急" "核事故应急预案制定" = true := by decide
example : listedPair_933d4736365f_39 "核事故应急" "应急物资储备" = true := by decide
example : listedPair_933d4736365f_39 "核事故应急" "未列事项" = false := by decide
example : listedPair_933d4736365f_39 "未列对象" "应急物资储备" = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第二十三条（节选）　预备役师、团，应当按照《预备役部队军事训练与考核大纲》的要求，组织实施本部队的训练。
条文明列的对象与对应事项
-/
-- 仅译条文列明的两个组织主体与所依据的大纲名称。第一项取「预备役师」这类主体或条件，第二项取「《预备役部队军事训练与考核大纲》」这类对应事项。
def listedPair_3c2745aeaba3_23 (scope item : String) : Bool :=
  (["预备役师", "团"] : List String).contains scope && (["《预备役部队军事训练与考核大纲》"] : List String).contains item
theorem rule_3c2745aeaba3_23 (s i : String) :
    listedPair_3c2745aeaba3_23 s i = true ↔ s ∈ (["预备役师", "团"] : List String) ∧ i ∈ (["《预备役部队军事训练与考核大纲》"] : List String) := by
  simp only [listedPair_3c2745aeaba3_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3c2745aeaba3_23 "预备役师" "《预备役部队军事训练与考核大纲》" = true := by decide
example : listedPair_3c2745aeaba3_23 "团" "《预备役部队军事训练与考核大纲》" = true := by decide
example : listedPair_3c2745aeaba3_23 "预备役师" "未列事项" = false := by decide
example : listedPair_3c2745aeaba3_23 "未列对象" "《预备役部队军事训练与考核大纲》" = false := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第二条（节选）　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因
条文明列的对象与对应事项
-/
-- 限条文明示的六个名称，列举以外的法定目录、管制与用途另核。第一项取「毒品」这类主体或条件，第二项取「鸦片」这类对应事项。
def listedPair_e3534dd3b7ce_2 (scope item : String) : Bool :=
  (["毒品"] : List String).contains scope && (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String).contains item
theorem rule_e3534dd3b7ce_2 (s i : String) :
    listedPair_e3534dd3b7ce_2 s i = true ↔ s ∈ (["毒品"] : List String) ∧ i ∈ (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String) := by
  simp only [listedPair_e3534dd3b7ce_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3534dd3b7ce_2 "毒品" "鸦片" = true := by decide
example : listedPair_e3534dd3b7ce_2 "毒品" "可卡因" = true := by decide
example : listedPair_e3534dd3b7ce_2 "毒品" "未列事项" = false := by decide
example : listedPair_e3534dd3b7ce_2 "未列对象" "可卡因" = false := by decide

end LocalLaw.Supplement
