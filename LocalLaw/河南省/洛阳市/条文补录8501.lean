import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第二条（节选）　本条例适用于二里头遗址的保护、管理、研究、利用以及相关活动。
直接适用与事项核对
-/
def check_025ef944d995_2 : Rule :=
  ⟨none, "二里头遗址的保护、管理、研究、利用以及相关活动", .direct, "本条例", false⟩
theorem rule_025ef944d995_2 (e : Evidence) :
    review check_025ef944d995_2 e = expected check_025ef944d995_2 ↔ applies check_025ef944d995_2 e :=
  conclusion_iff check_025ef944d995_2 e
example : tests check_025ef944d995_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第六十八条（节选）　未设建制镇的工矿区、农场、林场、水库、驻军等区域参照本条例执行。
参照执行与事项核对
-/
def check_a3a759068a4b_68 : Rule :=
  ⟨none, "未设建制镇的工矿区、农场、林场、水库、驻军等区域", .byReference, "本条例执行", false⟩
theorem rule_a3a759068a4b_68 (e : Evidence) :
    review check_a3a759068a4b_68 e = expected check_a3a759068a4b_68 ↔ applies check_a3a759068a4b_68 e :=
  conclusion_iff check_a3a759068a4b_68 e
example : tests check_a3a759068a4b_68 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第三条（节选）　本市城市中小学校、幼儿园的规划建设管理，适用本条例。
直接适用与事项核对
-/
def check_9ad8c88dbd6b_3 : Rule :=
  ⟨none, "本市城市中小学校、幼儿园的规划建设管理", .direct, "本条例", false⟩
theorem rule_9ad8c88dbd6b_3 (e : Evidence) :
    review check_9ad8c88dbd6b_3 e = expected check_9ad8c88dbd6b_3 ↔ applies check_9ad8c88dbd6b_3 e :=
  conclusion_iff check_9ad8c88dbd6b_3 e
example : tests check_9ad8c88dbd6b_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二条（节选）　本市城市建成区，县人民政府所在地建成区的城市市容和环境卫生管理适用本条例。
直接适用与事项核对
-/
def check_093afb1bf54f_2 : Rule :=
  ⟨none, "本市城市建成区，县人民政府所在地建成区的城市市容和环境卫生管理", .direct, "本条例", false⟩
theorem rule_093afb1bf54f_2 (e : Evidence) :
    review check_093afb1bf54f_2 e = expected check_093afb1bf54f_2 ↔ applies check_093afb1bf54f_2 e :=
  conclusion_iff check_093afb1bf54f_2 e
example : tests check_093afb1bf54f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第四十五条（节选）　城市建成区以外的建制镇、独立工矿区、旅游景区的市容环境卫生管理工作参照本条例执行。
参照执行与事项核对
-/
def check_093afb1bf54f_45 : Rule :=
  ⟨none, "城市建成区以外的建制镇、独立工矿区、旅游景区的市容环境卫生管理工作", .byReference, "本条例执行", false⟩
theorem rule_093afb1bf54f_45 (e : Evidence) :
    review check_093afb1bf54f_45 e = expected check_093afb1bf54f_45 ↔ applies check_093afb1bf54f_45 e :=
  conclusion_iff check_093afb1bf54f_45 e
example : tests check_093afb1bf54f_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第三十五条（节选）　城市河渠名录中在城市规划区外的渠道的保护管理参照本条例执行。
参照执行与事项核对
-/
def check_cb13cb02385b_35 : Rule :=
  ⟨none, "城市河渠名录中在城市规划区外的渠道的保护管理", .byReference, "本条例执行", false⟩
theorem rule_cb13cb02385b_35 (e : Evidence) :
    review check_cb13cb02385b_35 e = expected check_cb13cb02385b_35 ↔ applies check_cb13cb02385b_35 e :=
  conclusion_iff check_cb13cb02385b_35 e
example : tests check_cb13cb02385b_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第二条（节选）　本条例适用于本市城市规划区、县、区人民政府所在地规划区内绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_c00ed16539d1_2 : Rule :=
  ⟨none, "本市城市规划区、县、区人民政府所在地规划区内绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_c00ed16539d1_2 (e : Evidence) :
    review check_c00ed16539d1_2 e = expected check_c00ed16539d1_2 ↔ applies check_c00ed16539d1_2 e :=
  conclusion_iff check_c00ed16539d1_2 e
example : tests check_c00ed16539d1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第四十九条（节选）　在本市行政区域内的各类城镇新区、开发区、产业集聚区、园区等区域的绿化管理，参照本条例执行。
参照执行与事项核对
-/
def check_c00ed16539d1_49 : Rule :=
  ⟨some "在本市行政区域内", "的各类城镇新区、开发区、产业集聚区、园区等区域的绿化管理", .byReference, "本条例执行", false⟩
theorem rule_c00ed16539d1_49 (e : Evidence) :
    review check_c00ed16539d1_49 e = expected check_c00ed16539d1_49 ↔ applies check_c00ed16539d1_49 e :=
  conclusion_iff check_c00ed16539d1_49 e
example : tests check_c00ed16539d1_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第二条（节选）　本条例适用于本市规划区内城市绿线的划定和监督管理。
直接适用与事项核对
-/
def check_5c446d6390f4_2 : Rule :=
  ⟨none, "本市规划区内城市绿线的划定和监督管理", .direct, "本条例", false⟩
theorem rule_5c446d6390f4_2 (e : Evidence) :
    review check_5c446d6390f4_2 e = expected check_5c446d6390f4_2 ↔ applies check_5c446d6390f4_2 e :=
  conclusion_iff check_5c446d6390f4_2 e
example : tests check_5c446d6390f4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第十九条（节选）　本市行政区域内的县（市）人民政府所在地规划区内城市绿线的划定和监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_5c446d6390f4_19 : Rule :=
  ⟨some "本市行政区域内", "的县（市）人民政府所在地规划区内城市绿线的划定和监督管理", .byReference, "本条例执行", false⟩
theorem rule_5c446d6390f4_19 (e : Evidence) :
    review check_5c446d6390f4_19 e = expected check_5c446d6390f4_19 ↔ applies check_5c446d6390f4_19 e :=
  conclusion_iff check_5c446d6390f4_19 e
example : tests check_5c446d6390f4_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二条（节选）　本条例适用于本市市区、县（市）人民政府所在地的镇的市政设施管理。
直接适用与事项核对
-/
def check_9ed1898c7425_2 : Rule :=
  ⟨none, "本市市区、县（市）人民政府所在地的镇的市政设施管理", .direct, "本条例", false⟩
theorem rule_9ed1898c7425_2 (e : Evidence) :
    review check_9ed1898c7425_2 e = expected check_9ed1898c7425_2 ↔ applies check_9ed1898c7425_2 e :=
  conclusion_iff check_9ed1898c7425_2 e
example : tests check_9ed1898c7425_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第二条（节选）　国家、省管理的水事事项不适用本条例。
排除适用与事项核对
-/
def check_a9d4d3f23301_2 : Rule :=
  ⟨none, "国家、省管理的水事事项", .exclude, "本条例", false⟩
theorem rule_a9d4d3f23301_2 (e : Evidence) :
    review check_a9d4d3f23301_2 e = expected check_a9d4d3f23301_2 ↔ applies check_a9d4d3f23301_2 e :=
  conclusion_iff check_a9d4d3f23301_2 e
example : tests check_a9d4d3f23301_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第三条（节选）　公园的规划、建设、保护和管理适用本条例。
直接适用与事项核对
-/
def check_2c8faa8e105d_3 : Rule :=
  ⟨none, "公园的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_2c8faa8e105d_3 (e : Evidence) :
    review check_2c8faa8e105d_3 e = expected check_2c8faa8e105d_3 ↔ applies check_2c8faa8e105d_3 e :=
  conclusion_iff check_2c8faa8e105d_3 e
example : tests check_2c8faa8e105d_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第二条（节选）　陆浑水库饮用水水源的保护和管理，适用本条例。
直接适用与事项核对
-/
def check_3cf0aa85e823_2 : Rule :=
  ⟨none, "陆浑水库饮用水水源的保护和管理", .direct, "本条例", false⟩
theorem rule_3cf0aa85e823_2 (e : Evidence) :
    review check_3cf0aa85e823_2 e = expected check_3cf0aa85e823_2 ↔ applies check_3cf0aa85e823_2 e :=
  conclusion_iff check_3cf0aa85e823_2 e
example : tests check_3cf0aa85e823_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二十九条（节选）　外国人在本市行政区域内举行集会、游行、示威，适用本规定。
直接适用与事项核对
-/
def check_75a7336ad78d_29 : Rule :=
  ⟨none, "外国人在本市行政区域内举行集会、游行、示威", .direct, "本规定", false⟩
theorem rule_75a7336ad78d_29 (e : Evidence) :
    review check_75a7336ad78d_29 e = expected check_75a7336ad78d_29 ↔ applies check_75a7336ad78d_29 e :=
  conclusion_iff check_75a7336ad78d_29 e
example : tests check_75a7336ad78d_29 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
