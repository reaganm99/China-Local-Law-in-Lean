import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第八条（节选）　制定地方性法规，应当符合本市的具体情况和实际需要，
正向行为及其限定核对
-/
def check_8cc1596624e5_8 : Rule :=
  ⟨"制定地方性法规，", .duty, none, "符合", "本市的具体情况和实际需要"⟩
theorem rule_8cc1596624e5_8 (e : Evidence) :
    review check_8cc1596624e5_8 e = .fulfilled ∨ review check_8cc1596624e5_8 e = .exercised ∨
      review check_8cc1596624e5_8 e = .prohibited ↔ occurred check_8cc1596624e5_8 e :=
  event_iff check_8cc1596624e5_8 e
example : tests check_8cc1596624e5_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第五十七条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_8cc1596624e5_57 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_8cc1596624e5_57 (e : Evidence) :
    review check_8cc1596624e5_57 e = .fulfilled ∨ review check_8cc1596624e5_57 e = .exercised ∨
      review check_8cc1596624e5_57 e = .prohibited ↔ occurred check_8cc1596624e5_57 e :=
  event_iff check_8cc1596624e5_57 e
example : tests check_8cc1596624e5_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第七条（节选）　保护经费用于本条例保护对象的规划、保护与管理，不得挪作他用。
禁止行为与对象同案核对
-/
def check_3fcc33cad437_7 : Rule :=
  ⟨"保护经费用于本条例保护对象的规划、保护与管理，", .ban, none, "挪作", "他用"⟩
theorem rule_3fcc33cad437_7 (e : Evidence) :
    review check_3fcc33cad437_7 e = .fulfilled ∨ review check_3fcc33cad437_7 e = .exercised ∨
      review check_3fcc33cad437_7 e = .prohibited ↔ occurred check_3fcc33cad437_7 e :=
  event_iff check_3fcc33cad437_7 e
example : tests check_3fcc33cad437_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第二十一条（节选）　历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落，应当保持其标准名称的相对稳定。
正向行为及其限定核对
-/
def check_3fcc33cad437_21 : Rule :=
  ⟨"历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落，", .duty, none, "保持", "其标准名称的相对稳定"⟩
theorem rule_3fcc33cad437_21 (e : Evidence) :
    review check_3fcc33cad437_21 e = .fulfilled ∨ review check_3fcc33cad437_21 e = .exercised ∨
      review check_3fcc33cad437_21 e = .prohibited ↔ occurred check_3fcc33cad437_21 e :=
  event_iff check_3fcc33cad437_21 e
example : tests check_3fcc33cad437_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十四条（节选）　禁止违背群众意愿，
禁止行为与对象同案核对
-/
def check_3fcc33cad437_54 : Rule :=
  ⟨"", .ban, none, "违背", "群众意愿"⟩
theorem rule_3fcc33cad437_54 (e : Evidence) :
    review check_3fcc33cad437_54 e = .fulfilled ∨ review check_3fcc33cad437_54 e = .exercised ∨
      review check_3fcc33cad437_54 e = .prohibited ↔ occurred check_3fcc33cad437_54 e :=
  event_iff check_3fcc33cad437_54 e
example : tests check_3fcc33cad437_54 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十一条（节选）　市、县（市、区）文物主管部门应当加强文物保护工程检查和过程监管，
正向行为及其限定核对
-/
def check_306def16cd77_21 : Rule :=
  ⟨"市、县（市、区）文物主管部门", .duty, none, "加强", "文物保护工程检查和过程监管"⟩
theorem rule_306def16cd77_21 (e : Evidence) :
    review check_306def16cd77_21 e = .fulfilled ∨ review check_306def16cd77_21 e = .exercised ∨
      review check_306def16cd77_21 e = .prohibited ↔ occurred check_306def16cd77_21 e :=
  event_iff check_306def16cd77_21 e
example : tests check_306def16cd77_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第十五条（节选）　道路客运经营车辆驾驶人应当具备相应从业资格，
正向行为及其限定核对
-/
def check_c558358b5288_15 : Rule :=
  ⟨"道路客运经营车辆驾驶人", .duty, none, "具备", "相应从业资格"⟩
theorem rule_c558358b5288_15 (e : Evidence) :
    review check_c558358b5288_15 e = .fulfilled ∨ review check_c558358b5288_15 e = .exercised ∨
      review check_c558358b5288_15 e = .prohibited ↔ occurred check_c558358b5288_15 e :=
  event_iff check_c558358b5288_15 e
example : tests check_c558358b5288_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十六条（节选）　新建、改建、扩建污水处理厂，应当采用先进的污水处理技术、工艺，
正向行为及其限定核对
-/
def check_6f6df8c23dc0_16 : Rule :=
  ⟨"新建、改建、扩建污水处理厂，", .duty, none, "采用", "先进的污水处理技术、工艺"⟩
theorem rule_6f6df8c23dc0_16 (e : Evidence) :
    review check_6f6df8c23dc0_16 e = .fulfilled ∨ review check_6f6df8c23dc0_16 e = .exercised ∨
      review check_6f6df8c23dc0_16 e = .prohibited ↔ occurred check_6f6df8c23dc0_16 e :=
  event_iff check_6f6df8c23dc0_16 e
example : tests check_6f6df8c23dc0_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
