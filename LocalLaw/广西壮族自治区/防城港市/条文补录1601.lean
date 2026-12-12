import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第十二条（节选）　市、东兴市人民政府文化主管部门应当编制京族文化保护名录。
编制文件
-/
def check_f631fac10cb9_12 : Rule := ⟨.compile, "市、东兴市人民政府文化主管部门", "京族文化保护名录"⟩
theorem rule_f631fac10cb9_12 (e : Evidence) :
    review check_f631fac10cb9_12 e = .missing ↔ gap check_f631fac10cb9_12 e :=
  gap_iff check_f631fac10cb9_12 e
example : tests check_f631fac10cb9_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第四条（节选）　市、县（市、区）自然资源、住房城乡建设、交通运输、市场监督管理、海洋等主管部门应当建立健全统一的台账监管制度，
建立与健全事项
-/
def check_95a4e6def065_4 : Rule := ⟨.both, "市、县（市、区）自然资源、住房城乡建设、交通运输、市场监督管理、海洋等主管部门", "统一的台账监管制度"⟩
theorem rule_95a4e6def065_4 (e : Evidence) :
    review check_95a4e6def065_4 e = .missing ↔ gap check_95a4e6def065_4 e :=
  gap_iff check_95a4e6def065_4 e
example : tests check_95a4e6def065_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全人力资源服务机制，
建立与健全事项
-/
def check_cad716ad2233_8 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "人力资源服务机制"⟩
theorem rule_cad716ad2233_8 (e : Evidence) :
    review check_cad716ad2233_8 e = .missing ↔ gap check_cad716ad2233_8 e :=
  gap_iff check_cad716ad2233_8 e
example : tests check_cad716ad2233_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第九条（节选）　市、县（市、区）人民政府有关部门应当建立项目落地保障工作机制。
建立或设立事项
-/
def check_cad716ad2233_9 : Rule := ⟨.establish, "市、县（市、区）人民政府有关部门", "项目落地保障工作机制"⟩
theorem rule_cad716ad2233_9 (e : Evidence) :
    review check_cad716ad2233_9 e = .missing ↔ gap check_cad716ad2233_9 e :=
  gap_iff check_cad716ad2233_9 e
example : tests check_cad716ad2233_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当健全政银企对接机制，
健全或完善事项
-/
def check_cad716ad2233_10 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "政银企对接机制"⟩
theorem rule_cad716ad2233_10 (e : Evidence) :
    review check_cad716ad2233_10 e = .missing ↔ gap check_cad716ad2233_10 e :=
  gap_iff check_cad716ad2233_10 e
example : tests check_cad716ad2233_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十五条（节选）　公用企事业单位应当建立临时停止服务预警机制，
建立或设立事项
-/
def check_cad716ad2233_15 : Rule := ⟨.establish, "公用企事业单位", "临时停止服务预警机制"⟩
theorem rule_cad716ad2233_15 (e : Evidence) :
    review check_cad716ad2233_15 e = .missing ↔ gap check_cad716ad2233_15 e :=
  gap_iff check_cad716ad2233_15 e
example : tests check_cad716ad2233_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第六条（节选）　市、县（市）人民政府应当将公共汽车客运事业发展所需政府投入的资金纳入本级人民政府的财政预算，
纳入或列入事项
-/
def check_3ef4a50c3a1c_6 : Rule := ⟨.includeIn "本级人民政府的财政预算", "市、县（市）人民政府", "公共汽车客运事业发展所需政府投入的资金"⟩
theorem rule_3ef4a50c3a1c_6 (e : Evidence) :
    review check_3ef4a50c3a1c_6 e = .missing ↔ gap check_3ef4a50c3a1c_6 e :=
  gap_iff check_3ef4a50c3a1c_6 e
example : tests check_3ef4a50c3a1c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第三条（节选）　市、区（市）人民政府应当建立海域污染联防联治、信息通报和数据共享机制。
建立或设立事项
-/
def check_0afc9aad1b2a_3 : Rule := ⟨.establish, "市、区（市）人民政府", "海域污染联防联治、信息通报和数据共享机制"⟩
theorem rule_0afc9aad1b2a_3 (e : Evidence) :
    review check_0afc9aad1b2a_3 e = .missing ↔ gap check_0afc9aad1b2a_3 e :=
  gap_iff check_0afc9aad1b2a_3 e
example : tests check_0afc9aad1b2a_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第十条（节选）　市、区（市）人民政府应当建立近岸海域海洋垃圾巡查保洁机制，
建立或设立事项
-/
def check_0afc9aad1b2a_10 : Rule := ⟨.establish, "市、区（市）人民政府", "近岸海域海洋垃圾巡查保洁机制"⟩
theorem rule_0afc9aad1b2a_10 (e : Evidence) :
    review check_0afc9aad1b2a_10 e = .missing ↔ gap check_0afc9aad1b2a_10 e :=
  gap_iff check_0afc9aad1b2a_10 e
example : tests check_0afc9aad1b2a_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第六条（节选）　市、区人民政府应当建立健全防城江流域水环境保护协作联动机制，
建立与健全事项
-/
def check_dd01acd33b9b_6 : Rule := ⟨.both, "市、区人民政府", "防城江流域水环境保护协作联动机制"⟩
theorem rule_dd01acd33b9b_6 (e : Evidence) :
    review check_dd01acd33b9b_6 e = .missing ↔ gap check_dd01acd33b9b_6 e :=
  gap_iff check_dd01acd33b9b_6 e
example : tests check_dd01acd33b9b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第八条（节选）　市、区人民政府应当将防城江流域水环境保护经费纳入本级财政预算。
纳入或列入事项
-/
def check_dd01acd33b9b_8 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "防城江流域水环境保护经费"⟩
theorem rule_dd01acd33b9b_8 (e : Evidence) :
    review check_dd01acd33b9b_8 e = .missing ↔ gap check_dd01acd33b9b_8 e :=
  gap_iff check_dd01acd33b9b_8 e
example : tests check_dd01acd33b9b_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
