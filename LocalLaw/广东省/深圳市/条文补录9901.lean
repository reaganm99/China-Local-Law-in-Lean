import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第四十一条（节选）　区人民代表大会代表建议、批评和意见的提出和办理，可以参照适用本规定。
可选行为记录
-/
def check_abd9cb42a643_41 : Rule :=
  ⟨"区人民代表大会代表建议、批评和意见的提出和办理，", "参照适用本规定", .ordinary⟩
theorem rule_abd9cb42a643_41 (e : Evidence) :
    (review check_abd9cb42a643_41 e = success check_abd9cb42a643_41.mode ↔
      e.scope check_abd9cb42a643_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_abd9cb42a643_41 e = .yes ∧ e.actionRecord check_abd9cb42a643_41.action = .yes) ∧
    (review check_abd9cb42a643_41 e = .unused ↔
      e.scope check_abd9cb42a643_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_abd9cb42a643_41 e, unused_iff check_abd9cb42a643_41 e⟩
example : tests check_abd9cb42a643_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十四条（节选）　经主持人同意，陈述人可以书面或者其他方式进行陈述。
可选行为记录
-/
def check_4c4d338f2d56_24 : Rule :=
  ⟨"经主持人同意，陈述人", "书面或者其他方式进行陈述", .ordinary⟩
theorem rule_4c4d338f2d56_24 (e : Evidence) :
    (review check_4c4d338f2d56_24 e = success check_4c4d338f2d56_24.mode ↔
      e.scope check_4c4d338f2d56_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4c4d338f2d56_24 e = .yes ∧ e.actionRecord check_4c4d338f2d56_24.action = .yes) ∧
    (review check_4c4d338f2d56_24 e = .unused ↔
      e.scope check_4c4d338f2d56_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4c4d338f2d56_24 e, unused_iff check_4c4d338f2d56_24 e⟩
example : tests check_4c4d338f2d56_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十七条（节选）　在主持人的主持下，各方陈述人可以就主要事实及争议进行辩论。
可选行为记录
-/
def check_4c4d338f2d56_27 : Rule :=
  ⟨"在主持人的主持下，各方陈述人", "就主要事实及争议进行辩论", .ordinary⟩
theorem rule_4c4d338f2d56_27 (e : Evidence) :
    (review check_4c4d338f2d56_27 e = success check_4c4d338f2d56_27.mode ↔
      e.scope check_4c4d338f2d56_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4c4d338f2d56_27 e = .yes ∧ e.actionRecord check_4c4d338f2d56_27.action = .yes) ∧
    (review check_4c4d338f2d56_27 e = .unused ↔
      e.scope check_4c4d338f2d56_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4c4d338f2d56_27 e, unused_iff check_4c4d338f2d56_27 e⟩
example : tests check_4c4d338f2d56_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第三十七条（节选）　市人民代表大会专门委员会、常务委员会工作机构根据法规案审议的需要，经主任会议同意，可以就法规草案中专业性较强的条款组织有关单位在常务委员会会议第一次审议法规案时进行解读。
可选行为记录
-/
def check_eed50226ea34_37 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会工作机构根据法规案审议的需要，经主任会议同意，", "就法规草案中专业性较强的条款组织有关单位在常务委员会会议第一次审议法规案时进行解读", .ordinary⟩
theorem rule_eed50226ea34_37 (e : Evidence) :
    (review check_eed50226ea34_37 e = success check_eed50226ea34_37.mode ↔
      e.scope check_eed50226ea34_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eed50226ea34_37 e = .yes ∧ e.actionRecord check_eed50226ea34_37.action = .yes) ∧
    (review check_eed50226ea34_37 e = .unused ↔
      e.scope check_eed50226ea34_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eed50226ea34_37 e, unused_iff check_eed50226ea34_37 e⟩
example : tests check_eed50226ea34_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第三十条（节选）　在软土、砂土、溶洞、高含水率等地质条件特殊的地段，保护范围可以适当扩大。
可选行为记录
-/
def check_e0607738a13c_30 : Rule :=
  ⟨"在软土、砂土、溶洞、高含水率等地质条件特殊的地段，保护范围", "适当扩大", .ordinary⟩
theorem rule_e0607738a13c_30 (e : Evidence) :
    (review check_e0607738a13c_30 e = success check_e0607738a13c_30.mode ↔
      e.scope check_e0607738a13c_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0607738a13c_30 e = .yes ∧ e.actionRecord check_e0607738a13c_30.action = .yes) ∧
    (review check_e0607738a13c_30 e = .unused ↔
      e.scope check_e0607738a13c_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0607738a13c_30 e, unused_iff check_e0607738a13c_30 e⟩
example : tests check_e0607738a13c_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十八条（节选）　建筑业、零售业、餐饮业等行业，可以由工会与用人单位代表进行集体谈判，签订区域性、行业性集体合同。
可选行为记录
-/
def check_9e380eab44db_28 : Rule :=
  ⟨"建筑业、零售业、餐饮业等行业，", "由工会与用人单位代表进行集体谈判，签订区域性、行业性集体合同", .ordinary⟩
theorem rule_9e380eab44db_28 (e : Evidence) :
    (review check_9e380eab44db_28 e = success check_9e380eab44db_28.mode ↔
      e.scope check_9e380eab44db_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9e380eab44db_28 e = .yes ∧ e.actionRecord check_9e380eab44db_28.action = .yes) ∧
    (review check_9e380eab44db_28 e = .unused ↔
      e.scope check_9e380eab44db_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9e380eab44db_28 e, unused_iff check_9e380eab44db_28 e⟩
example : tests check_9e380eab44db_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第五十五条（节选）　受雇于本市企业、事业单位工作并以工资收入为主要生活来源的香港、澳门、台湾人员和外籍人员经本人自愿申请，可以加入本市的工会组织，依法享有工会会员的权利，履行相应的义务。
可选行为记录
-/
def check_9e380eab44db_55 : Rule :=
  ⟨"受雇于本市企业、事业单位工作并以工资收入为主要生活来源的香港、澳门、台湾人员和外籍人员经本人自愿申请，", "加入本市的工会组织，依法享有工会会员的权利，履行相应的义务", .ordinary⟩
theorem rule_9e380eab44db_55 (e : Evidence) :
    (review check_9e380eab44db_55 e = success check_9e380eab44db_55.mode ↔
      e.scope check_9e380eab44db_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9e380eab44db_55 e = .yes ∧ e.actionRecord check_9e380eab44db_55.action = .yes) ∧
    (review check_9e380eab44db_55 e = .unused ↔
      e.scope check_9e380eab44db_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9e380eab44db_55 e, unused_iff check_9e380eab44db_55 e⟩
example : tests check_9e380eab44db_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第二十八条（节选）　有关的专门委员会或者工作机构经主任会议委托可以对法律、法规实施或者废止工作方案的执行情况进行检查。
可选行为记录
-/
def check_8fc50242d53c_28 : Rule :=
  ⟨"有关的专门委员会或者工作机构经主任会议委托", "对法律、法规实施或者废止工作方案的执行情况进行检查", .ordinary⟩
theorem rule_8fc50242d53c_28 (e : Evidence) :
    (review check_8fc50242d53c_28 e = success check_8fc50242d53c_28.mode ↔
      e.scope check_8fc50242d53c_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8fc50242d53c_28 e = .yes ∧ e.actionRecord check_8fc50242d53c_28.action = .yes) ∧
    (review check_8fc50242d53c_28 e = .unused ↔
      e.scope check_8fc50242d53c_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8fc50242d53c_28 e, unused_iff check_8fc50242d53c_28 e⟩
example : tests check_8fc50242d53c_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第四十三条（节选）　检测单位可以根据有关部门或者质监机构的委托，对建筑材料、建筑构配件和设备以及工程质量进行监督检测。
可选行为记录
-/
def check_0fff5969e256_43 : Rule :=
  ⟨"检测单位", "根据有关部门或者质监机构的委托，对建筑材料、建筑构配件和设备以及工程质量进行监督检测", .ordinary⟩
theorem rule_0fff5969e256_43 (e : Evidence) :
    (review check_0fff5969e256_43 e = success check_0fff5969e256_43.mode ↔
      e.scope check_0fff5969e256_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0fff5969e256_43 e = .yes ∧ e.actionRecord check_0fff5969e256_43.action = .yes) ∧
    (review check_0fff5969e256_43 e = .unused ↔
      e.scope check_0fff5969e256_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0fff5969e256_43 e, unused_iff check_0fff5969e256_43 e⟩
example : tests check_0fff5969e256_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
