import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第八条（节选）　市、县（市、区）人民政府文化主管部门负责定期开展孝文化资源调查，全面掌握其名称、类别、特征、现状等情况。
层级职责核对
-/
def check_14dd5fec70dc_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "文化主管部门"), false, .assignment, "定期开展孝文化资源调查，全面掌握其名称、类别、特征、现状等情况"⟩
theorem rule_14dd5fec70dc_8 (e : Evidence) :
    review check_14dd5fec70dc_8 e = .differentLevel ↔
    (e check_14dd5fec70dc_8).area = .yes ∧ ∃ k, (e check_14dd5fec70dc_8).category = some k ∧
      k ∉ check_14dd5fec70dc_8.named := other_level_iff check_14dd5fec70dc_8 e
example : tests check_14dd5fec70dc_8 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十一条（节选）　市、县（市、区）人民政府文化主管部门应当利用数字信息技术推进孝文化资源数字化采集，建立文本、图片、音频、视频等不同形态的数字档案、数字资源库。
层级履行核对
-/
def check_14dd5fec70dc_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "文化主管部门"), false, .duty, "利用数字信息技术推进孝文化资源数字化采集，建立文本、图片、音频、视频等不同形态的数字档案、数字资源库"⟩
theorem rule_14dd5fec70dc_11 (e : Evidence) :
    review check_14dd5fec70dc_11 e = .differentLevel ↔
    (e check_14dd5fec70dc_11).area = .yes ∧ ∃ k, (e check_14dd5fec70dc_11).category = some k ∧
      k ∉ check_14dd5fec70dc_11.named := other_level_iff check_14dd5fec70dc_11 e
example : tests check_14dd5fec70dc_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当结合实际，持续治理不文明行为，推动形成崇尚文明的良好风尚。
层级履行核对
-/
def check_75944c281c74_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合实际，持续治理不文明行为，推动形成崇尚文明的良好风尚"⟩
theorem rule_75944c281c74_25 (e : Evidence) :
    review check_75944c281c74_25 e = .differentLevel ↔
    (e check_75944c281c74_25).area = .yes ∧ ∃ k, (e check_75944c281c74_25).category = some k ∧
      k ∉ check_75944c281c74_25.named := other_level_iff check_75944c281c74_25 e
example : tests check_75944c281c74_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十五条（节选）　市、县（市、区）人民政府及有关部门应当组建常态化文明劝导队伍，协助做好文明行为宣传、引导、监督等工作。
层级履行核对
-/
def check_75944c281c74_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "组建常态化文明劝导队伍，协助做好文明行为宣传、引导、监督等工作"⟩
theorem rule_75944c281c74_35 (e : Evidence) :
    review check_75944c281c74_35 e = .differentLevel ↔
    (e check_75944c281c74_35).area = .yes ∧ ∃ k, (e check_75944c281c74_35).category = some k ∧
      k ∉ check_75944c281c74_35.named := other_level_iff check_75944c281c74_35 e
example : tests check_75944c281c74_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
