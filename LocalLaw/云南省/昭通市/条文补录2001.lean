import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第二十九条（节选）　在城市道路上，禁止以下交通违法行为：（一）机动车、非机动车不按规定区域、位置和划定的停车泊位、停放点停放；（二）机动车、非机动车不按规定停车入位，越线、跨线停放；（三）机动车逆向停放，摩托车、非机动车不按规定方向停放；（四）擅自设置、占用、撤除停车泊位或者摩托车、非机动车停放点，在停车泊位或者摩托车、非机动车停放点设置障碍。
清单禁止适用
-/
def check_7e1e9b627027_29 : Rule := ⟨.prohibition, "在城市道路上，禁止以下交通违法行为：", ["机动车、非机动车不按规定区域、位置和划定的停车泊位、停放点停放", "机动车、非机动车不按规定停车入位，越线、跨线停放", "机动车逆向停放，摩托车、非机动车不按规定方向停放", "擅自设置、占用、撤除停车泊位或者摩托车、非机动车停放点，在停车泊位或者摩托车、非机动车停放点设置障碍"]⟩
theorem rule_7e1e9b627027_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e1e9b627027_29.items[k]? = some s) (a : eligible e s) :
    review check_7e1e9b627027_29 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_7e1e9b627027_29 e k s h a
example : tests check_7e1e9b627027_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第十三条（节选）　建（构）筑物拆除，施工单位应当采取下列扬尘污染防治措施：（一）全程采取洒水、喷淋等降尘措施；（二）在人口密集区和临街区的拆除作业应当设置防护排架并外挂密目式安全网；（三）建筑垃圾应当及时处置，暂时堆放的应当采用密闭防尘网（布）遮盖。
清单义务适用
-/
def check_fa9499f38c15_13 : Rule := ⟨.duty, "建（构）筑物拆除，施工单位应当采取下列扬尘污染防治措施：", ["全程采取洒水、喷淋等降尘措施", "在人口密集区和临街区的拆除作业应当设置防护排架并外挂密目式安全网", "建筑垃圾应当及时处置，暂时堆放的应当采用密闭防尘网（布）遮盖"]⟩
theorem rule_fa9499f38c15_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_fa9499f38c15_13.items[k]? = some s) (a : eligible e s) :
    review check_fa9499f38c15_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fa9499f38c15_13 e k s h a
example : tests check_fa9499f38c15_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第十五条（节选）　交通、水利工程建设施工，施工单位应当采取下列扬尘污染防治措施：（一）向工程运输土方、材料等的施工便道应当采取洒水、喷淋或者硬化等措施；（二）现场开挖、破碎土石方等易产生扬尘污染的施工作业，应当采取洒水、喷淋等措施；（三）混凝土（沥青）、砂浆等用料应当采取密闭搅拌，现场堆放易产生扬尘的材料应当采取遮盖、洒水、喷淋等措施。
清单义务适用
-/
def check_fa9499f38c15_15 : Rule := ⟨.duty, "交通、水利工程建设施工，施工单位应当采取下列扬尘污染防治措施：", ["向工程运输土方、材料等的施工便道应当采取洒水、喷淋或者硬化等措施", "现场开挖、破碎土石方等易产生扬尘污染的施工作业，应当采取洒水、喷淋等措施", "混凝土（沥青）、砂浆等用料应当采取密闭搅拌，现场堆放易产生扬尘的材料应当采取遮盖、洒水、喷淋等措施"]⟩
theorem rule_fa9499f38c15_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_fa9499f38c15_15.items[k]? = some s) (a : eligible e s) :
    review check_fa9499f38c15_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fa9499f38c15_15 e k s h a
example : tests check_fa9499f38c15_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第二十一条（节选）　道路和公共场所的卫生保洁，应当采取下列扬尘污染防治措施：（一）城市道路推行清洁动力机械化清扫等低尘作业方式；（二）保洁作业前应当采取洒水、喷淋、冲洗等措施；（三）高温天气，主要道路应当增加洒水、雾炮、喷淋频次；（四）适时冲洗绿化带、行道树以及其他植物上附着的积尘，及时清理道路两侧的泥土、泥浆、垃圾等；（五）适时进行公共设施保洁。
清单义务适用
-/
def check_fa9499f38c15_21 : Rule := ⟨.duty, "道路和公共场所的卫生保洁，应当采取下列扬尘污染防治措施：", ["城市道路推行清洁动力机械化清扫等低尘作业方式", "保洁作业前应当采取洒水、喷淋、冲洗等措施", "高温天气，主要道路应当增加洒水、雾炮、喷淋频次", "适时冲洗绿化带、行道树以及其他植物上附着的积尘，及时清理道路两侧的泥土、泥浆、垃圾等", "适时进行公共设施保洁"]⟩
theorem rule_fa9499f38c15_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_fa9499f38c15_21.items[k]? = some s) (a : eligible e s) :
    review check_fa9499f38c15_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fa9499f38c15_21 e k s h a
example : tests check_fa9499f38c15_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
