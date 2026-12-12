import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十九条（节选）　市场开办者、场内经营者和有关部门，应当履行下列经营秩序责任：（一）市场开办者设置公平秤方便消费者使用，建立消费者纠纷调解机制；（二）市场开办者在显著位置设置公示栏，公示农贸市场管理制度、收费标准、食品安全、投诉举报电话等信息；（三）除自产食用农产品销售者外，场内经营者在划定的区域亮证经营；（四）场内经营者使用合格的计量器具，不得有掺杂、掺假、以假充真、以次充好等欺诈行为；（五）市场监管部门负责对农贸市场内的计量器具、计量行为以及交易秩序等进行监督管理；（六）法律、法规规定的其他经营秩序责任。
清单义务适用
-/
def check_e89975e9bbcb_19 : Rule := ⟨.duty, "市场开办者、场内经营者和有关部门，应当履行下列经营秩序责任：", ["市场开办者设置公平秤方便消费者使用，建立消费者纠纷调解机制", "市场开办者在显著位置设置公示栏，公示农贸市场管理制度、收费标准、食品安全、投诉举报电话等信息", "除自产食用农产品销售者外，场内经营者在划定的区域亮证经营", "场内经营者使用合格的计量器具，不得有掺杂、掺假、以假充真、以次充好等欺诈行为", "市场监管部门负责对农贸市场内的计量器具、计量行为以及交易秩序等进行监督管理", "法律、法规规定的其他经营秩序责任"]⟩
theorem rule_e89975e9bbcb_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_e89975e9bbcb_19.items[k]? = some s) (a : eligible e s) :
    review check_e89975e9bbcb_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e89975e9bbcb_19 e k s h a
example : tests check_e89975e9bbcb_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二十六条（节选）　单位和个人应当履行下列生活垃圾源头减量义务：（一）机关、企业事业单位、社会团体和其他组织减少使用一次性办公用品；（二）商品生产、销售及配送避免过度包装，减少一次性包装材料的使用；（三）旅馆、酒店等经营单位不主动向消费者提供客房一次性日用品；（四）餐饮经营者提示消费者适量点餐，合理消费，不主动向消费者提供一次性餐具；（五）农贸市场、超市等场所推广使用菜篮子、布袋子，减少不可降解塑料袋的使用；（六）法律法规规定的其他义务。
清单义务适用
-/
def check_b6a3b6533ec8_26 : Rule := ⟨.duty, "单位和个人应当履行下列生活垃圾源头减量义务：", ["机关、企业事业单位、社会团体和其他组织减少使用一次性办公用品", "商品生产、销售及配送避免过度包装，减少一次性包装材料的使用", "旅馆、酒店等经营单位不主动向消费者提供客房一次性日用品", "餐饮经营者提示消费者适量点餐，合理消费，不主动向消费者提供一次性餐具", "农贸市场、超市等场所推广使用菜篮子、布袋子，减少不可降解塑料袋的使用", "法律法规规定的其他义务"]⟩
theorem rule_b6a3b6533ec8_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_b6a3b6533ec8_26.items[k]? = some s) (a : eligible e s) :
    review check_b6a3b6533ec8_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b6a3b6533ec8_26 e k s h a
example : tests check_b6a3b6533ec8_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
