import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三十二条（节选）　省人大常委会会议审议任免案时，常委会组成人员提出的问题如果需要查清的，提请机关应当立即调查核实，作出报告；
条件与规范方向核对
-/
def check_68dd06430c95_32 : Rule :=
  ⟨"省人大常委会会议审议任免案时，常委会组成人员提出的问题如果需要查清", .condition, "提请机关", .duty, "立即调查核实，作出报告"⟩
theorem rule_68dd06430c95_32 (e : Evidence) :
    (review check_68dd06430c95_32 e = .missing ∨ review check_68dd06430c95_32 e = .prohibited) ↔
    conflict check_68dd06430c95_32 e := conflict_iff check_68dd06430c95_32 e
example : tests check_68dd06430c95_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第十三条（节选）　建设工程不符合抗震设防要求的，建设单位应当组织整改，经复验合格后方可使用。
条件与规范方向核对
-/
def check_7fb85d647a08_13 : Rule :=
  ⟨"建设工程不符合抗震设防要求", .condition, "建设单位", .duty, "组织整改，经复验合格后方可使用"⟩
theorem rule_7fb85d647a08_13 (e : Evidence) :
    (review check_7fb85d647a08_13 e = .missing ∨ review check_7fb85d647a08_13 e = .prohibited) ↔
    conflict check_7fb85d647a08_13 e := conflict_iff check_7fb85d647a08_13 e
example : tests check_7fb85d647a08_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
