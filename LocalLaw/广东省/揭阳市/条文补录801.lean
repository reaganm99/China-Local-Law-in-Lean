import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第五条（节选）　市、县（市、区）人民政府文广旅游体育主管部门负责指导和监督本行政区域内公共图书馆、乡镇（街道）文化服务中心、村（社区）综合性文化服务中心等公益性文化单位常态化开展全民阅读促进相关活动。
直接负责事项
-/
def check_83cae6f57241_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文广旅游体育主管部门", "指导和监督本行政区域内公共图书馆、乡镇（街道）文化服务中心、村（社区）综合性文化服务中心等公益性文化单位常态化开展全民阅读促进相关活动"⟩
theorem rule_83cae6f57241_5 (x : Record) :
    assess check_83cae6f57241_5 x = .missing ↔
      x.inScope check_83cae6f57241_5.office check_83cae6f57241_5.matter = .yes ∧
      allocation check_83cae6f57241_5 x = .yes ∧ x.performed check_83cae6f57241_5.office check_83cae6f57241_5.matter = .no :=
  missing_iff _ _
example : tests check_83cae6f57241_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第十八条（节选）　市人民代表大会有关专门委员会和常务委员会有关工作机构在各自职责范围内组织实施。
职责分工事项
-/
def check_7c8889f3aa24_18 : Rule := ⟨.allocated, "市人民代表大会有关专门委员会和常务委员会有关工作机构", "组织实施"⟩
theorem rule_7c8889f3aa24_18 (x : Record) :
    assess check_7c8889f3aa24_18 x = .missing ↔
      x.inScope check_7c8889f3aa24_18.office check_7c8889f3aa24_18.matter = .yes ∧
      allocation check_7c8889f3aa24_18 x = .yes ∧ x.performed check_7c8889f3aa24_18.office check_7c8889f3aa24_18.matter = .no :=
  missing_iff _ _
example : tests check_7c8889f3aa24_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第五条（节选）　市人民政府市容主管部门负责指导、协调和监督全市市容管理工作。
直接负责事项
-/
def check_08d869833df1_5 : Rule := ⟨.direct, "市人民政府市容主管部门", "指导、协调和监督全市市容管理工作"⟩
theorem rule_08d869833df1_5 (x : Record) :
    assess check_08d869833df1_5 x = .missing ↔
      x.inScope check_08d869833df1_5.office check_08d869833df1_5.matter = .yes ∧
      allocation check_08d869833df1_5 x = .yes ∧ x.performed check_08d869833df1_5.office check_08d869833df1_5.matter = .no :=
  missing_iff _ _
example : tests check_08d869833df1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第四条（节选）　住房城乡建设主管部门负责房屋建筑、市政公用设施和建筑物拆除等建设工程施工、市政园林绿化建设等的扬尘污染防治监督管理工作。
直接负责事项
-/
def check_0657ce3964f6_4 : Rule := ⟨.direct, "住房城乡建设主管部门", "房屋建筑、市政公用设施和建筑物拆除等建设工程施工、市政园林绿化建设等的扬尘污染防治监督管理工作"⟩
theorem rule_0657ce3964f6_4 (x : Record) :
    assess check_0657ce3964f6_4 x = .missing ↔
      x.inScope check_0657ce3964f6_4.office check_0657ce3964f6_4.matter = .yes ∧
      allocation check_0657ce3964f6_4 x = .yes ∧ x.performed check_0657ce3964f6_4.office check_0657ce3964f6_4.matter = .no :=
  missing_iff _ _
example : tests check_0657ce3964f6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第六条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内潮剧的保护、传承、传播与发展等工作。
直接负责事项
-/
def check_2b20791d0025_6 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内潮剧的保护、传承、传播与发展等工作"⟩
theorem rule_2b20791d0025_6 (x : Record) :
    assess check_2b20791d0025_6 x = .missing ↔
      x.inScope check_2b20791d0025_6.office check_2b20791d0025_6.matter = .yes ∧
      allocation check_2b20791d0025_6 x = .yes ∧ x.performed check_2b20791d0025_6.office check_2b20791d0025_6.matter = .no :=
  missing_iff _ _
example : tests check_2b20791d0025_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第四条（节选）　应急管理、消防救援、生态环境、城市管理和综合执法、市场监督管理、住房和城乡建设、文广旅游体育、民政、教育、气象等部门应当按照各自职责，做好烟花爆竹燃放安全管理相关工作。
职责分工事项
-/
def check_8d1266d5c659_4 : Rule := ⟨.allocated, "应急管理、消防救援、生态环境、城市管理和综合执法、市场监督管理、住房和城乡建设、文广旅游体育、民政、教育、气象等部门", "做好烟花爆竹燃放安全管理相关工作"⟩
theorem rule_8d1266d5c659_4 (x : Record) :
    assess check_8d1266d5c659_4 x = .missing ↔
      x.inScope check_8d1266d5c659_4.office check_8d1266d5c659_4.matter = .yes ∧
      allocation check_8d1266d5c659_4 x = .yes ∧ x.performed check_8d1266d5c659_4.office check_8d1266d5c659_4.matter = .no :=
  missing_iff _ _
example : tests check_8d1266d5c659_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第五条（节选）　市、县（市、区）人民政府环境卫生主管部门负责本行政区域内城乡生活垃圾的管理工作。
直接负责事项
-/
def check_f77949ce1559_5 : Rule := ⟨.direct, "市、县（市、区）人民政府环境卫生主管部门", "本行政区域内城乡生活垃圾的管理工作"⟩
theorem rule_f77949ce1559_5 (x : Record) :
    assess check_f77949ce1559_5 x = .missing ↔
      x.inScope check_f77949ce1559_5.office check_f77949ce1559_5.matter = .yes ∧
      allocation check_f77949ce1559_5 x = .yes ∧ x.performed check_f77949ce1559_5.office check_f77949ce1559_5.matter = .no :=
  missing_iff _ _
example : tests check_f77949ce1559_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第五条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内红色资源的保护、管理、传承和利用等工作。
直接负责事项
-/
def check_07b05795941d_5 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内红色资源的保护、管理、传承和利用等工作"⟩
theorem rule_07b05795941d_5 (x : Record) :
    assess check_07b05795941d_5 x = .missing ↔
      x.inScope check_07b05795941d_5.office check_07b05795941d_5.matter = .yes ∧
      allocation check_07b05795941d_5 x = .yes ∧ x.performed check_07b05795941d_5.office check_07b05795941d_5.matter = .no :=
  missing_iff _ _
example : tests check_07b05795941d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
