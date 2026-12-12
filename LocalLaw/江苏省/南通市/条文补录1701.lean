import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强优化营商环境工作的领导，
加强工作
-/
def check_2def7840c361_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "优化营商环境工作的领导"⟩
theorem rule_2def7840c361_4 (e : Evidence) :
    review check_2def7840c361_4 e = .missing ↔ gap check_2def7840c361_4 e :=
  gap_iff check_2def7840c361_4 e
example : tests check_2def7840c361_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强数字政府建设，
加强工作
-/
def check_2def7840c361_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "数字政府建设"⟩
theorem rule_2def7840c361_6 (e : Evidence) :
    review check_2def7840c361_6 e = .missing ↔ gap check_2def7840c361_6 e :=
  gap_iff check_2def7840c361_6 e
example : tests check_2def7840c361_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第九条（节选）　市、县（市、区）人民政府以及有关部门应当加强市场准入效能评估，
加强工作
-/
def check_2def7840c361_9 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", .strengthen, "市场准入效能评估"⟩
theorem rule_2def7840c361_9 (e : Evidence) :
    review check_2def7840c361_9 e = .missing ↔ gap check_2def7840c361_9 e :=
  gap_iff check_2def7840c361_9 e
example : tests check_2def7840c361_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当加强城市规划、建设和治理，
加强工作
-/
def check_2def7840c361_43 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市规划、建设和治理"⟩
theorem rule_2def7840c361_43 (e : Evidence) :
    review check_2def7840c361_43 e = .missing ↔ gap check_2def7840c361_43 e :=
  gap_iff check_2def7840c361_43 e
example : tests check_2def7840c361_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当加强基本公共服务供给，
加强工作
-/
def check_2def7840c361_44 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "基本公共服务供给"⟩
theorem rule_2def7840c361_44 (e : Evidence) :
    review check_2def7840c361_44 e = .missing ↔ gap check_2def7840c361_44 e :=
  gap_iff check_2def7840c361_44 e
example : tests check_2def7840c361_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五十四条（节选）　市、县（市、区）人民政府以及有关部门应当加强信用信息归集共享，
加强工作
-/
def check_2def7840c361_54 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", .strengthen, "信用信息归集共享"⟩
theorem rule_2def7840c361_54 (e : Evidence) :
    review check_2def7840c361_54 e = .missing ↔ gap check_2def7840c361_54 e :=
  gap_iff check_2def7840c361_54 e
example : tests check_2def7840c361_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第四条（节选）　市、县级人民政府应当加强对物业管理工作的组织领导，
加强工作
-/
def check_2af68e9d832a_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对物业管理工作的组织领导"⟩
theorem rule_2af68e9d832a_4 (e : Evidence) :
    review check_2af68e9d832a_4 e = .missing ↔ gap check_2af68e9d832a_4 e :=
  gap_iff check_2af68e9d832a_4 e
example : tests check_2af68e9d832a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第十七条（节选）　市、县级人民政府应当加强红色资源发掘，
加强工作
-/
def check_b5ae21e98051_17 : Rule := ⟨"市、县级人民政府", .strengthen, "红色资源发掘"⟩
theorem rule_b5ae21e98051_17 (e : Evidence) :
    review check_b5ae21e98051_17 e = .missing ↔ gap check_b5ae21e98051_17 e :=
  gap_iff check_b5ae21e98051_17 e
example : tests check_b5ae21e98051_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第十九条（节选）　崇川区人民政府应当加强寺街、西南营历史文化街区的保护和利用，
加强工作
-/
def check_b5ae21e98051_19 : Rule := ⟨"崇川区人民政府", .strengthen, "寺街、西南营历史文化街区的保护和利用"⟩
theorem rule_b5ae21e98051_19 (e : Evidence) :
    review check_b5ae21e98051_19 e = .missing ↔ gap check_b5ae21e98051_19 e :=
  gap_iff check_b5ae21e98051_19 e
example : tests check_b5ae21e98051_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第十五条（节选）　县级人民政府城市管理部门应当加强对装修垃圾集中收运的监督管理。
加强工作
-/
def check_3024b1473153_15 : Rule := ⟨"县级人民政府城市管理部门", .strengthen, "对装修垃圾集中收运的监督管理"⟩
theorem rule_3024b1473153_15 (e : Evidence) :
    review check_3024b1473153_15 e = .missing ↔ gap check_3024b1473153_15 e :=
  gap_iff check_3024b1473153_15 e
example : tests check_3024b1473153_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第二十七条（节选）　国家机关、人民团体、企业事业单位、社会组织应当开展文明单位创建活动，
开展活动
-/
def check_1aff33edb91e_27 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织", .conduct, "文明单位创建活动"⟩
theorem rule_1aff33edb91e_27 (e : Evidence) :
    review check_1aff33edb91e_27 e = .missing ↔ gap check_1aff33edb91e_27 e :=
  gap_iff check_1aff33edb91e_27 e
example : tests check_1aff33edb91e_27 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强市政、交通、文体、治安、环卫、公益广告等公共设施的规划、建设和管理，
加强工作
-/
def check_1aff33edb91e_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "市政、交通、文体、治安、环卫、公益广告等公共设施的规划、建设和管理"⟩
theorem rule_1aff33edb91e_29 (e : Evidence) :
    review check_1aff33edb91e_29 e = .missing ↔ gap check_1aff33edb91e_29 e :=
  gap_iff check_1aff33edb91e_29 e
example : tests check_1aff33edb91e_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强机动车停车治理的组织领导，
加强工作
-/
def check_ce0b4a0c23b1_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "机动车停车治理的组织领导"⟩
theorem rule_ce0b4a0c23b1_5 (e : Evidence) :
    review check_ce0b4a0c23b1_5 e = .missing ↔ gap check_ce0b4a0c23b1_5 e :=
  gap_iff check_ce0b4a0c23b1_5 e
example : tests check_ce0b4a0c23b1_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对水利工程管理工作的领导，
加强工作
-/
def check_39f3af7ad3ce_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对水利工程管理工作的领导"⟩
theorem rule_39f3af7ad3ce_3 (e : Evidence) :
    review check_39f3af7ad3ce_3 e = .missing ↔ gap check_39f3af7ad3ce_3 e :=
  gap_iff check_39f3af7ad3ce_3 e
example : tests check_39f3af7ad3ce_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当组织实施本行政区域内江堤、海堤堤顶道路硬质化工程。
组织实施事项
-/
def check_39f3af7ad3ce_23 : Rule := ⟨"市、县（市、区）人民政府", .organizeImplement, "本行政区域内江堤、海堤堤顶道路硬质化工程"⟩
theorem rule_39f3af7ad3ce_23 (e : Evidence) :
    review check_39f3af7ad3ce_23 e = .missing ↔ gap check_39f3af7ad3ce_23 e :=
  gap_iff check_39f3af7ad3ce_23 e
example : tests check_39f3af7ad3ce_23 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第七条（节选）　市、县级人民政府应当加强对新兴行业、职责交叉领域的消防安全风险研判，
加强工作
-/
def check_499aab650e6e_7 : Rule := ⟨"市、县级人民政府", .strengthen, "对新兴行业、职责交叉领域的消防安全风险研判"⟩
theorem rule_499aab650e6e_7 (e : Evidence) :
    review check_499aab650e6e_7 e = .missing ↔ gap check_499aab650e6e_7 e :=
  gap_iff check_499aab650e6e_7 e
example : tests check_499aab650e6e_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二十五条（节选）　市、县级人民政府应当加强消防组织建设，
加强工作
-/
def check_499aab650e6e_25 : Rule := ⟨"市、县级人民政府", .strengthen, "消防组织建设"⟩
theorem rule_499aab650e6e_25 (e : Evidence) :
    review check_499aab650e6e_25 e = .missing ↔ gap check_499aab650e6e_25 e :=
  gap_iff check_499aab650e6e_25 e
example : tests check_499aab650e6e_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第四条（节选）　市、县级人民政府应当加强对知识产权促进和保护工作的领导，
加强工作
-/
def check_6d630212b1b1_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对知识产权促进和保护工作的领导"⟩
theorem rule_6d630212b1b1_4 (e : Evidence) :
    review check_6d630212b1b1_4 e = .missing ↔ gap check_6d630212b1b1_4 e :=
  gap_iff check_6d630212b1b1_4 e
example : tests check_6d630212b1b1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当加强知识产权宣传，
加强工作
-/
def check_6d630212b1b1_7 : Rule := ⟨"市、县级人民政府及其有关部门", .strengthen, "知识产权宣传"⟩
theorem rule_6d630212b1b1_7 (e : Evidence) :
    review check_6d630212b1b1_7 e = .missing ↔ gap check_6d630212b1b1_7 e :=
  gap_iff check_6d630212b1b1_7 e
example : tests check_6d630212b1b1_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强科技人才培育，
加强工作
-/
def check_84f95c50e780_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "科技人才培育"⟩
theorem rule_84f95c50e780_22 (e : Evidence) :
    review check_84f95c50e780_22 e = .missing ↔ gap check_84f95c50e780_22 e :=
  gap_iff check_84f95c50e780_22 e
example : tests check_84f95c50e780_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强科技人才政策落实和服务保障，
加强工作
-/
def check_84f95c50e780_26 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "科技人才政策落实和服务保障"⟩
theorem rule_84f95c50e780_26 (e : Evidence) :
    review check_84f95c50e780_26 e = .missing ↔ gap check_84f95c50e780_26 e :=
  gap_iff check_84f95c50e780_26 e
example : tests check_84f95c50e780_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当加强国际科技交流合作，
加强工作
-/
def check_84f95c50e780_32 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "国际科技交流合作"⟩
theorem rule_84f95c50e780_32 (e : Evidence) :
    review check_84f95c50e780_32 e = .missing ↔ gap check_84f95c50e780_32 e :=
  gap_iff check_84f95c50e780_32 e
example : tests check_84f95c50e780_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第十一条（节选）　重点产业规模以上企业应当实施质量标杆管理。
实施事项
-/
def check_e331550be6ae_11 : Rule := ⟨"重点产业规模以上企业", .implement, "质量标杆管理"⟩
theorem rule_e331550be6ae_11 (e : Evidence) :
    review check_e331550be6ae_11 e = .missing ↔ gap check_e331550be6ae_11 e :=
  gap_iff check_e331550be6ae_11 e
example : tests check_e331550be6ae_11 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
