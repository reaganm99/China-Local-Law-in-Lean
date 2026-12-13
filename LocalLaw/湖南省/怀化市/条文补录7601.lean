import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第七条（节选）　专家意见应当纳入传统村落保护档案。
正向行为及其限定核对
-/
def check_d9d0476b263e_7 : Rule :=
  ⟨"专家意见", .duty, none, "纳入", "传统村落保护档案"⟩
theorem rule_d9d0476b263e_7 (e : Evidence) :
    review check_d9d0476b263e_7 e = .fulfilled ∨ review check_d9d0476b263e_7 e = .exercised ∨
      review check_d9d0476b263e_7 e = .prohibited ↔ occurred check_d9d0476b263e_7 e :=
  event_iff check_d9d0476b263e_7 e
example : tests check_d9d0476b263e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第三十四条（节选）　城市管理主管部门可以委托符合《中华人民共和国行政处罚法》规定条件的公园管理单位，
可选行为及其限定核对
-/
def check_946653ca0774_34 : Rule :=
  ⟨"城市管理主管部门", .option, none, "委托", "符合《中华人民共和国行政处罚法》规定条件的公园管理单位"⟩
theorem rule_946653ca0774_34 (e : Evidence) :
    review check_946653ca0774_34 e = .fulfilled ∨ review check_946653ca0774_34 e = .exercised ∨
      review check_946653ca0774_34 e = .prohibited ↔ occurred check_946653ca0774_34 e :=
  event_iff check_946653ca0774_34 e
example : tests check_946653ca0774_34 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
