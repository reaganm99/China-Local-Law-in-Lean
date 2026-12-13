import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第三十一条（节选）　义工根据义工服务组织的安排，在开展服务期间，造成服务对象或者第三人损害的，有关的义工服务组织应当依法承担民事责任。但义工服务组织与服务对象另有约定的除外。
义务事项明示除外核对
-/
def check_859ead5dff3e_31 : Rule :=
  ⟨"义工根据义工服务组织的安排，在开展服务期间，造成服务对象或者第三人损害的，有关的义工服务组织", .duty, "依法承担民事责任", "义工服务组织与服务对象另有约定的"⟩
theorem rule_859ead5dff3e_31 (e : Evidence) :
    (review check_859ead5dff3e_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_859ead5dff3e_31.exception = .yes) ∧
    (review check_859ead5dff3e_31 e = ordinary check_859ead5dff3e_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_859ead5dff3e_31.exception = .no ∧ e.happened check_859ead5dff3e_31.action = .yes) :=
  ⟨exception_iff check_859ead5dff3e_31 e, main_iff check_859ead5dff3e_31 e⟩
example : tests check_859ead5dff3e_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第五条（节选）　听证活动应当公开进行，但涉及国家秘密、商业秘密或者个人隐私的除外。
义务事项明示除外核对
-/
def check_4c4d338f2d56_5 : Rule :=
  ⟨"听证活动", .duty, "公开进行", "涉及国家秘密、商业秘密或者个人隐私的"⟩
theorem rule_4c4d338f2d56_5 (e : Evidence) :
    (review check_4c4d338f2d56_5 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4c4d338f2d56_5.exception = .yes) ∧
    (review check_4c4d338f2d56_5 e = ordinary check_4c4d338f2d56_5.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4c4d338f2d56_5.exception = .no ∧ e.happened check_4c4d338f2d56_5.action = .yes) :=
  ⟨exception_iff check_4c4d338f2d56_5 e, main_iff check_4c4d338f2d56_5 e⟩
example : tests check_4c4d338f2d56_5 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第四十一条（节选）　购买的保障性住房在取得完全产权前不得转让、出租、抵押，但是为购买本套保障性住房而向银行设定的抵押除外。
禁止事项明示除外核对
-/
def check_7257f4aa1490_41 : Rule :=
  ⟨"购买的保障性住房在取得完全产权前", .ban, "转让、出租、抵押", "为购买本套保障性住房而向银行设定的抵押"⟩
theorem rule_7257f4aa1490_41 (e : Evidence) :
    (review check_7257f4aa1490_41 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7257f4aa1490_41.exception = .yes) ∧
    (review check_7257f4aa1490_41 e = ordinary check_7257f4aa1490_41.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7257f4aa1490_41.exception = .no ∧ e.happened check_7257f4aa1490_41.action = .yes) :=
  ⟨exception_iff check_7257f4aa1490_41 e, main_iff check_7257f4aa1490_41 e⟩
example : tests check_7257f4aa1490_41 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二十八条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，一般应当在大会前一个月将法规草案及起草说明向社会公开，但是经主任会议决定不公开的除外。
义务事项明示除外核对
-/
def check_eed50226ea34_28 : Rule :=
  ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，一般", .duty, "在大会前一个月将法规草案及起草说明向社会公开", "经主任会议决定不公开的"⟩
theorem rule_eed50226ea34_28 (e : Evidence) :
    (review check_eed50226ea34_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_eed50226ea34_28.exception = .yes) ∧
    (review check_eed50226ea34_28 e = ordinary check_eed50226ea34_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_eed50226ea34_28.exception = .no ∧ e.happened check_eed50226ea34_28.action = .yes) :=
  ⟨exception_iff check_eed50226ea34_28 e, main_iff check_eed50226ea34_28 e⟩
example : tests check_eed50226ea34_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第二十九条（节选）　因员工本人过错造成停工的，用人单位可以不支付该员工停工期间的工资，但是经认定属于工伤的除外。
可选事项明示除外核对
-/
def check_6ddc9235b69d_29 : Rule :=
  ⟨"因员工本人过错造成停工的，用人单位", .option, "不支付该员工停工期间的工资", "经认定属于工伤的"⟩
theorem rule_6ddc9235b69d_29 (e : Evidence) :
    (review check_6ddc9235b69d_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6ddc9235b69d_29.exception = .yes) ∧
    (review check_6ddc9235b69d_29 e = ordinary check_6ddc9235b69d_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6ddc9235b69d_29.exception = .no ∧ e.happened check_6ddc9235b69d_29.action = .yes) :=
  ⟨exception_iff check_6ddc9235b69d_29 e, main_iff check_6ddc9235b69d_29 e⟩
example : tests check_6ddc9235b69d_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十五条（节选）　国有、集体及其控股企业有关企业改革、改制、兼并、破产方案以及企业中长期发展规划等重大事项应当向职工大会或者职工代表大会报告，但涉及国家秘密和商业秘密的内容除外；
义务事项明示除外核对
-/
def check_9e380eab44db_25 : Rule :=
  ⟨"国有、集体及其控股企业有关企业改革、改制、兼并、破产方案以及企业中长期发展规划等重大事项", .duty, "向职工大会或者职工代表大会报告", "涉及国家秘密和商业秘密的内容"⟩
theorem rule_9e380eab44db_25 (e : Evidence) :
    (review check_9e380eab44db_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9e380eab44db_25.exception = .yes) ∧
    (review check_9e380eab44db_25 e = ordinary check_9e380eab44db_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9e380eab44db_25.exception = .no ∧ e.happened check_9e380eab44db_25.action = .yes) :=
  ⟨exception_iff check_9e380eab44db_25 e, main_iff check_9e380eab44db_25 e⟩
example : tests check_9e380eab44db_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第二十三条（节选）　不得指定生产单位、供应单位，但是有特殊要求的建筑材料、专业设备和工艺生产线除外。
禁止事项明示除外核对
-/
def check_0fff5969e256_23 : Rule :=
  ⟨"", .ban, "指定生产单位、供应单位", "有特殊要求的建筑材料、专业设备和工艺生产线"⟩
theorem rule_0fff5969e256_23 (e : Evidence) :
    (review check_0fff5969e256_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0fff5969e256_23.exception = .yes) ∧
    (review check_0fff5969e256_23 e = ordinary check_0fff5969e256_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0fff5969e256_23.exception = .no ∧ e.happened check_0fff5969e256_23.action = .yes) :=
  ⟨exception_iff check_0fff5969e256_23 e, main_iff check_0fff5969e256_23 e⟩
example : tests check_0fff5969e256_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
