import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第二条（节选）　本条例适用于中央大街步行街区的规划、建设、保护、利用、管理和服务。
直接适用与事项核对
-/
def check_e068ee31c40a_2 : Rule :=
  ⟨none, "中央大街步行街区的规划、建设、保护、利用、管理和服务", .direct, "本条例", false⟩
theorem rule_e068ee31c40a_2 (e : Evidence) :
    review check_e068ee31c40a_2 e = expected check_e068ee31c40a_2 ↔ applies check_e068ee31c40a_2 e :=
  conclusion_iff check_e068ee31c40a_2 e
example : tests check_e068ee31c40a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第八十一条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例。
直接适用与事项核对
-/
def check_bfd4409ecff7_81 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例", false⟩
theorem rule_bfd4409ecff7_81 (e : Evidence) :
    review check_bfd4409ecff7_81 e = expected check_bfd4409ecff7_81 ↔ applies check_bfd4409ecff7_81 e :=
  conclusion_iff check_bfd4409ecff7_81 e
example : tests check_bfd4409ecff7_81 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第二条（节选）　本条例适用于本市行政区域内的城市、镇、村的建成区，建成区以外的开发区、园区、旅游风景区，以及市、县（市）人民政府确定的其他实行城乡容貌和环境卫生管理的区域。
直接适用与事项核对
-/
def check_3dc8d3147aba_2 : Rule :=
  ⟨some "本市行政区域内", "的城市、镇、村的建成区，建成区以外的开发区、园区、旅游风景区，以及市、县（市）人民政府确定的其他实行城乡容貌和环境卫生管理的区域", .direct, "本条例", false⟩
theorem rule_3dc8d3147aba_2 (e : Evidence) :
    review check_3dc8d3147aba_2 e = expected check_3dc8d3147aba_2 ↔ applies check_3dc8d3147aba_2 e :=
  conclusion_iff check_3dc8d3147aba_2 e
example : tests check_3dc8d3147aba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第二条（节选）　本条例适用于本市市区（含郊区）公共汽车、电车和轮渡船的客运管理。
直接适用与事项核对
-/
def check_b5fb1aad4ce3_2 : Rule :=
  ⟨none, "本市市区（含郊区）公共汽车、电车和轮渡船的客运管理", .direct, "本条例", false⟩
theorem rule_b5fb1aad4ce3_2 (e : Evidence) :
    review check_b5fb1aad4ce3_2 e = expected check_b5fb1aad4ce3_2 ↔ applies check_b5fb1aad4ce3_2 e :=
  conclusion_iff check_b5fb1aad4ce3_2 e
example : tests check_b5fb1aad4ce3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第六十七条（节选）　县（市）公共汽车、电车和轮渡船客运管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_b5fb1aad4ce3_67 : Rule :=
  ⟨none, "县（市）公共汽车、电车和轮渡船客运管理", .optional, "本条例执行", false⟩
theorem rule_b5fb1aad4ce3_67 (e : Evidence) :
    review check_b5fb1aad4ce3_67 e = expected check_b5fb1aad4ce3_67 ↔ applies check_b5fb1aad4ce3_67 e :=
  conclusion_iff check_b5fb1aad4ce3_67 e
example : tests check_b5fb1aad4ce3_67 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二条（节选）　本条例适用于本市建成区和县(市)镇建成区的居民居住环境保护。
直接适用与事项核对
-/
def check_bc0254bd9d34_2 : Rule :=
  ⟨none, "本市建成区和县(市)镇建成区的居民居住环境保护", .direct, "本条例", false⟩
theorem rule_bc0254bd9d34_2 (e : Evidence) :
    review check_bc0254bd9d34_2 e = expected check_bc0254bd9d34_2 ↔ applies check_bc0254bd9d34_2 e :=
  conclusion_iff check_bc0254bd9d34_2 e
example : tests check_bc0254bd9d34_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第二条（节选）　本条例适用于本市建成区以及市人民政府确定的其他实行城市环境卫生管理的区域。
直接适用与事项核对
-/
def check_9f4c47e96ee3_2 : Rule :=
  ⟨none, "本市建成区以及市人民政府确定的其他实行城市环境卫生管理的区域", .direct, "本条例", false⟩
theorem rule_9f4c47e96ee3_2 (e : Evidence) :
    review check_9f4c47e96ee3_2 e = expected check_9f4c47e96ee3_2 ↔ applies check_9f4c47e96ee3_2 e :=
  conclusion_iff check_9f4c47e96ee3_2 e
example : tests check_9f4c47e96ee3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市轨道交通的规划、建设、运营及其相关监督管理活动。
直接适用与事项核对
-/
def check_8bb90a4ad258_2 : Rule :=
  ⟨some "本市城市规划区内", "城市轨道交通的规划、建设、运营及其相关监督管理活动", .direct, "本条例", false⟩
theorem rule_8bb90a4ad258_2 (e : Evidence) :
    review check_8bb90a4ad258_2 e = expected check_8bb90a4ad258_2 ↔ applies check_8bb90a4ad258_2 e :=
  conclusion_iff check_8bb90a4ad258_2 e
example : tests check_8bb90a4ad258_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第二条（节选）　本条例适用于本市城市规划区内的城市道路规划、建设、养护、维修和路政的管理。
直接适用与事项核对
-/
def check_764f5b15458f_2 : Rule :=
  ⟨some "本市城市规划区内", "的城市道路规划、建设、养护、维修和路政的管理", .direct, "本条例", false⟩
theorem rule_764f5b15458f_2 (e : Evidence) :
    review check_764f5b15458f_2 e = expected check_764f5b15458f_2 ↔ applies check_764f5b15458f_2 e :=
  conclusion_iff check_764f5b15458f_2 e
example : tests check_764f5b15458f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第六十七条（节选）　县（市）城区内的城市道路管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_764f5b15458f_67 : Rule :=
  ⟨none, "县（市）城区内的城市道路管理", .optional, "本条例执行", false⟩
theorem rule_764f5b15458f_67 (e : Evidence) :
    review check_764f5b15458f_67 e = expected check_764f5b15458f_67 ↔ applies check_764f5b15458f_67 e :=
  conclusion_iff check_764f5b15458f_67 e
example : tests check_764f5b15458f_67 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第二条（节选）　本市城市建成区内城市道路限制交通活动，适用本规定。
直接适用与事项核对
-/
def check_1f4e67c5cacd_2 : Rule :=
  ⟨some "本市城市建成区内", "城市道路限制交通活动", .direct, "本规定", false⟩
theorem rule_1f4e67c5cacd_2 (e : Evidence) :
    review check_1f4e67c5cacd_2 e = expected check_1f4e67c5cacd_2 ↔ applies check_1f4e67c5cacd_2 e :=
  conclusion_iff check_1f4e67c5cacd_2 e
example : tests check_1f4e67c5cacd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第二条（节选）　涉及房地产咨询和房地产价格评估等其他房地产中介服务，不适用本条例。
排除适用与事项核对
-/
def check_149080b38a14_2 : Rule :=
  ⟨none, "涉及房地产咨询和房地产价格评估等其他房地产中介服务", .exclude, "本条例", false⟩
theorem rule_149080b38a14_2 (e : Evidence) :
    review check_149080b38a14_2 e = expected check_149080b38a14_2 ↔ applies check_149080b38a14_2 e :=
  conclusion_iff check_149080b38a14_2 e
example : tests check_149080b38a14_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第三十九条（节选）　利用农村宅基地建造房屋的使用安全管理，不适用本条例。
排除适用与事项核对
-/
def check_5c720787244a_39 : Rule :=
  ⟨none, "利用农村宅基地建造房屋的使用安全管理", .exclude, "本条例", false⟩
theorem rule_5c720787244a_39 (e : Evidence) :
    review check_5c720787244a_39 e = expected check_5c720787244a_39 ↔ applies check_5c720787244a_39 e :=
  conclusion_iff check_5c720787244a_39 e
example : tests check_5c720787244a_39 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第二条（节选）　自然人、法人和其他组织在本市行政区域内从事技术开发、技术转让、技术咨询、技术服务以及其他与技术交易相关的活动，适用本条例。
直接适用与事项核对
-/
def check_4bb0702fabce_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本市行政区域内从事技术开发、技术转让、技术咨询、技术服务以及其他与技术交易相关的活动", .direct, "本条例", false⟩
theorem rule_4bb0702fabce_2 (e : Evidence) :
    review check_4bb0702fabce_2 e = expected check_4bb0702fabce_2 ↔ applies check_4bb0702fabce_2 e :=
  conclusion_iff check_4bb0702fabce_2 e
example : tests check_4bb0702fabce_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第二条（节选）　本市市区内摩托车的销售、登记、通行及相关监督管理活动适用本规定。
直接适用与事项核对
-/
def check_f3464ab0702f_2 : Rule :=
  ⟨some "本市市区内", "摩托车的销售、登记、通行及相关监督管理活动", .direct, "本规定", false⟩
theorem rule_f3464ab0702f_2 (e : Evidence) :
    review check_f3464ab0702f_2 e = expected check_f3464ab0702f_2 ↔ applies check_f3464ab0702f_2 e :=
  conclusion_iff check_f3464ab0702f_2 e
example : tests check_f3464ab0702f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第五十二条（节选）　本市县（市）停车场管理可参照本条例执行。
可选参照与事项核对
-/
def check_5bb1250bb6e6_52 : Rule :=
  ⟨none, "本市县（市）停车场管理", .optional, "本条例执行", false⟩
theorem rule_5bb1250bb6e6_52 (e : Evidence) :
    review check_5bb1250bb6e6_52 e = expected check_5bb1250bb6e6_52 ↔ applies check_5bb1250bb6e6_52 e :=
  conclusion_iff check_5bb1250bb6e6_52 e
example : tests check_5bb1250bb6e6_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第二条（节选）　本条例适用于本市行政区域内民营企业促进工作。
直接适用与事项核对
-/
def check_afde33c0db01_2 : Rule :=
  ⟨some "本市行政区域内", "民营企业促进工作", .direct, "本条例", false⟩
theorem rule_afde33c0db01_2 (e : Evidence) :
    review check_afde33c0db01_2 e = expected check_afde33c0db01_2 ↔ applies check_afde33c0db01_2 e :=
  conclusion_iff check_afde33c0db01_2 e
example : tests check_afde33c0db01_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第二条（节选）　本市城镇规划区的内河管理，不适用本条例。
排除适用与事项核对
-/
def check_1011717703fe_2 : Rule :=
  ⟨none, "本市城镇规划区的内河管理", .exclude, "本条例", false⟩
theorem rule_1011717703fe_2 (e : Evidence) :
    review check_1011717703fe_2 e = expected check_1011717703fe_2 ↔ applies check_1011717703fe_2 e :=
  conclusion_iff check_1011717703fe_2 e
example : tests check_1011717703fe_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
