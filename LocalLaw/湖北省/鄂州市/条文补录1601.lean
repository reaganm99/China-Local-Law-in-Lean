import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第二十二条（节选）　市、区人民政府应当将建筑垃圾资源化利用项目列入科技发展规划，
纳入或列入事项
-/
def check_e953b6735b21_22 : Rule := ⟨.includeIn "科技发展规划", "市、区人民政府", "建筑垃圾资源化利用项目"⟩
theorem rule_e953b6735b21_22 (e : Evidence) :
    review check_e953b6735b21_22 e = .missing ↔ gap check_e953b6735b21_22 e :=
  gap_iff check_e953b6735b21_22 e
example : tests check_e953b6735b21_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第二十八条（节选）　施工现场、利用和处置单位应当建立建筑垃圾管理台账制度。
建立或设立事项
-/
def check_e953b6735b21_28 : Rule := ⟨.establish, "施工现场、利用和处置单位", "建筑垃圾管理台账制度"⟩
theorem rule_e953b6735b21_28 (e : Evidence) :
    review check_e953b6735b21_28 e = .missing ↔ gap check_e953b6735b21_28 e :=
  gap_iff check_e953b6735b21_28 e
example : tests check_e953b6735b21_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第九条（节选）　监理单位应当将扬尘污染防治纳入工程监理范围，
纳入或列入事项
-/
def check_07c1cb5ad336_9 : Rule := ⟨.includeIn "工程监理范围", "监理单位", "扬尘污染防治"⟩
theorem rule_07c1cb5ad336_9 (e : Evidence) :
    review check_07c1cb5ad336_9 e = .missing ↔ gap check_07c1cb5ad336_9 e :=
  gap_iff check_07c1cb5ad336_9 e
example : tests check_07c1cb5ad336_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第五条（节选）　市、区人民政府应当将湖泊保护纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_2def3514f422_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "湖泊保护"⟩
theorem rule_2def3514f422_5 (e : Evidence) :
    review check_2def3514f422_5 e = .missing ↔ gap check_2def3514f422_5 e :=
  gap_iff check_2def3514f422_5 e
example : tests check_2def3514f422_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第七条（节选）　市、区人民政府应当编制湖泊保护总体规划，
编制文件
-/
def check_2def3514f422_7 : Rule := ⟨.compile, "市、区人民政府", "湖泊保护总体规划"⟩
theorem rule_2def3514f422_7 (e : Evidence) :
    review check_2def3514f422_7 e = .missing ↔ gap check_2def3514f422_7 e :=
  gap_iff check_2def3514f422_7 e
example : tests check_2def3514f422_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第二十四条（节选）　对水生态环境质量未达标的湖泊，市、区人民政府应当制定湖泊水生态环境质量限期达标规划，
制定文件
-/
def check_2def3514f422_24 : Rule := ⟨.formulate, "对水生态环境质量未达标的湖泊，市、区人民政府", "湖泊水生态环境质量限期达标规划"⟩
theorem rule_2def3514f422_24 (e : Evidence) :
    review check_2def3514f422_24 e = .missing ↔ gap check_2def3514f422_24 e :=
  gap_iff check_2def3514f422_24 e
example : tests check_2def3514f422_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十四条（节选）　对中心城区具有城市园林景观功能的洋澜湖，市人民政府应当设立专门管理机构，
建立或设立事项
-/
def check_2def3514f422_34 : Rule := ⟨.establish, "对中心城区具有城市园林景观功能的洋澜湖，市人民政府", "专门管理机构"⟩
theorem rule_2def3514f422_34 (e : Evidence) :
    review check_2def3514f422_34 e = .missing ↔ gap check_2def3514f422_34 e :=
  gap_iff check_2def3514f422_34 e
example : tests check_2def3514f422_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第四十一条（节选）　市、区人民政府应当建立湖泊保护部门联动机制。
建立或设立事项
-/
def check_2def3514f422_41 : Rule := ⟨.establish, "市、区人民政府", "湖泊保护部门联动机制"⟩
theorem rule_2def3514f422_41 (e : Evidence) :
    review check_2def3514f422_41 e = .missing ↔ gap check_2def3514f422_41 e :=
  gap_iff check_2def3514f422_41 e
example : tests check_2def3514f422_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第十四条（节选）　长港河管理范围内依法批准的建设工程项目，建设单位和施工单位应当制定施工期环境保护和水土保持方案，
制定文件
-/
def check_749cfb72197b_14 : Rule := ⟨.formulate, "长港河管理范围内依法批准的建设工程项目，建设单位和施工单位", "施工期环境保护和水土保持方案"⟩
theorem rule_749cfb72197b_14 (e : Evidence) :
    review check_749cfb72197b_14 e = .missing ↔ gap check_749cfb72197b_14 e :=
  gap_iff check_749cfb72197b_14 e
example : tests check_749cfb72197b_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第二十八条（节选）　市、区人民政府应当将长港河保护所需经费纳入财政预算，
纳入或列入事项
-/
def check_749cfb72197b_28 : Rule := ⟨.includeIn "财政预算", "市、区人民政府", "长港河保护所需经费"⟩
theorem rule_749cfb72197b_28 (e : Evidence) :
    review check_749cfb72197b_28 e = .missing ↔ gap check_749cfb72197b_28 e :=
  gap_iff check_749cfb72197b_28 e
example : tests check_749cfb72197b_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第三十四条（节选）　市、区人民政府应当将河长制实施情况纳入年度目标考核。
纳入或列入事项
-/
def check_749cfb72197b_34 : Rule := ⟨.includeIn "年度目标考核", "市、区人民政府", "河长制实施情况"⟩
theorem rule_749cfb72197b_34 (e : Evidence) :
    review check_749cfb72197b_34 e = .missing ↔ gap check_749cfb72197b_34 e :=
  gap_iff check_749cfb72197b_34 e
example : tests check_749cfb72197b_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第四条（节选）　市、区人民政府（含葛店经济技术开发区管委会、临空经济区管委会，下同）应当将餐饮服务业油烟污染防治列入大气污染防治重点，
纳入或列入事项
-/
def check_641d34ee6e63_4 : Rule := ⟨.includeIn "大气污染防治重点", "市、区人民政府（含葛店经济技术开发区管委会、临空经济区管委会，下同）", "餐饮服务业油烟污染防治"⟩
theorem rule_641d34ee6e63_4 (e : Evidence) :
    review check_641d34ee6e63_4 e = .missing ↔ gap check_641d34ee6e63_4 e :=
  gap_iff check_641d34ee6e63_4 e
example : tests check_641d34ee6e63_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
