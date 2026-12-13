import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第八条（节选）　市人民代表大会及其常务委员会可以与其他设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_3fd52927ae36_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会", true, .withParty, "其他设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_3fd52927ae36_8 (e : Evidence) :
    review check_3fd52927ae36_8 e = .matched ↔ confirmed check_3fd52927ae36_8 e :=
  matched_iff check_3fd52927ae36_8 e
example : tests check_3fd52927ae36_8 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第七十五条（节选）　常务委员会法制工作机构可以对有关具体问题的法律询问予以答复，
对字限定与同案行为核对
-/
def check_3fd52927ae36_75 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关具体问题的法律询问", "予以", "答复"⟩
theorem rule_3fd52927ae36_75 (e : Evidence) :
    review check_3fd52927ae36_75 e = .matched ↔ confirmed check_3fd52927ae36_75 e :=
  matched_iff check_3fd52927ae36_75 e
example : tests check_3fd52927ae36_75 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第二十七条（节选）　街道办事处、镇人民政府应当在街巷、居住区选择适当地点组织设置公共信息栏，
在字限定与同案行为核对
-/
def check_d5a316941c3b_27 : Rule :=
  ⟨"街道办事处、镇人民政府", false, .setting, "街巷、居住区选择适当地点", "组织", "设置公共信息栏"⟩
theorem rule_d5a316941c3b_27 (e : Evidence) :
    review check_d5a316941c3b_27 e = .matched ↔ confirmed check_d5a316941c3b_27 e :=
  matched_iff check_d5a316941c3b_27 e
example : tests check_d5a316941c3b_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第三十九条（节选）　环境卫生设施的所有人或者其委托的管理人，应当对环境卫生设施进行保洁、保养、维修和更新，
对字限定与同案行为核对
-/
def check_d5a316941c3b_39 : Rule :=
  ⟨"环境卫生设施的所有人或者其委托的管理人，", false, .regarding, "环境卫生设施", "进行", "保洁、保养、维修和更新"⟩
theorem rule_d5a316941c3b_39 (e : Evidence) :
    review check_d5a316941c3b_39 e = .matched ↔ confirmed check_d5a316941c3b_39 e :=
  matched_iff check_d5a316941c3b_39 e
example : tests check_d5a316941c3b_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第二十六条（节选）　市场监督管理主管部门应当对新会柑、新会陈皮市场进行监督检查，
对字限定与同案行为核对
-/
def check_ff05701a1763_26 : Rule :=
  ⟨"市场监督管理主管部门", false, .regarding, "新会柑、新会陈皮市场", "进行", "监督检查"⟩
theorem rule_ff05701a1763_26 (e : Evidence) :
    review check_ff05701a1763_26 e = .matched ↔ confirmed check_ff05701a1763_26 e :=
  matched_iff check_ff05701a1763_26 e
example : tests check_ff05701a1763_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第十五条（节选）　在已核定公布为文物保护单位的海丝史迹缓冲区或者建设控制地带内修建的建筑物或者构筑物，其形式、高度、体量、色调等必须与海丝史迹的历史风貌相协调，
与字限定与同案行为核对
-/
def check_a943fb54a33d_15 : Rule :=
  ⟨"在已核定公布为文物保护单位的海丝史迹缓冲区或者建设控制地带内修建的建筑物或者构筑物，其形式、高度、体量、色调等", false, .withParty, "海丝史迹的历史风貌", "相协调", ""⟩
theorem rule_a943fb54a33d_15 (e : Evidence) :
    review check_a943fb54a33d_15 e = .matched ↔ confirmed check_a943fb54a33d_15 e :=
  matched_iff check_a943fb54a33d_15 e
example : tests check_a943fb54a33d_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
