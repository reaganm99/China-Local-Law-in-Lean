import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第二条（节选）　市人大常委会讨论、决定本行政区域内的政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项，适用本办法。
直接适用与事项核对
-/
def check_c70c2068c099_2 : Rule :=
  ⟨none, "市人大常委会讨论、决定本行政区域内的政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项", .direct, "本办法", false⟩
theorem rule_c70c2068c099_2 (e : Evidence) :
    review check_c70c2068c099_2 e = expected check_c70c2068c099_2 ↔ applies check_c70c2068c099_2 e :=
  conclusion_iff check_c70c2068c099_2 e
example : tests check_c70c2068c099_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第二条（节选）　本规定适用于本市城市建成区内城市容貌的管理活动。
直接适用与事项核对
-/
def check_383742da7f32_2 : Rule :=
  ⟨some "本市城市建成区内", "城市容貌的管理活动", .direct, "本规定", false⟩
theorem rule_383742da7f32_2 (e : Evidence) :
    review check_383742da7f32_2 e = expected check_383742da7f32_2 ↔ applies check_383742da7f32_2 e :=
  conclusion_iff check_383742da7f32_2 e
example : tests check_383742da7f32_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第三十八条（节选）　本市城市建成区以外镇人民政府所在地的建成区的容貌管理参照本规定执行。
参照执行与事项核对
-/
def check_383742da7f32_38 : Rule :=
  ⟨none, "本市城市建成区以外镇人民政府所在地的建成区的容貌管理", .byReference, "本规定执行", false⟩
theorem rule_383742da7f32_38 (e : Evidence) :
    review check_383742da7f32_38 e = expected check_383742da7f32_38 ↔ applies check_383742da7f32_38 e :=
  conclusion_iff check_383742da7f32_38 e
example : tests check_383742da7f32_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第二条（节选）　本市城镇规划区范围内园林绿化的规划、建设、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_3b0caa63b752_2 : Rule :=
  ⟨none, "本市城镇规划区范围内园林绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_3b0caa63b752_2 (e : Evidence) :
    review check_3b0caa63b752_2 e = expected check_3b0caa63b752_2 ↔ applies check_3b0caa63b752_2 e :=
  conclusion_iff check_3b0caa63b752_2 e
example : tests check_3b0caa63b752_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第六十六条（节选）　本市主城区范围以外房屋的安全管理，参照本条例执行。
参照执行与事项核对
-/
def check_60382a2061a4_66 : Rule :=
  ⟨none, "本市主城区范围以外房屋的安全管理", .byReference, "本条例执行", false⟩
theorem rule_60382a2061a4_66 (e : Evidence) :
    review check_60382a2061a4_66 e = expected check_60382a2061a4_66 ↔ applies check_60382a2061a4_66 e :=
  conclusion_iff check_60382a2061a4_66 e
example : tests check_60382a2061a4_66 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第三十五条（节选）　本市主城区范围以外的房屋租赁管理，参照本条例执行。
参照执行与事项核对
-/
def check_817aa7a2d896_35 : Rule :=
  ⟨none, "本市主城区范围以外的房屋租赁管理", .byReference, "本条例执行", false⟩
theorem rule_817aa7a2d896_35 (e : Evidence) :
    review check_817aa7a2d896_35 e = expected check_817aa7a2d896_35 ↔ applies check_817aa7a2d896_35 e :=
  conclusion_iff check_817aa7a2d896_35 e
example : tests check_817aa7a2d896_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第二条（节选）　本办法适用于本市主城区范围内的扬尘污染防治活动。
直接适用与事项核对
-/
def check_11e05a88ce23_2 : Rule :=
  ⟨none, "本市主城区范围内的扬尘污染防治活动", .direct, "本办法", false⟩
theorem rule_11e05a88ce23_2 (e : Evidence) :
    review check_11e05a88ce23_2 e = expected check_11e05a88ce23_2 ↔ applies check_11e05a88ce23_2 e :=
  conclusion_iff check_11e05a88ce23_2 e
example : tests check_11e05a88ce23_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第三十七条（节选）　本市主城区范围以外的扬尘污染防治，参照本办法执行。
参照执行与事项核对
-/
def check_11e05a88ce23_37 : Rule :=
  ⟨none, "本市主城区范围以外的扬尘污染防治", .byReference, "本办法执行", false⟩
theorem rule_11e05a88ce23_37 (e : Evidence) :
    review check_11e05a88ce23_37 e = expected check_11e05a88ce23_37 ↔ applies check_11e05a88ce23_37 e :=
  conclusion_iff check_11e05a88ce23_37 e
example : tests check_11e05a88ce23_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第二条（节选）　本条例适用于江东新区生态环境保护及其相关监督管理活动。
直接适用与事项核对
-/
def check_12485d76007f_2 : Rule :=
  ⟨none, "江东新区生态环境保护及其相关监督管理活动", .direct, "本条例", false⟩
theorem rule_12485d76007f_2 (e : Evidence) :
    review check_12485d76007f_2 e = expected check_12485d76007f_2 ↔ applies check_12485d76007f_2 e :=
  conclusion_iff check_12485d76007f_2 e
example : tests check_12485d76007f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第二条（节选）　本市法律援助工作及其监督管理活动，适用本规定。
直接适用与事项核对
-/
def check_bae2b395882f_2 : Rule :=
  ⟨none, "本市法律援助工作及其监督管理活动", .direct, "本规定", false⟩
theorem rule_bae2b395882f_2 (e : Evidence) :
    review check_bae2b395882f_2 e = expected check_bae2b395882f_2 ↔ applies check_bae2b395882f_2 e :=
  conclusion_iff check_bae2b395882f_2 e
example : tests check_bae2b395882f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第二条（节选）　本市主城区范围内生活垃圾分类投放、收集、运输、处置以及相关管理活动，适用本办法。
直接适用与事项核对
-/
def check_3275fa3ccb9d_2 : Rule :=
  ⟨none, "本市主城区范围内生活垃圾分类投放、收集、运输、处置以及相关管理活动", .direct, "本办法", false⟩
theorem rule_3275fa3ccb9d_2 (e : Evidence) :
    review check_3275fa3ccb9d_2 e = expected check_3275fa3ccb9d_2 ↔ applies check_3275fa3ccb9d_2 e :=
  conclusion_iff check_3275fa3ccb9d_2 e
example : tests check_3275fa3ccb9d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第三十九条（节选）　本市主城区范围以外的生活垃圾分类管理，参照本办法执行。
参照执行与事项核对
-/
def check_3275fa3ccb9d_39 : Rule :=
  ⟨none, "本市主城区范围以外的生活垃圾分类管理", .byReference, "本办法执行", false⟩
theorem rule_3275fa3ccb9d_39 (e : Evidence) :
    review check_3275fa3ccb9d_39 e = expected check_3275fa3ccb9d_39 ↔ applies check_3275fa3ccb9d_39 e :=
  conclusion_iff check_3275fa3ccb9d_39 e
example : tests check_3275fa3ccb9d_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第二条（节选）　个人或者单个家庭自用的电梯，不适用本规定。
排除适用与事项核对
-/
def check_fd313632330b_2 : Rule :=
  ⟨none, "个人或者单个家庭自用的电梯", .exclude, "本规定", false⟩
theorem rule_fd313632330b_2 (e : Evidence) :
    review check_fd313632330b_2 e = expected check_fd313632330b_2 ↔ applies check_fd313632330b_2 e :=
  conclusion_iff check_fd313632330b_2 e
example : tests check_fd313632330b_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第二条（节选）　本市主城区范围内的社区居委会服务场所建设保障工作适用本办法。
直接适用与事项核对
-/
def check_55762765ede7_2 : Rule :=
  ⟨none, "本市主城区范围内的社区居委会服务场所建设保障工作", .direct, "本办法", false⟩
theorem rule_55762765ede7_2 (e : Evidence) :
    review check_55762765ede7_2 e = expected check_55762765ede7_2 ↔ applies check_55762765ede7_2 e :=
  conclusion_iff check_55762765ede7_2 e
example : tests check_55762765ede7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第二十一条（节选）　本市主城区以外社区居委会服务场所的建设保障，参照本办法执行。
参照执行与事项核对
-/
def check_55762765ede7_21 : Rule :=
  ⟨none, "本市主城区以外社区居委会服务场所的建设保障", .byReference, "本办法执行", false⟩
theorem rule_55762765ede7_21 (e : Evidence) :
    review check_55762765ede7_21 e = expected check_55762765ede7_21 ↔ applies check_55762765ede7_21 e :=
  conclusion_iff check_55762765ede7_21 e
example : tests check_55762765ede7_21 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第二条（节选）　本规定适用于美舍河河道、生态环境以及相关设施等的保护管理活动。
直接适用与事项核对
-/
def check_c31ffc7ce71c_2 : Rule :=
  ⟨none, "美舍河河道、生态环境以及相关设施等的保护管理活动", .direct, "本规定", false⟩
theorem rule_c31ffc7ce71c_2 (e : Evidence) :
    review check_c31ffc7ce71c_2 e = expected check_c31ffc7ce71c_2 ↔ applies check_c31ffc7ce71c_2 e :=
  conclusion_iff check_c31ffc7ce71c_2 e
example : tests check_c31ffc7ce71c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第二条（节选）　本规定适用于为本市行政区域内集中式供水提供地表水源的南渡江龙塘饮用水水源的保护及相关管理工作。
直接适用与事项核对
-/
def check_c3860c10e9f3_2 : Rule :=
  ⟨none, "为本市行政区域内集中式供水提供地表水源的南渡江龙塘饮用水水源的保护及相关管理工作", .direct, "本规定", false⟩
theorem rule_c3860c10e9f3_2 (e : Evidence) :
    review check_c3860c10e9f3_2 e = expected check_c3860c10e9f3_2 ↔ applies check_c3860c10e9f3_2 e :=
  conclusion_iff check_c3860c10e9f3_2 e
example : tests check_c3860c10e9f3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
