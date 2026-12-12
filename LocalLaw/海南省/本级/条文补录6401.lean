import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第十六条（节选）　鼓励其他有条件的旅馆配置无障碍客房，并作为旅馆评星评比的内容。
单项政策用词核对
-/
def check_a5a87b670d7f_16 : Rule :=
  ⟨"", "其他有条件的旅馆配置无障碍客房，并作为旅馆评星评比的内容", .encourage, none⟩
theorem rule_a5a87b670d7f_16 (e : Evidence) (t : Term) :
    review check_a5a87b670d7f_16 e t = .stated ↔
    e.applies check_a5a87b670d7f_16 = .yes ∧ e.matchesTopic check_a5a87b670d7f_16 = .yes ∧
    (t = check_a5a87b670d7f_16.main ∨ check_a5a87b670d7f_16.paired = some t) :=
  stated_iff check_a5a87b670d7f_16 e t
example : tests check_a5a87b670d7f_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第六条（节选）　鼓励市、县、自治县人民政府开展退塘还林等林地保护修复工作;通过采取与重点生态区域内的非国有林权利人签订森林生态保护补偿协议等方式，推行商品林赎买。
单项政策用词核对
-/
def check_edc8d98f497f_6 : Rule :=
  ⟨"", "市、县、自治县人民政府开展退塘还林等林地保护修复工作;通过采取与重点生态区域内的非国有林权利人签订森林生态保护补偿协议等方式，推行商品林赎买", .encourage, none⟩
theorem rule_edc8d98f497f_6 (e : Evidence) (t : Term) :
    review check_edc8d98f497f_6 e t = .stated ↔
    e.applies check_edc8d98f497f_6 = .yes ∧ e.matchesTopic check_edc8d98f497f_6 = .yes ∧
    (t = check_edc8d98f497f_6.main ∨ check_edc8d98f497f_6.paired = some t) :=
  stated_iff check_edc8d98f497f_6 e t
example : tests check_edc8d98f497f_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
