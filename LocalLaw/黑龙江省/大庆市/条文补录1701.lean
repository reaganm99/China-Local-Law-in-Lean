import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十八条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_11d725c005da_98 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_11d725c005da_98 (e : Evidence) :
    review check_11d725c005da_98 e = .missing ↔ gap check_11d725c005da_98 e :=
  gap_iff check_11d725c005da_98 e
example : tests check_11d725c005da_98 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二十条（节选）　市、县（区）人民政府应当组织住房和城乡建设、发展和改革、生态环境、水行政等有关部门依法编制本行政区域的城镇排水与污水处理设施建设相关规划，
组织活动
-/
def check_f29a83a2fd30_20 : Rule := ⟨"市、县（区）人民政府", .organize, "住房和城乡建设、发展和改革、生态环境、水行政等有关部门依法编制本行政区域的城镇排水与污水处理设施建设相关规划"⟩
theorem rule_f29a83a2fd30_20 (e : Evidence) :
    review check_f29a83a2fd30_20 e = .missing ↔ gap check_f29a83a2fd30_20 e :=
  gap_iff check_f29a83a2fd30_20 e
example : tests check_f29a83a2fd30_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二十六条（节选）　市、县（区）人民政府及其有关主管部门应当加强安肇新河流域内的农村生活污水、生活垃圾处理设施建设，
加强工作
-/
def check_f29a83a2fd30_26 : Rule := ⟨"市、县（区）人民政府及其有关主管部门", .strengthen, "安肇新河流域内的农村生活污水、生活垃圾处理设施建设"⟩
theorem rule_f29a83a2fd30_26 (e : Evidence) :
    review check_f29a83a2fd30_26 e = .missing ↔ gap check_f29a83a2fd30_26 e :=
  gap_iff check_f29a83a2fd30_26 e
example : tests check_f29a83a2fd30_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第三条（节选）　市、县（区）人民政府应当加强对数据工作的领导，
加强工作
-/
def check_b7eb3b047e78_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对数据工作的领导"⟩
theorem rule_b7eb3b047e78_3 (e : Evidence) :
    review check_b7eb3b047e78_3 e = .missing ↔ gap check_b7eb3b047e78_3 e :=
  gap_iff check_b7eb3b047e78_3 e
example : tests check_b7eb3b047e78_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第三条（节选）　市、县（区）人民政府应当加强对查处道路非法客运工作的组织领导，
加强工作
-/
def check_5c099da75f33_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对查处道路非法客运工作的组织领导"⟩
theorem rule_5c099da75f33_3 (e : Evidence) :
    review check_5c099da75f33_3 e = .missing ↔ gap check_5c099da75f33_3 e :=
  gap_iff check_5c099da75f33_3 e
example : tests check_5c099da75f33_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
