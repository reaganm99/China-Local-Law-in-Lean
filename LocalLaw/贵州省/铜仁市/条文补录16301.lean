import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第十一条（节选）　山体应当以山脚线现状为基准，划定山体保护边界线，具体划定方式如下：（一）山脚有建筑物的，以建筑物靠山体一侧建筑基地线为山体保护边界线；（二）山脚为林地的，以林地界线为山体保护边界线；
按引导语核对前两项的归属
-/
def check_aa4f062b9e25_11 : Rule :=
  ⟨"山体应当以山脚线现状为基准，划定山体保护边界线，具体划定方式如下", .member, "山脚有建筑物的，以建筑物靠山体一侧建筑基地线为山体保护边界线", "山脚为林地的，以林地界线为山体保护边界线"⟩
theorem rule_aa4f062b9e25_11 (e : Evidence) (i : Position) :
    review check_aa4f062b9e25_11 e i = .listed ↔
    e.applies check_aa4f062b9e25_11 i (words check_aa4f062b9e25_11 i) = .yes ∧
    e.fact check_aa4f062b9e25_11 i (words check_aa4f062b9e25_11 i) = .yes :=
  positive_iff check_aa4f062b9e25_11 e i
example : tests check_aa4f062b9e25_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第二十九条（节选）　物业服务人在退出物业服务区域时，应当向业主或者业主委员会、物业管理委员会移交下列资料和财物：（一）业主共有资金及相关资料；（二）物业服务用房、共用设施设备用房及其资料；
按引导语核对前两项的归属
-/
def check_adebd5adb14a_29 : Rule :=
  ⟨"物业服务人在退出物业服务区域时，应当向业主或者业主委员会、物业管理委员会移交下列资料和财物", .member, "业主共有资金及相关资料", "物业服务用房、共用设施设备用房及其资料"⟩
theorem rule_adebd5adb14a_29 (e : Evidence) (i : Position) :
    review check_adebd5adb14a_29 e i = .listed ↔
    e.applies check_adebd5adb14a_29 i (words check_adebd5adb14a_29 i) = .yes ∧
    e.fact check_adebd5adb14a_29 i (words check_adebd5adb14a_29 i) = .yes :=
  positive_iff check_adebd5adb14a_29 e i
example : tests check_adebd5adb14a_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十条（节选）　公民应当爱护公共环境卫生，自觉遵守下列行为规范：（一）不得随地吐痰、便溺；（二）不得随意倾倒、抛洒或者堆放垃圾，不得乱扔烟头、果皮、广告宣传单、包装盒（袋）等废弃物；
按引导语核对前两项的归属
-/
def check_3a95945bff37_10 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列行为规范", .member, "不得随地吐痰、便溺", "不得随意倾倒、抛洒或者堆放垃圾，不得乱扔烟头、果皮、广告宣传单、包装盒（袋）等废弃物"⟩
theorem rule_3a95945bff37_10 (e : Evidence) (i : Position) :
    review check_3a95945bff37_10 e i = .listed ↔
    e.applies check_3a95945bff37_10 i (words check_3a95945bff37_10 i) = .yes ∧
    e.fact check_3a95945bff37_10 i (words check_3a95945bff37_10 i) = .yes :=
  positive_iff check_3a95945bff37_10 e i
example : tests check_3a95945bff37_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第十九条（节选）　违反本条例第十八条规定的，按照下列规定进行处罚：（一）违反第一项规定的，由县级人民政府文体旅游主管部门责令限期改正，恢复原状，依法赔偿损失；（二）违反第二项规定，开山、采石造成林木毁坏的，由县级人民政府林业主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数1倍以上3倍以下的树木，可以处毁坏林木价值5倍以下罚款；造成林地毁坏的，由县级人民政府林业主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用3倍以下罚款；
按引导语核对前两项的归属
-/
def check_fb2863c7aff1_19 : Rule :=
  ⟨"违反本条例第十八条规定的，按照下列规定进行处罚", .member, "违反第一项规定的，由县级人民政府文体旅游主管部门责令限期改正，恢复原状，依法赔偿损失", "违反第二项规定，开山、采石造成林木毁坏的，由县级人民政府林业主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数1倍以上3倍以下的树木，可以处毁坏林木价值5倍以下罚款；造成林地毁坏的，由县级人民政府林业主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用3倍以下罚款"⟩
theorem rule_fb2863c7aff1_19 (e : Evidence) (i : Position) :
    review check_fb2863c7aff1_19 e i = .listed ↔
    e.applies check_fb2863c7aff1_19 i (words check_fb2863c7aff1_19 i) = .yes ∧
    e.fact check_fb2863c7aff1_19 i (words check_fb2863c7aff1_19 i) = .yes :=
  positive_iff check_fb2863c7aff1_19 e i
example : tests check_fb2863c7aff1_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
