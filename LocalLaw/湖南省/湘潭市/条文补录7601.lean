import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第二十一条（节选）　村民建设住宅应当选择满足技能要求的建筑工匠或者有资质的建筑施工企业。
正向行为及其限定核对
-/
def check_ff5879871bbb_21 : Rule :=
  ⟨"村民建设住宅", .duty, none, "选择", "满足技能要求的建筑工匠或者有资质的建筑施工企业"⟩
theorem rule_ff5879871bbb_21 (e : Evidence) :
    review check_ff5879871bbb_21 e = .fulfilled ∨ review check_ff5879871bbb_21 e = .exercised ∨
      review check_ff5879871bbb_21 e = .prohibited ↔ occurred check_ff5879871bbb_21 e :=
  event_iff check_ff5879871bbb_21 e
example : tests check_ff5879871bbb_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第三十四条（节选）　国家机关、企事业单位、社会团体、驻潭单位等单位或者组织应当确定本单位的爱国卫生责任人，
正向行为及其限定核对
-/
def check_5665a8b31a23_34 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、驻潭单位等单位或者组织", .duty, none, "确定", "本单位的爱国卫生责任人"⟩
theorem rule_5665a8b31a23_34 (e : Evidence) :
    review check_5665a8b31a23_34 e = .fulfilled ∨ review check_5665a8b31a23_34 e = .exercised ∨
      review check_5665a8b31a23_34 e = .prohibited ↔ occurred check_5665a8b31a23_34 e :=
  event_iff check_5665a8b31a23_34 e
example : tests check_5665a8b31a23_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
