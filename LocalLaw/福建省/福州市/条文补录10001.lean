import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第八条（节选）　特定问题调查委员会组成人员的人选，必须在市人大常委会组成人员和市人民代表大会其他代表中提名。
义务限定核对·时间地点或场合
-/
def check_06b594e3f5ab_8 : Rule :=
  ⟨"特定问题调查委员会组成人员的人选，必须", .occasion, "在市人大常委会组成人员和市人民代表大会其他代表中提名"⟩
theorem rule_06b594e3f5ab_8 (e : Evidence) :
    (review check_06b594e3f5ab_8 e = .matched ↔
      e.scope check_06b594e3f5ab_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_06b594e3f5ab_8.conduct = .yes ∧ e.qualification check_06b594e3f5ab_8.aspect check_06b594e3f5ab_8.conduct = .yes) ∧
    (review check_06b594e3f5ab_8 e = .wrongQualification ↔
      e.scope check_06b594e3f5ab_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_06b594e3f5ab_8.conduct = .yes ∧ e.qualification check_06b594e3f5ab_8.aspect check_06b594e3f5ab_8.conduct = .no) :=
  outcomes check_06b594e3f5ab_8 e
example : tests check_06b594e3f5ab_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第三十九条（节选）　危房改建应当在原有的宅基地范围进行。
义务限定核对·时间地点或场合
-/
def check_563a7d952d40_39 : Rule :=
  ⟨"危房改建应当", .occasion, "在原有的宅基地范围进行"⟩
theorem rule_563a7d952d40_39 (e : Evidence) :
    (review check_563a7d952d40_39 e = .matched ↔
      e.scope check_563a7d952d40_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_563a7d952d40_39.conduct = .yes ∧ e.qualification check_563a7d952d40_39.aspect check_563a7d952d40_39.conduct = .yes) ∧
    (review check_563a7d952d40_39 e = .wrongQualification ↔
      e.scope check_563a7d952d40_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_563a7d952d40_39.conduct = .yes ∧ e.qualification check_563a7d952d40_39.aspect check_563a7d952d40_39.conduct = .no) :=
  outcomes check_563a7d952d40_39 e
example : tests check_563a7d952d40_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第三十条（节选）　学校、家庭和社会应当将志愿服务意识纳入青少年思想道德教育中，鼓励和支持青少年参加力所能及的志愿服务活动。
义务限定核对·处置对象
-/
def check_7493a0f21be0_30 : Rule :=
  ⟨"学校、家庭和社会应当", .subjectMatter, "将志愿服务意识纳入青少年思想道德教育中，鼓励和支持青少年参加力所能及的志愿服务活动"⟩
theorem rule_7493a0f21be0_30 (e : Evidence) :
    (review check_7493a0f21be0_30 e = .matched ↔
      e.scope check_7493a0f21be0_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_7493a0f21be0_30.conduct = .yes ∧ e.qualification check_7493a0f21be0_30.aspect check_7493a0f21be0_30.conduct = .yes) ∧
    (review check_7493a0f21be0_30 e = .wrongQualification ↔
      e.scope check_7493a0f21be0_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_7493a0f21be0_30.conduct = .yes ∧ e.qualification check_7493a0f21be0_30.aspect check_7493a0f21be0_30.conduct = .no) :=
  outcomes check_7493a0f21be0_30 e
example : tests check_7493a0f21be0_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第三十条（节选）　设置人应当在商业广告上公示设置许可证号、日常维护责任人联系电话，接受社会监督。
义务限定核对·时间地点或场合
-/
def check_b3f0046e0a4e_30 : Rule :=
  ⟨"设置人应当", .occasion, "在商业广告上公示设置许可证号、日常维护责任人联系电话，接受社会监督"⟩
theorem rule_b3f0046e0a4e_30 (e : Evidence) :
    (review check_b3f0046e0a4e_30 e = .matched ↔
      e.scope check_b3f0046e0a4e_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3f0046e0a4e_30.conduct = .yes ∧ e.qualification check_b3f0046e0a4e_30.aspect check_b3f0046e0a4e_30.conduct = .yes) ∧
    (review check_b3f0046e0a4e_30 e = .wrongQualification ↔
      e.scope check_b3f0046e0a4e_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3f0046e0a4e_30.conduct = .yes ∧ e.qualification check_b3f0046e0a4e_30.aspect check_b3f0046e0a4e_30.conduct = .no) :=
  outcomes check_b3f0046e0a4e_30 e
example : tests check_b3f0046e0a4e_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三十三条（节选）　市级、县级湿地公园应当根据湿地的功能，划分为保育区、恢复重建区和合理利用区，实行精细化差别管理。
义务限定核对·依据或标准
-/
def check_39f63e2f1184_33 : Rule :=
  ⟨"市级、县级湿地公园应当", .basis, "根据湿地的功能，划分为保育区、恢复重建区和合理利用区，实行精细化差别管理"⟩
theorem rule_39f63e2f1184_33 (e : Evidence) :
    (review check_39f63e2f1184_33 e = .matched ↔
      e.scope check_39f63e2f1184_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_39f63e2f1184_33.conduct = .yes ∧ e.qualification check_39f63e2f1184_33.aspect check_39f63e2f1184_33.conduct = .yes) ∧
    (review check_39f63e2f1184_33 e = .wrongQualification ↔
      e.scope check_39f63e2f1184_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_39f63e2f1184_33.conduct = .yes ∧ e.qualification check_39f63e2f1184_33.aspect check_39f63e2f1184_33.conduct = .no) :=
  outcomes check_39f63e2f1184_33 e
example : tests check_39f63e2f1184_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
