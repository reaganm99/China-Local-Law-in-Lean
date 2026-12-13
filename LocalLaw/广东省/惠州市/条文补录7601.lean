import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第十四条（节选）　施工作业不得损害接地装置或者改变其埋设深度，
禁止行为与对象同案核对
-/
def check_8f5ab9f310b9_14 : Rule :=
  ⟨"施工作业", .ban, none, "损害", "接地装置或者改变其埋设深度"⟩
theorem rule_8f5ab9f310b9_14 (e : Evidence) :
    review check_8f5ab9f310b9_14 e = .fulfilled ∨ review check_8f5ab9f310b9_14 e = .exercised ∨
      review check_8f5ab9f310b9_14 e = .prohibited ↔ occurred check_8f5ab9f310b9_14 e :=
  event_iff check_8f5ab9f310b9_14 e
example : tests check_8f5ab9f310b9_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_7ec086671e9d_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_7ec086671e9d_4 (e : Evidence) :
    review check_7ec086671e9d_4 e = .fulfilled ∨ review check_7ec086671e9d_4 e = .exercised ∨
      review check_7ec086671e9d_4 e = .prohibited ↔ occurred check_7ec086671e9d_4 e :=
  event_iff check_7ec086671e9d_4 e
example : tests check_7ec086671e9d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_7ec086671e9d_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_7ec086671e9d_5 (e : Evidence) :
    review check_7ec086671e9d_5 e = .fulfilled ∨ review check_7ec086671e9d_5 e = .exercised ∨
      review check_7ec086671e9d_5 e = .prohibited ↔ occurred check_7ec086671e9d_5 e :=
  event_iff check_7ec086671e9d_5 e
example : tests check_7ec086671e9d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第八条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_7ec086671e9d_8 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_7ec086671e9d_8 (e : Evidence) :
    review check_7ec086671e9d_8 e = .fulfilled ∨ review check_7ec086671e9d_8 e = .exercised ∨
      review check_7ec086671e9d_8 e = .prohibited ↔ occurred check_7ec086671e9d_8 e :=
  event_iff check_7ec086671e9d_8 e
example : tests check_7ec086671e9d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二十八条（节选）　体现惠州历史文化内涵的传统地名应当予以保留或者恢复。
正向行为及其限定核对
-/
def check_635bac02ae35_28 : Rule :=
  ⟨"体现惠州历史文化内涵的传统地名", .duty, none, "予以", "保留或者恢复"⟩
theorem rule_635bac02ae35_28 (e : Evidence) :
    review check_635bac02ae35_28 e = .fulfilled ∨ review check_635bac02ae35_28 e = .exercised ∨
      review check_635bac02ae35_28 e = .prohibited ↔ occurred check_635bac02ae35_28 e :=
  event_iff check_635bac02ae35_28 e
example : tests check_635bac02ae35_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第三十条（节选）　经批准进入罗浮山风景名胜区的车辆，应当服从风景名胜区管理机构的管理，
正向行为及其限定核对
-/
def check_2f0eb137315d_30 : Rule :=
  ⟨"经批准进入罗浮山风景名胜区的车辆，", .duty, none, "服从", "风景名胜区管理机构的管理"⟩
theorem rule_2f0eb137315d_30 (e : Evidence) :
    review check_2f0eb137315d_30 e = .fulfilled ∨ review check_2f0eb137315d_30 e = .exercised ∨
      review check_2f0eb137315d_30 e = .prohibited ↔ occurred check_2f0eb137315d_30 e :=
  event_iff check_2f0eb137315d_30 e
example : tests check_2f0eb137315d_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第九条（节选）　西枝江干流、主要支流跨县级行政区域河流交接断面的水质应当达到省、市划定的水功能区水质控制目标。
正向行为及其限定核对
-/
def check_0faa1de155e8_9 : Rule :=
  ⟨"西枝江干流、主要支流跨县级行政区域河流交接断面的水质", .duty, none, "达到", "省、市划定的水功能区水质控制目标"⟩
theorem rule_0faa1de155e8_9 (e : Evidence) :
    review check_0faa1de155e8_9 e = .fulfilled ∨ review check_0faa1de155e8_9 e = .exercised ∨
      review check_0faa1de155e8_9 e = .prohibited ↔ occurred check_0faa1de155e8_9 e :=
  event_iff check_0faa1de155e8_9 e
example : tests check_0faa1de155e8_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
