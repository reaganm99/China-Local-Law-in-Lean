import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第六条（节选）　住宅小区符合下列条件之一的，应当召开首次业主大会会议，成立业主大会：（一）交付的房屋专有部分面积达到建筑物总面积百分之五十的；（二）交付的房屋套数达到总套数百分之五十的；（三）自首位业主入住之日起满两年且已入住户数比例达到百分之二十的。
列举条件择一核对
-/
def check_da7643d3e17b_6 : Rule := ⟨"住宅小区符合", "下列条件之一的，应当召开首次业主大会会议，成立业主大会",
    "交付的房屋专有部分面积达到建筑物总面积百分之五十的", "交付的房屋套数达到总套数百分之五十的", ["自首位业主入住之日起满两年且已入住户数比例达到百分之二十的"], none⟩
theorem rule_da7643d3e17b_6 (e : Evidence) :
    review check_da7643d3e17b_6 e = .triggered ↔ hit check_da7643d3e17b_6 e :=
  hit_iff check_da7643d3e17b_6 e
example : tests check_da7643d3e17b_6 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第十一条（节选）　业主有下列情形之一的，不得担任业主委员会委员；已担任业主委员会委员的，街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会决定终止其委员职务：（一）本人及其配偶、直系亲属与为本住宅小区提供服务的物业服务企业有利害关系的；（二）有物业不当使用行为且未改正的；（三）牟取妨碍公正履行职责的其他利益且未改正的；（四）法律、法规和管理规约、业主大会议事规则规定的其他情形。
列举情形择一核对
-/
def check_da7643d3e17b_11 : Rule := ⟨"业主有", "下列情形之一的，不得担任业主委员会委员；已担任业主委员会委员的，街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会决定终止其委员职务",
    "本人及其配偶、直系亲属与为本住宅小区提供服务的物业服务企业有利害关系的", "有物业不当使用行为且未改正的", ["牟取妨碍公正履行职责的其他利益且未改正的", "法律、法规和管理规约、业主大会议事规则规定的其他情形"], some "法律、法规和管理规约、业主大会议事规则规定的其他情形"⟩
theorem rule_da7643d3e17b_11 (e : Evidence) :
    review check_da7643d3e17b_11 e = .triggered ↔ hit check_da7643d3e17b_11 e :=
  hit_iff check_da7643d3e17b_11 e
example : tests check_da7643d3e17b_11 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
