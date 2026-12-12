import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第十三条（节选）　产生危险废物和从事危险废物经营活动的企业事业单位，应当按照国家有关规定，公开危险废物污染环境防治信息，
依明示要求办理
-/
def check_95c2a9fe0e96_13 : Rule := ⟨"产生危险废物和从事危险废物经营活动的企业事业单位，", .instruction, "按照国家有关规定", "公开危险废物污染环境防治信息"⟩
theorem rule_95c2a9fe0e96_13 (e : Evidence) :
    review check_95c2a9fe0e96_13 e = .missing ↔ gap check_95c2a9fe0e96_13 e :=
  gap_iff check_95c2a9fe0e96_13 e
example : tests check_95c2a9fe0e96_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第十二条（节选）　市、区（县级市）人民政府城乡供水主管部门应当根据城乡供水规划，制定城乡供水设施年度建设改造计划，
依明示要求办理
-/
def check_0aad0ee87cbc_12 : Rule := ⟨"市、区（县级市）人民政府城乡供水主管部门", .instruction, "根据城乡供水规划", "制定城乡供水设施年度建设改造计划"⟩
theorem rule_0aad0ee87cbc_12 (e : Evidence) :
    review check_0aad0ee87cbc_12 e = .missing ↔ gap check_0aad0ee87cbc_12 e :=
  gap_iff check_0aad0ee87cbc_12 e
example : tests check_0aad0ee87cbc_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第十六条（节选）　市、区（县级市）人民政府应当根据山体保护专项规划的要求，完善保护机制，
依明示要求办理
-/
def check_59c3e7be575d_16 : Rule := ⟨"市、区（县级市）人民政府", .instruction, "根据山体保护专项规划的要求", "完善保护机制"⟩
theorem rule_59c3e7be575d_16 (e : Evidence) :
    review check_59c3e7be575d_16 e = .missing ↔ gap check_59c3e7be575d_16 e :=
  gap_iff check_59c3e7be575d_16 e
example : tests check_59c3e7be575d_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第四条（节选）　市、区（县级市）人民政府应当根据森林防火规划，配备森林管护人员、物资装备，
依明示要求办理
-/
def check_58940e2b3e6b_4 : Rule := ⟨"市、区（县级市）人民政府", .instruction, "根据森林防火规划", "配备森林管护人员、物资装备"⟩
theorem rule_58940e2b3e6b_4 (e : Evidence) :
    review check_58940e2b3e6b_4 e = .missing ↔ gap check_58940e2b3e6b_4 e :=
  gap_iff check_58940e2b3e6b_4 e
example : tests check_58940e2b3e6b_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十五条（节选）　城乡规划主管部门应当依据国土空间总体规划、详细规划和相关专项规划，开展城市设计工作。
依明示要求办理
-/
def check_a351da003a05_25 : Rule := ⟨"城乡规划主管部门", .instruction, "依据国土空间总体规划、详细规划和相关专项规划", "开展城市设计工作"⟩
theorem rule_a351da003a05_25 (e : Evidence) :
    review check_a351da003a05_25 e = .missing ↔ gap check_a351da003a05_25 e :=
  gap_iff check_a351da003a05_25 e
example : tests check_a351da003a05_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十四条（节选）　镇人民政府、街道办事处应当按照便民、环保的原则，设置废弃大件生活物品集中投放场所并公示，
依明示要求办理
-/
def check_a351da003a05_54 : Rule := ⟨"镇人民政府、街道办事处", .instruction, "按照便民、环保的原则", "设置废弃大件生活物品集中投放场所并公示"⟩
theorem rule_a351da003a05_54 (e : Evidence) :
    review check_a351da003a05_54 e = .missing ↔ gap check_a351da003a05_54 e :=
  gap_iff check_a351da003a05_54 e
example : tests check_a351da003a05_54 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十一条（节选）　市、县级市人民政府应当依据城市公共服务设施专项规划，建设完备的公共服务设施，
依明示要求办理
-/
def check_a351da003a05_61 : Rule := ⟨"市、县级市人民政府", .instruction, "依据城市公共服务设施专项规划", "建设完备的公共服务设施"⟩
theorem rule_a351da003a05_61 (e : Evidence) :
    review check_a351da003a05_61 e = .missing ↔ gap check_a351da003a05_61 e :=
  gap_iff check_a351da003a05_61 e
example : tests check_a351da003a05_61 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十七条（节选）　市、区（县级市）人民政府应当根据当地水资源状况，科学制定海水综合利用计划，
根据实际情况办理
-/
def check_96c2df1d4fe3_37 : Rule := ⟨"市、区（县级市）人民政府", .circumstance, "根据当地水资源状况", "科学制定海水综合利用计划"⟩
theorem rule_96c2df1d4fe3_37 (e : Evidence) :
    review check_96c2df1d4fe3_37 e = .missing ↔ gap check_96c2df1d4fe3_37 e :=
  gap_iff check_96c2df1d4fe3_37 e
example : tests check_96c2df1d4fe3_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
