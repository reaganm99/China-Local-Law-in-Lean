import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十三条（节选）　老旧小区改造在开工前应当明确改造后的物业服务方式。
明确事项核对
-/
def check_acefd529c497_33 : Rule := ⟨"老旧小区改造在开工前", .specify, none, "明确", "改造后的物业服务方式", []⟩
theorem rule_acefd529c497_33 (e : Evidence) :
    review check_acefd529c497_33 e = .unmet ↔ deficient check_acefd529c497_33 e :=
  gap_iff check_acefd529c497_33 e
example : tests check_acefd529c497_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十五条（节选）　新建、改建、扩建工程项目需要增加城市公共用水量的，其工程项目总概算应当包括供水管网工程建设投资。
明确事项核对
-/
def check_26073ceee461_15 : Rule := ⟨"新建、改建、扩建工程项目需要增加城市公共用水量的，其工程项目总概算", .specify, none, "包括", "供水管网工程建设投资", []⟩
theorem rule_26073ceee461_15 (e : Evidence) :
    review check_26073ceee461_15 e = .unmet ↔ deficient check_26073ceee461_15 e :=
  gap_iff check_26073ceee461_15 e
example : tests check_26073ceee461_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第六条（节选）　专家委员会应当包括策划、规划、设计、建设、运营、法律等领域专业人员。
明确事项核对
-/
def check_efbf6f3cbffc_6 : Rule := ⟨"专家委员会", .specify, none, "包括", "策划、规划、设计、建设、运营、法律等领域专业人员", []⟩
theorem rule_efbf6f3cbffc_6 (e : Evidence) :
    review check_efbf6f3cbffc_6 e = .unmet ↔ deficient check_efbf6f3cbffc_6 e :=
  gap_iff check_efbf6f3cbffc_6 e
example : tests check_efbf6f3cbffc_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第二十三条（节选）　建筑垃圾利用、处置场所的设置主体应当依法明确经营管理单位。
明确事项核对
-/
def check_5a8f058c4f93_23 : Rule := ⟨"建筑垃圾利用、处置场所的设置主体", .specify, some "依法", "明确", "经营管理单位", []⟩
theorem rule_5a8f058c4f93_23 (e : Evidence) :
    review check_5a8f058c4f93_23 e = .unmet ↔ deficient check_5a8f058c4f93_23 e :=
  gap_iff check_5a8f058c4f93_23 e
example : tests check_5a8f058c4f93_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第七条（节选）　机动车公共停车场规划中应当包括新能源汽车充电设施的内容。
明确事项核对
-/
def check_f48c7f0b6012_7 : Rule := ⟨"机动车公共停车场规划中", .specify, none, "包括", "新能源汽车充电设施的内容", []⟩
theorem rule_f48c7f0b6012_7 (e : Evidence) :
    review check_f48c7f0b6012_7 e = .unmet ↔ deficient check_f48c7f0b6012_7 e :=
  gap_iff check_f48c7f0b6012_7 e
example : tests check_f48c7f0b6012_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十四条（节选）　预算草案正式文本应当包括本级预算草案和关于预算草案的报告、本级部门预算收支表及其他必要的资料。
明确事项核对
-/
def check_b0a200cd1d0b_14 : Rule := ⟨"预算草案正式文本", .specify, none, "包括", "本级预算草案和关于预算草案的报告、本级部门预算收支表及其他必要的资料", []⟩
theorem rule_b0a200cd1d0b_14 (e : Evidence) :
    review check_b0a200cd1d0b_14 e = .unmet ↔ deficient check_b0a200cd1d0b_14 e :=
  gap_iff check_b0a200cd1d0b_14 e
example : tests check_b0a200cd1d0b_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
