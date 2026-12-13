import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_ef6133525b40_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_ef6133525b40_5 (e : Evidence) :
    review check_ef6133525b40_5 e = .fulfilled ∨ review check_ef6133525b40_5 e = .exercised ∨
      review check_ef6133525b40_5 e = .prohibited ↔ occurred check_ef6133525b40_5 e :=
  event_iff check_ef6133525b40_5 e
example : tests check_ef6133525b40_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第二十二条（节选）　常务委员会或者市人民政府应当加强对法规起草工作的组织协调，
正向行为及其限定核对
-/
def check_ef6133525b40_22 : Rule :=
  ⟨"常务委员会或者市人民政府", .duty, none, "加强", "对法规起草工作的组织协调"⟩
theorem rule_ef6133525b40_22 (e : Evidence) :
    review check_ef6133525b40_22 e = .fulfilled ∨ review check_ef6133525b40_22 e = .exercised ∨
      review check_ef6133525b40_22 e = .prohibited ↔ occurred check_ef6133525b40_22 e :=
  event_iff check_ef6133525b40_22 e
example : tests check_ef6133525b40_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第三十八条（节选）　新区开发、旧区改造应当规划建设地下综合管廊，
正向行为及其限定核对
-/
def check_7b314c82ae9d_38 : Rule :=
  ⟨"新区开发、旧区改造", .duty, none, "规划", "建设地下综合管廊"⟩
theorem rule_7b314c82ae9d_38 (e : Evidence) :
    review check_7b314c82ae9d_38 e = .fulfilled ∨ review check_7b314c82ae9d_38 e = .exercised ∨
      review check_7b314c82ae9d_38 e = .prohibited ↔ occurred check_7b314c82ae9d_38 e :=
  event_iff check_7b314c82ae9d_38 e
example : tests check_7b314c82ae9d_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第十九条（节选）　对具备集体搬迁条件、实行易地搬迁的村庄，镇人民政府应当尊重村民意愿并经村民会议同意，
正向行为及其限定核对
-/
def check_666a5303770d_19 : Rule :=
  ⟨"对具备集体搬迁条件、实行易地搬迁的村庄，镇人民政府", .duty, none, "尊重", "村民意愿并经村民会议同意"⟩
theorem rule_666a5303770d_19 (e : Evidence) :
    review check_666a5303770d_19 e = .fulfilled ∨ review check_666a5303770d_19 e = .exercised ∨
      review check_666a5303770d_19 e = .prohibited ↔ occurred check_666a5303770d_19 e :=
  event_iff check_666a5303770d_19 e
example : tests check_666a5303770d_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第三十二条（节选）　区（县级市）人民政府住房和城乡建设、生态环境、农业农村主管部门应当规划建设农村生活垃圾、污水和无害化卫生厕所，
正向行为及其限定核对
-/
def check_666a5303770d_32 : Rule :=
  ⟨"区（县级市）人民政府住房和城乡建设、生态环境、农业农村主管部门", .duty, none, "规划", "建设农村生活垃圾、污水和无害化卫生厕所"⟩
theorem rule_666a5303770d_32 (e : Evidence) :
    review check_666a5303770d_32 e = .fulfilled ∨ review check_666a5303770d_32 e = .exercised ∨
      review check_666a5303770d_32 e = .prohibited ↔ occurred check_666a5303770d_32 e :=
  event_iff check_666a5303770d_32 e
example : tests check_666a5303770d_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第四十条（节选）　生态公园用于观光游览等经营服务的船舶、车辆应当使用电力、天然气等清洁能源，
正向行为及其限定核对
-/
def check_1bec510dfbeb_40 : Rule :=
  ⟨"生态公园用于观光游览等经营服务的船舶、车辆", .duty, none, "使用", "电力、天然气等清洁能源"⟩
theorem rule_1bec510dfbeb_40 (e : Evidence) :
    review check_1bec510dfbeb_40 e = .fulfilled ∨ review check_1bec510dfbeb_40 e = .exercised ∨
      review check_1bec510dfbeb_40 e = .prohibited ↔ occurred check_1bec510dfbeb_40 e :=
  event_iff check_1bec510dfbeb_40 e
example : tests check_1bec510dfbeb_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
