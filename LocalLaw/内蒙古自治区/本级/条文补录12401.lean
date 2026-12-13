import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十二条（节选）　立法规划和立法计划，按照立法项目的内容，分别由常务委员会主任会议、自治区人民政府组织实施。
明列经办方与办理记录
-/
def check_da16ed88b4cb_12 : Rule :=
  ⟨"立法规划和立法计划，按照立法项目的内容，分别", "常务委员会主任会议、自治区人民政府", .listed, "组织实施"⟩
theorem rule_da16ed88b4cb_12 (e : Evidence) :
    recorded check_da16ed88b4cb_12 e = true ↔ e.inScope check_da16ed88b4cb_12.context = true ∧
      e.sameMatter = true ∧ required check_da16ed88b4cb_12 e :=
  recorded_iff check_da16ed88b4cb_12 e
example : tests check_da16ed88b4cb_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十五条（节选）　办公厅厅务会议由办公厅主任主持，研究处理办公厅的日常工作。
明列经办方与办理记录
-/
def check_3f6593e7d9cb_45 : Rule :=
  ⟨"办公厅厅务会议", "办公厅主任", .listed, "主持，研究处理办公厅的日常工作"⟩
theorem rule_3f6593e7d9cb_45 (e : Evidence) :
    recorded check_3f6593e7d9cb_45 e = true ↔ e.inScope check_3f6593e7d9cb_45.context = true ∧
      e.sameMatter = true ∧ required check_3f6593e7d9cb_45 e :=
  recorded_iff check_3f6593e7d9cb_45 e
example : tests check_3f6593e7d9cb_45 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十八条（节选）　工作委员会会议由委员会主任主持，研究处理委员会的重要工作。
明列经办方与办理记录
-/
def check_3f6593e7d9cb_48 : Rule :=
  ⟨"工作委员会会议", "委员会主任", .listed, "主持，研究处理委员会的重要工作"⟩
theorem rule_3f6593e7d9cb_48 (e : Evidence) :
    recorded check_3f6593e7d9cb_48 e = true ↔ e.inScope check_3f6593e7d9cb_48.context = true ∧
      e.sameMatter = true ∧ required check_3f6593e7d9cb_48 e :=
  recorded_iff check_3f6593e7d9cb_48 e
example : tests check_3f6593e7d9cb_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第十七条（节选）　主席团第一次会议由自治区人民代表大会常务委员会主任或者副主任召集，推选主席团常务主席若干人召集并主持主席团会议，推选主席团成员若干人分别担任每次大会全体会议的执行主席。
备选经办方的同案记录
-/
def check_f3c0ede61e6b_17 : Rule :=
  ⟨"主席团第一次会议", "自治区人民代表大会常务委员会主任", .either "副主任", "召集，推选主席团常务主席若干人召集并主持主席团会议，推选主席团成员若干人分别担任每次大会全体会议的执行主席"⟩
theorem rule_f3c0ede61e6b_17 (e : Evidence) :
    recorded check_f3c0ede61e6b_17 e = true ↔ e.inScope check_f3c0ede61e6b_17.context = true ∧
      e.sameMatter = true ∧ required check_f3c0ede61e6b_17 e :=
  recorded_iff check_f3c0ede61e6b_17 e
example : tests check_f3c0ede61e6b_17 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三十八条（节选）　各代表团应当将代表在审议各项报告中提出的意见，整理送交大会秘书处，由大会秘书处汇总向主席团报告。
明列经办方与办理记录
-/
def check_f3c0ede61e6b_38 : Rule :=
  ⟨"各代表团应当将代表在审议各项报告中提出的意见，整理送交大会秘书处，", "大会秘书处", .listed, "汇总向主席团报告"⟩
theorem rule_f3c0ede61e6b_38 (e : Evidence) :
    recorded check_f3c0ede61e6b_38 e = true ↔ e.inScope check_f3c0ede61e6b_38.context = true ∧
      e.sameMatter = true ∧ required check_f3c0ede61e6b_38 e :=
  recorded_iff check_f3c0ede61e6b_38 e
example : tests check_f3c0ede61e6b_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第三十四条（节选）　企业违反集体合同规定，延长劳动时间、克扣或者无故拖欠职工工资、违反劳动安全卫生条件及女职工和未成年工特殊保护规定的，由旗县级以上人民政府人力资源社会保障行政部门依法处理。
明列经办方与办理记录
-/
def check_71cb23cbecdd_34 : Rule :=
  ⟨"企业违反集体合同规定，延长劳动时间、克扣或者无故拖欠职工工资、违反劳动安全卫生条件及女职工和未成年工特殊保护规定的，", "旗县级以上人民政府人力资源社会保障行政部门", .listed, "依法处理"⟩
theorem rule_71cb23cbecdd_34 (e : Evidence) :
    recorded check_71cb23cbecdd_34 e = true ↔ e.inScope check_71cb23cbecdd_34.context = true ∧
      e.sameMatter = true ∧ required check_71cb23cbecdd_34 e :=
  recorded_iff check_71cb23cbecdd_34 e
example : tests check_71cb23cbecdd_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第二十一条（节选）　公司的工会组织在职工董事、职工监事制度的建立和工作中，未按照本条例规定履行职责的，由上级工会责令改正。
明列经办方与办理记录
-/
def check_71d722be9832_21 : Rule :=
  ⟨"公司的工会组织在职工董事、职工监事制度的建立和工作中，未按照本条例规定履行职责的，", "上级工会", .listed, "责令改正"⟩
theorem rule_71d722be9832_21 (e : Evidence) :
    recorded check_71d722be9832_21 e = true ↔ e.inScope check_71d722be9832_21.context = true ∧
      e.sameMatter = true ∧ required check_71d722be9832_21 e :=
  recorded_iff check_71d722be9832_21 e
example : tests check_71d722be9832_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十六条（节选）　具体修建比例由自治区人民政府依照法律、行政法规作出规定。
明列经办方与办理记录
-/
def check_1ea174deb3c7_16 : Rule :=
  ⟨"具体修建比例", "自治区人民政府", .listed, "依照法律、行政法规作出规定"⟩
theorem rule_1ea174deb3c7_16 (e : Evidence) :
    recorded check_1ea174deb3c7_16 e = true ↔ e.inScope check_1ea174deb3c7_16.context = true ∧
      e.sameMatter = true ∧ required check_1ea174deb3c7_16 e :=
  recorded_iff check_1ea174deb3c7_16 e
example : tests check_1ea174deb3c7_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第七十二条（节选）　未经批准或者采取欺骗手段骗取批准，或者超过批准的数量非法占用土地的，由旗县级以上人民政府自然资源主管部门责令退还非法占用的土地。
明列经办方与办理记录
-/
def check_6e04ed47fe64_72 : Rule :=
  ⟨"未经批准或者采取欺骗手段骗取批准，或者超过批准的数量非法占用土地的，", "旗县级以上人民政府自然资源主管部门", .listed, "责令退还非法占用的土地"⟩
theorem rule_6e04ed47fe64_72 (e : Evidence) :
    recorded check_6e04ed47fe64_72 e = true ↔ e.inScope check_6e04ed47fe64_72.context = true ∧
      e.sameMatter = true ∧ required check_6e04ed47fe64_72 e :=
  recorded_iff check_6e04ed47fe64_72 e
example : tests check_6e04ed47fe64_72 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十八条（节选）　违反本办法规定，未依照《中华人民共和国工会法》组建的组织或者未取得工会授权的个人，以工会名义开展活动或者代替工会行使职权的，由政府相关部门依法取缔或者处置。
明列经办方与办理记录
-/
def check_f543a1a9dfc6_48 : Rule :=
  ⟨"违反本办法规定，未依照《中华人民共和国工会法》组建的组织或者未取得工会授权的个人，以工会名义开展活动或者代替工会行使职权的，", "政府相关部门", .listed, "依法取缔或者处置"⟩
theorem rule_f543a1a9dfc6_48 (e : Evidence) :
    recorded check_f543a1a9dfc6_48 e = true ↔ e.inScope check_f543a1a9dfc6_48.context = true ∧
      e.sameMatter = true ∧ required check_f543a1a9dfc6_48 e :=
  recorded_iff check_f543a1a9dfc6_48 e
example : tests check_f543a1a9dfc6_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第三十九条（节选）　宣誓仪式由主席团组织。
明列经办方与办理记录
-/
def check_b0bcb7d13d80_39 : Rule :=
  ⟨"宣誓仪式", "主席团", .listed, "组织"⟩
theorem rule_b0bcb7d13d80_39 (e : Evidence) :
    recorded check_b0bcb7d13d80_39 e = true ↔ e.inScope check_b0bcb7d13d80_39.context = true ∧
      e.sameMatter = true ∧ required check_b0bcb7d13d80_39 e :=
  recorded_iff check_b0bcb7d13d80_39 e
example : tests check_b0bcb7d13d80_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第七十六条（节选）　骗取自治区科学技术奖励的，由自治区有关主管部门按照规定撤销奖励，追回奖章、证书和奖金等，并依法给予处分。
明列经办方与办理记录
-/
def check_455e1f8db19a_76 : Rule :=
  ⟨"骗取自治区科学技术奖励的，", "自治区有关主管部门", .listed, "按照规定撤销奖励，追回奖章、证书和奖金等，并依法给予处分"⟩
theorem rule_455e1f8db19a_76 (e : Evidence) :
    recorded check_455e1f8db19a_76 e = true ↔ e.inScope check_455e1f8db19a_76.context = true ∧
      e.sameMatter = true ∧ required check_455e1f8db19a_76 e :=
  recorded_iff check_455e1f8db19a_76 e
example : tests check_455e1f8db19a_76 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第二十二条（节选）　苏木、乡、民族乡、镇人民代表大会补选本级人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长时，候选人数可以多于应选人数，也可以同应选人数相等，选举办法由本级人民代表大会决定。
明列经办方与办理记录
-/
def check_5f6b287f57d4_22 : Rule :=
  ⟨"苏木、乡、民族乡、镇人民代表大会补选本级人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长时，候选人数可以多于应选人数，也可以同应选人数相等，选举办法", "本级人民代表大会", .listed, "决定"⟩
theorem rule_5f6b287f57d4_22 (e : Evidence) :
    recorded check_5f6b287f57d4_22 e = true ↔ e.inScope check_5f6b287f57d4_22.context = true ∧
      e.sameMatter = true ∧ required check_5f6b287f57d4_22 e :=
  recorded_iff check_5f6b287f57d4_22 e
example : tests check_5f6b287f57d4_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
