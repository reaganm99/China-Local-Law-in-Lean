import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第六十五条（节选）　违反本条例第十六条的规定，未按规定规划、建设和移交配套公共文化设施的，按照《北京市城乡规划条例》的相关规定处理。
同版引条前件
-/
def check_70b7445c1a91_65 : Rule :=
  ⟨⟨"70b7445c1a91", 16, 0, 0⟩, "未按规定规划、建设和移交配套公共文化设施的，按照《北京市城乡规划条例》的相关规定处理"⟩
theorem rule_70b7445c1a91_65 (e : Evidence) :
    review check_70b7445c1a91_65 e = .triggerMatched ↔
      e.basis = check_70b7445c1a91_65.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_70b7445c1a91_65.remainder = .yes :=
  trigger_iff check_70b7445c1a91_65 e
example : tests check_70b7445c1a91_65 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第四十一条（节选）　违反本条例第二十四条规定，未开展建设项目环境影响评价，擅自开工建设，或者自行利用、处置设施未建成、未经验收或者验收不合格，建设项目即投入生产或者使用的，依照《中华人民共和国环境影响评价法》《建设项目环境保护管理条例》的规定处理。
同版引条前件
-/
def check_e7a45bffd17e_41 : Rule :=
  ⟨⟨"e7a45bffd17e", 24, 0, 0⟩, "未开展建设项目环境影响评价，擅自开工建设，或者自行利用、处置设施未建成、未经验收或者验收不合格，建设项目即投入生产或者使用的，依照《中华人民共和国环境影响评价法》《建设项目环境保护管理条例》的规定处理"⟩
theorem rule_e7a45bffd17e_41 (e : Evidence) :
    review check_e7a45bffd17e_41 e = .triggerMatched ↔
      e.basis = check_e7a45bffd17e_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e7a45bffd17e_41.remainder = .yes :=
  trigger_iff check_e7a45bffd17e_41 e
example : tests check_e7a45bffd17e_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第一百零四条（节选）　违反本条例第五十五条第二款规定，生产、销售含挥发性有机物的原材料和产品不符合本市规定标准的，由质量技术监督部门和工商行政管理部门依照有关法律法规规定予以处罚。
同版引款前件
-/
def check_070b03337fb1_104 : Rule :=
  ⟨⟨"070b03337fb1", 55, 2, 0⟩, "生产、销售含挥发性有机物的原材料和产品不符合本市规定标准的，由质量技术监督部门和工商行政管理部门依照有关法律法规规定予以处罚"⟩
theorem rule_070b03337fb1_104 (e : Evidence) :
    review check_070b03337fb1_104 e = .triggerMatched ↔
      e.basis = check_070b03337fb1_104.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_070b03337fb1_104.remainder = .yes :=
  trigger_iff check_070b03337fb1_104 e
example : tests check_070b03337fb1_104 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十五条（节选）　违反本条例第十九条第一款规定，未按照规划和建设标准配套建设学前教育设施的，由规划国土行政主管部门依照本市有关规定予以处理。
同版引款前件
-/
def check_6d5ae69b36cc_25 : Rule :=
  ⟨⟨"6d5ae69b36cc", 19, 1, 0⟩, "未按照规划和建设标准配套建设学前教育设施的，由规划国土行政主管部门依照本市有关规定予以处理"⟩
theorem rule_6d5ae69b36cc_25 (e : Evidence) :
    review check_6d5ae69b36cc_25 e = .triggerMatched ↔
      e.basis = check_6d5ae69b36cc_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6d5ae69b36cc_25.remainder = .yes :=
  trigger_iff check_6d5ae69b36cc_25 e
example : tests check_6d5ae69b36cc_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第五十八条（节选）　违反本条例第二十六条第三款规定，供电、供气、供热、供水等单位未按照规定报送结算数据的，由城市管理综合行政执法和水务部门依照职责责令限期改正。
同版引款前件
-/
def check_869b4067cc8c_58 : Rule :=
  ⟨⟨"869b4067cc8c", 26, 3, 0⟩, "供电、供气、供热、供水等单位未按照规定报送结算数据的，由城市管理综合行政执法和水务部门依照职责责令限期改正"⟩
theorem rule_869b4067cc8c_58 (e : Evidence) :
    review check_869b4067cc8c_58 e = .triggerMatched ↔
      e.basis = check_869b4067cc8c_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_869b4067cc8c_58.remainder = .yes :=
  trigger_iff check_869b4067cc8c_58 e
example : tests check_869b4067cc8c_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第四十条（节选）　违反本条例第十八条第一款规定的，由交通部门对机动车所有人处每辆车一万元罚款。
同版引款前件
-/
def check_bb673a918136_40 : Rule :=
  ⟨⟨"bb673a918136", 18, 1, 0⟩, "由交通部门对机动车所有人处每辆车一万元罚款"⟩
theorem rule_bb673a918136_40 (e : Evidence) :
    review check_bb673a918136_40 e = .triggerMatched ↔
      e.basis = check_bb673a918136_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bb673a918136_40.remainder = .yes :=
  trigger_iff check_bb673a918136_40 e
example : tests check_bb673a918136_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第六十七条（节选）　违反本条例第四十九条第二款规定的，由文物、城市管理综合行政执法部门根据职责分工，依照有关文物保护、河湖保护管理等法律法规的规定处理。
同版引款前件
-/
def check_a1d28a3cc3d7_67 : Rule :=
  ⟨⟨"a1d28a3cc3d7", 49, 2, 0⟩, "由文物、城市管理综合行政执法部门根据职责分工，依照有关文物保护、河湖保护管理等法律法规的规定处理"⟩
theorem rule_a1d28a3cc3d7_67 (e : Evidence) :
    review check_a1d28a3cc3d7_67 e = .triggerMatched ↔
      e.basis = check_a1d28a3cc3d7_67.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a1d28a3cc3d7_67.remainder = .yes :=
  trigger_iff check_a1d28a3cc3d7_67 e
example : tests check_a1d28a3cc3d7_67 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第六十五条（节选）　违反本条例第二十一条第一款规定，建设单位未按照标准配套建设生活垃圾分类设施的，由规划和自然资源部门按照城乡规划法律、法规中未按照建设工程规划许可证许可内容进行建设的违法行为进行处罚。
同版引款前件
-/
def check_1cbc7a1b3f49_65 : Rule :=
  ⟨⟨"1cbc7a1b3f49", 21, 1, 0⟩, "建设单位未按照标准配套建设生活垃圾分类设施的，由规划和自然资源部门按照城乡规划法律、法规中未按照建设工程规划许可证许可内容进行建设的违法行为进行处罚"⟩
theorem rule_1cbc7a1b3f49_65 (e : Evidence) :
    review check_1cbc7a1b3f49_65 e = .triggerMatched ↔
      e.basis = check_1cbc7a1b3f49_65.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1cbc7a1b3f49_65.remainder = .yes :=
  trigger_iff check_1cbc7a1b3f49_65 e
example : tests check_1cbc7a1b3f49_65 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七十一条（节选）　违反本条例第六十一条规定，建设单位未按照规定将代征绿地交区园林绿化部门组织绿化的，责令限期交回，并处每日每平方米0.5元的罚款。
同版引条前件
-/
def check_0073d439641f_71 : Rule :=
  ⟨⟨"0073d439641f", 61, 0, 0⟩, "建设单位未按照规定将代征绿地交区园林绿化部门组织绿化的，责令限期交回，并处每日每平方米0.5元的罚款"⟩
theorem rule_0073d439641f_71 (e : Evidence) :
    review check_0073d439641f_71 e = .triggerMatched ↔
      e.basis = check_0073d439641f_71.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0073d439641f_71.remainder = .yes :=
  trigger_iff check_0073d439641f_71 e
example : tests check_0073d439641f_71 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五十四条（节选）　违反本条例第三十二条第二款规定，拒绝或者拖延进行集体协商的，按照《中华人民共和国工会法》及有关法律、法规的规定处理。
同版引款前件
-/
def check_6c4a53bd9021_54 : Rule :=
  ⟨⟨"6c4a53bd9021", 32, 2, 0⟩, "拒绝或者拖延进行集体协商的，按照《中华人民共和国工会法》及有关法律、法规的规定处理"⟩
theorem rule_6c4a53bd9021_54 (e : Evidence) :
    review check_6c4a53bd9021_54 e = .triggerMatched ↔
      e.basis = check_6c4a53bd9021_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6c4a53bd9021_54.remainder = .yes :=
  trigger_iff check_6c4a53bd9021_54 e
example : tests check_6c4a53bd9021_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
