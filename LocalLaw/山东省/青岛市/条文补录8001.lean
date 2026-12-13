import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第五十条（节选）　除法律、法规、规章另有规定外，同一部门对中小企业实施的多项检查，应当合并进行；
另有规定例外核对
-/
def check_a7b60cb15b17_50 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，同一部门对中小企业实施的多项检查，应当合并进行", .law, [.regulation, .rules], false⟩
theorem rule_a7b60cb15b17_50 (e : Evidence) :
    review check_a7b60cb15b17_50 e = branch check_a7b60cb15b17_50 ↔ matched check_a7b60cb15b17_50 e :=
  branch_iff check_a7b60cb15b17_50 e
example : tests check_a7b60cb15b17_50 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十二条（节选）　除法律、行政法规另有规定外，企业可以与产业工人约定职务科技成果的知识产权归属；
另有规定例外核对
-/
def check_e801fdbc44eb_32 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，企业可以与产业工人约定职务科技成果的知识产权归属", .law, [.administrative], false⟩
theorem rule_e801fdbc44eb_32 (e : Evidence) :
    review check_e801fdbc44eb_32 e = branch check_e801fdbc44eb_32 ↔ matched check_e801fdbc44eb_32 e :=
  branch_iff check_e801fdbc44eb_32 e
example : tests check_e801fdbc44eb_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二十三条（节选）　除法律法规另有规定外，有关部门不得限定市场主体办理政务服务渠道；
另有规定例外核对
-/
def check_b9ee649dd88f_23 : Rule :=
  ⟨"除", "法律法规另有规定", "外，有关部门不得限定市场主体办理政务服务渠道", .law, [.regulation], false⟩
theorem rule_b9ee649dd88f_23 (e : Evidence) :
    review check_b9ee649dd88f_23 e = branch check_b9ee649dd88f_23 ↔ matched check_b9ee649dd88f_23 e :=
  branch_iff check_b9ee649dd88f_23 e
example : tests check_b9ee649dd88f_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第五十三条（节选）　双方另有约定的除外。
另有约定例外核对
-/
def check_9ebeece0cf03_53 : Rule :=
  ⟨"", "双方另有约定", "的除外", .agreement, [], false⟩
theorem rule_9ebeece0cf03_53 (e : Evidence) :
    review check_9ebeece0cf03_53 e = branch check_9ebeece0cf03_53 ↔ matched check_9ebeece0cf03_53 e :=
  branch_iff check_9ebeece0cf03_53 e
example : tests check_9ebeece0cf03_53 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第八条（节选）　法律、法规另有规定的,从其规定。
另有规定援引核对
-/
def check_1673aa77b109_8 : Rule :=
  ⟨"", "法律、法规另有规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_1673aa77b109_8 (e : Evidence) :
    review check_1673aa77b109_8 e = branch check_1673aa77b109_8 ↔ matched check_1673aa77b109_8 e :=
  branch_iff check_1673aa77b109_8 e
example : tests check_1673aa77b109_8 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二十五条（节选）　建设单位应当在竣工验收合格后三个月内，向地下管线管理维护单位办理移交手续，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_73108cbece54_25 : Rule :=
  ⟨"建设单位应当在竣工验收合格后三个月内，向地下管线管理维护单位办理移交手续，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_73108cbece54_25 (e : Evidence) :
    review check_73108cbece54_25 e = branch check_73108cbece54_25 ↔ matched check_73108cbece54_25 e :=
  branch_iff check_73108cbece54_25 e
example : tests check_73108cbece54_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第二条（节选）　法律、法规对城市风貌保护中涉及的文物、古树名木、风景名胜区、自然保护区、森林公园、海岛等的保护另有规定的，适用其规定。
另有规定援引核对
-/
def check_f8e0212388ad_2 : Rule :=
  ⟨"", "法律、法规对城市风貌保护中涉及的文物、古树名木、风景名胜区、自然保护区、森林公园、海岛等的保护另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_f8e0212388ad_2 (e : Evidence) :
    review check_f8e0212388ad_2 e = branch check_f8e0212388ad_2 ↔ matched check_f8e0212388ad_2 e :=
  branch_iff check_f8e0212388ad_2 e
example : tests check_f8e0212388ad_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第二条（节选）　法律法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_95956739203e_2 : Rule :=
  ⟨"", "法律法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_95956739203e_2 (e : Evidence) :
    review check_95956739203e_2 e = branch check_95956739203e_2 ↔ matched check_95956739203e_2 e :=
  branch_iff check_95956739203e_2 e
example : tests check_95956739203e_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第二条（节选）　法律、法规对文物、城市风貌保护、风景名胜区等的市容和环境卫生管理另有规定的，适用其规定。
另有规定援引核对
-/
def check_eabe4aa2086b_2 : Rule :=
  ⟨"", "法律、法规对文物、城市风貌保护、风景名胜区等的市容和环境卫生管理另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_eabe4aa2086b_2 (e : Evidence) :
    review check_eabe4aa2086b_2 e = branch check_eabe4aa2086b_2 ↔ matched check_eabe4aa2086b_2 e :=
  branch_iff check_eabe4aa2086b_2 e
example : tests check_eabe4aa2086b_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_4d9f38e8a458_37 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_4d9f38e8a458_37 (e : Evidence) :
    review check_4d9f38e8a458_37 e = branch check_4d9f38e8a458_37 ↔ matched check_4d9f38e8a458_37 e :=
  branch_iff check_4d9f38e8a458_37 e
example : tests check_4d9f38e8a458_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第十九条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_51c366a4ef51_19 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_51c366a4ef51_19 (e : Evidence) :
    review check_51c366a4ef51_19 e = branch check_51c366a4ef51_19 ↔ matched check_51c366a4ef51_19 e :=
  branch_iff check_51c366a4ef51_19 e
example : tests check_51c366a4ef51_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第五十一条（节选）　对违反本条例的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_99d386e0fb91_51 : Rule :=
  ⟨"对违反本条例的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_99d386e0fb91_51 (e : Evidence) :
    review check_99d386e0fb91_51 e = branch check_99d386e0fb91_51 ↔ matched check_99d386e0fb91_51 e :=
  branch_iff check_99d386e0fb91_51 e
example : tests check_99d386e0fb91_51 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第三十四条（节选）　既有民用建筑所有权人或者使用权人在不影响建筑质量与安全的前提下，可以安装使用可再生能源设施设备，当事人另有约定的除外。
另有约定例外核对
-/
def check_f571ba7bf12b_34 : Rule :=
  ⟨"既有民用建筑所有权人或者使用权人在不影响建筑质量与安全的前提下，可以安装使用可再生能源设施设备，", "当事人另有约定", "的除外", .agreement, [], false⟩
theorem rule_f571ba7bf12b_34 (e : Evidence) :
    review check_f571ba7bf12b_34 e = branch check_f571ba7bf12b_34 ↔ matched check_f571ba7bf12b_34 e :=
  branch_iff check_f571ba7bf12b_34 e
example : tests check_f571ba7bf12b_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四条（节选）　其他跨区（市）和区（市）边界河道，在市河道主管机关的组织协调下，由河道所在区（市）河道主管机关管理，但本条例另有规定的，从其规定。
另有规定援引核对
-/
def check_a4849ce809c9_4 : Rule :=
  ⟨"其他跨区（市）和区（市）边界河道，在市河道主管机关的组织协调下，由河道所在区（市）河道主管机关管理，但", "本条例另有规定", "的，从其规定", .current, [], true⟩
theorem rule_a4849ce809c9_4 (e : Evidence) :
    review check_a4849ce809c9_4 e = branch check_a4849ce809c9_4 ↔ matched check_a4849ce809c9_4 e :=
  branch_iff check_a4849ce809c9_4 e
example : tests check_a4849ce809c9_4 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三十一条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_aaa49c3aa5b6_31 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_aaa49c3aa5b6_31 (e : Evidence) :
    review check_aaa49c3aa5b6_31 e = branch check_aaa49c3aa5b6_31 ↔ matched check_aaa49c3aa5b6_31 e :=
  branch_iff check_aaa49c3aa5b6_31 e
example : tests check_aaa49c3aa5b6_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第六十三条（节选）　物业服务期限届满前，物业服务人决定不再续签物业服务合同的，应当在物业服务合同期限届满九十日前书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
另有约定例外核对
-/
def check_8eaa158c8689_63 : Rule :=
  ⟨"物业服务期限届满前，物业服务人决定不再续签物业服务合同的，应当在物业服务合同期限届满九十日前书面通知业主或者业主委员会，但是", "合同对通知期限另有约定", "的除外", .agreement, [], false⟩
theorem rule_8eaa158c8689_63 (e : Evidence) :
    review check_8eaa158c8689_63 e = branch check_8eaa158c8689_63 ↔ matched check_8eaa158c8689_63 e :=
  branch_iff check_8eaa158c8689_63 e
example : tests check_8eaa158c8689_63 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十一条（节选）　除法律、行政法规另有规定外，单位可以与职务科技成果完成人就科技成果归属、转移转化和收益等进行约定。
另有规定例外核对
-/
def check_ab0717cf7995_21 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，单位可以与职务科技成果完成人就科技成果归属、转移转化和收益等进行约定", .law, [.administrative], false⟩
theorem rule_ab0717cf7995_21 (e : Evidence) :
    review check_ab0717cf7995_21 e = branch check_ab0717cf7995_21 ↔ matched check_ab0717cf7995_21 e :=
  branch_iff check_ab0717cf7995_21 e
example : tests check_ab0717cf7995_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四十三条（节选）　对违反本条例的行为，法律、法规已有处理规定的，适用其规定。
另有规定援引核对
-/
def check_4cd48f082797_43 : Rule :=
  ⟨"对违反本条例的行为，", "法律、法规已有处理规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_4cd48f082797_43 (e : Evidence) :
    review check_4cd48f082797_43 e = branch check_4cd48f082797_43 ↔ matched check_4cd48f082797_43 e :=
  branch_iff check_4cd48f082797_43 e
example : tests check_4cd48f082797_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_c24146af72c0_3 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_c24146af72c0_3 (e : Evidence) :
    review check_c24146af72c0_3 e = branch check_c24146af72c0_3 ↔ matched check_c24146af72c0_3 e :=
  branch_iff check_c24146af72c0_3 e
example : tests check_c24146af72c0_3 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三十一条（节选）　法律另有规定的除外。
另有规定例外核对
-/
def check_c24146af72c0_31 : Rule :=
  ⟨"", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_c24146af72c0_31 (e : Evidence) :
    review check_c24146af72c0_31 e = branch check_c24146af72c0_31 ↔ matched check_c24146af72c0_31 e :=
  branch_iff check_c24146af72c0_31 e
example : tests check_c24146af72c0_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
