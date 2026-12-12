import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三十六条（节选）　市、县（市、区）人民政府教育督导机构应当依照有关法律法规规定，对实施本条例的有关情况进行专项督导。
依规办理核对
-/
def check_664e89766914_36 : Rule := ⟨"市、县（市、区）人民政府教育督导机构", none, .applyRule, "有关法律法规规定",
    "有关法律法规规定", [], some "对实施本条例的有关情况进行专项督导"⟩
theorem rule_664e89766914_36 (e : Evidence) :
    review check_664e89766914_36 e = .unmet ↔ gap check_664e89766914_36 e :=
  gap_iff check_664e89766914_36 e
example : tests check_664e89766914_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市企务公开办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
原文节选
第四条（节选）　企务公开应当坚持实事求是、注重实效和有利于稳定发展的原则。
原则适用核对
-/
def check_ed16f8c80978_4 : Rule := ⟨"企务公开", none, .principle, "实事求是、注重实效和有利于稳定发展的原则",
    "实事求是、注重实效和有利于稳定发展的原则", [], none⟩
theorem rule_ed16f8c80978_4 (e : Evidence) :
    review check_ed16f8c80978_4 e = .unmet ↔ gap check_ed16f8c80978_4 e :=
  gap_iff check_ed16f8c80978_4 e
example : tests check_ed16f8c80978_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第九条（节选）　编制公园修建性详细规划，应当符合规划行政主管部门提供的规划条件。
符合要求核对
-/
def check_22daefde6d10_9 : Rule := ⟨"编制公园修建性详细规划，", none, .matchRule, "规划行政主管部门提供的规划条件",
    "规划行政主管部门提供的规划条件", [], none⟩
theorem rule_22daefde6d10_9 (e : Evidence) :
    review check_22daefde6d10_9 e = .unmet ↔ gap check_22daefde6d10_9 e :=
  gap_iff check_22daefde6d10_9 e
example : tests check_22daefde6d10_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第十四条（节选）　本市以连线、成片方式对保护对象实施整体保护，保护对象以及周边传统风貌、空间环境的建筑高度和建筑形态、景观视廓、生态景观以及其他相关要素应当符合建设控制要求。
符合要求核对
-/
def check_0484d56bea63_14 : Rule := ⟨"本市以连线、成片方式对保护对象实施整体保护，保护对象以及周边传统风貌、空间环境的建筑高度和建筑形态、景观视廓、生态景观以及其他相关要素", none, .matchRule, "建设控制要求",
    "建设控制要求", [], none⟩
theorem rule_0484d56bea63_14 (e : Evidence) :
    review check_0484d56bea63_14 e = .unmet ↔ gap check_0484d56bea63_14 e :=
  gap_iff check_0484d56bea63_14 e
example : tests check_0484d56bea63_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第三条（节选）　城乡环境卫生设施管理工作应当坚持统一规划、合理布局、分级负责、建管并重的原则。
原则适用核对
-/
def check_a40f2a7cf73e_3 : Rule := ⟨"城乡环境卫生设施管理工作", none, .principle, "统一规划、合理布局、分级负责、建管并重的原则",
    "统一规划、合理布局、分级负责、建管并重的原则", [], none⟩
theorem rule_a40f2a7cf73e_3 (e : Evidence) :
    review check_a40f2a7cf73e_3 e = .unmet ↔ gap check_a40f2a7cf73e_3 e :=
  gap_iff check_a40f2a7cf73e_3 e
example : tests check_a40f2a7cf73e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第二条（节选）　在本市行政区域内从事城市供水工作的单位和使用城市供水的用户，均应当遵守本办法。
遵守执行核对
-/
def check_ab59f7882512_2 : Rule := ⟨"在本市行政区域内从事城市供水工作的单位和使用城市供水的用户，均", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_ab59f7882512_2 (e : Evidence) :
    review check_ab59f7882512_2 e = .unmet ↔ gap check_ab59f7882512_2 e :=
  gap_iff check_ab59f7882512_2 e
example : tests check_ab59f7882512_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第二十一条（节选）　燃料的使用，烟尘、二氧化硫、氮氧化物的排放，产生的噪音以及固体废物的处理等必须符合环保要求。
符合要求核对
-/
def check_0d7fe684ef23_21 : Rule := ⟨"燃料的使用，烟尘、二氧化硫、氮氧化物的排放，产生的噪音以及固体废物的处理等", none, .matchRule, "环保要求",
    "环保要求", [], none⟩
theorem rule_0d7fe684ef23_21 (e : Evidence) :
    review check_0d7fe684ef23_21 e = .unmet ↔ gap check_0d7fe684ef23_21 e :=
  gap_iff check_0d7fe684ef23_21 e
example : tests check_0d7fe684ef23_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第四条（节选）　城市桥梁管理应当坚持安全第一、预防为主、管理与养护并重的原则。
原则适用核对
-/
def check_51625aff058f_4 : Rule := ⟨"城市桥梁管理", none, .principle, "安全第一、预防为主、管理与养护并重的原则",
    "安全第一、预防为主、管理与养护并重的原则", [], none⟩
theorem rule_51625aff058f_4 (e : Evidence) :
    review check_51625aff058f_4 e = .unmet ↔ gap check_51625aff058f_4 e :=
  gap_iff check_51625aff058f_4 e
example : tests check_51625aff058f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第二条（节选）　凡在本市各级城市规划区内使用公共供水和自建供水设施取用地下水、地表水及再生水的单位和个人，均应当遵守本条例。
遵守执行核对
-/
def check_eb9b05a7743c_2 : Rule := ⟨"凡在本市各级城市规划区内使用公共供水和自建供水设施取用地下水、地表水及再生水的单位和个人，均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_eb9b05a7743c_2 (e : Evidence) :
    review check_eb9b05a7743c_2 e = .unmet ↔ gap check_eb9b05a7743c_2 e :=
  gap_iff check_eb9b05a7743c_2 e
example : tests check_eb9b05a7743c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第二条（节选）　制定和实施城市规划，在各级城市规划区内进行建设，应当遵守本条例。
遵守执行核对
-/
def check_177735afc76c_2 : Rule := ⟨"制定和实施城市规划，在各级城市规划区内进行建设，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_177735afc76c_2 (e : Evidence) :
    review check_177735afc76c_2 e = .unmet ↔ gap check_177735afc76c_2 e :=
  gap_iff check_177735afc76c_2 e
example : tests check_177735afc76c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第三条（节选）　在本市行政区域内从事天然林保护、管理和资源利用等活动，必须遵守本条例。
遵守执行核对
-/
def check_66330a78c297_3 : Rule := ⟨"在本市行政区域内从事天然林保护、管理和资源利用等活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_66330a78c297_3 (e : Evidence) :
    review check_66330a78c297_3 e = .unmet ↔ gap check_66330a78c297_3 e :=
  gap_iff check_66330a78c297_3 e
example : tests check_66330a78c297_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第二条（节选）　本市各级城市规划区内的一切单位和个人都应当遵守本办法。
遵守执行核对
-/
def check_978e1ca95937_2 : Rule := ⟨"本市各级城市规划区内的一切单位和个人都", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_978e1ca95937_2 (e : Evidence) :
    review check_978e1ca95937_2 e = .unmet ↔ gap check_978e1ca95937_2 e :=
  gap_iff check_978e1ca95937_2 e
example : tests check_978e1ca95937_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二条（节选）　在晋阳古城遗址保护范围内进行文物保护管理、生产生活、工程建设、经营服务、旅游开发、参观游览等活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_ce1786100d58_2 : Rule := ⟨"在晋阳古城遗址保护范围内进行文物保护管理、生产生活、工程建设、经营服务、旅游开发、参观游览等活动的组织和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ce1786100d58_2 (e : Evidence) :
    review check_ce1786100d58_2 e = .unmet ↔ gap check_ce1786100d58_2 e :=
  gap_iff check_ce1786100d58_2 e
example : tests check_ce1786100d58_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第十八条（节选）　修复或者加固晋阳古城遗址采用的技术措施应当符合《中国文物古迹保护规则》。
符合要求核对
-/
def check_ce1786100d58_18 : Rule := ⟨"修复或者加固晋阳古城遗址采用的技术措施", none, .matchRule, "《中国文物古迹保护规则》",
    "《中国文物古迹保护规则》", [], none⟩
theorem rule_ce1786100d58_18 (e : Evidence) :
    review check_ce1786100d58_18 e = .unmet ↔ gap check_ce1786100d58_18 e :=
  gap_iff check_ce1786100d58_18 e
example : tests check_ce1786100d58_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第四条（节选）　老年人权益保障应当坚持家庭保障与社会保障相结合、道德规范与法律约束相结合的原则。
原则适用核对
-/
def check_8a3ff8ccc4bd_4 : Rule := ⟨"老年人权益保障", none, .principle, "家庭保障与社会保障相结合、道德规范与法律约束相结合的原则",
    "家庭保障与社会保障相结合、道德规范与法律约束相结合的原则", [], none⟩
theorem rule_8a3ff8ccc4bd_4 (e : Evidence) :
    review check_8a3ff8ccc4bd_4 e = .unmet ↔ gap check_8a3ff8ccc4bd_4 e :=
  gap_iff check_8a3ff8ccc4bd_4 e
example : tests check_8a3ff8ccc4bd_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第十六条（节选）　承担健康体检的机构应当按照规定的项目进行健康体检；
依规办理核对
-/
def check_dad72953b103_16 : Rule := ⟨"承担健康体检的机构", none, .applyRule, "规定的项目",
    "规定的项目", [], some "进行健康体检"⟩
theorem rule_dad72953b103_16 (e : Evidence) :
    review check_dad72953b103_16 e = .unmet ↔ gap check_dad72953b103_16 e :=
  gap_iff check_dad72953b103_16 e
example : tests check_dad72953b103_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二条（节选）　本市行政区域内车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_58a46af76686_2 : Rule := ⟨"本市行政区域内车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_58a46af76686_2 (e : Evidence) :
    review check_58a46af76686_2 e = .unmet ↔ gap check_58a46af76686_2 e :=
  gap_iff check_58a46af76686_2 e
example : tests check_58a46af76686_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
