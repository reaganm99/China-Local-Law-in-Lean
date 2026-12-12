import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第十一条（节选）　市、县、区人民政府应当采取下列措施推进老年宜居环境建设：（一）统筹规划和建设适宜老年人的生活、医疗、文化、体育、娱乐等设施；（二）推进与老年人日常生活密切相关的公共场所设施的无障碍改造；（三）推进老旧城镇居住区公共通道、坡道、楼梯、门厅、电梯轿厢、公共卫生间等设施和部位的无障碍设施改造，支持老旧城镇居住区加装电梯；（四）支持老年人家庭日常生活设施适老化改造，重点支持和推进分散供养特困人员家庭、城乡低保对象家庭，以及经济困难的失能、残疾、高龄老年人家庭和计划生育特殊家庭等的适老化改造。
清单义务适用
-/
def check_31f37b2dcf2a_11 : Rule := ⟨.duty, "市、县、区人民政府应当采取下列措施推进老年宜居环境建设：", ["统筹规划和建设适宜老年人的生活、医疗、文化、体育、娱乐等设施", "推进与老年人日常生活密切相关的公共场所设施的无障碍改造", "推进老旧城镇居住区公共通道、坡道、楼梯、门厅、电梯轿厢、公共卫生间等设施和部位的无障碍设施改造，支持老旧城镇居住区加装电梯", "支持老年人家庭日常生活设施适老化改造，重点支持和推进分散供养特困人员家庭、城乡低保对象家庭，以及经济困难的失能、残疾、高龄老年人家庭和计划生育特殊家庭等的适老化改造"]⟩
theorem rule_31f37b2dcf2a_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_31f37b2dcf2a_11.items[k]? = some s) (a : eligible e s) :
    review check_31f37b2dcf2a_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_31f37b2dcf2a_11 e k s h a
example : tests check_31f37b2dcf2a_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二十条（节选）　城市道路以及广场、公园、车站、市场等露天公共场所的清扫保洁应当符合下列扬尘污染防治要求：（一）实行冲洗、洒水、机吸或者湿吸的多机种联合湿式作业模式，受条件限制只能采用人工方式清扫的，同时采取其他科学合理的低尘作业方式，防治扬尘污染；（二）定期冲洗绿化带、行道树以及其他植物上附着的积尘，及时清理道路两侧的泥土、泥浆、垃圾；（三）在高温、干燥、静稳等容易产生扬尘污染的气象条件下，加大道路保洁力度，增加洒水和冲洗频次。
清单义务适用
-/
def check_c89daa6b24a1_20 : Rule := ⟨.duty, "城市道路以及广场、公园、车站、市场等露天公共场所的清扫保洁应当符合下列扬尘污染防治要求：", ["实行冲洗、洒水、机吸或者湿吸的多机种联合湿式作业模式，受条件限制只能采用人工方式清扫的，同时采取其他科学合理的低尘作业方式，防治扬尘污染", "定期冲洗绿化带、行道树以及其他植物上附着的积尘，及时清理道路两侧的泥土、泥浆、垃圾", "在高温、干燥、静稳等容易产生扬尘污染的气象条件下，加大道路保洁力度，增加洒水和冲洗频次"]⟩
theorem rule_c89daa6b24a1_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_c89daa6b24a1_20.items[k]? = some s) (a : eligible e s) :
    review check_c89daa6b24a1_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c89daa6b24a1_20 e k s h a
example : tests check_c89daa6b24a1_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
