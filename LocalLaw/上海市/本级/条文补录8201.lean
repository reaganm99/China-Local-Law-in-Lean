import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十一条（节选）　个别部门一时难以确定人选的，可以适当推迟提请任命，
条件与行为同案核对
-/
def check_01c31fa0278a_21 : Rule :=
  ⟨"个别部门一时难以确定人选", .condition, .option, "适当推迟提请任命"⟩
theorem rule_01c31fa0278a_21 (e : Evidence) :
    review check_01c31fa0278a_21 e = present check_01c31fa0278a_21.mode ↔ matched check_01c31fa0278a_21 e :=
  present_iff check_01c31fa0278a_21 e
example : tests check_01c31fa0278a_21 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三十二条（节选）　有关委员会、法工委在审查研究中发现规范性文件可能存在本条例第三章第三节规定情形的，可以与制定机关沟通，
条件与行为同案核对
-/
def check_5b5b877011dc_32 : Rule :=
  ⟨"有关委员会、法工委在审查研究中发现规范性文件可能存在本条例第三章第三节规定情形", .condition, .option, "与制定机关沟通"⟩
theorem rule_5b5b877011dc_32 (e : Evidence) :
    review check_5b5b877011dc_32 e = present check_5b5b877011dc_32.mode ↔ matched check_5b5b877011dc_32 e :=
  present_iff check_5b5b877011dc_32 e
example : tests check_5b5b877011dc_32 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第四十一条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_38835c5162f5_41 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_38835c5162f5_41 (e : Evidence) :
    review check_38835c5162f5_41 e = present check_38835c5162f5_41.mode ↔ matched check_38835c5162f5_41 e :=
  present_iff check_38835c5162f5_41 e
example : tests check_38835c5162f5_41 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第二十条（节选）　相关部门在组织编制下一层次规划时，不得违背和变更上一层次规划确定的强制性内容，
参照事件与行动次序核对
-/
def check_f9563f9fdfd6_20 : Rule :=
  ⟨"相关部门在组织编制下一层次规划", .during, .ban, "违背和变更上一层次规划确定的强制性内容"⟩
theorem rule_f9563f9fdfd6_20 (e : Evidence) :
    review check_f9563f9fdfd6_20 e = present check_f9563f9fdfd6_20.mode ↔ matched check_f9563f9fdfd6_20 e :=
  present_iff check_f9563f9fdfd6_20 e
example : tests check_f9563f9fdfd6_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .pending, .pending,
     .wrongOccasion, .prohibited, .wrongOccasion] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十一条（节选）　具有民事行为能力的公民，以及从事与农民专业合作社业务直接相关的生产经营活动的企业、事业单位或者社会组织，能够利用农民专业合作社提供的服务，承认并遵守农民专业合作社章程，履行章程规定的入社手续的，可以成为农民专业合作社的成员。
条件与行为同案核对
-/
def check_e04cbaf9dbe2_11 : Rule :=
  ⟨"具有民事行为能力的公民，以及从事与农民专业合作社业务直接相关的生产经营活动的企业、事业单位或者社会组织，能够利用农民专业合作社提供的服务，承认并遵守农民专业合作社章程，履行章程规定的入社手续", .condition, .option, "成为农民专业合作社的成员"⟩
theorem rule_e04cbaf9dbe2_11 (e : Evidence) :
    review check_e04cbaf9dbe2_11 e = present check_e04cbaf9dbe2_11.mode ↔ matched check_e04cbaf9dbe2_11 e :=
  present_iff check_e04cbaf9dbe2_11 e
example : tests check_e04cbaf9dbe2_11 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十六条（节选）　各级人民政府利用文物保护单位、文物保护点进行旅游开发的，应当延续原有人文生态及历史环境风貌，
条件与行为同案核对
-/
def check_016c7267f7f9_36 : Rule :=
  ⟨"各级人民政府利用文物保护单位、文物保护点进行旅游开发", .condition, .duty, "延续原有人文生态及历史环境风貌"⟩
theorem rule_016c7267f7f9_36 (e : Evidence) :
    review check_016c7267f7f9_36 e = present check_016c7267f7f9_36.mode ↔ matched check_016c7267f7f9_36 e :=
  present_iff check_016c7267f7f9_36 e
example : tests check_016c7267f7f9_36 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第三十一条（节选）　村民对选举程序或者选举结果有异议的，可以向区或者乡、镇人民政府提出申诉，
条件与行为同案核对
-/
def check_c9dfe2428413_31 : Rule :=
  ⟨"村民对选举程序或者选举结果有异议", .condition, .option, "向区或者乡、镇人民政府提出申诉"⟩
theorem rule_c9dfe2428413_31 (e : Evidence) :
    review check_c9dfe2428413_31 e = present check_c9dfe2428413_31.mode ↔ matched check_c9dfe2428413_31 e :=
  present_iff check_c9dfe2428413_31 e
example : tests check_c9dfe2428413_31 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十二条（节选）　殡仪馆、公墓、骨灰堂、殡仪服务站变更名称、法定代表人、经营地址或者经营服务范围以及终止经营服务的，应当向主管的民政部门提出申请，
条件与行为同案核对
-/
def check_39929d89fc2b_12 : Rule :=
  ⟨"殡仪馆、公墓、骨灰堂、殡仪服务站变更名称、法定代表人、经营地址或者经营服务范围以及终止经营服务", .condition, .duty, "向主管的民政部门提出申请"⟩
theorem rule_39929d89fc2b_12 (e : Evidence) :
    review check_39929d89fc2b_12 e = present check_39929d89fc2b_12.mode ↔ matched check_39929d89fc2b_12 e :=
  present_iff check_39929d89fc2b_12 e
example : tests check_39929d89fc2b_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十二条（节选）　以签订集体合同为目的的集体协商，协商一致的，应当形成集体合同草案，
条件与行为同案核对
-/
def check_1a6e6038a7bd_22 : Rule :=
  ⟨"以签订集体合同为目的的集体协商，协商一致", .condition, .duty, "形成集体合同草案"⟩
theorem rule_1a6e6038a7bd_22 (e : Evidence) :
    review check_1a6e6038a7bd_22 e = present check_1a6e6038a7bd_22.mode ↔ matched check_1a6e6038a7bd_22 e :=
  present_iff check_1a6e6038a7bd_22 e
example : tests check_1a6e6038a7bd_22 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
