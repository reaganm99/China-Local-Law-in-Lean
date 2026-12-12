import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第八条（节选）　市、县级人民政府应当加强对有关行政管理部门落实历史文化名城保护规划的监督检查，
加强工作
-/
def check_44cd8f29d895_8 : Rule := ⟨"市、县级人民政府", .strengthen, "对有关行政管理部门落实历史文化名城保护规划的监督检查"⟩
theorem rule_44cd8f29d895_8 (e : Evidence) :
    review check_44cd8f29d895_8 e = .missing ↔ gap check_44cd8f29d895_8 e :=
  gap_iff check_44cd8f29d895_8 e
example : tests check_44cd8f29d895_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第九条（节选）　市、县级人民政府交通运输主管部门应当加强农村公路管理养护信息化建设，
加强工作
-/
def check_be816bd445be_9 : Rule := ⟨"市、县级人民政府交通运输主管部门", .strengthen, "农村公路管理养护信息化建设"⟩
theorem rule_be816bd445be_9 (e : Evidence) :
    review check_be816bd445be_9 e = .missing ↔ gap check_be816bd445be_9 e :=
  gap_iff check_be816bd445be_9 e
example : tests check_be816bd445be_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第七条（节选）　餐饮、烹饪等食品相关行业协会应当加强行业自律，
加强工作
-/
def check_ae4a7c487d4c_7 : Rule := ⟨"餐饮、烹饪等食品相关行业协会", .strengthen, "行业自律"⟩
theorem rule_ae4a7c487d4c_7 (e : Evidence) :
    review check_ae4a7c487d4c_7 e = .missing ↔ gap check_ae4a7c487d4c_7 e :=
  gap_iff check_ae4a7c487d4c_7 e
example : tests check_ae4a7c487d4c_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第十条（节选）　市、市辖区人民政府及其环境保护、水行政、教育等相关部门应当组织开展饮用水水源保护的宣传教育，
组织开展活动
-/
def check_45ea263bbe27_10 : Rule := ⟨"市、市辖区人民政府及其环境保护、水行政、教育等相关部门", .organizeConduct, "饮用水水源保护的宣传教育"⟩
theorem rule_45ea263bbe27_10 (e : Evidence) :
    review check_45ea263bbe27_10 e = .missing ↔ gap check_45ea263bbe27_10 e :=
  gap_iff check_45ea263bbe27_10 e
example : tests check_45ea263bbe27_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
