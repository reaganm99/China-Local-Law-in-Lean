import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第三十一条（节选）　开办犬只诊疗机构、从事犬只诊疗应当符合国家规定的条件。
义务限定核对·依据或标准
-/
def check_0ed234e1bec3_31 : Rule :=
  ⟨"开办犬只诊疗机构、从事犬只诊疗应当", .basis, "符合国家规定的条件"⟩
theorem rule_0ed234e1bec3_31 (e : Evidence) :
    (review check_0ed234e1bec3_31 e = .matched ↔
      e.scope check_0ed234e1bec3_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ed234e1bec3_31.conduct = .yes ∧ e.qualification check_0ed234e1bec3_31.aspect check_0ed234e1bec3_31.conduct = .yes) ∧
    (review check_0ed234e1bec3_31 e = .wrongQualification ↔
      e.scope check_0ed234e1bec3_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ed234e1bec3_31.conduct = .yes ∧ e.qualification check_0ed234e1bec3_31.aspect check_0ed234e1bec3_31.conduct = .no) :=
  outcomes check_0ed234e1bec3_31 e
example : tests check_0ed234e1bec3_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十六条（节选）　铁路机车车辆鸣笛应当遵守国家有关规定，在铁路机车车辆限制鸣笛区内，除遇危及人身、行车安全等情况外，限制鸣笛。
义务限定核对·依据或标准
-/
def check_c18dfeedc321_36 : Rule :=
  ⟨"铁路机车车辆鸣笛应当", .basis, "遵守国家有关规定，在铁路机车车辆限制鸣笛区内，除遇危及人身、行车安全等情况外，限制鸣笛"⟩
theorem rule_c18dfeedc321_36 (e : Evidence) :
    (review check_c18dfeedc321_36 e = .matched ↔
      e.scope check_c18dfeedc321_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_c18dfeedc321_36.conduct = .yes ∧ e.qualification check_c18dfeedc321_36.aspect check_c18dfeedc321_36.conduct = .yes) ∧
    (review check_c18dfeedc321_36 e = .wrongQualification ↔
      e.scope check_c18dfeedc321_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_c18dfeedc321_36.conduct = .yes ∧ e.qualification check_c18dfeedc321_36.aspect check_c18dfeedc321_36.conduct = .no) :=
  outcomes check_c18dfeedc321_36 e
example : tests check_c18dfeedc321_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十条（节选）　既有管线应当根据实际情况逐步有序迁移至地下综合管廊。
义务限定核对·依据或标准
-/
def check_b6de4ce093af_10 : Rule :=
  ⟨"既有管线应当", .basis, "根据实际情况逐步有序迁移至地下综合管廊"⟩
theorem rule_b6de4ce093af_10 (e : Evidence) :
    (review check_b6de4ce093af_10 e = .matched ↔
      e.scope check_b6de4ce093af_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_b6de4ce093af_10.conduct = .yes ∧ e.qualification check_b6de4ce093af_10.aspect check_b6de4ce093af_10.conduct = .yes) ∧
    (review check_b6de4ce093af_10 e = .wrongQualification ↔
      e.scope check_b6de4ce093af_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_b6de4ce093af_10.conduct = .yes ∧ e.qualification check_b6de4ce093af_10.aspect check_b6de4ce093af_10.conduct = .no) :=
  outcomes check_b6de4ce093af_10 e
example : tests check_b6de4ce093af_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三十九条（节选）　已有的地上管线应当按照规划确定的要求逐步改造入地。
义务限定核对·依据或标准
-/
def check_17f0adbb0342_39 : Rule :=
  ⟨"已有的地上管线应当", .basis, "按照规划确定的要求逐步改造入地"⟩
theorem rule_17f0adbb0342_39 (e : Evidence) :
    (review check_17f0adbb0342_39 e = .matched ↔
      e.scope check_17f0adbb0342_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_17f0adbb0342_39.conduct = .yes ∧ e.qualification check_17f0adbb0342_39.aspect check_17f0adbb0342_39.conduct = .yes) ∧
    (review check_17f0adbb0342_39 e = .wrongQualification ↔
      e.scope check_17f0adbb0342_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_17f0adbb0342_39.conduct = .yes ∧ e.qualification check_17f0adbb0342_39.aspect check_17f0adbb0342_39.conduct = .no) :=
  outcomes check_17f0adbb0342_39 e
example : tests check_17f0adbb0342_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第二十六条（节选）　影响市容市貌或者危及安全的，设置者应当及时整修、加固或者拆除。
义务限定核对·时机与频次
-/
def check_de04d8fbddfd_26 : Rule :=
  ⟨"影响市容市貌或者危及安全的，设置者应当", .timing, "及时整修、加固或者拆除"⟩
theorem rule_de04d8fbddfd_26 (e : Evidence) :
    (review check_de04d8fbddfd_26 e = .matched ↔
      e.scope check_de04d8fbddfd_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_de04d8fbddfd_26.conduct = .yes ∧ e.qualification check_de04d8fbddfd_26.aspect check_de04d8fbddfd_26.conduct = .yes) ∧
    (review check_de04d8fbddfd_26 e = .wrongQualification ↔
      e.scope check_de04d8fbddfd_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_de04d8fbddfd_26.conduct = .yes ∧ e.qualification check_de04d8fbddfd_26.aspect check_de04d8fbddfd_26.conduct = .no) :=
  outcomes check_de04d8fbddfd_26 e
example : tests check_de04d8fbddfd_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

end LocalLaw.Supplement
