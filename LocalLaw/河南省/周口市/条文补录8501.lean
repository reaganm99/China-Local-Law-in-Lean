import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第三十五条（节选）　开发区、示范区公园的规划、建设、服务和管理，参照本条例执行。
参照执行与事项核对
-/
def check_e469d20e0ef2_35 : Rule :=
  ⟨none, "开发区、示范区公园的规划、建设、服务和管理", .byReference, "本条例执行", false⟩
theorem rule_e469d20e0ef2_35 (e : Evidence) :
    review check_e469d20e0ef2_35 e = expected check_e469d20e0ef2_35 ↔ applies check_e469d20e0ef2_35 e :=
  conclusion_iff check_e469d20e0ef2_35 e
example : tests check_e469d20e0ef2_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域的市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_36b59f62c8a6_2 : Rule :=
  ⟨none, "本市实行城市化管理区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_36b59f62c8a6_2 (e : Evidence) :
    review check_36b59f62c8a6_2 e = expected check_36b59f62c8a6_2 ↔ applies check_36b59f62c8a6_2 e :=
  conclusion_iff check_36b59f62c8a6_2 e
example : tests check_36b59f62c8a6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第二条（节选）　本条例适用于本市城市规划区和县（市）人民政府所在地规划区城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_c638dae2c9b7_2 : Rule :=
  ⟨none, "本市城市规划区和县（市）人民政府所在地规划区城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_c638dae2c9b7_2 (e : Evidence) :
    review check_c638dae2c9b7_2 e = expected check_c638dae2c9b7_2 ↔ applies check_c638dae2c9b7_2 e :=
  conclusion_iff check_c638dae2c9b7_2 e
example : tests check_c638dae2c9b7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第二条（节选）　国家、省管理的水事事项不适用本条例。
排除适用与事项核对
-/
def check_15da487a9699_2 : Rule :=
  ⟨none, "国家、省管理的水事事项", .exclude, "本条例", false⟩
theorem rule_15da487a9699_2 (e : Evidence) :
    review check_15da487a9699_2 e = expected check_15da487a9699_2 ↔ applies check_15da487a9699_2 e :=
  conclusion_iff check_15da487a9699_2 e
example : tests check_15da487a9699_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第二条（节选）　淮阳龙湖的规划建设、保护利用、监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_9205a9b4e796_2 : Rule :=
  ⟨none, "淮阳龙湖的规划建设、保护利用、监督管理等活动", .direct, "本条例", false⟩
theorem rule_9205a9b4e796_2 (e : Evidence) :
    review check_9205a9b4e796_2 e = expected check_9205a9b4e796_2 ↔ applies check_9205a9b4e796_2 e :=
  conclusion_iff check_9205a9b4e796_2 e
example : tests check_9205a9b4e796_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第五十四条（节选）　利用贾鲁河流域水资源进行灌溉的区域的水生态保护、高质量发展等，参照本条例执行。
参照执行与事项核对
-/
def check_d6b620e80e3c_54 : Rule :=
  ⟨none, "利用贾鲁河流域水资源进行灌溉的区域的水生态保护、高质量发展等", .byReference, "本条例执行", false⟩
theorem rule_d6b620e80e3c_54 (e : Evidence) :
    review check_d6b620e80e3c_54 e = expected check_d6b620e80e3c_54 ↔ applies check_d6b620e80e3c_54 e :=
  conclusion_iff check_d6b620e80e3c_54 e
example : tests check_d6b620e80e3c_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二条（节选）　农高区范围内的规划建设、创新发展、服务保障以及相关活动适用本条例。
直接适用与事项核对
-/
def check_35dabc10bc83_2 : Rule :=
  ⟨none, "农高区范围内的规划建设、创新发展、服务保障以及相关活动", .direct, "本条例", false⟩
theorem rule_35dabc10bc83_2 (e : Evidence) :
    review check_35dabc10bc83_2 e = expected check_35dabc10bc83_2 ↔ applies check_35dabc10bc83_2 e :=
  conclusion_iff check_35dabc10bc83_2 e
example : tests check_35dabc10bc83_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
