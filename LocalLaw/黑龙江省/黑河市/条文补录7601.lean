import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第三十八条（节选）　对涉及全局和重大民生问题、社会关注度高的重点议题的审议意见，常务委员会会议或者主任会议，应当听取有关机关关于办理情况的报告和有关专门委员会或者常务委员会工作机构关于督办情况的汇报。
正向行为及其限定核对
-/
def check_b1cd00625b3f_38 : Rule :=
  ⟨"对涉及全局和重大民生问题、社会关注度高的重点议题的审议意见，常务委员会会议或者主任会议，", .duty, none, "听取", "有关机关关于办理情况的报告和有关专门委员会或者常务委员会工作机构关于督办情况的汇报"⟩
theorem rule_b1cd00625b3f_38 (e : Evidence) :
    review check_b1cd00625b3f_38 e = .fulfilled ∨ review check_b1cd00625b3f_38 e = .exercised ∨
      review check_b1cd00625b3f_38 e = .prohibited ↔ occurred check_b1cd00625b3f_38 e :=
  event_iff check_b1cd00625b3f_38 e
example : tests check_b1cd00625b3f_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第五条（节选）　合同文本应当使用省统一合同文本。
正向行为及其限定核对
-/
def check_1ea02266a5bf_5 : Rule :=
  ⟨"合同文本", .duty, none, "使用", "省统一合同文本"⟩
theorem rule_1ea02266a5bf_5 (e : Evidence) :
    review check_1ea02266a5bf_5 e = .fulfilled ∨ review check_1ea02266a5bf_5 e = .exercised ∨
      review check_1ea02266a5bf_5 e = .prohibited ↔ occurred check_1ea02266a5bf_5 e :=
  event_iff check_1ea02266a5bf_5 e
example : tests check_1ea02266a5bf_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第十五条（节选）　临街或者在公共场地设置的城市雕塑、建筑小品、公共健身（休闲）等设施应当保持完好整洁，
正向行为及其限定核对
-/
def check_0667f4dd3dec_15 : Rule :=
  ⟨"临街或者在公共场地设置的城市雕塑、建筑小品、公共健身（休闲）等设施", .duty, none, "保持", "完好整洁"⟩
theorem rule_0667f4dd3dec_15 (e : Evidence) :
    review check_0667f4dd3dec_15 e = .fulfilled ∨ review check_0667f4dd3dec_15 e = .exercised ∨
      review check_0667f4dd3dec_15 e = .prohibited ↔ occurred check_0667f4dd3dec_15 e :=
  event_iff check_0667f4dd3dec_15 e
example : tests check_0667f4dd3dec_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十一条（节选）　饲养宠物，不得影响环境卫生，
禁止行为与对象同案核对
-/
def check_0667f4dd3dec_41 : Rule :=
  ⟨"饲养宠物，", .ban, none, "影响", "环境卫生"⟩
theorem rule_0667f4dd3dec_41 (e : Evidence) :
    review check_0667f4dd3dec_41 e = .fulfilled ∨ review check_0667f4dd3dec_41 e = .exercised ∨
      review check_0667f4dd3dec_41 e = .prohibited ↔ occurred check_0667f4dd3dec_41 e :=
  event_iff check_0667f4dd3dec_41 e
example : tests check_0667f4dd3dec_41 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十七条（节选）　在城市市区街道、公园、广场等公共场所和居民小区、住宅内进行聚会、集会、娱乐、健身和饲养宠物等活动，不得排放噪声，
禁止行为与对象同案核对
-/
def check_0667f4dd3dec_47 : Rule :=
  ⟨"在城市市区街道、公园、广场等公共场所和居民小区、住宅内进行聚会、集会、娱乐、健身和饲养宠物等活动，", .ban, none, "排放", "噪声"⟩
theorem rule_0667f4dd3dec_47 (e : Evidence) :
    review check_0667f4dd3dec_47 e = .fulfilled ∨ review check_0667f4dd3dec_47 e = .exercised ∨
      review check_0667f4dd3dec_47 e = .prohibited ↔ occurred check_0667f4dd3dec_47 e :=
  event_iff check_0667f4dd3dec_47 e
example : tests check_0667f4dd3dec_47 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
