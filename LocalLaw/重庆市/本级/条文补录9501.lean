import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第七条（节选）　用人单位应当依法接受和配合劳动保障监察，如实提供有关情况，不得拒绝和阻碍劳动保障监察。
对应履行行为与禁止行为
-/
def check_4a656ddb1a62_7 : Rule :=
  ⟨"用人单位", "依法接受和配合劳动保障监察，如实提供有关情况", "拒绝和阻碍劳动保障监察"⟩
theorem rule_4a656ddb1a62_7 (e : Evidence) :
    (review check_4a656ddb1a62_7 e = .bothMet ↔
      e.scope check_4a656ddb1a62_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4a656ddb1a62_7.required = .yes ∧ e.occurred check_4a656ddb1a62_7.forbidden = .no) ∧
    (review check_4a656ddb1a62_7 e = .bothFailed ↔
      e.scope check_4a656ddb1a62_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4a656ddb1a62_7.required = .no ∧ e.occurred check_4a656ddb1a62_7.forbidden = .yes) :=
  outcomes check_4a656ddb1a62_7 e
example : tests check_4a656ddb1a62_7 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第三条（节选）　台湾同胞投资应当遵守法律、法规，不得损害国家利益、社会公共利益和他人合法权益。
对应履行行为与禁止行为
-/
def check_da46986c004a_3 : Rule :=
  ⟨"台湾同胞投资", "遵守法律、法规", "损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_da46986c004a_3 (e : Evidence) :
    (review check_da46986c004a_3 e = .bothMet ↔
      e.scope check_da46986c004a_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_da46986c004a_3.required = .yes ∧ e.occurred check_da46986c004a_3.forbidden = .no) ∧
    (review check_da46986c004a_3 e = .bothFailed ↔
      e.scope check_da46986c004a_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_da46986c004a_3.required = .no ∧ e.occurred check_da46986c004a_3.forbidden = .yes) :=
  outcomes check_da46986c004a_3 e
example : tests check_da46986c004a_3 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第十六条（节选）　普通高中、中等职业学校和高等学校，必须招收符合国家规定的录取要求的残疾考生入学，不得因其残疾而拒绝招收。
对应履行行为与禁止行为
-/
def check_f2bf49c1e2d0_16 : Rule :=
  ⟨"普通高中、中等职业学校和高等学校，", "招收符合国家规定的录取要求的残疾考生入学", "因其残疾而拒绝招收"⟩
theorem rule_f2bf49c1e2d0_16 (e : Evidence) :
    (review check_f2bf49c1e2d0_16 e = .bothMet ↔
      e.scope check_f2bf49c1e2d0_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f2bf49c1e2d0_16.required = .yes ∧ e.occurred check_f2bf49c1e2d0_16.forbidden = .no) ∧
    (review check_f2bf49c1e2d0_16 e = .bothFailed ↔
      e.scope check_f2bf49c1e2d0_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f2bf49c1e2d0_16.required = .no ∧ e.occurred check_f2bf49c1e2d0_16.forbidden = .yes) :=
  outcomes check_f2bf49c1e2d0_16 e
example : tests check_f2bf49c1e2d0_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十三条（节选）　从事加工业的经营者应当按照国家规定、双方约定或者商业惯例保证服务质量，按期交货，不得偷工减料、偷换材料或者谎报用工用料。
对应履行行为与禁止行为
-/
def check_04601ef9c3f2_23 : Rule :=
  ⟨"从事加工业的经营者", "按照国家规定、双方约定或者商业惯例保证服务质量，按期交货", "偷工减料、偷换材料或者谎报用工用料"⟩
theorem rule_04601ef9c3f2_23 (e : Evidence) :
    (review check_04601ef9c3f2_23 e = .bothMet ↔
      e.scope check_04601ef9c3f2_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_04601ef9c3f2_23.required = .yes ∧ e.occurred check_04601ef9c3f2_23.forbidden = .no) ∧
    (review check_04601ef9c3f2_23 e = .bothFailed ↔
      e.scope check_04601ef9c3f2_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_04601ef9c3f2_23.required = .no ∧ e.occurred check_04601ef9c3f2_23.forbidden = .yes) :=
  outcomes check_04601ef9c3f2_23 e
example : tests check_04601ef9c3f2_23 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七十四条（节选）　业主、物业使用人应当按照规划自然资源部门批准或者房地产权证载明的用途使用物业，不得擅自改变物业使用性质。
对应履行行为与禁止行为
-/
def check_53b44a05d5c7_74 : Rule :=
  ⟨"业主、物业使用人", "按照规划自然资源部门批准或者房地产权证载明的用途使用物业", "擅自改变物业使用性质"⟩
theorem rule_53b44a05d5c7_74 (e : Evidence) :
    (review check_53b44a05d5c7_74 e = .bothMet ↔
      e.scope check_53b44a05d5c7_74.context = .yes ∧ e.linked = .yes ∧
      e.performed check_53b44a05d5c7_74.required = .yes ∧ e.occurred check_53b44a05d5c7_74.forbidden = .no) ∧
    (review check_53b44a05d5c7_74 e = .bothFailed ↔
      e.scope check_53b44a05d5c7_74.context = .yes ∧ e.linked = .yes ∧
      e.performed check_53b44a05d5c7_74.required = .no ∧ e.occurred check_53b44a05d5c7_74.forbidden = .yes) :=
  outcomes check_53b44a05d5c7_74 e
example : tests check_53b44a05d5c7_74 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第三十八条（节选）　用人单位应当按照不低于国家规定比例的原则，提取、使用培训经费，承担对本单位的职工进行职业教育和技能培训的费用，不得向职工收取培训费用。
对应履行行为与禁止行为
-/
def check_a8a6f7291199_38 : Rule :=
  ⟨"用人单位", "按照不低于国家规定比例的原则，提取、使用培训经费，承担对本单位的职工进行职业教育和技能培训的费用", "向职工收取培训费用"⟩
theorem rule_a8a6f7291199_38 (e : Evidence) :
    (review check_a8a6f7291199_38 e = .bothMet ↔
      e.scope check_a8a6f7291199_38.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a8a6f7291199_38.required = .yes ∧ e.occurred check_a8a6f7291199_38.forbidden = .no) ∧
    (review check_a8a6f7291199_38 e = .bothFailed ↔
      e.scope check_a8a6f7291199_38.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a8a6f7291199_38.required = .no ∧ e.occurred check_a8a6f7291199_38.forbidden = .yes) :=
  outcomes check_a8a6f7291199_38 e
example : tests check_a8a6f7291199_38 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十五条（节选）　建设单位与施工单位应当严格执行经审核通过的航道通航条件影响评价意见，不得擅自变更。
对应履行行为与禁止行为
-/
def check_01b1d183b832_15 : Rule :=
  ⟨"建设单位与施工单位", "严格执行经审核通过的航道通航条件影响评价意见", "擅自变更"⟩
theorem rule_01b1d183b832_15 (e : Evidence) :
    (review check_01b1d183b832_15 e = .bothMet ↔
      e.scope check_01b1d183b832_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_01b1d183b832_15.required = .yes ∧ e.occurred check_01b1d183b832_15.forbidden = .no) ∧
    (review check_01b1d183b832_15 e = .bothFailed ↔
      e.scope check_01b1d183b832_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_01b1d183b832_15.required = .no ∧ e.occurred check_01b1d183b832_15.forbidden = .yes) :=
  outcomes check_01b1d183b832_15 e
example : tests check_01b1d183b832_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十九条（节选）　供水、供电、供气等经营者，应当按照消费者使用的计量器具显示的量值作为结算的依据，不得转嫁户外管线或者其它设施的能源损耗和损失。
对应履行行为与禁止行为
-/
def check_450c84cac489_29 : Rule :=
  ⟨"供水、供电、供气等经营者，", "按照消费者使用的计量器具显示的量值作为结算的依据", "转嫁户外管线或者其它设施的能源损耗和损失"⟩
theorem rule_450c84cac489_29 (e : Evidence) :
    (review check_450c84cac489_29 e = .bothMet ↔
      e.scope check_450c84cac489_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_450c84cac489_29.required = .yes ∧ e.occurred check_450c84cac489_29.forbidden = .no) ∧
    (review check_450c84cac489_29 e = .bothFailed ↔
      e.scope check_450c84cac489_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_450c84cac489_29.required = .no ∧ e.occurred check_450c84cac489_29.forbidden = .yes) :=
  outcomes check_450c84cac489_29 e
example : tests check_450c84cac489_29 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
