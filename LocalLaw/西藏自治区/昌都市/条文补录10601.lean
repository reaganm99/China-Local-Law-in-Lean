import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十四条（节选）　对地方性法规有关具体问题的询问，由法制委员会进行研究，并征求有关的专门委员会、常务委员会工作机构和市人民政府有关部门意见后予以答复，报常务委员会备案。
明列事项的承办核对
-/
def check_b1817d99a17d_54 : Rule :=
  ⟨"对地方性法规有关具体问题的询问", .matter, "法制委员会进行研究，并征求有关的专门委员会、常务委员会工作机构和市人民政府有关部门意见后予以答复，报常务委员会备案"⟩
theorem rule_b1817d99a17d_54 (e : Evidence) :
    review check_b1817d99a17d_54 e = .recorded ↔ e.scope check_b1817d99a17d_54.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b1817d99a17d_54 e = .yes ∧ e.office check_b1817d99a17d_54.handling = .yes ∧
      e.action check_b1817d99a17d_54.handling = .yes :=
  recorded_iff check_b1817d99a17d_54 e
example : tests check_b1817d99a17d_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二十七条（节选）　河道砂石需运离许可采区、疏浚作业区或其临时堆场的，由负责河道采砂现场监管的水行政主管部门组织在河道砂石装载现场填写、出具纸质管理单，或者通过审核确认河道砂石采运管理单信息系统信息后生成唯一的二维码，实行一船（车）次一单（码）。
明示前提的承办核对
-/
def check_0bb8b763f17f_27 : Rule :=
  ⟨"河道砂石需运离许可采区、疏浚作业区或其临时堆场的", .ifCase, "负责河道采砂现场监管的水行政主管部门组织在河道砂石装载现场填写、出具纸质管理单，或者通过审核确认河道砂石采运管理单信息系统信息后生成唯一的二维码，实行一船（车）次一单（码）"⟩
theorem rule_0bb8b763f17f_27 (e : Evidence) :
    review check_0bb8b763f17f_27 e = .recorded ↔ e.scope check_0bb8b763f17f_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0bb8b763f17f_27 e = .yes ∧ e.office check_0bb8b763f17f_27.handling = .yes ∧
      e.action check_0bb8b763f17f_27.handling = .yes :=
  recorded_iff check_0bb8b763f17f_27 e
example : tests check_0bb8b763f17f_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
