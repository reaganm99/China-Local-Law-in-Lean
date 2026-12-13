import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第二条（节选）　本市中心城区和县（市）人民政府所在地镇建成区内犬只的免疫、登记、饲养以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_039b165116c3_2 : Rule :=
  ⟨none, "本市中心城区和县（市）人民政府所在地镇建成区内犬只的免疫、登记、饲养以及相关管理活动", .direct, "本条例", false⟩
theorem rule_039b165116c3_2 (e : Evidence) :
    review check_039b165116c3_2 e = expected check_039b165116c3_2 ↔ applies check_039b165116c3_2 e :=
  conclusion_iff check_039b165116c3_2 e
example : tests check_039b165116c3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第二条（节选）　本市市区中心城区规划建成区和铁东区所属的镇区规划建成区范围内的规划监察工作适用本条例。
直接适用与事项核对
-/
def check_238cbec332b4_2 : Rule :=
  ⟨none, "本市市区中心城区规划建成区和铁东区所属的镇区规划建成区范围内的规划监察工作", .direct, "本条例", false⟩
theorem rule_238cbec332b4_2 (e : Evidence) :
    review check_238cbec332b4_2 e = expected check_238cbec332b4_2 ↔ applies check_238cbec332b4_2 e :=
  conclusion_iff check_238cbec332b4_2 e
example : tests check_238cbec332b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第二条（节选）　各县（市）可以参照本条例执行。
可选参照与事项核对
-/
def check_9322af48ef0a_2 : Rule :=
  ⟨none, "各县（市）", .optional, "本条例执行", false⟩
theorem rule_9322af48ef0a_2 (e : Evidence) :
    review check_9322af48ef0a_2 e = expected check_9322af48ef0a_2 ↔ applies check_9322af48ef0a_2 e :=
  conclusion_iff check_9322af48ef0a_2 e
example : tests check_9322af48ef0a_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第二条（节选）　本条例适用于本市城市规划区中心城区。
直接适用与事项核对
-/
def check_3161adc50523_2 : Rule :=
  ⟨none, "本市城市规划区中心城区", .direct, "本条例", false⟩
theorem rule_3161adc50523_2 (e : Evidence) :
    review check_3161adc50523_2 e = expected check_3161adc50523_2 ↔ applies check_3161adc50523_2 e :=
  conclusion_iff check_3161adc50523_2 e
example : tests check_3161adc50523_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第三十二条（节选）　各县（市）可以参照本条例执行。
可选参照与事项核对
-/
def check_3161adc50523_32 : Rule :=
  ⟨none, "各县（市）", .optional, "本条例执行", false⟩
theorem rule_3161adc50523_32 (e : Evidence) :
    review check_3161adc50523_32 e = expected check_3161adc50523_32 ↔ applies check_3161adc50523_32 e :=
  conclusion_iff check_3161adc50523_32 e
example : tests check_3161adc50523_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文节选
第二条（节选）　本规定适用于本市市区和县（市）人民政府所在地建成区。
直接适用与事项核对
-/
def check_c4fd5cca57f8_2 : Rule :=
  ⟨none, "本市市区和县（市）人民政府所在地建成区", .direct, "本规定", false⟩
theorem rule_c4fd5cca57f8_2 (e : Evidence) :
    review check_c4fd5cca57f8_2 e = expected check_c4fd5cca57f8_2 ↔ applies check_c4fd5cca57f8_2 e :=
  conclusion_iff check_c4fd5cca57f8_2 e
example : tests check_c4fd5cca57f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第二条（节选）　在市区建成区内城市道路，居民住宅小区业主共有的和公园、广场、步行街等公共场所的道路、场地上从事挖掘活动的，适用本条例。
直接适用与事项核对
-/
def check_8fee130c769f_2 : Rule :=
  ⟨none, "在市区建成区内城市道路，居民住宅小区业主共有的和公园、广场、步行街等公共场所的道路、场地上从事挖掘活动的", .direct, "本条例", false⟩
theorem rule_8fee130c769f_2 (e : Evidence) :
    review check_8fee130c769f_2 e = expected check_8fee130c769f_2 ↔ applies check_8fee130c769f_2 e :=
  conclusion_iff check_8fee130c769f_2 e
example : tests check_8fee130c769f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第二十二条（节选）　各县（市）可以参照本条例执行。
可选参照与事项核对
-/
def check_8fee130c769f_22 : Rule :=
  ⟨none, "各县（市）", .optional, "本条例执行", false⟩
theorem rule_8fee130c769f_22 (e : Evidence) :
    review check_8fee130c769f_22 e = expected check_8fee130c769f_22 ↔ applies check_8fee130c769f_22 e :=
  conclusion_iff check_8fee130c769f_22 e
example : tests check_8fee130c769f_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第二条（节选）　市、县（市）人民政府所在地城市建成区停车场规划、建设、使用和停车管理、服务适用本条例。
直接适用与事项核对
-/
def check_c5f4d9d4e108_2 : Rule :=
  ⟨none, "市、县（市）人民政府所在地城市建成区停车场规划、建设、使用和停车管理、服务", .direct, "本条例", false⟩
theorem rule_c5f4d9d4e108_2 (e : Evidence) :
    review check_c5f4d9d4e108_2 e = expected check_c5f4d9d4e108_2 ↔ applies check_c5f4d9d4e108_2 e :=
  conclusion_iff check_c5f4d9d4e108_2 e
example : tests check_c5f4d9d4e108_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
