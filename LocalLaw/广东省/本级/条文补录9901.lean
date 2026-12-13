import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十四条（节选）　在完善相关管理办法和加强有效监管的前提下，支持商业银行在自贸试验区内申请开展外币离岸业务，自贸试验区内符合条件的中资银行可以试点开办外币离岸业务。
可选行为记录
-/
def check_15853e7aa7af_44 : Rule :=
  ⟨"在完善相关管理办法和加强有效监管的前提下，支持商业银行在自贸试验区内申请开展外币离岸业务，自贸试验区内符合条件的中资银行", "试点开办外币离岸业务", .ordinary⟩
theorem rule_15853e7aa7af_44 (e : Evidence) :
    (review check_15853e7aa7af_44 e = success check_15853e7aa7af_44.mode ↔
      e.scope check_15853e7aa7af_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_15853e7aa7af_44 e = .yes ∧ e.actionRecord check_15853e7aa7af_44.action = .yes) ∧
    (review check_15853e7aa7af_44 e = .unused ↔
      e.scope check_15853e7aa7af_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_15853e7aa7af_44 e, unused_iff check_15853e7aa7af_44 e⟩
example : tests check_15853e7aa7af_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第八十二条（节选）　自贸试验区内的市场主体与行政主体之间的行政争议，可以通过投诉、行政调解、行政复议或者行政诉讼等方式解决。
可选行为记录
-/
def check_15853e7aa7af_82 : Rule :=
  ⟨"自贸试验区内的市场主体与行政主体之间的行政争议，", "通过投诉、行政调解、行政复议或者行政诉讼等方式解决", .ordinary⟩
theorem rule_15853e7aa7af_82 (e : Evidence) :
    (review check_15853e7aa7af_82 e = success check_15853e7aa7af_82.mode ↔
      e.scope check_15853e7aa7af_82.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_15853e7aa7af_82 e = .yes ∧ e.actionRecord check_15853e7aa7af_82.action = .yes) ∧
    (review check_15853e7aa7af_82 e = .unused ↔
      e.scope check_15853e7aa7af_82.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_15853e7aa7af_82 e, unused_iff check_15853e7aa7af_82 e⟩
example : tests check_15853e7aa7af_82 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第十五条（节选）　人大街道工委可以组织代表、人民群众、街道有关单位以及社会有关方面通过召开会议等方式，听取和反映人民群众对街道工作以及民生实事等的意见和建议，加强沟通协商，推动解决人民群众普遍关注的重要问题。
可选行为记录
-/
def check_7fc7232fd51f_15 : Rule :=
  ⟨"人大街道工委", "组织代表、人民群众、街道有关单位以及社会有关方面通过召开会议等方式，听取和反映人民群众对街道工作以及民生实事等的意见和建议，加强沟通协商，推动解决人民群众普遍关注的重要问题", .ordinary⟩
theorem rule_7fc7232fd51f_15 (e : Evidence) :
    (review check_7fc7232fd51f_15 e = success check_7fc7232fd51f_15.mode ↔
      e.scope check_7fc7232fd51f_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7fc7232fd51f_15 e = .yes ∧ e.actionRecord check_7fc7232fd51f_15.action = .yes) ∧
    (review check_7fc7232fd51f_15 e = .unused ↔
      e.scope check_7fc7232fd51f_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7fc7232fd51f_15 e, unused_iff check_7fc7232fd51f_15 e⟩
example : tests check_7fc7232fd51f_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十六条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_b244498400a5_36 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_b244498400a5_36 (e : Evidence) :
    (review check_b244498400a5_36 e = success check_b244498400a5_36.mode ↔
      e.scope check_b244498400a5_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b244498400a5_36 e = .yes ∧ e.actionRecord check_b244498400a5_36.action = .yes) ∧
    (review check_b244498400a5_36 e = .unused ↔
      e.scope check_b244498400a5_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b244498400a5_36 e, unused_iff check_b244498400a5_36 e⟩
example : tests check_b244498400a5_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第五十条（节选）　人事任免案、撤职案逐人表决，经当次会议到会的常务委员会组成人员多数同意，也可以实行合并表决。
可选行为记录
-/
def check_b244498400a5_50 : Rule :=
  ⟨"人事任免案、撤职案逐人表决，经当次会议到会的常务委员会组成人员多数同意，也", "实行合并表决", .ordinary⟩
theorem rule_b244498400a5_50 (e : Evidence) :
    (review check_b244498400a5_50 e = success check_b244498400a5_50.mode ↔
      e.scope check_b244498400a5_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b244498400a5_50 e = .yes ∧ e.actionRecord check_b244498400a5_50.action = .yes) ∧
    (review check_b244498400a5_50 e = .unused ↔
      e.scope check_b244498400a5_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b244498400a5_50 e, unused_iff check_b244498400a5_50 e⟩
example : tests check_b244498400a5_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第八条（节选）　必要时，可以在会议举行前组织代表研读讨论法规草案，征求代表的意见。
可选行为记录
-/
def check_716516e12e56_8 : Rule :=
  ⟨"必要时，", "在会议举行前组织代表研读讨论法规草案，征求代表的意见", .ordinary⟩
theorem rule_716516e12e56_8 (e : Evidence) :
    (review check_716516e12e56_8 e = success check_716516e12e56_8.mode ↔
      e.scope check_716516e12e56_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_716516e12e56_8 e = .yes ∧ e.actionRecord check_716516e12e56_8.action = .yes) ∧
    (review check_716516e12e56_8 e = .unused ↔
      e.scope check_716516e12e56_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_716516e12e56_8 e, unused_iff check_716516e12e56_8 e⟩
example : tests check_716516e12e56_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第三十二条（节选）　供电企业确需利用他人受电设施供电的，在征得受电设施产权人同意并签订有关协议，保证其用电容量、电能质量、用电安全的前提下，可以通过该受电设施向他人供电。
可选行为记录
-/
def check_ee428110763c_32 : Rule :=
  ⟨"供电企业确需利用他人受电设施供电的，在征得受电设施产权人同意并签订有关协议，保证其用电容量、电能质量、用电安全的前提下，", "通过该受电设施向他人供电", .ordinary⟩
theorem rule_ee428110763c_32 (e : Evidence) :
    (review check_ee428110763c_32 e = success check_ee428110763c_32.mode ↔
      e.scope check_ee428110763c_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ee428110763c_32 e = .yes ∧ e.actionRecord check_ee428110763c_32.action = .yes) ∧
    (review check_ee428110763c_32 e = .unused ↔
      e.scope check_ee428110763c_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ee428110763c_32 e, unused_iff check_ee428110763c_32 e⟩
example : tests check_ee428110763c_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第四十四条（节选）　本省行政区域内促进少数民族聚居村发展的有关事项，可以根据实际情况参照本条例执行。
可选行为记录
-/
def check_f9501bf9e19b_44 : Rule :=
  ⟨"本省行政区域内促进少数民族聚居村发展的有关事项，", "根据实际情况参照本条例执行", .ordinary⟩
theorem rule_f9501bf9e19b_44 (e : Evidence) :
    (review check_f9501bf9e19b_44 e = success check_f9501bf9e19b_44.mode ↔
      e.scope check_f9501bf9e19b_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f9501bf9e19b_44 e = .yes ∧ e.actionRecord check_f9501bf9e19b_44.action = .yes) ∧
    (review check_f9501bf9e19b_44 e = .unused ↔
      e.scope check_f9501bf9e19b_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f9501bf9e19b_44 e, unused_iff check_f9501bf9e19b_44 e⟩
example : tests check_f9501bf9e19b_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第三十条（节选）　港澳青年在本省其他地方就业创业的相关服务保障，可以根据实际情况参照本条例执行。
可选行为记录
-/
def check_7f7d8a5744a6_30 : Rule :=
  ⟨"港澳青年在本省其他地方就业创业的相关服务保障，", "根据实际情况参照本条例执行", .ordinary⟩
theorem rule_7f7d8a5744a6_30 (e : Evidence) :
    (review check_7f7d8a5744a6_30 e = success check_7f7d8a5744a6_30.mode ↔
      e.scope check_7f7d8a5744a6_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7f7d8a5744a6_30 e = .yes ∧ e.actionRecord check_7f7d8a5744a6_30.action = .yes) ∧
    (review check_7f7d8a5744a6_30 e = .unused ↔
      e.scope check_7f7d8a5744a6_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7f7d8a5744a6_30 e, unused_iff check_7f7d8a5744a6_30 e⟩
example : tests check_7f7d8a5744a6_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第五条（节选）　举报人可以电话举报、信函举报、当面举报及举报人认为方便的形式举报。
可选行为记录
-/
def check_faca61ffbb45_5 : Rule :=
  ⟨"举报人", "电话举报、信函举报、当面举报及举报人认为方便的形式举报", .ordinary⟩
theorem rule_faca61ffbb45_5 (e : Evidence) :
    (review check_faca61ffbb45_5 e = success check_faca61ffbb45_5.mode ↔
      e.scope check_faca61ffbb45_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_faca61ffbb45_5 e = .yes ∧ e.actionRecord check_faca61ffbb45_5.action = .yes) ∧
    (review check_faca61ffbb45_5 e = .unused ↔
      e.scope check_faca61ffbb45_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_faca61ffbb45_5 e, unused_iff check_faca61ffbb45_5 e⟩
example : tests check_faca61ffbb45_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十五条（节选）　华侨投资企业依法投资、经营获得的利润、股息、红利、租金、清算后的个人资金及其他合法收益，可以依法汇往境外。
可选行为记录
-/
def check_09e86461a432_25 : Rule :=
  ⟨"华侨投资企业依法投资、经营获得的利润、股息、红利、租金、清算后的个人资金及其他合法收益，", "依法汇往境外", .ordinary⟩
theorem rule_09e86461a432_25 (e : Evidence) :
    (review check_09e86461a432_25 e = success check_09e86461a432_25.mode ↔
      e.scope check_09e86461a432_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_09e86461a432_25 e = .yes ∧ e.actionRecord check_09e86461a432_25.action = .yes) ∧
    (review check_09e86461a432_25 e = .unused ↔
      e.scope check_09e86461a432_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_09e86461a432_25 e, unused_iff check_09e86461a432_25 e⟩
example : tests check_09e86461a432_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第二十三条（节选）　司法鉴定机构、司法鉴定人可以自愿申请注销登记。
可选行为记录
-/
def check_30a0141263f9_23 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人", "自愿申请注销登记", .ordinary⟩
theorem rule_30a0141263f9_23 (e : Evidence) :
    (review check_30a0141263f9_23 e = success check_30a0141263f9_23.mode ↔
      e.scope check_30a0141263f9_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_30a0141263f9_23 e = .yes ∧ e.actionRecord check_30a0141263f9_23.action = .yes) ∧
    (review check_30a0141263f9_23 e = .unused ↔
      e.scope check_30a0141263f9_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_30a0141263f9_23 e, unused_iff check_30a0141263f9_23 e⟩
example : tests check_30a0141263f9_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二十条（节选）　选区按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
可选行为记录
-/
def check_de57a38d7235_20 : Rule :=
  ⟨"选区按居住状况划分，也", "按生产单位、事业单位、工作单位划分", .ordinary⟩
theorem rule_de57a38d7235_20 (e : Evidence) :
    (review check_de57a38d7235_20 e = success check_de57a38d7235_20.mode ↔
      e.scope check_de57a38d7235_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_de57a38d7235_20 e = .yes ∧ e.actionRecord check_de57a38d7235_20.action = .yes) ∧
    (review check_de57a38d7235_20 e = .unused ↔
      e.scope check_de57a38d7235_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_de57a38d7235_20 e, unused_iff check_de57a38d7235_20 e⟩
example : tests check_de57a38d7235_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二十八条（节选）　所提名推荐的代表候选人可以推荐到本行政区域内的选区参加选举。
可选行为记录
-/
def check_de57a38d7235_28 : Rule :=
  ⟨"所提名推荐的代表候选人", "推荐到本行政区域内的选区参加选举", .ordinary⟩
theorem rule_de57a38d7235_28 (e : Evidence) :
    (review check_de57a38d7235_28 e = success check_de57a38d7235_28.mode ↔
      e.scope check_de57a38d7235_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_de57a38d7235_28 e = .yes ∧ e.actionRecord check_de57a38d7235_28.action = .yes) ∧
    (review check_de57a38d7235_28 e = .unused ↔
      e.scope check_de57a38d7235_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_de57a38d7235_28 e, unused_iff check_de57a38d7235_28 e⟩
example : tests check_de57a38d7235_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十条（节选）　设区的市的人民代表大会常务委员会之间可以在立法信息和资源共享方面加强沟通与联系。
可选行为记录
-/
def check_a9ef6a47ad76_80 : Rule :=
  ⟨"设区的市的人民代表大会常务委员会之间", "在立法信息和资源共享方面加强沟通与联系", .ordinary⟩
theorem rule_a9ef6a47ad76_80 (e : Evidence) :
    (review check_a9ef6a47ad76_80 e = success check_a9ef6a47ad76_80.mode ↔
      e.scope check_a9ef6a47ad76_80.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a9ef6a47ad76_80 e = .yes ∧ e.actionRecord check_a9ef6a47ad76_80.action = .yes) ∧
    (review check_a9ef6a47ad76_80 e = .unused ↔
      e.scope check_a9ef6a47ad76_80.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a9ef6a47ad76_80 e, unused_iff check_a9ef6a47ad76_80 e⟩
example : tests check_a9ef6a47ad76_80 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文节选
第二十七条（节选）　人民检察院在履行职责中发现损害社会公共利益的地理标志违法行为，可以依法支持起诉或者提起公益诉讼。
可选行为记录
-/
def check_10d10634e36c_27 : Rule :=
  ⟨"人民检察院在履行职责中发现损害社会公共利益的地理标志违法行为，", "依法支持起诉或者提起公益诉讼", .ordinary⟩
theorem rule_10d10634e36c_27 (e : Evidence) :
    (review check_10d10634e36c_27 e = success check_10d10634e36c_27.mode ↔
      e.scope check_10d10634e36c_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_10d10634e36c_27 e = .yes ∧ e.actionRecord check_10d10634e36c_27.action = .yes) ∧
    (review check_10d10634e36c_27 e = .unused ↔
      e.scope check_10d10634e36c_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_10d10634e36c_27 e, unused_iff check_10d10634e36c_27 e⟩
example : tests check_10d10634e36c_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第三条（节选）　公民、法人或者其他组织拥有产权或者经营管理权的房屋，包括住宅、工商业用房、办公用房、仓库及其他用房可以依法出租。
可选行为记录
-/
def check_82befb60cb79_3 : Rule :=
  ⟨"公民、法人或者其他组织拥有产权或者经营管理权的房屋，包括住宅、工商业用房、办公用房、仓库及其他用房", "依法出租", .ordinary⟩
theorem rule_82befb60cb79_3 (e : Evidence) :
    (review check_82befb60cb79_3 e = success check_82befb60cb79_3.mode ↔
      e.scope check_82befb60cb79_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_82befb60cb79_3 e = .yes ∧ e.actionRecord check_82befb60cb79_3.action = .yes) ∧
    (review check_82befb60cb79_3 e = .unused ↔
      e.scope check_82befb60cb79_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_82befb60cb79_3 e, unused_iff check_82befb60cb79_3 e⟩
example : tests check_82befb60cb79_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十三条（节选）　新增重点大气污染物排放总量控制指标可以通过实施工程治理减排、结构调整减排项目或者排污权交易等方式取得。
可选行为记录
-/
def check_2365ca7868c5_13 : Rule :=
  ⟨"新增重点大气污染物排放总量控制指标", "通过实施工程治理减排、结构调整减排项目或者排污权交易等方式取得", .ordinary⟩
theorem rule_2365ca7868c5_13 (e : Evidence) :
    (review check_2365ca7868c5_13 e = success check_2365ca7868c5_13.mode ↔
      e.scope check_2365ca7868c5_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2365ca7868c5_13 e = .yes ∧ e.actionRecord check_2365ca7868c5_13.action = .yes) ∧
    (review check_2365ca7868c5_13 e = .unused ↔
      e.scope check_2365ca7868c5_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2365ca7868c5_13 e, unused_iff check_2365ca7868c5_13 e⟩
example : tests check_2365ca7868c5_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三十四条（节选）　人民调解委员会调解纠纷，一般在专门设置的调解场所进行，也可以根据需要在便利当事人或者有利于调解的其他场所进行。
可选行为记录
-/
def check_7bba3c8420ee_34 : Rule :=
  ⟨"人民调解委员会调解纠纷，一般在专门设置的调解场所进行，也", "根据需要在便利当事人或者有利于调解的其他场所进行", .ordinary⟩
theorem rule_7bba3c8420ee_34 (e : Evidence) :
    (review check_7bba3c8420ee_34 e = success check_7bba3c8420ee_34.mode ↔
      e.scope check_7bba3c8420ee_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7bba3c8420ee_34 e = .yes ∧ e.actionRecord check_7bba3c8420ee_34.action = .yes) ∧
    (review check_7bba3c8420ee_34 e = .unused ↔
      e.scope check_7bba3c8420ee_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7bba3c8420ee_34 e, unused_iff check_7bba3c8420ee_34 e⟩
example : tests check_7bba3c8420ee_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第五条（节选）　对关系群众切身利益的实行市场调节价的重要商品价格或者服务价格，政府价格主管部门可以会同相关部门制定并公布价格行为规则，引导、规范经营者依法自主定价。
可选会同行为记录
-/
def check_a286ee24b324_5 : Rule :=
  ⟨"对关系群众切身利益的实行市场调节价的重要商品价格或者服务价格，政府价格主管部门", "会同相关部门制定并公布价格行为规则，引导、规范经营者依法自主定价", .joint⟩
theorem rule_a286ee24b324_5 (e : Evidence) :
    (review check_a286ee24b324_5 e = success check_a286ee24b324_5.mode ↔
      e.scope check_a286ee24b324_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a286ee24b324_5 e = .yes ∧ e.actionRecord check_a286ee24b324_5.action = .yes) ∧
    (review check_a286ee24b324_5 e = .unused ↔
      e.scope check_a286ee24b324_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a286ee24b324_5 e, unused_iff check_a286ee24b324_5 e⟩
example : tests check_a286ee24b324_5 =
    [.jointRecord, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .jointRecord, .jointRecord, .wrongRoute, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十九条（节选）　根据安排，设区的市级以上的各级人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
可选行为记录
-/
def check_50cc24033005_19 : Rule :=
  ⟨"根据安排，设区的市级以上的各级人民代表大会代表也", "在本行政区域内跨原选举单位开展专题调研", .ordinary⟩
theorem rule_50cc24033005_19 (e : Evidence) :
    (review check_50cc24033005_19 e = success check_50cc24033005_19.mode ↔
      e.scope check_50cc24033005_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_50cc24033005_19 e = .yes ∧ e.actionRecord check_50cc24033005_19.action = .yes) ∧
    (review check_50cc24033005_19 e = .unused ↔
      e.scope check_50cc24033005_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_50cc24033005_19 e, unused_iff check_50cc24033005_19 e⟩
example : tests check_50cc24033005_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十六条（节选）　台湾同胞投资者以出让方式取得的土地使用权，可以依法转让、出租或者抵押。
可选行为记录
-/
def check_96c1fcec6903_16 : Rule :=
  ⟨"台湾同胞投资者以出让方式取得的土地使用权，", "依法转让、出租或者抵押", .ordinary⟩
theorem rule_96c1fcec6903_16 (e : Evidence) :
    (review check_96c1fcec6903_16 e = success check_96c1fcec6903_16.mode ↔
      e.scope check_96c1fcec6903_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_96c1fcec6903_16 e = .yes ∧ e.actionRecord check_96c1fcec6903_16.action = .yes) ∧
    (review check_96c1fcec6903_16 e = .unused ↔
      e.scope check_96c1fcec6903_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_96c1fcec6903_16 e, unused_iff check_96c1fcec6903_16 e⟩
example : tests check_96c1fcec6903_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十一条（节选）　台湾同胞投资者投资获得的合法利润、股息、利息、租金、结算后的资金和其他合法收入，可以依法汇回台湾或者汇往境外。
可选行为记录
-/
def check_96c1fcec6903_21 : Rule :=
  ⟨"台湾同胞投资者投资获得的合法利润、股息、利息、租金、结算后的资金和其他合法收入，", "依法汇回台湾或者汇往境外", .ordinary⟩
theorem rule_96c1fcec6903_21 (e : Evidence) :
    (review check_96c1fcec6903_21 e = success check_96c1fcec6903_21.mode ↔
      e.scope check_96c1fcec6903_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_96c1fcec6903_21 e = .yes ∧ e.actionRecord check_96c1fcec6903_21.action = .yes) ∧
    (review check_96c1fcec6903_21 e = .unused ↔
      e.scope check_96c1fcec6903_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_96c1fcec6903_21 e, unused_iff check_96c1fcec6903_21 e⟩
example : tests check_96c1fcec6903_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第十八条（节选）　具有本省常住户口的民办学校初中毕业生、高中毕业生、中等职业学校和技工学校毕业生，可以在其学校所在地参加高中阶段入学考试和高等教育入学考试。
可选行为记录
-/
def check_3af66db4b8d8_18 : Rule :=
  ⟨"具有本省常住户口的民办学校初中毕业生、高中毕业生、中等职业学校和技工学校毕业生，", "在其学校所在地参加高中阶段入学考试和高等教育入学考试", .ordinary⟩
theorem rule_3af66db4b8d8_18 (e : Evidence) :
    (review check_3af66db4b8d8_18 e = success check_3af66db4b8d8_18.mode ↔
      e.scope check_3af66db4b8d8_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3af66db4b8d8_18 e = .yes ∧ e.actionRecord check_3af66db4b8d8_18.action = .yes) ∧
    (review check_3af66db4b8d8_18 e = .unused ↔
      e.scope check_3af66db4b8d8_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3af66db4b8d8_18 e, unused_iff check_3af66db4b8d8_18 e⟩
example : tests check_3af66db4b8d8_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二十七条（节选）　共同举办的民办学校，举办者之间可以相互转让其全部或者部分举办权。
可选行为记录
-/
def check_3af66db4b8d8_27 : Rule :=
  ⟨"共同举办的民办学校，举办者之间", "相互转让其全部或者部分举办权", .ordinary⟩
theorem rule_3af66db4b8d8_27 (e : Evidence) :
    (review check_3af66db4b8d8_27 e = success check_3af66db4b8d8_27.mode ↔
      e.scope check_3af66db4b8d8_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3af66db4b8d8_27 e = .yes ∧ e.actionRecord check_3af66db4b8d8_27.action = .yes) ∧
    (review check_3af66db4b8d8_27 e = .unused ↔
      e.scope check_3af66db4b8d8_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3af66db4b8d8_27 e, unused_iff check_3af66db4b8d8_27 e⟩
example : tests check_3af66db4b8d8_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十四条（节选）　出资人不要求取得合理回报的民办学校，在学校有办学结余的前提下，经学校董事会、理事会或者其他形式的决策机构讨论决定，可以每年从学校办学结余中提取一定比例，用于奖励出资人。
可选行为记录
-/
def check_3af66db4b8d8_34 : Rule :=
  ⟨"出资人不要求取得合理回报的民办学校，在学校有办学结余的前提下，经学校董事会、理事会或者其他形式的决策机构讨论决定，", "每年从学校办学结余中提取一定比例，用于奖励出资人", .ordinary⟩
theorem rule_3af66db4b8d8_34 (e : Evidence) :
    (review check_3af66db4b8d8_34 e = success check_3af66db4b8d8_34.mode ↔
      e.scope check_3af66db4b8d8_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3af66db4b8d8_34 e = .yes ∧ e.actionRecord check_3af66db4b8d8_34.action = .yes) ∧
    (review check_3af66db4b8d8_34 e = .unused ↔
      e.scope check_3af66db4b8d8_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3af66db4b8d8_34 e, unused_iff check_3af66db4b8d8_34 e⟩
example : tests check_3af66db4b8d8_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第十条（节选）　负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓的具体事项作出规定。
可选行为记录
-/
def check_d806900a1916_10 : Rule :=
  ⟨"负责组织宣誓仪式的机关，", "根据本办法并结合实际情况，对宣誓的具体事项作出规定", .ordinary⟩
theorem rule_d806900a1916_10 (e : Evidence) :
    (review check_d806900a1916_10 e = success check_d806900a1916_10.mode ↔
      e.scope check_d806900a1916_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d806900a1916_10 e = .yes ∧ e.actionRecord check_d806900a1916_10.action = .yes) ∧
    (review check_d806900a1916_10 e = .unused ↔
      e.scope check_d806900a1916_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d806900a1916_10 e, unused_iff check_d806900a1916_10 e⟩
example : tests check_d806900a1916_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第四十四条（节选）　地级以上市根据工艺美术保护和发展需要，可以参照本条例规定，开展本市的传统工艺美术品种和技艺、工艺美术珍品、工艺美术大师认定工作。
可选行为记录
-/
def check_b2616f76cfd7_44 : Rule :=
  ⟨"地级以上市根据工艺美术保护和发展需要，", "参照本条例规定，开展本市的传统工艺美术品种和技艺、工艺美术珍品、工艺美术大师认定工作", .ordinary⟩
theorem rule_b2616f76cfd7_44 (e : Evidence) :
    (review check_b2616f76cfd7_44 e = success check_b2616f76cfd7_44.mode ↔
      e.scope check_b2616f76cfd7_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b2616f76cfd7_44 e = .yes ∧ e.actionRecord check_b2616f76cfd7_44.action = .yes) ∧
    (review check_b2616f76cfd7_44 e = .unused ↔
      e.scope check_b2616f76cfd7_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b2616f76cfd7_44 e, unused_iff check_b2616f76cfd7_44 e⟩
example : tests check_b2616f76cfd7_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第七十条（节选）　中央驻粤机构依照法律、行政法规实施市场监管，可以参照本条例有关规定执行。
可选行为记录
-/
def check_4dc9ee201108_70 : Rule :=
  ⟨"中央驻粤机构依照法律、行政法规实施市场监管，", "参照本条例有关规定执行", .ordinary⟩
theorem rule_4dc9ee201108_70 (e : Evidence) :
    (review check_4dc9ee201108_70 e = success check_4dc9ee201108_70.mode ↔
      e.scope check_4dc9ee201108_70.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4dc9ee201108_70 e = .yes ∧ e.actionRecord check_4dc9ee201108_70.action = .yes) ∧
    (review check_4dc9ee201108_70 e = .unused ↔
      e.scope check_4dc9ee201108_70.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4dc9ee201108_70 e, unused_iff check_4dc9ee201108_70 e⟩
example : tests check_4dc9ee201108_70 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第四十条（节选）　有条件的地区可以依法设立数据交易场所，鼓励和引导数据供需方在数据交易场所进行交易。
可选行为记录
-/
def check_d52d99da2583_40 : Rule :=
  ⟨"有条件的地区", "依法设立数据交易场所，鼓励和引导数据供需方在数据交易场所进行交易", .ordinary⟩
theorem rule_d52d99da2583_40 (e : Evidence) :
    (review check_d52d99da2583_40 e = success check_d52d99da2583_40.mode ↔
      e.scope check_d52d99da2583_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d52d99da2583_40 e = .yes ∧ e.actionRecord check_d52d99da2583_40.action = .yes) ∧
    (review check_d52d99da2583_40 e = .unused ↔
      e.scope check_d52d99da2583_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d52d99da2583_40 e, unused_iff check_d52d99da2583_40 e⟩
example : tests check_d52d99da2583_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第二十二条（节选）　县级以上人民政府可以根据机动车排气污染防治需要，采取措施鼓励老旧机动车和高排放机动车提前报废。
可选行为记录
-/
def check_648788fd1c7e_22 : Rule :=
  ⟨"县级以上人民政府", "根据机动车排气污染防治需要，采取措施鼓励老旧机动车和高排放机动车提前报废", .ordinary⟩
theorem rule_648788fd1c7e_22 (e : Evidence) :
    (review check_648788fd1c7e_22 e = success check_648788fd1c7e_22.mode ↔
      e.scope check_648788fd1c7e_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_648788fd1c7e_22 e = .yes ∧ e.actionRecord check_648788fd1c7e_22.action = .yes) ∧
    (review check_648788fd1c7e_22 e = .unused ↔
      e.scope check_648788fd1c7e_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_648788fd1c7e_22 e, unused_iff check_648788fd1c7e_22 e⟩
example : tests check_648788fd1c7e_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四十九条（节选）　当事人所在地人民政府或者共同的上一级人民政府可以根据实际情况对有争议的林木林地采取临时限制生产经营措施，并予以公告，同时书面告知有关利害关系人。
可选行为记录
-/
def check_49b213a3db02_49 : Rule :=
  ⟨"当事人所在地人民政府或者共同的上一级人民政府", "根据实际情况对有争议的林木林地采取临时限制生产经营措施，并予以公告，同时书面告知有关利害关系人", .ordinary⟩
theorem rule_49b213a3db02_49 (e : Evidence) :
    (review check_49b213a3db02_49 e = success check_49b213a3db02_49.mode ↔
      e.scope check_49b213a3db02_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_49b213a3db02_49 e = .yes ∧ e.actionRecord check_49b213a3db02_49.action = .yes) ∧
    (review check_49b213a3db02_49 e = .unused ↔
      e.scope check_49b213a3db02_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_49b213a3db02_49 e, unused_iff check_49b213a3db02_49 e⟩
example : tests check_49b213a3db02_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第十七条（节选）　县级以上总河长可以签发总河长令，部署河湖长制重大任务和河湖问题专项整治等行动。
可选行为记录
-/
def check_acca8ae37184_17 : Rule :=
  ⟨"县级以上总河长", "签发总河长令，部署河湖长制重大任务和河湖问题专项整治等行动", .ordinary⟩
theorem rule_acca8ae37184_17 (e : Evidence) :
    (review check_acca8ae37184_17 e = success check_acca8ae37184_17.mode ↔
      e.scope check_acca8ae37184_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_acca8ae37184_17 e = .yes ∧ e.actionRecord check_acca8ae37184_17.action = .yes) ∧
    (review check_acca8ae37184_17 e = .unused ↔
      e.scope check_acca8ae37184_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_acca8ae37184_17 e, unused_iff check_acca8ae37184_17 e⟩
example : tests check_acca8ae37184_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第十六条（节选）　依法允许利用的湿地，根据其不同功能定位和自然条件，可以适度开展科普教育、生态旅游等活动，促进湿地资源可持续利用。
可选行为记录
-/
def check_282842e0aa2d_16 : Rule :=
  ⟨"依法允许利用的湿地，根据其不同功能定位和自然条件，", "适度开展科普教育、生态旅游等活动，促进湿地资源可持续利用", .ordinary⟩
theorem rule_282842e0aa2d_16 (e : Evidence) :
    (review check_282842e0aa2d_16 e = success check_282842e0aa2d_16.mode ↔
      e.scope check_282842e0aa2d_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_282842e0aa2d_16 e = .yes ∧ e.actionRecord check_282842e0aa2d_16.action = .yes) ∧
    (review check_282842e0aa2d_16 e = .unused ↔
      e.scope check_282842e0aa2d_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_282842e0aa2d_16 e, unused_iff check_282842e0aa2d_16 e⟩
example : tests check_282842e0aa2d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第二十七条（节选）　各级人民代表大会常务委员会开展社会保险基金监督，对专业性较强的问题，可以通过召开论证会、评估会听取有关专家、专业机构、社会组织的意见，或者委托有关专家、专业机构、社会组织开展论证、评估，为监督工作提供专业支持。
可选行为记录
-/
def check_1f31acfacfe0_27 : Rule :=
  ⟨"各级人民代表大会常务委员会开展社会保险基金监督，对专业性较强的问题，", "通过召开论证会、评估会听取有关专家、专业机构、社会组织的意见，或者委托有关专家、专业机构、社会组织开展论证、评估，为监督工作提供专业支持", .ordinary⟩
theorem rule_1f31acfacfe0_27 (e : Evidence) :
    (review check_1f31acfacfe0_27 e = success check_1f31acfacfe0_27.mode ↔
      e.scope check_1f31acfacfe0_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1f31acfacfe0_27 e = .yes ∧ e.actionRecord check_1f31acfacfe0_27.action = .yes) ∧
    (review check_1f31acfacfe0_27 e = .unused ↔
      e.scope check_1f31acfacfe0_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1f31acfacfe0_27 e, unused_iff check_1f31acfacfe0_27 e⟩
example : tests check_1f31acfacfe0_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十一条（节选）　市场信用服务机构、信用服务行业组织以及有市场信用信息采集需求的其他企事业单位、社会组织，可以依法记录自身业务活动中产生的市场信用信息，或者根据服务和管理的需要依法记录其会员、入驻经营者等的市场信用信息。
可选行为记录
-/
def check_f33edbcd2fa9_21 : Rule :=
  ⟨"市场信用服务机构、信用服务行业组织以及有市场信用信息采集需求的其他企事业单位、社会组织，", "依法记录自身业务活动中产生的市场信用信息，或者根据服务和管理的需要依法记录其会员、入驻经营者等的市场信用信息", .ordinary⟩
theorem rule_f33edbcd2fa9_21 (e : Evidence) :
    (review check_f33edbcd2fa9_21 e = success check_f33edbcd2fa9_21.mode ↔
      e.scope check_f33edbcd2fa9_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f33edbcd2fa9_21 e = .yes ∧ e.actionRecord check_f33edbcd2fa9_21.action = .yes) ∧
    (review check_f33edbcd2fa9_21 e = .unused ↔
      e.scope check_f33edbcd2fa9_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f33edbcd2fa9_21 e, unused_iff check_f33edbcd2fa9_21 e⟩
example : tests check_f33edbcd2fa9_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十三条（节选）　市场信用信息的公开、共享、查询可以通过依法公开、信用主体主动公开、市场信用服务机构依法提供或者约定的其他方式进行。
可选行为记录
-/
def check_f33edbcd2fa9_23 : Rule :=
  ⟨"市场信用信息的公开、共享、查询", "通过依法公开、信用主体主动公开、市场信用服务机构依法提供或者约定的其他方式进行", .ordinary⟩
theorem rule_f33edbcd2fa9_23 (e : Evidence) :
    (review check_f33edbcd2fa9_23 e = success check_f33edbcd2fa9_23.mode ↔
      e.scope check_f33edbcd2fa9_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f33edbcd2fa9_23 e = .yes ∧ e.actionRecord check_f33edbcd2fa9_23.action = .yes) ∧
    (review check_f33edbcd2fa9_23 e = .unused ↔
      e.scope check_f33edbcd2fa9_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f33edbcd2fa9_23 e, unused_iff check_f33edbcd2fa9_23 e⟩
example : tests check_f33edbcd2fa9_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十二条（节选）　鼓励企业结合自身文化活动和职工培训开展社会科学普及活动，加强对企业员工诚信教育、职业道德教育、法律教育和心理健康教育，有条件的可以面向公众开放企业文化陈列室及其他文化场馆、设施。
可选行为记录
-/
def check_c2e25f8bfe74_22 : Rule :=
  ⟨"鼓励企业结合自身文化活动和职工培训开展社会科学普及活动，加强对企业员工诚信教育、职业道德教育、法律教育和心理健康教育，有条件的", "面向公众开放企业文化陈列室及其他文化场馆、设施", .ordinary⟩
theorem rule_c2e25f8bfe74_22 (e : Evidence) :
    (review check_c2e25f8bfe74_22 e = success check_c2e25f8bfe74_22.mode ↔
      e.scope check_c2e25f8bfe74_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c2e25f8bfe74_22 e = .yes ∧ e.actionRecord check_c2e25f8bfe74_22.action = .yes) ∧
    (review check_c2e25f8bfe74_22 e = .unused ↔
      e.scope check_c2e25f8bfe74_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c2e25f8bfe74_22 e, unused_iff check_c2e25f8bfe74_22 e⟩
example : tests check_c2e25f8bfe74_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第七条（节选）　社会力量兴办科普事业可以按照市场机制运行。
可选行为记录
-/
def check_f0bfc5e30677_7 : Rule :=
  ⟨"社会力量兴办科普事业", "按照市场机制运行", .ordinary⟩
theorem rule_f0bfc5e30677_7 (e : Evidence) :
    (review check_f0bfc5e30677_7 e = success check_f0bfc5e30677_7.mode ↔
      e.scope check_f0bfc5e30677_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f0bfc5e30677_7 e = .yes ∧ e.actionRecord check_f0bfc5e30677_7.action = .yes) ∧
    (review check_f0bfc5e30677_7 e = .unused ↔
      e.scope check_f0bfc5e30677_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f0bfc5e30677_7 e, unused_iff check_f0bfc5e30677_7 e⟩
example : tests check_f0bfc5e30677_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第三十二条（节选）　利用财政性资金设立的高等学校、科研机构通过政府购买或者受企业事业单位、社会组织委托等市场化方式取得的技术开发、转让、许可、咨询、服务等科研项目，可以提取和发放奖酬金。
可选行为记录
-/
def check_85cd4dd0c58e_32 : Rule :=
  ⟨"利用财政性资金设立的高等学校、科研机构通过政府购买或者受企业事业单位、社会组织委托等市场化方式取得的技术开发、转让、许可、咨询、服务等科研项目，", "提取和发放奖酬金", .ordinary⟩
theorem rule_85cd4dd0c58e_32 (e : Evidence) :
    (review check_85cd4dd0c58e_32 e = success check_85cd4dd0c58e_32.mode ↔
      e.scope check_85cd4dd0c58e_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_85cd4dd0c58e_32 e = .yes ∧ e.actionRecord check_85cd4dd0c58e_32.action = .yes) ∧
    (review check_85cd4dd0c58e_32 e = .unused ↔
      e.scope check_85cd4dd0c58e_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_85cd4dd0c58e_32 e, unused_iff check_85cd4dd0c58e_32 e⟩
example : tests check_85cd4dd0c58e_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第六十四条（节选）　利用财政性资金设立的省、市新型研发机构实施科技成果转化获得的收益，在对完成、转化科技成果做出重要贡献的科技人员给予奖励和报酬后的单位留存收益部分，可以对转化科技成果做出贡献的管理人员给予现金奖励或者股权激励。
可选行为记录
-/
def check_85cd4dd0c58e_64 : Rule :=
  ⟨"利用财政性资金设立的省、市新型研发机构实施科技成果转化获得的收益，在对完成、转化科技成果做出重要贡献的科技人员给予奖励和报酬后的单位留存收益部分，", "对转化科技成果做出贡献的管理人员给予现金奖励或者股权激励", .ordinary⟩
theorem rule_85cd4dd0c58e_64 (e : Evidence) :
    (review check_85cd4dd0c58e_64 e = success check_85cd4dd0c58e_64.mode ↔
      e.scope check_85cd4dd0c58e_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_85cd4dd0c58e_64 e = .yes ∧ e.actionRecord check_85cd4dd0c58e_64.action = .yes) ∧
    (review check_85cd4dd0c58e_64 e = .unused ↔
      e.scope check_85cd4dd0c58e_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_85cd4dd0c58e_64 e, unused_iff check_85cd4dd0c58e_64 e⟩
example : tests check_85cd4dd0c58e_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第十九条（节选）　同行业经济组织承认协会章程，自愿申请并经理事会同意，可以成为该协会会员。
可选行为记录
-/
def check_1ed78d4841c5_19 : Rule :=
  ⟨"同行业经济组织承认协会章程，自愿申请并经理事会同意，", "成为该协会会员", .ordinary⟩
theorem rule_1ed78d4841c5_19 (e : Evidence) :
    (review check_1ed78d4841c5_19 e = success check_1ed78d4841c5_19.mode ↔
      e.scope check_1ed78d4841c5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1ed78d4841c5_19 e = .yes ∧ e.actionRecord check_1ed78d4841c5_19.action = .yes) ∧
    (review check_1ed78d4841c5_19 e = .unused ↔
      e.scope check_1ed78d4841c5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1ed78d4841c5_19 e, unused_iff check_1ed78d4841c5_19 e⟩
example : tests check_1ed78d4841c5_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第四十二条（节选）　符合本条例规定的行业协会，名称可以称为行业协会、行业商会。
可选行为记录
-/
def check_1ed78d4841c5_42 : Rule :=
  ⟨"符合本条例规定的行业协会，名称", "称为行业协会、行业商会", .ordinary⟩
theorem rule_1ed78d4841c5_42 (e : Evidence) :
    (review check_1ed78d4841c5_42 e = success check_1ed78d4841c5_42.mode ↔
      e.scope check_1ed78d4841c5_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1ed78d4841c5_42 e = .yes ∧ e.actionRecord check_1ed78d4841c5_42.action = .yes) ∧
    (review check_1ed78d4841c5_42 e = .unused ↔
      e.scope check_1ed78d4841c5_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1ed78d4841c5_42 e, unused_iff check_1ed78d4841c5_42 e⟩
example : tests check_1ed78d4841c5_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十六条（节选）　各级人民政府根据调整职责的需要，可以在行政编制总额内调整本级人民政府有关部门的行政编制。
可选行为记录
-/
def check_1606ed57b61b_26 : Rule :=
  ⟨"各级人民政府根据调整职责的需要，", "在行政编制总额内调整本级人民政府有关部门的行政编制", .ordinary⟩
theorem rule_1606ed57b61b_26 (e : Evidence) :
    (review check_1606ed57b61b_26 e = success check_1606ed57b61b_26.mode ↔
      e.scope check_1606ed57b61b_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1606ed57b61b_26 e = .yes ∧ e.actionRecord check_1606ed57b61b_26.action = .yes) ∧
    (review check_1606ed57b61b_26 e = .unused ↔
      e.scope check_1606ed57b61b_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1606ed57b61b_26 e, unused_iff check_1606ed57b61b_26 e⟩
example : tests check_1606ed57b61b_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二十七条（节选）　同方向有二条以上机动车道的道路，可以划设专用车道。
可选行为记录
-/
def check_9798e26ad56c_27 : Rule :=
  ⟨"同方向有二条以上机动车道的道路，", "划设专用车道", .ordinary⟩
theorem rule_9798e26ad56c_27 (e : Evidence) :
    (review check_9798e26ad56c_27 e = success check_9798e26ad56c_27.mode ↔
      e.scope check_9798e26ad56c_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9798e26ad56c_27 e = .yes ∧ e.actionRecord check_9798e26ad56c_27.action = .yes) ∧
    (review check_9798e26ad56c_27 e = .unused ↔
      e.scope check_9798e26ad56c_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9798e26ad56c_27 e, unused_iff check_9798e26ad56c_27 e⟩
example : tests check_9798e26ad56c_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第四条（节选）　审计机关进行预算执行审计，可以对未纳入预算的财政性资金进行审计或者审计调查。
可选行为记录
-/
def check_25e18ebc5137_4 : Rule :=
  ⟨"审计机关进行预算执行审计，", "对未纳入预算的财政性资金进行审计或者审计调查", .ordinary⟩
theorem rule_25e18ebc5137_4 (e : Evidence) :
    (review check_25e18ebc5137_4 e = success check_25e18ebc5137_4.mode ↔
      e.scope check_25e18ebc5137_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_25e18ebc5137_4 e = .yes ∧ e.actionRecord check_25e18ebc5137_4.action = .yes) ∧
    (review check_25e18ebc5137_4 e = .unused ↔
      e.scope check_25e18ebc5137_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_25e18ebc5137_4 e, unused_iff check_25e18ebc5137_4 e⟩
example : tests check_25e18ebc5137_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二十七条（节选）　开发区内外商投资企业，凡按规定被确认为产品出口企业、先进技术企业和高新技术企业的，同时可以享受国务院、广东省和湛江市规定的其他优惠待遇。
可选行为记录
-/
def check_9c7d64412b9d_27 : Rule :=
  ⟨"开发区内外商投资企业，凡按规定被确认为产品出口企业、先进技术企业和高新技术企业的，同时", "享受国务院、广东省和湛江市规定的其他优惠待遇", .ordinary⟩
theorem rule_9c7d64412b9d_27 (e : Evidence) :
    (review check_9c7d64412b9d_27 e = success check_9c7d64412b9d_27.mode ↔
      e.scope check_9c7d64412b9d_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9c7d64412b9d_27 e = .yes ∧ e.actionRecord check_9c7d64412b9d_27.action = .yes) ∧
    (review check_9c7d64412b9d_27 e = .unused ↔
      e.scope check_9c7d64412b9d_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9c7d64412b9d_27 e, unused_iff check_9c7d64412b9d_27 e⟩
example : tests check_9c7d64412b9d_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
