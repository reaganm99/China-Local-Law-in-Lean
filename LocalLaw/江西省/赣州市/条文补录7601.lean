import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第二十条（节选）　在第二类赣南客家围屋的建设控制地带内，不得从事第十九条第五项、第六项以及其他可能影响赣南客家围屋安全及其环境的活动。
禁止行为与对象同案核对
-/
def check_c6344acd3aa4_20 : Rule :=
  ⟨"在第二类赣南客家围屋的建设控制地带内，", .ban, none, "从事", "第十九条第五项、第六项以及其他可能影响赣南客家围屋安全及其环境的活动"⟩
theorem rule_c6344acd3aa4_20 (e : Evidence) :
    review check_c6344acd3aa4_20 e = .fulfilled ∨ review check_c6344acd3aa4_20 e = .exercised ∨
      review check_c6344acd3aa4_20 e = .prohibited ↔ occurred check_c6344acd3aa4_20 e :=
  event_iff check_c6344acd3aa4_20 e
example : tests check_c6344acd3aa4_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第十四条（节选）　重点管理区内，个人申请养犬登记的，应当具有完全民事行为能力、有固定住所，
正向行为及其限定核对
-/
def check_49e04f2055dd_14 : Rule :=
  ⟨"重点管理区内，个人申请养犬登记的，", .duty, none, "具有", "完全民事行为能力、有固定住所"⟩
theorem rule_49e04f2055dd_14 (e : Evidence) :
    review check_49e04f2055dd_14 e = .fulfilled ∨ review check_49e04f2055dd_14 e = .exercised ∨
      review check_49e04f2055dd_14 e = .prohibited ↔ occurred check_49e04f2055dd_14 e :=
  event_iff check_49e04f2055dd_14 e
example : tests check_49e04f2055dd_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三十三条（节选）　承运垃圾、砂石、灰浆、散装水泥、预拌商品混凝土等散装、流体物品，应当使用符合规定的运输车辆，
正向行为及其限定核对
-/
def check_cbe634df6daf_33 : Rule :=
  ⟨"承运垃圾、砂石、灰浆、散装水泥、预拌商品混凝土等散装、流体物品，", .duty, none, "使用", "符合规定的运输车辆"⟩
theorem rule_cbe634df6daf_33 (e : Evidence) :
    review check_cbe634df6daf_33 e = .fulfilled ∨ review check_cbe634df6daf_33 e = .exercised ∨
      review check_cbe634df6daf_33 e = .prohibited ↔ occurred check_cbe634df6daf_33 e :=
  event_iff check_cbe634df6daf_33 e
example : tests check_cbe634df6daf_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十六条（节选）　起草法规草案应当进行调查研究，
正向行为及其限定核对
-/
def check_b2672f70f034_16 : Rule :=
  ⟨"起草法规草案", .duty, none, "进行", "调查研究"⟩
theorem rule_b2672f70f034_16 (e : Evidence) :
    review check_b2672f70f034_16 e = .fulfilled ∨ review check_b2672f70f034_16 e = .exercised ∨
      review check_b2672f70f034_16 e = .prohibited ↔ occurred check_b2672f70f034_16 e :=
  event_iff check_b2672f70f034_16 e
example : tests check_b2672f70f034_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
