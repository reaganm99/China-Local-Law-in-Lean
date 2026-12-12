import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第九条（节选）　有条件集体讨论的，应当经过集体讨论，取得一致意见后签名提出，以示共同负责。
条件履责分支核对
-/
def check_14f0b318237e_9 : Rule := ⟨"有条件集体讨论的", .caseFact, "", .duty, "经过集体讨论，取得一致意见后签名提出，以示共同负责"⟩
theorem rule_14f0b318237e_9 (e : Evidence) :
    favorable (review check_14f0b318237e_9 e) ↔ supported check_14f0b318237e_9 e :=
  review_iff check_14f0b318237e_9 e
example : tests check_14f0b318237e_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十四条（节选）　在专门委员会会议或者代表团会议上答复的，有关的专门委员会或者代表团应当将答复质询案的情况向主席团或常务主席报告。
条件履责分支核对
-/
def check_6dfd6f3d15ff_64 : Rule := ⟨"在专门委员会会议或者代表团会议上答复的", .caseFact, "有关的专门委员会或者代表团", .duty, "将答复质询案的情况向主席团或常务主席报告"⟩
theorem rule_6dfd6f3d15ff_64 (e : Evidence) :
    favorable (review check_6dfd6f3d15ff_64 e) ↔ supported check_6dfd6f3d15ff_64 e :=
  review_iff check_6dfd6f3d15ff_64 e
example : tests check_6dfd6f3d15ff_64 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十三条（节选）　物业服务人在不违反相关规定以及不损害业主、物业使用人合法权益的情况下，经相关业主或者业主大会同意并按照规定办理有关手续后，可以利用物业管理区域内的共有部位、共有设施设备进行经营活动。
事后授权分支核对
-/
def check_038f39fadb8d_53 : Rule := ⟨"物业服务人在不违反相关规定以及不损害业主、物业使用人合法权益的情况下，经相关业主或者业主大会同意并按照规定办理有关手续后", .after, "", .permission, "利用物业管理区域内的共有部位、共有设施设备进行经营活动"⟩
theorem rule_038f39fadb8d_53 (e : Evidence) :
    favorable (review check_038f39fadb8d_53 e) ↔ supported check_038f39fadb8d_53 e :=
  review_iff check_038f39fadb8d_53 e
example : tests check_038f39fadb8d_53 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第十三条（节选）　市、县（市、区）人民政府有关部门组织编制的水利、能源、畜牧业、农业等有关专项规划时，凡涉及桑干河流域生态修复与保护的，应当在该专项规划草案上报审批前进行环境影响评价。
条件履责分支核对
-/
def check_adbd0f335c7d_13 : Rule := ⟨"市、县（市、区）人民政府有关部门组织编制的水利、能源、畜牧业、农业等有关专项规划时，凡涉及桑干河流域生态修复与保护的", .caseFact, "", .duty, "在该专项规划草案上报审批前进行环境影响评价"⟩
theorem rule_adbd0f335c7d_13 (e : Evidence) :
    favorable (review check_adbd0f335c7d_13 e) ↔ supported check_adbd0f335c7d_13 e :=
  review_iff check_adbd0f335c7d_13 e
example : tests check_adbd0f335c7d_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第三十八条（节选）　对于萌蘖能力强、需要通过平茬等技术措施促进更新，或者合理利用灌木商品林资源的，应当遵守有关法律法规和技术规程，并采取必要的防护措施。
条件履责分支核对
-/
def check_dc6d3b0dbf17_38 : Rule := ⟨"对于萌蘖能力强、需要通过平茬等技术措施促进更新，或者合理利用灌木商品林资源的", .caseFact, "", .duty, "遵守有关法律法规和技术规程，并采取必要的防护措施"⟩
theorem rule_dc6d3b0dbf17_38 (e : Evidence) :
    favorable (review check_dc6d3b0dbf17_38 e) ↔ supported check_dc6d3b0dbf17_38 e :=
  review_iff check_dc6d3b0dbf17_38 e
example : tests check_dc6d3b0dbf17_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第三十三条（节选）　没有物业服务企业或者主管单位的，辖区街道办事处应当指导和帮助居民委员会确定专门人员落实电动自行车停放、充电消防安全管理责任。
条件履责分支核对
-/
def check_1ccf96265737_33 : Rule := ⟨"没有物业服务企业或者主管单位的", .caseFact, "辖区街道办事处", .duty, "指导和帮助居民委员会确定专门人员落实电动自行车停放、充电消防安全管理责任"⟩
theorem rule_1ccf96265737_33 (e : Evidence) :
    favorable (review check_1ccf96265737_33 e) ↔ supported check_1ccf96265737_33 e :=
  review_iff check_1ccf96265737_33 e
example : tests check_1ccf96265737_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二十五条（节选）　需要变更取水权的，应当经原审批机关批准，办理变更手续。
条件履责分支核对
-/
def check_06ea2ab4fc2d_25 : Rule := ⟨"需要变更取水权的", .caseFact, "", .duty, "经原审批机关批准，办理变更手续"⟩
theorem rule_06ea2ab4fc2d_25 (e : Evidence) :
    favorable (review check_06ea2ab4fc2d_25 e) ↔ supported check_06ea2ab4fc2d_25 e :=
  review_iff check_06ea2ab4fc2d_25 e
example : tests check_06ea2ab4fc2d_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
