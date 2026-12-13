import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第二十三条（节选）　任何单位和个人对已经建成并投入使用的建筑物、构筑物（含地下停车场等公共服务设施）不得擅自改变规划确定的使用性质或者用途。
禁止行为明示修饰语核对
-/
def check_fc9e81568cf3_23 : Rule :=
  ⟨"任何单位和个人对已经建成并投入使用的建筑物、构筑物（含地下停车场等公共服务设施）", .ban, (some "擅自"), "改变", "规划确定的使用性质或者用途"⟩
theorem rule_fc9e81568cf3_23 (e : Evidence) :
    review check_fc9e81568cf3_23 e = .fulfilled ∨ review check_fc9e81568cf3_23 e = .exercised ∨
      review check_fc9e81568cf3_23 e = .prohibited ↔ occurred check_fc9e81568cf3_23 e :=
  event_iff check_fc9e81568cf3_23 e
example : tests check_fc9e81568cf3_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第三十三条（节选）　娱乐、餐饮、住宿以及机关、学校等单位，应当委托环境卫生专业单位统一收集、运输和处置本单位产生的餐厨垃圾。
正向行为及其限定核对
-/
def check_f98936faa82b_33 : Rule :=
  ⟨"娱乐、餐饮、住宿以及机关、学校等单位，", .duty, none, "委托", "环境卫生专业单位统一收集、运输和处置本单位产生的餐厨垃圾"⟩
theorem rule_f98936faa82b_33 (e : Evidence) :
    review check_f98936faa82b_33 e = .fulfilled ∨ review check_f98936faa82b_33 e = .exercised ∨
      review check_f98936faa82b_33 e = .prohibited ↔ occurred check_f98936faa82b_33 e :=
  event_iff check_f98936faa82b_33 e
example : tests check_f98936faa82b_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第三十八条（节选）　居民饲养宠物不得影响城市市容和环境卫生，
禁止行为与对象同案核对
-/
def check_f98936faa82b_38 : Rule :=
  ⟨"居民饲养宠物", .ban, none, "影响", "城市市容和环境卫生"⟩
theorem rule_f98936faa82b_38 (e : Evidence) :
    review check_f98936faa82b_38 e = .fulfilled ∨ review check_f98936faa82b_38 e = .exercised ∨
      review check_f98936faa82b_38 e = .prohibited ↔ occurred check_f98936faa82b_38 e :=
  event_iff check_f98936faa82b_38 e
example : tests check_f98936faa82b_38 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第五条（节选）　发展改革、自然资源和规划、生态环境、交通运输、住房城乡建设、城市管理、农业农村、文化和旅游、林业等部门，应当履行各自河道保护相关职责。
正向行为及其限定核对
-/
def check_64c74ade5b74_5 : Rule :=
  ⟨"发展改革、自然资源和规划、生态环境、交通运输、住房城乡建设、城市管理、农业农村、文化和旅游、林业等部门，", .duty, none, "履行", "各自河道保护相关职责"⟩
theorem rule_64c74ade5b74_5 (e : Evidence) :
    review check_64c74ade5b74_5 e = .fulfilled ∨ review check_64c74ade5b74_5 e = .exercised ∨
      review check_64c74ade5b74_5 e = .prohibited ↔ occurred check_64c74ade5b74_5 e :=
  event_iff check_64c74ade5b74_5 e
example : tests check_64c74ade5b74_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十四条（节选）　河道治理应当服从流域规划，
正向行为及其限定核对
-/
def check_64c74ade5b74_14 : Rule :=
  ⟨"河道治理", .duty, none, "服从", "流域规划"⟩
theorem rule_64c74ade5b74_14 (e : Evidence) :
    review check_64c74ade5b74_14 e = .fulfilled ∨ review check_64c74ade5b74_14 e = .exercised ∨
      review check_64c74ade5b74_14 e = .prohibited ↔ occurred check_64c74ade5b74_14 e :=
  event_iff check_64c74ade5b74_14 e
example : tests check_64c74ade5b74_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
