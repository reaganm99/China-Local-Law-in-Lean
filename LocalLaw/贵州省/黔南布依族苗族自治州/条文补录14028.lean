import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十二条（节选）　校外托管机构提供餐饮服务的，应当遵守国家和本省食品安全相关规定，
正向行为及其限定核对
-/
def check_058ec2872ee9_12 : Rule :=
  ⟨"校外托管机构提供餐饮服务的，", .duty, none, "遵守", "国家和本省食品安全相关规定"⟩
theorem rule_058ec2872ee9_12 (e : Evidence) :
    review check_058ec2872ee9_12 e = .fulfilled ∨ review check_058ec2872ee9_12 e = .exercised ∨
      review check_058ec2872ee9_12 e = .prohibited ↔ occurred check_058ec2872ee9_12 e :=
  event_iff check_058ec2872ee9_12 e
example : tests check_058ec2872ee9_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
