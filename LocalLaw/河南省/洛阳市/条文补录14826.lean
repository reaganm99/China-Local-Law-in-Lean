import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第八条（节选）　企业应当支持职工依法建立工会组织，
正向行为及其限定核对
-/
def check_7cbb41a6faf5_8 : Rule :=
  ⟨"企业", .duty, none, "支持", "职工依法建立工会组织"⟩
theorem rule_7cbb41a6faf5_8 (e : Evidence) :
    review check_7cbb41a6faf5_8 e = .fulfilled ∨ review check_7cbb41a6faf5_8 e = .exercised ∨
      review check_7cbb41a6faf5_8 e = .prohibited ↔ occurred check_7cbb41a6faf5_8 e :=
  event_iff check_7cbb41a6faf5_8 e
example : tests check_7cbb41a6faf5_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第十六条（节选）　矿山企业的开采回采率、采矿贫化率和选矿回收率应当达到设计要求，
正向行为及其限定核对
-/
def check_5a6081d19124_16 : Rule :=
  ⟨"矿山企业的开采回采率、采矿贫化率和选矿回收率", .duty, none, "达到", "设计要求"⟩
theorem rule_5a6081d19124_16 (e : Evidence) :
    review check_5a6081d19124_16 e = .fulfilled ∨ review check_5a6081d19124_16 e = .exercised ∨
      review check_5a6081d19124_16 e = .prohibited ↔ occurred check_5a6081d19124_16 e :=
  event_iff check_5a6081d19124_16 e
example : tests check_5a6081d19124_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十六条（节选）　供热应当实行供热管网、热力站、热用户一体化经营管理体制，
正向行为及其限定核对
-/
def check_1a591a385af0_16 : Rule :=
  ⟨"供热", .duty, none, "实行", "供热管网、热力站、热用户一体化经营管理体制"⟩
theorem rule_1a591a385af0_16 (e : Evidence) :
    review check_1a591a385af0_16 e = .fulfilled ∨ review check_1a591a385af0_16 e = .exercised ∨
      review check_1a591a385af0_16 e = .prohibited ↔ occurred check_1a591a385af0_16 e :=
  event_iff check_1a591a385af0_16 e
example : tests check_1a591a385af0_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
