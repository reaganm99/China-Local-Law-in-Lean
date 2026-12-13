import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三十一条（节选）　乡镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销；乡镇人民代表大会主席、副主席，辞去代表职务的请求被接受的，其主席、副主席的职务相应终止。
两处明示条件及对应事项核对
-/
def check_337714c0de42_31 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的代表职务被罢免的", "其主席、副主席的职务相应撤销", "乡镇人民代表大会主席、副主席，辞去代表职务的请求被接受的", "其主席、副主席的职务相应终止", .independent⟩
theorem rule_337714c0de42_31 (e : Evidence) :
    ((review check_337714c0de42_31 e).1 = .refer check_337714c0de42_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_337714c0de42_31.first = .yes) ∧
    ((review check_337714c0de42_31 e).2 = .refer check_337714c0de42_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_337714c0de42_31.second = .yes ∧ additional check_337714c0de42_31 e = .yes) :=
  review_iff check_337714c0de42_31 e
set_option maxRecDepth 4096 in
example : tests check_337714c0de42_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第二十二条（节选）　常委会组成人员违反本守则的，向常委会主任会议作出说明；情节严重的，向常委会主任会议作出检查。
程度条件与前段情形分开核对
-/
def check_f9c75906eda6_22 : Rule :=
  ⟨"常委会组成人员违反本守则的", "向常委会主任会议作出说明", "情节严重的", "向常委会主任会议作出检查", .degree⟩
theorem rule_f9c75906eda6_22 (e : Evidence) :
    ((review check_f9c75906eda6_22 e).1 = .refer check_f9c75906eda6_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f9c75906eda6_22.first = .yes) ∧
    ((review check_f9c75906eda6_22 e).2 = .refer check_f9c75906eda6_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f9c75906eda6_22.second = .yes ∧ additional check_f9c75906eda6_22 e = .yes) :=
  review_iff check_f9c75906eda6_22 e
set_option maxRecDepth 4096 in
example : tests check_f9c75906eda6_22 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门或者相关机构组织不履行本条例所规定职责的，由上级人民政府、本级人民政府或者新闻出版广电部门依据其职权责令改正；逾期不改正的，对直接负责人和有关责任人给予处分。
后续条件和初始情形分开核对
-/
def check_e2c4a707c4fe_37 : Rule :=
  ⟨"县级以上人民政府及其有关部门或者相关机构组织不履行本条例所规定职责的", "由上级人民政府、本级人民政府或者新闻出版广电部门依据其职权责令改正", "逾期不改正的", "对直接负责人和有关责任人给予处分", .later⟩
theorem rule_e2c4a707c4fe_37 (e : Evidence) :
    ((review check_e2c4a707c4fe_37 e).1 = .refer check_e2c4a707c4fe_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e2c4a707c4fe_37.first = .yes) ∧
    ((review check_e2c4a707c4fe_37 e).2 = .refer check_e2c4a707c4fe_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e2c4a707c4fe_37.second = .yes ∧ additional check_e2c4a707c4fe_37 e = .yes) :=
  review_iff check_e2c4a707c4fe_37 e
set_option maxRecDepth 4096 in
example : tests check_e2c4a707c4fe_37 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第六条（节选）　乡（镇）、村集体经济组织不健全的，分别由乡（镇）人民政府、村民委员会发包；组（社）集体经济组织不健全的，由村民小组发包，或者村民委员会代行发包。
两处明示条件及对应事项核对
-/
def check_a225ee1f527c_6 : Rule :=
  ⟨"乡（镇）、村集体经济组织不健全的", "分别由乡（镇）人民政府、村民委员会发包", "组（社）集体经济组织不健全的", "由村民小组发包，或者村民委员会代行发包", .independent⟩
theorem rule_a225ee1f527c_6 (e : Evidence) :
    ((review check_a225ee1f527c_6 e).1 = .refer check_a225ee1f527c_6.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a225ee1f527c_6.first = .yes) ∧
    ((review check_a225ee1f527c_6 e).2 = .refer check_a225ee1f527c_6.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a225ee1f527c_6.second = .yes ∧ additional check_a225ee1f527c_6 e = .yes) :=
  review_iff check_a225ee1f527c_6 e
set_option maxRecDepth 4096 in
example : tests check_a225ee1f527c_6 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四十一条（节选）　非全日制用工劳动合同的终止，双方有约定的，按照约定办理；未有约定的，任何一方均可随时通知对方终止劳动合同。
两处明示条件及对应事项核对
-/
def check_3d8c3a79e706_41 : Rule :=
  ⟨"非全日制用工劳动合同的终止，双方有约定的", "按照约定办理", "未有约定的", "任何一方均可随时通知对方终止劳动合同", .independent⟩
theorem rule_3d8c3a79e706_41 (e : Evidence) :
    ((review check_3d8c3a79e706_41 e).1 = .refer check_3d8c3a79e706_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3d8c3a79e706_41.first = .yes) ∧
    ((review check_3d8c3a79e706_41 e).2 = .refer check_3d8c3a79e706_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3d8c3a79e706_41.second = .yes ∧ additional check_3d8c3a79e706_41 e = .yes) :=
  review_iff check_3d8c3a79e706_41 e
set_option maxRecDepth 4096 in
example : tests check_3d8c3a79e706_41 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第三十条（节选）　选举所投的票数，等于或者少于投票人数的，投票有效；多于投票人数的，投票无效。
两处明示条件及对应事项核对
-/
def check_7844bf58a150_30 : Rule :=
  ⟨"选举所投的票数，等于或者少于投票人数的", "投票有效", "多于投票人数的", "投票无效", .independent⟩
theorem rule_7844bf58a150_30 (e : Evidence) :
    ((review check_7844bf58a150_30 e).1 = .refer check_7844bf58a150_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7844bf58a150_30.first = .yes) ∧
    ((review check_7844bf58a150_30 e).2 = .refer check_7844bf58a150_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7844bf58a150_30.second = .yes ∧ additional check_7844bf58a150_30 e = .yes) :=
  review_iff check_7844bf58a150_30 e
set_option maxRecDepth 4096 in
example : tests check_7844bf58a150_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十六条（节选）　国家所有的宜林地，国家近期不能造林的，可承包给集体单位或个人进行造林；集体所有的宜林地，集体或当地农民近期不能全部造林的，可与其他单位合作造林或承包给个人造林。
两处明示条件及对应事项核对
-/
def check_686679d1da66_36 : Rule :=
  ⟨"国家所有的宜林地，国家近期不能造林的", "可承包给集体单位或个人进行造林", "集体所有的宜林地，集体或当地农民近期不能全部造林的", "可与其他单位合作造林或承包给个人造林", .independent⟩
theorem rule_686679d1da66_36 (e : Evidence) :
    ((review check_686679d1da66_36 e).1 = .refer check_686679d1da66_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_686679d1da66_36.first = .yes) ∧
    ((review check_686679d1da66_36 e).2 = .refer check_686679d1da66_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_686679d1da66_36.second = .yes ∧ additional check_686679d1da66_36 e = .yes) :=
  review_iff check_686679d1da66_36 e
set_option maxRecDepth 4096 in
example : tests check_686679d1da66_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十六条（节选）　对于符合条件的，予以批准和发证；不符合条件的，不予批准和发证，并书面通知申请人。
两处明示条件及对应事项核对
-/
def check_ef929c25537b_26 : Rule :=
  ⟨"对于符合条件的", "予以批准和发证", "不符合条件的", "不予批准和发证，并书面通知申请人", .independent⟩
theorem rule_ef929c25537b_26 (e : Evidence) :
    ((review check_ef929c25537b_26 e).1 = .refer check_ef929c25537b_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ef929c25537b_26.first = .yes) ∧
    ((review check_ef929c25537b_26 e).2 = .refer check_ef929c25537b_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ef929c25537b_26.second = .yes ∧ additional check_ef929c25537b_26 e = .yes) :=
  review_iff check_ef929c25537b_26 e
set_option maxRecDepth 4096 in
example : tests check_ef929c25537b_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十八条（节选）　不能按期投入资本、动工兴建的，经批准可以延期；超过法定期限未投入资本、动工兴建的，收回土地使用权，注销土地使用证书。
两处明示条件及对应事项核对
-/
def check_5cb5a7048bcc_18 : Rule :=
  ⟨"不能按期投入资本、动工兴建的", "经批准可以延期", "超过法定期限未投入资本、动工兴建的", "收回土地使用权，注销土地使用证书", .independent⟩
theorem rule_5cb5a7048bcc_18 (e : Evidence) :
    ((review check_5cb5a7048bcc_18 e).1 = .refer check_5cb5a7048bcc_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5cb5a7048bcc_18.first = .yes) ∧
    ((review check_5cb5a7048bcc_18 e).2 = .refer check_5cb5a7048bcc_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5cb5a7048bcc_18.second = .yes ∧ additional check_5cb5a7048bcc_18 e = .yes) :=
  review_iff check_5cb5a7048bcc_18 e
set_option maxRecDepth 4096 in
example : tests check_5cb5a7048bcc_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
