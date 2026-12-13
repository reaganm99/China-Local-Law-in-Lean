import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第四条（节选）　常务委员会议事必须维护宪法、法律的尊严，
正向行为及其限定核对
-/
def check_a5cd4a92aa86_4 : Rule :=
  ⟨"常务委员会议事", .duty, none, "维护", "宪法、法律的尊严"⟩
theorem rule_a5cd4a92aa86_4 (e : Evidence) :
    review check_a5cd4a92aa86_4 e = .fulfilled ∨ review check_a5cd4a92aa86_4 e = .exercised ∨
      review check_a5cd4a92aa86_4 e = .prohibited ↔ occurred check_a5cd4a92aa86_4 e :=
  event_iff check_a5cd4a92aa86_4 e
example : tests check_a5cd4a92aa86_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_ad4a4313dbf9_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_ad4a4313dbf9_4 (e : Evidence) :
    review check_ad4a4313dbf9_4 e = .fulfilled ∨ review check_ad4a4313dbf9_4 e = .exercised ∨
      review check_ad4a4313dbf9_4 e = .prohibited ↔ occurred check_ad4a4313dbf9_4 e :=
  event_iff check_ad4a4313dbf9_4 e
example : tests check_ad4a4313dbf9_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_ad4a4313dbf9_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_ad4a4313dbf9_5 (e : Evidence) :
    review check_ad4a4313dbf9_5 e = .fulfilled ∨ review check_ad4a4313dbf9_5 e = .exercised ∨
      review check_ad4a4313dbf9_5 e = .prohibited ↔ occurred check_ad4a4313dbf9_5 e :=
  event_iff check_ad4a4313dbf9_5 e
example : tests check_ad4a4313dbf9_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第六十八条（节选）　提出的地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_ad4a4313dbf9_68 : Rule :=
  ⟨"提出的地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_ad4a4313dbf9_68 (e : Evidence) :
    review check_ad4a4313dbf9_68 e = .fulfilled ∨ review check_ad4a4313dbf9_68 e = .exercised ∨
      review check_ad4a4313dbf9_68 e = .prohibited ↔ occurred check_ad4a4313dbf9_68 e :=
  event_iff check_ad4a4313dbf9_68 e
example : tests check_ad4a4313dbf9_68 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四十一条（节选）　市、县（区）、乡（镇）人民政府、街道办事处应当做好流浪宠物的控制、收容、处置等工作。
正向行为及其限定核对
-/
def check_758078a36296_41 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府、街道办事处", .duty, none, "做好", "流浪宠物的控制、收容、处置等工作"⟩
theorem rule_758078a36296_41 (e : Evidence) :
    review check_758078a36296_41 e = .fulfilled ∨ review check_758078a36296_41 e = .exercised ∨
      review check_758078a36296_41 e = .prohibited ↔ occurred check_758078a36296_41 e :=
  event_iff check_758078a36296_41 e
example : tests check_758078a36296_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第三十条（节选）　在公共场所、公共交通工具内实施不文明行为的，经营者、管理者和服务者应当进行劝阻、制止，
正向行为及其限定核对
-/
def check_ab5c970de08e_30 : Rule :=
  ⟨"在公共场所、公共交通工具内实施不文明行为的，经营者、管理者和服务者", .duty, none, "进行", "劝阻、制止"⟩
theorem rule_ab5c970de08e_30 (e : Evidence) :
    review check_ab5c970de08e_30 e = .fulfilled ∨ review check_ab5c970de08e_30 e = .exercised ∨
      review check_ab5c970de08e_30 e = .prohibited ↔ occurred check_ab5c970de08e_30 e :=
  event_iff check_ab5c970de08e_30 e
example : tests check_ab5c970de08e_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
