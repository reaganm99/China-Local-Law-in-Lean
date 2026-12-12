import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第十三条（节选）　房屋实行物业服务等方式委托管理的，物业服务企业或者其他物业管理人应当按照合同的约定，承担房屋共有部分、共用设施设备的检查、养护、维修等工作，并建立相应的管理档案。
条件履责分支核对
-/
def check_706422380809_13 : Rule := ⟨"房屋实行物业服务等方式委托管理的", .caseFact, "物业服务企业或者其他物业管理人", .duty, "按照合同的约定，承担房屋共有部分、共用设施设备的检查、养护、维修等工作，并建立相应的管理档案"⟩
theorem rule_706422380809_13 (e : Evidence) :
    favorable (review check_706422380809_13 e) ↔ supported check_706422380809_13 e :=
  review_iff check_706422380809_13 e
example : tests check_706422380809_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十一条（节选）　对危险房屋采取改造、加固处理等方式治理的，房屋安全责任人应当委托原设计单位或者具有相应资质等级的设计单位出具改造、加固设计文件，依法取得城乡建设或者城乡规划等行政主管部门的许可，并委托具有相应资质的施工单位实施。
条件履责分支核对
-/
def check_706422380809_31 : Rule := ⟨"对危险房屋采取改造、加固处理等方式治理的", .caseFact, "房屋安全责任人", .duty, "委托原设计单位或者具有相应资质等级的设计单位出具改造、加固设计文件，依法取得城乡建设或者城乡规划等行政主管部门的许可，并委托具有相应资质的施工单位实施"⟩
theorem rule_706422380809_31 (e : Evidence) :
    favorable (review check_706422380809_31 e) ↔ supported check_706422380809_31 e :=
  review_iff check_706422380809_31 e
example : tests check_706422380809_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十四条（节选）　拆除工程施工十五日前，房屋安全责任人或者施工单位应当向房屋所在地的县（市）房地产行政主管部门或者区房屋安全主管部门备案。
事前履责分支核对
-/
def check_706422380809_34 : Rule := ⟨"拆除工程施工十五日前", .before, "房屋安全责任人或者施工单位", .duty, "向房屋所在地的县（市）房地产行政主管部门或者区房屋安全主管部门备案"⟩
theorem rule_706422380809_34 (e : Evidence) :
    favorable (review check_706422380809_34 e) ↔ supported check_706422380809_34 e :=
  review_iff check_706422380809_34 e
example : tests check_706422380809_34 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第八条（节选）　消费者购买的电动自行车，因不符合国家安全技术标准或者未经强制性产品认证而不能登记上牌的，可以要求销售者退货或者换货；
条件授权分支核对
-/
def check_0f57e5f208ac_8 : Rule := ⟨"消费者购买的电动自行车，因不符合国家安全技术标准或者未经强制性产品认证而不能登记上牌的", .caseFact, "", .permission, "要求销售者退货或者换货"⟩
theorem rule_0f57e5f208ac_8 (e : Evidence) :
    favorable (review check_0f57e5f208ac_8 e) ↔ supported check_0f57e5f208ac_8 e :=
  review_iff check_0f57e5f208ac_8 e
example : tests check_0f57e5f208ac_8 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
