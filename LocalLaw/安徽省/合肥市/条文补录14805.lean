import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十条（节选）　市、县（市）区人民政府及其有关部门制定涉及市场主体生产经营活动的政府规章、行政规范性文件，应当充分听取市场主体、行业协会、商会等方面意见建议。
正向行为及其限定核对
-/
def check_b99e924cb398_50 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门制定涉及市场主体生产经营活动的政府规章、行政规范性文件，", .duty, (some "充分"), "听取", "市场主体、行业协会、商会等方面意见建议"⟩
theorem rule_b99e924cb398_50 (e : Evidence) :
    review check_b99e924cb398_50 e = .fulfilled ∨ review check_b99e924cb398_50 e = .exercised ∨
      review check_b99e924cb398_50 e = .prohibited ↔ occurred check_b99e924cb398_50 e :=
  event_iff check_b99e924cb398_50 e
example : tests check_b99e924cb398_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
