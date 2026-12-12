import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第十九条（节选）　鼓励和支持农村传统建筑工匠开展技艺传承活动。
鼓励与支持事项
-/
def check_de5ed7ab6582_19 : Rule := ⟨.both, "", none, "农村传统建筑工匠开展技艺传承活动"⟩
theorem rule_de5ed7ab6582_19 (e : Evidence) (c : Claim) :
    review check_de5ed7ab6582_19 e c = .matchesText ↔ applies check_de5ed7ab6582_19 e c :=
  matches_iff check_de5ed7ab6582_19 e c
example : tests check_de5ed7ab6582_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第十条（节选）　鼓励电梯使用单位推进现有在用电梯安装电动自行车进电梯智能阻止系统。
鼓励事项
-/
def check_9e69ad47517e_10 : Rule := ⟨.encourage, "", none, "电梯使用单位推进现有在用电梯安装电动自行车进电梯智能阻止系统"⟩
theorem rule_9e69ad47517e_10 (e : Evidence) (c : Claim) :
    review check_9e69ad47517e_10 e c = .matchesText ↔ applies check_9e69ad47517e_10 e c :=
  matches_iff check_9e69ad47517e_10 e c
example : tests check_9e69ad47517e_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第七条（节选）　鼓励社会资本投资建设停车设施。
鼓励事项
-/
def check_93cc26c20709_7 : Rule := ⟨.encourage, "", none, "社会资本投资建设停车设施"⟩
theorem rule_93cc26c20709_7 (e : Evidence) (c : Claim) :
    review check_93cc26c20709_7 e c = .matchesText ↔ applies check_93cc26c20709_7 e c :=
  matches_iff check_93cc26c20709_7 e c
example : tests check_93cc26c20709_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第十条（节选）　鼓励商业设施、写字楼、体育场馆等场所的停车设施在空闲时段向社会开放。
鼓励事项
-/
def check_93cc26c20709_10 : Rule := ⟨.encourage, "", none, "商业设施、写字楼、体育场馆等场所的停车设施在空闲时段向社会开放"⟩
theorem rule_93cc26c20709_10 (e : Evidence) (c : Claim) :
    review check_93cc26c20709_10 e c = .matchesText ↔ applies check_93cc26c20709_10 e c :=
  matches_iff check_93cc26c20709_10 e c
example : tests check_93cc26c20709_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第十三条（节选）　鼓励政府投资建设的公共停车场免费向社会开放。
鼓励事项
-/
def check_93cc26c20709_13 : Rule := ⟨.encourage, "", none, "政府投资建设的公共停车场免费向社会开放"⟩
theorem rule_93cc26c20709_13 (e : Evidence) (c : Claim) :
    review check_93cc26c20709_13 e c = .matchesText ↔ applies check_93cc26c20709_13 e c :=
  matches_iff check_93cc26c20709_13 e c
example : tests check_93cc26c20709_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第十七条（节选）　鼓励和支持在老旧居民住宅楼的共用部位、群租房等位置和场所安装火灾应急广播、简易水喷淋装置、局部应用自动喷水系统。
鼓励与支持事项
-/
def check_9665922ead78_17 : Rule := ⟨.both, "", none, "在老旧居民住宅楼的共用部位、群租房等位置和场所安装火灾应急广播、简易水喷淋装置、局部应用自动喷水系统"⟩
theorem rule_9665922ead78_17 (e : Evidence) (c : Claim) :
    review check_9665922ead78_17 e c = .matchesText ↔ applies check_9665922ead78_17 e c :=
  matches_iff check_9665922ead78_17 e c
example : tests check_9665922ead78_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十三条（节选）　鼓励具备急救技能的公民对需要急救的人员实施紧急现场救护。
鼓励事项
-/
def check_050614f793e3_23 : Rule := ⟨.encourage, "", none, "具备急救技能的公民对需要急救的人员实施紧急现场救护"⟩
theorem rule_050614f793e3_23 (e : Evidence) (c : Claim) :
    review check_050614f793e3_23 e c = .matchesText ↔ applies check_050614f793e3_23 e c :=
  matches_iff check_050614f793e3_23 e c
example : tests check_050614f793e3_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十五条（节选）　鼓励和支持公民、法人和其他组织以提供资金、技术、劳务等方式参与文明行为促进工作。
鼓励与支持事项
-/
def check_050614f793e3_25 : Rule := ⟨.both, "", none, "公民、法人和其他组织以提供资金、技术、劳务等方式参与文明行为促进工作"⟩
theorem rule_050614f793e3_25 (e : Evidence) (c : Claim) :
    review check_050614f793e3_25 e c = .matchesText ↔ applies check_050614f793e3_25 e c :=
  matches_iff check_050614f793e3_25 e c
example : tests check_050614f793e3_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十一条（节选）　鼓励和支持国家机关、企业事业单位和其他组织在本单位通过设置文明行为宣传栏、荣誉墙、提示牌等方式参与文明行为宣传。
鼓励与支持事项
-/
def check_050614f793e3_31 : Rule := ⟨.both, "", none, "国家机关、企业事业单位和其他组织在本单位通过设置文明行为宣传栏、荣誉墙、提示牌等方式参与文明行为宣传"⟩
theorem rule_050614f793e3_31 (e : Evidence) (c : Claim) :
    review check_050614f793e3_31 e c = .matchesText ↔ applies check_050614f793e3_31 e c :=
  matches_iff check_050614f793e3_31 e c
example : tests check_050614f793e3_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十二条（节选）　鼓励支持国家机关、企业事业单位和社会组织向社会免费开放本单位卫生间、停车泊位、体育设施、场地等。
鼓励与支持事项
-/
def check_050614f793e3_32 : Rule := ⟨.both, "", none, "国家机关、企业事业单位和社会组织向社会免费开放本单位卫生间、停车泊位、体育设施、场地等"⟩
theorem rule_050614f793e3_32 (e : Evidence) (c : Claim) :
    review check_050614f793e3_32 e c = .matchesText ↔ applies check_050614f793e3_32 e c :=
  matches_iff check_050614f793e3_32 e c
example : tests check_050614f793e3_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第二十八条（节选）　鼓励设计日处理能力五万立方米以下的污水处理厂配套建设再生水利用系统。
鼓励事项
-/
def check_e66fd5f03f7b_28 : Rule := ⟨.encourage, "", none, "设计日处理能力五万立方米以下的污水处理厂配套建设再生水利用系统"⟩
theorem rule_e66fd5f03f7b_28 (e : Evidence) (c : Claim) :
    review check_e66fd5f03f7b_28 e c = .matchesText ↔ applies check_e66fd5f03f7b_28 e c :=
  matches_iff check_e66fd5f03f7b_28 e c
example : tests check_e66fd5f03f7b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
