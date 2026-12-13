import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第二条（节选）　本市行政区域内城镇开发边界范围以外的宅基地上村民自建住房的规划、用地、建设等管理服务活动，适用本条例。
直接适用与事项核对
-/
def check_c797a636dfcc_2 : Rule :=
  ⟨some "本市行政区域内", "城镇开发边界范围以外的宅基地上村民自建住房的规划、用地、建设等管理服务活动", .direct, "本条例", false⟩
theorem rule_c797a636dfcc_2 (e : Evidence) :
    review check_c797a636dfcc_2 e = expected check_c797a636dfcc_2 ↔ applies check_c797a636dfcc_2 e :=
  conclusion_iff check_c797a636dfcc_2 e
example : tests check_c797a636dfcc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第二条（节选）　国有土地上房屋征收与补偿不适用本条例。
排除适用与事项核对
-/
def check_fc9e81568cf3_2 : Rule :=
  ⟨none, "国有土地上房屋征收与补偿", .exclude, "本条例", false⟩
theorem rule_fc9e81568cf3_2 (e : Evidence) :
    review check_fc9e81568cf3_2 e = expected check_fc9e81568cf3_2 ↔ applies check_fc9e81568cf3_2 e :=
  conclusion_iff check_fc9e81568cf3_2 e
example : tests check_fc9e81568cf3_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第二条（节选）　本市城区机动车停车设施的规划与建设、机动车停车服务与管理等活动，适用本条例。
直接适用与事项核对
-/
def check_93cc26c20709_2 : Rule :=
  ⟨none, "本市城区机动车停车设施的规划与建设、机动车停车服务与管理等活动", .direct, "本条例", false⟩
theorem rule_93cc26c20709_2 (e : Evidence) :
    review check_93cc26c20709_2 e = expected check_93cc26c20709_2 ↔ applies check_93cc26c20709_2 e :=
  conclusion_iff check_93cc26c20709_2 e
example : tests check_93cc26c20709_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第二十九条（节选）　各县（市）、石龙区参照本条例执行。
参照执行与事项核对
-/
def check_93cc26c20709_29 : Rule :=
  ⟨none, "各县（市）、石龙区", .byReference, "本条例执行", false⟩
theorem rule_93cc26c20709_29 (e : Evidence) :
    review check_93cc26c20709_29 e = expected check_93cc26c20709_29 ↔ applies check_93cc26c20709_29 e :=
  conclusion_iff check_93cc26c20709_29 e
example : tests check_93cc26c20709_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第二条（节选）　本条例适用于本市市区城市规划区和县（市）、石龙区人民政府所在地规划区内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_64d87ce544c6_2 : Rule :=
  ⟨none, "本市市区城市规划区和县（市）、石龙区人民政府所在地规划区内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_64d87ce544c6_2 (e : Evidence) :
    review check_64d87ce544c6_2 e = expected check_64d87ce544c6_2 ↔ applies check_64d87ce544c6_2 e :=
  conclusion_iff check_64d87ce544c6_2 e
example : tests check_64d87ce544c6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
