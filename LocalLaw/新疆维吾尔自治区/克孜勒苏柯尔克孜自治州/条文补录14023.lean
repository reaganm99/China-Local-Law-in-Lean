import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第十条（节选）　燃气经营者应当建立经营服务全过程信息管理系统，
正向行为及其限定核对
-/
def check_3751c6989b44_10 : Rule :=
  ⟨"燃气经营者", .duty, none, "建立", "经营服务全过程信息管理系统"⟩
theorem rule_3751c6989b44_10 (e : Evidence) :
    review check_3751c6989b44_10 e = .fulfilled ∨ review check_3751c6989b44_10 e = .exercised ∨
      review check_3751c6989b44_10 e = .prohibited ↔ occurred check_3751c6989b44_10 e :=
  event_iff check_3751c6989b44_10 e
example : tests check_3751c6989b44_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第五条（节选）　对拖欠中小企业款项的机关、事业单位和大型企业，可以进行函询约谈，
可选行为及其限定核对
-/
def check_dc6cc4a09377_5 : Rule :=
  ⟨"对拖欠中小企业款项的机关、事业单位和大型企业，", .option, none, "进行", "函询约谈"⟩
theorem rule_dc6cc4a09377_5 (e : Evidence) :
    review check_dc6cc4a09377_5 e = .fulfilled ∨ review check_dc6cc4a09377_5 e = .exercised ∨
      review check_dc6cc4a09377_5 e = .prohibited ↔ occurred check_dc6cc4a09377_5 e :=
  event_iff check_dc6cc4a09377_5 e
example : tests check_dc6cc4a09377_5 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
