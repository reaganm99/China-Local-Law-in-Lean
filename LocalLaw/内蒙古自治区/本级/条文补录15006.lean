import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第二十六条（节选）　苏木乡镇人民政府、街道办事处、嘎查村民委员会应当协助旗县级人民政府草原行政主管部门定期逐户监测草原生态状况和草畜平衡、禁牧休牧情况，
正向行为及其限定核对
-/
def check_f8399a4da9b8_26 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处、嘎查村民委员会", .duty, none, "协助", "旗县级人民政府草原行政主管部门定期逐户监测草原生态状况和草畜平衡、禁牧休牧情况"⟩
theorem rule_f8399a4da9b8_26 (e : Evidence) :
    review check_f8399a4da9b8_26 e = .fulfilled ∨ review check_f8399a4da9b8_26 e = .exercised ∨
      review check_f8399a4da9b8_26 e = .prohibited ↔ occurred check_f8399a4da9b8_26 e :=
  event_iff check_f8399a4da9b8_26 e
example : tests check_f8399a4da9b8_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
