import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第六条（节选）　市人民政府应当根据怀化国际陆港建设需要，完善陆港经开区管委会的机构设置、职能配置、岗位设置、用人机制、薪酬标准等。
根据实际情况办理
-/
def check_c32f4876f2f3_6 : Rule := ⟨"市人民政府", .circumstance, "根据怀化国际陆港建设需要", "完善陆港经开区管委会的机构设置、职能配置、岗位设置、用人机制、薪酬标准等"⟩
theorem rule_c32f4876f2f3_6 (e : Evidence) :
    review check_c32f4876f2f3_6 e = .missing ↔ gap check_c32f4876f2f3_6 e :=
  gap_iff check_c32f4876f2f3_6 e
example : tests check_c32f4876f2f3_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第九条（节选）　有关机关、组织应当根据代表团的要求，派人到会介绍情况。
依明示要求办理
-/
def check_11f709295a9f_9 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人到会介绍情况"⟩
theorem rule_11f709295a9f_9 (e : Evidence) :
    review check_11f709295a9f_9 e = .missing ↔ gap check_11f709295a9f_9 e :=
  gap_iff check_11f709295a9f_9 e
example : tests check_11f709295a9f_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第二十一条（节选）　有关机关、组织应当根据要求，派人到会介绍情况。
依明示要求办理
-/
def check_11f709295a9f_21 : Rule := ⟨"有关机关、组织", .instruction, "根据要求", "派人到会介绍情况"⟩
theorem rule_11f709295a9f_21 (e : Evidence) :
    review check_11f709295a9f_21 e = .missing ↔ gap check_11f709295a9f_21 e :=
  gap_iff check_11f709295a9f_21 e
example : tests check_11f709295a9f_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第二十二条（节选）　城市管理主管部门应当根据环境卫生设施专项规划及环境卫生设施设置标准，制定环境卫生设施建设年度实施计划，
依明示要求办理
-/
def check_4aadcdb051c4_22 : Rule := ⟨"城市管理主管部门", .instruction, "根据环境卫生设施专项规划及环境卫生设施设置标准", "制定环境卫生设施建设年度实施计划"⟩
theorem rule_4aadcdb051c4_22 (e : Evidence) :
    review check_4aadcdb051c4_22 e = .missing ↔ gap check_4aadcdb051c4_22 e :=
  gap_iff check_4aadcdb051c4_22 e
example : tests check_4aadcdb051c4_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第十九条（节选）　政务大厅、医疗机构、机场、车站、码头、商场、景区等公共场所应当按照规定，设置志愿者服务站和文明引导标识，
依明示要求办理
-/
def check_14cdf8b422bc_19 : Rule := ⟨"政务大厅、医疗机构、机场、车站、码头、商场、景区等公共场所", .instruction, "按照规定", "设置志愿者服务站和文明引导标识"⟩
theorem rule_14cdf8b422bc_19 (e : Evidence) :
    review check_14cdf8b422bc_19 e = .missing ↔ gap check_14cdf8b422bc_19 e :=
  gap_iff check_14cdf8b422bc_19 e
example : tests check_14cdf8b422bc_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
