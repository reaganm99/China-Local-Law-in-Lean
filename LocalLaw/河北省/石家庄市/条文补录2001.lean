import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第三十三条（节选）　任何单位或者个人应当保护城市照明设施，不得实施下列行为：（一）在城市照明设施上架设线缆、安置其他设施或者接用电源；（二）迁移、拆除城市照明设施；（三）改变景观照明设施的运行方式；（四）法律、法规规定的可能影响城市照明设施正常运行的其他行为。
清单禁止适用
-/
def check_58a254635a00_33 : Rule := ⟨.prohibition, "任何单位或者个人应当保护城市照明设施，不得实施下列行为：", ["在城市照明设施上架设线缆、安置其他设施或者接用电源", "迁移、拆除城市照明设施", "改变景观照明设施的运行方式", "法律、法规规定的可能影响城市照明设施正常运行的其他行为"]⟩
theorem rule_58a254635a00_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_58a254635a00_33.items[k]? = some s) (a : eligible e s) :
    review check_58a254635a00_33 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_58a254635a00_33 e k s h a
example : tests check_58a254635a00_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二十八条（节选）　在滹沱河管理范围内禁止以下行为：（一）损害花草树木；（二）焚烧秸秆、落叶、枯草等；（三）非划定区域设置经营摊点；（四）非划定区域露营、野炊；（五）其他损害生态环境的行为。
清单禁止适用
-/
def check_63307f983d56_28 : Rule := ⟨.prohibition, "在滹沱河管理范围内禁止以下行为：", ["损害花草树木", "焚烧秸秆、落叶、枯草等", "非划定区域设置经营摊点", "非划定区域露营、野炊", "其他损害生态环境的行为"]⟩
theorem rule_63307f983d56_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_63307f983d56_28.items[k]? = some s) (a : eligible e s) :
    review check_63307f983d56_28 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_63307f983d56_28 e k s h a
example : tests check_63307f983d56_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
