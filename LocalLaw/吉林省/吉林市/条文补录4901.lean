import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十九条（节选）　旅游经营者应当按照合同和服务质量标准向旅游者提供服务，按照评定的等级进行宣传，未经等级评定或者等级评定不合格的，不得使用等级标志和称谓。
先义务后禁止分句核对
-/
def check_ef06595ad1cd_29 : Rule :=
  ⟨⟨"旅游经营者", .must, "按照合同和服务质量标准向旅游者提供服务，按照评定的等级进行宣传，未经等级评定或者等级评定不合格的"⟩, ⟨"旅游经营者", .mustNot, "使用等级标志和称谓"⟩⟩
theorem rule_ef06595ad1cd_29 (e : Evidence) :
    review check_ef06595ad1cd_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ef06595ad1cd_29.first = .yes ∧ e.happened true check_ef06595ad1cd_29.first = desired .must) ∧
      (e.applies false check_ef06595ad1cd_29.second = .yes ∧ e.happened false check_ef06595ad1cd_29.second = desired .mustNot) :=
  both_iff check_ef06595ad1cd_29 e
example : tests check_ef06595ad1cd_29 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第二十条（节选）　餐厨垃圾收运、处置企业应当在市环境卫生行政主管部门的指导和监督下，安装、使用在线视频监控设备，不得擅自拆除、改装、闲置或者损毁。
先义务后禁止分句核对
-/
def check_dd1d8ebdf679_20 : Rule :=
  ⟨⟨"餐厨垃圾收运、处置企业", .must, "在市环境卫生行政主管部门的指导和监督下，安装、使用在线视频监控设备"⟩, ⟨"餐厨垃圾收运、处置企业", .mustNot, "擅自拆除、改装、闲置或者损毁"⟩⟩
theorem rule_dd1d8ebdf679_20 (e : Evidence) :
    review check_dd1d8ebdf679_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_dd1d8ebdf679_20.first = .yes ∧ e.happened true check_dd1d8ebdf679_20.first = desired .must) ∧
      (e.applies false check_dd1d8ebdf679_20.second = .yes ∧ e.happened false check_dd1d8ebdf679_20.second = desired .mustNot) :=
  both_iff check_dd1d8ebdf679_20 e
example : tests check_dd1d8ebdf679_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
