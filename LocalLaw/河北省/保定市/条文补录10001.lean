import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十二条（节选）　管委会应当根据国土空间总体规划及相关专项规划，结合发展需要，对高新区的城市建设、产业发展、生态保护、历史文化保护等进行统一规划。
义务限定核对·依据或标准
-/
def check_06886133f445_12 : Rule :=
  ⟨"管委会应当", .basis, "根据国土空间总体规划及相关专项规划，结合发展需要，对高新区的城市建设、产业发展、生态保护、历史文化保护等进行统一规划"⟩
theorem rule_06886133f445_12 (e : Evidence) :
    (review check_06886133f445_12 e = .matched ↔
      e.scope check_06886133f445_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_06886133f445_12.conduct = .yes ∧ e.qualification check_06886133f445_12.aspect check_06886133f445_12.conduct = .yes) ∧
    (review check_06886133f445_12 e = .wrongQualification ↔
      e.scope check_06886133f445_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_06886133f445_12.conduct = .yes ∧ e.qualification check_06886133f445_12.aspect check_06886133f445_12.conduct = .no) :=
  outcomes check_06886133f445_12 e
example : tests check_06886133f445_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第二十二条（节选）　城市公共汽车客运线路站点应当根据线网规划、沿线单位和居住区分布情况，按照方便乘客、站距合理的原则设置。
义务限定核对·依据或标准
-/
def check_5d78b5f33c4b_22 : Rule :=
  ⟨"城市公共汽车客运线路站点应当", .basis, "根据线网规划、沿线单位和居住区分布情况，按照方便乘客、站距合理的原则设置"⟩
theorem rule_5d78b5f33c4b_22 (e : Evidence) :
    (review check_5d78b5f33c4b_22 e = .matched ↔
      e.scope check_5d78b5f33c4b_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d78b5f33c4b_22.conduct = .yes ∧ e.qualification check_5d78b5f33c4b_22.aspect check_5d78b5f33c4b_22.conduct = .yes) ∧
    (review check_5d78b5f33c4b_22 e = .wrongQualification ↔
      e.scope check_5d78b5f33c4b_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d78b5f33c4b_22.conduct = .yes ∧ e.qualification check_5d78b5f33c4b_22.aspect check_5d78b5f33c4b_22.conduct = .no) :=
  outcomes check_5d78b5f33c4b_22 e
example : tests check_5d78b5f33c4b_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第七条（节选）　国家工作人员、社会公众人物、教育工作者等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_2d968b67fcb9_7 : Rule :=
  ⟨"国家工作人员、社会公众人物、教育工作者等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_2d968b67fcb9_7 (e : Evidence) :
    (review check_2d968b67fcb9_7 e = .matched ↔
      e.scope check_2d968b67fcb9_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_2d968b67fcb9_7.conduct = .yes ∧ e.qualification check_2d968b67fcb9_7.aspect check_2d968b67fcb9_7.conduct = .yes) ∧
    (review check_2d968b67fcb9_7 e = .wrongQualification ↔
      e.scope check_2d968b67fcb9_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_2d968b67fcb9_7.conduct = .yes ∧ e.qualification check_2d968b67fcb9_7.aspect check_2d968b67fcb9_7.conduct = .no) :=
  outcomes check_2d968b67fcb9_7 e
example : tests check_2d968b67fcb9_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第二十三条（节选）　河道上的涵闸启闭应当由专职人员操作，固定岗位，明确责任。
义务限定核对·实施方
-/
def check_75e68386fdae_23 : Rule :=
  ⟨"河道上的涵闸启闭应当", .executor, "由专职人员操作，固定岗位，明确责任"⟩
theorem rule_75e68386fdae_23 (e : Evidence) :
    (review check_75e68386fdae_23 e = .matched ↔
      e.scope check_75e68386fdae_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_75e68386fdae_23.conduct = .yes ∧ e.qualification check_75e68386fdae_23.aspect check_75e68386fdae_23.conduct = .yes) ∧
    (review check_75e68386fdae_23 e = .wrongQualification ↔
      e.scope check_75e68386fdae_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_75e68386fdae_23.conduct = .yes ∧ e.qualification check_75e68386fdae_23.aspect check_75e68386fdae_23.conduct = .no) :=
  outcomes check_75e68386fdae_23 e
example : tests check_75e68386fdae_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
