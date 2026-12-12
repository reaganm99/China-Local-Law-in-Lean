import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第七条（节选）　市、县（区）人民政府和有关部门应当构建亲清统一的新型政商关系，通过举办新安茶会、常态化派出企业服务专员等方式，听取市场主体的反映和诉求，依法帮助其解决问题。
层级履行核对
-/
def check_8c9207a71c16_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "构建亲清统一的新型政商关系，通过举办新安茶会、常态化派出企业服务专员等方式，听取市场主体的反映和诉求，依法帮助其解决问题"⟩
theorem rule_8c9207a71c16_7 (e : Evidence) :
    review check_8c9207a71c16_7 e = .differentLevel ↔
    (e check_8c9207a71c16_7).area = .yes ∧ ∃ k, (e check_8c9207a71c16_7).category = some k ∧
      k ∉ check_8c9207a71c16_7.named := other_level_iff check_8c9207a71c16_7 e
example : tests check_8c9207a71c16_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第九条（节选）　市、县（区）人民政府文化和旅游主管部门应当每五年开展一次非物质文化遗产调查。
层级履行核对
-/
def check_d51081f77de1_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "文化和旅游主管部门"), false, .duty, "每五年开展一次非物质文化遗产调查"⟩
theorem rule_d51081f77de1_9 (e : Evidence) :
    review check_d51081f77de1_9 e = .differentLevel ↔
    (e check_d51081f77de1_9).area = .yes ∧ ∃ k, (e check_d51081f77de1_9).category = some k ∧
      k ∉ check_d51081f77de1_9.named := other_level_iff check_d51081f77de1_9 e
example : tests check_d51081f77de1_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十条（节选）　市、县（区）人民政府应当依法认定本级非物质文化遗产代表性项目（以下简称代表性项目），建立本级代表性项目名录。
层级履行核对
-/
def check_d51081f77de1_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依法认定本级非物质文化遗产代表性项目（以下简称代表性项目），建立本级代表性项目名录"⟩
theorem rule_d51081f77de1_10 (e : Evidence) :
    review check_d51081f77de1_10 e = .differentLevel ↔
    (e check_d51081f77de1_10).area = .yes ∧ ∃ k, (e check_d51081f77de1_10).category = some k ∧
      k ∉ check_d51081f77de1_10.named := other_level_iff check_d51081f77de1_10 e
example : tests check_d51081f77de1_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第十条（节选）　市、区人民政府应当通过政策引导、资金扶助等方式促进历史建筑合理利用。
层级履行核对
-/
def check_0a4f9a15755d_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "通过政策引导、资金扶助等方式促进历史建筑合理利用"⟩
theorem rule_0a4f9a15755d_10 (e : Evidence) :
    review check_0a4f9a15755d_10 e = .differentLevel ↔
    (e check_0a4f9a15755d_10).area = .yes ∧ ∃ k, (e check_0a4f9a15755d_10).category = some k ∧
      k ∉ check_0a4f9a15755d_10.named := other_level_iff check_0a4f9a15755d_10 e
example : tests check_0a4f9a15755d_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第二十一条（节选）　市、区人民政府应当优化老街管理机制，按照特色化、差异化要求，引入有利于屯溪老街历史文化保护和传承的经营业态。
层级履行核对
-/
def check_0a4f9a15755d_21 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "优化老街管理机制，按照特色化、差异化要求，引入有利于屯溪老街历史文化保护和传承的经营业态"⟩
theorem rule_0a4f9a15755d_21 (e : Evidence) :
    review check_0a4f9a15755d_21 e = .differentLevel ↔
    (e check_0a4f9a15755d_21).area = .yes ∧ ∃ k, (e check_0a4f9a15755d_21).category = some k ∧
      k ∉ check_0a4f9a15755d_21.named := other_level_iff check_0a4f9a15755d_21 e
example : tests check_0a4f9a15755d_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第二十一条（节选）　市、县（区）人民政府应当坚持开展爱国卫生运动，改善人居环境，完善公共卫生设施，倡导良好饮食习惯，维护社会心理健康，提高公民的文明卫生素质。
层级履行核对
-/
def check_96bf4bd3dc1d_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持开展爱国卫生运动，改善人居环境，完善公共卫生设施，倡导良好饮食习惯，维护社会心理健康，提高公民的文明卫生素质"⟩
theorem rule_96bf4bd3dc1d_21 (e : Evidence) :
    review check_96bf4bd3dc1d_21 e = .differentLevel ↔
    (e check_96bf4bd3dc1d_21).area = .yes ∧ ∃ k, (e check_96bf4bd3dc1d_21).category = some k ∧
      k ∉ check_96bf4bd3dc1d_21.named := other_level_iff check_96bf4bd3dc1d_21 e
example : tests check_96bf4bd3dc1d_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
