import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十一条（节选）　未能在立法计划安排的时间提出地方性法规案的，由有关委员会或者省人民政府负责法制工作的部门向主任会议报告。
备选经办方的同案记录
-/
def check_97c3cc85b930_31 : Rule :=
  ⟨"未能在立法计划安排的时间提出地方性法规案的，", "有关委员会", .either "省人民政府", "负责法制工作的部门向主任会议报告"⟩
theorem rule_97c3cc85b930_31 (e : Evidence) :
    recorded check_97c3cc85b930_31 e = true ↔ e.inScope check_97c3cc85b930_31.context = true ∧
      e.sameMatter = true ∧ required check_97c3cc85b930_31 e :=
  recorded_iff check_97c3cc85b930_31 e
example : tests check_97c3cc85b930_31 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第七十三条（节选）　省人民代表大会选举的常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的专门委员会组成人员，本省选出的全国人民代表大会代表，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_b8a7c30951b7_73 : Rule :=
  ⟨"省人民代表大会选举的常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的专门委员会组成人员，本省选出的全国人民代表大会代表，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_b8a7c30951b7_73 (e : Evidence) :
    recorded check_b8a7c30951b7_73 e = true ↔ e.inScope check_b8a7c30951b7_73.context = true ∧
      e.sameMatter = true ∧ required check_b8a7c30951b7_73 e :=
  recorded_iff check_b8a7c30951b7_73 e
example : tests check_b8a7c30951b7_73 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十四条（节选）　核心保护区、建设控制区、风貌协调区的范围应当在保护规划中确定，由县级以上人民政府按照规划具体划定并设立标志。
明列经办方与办理记录
-/
def check_de6d0d43c97f_14 : Rule :=
  ⟨"核心保护区、建设控制区、风貌协调区的范围应当在保护规划中确定，", "县级以上人民政府", .listed, "按照规划具体划定并设立标志"⟩
theorem rule_de6d0d43c97f_14 (e : Evidence) :
    recorded check_de6d0d43c97f_14 e = true ↔ e.inScope check_de6d0d43c97f_14.context = true ∧
      e.sameMatter = true ∧ required check_de6d0d43c97f_14 e :=
  recorded_iff check_de6d0d43c97f_14 e
example : tests check_de6d0d43c97f_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第三十八条（节选）　违反本条例规定，未经国家批准擅自对外开放口岸的，由省人民政府口岸主管部门予以制止，并报国家有关部门处理。
明列经办方与办理记录
-/
def check_0d599cdc0152_38 : Rule :=
  ⟨"违反本条例规定，未经国家批准擅自对外开放口岸的，", "省人民政府口岸主管部门", .listed, "予以制止，并报国家有关部门处理"⟩
theorem rule_0d599cdc0152_38 (e : Evidence) :
    recorded check_0d599cdc0152_38 e = true ↔ e.inScope check_0d599cdc0152_38.context = true ∧
      e.sameMatter = true ∧ required check_0d599cdc0152_38 e :=
  recorded_iff check_0d599cdc0152_38 e
example : tests check_0d599cdc0152_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第三十九条（节选）　建（构）筑物的抗震鉴定、抗震加固费用，由产权人承担。
明列经办方与办理记录
-/
def check_6f45621a6835_39 : Rule :=
  ⟨"建（构）筑物的抗震鉴定、抗震加固费用，", "产权人", .listed, "承担"⟩
theorem rule_6f45621a6835_39 (e : Evidence) :
    recorded check_6f45621a6835_39 e = true ↔ e.inScope check_6f45621a6835_39.context = true ∧
      e.sameMatter = true ∧ required check_6f45621a6835_39 e :=
  recorded_iff check_6f45621a6835_39 e
example : tests check_6f45621a6835_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第四十六条（节选）　有关行政主管部门在监督过程中发现有违反招标投标法律、法规规定行为的，应当依法处理并及时通知项目审核部门，由项目审核部门依法暂停项目执行或者暂停资金拨付。
明列经办方与办理记录
-/
def check_9f542fa7761f_46 : Rule :=
  ⟨"有关行政主管部门在监督过程中发现有违反招标投标法律、法规规定行为的，应当依法处理并及时通知项目审核部门，", "项目审核部门", .listed, "依法暂停项目执行或者暂停资金拨付"⟩
theorem rule_9f542fa7761f_46 (e : Evidence) :
    recorded check_9f542fa7761f_46 e = true ↔ e.inScope check_9f542fa7761f_46.context = true ∧
      e.sameMatter = true ∧ required check_9f542fa7761f_46 e :=
  recorded_iff check_9f542fa7761f_46 e
example : tests check_9f542fa7761f_46 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第四十七条（节选）　《中华人民共和国森林法》、《中华人民共和国森林法实施条例》规定的“林区”由省人民政府划定。
明列经办方与办理记录
-/
def check_92400f06f3dc_47 : Rule :=
  ⟨"《中华人民共和国森林法》、《中华人民共和国森林法实施条例》规定的“林区”", "省人民政府", .listed, "划定"⟩
theorem rule_92400f06f3dc_47 (e : Evidence) :
    recorded check_92400f06f3dc_47 e = true ↔ e.inScope check_92400f06f3dc_47.context = true ∧
      e.sameMatter = true ∧ required check_92400f06f3dc_47 e :=
  recorded_iff check_92400f06f3dc_47 e
example : tests check_92400f06f3dc_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第三十八条（节选）　违反本条例规定的其他行为，由有关行政主管部门依照相关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_79a220f59bf1_38 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关行政主管部门", .listed, "依照相关法律、法规的规定处理"⟩
theorem rule_79a220f59bf1_38 (e : Evidence) :
    recorded check_79a220f59bf1_38 e = true ↔ e.inScope check_79a220f59bf1_38.context = true ∧
      e.sameMatter = true ∧ required check_79a220f59bf1_38 e :=
  recorded_iff check_79a220f59bf1_38 e
example : tests check_79a220f59bf1_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第十八条（节选）　职业技能鉴定质量督导员由本工种高级专业人员和有关行政部门管理人员以及聘请的人员担任。
明列经办方与办理记录
-/
def check_e4a7f96d9fec_18 : Rule :=
  ⟨"职业技能鉴定质量督导员", "本工种高级专业人员和有关行政部门", .listed, "管理人员以及聘请的人员担任"⟩
theorem rule_e4a7f96d9fec_18 (e : Evidence) :
    recorded check_e4a7f96d9fec_18 e = true ↔ e.inScope check_e4a7f96d9fec_18.context = true ∧
      e.sameMatter = true ∧ required check_e4a7f96d9fec_18 e :=
  recorded_iff check_e4a7f96d9fec_18 e
example : tests check_e4a7f96d9fec_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第七条（节选）　职业培训分为初级、中级、高级职业培训，分别由相应的职业学校和职业培训机构实施。
明列经办方与办理记录
-/
def check_89cfef37425b_7 : Rule :=
  ⟨"职业培训分为初级、中级、高级职业培训，分别", "相应的职业学校和职业培训机构", .listed, "实施"⟩
theorem rule_89cfef37425b_7 (e : Evidence) :
    recorded check_89cfef37425b_7 e = true ↔ e.inScope check_89cfef37425b_7.context = true ∧
      e.sameMatter = true ∧ required check_89cfef37425b_7 e :=
  recorded_iff check_89cfef37425b_7 e
example : tests check_89cfef37425b_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第三十条（节选）　企业、事业单位及其负责人违反本条例规定，妨碍和阻挠职工代表大会以及职工代表依法行使职权的，由县级以上人民政府劳动和社会保障、人事行政部门依法纠正。
明列经办方与办理记录
-/
def check_70e25de10976_30 : Rule :=
  ⟨"企业、事业单位及其负责人违反本条例规定，妨碍和阻挠职工代表大会以及职工代表依法行使职权的，", "县级以上人民政府劳动和社会保障、人事行政部门", .listed, "依法纠正"⟩
theorem rule_70e25de10976_30 (e : Evidence) :
    recorded check_70e25de10976_30 e = true ↔ e.inScope check_70e25de10976_30.context = true ∧
      e.sameMatter = true ∧ required check_70e25de10976_30 e :=
  recorded_iff check_70e25de10976_30 e
example : tests check_70e25de10976_30 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
