import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第十五条（节选）　已建成居住区没有社区综合服务设施或者不能满足需要的，县（区）人民政府可以采取改（扩）建、置换、购买、租赁、借用等方式，完善城乡社区综合服务设施。
条件授权分支核对
-/
def check_81363e7a7b78_15 : Rule := ⟨"已建成居住区没有社区综合服务设施或者不能满足需要的", .caseFact, "县（区）人民政府", .permission, "采取改（扩）建、置换、购买、租赁、借用等方式，完善城乡社区综合服务设施"⟩
theorem rule_81363e7a7b78_15 (e : Evidence) :
    favorable (review check_81363e7a7b78_15 e) ↔ supported check_81363e7a7b78_15 e :=
  review_iff check_81363e7a7b78_15 e
example : tests check_81363e7a7b78_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十一条（节选）　主要街路和重点地区的在建工程停工一年以上的，建设单位应当进行必要的外观改造、维护，保持外观整洁。
条件履责分支核对
-/
def check_6e7b49deac7d_11 : Rule := ⟨"主要街路和重点地区的在建工程停工一年以上的", .caseFact, "建设单位", .duty, "进行必要的外观改造、维护，保持外观整洁"⟩
theorem rule_6e7b49deac7d_11 (e : Evidence) :
    favorable (review check_6e7b49deac7d_11 e) ↔ supported check_6e7b49deac7d_11 e :=
  review_iff check_6e7b49deac7d_11 e
example : tests check_6e7b49deac7d_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十五条（节选）　利用建筑外立面设置广告载体、牌匾标识或者景观照明等设施的，应当符合户外广告、牌匾标识、景观照明等相关规划要求和技术规范，符合城市容貌标准。
条件履责分支核对
-/
def check_6e7b49deac7d_15 : Rule := ⟨"利用建筑外立面设置广告载体、牌匾标识或者景观照明等设施的", .caseFact, "", .duty, "符合户外广告、牌匾标识、景观照明等相关规划要求和技术规范，符合城市容貌标准"⟩
theorem rule_6e7b49deac7d_15 (e : Evidence) :
    favorable (review check_6e7b49deac7d_15 e) ↔ supported check_6e7b49deac7d_15 e :=
  review_iff check_6e7b49deac7d_15 e
example : tests check_6e7b49deac7d_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第二十四条（节选）　生活垃圾处理单位在接收收集、运输单位交付的生活垃圾时，发现不符合生活垃圾分类标准的，应当要求其进行分类分拣；
条件履责分支核对
-/
def check_1b2583f55ed4_24 : Rule := ⟨"生活垃圾处理单位在接收收集、运输单位交付的生活垃圾时，发现不符合生活垃圾分类标准的", .caseFact, "", .duty, "要求其进行分类分拣"⟩
theorem rule_1b2583f55ed4_24 (e : Evidence) :
    favorable (review check_1b2583f55ed4_24 e) ↔ supported check_1b2583f55ed4_24 e :=
  review_iff check_1b2583f55ed4_24 e
example : tests check_1b2583f55ed4_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
