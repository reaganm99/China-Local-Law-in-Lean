import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第九条（节选）　古桂花树经过鉴定，按照下列规定实行分级保护，并予以认定和公布：（一）树龄在五百年以上的实行一级保护，按照有关规定认定和公布；（二）树龄在三百年以上不满五百年的实行二级保护，由市人民政府认定和公布；（三）树龄在一百年以上不满三百年的古桂花树实行三级保护，由县（市、区）人民政府认定和公布。
按项核对办理规定
-/
def check_1d395759dc42_9 : Rule :=
  ⟨"古桂花树经过鉴定，按照下列规定实行分级保护，并予以认定和公布：", .standard, ["树龄在五百年以上的实行一级保护，按照有关规定认定和公布", "树龄在三百年以上不满五百年的实行二级保护，由市人民政府认定和公布", "树龄在一百年以上不满三百年的古桂花树实行三级保护，由县（市、区）人民政府认定和公布"]⟩
theorem rule_1d395759dc42_9 (i : Nat) (e : Evidence) :
    review check_1d395759dc42_9 i e = positive check_1d395759dc42_9.mode ↔
    e.scope check_1d395759dc42_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d395759dc42_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1d395759dc42_9 i e
example : tests check_1d395759dc42_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第十九条（节选）　市、县（市、区）人民政府应当按照下列规定划定古桂花树保护范围：（一）古桂花树的保护范围为不小于树冠垂直投影外延五米的区域；（二）古桂花树群落的保护范围为不小于边缘古桂花树树冠外侧垂直投影外延五米连线的区域；（三）在城市、乡镇规划区或者其他特殊区域内的古桂花树，保护范围根据实际情况划定。
按项核对办理要求
-/
def check_1d395759dc42_19 : Rule :=
  ⟨"市、县（市、区）人民政府应当按照下列规定划定古桂花树保护范围：", .duty, ["古桂花树的保护范围为不小于树冠垂直投影外延五米的区域", "古桂花树群落的保护范围为不小于边缘古桂花树树冠外侧垂直投影外延五米连线的区域", "在城市、乡镇规划区或者其他特殊区域内的古桂花树，保护范围根据实际情况划定"]⟩
theorem rule_1d395759dc42_19 (i : Nat) (e : Evidence) :
    review check_1d395759dc42_19 i e = positive check_1d395759dc42_19.mode ↔
    e.scope check_1d395759dc42_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d395759dc42_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1d395759dc42_19 i e
example : tests check_1d395759dc42_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十三条（节选）　城区内下列山体应当纳入山体保护规划予以保护：（一）自然保护区、风景名胜区、森林公园、城市公园等范围内的山体；（二）饮用水水源保护区、地热资源保护区范围内的山体；（三）历史文化名镇名村、名胜古迹、地质地貌遗迹及不可移动文物保护范围内的山体；（四）天然林、国家生态公益林和地方重点生态公益林范围内的山体；（五）城乡规划、城市绿线规划、环境保护规划确定保护的山体；（六）经评估确定应当保护的其他山体。
按项核对办理要求
-/
def check_a8a6ce332521_13 : Rule :=
  ⟨"城区内下列山体应当纳入山体保护规划予以保护：", .duty, ["自然保护区、风景名胜区、森林公园、城市公园等范围内的山体", "饮用水水源保护区、地热资源保护区范围内的山体", "历史文化名镇名村、名胜古迹、地质地貌遗迹及不可移动文物保护范围内的山体", "天然林、国家生态公益林和地方重点生态公益林范围内的山体", "城乡规划、城市绿线规划、环境保护规划确定保护的山体", "经评估确定应当保护的其他山体"]⟩
theorem rule_a8a6ce332521_13 (i : Nat) (e : Evidence) :
    review check_a8a6ce332521_13 i e = positive check_a8a6ce332521_13.mode ↔
    e.scope check_a8a6ce332521_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8a6ce332521_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a8a6ce332521_13 i e
example : tests check_a8a6ce332521_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
