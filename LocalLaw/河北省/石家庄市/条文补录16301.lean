import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第六十四条（节选）　各级人民政府、有关部门及其工作人员有下列行为，对营商环境造成损害的，由有权机关责令改正，对负有直接责任的主管人员和其他直接责任人员依法依规给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定干预市场主体经营自主权的；（二）违反规定在市场准入等领域设置不合理的限制条件或者排斥条件的；
按引导语核对前两项的归属
-/
def check_cc0a9c3d7703_64 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员有下列行为，对营商环境造成损害的，由有权机关责令改正，对负有直接责任的主管人员和其他直接责任人员依法依规给予处分；构成犯罪的，依法追究刑事责任", .member, "违反规定干预市场主体经营自主权的", "违反规定在市场准入等领域设置不合理的限制条件或者排斥条件的"⟩
theorem rule_cc0a9c3d7703_64 (e : Evidence) (i : Position) :
    review check_cc0a9c3d7703_64 e i = .listed ↔
    e.applies check_cc0a9c3d7703_64 i (words check_cc0a9c3d7703_64 i) = .yes ∧
    e.fact check_cc0a9c3d7703_64 i (words check_cc0a9c3d7703_64 i) = .yes :=
  positive_iff check_cc0a9c3d7703_64 e i
example : tests check_cc0a9c3d7703_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第十一条（节选）　本市倡导下列公共文明行为：（一）参加志愿服务活动，加入依法设立的志愿服务组织；（二）采取合法、适当的方式实施见义勇为行为；
按引导语核对前两项的归属
-/
def check_c660a187536d_11 : Rule :=
  ⟨"本市倡导下列公共文明行为", .member, "参加志愿服务活动，加入依法设立的志愿服务组织", "采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_c660a187536d_11 (e : Evidence) (i : Position) :
    review check_c660a187536d_11 e i = .listed ↔
    e.applies check_c660a187536d_11 i (words check_c660a187536d_11 i) = .yes ∧
    e.fact check_c660a187536d_11 i (words check_c660a187536d_11 i) = .yes :=
  positive_iff check_c660a187536d_11 e i
example : tests check_c660a187536d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二十四条（节选）　出租汽车客运经营车辆装置、标志、标识应符合下列规定：（一）装有“出租”字样的顶灯和空车显示牌；（二）符合规定的专用牌照；
按引导语核对前两项义务
-/
def check_4f130a964b2d_24 : Rule :=
  ⟨"出租汽车客运经营车辆装置、标志、标识应符合下列规定", .must, "装有“出租”字样的顶灯和空车显示牌", "符合规定的专用牌照"⟩
theorem rule_4f130a964b2d_24 (e : Evidence) (i : Position) :
    review check_4f130a964b2d_24 e i = .fulfilled ↔
    e.applies check_4f130a964b2d_24 i (words check_4f130a964b2d_24 i) = .yes ∧
    e.fact check_4f130a964b2d_24 i (words check_4f130a964b2d_24 i) = .yes :=
  positive_iff check_4f130a964b2d_24 e i
example : tests check_4f130a964b2d_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第六十二条（节选）　本条例下列用语的含义是：（一）供水单位是指从事城市公共供水和自建设施供水的单位；（二）城市公共供水是指城市公共供水单位利用城市公共供水设施向城市居民和单位的生活、生产和其他各项建设提供用水；
按引导语核对前两项的归属
-/
def check_6b8c23510926_62 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "供水单位是指从事城市公共供水和自建设施供水的单位", "城市公共供水是指城市公共供水单位利用城市公共供水设施向城市居民和单位的生活、生产和其他各项建设提供用水"⟩
theorem rule_6b8c23510926_62 (e : Evidence) (i : Position) :
    review check_6b8c23510926_62 e i = .listed ↔
    e.applies check_6b8c23510926_62 i (words check_6b8c23510926_62 i) = .yes ∧
    e.fact check_6b8c23510926_62 i (words check_6b8c23510926_62 i) = .yes :=
  positive_iff check_6b8c23510926_62 e i
example : tests check_6b8c23510926_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第二十八条（节选）　禁止从事下列危及城市排水与污水处理设施安全的活动：（一）损毁、盗窃城市排水与污水处理设施；（二）穿凿、堵塞城市排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_58a254635a00_28 : Rule :=
  ⟨"禁止从事下列危及城市排水与污水处理设施安全的活动", .ban, "损毁、盗窃城市排水与污水处理设施", "穿凿、堵塞城市排水与污水处理设施"⟩
theorem rule_58a254635a00_28 (e : Evidence) (i : Position) :
    review check_58a254635a00_28 e i = .prohibited ↔
    e.applies check_58a254635a00_28 i (words check_58a254635a00_28 i) = .yes ∧
    e.fact check_58a254635a00_28 i (words check_58a254635a00_28 i) = .yes :=
  positive_iff check_58a254635a00_28 e i
example : tests check_58a254635a00_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第三十一条（节选）　城市排水设施的养护与维修及其相关法律责任，按下列规定划分：（一）纳入城市排水管理部门管理的城市公共排水设施，由城市排水管理部门负责；（二）自建排水设施，由产权单位负责；
按引导语核对前两项的归属
-/
def check_8af34adee6d2_31 : Rule :=
  ⟨"城市排水设施的养护与维修及其相关法律责任，按下列规定划分", .member, "纳入城市排水管理部门管理的城市公共排水设施，由城市排水管理部门负责", "自建排水设施，由产权单位负责"⟩
theorem rule_8af34adee6d2_31 (e : Evidence) (i : Position) :
    review check_8af34adee6d2_31 e i = .listed ↔
    e.applies check_8af34adee6d2_31 i (words check_8af34adee6d2_31 i) = .yes ∧
    e.fact check_8af34adee6d2_31 i (words check_8af34adee6d2_31 i) = .yes :=
  positive_iff check_8af34adee6d2_31 e i
example : tests check_8af34adee6d2_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十二条（节选）　实施城市更新，应当遵守以下要求：（一）优化城市设计，落实城市风貌管控要求，彰显城市特色。（二）尊重城市发展历史，有效保护和合理利用历史文化资源。
按引导语核对前两项义务
-/
def check_f15c3b689913_22 : Rule :=
  ⟨"实施城市更新，应当遵守以下要求", .must, "优化城市设计，落实城市风貌管控要求，彰显城市特色", "尊重城市发展历史，有效保护和合理利用历史文化资源"⟩
theorem rule_f15c3b689913_22 (e : Evidence) (i : Position) :
    review check_f15c3b689913_22 e i = .fulfilled ↔
    e.applies check_f15c3b689913_22 i (words check_f15c3b689913_22 i) = .yes ∧
    e.fact check_f15c3b689913_22 i (words check_f15c3b689913_22 i) = .yes :=
  positive_iff check_f15c3b689913_22 e i
example : tests check_f15c3b689913_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第四十三条（节选）　本条例中下列用语的含义：（一）城市体检，是指通过综合评价城市发展建设状况、有针对性制定对策措施，优化城市发展目标、补齐城市建设短板、解决“城市病”问题的一项基础性工作。（二）物业权利人，是指不动产所有权人、合法建造或者依法取得不动产但尚未办理不动产登记的单位和个人、承担城市公共空间和设施建设管理责任的单位以及其他可以依法被确定的单位或者个人。
按引导语核对前两项的归属
-/
def check_f15c3b689913_43 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "城市体检，是指通过综合评价城市发展建设状况、有针对性制定对策措施，优化城市发展目标、补齐城市建设短板、解决“城市病”问题的一项基础性工作", "物业权利人，是指不动产所有权人、合法建造或者依法取得不动产但尚未办理不动产登记的单位和个人、承担城市公共空间和设施建设管理责任的单位以及其他可以依法被确定的单位或者个人"⟩
theorem rule_f15c3b689913_43 (e : Evidence) (i : Position) :
    review check_f15c3b689913_43 e i = .listed ↔
    e.applies check_f15c3b689913_43 i (words check_f15c3b689913_43 i) = .yes ∧
    e.fact check_f15c3b689913_43 i (words check_f15c3b689913_43 i) = .yes :=
  positive_iff check_f15c3b689913_43 e i
example : tests check_f15c3b689913_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第四十三条（节选）　城市管理综合行政执法部门有下列情形之一的，对直接负责的主管人员和直接责任人员给予通报批评；情节严重的，给予行政处分；构成犯罪的，依法追究刑事责任：(一)不履行或者不正当履行本条例规定职责的;(二)无法定依据或者违反法定程序改变已作出的行政处罚决定的;
按引导语核对前两项的归属
-/
def check_9a37abb5fb9a_43 : Rule :=
  ⟨"城市管理综合行政执法部门有下列情形之一的，对直接负责的主管人员和直接责任人员给予通报批评；情节严重的，给予行政处分；构成犯罪的，依法追究刑事责任", .member, "不履行或者不正当履行本条例规定职责的", "无法定依据或者违反法定程序改变已作出的行政处罚决定的"⟩
theorem rule_9a37abb5fb9a_43 (e : Evidence) (i : Position) :
    review check_9a37abb5fb9a_43 e i = .listed ↔
    e.applies check_9a37abb5fb9a_43 i (words check_9a37abb5fb9a_43 i) = .yes ∧
    e.fact check_9a37abb5fb9a_43 i (words check_9a37abb5fb9a_43 i) = .yes :=
  positive_iff check_9a37abb5fb9a_43 e i
example : tests check_9a37abb5fb9a_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第三十五条（节选）　生活垃圾处理单位应当遵守下列规定:（一）按照规定的分类标准接收生活垃圾，不得将已经分类的生活垃圾混合处理；（二）按照规定及时治理生活垃圾处理过程中产生的污水、废气、废渣、噪声、粉尘等，防止次生污染；
按引导语核对前两项的归属
-/
def check_675c1008128c_35 : Rule :=
  ⟨"生活垃圾处理单位应当遵守下列规定", .member, "按照规定的分类标准接收生活垃圾，不得将已经分类的生活垃圾混合处理", "按照规定及时治理生活垃圾处理过程中产生的污水、废气、废渣、噪声、粉尘等，防止次生污染"⟩
theorem rule_675c1008128c_35 (e : Evidence) (i : Position) :
    review check_675c1008128c_35 e i = .listed ↔
    e.applies check_675c1008128c_35 i (words check_675c1008128c_35 i) = .yes ∧
    e.fact check_675c1008128c_35 i (words check_675c1008128c_35 i) = .yes :=
  positive_iff check_675c1008128c_35 e i
example : tests check_675c1008128c_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第四十一条（节选）　禁止下列影响轨道交通公共秩序、公共场所容貌和环境卫生的行为：（一）在车站或者车厢内吸烟、随地吐痰、便溺、吐口香糖及乱扔果皮、纸屑、包装物等废弃物；（二）在车站或者车厢内躺卧、乞讨、卖艺、捡拾废品等；
按引导语核对前两项禁止事项
-/
def check_a4c2352d23d0_41 : Rule :=
  ⟨"禁止下列影响轨道交通公共秩序、公共场所容貌和环境卫生的行为", .ban, "在车站或者车厢内吸烟、随地吐痰、便溺、吐口香糖及乱扔果皮、纸屑、包装物等废弃物", "在车站或者车厢内躺卧、乞讨、卖艺、捡拾废品等"⟩
theorem rule_a4c2352d23d0_41 (e : Evidence) (i : Position) :
    review check_a4c2352d23d0_41 e i = .prohibited ↔
    e.applies check_a4c2352d23d0_41 i (words check_a4c2352d23d0_41 i) = .yes ∧
    e.fact check_a4c2352d23d0_41 i (words check_a4c2352d23d0_41 i) = .yes :=
  positive_iff check_a4c2352d23d0_41 e i
example : tests check_a4c2352d23d0_41 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
