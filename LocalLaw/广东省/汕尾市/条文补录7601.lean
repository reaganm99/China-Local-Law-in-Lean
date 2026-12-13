import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第九条（节选）　市场信用服务机构、信用服务行业组织以及其他企业事业单位、社会组织可以依法记录自身业务活动中产生的市场信用信息，
可选行为及其限定核对
-/
def check_80f3ed62bca2_9 : Rule :=
  ⟨"市场信用服务机构、信用服务行业组织以及其他企业事业单位、社会组织", .option, (some "依法"), "记录", "自身业务活动中产生的市场信用信息"⟩
theorem rule_80f3ed62bca2_9 (e : Evidence) :
    review check_80f3ed62bca2_9 e = .fulfilled ∨ review check_80f3ed62bca2_9 e = .exercised ∨
      review check_80f3ed62bca2_9 e = .prohibited ↔ occurred check_80f3ed62bca2_9 e :=
  event_iff check_80f3ed62bca2_9 e
example : tests check_80f3ed62bca2_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_689b32c685c6_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_689b32c685c6_5 (e : Evidence) :
    review check_689b32c685c6_5 e = .fulfilled ∨ review check_689b32c685c6_5 e = .exercised ∨
      review check_689b32c685c6_5 e = .prohibited ↔ occurred check_689b32c685c6_5 e :=
  event_iff check_689b32c685c6_5 e
example : tests check_689b32c685c6_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_689b32c685c6_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_689b32c685c6_9 (e : Evidence) :
    review check_689b32c685c6_9 e = .fulfilled ∨ review check_689b32c685c6_9 e = .exercised ∨
      review check_689b32c685c6_9 e = .prohibited ↔ occurred check_689b32c685c6_9 e :=
  event_iff check_689b32c685c6_9 e
example : tests check_689b32c685c6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第三十二条（节选）　城市道路绿化带、绿地、绿道应当保持整洁、美观，
正向行为及其限定核对
-/
def check_54e14f82404f_32 : Rule :=
  ⟨"城市道路绿化带、绿地、绿道", .duty, none, "保持", "整洁、美观"⟩
theorem rule_54e14f82404f_32 (e : Evidence) :
    review check_54e14f82404f_32 e = .fulfilled ∨ review check_54e14f82404f_32 e = .exercised ∨
      review check_54e14f82404f_32 e = .prohibited ↔ occurred check_54e14f82404f_32 e :=
  event_iff check_54e14f82404f_32 e
example : tests check_54e14f82404f_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第四十七条（节选）　市民饲养宠物不得影响公共场所环境卫生，
禁止行为与对象同案核对
-/
def check_54e14f82404f_47 : Rule :=
  ⟨"市民饲养宠物", .ban, none, "影响", "公共场所环境卫生"⟩
theorem rule_54e14f82404f_47 (e : Evidence) :
    review check_54e14f82404f_47 e = .fulfilled ∨ review check_54e14f82404f_47 e = .exercised ∨
      review check_54e14f82404f_47 e = .prohibited ↔ occurred check_54e14f82404f_47 e :=
  event_iff check_54e14f82404f_47 e
example : tests check_54e14f82404f_47 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第十四条（节选）　开发利用海域海砂资源应当保护海洋生态环境，
正向行为及其限定核对
-/
def check_6e496d53be81_14 : Rule :=
  ⟨"开发利用海域海砂资源", .duty, none, "保护", "海洋生态环境"⟩
theorem rule_6e496d53be81_14 (e : Evidence) :
    review check_6e496d53be81_14 e = .fulfilled ∨ review check_6e496d53be81_14 e = .exercised ∨
      review check_6e496d53be81_14 e = .prohibited ↔ occurred check_6e496d53be81_14 e :=
  event_iff check_6e496d53be81_14 e
example : tests check_6e496d53be81_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第三十条（节选）　利用红色资源拍摄电影、电视或者举办大型文化活动的，拍摄单位或者举办者应当征得保护责任人的同意，
正向行为及其限定核对
-/
def check_af3e5da15d36_30 : Rule :=
  ⟨"利用红色资源拍摄电影、电视或者举办大型文化活动的，拍摄单位或者举办者", .duty, none, "征得", "保护责任人的同意"⟩
theorem rule_af3e5da15d36_30 (e : Evidence) :
    review check_af3e5da15d36_30 e = .fulfilled ∨ review check_af3e5da15d36_30 e = .exercised ∨
      review check_af3e5da15d36_30 e = .prohibited ↔ occurred check_af3e5da15d36_30 e :=
  event_iff check_af3e5da15d36_30 e
example : tests check_af3e5da15d36_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
