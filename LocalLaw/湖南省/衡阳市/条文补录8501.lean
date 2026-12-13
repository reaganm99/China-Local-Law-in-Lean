import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第四十八条（节选）　地方性法规的修改、废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_1085f4ddfce7_48 : Rule :=
  ⟨none, "地方性法规的修改、废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_1085f4ddfce7_48 (e : Evidence) :
    review check_1085f4ddfce7_48 e = expected check_1085f4ddfce7_48 ↔ applies check_1085f4ddfce7_48 e :=
  conclusion_iff check_1085f4ddfce7_48 e
example : tests check_1085f4ddfce7_48 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第二十六条（节选）　各类工业园区内秸秆露天禁烧、综合利用及其监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_d9b303518fd9_26 : Rule :=
  ⟨none, "各类工业园区内秸秆露天禁烧、综合利用及其监督管理", .byReference, "本条例执行", false⟩
theorem rule_d9b303518fd9_26 (e : Evidence) :
    review check_d9b303518fd9_26 e = expected check_d9b303518fd9_26 ↔ applies check_d9b303518fd9_26 e :=
  conclusion_iff check_d9b303518fd9_26 e
example : tests check_d9b303518fd9_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第二条（节选）　本市行政区域内城镇规划区以外的农村村民新建、改建、扩建住房的建设活动及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_200235256754_2 : Rule :=
  ⟨some "本市行政区域内", "城镇规划区以外的农村村民新建、改建、扩建住房的建设活动及其监督管理", .direct, "本条例", false⟩
theorem rule_200235256754_2 (e : Evidence) :
    review check_200235256754_2 e = expected check_200235256754_2 ↔ applies check_200235256754_2 e :=
  conclusion_iff check_200235256754_2 e
example : tests check_200235256754_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第二十七条（节选）　街道办事处管辖范围内的农村村民住房建设管理参照本条例执行。
参照执行与事项核对
-/
def check_200235256754_27 : Rule :=
  ⟨none, "街道办事处管辖范围内的农村村民住房建设管理", .byReference, "本条例执行", false⟩
theorem rule_200235256754_27 (e : Evidence) :
    review check_200235256754_27 e = expected check_200235256754_27 ↔ applies check_200235256754_27 e :=
  conclusion_iff check_200235256754_27 e
example : tests check_200235256754_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第二条（节选）　南岳区行政区域内的规划建设、城乡管理和环境保护等适用本条例。
直接适用与事项核对
-/
def check_9713ae27cae4_2 : Rule :=
  ⟨none, "南岳区行政区域内的规划建设、城乡管理和环境保护等", .direct, "本条例", false⟩
theorem rule_9713ae27cae4_2 (e : Evidence) :
    review check_9713ae27cae4_2 e = expected check_9713ae27cae4_2 ↔ applies check_9713ae27cae4_2 e :=
  conclusion_iff check_9713ae27cae4_2 e
example : tests check_9713ae27cae4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第三十四条（节选）　各类工业园区、开发区管理机构开展文明行为促进工作，参照本条例执行。
参照执行与事项核对
-/
def check_5c08062ae83b_34 : Rule :=
  ⟨none, "各类工业园区、开发区管理机构开展文明行为促进工作", .byReference, "本条例执行", false⟩
theorem rule_5c08062ae83b_34 (e : Evidence) :
    review check_5c08062ae83b_34 e = expected check_5c08062ae83b_34 ↔ applies check_5c08062ae83b_34 e :=
  conclusion_iff check_5c08062ae83b_34 e
example : tests check_5c08062ae83b_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第二条（节选）　本市行政区域内城市建成区以及市、县（市、区）人民政府确定实行城市化管理的其他区域，停车设施的规划、建设、管理以及机动车停车秩序、停车服务适用本条例。
直接适用与事项核对
-/
def check_6354d1eb0403_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区以及市、县（市、区）人民政府确定实行城市化管理的其他区域，停车设施的规划、建设、管理以及机动车停车秩序、停车服务", .direct, "本条例", false⟩
theorem rule_6354d1eb0403_2 (e : Evidence) :
    review check_6354d1eb0403_2 e = expected check_6354d1eb0403_2 ↔ applies check_6354d1eb0403_2 e :=
  conclusion_iff check_6354d1eb0403_2 e
example : tests check_6354d1eb0403_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
