import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十二条（节选）　立法规划、立法计划建议草案按照程序请示报告后修改完善，形成立法规划、立法计划草案，由常委会法制工作机构提交市人大常委会主任会议（以下简称主任会议）讨论通过后向社会公布。
明列经办方与办理记录
-/
def check_f42f8f9dbd44_12 : Rule :=
  ⟨"立法规划、立法计划建议草案按照程序请示报告后修改完善，形成立法规划、立法计划草案，", "常委会法制工作机构", .listed, "提交市人大常委会主任会议（以下简称主任会议）讨论通过后向社会公布"⟩
theorem rule_f42f8f9dbd44_12 (e : Evidence) :
    recorded check_f42f8f9dbd44_12 e = true ↔ e.inScope check_f42f8f9dbd44_12.context = true ∧
      e.sameMatter = true ∧ required check_f42f8f9dbd44_12 e :=
  recorded_iff check_f42f8f9dbd44_12 e
example : tests check_f42f8f9dbd44_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十一条（节选）　提请常委会审议的法规议案，提案人应当将法规草案、说明和立法依据对照表等材料，在常委会会议举行一个月前报送常委会办公室，由常委会办公室分送有关专门委员会审查和常委会法制工作机构审阅。
明列经办方与办理记录
-/
def check_f42f8f9dbd44_31 : Rule :=
  ⟨"提请常委会审议的法规议案，提案人应当将法规草案、说明和立法依据对照表等材料，在常委会会议举行一个月前报送常委会办公室，", "常委会办公室分送有关专门委员会", .listed, "审查和常委会法制工作机构审阅"⟩
theorem rule_f42f8f9dbd44_31 (e : Evidence) :
    recorded check_f42f8f9dbd44_31 e = true ↔ e.inScope check_f42f8f9dbd44_31.context = true ∧
      e.sameMatter = true ∧ required check_f42f8f9dbd44_31 e :=
  recorded_iff check_f42f8f9dbd44_31 e
example : tests check_f42f8f9dbd44_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
