import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第三十五条（节选）　市、县（区）人民政府住房和城乡建设行政主管部门应当加强信息化建设，
加强工作
-/
def check_28d1f0f418bf_35 : Rule := ⟨"市、县（区）人民政府住房和城乡建设行政主管部门", .strengthen, "信息化建设"⟩
theorem rule_28d1f0f418bf_35 (e : Evidence) :
    review check_28d1f0f418bf_35 e = .missing ↔ gap check_28d1f0f418bf_35 e :=
  gap_iff check_28d1f0f418bf_35 e
example : tests check_28d1f0f418bf_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第五条（节选）　市、县（区）人民政府应当加强生态环境宣传和普及工作，
加强工作
-/
def check_e7df511470a1_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "生态环境宣传和普及工作"⟩
theorem rule_e7df511470a1_5 (e : Evidence) :
    review check_e7df511470a1_5 e = .missing ↔ gap check_e7df511470a1_5 e :=
  gap_iff check_e7df511470a1_5 e
example : tests check_e7df511470a1_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十三条（节选）　市、县（区）人民政府城市管理执法主管部门应当加强道路、广场、停车场和其他公共场所的清扫保洁管理，
加强工作
-/
def check_e7df511470a1_23 : Rule := ⟨"市、县（区）人民政府城市管理执法主管部门", .strengthen, "道路、广场、停车场和其他公共场所的清扫保洁管理"⟩
theorem rule_e7df511470a1_23 (e : Evidence) :
    review check_e7df511470a1_23 e = .missing ↔ gap check_e7df511470a1_23 e :=
  gap_iff check_e7df511470a1_23 e
example : tests check_e7df511470a1_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十一条（节选）　市、县（区）人民政府农业农村、市场监督管理部门应当加强富硒农产品质量监管，
加强工作
-/
def check_ae9c86965c4f_11 : Rule := ⟨"市、县（区）人民政府农业农村、市场监督管理部门", .strengthen, "富硒农产品质量监管"⟩
theorem rule_ae9c86965c4f_11 (e : Evidence) :
    review check_ae9c86965c4f_11 e = .missing ↔ gap check_ae9c86965c4f_11 e :=
  gap_iff check_ae9c86965c4f_11 e
example : tests check_ae9c86965c4f_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第十八条（节选）　市、县（区）人民政府应当加强城乡生活垃圾、建筑垃圾、医疗垃圾的收集、运输管理和处置设施建设，
加强工作
-/
def check_3ae52e018cc5_18 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城乡生活垃圾、建筑垃圾、医疗垃圾的收集、运输管理和处置设施建设"⟩
theorem rule_3ae52e018cc5_18 (e : Evidence) :
    review check_3ae52e018cc5_18 e = .missing ↔ gap check_3ae52e018cc5_18 e :=
  gap_iff check_3ae52e018cc5_18 e
example : tests check_3ae52e018cc5_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第二十七条（节选）　公安机关交通管理部门应当加强道路执法，
加强工作
-/
def check_6d4f4192b9b5_27 : Rule := ⟨"公安机关交通管理部门", .strengthen, "道路执法"⟩
theorem rule_6d4f4192b9b5_27 (e : Evidence) :
    review check_6d4f4192b9b5_27 e = .missing ↔ gap check_6d4f4192b9b5_27 e :=
  gap_iff check_6d4f4192b9b5_27 e
example : tests check_6d4f4192b9b5_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十四条（节选）　市、县（区）人民政府应当加强对与非物质文化遗产相关的动物、植物和矿产资源等天然原材料的保护。
加强工作
-/
def check_3fc70492ab2d_14 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对与非物质文化遗产相关的动物、植物和矿产资源等天然原材料的保护"⟩
theorem rule_3fc70492ab2d_14 (e : Evidence) :
    review check_3fc70492ab2d_14 e = .missing ↔ gap check_3fc70492ab2d_14 e :=
  gap_iff check_3fc70492ab2d_14 e
example : tests check_3fc70492ab2d_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
