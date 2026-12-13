import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第十八条（节选）　餐饮、美容美发、洗浴、游泳场所、宾馆等服务性行业用水应当采用节约用水器具和设备设施。
正向行为及其限定核对
-/
def check_6a007f76af87_18 : Rule :=
  ⟨"餐饮、美容美发、洗浴、游泳场所、宾馆等服务性行业用水", .duty, none, "采用", "节约用水器具和设备设施"⟩
theorem rule_6a007f76af87_18 (e : Evidence) :
    review check_6a007f76af87_18 e = .fulfilled ∨ review check_6a007f76af87_18 e = .exercised ∨
      review check_6a007f76af87_18 e = .prohibited ↔ occurred check_6a007f76af87_18 e :=
  event_iff check_6a007f76af87_18 e
example : tests check_6a007f76af87_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第二十四条（节选）　以水为主要原料生产饮料、饮用水等产品的企业，应当采用节约用水生产工艺、技术和设备设施，
正向行为及其限定核对
-/
def check_6a007f76af87_24 : Rule :=
  ⟨"以水为主要原料生产饮料、饮用水等产品的企业，", .duty, none, "采用", "节约用水生产工艺、技术和设备设施"⟩
theorem rule_6a007f76af87_24 (e : Evidence) :
    review check_6a007f76af87_24 e = .fulfilled ∨ review check_6a007f76af87_24 e = .exercised ∨
      review check_6a007f76af87_24 e = .prohibited ↔ occurred check_6a007f76af87_24 e :=
  event_iff check_6a007f76af87_24 e
example : tests check_6a007f76af87_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第十六条（节选）　从事餐饮、销售等服务的经营者，应当保持环境卫生整洁，
正向行为及其限定核对
-/
def check_8aa33b648334_16 : Rule :=
  ⟨"从事餐饮、销售等服务的经营者，", .duty, none, "保持", "环境卫生整洁"⟩
theorem rule_8aa33b648334_16 (e : Evidence) :
    review check_8aa33b648334_16 e = .fulfilled ∨ review check_8aa33b648334_16 e = .exercised ∨
      review check_8aa33b648334_16 e = .prohibited ↔ occurred check_8aa33b648334_16 e :=
  event_iff check_8aa33b648334_16 e
example : tests check_8aa33b648334_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第十九条（节选）　旅游者在旅游活动中不得损害旅游经营者和旅游从业人员的合法权益，
禁止行为与对象同案核对
-/
def check_8aa33b648334_19 : Rule :=
  ⟨"旅游者在旅游活动中", .ban, none, "损害", "旅游经营者和旅游从业人员的合法权益"⟩
theorem rule_8aa33b648334_19 (e : Evidence) :
    review check_8aa33b648334_19 e = .fulfilled ∨ review check_8aa33b648334_19 e = .exercised ∨
      review check_8aa33b648334_19 e = .prohibited ↔ occurred check_8aa33b648334_19 e :=
  event_iff check_8aa33b648334_19 e
example : tests check_8aa33b648334_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第三条（节选）　海绵城市建设管理应当尊重自然、顺应自然、保护自然，
正向行为及其限定核对
-/
def check_71817b51683f_3 : Rule :=
  ⟨"海绵城市建设管理", .duty, none, "尊重", "自然、顺应自然、保护自然"⟩
theorem rule_71817b51683f_3 (e : Evidence) :
    review check_71817b51683f_3 e = .fulfilled ∨ review check_71817b51683f_3 e = .exercised ∨
      review check_71817b51683f_3 e = .prohibited ↔ occurred check_71817b51683f_3 e :=
  event_iff check_71817b51683f_3 e
example : tests check_71817b51683f_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第九条（节选）　编制海绵城市专项规划应当保护利用自然生态空间的地形地貌和水系关系，
正向行为及其限定核对
-/
def check_71817b51683f_9 : Rule :=
  ⟨"编制海绵城市专项规划", .duty, none, "保护", "利用自然生态空间的地形地貌和水系关系"⟩
theorem rule_71817b51683f_9 (e : Evidence) :
    review check_71817b51683f_9 e = .fulfilled ∨ review check_71817b51683f_9 e = .exercised ∨
      review check_71817b51683f_9 e = .prohibited ↔ occurred check_71817b51683f_9 e :=
  event_iff check_71817b51683f_9 e
example : tests check_71817b51683f_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
