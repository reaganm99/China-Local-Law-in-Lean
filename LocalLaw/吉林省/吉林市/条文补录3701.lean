import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第三十六条（节选）　物业共用部位、共用设施设备保修期满后，出现相关法律法规规定的严重危及人身、房屋安全等紧急情况时，可以应急启用专项维修资金。
当时授权分支核对
-/
def check_8b1d0031dabf_36 : Rule := ⟨"物业共用部位、共用设施设备保修期满后，出现相关法律法规规定的严重危及人身、房屋安全等紧急情况时", .atEvent, "", .permission, "应急启用专项维修资金"⟩
theorem rule_8b1d0031dabf_36 (e : Evidence) :
    favorable (review check_8b1d0031dabf_36 e) ↔ supported check_8b1d0031dabf_36 e :=
  review_iff check_8b1d0031dabf_36 e
example : tests check_8b1d0031dabf_36 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第七条（节选）　市人民政府作出的房屋征收决定涉及被征收人数五百户（含本数）以上，县级人民政府作出的征收决定涉及被征收人数二百户（含本数）以上的，应当经本级人民政府常务会议讨论决定。
条件履责分支核对
-/
def check_8504fb5c92d5_7 : Rule := ⟨"市人民政府作出的房屋征收决定涉及被征收人数五百户（含本数）以上，县级人民政府作出的征收决定涉及被征收人数二百户（含本数）以上的", .caseFact, "", .duty, "经本级人民政府常务会议讨论决定"⟩
theorem rule_8504fb5c92d5_7 (e : Evidence) :
    favorable (review check_8504fb5c92d5_7 e) ↔ supported check_8504fb5c92d5_7 e :=
  review_iff check_8504fb5c92d5_7 e
example : tests check_8504fb5c92d5_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三十二条（节选）　住宅房屋被征收人选择房屋产权调换，按照本条例的规定确定产权调换房屋的面积后，仍需增加面积的，应当书面向房屋征收部门提出申请。
条件履责分支核对
-/
def check_8504fb5c92d5_32 : Rule := ⟨"住宅房屋被征收人选择房屋产权调换，按照本条例的规定确定产权调换房屋的面积后，仍需增加面积的", .caseFact, "", .duty, "书面向房屋征收部门提出申请"⟩
theorem rule_8504fb5c92d5_32 (e : Evidence) :
    favorable (review check_8504fb5c92d5_32 e) ↔ supported check_8504fb5c92d5_32 e :=
  review_iff check_8504fb5c92d5_32 e
example : tests check_8504fb5c92d5_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四十四条（节选）　协商同意的，房屋征收部门应当对被征收的房屋予以重建，或者根据国家有关规定按照被征收房屋的市场评估价值予以补偿。
条件履责分支核对
-/
def check_8504fb5c92d5_44 : Rule := ⟨"协商同意的", .caseFact, "房屋征收部门", .duty, "对被征收的房屋予以重建，或者根据国家有关规定按照被征收房屋的市场评估价值予以补偿"⟩
theorem rule_8504fb5c92d5_44 (e : Evidence) :
    favorable (review check_8504fb5c92d5_44 e) ↔ supported check_8504fb5c92d5_44 e :=
  review_iff check_8504fb5c92d5_44 e
example : tests check_8504fb5c92d5_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三十四条（节选）　调整事项较为单一或者部分修改的法规案，意见比较一致的，可以经过一次常务委员会会议审议即交付表决。
条件授权分支核对
-/
def check_e18200e5f990_34 : Rule := ⟨"调整事项较为单一或者部分修改的法规案，意见比较一致的", .caseFact, "", .permission, "经过一次常务委员会会议审议即交付表决"⟩
theorem rule_e18200e5f990_34 (e : Evidence) :
    favorable (review check_e18200e5f990_34 e) ↔ supported check_e18200e5f990_34 e :=
  review_iff check_e18200e5f990_34 e
example : tests check_e18200e5f990_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第四十三条（节选）　本市人民代表大会常务委员会编制的立法规划、立法计划，在提交主任会议通过前，应当将草案报省人大常委会法制工作机构征求意见。
事前履责分支核对
-/
def check_e18200e5f990_43 : Rule := ⟨"本市人民代表大会常务委员会编制的立法规划、立法计划，在提交主任会议通过前", .before, "", .duty, "将草案报省人大常委会法制工作机构征求意见"⟩
theorem rule_e18200e5f990_43 (e : Evidence) :
    favorable (review check_e18200e5f990_43 e) ↔ supported check_e18200e5f990_43 e :=
  review_iff check_e18200e5f990_43 e
example : tests check_e18200e5f990_43 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五十二条（节选）　因临时占用国有土地的，应当到自然资源主管部门办理临时用地审批手续，领取临时用地许可证。
条件履责分支核对
-/
def check_a7efacf4f037_52 : Rule := ⟨"因临时占用国有土地的", .caseFact, "", .duty, "到自然资源主管部门办理临时用地审批手续，领取临时用地许可证"⟩
theorem rule_a7efacf4f037_52 (e : Evidence) :
    favorable (review check_a7efacf4f037_52 e) ↔ supported check_a7efacf4f037_52 e :=
  review_iff check_a7efacf4f037_52 e
example : tests check_a7efacf4f037_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第二十九条（节选）　房屋权属转移登记后，房屋权利人应当持房屋权属证书和原土地使用权证书，向土地登记机关申请土地使用权变更登记。
事后履责分支核对
-/
def check_eb81c31c59b4_29 : Rule := ⟨"房屋权属转移登记后", .after, "房屋权利人", .duty, "持房屋权属证书和原土地使用权证书，向土地登记机关申请土地使用权变更登记"⟩
theorem rule_eb81c31c59b4_29 (e : Evidence) :
    favorable (review check_eb81c31c59b4_29 e) ↔ supported check_eb81c31c59b4_29 e :=
  review_iff check_eb81c31c59b4_29 e
example : tests check_eb81c31c59b4_29 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第三十三条（节选）　旅行社与其他旅行社或者住宿、餐饮、交通、购物、旅游景区（景点）等相关旅游经营者发生业务往来的，应当订立旅游接待合同，明确服务项目、服务质量、价格标准、违约责任等事项。
条件履责分支核对
-/
def check_ef06595ad1cd_33 : Rule := ⟨"旅行社与其他旅行社或者住宿、餐饮、交通、购物、旅游景区（景点）等相关旅游经营者发生业务往来的", .caseFact, "", .duty, "订立旅游接待合同，明确服务项目、服务质量、价格标准、违约责任等事项"⟩
theorem rule_ef06595ad1cd_33 (e : Evidence) :
    favorable (review check_ef06595ad1cd_33 e) ↔ supported check_ef06595ad1cd_33 e :=
  review_iff check_ef06595ad1cd_33 e
example : tests check_ef06595ad1cd_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第三十四条（节选）　输入缓冲区及过境动物和动物产品的，应当经指定通道进入或者通过，并且接受动物卫生监督机构的监督检查。
条件履责分支核对
-/
def check_a3aea6a8be44_34 : Rule := ⟨"输入缓冲区及过境动物和动物产品的", .caseFact, "", .duty, "经指定通道进入或者通过，并且接受动物卫生监督机构的监督检查"⟩
theorem rule_a3aea6a8be44_34 (e : Evidence) :
    favorable (review check_a3aea6a8be44_34 e) ↔ supported check_a3aea6a8be44_34 e :=
  review_iff check_a3aea6a8be44_34 e
example : tests check_a3aea6a8be44_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二十条（节选）　因建设和采矿使植被遭到破坏的，必须采取措施恢复表土层和植被，防止水土流失。
条件履责分支核对
-/
def check_68580fe61262_20 : Rule := ⟨"因建设和采矿使植被遭到破坏的", .caseFact, "", .duty, "采取措施恢复表土层和植被，防止水土流失"⟩
theorem rule_68580fe61262_20 (e : Evidence) :
    favorable (review check_68580fe61262_20 e) ↔ supported check_68580fe61262_20 e :=
  review_iff check_68580fe61262_20 e
example : tests check_68580fe61262_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
