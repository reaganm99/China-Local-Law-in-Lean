import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第二十五条（节选）　台湾同胞在本市从事有关活动，可以使用台湾居民居住证证明身份。
可选行为记录
-/
def check_da46986c004a_25 : Rule :=
  ⟨"台湾同胞在本市从事有关活动，", "使用台湾居民居住证证明身份", .ordinary⟩
theorem rule_da46986c004a_25 (e : Evidence) :
    (review check_da46986c004a_25 e = success check_da46986c004a_25.mode ↔
      e.scope check_da46986c004a_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_da46986c004a_25 e = .yes ∧ e.actionRecord check_da46986c004a_25.action = .yes) ∧
    (review check_da46986c004a_25 e = .unused ↔
      e.scope check_da46986c004a_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_da46986c004a_25 e, unused_iff check_da46986c004a_25 e⟩
example : tests check_da46986c004a_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十七条（节选）　被征收居民迁出原地后的义务教育入学，征收之时可以一次性选择六年内继续在原户籍所在地按照原招生办法入学，或者在迁入产权调换房屋的户籍所在地按照当地教育部门划片招生办法入学。
可选行为记录
-/
def check_5ece454ddfa6_47 : Rule :=
  ⟨"被征收居民迁出原地后的义务教育入学，征收之时", "一次性选择六年内继续在原户籍所在地按照原招生办法入学，或者在迁入产权调换房屋的户籍所在地按照当地教育部门划片招生办法入学", .ordinary⟩
theorem rule_5ece454ddfa6_47 (e : Evidence) :
    (review check_5ece454ddfa6_47 e = success check_5ece454ddfa6_47.mode ↔
      e.scope check_5ece454ddfa6_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5ece454ddfa6_47 e = .yes ∧ e.actionRecord check_5ece454ddfa6_47.action = .yes) ∧
    (review check_5ece454ddfa6_47 e = .unused ↔
      e.scope check_5ece454ddfa6_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5ece454ddfa6_47 e, unused_iff check_5ece454ddfa6_47 e⟩
example : tests check_5ece454ddfa6_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
