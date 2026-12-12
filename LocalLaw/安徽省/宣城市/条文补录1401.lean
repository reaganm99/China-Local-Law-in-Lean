import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第十九条（节选）　城乡规划主管部门审批沿街新建、改建、扩建建筑外立面设计方案，涉及预留户外广告和招牌位置的，应当遵守户外广告设置规划的规定，
规划方案核对
-/
def check_48202f8019e7_19 : Rule := ⟨.planning, "城乡规划主管部门审批沿街新建、改建、扩建建筑外立面设计方案，涉及预留户外广告和招牌位置的，", "遵守", "户外广告设置规划的规定", []⟩
theorem rule_48202f8019e7_19 (e : Evidence) :
    review check_48202f8019e7_19 e = .unmet ↔ gap check_48202f8019e7_19 e :=
  gap_iff check_48202f8019e7_19 e
example : tests check_48202f8019e7_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十五条（节选）　改造后的养老服务设施应当满足安全、消防等规范要求。
规定要求核对
-/
def check_045075261cb0_15 : Rule := ⟨.provisions, "改造后的养老服务设施", "满足", "安全、消防等规范要求", []⟩
theorem rule_045075261cb0_15 (e : Evidence) :
    review check_045075261cb0_15 e = .unmet ↔ gap check_045075261cb0_15 e :=
  gap_iff check_045075261cb0_15 e
example : tests check_045075261cb0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第十九条（节选）　用作民宿的建筑物应当符合国家和省有关建筑质量安全、防火规范的要求。
规定要求核对
-/
def check_ceaa559ef4f6_19 : Rule := ⟨.provisions, "用作民宿的建筑物", "符合", "国家和省有关建筑质量安全、防火规范的要求", []⟩
theorem rule_ceaa559ef4f6_19 (e : Evidence) :
    review check_ceaa559ef4f6_19 e = .unmet ↔ gap check_ceaa559ef4f6_19 e :=
  gap_iff check_ceaa559ef4f6_19 e
example : tests check_ceaa559ef4f6_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
