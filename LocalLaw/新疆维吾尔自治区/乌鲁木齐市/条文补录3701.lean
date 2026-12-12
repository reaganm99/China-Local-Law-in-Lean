import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第十一条（节选）　市人大常委会讨论、决定重大事项提出的审议意见，经主任会议决定交有关机关办理的，有关机关应当在规定的时间内向常委会报告办理结果。
条件履责分支核对
-/
def check_f41fe4b5c920_11 : Rule := ⟨"市人大常委会讨论、决定重大事项提出的审议意见，经主任会议决定交有关机关办理的", .caseFact, "有关机关", .duty, "在规定的时间内向常委会报告办理结果"⟩
theorem rule_f41fe4b5c920_11 (e : Evidence) :
    favorable (review check_f41fe4b5c920_11 e) ↔ supported check_f41fe4b5c920_11 e :=
  review_iff check_f41fe4b5c920_11 e
example : tests check_f41fe4b5c920_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第七条（节选）　代表提出地方性法规案的，应当同时提出法规草案文本及其说明，或者提出立法的必要性、有关依据和主要内容。
条件履责分支核对
-/
def check_6c0ccca11d67_7 : Rule := ⟨"代表提出地方性法规案的", .caseFact, "", .duty, "同时提出法规草案文本及其说明，或者提出立法的必要性、有关依据和主要内容"⟩
theorem rule_6c0ccca11d67_7 (e : Evidence) :
    favorable (review check_6c0ccca11d67_7 e) ↔ supported check_6c0ccca11d67_7 e :=
  review_iff check_6c0ccca11d67_7 e
example : tests check_6c0ccca11d67_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第九条（节选）　对不符合议案基本要求的，可以建议提议案代表进行修改、完善，或者将议案改作建议、批评和意见提出。
条件授权分支核对
-/
def check_6c0ccca11d67_9 : Rule := ⟨"对不符合议案基本要求的", .caseFact, "", .permission, "建议提议案代表进行修改、完善，或者将议案改作建议、批评和意见提出"⟩
theorem rule_6c0ccca11d67_9 (e : Evidence) :
    favorable (review check_6c0ccca11d67_9 e) ↔ supported check_6c0ccca11d67_9 e :=
  review_iff check_6c0ccca11d67_9 e
example : tests check_6c0ccca11d67_9 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十条（节选）　符合代表议案基本条件的，可以在大会闭会期间提出。
条件授权分支核对
-/
def check_6c0ccca11d67_10 : Rule := ⟨"符合代表议案基本条件的", .caseFact, "", .permission, "在大会闭会期间提出"⟩
theorem rule_6c0ccca11d67_10 (e : Evidence) :
    favorable (review check_6c0ccca11d67_10 e) ↔ supported check_6c0ccca11d67_10 e :=
  review_iff check_6c0ccca11d67_10 e
example : tests check_6c0ccca11d67_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十五条（节选）　专门委员会审议代表议案，需要征求有关机关、组织意见再进行审议的，应当在大会闭会之日起一个月内，将代表议案交由有关机关、组织研究。
条件履责分支核对
-/
def check_6c0ccca11d67_15 : Rule := ⟨"专门委员会审议代表议案，需要征求有关机关、组织意见再进行审议的", .caseFact, "", .duty, "在大会闭会之日起一个月内，将代表议案交由有关机关、组织研究"⟩
theorem rule_6c0ccca11d67_15 (e : Evidence) :
    favorable (review check_6c0ccca11d67_15 e) ↔ supported check_6c0ccca11d67_15 e :=
  review_iff check_6c0ccca11d67_15 e
example : tests check_6c0ccca11d67_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十四条（节选）　拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_4fb05441b184_34 : Rule := ⟨"拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_4fb05441b184_34 (e : Evidence) :
    favorable (review check_4fb05441b184_34 e) ↔ supported check_4fb05441b184_34 e :=
  review_iff check_4fb05441b184_34 e
example : tests check_4fb05441b184_34 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第二十六条（节选）　在计划和预算年度开始后，市人民代表大会批准计划草案和预算草案前，市人民政府可以先按计划草案和上年同期的预算支出数额执行。
事前授权分支核对
-/
def check_55f0e797b17b_26 : Rule := ⟨"在计划和预算年度开始后，市人民代表大会批准计划草案和预算草案前", .before, "市人民政府", .permission, "先按计划草案和上年同期的预算支出数额执行"⟩
theorem rule_55f0e797b17b_26 (e : Evidence) :
    favorable (review check_55f0e797b17b_26 e) ↔ supported check_55f0e797b17b_26 e :=
  review_iff check_55f0e797b17b_26 e
example : tests check_55f0e797b17b_26 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第二十九条（节选）　经市人民代表大会批准的计划，在执行中由于国家宏观经济政策或环境发生重大变化或自然灾害等不可抗力情形的发生，致使原定计划在执行中出现重大偏差时，应当进行调整。
当时履责分支核对
-/
def check_55f0e797b17b_29 : Rule := ⟨"经市人民代表大会批准的计划，在执行中由于国家宏观经济政策或环境发生重大变化或自然灾害等不可抗力情形的发生，致使原定计划在执行中出现重大偏差时", .atEvent, "", .duty, "进行调整"⟩
theorem rule_55f0e797b17b_29 (e : Evidence) :
    favorable (review check_55f0e797b17b_29 e) ↔ supported check_55f0e797b17b_29 e :=
  review_iff check_55f0e797b17b_29 e
example : tests check_55f0e797b17b_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第二十二条（节选）　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位应当向城乡规划主管部门申请核发建设用地规划许可证。
事后履责分支核对
-/
def check_4c38efe96492_22 : Rule := ⟨"在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后", .after, "建设单位", .duty, "向城乡规划主管部门申请核发建设用地规划许可证"⟩
theorem rule_4c38efe96492_22 (e : Evidence) :
    favorable (review check_4c38efe96492_22 e) ↔ supported check_4c38efe96492_22 e :=
  review_iff check_4c38efe96492_22 e
example : tests check_4c38efe96492_22 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第二十四条（节选）　以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持建设项目的批准、核准、备案文件和国有土地使用权出让合同，向城乡规划主管部门申请核发建设用地规划许可证。
事后履责分支核对
-/
def check_4c38efe96492_24 : Rule := ⟨"以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后", .after, "建设单位", .duty, "持建设项目的批准、核准、备案文件和国有土地使用权出让合同，向城乡规划主管部门申请核发建设用地规划许可证"⟩
theorem rule_4c38efe96492_24 (e : Evidence) :
    favorable (review check_4c38efe96492_24 e) ↔ supported check_4c38efe96492_24 e :=
  review_iff check_4c38efe96492_24 e
example : tests check_4c38efe96492_24 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第三十条（节选）　在城乡规划区内因地质勘察、工程施工等原因临时占用土地，搭建简易建筑物、构筑物和其他设施的，建设单位或者个人应当向城乡规划主管部门申请核发临时建设规划许可证。
条件履责分支核对
-/
def check_4c38efe96492_30 : Rule := ⟨"在城乡规划区内因地质勘察、工程施工等原因临时占用土地，搭建简易建筑物、构筑物和其他设施的", .caseFact, "建设单位或者个人", .duty, "向城乡规划主管部门申请核发临时建设规划许可证"⟩
theorem rule_4c38efe96492_30 (e : Evidence) :
    favorable (review check_4c38efe96492_30 e) ↔ supported check_4c38efe96492_30 e :=
  review_iff check_4c38efe96492_30 e
example : tests check_4c38efe96492_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第二十九条（节选）　经测量，供热温度达不到标准的，属于供热企业原因的，供热单位应当立即采取措施，保证供热温度达到规定标准。
条件履责分支核对
-/
def check_b5316fb27c78_29 : Rule := ⟨"经测量，供热温度达不到标准的，属于供热企业原因的", .caseFact, "供热单位", .duty, "立即采取措施，保证供热温度达到规定标准"⟩
theorem rule_b5316fb27c78_29 (e : Evidence) :
    favorable (review check_b5316fb27c78_29 e) ↔ supported check_b5316fb27c78_29 e :=
  review_iff check_b5316fb27c78_29 e
example : tests check_b5316fb27c78_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第十七条（节选）　城市管理行政综合执法机关在调查取证中，需要进行技术鉴定的，应当委托具有鉴定资格的单位进行鉴定，出具鉴定结论。
条件履责分支核对
-/
def check_bc659efdb77f_17 : Rule := ⟨"城市管理行政综合执法机关在调查取证中，需要进行技术鉴定的", .caseFact, "", .duty, "委托具有鉴定资格的单位进行鉴定，出具鉴定结论"⟩
theorem rule_bc659efdb77f_17 (e : Evidence) :
    favorable (review check_bc659efdb77f_17 e) ↔ supported check_bc659efdb77f_17 e :=
  review_iff check_bc659efdb77f_17 e
example : tests check_bc659efdb77f_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第二十三条（节选）　城市管理行政综合执法机关在执法过程中，发现违法行为不属于本部门管辖的，应当告知或者移送有管辖权的部门处理。
条件履责分支核对
-/
def check_bc659efdb77f_23 : Rule := ⟨"城市管理行政综合执法机关在执法过程中，发现违法行为不属于本部门管辖的", .caseFact, "", .duty, "告知或者移送有管辖权的部门处理"⟩
theorem rule_bc659efdb77f_23 (e : Evidence) :
    favorable (review check_bc659efdb77f_23 e) ↔ supported check_bc659efdb77f_23 e :=
  review_iff check_bc659efdb77f_23 e
example : tests check_bc659efdb77f_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十六条（节选）　铺设通讯电缆、输电、燃气、供水、排水、供热等管线设施，影响城市绿化及设施的，建设单位应当采取保护和恢复措施。
条件履责分支核对
-/
def check_ac4ce39fa7fc_16 : Rule := ⟨"铺设通讯电缆、输电、燃气、供水、排水、供热等管线设施，影响城市绿化及设施的", .caseFact, "建设单位", .duty, "采取保护和恢复措施"⟩
theorem rule_ac4ce39fa7fc_16 (e : Evidence) :
    favorable (review check_ac4ce39fa7fc_16 e) ↔ supported check_ac4ce39fa7fc_16 e :=
  review_iff check_ac4ce39fa7fc_16 e
example : tests check_ac4ce39fa7fc_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第九条（节选）　设置户外广告设施的，城市管理行政主管部门审核时，应当征求城乡规划行政主管部门的意见。
当时履责分支核对
-/
def check_b8a3b682fcd5_9 : Rule := ⟨"设置户外广告设施的，城市管理行政主管部门审核时", .atEvent, "", .duty, "征求城乡规划行政主管部门的意见"⟩
theorem rule_b8a3b682fcd5_9 (e : Evidence) :
    favorable (review check_b8a3b682fcd5_9 e) ↔ supported check_b8a3b682fcd5_9 e :=
  review_iff check_b8a3b682fcd5_9 e
example : tests check_b8a3b682fcd5_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第五十条（节选）　查办企业法定代表人及其他管理人员涉嫌犯罪案件或者企业拒不履行生效判决、裁定等案件时，需对企业财物采取查封、扣押、冻结等强制性措施的，应当严格依法进行；
条件履责分支核对
-/
def check_55bb1cc815a9_50 : Rule := ⟨"查办企业法定代表人及其他管理人员涉嫌犯罪案件或者企业拒不履行生效判决、裁定等案件时，需对企业财物采取查封、扣押、冻结等强制性措施的", .caseFact, "", .duty, "严格依法进行"⟩
theorem rule_55bb1cc815a9_50 (e : Evidence) :
    favorable (review check_55bb1cc815a9_50 e) ↔ supported check_55bb1cc815a9_50 e :=
  review_iff check_55bb1cc815a9_50 e
example : tests check_55bb1cc815a9_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第六条（节选）　因客观原因未能选举产生业主委员会或者业主委员会委员人数不足总数的二分之一的，新一届业主委员会产生之前，可以由物业所在地的社区居民委员会在街道办事处、乡镇人民政府的指导下，代行业主委员会的职责。
事前授权分支核对
-/
def check_5a700e25ed78_6 : Rule := ⟨"因客观原因未能选举产生业主委员会或者业主委员会委员人数不足总数的二分之一的，新一届业主委员会产生之前", .before, "", .permission, "由物业所在地的社区居民委员会在街道办事处、乡镇人民政府的指导下，代行业主委员会的职责"⟩
theorem rule_5a700e25ed78_6 (e : Evidence) :
    favorable (review check_5a700e25ed78_6 e) ↔ supported check_5a700e25ed78_6 e :=
  review_iff check_5a700e25ed78_6 e
example : tests check_5a700e25ed78_6 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
