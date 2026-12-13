import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第四十二条（节选）　本条例关于县（市、区）人民政府的规定，适用于高新技术开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_12861f829f4b_42 : Rule :=
  ⟨none, "高新技术开发区管委会和滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_12861f829f4b_42 (e : Evidence) :
    review check_12861f829f4b_42 e = expected check_12861f829f4b_42 ↔ applies check_12861f829f4b_42 e :=
  conclusion_iff check_12861f829f4b_42 e
example : tests check_12861f829f4b_42 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第五十条（节选）　本条例关于县级人民政府的规定，适用于衡水高新技术产业开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_43f60a68e5f4_50 : Rule :=
  ⟨none, "衡水高新技术产业开发区管委会和滨湖新区管委会", .direct, "本条例关于县级人民政府的规定", false⟩
theorem rule_43f60a68e5f4_50 (e : Evidence) :
    review check_43f60a68e5f4_50 e = expected check_43f60a68e5f4_50 ↔ applies check_43f60a68e5f4_50 e :=
  conclusion_iff check_43f60a68e5f4_50 e
example : tests check_43f60a68e5f4_50 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第四十六条（节选）　本条例关于县级人民政府的规定适用于衡水市高新技术产业开发区管理委员会和滨湖新区管理委员会。
本地文件明列的适用事项或地域
-/
def check_c03a27a1bde6_46 : Rule :=
  ⟨none, "衡水市高新技术产业开发区管理委员会和滨湖新区管理委员会", .direct, "本条例关于县级人民政府的规定", false⟩
theorem rule_c03a27a1bde6_46 (e : Evidence) :
    review check_c03a27a1bde6_46 e = expected check_c03a27a1bde6_46 ↔ applies check_c03a27a1bde6_46 e :=
  conclusion_iff check_c03a27a1bde6_46 e
example : tests check_c03a27a1bde6_46 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第五十四条（节选）　本条例关于县（市、区）人民政府的规定，适用于衡水高新区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_08883c70dd4b_54 : Rule :=
  ⟨none, "衡水高新区管委会和滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_08883c70dd4b_54 (e : Evidence) :
    review check_08883c70dd4b_54 e = expected check_08883c70dd4b_54 ↔ applies check_08883c70dd4b_54 e :=
  conclusion_iff check_08883c70dd4b_54 e
example : tests check_08883c70dd4b_54 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第五十条（节选）　本条例关于县（市、区）人民政府的规定，适用于高新技术开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_9967c2792ecc_50 : Rule :=
  ⟨none, "高新技术开发区管委会和滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_9967c2792ecc_50 (e : Evidence) :
    review check_9967c2792ecc_50 e = expected check_9967c2792ecc_50 ↔ applies check_9967c2792ecc_50 e :=
  conclusion_iff check_9967c2792ecc_50 e
example : tests check_9967c2792ecc_50 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第二十一条（节选）　本规定关于县级人民政府的规定，适用于衡水高新技术产业开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_9eefe054f758_21 : Rule :=
  ⟨none, "衡水高新技术产业开发区管委会和滨湖新区管委会", .direct, "本规定关于县级人民政府的规定", false⟩
theorem rule_9eefe054f758_21 (e : Evidence) :
    review check_9eefe054f758_21 e = expected check_9eefe054f758_21 ↔ applies check_9eefe054f758_21 e :=
  conclusion_iff check_9eefe054f758_21 e
example : tests check_9eefe054f758_21 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第三十五条（节选）　本条例关于县（市、区）人民政府的规定，适用于衡水市高新技术开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_a072fd6734b9_35 : Rule :=
  ⟨none, "衡水市高新技术开发区管委会和滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_a072fd6734b9_35 (e : Evidence) :
    review check_a072fd6734b9_35 e = expected check_a072fd6734b9_35 ↔ applies check_a072fd6734b9_35 e :=
  conclusion_iff check_a072fd6734b9_35 e
example : tests check_a072fd6734b9_35 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第三十五条（节选）　本条例关于县（市、区）人民政府的规定，适用于衡水市高新技术开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_ccd1e62d2979_35 : Rule :=
  ⟨none, "衡水市高新技术开发区管委会和滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_ccd1e62d2979_35 (e : Evidence) :
    review check_ccd1e62d2979_35 e = expected check_ccd1e62d2979_35 ↔ applies check_ccd1e62d2979_35 e :=
  conclusion_iff check_ccd1e62d2979_35 e
example : tests check_ccd1e62d2979_35 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第三十四条（节选）　本条例关于县级人民政府的规定，适用于衡水高新技术产业开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_a9f786702985_34 : Rule :=
  ⟨none, "衡水高新技术产业开发区管委会和滨湖新区管委会", .direct, "本条例关于县级人民政府的规定", false⟩
theorem rule_a9f786702985_34 (e : Evidence) :
    review check_a9f786702985_34 e = expected check_a9f786702985_34 ↔ applies check_a9f786702985_34 e :=
  conclusion_iff check_a9f786702985_34 e
example : tests check_a9f786702985_34 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第六十四条（节选）　本条例关于县（市、区）人民政府的规定，适用于衡水市高新技术开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_56d1cfab6dd6_64 : Rule :=
  ⟨none, "衡水市高新技术开发区管委会和滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_56d1cfab6dd6_64 (e : Evidence) :
    review check_56d1cfab6dd6_64 e = expected check_56d1cfab6dd6_64 ↔ applies check_56d1cfab6dd6_64 e :=
  conclusion_iff check_56d1cfab6dd6_64 e
example : tests check_56d1cfab6dd6_64 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第二十二条（节选）　本规定关于县级人民政府的规定，适用于衡水高新技术产业开发区管理委员会和滨湖新区管理委员会。
本地文件明列的适用事项或地域
-/
def check_30e576357e9a_22 : Rule :=
  ⟨none, "衡水高新技术产业开发区管理委员会和滨湖新区管理委员会", .direct, "本规定关于县级人民政府的规定", false⟩
theorem rule_30e576357e9a_22 (e : Evidence) :
    review check_30e576357e9a_22 e = expected check_30e576357e9a_22 ↔ applies check_30e576357e9a_22 e :=
  conclusion_iff check_30e576357e9a_22 e
example : tests check_30e576357e9a_22 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第三十一条（节选）　本条例关于县（市、区）人民政府的规定，适用于衡水高新技术开发区管委会、滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_64c2593cbcf4_31 : Rule :=
  ⟨none, "衡水高新技术开发区管委会、滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_64c2593cbcf4_31 (e : Evidence) :
    review check_64c2593cbcf4_31 e = expected check_64c2593cbcf4_31 ↔ applies check_64c2593cbcf4_31 e :=
  conclusion_iff check_64c2593cbcf4_31 e
example : tests check_64c2593cbcf4_31 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第五十一条（节选）　本条例关于县级人民政府的规定，适用于衡水高新技术产业开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_3c3275fb22f5_51 : Rule :=
  ⟨none, "衡水高新技术产业开发区管委会和滨湖新区管委会", .direct, "本条例关于县级人民政府的规定", false⟩
theorem rule_3c3275fb22f5_51 (e : Evidence) :
    review check_3c3275fb22f5_51 e = expected check_3c3275fb22f5_51 ↔ applies check_3c3275fb22f5_51 e :=
  conclusion_iff check_3c3275fb22f5_51 e
example : tests check_3c3275fb22f5_51 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第五十二条（节选）　本条例关于县（市、区）人民政府的规定，适用于衡水市高新技术开发区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_3c866d3e024b_52 : Rule :=
  ⟨none, "衡水市高新技术开发区管委会和滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_3c866d3e024b_52 (e : Evidence) :
    review check_3c866d3e024b_52 e = expected check_3c866d3e024b_52 ↔ applies check_3c866d3e024b_52 e :=
  conclusion_iff check_3c866d3e024b_52 e
example : tests check_3c866d3e024b_52 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第二十八条（节选）　本条例关于县（市、区）人民政府的规定，适用于衡水高新区管委会和滨湖新区管委会。
本地文件明列的适用事项或地域
-/
def check_21ca395ce06e_28 : Rule :=
  ⟨none, "衡水高新区管委会和滨湖新区管委会", .direct, "本条例关于县（市、区）人民政府的规定", false⟩
theorem rule_21ca395ce06e_28 (e : Evidence) :
    review check_21ca395ce06e_28 e = expected check_21ca395ce06e_28 ↔ applies check_21ca395ce06e_28 e :=
  conclusion_iff check_21ca395ce06e_28 e
example : tests check_21ca395ce06e_28 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
