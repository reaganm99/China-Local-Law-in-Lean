import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二条（节选）　本条例适用于在本市行政区域内组织开展的志愿服务以及与志愿服务有关的活动。
直接适用与事项核对
-/
def check_bac16612ad55_2 : Rule :=
  ⟨some "在本市行政区域内", "组织开展的志愿服务以及与志愿服务有关的活动", .direct, "本条例", false⟩
theorem rule_bac16612ad55_2 (e : Evidence) :
    review check_bac16612ad55_2 e = expected check_bac16612ad55_2 ↔ applies check_bac16612ad55_2 e :=
  conclusion_iff check_bac16612ad55_2 e
example : tests check_bac16612ad55_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第四十条（节选）　对利用车辆、升空器具、门窗等载体直接或间接向外部空间宣传商品、服务或者公益性内容的行为的管理工作，参照本条例规定执行。
参照执行与事项核对
-/
def check_95b86cd61084_40 : Rule :=
  ⟨none, "对利用车辆、升空器具、门窗等载体直接或间接向外部空间宣传商品、服务或者公益性内容的行为的管理工作", .byReference, "本条例规定执行", false⟩
theorem rule_95b86cd61084_40 (e : Evidence) :
    review check_95b86cd61084_40 e = expected check_95b86cd61084_40 ↔ applies check_95b86cd61084_40 e :=
  conclusion_iff check_95b86cd61084_40 e
example : tests check_95b86cd61084_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第二十七条（节选）　国（境）外人员在本市献血的，参照本条例执行。
参照执行与事项核对
-/
def check_9d554cd35a04_27 : Rule :=
  ⟨none, "国（境）外人员在本市献血的", .byReference, "本条例执行", false⟩
theorem rule_9d554cd35a04_27 (e : Evidence) :
    review check_9d554cd35a04_27 e = expected check_9d554cd35a04_27 ↔ applies check_9d554cd35a04_27 e :=
  conclusion_iff check_9d554cd35a04_27 e
example : tests check_9d554cd35a04_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二条（节选）　泰安市行政区域内的泰山景区生态保护管理以及其他与生态保护相关的活动，适用本条例。
直接适用与事项核对
-/
def check_5d28ef99fd9b_2 : Rule :=
  ⟨none, "泰安市行政区域内的泰山景区生态保护管理以及其他与生态保护相关的活动", .direct, "本条例", false⟩
theorem rule_5d28ef99fd9b_2 (e : Evidence) :
    review check_5d28ef99fd9b_2 e = expected check_5d28ef99fd9b_2 ↔ applies check_5d28ef99fd9b_2 e :=
  conclusion_iff check_5d28ef99fd9b_2 e
example : tests check_5d28ef99fd9b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第四十四条（节选）　在泰山景区周边的大津口乡、黄前镇、下港镇等乡镇（街道）内从事有关泰山山体保护与修复治理、泰山石等地质资源、泰山水资源及黄前水库饮用水水源地的保护与管理等方面的活动，适用本条例。
直接适用与事项核对
-/
def check_5d28ef99fd9b_44 : Rule :=
  ⟨none, "在泰山景区周边的大津口乡、黄前镇、下港镇等乡镇（街道）内从事有关泰山山体保护与修复治理、泰山石等地质资源、泰山水资源及黄前水库饮用水水源地的保护与管理等方面的活动", .direct, "本条例", false⟩
theorem rule_5d28ef99fd9b_44 (e : Evidence) :
    review check_5d28ef99fd9b_44 e = expected check_5d28ef99fd9b_44 ↔ applies check_5d28ef99fd9b_44 e :=
  conclusion_iff check_5d28ef99fd9b_44 e
example : tests check_5d28ef99fd9b_44 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
