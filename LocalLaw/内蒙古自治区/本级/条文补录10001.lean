import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七十一条（节选）　代表在各种会议上应当围绕会议议题发言。
义务限定核对·所涉对象
-/
def check_f3c0ede61e6b_71 : Rule :=
  ⟨"代表在各种会议上应当", .target, "围绕会议议题发言"⟩
theorem rule_f3c0ede61e6b_71 (e : Evidence) :
    (review check_f3c0ede61e6b_71 e = .matched ↔
      e.scope check_f3c0ede61e6b_71.context = .yes ∧ e.linked = .yes ∧
      e.action check_f3c0ede61e6b_71.conduct = .yes ∧ e.qualification check_f3c0ede61e6b_71.aspect check_f3c0ede61e6b_71.conduct = .yes) ∧
    (review check_f3c0ede61e6b_71 e = .wrongQualification ↔
      e.scope check_f3c0ede61e6b_71.context = .yes ∧ e.linked = .yes ∧
      e.action check_f3c0ede61e6b_71.conduct = .yes ∧ e.qualification check_f3c0ede61e6b_71.aspect check_f3c0ede61e6b_71.conduct = .no) :=
  outcomes check_f3c0ede61e6b_71 e
example : tests check_f3c0ede61e6b_71 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第三十条（节选）　工资集体合同期满前六十日内，双方应当依照本条例规定的程序重新进行工资集体协商，签订工资集体合同。
义务限定核对·依据或标准
-/
def check_4a1dbb6d9782_30 : Rule :=
  ⟨"工资集体合同期满前六十日内，双方应当", .basis, "依照本条例规定的程序重新进行工资集体协商，签订工资集体合同"⟩
theorem rule_4a1dbb6d9782_30 (e : Evidence) :
    (review check_4a1dbb6d9782_30 e = .matched ↔
      e.scope check_4a1dbb6d9782_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_4a1dbb6d9782_30.conduct = .yes ∧ e.qualification check_4a1dbb6d9782_30.aspect check_4a1dbb6d9782_30.conduct = .yes) ∧
    (review check_4a1dbb6d9782_30 e = .wrongQualification ↔
      e.scope check_4a1dbb6d9782_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_4a1dbb6d9782_30.conduct = .yes ∧ e.qualification check_4a1dbb6d9782_30.aspect check_4a1dbb6d9782_30.conduct = .no) :=
  outcomes check_4a1dbb6d9782_30 e
example : tests check_4a1dbb6d9782_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第三条（节选）　供销合作社应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持为农牧服务根本宗旨，坚持合作经济基本属性，遵循自愿、民主、平等、互利的原则。
义务限定核对·原则要求
-/
def check_a4a016223cd9_3 : Rule :=
  ⟨"供销合作社应当", .principle, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持为农牧服务根本宗旨，坚持合作经济基本属性，遵循自愿、民主、平等、互利的原则"⟩
theorem rule_a4a016223cd9_3 (e : Evidence) :
    (review check_a4a016223cd9_3 e = .matched ↔
      e.scope check_a4a016223cd9_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_a4a016223cd9_3.conduct = .yes ∧ e.qualification check_a4a016223cd9_3.aspect check_a4a016223cd9_3.conduct = .yes) ∧
    (review check_a4a016223cd9_3 e = .wrongQualification ↔
      e.scope check_a4a016223cd9_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_a4a016223cd9_3.conduct = .yes ∧ e.qualification check_a4a016223cd9_3.aspect check_a4a016223cd9_3.conduct = .no) :=
  outcomes check_a4a016223cd9_3 e
example : tests check_a4a016223cd9_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第十八条（节选）　建设单位对交通运输主管部门提出的工程质量整改意见应当按期组织整改。
义务限定核对·时机与频次
-/
def check_a1c634755d37_18 : Rule :=
  ⟨"建设单位对交通运输主管部门提出的工程质量整改意见应当", .timing, "按期组织整改"⟩
theorem rule_a1c634755d37_18 (e : Evidence) :
    (review check_a1c634755d37_18 e = .matched ↔
      e.scope check_a1c634755d37_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_a1c634755d37_18.conduct = .yes ∧ e.qualification check_a1c634755d37_18.aspect check_a1c634755d37_18.conduct = .yes) ∧
    (review check_a1c634755d37_18 e = .wrongQualification ↔
      e.scope check_a1c634755d37_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_a1c634755d37_18.conduct = .yes ∧ e.qualification check_a1c634755d37_18.aspect check_a1c634755d37_18.conduct = .no) :=
  outcomes check_a1c634755d37_18 e
example : tests check_a1c634755d37_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第三条（节选）　城镇绿化应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人为本、生态优先、以水定绿、因地制宜、科学规划、节约集约、适度绿化、建管并重的原则，兼顾自然生态效应、休闲游憩需求和历史人文保护。
义务限定核对·原则要求
-/
def check_06852a159302_3 : Rule :=
  ⟨"城镇绿化应当", .principle, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人为本、生态优先、以水定绿、因地制宜、科学规划、节约集约、适度绿化、建管并重的原则，兼顾自然生态效应、休闲游憩需求和历史人文保护"⟩
theorem rule_06852a159302_3 (e : Evidence) :
    (review check_06852a159302_3 e = .matched ↔
      e.scope check_06852a159302_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_06852a159302_3.conduct = .yes ∧ e.qualification check_06852a159302_3.aspect check_06852a159302_3.conduct = .yes) ∧
    (review check_06852a159302_3 e = .wrongQualification ↔
      e.scope check_06852a159302_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_06852a159302_3.conduct = .yes ∧ e.qualification check_06852a159302_3.aspect check_06852a159302_3.conduct = .no) :=
  outcomes check_06852a159302_3 e
example : tests check_06852a159302_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
