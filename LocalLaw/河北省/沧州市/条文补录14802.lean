import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第十二条（节选）　市、县级人民政府应当加强城镇低洼区域、排涝不畅区域、地下设施等区域的排水综合治理，
正向行为及其限定核对
-/
def check_f9432a4443f3_12 : Rule :=
  ⟨"市、县级人民政府", .duty, none, "加强", "城镇低洼区域、排涝不畅区域、地下设施等区域的排水综合治理"⟩
theorem rule_f9432a4443f3_12 (e : Evidence) :
    review check_f9432a4443f3_12 e = .fulfilled ∨ review check_f9432a4443f3_12 e = .exercised ∨
      review check_f9432a4443f3_12 e = .prohibited ↔ occurred check_f9432a4443f3_12 e :=
  event_iff check_f9432a4443f3_12 e
example : tests check_f9432a4443f3_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
