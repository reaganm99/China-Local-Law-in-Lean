import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第七条（节选）　市、县（市）、区人民政府应当把历史文化名城、历史街区和历史建筑保护资金（以下简称保护资金）列入同级财政预算。
层级履行核对
-/
def check_7677cf8e5ebb_7 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "把历史文化名城、历史街区和历史建筑保护资金（以下简称保护资金）列入同级财政预算"⟩
theorem rule_7677cf8e5ebb_7 (e : Evidence) :
    review check_7677cf8e5ebb_7 e = .differentLevel ↔
    (e check_7677cf8e5ebb_7).area = .yes ∧ ∃ k, (e check_7677cf8e5ebb_7).category = some k ∧
      k ∉ check_7677cf8e5ebb_7.named := other_level_iff check_7677cf8e5ebb_7 e
example : tests check_7677cf8e5ebb_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十条（节选）　市、县（市）、区人民政府应当根据当地经济社会发展水平，按照保护规划，改善基础设施、公共服务设施和居住环境。
层级履行核对
-/
def check_7677cf8e5ebb_20 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据当地经济社会发展水平，按照保护规划，改善基础设施、公共服务设施和居住环境"⟩
theorem rule_7677cf8e5ebb_20 (e : Evidence) :
    review check_7677cf8e5ebb_20 e = .differentLevel ↔
    (e check_7677cf8e5ebb_20).area = .yes ∧ ∃ k, (e check_7677cf8e5ebb_20).category = some k ∧
      k ∉ check_7677cf8e5ebb_20.named := other_level_iff check_7677cf8e5ebb_20 e
example : tests check_7677cf8e5ebb_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第七条（节选）　市、县（市）、区人民政府应当按照优先利用地表水，合理开发利用浅层地下水，严格限制开采深层承压地下水的原则，对城市供水水源和应急备用水源实行统一规划、建设和管理。
层级履行核对
-/
def check_1245f874bc44_7 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照优先利用地表水，合理开发利用浅层地下水，严格限制开采深层承压地下水的原则，对城市供水水源和应急备用水源实行统一规划、建设和管理"⟩
theorem rule_1245f874bc44_7 (e : Evidence) :
    review check_1245f874bc44_7 e = .differentLevel ↔
    (e check_1245f874bc44_7).area = .yes ∧ ∃ k, (e check_1245f874bc44_7).category = some k ∧
      k ∉ check_1245f874bc44_7.named := other_level_iff check_1245f874bc44_7 e
example : tests check_1245f874bc44_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第十九条（节选）　市、县（市）区人民政府及其有关部门应当结合城乡环境治理、土地功能更新、基础设施改善等要求，根据国土空间规划，做好违法建设拆除后土地综合利用和城乡环境美化工作。
层级履行核对
-/
def check_8245e507c89a_19 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "结合城乡环境治理、土地功能更新、基础设施改善等要求，根据国土空间规划，做好违法建设拆除后土地综合利用和城乡环境美化工作"⟩
theorem rule_8245e507c89a_19 (e : Evidence) :
    review check_8245e507c89a_19 e = .differentLevel ↔
    (e check_8245e507c89a_19).area = .yes ∧ ∃ k, (e check_8245e507c89a_19).category = some k ∧
      k ∉ check_8245e507c89a_19.named := other_level_iff check_8245e507c89a_19 e
example : tests check_8245e507c89a_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
