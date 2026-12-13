import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_0ce8f41ab7e1_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_0ce8f41ab7e1_4 (e : Evidence) :
    review check_0ce8f41ab7e1_4 e = .fulfilled ∨ review check_0ce8f41ab7e1_4 e = .exercised ∨
      review check_0ce8f41ab7e1_4 e = .prohibited ↔ occurred check_0ce8f41ab7e1_4 e :=
  event_iff check_0ce8f41ab7e1_4 e
example : tests check_0ce8f41ab7e1_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第六条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_0ce8f41ab7e1_6 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_0ce8f41ab7e1_6 (e : Evidence) :
    review check_0ce8f41ab7e1_6 e = .fulfilled ∨ review check_0ce8f41ab7e1_6 e = .exercised ∨
      review check_0ce8f41ab7e1_6 e = .prohibited ↔ occurred check_0ce8f41ab7e1_6 e :=
  event_iff check_0ce8f41ab7e1_6 e
example : tests check_0ce8f41ab7e1_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第五十五条（节选）　法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_0ce8f41ab7e1_55 : Rule :=
  ⟨"法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_0ce8f41ab7e1_55 (e : Evidence) :
    review check_0ce8f41ab7e1_55 e = .fulfilled ∨ review check_0ce8f41ab7e1_55 e = .exercised ∨
      review check_0ce8f41ab7e1_55 e = .prohibited ↔ occurred check_0ce8f41ab7e1_55 e :=
  event_iff check_0ce8f41ab7e1_55 e
example : tests check_0ce8f41ab7e1_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第十四条（节选）　车辆进入农贸市场，应当服从市场开办者的管理，
正向行为及其限定核对
-/
def check_28c996611771_14 : Rule :=
  ⟨"车辆进入农贸市场，", .duty, none, "服从", "市场开办者的管理"⟩
theorem rule_28c996611771_14 (e : Evidence) :
    review check_28c996611771_14 e = .fulfilled ∨ review check_28c996611771_14 e = .exercised ∨
      review check_28c996611771_14 e = .prohibited ↔ occurred check_28c996611771_14 e :=
  event_iff check_28c996611771_14 e
example : tests check_28c996611771_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第九条（节选）　城市规划区内应当规划建设绿道，
正向行为及其限定核对
-/
def check_01d02694f337_9 : Rule :=
  ⟨"城市规划区内", .duty, none, "规划", "建设绿道"⟩
theorem rule_01d02694f337_9 (e : Evidence) :
    review check_01d02694f337_9 e = .fulfilled ∨ review check_01d02694f337_9 e = .exercised ∨
      review check_01d02694f337_9 e = .prohibited ↔ occurred check_01d02694f337_9 e :=
  event_iff check_01d02694f337_9 e
example : tests check_01d02694f337_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十二条（节选）　甜城湖保护规划应当确定甜城湖建设用地控制区的规模、用途、形态及市政基础设施和公共服务设施、园林绿地布局要求等事项。
正向行为及其限定核对
-/
def check_5df02355e17d_12 : Rule :=
  ⟨"甜城湖保护规划", .duty, none, "确定", "甜城湖建设用地控制区的规模、用途、形态及市政基础设施和公共服务设施、园林绿地布局要求等事项"⟩
theorem rule_5df02355e17d_12 (e : Evidence) :
    review check_5df02355e17d_12 e = .fulfilled ∨ review check_5df02355e17d_12 e = .exercised ∨
      review check_5df02355e17d_12 e = .prohibited ↔ occurred check_5df02355e17d_12 e :=
  event_iff check_5df02355e17d_12 e
example : tests check_5df02355e17d_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第三条（节选）　石窟石刻保护工作应当贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。
正向行为及其限定核对
-/
def check_6023f0a55c06_3 : Rule :=
  ⟨"石窟石刻保护工作", .duty, none, "贯彻", "落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求"⟩
theorem rule_6023f0a55c06_3 (e : Evidence) :
    review check_6023f0a55c06_3 e = .fulfilled ∨ review check_6023f0a55c06_3 e = .exercised ∨
      review check_6023f0a55c06_3 e = .prohibited ↔ occurred check_6023f0a55c06_3 e :=
  event_iff check_6023f0a55c06_3 e
example : tests check_6023f0a55c06_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
