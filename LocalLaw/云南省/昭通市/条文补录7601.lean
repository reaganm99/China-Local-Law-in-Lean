import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第十六条（节选）　城市建筑物、构筑物外立面应当保持整洁完好，
正向行为及其限定核对
-/
def check_7e1e9b627027_16 : Rule :=
  ⟨"城市建筑物、构筑物外立面", .duty, none, "保持", "整洁完好"⟩
theorem rule_7e1e9b627027_16 (e : Evidence) :
    review check_7e1e9b627027_16 e = .fulfilled ∨ review check_7e1e9b627027_16 e = .exercised ∨
      review check_7e1e9b627027_16 e = .prohibited ↔ occurred check_7e1e9b627027_16 e :=
  event_iff check_7e1e9b627027_16 e
example : tests check_7e1e9b627027_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第十九条（节选）　从事车辆修理、洗车、材料加工、仓储物流、食品生产、洗浴等经营活动的场所应当配备污水、污泥处理设施及垃圾收集容器，
正向行为及其限定核对
-/
def check_7e1e9b627027_19 : Rule :=
  ⟨"从事车辆修理、洗车、材料加工、仓储物流、食品生产、洗浴等经营活动的场所", .duty, none, "配备", "污水、污泥处理设施及垃圾收集容器"⟩
theorem rule_7e1e9b627027_19 (e : Evidence) :
    review check_7e1e9b627027_19 e = .fulfilled ∨ review check_7e1e9b627027_19 e = .exercised ∨
      review check_7e1e9b627027_19 e = .prohibited ↔ occurred check_7e1e9b627027_19 e :=
  event_iff check_7e1e9b627027_19 e
example : tests check_7e1e9b627027_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第二十二条（节选）　在城市河道内，禁止倾倒废弃物和垃圾，
禁止行为与对象同案核对
-/
def check_7e1e9b627027_22 : Rule :=
  ⟨"在城市河道内，", .ban, none, "倾倒", "废弃物和垃圾"⟩
theorem rule_7e1e9b627027_22 (e : Evidence) :
    review check_7e1e9b627027_22 e = .fulfilled ∨ review check_7e1e9b627027_22 e = .exercised ∨
      review check_7e1e9b627027_22 e = .prohibited ↔ occurred check_7e1e9b627027_22 e :=
  event_iff check_7e1e9b627027_22 e
example : tests check_7e1e9b627027_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第十一条（节选）　施工单位应当承担工程施工期间的扬尘污染防治责任；
正向行为及其限定核对
-/
def check_fa9499f38c15_11 : Rule :=
  ⟨"施工单位", .duty, none, "承担", "工程施工期间的扬尘污染防治责任"⟩
theorem rule_fa9499f38c15_11 (e : Evidence) :
    review check_fa9499f38c15_11 e = .fulfilled ∨ review check_fa9499f38c15_11 e = .exercised ∨
      review check_fa9499f38c15_11 e = .prohibited ↔ occurred check_fa9499f38c15_11 e :=
  event_iff check_fa9499f38c15_11 e
example : tests check_fa9499f38c15_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第二十九条（节选）　在公共场所或者公共交通工具内实施不文明行为的，经营、管理单位应当予以劝阻、制止。
正向行为及其限定核对
-/
def check_dadf61f4a22f_29 : Rule :=
  ⟨"在公共场所或者公共交通工具内实施不文明行为的，经营、管理单位", .duty, none, "予以", "劝阻、制止"⟩
theorem rule_dadf61f4a22f_29 (e : Evidence) :
    review check_dadf61f4a22f_29 e = .fulfilled ∨ review check_dadf61f4a22f_29 e = .exercised ∨
      review check_dadf61f4a22f_29 e = .prohibited ↔ occurred check_dadf61f4a22f_29 e :=
  event_iff check_dadf61f4a22f_29 e
example : tests check_dadf61f4a22f_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
