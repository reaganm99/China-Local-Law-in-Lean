import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第九条（节选）　城市防空袭方案由城市人民政府和军事机关组织制定。
条文明列的对象与对应事项
-/
-- 只译文件制定的共同组织机关，修订周期与特殊情况另计。第一项取「城市人民政府」这类主体或条件，第二项取「城市防空袭方案」这类对应事项。
def listedPair_46bc5766f329_9 (scope item : String) : Bool :=
  (["城市人民政府", "军事机关"] : List String).contains scope && (["城市防空袭方案"] : List String).contains item
theorem rule_46bc5766f329_9 (s i : String) :
    listedPair_46bc5766f329_9 s i = true ↔ s ∈ (["城市人民政府", "军事机关"] : List String) ∧ i ∈ (["城市防空袭方案"] : List String) := by
  simp only [listedPair_46bc5766f329_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_46bc5766f329_9 "城市人民政府" "城市防空袭方案" = true := by decide
example : listedPair_46bc5766f329_9 "军事机关" "城市防空袭方案" = true := by decide
example : listedPair_46bc5766f329_9 "城市人民政府" "未列事项" = false := by decide
example : listedPair_46bc5766f329_9 "未列对象" "城市防空袭方案" = false := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二条（节选）　本条例所称毒品，是指国家法律规定的鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因
条文明列的对象与对应事项
-/
-- 限条文明示的六个名称，列举以外的法定目录、管制与用途另核。第一项取「毒品」这类主体或条件，第二项取「鸦片」这类对应事项。
def listedPair_fc4f32a08667_2 (scope item : String) : Bool :=
  (["毒品"] : List String).contains scope && (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String).contains item
theorem rule_fc4f32a08667_2 (s i : String) :
    listedPair_fc4f32a08667_2 s i = true ↔ s ∈ (["毒品"] : List String) ∧ i ∈ (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String) := by
  simp only [listedPair_fc4f32a08667_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fc4f32a08667_2 "毒品" "鸦片" = true := by decide
example : listedPair_fc4f32a08667_2 "毒品" "可卡因" = true := by decide
example : listedPair_fc4f32a08667_2 "毒品" "未列事项" = false := by decide
example : listedPair_fc4f32a08667_2 "未列对象" "可卡因" = false := by decide

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十二条（节选）　采供血机构应当执行国家和自治区有关血液安全管理规定，
条文明列的对象与对应事项
-/
-- 只核对本条指明的血液安全管理规定层级。第一项取「采供血机构」这类主体或条件，第二项取「国家」这类对应事项。
def listedPair_6bd0c9510954_22 (scope item : String) : Bool :=
  (["采供血机构"] : List String).contains scope && (["国家", "自治区"] : List String).contains item
theorem rule_6bd0c9510954_22 (s i : String) :
    listedPair_6bd0c9510954_22 s i = true ↔ s ∈ (["采供血机构"] : List String) ∧ i ∈ (["国家", "自治区"] : List String) := by
  simp only [listedPair_6bd0c9510954_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6bd0c9510954_22 "采供血机构" "国家" = true := by decide
example : listedPair_6bd0c9510954_22 "采供血机构" "自治区" = true := by decide
example : listedPair_6bd0c9510954_22 "采供血机构" "未列事项" = false := by decide
example : listedPair_6bd0c9510954_22 "未列对象" "自治区" = false := by decide

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十三条（节选）　按照国家菌（毒）种和病原微生物实验室生物安全管理的有关规定执行。
条文明列的对象与对应事项
-/
-- 仅列第一句所引的两类国家管理规定，适用活动须另核，不包含技术内容。第一项取「菌（毒）种」这类主体或条件，第二项取「有关规定」这类对应事项。
def listedPair_6bd0c9510954_23 (scope item : String) : Bool :=
  (["菌（毒）种", "病原微生物实验室生物安全管理"] : List String).contains scope && (["有关规定"] : List String).contains item
theorem rule_6bd0c9510954_23 (s i : String) :
    listedPair_6bd0c9510954_23 s i = true ↔ s ∈ (["菌（毒）种", "病原微生物实验室生物安全管理"] : List String) ∧ i ∈ (["有关规定"] : List String) := by
  simp only [listedPair_6bd0c9510954_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6bd0c9510954_23 "菌（毒）种" "有关规定" = true := by decide
example : listedPair_6bd0c9510954_23 "病原微生物实验室生物安全管理" "有关规定" = true := by decide
example : listedPair_6bd0c9510954_23 "菌（毒）种" "未列事项" = false := by decide
example : listedPair_6bd0c9510954_23 "未列对象" "有关规定" = false := by decide

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十条（节选）　蚕种生产实行原原种、原种、一代杂交种三级繁育和原原母种、原原种、原种、一代杂交种四级制种技术体系。
条文明列的对象与对应事项
-/
-- 只核对两份法定等级名录共有的类别，不列操作程序，也不表示两份名录完全相同。第一项取「原原种」这类主体或条件，第二项取「三级繁育」这类对应事项。
def listedPair_8917d8171631_10 (scope item : String) : Bool :=
  (["原原种", "原种", "一代杂交种"] : List String).contains scope && (["三级繁育", "四级制种"] : List String).contains item
theorem rule_8917d8171631_10 (s i : String) :
    listedPair_8917d8171631_10 s i = true ↔ s ∈ (["原原种", "原种", "一代杂交种"] : List String) ∧ i ∈ (["三级繁育", "四级制种"] : List String) := by
  simp only [listedPair_8917d8171631_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8917d8171631_10 "原原种" "三级繁育" = true := by decide
example : listedPair_8917d8171631_10 "一代杂交种" "四级制种" = true := by decide
example : listedPair_8917d8171631_10 "原原种" "未列事项" = false := by decide
example : listedPair_8917d8171631_10 "未列对象" "四级制种" = false := by decide

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十六条（节选）　危险货物运输经营者应当对危险货物的运输及其装卸、保管、储存等环节实行全程监控，确保运输安全。
条文明列的对象与对应事项
-/
-- 限本条所列危险货物，核对经营者须全程监控的四个环节，不涉及具体实施方法。第一项取「危险货物运输经营者」这类主体或条件，第二项取「运输」这类对应事项。
def listedPair_80f6237fcd7d_16 (scope item : String) : Bool :=
  (["危险货物运输经营者"] : List String).contains scope && (["运输", "装卸", "保管", "储存"] : List String).contains item
theorem rule_80f6237fcd7d_16 (s i : String) :
    listedPair_80f6237fcd7d_16 s i = true ↔ s ∈ (["危险货物运输经营者"] : List String) ∧ i ∈ (["运输", "装卸", "保管", "储存"] : List String) := by
  simp only [listedPair_80f6237fcd7d_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_80f6237fcd7d_16 "危险货物运输经营者" "运输" = true := by decide
example : listedPair_80f6237fcd7d_16 "危险货物运输经营者" "储存" = true := by decide
example : listedPair_80f6237fcd7d_16 "危险货物运输经营者" "未列事项" = false := by decide
example : listedPair_80f6237fcd7d_16 "未列对象" "储存" = false := by decide

end LocalLaw.Supplement
