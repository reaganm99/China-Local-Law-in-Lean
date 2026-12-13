import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第五条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_9138bc4f11fe_5 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_9138bc4f11fe_5 (e : Evidence) :
    review check_9138bc4f11fe_5 e = .fulfilled ∨ review check_9138bc4f11fe_5 e = .exercised ∨
      review check_9138bc4f11fe_5 e = .prohibited ↔ occurred check_9138bc4f11fe_5 e :=
  event_iff check_9138bc4f11fe_5 e
example : tests check_9138bc4f11fe_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第三条（节选）　促进光伏产业高质量发展应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_b70f48f99b83_3 : Rule :=
  ⟨"促进光伏产业高质量发展", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_b70f48f99b83_3 (e : Evidence) :
    review check_b70f48f99b83_3 e = .fulfilled ∨ review check_b70f48f99b83_3 e = .exercised ∨
      review check_b70f48f99b83_3 e = .prohibited ↔ occurred check_b70f48f99b83_3 e :=
  event_iff check_b70f48f99b83_3 e
example : tests check_b70f48f99b83_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第二十条（节选）　在城镇规划区内从事石材等易产生扬尘污染的建材加工活动，应当设置封闭车间或者半封闭罩棚，
正向行为及其限定核对
-/
def check_ad7f44e6dc70_20 : Rule :=
  ⟨"在城镇规划区内从事石材等易产生扬尘污染的建材加工活动，", .duty, none, "设置", "封闭车间或者半封闭罩棚"⟩
theorem rule_ad7f44e6dc70_20 (e : Evidence) :
    review check_ad7f44e6dc70_20 e = .fulfilled ∨ review check_ad7f44e6dc70_20 e = .exercised ∨
      review check_ad7f44e6dc70_20 e = .prohibited ↔ occurred check_ad7f44e6dc70_20 e :=
  event_iff check_ad7f44e6dc70_20 e
example : tests check_ad7f44e6dc70_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第二十一条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，
正向行为及其限定核对
-/
def check_ad7f44e6dc70_21 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆", .duty, none, "采取", "密闭或者其他措施防止物料遗撒造成扬尘污染"⟩
theorem rule_ad7f44e6dc70_21 (e : Evidence) :
    review check_ad7f44e6dc70_21 e = .fulfilled ∨ review check_ad7f44e6dc70_21 e = .exercised ∨
      review check_ad7f44e6dc70_21 e = .prohibited ↔ occurred check_ad7f44e6dc70_21 e :=
  event_iff check_ad7f44e6dc70_21 e
example : tests check_ad7f44e6dc70_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
