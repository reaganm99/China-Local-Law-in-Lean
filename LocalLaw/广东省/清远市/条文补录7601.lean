import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第九条（节选）　英德红茶生产经营者加工英德红茶应当符合相关标准和技术规范要求，
正向行为及其限定核对
-/
def check_91177504fb57_9 : Rule :=
  ⟨"英德红茶生产经营者加工英德红茶", .duty, none, "符合", "相关标准和技术规范要求"⟩
theorem rule_91177504fb57_9 (e : Evidence) :
    review check_91177504fb57_9 e = .fulfilled ∨ review check_91177504fb57_9 e = .exercised ∨
      review check_91177504fb57_9 e = .prohibited ↔ occurred check_91177504fb57_9 e :=
  event_iff check_91177504fb57_9 e
example : tests check_91177504fb57_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_90a8829823c6_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_90a8829823c6_5 (e : Evidence) :
    review check_90a8829823c6_5 e = .fulfilled ∨ review check_90a8829823c6_5 e = .exercised ∨
      review check_90a8829823c6_5 e = .prohibited ↔ occurred check_90a8829823c6_5 e :=
  event_iff check_90a8829823c6_5 e
example : tests check_90a8829823c6_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_90a8829823c6_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_90a8829823c6_9 (e : Evidence) :
    review check_90a8829823c6_9 e = .fulfilled ∨ review check_90a8829823c6_9 e = .exercised ∨
      review check_90a8829823c6_9 e = .prohibited ↔ occurred check_90a8829823c6_9 e :=
  event_iff check_90a8829823c6_9 e
example : tests check_90a8829823c6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第四十二条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_90a8829823c6_42 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_90a8829823c6_42 (e : Evidence) :
    review check_90a8829823c6_42 e = .fulfilled ∨ review check_90a8829823c6_42 e = .exercised ∨
      review check_90a8829823c6_42 e = .prohibited ↔ occurred check_90a8829823c6_42 e :=
  event_iff check_90a8829823c6_42 e
example : tests check_90a8829823c6_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第二十二条（节选）　城市照明设施应当保持完好、整洁、美观，
正向行为及其限定核对
-/
def check_e48ce5b602c7_22 : Rule :=
  ⟨"城市照明设施", .duty, none, "保持", "完好、整洁、美观"⟩
theorem rule_e48ce5b602c7_22 (e : Evidence) :
    review check_e48ce5b602c7_22 e = .fulfilled ∨ review check_e48ce5b602c7_22 e = .exercised ∨
      review check_e48ce5b602c7_22 e = .prohibited ↔ occurred check_e48ce5b602c7_22 e :=
  event_iff check_e48ce5b602c7_22 e
example : tests check_e48ce5b602c7_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第三十四条（节选）　对合法取得的宅基地使用权，不动产登记部门应当予以办理变更不动产登记。
正向行为及其限定核对
-/
def check_410b59294965_34 : Rule :=
  ⟨"对合法取得的宅基地使用权，不动产登记部门", .duty, none, "予以", "办理变更不动产登记"⟩
theorem rule_410b59294965_34 (e : Evidence) :
    review check_410b59294965_34 e = .fulfilled ∨ review check_410b59294965_34 e = .exercised ∨
      review check_410b59294965_34 e = .prohibited ↔ occurred check_410b59294965_34 e :=
  event_iff check_410b59294965_34 e
example : tests check_410b59294965_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
