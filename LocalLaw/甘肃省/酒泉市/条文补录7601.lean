import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第十二条（节选）　公民应当维护社区文明，
正向行为及其限定核对
-/
def check_59343dd7948c_12 : Rule :=
  ⟨"公民", .duty, none, "维护", "社区文明"⟩
theorem rule_59343dd7948c_12 (e : Evidence) :
    review check_59343dd7948c_12 e = .fulfilled ∨ review check_59343dd7948c_12 e = .exercised ∨
      review check_59343dd7948c_12 e = .prohibited ↔ occurred check_59343dd7948c_12 e :=
  event_iff check_59343dd7948c_12 e
example : tests check_59343dd7948c_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第三十一条（节选）　电动车载物应当符合核定的载质量，
正向行为及其限定核对
-/
def check_dd769864939c_31 : Rule :=
  ⟨"电动车载物", .duty, none, "符合", "核定的载质量"⟩
theorem rule_dd769864939c_31 (e : Evidence) :
    review check_dd769864939c_31 e = .fulfilled ∨ review check_dd769864939c_31 e = .exercised ∨
      review check_dd769864939c_31 e = .prohibited ↔ occurred check_dd769864939c_31 e :=
  event_iff check_dd769864939c_31 e
example : tests check_dd769864939c_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十三条（节选）　划定饮用水水源保护区、保护范围，应当保证水质、水量符合国家规定的标准和要求。
正向行为及其限定核对
-/
def check_0d34ae0a35ec_13 : Rule :=
  ⟨"划定饮用水水源保护区、保护范围，", .duty, none, "保证", "水质、水量符合国家规定的标准和要求"⟩
theorem rule_0d34ae0a35ec_13 (e : Evidence) :
    review check_0d34ae0a35ec_13 e = .fulfilled ∨ review check_0d34ae0a35ec_13 e = .exercised ∨
      review check_0d34ae0a35ec_13 e = .prohibited ↔ occurred check_0d34ae0a35ec_13 e :=
  event_iff check_0d34ae0a35ec_13 e
example : tests check_0d34ae0a35ec_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
