import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九十七条（节选）　不动产登记机构、不动产登记信息共享单位应当依法采取必要的措施保障信息安全。
正向行为及其限定核对
-/
def check_4b6702646b86_97 : Rule :=
  ⟨"不动产登记机构、不动产登记信息共享单位", .duty, (some "依法"), "采取", "必要的措施保障信息安全"⟩
theorem rule_4b6702646b86_97 (e : Evidence) :
    review check_4b6702646b86_97 e = .fulfilled ∨ review check_4b6702646b86_97 e = .exercised ∨
      review check_4b6702646b86_97 e = .prohibited ↔ occurred check_4b6702646b86_97 e :=
  event_iff check_4b6702646b86_97 e
example : tests check_4b6702646b86_97 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第五条（节选）　经营者不得擅自使用知名商品特有的名称、包装、装潢，
禁止行为明示修饰语核对
-/
def check_25d9b6c42f86_5 : Rule :=
  ⟨"经营者", .ban, (some "擅自"), "使用", "知名商品特有的名称、包装、装潢"⟩
theorem rule_25d9b6c42f86_5 (e : Evidence) :
    review check_25d9b6c42f86_5 e = .fulfilled ∨ review check_25d9b6c42f86_5 e = .exercised ∨
      review check_25d9b6c42f86_5 e = .prohibited ↔ occurred check_25d9b6c42f86_5 e :=
  event_iff check_25d9b6c42f86_5 e
example : tests check_25d9b6c42f86_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
