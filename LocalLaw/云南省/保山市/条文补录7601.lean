import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第十条（节选）　机关、企事业单位、其他组织和个体经营者负责其管理和使用区域的清洁工作，对所产生的垃圾应当进行分类处理。
正向行为及其限定核对
-/
def check_84cd01a5f514_10 : Rule :=
  ⟨"机关、企事业单位、其他组织和个体经营者负责其管理和使用区域的清洁工作，对所产生的垃圾", .duty, none, "进行", "分类处理"⟩
theorem rule_84cd01a5f514_10 (e : Evidence) :
    review check_84cd01a5f514_10 e = .fulfilled ∨ review check_84cd01a5f514_10 e = .exercised ∨
      review check_84cd01a5f514_10 e = .prohibited ↔ occurred check_84cd01a5f514_10 e :=
  event_iff check_84cd01a5f514_10 e
example : tests check_84cd01a5f514_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第二十一条（节选）　腾冲市人民政府应当加强对和顺古镇文化的研究、保护和开发，
正向行为及其限定核对
-/
def check_28c0b26859f3_21 : Rule :=
  ⟨"腾冲市人民政府", .duty, none, "加强", "对和顺古镇文化的研究、保护和开发"⟩
theorem rule_28c0b26859f3_21 (e : Evidence) :
    review check_28c0b26859f3_21 e = .fulfilled ∨ review check_28c0b26859f3_21 e = .exercised ∨
      review check_28c0b26859f3_21 e = .prohibited ↔ occurred check_28c0b26859f3_21 e :=
  event_iff check_28c0b26859f3_21 e
example : tests check_28c0b26859f3_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第二十一条（节选）　从事车辆修理或者清洗、材料加工以及废品收购作业，经营者应当保持经营场所及周围环境卫生整洁，
正向行为及其限定核对
-/
def check_d7c4982696b7_21 : Rule :=
  ⟨"从事车辆修理或者清洗、材料加工以及废品收购作业，经营者", .duty, none, "保持", "经营场所及周围环境卫生整洁"⟩
theorem rule_d7c4982696b7_21 (e : Evidence) :
    review check_d7c4982696b7_21 e = .fulfilled ∨ review check_d7c4982696b7_21 e = .exercised ∨
      review check_d7c4982696b7_21 e = .prohibited ↔ occurred check_d7c4982696b7_21 e :=
  event_iff check_d7c4982696b7_21 e
example : tests check_d7c4982696b7_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强对集中式饮用水水源保护区建设项目和设施的监督管理，
正向行为及其限定核对
-/
def check_98ccfe2faed2_21 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, none, "加强", "对集中式饮用水水源保护区建设项目和设施的监督管理"⟩
theorem rule_98ccfe2faed2_21 (e : Evidence) :
    review check_98ccfe2faed2_21 e = .fulfilled ∨ review check_98ccfe2faed2_21 e = .exercised ∨
      review check_98ccfe2faed2_21 e = .prohibited ↔ occurred check_98ccfe2faed2_21 e :=
  event_iff check_98ccfe2faed2_21 e
example : tests check_98ccfe2faed2_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
