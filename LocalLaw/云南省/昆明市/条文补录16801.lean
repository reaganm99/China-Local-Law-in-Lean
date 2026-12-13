import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第二条（节选）　本市的小学、初级中学、高级中学、中等职业学校（以下统称学校）的学生体质健康促进活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_72f7661f52a4_2 : Rule :=
  ⟨none, "本市的小学、初级中学、高级中学、中等职业学校（以下统称学校）的学生体质健康促进活动", .direct, "本条例", false⟩
theorem rule_72f7661f52a4_2 (e : Evidence) :
    review check_72f7661f52a4_2 e = expected check_72f7661f52a4_2 ↔ applies check_72f7661f52a4_2 e :=
  conclusion_iff check_72f7661f52a4_2 e
example : tests check_72f7661f52a4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第三条（节选）　本行政区域内再生资源的回收及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_95439ec4bd5f_3 : Rule :=
  ⟨none, "本行政区域内再生资源的回收及其监督管理", .direct, "本条例", false⟩
theorem rule_95439ec4bd5f_3 (e : Evidence) :
    review check_95439ec4bd5f_3 e = expected check_95439ec4bd5f_3 ↔ applies check_95439ec4bd5f_3 e :=
  conclusion_iff check_95439ec4bd5f_3 e
example : tests check_95439ec4bd5f_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第二条（节选）　本市国土空间规划确定的城镇开发边界范围内城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、维护运营与保护，向城镇排水设施排水与污水处理，以及城镇内涝防治，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b731d81dfe0d_2 : Rule :=
  ⟨none, "本市国土空间规划确定的城镇开发边界范围内城镇排水与污水处理的规划，城镇排水与污水处理设施的建设、维护运营与保护，向城镇排水设施排水与污水处理，以及城镇内涝防治", .direct, "本条例", false⟩
theorem rule_b731d81dfe0d_2 (e : Evidence) :
    review check_b731d81dfe0d_2 e = expected check_b731d81dfe0d_2 ↔ applies check_b731d81dfe0d_2 e :=
  conclusion_iff check_b731d81dfe0d_2 e
example : tests check_b731d81dfe0d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第二条（节选）　国家机构以外的社会组织或者个人，利用非国家财政性经费，在本市行政区域内面向社会举办学前教育、中等及以下学历教育和其他教育机构的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_21dfa473474e_2 : Rule :=
  ⟨none, "国家机构以外的社会组织或者个人，利用非国家财政性经费，在本市行政区域内面向社会举办学前教育、中等及以下学历教育和其他教育机构的活动", .direct, "本条例", false⟩
theorem rule_21dfa473474e_2 (e : Evidence) :
    review check_21dfa473474e_2 e = expected check_21dfa473474e_2 ↔ applies check_21dfa473474e_2 e :=
  conclusion_iff check_21dfa473474e_2 e
example : tests check_21dfa473474e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第二条（节选）　本条例适用于本市行政区域内流动人口的公共服务、权益保障和居住管理。
独立分句的直接适用与事项核对
-/
def check_3ea0235e0099_2 : Rule :=
  ⟨some "本市行政区域内", "流动人口的公共服务、权益保障和居住管理", .direct, "本条例", false⟩
theorem rule_3ea0235e0099_2 (e : Evidence) :
    review check_3ea0235e0099_2 e = expected check_3ea0235e0099_2 ↔ applies check_3ea0235e0099_2 e :=
  conclusion_iff check_3ea0235e0099_2 e
example : tests check_3ea0235e0099_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第二条（节选）　本条例适用于本市医疗保险统筹区内社会医疗保险的参保、服务及其监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_b32455d340b4_2 : Rule :=
  ⟨none, "本市医疗保险统筹区内社会医疗保险的参保、服务及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_b32455d340b4_2 (e : Evidence) :
    review check_b32455d340b4_2 e = expected check_b32455d340b4_2 ↔ applies check_b32455d340b4_2 e :=
  conclusion_iff check_b32455d340b4_2 e
example : tests check_b32455d340b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第二条（节选）　本市的预防职务犯罪工作适用本条例。
独立分句的直接适用与事项核对
-/
def check_42ecadf79dfa_2 : Rule :=
  ⟨none, "本市的预防职务犯罪工作", .direct, "本条例", false⟩
theorem rule_42ecadf79dfa_2 (e : Evidence) :
    review check_42ecadf79dfa_2 e = expected check_42ecadf79dfa_2 ↔ applies check_42ecadf79dfa_2 e :=
  conclusion_iff check_42ecadf79dfa_2 e
example : tests check_42ecadf79dfa_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
