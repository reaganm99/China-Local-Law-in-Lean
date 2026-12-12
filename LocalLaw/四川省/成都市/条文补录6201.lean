import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第二十七条（节选）　相关职能部门接到投诉、举报后应当及时处理。
履行时间限定核对
-/
def check_ee8c05b55d4d_27 : Rule :=
  ⟨"相关职能部门接到投诉、举报后应当", "处理", .timely, none⟩
theorem rule_ee8c05b55d4d_27 (e : Evidence) :
    review check_ee8c05b55d4d_27 e = .met ↔ fulfilled check_ee8c05b55d4d_27 e :=
  met_iff check_ee8c05b55d4d_27 e
example : tests check_ee8c05b55d4d_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十七条（节选）　具有保护价值但尚未认定为历史建筑的建（构）筑物，面临被拆除、损毁、破坏等情形的，市、区（市）县房产主管部门发现或者接到报告后，应当立即会同同级规划主管部门到现场进行查勘，
履行时间限定核对
-/
def check_25e98c4a04dc_17 : Rule :=
  ⟨"具有保护价值但尚未认定为历史建筑的建（构）筑物，面临被拆除、损毁、破坏等情形的，市、区（市）县房产主管部门发现或者接到报告后，应当", "会同同级规划主管部门到现场进行查勘", .immediate, none⟩
theorem rule_25e98c4a04dc_17 (e : Evidence) :
    review check_25e98c4a04dc_17 e = .met ↔ fulfilled check_25e98c4a04dc_17 e :=
  met_iff check_25e98c4a04dc_17 e
example : tests check_25e98c4a04dc_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第十八条（节选）　在已建设有多功能灯杆的路段，各类公共设施应当优先安装在多功能灯杆上，
履行方式限定核对
-/
def check_3c7f56a488ab_18 : Rule :=
  ⟨"在已建设有多功能灯杆的路段，各类公共设施应当", "安装在多功能灯杆上", .priority, none⟩
theorem rule_3c7f56a488ab_18 (e : Evidence) :
    review check_3c7f56a488ab_18 e = .met ↔ fulfilled check_3c7f56a488ab_18 e :=
  met_iff check_3c7f56a488ab_18 e
example : tests check_3c7f56a488ab_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十六条（节选）　在城市轨道交通保护区内进行本条例第五十五条规定的非城市轨道交通工程建设的，规划和自然资源主管部门在办理规划条件时，应当书面征求相关行业主管部门的意见，
履行方式限定核对
-/
def check_41d7b33bcc53_56 : Rule :=
  ⟨"在城市轨道交通保护区内进行本条例第五十五条规定的非城市轨道交通工程建设的，规划和自然资源主管部门在办理规划条件时，应当", "征求相关行业主管部门的意见", .written, none⟩
theorem rule_41d7b33bcc53_56 (e : Evidence) :
    review check_41d7b33bcc53_56 e = .met ↔ fulfilled check_41d7b33bcc53_56 e :=
  met_iff check_41d7b33bcc53_56 e
example : tests check_41d7b33bcc53_56 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第十六条（节选）　农民集中居住区、农村新型社区配套建设的经营性用房，应当优先用于解决被征地农民就业。
履行方式限定核对
-/
def check_b038cac912cf_16 : Rule :=
  ⟨"农民集中居住区、农村新型社区配套建设的经营性用房，应当", "用于解决被征地农民就业", .priority, none⟩
theorem rule_b038cac912cf_16 (e : Evidence) :
    review check_b038cac912cf_16 e = .met ↔ fulfilled check_b038cac912cf_16 e :=
  met_iff check_b038cac912cf_16 e
example : tests check_b038cac912cf_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十二条（节选）　发现破损、移位、响动、丢失或者其他安全隐患的，所有权人或者管理维护单位应当立即按照规定设置警示标志，
履行时间限定核对
-/
def check_20990d653258_22 : Rule :=
  ⟨"发现破损、移位、响动、丢失或者其他安全隐患的，所有权人或者管理维护单位应当", "按照规定设置警示标志", .immediate, none⟩
theorem rule_20990d653258_22 (e : Evidence) :
    review check_20990d653258_22 e = .met ↔ fulfilled check_20990d653258_22 e :=
  met_iff check_20990d653258_22 e
example : tests check_20990d653258_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文节选
第十条（节选）　监督管理部门受理举报后应当及时查处。
履行时间限定核对
-/
def check_700df2560ef4_10 : Rule :=
  ⟨"监督管理部门受理举报后应当", "查处", .timely, none⟩
theorem rule_700df2560ef4_10 (e : Evidence) :
    review check_700df2560ef4_10 e = .met ↔ fulfilled check_700df2560ef4_10 e :=
  met_iff check_700df2560ef4_10 e
example : tests check_700df2560ef4_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
