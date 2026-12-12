import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第十三条（节选）　市、黄骅市人民政府及其有关部门应当加强南大港湿地污染防治，
加强工作
-/
def check_cfa38e4c2242_13 : Rule := ⟨"市、黄骅市人民政府及其有关部门", .strengthen, "南大港湿地污染防治"⟩
theorem rule_cfa38e4c2242_13 (e : Evidence) :
    review check_cfa38e4c2242_13 e = .missing ↔ gap check_cfa38e4c2242_13 e :=
  gap_iff check_cfa38e4c2242_13 e
example : tests check_cfa38e4c2242_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第二十条（节选）　市、县级人民政府应当加强地下水水源保护，
加强工作
-/
def check_f5e44d2c5062_20 : Rule := ⟨"市、县级人民政府", .strengthen, "地下水水源保护"⟩
theorem rule_f5e44d2c5062_20 (e : Evidence) :
    review check_f5e44d2c5062_20 e = .missing ↔ gap check_f5e44d2c5062_20 e :=
  gap_iff check_f5e44d2c5062_20 e
example : tests check_f5e44d2c5062_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强城市水系建设，
加强工作
-/
def check_aa8f62a46f6d_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市水系建设"⟩
theorem rule_aa8f62a46f6d_14 (e : Evidence) :
    review check_aa8f62a46f6d_14 e = .missing ↔ gap check_aa8f62a46f6d_14 e :=
  gap_iff check_aa8f62a46f6d_14 e
example : tests check_aa8f62a46f6d_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强对城市绿地系统规划、城市绿线划定以及实施情况的监督检查。
加强工作
-/
def check_aa8f62a46f6d_29 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市绿地系统规划、城市绿线划定以及实施情况的监督检查"⟩
theorem rule_aa8f62a46f6d_29 (e : Evidence) :
    review check_aa8f62a46f6d_29 e = .missing ↔ gap check_aa8f62a46f6d_29 e :=
  gap_iff check_aa8f62a46f6d_29 e
example : tests check_aa8f62a46f6d_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二十六条（节选）　市人民政府及大运河沿线县（市、区）人民政府应当加强大运河及其支流的全域管理和河道综合整治。
加强工作
-/
def check_123e0dc55969_26 : Rule := ⟨"市人民政府及大运河沿线县（市、区）人民政府", .strengthen, "大运河及其支流的全域管理和河道综合整治"⟩
theorem rule_123e0dc55969_26 (e : Evidence) :
    review check_123e0dc55969_26 e = .missing ↔ gap check_123e0dc55969_26 e :=
  gap_iff check_123e0dc55969_26 e
example : tests check_123e0dc55969_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第三条（节选）　设区的市、县级人民政府应当加强对电梯安全管理工作的领导，
加强工作
-/
def check_729e86370a9c_3 : Rule := ⟨"设区的市、县级人民政府", .strengthen, "对电梯安全管理工作的领导"⟩
theorem rule_729e86370a9c_3 (e : Evidence) :
    review check_729e86370a9c_3 e = .missing ↔ gap check_729e86370a9c_3 e :=
  gap_iff check_729e86370a9c_3 e
example : tests check_729e86370a9c_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
