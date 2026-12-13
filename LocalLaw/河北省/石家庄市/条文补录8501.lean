import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第二条（节选）　本市人才发展的事业支持、素质提升、奖励激励、服务保障和权益保护，适用本条例。
直接适用与事项核对
-/
def check_39923fbda589_2 : Rule :=
  ⟨none, "本市人才发展的事业支持、素质提升、奖励激励、服务保障和权益保护", .direct, "本条例", false⟩
theorem rule_39923fbda589_2 (e : Evidence) :
    review check_39923fbda589_2 e = expected check_39923fbda589_2 ↔ applies check_39923fbda589_2 e :=
  conclusion_iff check_39923fbda589_2 e
example : tests check_39923fbda589_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第十三条（节选）　各县（市）、矿区可参照本规定执行。
可选参照与事项核对
-/
def check_454495fa6375_13 : Rule :=
  ⟨none, "各县（市）、矿区", .optional, "本规定执行", false⟩
theorem rule_454495fa6375_13 (e : Evidence) :
    review check_454495fa6375_13 e = expected check_454495fa6375_13 ↔ applies check_454495fa6375_13 e :=
  conclusion_iff check_454495fa6375_13 e
example : tests check_454495fa6375_13 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第三十二条（节选）　石家庄高新技术产业开发区、石家庄经济技术开发区的再生资源回收利用管理适用本条例。
直接适用与事项核对
-/
def check_ec3a1caf3f7f_32 : Rule :=
  ⟨none, "石家庄高新技术产业开发区、石家庄经济技术开发区的再生资源回收利用管理", .direct, "本条例", false⟩
theorem rule_ec3a1caf3f7f_32 (e : Evidence) :
    review check_ec3a1caf3f7f_32 e = expected check_ec3a1caf3f7f_32 ↔ applies check_ec3a1caf3f7f_32 e :=
  conclusion_iff check_ec3a1caf3f7f_32 e
example : tests check_ec3a1caf3f7f_32 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第二条（节选）　本条例适用于本市城市规划区和县城规划区、乡镇规划区内园林绿化的规划、建设、保护、监督和管理。
直接适用与事项核对
-/
def check_0e413a032353_2 : Rule :=
  ⟨none, "本市城市规划区和县城规划区、乡镇规划区内园林绿化的规划、建设、保护、监督和管理", .direct, "本条例", false⟩
theorem rule_0e413a032353_2 (e : Evidence) :
    review check_0e413a032353_2 e = expected check_0e413a032353_2 ↔ applies check_0e413a032353_2 e :=
  conclusion_iff check_0e413a032353_2 e
example : tests check_0e413a032353_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第六十二条（节选）　乡镇人民政府所在地的城区，开发区、自贸区等实行城市化管理的区域，可以参照本条例执行。
可选参照与事项核对
-/
def check_8483990dde02_62 : Rule :=
  ⟨none, "乡镇人民政府所在地的城区，开发区、自贸区等实行城市化管理的区域", .optional, "本条例执行", false⟩
theorem rule_8483990dde02_62 (e : Evidence) :
    review check_8483990dde02_62 e = expected check_8483990dde02_62 ↔ applies check_8483990dde02_62 e :=
  conclusion_iff check_8483990dde02_62 e
example : tests check_8483990dde02_62 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第四十四条（节选）　乡镇人民政府所在地的城区、开发区、自贸区等实行城市化管理区域的市政工程设施的建设、养护、维修和管理，参照本条例执行。
参照执行与事项核对
-/
def check_58a254635a00_44 : Rule :=
  ⟨none, "乡镇人民政府所在地的城区、开发区、自贸区等实行城市化管理区域的市政工程设施的建设、养护、维修和管理", .byReference, "本条例执行", false⟩
theorem rule_58a254635a00_44 (e : Evidence) :
    review check_58a254635a00_44 e = expected check_58a254635a00_44 ↔ applies check_58a254635a00_44 e :=
  conclusion_iff check_58a254635a00_44 e
example : tests check_58a254635a00_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第八十三条（节选）　石家庄市人民政府确定的开发区（园区）管委会有关大气污染防治的职责参照本条例执行。
参照执行与事项核对
-/
def check_685506ab50f3_83 : Rule :=
  ⟨none, "石家庄市人民政府确定的开发区（园区）管委会有关大气污染防治的职责", .byReference, "本条例执行", false⟩
theorem rule_685506ab50f3_83 (e : Evidence) :
    review check_685506ab50f3_83 e = expected check_685506ab50f3_83 ↔ applies check_685506ab50f3_83 e :=
  conclusion_iff check_685506ab50f3_83 e
example : tests check_685506ab50f3_83 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第二条（节选）　本条例适用于两库饮用水水源保护区范围内的饮用水水源污染防治和管理。
直接适用与事项核对
-/
def check_4af2a121340d_2 : Rule :=
  ⟨none, "两库饮用水水源保护区范围内的饮用水水源污染防治和管理", .direct, "本条例", false⟩
theorem rule_4af2a121340d_2 (e : Evidence) :
    review check_4af2a121340d_2 e = expected check_4af2a121340d_2 ↔ applies check_4af2a121340d_2 e :=
  conclusion_iff check_4af2a121340d_2 e
example : tests check_4af2a121340d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第二条（节选）　正定古城的规划、保护、管理、利用等活动，适用本条例。
直接适用与事项核对
-/
def check_705e708effef_2 : Rule :=
  ⟨none, "正定古城的规划、保护、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_705e708effef_2 (e : Evidence) :
    review check_705e708effef_2 e = expected check_705e708effef_2 ↔ applies check_705e708effef_2 e :=
  conclusion_iff check_705e708effef_2 e
example : tests check_705e708effef_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二条（节选）　本市行政区域滹沱河管理范围内，黄壁庄水库坝下至深泽县与衡水市安平县交界河段的保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_63307f983d56_2 : Rule :=
  ⟨none, "本市行政区域滹沱河管理范围内，黄壁庄水库坝下至深泽县与衡水市安平县交界河段的保护、利用和管理", .direct, "本条例", false⟩
theorem rule_63307f983d56_2 (e : Evidence) :
    review check_63307f983d56_2 e = expected check_63307f983d56_2 ↔ applies check_63307f983d56_2 e :=
  conclusion_iff check_63307f983d56_2 e
example : tests check_63307f983d56_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第五十一条（节选）　本市行政区域滹沱河管理范围内，山西省盂县与平山县交界至黄壁庄水库大坝河段的保护管理参照本条例执行。
参照执行与事项核对
-/
def check_63307f983d56_51 : Rule :=
  ⟨none, "本市行政区域滹沱河管理范围内，山西省盂县与平山县交界至黄壁庄水库大坝河段的保护管理", .byReference, "本条例执行", false⟩
theorem rule_63307f983d56_51 (e : Evidence) :
    review check_63307f983d56_51 e = expected check_63307f983d56_51 ↔ applies check_63307f983d56_51 e :=
  conclusion_iff check_63307f983d56_51 e
example : tests check_63307f983d56_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第十八条（节选）　开发区、自贸区等实行城市化管理区域的窨井盖的设置、维护、管理，参照本规定执行。
参照执行与事项核对
-/
def check_3ebe4c897f91_18 : Rule :=
  ⟨none, "开发区、自贸区等实行城市化管理区域的窨井盖的设置、维护、管理", .byReference, "本规定执行", false⟩
theorem rule_3ebe4c897f91_18 (e : Evidence) :
    review check_3ebe4c897f91_18 e = expected check_3ebe4c897f91_18 ↔ applies check_3ebe4c897f91_18 e :=
  conclusion_iff check_3ebe4c897f91_18 e
example : tests check_3ebe4c897f91_18 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第三十五条（节选）　石家庄高新技术产业开发区、石家庄经济技术开发区参照本条例执行。
参照执行与事项核对
-/
def check_28825b784aff_35 : Rule :=
  ⟨none, "石家庄高新技术产业开发区、石家庄经济技术开发区", .byReference, "本条例执行", false⟩
theorem rule_28825b784aff_35 (e : Evidence) :
    review check_28825b784aff_35 e = expected check_28825b784aff_35 ↔ applies check_28825b784aff_35 e :=
  conclusion_iff check_28825b784aff_35 e
example : tests check_28825b784aff_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第三十七条（节选）　中国共产党领导人民群众在平山县进行革命斗争期间形成的其他革命纪念地、遗址、展馆及附属设施的保护和管理，参照本条例执行。
参照执行与事项核对
-/
def check_529e4f948d9e_37 : Rule :=
  ⟨none, "中国共产党领导人民群众在平山县进行革命斗争期间形成的其他革命纪念地、遗址、展馆及附属设施的保护和管理", .byReference, "本条例执行", false⟩
theorem rule_529e4f948d9e_37 (e : Evidence) :
    review check_529e4f948d9e_37 e = expected check_529e4f948d9e_37 ↔ applies check_529e4f948d9e_37 e :=
  conclusion_iff check_529e4f948d9e_37 e
example : tests check_529e4f948d9e_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第五十八条（节选）　市域（郊）铁路的建设、运营、管理参照本条例执行。
参照执行与事项核对
-/
def check_a4c2352d23d0_58 : Rule :=
  ⟨none, "市域（郊）铁路的建设、运营、管理", .byReference, "本条例执行", false⟩
theorem rule_a4c2352d23d0_58 (e : Evidence) :
    review check_a4c2352d23d0_58 e = expected check_a4c2352d23d0_58 ↔ applies check_a4c2352d23d0_58 e :=
  conclusion_iff check_a4c2352d23d0_58 e
example : tests check_a4c2352d23d0_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
