import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十三条（节选）　地方性法规草案的起草，一般应当对制定该法规的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定，并且符合立法技术规范要求。
义务中的两项关联记录
-/
def check_3147a4f1ca12_13 : Rule :=
  ⟨"地方性法规草案的起草，一般应当对制定该法规的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定，并且符合立法技术规范要求。", .duty, "对制定该法规的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定", "符合立法技术规范要求"⟩
theorem rule_3147a4f1ca12_13 (e : Evidence)
    (hs : e.scope check_3147a4f1ca12_13.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_3147a4f1ca12_13 e = .both ↔
      e.recorded check_3147a4f1ca12_13.first = .yes ∧ e.recorded check_3147a4f1ca12_13.second = .yes :=
  complete_iff check_3147a4f1ca12_13 e hs hm
example : tests check_3147a4f1ca12_13 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十九条（节选）　航空港、火车站、客运码头、长途汽车站、大型宾馆、商业中心和其他客流集散地，应当设置出租汽车营业站，并向出租汽车全行业开放。
义务中的两项关联记录
-/
def check_0f9b0e745a36_19 : Rule :=
  ⟨"航空港、火车站、客运码头、长途汽车站、大型宾馆、商业中心和其他客流集散地，应当设置出租汽车营业站，并向出租汽车全行业开放。", .duty, "设置出租汽车营业站", "向出租汽车全行业开放"⟩
theorem rule_0f9b0e745a36_19 (e : Evidence)
    (hs : e.scope check_0f9b0e745a36_19.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_0f9b0e745a36_19 e = .both ↔
      e.recorded check_0f9b0e745a36_19.first = .yes ∧ e.recorded check_0f9b0e745a36_19.second = .yes :=
  complete_iff check_0f9b0e745a36_19 e hs hm
example : tests check_0f9b0e745a36_19 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二十条（节选）　进入森林公园的交通工具，应当按照森林公园经营机构规定的路线行驶，并在指定地点停放。
义务中的两项关联记录
-/
def check_edc15a268f3c_20 : Rule :=
  ⟨"进入森林公园的交通工具，应当按照森林公园经营机构规定的路线行驶，并在指定地点停放。", .duty, "按照森林公园经营机构规定的路线行驶", "在指定地点停放"⟩
theorem rule_edc15a268f3c_20 (e : Evidence)
    (hs : e.scope check_edc15a268f3c_20.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_edc15a268f3c_20 e = .both ↔
      e.recorded check_edc15a268f3c_20.first = .yes ∧ e.recorded check_edc15a268f3c_20.second = .yes :=
  complete_iff check_edc15a268f3c_20 e hs hm
example : tests check_edc15a268f3c_20 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
