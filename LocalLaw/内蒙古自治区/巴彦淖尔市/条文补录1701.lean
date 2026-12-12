import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第六条（节选）　市、旗县区人民政府应当加强流域生态保护工作，
加强工作
-/
def check_48e279dddc45_6 : Rule := ⟨"市、旗县区人民政府", .strengthen, "流域生态保护工作"⟩
theorem rule_48e279dddc45_6 (e : Evidence) :
    review check_48e279dddc45_6 e = .missing ↔ gap check_48e279dddc45_6 e :=
  gap_iff check_48e279dddc45_6 e
example : tests check_48e279dddc45_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第二十五条（节选）　旗县区人民政府应当组织开展本行政区域内河湖、沟渠、水库清淤疏浚工作，
组织开展活动
-/
def check_48e279dddc45_25 : Rule := ⟨"旗县区人民政府", .organizeConduct, "本行政区域内河湖、沟渠、水库清淤疏浚工作"⟩
theorem rule_48e279dddc45_25 (e : Evidence) :
    review check_48e279dddc45_25 e = .missing ↔ gap check_48e279dddc45_25 e :=
  gap_iff check_48e279dddc45_25 e
example : tests check_48e279dddc45_25 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第三十六条（节选）　市、旗县区人民政府应当组织实施城乡老旧供水设施和管网改造，
组织实施事项
-/
def check_48e279dddc45_36 : Rule := ⟨"市、旗县区人民政府", .organizeImplement, "城乡老旧供水设施和管网改造"⟩
theorem rule_48e279dddc45_36 (e : Evidence) :
    review check_48e279dddc45_36 e = .missing ↔ gap check_48e279dddc45_36 e :=
  gap_iff check_48e279dddc45_36 e
example : tests check_48e279dddc45_36 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第四十七条（节选）　市、旗县区人民政府应当加强乌梁素海流域水污染综合治理，
加强工作
-/
def check_48e279dddc45_47 : Rule := ⟨"市、旗县区人民政府", .strengthen, "乌梁素海流域水污染综合治理"⟩
theorem rule_48e279dddc45_47 (e : Evidence) :
    review check_48e279dddc45_47 e = .missing ↔ gap check_48e279dddc45_47 e :=
  gap_iff check_48e279dddc45_47 e
example : tests check_48e279dddc45_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第四条（节选）　市、旗县区人民政府应当加强对农田灌溉用水管理工作的领导，
加强工作
-/
def check_9230279037de_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对农田灌溉用水管理工作的领导"⟩
theorem rule_9230279037de_4 (e : Evidence) :
    review check_9230279037de_4 e = .missing ↔ gap check_9230279037de_4 e :=
  gap_iff check_9230279037de_4 e
example : tests check_9230279037de_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第十七条（节选）　市、旗县区人民政府应当加强供用水精准计量管控，
加强工作
-/
def check_9230279037de_17 : Rule := ⟨"市、旗县区人民政府", .strengthen, "供用水精准计量管控"⟩
theorem rule_9230279037de_17 (e : Evidence) :
    review check_9230279037de_17 e = .missing ↔ gap check_9230279037de_17 e :=
  gap_iff check_9230279037de_17 e
example : tests check_9230279037de_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第十八条（节选）　市、旗县区人民政府水行政主管部门、市场监督管理部门应当加强农田灌溉用水计量监测工作的监管，
加强工作
-/
def check_9230279037de_18 : Rule := ⟨"市、旗县区人民政府水行政主管部门、市场监督管理部门", .strengthen, "农田灌溉用水计量监测工作的监管"⟩
theorem rule_9230279037de_18 (e : Evidence) :
    review check_9230279037de_18 e = .missing ↔ gap check_9230279037de_18 e :=
  gap_iff check_9230279037de_18 e
example : tests check_9230279037de_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第二十五条（节选）　市、旗县区人民政府及其有关部门应当加强农田灌溉水源的保护，
加强工作
-/
def check_9230279037de_25 : Rule := ⟨"市、旗县区人民政府及其有关部门", .strengthen, "农田灌溉水源的保护"⟩
theorem rule_9230279037de_25 (e : Evidence) :
    review check_9230279037de_25 e = .missing ↔ gap check_9230279037de_25 e :=
  gap_iff check_9230279037de_25 e
example : tests check_9230279037de_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第四条（节选）　市、旗县区人民政府应当加强对农药污染防治监督管理工作的组织领导，
加强工作
-/
def check_96e963d41a3b_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对农药污染防治监督管理工作的组织领导"⟩
theorem rule_96e963d41a3b_4 (e : Evidence) :
    review check_96e963d41a3b_4 e = .missing ↔ gap check_96e963d41a3b_4 e :=
  gap_iff check_96e963d41a3b_4 e
example : tests check_96e963d41a3b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第四条（节选）　市、旗县区人民政府应当加强对养犬管理工作的组织领导，
加强工作
-/
def check_dd0c30e2b8cb_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对养犬管理工作的组织领导"⟩
theorem rule_dd0c30e2b8cb_4 (e : Evidence) :
    review check_dd0c30e2b8cb_4 e = .missing ↔ gap check_dd0c30e2b8cb_4 e :=
  gap_iff check_dd0c30e2b8cb_4 e
example : tests check_dd0c30e2b8cb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第四条（节选）　市、旗县区人民政府应当加强对本行政区域内城市客运交通管理工作的组织领导，
加强工作
-/
def check_b15b544c0e05_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对本行政区域内城市客运交通管理工作的组织领导"⟩
theorem rule_b15b544c0e05_4 (e : Evidence) :
    review check_b15b544c0e05_4 e = .missing ↔ gap check_b15b544c0e05_4 e :=
  gap_iff check_b15b544c0e05_4 e
example : tests check_b15b544c0e05_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
