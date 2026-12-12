import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第四十三条（节选）　提倡业主大会通过统一的招标投标平台选聘物业服务企业。
单项政策用词核对
-/
def check_0d36b2fd5de1_43 : Rule :=
  ⟨"", "业主大会通过统一的招标投标平台选聘物业服务企业", .promote, none⟩
theorem rule_0d36b2fd5de1_43 (e : Evidence) (t : Term) :
    review check_0d36b2fd5de1_43 e t = .stated ↔
    e.applies check_0d36b2fd5de1_43 = .yes ∧ e.matchesTopic check_0d36b2fd5de1_43 = .yes ∧
    (t = check_0d36b2fd5de1_43.main ∨ check_0d36b2fd5de1_43.paired = some t) :=
  stated_iff check_0d36b2fd5de1_43 e t
example : tests check_0d36b2fd5de1_43 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第八条（节选）　鼓励和支持供水行业协会、节约用水社会组织依法开展活动，发挥服务、引导和监督作用，促进本市供节水行业持续健康发展。
两项政策用词核对
-/
def check_489c86034bc0_8 : Rule :=
  ⟨"", "供水行业协会、节约用水社会组织依法开展活动，发挥服务、引导和监督作用，促进本市供节水行业持续健康发展", .encourage, (some .support)⟩
theorem rule_489c86034bc0_8 (e : Evidence) (t : Term) :
    review check_489c86034bc0_8 e t = .stated ↔
    e.applies check_489c86034bc0_8 = .yes ∧ e.matchesTopic check_489c86034bc0_8 = .yes ∧
    (t = check_489c86034bc0_8.main ∨ check_489c86034bc0_8.paired = some t) :=
  stated_iff check_489c86034bc0_8 e t
example : tests check_489c86034bc0_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第九条（节选）　鼓励行业协会商会发挥引导示范作用，积极参与固体废物污染环境防治社会治理，并督促企业加强自律。
单项政策用词核对
-/
def check_121b064c85d5_9 : Rule :=
  ⟨"", "行业协会商会发挥引导示范作用，积极参与固体废物污染环境防治社会治理，并督促企业加强自律", .encourage, none⟩
theorem rule_121b064c85d5_9 (e : Evidence) (t : Term) :
    review check_121b064c85d5_9 e t = .stated ↔
    e.applies check_121b064c85d5_9 = .yes ∧ e.matchesTopic check_121b064c85d5_9 = .yes ∧
    (t = check_121b064c85d5_9.main ∨ check_121b064c85d5_9.paired = some t) :=
  stated_iff check_121b064c85d5_9 e t
example : tests check_121b064c85d5_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十条（节选）　鼓励和支持固体废物污染环境防治和风险防控的科学研究、技术研发、成果转化和推广应用，推动固体废物污染环境防治技术进步，加强固体废物污染环境防治科技支撑。
两项政策用词核对
-/
def check_121b064c85d5_10 : Rule :=
  ⟨"", "固体废物污染环境防治和风险防控的科学研究、技术研发、成果转化和推广应用，推动固体废物污染环境防治技术进步，加强固体废物污染环境防治科技支撑", .encourage, (some .support)⟩
theorem rule_121b064c85d5_10 (e : Evidence) (t : Term) :
    review check_121b064c85d5_10 e t = .stated ↔
    e.applies check_121b064c85d5_10 = .yes ∧ e.matchesTopic check_121b064c85d5_10 = .yes ∧
    (t = check_121b064c85d5_10.main ∨ check_121b064c85d5_10.paired = some t) :=
  stated_iff check_121b064c85d5_10 e t
example : tests check_121b064c85d5_10 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十三条（节选）　鼓励相关部门、机构和社会组织开发适合女性发展的文化艺术、技能技术等课程体系，创新在线教育、远程教育等教育模式，为有需要的妇女提供学习资源和时间便利。
单项政策用词核对
-/
def check_b4f23f7b5c93_23 : Rule :=
  ⟨"", "相关部门、机构和社会组织开发适合女性发展的文化艺术、技能技术等课程体系，创新在线教育、远程教育等教育模式，为有需要的妇女提供学习资源和时间便利", .encourage, none⟩
theorem rule_b4f23f7b5c93_23 (e : Evidence) (t : Term) :
    review check_b4f23f7b5c93_23 e t = .stated ↔
    e.applies check_b4f23f7b5c93_23 = .yes ∧ e.matchesTopic check_b4f23f7b5c93_23 = .yes ∧
    (t = check_b4f23f7b5c93_23.main ∨ check_b4f23f7b5c93_23.paired = some t) :=
  stated_iff check_b4f23f7b5c93_23 e t
example : tests check_b4f23f7b5c93_23 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十八条（节选）　鼓励用人单位创造灵活就业岗位，为有需要的女职工提供便利。
单项政策用词核对
-/
def check_b4f23f7b5c93_38 : Rule :=
  ⟨"", "用人单位创造灵活就业岗位，为有需要的女职工提供便利", .encourage, none⟩
theorem rule_b4f23f7b5c93_38 (e : Evidence) (t : Term) :
    review check_b4f23f7b5c93_38 e t = .stated ↔
    e.applies check_b4f23f7b5c93_38 = .yes ∧ e.matchesTopic check_b4f23f7b5c93_38 = .yes ∧
    (t = check_b4f23f7b5c93_38.main ∨ check_b4f23f7b5c93_38.paired = some t) :=
  stated_iff check_b4f23f7b5c93_38 e t
example : tests check_b4f23f7b5c93_38 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第三十四条（节选）　鼓励对民用建筑的屋顶、外墙面等部位实施绿化，降低建筑能耗。
单项政策用词核对
-/
def check_4ac63fd6c002_34 : Rule :=
  ⟨"", "对民用建筑的屋顶、外墙面等部位实施绿化，降低建筑能耗", .encourage, none⟩
theorem rule_4ac63fd6c002_34 (e : Evidence) (t : Term) :
    review check_4ac63fd6c002_34 e t = .stated ↔
    e.applies check_4ac63fd6c002_34 = .yes ∧ e.matchesTopic check_4ac63fd6c002_34 = .yes ∧
    (t = check_4ac63fd6c002_34.main ∨ check_4ac63fd6c002_34.paired = some t) :=
  stated_iff check_4ac63fd6c002_34 e t
example : tests check_4ac63fd6c002_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四十六条（节选）　支持知识产权服务业集聚区和知识产权服务出口基地的建设，引导知识产权服务链上下游优势互补、多业态协同发展，构建区域特色服务体系。
单项政策用词核对
-/
def check_719bc0378481_46 : Rule :=
  ⟨"", "知识产权服务业集聚区和知识产权服务出口基地的建设，引导知识产权服务链上下游优势互补、多业态协同发展，构建区域特色服务体系", .support, none⟩
theorem rule_719bc0378481_46 (e : Evidence) (t : Term) :
    review check_719bc0378481_46 e t = .stated ↔
    e.applies check_719bc0378481_46 = .yes ∧ e.matchesTopic check_719bc0378481_46 = .yes ∧
    (t = check_719bc0378481_46.main ∨ check_719bc0378481_46.paired = some t) :=
  stated_iff check_719bc0378481_46 e t
example : tests check_719bc0378481_46 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第七条（节选）　提倡采用新技术、新材料、新工艺、新设备，提高管线管理的科学技术水平，实现城市集约化建设和管线智能化管理。
单项政策用词核对
-/
def check_6713cf1183f8_7 : Rule :=
  ⟨"", "采用新技术、新材料、新工艺、新设备，提高管线管理的科学技术水平，实现城市集约化建设和管线智能化管理", .promote, none⟩
theorem rule_6713cf1183f8_7 (e : Evidence) (t : Term) :
    review check_6713cf1183f8_7 e t = .stated ↔
    e.applies check_6713cf1183f8_7 = .yes ∧ e.matchesTopic check_6713cf1183f8_7 = .yes ∧
    (t = check_6713cf1183f8_7.main ∨ check_6713cf1183f8_7.paired = some t) :=
  stated_iff check_6713cf1183f8_7 e t
example : tests check_6713cf1183f8_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
