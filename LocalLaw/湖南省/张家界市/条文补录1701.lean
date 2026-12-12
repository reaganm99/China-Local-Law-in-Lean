import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强对古树名木保护工作的宣传教育，
加强工作
-/
def check_2a9fef91f002_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对古树名木保护工作的宣传教育"⟩
theorem rule_2a9fef91f002_6 (e : Evidence) :
    review check_2a9fef91f002_6 e = .missing ↔ gap check_2a9fef91f002_6 e :=
  gap_iff check_2a9fef91f002_6 e
example : tests check_2a9fef91f002_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第七条（节选）　市、县（区）人民政府应当组织自然资源和规划、城市管理等相关部门编制户外广告和招牌设置专项规划。
组织活动
-/
def check_e14654e20914_7 : Rule := ⟨"市、县（区）人民政府", .organize, "自然资源和规划、城市管理等相关部门编制户外广告和招牌设置专项规划"⟩
theorem rule_e14654e20914_7 (e : Evidence) :
    review check_e14654e20914_7 e = .missing ↔ gap check_e14654e20914_7 e :=
  gap_iff check_e14654e20914_7 e
example : tests check_e14654e20914_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第四十二条（节选）　工会、共青团、妇联等群团组织应当组织开展具有群体特色、地方特色的文明行为促进活动。
组织开展活动
-/
def check_6ec67b33b8f9_42 : Rule := ⟨"工会、共青团、妇联等群团组织", .organizeConduct, "具有群体特色、地方特色的文明行为促进活动"⟩
theorem rule_6ec67b33b8f9_42 (e : Evidence) :
    review check_6ec67b33b8f9_42 e = .missing ↔ gap check_6ec67b33b8f9_42 e :=
  gap_iff check_6ec67b33b8f9_42 e
example : tests check_6ec67b33b8f9_42 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强旅游停车设施的规划建设，
加强工作
-/
def check_ccf69c6c2aaf_26 : Rule := ⟨"市、县（区）人民政府", .strengthen, "旅游停车设施的规划建设"⟩
theorem rule_ccf69c6c2aaf_26 (e : Evidence) :
    review check_ccf69c6c2aaf_26 e = .missing ↔ gap check_ccf69c6c2aaf_26 e :=
  gap_iff check_ccf69c6c2aaf_26 e
example : tests check_ccf69c6c2aaf_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第二十八条（节选）　旅游场所及其周边停车场管理单位应当加强适时车辆流量预警预判，
加强工作
-/
def check_ccf69c6c2aaf_28 : Rule := ⟨"旅游场所及其周边停车场管理单位", .strengthen, "适时车辆流量预警预判"⟩
theorem rule_ccf69c6c2aaf_28 (e : Evidence) :
    review check_ccf69c6c2aaf_28 e = .missing ↔ gap check_ccf69c6c2aaf_28 e :=
  gap_iff check_ccf69c6c2aaf_28 e
example : tests check_ccf69c6c2aaf_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
