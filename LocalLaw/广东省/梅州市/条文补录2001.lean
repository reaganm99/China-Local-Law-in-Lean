import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十六条（节选）　对列入保护名录的客家围龙屋进行维护修缮，除按照有关法律法规的规定履行批准手续外，应该符合消防安全技术标准要求，保持原有传统格局和历史风貌，并应当符合以下要求：（一）属于第一类客家围龙屋的，遵守修旧如故、不改变原状的原则，其中属于文物保护单位的，应当由依法取得相应文物保护工程资质证书的单位进行修缮；（二）属于第二类客家围龙屋的，在保持整体传统格局和历史风貌的基础上，不改变外立面、屋面等主体结构，可以对建筑内部进行适当的、可逆的改造；（三）属于第三类客家围龙屋的，可以兼顾适度利用进行基础设施改造，根据需要添加适合生活要求的必要设备和设施。
清单义务适用
-/
def check_45641bf89798_26 : Rule := ⟨.duty, "对列入保护名录的客家围龙屋进行维护修缮，除按照有关法律法规的规定履行批准手续外，应该符合消防安全技术标准要求，保持原有传统格局和历史风貌，并应当符合以下要求：", ["属于第一类客家围龙屋的，遵守修旧如故、不改变原状的原则，其中属于文物保护单位的，应当由依法取得相应文物保护工程资质证书的单位进行修缮", "属于第二类客家围龙屋的，在保持整体传统格局和历史风貌的基础上，不改变外立面、屋面等主体结构，可以对建筑内部进行适当的、可逆的改造", "属于第三类客家围龙屋的，可以兼顾适度利用进行基础设施改造，根据需要添加适合生活要求的必要设备和设施"]⟩
theorem rule_45641bf89798_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_45641bf89798_26.items[k]? = some s) (a : eligible e s) :
    review check_45641bf89798_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_45641bf89798_26 e k s h a
example : tests check_45641bf89798_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十三条（节选）　开展足球教学和训练的教师、教练员应当达到以下基本要求：（一）具有良好的思想品德和文化素养，为人师表；（二）提升业务能力，学习掌握前沿青训理念和方法；（三）因材施教，注重发掘、培养优秀苗子。
清单义务适用
-/
def check_3a98f472df22_13 : Rule := ⟨.duty, "开展足球教学和训练的教师、教练员应当达到以下基本要求：", ["具有良好的思想品德和文化素养，为人师表", "提升业务能力，学习掌握前沿青训理念和方法", "因材施教，注重发掘、培养优秀苗子"]⟩
theorem rule_3a98f472df22_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_3a98f472df22_13.items[k]? = some s) (a : eligible e s) :
    review check_3a98f472df22_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3a98f472df22_13 e k s h a
example : tests check_3a98f472df22_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
