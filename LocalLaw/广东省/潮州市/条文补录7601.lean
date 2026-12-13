import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_03071e0ac407_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_03071e0ac407_5 (e : Evidence) :
    review check_03071e0ac407_5 e = .fulfilled ∨ review check_03071e0ac407_5 e = .exercised ∨
      review check_03071e0ac407_5 e = .prohibited ↔ occurred check_03071e0ac407_5 e :=
  event_iff check_03071e0ac407_5 e
example : tests check_03071e0ac407_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第八条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_03071e0ac407_8 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_03071e0ac407_8 (e : Evidence) :
    review check_03071e0ac407_8 e = .fulfilled ∨ review check_03071e0ac407_8 e = .exercised ∨
      review check_03071e0ac407_8 e = .prohibited ↔ occurred check_03071e0ac407_8 e :=
  event_iff check_03071e0ac407_8 e
example : tests check_03071e0ac407_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第三十一条（节选）　新区开发、旧区改造应当规划建设地下综合管廊，
正向行为及其限定核对
-/
def check_33d3ab6c70fc_31 : Rule :=
  ⟨"新区开发、旧区改造", .duty, none, "规划", "建设地下综合管廊"⟩
theorem rule_33d3ab6c70fc_31 (e : Evidence) :
    review check_33d3ab6c70fc_31 e = .fulfilled ∨ review check_33d3ab6c70fc_31 e = .exercised ∨
      review check_33d3ab6c70fc_31 e = .prohibited ↔ occurred check_33d3ab6c70fc_31 e :=
  event_iff check_33d3ab6c70fc_31 e
example : tests check_33d3ab6c70fc_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第四十四条（节选）　废旧物品收购单位或者个人应当保持收购场所干净整洁，
正向行为及其限定核对
-/
def check_33d3ab6c70fc_44 : Rule :=
  ⟨"废旧物品收购单位或者个人", .duty, none, "保持", "收购场所干净整洁"⟩
theorem rule_33d3ab6c70fc_44 (e : Evidence) :
    review check_33d3ab6c70fc_44 e = .fulfilled ∨ review check_33d3ab6c70fc_44 e = .exercised ∨
      review check_33d3ab6c70fc_44 e = .prohibited ↔ occurred check_33d3ab6c70fc_44 e :=
  event_iff check_33d3ab6c70fc_44 e
example : tests check_33d3ab6c70fc_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十七条（节选）　本市志愿服务信息应当纳入全国、全省统一管理平台，
正向行为及其限定核对
-/
def check_5a4520f509c9_17 : Rule :=
  ⟨"本市志愿服务信息", .duty, none, "纳入", "全国、全省统一管理平台"⟩
theorem rule_5a4520f509c9_17 (e : Evidence) :
    review check_5a4520f509c9_17 e = .fulfilled ∨ review check_5a4520f509c9_17 e = .exercised ∨
      review check_5a4520f509c9_17 e = .prohibited ↔ occurred check_5a4520f509c9_17 e :=
  event_iff check_5a4520f509c9_17 e
example : tests check_5a4520f509c9_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十二条（节选）　市、饶平县人民政府应当合理规划滨海旅游发展空间和海上旅游线路，
正向行为及其限定核对
-/
def check_2b4f352f131a_22 : Rule :=
  ⟨"市、饶平县人民政府", .duty, (some "合理"), "规划", "滨海旅游发展空间和海上旅游线路"⟩
theorem rule_2b4f352f131a_22 (e : Evidence) :
    review check_2b4f352f131a_22 e = .fulfilled ∨ review check_2b4f352f131a_22 e = .exercised ∨
      review check_2b4f352f131a_22 e = .prohibited ↔ occurred check_2b4f352f131a_22 e :=
  event_iff check_2b4f352f131a_22 e
example : tests check_2b4f352f131a_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十八条（节选）　广播、电视、报刊和网络媒体等应当做好文明行为促进的宣传工作，
正向行为及其限定核对
-/
def check_16a035487d98_28 : Rule :=
  ⟨"广播、电视、报刊和网络媒体等", .duty, none, "做好", "文明行为促进的宣传工作"⟩
theorem rule_16a035487d98_28 (e : Evidence) :
    review check_16a035487d98_28 e = .fulfilled ∨ review check_16a035487d98_28 e = .exercised ∨
      review check_16a035487d98_28 e = .prohibited ↔ occurred check_16a035487d98_28 e :=
  event_iff check_16a035487d98_28 e
example : tests check_16a035487d98_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
