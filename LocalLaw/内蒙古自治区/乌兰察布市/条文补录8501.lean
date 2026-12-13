import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第二条（节选）　本行政区域内农用地膜的生产、销售、使用和废旧农用地膜的回收利用及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_011a6b502191_2 : Rule :=
  ⟨none, "本行政区域内农用地膜的生产、销售、使用和废旧农用地膜的回收利用及其监督管理", .direct, "本条例", false⟩
theorem rule_011a6b502191_2 (e : Evidence) :
    review check_011a6b502191_2 e = expected check_011a6b502191_2 ↔ applies check_011a6b502191_2 e :=
  conclusion_iff check_011a6b502191_2 e
example : tests check_011a6b502191_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第二条（节选）　本条例适用于乌兰察布市城市规划区和建制镇规划区内园林绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_3b4c1bf9b062_2 : Rule :=
  ⟨none, "乌兰察布市城市规划区和建制镇规划区内园林绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_3b4c1bf9b062_2 (e : Evidence) :
    review check_3b4c1bf9b062_2 e = expected check_3b4c1bf9b062_2 ↔ applies check_3b4c1bf9b062_2 e :=
  conclusion_iff check_3b4c1bf9b062_2 e
example : tests check_3b4c1bf9b062_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第二条（节选）　市、旗县级人民政府所在地中心城区生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用及其监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_233a3a071395_2 : Rule :=
  ⟨none, "市、旗县级人民政府所在地中心城区生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_233a3a071395_2 (e : Evidence) :
    review check_233a3a071395_2 e = expected check_233a3a071395_2 ↔ applies check_233a3a071395_2 e :=
  conclusion_iff check_233a3a071395_2 e
example : tests check_233a3a071395_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第三十二条（节选）　市、旗县级人民政府所在地中心城区以外的苏木乡镇生活垃圾分类管理工作可以参照本条例执行。
可选参照与事项核对
-/
def check_233a3a071395_32 : Rule :=
  ⟨none, "市、旗县级人民政府所在地中心城区以外的苏木乡镇生活垃圾分类管理工作", .optional, "本条例执行", false⟩
theorem rule_233a3a071395_32 (e : Evidence) :
    review check_233a3a071395_32 e = expected check_233a3a071395_32 ↔ applies check_233a3a071395_32 e :=
  conclusion_iff check_233a3a071395_32 e
example : tests check_233a3a071395_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第三条（节选）　在两湖自然保护区以外的两湖流域从事规划、保护、治理、利用和监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_2eef9ef52d6b_3 : Rule :=
  ⟨none, "在两湖自然保护区以外的两湖流域从事规划、保护、治理、利用和监督管理等活动", .direct, "本条例", false⟩
theorem rule_2eef9ef52d6b_3 (e : Evidence) :
    review check_2eef9ef52d6b_3 e = expected check_2eef9ef52d6b_3 ↔ applies check_2eef9ef52d6b_3 e :=
  conclusion_iff check_2eef9ef52d6b_3 e
example : tests check_2eef9ef52d6b_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第三条（节选）　在辉腾锡勒草原从事规划、保护、治理、利用和监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_7453f5508b8e_3 : Rule :=
  ⟨none, "在辉腾锡勒草原从事规划、保护、治理、利用和监督管理等活动", .direct, "本条例", false⟩
theorem rule_7453f5508b8e_3 (e : Evidence) :
    review check_7453f5508b8e_3 e = expected check_7453f5508b8e_3 ↔ applies check_7453f5508b8e_3 e :=
  conclusion_iff check_7453f5508b8e_3 e
example : tests check_7453f5508b8e_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
