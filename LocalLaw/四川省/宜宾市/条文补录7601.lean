import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_6debdb6cee23_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_6debdb6cee23_5 (e : Evidence) :
    review check_6debdb6cee23_5 e = .fulfilled ∨ review check_6debdb6cee23_5 e = .exercised ∨
      review check_6debdb6cee23_5 e = .prohibited ↔ occurred check_6debdb6cee23_5 e :=
  event_iff check_6debdb6cee23_5 e
example : tests check_6debdb6cee23_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第七条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_6debdb6cee23_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_6debdb6cee23_7 (e : Evidence) :
    review check_6debdb6cee23_7 e = .fulfilled ∨ review check_6debdb6cee23_7 e = .exercised ∨
      review check_6debdb6cee23_7 e = .prohibited ↔ occurred check_6debdb6cee23_7 e :=
  event_iff check_6debdb6cee23_7 e
example : tests check_6debdb6cee23_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十六条（节选）　市人民政府、南广河流域县级人民政府应当严格遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单，
正向行为及其限定核对
-/
def check_3e0cae0666fa_16 : Rule :=
  ⟨"市人民政府、南广河流域县级人民政府", .duty, (some "严格"), "遵守", "生态保护红线、环境质量底线、资源利用上线和生态环境准入清单"⟩
theorem rule_3e0cae0666fa_16 (e : Evidence) :
    review check_3e0cae0666fa_16 e = .fulfilled ∨ review check_3e0cae0666fa_16 e = .exercised ∨
      review check_3e0cae0666fa_16 e = .prohibited ↔ occurred check_3e0cae0666fa_16 e :=
  event_iff check_3e0cae0666fa_16 e
example : tests check_3e0cae0666fa_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第二十三条（节选）　地下管线工程的勘察、测绘、设计、施工和监理单位，应当具有相应的资质等级，
正向行为及其限定核对
-/
def check_5791222809b9_23 : Rule :=
  ⟨"地下管线工程的勘察、测绘、设计、施工和监理单位，", .duty, none, "具有", "相应的资质等级"⟩
theorem rule_5791222809b9_23 (e : Evidence) :
    review check_5791222809b9_23 e = .fulfilled ∨ review check_5791222809b9_23 e = .exercised ∨
      review check_5791222809b9_23 e = .prohibited ↔ occurred check_5791222809b9_23 e :=
  event_iff check_5791222809b9_23 e
example : tests check_5791222809b9_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第十一条（节选）　城镇绿化规划应当确定城镇绿化目标和布局，
正向行为及其限定核对
-/
def check_861b96fa9ff0_11 : Rule :=
  ⟨"城镇绿化规划", .duty, none, "确定", "城镇绿化目标和布局"⟩
theorem rule_861b96fa9ff0_11 (e : Evidence) :
    review check_861b96fa9ff0_11 e = .fulfilled ∨ review check_861b96fa9ff0_11 e = .exercised ∨
      review check_861b96fa9ff0_11 e = .prohibited ↔ occurred check_861b96fa9ff0_11 e :=
  event_iff check_861b96fa9ff0_11 e
example : tests check_861b96fa9ff0_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第十八条（节选）　海绵城市建设内容应当纳入建设工程竣工验收范围，
正向行为及其限定核对
-/
def check_bc812ecb41d5_18 : Rule :=
  ⟨"海绵城市建设内容", .duty, none, "纳入", "建设工程竣工验收范围"⟩
theorem rule_bc812ecb41d5_18 (e : Evidence) :
    review check_bc812ecb41d5_18 e = .fulfilled ∨ review check_bc812ecb41d5_18 e = .exercised ∨
      review check_bc812ecb41d5_18 e = .prohibited ↔ occurred check_bc812ecb41d5_18 e :=
  event_iff check_bc812ecb41d5_18 e
example : tests check_bc812ecb41d5_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第二十四条（节选）　任何单位和个人不得破坏翠屏山的生态环境，
禁止行为与对象同案核对
-/
def check_17c773133541_24 : Rule :=
  ⟨"任何单位和个人", .ban, none, "破坏", "翠屏山的生态环境"⟩
theorem rule_17c773133541_24 (e : Evidence) :
    review check_17c773133541_24 e = .fulfilled ∨ review check_17c773133541_24 e = .exercised ∨
      review check_17c773133541_24 e = .prohibited ↔ occurred check_17c773133541_24 e :=
  event_iff check_17c773133541_24 e
example : tests check_17c773133541_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
