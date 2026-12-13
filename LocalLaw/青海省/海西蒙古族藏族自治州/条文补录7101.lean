import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第一条（节选）　为了规范自治州人民代表大会及其常务委员会的立法活动，提高立法质量和效率，发挥立法的引领和推动作用，全面推进依法治州，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》等有关规定，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d757626c2e2_1 : Rule :=
  ⟨"规范自治州人民代表大会及其常务委员会的立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "全面推进依法治州"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》等有关规定"), (some "结合本州实际")⟩
theorem rule_8d757626c2e2_1 (e : Evidence) :
    review check_8d757626c2e2_1 e = .allSupported ↔ aligned check_8d757626c2e2_1 e :=
  allSupported_iff check_8d757626c2e2_1 e
example : tests check_8d757626c2e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第一条（节选）　为了加强水资源的开发、利用、节约和保护，防治水害，实现水资源的可持续利用，根据《中华人民共和国水法》等法律法规规定，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c97cf09bbbb_1 : Rule :=
  ⟨"加强水资源的开发、利用、节约和保护", "防治水害", ["实现水资源的可持续利用"], (some "根据《中华人民共和国水法》等法律法规规定"), (some "结合本州实际")⟩
theorem rule_0c97cf09bbbb_1 (e : Evidence) :
    review check_0c97cf09bbbb_1 e = .allSupported ↔ aligned check_0c97cf09bbbb_1 e :=
  allSupported_iff check_0c97cf09bbbb_1 e
example : tests check_0c97cf09bbbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《青海省消防条例》等有关法律法规，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_edf68f6de4a6_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《青海省消防条例》等有关法律法规"), (some "结合本州实际")⟩
theorem rule_edf68f6de4a6_1 (e : Evidence) :
    review check_edf68f6de4a6_1 e = .allSupported ↔ aligned check_edf68f6de4a6_1 e :=
  allSupported_iff check_edf68f6de4a6_1 e
example : tests check_edf68f6de4a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
