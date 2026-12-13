import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第二十条（节选）　供热应当实行管网、热力站、用户一体化经营管理体制，
正向行为及其限定核对
-/
def check_9320edbd03ef_20 : Rule :=
  ⟨"供热", .duty, none, "实行", "管网、热力站、用户一体化经营管理体制"⟩
theorem rule_9320edbd03ef_20 (e : Evidence) :
    review check_9320edbd03ef_20 e = .fulfilled ∨ review check_9320edbd03ef_20 e = .exercised ∨
      review check_9320edbd03ef_20 e = .prohibited ↔ occurred check_9320edbd03ef_20 e :=
  event_iff check_9320edbd03ef_20 e
example : tests check_9320edbd03ef_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三十三条（节选）　供热单位工作人员对热用户室内供热设施进行检查、维修时，应当出示有效证件，
正向行为及其限定核对
-/
def check_9320edbd03ef_33 : Rule :=
  ⟨"供热单位工作人员对热用户室内供热设施进行检查、维修时，", .duty, none, "出示", "有效证件"⟩
theorem rule_9320edbd03ef_33 (e : Evidence) :
    review check_9320edbd03ef_33 e = .fulfilled ∨ review check_9320edbd03ef_33 e = .exercised ∨
      review check_9320edbd03ef_33 e = .prohibited ↔ occurred check_9320edbd03ef_33 e :=
  event_iff check_9320edbd03ef_33 e
example : tests check_9320edbd03ef_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
