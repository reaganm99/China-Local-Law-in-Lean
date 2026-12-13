import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第二条（节选）　本市促进大连东北亚国际物流中心建设工作，适用本条例。
直接适用与事项核对
-/
def check_a847682e649c_2 : Rule :=
  ⟨none, "本市促进大连东北亚国际物流中心建设工作", .direct, "本条例", false⟩
theorem rule_a847682e649c_2 (e : Evidence) :
    review check_a847682e649c_2 e = expected check_a847682e649c_2 ↔ applies check_a847682e649c_2 e :=
  conclusion_iff check_a847682e649c_2 e
example : tests check_a847682e649c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第二条（节选）　本市促进大连区域性金融中心建设及其相关工作，适用本条例。
直接适用与事项核对
-/
def check_69e62f032dd4_2 : Rule :=
  ⟨none, "本市促进大连区域性金融中心建设及其相关工作", .direct, "本条例", false⟩
theorem rule_69e62f032dd4_2 (e : Evidence) :
    review check_69e62f032dd4_2 e = expected check_69e62f032dd4_2 ↔ applies check_69e62f032dd4_2 e :=
  conclusion_iff check_69e62f032dd4_2 e
example : tests check_69e62f032dd4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第二条（节选）　本条例适用于合作创新区的开发建设、管理及其相关服务等活动。
直接适用与事项核对
-/
def check_45c98f39f27d_2 : Rule :=
  ⟨none, "合作创新区的开发建设、管理及其相关服务等活动", .direct, "本条例", false⟩
theorem rule_45c98f39f27d_2 (e : Evidence) :
    review check_45c98f39f27d_2 e = expected check_45c98f39f27d_2 ↔ applies check_45c98f39f27d_2 e :=
  conclusion_iff check_45c98f39f27d_2 e
example : tests check_45c98f39f27d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第二条（节选）　市人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、战略性、长远性，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项，适用本规定。
直接适用与事项核对
-/
def check_99d4e1d7223e_2 : Rule :=
  ⟨none, "市人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、战略性、长远性，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_99d4e1d7223e_2 (e : Evidence) :
    review check_99d4e1d7223e_2 e = expected check_99d4e1d7223e_2 ↔ applies check_99d4e1d7223e_2 e :=
  conclusion_iff check_99d4e1d7223e_2 e
example : tests check_99d4e1d7223e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第二条（节选）　本规定适用于大连市行政区域内住房公积金的缴存、提取、使用、管理和监督。
直接适用与事项核对
-/
def check_13fe8609b061_2 : Rule :=
  ⟨none, "大连市行政区域内住房公积金的缴存、提取、使用、管理和监督", .direct, "本规定", false⟩
theorem rule_13fe8609b061_2 (e : Evidence) :
    review check_13fe8609b061_2 e = expected check_13fe8609b061_2 ↔ applies check_13fe8609b061_2 e :=
  conclusion_iff check_13fe8609b061_2 e
example : tests check_13fe8609b061_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第二十八条（节选）　城镇个体工商户、自由职业者缴存、提取和使用住房公积金的办法，参照本规定执行。
参照执行与事项核对
-/
def check_13fe8609b061_28 : Rule :=
  ⟨none, "城镇个体工商户、自由职业者缴存、提取和使用住房公积金的办法", .byReference, "本规定执行", false⟩
theorem rule_13fe8609b061_28 (e : Evidence) :
    review check_13fe8609b061_28 e = expected check_13fe8609b061_28 ↔ applies check_13fe8609b061_28 e :=
  conclusion_iff check_13fe8609b061_28 e
example : tests check_13fe8609b061_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第二条（节选）　在大连市行政区域内从事科技中介服务的单位和个人，适用本条例。
直接适用与事项核对
-/
def check_48f4f5e7cbf3_2 : Rule :=
  ⟨none, "在大连市行政区域内从事科技中介服务的单位和个人", .direct, "本条例", false⟩
theorem rule_48f4f5e7cbf3_2 (e : Evidence) :
    review check_48f4f5e7cbf3_2 e = expected check_48f4f5e7cbf3_2 ↔ applies check_48f4f5e7cbf3_2 e :=
  conclusion_iff check_48f4f5e7cbf3_2 e
example : tests check_48f4f5e7cbf3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第三条（节选）　大连市行政区域内的劳动和社会保险监察，适用本条例。
直接适用与事项核对
-/
def check_2b221d147d5a_3 : Rule :=
  ⟨none, "大连市行政区域内的劳动和社会保险监察", .direct, "本条例", false⟩
theorem rule_2b221d147d5a_3 (e : Evidence) :
    review check_2b221d147d5a_3 e = expected check_2b221d147d5a_3 ↔ applies check_2b221d147d5a_3 e :=
  conclusion_iff check_2b221d147d5a_3 e
example : tests check_2b221d147d5a_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第二条（节选）　大连市城市区域内商业网点的规划、建设和管理，适用本条例。
直接适用与事项核对
-/
def check_fbce7f0e6a3a_2 : Rule :=
  ⟨none, "大连市城市区域内商业网点的规划、建设和管理", .direct, "本条例", false⟩
theorem rule_fbce7f0e6a3a_2 (e : Evidence) :
    review check_fbce7f0e6a3a_2 e = expected check_fbce7f0e6a3a_2 ↔ applies check_fbce7f0e6a3a_2 e :=
  conclusion_iff check_fbce7f0e6a3a_2 e
example : tests check_fbce7f0e6a3a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二条（节选）　大连市行政区域内的城市市容管理，适用本条例。
直接适用与事项核对
-/
def check_9298c057eda6_2 : Rule :=
  ⟨none, "大连市行政区域内的城市市容管理", .direct, "本条例", false⟩
theorem rule_9298c057eda6_2 (e : Evidence) :
    review check_9298c057eda6_2 e = expected check_9298c057eda6_2 ↔ applies check_9298c057eda6_2 e :=
  conclusion_iff check_9298c057eda6_2 e
example : tests check_9298c057eda6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第四十八条（节选）　本市建制镇的容貌管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_9298c057eda6_48 : Rule :=
  ⟨none, "本市建制镇的容貌管理", .optional, "本条例执行", false⟩
theorem rule_9298c057eda6_48 (e : Evidence) :
    review check_9298c057eda6_48 e = expected check_9298c057eda6_48 ↔ applies check_9298c057eda6_48 e :=
  conclusion_iff check_9298c057eda6_48 e
example : tests check_9298c057eda6_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二条（节选）　大连市行政区域内的城市环境卫生管理，适用本条例。
直接适用与事项核对
-/
def check_48e1b85af5a7_2 : Rule :=
  ⟨none, "大连市行政区域内的城市环境卫生管理", .direct, "本条例", false⟩
theorem rule_48e1b85af5a7_2 (e : Evidence) :
    review check_48e1b85af5a7_2 e = expected check_48e1b85af5a7_2 ↔ applies check_48e1b85af5a7_2 e :=
  conclusion_iff check_48e1b85af5a7_2 e
example : tests check_48e1b85af5a7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二条（节选）　本条例适用于大连城市规划区及建制镇内公共绿地、单位附属绿地、居住区绿地、防护绿地、风景林地和风景名胜区绿地等城市绿化的规划、建设和管理。
直接适用与事项核对
-/
def check_a3e1d093d421_2 : Rule :=
  ⟨none, "大连城市规划区及建制镇内公共绿地、单位附属绿地、居住区绿地、防护绿地、风景林地和风景名胜区绿地等城市绿化的规划、建设和管理", .direct, "本条例", false⟩
theorem rule_a3e1d093d421_2 (e : Evidence) :
    review check_a3e1d093d421_2 e = expected check_a3e1d093d421_2 ↔ applies check_a3e1d093d421_2 e :=
  conclusion_iff check_a3e1d093d421_2 e
example : tests check_a3e1d093d421_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二条（节选）　大连市行政区域内循环经济发展工作，适用本条例。
直接适用与事项核对
-/
def check_97356cbeecd9_2 : Rule :=
  ⟨none, "大连市行政区域内循环经济发展工作", .direct, "本条例", false⟩
theorem rule_97356cbeecd9_2 (e : Evidence) :
    review check_97356cbeecd9_2 e = expected check_97356cbeecd9_2 ↔ applies check_97356cbeecd9_2 e :=
  conclusion_iff check_97356cbeecd9_2 e
example : tests check_97356cbeecd9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第二条（节选）　本市推进大连东北亚国际航运中心建设工作，适用本条例。
直接适用与事项核对
-/
def check_701ef0267459_2 : Rule :=
  ⟨none, "本市推进大连东北亚国际航运中心建设工作", .direct, "本条例", false⟩
theorem rule_701ef0267459_2 (e : Evidence) :
    review check_701ef0267459_2 e = expected check_701ef0267459_2 ↔ applies check_701ef0267459_2 e :=
  conclusion_iff check_701ef0267459_2 e
example : tests check_701ef0267459_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第二条（节选）　本市行政区域内的教育督导工作，适用本条例。
直接适用与事项核对
-/
def check_d7e5847b1a5c_2 : Rule :=
  ⟨some "本市行政区域内", "的教育督导工作", .direct, "本条例", false⟩
theorem rule_d7e5847b1a5c_2 (e : Evidence) :
    review check_d7e5847b1a5c_2 e = expected check_d7e5847b1a5c_2 ↔ applies check_d7e5847b1a5c_2 e :=
  conclusion_iff check_d7e5847b1a5c_2 e
example : tests check_d7e5847b1a5c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第二条（节选）　在本市行政区域内的和在本市行政区域内组织的到本市以外或者境外的旅游活动，为旅游活动提供服务的经营活动，以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_fbac4d2b03b2_2 : Rule :=
  ⟨some "在本市行政区域内", "的和在本市行政区域内组织的到本市以外或者境外的旅游活动，为旅游活动提供服务的经营活动，以及相关管理活动", .direct, "本条例", false⟩
theorem rule_fbac4d2b03b2_2 (e : Evidence) :
    review check_fbac4d2b03b2_2 e = expected check_fbac4d2b03b2_2 ↔ applies check_fbac4d2b03b2_2 e :=
  conclusion_iff check_fbac4d2b03b2_2 e
example : tests check_fbac4d2b03b2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第三条（节选）　大连市辖区内特种海产品资源的保护、增养殖及采捕，适用本条例。
直接适用与事项核对
-/
def check_dd30426d3c99_3 : Rule :=
  ⟨none, "大连市辖区内特种海产品资源的保护、增养殖及采捕", .direct, "本条例", false⟩
theorem rule_dd30426d3c99_3 (e : Evidence) :
    review check_dd30426d3c99_3 e = expected check_dd30426d3c99_3 ↔ applies check_dd30426d3c99_3 e :=
  conclusion_iff check_dd30426d3c99_3 e
example : tests check_dd30426d3c99_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第二条（节选）　本条例适用于大连市辖区内风景名胜区的管理。
直接适用与事项核对
-/
def check_5dda7c4c56ac_2 : Rule :=
  ⟨none, "大连市辖区内风景名胜区的管理", .direct, "本条例", false⟩
theorem rule_5dda7c4c56ac_2 (e : Evidence) :
    review check_5dda7c4c56ac_2 e = expected check_5dda7c4c56ac_2 ↔ applies check_5dda7c4c56ac_2 e :=
  conclusion_iff check_5dda7c4c56ac_2 e
example : tests check_5dda7c4c56ac_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第二条（节选）　大连港口的规划、建设、维护、经营、管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_073d63c669fb_2 : Rule :=
  ⟨none, "大连港口的规划、建设、维护、经营、管理及其相关活动", .direct, "本条例", false⟩
theorem rule_073d63c669fb_2 (e : Evidence) :
    review check_073d63c669fb_2 e = expected check_073d63c669fb_2 ↔ applies check_073d63c669fb_2 e :=
  conclusion_iff check_073d63c669fb_2 e
example : tests check_073d63c669fb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
