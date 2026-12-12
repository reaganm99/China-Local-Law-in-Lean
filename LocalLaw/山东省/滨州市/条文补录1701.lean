import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第四十一条（节选）　市、县（市、区）人民代表大会及其常务委员会应当加强对本行政区域内优化营商环境工作的监督。
加强工作
-/
def check_fa8180bf238a_41 : Rule := ⟨"市、县（市、区）人民代表大会及其常务委员会", .strengthen, "对本行政区域内优化营商环境工作的监督"⟩
theorem rule_fa8180bf238a_41 (e : Evidence) :
    review check_fa8180bf238a_41 e = .missing ↔ gap check_fa8180bf238a_41 e :=
  gap_iff check_fa8180bf238a_41 e
example : tests check_fa8180bf238a_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第十九条（节选）　市场监督管理部门应当加强日常监督管理，
加强工作
-/
def check_7656ce213235_19 : Rule := ⟨"市场监督管理部门", .strengthen, "日常监督管理"⟩
theorem rule_7656ce213235_19 (e : Evidence) :
    review check_7656ce213235_19 e = .missing ↔ gap check_7656ce213235_19 e :=
  gap_iff check_7656ce213235_19 e
example : tests check_7656ce213235_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十二条（节选）　市、有关县（市、区）人民政府应当加强冬枣种植区域的道路、水利、电力、燃气、通信、气象等基础设施建设。
加强工作
-/
def check_e613b7ffa3e3_32 : Rule := ⟨"市、有关县（市、区）人民政府", .strengthen, "冬枣种植区域的道路、水利、电力、燃气、通信、气象等基础设施建设"⟩
theorem rule_e613b7ffa3e3_32 (e : Evidence) :
    review check_e613b7ffa3e3_32 e = .missing ↔ gap check_e613b7ffa3e3_32 e :=
  gap_iff check_e613b7ffa3e3_32 e
example : tests check_e613b7ffa3e3_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第三十三条（节选）　公安、交通运输等部门应当加强交通出行文明行为宣传，
加强工作
-/
def check_381d90849260_33 : Rule := ⟨"公安、交通运输等部门", .strengthen, "交通出行文明行为宣传"⟩
theorem rule_381d90849260_33 (e : Evidence) :
    review check_381d90849260_33 e = .missing ↔ gap check_381d90849260_33 e :=
  gap_iff check_381d90849260_33 e
example : tests check_381d90849260_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第三十四条（节选）　卫生计生部门、医疗卫生机构应当加强文明行医、文明就医宣传，
加强工作
-/
def check_381d90849260_34 : Rule := ⟨"卫生计生部门、医疗卫生机构", .strengthen, "文明行医、文明就医宣传"⟩
theorem rule_381d90849260_34 (e : Evidence) :
    review check_381d90849260_34 e = .missing ↔ gap check_381d90849260_34 e :=
  gap_iff check_381d90849260_34 e
example : tests check_381d90849260_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第五条（节选）　市、沿海县（区）人民政府应当加强对海洋牧场发展的组织领导，
加强工作
-/
def check_32e6baa2528e_5 : Rule := ⟨"市、沿海县（区）人民政府", .strengthen, "对海洋牧场发展的组织领导"⟩
theorem rule_32e6baa2528e_5 (e : Evidence) :
    review check_32e6baa2528e_5 e = .missing ↔ gap check_32e6baa2528e_5 e :=
  gap_iff check_32e6baa2528e_5 e
example : tests check_32e6baa2528e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第二十条（节选）　市、沿海县（区）海洋发展和渔业主管部门应当加强海洋牧场管理信息化智能化建设，
加强工作
-/
def check_32e6baa2528e_20 : Rule := ⟨"市、沿海县（区）海洋发展和渔业主管部门", .strengthen, "海洋牧场管理信息化智能化建设"⟩
theorem rule_32e6baa2528e_20 (e : Evidence) :
    review check_32e6baa2528e_20 e = .missing ↔ gap check_32e6baa2528e_20 e :=
  gap_iff check_32e6baa2528e_20 e
example : tests check_32e6baa2528e_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
