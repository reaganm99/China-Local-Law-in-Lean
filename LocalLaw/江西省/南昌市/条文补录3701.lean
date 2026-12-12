import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文节选
第十四条（节选）　制定机关逾期未书面反馈的，备案审查工作机构应当约谈制定机关有关负责人，要求制定机关限期报送处理意见。
条件履责分支核对
-/
def check_9c1d506c6f19_14 : Rule := ⟨"制定机关逾期未书面反馈的", .caseFact, "备案审查工作机构", .duty, "约谈制定机关有关负责人，要求制定机关限期报送处理意见"⟩
theorem rule_9c1d506c6f19_14 (e : Evidence) :
    favorable (review check_9c1d506c6f19_14 e) ↔ supported check_9c1d506c6f19_14 e :=
  review_iff check_9c1d506c6f19_14 e
example : tests check_9c1d506c6f19_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第三十二条（节选）　常务委员会审议议案和有关报告时，市人民政府及其有关部门、市中级人民法院、市人民检察院应当派有关负责人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_07f4f70e32f7_32 : Rule := ⟨"常务委员会审议议案和有关报告时", .atEvent, "市人民政府及其有关部门、市中级人民法院、市人民检察院", .duty, "派有关负责人到会，听取意见，回答询问"⟩
theorem rule_07f4f70e32f7_32 (e : Evidence) :
    favorable (review check_07f4f70e32f7_32 e) ↔ supported check_07f4f70e32f7_32 e :=
  review_iff check_07f4f70e32f7_32 e
example : tests check_07f4f70e32f7_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第十四条（节选）　单位合并、分立或者改制时无力补缴的，应当明确住房公积金缴存责任主体，才能办理合并、分立和改制等有关事项。
条件履责分支核对
-/
def check_f9e05c0efb2a_14 : Rule := ⟨"单位合并、分立或者改制时无力补缴的", .caseFact, "", .duty, "明确住房公积金缴存责任主体，才能办理合并、分立和改制等有关事项"⟩
theorem rule_f9e05c0efb2a_14 (e : Evidence) :
    favorable (review check_f9e05c0efb2a_14 e) ↔ supported check_f9e05c0efb2a_14 e :=
  review_iff check_f9e05c0efb2a_14 e
example : tests check_f9e05c0efb2a_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第十七条（节选）　职工到另一设区的市工作，接收单位已为职工办理住房公积金账户设立手续的，原单位或者职工应当持新账户证明到管理中心办理账户转移手续；
条件履责分支核对
-/
def check_f9e05c0efb2a_17 : Rule := ⟨"职工到另一设区的市工作，接收单位已为职工办理住房公积金账户设立手续的", .caseFact, "原单位或者职工", .duty, "持新账户证明到管理中心办理账户转移手续"⟩
theorem rule_f9e05c0efb2a_17 (e : Evidence) :
    favorable (review check_f9e05c0efb2a_17 e) ↔ supported check_f9e05c0efb2a_17 e :=
  review_iff check_f9e05c0efb2a_17 e
example : tests check_f9e05c0efb2a_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十七条（节选）　开挖施工的地下管线工程覆土前，或者非开挖施工的地下管线工程投入使用前，建设单位应当委托有相应资质的测量单位进行竣工测量，形成准确、完整的测量数据文件和管线测量图等资料。
事前履责分支核对
-/
def check_34d68d0bc6cb_27 : Rule := ⟨"开挖施工的地下管线工程覆土前，或者非开挖施工的地下管线工程投入使用前", .before, "建设单位", .duty, "委托有相应资质的测量单位进行竣工测量，形成准确、完整的测量数据文件和管线测量图等资料"⟩
theorem rule_34d68d0bc6cb_27 (e : Evidence) :
    favorable (review check_34d68d0bc6cb_27 e) ↔ supported check_34d68d0bc6cb_27 e :=
  review_iff check_34d68d0bc6cb_27 e
example : tests check_34d68d0bc6cb_27 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十八条（节选）　地下管线工程建设完成后，建设单位应当按照设计标准恢复路面及附属设施，确保道路的强度、平整度、外观和周边环境一致，并满足交通通行等功能要求。
事后履责分支核对
-/
def check_34d68d0bc6cb_28 : Rule := ⟨"地下管线工程建设完成后", .after, "建设单位", .duty, "按照设计标准恢复路面及附属设施，确保道路的强度、平整度、外观和周边环境一致，并满足交通通行等功能要求"⟩
theorem rule_34d68d0bc6cb_28 (e : Evidence) :
    favorable (review check_34d68d0bc6cb_28 e) ↔ supported check_34d68d0bc6cb_28 e :=
  review_iff check_34d68d0bc6cb_28 e
example : tests check_34d68d0bc6cb_28 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第九条（节选）　房屋转租的，应当按照本条例第七条、第八条的规定订立租赁合同，办理登记备案。
条件履责分支核对
-/
def check_b73e223be60e_9 : Rule := ⟨"房屋转租的", .caseFact, "", .duty, "按照本条例第七条、第八条的规定订立租赁合同，办理登记备案"⟩
theorem rule_b73e223be60e_9 (e : Evidence) :
    favorable (review check_b73e223be60e_9 e) ↔ supported check_b73e223be60e_9 e :=
  review_iff check_b73e223be60e_9 e
example : tests check_b73e223be60e_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十九条（节选）　在城市道路、住宅区、广场、公园使用音响器材或者其他可能产生环境噪声污染的设备、设施时，应当控制音量或者采取其他有效措施，减少对居民生活和公共环境的干扰。
当时履责分支核对
-/
def check_9618c25b6bd6_39 : Rule := ⟨"在城市道路、住宅区、广场、公园使用音响器材或者其他可能产生环境噪声污染的设备、设施时", .atEvent, "", .duty, "控制音量或者采取其他有效措施，减少对居民生活和公共环境的干扰"⟩
theorem rule_9618c25b6bd6_39 (e : Evidence) :
    favorable (review check_9618c25b6bd6_39 e) ↔ supported check_9618c25b6bd6_39 e :=
  review_iff check_9618c25b6bd6_39 e
example : tests check_9618c25b6bd6_39 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十七条（节选）　政府投资建设的城市道路，竣工验收合格交付使用时，建设单位应当向城市道路主管部门办理工程移交手续，并将工程有关技术资料一并移交；
当时履责分支核对
-/
def check_40c423ded152_17 : Rule := ⟨"政府投资建设的城市道路，竣工验收合格交付使用时", .atEvent, "建设单位", .duty, "向城市道路主管部门办理工程移交手续，并将工程有关技术资料一并移交"⟩
theorem rule_40c423ded152_17 (e : Evidence) :
    favorable (review check_40c423ded152_17 e) ↔ supported check_40c423ded152_17 e :=
  review_iff check_40c423ded152_17 e
example : tests check_40c423ded152_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第二十五条（节选）　对实名举报投诉的，工会劳动法律监督委员会或者基层工会应当将办理结果告知举报投诉人。
条件履责分支核对
-/
def check_e02a24ca1f51_25 : Rule := ⟨"对实名举报投诉的", .caseFact, "工会劳动法律监督委员会或者基层工会", .duty, "将办理结果告知举报投诉人"⟩
theorem rule_e02a24ca1f51_25 (e : Evidence) :
    favorable (review check_e02a24ca1f51_25 e) ↔ supported check_e02a24ca1f51_25 e :=
  review_iff check_e02a24ca1f51_25 e
example : tests check_e02a24ca1f51_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第二十七条（节选）　对用人单位违反劳动法律、法规和规章，职工申请仲裁、提起诉讼的，工会应当依法给予支持和帮助。
条件履责分支核对
-/
def check_e02a24ca1f51_27 : Rule := ⟨"对用人单位违反劳动法律、法规和规章，职工申请仲裁、提起诉讼的", .caseFact, "工会", .duty, "依法给予支持和帮助"⟩
theorem rule_e02a24ca1f51_27 (e : Evidence) :
    favorable (review check_e02a24ca1f51_27 e) ↔ supported check_e02a24ca1f51_27 e :=
  review_iff check_e02a24ca1f51_27 e
example : tests check_e02a24ca1f51_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十二条（节选）　对危险房屋采取停止使用或者整体拆除的困难家庭，符合保障性住房申请条件的，应当优先予以住房保障。
条件履责分支核对
-/
def check_b95c3b1f5bf4_32 : Rule := ⟨"对危险房屋采取停止使用或者整体拆除的困难家庭，符合保障性住房申请条件的", .caseFact, "", .duty, "优先予以住房保障"⟩
theorem rule_b95c3b1f5bf4_32 (e : Evidence) :
    favorable (review check_b95c3b1f5bf4_32 e) ↔ supported check_b95c3b1f5bf4_32 e :=
  review_iff check_b95c3b1f5bf4_32 e
example : tests check_b95c3b1f5bf4_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第九条（节选）　在禁用区使用非道路移动机械的，施工单位应当核验信息登记和排放检验情况，建立管理台账。
条件履责分支核对
-/
def check_f786fecdf63c_9 : Rule := ⟨"在禁用区使用非道路移动机械的", .caseFact, "施工单位", .duty, "核验信息登记和排放检验情况，建立管理台账"⟩
theorem rule_f786fecdf63c_9 (e : Evidence) :
    favorable (review check_f786fecdf63c_9 e) ↔ supported check_f786fecdf63c_9 e :=
  review_iff check_f786fecdf63c_9 e
example : tests check_f786fecdf63c_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第十一条（节选）　新建、改建、扩建建设项目，建设单位在提出取水许可申请前，应当委托具有建设项目水资源论证资质的单位编制建设项目水资源论证报告书，报具有审批权限的水行政主管部门审查。
事前履责分支核对
-/
def check_05eb593f5e0d_11 : Rule := ⟨"新建、改建、扩建建设项目，建设单位在提出取水许可申请前", .before, "", .duty, "委托具有建设项目水资源论证资质的单位编制建设项目水资源论证报告书，报具有审批权限的水行政主管部门审查"⟩
theorem rule_05eb593f5e0d_11 (e : Evidence) :
    favorable (review check_05eb593f5e0d_11 e) ↔ supported check_05eb593f5e0d_11 e :=
  review_iff check_05eb593f5e0d_11 e
example : tests check_05eb593f5e0d_11 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第十三条（节选）　电梯改造完成后，电梯改造单位应当更换电梯的产品铭牌，标明改造日期、改造单位名称、许可证编号等信息。
事后履责分支核对
-/
def check_0b990ed5de5e_13 : Rule := ⟨"电梯改造完成后", .after, "电梯改造单位", .duty, "更换电梯的产品铭牌，标明改造日期、改造单位名称、许可证编号等信息"⟩
theorem rule_0b990ed5de5e_13 (e : Evidence) :
    favorable (review check_0b990ed5de5e_13 e) ↔ supported check_0b990ed5de5e_13 e :=
  review_iff check_0b990ed5de5e_13 e
example : tests check_0b990ed5de5e_13 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第八条（节选）　现有粉煤灰综合利用设施不符合要求的，使用单位应当按照粉煤灰综合利用主管部门的要求，在规定期限内完成更新改造。
条件履责分支核对
-/
def check_9c8449e245f8_8 : Rule := ⟨"现有粉煤灰综合利用设施不符合要求的", .caseFact, "使用单位", .duty, "按照粉煤灰综合利用主管部门的要求，在规定期限内完成更新改造"⟩
theorem rule_9c8449e245f8_8 (e : Evidence) :
    favorable (review check_9c8449e245f8_8 e) ↔ supported check_9c8449e245f8_8 e :=
  review_iff check_9c8449e245f8_8 e
example : tests check_9c8449e245f8_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十九条（节选）　确实因水源功能发生改变、水质不符合饮用水水质标准、水量不能满足供水要求、水源安全受到威胁等原因需要调整的，应当按照本条例第十七条、第十八条的规定重新报请批准。
条件履责分支核对
-/
def check_acf80030145a_19 : Rule := ⟨"确实因水源功能发生改变、水质不符合饮用水水质标准、水量不能满足供水要求、水源安全受到威胁等原因需要调整的", .caseFact, "", .duty, "按照本条例第十七条、第十八条的规定重新报请批准"⟩
theorem rule_acf80030145a_19 (e : Evidence) :
    favorable (review check_acf80030145a_19 e) ↔ supported check_acf80030145a_19 e :=
  review_iff check_acf80030145a_19 e
example : tests check_acf80030145a_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
