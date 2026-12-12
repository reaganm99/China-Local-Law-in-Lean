import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第三条（节选）　县（市、区）人民政府应当制定乡村清洁工作的实施计划和具体措施，
制定文件
-/
def check_c0b764f00d2f_3 : Rule := ⟨.formulate, "县（市、区）人民政府", "乡村清洁工作的实施计划和具体措施"⟩
theorem rule_c0b764f00d2f_3 (e : Evidence) :
    review check_c0b764f00d2f_3 e = .missing ↔ gap check_c0b764f00d2f_3 e :=
  gap_iff check_c0b764f00d2f_3 e
example : tests check_c0b764f00d2f_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第四十一条（节选）　市人民代表大会常务委员会应当编制年度立法计划，
编制文件
-/
def check_75fba41cc3e6_41 : Rule := ⟨.compile, "市人民代表大会常务委员会", "年度立法计划"⟩
theorem rule_75fba41cc3e6_41 (e : Evidence) :
    review check_75fba41cc3e6_41 e = .missing ↔ gap check_75fba41cc3e6_41 e :=
  gap_iff check_75fba41cc3e6_41 e
example : tests check_75fba41cc3e6_41 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《邵阳市农村集中式饮用水安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
原文节选
第二条（节选）　市、县（市、区）人民政府应当将农村集中式饮用水供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8f59b241da07_2 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "农村集中式饮用水供水事业"⟩
theorem rule_8f59b241da07_2 (e : Evidence) :
    review check_8f59b241da07_2 e = .missing ↔ gap check_8f59b241da07_2 e :=
  gap_iff check_8f59b241da07_2 e
example : tests check_8f59b241da07_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市农村集中式饮用水安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
原文节选
第九条（节选）　县（市、区）人民政府、乡（镇）人民政府、街道办事处应当制定农村饮用水安全突发事件和安全保障应急预案，
制定文件
-/
def check_8f59b241da07_9 : Rule := ⟨.formulate, "县（市、区）人民政府、乡（镇）人民政府、街道办事处", "农村饮用水安全突发事件和安全保障应急预案"⟩
theorem rule_8f59b241da07_9 (e : Evidence) :
    review check_8f59b241da07_9 e = .missing ↔ gap check_8f59b241da07_9 e :=
  gap_iff check_8f59b241da07_9 e
example : tests check_8f59b241da07_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第三条（节选）　市、县（市、区）人民政府应当将地方特色食品传承与发展工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_94c339873187_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "地方特色食品传承与发展工作"⟩
theorem rule_94c339873187_3 (e : Evidence) :
    review check_94c339873187_3 e = .missing ↔ gap check_94c339873187_3 e :=
  gap_iff check_94c339873187_3 e
example : tests check_94c339873187_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立污染环境监测网和信息共享机制，
建立或设立事项
-/
def check_a75f9036b285_22 : Rule := ⟨.establish, "市、县（市、区）人民政府", "污染环境监测网和信息共享机制"⟩
theorem rule_a75f9036b285_22 (e : Evidence) :
    review check_a75f9036b285_22 e = .missing ↔ gap check_a75f9036b285_22 e :=
  gap_iff check_a75f9036b285_22 e
example : tests check_a75f9036b285_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立健全邵阳好人、道德模范、见义勇为人员等先进人物的举荐、评选、表彰、礼遇、帮扶等机制。
建立与健全事项
-/
def check_e495f8387536_24 : Rule := ⟨.both, "市、县（市、区）人民政府", "邵阳好人、道德模范、见义勇为人员等先进人物的举荐、评选、表彰、礼遇、帮扶等机制"⟩
theorem rule_e495f8387536_24 (e : Evidence) :
    review check_e495f8387536_24 e = .missing ↔ gap check_e495f8387536_24 e :=
  gap_iff check_e495f8387536_24 e
example : tests check_e495f8387536_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第三十条（节选）　市、县（市、区）人民政府农业农村主管部门应当建立农村宅基地统计调查制度，
建立或设立事项
-/
def check_d61771679628_30 : Rule := ⟨.establish, "市、县（市、区）人民政府农业农村主管部门", "农村宅基地统计调查制度"⟩
theorem rule_d61771679628_30 (e : Evidence) :
    review check_d61771679628_30 e = .missing ↔ gap check_d61771679628_30 e :=
  gap_iff check_d61771679628_30 e
example : tests check_d61771679628_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十九条（节选）　市、县（市、区）人民政府水行政主管部门应当将生态水量纳入年度水量调度计划，
纳入或列入事项
-/
def check_35b2af2797c6_19 : Rule := ⟨.includeIn "年度水量调度计划", "市、县（市、区）人民政府水行政主管部门", "生态水量"⟩
theorem rule_35b2af2797c6_19 (e : Evidence) :
    review check_35b2af2797c6_19 e = .missing ↔ gap check_35b2af2797c6_19 e :=
  gap_iff check_35b2af2797c6_19 e
example : tests check_35b2af2797c6_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第五条（节选）　邵水流域县级以上人民政府应当将邵水保护所需经费纳入本级财政预算；
纳入或列入事项
-/
def check_324d4842daa0_5 : Rule := ⟨.includeIn "本级财政预算", "邵水流域县级以上人民政府", "邵水保护所需经费"⟩
theorem rule_324d4842daa0_5 (e : Evidence) :
    review check_324d4842daa0_5 e = .missing ↔ gap check_324d4842daa0_5 e :=
  gap_iff check_324d4842daa0_5 e
example : tests check_324d4842daa0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第十四条（节选）　邵水流域县级以上人民政府水行政、生态环境等主管部门应当建立健全水资源、水环境、城镇供水监测网络，
建立与健全事项
-/
def check_324d4842daa0_14 : Rule := ⟨.both, "邵水流域县级以上人民政府水行政、生态环境等主管部门", "水资源、水环境、城镇供水监测网络"⟩
theorem rule_324d4842daa0_14 (e : Evidence) :
    review check_324d4842daa0_14 e = .missing ↔ gap check_324d4842daa0_14 e :=
  gap_iff check_324d4842daa0_14 e
example : tests check_324d4842daa0_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
