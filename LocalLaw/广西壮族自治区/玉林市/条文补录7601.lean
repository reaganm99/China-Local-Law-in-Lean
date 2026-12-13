import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第十九条（节选）　禁养区内不得从事畜禽、牛蛙等养殖业，
禁止行为与对象同案核对
-/
def check_2494185dbe1c_19 : Rule :=
  ⟨"禁养区内", .ban, none, "从事", "畜禽、牛蛙等养殖业"⟩
theorem rule_2494185dbe1c_19 (e : Evidence) :
    review check_2494185dbe1c_19 e = .fulfilled ∨ review check_2494185dbe1c_19 e = .exercised ∨
      review check_2494185dbe1c_19 e = .prohibited ↔ occurred check_2494185dbe1c_19 e :=
  event_iff check_2494185dbe1c_19 e
example : tests check_2494185dbe1c_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十八条（节选）　畜禽禁养区内不得从事畜禽养殖业，
禁止行为与对象同案核对
-/
def check_1a77aa2fed82_28 : Rule :=
  ⟨"畜禽禁养区内", .ban, none, "从事", "畜禽养殖业"⟩
theorem rule_1a77aa2fed82_28 (e : Evidence) :
    review check_1a77aa2fed82_28 e = .fulfilled ∨ review check_1a77aa2fed82_28 e = .exercised ∨
      review check_1a77aa2fed82_28 e = .prohibited ↔ occurred check_1a77aa2fed82_28 e :=
  event_iff check_1a77aa2fed82_28 e
example : tests check_1a77aa2fed82_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_ff8c0b74d175_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_ff8c0b74d175_4 (e : Evidence) :
    review check_ff8c0b74d175_4 e = .fulfilled ∨ review check_ff8c0b74d175_4 e = .exercised ∨
      review check_ff8c0b74d175_4 e = .prohibited ↔ occurred check_ff8c0b74d175_4 e :=
  event_iff check_ff8c0b74d175_4 e
example : tests check_ff8c0b74d175_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_ff8c0b74d175_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_ff8c0b74d175_5 (e : Evidence) :
    review check_ff8c0b74d175_5 e = .fulfilled ∨ review check_ff8c0b74d175_5 e = .exercised ∨
      review check_ff8c0b74d175_5 e = .prohibited ↔ occurred check_ff8c0b74d175_5 e :=
  event_iff check_ff8c0b74d175_5 e
example : tests check_ff8c0b74d175_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第九条（节选）　立法工作所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_ff8c0b74d175_9 : Rule :=
  ⟨"立法工作所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_ff8c0b74d175_9 (e : Evidence) :
    review check_ff8c0b74d175_9 e = .fulfilled ∨ review check_ff8c0b74d175_9 e = .exercised ∨
      review check_ff8c0b74d175_9 e = .prohibited ↔ occurred check_ff8c0b74d175_9 e :=
  event_iff check_ff8c0b74d175_9 e
example : tests check_ff8c0b74d175_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第七十八条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_ff8c0b74d175_78 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_ff8c0b74d175_78 (e : Evidence) :
    review check_ff8c0b74d175_78 e = .fulfilled ∨ review check_ff8c0b74d175_78 e = .exercised ∨
      review check_ff8c0b74d175_78 e = .prohibited ↔ occurred check_ff8c0b74d175_78 e :=
  event_iff check_ff8c0b74d175_78 e
example : tests check_ff8c0b74d175_78 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第十五条（节选）　绩效考评应当体现科学规范、公平公正、简便易行、务实高效的要求，
正向行为及其限定核对
-/
def check_9e157b928472_15 : Rule :=
  ⟨"绩效考评", .duty, none, "体现", "科学规范、公平公正、简便易行、务实高效的要求"⟩
theorem rule_9e157b928472_15 (e : Evidence) :
    review check_9e157b928472_15 e = .fulfilled ∨ review check_9e157b928472_15 e = .exercised ∨
      review check_9e157b928472_15 e = .prohibited ↔ occurred check_9e157b928472_15 e :=
  event_iff check_9e157b928472_15 e
example : tests check_9e157b928472_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
