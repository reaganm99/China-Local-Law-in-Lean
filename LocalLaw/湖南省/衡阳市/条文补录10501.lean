import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第二十五条（节选）　违反本条例的其他行为，法律法规已有行政处罚的，从其规定。
有外部责任规定时转引
-/
def check_d9b303518fd9_25 : Rule :=
  ⟨"违反本条例的其他行为", "法律法规", "已有行政处罚的", "从其规定", none⟩
theorem rule_d9b303518fd9_25 (e : Evidence) (action : String) :
    (review check_d9b303518fd9_25 e = .refer check_d9b303518fd9_25.referral ↔
      ready check_d9b303518fd9_25 e ∧ e.provision check_d9b303518fd9_25.sources check_d9b303518fd9_25.criterion = .yes) ∧
    (review check_d9b303518fd9_25 e = .applyLocal action ↔ ready check_d9b303518fd9_25 e ∧
      e.provision check_d9b303518fd9_25.sources check_d9b303518fd9_25.criterion = .no ∧
      ∃ c, check_d9b303518fd9_25.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d9b303518fd9_25 e action
example : tests check_d9b303518fd9_25 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第二十六条（节选）　违反本条例的其他行为，法律法规已有行政处罚的，从其规定。
有外部责任规定时转引
-/
def check_200235256754_26 : Rule :=
  ⟨"违反本条例的其他行为", "法律法规", "已有行政处罚的", "从其规定", none⟩
theorem rule_200235256754_26 (e : Evidence) (action : String) :
    (review check_200235256754_26 e = .refer check_200235256754_26.referral ↔
      ready check_200235256754_26 e ∧ e.provision check_200235256754_26.sources check_200235256754_26.criterion = .yes) ∧
    (review check_200235256754_26 e = .applyLocal action ↔ ready check_200235256754_26 e ∧
      e.provision check_200235256754_26.sources check_200235256754_26.criterion = .no ∧
      ∃ c, check_200235256754_26.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_200235256754_26 e action
example : tests check_200235256754_26 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第三十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照相关法律、法规处罚。
有外部责任规定时转引
-/
def check_9713ae27cae4_33 : Rule :=
  ⟨"违反本条例规定", "法律、法规", "已有处罚规定的", "依照相关法律、法规处罚", none⟩
theorem rule_9713ae27cae4_33 (e : Evidence) (action : String) :
    (review check_9713ae27cae4_33 e = .refer check_9713ae27cae4_33.referral ↔
      ready check_9713ae27cae4_33 e ∧ e.provision check_9713ae27cae4_33.sources check_9713ae27cae4_33.criterion = .yes) ∧
    (review check_9713ae27cae4_33 e = .applyLocal action ↔ ready check_9713ae27cae4_33 e ∧
      e.provision check_9713ae27cae4_33.sources check_9713ae27cae4_33.criterion = .no ∧
      ∃ c, check_9713ae27cae4_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9713ae27cae4_33 e action
example : tests check_9713ae27cae4_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律法规已有行政处罚的，从其规定。
有外部责任规定时转引
-/
def check_0fa6217eeb6c_29 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "已有行政处罚的", "从其规定", none⟩
theorem rule_0fa6217eeb6c_29 (e : Evidence) (action : String) :
    (review check_0fa6217eeb6c_29 e = .refer check_0fa6217eeb6c_29.referral ↔
      ready check_0fa6217eeb6c_29 e ∧ e.provision check_0fa6217eeb6c_29.sources check_0fa6217eeb6c_29.criterion = .yes) ∧
    (review check_0fa6217eeb6c_29 e = .applyLocal action ↔ ready check_0fa6217eeb6c_29 e ∧
      e.provision check_0fa6217eeb6c_29.sources check_0fa6217eeb6c_29.criterion = .no ∧
      ∃ c, check_0fa6217eeb6c_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0fa6217eeb6c_29 e action
example : tests check_0fa6217eeb6c_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第四十二条（节选）　违反本条例的其他行为，法律、法规已有行政处罚的，从其规定。
有外部责任规定时转引
-/
def check_6354d1eb0403_42 : Rule :=
  ⟨"违反本条例的其他行为", "法律、法规", "已有行政处罚的", "从其规定", none⟩
theorem rule_6354d1eb0403_42 (e : Evidence) (action : String) :
    (review check_6354d1eb0403_42 e = .refer check_6354d1eb0403_42.referral ↔
      ready check_6354d1eb0403_42 e ∧ e.provision check_6354d1eb0403_42.sources check_6354d1eb0403_42.criterion = .yes) ∧
    (review check_6354d1eb0403_42 e = .applyLocal action ↔ ready check_6354d1eb0403_42 e ∧
      e.provision check_6354d1eb0403_42.sources check_6354d1eb0403_42.criterion = .no ∧
      ∃ c, check_6354d1eb0403_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6354d1eb0403_42 e action
example : tests check_6354d1eb0403_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律法规已有行政处罚的，从其规定。
有外部责任规定时转引
-/
def check_bb257f50462f_27 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "已有行政处罚的", "从其规定", none⟩
theorem rule_bb257f50462f_27 (e : Evidence) (action : String) :
    (review check_bb257f50462f_27 e = .refer check_bb257f50462f_27.referral ↔
      ready check_bb257f50462f_27 e ∧ e.provision check_bb257f50462f_27.sources check_bb257f50462f_27.criterion = .yes) ∧
    (review check_bb257f50462f_27 e = .applyLocal action ↔ ready check_bb257f50462f_27 e ∧
      e.provision check_bb257f50462f_27.sources check_bb257f50462f_27.criterion = .no ∧
      ∃ c, check_bb257f50462f_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bb257f50462f_27 e action
example : tests check_bb257f50462f_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
