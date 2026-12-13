import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十条（节选）　省人大代表可以按照便于组织和开展活动的原则，按地区或者按行业、专业组成代表小组，开展代表小组活动。
可选行为记录
-/
def check_fcd7e591397f_10 : Rule :=
  ⟨"省人大代表", "按照便于组织和开展活动的原则，按地区或者按行业、专业组成代表小组，开展代表小组活动", .ordinary⟩
theorem rule_fcd7e591397f_10 (e : Evidence) :
    (review check_fcd7e591397f_10 e = success check_fcd7e591397f_10.mode ↔
      e.scope check_fcd7e591397f_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fcd7e591397f_10 e = .yes ∧ e.actionRecord check_fcd7e591397f_10.action = .yes) ∧
    (review check_fcd7e591397f_10 e = .unused ↔
      e.scope check_fcd7e591397f_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fcd7e591397f_10 e, unused_iff check_fcd7e591397f_10 e⟩
example : tests check_fcd7e591397f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十二条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会、常务委员会工作机构可以就有关问题开展调研询问，并向常务委员会或者主任会议提出报告。
可选行为记录
-/
def check_03894ebd38e9_32 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会、常务委员会工作机构", "就有关问题开展调研询问，并向常务委员会或者主任会议提出报告", .ordinary⟩
theorem rule_03894ebd38e9_32 (e : Evidence) :
    (review check_03894ebd38e9_32 e = success check_03894ebd38e9_32.mode ↔
      e.scope check_03894ebd38e9_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_03894ebd38e9_32 e = .yes ∧ e.actionRecord check_03894ebd38e9_32.action = .yes) ∧
    (review check_03894ebd38e9_32 e = .unused ↔
      e.scope check_03894ebd38e9_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_03894ebd38e9_32 e, unused_iff check_03894ebd38e9_32 e⟩
example : tests check_03894ebd38e9_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十三条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其所属工作部门、省监察委员会、省高级人民法院、海南自由贸易港知识产权法院、省第一中级人民法院、省第二中级人民法院、省人民检察院、省人民检察院第一分院、省人民检察院第二分院的质询案。
可选行为记录
-/
def check_03894ebd38e9_33 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，", "向常务委员会书面提出对省人民政府及其所属工作部门、省监察委员会、省高级人民法院、海南自由贸易港知识产权法院、省第一中级人民法院、省第二中级人民法院、省人民检察院、省人民检察院第一分院、省人民检察院第二分院的质询案", .ordinary⟩
theorem rule_03894ebd38e9_33 (e : Evidence) :
    (review check_03894ebd38e9_33 e = success check_03894ebd38e9_33.mode ↔
      e.scope check_03894ebd38e9_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_03894ebd38e9_33 e = .yes ∧ e.actionRecord check_03894ebd38e9_33.action = .yes) ∧
    (review check_03894ebd38e9_33 e = .unused ↔
      e.scope check_03894ebd38e9_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_03894ebd38e9_33 e, unused_iff check_03894ebd38e9_33 e⟩
example : tests check_03894ebd38e9_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十一条（节选）　省人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_0b5ffb63b6d9_51 : Rule :=
  ⟨"省人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_0b5ffb63b6d9_51 (e : Evidence) :
    (review check_0b5ffb63b6d9_51 e = success check_0b5ffb63b6d9_51.mode ↔
      e.scope check_0b5ffb63b6d9_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0b5ffb63b6d9_51 e = .yes ∧ e.actionRecord check_0b5ffb63b6d9_51.action = .yes) ∧
    (review check_0b5ffb63b6d9_51 e = .unused ↔
      e.scope check_0b5ffb63b6d9_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0b5ffb63b6d9_51 e, unused_iff check_0b5ffb63b6d9_51 e⟩
example : tests check_0b5ffb63b6d9_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十三条（节选）　其他公司制企业的董事会中，可以有职工董事。
可选行为记录
-/
def check_3d9a3046d31d_33 : Rule :=
  ⟨"其他公司制企业的董事会中，", "有职工董事", .ordinary⟩
theorem rule_3d9a3046d31d_33 (e : Evidence) :
    (review check_3d9a3046d31d_33 e = success check_3d9a3046d31d_33.mode ↔
      e.scope check_3d9a3046d31d_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3d9a3046d31d_33 e = .yes ∧ e.actionRecord check_3d9a3046d31d_33.action = .yes) ∧
    (review check_3d9a3046d31d_33 e = .unused ↔
      e.scope check_3d9a3046d31d_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3d9a3046d31d_33 e, unused_iff check_3d9a3046d31d_33 e⟩
example : tests check_3d9a3046d31d_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第十六条（节选）　散居的少数民族应选当地人民代表大会的代表，每一代表所代表的人口数可以少于当地人民代表大会每一代表所代表的人口数。
可选行为记录
-/
def check_0c99e12c1a6d_16 : Rule :=
  ⟨"散居的少数民族应选当地人民代表大会的代表，每一代表所代表的人口数", "少于当地人民代表大会每一代表所代表的人口数", .ordinary⟩
theorem rule_0c99e12c1a6d_16 (e : Evidence) :
    (review check_0c99e12c1a6d_16 e = success check_0c99e12c1a6d_16.mode ↔
      e.scope check_0c99e12c1a6d_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c99e12c1a6d_16 e = .yes ∧ e.actionRecord check_0c99e12c1a6d_16.action = .yes) ∧
    (review check_0c99e12c1a6d_16 e = .unused ↔
      e.scope check_0c99e12c1a6d_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c99e12c1a6d_16 e, unused_iff check_0c99e12c1a6d_16 e⟩
example : tests check_0c99e12c1a6d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第十七条（节选）　有少数民族聚居的不设区的市、市辖区、县、自治县、乡、镇的人民代表大会代表的产生，按照当地的民族关系和居住状况，各少数民族选民可以单独选举或者联合选举。
可选行为记录
-/
def check_0c99e12c1a6d_17 : Rule :=
  ⟨"有少数民族聚居的不设区的市、市辖区、县、自治县、乡、镇的人民代表大会代表的产生，按照当地的民族关系和居住状况，各少数民族选民", "单独选举或者联合选举", .ordinary⟩
theorem rule_0c99e12c1a6d_17 (e : Evidence) :
    (review check_0c99e12c1a6d_17 e = success check_0c99e12c1a6d_17.mode ↔
      e.scope check_0c99e12c1a6d_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c99e12c1a6d_17 e = .yes ∧ e.actionRecord check_0c99e12c1a6d_17.action = .yes) ∧
    (review check_0c99e12c1a6d_17 e = .unused ↔
      e.scope check_0c99e12c1a6d_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c99e12c1a6d_17 e, unused_iff check_0c99e12c1a6d_17 e⟩
example : tests check_0c99e12c1a6d_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第二十五条（节选）　在对审查要求、审查建议进行审查时，根据需要可以与提出机关、组织或者公民沟通，询问有关情况，要求补充有关材料。
可选行为记录
-/
def check_df5c3177541b_25 : Rule :=
  ⟨"在对审查要求、审查建议进行审查时，根据需要", "与提出机关、组织或者公民沟通，询问有关情况，要求补充有关材料", .ordinary⟩
theorem rule_df5c3177541b_25 (e : Evidence) :
    (review check_df5c3177541b_25 e = success check_df5c3177541b_25.mode ↔
      e.scope check_df5c3177541b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_df5c3177541b_25 e = .yes ∧ e.actionRecord check_df5c3177541b_25.action = .yes) ∧
    (review check_df5c3177541b_25 e = .unused ↔
      e.scope check_df5c3177541b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_df5c3177541b_25 e, unused_iff check_df5c3177541b_25 e⟩
example : tests check_df5c3177541b_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第三十一条（节选）　在调查土地权属界线时，申请人、相邻人或其委托代理人可以带1至2名熟悉土地权属界线的人员协助指界。
可选行为记录
-/
def check_21ef2179a007_31 : Rule :=
  ⟨"在调查土地权属界线时，申请人、相邻人或其委托代理人", "带1至2名熟悉土地权属界线的人员协助指界", .ordinary⟩
theorem rule_21ef2179a007_31 (e : Evidence) :
    (review check_21ef2179a007_31 e = success check_21ef2179a007_31.mode ↔
      e.scope check_21ef2179a007_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_21ef2179a007_31 e = .yes ∧ e.actionRecord check_21ef2179a007_31.action = .yes) ∧
    (review check_21ef2179a007_31 e = .unused ↔
      e.scope check_21ef2179a007_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_21ef2179a007_31 e, unused_iff check_21ef2179a007_31 e⟩
example : tests check_21ef2179a007_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第六条（节选）　用人单位按不超过本单位从业人员月缴费工资总额百分之零点六的费率缴纳生育保险费，省人民政府可以在国家规定的范围内适时调整，具体费率由省人民政府根据生育保险基金收支情况确定。
可选行为记录
-/
def check_fb8c9920aa3f_6 : Rule :=
  ⟨"用人单位按不超过本单位从业人员月缴费工资总额百分之零点六的费率缴纳生育保险费，省人民政府", "在国家规定的范围内适时调整，具体费率由省人民政府根据生育保险基金收支情况确定", .ordinary⟩
theorem rule_fb8c9920aa3f_6 (e : Evidence) :
    (review check_fb8c9920aa3f_6 e = success check_fb8c9920aa3f_6.mode ↔
      e.scope check_fb8c9920aa3f_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fb8c9920aa3f_6 e = .yes ∧ e.actionRecord check_fb8c9920aa3f_6.action = .yes) ∧
    (review check_fb8c9920aa3f_6 e = .unused ↔
      e.scope check_fb8c9920aa3f_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fb8c9920aa3f_6 e, unused_iff check_fb8c9920aa3f_6 e⟩
example : tests check_fb8c9920aa3f_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十八条（节选）　行政机关或者法律法规授权的具有行政管理职能的组织对与行政管理活动有关的民事纠纷，可以根据当事人的申请，依照法律法规授权进行裁决。
可选行为记录
-/
def check_efdd6ec6e3bf_28 : Rule :=
  ⟨"行政机关或者法律法规授权的具有行政管理职能的组织对与行政管理活动有关的民事纠纷，", "根据当事人的申请，依照法律法规授权进行裁决", .ordinary⟩
theorem rule_efdd6ec6e3bf_28 (e : Evidence) :
    (review check_efdd6ec6e3bf_28 e = success check_efdd6ec6e3bf_28.mode ↔
      e.scope check_efdd6ec6e3bf_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_efdd6ec6e3bf_28 e = .yes ∧ e.actionRecord check_efdd6ec6e3bf_28.action = .yes) ∧
    (review check_efdd6ec6e3bf_28 e = .unused ↔
      e.scope check_efdd6ec6e3bf_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_efdd6ec6e3bf_28 e, unused_iff check_efdd6ec6e3bf_28 e⟩
example : tests check_efdd6ec6e3bf_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第十九条（节选）　人民调解委员会调解纠纷，一般在专门设置的调解场所进行，也可以根据需要在便利当事人或者有利于调解的其他场所进行。
可选行为记录
-/
def check_78e0ec4873ab_19 : Rule :=
  ⟨"人民调解委员会调解纠纷，一般在专门设置的调解场所进行，也", "根据需要在便利当事人或者有利于调解的其他场所进行", .ordinary⟩
theorem rule_78e0ec4873ab_19 (e : Evidence) :
    (review check_78e0ec4873ab_19 e = success check_78e0ec4873ab_19.mode ↔
      e.scope check_78e0ec4873ab_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_78e0ec4873ab_19 e = .yes ∧ e.actionRecord check_78e0ec4873ab_19.action = .yes) ∧
    (review check_78e0ec4873ab_19 e = .unused ↔
      e.scope check_78e0ec4873ab_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_78e0ec4873ab_19 e, unused_iff check_78e0ec4873ab_19 e⟩
example : tests check_78e0ec4873ab_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第七条（节选）　广播电台、电视台的播音用语经省广播电视行政管理部门批准，可以使用方言。
可选行为记录
-/
def check_93a2bf78f879_7 : Rule :=
  ⟨"广播电台、电视台的播音用语经省广播电视行政管理部门批准，", "使用方言", .ordinary⟩
theorem rule_93a2bf78f879_7 (e : Evidence) :
    (review check_93a2bf78f879_7 e = success check_93a2bf78f879_7.mode ↔
      e.scope check_93a2bf78f879_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_93a2bf78f879_7 e = .yes ∧ e.actionRecord check_93a2bf78f879_7.action = .yes) ∧
    (review check_93a2bf78f879_7 e = .unused ↔
      e.scope check_93a2bf78f879_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_93a2bf78f879_7 e, unused_iff check_93a2bf78f879_7 e⟩
example : tests check_93a2bf78f879_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第十二条（节选）　供应商认为采购人员及相关人员与其他供应商有利害关系的，可以向采购人或者其委托的采购代理机构提出回避申请，并说明理由。
可选行为记录
-/
def check_fcd4a79e07d1_12 : Rule :=
  ⟨"供应商认为采购人员及相关人员与其他供应商有利害关系的，", "向采购人或者其委托的采购代理机构提出回避申请，并说明理由", .ordinary⟩
theorem rule_fcd4a79e07d1_12 (e : Evidence) :
    (review check_fcd4a79e07d1_12 e = success check_fcd4a79e07d1_12.mode ↔
      e.scope check_fcd4a79e07d1_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fcd4a79e07d1_12 e = .yes ∧ e.actionRecord check_fcd4a79e07d1_12.action = .yes) ∧
    (review check_fcd4a79e07d1_12 e = .unused ↔
      e.scope check_fcd4a79e07d1_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fcd4a79e07d1_12 e, unused_iff check_fcd4a79e07d1_12 e⟩
example : tests check_fcd4a79e07d1_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第二十五条（节选）　对规格标准相对统一且现货货源充足或者涉及面广、采购频繁的政府集中采购项目，可以协议供货。
可选行为记录
-/
def check_fcd4a79e07d1_25 : Rule :=
  ⟨"对规格标准相对统一且现货货源充足或者涉及面广、采购频繁的政府集中采购项目，", "协议供货", .ordinary⟩
theorem rule_fcd4a79e07d1_25 (e : Evidence) :
    (review check_fcd4a79e07d1_25 e = success check_fcd4a79e07d1_25.mode ↔
      e.scope check_fcd4a79e07d1_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fcd4a79e07d1_25 e = .yes ∧ e.actionRecord check_fcd4a79e07d1_25.action = .yes) ∧
    (review check_fcd4a79e07d1_25 e = .unused ↔
      e.scope check_fcd4a79e07d1_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fcd4a79e07d1_25 e, unused_iff check_fcd4a79e07d1_25 e⟩
example : tests check_fcd4a79e07d1_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第八条（节选）　使用海域水面、水体、海床或者底土等特定立体空间的用海活动，在不影响同一海域其他立体空间排他性使用的情况下，可以仅对其使用的相应海域立体空间设置海域使用权。
可选行为记录
-/
def check_8cd26a304bbc_8 : Rule :=
  ⟨"使用海域水面、水体、海床或者底土等特定立体空间的用海活动，在不影响同一海域其他立体空间排他性使用的情况下，", "仅对其使用的相应海域立体空间设置海域使用权", .ordinary⟩
theorem rule_8cd26a304bbc_8 (e : Evidence) :
    (review check_8cd26a304bbc_8 e = success check_8cd26a304bbc_8.mode ↔
      e.scope check_8cd26a304bbc_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8cd26a304bbc_8 e = .yes ∧ e.actionRecord check_8cd26a304bbc_8.action = .yes) ∧
    (review check_8cd26a304bbc_8 e = .unused ↔
      e.scope check_8cd26a304bbc_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8cd26a304bbc_8 e, unused_iff check_8cd26a304bbc_8 e⟩
example : tests check_8cd26a304bbc_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第十二条（节选）　负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓的具体事项作出规定。
可选行为记录
-/
def check_facf029d0343_12 : Rule :=
  ⟨"负责组织宣誓仪式的机关，", "根据本办法并结合实际情况，对宣誓的具体事项作出规定", .ordinary⟩
theorem rule_facf029d0343_12 (e : Evidence) :
    (review check_facf029d0343_12 e = success check_facf029d0343_12.mode ↔
      e.scope check_facf029d0343_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_facf029d0343_12 e = .yes ∧ e.actionRecord check_facf029d0343_12.action = .yes) ∧
    (review check_facf029d0343_12 e = .unused ↔
      e.scope check_facf029d0343_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_facf029d0343_12 e, unused_iff check_facf029d0343_12 e⟩
example : tests check_facf029d0343_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第十一条（节选）　具备地方国库集中收付代理银行资格的商业银行均可以代收政府非税收入。
可选行为记录
-/
def check_0c926f0b3f59_11 : Rule :=
  ⟨"具备地方国库集中收付代理银行资格的商业银行均", "代收政府非税收入", .ordinary⟩
theorem rule_0c926f0b3f59_11 (e : Evidence) :
    (review check_0c926f0b3f59_11 e = success check_0c926f0b3f59_11.mode ↔
      e.scope check_0c926f0b3f59_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c926f0b3f59_11 e = .yes ∧ e.actionRecord check_0c926f0b3f59_11.action = .yes) ∧
    (review check_0c926f0b3f59_11 e = .unused ↔
      e.scope check_0c926f0b3f59_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c926f0b3f59_11 e, unused_iff check_0c926f0b3f59_11 e⟩
example : tests check_0c926f0b3f59_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第三十二条（节选）　申请办理出海边防证件、船舶进出港边防签证、出航前备案等事项，可以通过信函、电报、电传、传真、电子数据交换和电子邮件等方式提出。
可选行为记录
-/
def check_6ac0902661c9_32 : Rule :=
  ⟨"申请办理出海边防证件、船舶进出港边防签证、出航前备案等事项，", "通过信函、电报、电传、传真、电子数据交换和电子邮件等方式提出", .ordinary⟩
theorem rule_6ac0902661c9_32 (e : Evidence) :
    (review check_6ac0902661c9_32 e = success check_6ac0902661c9_32.mode ↔
      e.scope check_6ac0902661c9_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6ac0902661c9_32 e = .yes ∧ e.actionRecord check_6ac0902661c9_32.action = .yes) ∧
    (review check_6ac0902661c9_32 e = .unused ↔
      e.scope check_6ac0902661c9_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6ac0902661c9_32 e, unused_iff check_6ac0902661c9_32 e⟩
example : tests check_6ac0902661c9_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十一条（节选）　县级以上红十字会可以在计区、农村建立红十字服务站，开展服务群众、宣传培训、募捐救助等活动，重点为社区、农村中的老幼病残者提供服务。
可选行为记录
-/
def check_71b23470f524_11 : Rule :=
  ⟨"县级以上红十字会", "在计区、农村建立红十字服务站，开展服务群众、宣传培训、募捐救助等活动，重点为社区、农村中的老幼病残者提供服务", .ordinary⟩
theorem rule_71b23470f524_11 (e : Evidence) :
    (review check_71b23470f524_11 e = success check_71b23470f524_11.mode ↔
      e.scope check_71b23470f524_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_71b23470f524_11 e = .yes ∧ e.actionRecord check_71b23470f524_11.action = .yes) ∧
    (review check_71b23470f524_11 e = .unused ↔
      e.scope check_71b23470f524_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_71b23470f524_11 e, unused_iff check_71b23470f524_11 e⟩
example : tests check_71b23470f524_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第十九条（节选）　用人单位的分支机构经单位法定代表人书面授权，可以与本分支机构的职工就劳动关系有关事项进行平等协商，签订和履行集体合同。
可选行为记录
-/
def check_c4ae13643224_19 : Rule :=
  ⟨"用人单位的分支机构经单位法定代表人书面授权，", "与本分支机构的职工就劳动关系有关事项进行平等协商，签订和履行集体合同", .ordinary⟩
theorem rule_c4ae13643224_19 (e : Evidence) :
    (review check_c4ae13643224_19 e = success check_c4ae13643224_19.mode ↔
      e.scope check_c4ae13643224_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c4ae13643224_19 e = .yes ∧ e.actionRecord check_c4ae13643224_19.action = .yes) ∧
    (review check_c4ae13643224_19 e = .unused ↔
      e.scope check_c4ae13643224_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c4ae13643224_19 e, unused_iff check_c4ae13643224_19 e⟩
example : tests check_c4ae13643224_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
