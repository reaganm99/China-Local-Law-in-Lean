import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第三十九条（节选）　机动车驾驶人在专用停车场停车的，应当遵守相关管理制度，
规定要求核对
-/
def check_ca3aba27e2bb_39 : Rule := ⟨.provisions, "机动车驾驶人在专用停车场停车的，", "遵守", "相关管理制度", []⟩
theorem rule_ca3aba27e2bb_39 (e : Evidence) :
    review check_ca3aba27e2bb_39 e = .unmet ↔ gap check_ca3aba27e2bb_39 e :=
  gap_iff check_ca3aba27e2bb_39 e
example : tests check_ca3aba27e2bb_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第十九条（节选）　管理规约和业主大会议事规则应当符合法律、法规的规定，
规定要求核对
-/
def check_cbae8a51b995_19 : Rule := ⟨.provisions, "管理规约和业主大会议事规则", "符合", "法律、法规的规定", []⟩
theorem rule_cbae8a51b995_19 (e : Evidence) :
    review check_cbae8a51b995_19 e = .unmet ↔ gap check_cbae8a51b995_19 e :=
  gap_iff check_cbae8a51b995_19 e
example : tests check_cbae8a51b995_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第四条（节选）　露天市场的设置、经营和监督管理活动，应当遵循政府主导、严格控制、合理布局、属地管理、便民利民的原则。
并列原则核对
-/
def check_c74c73cc40bd_4 : Rule := ⟨.principles, "露天市场的设置、经营和监督管理活动，", "遵循", "政府主导", ["严格控制", "合理布局", "属地管理", "便民利民"]⟩
theorem rule_c74c73cc40bd_4 (e : Evidence) :
    review check_c74c73cc40bd_4 e = .unmet ↔ gap check_c74c73cc40bd_4 e :=
  gap_iff check_c74c73cc40bd_4 e
example : tests check_c74c73cc40bd_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
