import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第五条（节选）　市人民政府有关部门应当按照各自职责，支持合作创新区开展各项工作。
职责分工事项
-/
def check_45c98f39f27d_5 : Rule := ⟨.allocated, "市人民政府有关部门", "支持合作创新区开展各项工作"⟩
theorem rule_45c98f39f27d_5 (x : Record) :
    assess check_45c98f39f27d_5 x = .missing ↔
      x.inScope check_45c98f39f27d_5.office check_45c98f39f27d_5.matter = .yes ∧
      allocation check_45c98f39f27d_5 x = .yes ∧ x.performed check_45c98f39f27d_5.office check_45c98f39f27d_5.matter = .no :=
  missing_iff _ _
example : tests check_45c98f39f27d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第四条（节选）　市及区（市）县人民政府负责本行政区域内的不可移动文物保护工作。
直接负责事项
-/
def check_6d93b3acc809_4 : Rule := ⟨.direct, "市及区（市）县人民政府", "本行政区域内的不可移动文物保护工作"⟩
theorem rule_6d93b3acc809_4 (x : Record) :
    assess check_6d93b3acc809_4 x = .missing ↔
      x.inScope check_6d93b3acc809_4.office check_6d93b3acc809_4.matter = .yes ∧
      allocation check_6d93b3acc809_4 x = .yes ∧ x.performed check_6d93b3acc809_4.office check_6d93b3acc809_4.matter = .no :=
  missing_iff _ _
example : tests check_6d93b3acc809_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第三条（节选）　市人民政府有关部门按照各自职责，协同做好住房公积金管理工作。
职责分工事项
-/
def check_13fe8609b061_3 : Rule := ⟨.allocated, "市人民政府有关部门", "协同做好住房公积金管理工作"⟩
theorem rule_13fe8609b061_3 (x : Record) :
    assess check_13fe8609b061_3 x = .missing ↔
      x.inScope check_13fe8609b061_3.office check_13fe8609b061_3.matter = .yes ∧
      allocation check_13fe8609b061_3 x = .yes ∧ x.performed check_13fe8609b061_3.office check_13fe8609b061_3.matter = .no :=
  missing_iff _ _
example : tests check_13fe8609b061_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第四条（节选）　市及区（市）县人民政府有关部门按照各自职责，做好体育经营活动管理的相关工作。
职责分工事项
-/
def check_94c101192deb_4 : Rule := ⟨.allocated, "市及区（市）县人民政府有关部门", "做好体育经营活动管理的相关工作"⟩
theorem rule_94c101192deb_4 (x : Record) :
    assess check_94c101192deb_4 x = .missing ↔
      x.inScope check_94c101192deb_4.office check_94c101192deb_4.matter = .yes ∧
      allocation check_94c101192deb_4 x = .yes ∧ x.performed check_94c101192deb_4.office check_94c101192deb_4.matter = .no :=
  missing_iff _ _
example : tests check_94c101192deb_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第三条（节选）　市及区（市）县有关部门按照各自职责，负责与供水用水管理有关的工作。
职责分工事项
-/
def check_eebe28fada6e_3 : Rule := ⟨.allocated, "市及区（市）县有关部门", "负责与供水用水管理有关的工作"⟩
theorem rule_eebe28fada6e_3 (x : Record) :
    assess check_eebe28fada6e_3 x = .missing ↔
      x.inScope check_eebe28fada6e_3.office check_eebe28fada6e_3.matter = .yes ∧
      allocation check_eebe28fada6e_3 x = .yes ∧ x.performed check_eebe28fada6e_3.office check_eebe28fada6e_3.matter = .no :=
  missing_iff _ _
example : tests check_eebe28fada6e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第三条（节选）　市及区（市）县有关部门按照各自职责，负责与供热用热管理有关的工作。
职责分工事项
-/
def check_374104cb7bb5_3 : Rule := ⟨.allocated, "市及区（市）县有关部门", "负责与供热用热管理有关的工作"⟩
theorem rule_374104cb7bb5_3 (x : Record) :
    assess check_374104cb7bb5_3 x = .missing ↔
      x.inScope check_374104cb7bb5_3.office check_374104cb7bb5_3.matter = .yes ∧
      allocation check_374104cb7bb5_3 x = .yes ∧ x.performed check_374104cb7bb5_3.office check_374104cb7bb5_3.matter = .no :=
  missing_iff _ _
example : tests check_374104cb7bb5_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第五条（节选）　市及区（市）县人民政府信访、民政、财政、市场监管、医保等部门和保险监管机构按照各自职责，做好医疗纠纷预防和处理的相关工作。
职责分工事项
-/
def check_f52d7f10f5c5_5 : Rule := ⟨.allocated, "市及区（市）县人民政府信访、民政、财政、市场监管、医保等部门和保险监管机构", "做好医疗纠纷预防和处理的相关工作"⟩
theorem rule_f52d7f10f5c5_5 (x : Record) :
    assess check_f52d7f10f5c5_5 x = .missing ↔
      x.inScope check_f52d7f10f5c5_5.office check_f52d7f10f5c5_5.matter = .yes ∧
      allocation check_f52d7f10f5c5_5 x = .yes ∧ x.performed check_f52d7f10f5c5_5.office check_f52d7f10f5c5_5.matter = .no :=
  missing_iff _ _
example : tests check_f52d7f10f5c5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第二十七条（节选）　市人民政府卫生健康主管部门、司法行政部门负责设立大连市医疗损害鉴定专家库。
直接负责事项
-/
def check_f52d7f10f5c5_27 : Rule := ⟨.direct, "市人民政府卫生健康主管部门、司法行政部门", "设立大连市医疗损害鉴定专家库"⟩
theorem rule_f52d7f10f5c5_27 (x : Record) :
    assess check_f52d7f10f5c5_27 x = .missing ↔
      x.inScope check_f52d7f10f5c5_27.office check_f52d7f10f5c5_27.matter = .yes ∧
      allocation check_f52d7f10f5c5_27 x = .yes ∧ x.performed check_f52d7f10f5c5_27.office check_f52d7f10f5c5_27.matter = .no :=
  missing_iff _ _
example : tests check_f52d7f10f5c5_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第四条（节选）　市及区（市）县人民政府有关部门按照各自职责，做好与华侨权益保护有关的工作。
职责分工事项
-/
def check_54ae7fbd9045_4 : Rule := ⟨.allocated, "市及区（市）县人民政府有关部门", "做好与华侨权益保护有关的工作"⟩
theorem rule_54ae7fbd9045_4 (x : Record) :
    assess check_54ae7fbd9045_4 x = .missing ↔
      x.inScope check_54ae7fbd9045_4.office check_54ae7fbd9045_4.matter = .yes ∧
      allocation check_54ae7fbd9045_4 x = .yes ∧ x.performed check_54ae7fbd9045_4.office check_54ae7fbd9045_4.matter = .no :=
  missing_iff _ _
example : tests check_54ae7fbd9045_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第五条（节选）　工商行政管理部门负责市场开办者、场内经营者的核准登记和监督管理。
直接负责事项
-/
def check_ba7d9dd75abb_5 : Rule := ⟨.direct, "工商行政管理部门", "市场开办者、场内经营者的核准登记和监督管理"⟩
theorem rule_ba7d9dd75abb_5 (x : Record) :
    assess check_ba7d9dd75abb_5 x = .missing ↔
      x.inScope check_ba7d9dd75abb_5.office check_ba7d9dd75abb_5.matter = .yes ∧
      allocation check_ba7d9dd75abb_5 x = .yes ∧ x.performed check_ba7d9dd75abb_5.office check_ba7d9dd75abb_5.matter = .no :=
  missing_iff _ _
example : tests check_ba7d9dd75abb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第九条（节选）　市规划委员会负责审议本市国土空间规划以及涉及国土空间规划的重大方针政策等。
直接负责事项
-/
def check_a10de80f26eb_9 : Rule := ⟨.direct, "市规划委员会", "审议本市国土空间规划以及涉及国土空间规划的重大方针政策等"⟩
theorem rule_a10de80f26eb_9 (x : Record) :
    assess check_a10de80f26eb_9 x = .missing ↔
      x.inScope check_a10de80f26eb_9.office check_a10de80f26eb_9.matter = .yes ∧
      allocation check_a10de80f26eb_9 x = .yes ∧ x.performed check_a10de80f26eb_9.office check_a10de80f26eb_9.matter = .no :=
  missing_iff _ _
example : tests check_a10de80f26eb_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十八条（节选）　市、县（市）人民政府自然资源主管部门负责组织编制本行政区域内总体城市设计、分区城市设计、街区城市设计。
直接负责事项
-/
def check_a10de80f26eb_18 : Rule := ⟨.direct, "市、县（市）人民政府自然资源主管部门", "组织编制本行政区域内总体城市设计、分区城市设计、街区城市设计"⟩
theorem rule_a10de80f26eb_18 (x : Record) :
    assess check_a10de80f26eb_18 x = .missing ↔
      x.inScope check_a10de80f26eb_18.office check_a10de80f26eb_18.matter = .yes ∧
      allocation check_a10de80f26eb_18 x = .yes ∧ x.performed check_a10de80f26eb_18.office check_a10de80f26eb_18.matter = .no :=
  missing_iff _ _
example : tests check_a10de80f26eb_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第四条（节选）　市及区（市）县人民政府城市管理主管部门负责本行政区域城市市容管理。
直接负责事项
-/
def check_9298c057eda6_4 : Rule := ⟨.direct, "市及区（市）县人民政府城市管理主管部门", "本行政区域城市市容管理"⟩
theorem rule_9298c057eda6_4 (x : Record) :
    assess check_9298c057eda6_4 x = .missing ↔
      x.inScope check_9298c057eda6_4.office check_9298c057eda6_4.matter = .yes ∧
      allocation check_9298c057eda6_4 x = .yes ∧ x.performed check_9298c057eda6_4.office check_9298c057eda6_4.matter = .no :=
  missing_iff _ _
example : tests check_9298c057eda6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第四条（节选）　各级人民政府有关部门按照各自职责协同做好城市市政设施管理工作。
职责分工事项
-/
def check_ab2ca66d99b5_4 : Rule := ⟨.allocated, "各级人民政府有关部门", "协同做好城市市政设施管理工作"⟩
theorem rule_ab2ca66d99b5_4 (x : Record) :
    assess check_ab2ca66d99b5_4 x = .missing ↔
      x.inScope check_ab2ca66d99b5_4.office check_ab2ca66d99b5_4.matter = .yes ∧
      allocation check_ab2ca66d99b5_4 x = .yes ∧ x.performed check_ab2ca66d99b5_4.office check_ab2ca66d99b5_4.matter = .no :=
  missing_iff _ _
example : tests check_ab2ca66d99b5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三条（节选）　市及区（市）县人民政府有关行政管理部门和街道办事处、镇人民政府按照各自职责，负责与环境卫生管理有关的工作。
职责分工事项
-/
def check_48e1b85af5a7_3 : Rule := ⟨.allocated, "市及区（市）县人民政府有关行政管理部门和街道办事处、镇人民政府", "负责与环境卫生管理有关的工作"⟩
theorem rule_48e1b85af5a7_3 (x : Record) :
    assess check_48e1b85af5a7_3 x = .missing ↔
      x.inScope check_48e1b85af5a7_3.office check_48e1b85af5a7_3.matter = .yes ∧
      allocation check_48e1b85af5a7_3 x = .yes ∧ x.performed check_48e1b85af5a7_3.office check_48e1b85af5a7_3.matter = .no :=
  missing_iff _ _
example : tests check_48e1b85af5a7_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第五条（节选）　市燃气管理部门所属的燃气管理机构负责燃气管理日常工作。
直接负责事项
-/
def check_5f04f24adbbb_5 : Rule := ⟨.direct, "市燃气管理部门所属的燃气管理机构", "燃气管理日常工作"⟩
theorem rule_5f04f24adbbb_5 (x : Record) :
    assess check_5f04f24adbbb_5 x = .missing ↔
      x.inScope check_5f04f24adbbb_5.office check_5f04f24adbbb_5.matter = .yes ∧
      allocation check_5f04f24adbbb_5 x = .yes ∧ x.performed check_5f04f24adbbb_5.office check_5f04f24adbbb_5.matter = .no :=
  missing_iff _ _
example : tests check_5f04f24adbbb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第九条（节选）　市及区（市）县人民政府科技、财政、人力资源和社会保障等其他有关部门在各自职责范围内，为安全生产工作提供支持保障。
职责分工事项
-/
def check_a35407d43299_9 : Rule := ⟨.allocated, "市及区（市）县人民政府科技、财政、人力资源和社会保障等其他有关部门", "为安全生产工作提供支持保障"⟩
theorem rule_a35407d43299_9 (x : Record) :
    assess check_a35407d43299_9 x = .missing ↔
      x.inScope check_a35407d43299_9.office check_a35407d43299_9.matter = .yes ∧
      allocation check_a35407d43299_9 x = .yes ∧ x.performed check_a35407d43299_9.office check_a35407d43299_9.matter = .no :=
  missing_iff _ _
example : tests check_a35407d43299_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第五条（节选）　市及区（市）县人民政府循环经济发展综合管理部门负责组织协调、监督管理本行政区域的循环经济发展工作；
直接负责事项
-/
def check_97356cbeecd9_5 : Rule := ⟨.direct, "市及区（市）县人民政府循环经济发展综合管理部门", "组织协调、监督管理本行政区域的循环经济发展工作"⟩
theorem rule_97356cbeecd9_5 (x : Record) :
    assess check_97356cbeecd9_5 x = .missing ↔
      x.inScope check_97356cbeecd9_5.office check_97356cbeecd9_5.matter = .yes ∧
      allocation check_97356cbeecd9_5 x = .yes ∧ x.performed check_97356cbeecd9_5.office check_97356cbeecd9_5.matter = .no :=
  missing_iff _ _
example : tests check_97356cbeecd9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五条（节选）　市及区（市）县旅游主管部门负责本行政区域内旅游业的指导、协调、服务和监督管理工作。
直接负责事项
-/
def check_fbac4d2b03b2_5 : Rule := ⟨.direct, "市及区（市）县旅游主管部门", "本行政区域内旅游业的指导、协调、服务和监督管理工作"⟩
theorem rule_fbac4d2b03b2_5 (x : Record) :
    assess check_fbac4d2b03b2_5 x = .missing ↔
      x.inScope check_fbac4d2b03b2_5.office check_fbac4d2b03b2_5.matter = .yes ∧
      allocation check_fbac4d2b03b2_5 x = .yes ∧ x.performed check_fbac4d2b03b2_5.office check_fbac4d2b03b2_5.matter = .no :=
  missing_iff _ _
example : tests check_fbac4d2b03b2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第三条（节选）　市及区（市）县人民政府有关部门在各自职责范围内，负责有关的残疾人保障工作。
职责分工事项
-/
def check_074fdcd7c4ad_3 : Rule := ⟨.allocated, "市及区（市）县人民政府有关部门", "负责有关的残疾人保障工作"⟩
theorem rule_074fdcd7c4ad_3 (x : Record) :
    assess check_074fdcd7c4ad_3 x = .missing ↔
      x.inScope check_074fdcd7c4ad_3.office check_074fdcd7c4ad_3.matter = .yes ∧
      allocation check_074fdcd7c4ad_3 x = .yes ∧ x.performed check_074fdcd7c4ad_3.office check_074fdcd7c4ad_3.matter = .no :=
  missing_iff _ _
example : tests check_074fdcd7c4ad_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第五条（节选）　市及区（市）县民政部门负责本行政区域内的殡葬管理工作。
直接负责事项
-/
def check_e2dbbb55ca39_5 : Rule := ⟨.direct, "市及区（市）县民政部门", "本行政区域内的殡葬管理工作"⟩
theorem rule_e2dbbb55ca39_5 (x : Record) :
    assess check_e2dbbb55ca39_5 x = .missing ↔
      x.inScope check_e2dbbb55ca39_5.office check_e2dbbb55ca39_5.matter = .yes ∧
      allocation check_e2dbbb55ca39_5 x = .yes ∧ x.performed check_e2dbbb55ca39_5.office check_e2dbbb55ca39_5.matter = .no :=
  missing_iff _ _
example : tests check_e2dbbb55ca39_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第五条（节选）　市及区（市）县人民政府有关部门应当按照各自职责分工，做好气象灾害防御工作。
职责分工事项
-/
def check_d349e684a890_5 : Rule := ⟨.allocated, "市及区（市）县人民政府有关部门", "做好气象灾害防御工作"⟩
theorem rule_d349e684a890_5 (x : Record) :
    assess check_d349e684a890_5 x = .missing ↔
      x.inScope check_d349e684a890_5.office check_d349e684a890_5.matter = .yes ∧
      allocation check_d349e684a890_5 x = .yes ∧ x.performed check_d349e684a890_5.office check_d349e684a890_5.matter = .no :=
  missing_iff _ _
example : tests check_d349e684a890_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第四条（节选）　市及区（市）县司法行政部门负责监督管理本行政区域内的法律援助工作。
直接负责事项
-/
def check_ba7f9f4980ba_4 : Rule := ⟨.direct, "市及区（市）县司法行政部门", "监督管理本行政区域内的法律援助工作"⟩
theorem rule_ba7f9f4980ba_4 (x : Record) :
    assess check_ba7f9f4980ba_4 x = .missing ↔
      x.inScope check_ba7f9f4980ba_4.office check_ba7f9f4980ba_4.matter = .yes ∧
      allocation check_ba7f9f4980ba_4 x = .yes ∧ x.performed check_ba7f9f4980ba_4.office check_ba7f9f4980ba_4.matter = .no :=
  missing_iff _ _
example : tests check_ba7f9f4980ba_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第八条（节选）　司法机关、政府有关部门和公证、仲裁等机构应当在各自职责范围内，支持并配合法律援助机构做好相关工作。
职责分工事项
-/
def check_ba7f9f4980ba_8 : Rule := ⟨.allocated, "司法机关、政府有关部门和公证、仲裁等机构", "支持并配合法律援助机构做好相关工作"⟩
theorem rule_ba7f9f4980ba_8 (x : Record) :
    assess check_ba7f9f4980ba_8 x = .missing ↔
      x.inScope check_ba7f9f4980ba_8.office check_ba7f9f4980ba_8.matter = .yes ∧
      allocation check_ba7f9f4980ba_8 x = .yes ∧ x.performed check_ba7f9f4980ba_8.office check_ba7f9f4980ba_8.matter = .no :=
  missing_iff _ _
example : tests check_ba7f9f4980ba_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第四条（节选）　市海洋行政主管部门负责全市海域使用的监督管理；
直接负责事项
-/
def check_b0d9c219fc9c_4 : Rule := ⟨.direct, "市海洋行政主管部门", "全市海域使用的监督管理"⟩
theorem rule_b0d9c219fc9c_4 (x : Record) :
    assess check_b0d9c219fc9c_4 x = .missing ↔
      x.inScope check_b0d9c219fc9c_4.office check_b0d9c219fc9c_4.matter = .yes ∧
      allocation check_b0d9c219fc9c_4 x = .yes ∧ x.performed check_b0d9c219fc9c_4.office check_b0d9c219fc9c_4.matter = .no :=
  missing_iff _ _
example : tests check_b0d9c219fc9c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第三条（节选）　市及区（市）县人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_f8dcfaf8042b_3 : Rule := ⟨.direct, "市及区（市）县人民政府", "本行政区域内的消防工作"⟩
theorem rule_f8dcfaf8042b_3 (x : Record) :
    assess check_f8dcfaf8042b_3 x = .missing ↔
      x.inScope check_f8dcfaf8042b_3.office check_f8dcfaf8042b_3.matter = .yes ∧
      allocation check_f8dcfaf8042b_3 x = .yes ∧ x.performed check_f8dcfaf8042b_3.office check_f8dcfaf8042b_3.matter = .no :=
  missing_iff _ _
example : tests check_f8dcfaf8042b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第五条（节选）　市及区（市）县人民政府其他有关部门在各自职责范围内，做好消防工作。
职责分工事项
-/
def check_f8dcfaf8042b_5 : Rule := ⟨.allocated, "市及区（市）县人民政府其他有关部门", "做好消防工作"⟩
theorem rule_f8dcfaf8042b_5 (x : Record) :
    assess check_f8dcfaf8042b_5 x = .missing ↔
      x.inScope check_f8dcfaf8042b_5.office check_f8dcfaf8042b_5.matter = .yes ∧
      allocation check_f8dcfaf8042b_5 x = .yes ∧ x.performed check_f8dcfaf8042b_5.office check_f8dcfaf8042b_5.matter = .no :=
  missing_iff _ _
example : tests check_f8dcfaf8042b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第五条（节选）　市及区（市）县人民政府水行政主管部门负责河流、水库湿地的保护、修复、管理相关工作。
直接负责事项
-/
def check_417873be954a_5 : Rule := ⟨.direct, "市及区（市）县人民政府水行政主管部门", "河流、水库湿地的保护、修复、管理相关工作"⟩
theorem rule_417873be954a_5 (x : Record) :
    assess check_417873be954a_5 x = .missing ↔
      x.inScope check_417873be954a_5.office check_417873be954a_5.matter = .yes ∧
      allocation check_417873be954a_5 x = .yes ∧ x.performed check_417873be954a_5.office check_417873be954a_5.matter = .no :=
  missing_iff _ _
example : tests check_417873be954a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第五条（节选）　市及区（市）县物业主管部门负责本行政区域内物业管理活动的监督管理。
直接负责事项
-/
def check_588eaf6617b7_5 : Rule := ⟨.direct, "市及区（市）县物业主管部门", "本行政区域内物业管理活动的监督管理"⟩
theorem rule_588eaf6617b7_5 (x : Record) :
    assess check_588eaf6617b7_5 x = .missing ↔
      x.inScope check_588eaf6617b7_5.office check_588eaf6617b7_5.matter = .yes ∧
      allocation check_588eaf6617b7_5 x = .yes ∧ x.performed check_588eaf6617b7_5.office check_588eaf6617b7_5.matter = .no :=
  missing_iff _ _
example : tests check_588eaf6617b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第六条（节选）　市及区（市）县人民政府有关部门按照各自职责，依照有关法律法规对资源保护和污染防治等环境保护工作实施监督管理。
职责分工事项
-/
def check_320925f3caed_6 : Rule := ⟨.allocated, "市及区（市）县人民政府有关部门", "依照有关法律法规对资源保护和污染防治等环境保护工作实施监督管理"⟩
theorem rule_320925f3caed_6 (x : Record) :
    assess check_320925f3caed_6 x = .missing ↔
      x.inScope check_320925f3caed_6.office check_320925f3caed_6.matter = .yes ∧
      allocation check_320925f3caed_6 x = .yes ∧ x.performed check_320925f3caed_6.office check_320925f3caed_6.matter = .no :=
  missing_iff _ _
example : tests check_320925f3caed_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第五条（节选）　市人民政府生态环境主管部门负责本市区域内畜禽养殖污染防治的统一监督管理工作。
直接负责事项
-/
def check_2ee7efad73e6_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "本市区域内畜禽养殖污染防治的统一监督管理工作"⟩
theorem rule_2ee7efad73e6_5 (x : Record) :
    assess check_2ee7efad73e6_5 x = .missing ↔
      x.inScope check_2ee7efad73e6_5.office check_2ee7efad73e6_5.matter = .yes ∧
      allocation check_2ee7efad73e6_5 x = .yes ∧ x.performed check_2ee7efad73e6_5.office check_2ee7efad73e6_5.matter = .no :=
  missing_iff _ _
example : tests check_2ee7efad73e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第十九条（节选）　农业、林业行政主管部门负责对种子质量的监督、检查、管理工作。
直接负责事项
-/
def check_11720c215635_19 : Rule := ⟨.direct, "农业、林业行政主管部门", "对种子质量的监督、检查、管理工作"⟩
theorem rule_11720c215635_19 (x : Record) :
    assess check_11720c215635_19 x = .missing ↔
      x.inScope check_11720c215635_19.office check_11720c215635_19.matter = .yes ∧
      allocation check_11720c215635_19 x = .yes ∧ x.performed check_11720c215635_19.office check_11720c215635_19.matter = .no :=
  missing_iff _ _
example : tests check_11720c215635_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第五条（节选）　市人民政府有关部门按照各自职责，负责与轨道交通有关的工作。
职责分工事项
-/
def check_146540e08c10_5 : Rule := ⟨.allocated, "市人民政府有关部门", "负责与轨道交通有关的工作"⟩
theorem rule_146540e08c10_5 (x : Record) :
    assess check_146540e08c10_5 x = .missing ↔
      x.inScope check_146540e08c10_5.office check_146540e08c10_5.matter = .yes ∧
      allocation check_146540e08c10_5 x = .yes ∧ x.performed check_146540e08c10_5.office check_146540e08c10_5.matter = .no :=
  missing_iff _ _
example : tests check_146540e08c10_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第四条（节选）　市电信管理机构负责全市通信基础设施建设与保护的协调和监督管理工作。
直接负责事项
-/
def check_b27b22a96bca_4 : Rule := ⟨.direct, "市电信管理机构", "全市通信基础设施建设与保护的协调和监督管理工作"⟩
theorem rule_b27b22a96bca_4 (x : Record) :
    assess check_b27b22a96bca_4 x = .missing ↔
      x.inScope check_b27b22a96bca_4.office check_b27b22a96bca_4.matter = .yes ∧
      allocation check_b27b22a96bca_4 x = .yes ∧ x.performed check_b27b22a96bca_4.office check_b27b22a96bca_4.matter = .no :=
  missing_iff _ _
example : tests check_b27b22a96bca_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第三条（节选）　市邮政管理部门负责对本市行政区域内的邮政普遍服务和邮政市场实施监督管理。
直接负责事项
-/
def check_282d85aeb833_3 : Rule := ⟨.direct, "市邮政管理部门", "对本市行政区域内的邮政普遍服务和邮政市场实施监督管理"⟩
theorem rule_282d85aeb833_3 (x : Record) :
    assess check_282d85aeb833_3 x = .missing ↔
      x.inScope check_282d85aeb833_3.office check_282d85aeb833_3.matter = .yes ∧
      allocation check_282d85aeb833_3 x = .yes ∧ x.performed check_282d85aeb833_3.office check_282d85aeb833_3.matter = .no :=
  missing_iff _ _
example : tests check_282d85aeb833_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第三条（节选）　与港口管理有关的部门、机构按照各自职责，负责与港口管理有关的工作。
职责分工事项
-/
def check_073d63c669fb_3 : Rule := ⟨.allocated, "与港口管理有关的部门、机构", "负责与港口管理有关的工作"⟩
theorem rule_073d63c669fb_3 (x : Record) :
    assess check_073d63c669fb_3 x = .missing ↔
      x.inScope check_073d63c669fb_3.office check_073d63c669fb_3.matter = .yes ∧
      allocation check_073d63c669fb_3 x = .yes ∧ x.performed check_073d63c669fb_3.office check_073d63c669fb_3.matter = .no :=
  missing_iff _ _
example : tests check_073d63c669fb_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
