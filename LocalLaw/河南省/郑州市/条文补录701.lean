import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当为辖区内中医药的推广、应用提供支持，发挥中医药在基层卫生健康服务中的作用。
乡镇和街道职责
-/
def check_43a6e3d02a74_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为辖区内中医药的推广、应用提供支持，发挥中医药在基层卫生健康服务中的作用", false⟩
theorem rule_43a6e3d02a74_4 (xs : List Entry) :
    review check_43a6e3d02a74_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43a6e3d02a74_4 x :=
  witness _ _
example : tests check_43a6e3d02a74_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第十八条（节选）　任何单位和个人不得侵占、截留和挪用，或用于平衡财政预算。
普遍禁止
-/
def check_4f0a86bc985c_18 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、截留和挪用，或用于平衡财政预算", true⟩
theorem rule_4f0a86bc985c_18 (xs : List Entry) :
    review check_4f0a86bc985c_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f0a86bc985c_18 x :=
  witness _ _
example : tests check_4f0a86bc985c_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第三十五条（节选）　任何单位和个人不得擅自制定或者变更水价标准。
普遍禁止
-/
def check_9ce0e58db64b_35 : Rule := ⟨.publicActors, "任何单位和个人", "擅自制定或者变更水价标准", true⟩
theorem rule_9ce0e58db64b_35 (xs : List Entry) :
    review check_9ce0e58db64b_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ce0e58db64b_35 x :=
  witness _ _
example : tests check_9ce0e58db64b_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第十三条（节选）　任何单位和个人不得擅自设置、移动、占用、损毁、涂改交通标志、交通标线、交通信号灯。
普遍禁止
-/
def check_aa2dbb1b1725_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、占用、损毁、涂改交通标志、交通标线、交通信号灯", true⟩
theorem rule_aa2dbb1b1725_13 (xs : List Entry) :
    review check_aa2dbb1b1725_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa2dbb1b1725_13 x :=
  witness _ _
example : tests check_aa2dbb1b1725_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第六条（节选）　任何单位和个人不得擅自占用嵩山历史建筑。
普遍禁止
-/
def check_77057484193a_6 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用嵩山历史建筑", true⟩
theorem rule_77057484193a_6 (xs : List Entry) :
    review check_77057484193a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77057484193a_6 x :=
  witness _ _
example : tests check_77057484193a_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第八条（节选）　任何单位、个人不得擅自移动、破坏界限标志和界桩。
普遍禁止
-/
def check_77057484193a_8 : Rule := ⟨.publicActors, "任何单位、个人", "擅自移动、破坏界限标志和界桩", true⟩
theorem rule_77057484193a_8 (xs : List Entry) :
    review check_77057484193a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77057484193a_8 x :=
  witness _ _
example : tests check_77057484193a_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第五条（节选）　乡、镇人民政府以及街道办事处应当加强本行政区域内建设工程施工安全监督检查，依法协助履行安全生产监督管理职责。
乡镇和街道职责
-/
def check_679eae8673c3_5 : Rule := ⟨.townAndStreet, "乡、镇人民政府以及街道办事处", "加强本行政区域内建设工程施工安全监督检查，依法协助履行安全生产监督管理职责", false⟩
theorem rule_679eae8673c3_5 (xs : List Entry) :
    review check_679eae8673c3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_679eae8673c3_5 x :=
  witness _ _
example : tests check_679eae8673c3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十五条（节选）　乡（镇）人民政府、街道办事处应当加强农村房屋使用安全的日常管理，确定安全管理组织及人员，建立安全巡查制度，明确巡查范围、责任区域和巡查要求等内容。
乡镇和街道职责
-/
def check_46296775661d_35 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强农村房屋使用安全的日常管理，确定安全管理组织及人员，建立安全巡查制度，明确巡查范围、责任区域和巡查要求等内容", false⟩
theorem rule_46296775661d_35 (xs : List Entry) :
    review check_46296775661d_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46296775661d_35 x :=
  witness _ _
example : tests check_46296775661d_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当明确专门工作力量，负责极端天气应对有关工作。
乡镇和街道职责
-/
def check_9eb365395497_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确专门工作力量，负责极端天气应对有关工作", false⟩
theorem rule_9eb365395497_4 (xs : List Entry) :
    review check_9eb365395497_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9eb365395497_4 x :=
  witness _ _
example : tests check_9eb365395497_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第十三条（节选）　任何单位和个人不得采取任何形式干涉涉案物品价格鉴证人员的公正鉴证活动。
普遍禁止
-/
def check_0db41c3d6b38_13 : Rule := ⟨.publicActors, "任何单位和个人", "采取任何形式干涉涉案物品价格鉴证人员的公正鉴证活动", true⟩
theorem rule_0db41c3d6b38_13 (xs : List Entry) :
    review check_0db41c3d6b38_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0db41c3d6b38_13 x :=
  witness _ _
example : tests check_0db41c3d6b38_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第十六条（节选）　任何单位和个人不得擅自命名、挂牌湿地公园。
普遍禁止
-/
def check_2f7b9219ebfa_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自命名、挂牌湿地公园", true⟩
theorem rule_2f7b9219ebfa_16 (xs : List Entry) :
    review check_2f7b9219ebfa_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f7b9219ebfa_16 x :=
  witness _ _
example : tests check_2f7b9219ebfa_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十八条（节选）　任何组织和个人不得擅自挪用、侵占公共收益。
普遍禁止
-/
def check_b41c2e8766ba_48 : Rule := ⟨.publicActors, "任何组织和个人", "擅自挪用、侵占公共收益", true⟩
theorem rule_b41c2e8766ba_48 (xs : List Entry) :
    review check_b41c2e8766ba_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b41c2e8766ba_48 x :=
  witness _ _
example : tests check_b41c2e8766ba_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第三十四条（节选）　任何单位和个人不得挤占、截留、挪用。
普遍禁止
-/
def check_ffd240a1b87f_34 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、截留、挪用", true⟩
theorem rule_ffd240a1b87f_34 (xs : List Entry) :
    review check_ffd240a1b87f_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffd240a1b87f_34 x :=
  witness _ _
example : tests check_ffd240a1b87f_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第十六条（节选）　任何单位和个人不得将其他号码设置为社会急救医疗应急呼救电话。
普遍禁止
-/
def check_1fed1a9eb02e_16 : Rule := ⟨.publicActors, "任何单位和个人", "将其他号码设置为社会急救医疗应急呼救电话", true⟩
theorem rule_1fed1a9eb02e_16 (xs : List Entry) :
    review check_1fed1a9eb02e_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fed1a9eb02e_16 x :=
  witness _ _
example : tests check_1fed1a9eb02e_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当组织开展本辖区的科普活动。
乡镇和街道职责
-/
def check_0ed205d25778_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织开展本辖区的科普活动", false⟩
theorem rule_0ed205d25778_5 (xs : List Entry) :
    review check_0ed205d25778_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ed205d25778_5 x :=
  witness _ _
example : tests check_0ed205d25778_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第二十三条（节选）　任何单位和个人不得指定用水单位购买、使用特定的节水设备、器具。
普遍禁止
-/
def check_93431f97273a_23 : Rule := ⟨.publicActors, "任何单位和个人", "指定用水单位购买、使用特定的节水设备、器具", true⟩
theorem rule_93431f97273a_23 (xs : List Entry) :
    review check_93431f97273a_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93431f97273a_23 x :=
  witness _ _
example : tests check_93431f97273a_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第十一条（节选）　任何单位和个人不得擅自移动、拆除、损毁郑韩故城遗址保护设施。
普遍禁止
-/
def check_bfe2488d6c84_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除、损毁郑韩故城遗址保护设施", true⟩
theorem rule_bfe2488d6c84_11 (xs : List Entry) :
    review check_bfe2488d6c84_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfe2488d6c84_11 x :=
  witness _ _
example : tests check_bfe2488d6c84_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
