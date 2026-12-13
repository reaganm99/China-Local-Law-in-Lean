import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十条（节选）　立法活动经费应当列入财政预算。
正向行为及其限定核对
-/
def check_e95efa563557_10 : Rule :=
  ⟨"立法活动经费", .duty, none, "列入", "财政预算"⟩
theorem rule_e95efa563557_10 (e : Evidence) :
    review check_e95efa563557_10 e = .fulfilled ∨ review check_e95efa563557_10 e = .exercised ∨
      review check_e95efa563557_10 e = .prohibited ↔ occurred check_e95efa563557_10 e :=
  event_iff check_e95efa563557_10 e
example : tests check_e95efa563557_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十八条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_e95efa563557_58 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_e95efa563557_58 (e : Evidence) :
    review check_e95efa563557_58 e = .fulfilled ∨ review check_e95efa563557_58 e = .exercised ∨
      review check_e95efa563557_58 e = .prohibited ↔ occurred check_e95efa563557_58 e :=
  event_iff check_e95efa563557_58 e
example : tests check_e95efa563557_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第四条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_8bd34c755d81_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_8bd34c755d81_4 (e : Evidence) :
    review check_8bd34c755d81_4 e = .fulfilled ∨ review check_8bd34c755d81_4 e = .exercised ∨
      review check_8bd34c755d81_4 e = .prohibited ↔ occurred check_8bd34c755d81_4 e :=
  event_iff check_8bd34c755d81_4 e
example : tests check_8bd34c755d81_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第十四条（节选）　城市二次供水设施的新建和改造应当采用物联网、大数据、云计算、移动互联网等现代信息技术。
正向行为及其限定核对
-/
def check_8bd34c755d81_14 : Rule :=
  ⟨"城市二次供水设施的新建和改造", .duty, none, "采用", "物联网、大数据、云计算、移动互联网等现代信息技术"⟩
theorem rule_8bd34c755d81_14 (e : Evidence) :
    review check_8bd34c755d81_14 e = .fulfilled ∨ review check_8bd34c755d81_14 e = .exercised ∨
      review check_8bd34c755d81_14 e = .prohibited ↔ occurred check_8bd34c755d81_14 e :=
  event_iff check_8bd34c755d81_14 e
example : tests check_8bd34c755d81_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第二十二条（节选）　任何单位和个人不得危害城市二次供水设施安全，
禁止行为与对象同案核对
-/
def check_8bd34c755d81_22 : Rule :=
  ⟨"任何单位和个人", .ban, none, "危害", "城市二次供水设施安全"⟩
theorem rule_8bd34c755d81_22 (e : Evidence) :
    review check_8bd34c755d81_22 e = .fulfilled ∨ review check_8bd34c755d81_22 e = .exercised ∨
      review check_8bd34c755d81_22 e = .prohibited ↔ occurred check_8bd34c755d81_22 e :=
  event_iff check_8bd34c755d81_22 e
example : tests check_8bd34c755d81_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第八条（节选）　公园内设置水、电、热、燃气、通信等设备设施和其它市政设施，应当符合公园景观和相关安全规范要求，
正向行为及其限定核对
-/
def check_88088082a1b0_8 : Rule :=
  ⟨"公园内设置水、电、热、燃气、通信等设备设施和其它市政设施，", .duty, none, "符合", "公园景观和相关安全规范要求"⟩
theorem rule_88088082a1b0_8 (e : Evidence) :
    review check_88088082a1b0_8 e = .fulfilled ∨ review check_88088082a1b0_8 e = .exercised ∨
      review check_88088082a1b0_8 e = .prohibited ↔ occurred check_88088082a1b0_8 e :=
  event_iff check_88088082a1b0_8 e
example : tests check_88088082a1b0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
