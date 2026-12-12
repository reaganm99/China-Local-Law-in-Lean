import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第二十条（节选）　对直接涉及公民、法人或者其他组织切身利益，且有重大意见分歧的，应当召开听证会。
条件履责分支核对
-/
def check_9c707c404940_20 : Rule := ⟨"对直接涉及公民、法人或者其他组织切身利益，且有重大意见分歧的", .caseFact, "", .duty, "召开听证会"⟩
theorem rule_9c707c404940_20 (e : Evidence) :
    favorable (review check_9c707c404940_20 e) ↔ supported check_9c707c404940_20 e :=
  review_iff check_9c707c404940_20 e
example : tests check_9c707c404940_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第二十三条（节选）　市人民政府提出的法规案，涉及主管部门权责不明确，或者意见分歧较大的，应当由市人民政府进行协调明确，形成统一意见。
条件履责分支核对
-/
def check_9c707c404940_23 : Rule := ⟨"市人民政府提出的法规案，涉及主管部门权责不明确，或者意见分歧较大的", .caseFact, "", .duty, "由市人民政府进行协调明确，形成统一意见"⟩
theorem rule_9c707c404940_23 (e : Evidence) :
    favorable (review check_9c707c404940_23 e) ↔ supported check_9c707c404940_23 e :=
  review_iff check_9c707c404940_23 e
example : tests check_9c707c404940_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三十九条（节选）　调整事项较为单一或者部分修改的法规案、废止法规案，各方面意见比较一致的，可以经一次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_9c707c404940_39 : Rule := ⟨"调整事项较为单一或者部分修改的法规案、废止法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议后交付表决"⟩
theorem rule_9c707c404940_39 (e : Evidence) :
    favorable (review check_9c707c404940_39 e) ↔ supported check_9c707c404940_39 e :=
  review_iff check_9c707c404940_39 e
example : tests check_9c707c404940_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五十五条（节选）　列入市人民代表大会及其常务委员会会议议程的法规案，在表决三十日前，应当将该法规草案修改稿报送省人民代表大会常务委员会法制工作机构征求意见。
事前履责分支核对
-/
def check_9c707c404940_55 : Rule := ⟨"列入市人民代表大会及其常务委员会会议议程的法规案，在表决三十日前", .before, "", .duty, "将该法规草案修改稿报送省人民代表大会常务委员会法制工作机构征求意见"⟩
theorem rule_9c707c404940_55 (e : Evidence) :
    favorable (review check_9c707c404940_55 e) ↔ supported check_9c707c404940_55 e :=
  review_iff check_9c707c404940_55 e
example : tests check_9c707c404940_55 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第七十二条（节选）　对法规的内容与法律、行政法规相抵触，与现实情况不适应，或者与相关法规不协调的，应当提出修改或者废止的建议。
条件履责分支核对
-/
def check_9c707c404940_72 : Rule := ⟨"对法规的内容与法律、行政法规相抵触，与现实情况不适应，或者与相关法规不协调的", .caseFact, "", .duty, "提出修改或者废止的建议"⟩
theorem rule_9c707c404940_72 (e : Evidence) :
    favorable (review check_9c707c404940_72 e) ↔ supported check_9c707c404940_72 e :=
  review_iff check_9c707c404940_72 e
example : tests check_9c707c404940_72 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第三十五条（节选）　在非公开出让方式取得的土地上进行改建、扩建，不改变土地使用性质的，土地权属单位在取得有关部门批准、核准或备案文件后，可以持自有土地的使用证明文件向城乡规划主管部门申请核定规划条件。
事后授权分支核对
-/
def check_c9f8eb2faa87_35 : Rule := ⟨"在非公开出让方式取得的土地上进行改建、扩建，不改变土地使用性质的，土地权属单位在取得有关部门批准、核准或备案文件后", .after, "", .permission, "持自有土地的使用证明文件向城乡规划主管部门申请核定规划条件"⟩
theorem rule_c9f8eb2faa87_35 (e : Evidence) :
    favorable (review check_c9f8eb2faa87_35 e) ↔ supported check_c9f8eb2faa87_35 e :=
  review_iff check_c9f8eb2faa87_35 e
example : tests check_c9f8eb2faa87_35 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第二十七条（节选）　因工程建设需要临时使用城市供水的，建设单位应当与供水单位签订临时供水用水协议，按照约定使用。
条件履责分支核对
-/
def check_6b8c23510926_27 : Rule := ⟨"因工程建设需要临时使用城市供水的", .caseFact, "建设单位", .duty, "与供水单位签订临时供水用水协议，按照约定使用"⟩
theorem rule_6b8c23510926_27 (e : Evidence) :
    favorable (review check_6b8c23510926_27 e) ↔ supported check_6b8c23510926_27 e :=
  review_iff check_6b8c23510926_27 e
example : tests check_6b8c23510926_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十四条（节选）　供水单位因工程施工和设备维修等原因，确需临时停止供水或者降低供水水压的，应当在临时停止供水或者降低供水水压前二十四小时通知用户，并向城市供水主管部门报告。
条件履责分支核对
-/
def check_6b8c23510926_34 : Rule := ⟨"供水单位因工程施工和设备维修等原因，确需临时停止供水或者降低供水水压的", .caseFact, "", .duty, "在临时停止供水或者降低供水水压前二十四小时通知用户，并向城市供水主管部门报告"⟩
theorem rule_6b8c23510926_34 (e : Evidence) :
    favorable (review check_6b8c23510926_34 e) ↔ supported check_6b8c23510926_34 e :=
  review_iff check_6b8c23510926_34 e
example : tests check_6b8c23510926_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十六条（节选）　工程建设项目附属的绿化面积因特定条件限制达不到本条例规定标准的，应当依法审批后异地补建，与工程建设项目同步规划、同步实施、同步验收。
条件履责分支核对
-/
def check_0e413a032353_16 : Rule := ⟨"工程建设项目附属的绿化面积因特定条件限制达不到本条例规定标准的", .caseFact, "", .duty, "依法审批后异地补建，与工程建设项目同步规划、同步实施、同步验收"⟩
theorem rule_0e413a032353_16 (e : Evidence) :
    favorable (review check_0e413a032353_16 e) ↔ supported check_0e413a032353_16 e :=
  review_iff check_0e413a032353_16 e
example : tests check_0e413a032353_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第二十七条（节选）　建设单位自取得建设用地使用权之日起六个月内，工程建设项目不能开工建设的，应当进行临时绿化。
条件履责分支核对
-/
def check_0e413a032353_27 : Rule := ⟨"建设单位自取得建设用地使用权之日起六个月内，工程建设项目不能开工建设的", .caseFact, "", .duty, "进行临时绿化"⟩
theorem rule_0e413a032353_27 (e : Evidence) :
    favorable (review check_0e413a032353_27 e) ↔ supported check_0e413a032353_27 e :=
  review_iff check_0e413a032353_27 e
example : tests check_0e413a032353_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第二十六条（节选）　在污水排入排水管网许可证的有效期内，需要变更许可内容的，应当重新申请办理污水排入排水管网许可证。
条件履责分支核对
-/
def check_8af34adee6d2_26 : Rule := ⟨"在污水排入排水管网许可证的有效期内，需要变更许可内容的", .caseFact, "", .duty, "重新申请办理污水排入排水管网许可证"⟩
theorem rule_8af34adee6d2_26 (e : Evidence) :
    favorable (review check_8af34adee6d2_26 e) ↔ supported check_8af34adee6d2_26 e :=
  review_iff check_8af34adee6d2_26 e
example : tests check_8af34adee6d2_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第三十四条（节选）　因抢修城市公共排水设施需要占用、处置道路或绿地的，可以先行占用、处置，抢修完工后恢复原状，并按照规定补办相关手续。
条件授权分支核对
-/
def check_8af34adee6d2_34 : Rule := ⟨"因抢修城市公共排水设施需要占用、处置道路或绿地的", .caseFact, "", .permission, "先行占用、处置，抢修完工后恢复原状，并按照规定补办相关手续"⟩
theorem rule_8af34adee6d2_34 (e : Evidence) :
    favorable (review check_8af34adee6d2_34 e) ↔ supported check_8af34adee6d2_34 e :=
  review_iff check_8af34adee6d2_34 e
example : tests check_8af34adee6d2_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十六条（节选）　实施老旧厂区更新改造的，应当注重工业遗产保护和活化利用，明确保留保护建筑，按照相关要求开展修缮、维护；
条件履责分支核对
-/
def check_f15c3b689913_26 : Rule := ⟨"实施老旧厂区更新改造的", .caseFact, "", .duty, "注重工业遗产保护和活化利用，明确保留保护建筑，按照相关要求开展修缮、维护"⟩
theorem rule_f15c3b689913_26 (e : Evidence) :
    favorable (review check_f15c3b689913_26 e) ↔ supported check_f15c3b689913_26 e :=
  review_iff check_f15c3b689913_26 e
example : tests check_f15c3b689913_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十七条（节选）　实施老旧街区更新改造的，应当优化业态结构、完善老旧楼宇等建筑安全和使用功能、提升空间品质、提高服务水平，拓展新场景、挖掘新消费潜力，推进精品街道、城市客厅、创意园区等活力街区建设。
条件履责分支核对
-/
def check_f15c3b689913_27 : Rule := ⟨"实施老旧街区更新改造的", .caseFact, "", .duty, "优化业态结构、完善老旧楼宇等建筑安全和使用功能、提升空间品质、提高服务水平，拓展新场景、挖掘新消费潜力，推进精品街道、城市客厅、创意园区等活力街区建设"⟩
theorem rule_f15c3b689913_27 (e : Evidence) :
    favorable (review check_f15c3b689913_27 e) ↔ supported check_f15c3b689913_27 e :=
  review_iff check_f15c3b689913_27 e
example : tests check_f15c3b689913_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十九条（节选）　实施公共空间更新改造的，应当统筹绿色空间、滨水空间、慢行系统、边角地、插花地、夹心地等，改善环境品质与风貌特色。
条件履责分支核对
-/
def check_f15c3b689913_29 : Rule := ⟨"实施公共空间更新改造的", .caseFact, "", .duty, "统筹绿色空间、滨水空间、慢行系统、边角地、插花地、夹心地等，改善环境品质与风貌特色"⟩
theorem rule_f15c3b689913_29 (e : Evidence) :
    favorable (review check_f15c3b689913_29 e) ↔ supported check_f15c3b689913_29 e :=
  review_iff check_f15c3b689913_29 e
example : tests check_f15c3b689913_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第四十四条（节选）　城市管理综合行政执法部门及其工作人员违法行使职权，对公民、法人或者其他组织合法权益造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_9a37abb5fb9a_44 : Rule := ⟨"城市管理综合行政执法部门及其工作人员违法行使职权，对公民、法人或者其他组织合法权益造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_9a37abb5fb9a_44 (e : Evidence) :
    favorable (review check_9a37abb5fb9a_44 e) ↔ supported check_9a37abb5fb9a_44 e :=
  review_iff check_9a37abb5fb9a_44 e
example : tests check_9a37abb5fb9a_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第十条（节选）　教育设施规划报送审批前，县级以上人民政府教育行政部门应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。
事前履责分支核对
-/
def check_cf6832bcf45d_10 : Rule := ⟨"教育设施规划报送审批前", .before, "县级以上人民政府教育行政部门", .duty, "将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见"⟩
theorem rule_cf6832bcf45d_10 (e : Evidence) :
    favorable (review check_cf6832bcf45d_10 e) ↔ supported check_cf6832bcf45d_10 e :=
  review_iff check_cf6832bcf45d_10 e
example : tests check_cf6832bcf45d_10 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第十五条（节选）　现有城市中小学、幼儿园生均占地面积未达到本条例第十四条规定标准的，县级以上人民政府应当按照教育设施规划，在城镇建设改造时优先解决。
条件履责分支核对
-/
def check_cf6832bcf45d_15 : Rule := ⟨"现有城市中小学、幼儿园生均占地面积未达到本条例第十四条规定标准的", .caseFact, "县级以上人民政府", .duty, "按照教育设施规划，在城镇建设改造时优先解决"⟩
theorem rule_cf6832bcf45d_15 (e : Evidence) :
    favorable (review check_cf6832bcf45d_15 e) ↔ supported check_cf6832bcf45d_15 e :=
  review_iff check_cf6832bcf45d_15 e
example : tests check_cf6832bcf45d_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二十五条（节选）　居民住宅小区配建幼儿园的，县级以上人民政府自然资源和规划部门在出具建设项目规划条件时，应当明确配建幼儿园的占地面积、建筑面积等。
当时履责分支核对
-/
def check_cf6832bcf45d_25 : Rule := ⟨"居民住宅小区配建幼儿园的，县级以上人民政府自然资源和规划部门在出具建设项目规划条件时", .atEvent, "", .duty, "明确配建幼儿园的占地面积、建筑面积等"⟩
theorem rule_cf6832bcf45d_25 (e : Evidence) :
    favorable (review check_cf6832bcf45d_25 e) ↔ supported check_cf6832bcf45d_25 e :=
  review_iff check_cf6832bcf45d_25 e
example : tests check_cf6832bcf45d_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三十条（节选）　因项目建设壅高水位的，建设单位必须承担相应的堤防建设责任，确保堤防符合原设计防洪标准。
条件履责分支核对
-/
def check_9f9076951686_30 : Rule := ⟨"因项目建设壅高水位的", .caseFact, "建设单位", .duty, "承担相应的堤防建设责任，确保堤防符合原设计防洪标准"⟩
theorem rule_9f9076951686_30 (e : Evidence) :
    favorable (review check_9f9076951686_30 e) ↔ supported check_9f9076951686_30 e :=
  review_iff check_9f9076951686_30 e
example : tests check_9f9076951686_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第六条（节选）　新建、改建、扩建城市道路时，应当优化地下管线空间布局，预留智慧化设施安装条件。
当时履责分支核对
-/
def check_3ebe4c897f91_6 : Rule := ⟨"新建、改建、扩建城市道路时", .atEvent, "", .duty, "优化地下管线空间布局，预留智慧化设施安装条件"⟩
theorem rule_3ebe4c897f91_6 (e : Evidence) :
    favorable (review check_3ebe4c897f91_6 e) ↔ supported check_3ebe4c897f91_6 e :=
  review_iff check_3ebe4c897f91_6 e
example : tests check_3ebe4c897f91_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第十二条（节选）　当发现城市道路上的窨井盖出现直接危及人身安全的紧急情况时，窨井盖维护管理责任主体未按照第十一条的规定进行处置的，城市管理综合行政执法主管部门应当采取临时应急处置措施先行处置，消除安全隐患，处置费用由相关窨井盖维护管理责任主体承担。
条件履责分支核对
-/
def check_3ebe4c897f91_12 : Rule := ⟨"当发现城市道路上的窨井盖出现直接危及人身安全的紧急情况时，窨井盖维护管理责任主体未按照第十一条的规定进行处置的", .caseFact, "城市管理综合行政执法主管部门", .duty, "采取临时应急处置措施先行处置，消除安全隐患，处置费用由相关窨井盖维护管理责任主体承担"⟩
theorem rule_3ebe4c897f91_12 (e : Evidence) :
    favorable (review check_3ebe4c897f91_12 e) ↔ supported check_3ebe4c897f91_12 e :=
  review_iff check_3ebe4c897f91_12 e
example : tests check_3ebe4c897f91_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第十七条（节选）　房地产开发企业在销售房屋时，应当向购买人明示所售房屋的绿色建筑等级以及节能措施、保温工程保修期等信息，在房屋买卖合同、质量保证书和使用说明书中载明，并对其真实性、准确性负责。
当时履责分支核对
-/
def check_28825b784aff_17 : Rule := ⟨"房地产开发企业在销售房屋时", .atEvent, "", .duty, "向购买人明示所售房屋的绿色建筑等级以及节能措施、保温工程保修期等信息，在房屋买卖合同、质量保证书和使用说明书中载明，并对其真实性、准确性负责"⟩
theorem rule_28825b784aff_17 (e : Evidence) :
    favorable (review check_28825b784aff_17 e) ↔ supported check_28825b784aff_17 e :=
  review_iff check_28825b784aff_17 e
example : tests check_28825b784aff_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
