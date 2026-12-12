import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第三十二条（节选）　市、区人民政府应当加强对古树名木的保护，
加强工作
-/
def check_6327cbbf263b_32 : Rule := ⟨"市、区人民政府", .strengthen, "对古树名木的保护"⟩
theorem rule_6327cbbf263b_32 (e : Evidence) :
    review check_6327cbbf263b_32 e = .missing ↔ gap check_6327cbbf263b_32 e :=
  gap_iff check_6327cbbf263b_32 e
example : tests check_6327cbbf263b_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门、保护区管理机构应当组织做好保护区的保护、管理和合理开发利用等宣传工作。
组织活动
-/
def check_6c24c17b7428_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、保护区管理机构", .organize, "做好保护区的保护、管理和合理开发利用等宣传工作"⟩
theorem rule_6c24c17b7428_7 (e : Evidence) :
    review check_6c24c17b7428_7 e = .missing ↔ gap check_6c24c17b7428_7 e :=
  gap_iff check_6c24c17b7428_7 e
example : tests check_6c24c17b7428_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第九条（节选）　市人民政府以及保护区所在地县(市、区)人民政府应当加强对保护区的领导，
加强工作
-/
def check_6c24c17b7428_9 : Rule := ⟨"市人民政府以及保护区所在地县(市、区)人民政府", .strengthen, "对保护区的领导"⟩
theorem rule_6c24c17b7428_9 (e : Evidence) :
    review check_6c24c17b7428_9 e = .missing ↔ gap check_6c24c17b7428_9 e :=
  gap_iff check_6c24c17b7428_9 e
example : tests check_6c24c17b7428_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第四十三条（节选）　市人民代表大会常务委员会应当加强基层立法联系点建设，
加强工作
-/
def check_0cdb35d78054_43 : Rule := ⟨"市人民代表大会常务委员会", .strengthen, "基层立法联系点建设"⟩
theorem rule_0cdb35d78054_43 (e : Evidence) :
    review check_0cdb35d78054_43 e = .missing ↔ gap check_0cdb35d78054_43 e :=
  gap_iff check_0cdb35d78054_43 e
example : tests check_0cdb35d78054_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对地下管线管理工作的组织领导，
加强工作
-/
def check_3e4fb5724ef6_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对地下管线管理工作的组织领导"⟩
theorem rule_3e4fb5724ef6_4 (e : Evidence) :
    review check_3e4fb5724ef6_4 e = .missing ↔ gap check_3e4fb5724ef6_4 e :=
  gap_iff check_3e4fb5724ef6_4 e
example : tests check_3e4fb5724ef6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强交通、通信、环保、公共文化和卫生、无障碍等设施的规划、建设、维护和管理，
加强工作
-/
def check_b11a3c6d4e53_21 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "交通、通信、环保、公共文化和卫生、无障碍等设施的规划、建设、维护和管理"⟩
theorem rule_b11a3c6d4e53_21 (e : Evidence) :
    review check_b11a3c6d4e53_21 e = .missing ↔ gap check_b11a3c6d4e53_21 e :=
  gap_iff check_b11a3c6d4e53_21 e
example : tests check_b11a3c6d4e53_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
