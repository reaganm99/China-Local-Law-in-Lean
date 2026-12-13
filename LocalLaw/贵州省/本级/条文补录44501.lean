import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二条（节选）　本条例所称农业技术，是指应用于种植业、林业、畜牧业、渔业的科研成果和实用技术，包括良种繁育、施用肥料、病虫害防治、栽培和养殖技术，农副产品加工、保鲜、贮运技术，农业机械技术，农田水利、土壤改良和水土保持技术，农村供水、能源利用和农业环境保护技术，农业气象技术以及农业经营管理技术等。
行政主体与所列义务或权限的对应范围
-/
-- 仅列农业技术定义中的行业对应和成果类型。第一项取「种植业」这类主体或条件，第二项取「科研成果」这类对应事项。
def listedPair_84fb2e1917f4_2 (scope item : String) : Bool :=
  (["种植业", "林业", "畜牧业", "渔业"] : List String).contains scope && (["科研成果", "实用技术"] : List String).contains item
theorem rule_84fb2e1917f4_2 (s i : String) :
    listedPair_84fb2e1917f4_2 s i = true ↔ s ∈ (["种植业", "林业", "畜牧业", "渔业"] : List String) ∧ i ∈ (["科研成果", "实用技术"] : List String) := by
  simp only [listedPair_84fb2e1917f4_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_84fb2e1917f4_2 "种植业" "科研成果" = true := by decide
example : listedPair_84fb2e1917f4_2 "渔业" "实用技术" = true := by decide
example : listedPair_84fb2e1917f4_2 "种植业" "未列事项" = false := by decide
example : listedPair_84fb2e1917f4_2 "未列对象" "实用技术" = false := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十二条（节选）　屠宰、经营、运输的动物，以及用于科研、教学、药用、展示、演出和比赛等非食用性利用的动物，应当附有检疫证明；
行政主体与所列义务或权限的对应范围
-/
-- 限所列非食用性利用的动物应附的证明。第一项取「科研」这类主体或条件，第二项取「检疫证明」这类对应事项。
def listedPair_77cfc6987009_22 (scope item : String) : Bool :=
  (["科研", "教学", "药用", "展示", "演出", "比赛"] : List String).contains scope && (["检疫证明"] : List String).contains item
theorem rule_77cfc6987009_22 (s i : String) :
    listedPair_77cfc6987009_22 s i = true ↔ s ∈ (["科研", "教学", "药用", "展示", "演出", "比赛"] : List String) ∧ i ∈ (["检疫证明"] : List String) := by
  simp only [listedPair_77cfc6987009_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_77cfc6987009_22 "科研" "检疫证明" = true := by decide
example : listedPair_77cfc6987009_22 "比赛" "检疫证明" = true := by decide
example : listedPair_77cfc6987009_22 "科研" "未列事项" = false := by decide
example : listedPair_77cfc6987009_22 "未列对象" "检疫证明" = false := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十八条（节选）　销售动物以及动物产品实行检疫证明明示制度，经营者应当将销售的动物以及动物产品检疫证明明示，接受社会监督。
行政主体与所列义务或权限的对应范围
-/
-- 仅译销售时经营者的证明公示和接受监督义务。第一项取「动物」这类主体或条件，第二项取「检疫证明明示」这类对应事项。
def listedPair_77cfc6987009_28 (scope item : String) : Bool :=
  (["动物", "动物产品"] : List String).contains scope && (["检疫证明明示", "接受社会监督"] : List String).contains item
theorem rule_77cfc6987009_28 (s i : String) :
    listedPair_77cfc6987009_28 s i = true ↔ s ∈ (["动物", "动物产品"] : List String) ∧ i ∈ (["检疫证明明示", "接受社会监督"] : List String) := by
  simp only [listedPair_77cfc6987009_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_77cfc6987009_28 "动物" "检疫证明明示" = true := by decide
example : listedPair_77cfc6987009_28 "动物产品" "接受社会监督" = true := by decide
example : listedPair_77cfc6987009_28 "动物" "未列事项" = false := by decide
example : listedPair_77cfc6987009_28 "未列对象" "接受社会监督" = false := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第七条（节选）　按照德才兼备的标准，配备基层专职人民武装干部。基层专职人民武装干部主要从人民武装院校毕业学员中选拔和军队转业干部中选配，也可以从地方大专院校毕业生和地方党政干部中选配。
行政主体与所列义务或权限的对应范围
-/
-- 仅核对两类主要选拔选配来源，不排除其他法定来源。第一项取「人民武装院校毕业学员」这类主体或条件，第二项取「基层专职人民武装干部」这类对应事项。
def listedPair_c1eca703cd1d_7 (scope item : String) : Bool :=
  (["人民武装院校毕业学员", "军队转业干部"] : List String).contains scope && (["基层专职人民武装干部"] : List String).contains item
theorem rule_c1eca703cd1d_7 (s i : String) :
    listedPair_c1eca703cd1d_7 s i = true ↔ s ∈ (["人民武装院校毕业学员", "军队转业干部"] : List String) ∧ i ∈ (["基层专职人民武装干部"] : List String) := by
  simp only [listedPair_c1eca703cd1d_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c1eca703cd1d_7 "人民武装院校毕业学员" "基层专职人民武装干部" = true := by decide
example : listedPair_c1eca703cd1d_7 "军队转业干部" "基层专职人民武装干部" = true := by decide
example : listedPair_c1eca703cd1d_7 "人民武装院校毕业学员" "未列事项" = false := by decide
example : listedPair_c1eca703cd1d_7 "未列对象" "基层专职人民武装干部" = false := by decide

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第二十一条（节选）　支持赤水河流域酱香型白酒生产企业、行业协会、科研机构及高等院校开展酿造环境生态结构、酿造微生物结构、酒体风味结构等内在机理研究，加强活性物质、理化指标、质量谱系、酒体风味等智能识别和数据分析应用，建立赤水河流域酱香型白酒微生物菌种资源库。
行政主体与所列义务或权限的对应范围
-/
-- 仅核对支持开展赤水河流域酱香型白酒相关机理研究的部分主体和主题。第一项取「行业协会」这类主体或条件，第二项取「酿造环境生态结构」这类对应事项。
def listedPair_8d2333d41077_21 (scope item : String) : Bool :=
  (["行业协会", "科研机构", "高等院校"] : List String).contains scope && (["酿造环境生态结构", "酒体风味结构"] : List String).contains item
theorem rule_8d2333d41077_21 (s i : String) :
    listedPair_8d2333d41077_21 s i = true ↔ s ∈ (["行业协会", "科研机构", "高等院校"] : List String) ∧ i ∈ (["酿造环境生态结构", "酒体风味结构"] : List String) := by
  simp only [listedPair_8d2333d41077_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d2333d41077_21 "行业协会" "酿造环境生态结构" = true := by decide
example : listedPair_8d2333d41077_21 "高等院校" "酒体风味结构" = true := by decide
example : listedPair_8d2333d41077_21 "行业协会" "未列事项" = false := by decide
example : listedPair_8d2333d41077_21 "未列对象" "酒体风味结构" = false := by decide

end LocalLaw.Supplement
