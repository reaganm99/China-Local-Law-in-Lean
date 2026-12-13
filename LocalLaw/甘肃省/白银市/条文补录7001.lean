import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第十六条（节选）　养犬人在犬只出生满三个月或者免疫间隔期满时，应当携带犬只到农业农村部门指定地点接受狂犬病等免疫接种，取得犬只免疫证明。
事项发生阶段核对
-/
def check_c6cc90aee13c_16 : Rule :=
  ⟨"养犬人在犬只出生满三个月或者免疫间隔期满", .during, "", .duty, "携带犬只到农业农村部门指定地点接受狂犬病等免疫接种，取得犬只免疫证明"⟩
theorem rule_c6cc90aee13c_16 (e : Evidence) :
    (review check_c6cc90aee13c_16 e = .missing ∨ review check_c6cc90aee13c_16 e = .prohibited) ↔
    conflict check_c6cc90aee13c_16 e := conflict_iff check_c6cc90aee13c_16 e
example : tests check_c6cc90aee13c_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十六条（节选）　鼓励支持工业园区（开发区）废水集中处理以及再生利用，通过政府引导、市场运作等方式，推进再生水厂与企业点对点敷设再生水管网专线，出水水质达到国家相应用途水质标准的，可以用于园区绿化、建筑施工等。
条件与规范方向核对
-/
def check_fb37517ae2c8_16 : Rule :=
  ⟨"鼓励支持工业园区（开发区）废水集中处理以及再生利用，通过政府引导、市场运作等方式，推进再生水厂与企业点对点敷设再生水管网专线，出水水质达到国家相应用途水质标准", .condition, "", .option, "用于园区绿化、建筑施工等"⟩
theorem rule_fb37517ae2c8_16 (e : Evidence) :
    (review check_fb37517ae2c8_16 e = .missing ∨ review check_fb37517ae2c8_16 e = .prohibited) ↔
    conflict check_fb37517ae2c8_16 e := conflict_iff check_fb37517ae2c8_16 e
example : tests check_fb37517ae2c8_16 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第十九条（节选）　对不符合法律、法规、政策规定以及违反社会公序良俗等的诉求，由平台向诉求人说明后，可以终止办理。
事项发生阶段核对
-/
def check_6a8630801f77_19 : Rule :=
  ⟨"对不符合法律、法规、政策规定以及违反社会公序良俗等的诉求，由平台向诉求人说明", .after, "", .option, "终止办理"⟩
theorem rule_6a8630801f77_19 (e : Evidence) :
    (review check_6a8630801f77_19 e = .missing ∨ review check_6a8630801f77_19 e = .prohibited) ↔
    conflict check_6a8630801f77_19 e := conflict_iff check_6a8630801f77_19 e
example : tests check_6a8630801f77_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

end LocalLaw.Supplement
