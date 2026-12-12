import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强培育新型农业经营主体，
加强工作
-/
def check_f1694e5fcd24_13 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "培育新型农业经营主体"⟩
theorem rule_f1694e5fcd24_13 (e : Evidence) :
    review check_f1694e5fcd24_13 e = .missing ↔ gap check_f1694e5fcd24_13 e :=
  gap_iff check_f1694e5fcd24_13 e
example : tests check_f1694e5fcd24_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_8c7b31f3f7b5_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_8c7b31f3f7b5_4 (e : Evidence) :
    review check_8c7b31f3f7b5_4 e = .missing ↔ gap check_8c7b31f3f7b5_4 e :=
  gap_iff check_8c7b31f3f7b5_4 e
example : tests check_8c7b31f3f7b5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对殡葬管理工作的组织领导，
加强工作
-/
def check_2015f1aeed8e_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对殡葬管理工作的组织领导"⟩
theorem rule_2015f1aeed8e_3 (e : Evidence) :
    review check_2015f1aeed8e_3 e = .missing ↔ gap check_2015f1aeed8e_3 e :=
  gap_iff check_2015f1aeed8e_3 e
example : tests check_2015f1aeed8e_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十六条（节选）　县（市、区）和乡镇人民政府应当加强水库库区农村生活污水处理设施建设，
加强工作
-/
def check_63b72d68c5c6_26 : Rule := ⟨"县（市、区）和乡镇人民政府", .strengthen, "水库库区农村生活污水处理设施建设"⟩
theorem rule_63b72d68c5c6_26 (e : Evidence) :
    review check_63b72d68c5c6_26 e = .missing ↔ gap check_63b72d68c5c6_26 e :=
  gap_iff check_63b72d68c5c6_26 e
example : tests check_63b72d68c5c6_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
