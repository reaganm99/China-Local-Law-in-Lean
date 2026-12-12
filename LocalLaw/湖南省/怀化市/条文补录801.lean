import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第四条（节选）　市、县（市、区）人民政府财政、生态环境、民族、农业农村、应急管理、交通、水利、林业、自然资源和规划等有关主管部门应当按照各自职责，做好传统村落保护相关工作。
职责分工事项
-/
def check_d9d0476b263e_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府财政、生态环境、民族、农业农村、应急管理、交通、水利、林业、自然资源和规划等有关主管部门", "做好传统村落保护相关工作"⟩
theorem rule_d9d0476b263e_4 (x : Record) :
    assess check_d9d0476b263e_4 x = .missing ↔
      x.inScope check_d9d0476b263e_4.office check_d9d0476b263e_4.matter = .yes ∧
      allocation check_d9d0476b263e_4 x = .yes ∧ x.performed check_d9d0476b263e_4.office check_d9d0476b263e_4.matter = .no :=
  missing_iff _ _
example : tests check_d9d0476b263e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第一条（节选）　市邮政管理机构负责全市快递业的监督管理和发展促进工作。
直接负责事项
-/
def check_9aa399e23cf7_1 : Rule := ⟨.direct, "市邮政管理机构", "全市快递业的监督管理和发展促进工作"⟩
theorem rule_9aa399e23cf7_1 (x : Record) :
    assess check_9aa399e23cf7_1 x = .missing ↔
      x.inScope check_9aa399e23cf7_1.office check_9aa399e23cf7_1.matter = .yes ∧
      allocation check_9aa399e23cf7_1 x = .yes ∧ x.performed check_9aa399e23cf7_1.office check_9aa399e23cf7_1.matter = .no :=
  missing_iff _ _
example : tests check_9aa399e23cf7_1 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《怀化市平安建设源头治理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570
原文节选
第一条（节选）　市、县（市、区）、乡镇（街道）平安建设管理机构负责平安建设源头治理的组织协调、督导检查等工作。
直接负责事项
-/
def check_a5249065f86b_1 : Rule := ⟨.direct, "市、县（市、区）、乡镇（街道）平安建设管理机构", "平安建设源头治理的组织协调、督导检查等工作"⟩
theorem rule_a5249065f86b_1 (x : Record) :
    assess check_a5249065f86b_1 x = .missing ↔
      x.inScope check_a5249065f86b_1.office check_a5249065f86b_1.matter = .yes ∧
      allocation check_a5249065f86b_1 x = .yes ∧ x.performed check_a5249065f86b_1.office check_a5249065f86b_1.matter = .no :=
  missing_iff _ _
example : tests check_a5249065f86b_1 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第十八条（节选）　市、县（市、区）精神文明建设工作机构负责文明行为促进工作的指导协调、宣传引导、督促检查、评估考核等工作。
直接负责事项
-/
def check_14cdf8b422bc_18 : Rule := ⟨.direct, "市、县（市、区）精神文明建设工作机构", "文明行为促进工作的指导协调、宣传引导、督促检查、评估考核等工作"⟩
theorem rule_14cdf8b422bc_18 (x : Record) :
    assess check_14cdf8b422bc_18 x = .missing ↔
      x.inScope check_14cdf8b422bc_18.office check_14cdf8b422bc_18.matter = .yes ∧
      allocation check_14cdf8b422bc_18 x = .yes ∧ x.performed check_14cdf8b422bc_18.office check_14cdf8b422bc_18.matter = .no :=
  missing_iff _ _
example : tests check_14cdf8b422bc_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第三条（节选）　市、县（市、区）人民政府自然资源和规划、住房和城乡建设、农业农村等其他有关主管部门按照各自职责做好村庄规划和村民建房管理的相关工作。
职责分工事项
-/
def check_b4ed4de3f226_3 : Rule := ⟨.allocated, "市、县（市、区）人民政府自然资源和规划、住房和城乡建设、农业农村等其他有关主管部门", "做好村庄规划和村民建房管理的相关工作"⟩
theorem rule_b4ed4de3f226_3 (x : Record) :
    assess check_b4ed4de3f226_3 x = .missing ↔
      x.inScope check_b4ed4de3f226_3.office check_b4ed4de3f226_3.matter = .yes ∧
      allocation check_b4ed4de3f226_3 x = .yes ∧ x.performed check_b4ed4de3f226_3.office check_b4ed4de3f226_3.matter = .no :=
  missing_iff _ _
example : tests check_b4ed4de3f226_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文节选
第二条（节选）　市、县（市、区）人民政府农业农村主管部门负责柑橘产业发展的统筹协调、技术服务、监督管理和区域公用品牌培育等工作。
直接负责事项
-/
def check_a863abc8dabb_2 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "柑橘产业发展的统筹协调、技术服务、监督管理和区域公用品牌培育等工作"⟩
theorem rule_a863abc8dabb_2 (x : Record) :
    assess check_a863abc8dabb_2 x = .missing ↔
      x.inScope check_a863abc8dabb_2.office check_a863abc8dabb_2.matter = .yes ∧
      allocation check_a863abc8dabb_2 x = .yes ∧ x.performed check_a863abc8dabb_2.office check_a863abc8dabb_2.matter = .no :=
  missing_iff _ _
example : tests check_a863abc8dabb_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文节选
第一条（节选）　市、县（市、区）人民政府民政部门负责本行政区域内殡葬管理工作；
直接负责事项
-/
def check_433680f31ddc_1 : Rule := ⟨.direct, "市、县（市、区）人民政府民政部门", "本行政区域内殡葬管理工作"⟩
theorem rule_433680f31ddc_1 (x : Record) :
    assess check_433680f31ddc_1 x = .missing ↔
      x.inScope check_433680f31ddc_1.office check_433680f31ddc_1.matter = .yes ∧
      allocation check_433680f31ddc_1 x = .yes ∧ x.performed check_433680f31ddc_1.office check_433680f31ddc_1.matter = .no :=
  missing_iff _ _
example : tests check_433680f31ddc_1 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第二条（节选）　市、县（市、区）人民政府文物行政部门负责本行政区域内革命文物保护的监督管理工作。
直接负责事项
-/
def check_632cbe3493c1_2 : Rule := ⟨.direct, "市、县（市、区）人民政府文物行政部门", "本行政区域内革命文物保护的监督管理工作"⟩
theorem rule_632cbe3493c1_2 (x : Record) :
    assess check_632cbe3493c1_2 x = .missing ↔
      x.inScope check_632cbe3493c1_2.office check_632cbe3493c1_2.matter = .yes ∧
      allocation check_632cbe3493c1_2 x = .yes ∧ x.performed check_632cbe3493c1_2.office check_632cbe3493c1_2.matter = .no :=
  missing_iff _ _
example : tests check_632cbe3493c1_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
原文节选
第二条（节选）　市、规划区域内县级人民政府（管理委员会）相关职能部门应当按照各自职责，做好鹤中一体化发展促进工作。
职责分工事项
-/
def check_fc8c8d485acb_2 : Rule := ⟨.allocated, "市、规划区域内县级人民政府（管理委员会）相关职能部门", "做好鹤中一体化发展促进工作"⟩
theorem rule_fc8c8d485acb_2 (x : Record) :
    assess check_fc8c8d485acb_2 x = .missing ↔
      x.inScope check_fc8c8d485acb_2.office check_fc8c8d485acb_2.matter = .yes ∧
      allocation check_fc8c8d485acb_2 x = .yes ∧ x.performed check_fc8c8d485acb_2.office check_fc8c8d485acb_2.matter = .no :=
  missing_iff _ _
example : tests check_fc8c8d485acb_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
