import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二条（节选）　本条例适用于资阳市中心城区山体保护活动。
直接适用与事项核对
-/
def check_a770aac2e55d_2 : Rule :=
  ⟨none, "资阳市中心城区山体保护活动", .direct, "本条例", false⟩
theorem rule_a770aac2e55d_2 (e : Evidence) :
    review check_a770aac2e55d_2 e = expected check_a770aac2e55d_2 ↔ applies check_a770aac2e55d_2 e :=
  conclusion_iff check_a770aac2e55d_2 e
example : tests check_a770aac2e55d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第二条（节选）　本条例适用于资阳市中心城区市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_c5a06f06bd49_2 : Rule :=
  ⟨none, "资阳市中心城区市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_c5a06f06bd49_2 (e : Evidence) :
    review check_c5a06f06bd49_2 e = expected check_c5a06f06bd49_2 ↔ applies check_c5a06f06bd49_2 e :=
  conclusion_iff check_c5a06f06bd49_2 e
example : tests check_c5a06f06bd49_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七十七条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_463c8cd5aa99_77 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_463c8cd5aa99_77 (e : Evidence) :
    review check_463c8cd5aa99_77 e = expected check_463c8cd5aa99_77 ↔ applies check_463c8cd5aa99_77 e :=
  conclusion_iff check_463c8cd5aa99_77 e
example : tests check_463c8cd5aa99_77 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二条（节选）　本条例适用于资阳市行政区域内的优化营商环境工作。
直接适用与事项核对
-/
def check_e2b28ad575cd_2 : Rule :=
  ⟨none, "资阳市行政区域内的优化营商环境工作", .direct, "本条例", false⟩
theorem rule_e2b28ad575cd_2 (e : Evidence) :
    review check_e2b28ad575cd_2 e = expected check_e2b28ad575cd_2 ↔ applies check_e2b28ad575cd_2 e :=
  conclusion_iff check_e2b28ad575cd_2 e
example : tests check_e2b28ad575cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第二条（节选）　本条例适用于资阳市城区建筑垃圾的产生、排放、运输、消纳、利用等处置活动及其监督管理。
直接适用与事项核对
-/
def check_5652cb56fbaf_2 : Rule :=
  ⟨none, "资阳市城区建筑垃圾的产生、排放、运输、消纳、利用等处置活动及其监督管理", .direct, "本条例", false⟩
theorem rule_5652cb56fbaf_2 (e : Evidence) :
    review check_5652cb56fbaf_2 e = expected check_5652cb56fbaf_2 ↔ applies check_5652cb56fbaf_2 e :=
  conclusion_iff check_5652cb56fbaf_2 e
example : tests check_5652cb56fbaf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第三十五条（节选）　市、县人民政府所在地城市规划区外的建筑垃圾管理可以参照本条例执行。
可选参照与事项核对
-/
def check_5652cb56fbaf_35 : Rule :=
  ⟨none, "市、县人民政府所在地城市规划区外的建筑垃圾管理", .optional, "本条例执行", false⟩
theorem rule_5652cb56fbaf_35 (e : Evidence) :
    review check_5652cb56fbaf_35 e = expected check_5652cb56fbaf_35 ↔ applies check_5652cb56fbaf_35 e :=
  conclusion_iff check_5652cb56fbaf_35 e
example : tests check_5652cb56fbaf_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第二条（节选）　本条例适用于资阳市城区机动车停车设施的规划、建设、使用和机动车停车管理、服务、收费等活动。
直接适用与事项核对
-/
def check_be2d2b58c510_2 : Rule :=
  ⟨none, "资阳市城区机动车停车设施的规划、建设、使用和机动车停车管理、服务、收费等活动", .direct, "本条例", false⟩
theorem rule_be2d2b58c510_2 (e : Evidence) :
    review check_be2d2b58c510_2 e = expected check_be2d2b58c510_2 ↔ applies check_be2d2b58c510_2 e :=
  conclusion_iff check_be2d2b58c510_2 e
example : tests check_be2d2b58c510_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二条（节选）　本条例适用于资阳市行政区域内大气污染防治及其监督管理活动。
直接适用与事项核对
-/
def check_575e05332953_2 : Rule :=
  ⟨none, "资阳市行政区域内大气污染防治及其监督管理活动", .direct, "本条例", false⟩
theorem rule_575e05332953_2 (e : Evidence) :
    review check_575e05332953_2 e = expected check_575e05332953_2 ↔ applies check_575e05332953_2 e :=
  conclusion_iff check_575e05332953_2 e
example : tests check_575e05332953_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第二条（节选）　本条例适用于资阳市行政区域内的物业管理及其监督管理活动。
直接适用与事项核对
-/
def check_8a1feecfd901_2 : Rule :=
  ⟨none, "资阳市行政区域内的物业管理及其监督管理活动", .direct, "本条例", false⟩
theorem rule_8a1feecfd901_2 (e : Evidence) :
    review check_8a1feecfd901_2 e = expected check_8a1feecfd901_2 ↔ applies check_8a1feecfd901_2 e :=
  conclusion_iff check_8a1feecfd901_2 e
example : tests check_8a1feecfd901_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
