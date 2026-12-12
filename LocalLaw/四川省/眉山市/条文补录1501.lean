import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第六条（节选）　鼓励社会力量通过捐赠等方式参与三苏遗址遗迹保护工作。
鼓励事项
-/
def check_75ab04cb9e41_6 : Rule := ⟨.encourage, "", none, "社会力量通过捐赠等方式参与三苏遗址遗迹保护工作"⟩
theorem rule_75ab04cb9e41_6 (e : Evidence) (c : Claim) :
    review check_75ab04cb9e41_6 e c = .matchesText ↔ applies check_75ab04cb9e41_6 e c :=
  matches_iff check_75ab04cb9e41_6 e c
example : tests check_75ab04cb9e41_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第三十四条（节选）　鼓励研学机构开展三苏文化教学实践。
鼓励事项
-/
def check_75ab04cb9e41_34 : Rule := ⟨.encourage, "", none, "研学机构开展三苏文化教学实践"⟩
theorem rule_75ab04cb9e41_34 (e : Evidence) (c : Claim) :
    review check_75ab04cb9e41_34 e c = .matchesText ↔ applies check_75ab04cb9e41_34 e c :=
  matches_iff check_75ab04cb9e41_34 e c
example : tests check_75ab04cb9e41_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第十三条（节选）　鼓励有条件的乡村开展规划设计。
鼓励事项
-/
def check_e94d9ca5beb4_13 : Rule := ⟨.encourage, "", some "有条件的", "乡村开展规划设计"⟩
theorem rule_e94d9ca5beb4_13 (e : Evidence) (c : Claim) :
    review check_e94d9ca5beb4_13 e c = .matchesText ↔ applies check_e94d9ca5beb4_13 e c :=
  matches_iff check_e94d9ca5beb4_13 e c
example : tests check_e94d9ca5beb4_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十八条（节选）　鼓励村（居）民使用节能液体燃料汽化炉、省柴节能灶等产品。
鼓励事项
-/
def check_e94d9ca5beb4_28 : Rule := ⟨.encourage, "", none, "村（居）民使用节能液体燃料汽化炉、省柴节能灶等产品"⟩
theorem rule_e94d9ca5beb4_28 (e : Evidence) (c : Claim) :
    review check_e94d9ca5beb4_28 e c = .matchesText ↔ applies check_e94d9ca5beb4_28 e c :=
  matches_iff check_e94d9ca5beb4_28 e c
example : tests check_e94d9ca5beb4_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第三十三条（节选）　鼓励通过积分兑换、星级评定等方式推进生活垃圾分类。
鼓励事项
-/
def check_e94d9ca5beb4_33 : Rule := ⟨.encourage, "", none, "通过积分兑换、星级评定等方式推进生活垃圾分类"⟩
theorem rule_e94d9ca5beb4_33 (e : Evidence) (c : Claim) :
    review check_e94d9ca5beb4_33 e c = .matchesText ↔ applies check_e94d9ca5beb4_33 e c :=
  matches_iff check_e94d9ca5beb4_33 e c
example : tests check_e94d9ca5beb4_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第四十七条（节选）　鼓励城镇市政污水管网向周边乡村延伸。
鼓励事项
-/
def check_e94d9ca5beb4_47 : Rule := ⟨.encourage, "", none, "城镇市政污水管网向周边乡村延伸"⟩
theorem rule_e94d9ca5beb4_47 (e : Evidence) (c : Claim) :
    review check_e94d9ca5beb4_47 e c = .matchesText ↔ applies check_e94d9ca5beb4_47 e c :=
  matches_iff check_e94d9ca5beb4_47 e c
example : tests check_e94d9ca5beb4_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十五条（节选）　鼓励成立村（居）民议事会、道德评议会、红白理事会、禁赌禁毒会、老年人协会等群众组织。
鼓励事项
-/
def check_e94d9ca5beb4_55 : Rule := ⟨.encourage, "", none, "成立村（居）民议事会、道德评议会、红白理事会、禁赌禁毒会、老年人协会等群众组织"⟩
theorem rule_e94d9ca5beb4_55 (e : Evidence) (c : Claim) :
    review check_e94d9ca5beb4_55 e c = .matchesText ↔ applies check_e94d9ca5beb4_55 e c :=
  matches_iff check_e94d9ca5beb4_55 e c
example : tests check_e94d9ca5beb4_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第十七条（节选）　鼓励传统公路运输向铁路运输、水路运输和新能源车辆运输转变。
鼓励事项
-/
def check_5ab7482024a3_17 : Rule := ⟨.encourage, "", none, "传统公路运输向铁路运输、水路运输和新能源车辆运输转变"⟩
theorem rule_5ab7482024a3_17 (e : Evidence) (c : Claim) :
    review check_5ab7482024a3_17 e c = .matchesText ↔ applies check_5ab7482024a3_17 e c :=
  matches_iff check_5ab7482024a3_17 e c
example : tests check_5ab7482024a3_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第七条（节选）　鼓励单位、个人进行市容和环境卫生公益性宣传。
鼓励事项
-/
def check_97d3876da6a5_7 : Rule := ⟨.encourage, "", none, "单位、个人进行市容和环境卫生公益性宣传"⟩
theorem rule_97d3876da6a5_7 (e : Evidence) (c : Claim) :
    review check_97d3876da6a5_7 e c = .matchesText ↔ applies check_97d3876da6a5_7 e c :=
  matches_iff check_97d3876da6a5_7 e c
example : tests check_97d3876da6a5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第二十一条（节选）　鼓励单位和个人为精神文明创建活动提供场所和便利条件。
鼓励事项
-/
def check_35ace803d647_21 : Rule := ⟨.encourage, "", none, "单位和个人为精神文明创建活动提供场所和便利条件"⟩
theorem rule_35ace803d647_21 (e : Evidence) (c : Claim) :
    review check_35ace803d647_21 e c = .matchesText ↔ applies check_35ace803d647_21 e c :=
  matches_iff check_35ace803d647_21 e c
example : tests check_35ace803d647_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第二十六条（节选）　鼓励机关、企事业单位、社会团体、其他组织对参与文明行为促进工作的职工、会员予以表扬奖励。
鼓励事项
-/
def check_35ace803d647_26 : Rule := ⟨.encourage, "", none, "机关、企事业单位、社会团体、其他组织对参与文明行为促进工作的职工、会员予以表扬奖励"⟩
theorem rule_35ace803d647_26 (e : Evidence) (c : Claim) :
    review check_35ace803d647_26 e c = .matchesText ↔ applies check_35ace803d647_26 e c :=
  matches_iff check_35ace803d647_26 e c
example : tests check_35ace803d647_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第三十条（节选）　鼓励畜禽散养农户采取以种定养、种养循环的方式实现畜禽粪污资源化利用。
鼓励事项
-/
def check_1b8df62c3d2f_30 : Rule := ⟨.encourage, "", none, "畜禽散养农户采取以种定养、种养循环的方式实现畜禽粪污资源化利用"⟩
theorem rule_1b8df62c3d2f_30 (e : Evidence) (c : Claim) :
    review check_1b8df62c3d2f_30 e c = .matchesText ↔ applies check_1b8df62c3d2f_30 e c :=
  matches_iff check_1b8df62c3d2f_30 e c
example : tests check_1b8df62c3d2f_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
