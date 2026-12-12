import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第八条（节选）　申请人在办理适用告知承诺制的事项时，书面承诺符合相关条件并提交相关材料的，有关部门应当即时办理。
条件履责分支核对
-/
def check_485ca466dd1f_8 : Rule := ⟨"申请人在办理适用告知承诺制的事项时，书面承诺符合相关条件并提交相关材料的", .caseFact, "有关部门", .duty, "即时办理"⟩
theorem rule_485ca466dd1f_8 (e : Evidence) :
    favorable (review check_485ca466dd1f_8 e) ↔ supported check_485ca466dd1f_8 e :=
  review_iff check_485ca466dd1f_8 e
example : tests check_485ca466dd1f_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第三十五条（节选）　有关的专门委员会审议或者常务委员会有关的工作机构审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的，应当提出处理意见。
条件履责分支核对
-/
def check_689b32c685c6_35 : Rule := ⟨"有关的专门委员会审议或者常务委员会有关的工作机构审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_689b32c685c6_35 (e : Evidence) :
    favorable (review check_689b32c685c6_35 e) ↔ supported check_689b32c685c6_35 e :=
  review_iff check_689b32c685c6_35 e
example : tests check_689b32c685c6_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第四十二条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_689b32c685c6_42 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_689b32c685c6_42 (e : Evidence) :
    favorable (review check_689b32c685c6_42 e) ↔ supported check_689b32c685c6_42 e :=
  review_iff check_689b32c685c6_42 e
example : tests check_689b32c685c6_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第八条（节选）　编制国土空间总体规划时，应当结合人口分布、城市空间格局、道路系统布局等因素，同时征求三线主管部门意见，对三线的布局、规模等作出总体安排。
当时履责分支核对
-/
def check_7ff37d4643af_8 : Rule := ⟨"编制国土空间总体规划时", .atEvent, "", .duty, "结合人口分布、城市空间格局、道路系统布局等因素，同时征求三线主管部门意见，对三线的布局、规模等作出总体安排"⟩
theorem rule_7ff37d4643af_8 (e : Evidence) :
    favorable (review check_7ff37d4643af_8 e) ↔ supported check_7ff37d4643af_8 e :=
  review_iff check_7ff37d4643af_8 e
example : tests check_7ff37d4643af_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第二十三条（节选）　因抢修、抢险救灾、应急保障等紧急情况需要临时挖掘城市道路、占用绿地或者迁移、砍伐树木的，可以依法先行施工，同时通知住房城乡建设主管部门及相关主管部门，按照有关规定补办批准手续。
条件授权分支核对
-/
def check_7ff37d4643af_23 : Rule := ⟨"因抢修、抢险救灾、应急保障等紧急情况需要临时挖掘城市道路、占用绿地或者迁移、砍伐树木的", .caseFact, "", .permission, "依法先行施工，同时通知住房城乡建设主管部门及相关主管部门，按照有关规定补办批准手续"⟩
theorem rule_7ff37d4643af_23 (e : Evidence) :
    favorable (review check_7ff37d4643af_23 e) ↔ supported check_7ff37d4643af_23 e :=
  review_iff check_7ff37d4643af_23 e
example : tests check_7ff37d4643af_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第十九条（节选）　预报有高温、干旱、大风等高火险天气的，县级以上人民政府应当划定森林高火险区，规定森林高火险期。
条件履责分支核对
-/
def check_d1635d5953e7_19 : Rule := ⟨"预报有高温、干旱、大风等高火险天气的", .caseFact, "县级以上人民政府", .duty, "划定森林高火险区，规定森林高火险期"⟩
theorem rule_d1635d5953e7_19 (e : Evidence) :
    favorable (review check_d1635d5953e7_19 e) ↔ supported check_d1635d5953e7_19 e :=
  review_iff check_d1635d5953e7_19 e
example : tests check_d1635d5953e7_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
