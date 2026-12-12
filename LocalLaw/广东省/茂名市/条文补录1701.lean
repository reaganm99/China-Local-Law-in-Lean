import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第七条（节选）　市、区（县级市）人民政府及其有关部门应当加强化橘红保护宣传和普及工作。
加强工作
-/
def check_b07f33457eb2_7 : Rule := ⟨"市、区（县级市）人民政府及其有关部门", .strengthen, "化橘红保护宣传和普及工作"⟩
theorem rule_b07f33457eb2_7 (e : Evidence) :
    review check_b07f33457eb2_7 e = .missing ↔ gap check_b07f33457eb2_7 e :=
  gap_iff check_b07f33457eb2_7 e
example : tests check_b07f33457eb2_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第五条（节选）　市、区（县级市）人民政府应当加强对古荔枝树的保护管理工作的组织领导，
加强工作
-/
def check_d84363101a41_5 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "对古荔枝树的保护管理工作的组织领导"⟩
theorem rule_d84363101a41_5 (e : Evidence) :
    review check_d84363101a41_5 e = .missing ↔ gap check_d84363101a41_5 e :=
  gap_iff check_d84363101a41_5 e
example : tests check_d84363101a41_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第三十七条（节选）　农业农村、文化广电旅游体育等主管部门应当加强对荔枝农业文化遗产的保护与传承，
加强工作
-/
def check_d84363101a41_37 : Rule := ⟨"农业农村、文化广电旅游体育等主管部门", .strengthen, "对荔枝农业文化遗产的保护与传承"⟩
theorem rule_d84363101a41_37 (e : Evidence) :
    review check_d84363101a41_37 e = .missing ↔ gap check_d84363101a41_37 e :=
  gap_iff check_d84363101a41_37 e
example : tests check_d84363101a41_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第四条（节选）　市、区（县级市）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_7b314c82ae9d_4 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_7b314c82ae9d_4 (e : Evidence) :
    review check_7b314c82ae9d_4 e = .missing ↔ gap check_7b314c82ae9d_4 e :=
  gap_iff check_7b314c82ae9d_4 e
example : tests check_7b314c82ae9d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第九条（节选）　住房和城乡建设主管部门、消防救援机构应当加强对新业态经营场所设置的消防安全技术服务指导。
加强工作
-/
def check_070dc95d1ae0_9 : Rule := ⟨"住房和城乡建设主管部门、消防救援机构", .strengthen, "对新业态经营场所设置的消防安全技术服务指导"⟩
theorem rule_070dc95d1ae0_9 (e : Evidence) :
    review check_070dc95d1ae0_9 e = .missing ↔ gap check_070dc95d1ae0_9 e :=
  gap_iff check_070dc95d1ae0_9 e
example : tests check_070dc95d1ae0_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第四十六条（节选）　镇人民政府应当加强村民建房的质量安全监督管理，
加强工作
-/
def check_666a5303770d_46 : Rule := ⟨"镇人民政府", .strengthen, "村民建房的质量安全监督管理"⟩
theorem rule_666a5303770d_46 (e : Evidence) :
    review check_666a5303770d_46 e = .missing ↔ gap check_666a5303770d_46 e :=
  gap_iff check_666a5303770d_46 e
example : tests check_666a5303770d_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第十二条（节选）　市、区（县级市）人民政府应当加强森林防火联防巡护工作，
加强工作
-/
def check_5b644322a57e_12 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "森林防火联防巡护工作"⟩
theorem rule_5b644322a57e_12 (e : Evidence) :
    review check_5b644322a57e_12 e = .missing ↔ gap check_5b644322a57e_12 e :=
  gap_iff check_5b644322a57e_12 e
example : tests check_5b644322a57e_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第四条（节选）　市、区（县级市）人民政府应当加强对气象灾害防御工作的组织、领导和协调，
加强工作
-/
def check_ed55f0012df8_4 : Rule := ⟨"市、区（县级市）人民政府", .strengthen, "对气象灾害防御工作的组织、领导和协调"⟩
theorem rule_ed55f0012df8_4 (e : Evidence) :
    review check_ed55f0012df8_4 e = .missing ↔ gap check_ed55f0012df8_4 e :=
  gap_iff check_ed55f0012df8_4 e
example : tests check_ed55f0012df8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十四条（节选）　市、区（县级市）气象主管机构应当加强对气象设施和气象探测环境保护的日常巡查和监督检查。
加强工作
-/
def check_ed55f0012df8_14 : Rule := ⟨"市、区（县级市）气象主管机构", .strengthen, "对气象设施和气象探测环境保护的日常巡查和监督检查"⟩
theorem rule_ed55f0012df8_14 (e : Evidence) :
    review check_ed55f0012df8_14 e = .missing ↔ gap check_ed55f0012df8_14 e :=
  gap_iff check_ed55f0012df8_14 e
example : tests check_ed55f0012df8_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十三条（节选）　市、区（县级市）人民政府应当组织气象、应急管理等有关部门健全气象灾害有关的信息共享机制。
组织活动
-/
def check_ed55f0012df8_23 : Rule := ⟨"市、区（县级市）人民政府", .organize, "气象、应急管理等有关部门健全气象灾害有关的信息共享机制"⟩
theorem rule_ed55f0012df8_23 (e : Evidence) :
    review check_ed55f0012df8_23 e = .missing ↔ gap check_ed55f0012df8_23 e :=
  gap_iff check_ed55f0012df8_23 e
example : tests check_ed55f0012df8_23 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十九条（节选）　区（县级市）农业农村、生态环境、自然资源主管部门应当加强对村庄集中养殖工作的指导。
加强工作
-/
def check_4f70fd66c3ac_19 : Rule := ⟨"区（县级市）农业农村、生态环境、自然资源主管部门", .strengthen, "对村庄集中养殖工作的指导"⟩
theorem rule_4f70fd66c3ac_19 (e : Evidence) :
    review check_4f70fd66c3ac_19 e = .missing ↔ gap check_4f70fd66c3ac_19 e :=
  gap_iff check_4f70fd66c3ac_19 e
example : tests check_4f70fd66c3ac_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
