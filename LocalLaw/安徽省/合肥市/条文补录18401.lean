import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第二十四条（节选）　任何单位和个人不得阻挠、干涉依法对学生人身伤害事故进行的调查处理，
首项明确行为的禁止行为
-/
def check_44043b58d5e1_24 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "阻挠、干涉依法对学生人身伤害事故进行的调查处理", .ban⟩
theorem rule_44043b58d5e1_24 (e : Evidence) :
    review check_44043b58d5e1_24 e = outcome check_44043b58d5e1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_44043b58d5e1_24.context = .yes ∧ e.party check_44043b58d5e1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44043b58d5e1_24.action = .yes ∧ qualification check_44043b58d5e1_24 e = .yes :=
  review_iff check_44043b58d5e1_24 e
example : tests check_44043b58d5e1_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十八条（节选）　管线单位应当做好地下管线的维护管理工作，
首项明确行为的履行义务
-/
def check_7e4dea7042cf_28 : Rule :=
  ⟨"本条适用范围与共同条件", "管线单位", "", "做好地下管线的维护管理工作", .duty⟩
theorem rule_7e4dea7042cf_28 (e : Evidence) :
    review check_7e4dea7042cf_28 e = outcome check_7e4dea7042cf_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e4dea7042cf_28.context = .yes ∧ e.party check_7e4dea7042cf_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e4dea7042cf_28.action = .yes ∧ qualification check_7e4dea7042cf_28 e = .yes :=
  review_iff check_7e4dea7042cf_28 e
example : tests check_7e4dea7042cf_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第十四条（节选）　加强公园、游园、街头绿地建设，五百米半径内应当规划建设一处一千平方米以上的绿地，
首项明确行为的履行义务
-/
def check_b01603cd0151_14 : Rule :=
  ⟨"加强公园、游园、街头绿地建设，五百米半径内", "本分句依上下文确定的适用主体", "", "规划建设一处一千平方米以上的绿地", .duty⟩
theorem rule_b01603cd0151_14 (e : Evidence) :
    review check_b01603cd0151_14 e = outcome check_b01603cd0151_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b01603cd0151_14.context = .yes ∧ e.party check_b01603cd0151_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b01603cd0151_14.action = .yes ∧ qualification check_b01603cd0151_14 e = .yes :=
  review_iff check_b01603cd0151_14 e
example : tests check_b01603cd0151_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十四条（节选）　城市轨道交通建设运营单位应当对城市轨道交通沿线地质状况、临近建筑物、构筑物以及管线、管廊等设施进行查勘、检测和监测，
首项明确行为的履行义务
-/
def check_e1d4b77b5a38_14 : Rule :=
  ⟨"本条适用范围与共同条件", "城市轨道交通建设运营单位", "", "对城市轨道交通沿线地质状况、临近建筑物、构筑物以及管线、管廊等设施进行查勘、检测和监测", .duty⟩
theorem rule_e1d4b77b5a38_14 (e : Evidence) :
    review check_e1d4b77b5a38_14 e = outcome check_e1d4b77b5a38_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d4b77b5a38_14.context = .yes ∧ e.party check_e1d4b77b5a38_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d4b77b5a38_14.action = .yes ∧ qualification check_e1d4b77b5a38_14 e = .yes :=
  review_iff check_e1d4b77b5a38_14 e
example : tests check_e1d4b77b5a38_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五十九条（节选）　违反本条例第三十六条规定的，城市轨道交通建设运营单位有权予以制止，
首项明确行为的行使权利
-/
def check_e1d4b77b5a38_59 : Rule :=
  ⟨"违反本条例第三十六条规定的", "城市轨道交通建设运营单位", "", "予以制止", .right⟩
theorem rule_e1d4b77b5a38_59 (e : Evidence) :
    review check_e1d4b77b5a38_59 e = outcome check_e1d4b77b5a38_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d4b77b5a38_59.context = .yes ∧ e.party check_e1d4b77b5a38_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d4b77b5a38_59.action = .yes ∧ qualification check_e1d4b77b5a38_59 e = .yes :=
  review_iff check_e1d4b77b5a38_59 e
example : tests check_e1d4b77b5a38_59 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十九条（节选）　环境卫生设施的产权单位或者管理者，应当加强对环境卫生设施的管理，
首项明确行为的履行义务
-/
def check_de04d8fbddfd_49 : Rule :=
  ⟨"环境卫生设施的产权单位或者管理者，", "本分句依上下文确定的适用主体", "", "加强对环境卫生设施的管理", .duty⟩
theorem rule_de04d8fbddfd_49 (e : Evidence) :
    review check_de04d8fbddfd_49 e = outcome check_de04d8fbddfd_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_de04d8fbddfd_49.context = .yes ∧ e.party check_de04d8fbddfd_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de04d8fbddfd_49.action = .yes ∧ qualification check_de04d8fbddfd_49 e = .yes :=
  review_iff check_de04d8fbddfd_49 e
example : tests check_de04d8fbddfd_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第五十八条（节选）　对违反本条例规定、有碍城市市容和环境卫生的行为，城市管理部门可以暂扣违法经营的物品和实施违法行为的工具，
首项明确行为的选择办理
-/
def check_de04d8fbddfd_58 : Rule :=
  ⟨"对违反本条例规定、有碍城市市容和环境卫生的行为", "城市管理部门", "", "暂扣违法经营的物品和实施违法行为的工具", .choice⟩
theorem rule_de04d8fbddfd_58 (e : Evidence) :
    review check_de04d8fbddfd_58 e = outcome check_de04d8fbddfd_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_de04d8fbddfd_58.context = .yes ∧ e.party check_de04d8fbddfd_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de04d8fbddfd_58.action = .yes ∧ qualification check_de04d8fbddfd_58 e = .yes :=
  review_iff check_de04d8fbddfd_58 e
example : tests check_de04d8fbddfd_58 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第十七条（节选）　不可移动文物保护管理责任人应当负责不可移动文物的修缮、保养及安全管理，
首项明确行为的履行义务
-/
def check_c88ce677dfa7_17 : Rule :=
  ⟨"本条适用范围与共同条件", "不可移动文物保护管理责任人", "", "负责不可移动文物的修缮、保养及安全管理", .duty⟩
theorem rule_c88ce677dfa7_17 (e : Evidence) :
    review check_c88ce677dfa7_17 e = outcome check_c88ce677dfa7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c88ce677dfa7_17.context = .yes ∧ e.party check_c88ce677dfa7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c88ce677dfa7_17.action = .yes ∧ qualification check_c88ce677dfa7_17 e = .yes :=
  review_iff check_c88ce677dfa7_17 e
example : tests check_c88ce677dfa7_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第二十条（节选）　住宅小区物业管理主体不明的，居民委员会、村民委员会应当组织业主、使用人签订防火协议，
首项明确行为的履行义务
-/
def check_d236f17a97c9_20 : Rule :=
  ⟨"住宅小区物业管理主体不明的", "居民委员会、村民委员会", "", "组织业主、使用人签订防火协议", .duty⟩
theorem rule_d236f17a97c9_20 (e : Evidence) :
    review check_d236f17a97c9_20 e = outcome check_d236f17a97c9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d236f17a97c9_20.context = .yes ∧ e.party check_d236f17a97c9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d236f17a97c9_20.action = .yes ∧ qualification check_d236f17a97c9_20 e = .yes :=
  review_iff check_d236f17a97c9_20 e
example : tests check_d236f17a97c9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第二十四条（节选）　建设城乡供水工程应当同步建设消火栓等公共消防供水设施，
首项明确行为的履行义务
-/
def check_d236f17a97c9_24 : Rule :=
  ⟨"建设城乡供水工程", "本分句依上下文确定的适用主体", "同步", "建设消火栓等公共消防供水设施", .duty⟩
theorem rule_d236f17a97c9_24 (e : Evidence) :
    review check_d236f17a97c9_24 e = outcome check_d236f17a97c9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d236f17a97c9_24.context = .yes ∧ e.party check_d236f17a97c9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d236f17a97c9_24.action = .yes ∧ qualification check_d236f17a97c9_24 e = .yes :=
  review_iff check_d236f17a97c9_24 e
example : tests check_d236f17a97c9_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三十五条（节选）　市、县（市）区人民政府应当鼓励、支持社会组织、企业事业单位和个人，
首项明确行为的履行义务
-/
def check_f5d3abf38a96_35 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）区人民政府", "", "鼓励、支持社会组织、企业事业单位和个人", .duty⟩
theorem rule_f5d3abf38a96_35 (e : Evidence) :
    review check_f5d3abf38a96_35 e = outcome check_f5d3abf38a96_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5d3abf38a96_35.context = .yes ∧ e.party check_f5d3abf38a96_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5d3abf38a96_35.action = .yes ∧ qualification check_f5d3abf38a96_35 e = .yes :=
  review_iff check_f5d3abf38a96_35 e
example : tests check_f5d3abf38a96_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第五条（节选）　市人民政府应当推动合肥综合性国家科学中心建设，
首项明确行为的履行义务
-/
def check_9f4cb42d018c_5 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府", "", "推动合肥综合性国家科学中心建设", .duty⟩
theorem rule_9f4cb42d018c_5 (e : Evidence) :
    review check_9f4cb42d018c_5 e = outcome check_9f4cb42d018c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f4cb42d018c_5.context = .yes ∧ e.party check_9f4cb42d018c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f4cb42d018c_5.action = .yes ∧ qualification check_9f4cb42d018c_5 e = .yes :=
  review_iff check_9f4cb42d018c_5 e
example : tests check_9f4cb42d018c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第六条（节选）　市人民政府应当推动滨湖科学城建设，
首项明确行为的履行义务
-/
def check_9f4cb42d018c_6 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府", "", "推动滨湖科学城建设", .duty⟩
theorem rule_9f4cb42d018c_6 (e : Evidence) :
    review check_9f4cb42d018c_6 e = outcome check_9f4cb42d018c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f4cb42d018c_6.context = .yes ∧ e.party check_9f4cb42d018c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f4cb42d018c_6.action = .yes ∧ qualification check_9f4cb42d018c_6 e = .yes :=
  review_iff check_9f4cb42d018c_6 e
example : tests check_9f4cb42d018c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
