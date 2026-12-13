import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十六条（节选）　地方性法规草案与本市其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_79d7e9ae22cb_36 : Rule :=
  ⟨"地方性法规草案与本市其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_79d7e9ae22cb_36 (e : Evidence) :
    review check_79d7e9ae22cb_36 e = .fulfilled ∨ review check_79d7e9ae22cb_36 e = .exercised ∨
      review check_79d7e9ae22cb_36 e = .prohibited ↔ occurred check_79d7e9ae22cb_36 e :=
  event_iff check_79d7e9ae22cb_36 e
example : tests check_79d7e9ae22cb_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四十三条（节选）　政府投资举办或者接受政府补贴、补助资金的养老服务机构，应当自觉接受财政、审计、民政等部门的监督检查。
正向行为及其限定核对
-/
def check_05e5cb713eb2_43 : Rule :=
  ⟨"政府投资举办或者接受政府补贴、补助资金的养老服务机构，", .duty, (some "自觉"), "接受", "财政、审计、民政等部门的监督检查"⟩
theorem rule_05e5cb713eb2_43 (e : Evidence) :
    review check_05e5cb713eb2_43 e = .fulfilled ∨ review check_05e5cb713eb2_43 e = .exercised ∨
      review check_05e5cb713eb2_43 e = .prohibited ↔ occurred check_05e5cb713eb2_43 e :=
  event_iff check_05e5cb713eb2_43 e
example : tests check_05e5cb713eb2_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
