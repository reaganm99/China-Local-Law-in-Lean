import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十八条（节选）　省人大常委会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_f96c7ddec92d_78 : Rule :=
  ⟨"省人大常委会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_f96c7ddec92d_78 (e : Evidence) (f : String → Fact) :
    ((review check_f96c7ddec92d_78 e).1 = .recorded ↔
      check_f96c7ddec92d_78.verbs ≠ [] ∧ e.scope check_f96c7ddec92d_78.context = .yes ∧
      e.sameSubject check_f96c7ddec92d_78.subject = .yes ∧
      ∀ v ∈ check_f96c7ddec92d_78.verbs, e.measure v check_f96c7ddec92d_78.subject = .yes) ∧
    review check_f96c7ddec92d_78 {e with outcome := f} = ((review check_f96c7ddec92d_78 e).1, f check_f96c7ddec92d_78.subject) :=
  ⟨recorded_iff check_f96c7ddec92d_78 e, outcome_independent check_f96c7ddec92d_78 e f⟩
example : tests check_f96c7ddec92d_78 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第四十六条（节选）　乡镇人民代表大会、县级人大常委会在街道设立的工作委员会开展备案审查工作，参照适用本条例有关规定。
工作措施与目标分列核对
-/
def check_df5c3177541b_46 : Rule :=
  ⟨"乡镇人民代表大会、县级人大常委会在街道设立的工作委员会", ["开展"], "备案审查工作，参照适用本条例有关规定"⟩
theorem rule_df5c3177541b_46 (e : Evidence) (f : String → Fact) :
    ((review check_df5c3177541b_46 e).1 = .recorded ↔
      check_df5c3177541b_46.verbs ≠ [] ∧ e.scope check_df5c3177541b_46.context = .yes ∧
      e.sameSubject check_df5c3177541b_46.subject = .yes ∧
      ∀ v ∈ check_df5c3177541b_46.verbs, e.measure v check_df5c3177541b_46.subject = .yes) ∧
    review check_df5c3177541b_46 {e with outcome := f} = ((review check_df5c3177541b_46 e).1, f check_df5c3177541b_46.subject) :=
  ⟨recorded_iff check_df5c3177541b_46 e, outcome_independent check_df5c3177541b_46 e f⟩
example : tests check_df5c3177541b_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第十六条（节选）　鼓励用人单位招用就业困难人员就业。
工作措施与目标分列核对
-/
def check_b63f335a2243_16 : Rule :=
  ⟨"", ["鼓励"], "用人单位招用就业困难人员就业"⟩
theorem rule_b63f335a2243_16 (e : Evidence) (f : String → Fact) :
    ((review check_b63f335a2243_16 e).1 = .recorded ↔
      check_b63f335a2243_16.verbs ≠ [] ∧ e.scope check_b63f335a2243_16.context = .yes ∧
      e.sameSubject check_b63f335a2243_16.subject = .yes ∧
      ∀ v ∈ check_b63f335a2243_16.verbs, e.measure v check_b63f335a2243_16.subject = .yes) ∧
    review check_b63f335a2243_16 {e with outcome := f} = ((review check_b63f335a2243_16 e).1, f check_b63f335a2243_16.subject) :=
  ⟨recorded_iff check_b63f335a2243_16 e, outcome_independent check_b63f335a2243_16 e f⟩
example : tests check_b63f335a2243_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第三十一条（节选）　鼓励金融机构对职业学校进行基本建设、购置教学设备和发展校办产业给予信贷支持。
工作措施与目标分列核对
-/
def check_467d15cffff0_31 : Rule :=
  ⟨"", ["鼓励"], "金融机构对职业学校进行基本建设、购置教学设备和发展校办产业给予信贷支持"⟩
theorem rule_467d15cffff0_31 (e : Evidence) (f : String → Fact) :
    ((review check_467d15cffff0_31 e).1 = .recorded ↔
      check_467d15cffff0_31.verbs ≠ [] ∧ e.scope check_467d15cffff0_31.context = .yes ∧
      e.sameSubject check_467d15cffff0_31.subject = .yes ∧
      ∀ v ∈ check_467d15cffff0_31.verbs, e.measure v check_467d15cffff0_31.subject = .yes) ∧
    review check_467d15cffff0_31 {e with outcome := f} = ((review check_467d15cffff0_31 e).1, f check_467d15cffff0_31.subject) :=
  ⟨recorded_iff check_467d15cffff0_31 e, outcome_independent check_467d15cffff0_31 e f⟩
example : tests check_467d15cffff0_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第五条（节选）　本省全面实施林长制，建立省、市、县（区）、乡镇（街道）、村（社区）多级林长制体系。
工作措施与目标分列核对
-/
def check_6da3d22aaf0e_5 : Rule :=
  ⟨"本省全面", ["实施"], "林长制，建立省、市、县（区）、乡镇（街道）、村（社区）多级林长制体系"⟩
theorem rule_6da3d22aaf0e_5 (e : Evidence) (f : String → Fact) :
    ((review check_6da3d22aaf0e_5 e).1 = .recorded ↔
      check_6da3d22aaf0e_5.verbs ≠ [] ∧ e.scope check_6da3d22aaf0e_5.context = .yes ∧
      e.sameSubject check_6da3d22aaf0e_5.subject = .yes ∧
      ∀ v ∈ check_6da3d22aaf0e_5.verbs, e.measure v check_6da3d22aaf0e_5.subject = .yes) ∧
    review check_6da3d22aaf0e_5 {e with outcome := f} = ((review check_6da3d22aaf0e_5 e).1, f check_6da3d22aaf0e_5.subject) :=
  ⟨recorded_iff check_6da3d22aaf0e_5 e, outcome_independent check_6da3d22aaf0e_5 e f⟩
example : tests check_6da3d22aaf0e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第二条（节选）　本省全面实行河长制、湖长制，明确河长、湖长河湖管理保护责任范围，实行一河一策、一湖一策，编制和实施河湖管理保护方案，构建责任明确、协调有序、监管严格、保护有力的河湖管理保护机制。
工作措施与目标分列核对
-/
def check_74a952cfd2f9_2 : Rule :=
  ⟨"本省全面", ["实行"], "河长制、湖长制，明确河长、湖长河湖管理保护责任范围，实行一河一策、一湖一策，编制和实施河湖管理保护方案，构建责任明确、协调有序、监管严格、保护有力的河湖管理保护机制"⟩
theorem rule_74a952cfd2f9_2 (e : Evidence) (f : String → Fact) :
    ((review check_74a952cfd2f9_2 e).1 = .recorded ↔
      check_74a952cfd2f9_2.verbs ≠ [] ∧ e.scope check_74a952cfd2f9_2.context = .yes ∧
      e.sameSubject check_74a952cfd2f9_2.subject = .yes ∧
      ∀ v ∈ check_74a952cfd2f9_2.verbs, e.measure v check_74a952cfd2f9_2.subject = .yes) ∧
    review check_74a952cfd2f9_2 {e with outcome := f} = ((review check_74a952cfd2f9_2 e).1, f check_74a952cfd2f9_2.subject) :=
  ⟨recorded_iff check_74a952cfd2f9_2 e, outcome_independent check_74a952cfd2f9_2 e f⟩
example : tests check_74a952cfd2f9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第四条（节选）　县级以上人民政府建立由发展和改革、财政、自然资源和规划、生态环境会同有关部门组成的生态保护补偿工作协调机制，制定生态保护补偿工作年度目标任务，研究解决生态保护补偿工作的重大问题。
工作措施与目标分列核对
-/
def check_edc8d98f497f_4 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "由发展和改革、财政、自然资源和规划、生态环境会同有关部门组成的生态保护补偿工作协调机制，制定生态保护补偿工作年度目标任务，研究解决生态保护补偿工作的重大问题"⟩
theorem rule_edc8d98f497f_4 (e : Evidence) (f : String → Fact) :
    ((review check_edc8d98f497f_4 e).1 = .recorded ↔
      check_edc8d98f497f_4.verbs ≠ [] ∧ e.scope check_edc8d98f497f_4.context = .yes ∧
      e.sameSubject check_edc8d98f497f_4.subject = .yes ∧
      ∀ v ∈ check_edc8d98f497f_4.verbs, e.measure v check_edc8d98f497f_4.subject = .yes) ∧
    review check_edc8d98f497f_4 {e with outcome := f} = ((review check_edc8d98f497f_4 e).1, f check_edc8d98f497f_4.subject) :=
  ⟨recorded_iff check_edc8d98f497f_4 e, outcome_independent check_edc8d98f497f_4 e f⟩
example : tests check_edc8d98f497f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第五条（节选）　鼓励和支持在电力设施建设与保护过程中采用节能、清洁、低碳技术，推动电能替代，鼓励和支持可再生能源和清洁能源发电，提高电力设施运行的质量和效率，促进电力事业可持续发展。
两项措施逐项核对
-/
def check_b939f600d908_5 : Rule :=
  ⟨"", ["鼓励", "支持"], "在电力设施建设与保护过程中采用节能、清洁、低碳技术，推动电能替代，鼓励和支持可再生能源和清洁能源发电，提高电力设施运行的质量和效率，促进电力事业可持续发展"⟩
theorem rule_b939f600d908_5 (e : Evidence) (f : String → Fact) :
    ((review check_b939f600d908_5 e).1 = .recorded ↔
      check_b939f600d908_5.verbs ≠ [] ∧ e.scope check_b939f600d908_5.context = .yes ∧
      e.sameSubject check_b939f600d908_5.subject = .yes ∧
      ∀ v ∈ check_b939f600d908_5.verbs, e.measure v check_b939f600d908_5.subject = .yes) ∧
    review check_b939f600d908_5 {e with outcome := f} = ((review check_b939f600d908_5 e).1, f check_b939f600d908_5.subject) :=
  ⟨recorded_iff check_b939f600d908_5 e, outcome_independent check_b939f600d908_5 e f⟩
example : tests check_b939f600d908_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十七条（节选）　市、县、自治县人民政府和红树林自然保护地管理机构应当采取措施逐步清除拉关木、无瓣海桑、互花米草等对我省红树林造成损害的外来物种。
工作措施与目标分列核对
-/
def check_81c924884f23_17 : Rule :=
  ⟨"市、县、自治县人民政府和红树林自然保护地管理机构应当", ["采取"], "措施逐步清除拉关木、无瓣海桑、互花米草等对我省红树林造成损害的外来物种"⟩
theorem rule_81c924884f23_17 (e : Evidence) (f : String → Fact) :
    ((review check_81c924884f23_17 e).1 = .recorded ↔
      check_81c924884f23_17.verbs ≠ [] ∧ e.scope check_81c924884f23_17.context = .yes ∧
      e.sameSubject check_81c924884f23_17.subject = .yes ∧
      ∀ v ∈ check_81c924884f23_17.verbs, e.measure v check_81c924884f23_17.subject = .yes) ∧
    review check_81c924884f23_17 {e with outcome := f} = ((review check_81c924884f23_17 e).1, f check_81c924884f23_17.subject) :=
  ⟨recorded_iff check_81c924884f23_17 e, outcome_independent check_81c924884f23_17 e f⟩
example : tests check_81c924884f23_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第十条（节选）　本省推行包容审慎行政执法。
工作措施与目标分列核对
-/
def check_bd65ed9b2f8e_10 : Rule :=
  ⟨"本省", ["推行"], "包容审慎行政执法"⟩
theorem rule_bd65ed9b2f8e_10 (e : Evidence) (f : String → Fact) :
    ((review check_bd65ed9b2f8e_10 e).1 = .recorded ↔
      check_bd65ed9b2f8e_10.verbs ≠ [] ∧ e.scope check_bd65ed9b2f8e_10.context = .yes ∧
      e.sameSubject check_bd65ed9b2f8e_10.subject = .yes ∧
      ∀ v ∈ check_bd65ed9b2f8e_10.verbs, e.measure v check_bd65ed9b2f8e_10.subject = .yes) ∧
    review check_bd65ed9b2f8e_10 {e with outcome := f} = ((review check_bd65ed9b2f8e_10 e).1, f check_bd65ed9b2f8e_10.subject) :=
  ⟨recorded_iff check_bd65ed9b2f8e_10 e, outcome_independent check_bd65ed9b2f8e_10 e f⟩
example : tests check_bd65ed9b2f8e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十三条（节选）　鼓励靠泊时长不满足最低时限的船舶使用岸电。
工作措施与目标分列核对
-/
def check_3ea86ae5dc84_13 : Rule :=
  ⟨"", ["鼓励"], "靠泊时长不满足最低时限的船舶使用岸电"⟩
theorem rule_3ea86ae5dc84_13 (e : Evidence) (f : String → Fact) :
    ((review check_3ea86ae5dc84_13 e).1 = .recorded ↔
      check_3ea86ae5dc84_13.verbs ≠ [] ∧ e.scope check_3ea86ae5dc84_13.context = .yes ∧
      e.sameSubject check_3ea86ae5dc84_13.subject = .yes ∧
      ∀ v ∈ check_3ea86ae5dc84_13.verbs, e.measure v check_3ea86ae5dc84_13.subject = .yes) ∧
    review check_3ea86ae5dc84_13 {e with outcome := f} = ((review check_3ea86ae5dc84_13 e).1, f check_3ea86ae5dc84_13.subject) :=
  ⟨recorded_iff check_3ea86ae5dc84_13 e, outcome_independent check_3ea86ae5dc84_13 e f⟩
example : tests check_3ea86ae5dc84_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三条（节选）　本省全面实行国家法定计量单位。
工作措施与目标分列核对
-/
def check_80853f44d315_3 : Rule :=
  ⟨"本省全面", ["实行"], "国家法定计量单位"⟩
theorem rule_80853f44d315_3 (e : Evidence) (f : String → Fact) :
    ((review check_80853f44d315_3 e).1 = .recorded ↔
      check_80853f44d315_3.verbs ≠ [] ∧ e.scope check_80853f44d315_3.context = .yes ∧
      e.sameSubject check_80853f44d315_3.subject = .yes ∧
      ∀ v ∈ check_80853f44d315_3.verbs, e.measure v check_80853f44d315_3.subject = .yes) ∧
    review check_80853f44d315_3 {e with outcome := f} = ((review check_80853f44d315_3 e).1, f check_80853f44d315_3.subject) :=
  ⟨recorded_iff check_80853f44d315_3 e, outcome_independent check_80853f44d315_3 e f⟩
example : tests check_80853f44d315_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
