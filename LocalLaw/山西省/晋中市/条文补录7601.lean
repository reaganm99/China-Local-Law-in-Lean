import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第十条（节选）　禁止饲养未经免疫的犬只。
禁止行为与对象同案核对
-/
def check_f11c667e11e8_10 : Rule :=
  ⟨"", .ban, none, "饲养", "未经免疫的犬只"⟩
theorem rule_f11c667e11e8_10 (e : Evidence) :
    review check_f11c667e11e8_10 e = .fulfilled ∨ review check_f11c667e11e8_10 e = .exercised ∨
      review check_f11c667e11e8_10 e = .prohibited ↔ occurred check_f11c667e11e8_10 e :=
  event_iff check_f11c667e11e8_10 e
example : tests check_f11c667e11e8_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第八条（节选）　新建农村自建房屋应当符合村庄规划或者乡（镇）国土空间规划，
正向行为及其限定核对
-/
def check_866070201625_8 : Rule :=
  ⟨"新建农村自建房屋", .duty, none, "符合", "村庄规划或者乡（镇）国土空间规划"⟩
theorem rule_866070201625_8 (e : Evidence) :
    review check_866070201625_8 e = .fulfilled ∨ review check_866070201625_8 e = .exercised ∨
      review check_866070201625_8 e = .prohibited ↔ occurred check_866070201625_8 e :=
  event_iff check_866070201625_8 e
example : tests check_866070201625_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第十条（节选）　农民自建低层住宅建房人应当选择符合要求的设计图、施工方和监理方，
正向行为及其限定核对
-/
def check_866070201625_10 : Rule :=
  ⟨"农民自建低层住宅建房人", .duty, none, "选择", "符合要求的设计图、施工方和监理方"⟩
theorem rule_866070201625_10 (e : Evidence) :
    review check_866070201625_10 e = .fulfilled ∨ review check_866070201625_10 e = .exercised ∨
      review check_866070201625_10 e = .prohibited ↔ occurred check_866070201625_10 e :=
  event_iff check_866070201625_10 e
example : tests check_866070201625_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第十四条（节选）　新建建筑或者对既有建筑进行供热改造，应当实行分户控制、分户计量。
正向行为及其限定核对
-/
def check_68e3f826fcbd_14 : Rule :=
  ⟨"新建建筑或者对既有建筑进行供热改造，", .duty, none, "实行", "分户控制、分户计量"⟩
theorem rule_68e3f826fcbd_14 (e : Evidence) :
    review check_68e3f826fcbd_14 e = .fulfilled ∨ review check_68e3f826fcbd_14 e = .exercised ∨
      review check_68e3f826fcbd_14 e = .prohibited ↔ occurred check_68e3f826fcbd_14 e :=
  event_iff check_68e3f826fcbd_14 e
example : tests check_68e3f826fcbd_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第十六条（节选）　从事集中供热经营的企业，应当取得供热经营许可证。
正向行为及其限定核对
-/
def check_68e3f826fcbd_16 : Rule :=
  ⟨"从事集中供热经营的企业，", .duty, none, "取得", "供热经营许可证"⟩
theorem rule_68e3f826fcbd_16 (e : Evidence) :
    review check_68e3f826fcbd_16 e = .fulfilled ∨ review check_68e3f826fcbd_16 e = .exercised ∨
      review check_68e3f826fcbd_16 e = .prohibited ↔ occurred check_68e3f826fcbd_16 e :=
  event_iff check_68e3f826fcbd_16 e
example : tests check_68e3f826fcbd_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第二十四条（节选）　调整供热价格，价格主管部门应当采取举行听证会和向社会公示等方式听取意见。
正向行为及其限定核对
-/
def check_68e3f826fcbd_24 : Rule :=
  ⟨"调整供热价格，价格主管部门", .duty, none, "采取", "举行听证会和向社会公示等方式听取意见"⟩
theorem rule_68e3f826fcbd_24 (e : Evidence) :
    review check_68e3f826fcbd_24 e = .fulfilled ∨ review check_68e3f826fcbd_24 e = .exercised ∨
      review check_68e3f826fcbd_24 e = .prohibited ↔ occurred check_68e3f826fcbd_24 e :=
  event_iff check_68e3f826fcbd_24 e
example : tests check_68e3f826fcbd_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第二十八条（节选）　具备集中供热条件的新建、改建、扩建建筑首次并网用热的，热费统一由建设单位向供热企业全额交纳，不得停止用热。
禁止行为与对象同案核对
-/
def check_68e3f826fcbd_28 : Rule :=
  ⟨"具备集中供热条件的新建、改建、扩建建筑首次并网用热的，热费统一由建设单位向供热企业全额交纳，", .ban, none, "停止", "用热"⟩
theorem rule_68e3f826fcbd_28 (e : Evidence) :
    review check_68e3f826fcbd_28 e = .fulfilled ∨ review check_68e3f826fcbd_28 e = .exercised ∨
      review check_68e3f826fcbd_28 e = .prohibited ↔ occurred check_68e3f826fcbd_28 e :=
  event_iff check_68e3f826fcbd_28 e
example : tests check_68e3f826fcbd_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第三十条（节选）　供热企业工作人员在入户抄表和对用户室内供热设施检查时，应当出示工作证等有效证件，
正向行为及其限定核对
-/
def check_68e3f826fcbd_30 : Rule :=
  ⟨"供热企业工作人员在入户抄表和对用户室内供热设施检查时，", .duty, none, "出示", "工作证等有效证件"⟩
theorem rule_68e3f826fcbd_30 (e : Evidence) :
    review check_68e3f826fcbd_30 e = .fulfilled ∨ review check_68e3f826fcbd_30 e = .exercised ∨
      review check_68e3f826fcbd_30 e = .prohibited ↔ occurred check_68e3f826fcbd_30 e :=
  event_iff check_68e3f826fcbd_30 e
example : tests check_68e3f826fcbd_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第二十三条（节选）　赶集、庙会等活动不得占用市、县（市、区）城市建成区主要道路以及国道、省道等主干道路，
禁止行为与对象同案核对
-/
def check_57b87593fd10_23 : Rule :=
  ⟨"赶集、庙会等活动", .ban, none, "占用", "市、县（市、区）城市建成区主要道路以及国道、省道等主干道路"⟩
theorem rule_57b87593fd10_23 (e : Evidence) :
    review check_57b87593fd10_23 e = .fulfilled ∨ review check_57b87593fd10_23 e = .exercised ∨
      review check_57b87593fd10_23 e = .prohibited ↔ occurred check_57b87593fd10_23 e :=
  event_iff check_57b87593fd10_23 e
example : tests check_57b87593fd10_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第二十三条（节选）　运输煤炭及其制品的车辆应当使用封闭货厢或者采用其他方式封盖严密，
正向行为及其限定核对
-/
def check_dd849316cd96_23 : Rule :=
  ⟨"运输煤炭及其制品的车辆", .duty, none, "使用", "封闭货厢或者采用其他方式封盖严密"⟩
theorem rule_dd849316cd96_23 (e : Evidence) :
    review check_dd849316cd96_23 e = .fulfilled ∨ review check_dd849316cd96_23 e = .exercised ∨
      review check_dd849316cd96_23 e = .prohibited ↔ occurred check_dd849316cd96_23 e :=
  event_iff check_dd849316cd96_23 e
example : tests check_dd849316cd96_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
