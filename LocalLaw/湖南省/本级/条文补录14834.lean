import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二十二条（节选）　运输单位应当严格执行国家有关标准、技术规范和要求，
正向行为及其限定核对
-/
def check_fc4674586c53_22 : Rule :=
  ⟨"运输单位", .duty, (some "严格"), "执行", "国家有关标准、技术规范和要求"⟩
theorem rule_fc4674586c53_22 (e : Evidence) :
    review check_fc4674586c53_22 e = .fulfilled ∨ review check_fc4674586c53_22 e = .exercised ∨
      review check_fc4674586c53_22 e = .prohibited ↔ occurred check_fc4674586c53_22 e :=
  event_iff check_fc4674586c53_22 e
example : tests check_fc4674586c53_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十一条（节选）　村应当依法建立村务监督委员会。
正向行为及其限定核对
-/
def check_6e5d76538edc_11 : Rule :=
  ⟨"村", .duty, (some "依法"), "建立", "村务监督委员会"⟩
theorem rule_6e5d76538edc_11 (e : Evidence) :
    review check_6e5d76538edc_11 e = .fulfilled ∨ review check_6e5d76538edc_11 e = .exercised ∨
      review check_6e5d76538edc_11 e = .prohibited ↔ occurred check_6e5d76538edc_11 e :=
  event_iff check_6e5d76538edc_11 e
example : tests check_6e5d76538edc_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
