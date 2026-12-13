import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第十六条（节选）　重点管理区内养犬人申请养犬登记的，应当填写养犬登记申请表，
正向行为及其限定核对
-/
def check_87a1d7fc743c_16 : Rule :=
  ⟨"重点管理区内养犬人申请养犬登记的，", .duty, none, "填写", "养犬登记申请表"⟩
theorem rule_87a1d7fc743c_16 (e : Evidence) :
    review check_87a1d7fc743c_16 e = .fulfilled ∨ review check_87a1d7fc743c_16 e = .exercised ∨
      review check_87a1d7fc743c_16 e = .prohibited ↔ occurred check_87a1d7fc743c_16 e :=
  event_iff check_87a1d7fc743c_16 e
example : tests check_87a1d7fc743c_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第十条（节选）　市、县（区）各相关部门根据法律法规的相关规定和市场监督管理部门推送的民宿登记信息，依法开展监督管理工作，不得增设开办民宿的限制性条件。
禁止行为与对象同案核对
-/
def check_81b656b923e3_10 : Rule :=
  ⟨"市、县（区）各相关部门根据法律法规的相关规定和市场监督管理部门推送的民宿登记信息，依法开展监督管理工作，", .ban, none, "增设", "开办民宿的限制性条件"⟩
theorem rule_81b656b923e3_10 (e : Evidence) :
    review check_81b656b923e3_10 e = .fulfilled ∨ review check_81b656b923e3_10 e = .exercised ∨
      review check_81b656b923e3_10 e = .prohibited ↔ occurred check_81b656b923e3_10 e :=
  event_iff check_81b656b923e3_10 e
example : tests check_81b656b923e3_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第十九条（节选）　对海丝史迹进行考古调查、勘探和发掘，应当依法履行相应的报批手续，
正向行为及其限定核对
-/
def check_cdb6d0aa831b_19 : Rule :=
  ⟨"对海丝史迹进行考古调查、勘探和发掘，", .duty, (some "依法"), "履行", "相应的报批手续"⟩
theorem rule_cdb6d0aa831b_19 (e : Evidence) :
    review check_cdb6d0aa831b_19 e = .fulfilled ∨ review check_cdb6d0aa831b_19 e = .exercised ∨
      review check_cdb6d0aa831b_19 e = .prohibited ↔ occurred check_cdb6d0aa831b_19 e :=
  event_iff check_cdb6d0aa831b_19 e
example : tests check_cdb6d0aa831b_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第六条（节选）　立法所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_321b9ca12ad7_6 : Rule :=
  ⟨"立法所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_321b9ca12ad7_6 (e : Evidence) :
    review check_321b9ca12ad7_6 e = .fulfilled ∨ review check_321b9ca12ad7_6 e = .exercised ∨
      review check_321b9ca12ad7_6 e = .prohibited ↔ occurred check_321b9ca12ad7_6 e :=
  event_iff check_321b9ca12ad7_6 e
example : tests check_321b9ca12ad7_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第十五条（节选）　对法规起草过程中的重大分歧意见，起草单位应当做好协调工作。
正向行为及其限定核对
-/
def check_321b9ca12ad7_15 : Rule :=
  ⟨"对法规起草过程中的重大分歧意见，起草单位", .duty, none, "做好", "协调工作"⟩
theorem rule_321b9ca12ad7_15 (e : Evidence) :
    review check_321b9ca12ad7_15 e = .fulfilled ∨ review check_321b9ca12ad7_15 e = .exercised ∨
      review check_321b9ca12ad7_15 e = .prohibited ↔ occurred check_321b9ca12ad7_15 e :=
  event_iff check_321b9ca12ad7_15 e
example : tests check_321b9ca12ad7_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十四条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_321b9ca12ad7_74 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_321b9ca12ad7_74 (e : Evidence) :
    review check_321b9ca12ad7_74 e = .fulfilled ∨ review check_321b9ca12ad7_74 e = .exercised ∨
      review check_321b9ca12ad7_74 e = .prohibited ↔ occurred check_321b9ca12ad7_74 e :=
  event_iff check_321b9ca12ad7_74 e
example : tests check_321b9ca12ad7_74 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十七条（节选）　县（区）人民代表大会常务委员会、基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_321b9ca12ad7_77 : Rule :=
  ⟨"县（区）人民代表大会常务委员会、基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_321b9ca12ad7_77 (e : Evidence) :
    review check_321b9ca12ad7_77 e = .fulfilled ∨ review check_321b9ca12ad7_77 e = .exercised ∨
      review check_321b9ca12ad7_77 e = .prohibited ↔ occurred check_321b9ca12ad7_77 e :=
  event_iff check_321b9ca12ad7_77 e
example : tests check_321b9ca12ad7_77 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第二十一条（节选）　在重点历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物或者其他设施时，应当符合保护规划确定的建设控制要求，
正向行为及其限定核对
-/
def check_8ac48433caf4_21 : Rule :=
  ⟨"在重点历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物或者其他设施时，", .duty, none, "符合", "保护规划确定的建设控制要求"⟩
theorem rule_8ac48433caf4_21 (e : Evidence) :
    review check_8ac48433caf4_21 e = .fulfilled ∨ review check_8ac48433caf4_21 e = .exercised ∨
      review check_8ac48433caf4_21 e = .prohibited ↔ occurred check_8ac48433caf4_21 e :=
  event_iff check_8ac48433caf4_21 e
example : tests check_8ac48433caf4_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第二十三条（节选）　重点历史文化街区保护范围内广告、店铺牌匾的设置应当符合街区风貌要求，
正向行为及其限定核对
-/
def check_8ac48433caf4_23 : Rule :=
  ⟨"重点历史文化街区保护范围内广告、店铺牌匾的设置", .duty, none, "符合", "街区风貌要求"⟩
theorem rule_8ac48433caf4_23 (e : Evidence) :
    review check_8ac48433caf4_23 e = .fulfilled ∨ review check_8ac48433caf4_23 e = .exercised ∨
      review check_8ac48433caf4_23 e = .prohibited ↔ occurred check_8ac48433caf4_23 e :=
  event_iff check_8ac48433caf4_23 e
example : tests check_8ac48433caf4_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
