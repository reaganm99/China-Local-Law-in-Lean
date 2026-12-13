import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第十六条（节选）　重点管理区内，未养犬的个人接收临时寄养犬只，应当具有完全民事行为能力，
正向行为及其限定核对
-/
def check_15b3136bd09d_16 : Rule :=
  ⟨"重点管理区内，未养犬的个人接收临时寄养犬只，", .duty, none, "具有", "完全民事行为能力"⟩
theorem rule_15b3136bd09d_16 (e : Evidence) :
    review check_15b3136bd09d_16 e = .fulfilled ∨ review check_15b3136bd09d_16 e = .exercised ∨
      review check_15b3136bd09d_16 e = .prohibited ↔ occurred check_15b3136bd09d_16 e :=
  event_iff check_15b3136bd09d_16 e
example : tests check_15b3136bd09d_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第三条（节选）　周原遗址保护应当贯彻国家文物工作方针，
正向行为及其限定核对
-/
def check_9abb529e6cd5_3 : Rule :=
  ⟨"周原遗址保护", .duty, none, "贯彻", "国家文物工作方针"⟩
theorem rule_9abb529e6cd5_3 (e : Evidence) :
    review check_9abb529e6cd5_3 e = .fulfilled ∨ review check_9abb529e6cd5_3 e = .exercised ∨
      review check_9abb529e6cd5_3 e = .prohibited ↔ occurred check_9abb529e6cd5_3 e :=
  event_iff check_9abb529e6cd5_3 e
example : tests check_9abb529e6cd5_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第七条（节选）　对损害、破坏遗址及其历史风貌、自然环境的行为应当进行阻止和举报。
正向行为及其限定核对
-/
def check_9abb529e6cd5_7 : Rule :=
  ⟨"对损害、破坏遗址及其历史风貌、自然环境的行为", .duty, none, "进行", "阻止和举报"⟩
theorem rule_9abb529e6cd5_7 (e : Evidence) :
    review check_9abb529e6cd5_7 e = .fulfilled ∨ review check_9abb529e6cd5_7 e = .exercised ∨
      review check_9abb529e6cd5_7 e = .prohibited ↔ occurred check_9abb529e6cd5_7 e :=
  event_iff check_9abb529e6cd5_7 e
example : tests check_9abb529e6cd5_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第六十条（节选）　市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_b74a5cc24ea3_60 : Rule :=
  ⟨"市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_b74a5cc24ea3_60 (e : Evidence) :
    review check_b74a5cc24ea3_60 e = .fulfilled ∨ review check_b74a5cc24ea3_60 e = .exercised ∨
      review check_b74a5cc24ea3_60 e = .prohibited ↔ occurred check_b74a5cc24ea3_60 e :=
  event_iff check_b74a5cc24ea3_60 e
example : tests check_b74a5cc24ea3_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第二十六条（节选）　户外广告和招牌应当保持设施整洁、完好，
正向行为及其限定核对
-/
def check_17caea9dfeb5_26 : Rule :=
  ⟨"户外广告和招牌", .duty, none, "保持", "设施整洁、完好"⟩
theorem rule_17caea9dfeb5_26 (e : Evidence) :
    review check_17caea9dfeb5_26 e = .fulfilled ∨ review check_17caea9dfeb5_26 e = .exercised ∨
      review check_17caea9dfeb5_26 e = .prohibited ↔ occurred check_17caea9dfeb5_26 e :=
  event_iff check_17caea9dfeb5_26 e
example : tests check_17caea9dfeb5_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十五条（节选）　市、县（区）、镇人民政府和街道办事处应当依法加强对煤炭及其制品经营、使用的管理，
正向行为及其限定核对
-/
def check_0af3265117b0_25 : Rule :=
  ⟨"市、县（区）、镇人民政府和街道办事处", .duty, (some "依法"), "加强", "对煤炭及其制品经营、使用的管理"⟩
theorem rule_0af3265117b0_25 (e : Evidence) :
    review check_0af3265117b0_25 e = .fulfilled ∨ review check_0af3265117b0_25 e = .exercised ∨
      review check_0af3265117b0_25 e = .prohibited ↔ occurred check_0af3265117b0_25 e :=
  event_iff check_0af3265117b0_25 e
example : tests check_0af3265117b0_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三十七条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当保持车体清洁，
正向行为及其限定核对
-/
def check_0af3265117b0_37 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，", .duty, none, "保持", "车体清洁"⟩
theorem rule_0af3265117b0_37 (e : Evidence) :
    review check_0af3265117b0_37 e = .fulfilled ∨ review check_0af3265117b0_37 e = .exercised ∨
      review check_0af3265117b0_37 e = .prohibited ↔ occurred check_0af3265117b0_37 e :=
  event_iff check_0af3265117b0_37 e
example : tests check_0af3265117b0_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十七条（节选）　饮用水水源地的水质应当达到国家《地表水环境质量标准》和《地下水质量标准》规定的相应标准。
正向行为及其限定核对
-/
def check_5fac70c1f092_17 : Rule :=
  ⟨"饮用水水源地的水质", .duty, none, "达到", "国家《地表水环境质量标准》和《地下水质量标准》规定的相应标准"⟩
theorem rule_5fac70c1f092_17 (e : Evidence) :
    review check_5fac70c1f092_17 e = .fulfilled ∨ review check_5fac70c1f092_17 e = .exercised ∨
      review check_5fac70c1f092_17 e = .prohibited ↔ occurred check_5fac70c1f092_17 e :=
  event_iff check_5fac70c1f092_17 e
example : tests check_5fac70c1f092_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
