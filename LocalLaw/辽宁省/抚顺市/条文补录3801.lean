import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第二条（节选）　在本市行政区域内从事旅游规划、开发、经营以及实施旅游监督管理的，均应当遵守本条例。
遵守执行核对
-/
def check_81282ad65c31_2 : Rule := ⟨"在本市行政区域内从事旅游规划、开发、经营以及实施旅游监督管理的，均", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_81282ad65c31_2 (e : Evidence) :
    review check_81282ad65c31_2 e = .unmet ↔ gap check_81282ad65c31_2 e :=
  gap_iff check_81282ad65c31_2 e
example : tests check_81282ad65c31_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第十五条（节选）　地方铁路运输、运营企业或者受委托维修养护单位应当依照国家、省、市制定的维修养护标准和规范，对地方铁路设施、设备进行维修养护。
依规办理核对
-/
def check_970e82d344b8_15 : Rule := ⟨"地方铁路运输、运营企业或者受委托维修养护单位", none, .applyRule, "国家、省、市制定的维修养护标准和规范",
    "国家、省、市制定的维修养护标准和规范", [], some "对地方铁路设施、设备进行维修养护"⟩
theorem rule_970e82d344b8_15 (e : Evidence) :
    review check_970e82d344b8_15 e = .unmet ↔ gap check_970e82d344b8_15 e :=
  gap_iff check_970e82d344b8_15 e
example : tests check_970e82d344b8_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二条（节选）　在本市行政区域内制定、修改、实施和监督检查城乡规划，在规划区内从事建设活动，应当遵守本条例。
遵守执行核对
-/
def check_65f26fa73389_2 : Rule := ⟨"在本市行政区域内制定、修改、实施和监督检查城乡规划，在规划区内从事建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_65f26fa73389_2 (e : Evidence) :
    review check_65f26fa73389_2 e = .unmet ↔ gap check_65f26fa73389_2 e :=
  gap_iff check_65f26fa73389_2 e
example : tests check_65f26fa73389_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第二条（节选）　凡在本市市区内（含抚顺经济开发区，下同）从事城市供水的企业和使用城市供水的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_80292d0d0b18_2 : Rule := ⟨"凡在本市市区内（含抚顺经济开发区，下同）从事城市供水的企业和使用城市供水的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_80292d0d0b18_2 (e : Evidence) :
    review check_80292d0d0b18_2 e = .unmet ↔ gap check_80292d0d0b18_2 e :=
  gap_iff check_80292d0d0b18_2 e
example : tests check_80292d0d0b18_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第九条（节选）　供水工程建设应当符合城市供水规划和年度建设计划。
符合要求核对
-/
def check_80292d0d0b18_9 : Rule := ⟨"供水工程建设", none, .matchRule, "城市供水规划和年度建设计划",
    "城市供水规划和年度建设计划", [], none⟩
theorem rule_80292d0d0b18_9 (e : Evidence) :
    review check_80292d0d0b18_9 e = .unmet ↔ gap check_80292d0d0b18_9 e :=
  gap_iff check_80292d0d0b18_9 e
example : tests check_80292d0d0b18_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第三条（节选）　在我市市区内从事供热规划、建设、生产、经营、管理和用热活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_8169b94bbb00_3 : Rule := ⟨"在我市市区内从事供热规划、建设、生产、经营、管理和用热活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8169b94bbb00_3 (e : Evidence) :
    review check_8169b94bbb00_3 e = .unmet ↔ gap check_8169b94bbb00_3 e :=
  gap_iff check_8169b94bbb00_3 e
example : tests check_8169b94bbb00_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第三条（节选）　城市公共汽车客运是城市公共交通的重要组成部分，具有公益属性，应当遵循优先发展、统筹规划、安全可靠、便捷高效、经济适用、绿色智慧的发展原则。
原则适用核对
-/
def check_3b5b6e0a5ba0_3 : Rule := ⟨"城市公共汽车客运是城市公共交通的重要组成部分，具有公益属性，", none, .principle, "优先发展、统筹规划、安全可靠、便捷高效、经济适用、绿色智慧的发展原则",
    "优先发展、统筹规划、安全可靠、便捷高效、经济适用、绿色智慧的发展原则", [], none⟩
theorem rule_3b5b6e0a5ba0_3 (e : Evidence) :
    review check_3b5b6e0a5ba0_3 e = .unmet ↔ gap check_3b5b6e0a5ba0_3 e :=
  gap_iff check_3b5b6e0a5ba0_3 e
example : tests check_3b5b6e0a5ba0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第三十二条（节选）　财政、审计等部门应当按照各自职责和有关规定，对政府投资举办或者接受政府补贴、补助的居家养老服务组织的政府补贴资金使用情况进行监督。
依规办理核对
-/
def check_2adb98857260_32 : Rule := ⟨"财政、审计等部门", none, .applyRule, "各自职责和有关规定",
    "各自职责和有关规定", [], some "对政府投资举办或者接受政府补贴、补助的居家养老服务组织的政府补贴资金使用情况进行监督"⟩
theorem rule_2adb98857260_32 (e : Evidence) :
    review check_2adb98857260_32 e = .unmet ↔ gap check_2adb98857260_32 e :=
  gap_iff check_2adb98857260_32 e
example : tests check_2adb98857260_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二条（节选）　凡在本行政区域内从事与水土保持有关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_6a6006ead327_2 : Rule := ⟨"凡在本行政区域内从事与水土保持有关活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6a6006ead327_2 (e : Evidence) :
    review check_6a6006ead327_2 e = .unmet ↔ gap check_6a6006ead327_2 e :=
  gap_iff check_6a6006ead327_2 e
example : tests check_6a6006ead327_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第二条（节选）　凡在本行政区域内从事河道管理、整治、利用的单位和个人，均应当遵守本条例。
遵守执行核对
-/
def check_7bc2d5dfc859_2 : Rule := ⟨"凡在本行政区域内从事河道管理、整治、利用的单位和个人，均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7bc2d5dfc859_2 (e : Evidence) :
    review check_7bc2d5dfc859_2 e = .unmet ↔ gap check_7bc2d5dfc859_2 e :=
  gap_iff check_7bc2d5dfc859_2 e
example : tests check_7bc2d5dfc859_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第二十七条（节选）　鼓励有条件的餐饮经营者、单位食堂和农村村民采取生化处理等方式就地处理厨余垃圾，处理方法应当符合环保要求。
符合要求核对
-/
def check_5bd3e7a2b4f3_27 : Rule := ⟨"鼓励有条件的餐饮经营者、单位食堂和农村村民采取生化处理等方式就地处理厨余垃圾，处理方法", none, .matchRule, "环保要求",
    "环保要求", [], none⟩
theorem rule_5bd3e7a2b4f3_27 (e : Evidence) :
    review check_5bd3e7a2b4f3_27 e = .unmet ↔ gap check_5bd3e7a2b4f3_27 e :=
  gap_iff check_5bd3e7a2b4f3_27 e
example : tests check_5bd3e7a2b4f3_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
