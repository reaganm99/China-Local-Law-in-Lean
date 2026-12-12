import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第二十一条（节选）　土地使用权划拨、出让或者进行土地储备开发项目之前，应当由市文物行政主管部门组织开展考古调查、勘探，并根据考古调查、勘探报告提出供地意见。
事前履责分支核对
-/
def check_43395950b01d_21 : Rule := ⟨"土地使用权划拨、出让或者进行土地储备开发项目之前", .before, "", .duty, "由市文物行政主管部门组织开展考古调查、勘探，并根据考古调查、勘探报告提出供地意见"⟩
theorem rule_43395950b01d_21 (e : Evidence) :
    favorable (review check_43395950b01d_21 e) ↔ supported check_43395950b01d_21 e :=
  review_iff check_43395950b01d_21 e
example : tests check_43395950b01d_21 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第二十八条（节选）　常务委员会收到提请审议的地方性法规案后，主任会议先交有关的专门委员会审议的，有关的专门委员会应当对地方性法规案的立法必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告。
条件履责分支核对
-/
def check_4aa6790e2e10_28 : Rule := ⟨"常务委员会收到提请审议的地方性法规案后，主任会议先交有关的专门委员会审议的", .caseFact, "有关的专门委员会", .duty, "对地方性法规案的立法必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告"⟩
theorem rule_4aa6790e2e10_28 (e : Evidence) :
    favorable (review check_4aa6790e2e10_28 e) ↔ supported check_4aa6790e2e10_28 e :=
  review_iff check_4aa6790e2e10_28 e
example : tests check_4aa6790e2e10_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_4aa6790e2e10_42 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_4aa6790e2e10_42 (e : Evidence) :
    favorable (review check_4aa6790e2e10_42 e) ↔ supported check_4aa6790e2e10_42 e :=
  review_iff check_4aa6790e2e10_42 e
example : tests check_4aa6790e2e10_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第三十五条（节选）　城乡规划主管部门核发规划许可依据的建设项目批准、核准、备案文件等被确认正式撤销、撤回、吊销、作废或者土地使用权被收回的，城乡规划主管部门应当撤销相应的规划许可，并在本部门网站或者专门场所进行公告声明。
条件履责分支核对
-/
def check_bfe44ea86808_35 : Rule := ⟨"城乡规划主管部门核发规划许可依据的建设项目批准、核准、备案文件等被确认正式撤销、撤回、吊销、作废或者土地使用权被收回的", .caseFact, "城乡规划主管部门", .duty, "撤销相应的规划许可，并在本部门网站或者专门场所进行公告声明"⟩
theorem rule_bfe44ea86808_35 (e : Evidence) :
    favorable (review check_bfe44ea86808_35 e) ↔ supported check_bfe44ea86808_35 e :=
  review_iff check_bfe44ea86808_35 e
example : tests check_bfe44ea86808_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第三十六条（节选）　需要分期建设的，经城乡规划主管部门同意后，可以分期申请办理建设工程规划许可证。
事后授权分支核对
-/
def check_bfe44ea86808_36 : Rule := ⟨"需要分期建设的，经城乡规划主管部门同意后", .after, "", .permission, "分期申请办理建设工程规划许可证"⟩
theorem rule_bfe44ea86808_36 (e : Evidence) :
    favorable (review check_bfe44ea86808_36 e) ↔ supported check_bfe44ea86808_36 e :=
  review_iff check_bfe44ea86808_36 e
example : tests check_bfe44ea86808_36 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第三十六条（节选）　已获得文明行为促进工作有关荣誉称号的县（市）区、村镇、单位、家庭、学校和个人，有弄虚作假等行为或者文明水平明显下降的，授予荣誉称号的单位可以取消其荣誉称号。
条件授权分支核对
-/
def check_94b247d91894_36 : Rule := ⟨"已获得文明行为促进工作有关荣誉称号的县（市）区、村镇、单位、家庭、学校和个人，有弄虚作假等行为或者文明水平明显下降的", .caseFact, "授予荣誉称号的单位", .permission, "取消其荣誉称号"⟩
theorem rule_94b247d91894_36 (e : Evidence) :
    favorable (review check_94b247d91894_36 e) ↔ supported check_94b247d91894_36 e :=
  review_iff check_94b247d91894_36 e
example : tests check_94b247d91894_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第十三条（节选）　已有的生活垃圾分类收集设施，不符合相关标准和规范的，应当予以改造。
条件履责分支核对
-/
def check_83e6d764a761_13 : Rule := ⟨"已有的生活垃圾分类收集设施，不符合相关标准和规范的", .caseFact, "", .duty, "予以改造"⟩
theorem rule_83e6d764a761_13 (e : Evidence) :
    favorable (review check_83e6d764a761_13 e) ↔ supported check_83e6d764a761_13 e :=
  review_iff check_83e6d764a761_13 e
example : tests check_83e6d764a761_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
