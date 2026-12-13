import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_66b0fbec1776_25 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_66b0fbec1776_25 (e : Evidence) (action : String) :
    (review check_66b0fbec1776_25 e = .refer check_66b0fbec1776_25.referral ↔
      ready check_66b0fbec1776_25 e ∧ e.provision check_66b0fbec1776_25.sources check_66b0fbec1776_25.criterion = .yes) ∧
    (review check_66b0fbec1776_25 e = .applyLocal action ↔ ready check_66b0fbec1776_25 e ∧
      e.provision check_66b0fbec1776_25.sources check_66b0fbec1776_25.criterion = .no ∧
      ∃ c, check_66b0fbec1776_25.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_66b0fbec1776_25 e action
example : tests check_66b0fbec1776_25 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_1f90e138c4ab_26 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_1f90e138c4ab_26 (e : Evidence) (action : String) :
    (review check_1f90e138c4ab_26 e = .refer check_1f90e138c4ab_26.referral ↔
      ready check_1f90e138c4ab_26 e ∧ e.provision check_1f90e138c4ab_26.sources check_1f90e138c4ab_26.criterion = .yes) ∧
    (review check_1f90e138c4ab_26 e = .applyLocal action ↔ ready check_1f90e138c4ab_26 e ∧
      e.provision check_1f90e138c4ab_26.sources check_1f90e138c4ab_26.criterion = .no ∧
      ∃ c, check_1f90e138c4ab_26.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1f90e138c4ab_26 e action
example : tests check_1f90e138c4ab_26 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_7ab21dc29727_31 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_7ab21dc29727_31 (e : Evidence) (action : String) :
    (review check_7ab21dc29727_31 e = .refer check_7ab21dc29727_31.referral ↔
      ready check_7ab21dc29727_31 e ∧ e.provision check_7ab21dc29727_31.sources check_7ab21dc29727_31.criterion = .yes) ∧
    (review check_7ab21dc29727_31 e = .applyLocal action ↔ ready check_7ab21dc29727_31 e ∧
      e.provision check_7ab21dc29727_31.sources check_7ab21dc29727_31.criterion = .no ∧
      ∃ c, check_7ab21dc29727_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7ab21dc29727_31 e action
example : tests check_7ab21dc29727_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_037a28b8c8f0_66 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_037a28b8c8f0_66 (e : Evidence) (action : String) :
    (review check_037a28b8c8f0_66 e = .refer check_037a28b8c8f0_66.referral ↔
      ready check_037a28b8c8f0_66 e ∧ e.provision check_037a28b8c8f0_66.sources check_037a28b8c8f0_66.criterion = .yes) ∧
    (review check_037a28b8c8f0_66 e = .applyLocal action ↔ ready check_037a28b8c8f0_66 e ∧
      e.provision check_037a28b8c8f0_66.sources check_037a28b8c8f0_66.criterion = .no ∧
      ∃ c, check_037a28b8c8f0_66.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_037a28b8c8f0_66 e action
example : tests check_037a28b8c8f0_66 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_e4bb4907277a_37 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_e4bb4907277a_37 (e : Evidence) (action : String) :
    (review check_e4bb4907277a_37 e = .refer check_e4bb4907277a_37.referral ↔
      ready check_e4bb4907277a_37 e ∧ e.provision check_e4bb4907277a_37.sources check_e4bb4907277a_37.criterion = .yes) ∧
    (review check_e4bb4907277a_37 e = .applyLocal action ↔ ready check_e4bb4907277a_37 e ∧
      e.provision check_e4bb4907277a_37.sources check_e4bb4907277a_37.criterion = .no ∧
      ∃ c, check_e4bb4907277a_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e4bb4907277a_37 e action
example : tests check_e4bb4907277a_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_63a70e1be7d2_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_63a70e1be7d2_38 (e : Evidence) (action : String) :
    (review check_63a70e1be7d2_38 e = .refer check_63a70e1be7d2_38.referral ↔
      ready check_63a70e1be7d2_38 e ∧ e.provision check_63a70e1be7d2_38.sources check_63a70e1be7d2_38.criterion = .yes) ∧
    (review check_63a70e1be7d2_38 e = .applyLocal action ↔ ready check_63a70e1be7d2_38 e ∧
      e.provision check_63a70e1be7d2_38.sources check_63a70e1be7d2_38.criterion = .no ∧
      ∃ c, check_63a70e1be7d2_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_63a70e1be7d2_38 e action
example : tests check_63a70e1be7d2_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_868d250f2187_28 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_868d250f2187_28 (e : Evidence) (action : String) :
    (review check_868d250f2187_28 e = .refer check_868d250f2187_28.referral ↔
      ready check_868d250f2187_28 e ∧ e.provision check_868d250f2187_28.sources check_868d250f2187_28.criterion = .yes) ∧
    (review check_868d250f2187_28 e = .applyLocal action ↔ ready check_868d250f2187_28 e ∧
      e.provision check_868d250f2187_28.sources check_868d250f2187_28.criterion = .no ∧
      ∃ c, check_868d250f2187_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_868d250f2187_28 e action
example : tests check_868d250f2187_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_c8b7975faa86_64 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_c8b7975faa86_64 (e : Evidence) (action : String) :
    (review check_c8b7975faa86_64 e = .refer check_c8b7975faa86_64.referral ↔
      ready check_c8b7975faa86_64 e ∧ e.provision check_c8b7975faa86_64.sources check_c8b7975faa86_64.criterion = .yes) ∧
    (review check_c8b7975faa86_64 e = .applyLocal action ↔ ready check_c8b7975faa86_64 e ∧
      e.provision check_c8b7975faa86_64.sources check_c8b7975faa86_64.criterion = .no ∧
      ∃ c, check_c8b7975faa86_64.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c8b7975faa86_64 e action
example : tests check_c8b7975faa86_64 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第三十二条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_a42c22527636_32 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_a42c22527636_32 (e : Evidence) (action : String) :
    (review check_a42c22527636_32 e = .refer check_a42c22527636_32.referral ↔
      ready check_a42c22527636_32 e ∧ e.provision check_a42c22527636_32.sources check_a42c22527636_32.criterion = .yes) ∧
    (review check_a42c22527636_32 e = .applyLocal action ↔ ready check_a42c22527636_32 e ∧
      e.provision check_a42c22527636_32.sources check_a42c22527636_32.criterion = .no ∧
      ∃ c, check_a42c22527636_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a42c22527636_32 e action
example : tests check_a42c22527636_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第十五条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_5592ea641fa4_15 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_5592ea641fa4_15 (e : Evidence) (action : String) :
    (review check_5592ea641fa4_15 e = .refer check_5592ea641fa4_15.referral ↔
      ready check_5592ea641fa4_15 e ∧ e.provision check_5592ea641fa4_15.sources check_5592ea641fa4_15.criterion = .yes) ∧
    (review check_5592ea641fa4_15 e = .applyLocal action ↔ ready check_5592ea641fa4_15 e ∧
      e.provision check_5592ea641fa4_15.sources check_5592ea641fa4_15.criterion = .no ∧
      ∃ c, check_5592ea641fa4_15.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5592ea641fa4_15 e action
example : tests check_5592ea641fa4_15 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
