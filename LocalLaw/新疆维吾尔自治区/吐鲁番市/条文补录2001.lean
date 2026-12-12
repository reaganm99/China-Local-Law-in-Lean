import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第十一条（节选）　城市环境卫生责任区的责任人应当承担责任区清扫保洁义务，及时制止、举报损害环境卫生的行为，并履行下列责任：（一）保持市容整洁，无乱张贴、乱涂写、乱刻画、乱悬挂物件；（二）保持环境卫生整洁，无裸露垃圾、粪便、污水，无污迹、无渣土、无蚊蝇孳生地；（三）保持责任区内设施和绿地整洁。
清单义务适用
-/
def check_e4f296a0cd49_11 : Rule := ⟨.duty, "城市环境卫生责任区的责任人应当承担责任区清扫保洁义务，及时制止、举报损害环境卫生的行为，并履行下列责任：", ["保持市容整洁，无乱张贴、乱涂写、乱刻画、乱悬挂物件", "保持环境卫生整洁，无裸露垃圾、粪便、污水，无污迹、无渣土、无蚊蝇孳生地", "保持责任区内设施和绿地整洁"]⟩
theorem rule_e4f296a0cd49_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_e4f296a0cd49_11.items[k]? = some s) (a : eligible e s) :
    review check_e4f296a0cd49_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e4f296a0cd49_11 e k s h a
example : tests check_e4f296a0cd49_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
