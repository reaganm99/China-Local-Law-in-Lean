import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第七条（节选）　市、县（区）人民政府应当加强对物业服务及其监督管理工作的领导，
加强工作
-/
def check_6e1c84881818_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对物业服务及其监督管理工作的领导"⟩
theorem rule_6e1c84881818_7 (e : Evidence) :
    review check_6e1c84881818_7 e = .missing ↔ gap check_6e1c84881818_7 e :=
  gap_iff check_6e1c84881818_7 e
example : tests check_6e1c84881818_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第二十条（节选）　市、县（区）人民政府生态环境行政主管部门应当加强农村供水水源保护区的监督管理。
加强工作
-/
def check_30ee02ec2b22_20 : Rule := ⟨"市、县（区）人民政府生态环境行政主管部门", .strengthen, "农村供水水源保护区的监督管理"⟩
theorem rule_30ee02ec2b22_20 (e : Evidence) :
    review check_30ee02ec2b22_20 e = .missing ↔ gap check_30ee02ec2b22_20 e :=
  gap_iff check_30ee02ec2b22_20 e
example : tests check_30ee02ec2b22_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第二十二条（节选）　汉中市、城固县人民政府及其有关部门应当加强对张骞历史文化的保护、研究和宣传，
加强工作
-/
def check_cdf153830a86_22 : Rule := ⟨"汉中市、城固县人民政府及其有关部门", .strengthen, "对张骞历史文化的保护、研究和宣传"⟩
theorem rule_cdf153830a86_22 (e : Evidence) :
    review check_cdf153830a86_22 e = .missing ↔ gap check_cdf153830a86_22 e :=
  gap_iff check_cdf153830a86_22 e
example : tests check_cdf153830a86_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第十一条（节选）　市、县（区）、镇人民政府、街道办事处、村（居）民委员会应当加强汉江流域水质保护的宣传教育，
加强工作
-/
def check_119ab8d99c60_11 : Rule := ⟨"市、县（区）、镇人民政府、街道办事处、村（居）民委员会", .strengthen, "汉江流域水质保护的宣传教育"⟩
theorem rule_119ab8d99c60_11 (e : Evidence) :
    review check_119ab8d99c60_11 e = .missing ↔ gap check_119ab8d99c60_11 e :=
  gap_iff check_119ab8d99c60_11 e
example : tests check_119ab8d99c60_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第十三条（节选）　市、县（区）人民政府应当加强汉江水系源头区的保护和管理。
加强工作
-/
def check_119ab8d99c60_13 : Rule := ⟨"市、县（区）人民政府", .strengthen, "汉江水系源头区的保护和管理"⟩
theorem rule_119ab8d99c60_13 (e : Evidence) :
    review check_119ab8d99c60_13 e = .missing ↔ gap check_119ab8d99c60_13 e :=
  gap_iff check_119ab8d99c60_13 e
example : tests check_119ab8d99c60_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第十四条（节选）　市、县（区）人民政府应当加强水功能区和河湖岸线的监督管理。
加强工作
-/
def check_119ab8d99c60_14 : Rule := ⟨"市、县（区）人民政府", .strengthen, "水功能区和河湖岸线的监督管理"⟩
theorem rule_119ab8d99c60_14 (e : Evidence) :
    review check_119ab8d99c60_14 e = .missing ↔ gap check_119ab8d99c60_14 e :=
  gap_iff check_119ab8d99c60_14 e
example : tests check_119ab8d99c60_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第五条（节选）　市、县（区）人民政府应当加强陕南民歌保护传承发展工作的组织领导，
加强工作
-/
def check_9d6f774e93e3_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "陕南民歌保护传承发展工作的组织领导"⟩
theorem rule_9d6f774e93e3_5 (e : Evidence) :
    review check_9d6f774e93e3_5 e = .missing ↔ gap check_9d6f774e93e3_5 e :=
  gap_iff check_9d6f774e93e3_5 e
example : tests check_9d6f774e93e3_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第十六条（节选）　市、县（区）人民政府应当加强陕南民歌相关的基础设施建设，
加强工作
-/
def check_9d6f774e93e3_16 : Rule := ⟨"市、县（区）人民政府", .strengthen, "陕南民歌相关的基础设施建设"⟩
theorem rule_9d6f774e93e3_16 (e : Evidence) :
    review check_9d6f774e93e3_16 e = .missing ↔ gap check_9d6f774e93e3_16 e :=
  gap_iff check_9d6f774e93e3_16 e
example : tests check_9d6f774e93e3_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第十九条（节选）　市、县（区）人民政府应当组织陕南民歌宣传推广，
组织活动
-/
def check_9d6f774e93e3_19 : Rule := ⟨"市、县（区）人民政府", .organize, "陕南民歌宣传推广"⟩
theorem rule_9d6f774e93e3_19 (e : Evidence) :
    review check_9d6f774e93e3_19 e = .missing ↔ gap check_9d6f774e93e3_19 e :=
  gap_iff check_9d6f774e93e3_19 e
example : tests check_9d6f774e93e3_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第十四条（节选）　市人民政府、宁强县人民政府及相关部门应当组织开展青木川名镇保护宣传教育活动，
组织开展活动
-/
def check_eba5f5834ae0_14 : Rule := ⟨"市人民政府、宁强县人民政府及相关部门", .organizeConduct, "青木川名镇保护宣传教育活动"⟩
theorem rule_eba5f5834ae0_14 (e : Evidence) :
    review check_eba5f5834ae0_14 e = .missing ↔ gap check_eba5f5834ae0_14 e :=
  gap_iff check_eba5f5834ae0_14 e
example : tests check_eba5f5834ae0_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第五条（节选）　市、县（区）人民政府应当加强汉中藤编保护发展工作的组织领导，
加强工作
-/
def check_b990a0f55b61_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "汉中藤编保护发展工作的组织领导"⟩
theorem rule_b990a0f55b61_5 (e : Evidence) :
    review check_b990a0f55b61_5 e = .missing ↔ gap check_b990a0f55b61_5 e :=
  gap_iff check_b990a0f55b61_5 e
example : tests check_b990a0f55b61_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二十五条（节选）　市、县（区）市场监管、文化、工信、交通、农业农村、林业、商务、邮政等主管部门应当加强汉中藤编流通渠道和电子商务建设，
加强工作
-/
def check_b990a0f55b61_25 : Rule := ⟨"市、县（区）市场监管、文化、工信、交通、农业农村、林业、商务、邮政等主管部门", .strengthen, "汉中藤编流通渠道和电子商务建设"⟩
theorem rule_b990a0f55b61_25 (e : Evidence) :
    review check_b990a0f55b61_25 e = .missing ↔ gap check_b990a0f55b61_25 e :=
  gap_iff check_b990a0f55b61_25 e
example : tests check_b990a0f55b61_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
