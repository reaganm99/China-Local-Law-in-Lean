import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第二十八条（节选）　威海中心城区，西起烟威分界线东至茅子草口区域内，禁止下列活动：（一）在砂质岸线区域内进行建设活动；（二）从事新建港口、码头等活动。
清单禁止适用
-/
def check_aa6d0d64f364_28 : Rule := ⟨.prohibition, "威海中心城区，西起烟威分界线东至茅子草口区域内，禁止下列活动：", ["在砂质岸线区域内进行建设活动", "从事新建港口、码头等活动"]⟩
theorem rule_aa6d0d64f364_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa6d0d64f364_28.items[k]? = some s) (a : eligible e s) :
    review check_aa6d0d64f364_28 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_aa6d0d64f364_28 e k s h a
example : tests check_aa6d0d64f364_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《威海市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e
原文节选
第四条（节选）　申请客运出租汽车驾驶员从业资格证，应当符合以下条件：（一）取得相应准驾车型机动车驾驶证，并具有三年以上驾驶经历；（二）无暴力犯罪记录，无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；（三）年龄不超过六十五周岁；（四）按照规定经客运出租汽车驾驶员从业资格考试合格；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_3c95bba14146_4 : Rule := ⟨.duty, "申请客运出租汽车驾驶员从业资格证，应当符合以下条件：", ["取得相应准驾车型机动车驾驶证，并具有三年以上驾驶经历", "无暴力犯罪记录，无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录", "年龄不超过六十五周岁", "按照规定经客运出租汽车驾驶员从业资格考试合格", "法律、法规规定的其他条件"]⟩
theorem rule_3c95bba14146_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_3c95bba14146_4.items[k]? = some s) (a : eligible e s) :
    review check_3c95bba14146_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3c95bba14146_4 e k s h a
example : tests check_3c95bba14146_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
