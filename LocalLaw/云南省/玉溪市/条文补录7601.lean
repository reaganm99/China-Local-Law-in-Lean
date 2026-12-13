import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第十二条（节选）　镇规划区内，应当规划建设一定面积的公园绿地。
正向行为及其限定核对
-/
def check_841d63c6c2e1_12 : Rule :=
  ⟨"镇规划区内，", .duty, none, "规划", "建设一定面积的公园绿地"⟩
theorem rule_841d63c6c2e1_12 (e : Evidence) :
    review check_841d63c6c2e1_12 e = .fulfilled ∨ review check_841d63c6c2e1_12 e = .exercised ∨
      review check_841d63c6c2e1_12 e = .prohibited ↔ occurred check_841d63c6c2e1_12 e :=
  event_iff check_841d63c6c2e1_12 e
example : tests check_841d63c6c2e1_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强对保护区建设项目和设施的监督管理，
正向行为及其限定核对
-/
def check_db6e3f0fe175_20 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, none, "加强", "对保护区建设项目和设施的监督管理"⟩
theorem rule_db6e3f0fe175_20 (e : Evidence) :
    review check_db6e3f0fe175_20 e = .fulfilled ∨ review check_db6e3f0fe175_20 e = .exercised ∨
      review check_db6e3f0fe175_20 e = .prohibited ↔ occurred check_db6e3f0fe175_20 e :=
  event_iff check_db6e3f0fe175_20 e
example : tests check_db6e3f0fe175_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
