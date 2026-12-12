import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第八条（节选）　在前山河流域内开展重大工程项目建设和产业项目投资时，应当根据需要征求中山市相关部门意见，共同推进经济社会发展的全面绿色转型。
根据实际情况办理
-/
def check_c3a431782db0_8 : Rule := ⟨"在前山河流域内开展重大工程项目建设和产业项目投资时，", .circumstance, "根据需要征求中山市相关部门意见", "共同推进经济社会发展的全面绿色转型"⟩
theorem rule_c3a431782db0_8 (e : Evidence) :
    review check_c3a431782db0_8 e = .missing ↔ gap check_c3a431782db0_8 e :=
  gap_iff check_c3a431782db0_8 e
example : tests check_c3a431782db0_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第三十九条（节选）　地下管线产权、管理单位应当根据地下管线信息标准和要求，建立和维护各自的子信息系统，
依明示要求办理
-/
def check_e5f1db6603dc_39 : Rule := ⟨"地下管线产权、管理单位", .instruction, "根据地下管线信息标准和要求", "建立和维护各自的子信息系统"⟩
theorem rule_e5f1db6603dc_39 (e : Evidence) :
    review check_e5f1db6603dc_39 e = .missing ↔ gap check_e5f1db6603dc_39 e :=
  gap_iff check_e5f1db6603dc_39 e
example : tests check_e5f1db6603dc_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第十七条（节选）　政府非税收入属于国家财政性资金，应当按照国家有关规定和综合财政预算的要求，统一纳入政府预算管理体系。
依明示要求办理
-/
def check_020f70037f84_17 : Rule := ⟨"政府非税收入属于国家财政性资金，", .instruction, "按照国家有关规定和综合财政预算的要求", "统一纳入政府预算管理体系"⟩
theorem rule_020f70037f84_17 (e : Evidence) :
    review check_020f70037f84_17 e = .missing ↔ gap check_020f70037f84_17 e :=
  gap_iff check_020f70037f84_17 e
example : tests check_020f70037f84_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第六条（节选）　镇人民政府、街道办事处（以下简称镇街）应当按照市、区精神文明建设委员会的要求，推进本辖区文明行为规范实施工作。
依明示要求办理
-/
def check_a7368e6db50d_6 : Rule := ⟨"镇人民政府、街道办事处（以下简称镇街）", .instruction, "按照市、区精神文明建设委员会的要求", "推进本辖区文明行为规范实施工作"⟩
theorem rule_a7368e6db50d_6 (e : Evidence) :
    review check_a7368e6db50d_6 e = .missing ↔ gap check_a7368e6db50d_6 e :=
  gap_iff check_a7368e6db50d_6 e
example : tests check_a7368e6db50d_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第四十一条（节选）　市、区人民政府及相关部门，应当按照重点治理工作方案要求，建立健全执法协作和联动机制，
依明示要求办理
-/
def check_a7368e6db50d_41 : Rule := ⟨"市、区人民政府及相关部门，", .instruction, "按照重点治理工作方案要求", "建立健全执法协作和联动机制"⟩
theorem rule_a7368e6db50d_41 (e : Evidence) :
    review check_a7368e6db50d_41 e = .missing ↔ gap check_a7368e6db50d_41 e :=
  gap_iff check_a7368e6db50d_41 e
example : tests check_a7368e6db50d_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第四十条（节选）　海洋、气象、水务行政管理部门应当按照市海上搜救中心的要求，及时提供水上气象、水文等信息。
依明示要求办理
-/
def check_3c4dcfe661fa_40 : Rule := ⟨"海洋、气象、水务行政管理部门", .instruction, "按照市海上搜救中心的要求", "及时提供水上气象、水文等信息"⟩
theorem rule_3c4dcfe661fa_40 (e : Evidence) :
    review check_3c4dcfe661fa_40 e = .missing ↔ gap check_3c4dcfe661fa_40 e :=
  gap_iff check_3c4dcfe661fa_40 e
example : tests check_3c4dcfe661fa_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
