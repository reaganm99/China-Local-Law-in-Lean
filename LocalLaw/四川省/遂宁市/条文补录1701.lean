import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第十九条（节选）　市、县（区）人民政府和市人民政府派出机构应当加强建筑垃圾消纳场所和中转场所的建设和管理。
加强工作
-/
def check_7a4e2b8569ae_19 : Rule := ⟨"市、县（区）人民政府和市人民政府派出机构", .strengthen, "建筑垃圾消纳场所和中转场所的建设和管理"⟩
theorem rule_7a4e2b8569ae_19 (e : Evidence) :
    review check_7a4e2b8569ae_19 e = .missing ↔ gap check_7a4e2b8569ae_19 e :=
  gap_iff check_7a4e2b8569ae_19 e
example : tests check_7a4e2b8569ae_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二十五条（节选）　市、县（区）人民政府应当加强城市公共空间规划，
加强工作
-/
def check_7a4e2b8569ae_25 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市公共空间规划"⟩
theorem rule_7a4e2b8569ae_25 (e : Evidence) :
    review check_7a4e2b8569ae_25 e = .missing ↔ gap check_7a4e2b8569ae_25 e :=
  gap_iff check_7a4e2b8569ae_25 e
example : tests check_7a4e2b8569ae_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强对集中式饮用水原水输送管道的管理，
加强工作
-/
def check_8b097fe53623_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对集中式饮用水原水输送管道的管理"⟩
theorem rule_8b097fe53623_14 (e : Evidence) :
    review check_8b097fe53623_14 e = .missing ↔ gap check_8b097fe53623_14 e :=
  gap_iff check_8b097fe53623_14 e
example : tests check_8b097fe53623_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十六条（节选）　市、县（市、区）人民政府水行政主管部门应当加强水资源管理，
加强工作
-/
def check_8b097fe53623_16 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .strengthen, "水资源管理"⟩
theorem rule_8b097fe53623_16 (e : Evidence) :
    review check_8b097fe53623_16 e = .missing ↔ gap check_8b097fe53623_16 e :=
  gap_iff check_8b097fe53623_16 e
example : tests check_8b097fe53623_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
