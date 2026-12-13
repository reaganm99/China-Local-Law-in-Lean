import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十一条（节选）　对重点督办的代表建议、批评和意见，承办单位主要负责人应当作为第一责任人负责研究办理，加强组织协调，提高办理实效。
义务限定核对·用途限定
-/
def check_f8b6c7fc22d6_31 : Rule :=
  ⟨"对重点督办的代表建议、批评和意见，承办单位主要负责人应当", .purpose, "作为第一责任人负责研究办理，加强组织协调，提高办理实效"⟩
theorem rule_f8b6c7fc22d6_31 (e : Evidence) :
    (review check_f8b6c7fc22d6_31 e = .matched ↔
      e.scope check_f8b6c7fc22d6_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_f8b6c7fc22d6_31.conduct = .yes ∧ e.qualification check_f8b6c7fc22d6_31.aspect check_f8b6c7fc22d6_31.conduct = .yes) ∧
    (review check_f8b6c7fc22d6_31 e = .wrongQualification ↔
      e.scope check_f8b6c7fc22d6_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_f8b6c7fc22d6_31.conduct = .yes ∧ e.qualification check_f8b6c7fc22d6_31.aspect check_f8b6c7fc22d6_31.conduct = .no) :=
  outcomes check_f8b6c7fc22d6_31 e
example : tests check_f8b6c7fc22d6_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第四条（节选）　捐赠人捐赠和受赠单位接受捐赠，必须遵守法律、法规，符合国家和社会公共利益。
义务限定核对·依据或标准
-/
def check_0d49b7259674_4 : Rule :=
  ⟨"捐赠人捐赠和受赠单位接受捐赠，必须", .basis, "遵守法律、法规，符合国家和社会公共利益"⟩
theorem rule_0d49b7259674_4 (e : Evidence) :
    (review check_0d49b7259674_4 e = .matched ↔
      e.scope check_0d49b7259674_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_0d49b7259674_4.conduct = .yes ∧ e.qualification check_0d49b7259674_4.aspect check_0d49b7259674_4.conduct = .yes) ∧
    (review check_0d49b7259674_4 e = .wrongQualification ↔
      e.scope check_0d49b7259674_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_0d49b7259674_4.conduct = .yes ∧ e.qualification check_0d49b7259674_4.aspect check_0d49b7259674_4.conduct = .no) :=
  outcomes check_0d49b7259674_4 e
example : tests check_0d49b7259674_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十条（节选）　市市政行政主管部门应当根据市政工程设施建设规划制定市政工程设施年度建设计划，经市人民政府批准后组织实施。
义务限定核对·依据或标准
-/
def check_18b1a9e58074_10 : Rule :=
  ⟨"市市政行政主管部门应当", .basis, "根据市政工程设施建设规划制定市政工程设施年度建设计划，经市人民政府批准后组织实施"⟩
theorem rule_18b1a9e58074_10 (e : Evidence) :
    (review check_18b1a9e58074_10 e = .matched ↔
      e.scope check_18b1a9e58074_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_18b1a9e58074_10.conduct = .yes ∧ e.qualification check_18b1a9e58074_10.aspect check_18b1a9e58074_10.conduct = .yes) ∧
    (review check_18b1a9e58074_10 e = .wrongQualification ↔
      e.scope check_18b1a9e58074_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_18b1a9e58074_10.conduct = .yes ∧ e.qualification check_18b1a9e58074_10.aspect check_18b1a9e58074_10.conduct = .no) :=
  outcomes check_18b1a9e58074_10 e
example : tests check_18b1a9e58074_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第三十二条（节选）　市中级人民法院、市人民检察院、厦门海事法院应当会同市生态环境、市自然资源和规划、市海洋发展等部门和机构，加强协同配合，依托生态司法协同保护平台，构建生态司法保护和行政保护良性互动长效机制，提升海陆生态环境保护一体化效能。
义务限定核对·共同参与
-/
def check_e3ad5a99602b_32 : Rule :=
  ⟨"市中级人民法院、市人民检察院、厦门海事法院应当", .joint, "会同市生态环境、市自然资源和规划、市海洋发展等部门和机构，加强协同配合，依托生态司法协同保护平台，构建生态司法保护和行政保护良性互动长效机制，提升海陆生态环境保护一体化效能"⟩
theorem rule_e3ad5a99602b_32 (e : Evidence) :
    (review check_e3ad5a99602b_32 e = .matched ↔
      e.scope check_e3ad5a99602b_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_e3ad5a99602b_32.conduct = .yes ∧ e.qualification check_e3ad5a99602b_32.aspect check_e3ad5a99602b_32.conduct = .yes) ∧
    (review check_e3ad5a99602b_32 e = .wrongQualification ↔
      e.scope check_e3ad5a99602b_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_e3ad5a99602b_32.conduct = .yes ∧ e.qualification check_e3ad5a99602b_32.aspect check_e3ad5a99602b_32.conduct = .no) :=
  outcomes check_e3ad5a99602b_32 e
example : tests check_e3ad5a99602b_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

end LocalLaw.Supplement
