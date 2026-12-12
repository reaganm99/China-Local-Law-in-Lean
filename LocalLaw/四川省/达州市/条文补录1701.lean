import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第三条（节选）　市、县级人民政府应当加强对本行政区域内优化营商环境工作的组织领导，
加强工作
-/
def check_3940ffaaecd4_3 : Rule := ⟨"市、县级人民政府", .strengthen, "对本行政区域内优化营商环境工作的组织领导"⟩
theorem rule_3940ffaaecd4_3 (e : Evidence) :
    review check_3940ffaaecd4_3 e = .missing ↔ gap check_3940ffaaecd4_3 e :=
  gap_iff check_3940ffaaecd4_3 e
example : tests check_3940ffaaecd4_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第六条（节选）　市、县级人民政府应当加强对传统村落保护与利用工作的领导，
加强工作
-/
def check_d2db3588535e_6 : Rule := ⟨"市、县级人民政府", .strengthen, "对传统村落保护与利用工作的领导"⟩
theorem rule_d2db3588535e_6 (e : Evidence) :
    review check_d2db3588535e_6 e = .missing ↔ gap check_d2db3588535e_6 e :=
  gap_iff check_d2db3588535e_6 e
example : tests check_d2db3588535e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第三十七条（节选）　县级人民政府及其住房城乡建设主管部门应当加强对传统村落保护与利用工作的监督检查，
加强工作
-/
def check_d2db3588535e_37 : Rule := ⟨"县级人民政府及其住房城乡建设主管部门", .strengthen, "对传统村落保护与利用工作的监督检查"⟩
theorem rule_d2db3588535e_37 (e : Evidence) :
    review check_d2db3588535e_37 e = .missing ↔ gap check_d2db3588535e_37 e :=
  gap_iff check_d2db3588535e_37 e
example : tests check_d2db3588535e_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第五条（节选）　市、县级人民政府应当加强对本行政区域内停车场规划、建设和管理工作的领导，
加强工作
-/
def check_845971afebf1_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对本行政区域内停车场规划、建设和管理工作的领导"⟩
theorem rule_845971afebf1_5 (e : Evidence) :
    review check_845971afebf1_5 e = .missing ↔ gap check_845971afebf1_5 e :=
  gap_iff check_845971afebf1_5 e
example : tests check_845971afebf1_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四条（节选）　市、县级人民政府应当加强对市容和环境卫生管理工作的组织领导，
加强工作
-/
def check_efa1d446a626_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对市容和环境卫生管理工作的组织领导"⟩
theorem rule_efa1d446a626_4 (e : Evidence) :
    review check_efa1d446a626_4 e = .missing ↔ gap check_efa1d446a626_4 e :=
  gap_iff check_efa1d446a626_4 e
example : tests check_efa1d446a626_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十一条（节选）　机关、团体、企事业单位、学校、居（村）民委员会应当加强市容和环境卫生法律、法规和相关知识的宣传教育，
加强工作
-/
def check_efa1d446a626_11 : Rule := ⟨"机关、团体、企事业单位、学校、居（村）民委员会", .strengthen, "市容和环境卫生法律、法规和相关知识的宣传教育"⟩
theorem rule_efa1d446a626_11 (e : Evidence) :
    review check_efa1d446a626_11 e = .missing ↔ gap check_efa1d446a626_11 e :=
  gap_iff check_efa1d446a626_11 e
example : tests check_efa1d446a626_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第二十一条（节选）　市、县级人民政府及其有关单位应当组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等各类群众性精神文明创建活动。
组织开展活动
-/
def check_18b744163704_21 : Rule := ⟨"市、县级人民政府及其有关单位", .organizeConduct, "文明城市、文明村镇、文明单位、文明校园、文明家庭等各类群众性精神文明创建活动"⟩
theorem rule_18b744163704_21 (e : Evidence) :
    review check_18b744163704_21 e = .missing ↔ gap check_18b744163704_21 e :=
  gap_iff check_18b744163704_21 e
example : tests check_18b744163704_21 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十六条（节选）　市、县级人民政府应当加强对红色文化遗存及其所承载的革命历史的研究，
加强工作
-/
def check_79bd50ab3973_26 : Rule := ⟨"市、县级人民政府", .strengthen, "对红色文化遗存及其所承载的革命历史的研究"⟩
theorem rule_79bd50ab3973_26 (e : Evidence) :
    review check_79bd50ab3973_26 e = .missing ↔ gap check_79bd50ab3973_26 e :=
  gap_iff check_79bd50ab3973_26 e
example : tests check_79bd50ab3973_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十九条（节选）　市、县级人民政府应当加强跨区域交流合作，
加强工作
-/
def check_79bd50ab3973_29 : Rule := ⟨"市、县级人民政府", .strengthen, "跨区域交流合作"⟩
theorem rule_79bd50ab3973_29 (e : Evidence) :
    review check_79bd50ab3973_29 e = .missing ↔ gap check_79bd50ab3973_29 e :=
  gap_iff check_79bd50ab3973_29 e
example : tests check_79bd50ab3973_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第十一条（节选）　市、县（市、区）人民政府市场监督管理部门应当加强房地产开发企业、房地产经纪机构虚假宣传的监督管理。
加强工作
-/
def check_6ac9d1651f08_11 : Rule := ⟨"市、县（市、区）人民政府市场监督管理部门", .strengthen, "房地产开发企业、房地产经纪机构虚假宣传的监督管理"⟩
theorem rule_6ac9d1651f08_11 (e : Evidence) :
    review check_6ac9d1651f08_11 e = .missing ↔ gap check_6ac9d1651f08_11 e :=
  gap_iff check_6ac9d1651f08_11 e
example : tests check_6ac9d1651f08_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对野生药用植物保护与利用工作的统筹协调，
加强工作
-/
def check_545de03d9714_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对野生药用植物保护与利用工作的统筹协调"⟩
theorem rule_545de03d9714_5 (e : Evidence) :
    review check_545de03d9714_5 e = .missing ↔ gap check_545de03d9714_5 e :=
  gap_iff check_545de03d9714_5 e
example : tests check_545de03d9714_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门应当加强野生药用植物保护与利用的宣传教育，
加强工作
-/
def check_545de03d9714_7 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "野生药用植物保护与利用的宣传教育"⟩
theorem rule_545de03d9714_7 (e : Evidence) :
    review check_545de03d9714_7 e = .missing ↔ gap check_545de03d9714_7 e :=
  gap_iff check_545de03d9714_7 e
example : tests check_545de03d9714_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
