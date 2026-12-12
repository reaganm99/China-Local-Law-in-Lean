import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第十五条（节选）　个人申请养犬登记的，应当符合下列条件：（一）有本市户籍或者本市居住证；（二）有固定住所并独户居住；（三）具有完全民事行为能力；（四）三年内无犬只被没收或者被吊销养犬登记证的处罚记录；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_16c8fa65eeb1_15 : Rule := ⟨.duty, "个人申请养犬登记的，应当符合下列条件：", ["有本市户籍或者本市居住证", "有固定住所并独户居住", "具有完全民事行为能力", "三年内无犬只被没收或者被吊销养犬登记证的处罚记录", "法律、法规规定的其他条件"]⟩
theorem rule_16c8fa65eeb1_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_16c8fa65eeb1_15.items[k]? = some s) (a : eligible e s) :
    review check_16c8fa65eeb1_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_16c8fa65eeb1_15 e k s h a
example : tests check_16c8fa65eeb1_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第十六条（节选）　单位因为工作需要饲养犬只的，应当具备下列条件：（一）有犬笼、犬舍和围墙等封闭安全防护设施；（二）有犬只专门管理人；（三）饲养场所在办公楼、商住楼、居民小区以外；（四）设置明显的养犬标志；（五）三年内无犬只被没收或者被吊销养犬登记证的处罚记录；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_16c8fa65eeb1_16 : Rule := ⟨.duty, "单位因为工作需要饲养犬只的，应当具备下列条件：", ["有犬笼、犬舍和围墙等封闭安全防护设施", "有犬只专门管理人", "饲养场所在办公楼、商住楼、居民小区以外", "设置明显的养犬标志", "三年内无犬只被没收或者被吊销养犬登记证的处罚记录", "法律、法规规定的其他条件"]⟩
theorem rule_16c8fa65eeb1_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_16c8fa65eeb1_16.items[k]? = some s) (a : eligible e s) :
    review check_16c8fa65eeb1_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_16c8fa65eeb1_16 e k s h a
example : tests check_16c8fa65eeb1_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第十九条（节选）　在海洋牧场海域内从事休闲渔业活动的企业应当具备以下条件：（一）拥有或者租赁符合安全技术标准、经检验合格的船舶；（二）休闲渔船应当配备足够数量的职务船员；（三）各类船员均实行持证上岗制度；（四）拥有或者租赁供游客安全上下船的港口泊位；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_a6b684cc7f61_19 : Rule := ⟨.duty, "在海洋牧场海域内从事休闲渔业活动的企业应当具备以下条件：", ["拥有或者租赁符合安全技术标准、经检验合格的船舶", "休闲渔船应当配备足够数量的职务船员", "各类船员均实行持证上岗制度", "拥有或者租赁供游客安全上下船的港口泊位", "法律、法规规定的其他条件"]⟩
theorem rule_a6b684cc7f61_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_a6b684cc7f61_19.items[k]? = some s) (a : eligible e s) :
    review check_a6b684cc7f61_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a6b684cc7f61_19 e k s h a
example : tests check_a6b684cc7f61_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
