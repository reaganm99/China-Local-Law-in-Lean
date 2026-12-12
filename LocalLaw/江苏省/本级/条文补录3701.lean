import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二十条（节选）　归并后实行双号并行或者设分中心运行的，有关部门和单位应当优化运行机制，加强与热线工作机构的工作衔接和业务协同。
条件履责分支核对
-/
def check_aa13687ab1fb_20 : Rule := ⟨"归并后实行双号并行或者设分中心运行的", .caseFact, "有关部门和单位", .duty, "优化运行机制，加强与热线工作机构的工作衔接和业务协同"⟩
theorem rule_aa13687ab1fb_20 (e : Evidence) :
    favorable (review check_aa13687ab1fb_20 e) ↔ supported check_aa13687ab1fb_20 e :=
  review_iff check_aa13687ab1fb_20 e
example : tests check_aa13687ab1fb_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十七条（节选）　当发生导致最高额抵押权担保的债权被确定的事由，从而使最高额抵押权转变为一般抵押权时，当事人申请办理确定最高额抵押权登记的，应当提供不动产登记证明或者他项权利证书、最高额抵押权担保的债权已确定的材料等。
条件履责分支核对
-/
def check_4b6702646b86_77 : Rule := ⟨"当发生导致最高额抵押权担保的债权被确定的事由，从而使最高额抵押权转变为一般抵押权时，当事人申请办理确定最高额抵押权登记的", .caseFact, "", .duty, "提供不动产登记证明或者他项权利证书、最高额抵押权担保的债权已确定的材料等"⟩
theorem rule_4b6702646b86_77 (e : Evidence) :
    favorable (review check_4b6702646b86_77 e) ↔ supported check_4b6702646b86_77 e :=
  review_iff check_4b6702646b86_77 e
example : tests check_4b6702646b86_77 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第六十六条（节选）　因配合城市规划、道路建设或者其他市政建设项目，中小企业经营活动受到影响或者财产被征收、征用的，县级以上地方人民政府及其有关部门应当协助解决资金、建设用地等问题，并依法给予补偿。
条件履责分支核对
-/
def check_9d2013bf8d66_66 : Rule := ⟨"因配合城市规划、道路建设或者其他市政建设项目，中小企业经营活动受到影响或者财产被征收、征用的", .caseFact, "县级以上地方人民政府及其有关部门", .duty, "协助解决资金、建设用地等问题，并依法给予补偿"⟩
theorem rule_9d2013bf8d66_66 (e : Evidence) :
    favorable (review check_9d2013bf8d66_66 e) ↔ supported check_9d2013bf8d66_66 e :=
  review_iff check_9d2013bf8d66_66 e
example : tests check_9d2013bf8d66_66 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第九条（节选）　常务委员会举行会议前，应当召开主任会议，听取各项议程准备情况的汇报，确定会议议程草案、日程草案和列席人员范围。
事前履责分支核对
-/
def check_4ed353778875_9 : Rule := ⟨"常务委员会举行会议前", .before, "", .duty, "召开主任会议，听取各项议程准备情况的汇报，确定会议议程草案、日程草案和列席人员范围"⟩
theorem rule_4ed353778875_9 (e : Evidence) :
    favorable (review check_4ed353778875_9 e) ↔ supported check_4ed353778875_9 e :=
  review_iff check_4ed353778875_9 e
example : tests check_4ed353778875_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十七条（节选）　向省人民代表大会提出的地方性法规案，在省人民代表大会闭会期间，可以先向常务委员会提出；
期间授权分支核对
-/
def check_4ed353778875_27 : Rule := ⟨"向省人民代表大会提出的地方性法规案，在省人民代表大会闭会期间", .during, "", .permission, "先向常务委员会提出"⟩
theorem rule_4ed353778875_27 (e : Evidence) :
    favorable (review check_4ed353778875_27 e) ↔ supported check_4ed353778875_27 e :=
  review_iff check_4ed353778875_27 e
example : tests check_4ed353778875_27 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十一条（节选）　常务委员会分组会议对议案、报告进行审议时，有关部门或者单位应当派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_4ed353778875_41 : Rule := ⟨"常务委员会分组会议对议案、报告进行审议时", .atEvent, "有关部门或者单位", .duty, "派人到会，听取意见，回答询问"⟩
theorem rule_4ed353778875_41 (e : Evidence) :
    favorable (review check_4ed353778875_41 e) ↔ supported check_4ed353778875_41 e :=
  review_iff check_4ed353778875_41 e
example : tests check_4ed353778875_41 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第五十三条（节选）　省人民代表大会选举产生的全国人民代表大会代表在任期内因故出缺时，在省人民代表大会闭会期间，可以由常务委员会补选。
期间授权分支核对
-/
def check_4ed353778875_53 : Rule := ⟨"省人民代表大会选举产生的全国人民代表大会代表在任期内因故出缺时，在省人民代表大会闭会期间", .during, "", .permission, "由常务委员会补选"⟩
theorem rule_4ed353778875_53 (e : Evidence) :
    favorable (review check_4ed353778875_53 e) ↔ supported check_4ed353778875_53 e :=
  review_iff check_4ed353778875_53 e
example : tests check_4ed353778875_53 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十一条（节选）　县（市、区）人民政府和乡镇人民政府、街道办事处对适合通过人民调解方式处理的民间纠纷，在征得当事人同意后，可以商请人民调解委员会调解。
事后授权分支核对
-/
def check_1ea037ef26d3_21 : Rule := ⟨"县（市、区）人民政府和乡镇人民政府、街道办事处对适合通过人民调解方式处理的民间纠纷，在征得当事人同意后", .after, "", .permission, "商请人民调解委员会调解"⟩
theorem rule_1ea037ef26d3_21 (e : Evidence) :
    favorable (review check_1ea037ef26d3_21 e) ↔ supported check_1ea037ef26d3_21 e :=
  review_iff check_1ea037ef26d3_21 e
example : tests check_1ea037ef26d3_21 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第三十五条（节选）　经人民调解委员会调解达成调解协议后，当事人之间就调解协议的履行或者调解协议的内容发生争议的，一方当事人可以向人民法院提起诉讼。
条件授权分支核对
-/
def check_1ea037ef26d3_35 : Rule := ⟨"经人民调解委员会调解达成调解协议后，当事人之间就调解协议的履行或者调解协议的内容发生争议的", .caseFact, "一方当事人", .permission, "向人民法院提起诉讼"⟩
theorem rule_1ea037ef26d3_35 (e : Evidence) :
    favorable (review check_1ea037ef26d3_35 e) ↔ supported check_1ea037ef26d3_35 e :=
  review_iff check_1ea037ef26d3_35 e
example : tests check_1ea037ef26d3_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第七十条（节选）　地方各级人民政府和有关部门制定有关货物贸易、服务贸易以及与贸易有关知识产权的规章、规范性文件和其他政策措施时，应当评估是否符合世贸组织规则和中国加入承诺，提高政策的稳定性、透明度和可预见性。
当时履责分支核对
-/
def check_db1269d466ad_70 : Rule := ⟨"地方各级人民政府和有关部门制定有关货物贸易、服务贸易以及与贸易有关知识产权的规章、规范性文件和其他政策措施时", .atEvent, "", .duty, "评估是否符合世贸组织规则和中国加入承诺，提高政策的稳定性、透明度和可预见性"⟩
theorem rule_db1269d466ad_70 (e : Evidence) :
    favorable (review check_db1269d466ad_70 e) ↔ supported check_db1269d466ad_70 e :=
  review_iff check_db1269d466ad_70 e
example : tests check_db1269d466ad_70 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第八条（节选）　华侨在中国境外设立的企业、其他经济组织在本省投资的，应当符合国家的外商投资产业政策，依照国家和省有关外商投资的法律、法规办理。
条件履责分支核对
-/
def check_1787c6279cac_8 : Rule := ⟨"华侨在中国境外设立的企业、其他经济组织在本省投资的", .caseFact, "", .duty, "符合国家的外商投资产业政策，依照国家和省有关外商投资的法律、法规办理"⟩
theorem rule_1787c6279cac_8 (e : Evidence) :
    favorable (review check_1787c6279cac_8 e) ↔ supported check_1787c6279cac_8 e :=
  review_iff check_1787c6279cac_8 e
example : tests check_1787c6279cac_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第七条（节选）　台湾同胞投资者在本省投资设立企业或者个体工商户的，应当提交有效身份证明等文件，依照法定条件和程序办理审批、登记手续。
条件履责分支核对
-/
def check_0ceedc21338d_7 : Rule := ⟨"台湾同胞投资者在本省投资设立企业或者个体工商户的", .caseFact, "", .duty, "提交有效身份证明等文件，依照法定条件和程序办理审批、登记手续"⟩
theorem rule_0ceedc21338d_7 (e : Evidence) :
    favorable (review check_0ceedc21338d_7 e) ↔ supported check_0ceedc21338d_7 e :=
  review_iff check_0ceedc21338d_7 e
example : tests check_0ceedc21338d_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第二十九条（节选）　当事人不愿协商、调解的，或者经协商、调解不成的，可以依照合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。
条件授权分支核对
-/
def check_0ceedc21338d_29 : Rule := ⟨"当事人不愿协商、调解的，或者经协商、调解不成的", .caseFact, "", .permission, "依照合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁"⟩
theorem rule_0ceedc21338d_29 (e : Evidence) :
    favorable (review check_0ceedc21338d_29 e) ↔ supported check_0ceedc21338d_29 e :=
  review_iff check_0ceedc21338d_29 e
example : tests check_0ceedc21338d_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第二十七条（节选）　债权文书经公证赋予强制执行效力后，债权人依法转让该债权给第三人的，经通知债务人后，受让人可以依法申请人民法院强制执行。
事后授权分支核对
-/
def check_0b7b3c3720a4_27 : Rule := ⟨"债权文书经公证赋予强制执行效力后，债权人依法转让该债权给第三人的，经通知债务人后", .after, "受让人", .permission, "依法申请人民法院强制执行"⟩
theorem rule_0b7b3c3720a4_27 (e : Evidence) :
    favorable (review check_0b7b3c3720a4_27 e) ↔ supported check_0b7b3c3720a4_27 e :=
  review_iff check_0b7b3c3720a4_27 e
example : tests check_0b7b3c3720a4_27 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第二十九条（节选）　当事人、公证事项的利害关系人对公证机构作出的不予受理公证申请、维持或者撤销公证书等处理决定有异议的，可以自收到或者知道处理决定之日起二个月内，以书面形式向公证协会投诉。
条件授权分支核对
-/
def check_0b7b3c3720a4_29 : Rule := ⟨"当事人、公证事项的利害关系人对公证机构作出的不予受理公证申请、维持或者撤销公证书等处理决定有异议的", .caseFact, "", .permission, "自收到或者知道处理决定之日起二个月内，以书面形式向公证协会投诉"⟩
theorem rule_0b7b3c3720a4_29 (e : Evidence) :
    favorable (review check_0b7b3c3720a4_29 e) ↔ supported check_0b7b3c3720a4_29 e :=
  review_iff check_0b7b3c3720a4_29 e
example : tests check_0b7b3c3720a4_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十一条（节选）　规划建设铁路、河道、渡槽、管线等各类设施涉及上跨、下穿或者并行于规划公路的，应当征求交通运输主管部门的意见，符合公路工程技术标准和相关规定的几何尺寸和净空要求。
条件履责分支核对
-/
def check_e1ae4f51926f_11 : Rule := ⟨"规划建设铁路、河道、渡槽、管线等各类设施涉及上跨、下穿或者并行于规划公路的", .caseFact, "", .duty, "征求交通运输主管部门的意见，符合公路工程技术标准和相关规定的几何尺寸和净空要求"⟩
theorem rule_e1ae4f51926f_11 (e : Evidence) :
    favorable (review check_e1ae4f51926f_11 e) ↔ supported check_e1ae4f51926f_11 e :=
  review_iff check_e1ae4f51926f_11 e
example : tests check_e1ae4f51926f_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十五条（节选）　船舶搁浅、货舱破损等可能造成水域污染的，交通运输主管部门、海事管理机构可以依法强制打捞清除或者强制拖航，控制和预防污染损害。
条件授权分支核对
-/
def check_7881c7da7e2e_25 : Rule := ⟨"船舶搁浅、货舱破损等可能造成水域污染的", .caseFact, "交通运输主管部门、海事管理机构", .permission, "依法强制打捞清除或者强制拖航，控制和预防污染损害"⟩
theorem rule_7881c7da7e2e_25 (e : Evidence) :
    favorable (review check_7881c7da7e2e_25 e) ↔ supported check_7881c7da7e2e_25 e :=
  review_iff check_7881c7da7e2e_25 e
example : tests check_7881c7da7e2e_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第二十条（节选）　危及人身财产安全的农业机械达到国家规定的报废条件的，应当停止使用，予以报废。
条件履责分支核对
-/
def check_911b9463b56c_20 : Rule := ⟨"危及人身财产安全的农业机械达到国家规定的报废条件的", .caseFact, "", .duty, "停止使用，予以报废"⟩
theorem rule_911b9463b56c_20 (e : Evidence) :
    favorable (review check_911b9463b56c_20 e) ↔ supported check_911b9463b56c_20 e :=
  review_iff check_911b9463b56c_20 e
example : tests check_911b9463b56c_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第二十二条（节选）　申请操作拖拉机、联合收割机的人员，经过培训后，应当经住所地县（市、区）、设区的市农业机械化主管部门考试合格，领取操作证件。
事后履责分支核对
-/
def check_911b9463b56c_22 : Rule := ⟨"申请操作拖拉机、联合收割机的人员，经过培训后", .after, "", .duty, "经住所地县（市、区）、设区的市农业机械化主管部门考试合格，领取操作证件"⟩
theorem rule_911b9463b56c_22 (e : Evidence) :
    favorable (review check_911b9463b56c_22 e) ↔ supported check_911b9463b56c_22 e :=
  review_iff check_911b9463b56c_22 e
example : tests check_911b9463b56c_22 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第三十二条（节选）　农业机械管理部门人员在执行公务时，应当佩戴统一标志，持合法有效的行政执法证件，接受群众监督。
当时履责分支核对
-/
def check_6b293e4f4efd_32 : Rule := ⟨"农业机械管理部门人员在执行公务时", .atEvent, "", .duty, "佩戴统一标志，持合法有效的行政执法证件，接受群众监督"⟩
theorem rule_6b293e4f4efd_32 (e : Evidence) :
    favorable (review check_6b293e4f4efd_32 e) ↔ supported check_6b293e4f4efd_32 e :=
  review_iff check_6b293e4f4efd_32 e
example : tests check_6b293e4f4efd_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第四十三条（节选）　农产品生产经营者通过网络平台销售农产品的，应当按照规定附具、收存、查验承诺达标合格证或者其他农产品质量安全合格证明，并在其首页或者从事经营活动的主页面显著位置持续展示。
条件履责分支核对
-/
def check_712c51b3bf79_43 : Rule := ⟨"农产品生产经营者通过网络平台销售农产品的", .caseFact, "", .duty, "按照规定附具、收存、查验承诺达标合格证或者其他农产品质量安全合格证明，并在其首页或者从事经营活动的主页面显著位置持续展示"⟩
theorem rule_712c51b3bf79_43 (e : Evidence) :
    favorable (review check_712c51b3bf79_43 e) ↔ supported check_712c51b3bf79_43 e :=
  review_iff check_712c51b3bf79_43 e
example : tests check_712c51b3bf79_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十一条（节选）　交通、水利等大型基础设施建设项目需要利用农村公路作为施工便道使用的，建设单位应当与有关县（市、区）交通运输主管部门、乡镇人民政府签订协议，并征求有关村民委员会的意见，落实公路安全保护、环境保护措施；
条件履责分支核对
-/
def check_d1053381eeca_31 : Rule := ⟨"交通、水利等大型基础设施建设项目需要利用农村公路作为施工便道使用的", .caseFact, "建设单位", .duty, "与有关县（市、区）交通运输主管部门、乡镇人民政府签订协议，并征求有关村民委员会的意见，落实公路安全保护、环境保护措施"⟩
theorem rule_d1053381eeca_31 (e : Evidence) :
    favorable (review check_d1053381eeca_31 e) ↔ supported check_d1053381eeca_31 e :=
  review_iff check_d1053381eeca_31 e
example : tests check_d1053381eeca_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第三十六条（节选）　农村集体经济组织实行会计委托代理的，应当与受托方签订书面委托合同，明确双方的权利和义务。
条件履责分支核对
-/
def check_59d375b99fa9_36 : Rule := ⟨"农村集体经济组织实行会计委托代理的", .caseFact, "", .duty, "与受托方签订书面委托合同，明确双方的权利和义务"⟩
theorem rule_59d375b99fa9_36 (e : Evidence) :
    favorable (review check_59d375b99fa9_36 e) ↔ supported check_59d375b99fa9_36 e :=
  review_iff check_59d375b99fa9_36 e
example : tests check_59d375b99fa9_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第十三条（节选）　省司法行政部门进行审核时，可以组织专家对申请项目进行评审，评审所需时间不计入审核期限。
当时授权分支核对
-/
def check_8fa0cd95c18d_13 : Rule := ⟨"省司法行政部门进行审核时", .atEvent, "", .permission, "组织专家对申请项目进行评审，评审所需时间不计入审核期限"⟩
theorem rule_8fa0cd95c18d_13 (e : Evidence) :
    favorable (review check_8fa0cd95c18d_13 e) ↔ supported check_8fa0cd95c18d_13 e :=
  review_iff check_8fa0cd95c18d_13 e
example : tests check_8fa0cd95c18d_13 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第十条（节选）　如果提名的人选不是副主任委员的，应当先任命其为副主任委员，再决定其代理主任委员的职务。
条件履责分支核对
-/
def check_b945cfbd49e3_10 : Rule := ⟨"如果提名的人选不是副主任委员的", .caseFact, "", .duty, "先任命其为副主任委员，再决定其代理主任委员的职务"⟩
theorem rule_b945cfbd49e3_10 (e : Evidence) :
    favorable (review check_b945cfbd49e3_10 e) ↔ supported check_b945cfbd49e3_10 e :=
  review_iff check_b945cfbd49e3_10 e
example : tests check_b945cfbd49e3_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第十六条（节选）　如果发现被提请任免人员的情况有不清楚之处，或者送达的材料不符合要求的，应当要求有关机关作进一步了解，并补送有关材料。
条件履责分支核对
-/
def check_b945cfbd49e3_16 : Rule := ⟨"如果发现被提请任免人员的情况有不清楚之处，或者送达的材料不符合要求的", .caseFact, "", .duty, "要求有关机关作进一步了解，并补送有关材料"⟩
theorem rule_b945cfbd49e3_16 (e : Evidence) :
    favorable (review check_b945cfbd49e3_16 e) ↔ supported check_b945cfbd49e3_16 e :=
  review_iff check_b945cfbd49e3_16 e
example : tests check_b945cfbd49e3_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十五条（节选）　提请人大常委会审议的人事任免事项表决未获通过的，有关机关经过进一步考察、研究后，可以再次提请人大常委会进行审议，并作出说明。
事后授权分支核对
-/
def check_b945cfbd49e3_25 : Rule := ⟨"提请人大常委会审议的人事任免事项表决未获通过的，有关机关经过进一步考察、研究后", .after, "", .permission, "再次提请人大常委会进行审议，并作出说明"⟩
theorem rule_b945cfbd49e3_25 (e : Evidence) :
    favorable (review check_b945cfbd49e3_25 e) ↔ supported check_b945cfbd49e3_25 e :=
  review_iff check_b945cfbd49e3_25 e
example : tests check_b945cfbd49e3_25 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十六条（节选）　备案审查工作机构发现规范性文件存在涉及本级其他机关备案审查工作职责范围的共性问题的，可以与其他机关备案审查工作机构开展联合调研、进行联合审查，共同研究提出审查意见和建议。
条件授权分支核对
-/
def check_9e5d8d8cfb92_26 : Rule := ⟨"备案审查工作机构发现规范性文件存在涉及本级其他机关备案审查工作职责范围的共性问题的", .caseFact, "", .permission, "与其他机关备案审查工作机构开展联合调研、进行联合审查，共同研究提出审查意见和建议"⟩
theorem rule_9e5d8d8cfb92_26 (e : Evidence) :
    favorable (review check_9e5d8d8cfb92_26 e) ↔ supported check_9e5d8d8cfb92_26 e :=
  review_iff check_9e5d8d8cfb92_26 e
example : tests check_9e5d8d8cfb92_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第五十一条（节选）　人民法院在审理行政案件中，认为行政行为所依据的人民政府制定的行政规范性文件不合法，向制定机关提出处理建议时，应当抄送制定机关的同级人民代表大会常务委员会备案审查工作机构。
当时履责分支核对
-/
def check_9e5d8d8cfb92_51 : Rule := ⟨"人民法院在审理行政案件中，认为行政行为所依据的人民政府制定的行政规范性文件不合法，向制定机关提出处理建议时", .atEvent, "", .duty, "抄送制定机关的同级人民代表大会常务委员会备案审查工作机构"⟩
theorem rule_9e5d8d8cfb92_51 (e : Evidence) :
    favorable (review check_9e5d8d8cfb92_51 e) ↔ supported check_9e5d8d8cfb92_51 e :=
  review_iff check_9e5d8d8cfb92_51 e
example : tests check_9e5d8d8cfb92_51 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第十条（节选）　县、乡两级选举委员会的组成人员被推荐为本级人民代表大会代表候选人的，在正式代表候选人名单公布前，应当向县级人民代表大会常务委员会书面提出辞去选举委员会的职务。
事前履责分支核对
-/
def check_85a0262c198f_10 : Rule := ⟨"县、乡两级选举委员会的组成人员被推荐为本级人民代表大会代表候选人的，在正式代表候选人名单公布前", .before, "", .duty, "向县级人民代表大会常务委员会书面提出辞去选举委员会的职务"⟩
theorem rule_85a0262c198f_10 (e : Evidence) :
    favorable (review check_85a0262c198f_10 e) ↔ supported check_85a0262c198f_10 e :=
  review_iff check_85a0262c198f_10 e
example : tests check_85a0262c198f_10 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十一条（节选）　由县级以上的地方各级人民代表大会选举产生的上一级人民代表大会代表，在任期内因故出缺时，可以由选举产生该级代表的人民代表大会补选；
当时授权分支核对
-/
def check_85a0262c198f_61 : Rule := ⟨"由县级以上的地方各级人民代表大会选举产生的上一级人民代表大会代表，在任期内因故出缺时", .atEvent, "", .permission, "由选举产生该级代表的人民代表大会补选"⟩
theorem rule_85a0262c198f_61 (e : Evidence) :
    favorable (review check_85a0262c198f_61 e) ↔ supported check_85a0262c198f_61 e :=
  review_iff check_85a0262c198f_61 e
example : tests check_85a0262c198f_61 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十四条（节选）　依法取得的国有土地使用权转让、出租、抵押的，应当符合法律、行政法规和本条例的规定。
条件履责分支核对
-/
def check_9ab3ca9b6267_54 : Rule := ⟨"依法取得的国有土地使用权转让、出租、抵押的", .caseFact, "", .duty, "符合法律、行政法规和本条例的规定"⟩
theorem rule_9ab3ca9b6267_54 (e : Evidence) :
    favorable (review check_9ab3ca9b6267_54 e) ↔ supported check_9ab3ca9b6267_54 e :=
  review_iff check_9ab3ca9b6267_54 e
example : tests check_9ab3ca9b6267_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第五十一条（节选）　对移出建设用地土壤污染风险管控和修复名录的地块再开发利用的，应当结合前期土壤污染风险管控、修复方式，选择适宜的建设施工方案，防止造成土壤污染转移。
条件履责分支核对
-/
def check_0a2b1f5bf235_51 : Rule := ⟨"对移出建设用地土壤污染风险管控和修复名录的地块再开发利用的", .caseFact, "", .duty, "结合前期土壤污染风险管控、修复方式，选择适宜的建设施工方案，防止造成土壤污染转移"⟩
theorem rule_0a2b1f5bf235_51 (e : Evidence) :
    favorable (review check_0a2b1f5bf235_51 e) ↔ supported check_0a2b1f5bf235_51 e :=
  review_iff check_0a2b1f5bf235_51 e
example : tests check_0a2b1f5bf235_51 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十七条（节选）　发生地质灾害或者出现地质灾害险情后，县级以上地方人民政府应当启动并组织实施突发地质灾害应急预案，防止灾情或者险情扩大，并按照规定要求报告上级人民政府。
事后履责分支核对
-/
def check_e47db444bd04_37 : Rule := ⟨"发生地质灾害或者出现地质灾害险情后", .after, "县级以上地方人民政府", .duty, "启动并组织实施突发地质灾害应急预案，防止灾情或者险情扩大，并按照规定要求报告上级人民政府"⟩
theorem rule_e47db444bd04_37 (e : Evidence) :
    favorable (review check_e47db444bd04_37 e) ↔ supported check_e47db444bd04_37 e :=
  review_iff check_e47db444bd04_37 e
example : tests check_e47db444bd04_37 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十条（节选）　清运垃圾、粪便，接收、转运、处置船舶垃圾、粪便，以及进行水上航行和码头、船舶装卸作业的，作业单位应当采取措施防止污染。
条件履责分支核对
-/
def check_1761c1f1f33c_30 : Rule := ⟨"清运垃圾、粪便，接收、转运、处置船舶垃圾、粪便，以及进行水上航行和码头、船舶装卸作业的", .caseFact, "作业单位", .duty, "采取措施防止污染"⟩
theorem rule_1761c1f1f33c_30 (e : Evidence) :
    favorable (review check_1761c1f1f33c_30 e) ↔ supported check_1761c1f1f33c_30 e :=
  review_iff check_1761c1f1f33c_30 e
example : tests check_1761c1f1f33c_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十二条（节选）　从事车辆清洗、修理以及废品收购、废弃物接纳的，应当保持经营场所和周围环境卫生整洁，采取措施防止污水、废油流溢以及废弃物向外散落，减少恶臭等刺激性气体散发。
条件履责分支核对
-/
def check_1761c1f1f33c_32 : Rule := ⟨"从事车辆清洗、修理以及废品收购、废弃物接纳的", .caseFact, "", .duty, "保持经营场所和周围环境卫生整洁，采取措施防止污水、废油流溢以及废弃物向外散落，减少恶臭等刺激性气体散发"⟩
theorem rule_1761c1f1f33c_32 (e : Evidence) :
    favorable (review check_1761c1f1f33c_32 e) ↔ supported check_1761c1f1f33c_32 e :=
  review_iff check_1761c1f1f33c_32 e
example : tests check_1761c1f1f33c_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第十六条（节选）　工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时，必须有城市人民政府建设（园林）行政主管部门参加审查。
当时履责分支核对
-/
def check_bb839f39828d_16 : Rule := ⟨"工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有城市人民政府建设（园林）行政主管部门参加审查"⟩
theorem rule_bb839f39828d_16 (e : Evidence) :
    favorable (review check_bb839f39828d_16 e) ↔ supported check_bb839f39828d_16 e :=
  review_iff check_bb839f39828d_16 e
example : tests check_bb839f39828d_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十条（节选）　生态环境主管部门依照本条例第十九条规定暂停受理或者暂停作出审批决定的，应当通报有关地方人民政府。
条件履责分支核对
-/
def check_f5c26ac4078e_20 : Rule := ⟨"生态环境主管部门依照本条例第十九条规定暂停受理或者暂停作出审批决定的", .caseFact, "", .duty, "通报有关地方人民政府"⟩
theorem rule_f5c26ac4078e_20 (e : Evidence) :
    favorable (review check_f5c26ac4078e_20 e) ↔ supported check_f5c26ac4078e_20 e :=
  review_iff check_f5c26ac4078e_20 e
example : tests check_f5c26ac4078e_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十六条（节选）　向城镇污水集中处理设施排放工业污水的，应当进行预处理，达到国家、省有关标准和污水集中处理设施的接纳要求。
条件履责分支核对
-/
def check_f5c26ac4078e_26 : Rule := ⟨"向城镇污水集中处理设施排放工业污水的", .caseFact, "", .duty, "进行预处理，达到国家、省有关标准和污水集中处理设施的接纳要求"⟩
theorem rule_f5c26ac4078e_26 (e : Evidence) :
    favorable (review check_f5c26ac4078e_26 e) ↔ supported check_f5c26ac4078e_26 e :=
  review_iff check_f5c26ac4078e_26 e
example : tests check_f5c26ac4078e_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第二十条（节选）　农业科研单位和有关学校开展公益性农业技术推广服务的，地方各级人民政府和有关部门应当给予支持，提供必要的条件，维护其合法权益。
条件履责分支核对
-/
def check_ca67efd60384_20 : Rule := ⟨"农业科研单位和有关学校开展公益性农业技术推广服务的", .caseFact, "地方各级人民政府和有关部门", .duty, "给予支持，提供必要的条件，维护其合法权益"⟩
theorem rule_ca67efd60384_20 (e : Evidence) :
    favorable (review check_ca67efd60384_20 e) ↔ supported check_ca67efd60384_20 e :=
  review_iff check_ca67efd60384_20 e
example : tests check_ca67efd60384_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十八条（节选）　用人单位有扣押职工居民身份证和其他证件，要求职工提供担保或者以其他名义向职工收取财物，以及搜身、侮辱、虐待、限制人身自由和强迫劳动等违法行为的，工会应当予以制止，要求改正；
条件履责分支核对
-/
def check_7c677d2a6b44_18 : Rule := ⟨"用人单位有扣押职工居民身份证和其他证件，要求职工提供担保或者以其他名义向职工收取财物，以及搜身、侮辱、虐待、限制人身自由和强迫劳动等违法行为的", .caseFact, "工会", .duty, "予以制止，要求改正"⟩
theorem rule_7c677d2a6b44_18 (e : Evidence) :
    favorable (review check_7c677d2a6b44_18 e) ↔ supported check_7c677d2a6b44_18 e :=
  review_iff check_7c677d2a6b44_18 e
example : tests check_7c677d2a6b44_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二十一条（节选）　拒不改正的，工会应当提请人力资源社会保障等部门依法处理。
条件履责分支核对
-/
def check_7c677d2a6b44_21 : Rule := ⟨"拒不改正的", .caseFact, "工会", .duty, "提请人力资源社会保障等部门依法处理"⟩
theorem rule_7c677d2a6b44_21 (e : Evidence) :
    favorable (review check_7c677d2a6b44_21 e) ↔ supported check_7c677d2a6b44_21 e :=
  review_iff check_7c677d2a6b44_21 e
example : tests check_7c677d2a6b44_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第三十七条（节选）　违反本条规定的，工会组织可以提请相关部门依法处理。
条件授权分支核对
-/
def check_7c677d2a6b44_37 : Rule := ⟨"违反本条规定的", .caseFact, "工会组织", .permission, "提请相关部门依法处理"⟩
theorem rule_7c677d2a6b44_37 (e : Evidence) :
    favorable (review check_7c677d2a6b44_37 e) ↔ supported check_7c677d2a6b44_37 e :=
  review_iff check_7c677d2a6b44_37 e
example : tests check_7c677d2a6b44_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十条（节选）　华侨子女在监护人所在地就读幼儿园和小学、中学的，应当视同就读地居民子女办理入学手续，收费按照国家和省有关规定执行。
条件履责分支核对
-/
def check_1b8f62231854_20 : Rule := ⟨"华侨子女在监护人所在地就读幼儿园和小学、中学的", .caseFact, "", .duty, "视同就读地居民子女办理入学手续，收费按照国家和省有关规定执行"⟩
theorem rule_1b8f62231854_20 (e : Evidence) :
    favorable (review check_1b8f62231854_20 e) ↔ supported check_1b8f62231854_20 e :=
  review_iff check_1b8f62231854_20 e
example : tests check_1b8f62231854_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十五条（节选）　确因征用土地等基本建设需要迁移的，应当经县以上地方人民政府批准，并事先通知其眷属，给予妥善迁置。
条件履责分支核对
-/
def check_1b8f62231854_25 : Rule := ⟨"确因征用土地等基本建设需要迁移的", .caseFact, "", .duty, "经县以上地方人民政府批准，并事先通知其眷属，给予妥善迁置"⟩
theorem rule_1b8f62231854_25 (e : Evidence) :
    favorable (review check_1b8f62231854_25 e) ↔ supported check_1b8f62231854_25 e :=
  review_iff check_1b8f62231854_25 e
example : tests check_1b8f62231854_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第二十一条（节选）　用人单位未按照工会意见改正违法行为的，县级以上地方总工会可以向同级人力资源社会保障等有关部门提出《工会劳动法律监督建议书》。
条件授权分支核对
-/
def check_9ceba6c05c3d_21 : Rule := ⟨"用人单位未按照工会意见改正违法行为的", .caseFact, "县级以上地方总工会", .permission, "向同级人力资源社会保障等有关部门提出《工会劳动法律监督建议书》"⟩
theorem rule_9ceba6c05c3d_21 (e : Evidence) :
    favorable (review check_9ceba6c05c3d_21 e) ↔ supported check_9ceba6c05c3d_21 e :=
  review_iff check_9ceba6c05c3d_21 e
example : tests check_9ceba6c05c3d_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第二十一条（节选）　实行计件工资制，劳动者在完成计件定额任务后，用人单位安排其在法定工作时间以外加班加点的，应当根据本条例第二十条的规定，分别按照不低于其本人法定工作时间计件单价的百分之一百五十、百分之二百、百分之三百支付加班加点工资。
条件履责分支核对
-/
def check_3a48a7636af6_21 : Rule := ⟨"实行计件工资制，劳动者在完成计件定额任务后，用人单位安排其在法定工作时间以外加班加点的", .caseFact, "", .duty, "根据本条例第二十条的规定，分别按照不低于其本人法定工作时间计件单价的百分之一百五十、百分之二百、百分之三百支付加班加点工资"⟩
theorem rule_3a48a7636af6_21 (e : Evidence) :
    favorable (review check_3a48a7636af6_21 e) ↔ supported check_3a48a7636af6_21 e :=
  review_iff check_3a48a7636af6_21 e
example : tests check_3a48a7636af6_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第二十四条（节选）　妇女节、青年节等国家规定部分公民节日放假期间，用人单位安排劳动者休息、参加节日活动的，应当视同其正常劳动支付工资。
条件履责分支核对
-/
def check_3a48a7636af6_24 : Rule := ⟨"妇女节、青年节等国家规定部分公民节日放假期间，用人单位安排劳动者休息、参加节日活动的", .caseFact, "", .duty, "视同其正常劳动支付工资"⟩
theorem rule_3a48a7636af6_24 (e : Evidence) :
    favorable (review check_3a48a7636af6_24 e) ↔ supported check_3a48a7636af6_24 e :=
  review_iff check_3a48a7636af6_24 e
example : tests check_3a48a7636af6_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第四十七条（节选）　用人单位拒不改正的，工会可以向本级人力资源社会保障行政部门提出处理建议；
条件授权分支核对
-/
def check_3a48a7636af6_47 : Rule := ⟨"用人单位拒不改正的", .caseFact, "工会", .permission, "向本级人力资源社会保障行政部门提出处理建议"⟩
theorem rule_3a48a7636af6_47 (e : Evidence) :
    favorable (review check_3a48a7636af6_47 e) ↔ supported check_3a48a7636af6_47 e :=
  review_iff check_3a48a7636af6_47 e
example : tests check_3a48a7636af6_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第五十一条（节选）　劳动人事争议仲裁委员会和人民法院审理劳动争议案件时，对不及时支付工资可能造成劳动者生活困难的，可以部分裁决先予支付劳动者部分工资。
条件授权分支核对
-/
def check_3a48a7636af6_51 : Rule := ⟨"劳动人事争议仲裁委员会和人民法院审理劳动争议案件时，对不及时支付工资可能造成劳动者生活困难的", .caseFact, "", .permission, "部分裁决先予支付劳动者部分工资"⟩
theorem rule_3a48a7636af6_51 (e : Evidence) :
    favorable (review check_3a48a7636af6_51 e) ↔ supported check_3a48a7636af6_51 e :=
  review_iff check_3a48a7636af6_51 e
example : tests check_3a48a7636af6_51 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第二十八条（节选）　在发生和可能发生自然灾害等突发事件以及其他特殊情形下，需要增播、转播或者停播特定节目的，公共视听载体运营单位应当按照所在地人民政府以及广播电视行政部门的要求及时调整播放安排。
条件履责分支核对
-/
def check_5d84512d94fc_28 : Rule := ⟨"在发生和可能发生自然灾害等突发事件以及其他特殊情形下，需要增播、转播或者停播特定节目的", .caseFact, "公共视听载体运营单位", .duty, "按照所在地人民政府以及广播电视行政部门的要求及时调整播放安排"⟩
theorem rule_5d84512d94fc_28 (e : Evidence) :
    favorable (review check_5d84512d94fc_28 e) ↔ supported check_5d84512d94fc_28 e :=
  review_iff check_5d84512d94fc_28 e
example : tests check_5d84512d94fc_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第二十八条（节选）　开发区所在地县级以上地方人民政府职能部门一般不在开发区设置工作机构，确因工作需要设立的，应当严格按照程序报批。
条件履责分支核对
-/
def check_4b9c0512a750_28 : Rule := ⟨"开发区所在地县级以上地方人民政府职能部门一般不在开发区设置工作机构，确因工作需要设立的", .caseFact, "", .duty, "严格按照程序报批"⟩
theorem rule_4b9c0512a750_28 (e : Evidence) :
    favorable (review check_4b9c0512a750_28 e) ↔ supported check_4b9c0512a750_28 e :=
  review_iff check_4b9c0512a750_28 e
example : tests check_4b9c0512a750_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第十六条（节选）　确因依法作为证据使用或者调查评估需要留存或者延期销毁的，应当按照规定进行合法性、必要性、安全性评估，并采取相应保护和处理措施，严格依法使用。
条件履责分支核对
-/
def check_6b8312be9606_16 : Rule := ⟨"确因依法作为证据使用或者调查评估需要留存或者延期销毁的", .caseFact, "", .duty, "按照规定进行合法性、必要性、安全性评估，并采取相应保护和处理措施，严格依法使用"⟩
theorem rule_6b8312be9606_16 (e : Evidence) :
    favorable (review check_6b8312be9606_16 e) ↔ supported check_6b8312be9606_16 e :=
  review_iff check_6b8312be9606_16 e
example : tests check_6b8312be9606_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第三十四条（节选）　在用重型汽车、非道路移动机械未按照规定安装排放控制系统或者排放控制系统不符合要求，不能达标排放的，应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施。
条件履责分支核对
-/
def check_8efdf5b0b9d4_34 : Rule := ⟨"在用重型汽车、非道路移动机械未按照规定安装排放控制系统或者排放控制系统不符合要求，不能达标排放的", .caseFact, "", .duty, "加装或者更换符合要求的排放控制系统，或者采取其他有效措施"⟩
theorem rule_8efdf5b0b9d4_34 (e : Evidence) :
    favorable (review check_8efdf5b0b9d4_34 e) ↔ supported check_8efdf5b0b9d4_34 e :=
  review_iff check_8efdf5b0b9d4_34 e
example : tests check_8efdf5b0b9d4_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第十五条（节选）　驾驶车辆进入运输机场地区的，应当服从机场管理机构的管理，遵守运输机场管理秩序，按照规定的路线、规则行驶或者停放。
条件履责分支核对
-/
def check_7995fee0d640_15 : Rule := ⟨"驾驶车辆进入运输机场地区的", .caseFact, "", .duty, "服从机场管理机构的管理，遵守运输机场管理秩序，按照规定的路线、规则行驶或者停放"⟩
theorem rule_7995fee0d640_15 (e : Evidence) :
    favorable (review check_7995fee0d640_15 e) ↔ supported check_7995fee0d640_15 e :=
  review_iff check_7995fee0d640_15 e
example : tests check_7995fee0d640_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第二条（节选）　在本省行政区域及管辖海域内从事气候资源保护和开发利用活动的，应当遵守本条例。
条件履责分支核对
-/
def check_e79c9ce463b2_2 : Rule := ⟨"在本省行政区域及管辖海域内从事气候资源保护和开发利用活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_e79c9ce463b2_2 (e : Evidence) :
    favorable (review check_e79c9ce463b2_2 e) ↔ supported check_e79c9ce463b2_2 e :=
  review_iff check_e79c9ce463b2_2 e
example : tests check_e79c9ce463b2_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十九条（节选）　水上搜寻救助现场出现严重危及救助方、遇险人员安全等情况，遇险人员拒绝接受救助时，现场指挥人员可以决定强制实施救助。
当时授权分支核对
-/
def check_87c1b1e47fd8_29 : Rule := ⟨"水上搜寻救助现场出现严重危及救助方、遇险人员安全等情况，遇险人员拒绝接受救助时", .atEvent, "现场指挥人员", .permission, "决定强制实施救助"⟩
theorem rule_87c1b1e47fd8_29 (e : Evidence) :
    favorable (review check_87c1b1e47fd8_29 e) ↔ supported check_87c1b1e47fd8_29 e :=
  review_iff check_87c1b1e47fd8_29 e
example : tests check_87c1b1e47fd8_29 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第十一条（节选）　编制基础设施建设、矿产资源开发、城镇建设、土地开发利用、地下空间开发利用、公共服务设施建设、产业园区建设、风景名胜区、经济林开发等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当分析论证规划中项目总体布局、规模以及建设的区域范围对水土资源和生态环境的影响，提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见；
条件履责分支核对
-/
def check_b711265250c9_11 : Rule := ⟨"编制基础设施建设、矿产资源开发、城镇建设、土地开发利用、地下空间开发利用、公共服务设施建设、产业园区建设、风景名胜区、经济林开发等方面的规划，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制机关", .duty, "分析论证规划中项目总体布局、规模以及建设的区域范围对水土资源和生态环境的影响，提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_b711265250c9_11 (e : Evidence) :
    favorable (review check_b711265250c9_11 e) ↔ supported check_b711265250c9_11 e :=
  review_iff check_b711265250c9_11 e
example : tests check_b711265250c9_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第十八条（节选）　在本条例第十七条规定的区域以外建设经济开发区的，开发区管理机构应当采取水土保持措施，预防水土流失。
条件履责分支核对
-/
def check_b711265250c9_18 : Rule := ⟨"在本条例第十七条规定的区域以外建设经济开发区的", .caseFact, "开发区管理机构", .duty, "采取水土保持措施，预防水土流失"⟩
theorem rule_b711265250c9_18 (e : Evidence) :
    favorable (review check_b711265250c9_18 e) ↔ supported check_b711265250c9_18 e :=
  review_iff check_b711265250c9_18 e
example : tests check_b711265250c9_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第三十一条（节选）　编制水土保持方案的生产建设项目，用地面积五万平方米以上或者挖填土石方总量五万立方米以上的，生产建设单位应当自行或者委托具备水土保持监测工作相应能力和水平的单位，对生产建设活动造成的水土流失进行监测，并将监测情况每季度上报水行政主管部门。
条件履责分支核对
-/
def check_b711265250c9_31 : Rule := ⟨"编制水土保持方案的生产建设项目，用地面积五万平方米以上或者挖填土石方总量五万立方米以上的", .caseFact, "生产建设单位", .duty, "自行或者委托具备水土保持监测工作相应能力和水平的单位，对生产建设活动造成的水土流失进行监测，并将监测情况每季度上报水行政主管部门"⟩
theorem rule_b711265250c9_31 (e : Evidence) :
    favorable (review check_b711265250c9_31 e) ↔ supported check_b711265250c9_31 e :=
  review_iff check_b711265250c9_31 e
example : tests check_b711265250c9_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二十五条（节选）　病险水库在除险加固前，地方各级人民政府、水库主管单位和水库管理单位应当控制运用，并采取有效措施，保证水库安全。
事前履责分支核对
-/
def check_d62f180aa3a4_25 : Rule := ⟨"病险水库在除险加固前", .before, "地方各级人民政府、水库主管单位和水库管理单位", .duty, "控制运用，并采取有效措施，保证水库安全"⟩
theorem rule_d62f180aa3a4_25 (e : Evidence) :
    favorable (review check_d62f180aa3a4_25 e) ↔ supported check_d62f180aa3a4_25 e :=
  review_iff check_d62f180aa3a4_25 e
example : tests check_d62f180aa3a4_25 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第二十八条（节选）　在河流、湖泊、水库管理范围内取土、挖砂、采矿、兴建各类工程及进行其他生产性活动的，应当依法办理有关手续，采取防护性措施，防止水土流失和破坏、污染水资源。
条件履责分支核对
-/
def check_2ec49ccdef84_28 : Rule := ⟨"在河流、湖泊、水库管理范围内取土、挖砂、采矿、兴建各类工程及进行其他生产性活动的", .caseFact, "", .duty, "依法办理有关手续，采取防护性措施，防止水土流失和破坏、污染水资源"⟩
theorem rule_2ec49ccdef84_28 (e : Evidence) :
    favorable (review check_2ec49ccdef84_28 e) ↔ supported check_2ec49ccdef84_28 e :=
  review_iff check_2ec49ccdef84_28 e
example : tests check_2ec49ccdef84_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第二十九条（节选）　开采矿藏或者建设地下工程，可能造成地下水含水层串通或者地下水污染的，以及因疏干排水导致地下水水位下降、水源枯竭或者地面塌陷的，采矿单位或者建设单位应当采取预防和保护措施。
条件履责分支核对
-/
def check_2ec49ccdef84_29 : Rule := ⟨"开采矿藏或者建设地下工程，可能造成地下水含水层串通或者地下水污染的，以及因疏干排水导致地下水水位下降、水源枯竭或者地面塌陷的", .caseFact, "采矿单位或者建设单位", .duty, "采取预防和保护措施"⟩
theorem rule_2ec49ccdef84_29 (e : Evidence) :
    favorable (review check_2ec49ccdef84_29 e) ↔ supported check_2ec49ccdef84_29 e :=
  review_iff check_2ec49ccdef84_29 e
example : tests check_2ec49ccdef84_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第三十七条（节选）　确需开采利用河道砂石资源的，水行政主管部门应当根据河道分级管理权限和河道保护规划，会同自然资源、交通运输等部门编制河道采砂规划，报本级人民政府批准后实施。
条件履责分支核对
-/
def check_8acff79b0580_37 : Rule := ⟨"确需开采利用河道砂石资源的", .caseFact, "水行政主管部门", .duty, "根据河道分级管理权限和河道保护规划，会同自然资源、交通运输等部门编制河道采砂规划，报本级人民政府批准后实施"⟩
theorem rule_8acff79b0580_37 (e : Evidence) :
    favorable (review check_8acff79b0580_37 e) ↔ supported check_8acff79b0580_37 e :=
  review_iff check_8acff79b0580_37 e
example : tests check_8acff79b0580_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十条（节选）　因城乡规划、建设和科学研究的需要，中小城市和本省大型重点工程建设项目确需建立相对独立的平面坐标系统的，应当报省测绘地理信息主管部门批准。
条件履责分支核对
-/
def check_c6c452e0011e_10 : Rule := ⟨"因城乡规划、建设和科学研究的需要，中小城市和本省大型重点工程建设项目确需建立相对独立的平面坐标系统的", .caseFact, "", .duty, "报省测绘地理信息主管部门批准"⟩
theorem rule_c6c452e0011e_10 (e : Evidence) :
    favorable (review check_c6c452e0011e_10 e) ↔ supported check_c6c452e0011e_10 e :=
  review_iff check_c6c452e0011e_10 e
example : tests check_c6c452e0011e_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第十七条（节选）　地方人民政府批准海域使用申请的，应当登记造册，向海域使用申请人颁发不动产权属证书并予以公告。
条件履责分支核对
-/
def check_4a1e892b9c1c_17 : Rule := ⟨"地方人民政府批准海域使用申请的", .caseFact, "", .duty, "登记造册，向海域使用申请人颁发不动产权属证书并予以公告"⟩
theorem rule_4a1e892b9c1c_17 (e : Evidence) :
    favorable (review check_4a1e892b9c1c_17 e) ↔ supported check_4a1e892b9c1c_17 e :=
  review_iff check_4a1e892b9c1c_17 e
example : tests check_4a1e892b9c1c_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第二十一条（节选）　列入国家基本建设管理程序的项目，需要使用海域的，有关审批机关应当在立项或者核准前征求自然资源行政主管部门的意见。
条件履责分支核对
-/
def check_4a1e892b9c1c_21 : Rule := ⟨"列入国家基本建设管理程序的项目，需要使用海域的", .caseFact, "有关审批机关", .duty, "在立项或者核准前征求自然资源行政主管部门的意见"⟩
theorem rule_4a1e892b9c1c_21 (e : Evidence) :
    favorable (review check_4a1e892b9c1c_21 e) ↔ supported check_4a1e892b9c1c_21 e :=
  review_iff check_4a1e892b9c1c_21 e
example : tests check_4a1e892b9c1c_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第十一条（节选）　城市新区开发、旧区改造工程，新建、扩建、改建道路、桥梁等市政工程和房屋建设工程，按照城镇燃气发展规划需要配套建设燃气设施的，应当与主体工程同步设计、同步施工、同步竣工验收。
条件履责分支核对
-/
def check_bd58f25bb91e_11 : Rule := ⟨"城市新区开发、旧区改造工程，新建、扩建、改建道路、桥梁等市政工程和房屋建设工程，按照城镇燃气发展规划需要配套建设燃气设施的", .caseFact, "", .duty, "与主体工程同步设计、同步施工、同步竣工验收"⟩
theorem rule_bd58f25bb91e_11 (e : Evidence) :
    favorable (review check_bd58f25bb91e_11 e) ↔ supported check_bd58f25bb91e_11 e :=
  review_iff check_bd58f25bb91e_11 e
example : tests check_bd58f25bb91e_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第二十七条（节选）　燃气供应许可证有效期届满，需要继续从事燃气经营的，应当依法申请燃气经营许可证。
条件履责分支核对
-/
def check_bd58f25bb91e_27 : Rule := ⟨"燃气供应许可证有效期届满，需要继续从事燃气经营的", .caseFact, "", .duty, "依法申请燃气经营许可证"⟩
theorem rule_bd58f25bb91e_27 (e : Evidence) :
    favorable (review check_bd58f25bb91e_27 e) ↔ supported check_bd58f25bb91e_27 e :=
  review_iff check_bd58f25bb91e_27 e
example : tests check_bd58f25bb91e_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第二十七条（节选）　不具备成立业主大会条件，或者具备成立条件但未成立业主大会的住宅小区，经物业所在地的县（市、区）物业管理行政主管部门或者街道办事处（乡镇人民政府）指导后仍不能成立的，可以由街道办事处（乡镇人民政府）、社区居（村）民委员会、社区服务机构、建设单位、业主代表等组成所在物业管理区域内的物业管理委员会，代行业主大会和业主委员会职责。
条件授权分支核对
-/
def check_4ba1afce5484_27 : Rule := ⟨"不具备成立业主大会条件，或者具备成立条件但未成立业主大会的住宅小区，经物业所在地的县（市、区）物业管理行政主管部门或者街道办事处（乡镇人民政府）指导后仍不能成立的", .caseFact, "", .permission, "由街道办事处（乡镇人民政府）、社区居（村）民委员会、社区服务机构、建设单位、业主代表等组成所在物业管理区域内的物业管理委员会，代行业主大会和业主委员会职责"⟩
theorem rule_4ba1afce5484_27 (e : Evidence) :
    favorable (review check_4ba1afce5484_27 e) ↔ supported check_4ba1afce5484_27 e :=
  review_iff check_4ba1afce5484_27 e
example : tests check_4ba1afce5484_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第十五条（节选）　特种设备过户使用的，新使用单位应当持原使用单位的特种设备使用登记注销证明等证明文件，到当地特种设备安全监督管理部门办理使用登记。
条件履责分支核对
-/
def check_0f7841316b79_15 : Rule := ⟨"特种设备过户使用的", .caseFact, "新使用单位", .duty, "持原使用单位的特种设备使用登记注销证明等证明文件，到当地特种设备安全监督管理部门办理使用登记"⟩
theorem rule_0f7841316b79_15 (e : Evidence) :
    favorable (review check_0f7841316b79_15 e) ↔ supported check_0f7841316b79_15 e :=
  review_iff check_0f7841316b79_15 e
example : tests check_0f7841316b79_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第三十二条（节选）　大型游乐设施的运营使用单位租借场地经营的，应当与场地经营管理单位签订安全保障协议，明确安全管理责任，落实安全管理制度。
条件履责分支核对
-/
def check_0f7841316b79_32 : Rule := ⟨"大型游乐设施的运营使用单位租借场地经营的", .caseFact, "", .duty, "与场地经营管理单位签订安全保障协议，明确安全管理责任，落实安全管理制度"⟩
theorem rule_0f7841316b79_32 (e : Evidence) :
    favorable (review check_0f7841316b79_32 e) ↔ supported check_0f7841316b79_32 e :=
  review_iff check_0f7841316b79_32 e
example : tests check_0f7841316b79_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十八条（节选）　生态环境损害无法修复的，赔偿义务人应当依法赔偿相关损失和费用，或者按照有关规定开展补植复绿、增殖放流、认购碳汇等替代修复。
条件履责分支核对
-/
def check_494db03361b4_48 : Rule := ⟨"生态环境损害无法修复的", .caseFact, "赔偿义务人", .duty, "依法赔偿相关损失和费用，或者按照有关规定开展补植复绿、增殖放流、认购碳汇等替代修复"⟩
theorem rule_494db03361b4_48 (e : Evidence) :
    favorable (review check_494db03361b4_48 e) ↔ supported check_494db03361b4_48 e :=
  review_iff check_494db03361b4_48 e
example : tests check_494db03361b4_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第二十三条（节选）　社区矫正对象为女性、未成年人的，矫正小组应当有女性成员、熟悉未成年人身心特点的人员参加；
条件履责分支核对
-/
def check_a6691669b07e_23 : Rule := ⟨"社区矫正对象为女性、未成年人的", .caseFact, "矫正小组", .duty, "有女性成员、熟悉未成年人身心特点的人员参加"⟩
theorem rule_a6691669b07e_23 (e : Evidence) :
    favorable (review check_a6691669b07e_23 e) ↔ supported check_a6691669b07e_23 e :=
  review_iff check_a6691669b07e_23 e
example : tests check_a6691669b07e_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第二十八条（节选）　企业与学校联合招生、联合培养技术技能人才，实行现代学徒制和企业新型学徒制培养模式的，教育、人力资源社会保障、发展改革部门应当在招生宣传、招生计划安排、学籍管理等方面予以倾斜和支持。
条件履责分支核对
-/
def check_0b90049f13c7_28 : Rule := ⟨"企业与学校联合招生、联合培养技术技能人才，实行现代学徒制和企业新型学徒制培养模式的", .caseFact, "教育、人力资源社会保障、发展改革部门", .duty, "在招生宣传、招生计划安排、学籍管理等方面予以倾斜和支持"⟩
theorem rule_0b90049f13c7_28 (e : Evidence) :
    favorable (review check_0b90049f13c7_28 e) ↔ supported check_0b90049f13c7_28 e :=
  review_iff check_0b90049f13c7_28 e
example : tests check_0b90049f13c7_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十五条（节选）　情况紧急、不及时采取措施将对国家利益和社会公共利益，或者公民、法人或者其他组织合法权益造成重大损害的，行政管理事项发生地的行政机关应当采取必要措施。
条件履责分支核对
-/
def check_9058c6e11002_25 : Rule := ⟨"情况紧急、不及时采取措施将对国家利益和社会公共利益，或者公民、法人或者其他组织合法权益造成重大损害的", .caseFact, "行政管理事项发生地的行政机关", .duty, "采取必要措施"⟩
theorem rule_9058c6e11002_25 (e : Evidence) :
    favorable (review check_9058c6e11002_25 e) ↔ supported check_9058c6e11002_25 e :=
  review_iff check_9058c6e11002_25 e
example : tests check_9058c6e11002_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百零五条（节选）　行政机关根据行政检查工作计划实施随机抽查的，应当制定和公布抽查事项清单，采取随机抽取检查对象、随机选派行政执法人员的工作机制。
条件履责分支核对
-/
def check_9058c6e11002_105 : Rule := ⟨"行政机关根据行政检查工作计划实施随机抽查的", .caseFact, "", .duty, "制定和公布抽查事项清单，采取随机抽取检查对象、随机选派行政执法人员的工作机制"⟩
theorem rule_9058c6e11002_105 (e : Evidence) :
    favorable (review check_9058c6e11002_105 e) ↔ supported check_9058c6e11002_105 e :=
  review_iff check_9058c6e11002_105 e
example : tests check_9058c6e11002_105 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百四十条（节选）　行政机关对民事纠纷的调解协议，一方当事人不履行的，另一方当事人可以以对方当事人为被告，向人民法院提起诉讼。
条件授权分支核对
-/
def check_9058c6e11002_140 : Rule := ⟨"行政机关对民事纠纷的调解协议，一方当事人不履行的", .caseFact, "另一方当事人", .permission, "以对方当事人为被告，向人民法院提起诉讼"⟩
theorem rule_9058c6e11002_140 (e : Evidence) :
    favorable (review check_9058c6e11002_140 e) ↔ supported check_9058c6e11002_140 e :=
  review_iff check_9058c6e11002_140 e
example : tests check_9058c6e11002_140 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第三十七条（节选）　发现财政专项资金执行进度缓慢、结转规模较大，绩效达不到主要预期目标，或者管理使用存在虚报、冒领等违法违规问题情节严重的，应当按照规定报请调整或者撤销该专项资金。
条件履责分支核对
-/
def check_4f7a9ca15ba2_37 : Rule := ⟨"发现财政专项资金执行进度缓慢、结转规模较大，绩效达不到主要预期目标，或者管理使用存在虚报、冒领等违法违规问题情节严重的", .caseFact, "", .duty, "按照规定报请调整或者撤销该专项资金"⟩
theorem rule_4f7a9ca15ba2_37 (e : Evidence) :
    favorable (review check_4f7a9ca15ba2_37 e) ↔ supported check_4f7a9ca15ba2_37 e :=
  review_iff check_4f7a9ca15ba2_37 e
example : tests check_4f7a9ca15ba2_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第十条（节选）　自然资源部门在组织审查修建性详细规划时，对未按照规划要求设置邮政普遍服务设施的，应当要求建设单位改正。
条件履责分支核对
-/
def check_9bfbcb0f3f29_10 : Rule := ⟨"自然资源部门在组织审查修建性详细规划时，对未按照规划要求设置邮政普遍服务设施的", .caseFact, "", .duty, "要求建设单位改正"⟩
theorem rule_9bfbcb0f3f29_10 (e : Evidence) :
    favorable (review check_9bfbcb0f3f29_10 e) ↔ supported check_9bfbcb0f3f29_10 e :=
  review_iff check_9bfbcb0f3f29_10 e
example : tests check_9bfbcb0f3f29_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第三十五条（节选）　经营快递业务的企业受寄件人委托，长期、批量提供快递业务的，应当与寄件人签订安全协议，明确双方的安全保障义务。
条件履责分支核对
-/
def check_9bfbcb0f3f29_35 : Rule := ⟨"经营快递业务的企业受寄件人委托，长期、批量提供快递业务的", .caseFact, "", .duty, "与寄件人签订安全协议，明确双方的安全保障义务"⟩
theorem rule_9bfbcb0f3f29_35 (e : Evidence) :
    favorable (review check_9bfbcb0f3f29_35 e) ↔ supported check_9bfbcb0f3f29_35 e :=
  review_iff check_9bfbcb0f3f29_35 e
example : tests check_9bfbcb0f3f29_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十六条（节选）　外国人在本省从事野外考察、标本采集或者在野外拍摄影视、录像等活动，涉及省重点和三有保护野生动物的，应当向县级人民政府野生动物保护主管部门提出申请，报省野生动物保护主管部门批准。
条件履责分支核对
-/
def check_cb938474e9d3_26 : Rule := ⟨"外国人在本省从事野外考察、标本采集或者在野外拍摄影视、录像等活动，涉及省重点和三有保护野生动物的", .caseFact, "", .duty, "向县级人民政府野生动物保护主管部门提出申请，报省野生动物保护主管部门批准"⟩
theorem rule_cb938474e9d3_26 (e : Evidence) :
    favorable (review check_cb938474e9d3_26 e) ↔ supported check_cb938474e9d3_26 e :=
  review_iff check_cb938474e9d3_26 e
example : tests check_cb938474e9d3_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第十六条（节选）　新建、改建铁路与道路、轨道交通、河（航）道、渡槽、综合管廊、管线等设施交叉，或者新建、改建道路、轨道交通、河（航）道、渡槽、综合管廊、管线等设施与铁路交叉的，应当按照技术规范设置立体交叉设施及其附属安全设施。
条件履责分支核对
-/
def check_3dd2126df802_16 : Rule := ⟨"新建、改建铁路与道路、轨道交通、河（航）道、渡槽、综合管廊、管线等设施交叉，或者新建、改建道路、轨道交通、河（航）道、渡槽、综合管廊、管线等设施与铁路交叉的", .caseFact, "", .duty, "按照技术规范设置立体交叉设施及其附属安全设施"⟩
theorem rule_3dd2126df802_16 (e : Evidence) :
    favorable (review check_3dd2126df802_16 e) ↔ supported check_3dd2126df802_16 e :=
  review_iff check_3dd2126df802_16 e
example : tests check_3dd2126df802_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十四条（节选）　在铁路线路两侧使用彩钢瓦、铁皮、塑料薄膜、防尘网等轻质材料建造建筑物、构筑物的，产权人或者管理人应当采取加固等安全防护措施，及时清理散落的材料，防止其在大风等恶劣天气条件下危及铁路安全。
条件履责分支核对
-/
def check_3dd2126df802_24 : Rule := ⟨"在铁路线路两侧使用彩钢瓦、铁皮、塑料薄膜、防尘网等轻质材料建造建筑物、构筑物的", .caseFact, "产权人或者管理人", .duty, "采取加固等安全防护措施，及时清理散落的材料，防止其在大风等恶劣天气条件下危及铁路安全"⟩
theorem rule_3dd2126df802_24 (e : Evidence) :
    favorable (review check_3dd2126df802_24 e) ↔ supported check_3dd2126df802_24 e :=
  review_iff check_3dd2126df802_24 e
example : tests check_3dd2126df802_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十条（节选）　船舶使用生活污水处理装置、油水分离器、压载水处理系统等防污染设施的，应当加强设施维护保养，确保污染物经处理后符合排放标准。
条件履责分支核对
-/
def check_f7c43b52ef60_20 : Rule := ⟨"船舶使用生活污水处理装置、油水分离器、压载水处理系统等防污染设施的", .caseFact, "", .duty, "加强设施维护保养，确保污染物经处理后符合排放标准"⟩
theorem rule_f7c43b52ef60_20 (e : Evidence) :
    favorable (review check_f7c43b52ef60_20 e) ↔ supported check_f7c43b52ef60_20 e :=
  review_iff check_f7c43b52ef60_20 e
example : tests check_f7c43b52ef60_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第三十五条（节选）　父母或者其他监护人拒不探视或者不配合改造的，所在单位、乡镇人民政府（街道办事处）、居（村）民委员会应当批评教育，要求其改正。
条件履责分支核对
-/
def check_e484e80ff537_35 : Rule := ⟨"父母或者其他监护人拒不探视或者不配合改造的", .caseFact, "所在单位、乡镇人民政府（街道办事处）、居（村）民委员会", .duty, "批评教育，要求其改正"⟩
theorem rule_e484e80ff537_35 (e : Evidence) :
    favorable (review check_e484e80ff537_35 e) ↔ supported check_e484e80ff537_35 e :=
  review_iff check_e484e80ff537_35 e
example : tests check_e484e80ff537_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第十八条（节选）　食用农产品集中交易市场开办者对声称销售自产食用农产品的，应当查验自产食用农产品的承诺达标合格证，或者查验并留存销售者身份证号码、联系方式、住所以及食用农产品名称、数量、入场日期等信息。
条件履责分支核对
-/
def check_62d68ff1a1b0_18 : Rule := ⟨"食用农产品集中交易市场开办者对声称销售自产食用农产品的", .caseFact, "", .duty, "查验自产食用农产品的承诺达标合格证，或者查验并留存销售者身份证号码、联系方式、住所以及食用农产品名称、数量、入场日期等信息"⟩
theorem rule_62d68ff1a1b0_18 (e : Evidence) :
    favorable (review check_62d68ff1a1b0_18 e) ↔ supported check_62d68ff1a1b0_18 e :=
  review_iff check_62d68ff1a1b0_18 e
example : tests check_62d68ff1a1b0_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
