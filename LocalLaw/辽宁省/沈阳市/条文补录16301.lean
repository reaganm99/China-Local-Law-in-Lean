import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第二十二条（节选）　违反本条例第十六条第三项、第四项和第十七条规定，有下列行为之一的，由市或者区、县（市）人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施；逾期不恢复原状或者未采取补救措施的，依法强制执行；给他人造成损失的，依法承担民事责任；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：(一)堆放阻碍农田水利设施蓄水、输水、排水的物体的；（二）建设妨碍农田水利设施蓄水、输水、排水的建筑物和构筑物的；
按引导语核对前两项的归属
-/
def check_3bf5821a4a0a_22 : Rule :=
  ⟨"违反本条例第十六条第三项、第四项和第十七条规定，有下列行为之一的，由市或者区、县（市）人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施；逾期不恢复原状或者未采取补救措施的，依法强制执行；给他人造成损失的，依法承担民事责任；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "堆放阻碍农田水利设施蓄水、输水、排水的物体的", "建设妨碍农田水利设施蓄水、输水、排水的建筑物和构筑物的"⟩
theorem rule_3bf5821a4a0a_22 (e : Evidence) (i : Position) :
    review check_3bf5821a4a0a_22 e i = .listed ↔
    e.applies check_3bf5821a4a0a_22 i (words check_3bf5821a4a0a_22 i) = .yes ∧
    e.fact check_3bf5821a4a0a_22 i (words check_3bf5821a4a0a_22 i) = .yes :=
  positive_iff check_3bf5821a4a0a_22 e i
example : tests check_3bf5821a4a0a_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第二十三条（节选）　在安全保护区内进行下列施工作业活动，需要行政许可的，有关主管部门应当在作出行政许可前，书面征求地铁建设单位、运营单位意见，地铁建设单位、运营单位应当在有关主管部门规定的期限内给予书面答复；依法不需要行政许可的，施工单位应当在施工作业前，书面告知地铁建设单位、运营单位：（一）新建、改建、扩建、拆除建（构）筑物；（二）在过河隧道、桥梁河段挖沙、疏浚河道；
按引导语核对前两项的归属
-/
def check_7cf88e5d32b3_23 : Rule :=
  ⟨"在安全保护区内进行下列施工作业活动，需要行政许可的，有关主管部门应当在作出行政许可前，书面征求地铁建设单位、运营单位意见，地铁建设单位、运营单位应当在有关主管部门规定的期限内给予书面答复；依法不需要行政许可的，施工单位应当在施工作业前，书面告知地铁建设单位、运营单位", .member, "新建、改建、扩建、拆除建（构）筑物", "在过河隧道、桥梁河段挖沙、疏浚河道"⟩
theorem rule_7cf88e5d32b3_23 (e : Evidence) (i : Position) :
    review check_7cf88e5d32b3_23 e i = .listed ↔
    e.applies check_7cf88e5d32b3_23 i (words check_7cf88e5d32b3_23 i) = .yes ∧
    e.fact check_7cf88e5d32b3_23 i (words check_7cf88e5d32b3_23 i) = .yes :=
  positive_iff check_7cf88e5d32b3_23 e i
example : tests check_7cf88e5d32b3_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第三十三条（节选）　在地铁设施范围内禁止下列行为：（一）在地铁车站、车厢内擅自从事销售、散发宣传品等活动；（二）在地铁站台、站厅、出入口、通道擅自堆放杂物、停放车辆；
按引导语核对前两项禁止事项
-/
def check_7cf88e5d32b3_33 : Rule :=
  ⟨"在地铁设施范围内禁止下列行为", .ban, "在地铁车站、车厢内擅自从事销售、散发宣传品等活动", "在地铁站台、站厅、出入口、通道擅自堆放杂物、停放车辆"⟩
theorem rule_7cf88e5d32b3_33 (e : Evidence) (i : Position) :
    review check_7cf88e5d32b3_33 e i = .prohibited ↔
    e.applies check_7cf88e5d32b3_33 i (words check_7cf88e5d32b3_33 i) = .yes ∧
    e.fact check_7cf88e5d32b3_33 i (words check_7cf88e5d32b3_33 i) = .yes :=
  positive_iff check_7cf88e5d32b3_33 e i
example : tests check_7cf88e5d32b3_33 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三十六条（节选）　禁止下列有碍环境卫生的行为：（一）随地吐痰、便溺；（二）乱丢瓜果皮核、烟头、纸屑、口香糖、饮料罐、包装袋、宣传品等废弃物；
按引导语核对前两项禁止事项
-/
def check_2f130a0cf90e_36 : Rule :=
  ⟨"禁止下列有碍环境卫生的行为", .ban, "随地吐痰、便溺", "乱丢瓜果皮核、烟头、纸屑、口香糖、饮料罐、包装袋、宣传品等废弃物"⟩
theorem rule_2f130a0cf90e_36 (e : Evidence) (i : Position) :
    review check_2f130a0cf90e_36 e i = .prohibited ↔
    e.applies check_2f130a0cf90e_36 i (words check_2f130a0cf90e_36 i) = .yes ∧
    e.fact check_2f130a0cf90e_36 i (words check_2f130a0cf90e_36 i) = .yes :=
  positive_iff check_2f130a0cf90e_36 e i
example : tests check_2f130a0cf90e_36 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第三十三条（节选）　建筑工程施工应当遵守下列防尘规定：（一）施工工地出入口应当公示施工扬尘防治措施、负责人、投诉举报电话等信息。（二）施工工地周围应当按照有关规定设置连续、密闭的围挡。
按引导语核对前两项义务
-/
def check_98dd6e7f29af_33 : Rule :=
  ⟨"建筑工程施工应当遵守下列防尘规定", .must, "施工工地出入口应当公示施工扬尘防治措施、负责人、投诉举报电话等信息", "施工工地周围应当按照有关规定设置连续、密闭的围挡"⟩
theorem rule_98dd6e7f29af_33 (e : Evidence) (i : Position) :
    review check_98dd6e7f29af_33 e i = .fulfilled ↔
    e.applies check_98dd6e7f29af_33 i (words check_98dd6e7f29af_33 i) = .yes ∧
    e.fact check_98dd6e7f29af_33 i (words check_98dd6e7f29af_33 i) = .yes :=
  positive_iff check_98dd6e7f29af_33 e i
example : tests check_98dd6e7f29af_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第五十五条（节选）　市和区、县（市）人民政府，市或者区、县（市）生态环境主管部门和其他负有大气环境保护监督管理职责的部门，有下列情形之一的，由上级主管机关或者监察机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定制定、实施大气环境质量限期达标规划的；（二）违反规定核发排污许可证的；
按引导语核对前两项的归属
-/
def check_98dd6e7f29af_55 : Rule :=
  ⟨"市和区、县（市）人民政府，市或者区、县（市）生态环境主管部门和其他负有大气环境保护监督管理职责的部门，有下列情形之一的，由上级主管机关或者监察机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定制定、实施大气环境质量限期达标规划的", "违反规定核发排污许可证的"⟩
theorem rule_98dd6e7f29af_55 (e : Evidence) (i : Position) :
    review check_98dd6e7f29af_55 e i = .listed ↔
    e.applies check_98dd6e7f29af_55 i (words check_98dd6e7f29af_55 i) = .yes ∧
    e.fact check_98dd6e7f29af_55 i (words check_98dd6e7f29af_55 i) = .yes :=
  positive_iff check_98dd6e7f29af_55 e i
example : tests check_98dd6e7f29af_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第十九条（节选）　生产经营单位的决策机构、主要负责人或者个人经营的投资人应当依法保证安全生产所必需的资金投入，用于下列安全生产事项：（一）研究和推广应用安全生产科学技术；（二）采用安全生产新工艺、新材料；
按引导语核对前两项的归属
-/
def check_0d54bd2d8dd6_19 : Rule :=
  ⟨"生产经营单位的决策机构、主要负责人或者个人经营的投资人应当依法保证安全生产所必需的资金投入，用于下列安全生产事项", .member, "研究和推广应用安全生产科学技术", "采用安全生产新工艺、新材料"⟩
theorem rule_0d54bd2d8dd6_19 (e : Evidence) (i : Position) :
    review check_0d54bd2d8dd6_19 e i = .listed ↔
    e.applies check_0d54bd2d8dd6_19 i (words check_0d54bd2d8dd6_19 i) = .yes ∧
    e.fact check_0d54bd2d8dd6_19 i (words check_0d54bd2d8dd6_19 i) = .yes :=
  positive_iff check_0d54bd2d8dd6_19 e i
example : tests check_0d54bd2d8dd6_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十条（节选）　公民应当维护公共秩序，遵守下列规定：（一）举止得体，语言文明，不大声喧哗；（二）携犬出户采取必要的安全措施，不危害他人人身安全；
按引导语核对前两项义务
-/
def check_4d4d502c67ce_10 : Rule :=
  ⟨"公民应当维护公共秩序，遵守下列规定", .must, "举止得体，语言文明，不大声喧哗", "携犬出户采取必要的安全措施，不危害他人人身安全"⟩
theorem rule_4d4d502c67ce_10 (e : Evidence) (i : Position) :
    review check_4d4d502c67ce_10 e i = .fulfilled ↔
    e.applies check_4d4d502c67ce_10 i (words check_4d4d502c67ce_10 i) = .yes ∧
    e.fact check_4d4d502c67ce_10 i (words check_4d4d502c67ce_10 i) = .yes :=
  positive_iff check_4d4d502c67ce_10 e i
example : tests check_4d4d502c67ce_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十九条（节选）　住宅电梯使用单位除遵守本条例第十六条、第十七条、第十八条规定外，还应当遵守以下规定：(一)将住宅电梯检验检测、改造修理、维护保养、运行管理等相关信息向业主公示，接受业主监督；(二)住宅电梯出现不能及时整改消除的安全隐患或者异常情况，按照有关规定需要停止使用住宅电梯的，及时向业主公告；
按引导语核对前两项义务
-/
def check_14b30ad9922a_39 : Rule :=
  ⟨"住宅电梯使用单位除遵守本条例第十六条、第十七条、第十八条规定外，还应当遵守以下规定", .must, "将住宅电梯检验检测、改造修理、维护保养、运行管理等相关信息向业主公示，接受业主监督", "住宅电梯出现不能及时整改消除的安全隐患或者异常情况，按照有关规定需要停止使用住宅电梯的，及时向业主公告"⟩
theorem rule_14b30ad9922a_39 (e : Evidence) (i : Position) :
    review check_14b30ad9922a_39 e i = .fulfilled ↔
    e.applies check_14b30ad9922a_39 i (words check_14b30ad9922a_39 i) = .yes ∧
    e.fact check_14b30ad9922a_39 i (words check_14b30ad9922a_39 i) = .yes :=
  positive_iff check_14b30ad9922a_39 e i
example : tests check_14b30ad9922a_39 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
