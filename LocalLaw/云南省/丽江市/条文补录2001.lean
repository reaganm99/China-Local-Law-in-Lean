import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第二十八条（节选）　城市建成区内，禁止下列噪声污染活动：（一）晚22时至次日凌晨6时期间，在学校、医院和居住区等噪声敏感区域内进行产生噪声的施工、装修、加工等活动；（二）酒吧、歌舞娱乐、音像店、棋牌室等经营场所产生超过国家规定的环境噪声排放标准的边界噪声；（三）商业活动中使用高音广播喇叭、高噪声设备干扰居民工作生活。
清单禁止适用
-/
def check_66e083786c55_28 : Rule := ⟨.prohibition, "城市建成区内，禁止下列噪声污染活动：", ["晚22时至次日凌晨6时期间，在学校、医院和居住区等噪声敏感区域内进行产生噪声的施工、装修、加工等活动", "酒吧、歌舞娱乐、音像店、棋牌室等经营场所产生超过国家规定的环境噪声排放标准的边界噪声", "商业活动中使用高音广播喇叭、高噪声设备干扰居民工作生活"]⟩
theorem rule_66e083786c55_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_66e083786c55_28.items[k]? = some s) (a : eligible e s) :
    review check_66e083786c55_28 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_66e083786c55_28 e k s h a
example : tests check_66e083786c55_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
