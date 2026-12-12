import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第十条（节选）　机关、事业单位、人民团体、国有企业应当加强公务活动用餐管理，
加强工作
-/
def check_4bab1cb1801d_10 : Rule := ⟨"机关、事业单位、人民团体、国有企业", .strengthen, "公务活动用餐管理"⟩
theorem rule_4bab1cb1801d_10 (e : Evidence) :
    review check_4bab1cb1801d_10 e = .missing ↔ gap check_4bab1cb1801d_10 e :=
  gap_iff check_4bab1cb1801d_10 e
example : tests check_4bab1cb1801d_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第十五条（节选）　旅行社及其从业人员应当加强对旅游者反餐饮浪费的宣传引导，
加强工作
-/
def check_4bab1cb1801d_15 : Rule := ⟨"旅行社及其从业人员", .strengthen, "对旅游者反餐饮浪费的宣传引导"⟩
theorem rule_4bab1cb1801d_15 (e : Evidence) :
    review check_4bab1cb1801d_15 e = .missing ↔ gap check_4bab1cb1801d_15 e :=
  gap_iff check_4bab1cb1801d_15 e
example : tests check_4bab1cb1801d_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强寒区试车产业服务能力建设。
加强工作
-/
def check_886aef6abb1e_15 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "寒区试车产业服务能力建设"⟩
theorem rule_886aef6abb1e_15 (e : Evidence) :
    review check_886aef6abb1e_15 e = .missing ↔ gap check_886aef6abb1e_15 e :=
  gap_iff check_886aef6abb1e_15 e
example : tests check_886aef6abb1e_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强寒区试车产业诚信体系建设，
加强工作
-/
def check_886aef6abb1e_26 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "寒区试车产业诚信体系建设"⟩
theorem rule_886aef6abb1e_26 (e : Evidence) :
    review check_886aef6abb1e_26 e = .missing ↔ gap check_886aef6abb1e_26 e :=
  gap_iff check_886aef6abb1e_26 e
example : tests check_886aef6abb1e_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强市容和环境卫生法规和科学知识的宣传教育，
加强工作
-/
def check_0667f4dd3dec_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "市容和环境卫生法规和科学知识的宣传教育"⟩
theorem rule_0667f4dd3dec_6 (e : Evidence) :
    review check_0667f4dd3dec_6 e = .missing ↔ gap check_0667f4dd3dec_6 e :=
  gap_iff check_0667f4dd3dec_6 e
example : tests check_0667f4dd3dec_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
