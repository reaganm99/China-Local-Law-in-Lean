import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第十九条（节选）　建筑垃圾消纳场所达到原设计容量或者因其他原因无法继续消纳的，应当在停止消纳三十日前书面告知城市管理行政执法部门，并向社会公布相关信息。
条件下的两项义务
-/
def check_5652cb56fbaf_19 : Branch := ⟨.dd, "建筑垃圾消纳场所达到原设计容量或者因其他原因无法继续消纳的", "", "在停止消纳三十日前书面告知城市管理行政执法部门", "向社会公布相关信息"⟩
theorem rule_5652cb56fbaf_19 (e) :
    evaluate check_5652cb56fbaf_19 e = .opposed ↔ Violated check_5652cb56fbaf_19 e :=
  conflict_iff _ _
example : tests check_5652cb56fbaf_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二十六条（节选）　非道路移动机械使用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的，应当保留购买凭证，并接受相关检查。
条件下的两项义务
-/
def check_575e05332953_26 : Branch := ⟨.dd, "非道路移动机械使用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的", "", "保留购买凭证", "接受相关检查"⟩
theorem rule_575e05332953_26 (e) :
    evaluate check_575e05332953_26 e = .opposed ↔ Violated check_575e05332953_26 e :=
  conflict_iff _ _
example : tests check_575e05332953_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第三十六条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_575e05332953_36 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_575e05332953_36 (e) :
    evaluate check_575e05332953_36 e = .opposed ↔ Violated check_575e05332953_36 e :=
  conflict_iff _ _
example : tests check_575e05332953_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第三十八条（节选）　在配套设立专用烟道的商住综合楼开设餐饮服务项目的，应当通过专用烟道排放油烟，不得封堵、改变专用烟道。
条件下的义务与禁止
-/
def check_575e05332953_38 : Branch := ⟨.db, "在配套设立专用烟道的商住综合楼开设餐饮服务项目的", "", "通过专用烟道排放油烟", "封堵、改变专用烟道"⟩
theorem rule_575e05332953_38 (e) :
    evaluate check_575e05332953_38 e = .opposed ↔ Violated check_575e05332953_38 e :=
  conflict_iff _ _
example : tests check_575e05332953_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第三十九条（节选）　建设单位在商品住房或者商业用房销售过程中，应当对所销售的楼盘有无专用烟道进行告知、公示，并在销售合同中予以标注。
条件下的两项义务
-/
def check_575e05332953_39 : Branch := ⟨.dd, "建设单位在商品住房或者商业用房销售过程中", "", "对所销售的楼盘有无专用烟道进行告知、公示", "在销售合同中予以标注"⟩
theorem rule_575e05332953_39 (e) :
    evaluate check_575e05332953_39 e = .opposed ↔ Violated check_575e05332953_39 e :=
  conflict_iff _ _
example : tests check_575e05332953_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第二十八条（节选）　对不听劝阻、制止的，应当及时报告有关部门，并协助取证。
条件下的两项义务
-/
def check_8467c397cbfe_28 : Branch := ⟨.dd, "对不听劝阻、制止的", "", "及时报告有关部门", "协助取证"⟩
theorem rule_8467c397cbfe_28 (e) :
    evaluate check_8467c397cbfe_28 e = .opposed ↔ Violated check_8467c397cbfe_28 e :=
  conflict_iff _ _
example : tests check_8467c397cbfe_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
