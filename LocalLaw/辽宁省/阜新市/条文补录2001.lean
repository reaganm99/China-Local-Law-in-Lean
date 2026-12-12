import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第十二条（节选）　工业遗存所有权人或者使用权人申请市级工业遗产，应当具备以下条件：（一）工业遗存核心物项产权明晰；（二）彰显阜新工业特色，具有较高的历史价值、科技价值、社会价值和艺术价值；（三）保存状况良好，具有切实可行的工业遗产保护和利用规划或者方案、管理制度和工作措施；（四）符合市级工业遗产评价指标。
清单义务适用
-/
def check_4ce0517cf3b1_12 : Rule := ⟨.duty, "工业遗存所有权人或者使用权人申请市级工业遗产，应当具备以下条件：", ["工业遗存核心物项产权明晰", "彰显阜新工业特色，具有较高的历史价值、科技价值、社会价值和艺术价值", "保存状况良好，具有切实可行的工业遗产保护和利用规划或者方案、管理制度和工作措施", "符合市级工业遗产评价指标"]⟩
theorem rule_4ce0517cf3b1_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_4ce0517cf3b1_12.items[k]? = some s) (a : eligible e s) :
    review check_4ce0517cf3b1_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4ce0517cf3b1_12 e k s h a
example : tests check_4ce0517cf3b1_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十一条（节选）　禁止进行下列损坏辽代城址、塔、墓葬的行为：（一）刻划、涂污等；（二）擅自攀登城墙、塔、建筑基址；（三）擅自进入塔、墓葬；（四）在塔上摆放物品等；（五）在城址内取土、垦荒、深耕等；（六）其他损害文物安全的行为。
清单禁止适用
-/
def check_4552e5af0e39_11 : Rule := ⟨.prohibition, "禁止进行下列损坏辽代城址、塔、墓葬的行为：", ["刻划、涂污等", "擅自攀登城墙、塔、建筑基址", "擅自进入塔、墓葬", "在塔上摆放物品等", "在城址内取土、垦荒、深耕等", "其他损害文物安全的行为"]⟩
theorem rule_4552e5af0e39_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_4552e5af0e39_11.items[k]? = some s) (a : eligible e s) :
    review check_4552e5af0e39_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_4552e5af0e39_11 e k s h a
example : tests check_4552e5af0e39_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
