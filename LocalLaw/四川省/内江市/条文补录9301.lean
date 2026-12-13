import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第十二条（节选）　建设项目应当按照下列要求配套建设海绵城市设施：（一）建筑与小区按照低影响开发要求规划建设雨水系统，提高对雨水的积存、滞蓄、净化和利用能力；（二）道路、广场和停车场的雨水引入绿地内，增强对雨水的消纳功能；（三）公园和绿地采取低影响开发措施，消纳自身雨水，并为周边区域雨水提供滞蓄空间，积存的雨水用于绿地浇灌、道路冲洗等；（四）工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施；（五）城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力；（六）城市排水实施雨污分流或者清污分流，科学布局雨水调蓄利用设施，提高内涝防治水平；（七）其他建设海绵城市设施的要求。
按项核对办理要求
-/
def check_d9e259300634_12 : Rule :=
  ⟨"建设项目应当按照下列要求配套建设海绵城市设施：", .duty, ["建筑与小区按照低影响开发要求规划建设雨水系统，提高对雨水的积存、滞蓄、净化和利用能力", "道路、广场和停车场的雨水引入绿地内，增强对雨水的消纳功能", "公园和绿地采取低影响开发措施，消纳自身雨水，并为周边区域雨水提供滞蓄空间，积存的雨水用于绿地浇灌、道路冲洗等", "工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施", "城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力", "城市排水实施雨污分流或者清污分流，科学布局雨水调蓄利用设施，提高内涝防治水平", "其他建设海绵城市设施的要求"]⟩
theorem rule_d9e259300634_12 (i : Nat) (e : Evidence) :
    review check_d9e259300634_12 i e = positive check_d9e259300634_12.mode ↔
    e.scope check_d9e259300634_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d9e259300634_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d9e259300634_12 i e
example : tests check_d9e259300634_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第二十一条（节选）　单位和个人应当按照下列规定在指定地点分类投放生活垃圾：（一）可回收物投放至可回收物收集容器、收集点或者交售给再生资源回收经营者；（二）有害垃圾投放至有害垃圾收集容器或者交给有害垃圾回收站点；（三）厨余垃圾投放至厨余垃圾收集容器；（四）其他垃圾投放至其他垃圾收集容器。
按项核对办理要求
-/
def check_d0bb90d4f38e_21 : Rule :=
  ⟨"单位和个人应当按照下列规定在指定地点分类投放生活垃圾：", .duty, ["可回收物投放至可回收物收集容器、收集点或者交售给再生资源回收经营者", "有害垃圾投放至有害垃圾收集容器或者交给有害垃圾回收站点", "厨余垃圾投放至厨余垃圾收集容器", "其他垃圾投放至其他垃圾收集容器"]⟩
theorem rule_d0bb90d4f38e_21 (i : Nat) (e : Evidence) :
    review check_d0bb90d4f38e_21 i e = positive check_d0bb90d4f38e_21.mode ↔
    e.scope check_d0bb90d4f38e_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0bb90d4f38e_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d0bb90d4f38e_21 i e
example : tests check_d0bb90d4f38e_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
