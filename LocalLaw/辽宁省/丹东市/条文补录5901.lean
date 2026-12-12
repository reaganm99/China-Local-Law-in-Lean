import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第四条（节选）　市人民代表大会遵循在中央的统一领导下、充分发挥地方的主动性积极性的原则，
并列原则分项复核
-/
def check_62d3c5eccecc_4 : Rule :=
  ⟨"市人民代表大会", "遵循", "在中央的统一领导下", "充分发挥地方的主动性积极性", []⟩
theorem rule_62d3c5eccecc_4 (e : Evidence) :
    review check_62d3c5eccecc_4 e = .met ↔ confirmed check_62d3c5eccecc_4 e :=
  met_iff check_62d3c5eccecc_4 e
example : tests check_62d3c5eccecc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第三条（节选）　养老服务坚持以人民为中心的发展思想，遵循党委领导、政府主导、社会协同、市场运作、统筹发展、保障基本、普惠多样、共建共享的原则。
多项原则分项复核
-/
def check_76b65bc62918_3 : Rule :=
  ⟨"养老服务坚持以人民为中心的发展思想，", "遵循", "党委领导", "政府主导", ["社会协同", "市场运作", "统筹发展", "保障基本", "普惠多样", "共建共享"]⟩
theorem rule_76b65bc62918_3 (e : Evidence) :
    review check_76b65bc62918_3 e = .met ↔ confirmed check_76b65bc62918_3 e :=
  met_iff check_76b65bc62918_3 e
example : tests check_76b65bc62918_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第六条（节选）　制定和实施城乡规划，应当遵循依法依规、以人为本、城乡统筹、合理布局、保护生态、节约资源、集约发展、传承历史和先规划后建设的原则，
多项原则分项复核
-/
def check_afed4ad3c930_6 : Rule :=
  ⟨"制定和实施城乡规划，应当", "遵循", "依法依规", "以人为本", ["城乡统筹", "合理布局", "保护生态", "节约资源", "集约发展", "传承历史和先规划后建设"]⟩
theorem rule_afed4ad3c930_6 (e : Evidence) :
    review check_afed4ad3c930_6 e = .met ↔ confirmed check_afed4ad3c930_6 e :=
  met_iff check_afed4ad3c930_6 e
example : tests check_afed4ad3c930_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第三条（节选）　本市机动车停放坚持统筹规划、合理供给、科学管理、严格执法的原则，
多项原则分项复核
-/
def check_29cafb5215a4_3 : Rule :=
  ⟨"本市机动车停放", "坚持", "统筹规划", "合理供给", ["科学管理", "严格执法"]⟩
theorem rule_29cafb5215a4_3 (e : Evidence) :
    review check_29cafb5215a4_3 e = .met ↔ confirmed check_29cafb5215a4_3 e :=
  met_iff check_29cafb5215a4_3 e
example : tests check_29cafb5215a4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第四条（节选）　气候资源保护开发利用应当尊重自然生态规律，遵循统筹规划、保护优先、合理利用、趋利避害的原则。
多项原则分项复核
-/
def check_a57559c58517_4 : Rule :=
  ⟨"气候资源保护开发利用应当尊重自然生态规律，", "遵循", "统筹规划", "保护优先", ["合理利用", "趋利避害"]⟩
theorem rule_a57559c58517_4 (e : Evidence) :
    review check_a57559c58517_4 e = .met ↔ confirmed check_a57559c58517_4 e :=
  met_iff check_a57559c58517_4 e
example : tests check_a57559c58517_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三条（节选）　河道管理坚持全面规划、综合治理、保护优先、合理利用的原则。
多项原则分项复核
-/
def check_094012389146_3 : Rule :=
  ⟨"河道管理", "坚持", "全面规划", "综合治理", ["保护优先", "合理利用"]⟩
theorem rule_094012389146_3 (e : Evidence) :
    review check_094012389146_3 e = .met ↔ confirmed check_094012389146_3 e :=
  met_iff check_094012389146_3 e
example : tests check_094012389146_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
