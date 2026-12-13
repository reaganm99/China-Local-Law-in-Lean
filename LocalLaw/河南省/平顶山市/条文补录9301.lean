import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第十一条（节选）　电梯投入使用前，应当按照下列规定确定电梯使用单位：（一）新安装电梯未移交所有权人的，住宅建设单位为电梯使用单位；（二）自行管理的，所有权人为电梯使用单位；（三）委托物业服务企业或者其他管理人管理的，受委托人为电梯使用单位；（四）政府出资建设或者购买的保障性住房，应当确定电梯使用单位。
按项核对办理要求
-/
def check_9e69ad47517e_11 : Rule :=
  ⟨"电梯投入使用前，应当按照下列规定确定电梯使用单位：", .duty, ["新安装电梯未移交所有权人的，住宅建设单位为电梯使用单位", "自行管理的，所有权人为电梯使用单位", "委托物业服务企业或者其他管理人管理的，受委托人为电梯使用单位", "政府出资建设或者购买的保障性住房，应当确定电梯使用单位"]⟩
theorem rule_9e69ad47517e_11 (i : Nat) (e : Evidence) :
    review check_9e69ad47517e_11 i e = positive check_9e69ad47517e_11.mode ↔
    e.scope check_9e69ad47517e_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e69ad47517e_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e69ad47517e_11 i e
example : tests check_9e69ad47517e_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十三条（节选）　新建、改建、扩建下列建设项目，应当按照控制性详细规划的要求和公共交通配建标准，配套建设相应的城市公共汽车客运设施：（一）大型住宅区、大型商业区、产业园区和机场、火车站、长途汽车站等客流集散场所；（二）教育、文化、卫生、体育、娱乐等大型公共设施；（三）其他人流量密集的公共场所。
按项核对办理要求
-/
def check_010104d99d63_13 : Rule :=
  ⟨"新建、改建、扩建下列建设项目，应当按照控制性详细规划的要求和公共交通配建标准，配套建设相应的城市公共汽车客运设施：", .duty, ["大型住宅区、大型商业区、产业园区和机场、火车站、长途汽车站等客流集散场所", "教育、文化、卫生、体育、娱乐等大型公共设施", "其他人流量密集的公共场所"]⟩
theorem rule_010104d99d63_13 (i : Nat) (e : Evidence) :
    review check_010104d99d63_13 i e = positive check_010104d99d63_13.mode ↔
    e.scope check_010104d99d63_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_010104d99d63_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_010104d99d63_13 i e
example : tests check_010104d99d63_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第十一条（节选）　市、县（市）、石龙区水行政主管部门应当将下列取用水单位和个人纳入计划用水管理：（一）纳入取水许可管理并且使用自建供水设施供水的；（二）使用公共供水并且用水量达到规定用水规模的；（三）洗浴、洗车、游泳、水上娱乐、制水等特种行业用水的；（四）法律、法规规定的其他应当纳入计划用水管理的。
按项核对办理要求
-/
def check_e66fd5f03f7b_11 : Rule :=
  ⟨"市、县（市）、石龙区水行政主管部门应当将下列取用水单位和个人纳入计划用水管理：", .duty, ["纳入取水许可管理并且使用自建供水设施供水的", "使用公共供水并且用水量达到规定用水规模的", "洗浴、洗车、游泳、水上娱乐、制水等特种行业用水的", "法律、法规规定的其他应当纳入计划用水管理的"]⟩
theorem rule_e66fd5f03f7b_11 (i : Nat) (e : Evidence) :
    review check_e66fd5f03f7b_11 i e = positive check_e66fd5f03f7b_11.mode ↔
    e.scope check_e66fd5f03f7b_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e66fd5f03f7b_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e66fd5f03f7b_11 i e
example : tests check_e66fd5f03f7b_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第二十九条（节选）　下列新建项目，应当配套建设建筑中水设施系统：（一）单体建筑面积在二万平方米以上的宾馆、商场、公寓、综合性服务楼以及高层住宅；（二）地上总建筑面积在三万平方米以上的机关、科研单位、学校、大型综合性文化、体育设施；（三）规划人口在三万人以上或者日建筑中水回用量在七百五十立方米以上的住宅小区。
按项核对办理要求
-/
def check_e66fd5f03f7b_29 : Rule :=
  ⟨"下列新建项目，应当配套建设建筑中水设施系统：", .duty, ["单体建筑面积在二万平方米以上的宾馆、商场、公寓、综合性服务楼以及高层住宅", "地上总建筑面积在三万平方米以上的机关、科研单位、学校、大型综合性文化、体育设施", "规划人口在三万人以上或者日建筑中水回用量在七百五十立方米以上的住宅小区"]⟩
theorem rule_e66fd5f03f7b_29 (i : Nat) (e : Evidence) :
    review check_e66fd5f03f7b_29 i e = positive check_e66fd5f03f7b_29.mode ↔
    e.scope check_e66fd5f03f7b_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e66fd5f03f7b_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e66fd5f03f7b_29 i e
example : tests check_e66fd5f03f7b_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
