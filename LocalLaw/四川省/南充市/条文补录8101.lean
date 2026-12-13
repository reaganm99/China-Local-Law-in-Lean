import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第四条（节选）　市、县（市、区）人民政府及其有关部门应当与相邻市、县级人民政府及其有关部门建立沟通协调工作机制，
与字限定与同案行为核对
-/
def check_ca9bca9bef45_4 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", false, .withParty, "相邻市、县级人民政府及其有关部门", "建立", "沟通协调工作机制"⟩
theorem rule_ca9bca9bef45_4 (e : Evidence) :
    review check_ca9bca9bef45_4 e = .matched ↔ confirmed check_ca9bca9bef45_4 e :=
  matched_iff check_ca9bca9bef45_4 e
example : tests check_ca9bca9bef45_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第十五条（节选）　市人民代表大会常务委员会应当在每届第一年度编制本届任期内的立法规划；
在字限定与同案行为核对
-/
def check_d463517bf8b4_15 : Rule :=
  ⟨"市人民代表大会常务委员会", false, .setting, "每届第一年度", "编制", "本届任期内的立法规划"⟩
theorem rule_d463517bf8b4_15 (e : Evidence) :
    review check_d463517bf8b4_15 e = .matched ↔ confirmed check_d463517bf8b4_15 e :=
  matched_iff check_d463517bf8b4_15 e
example : tests check_d463517bf8b4_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十四条（节选）　市、县（市、区）人民政府文化行政主管部门应当将传统地方戏剧演出纳入基本公共文化服务目录，
将字限定与同案行为核对
-/
def check_4b4f180cab7f_24 : Rule :=
  ⟨"市、县（市、区）人民政府文化行政主管部门", false, .object, "传统地方戏剧演出", "纳入", "基本公共文化服务目录"⟩
theorem rule_4b4f180cab7f_24 (e : Evidence) :
    review check_4b4f180cab7f_24 e = .matched ↔ confirmed check_4b4f180cab7f_24 e :=
  matched_iff check_4b4f180cab7f_24 e
example : tests check_4b4f180cab7f_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第十九条（节选）　在室外举办大型文化、体育、娱乐、贸易、庆典、集会等活动的，应当在活动场所内设置符合规定的垃圾收集设施和移动厕所，
在字限定与同案行为核对
-/
def check_421bb1e539e8_19 : Rule :=
  ⟨"在室外举办大型文化、体育、娱乐、贸易、庆典、集会等活动的，", false, .setting, "活动场所内", "设置", "符合规定的垃圾收集设施和移动厕所"⟩
theorem rule_421bb1e539e8_19 (e : Evidence) :
    review check_421bb1e539e8_19 e = .matched ↔ confirmed check_421bb1e539e8_19 e :=
  matched_iff check_421bb1e539e8_19 e
example : tests check_421bb1e539e8_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第十条（节选）　道路、绿地、水系、排水防涝等相关专项规划应当与海绵城市建设专项规划充分衔接。
与字限定与同案行为核对
-/
def check_5e3af66f11c0_10 : Rule :=
  ⟨"道路、绿地、水系、排水防涝等相关专项规划", false, .withParty, "海绵城市建设专项规划充分", "衔接", ""⟩
theorem rule_5e3af66f11c0_10 (e : Evidence) :
    review check_5e3af66f11c0_10 e = .matched ↔ confirmed check_5e3af66f11c0_10 e :=
  matched_iff check_5e3af66f11c0_10 e
example : tests check_5e3af66f11c0_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十八条（节选）　物业服务合同解除或者终止后，物业服务人应当在退出物业服务区域三十日前在物业服务区域显著位置公示，
在字限定与同案行为核对
-/
def check_9f4dbcbcf9e2_18 : Rule :=
  ⟨"物业服务合同解除或者终止后，物业服务人", false, .setting, "退出物业服务区域三十日前在物业服务区域显著位置", "公示", ""⟩
theorem rule_9f4dbcbcf9e2_18 (e : Evidence) :
    review check_9f4dbcbcf9e2_18 e = .matched ↔ confirmed check_9f4dbcbcf9e2_18 e :=
  matched_iff check_9f4dbcbcf9e2_18 e
example : tests check_9f4dbcbcf9e2_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第十七条（节选）　餐饮服务经营者、食堂应当在用餐场所醒目位置设置反食品浪费标识，
在字限定与同案行为核对
-/
def check_5c8363c90964_17 : Rule :=
  ⟨"餐饮服务经营者、食堂", false, .setting, "用餐场所醒目位置", "设置", "反食品浪费标识"⟩
theorem rule_5c8363c90964_17 (e : Evidence) :
    review check_5c8363c90964_17 e = .matched ↔ confirmed check_5c8363c90964_17 e :=
  matched_iff check_5c8363c90964_17 e
example : tests check_5c8363c90964_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
