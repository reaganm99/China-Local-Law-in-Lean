import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第十一条（节选）　城乡人居环境综合治理责任区按照下列规定进行划分和管理：（一）实行城市化管理区域的责任区划分，按照《信阳市城市市容和环境卫生管理条例》的规定执行；（二）各类园区、开发区内的公共区域由管理单位负责；（三）乡村的道路、桥梁、公共广场、公共水域等公共区域由乡镇人民政府、街道办事处负责。
按项核对办理规定
-/
def check_37343e54f7f2_11 : Rule :=
  ⟨"城乡人居环境综合治理责任区按照下列规定进行划分和管理：", .standard, ["实行城市化管理区域的责任区划分，按照《信阳市城市市容和环境卫生管理条例》的规定执行", "各类园区、开发区内的公共区域由管理单位负责", "乡村的道路、桥梁、公共广场、公共水域等公共区域由乡镇人民政府、街道办事处负责"]⟩
theorem rule_37343e54f7f2_11 (i : Nat) (e : Evidence) :
    review check_37343e54f7f2_11 i e = positive check_37343e54f7f2_11.mode ↔
    e.scope check_37343e54f7f2_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_37343e54f7f2_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_37343e54f7f2_11 i e
example : tests check_37343e54f7f2_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第十三条（节选）　公民应当文明旅游，遵守以下规定：（一）尊重当地风俗习惯和宗教信仰；（二）爱护景区设施，服从景区管理；（三）保护名胜古迹、珍贵文物及其他历史文化遗产；（四）保护野生植物，不挖掘采摘野生兰草、映山红等植物；（五）法律、法规规定的其他行为。
按项核对办理要求
-/
def check_75bcef496782_13 : Rule :=
  ⟨"公民应当文明旅游，遵守以下规定：", .duty, ["尊重当地风俗习惯和宗教信仰", "爱护景区设施，服从景区管理", "保护名胜古迹、珍贵文物及其他历史文化遗产", "保护野生植物，不挖掘采摘野生兰草、映山红等植物", "法律、法规规定的其他行为"]⟩
theorem rule_75bcef496782_13 (i : Nat) (e : Evidence) :
    review check_75bcef496782_13 i e = positive check_75bcef496782_13.mode ↔
    e.scope check_75bcef496782_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_75bcef496782_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_75bcef496782_13 i e
example : tests check_75bcef496782_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
