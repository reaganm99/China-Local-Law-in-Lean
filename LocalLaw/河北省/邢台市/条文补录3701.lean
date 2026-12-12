import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十三条（节选）　已经列入市、县级保护名录的保护对象，因不可抗力导致其灭失、严重损毁，或者保护层级、保护类型发生变化的，相关行业主管部门应当提出保护名录调整方案，按照原审批程序报送审批。
条件履责分支核对
-/
def check_30d470be526d_13 : Rule := ⟨"已经列入市、县级保护名录的保护对象，因不可抗力导致其灭失、严重损毁，或者保护层级、保护类型发生变化的", .caseFact, "相关行业主管部门", .duty, "提出保护名录调整方案，按照原审批程序报送审批"⟩
theorem rule_30d470be526d_13 (e : Evidence) :
    favorable (review check_30d470be526d_13 e) ↔ supported check_30d470be526d_13 e :=
  review_iff check_30d470be526d_13 e
example : tests check_30d470be526d_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第十五条（节选）　在不影响其他热用户正常用热和共用供热设施安全运行的前提下，热用户变更用热面积以及其他用热事项的，应当到供热单位办理变更手续。
条件履责分支核对
-/
def check_80c65d310abd_15 : Rule := ⟨"在不影响其他热用户正常用热和共用供热设施安全运行的前提下，热用户变更用热面积以及其他用热事项的", .caseFact, "", .duty, "到供热单位办理变更手续"⟩
theorem rule_80c65d310abd_15 (e : Evidence) :
    favorable (review check_80c65d310abd_15 e) ↔ supported check_80c65d310abd_15 e :=
  review_iff check_80c65d310abd_15 e
example : tests check_80c65d310abd_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第十条（节选）　因防洪、河势改变、水工程出现险情、水生态环境遭到破坏或者河道输水、砂坑平整等情形不宜进行采砂的，市、县级人民政府水行政主管部门可以按照河道管理权限，划定临时禁采区或规定临时禁采期。
条件授权分支核对
-/
def check_f451e0e16617_10 : Rule := ⟨"因防洪、河势改变、水工程出现险情、水生态环境遭到破坏或者河道输水、砂坑平整等情形不宜进行采砂的", .caseFact, "市、县级人民政府水行政主管部门", .permission, "按照河道管理权限，划定临时禁采区或规定临时禁采期"⟩
theorem rule_f451e0e16617_10 (e : Evidence) :
    favorable (review check_f451e0e16617_10 e) ↔ supported check_f451e0e16617_10 e :=
  review_iff check_f451e0e16617_10 e
example : tests check_f451e0e16617_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第三十八条（节选）　信用主体的公共信用信息向信用信息共享平台归集后，据以认定信用主体失信状态的具体行政行为被有关国家机关撤销或者变更的，原公共信用信息提供单位应当在三个工作日内书面告知社会信用主管部门。
条件履责分支核对
-/
def check_14e16e130e0d_38 : Rule := ⟨"信用主体的公共信用信息向信用信息共享平台归集后，据以认定信用主体失信状态的具体行政行为被有关国家机关撤销或者变更的", .caseFact, "原公共信用信息提供单位", .duty, "在三个工作日内书面告知社会信用主管部门"⟩
theorem rule_14e16e130e0d_38 (e : Evidence) :
    favorable (review check_14e16e130e0d_38 e) ↔ supported check_14e16e130e0d_38 e :=
  review_iff check_14e16e130e0d_38 e
example : tests check_14e16e130e0d_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
