import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十五条（节选）　在延安革命遗址的保护范围和建设控制地带内已有的建筑物、构筑物，与延安革命遗址环境风貌不协调的，延安市人民政府应当做出规划，进行改造或者拆除。
条件履责分支核对
-/
def check_da67c7d32c61_15 : Rule := ⟨"在延安革命遗址的保护范围和建设控制地带内已有的建筑物、构筑物，与延安革命遗址环境风貌不协调的", .caseFact, "延安市人民政府", .duty, "做出规划，进行改造或者拆除"⟩
theorem rule_da67c7d32c61_15 (e : Evidence) :
    favorable (review check_da67c7d32c61_15 e) ↔ supported check_da67c7d32c61_15 e :=
  review_iff check_da67c7d32c61_15 e
example : tests check_da67c7d32c61_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第三十八条（节选）　国有企业事业单位建立健全专利管理制度，发生合并、分立、改制、清算、上市、投资、转让、质押等经济行为，涉及专利资产作价的，应当进行专利资产评估和备案。
条件履责分支核对
-/
def check_f7f5119d8a14_38 : Rule := ⟨"国有企业事业单位建立健全专利管理制度，发生合并、分立、改制、清算、上市、投资、转让、质押等经济行为，涉及专利资产作价的", .caseFact, "", .duty, "进行专利资产评估和备案"⟩
theorem rule_f7f5119d8a14_38 (e : Evidence) :
    favorable (review check_f7f5119d8a14_38 e) ↔ supported check_f7f5119d8a14_38 e :=
  review_iff check_f7f5119d8a14_38 e
example : tests check_f7f5119d8a14_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第三十五条（节选）　各有关部门及其工作人员在进入城乡固定市场对个体工商户和私营企业进行检查时，应当与市场管理机构取得联系，相互配合。
当时履责分支核对
-/
def check_2b3f3302ce0d_35 : Rule := ⟨"各有关部门及其工作人员在进入城乡固定市场对个体工商户和私营企业进行检查时", .atEvent, "", .duty, "与市场管理机构取得联系，相互配合"⟩
theorem rule_2b3f3302ce0d_35 (e : Evidence) :
    favorable (review check_2b3f3302ce0d_35 e) ↔ supported check_2b3f3302ce0d_35 e :=
  review_iff check_2b3f3302ce0d_35 e
example : tests check_2b3f3302ce0d_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十八条（节选）　主任会议或者有关专门委员会、常务委员会工作委员会在起草、审议、审查和修改法规草案、决议或者决定草案过程中，可以将法规草案、法规草案修改建议稿、决议或者决定草案公布，公开征求社会各界的意见。
期间授权分支核对
-/
def check_52d9ef2a5f71_28 : Rule := ⟨"主任会议或者有关专门委员会、常务委员会工作委员会在起草、审议、审查和修改法规草案、决议或者决定草案过程中", .during, "", .permission, "将法规草案、法规草案修改建议稿、决议或者决定草案公布，公开征求社会各界的意见"⟩
theorem rule_52d9ef2a5f71_28 (e : Evidence) :
    favorable (review check_52d9ef2a5f71_28 e) ↔ supported check_52d9ef2a5f71_28 e :=
  review_iff check_52d9ef2a5f71_28 e
example : tests check_52d9ef2a5f71_28 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十二条（节选）　常务委员会召开会议前，常务委员会组成人员应当围绕即将审议的议案和报告开展调查研究，广泛听取人民群众意见，做好审议发言准备。
事前履责分支核对
-/
def check_52d9ef2a5f71_42 : Rule := ⟨"常务委员会召开会议前", .before, "常务委员会组成人员", .duty, "围绕即将审议的议案和报告开展调查研究，广泛听取人民群众意见，做好审议发言准备"⟩
theorem rule_52d9ef2a5f71_42 (e : Evidence) :
    favorable (review check_52d9ef2a5f71_42 e) ↔ supported check_52d9ef2a5f71_42 e :=
  review_iff check_52d9ef2a5f71_42 e
example : tests check_52d9ef2a5f71_42 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十八条（节选）　省人民代表大会每年举行会议的时候，常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出工作报告，经各代表团审议后，会议可以对工作报告作出决议。
事后授权分支核对
-/
def check_39dd36ea59f5_28 : Rule := ⟨"省人民代表大会每年举行会议的时候，常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出工作报告，经各代表团审议后", .after, "会议", .permission, "对工作报告作出决议"⟩
theorem rule_39dd36ea59f5_28 (e : Evidence) :
    favorable (review check_39dd36ea59f5_28 e) ↔ supported check_39dd36ea59f5_28 e :=
  review_iff check_39dd36ea59f5_28 e
example : tests check_39dd36ea59f5_28 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十八条（节选）　省人民代表大会闭会期间，省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长缺位的，常务委员会可以分别在副省长、省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长中决定代理人选。
条件授权分支核对
-/
def check_39dd36ea59f5_38 : Rule := ⟨"省人民代表大会闭会期间，省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长缺位的", .caseFact, "常务委员会", .permission, "分别在副省长、省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长中决定代理人选"⟩
theorem rule_39dd36ea59f5_38 (e : Evidence) :
    favorable (review check_39dd36ea59f5_38 e) ↔ supported check_39dd36ea59f5_38 e :=
  review_iff check_39dd36ea59f5_38 e
example : tests check_39dd36ea59f5_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十七条（节选）　人民调解委员会进行调解前，应当了解纠纷事实和双方当事人的要求及理由，调查核实有关情况，做好调解准备工作。
事前履责分支核对
-/
def check_5f75d21c9deb_27 : Rule := ⟨"人民调解委员会进行调解前", .before, "", .duty, "了解纠纷事实和双方当事人的要求及理由，调查核实有关情况，做好调解准备工作"⟩
theorem rule_5f75d21c9deb_27 (e : Evidence) :
    favorable (review check_5f75d21c9deb_27 e) ↔ supported check_5f75d21c9deb_27 e :=
  review_iff check_5f75d21c9deb_27 e
example : tests check_5f75d21c9deb_27 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十条（节选）　有事实证明调解协议违法或者显失公平的，人民调解委员会应当在征得双方当事人同意后重新调解，纠正错误，达成新的调解协议；
条件履责分支核对
-/
def check_5f75d21c9deb_40 : Rule := ⟨"有事实证明调解协议违法或者显失公平的", .caseFact, "人民调解委员会", .duty, "在征得双方当事人同意后重新调解，纠正错误，达成新的调解协议"⟩
theorem rule_5f75d21c9deb_40 (e : Evidence) :
    favorable (review check_5f75d21c9deb_40 e) ↔ supported check_5f75d21c9deb_40 e :=
  review_iff check_5f75d21c9deb_40 e
example : tests check_5f75d21c9deb_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第三十七条（节选）　申请劳动仲裁或者提起诉讼的，工会应当依法给予职工方支持和帮助。
条件履责分支核对
-/
def check_99a20e2e8c05_37 : Rule := ⟨"申请劳动仲裁或者提起诉讼的", .caseFact, "工会", .duty, "依法给予职工方支持和帮助"⟩
theorem rule_99a20e2e8c05_37 (e : Evidence) :
    favorable (review check_99a20e2e8c05_37 e) ↔ supported check_99a20e2e8c05_37 e :=
  review_iff check_99a20e2e8c05_37 e
example : tests check_99a20e2e8c05_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十六条（节选）　〔选评条件〕县级以上人民政府及其行政主管部门，在授予企业或者企业经营者涉及生产经营管理荣誉称号时，应当将企业实行民主管理情况作为评选依据。
当时履责分支核对
-/
def check_e69b71c6de7d_36 : Rule := ⟨"〔选评条件〕县级以上人民政府及其行政主管部门，在授予企业或者企业经营者涉及生产经营管理荣誉称号时", .atEvent, "", .duty, "将企业实行民主管理情况作为评选依据"⟩
theorem rule_e69b71c6de7d_36 (e : Evidence) :
    favorable (review check_e69b71c6de7d_36 e) ↔ supported check_e69b71c6de7d_36 e :=
  review_iff check_e69b71c6de7d_36 e
example : tests check_e69b71c6de7d_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第四十条（节选）　职务科技成果转化后，科技成果完成单位应当按照规定或者与科技人员的约定，对完成、转化科技成果做出重要贡献的人员给予奖励和报酬。
事后履责分支核对
-/
def check_5ca6a00e416d_40 : Rule := ⟨"职务科技成果转化后", .after, "科技成果完成单位", .duty, "按照规定或者与科技人员的约定，对完成、转化科技成果做出重要贡献的人员给予奖励和报酬"⟩
theorem rule_5ca6a00e416d_40 (e : Evidence) :
    favorable (review check_5ca6a00e416d_40 e) ↔ supported check_5ca6a00e416d_40 e :=
  review_iff check_5ca6a00e416d_40 e
example : tests check_5ca6a00e416d_40 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第四十四条（节选）　科技成果完成单位或者个人以科技成果作价投资获得股权的，可以按照国家有关规定，在投资入股当期暂不纳税，递延至股权转让时缴纳所得税。
条件授权分支核对
-/
def check_5ca6a00e416d_44 : Rule := ⟨"科技成果完成单位或者个人以科技成果作价投资获得股权的", .caseFact, "", .permission, "按照国家有关规定，在投资入股当期暂不纳税，递延至股权转让时缴纳所得税"⟩
theorem rule_5ca6a00e416d_44 (e : Evidence) :
    favorable (review check_5ca6a00e416d_44 e) ↔ supported check_5ca6a00e416d_44 e :=
  review_iff check_5ca6a00e416d_44 e
example : tests check_5ca6a00e416d_44 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十八条（节选）　个人查询本人信用信息的，应当出具本人有效身份证，在公共信用信息工作机构查询。
条件履责分支核对
-/
def check_dc5012fa6e24_28 : Rule := ⟨"个人查询本人信用信息的", .caseFact, "", .duty, "出具本人有效身份证，在公共信用信息工作机构查询"⟩
theorem rule_dc5012fa6e24_28 (e : Evidence) :
    favorable (review check_dc5012fa6e24_28 e) ↔ supported check_dc5012fa6e24_28 e :=
  review_iff check_dc5012fa6e24_28 e
example : tests check_dc5012fa6e24_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第十六条（节选）　因城乡建设确需拆除公共文化设施，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_4856bd18d1e6_16 : Rule := ⟨"因城乡建设确需拆除公共文化设施，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_4856bd18d1e6_16 (e : Evidence) :
    favorable (review check_4856bd18d1e6_16 e) ↔ supported check_4856bd18d1e6_16 e :=
  review_iff check_4856bd18d1e6_16 e
example : tests check_4856bd18d1e6_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第十四条（节选）　规划铁路、水利、电力、通讯、油气管线等各类设施时，需要上跨、下穿、并行于既有或者规划公路的，应当征求交通运输主管部门的意见，保证既有公路的安全畅通和规划的相互协调。
条件履责分支核对
-/
def check_d932bb9df816_14 : Rule := ⟨"规划铁路、水利、电力、通讯、油气管线等各类设施时，需要上跨、下穿、并行于既有或者规划公路的", .caseFact, "", .duty, "征求交通运输主管部门的意见，保证既有公路的安全畅通和规划的相互协调"⟩
theorem rule_d932bb9df816_14 (e : Evidence) :
    favorable (review check_d932bb9df816_14 e) ↔ supported check_d932bb9df816_14 e :=
  review_iff check_d932bb9df816_14 e
example : tests check_d932bb9df816_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第九条（节选）　交通运输行政执法人员依法在公路、公路用地、公路建筑控制区、车辆停放场所、车辆所属单位进行监督检查时，有关单位和个人应当予以配合，接受检查。
当时履责分支核对
-/
def check_ac112346eb59_9 : Rule := ⟨"交通运输行政执法人员依法在公路、公路用地、公路建筑控制区、车辆停放场所、车辆所属单位进行监督检查时", .atEvent, "有关单位和个人", .duty, "予以配合，接受检查"⟩
theorem rule_ac112346eb59_9 (e : Evidence) :
    favorable (review check_ac112346eb59_9 e) ↔ supported check_ac112346eb59_9 e :=
  review_iff check_ac112346eb59_9 e
example : tests check_ac112346eb59_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第十七条（节选）　经批准在公路、公路用地和公路附属设施范围内埋设、架设管线、电缆和设置非公路标志牌的，建设单位应当与公路管理机构签订协议，约定双方的权利义务。
条件履责分支核对
-/
def check_ac112346eb59_17 : Rule := ⟨"经批准在公路、公路用地和公路附属设施范围内埋设、架设管线、电缆和设置非公路标志牌的", .caseFact, "建设单位", .duty, "与公路管理机构签订协议，约定双方的权利义务"⟩
theorem rule_ac112346eb59_17 (e : Evidence) :
    favorable (review check_ac112346eb59_17 e) ↔ supported check_ac112346eb59_17 e :=
  review_iff check_ac112346eb59_17 e
example : tests check_ac112346eb59_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第十八条（节选）　交通运输主管部门依照本条例第十六条规定审批有关事项，影响收费公路经营的，应当事先征求收费公路经营管理者的意见。
条件履责分支核对
-/
def check_ac112346eb59_18 : Rule := ⟨"交通运输主管部门依照本条例第十六条规定审批有关事项，影响收费公路经营的", .caseFact, "", .duty, "事先征求收费公路经营管理者的意见"⟩
theorem rule_ac112346eb59_18 (e : Evidence) :
    favorable (review check_ac112346eb59_18 e) ↔ supported check_ac112346eb59_18 e :=
  review_iff check_ac112346eb59_18 e
example : tests check_ac112346eb59_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二十条（节选）　经营期满后要求继续经营的，应当依照本条例规定执行。
条件履责分支核对
-/
def check_10a1aa0ae19d_20 : Rule := ⟨"经营期满后要求继续经营的", .caseFact, "", .duty, "依照本条例规定执行"⟩
theorem rule_10a1aa0ae19d_20 (e : Evidence) :
    favorable (review check_10a1aa0ae19d_20 e) ↔ supported check_10a1aa0ae19d_20 e :=
  review_iff check_10a1aa0ae19d_20 e
example : tests check_10a1aa0ae19d_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十条（节选）　华阴市人民政府编制本级国土空间总体规划和批准城镇开发边界内详细规划、村庄规划（含通则式规划管理规定），涉及华山风景名胜区及其外围保护地带内的，应当衔接华山风景名胜区规划，并书面征求华山风景名胜区管理机构的意见。
条件履责分支核对
-/
def check_c4b4f35d218b_10 : Rule := ⟨"华阴市人民政府编制本级国土空间总体规划和批准城镇开发边界内详细规划、村庄规划（含通则式规划管理规定），涉及华山风景名胜区及其外围保护地带内的", .caseFact, "", .duty, "衔接华山风景名胜区规划，并书面征求华山风景名胜区管理机构的意见"⟩
theorem rule_c4b4f35d218b_10 (e : Evidence) :
    favorable (review check_c4b4f35d218b_10 e) ↔ supported check_c4b4f35d218b_10 e :=
  review_iff check_c4b4f35d218b_10 e
example : tests check_c4b4f35d218b_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第十六条（节选）　规范性文件存在涉及其他机关备案审查职责范围的共性问题的，备案审查机构可以与其他机关备案审查机构开展联合调研或者联合审查，共同研究提出审查意见和建议。
条件授权分支核对
-/
def check_94ecc577ad9b_16 : Rule := ⟨"规范性文件存在涉及其他机关备案审查职责范围的共性问题的", .caseFact, "备案审查机构", .permission, "与其他机关备案审查机构开展联合调研或者联合审查，共同研究提出审查意见和建议"⟩
theorem rule_94ecc577ad9b_16 (e : Evidence) :
    favorable (review check_94ecc577ad9b_16 e) ↔ supported check_94ecc577ad9b_16 e :=
  review_iff check_94ecc577ad9b_16 e
example : tests check_94ecc577ad9b_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第十七条（节选）　对规范性文件进行审查，发现可能与宪法相抵触或者存在合宪性问题的，应当逐级向全国人民代表大会常务委员会报告。
条件履责分支核对
-/
def check_94ecc577ad9b_17 : Rule := ⟨"对规范性文件进行审查，发现可能与宪法相抵触或者存在合宪性问题的", .caseFact, "", .duty, "逐级向全国人民代表大会常务委员会报告"⟩
theorem rule_94ecc577ad9b_17 (e : Evidence) :
    favorable (review check_94ecc577ad9b_17 e) ↔ supported check_94ecc577ad9b_17 e :=
  review_iff check_94ecc577ad9b_17 e
example : tests check_94ecc577ad9b_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第十八条（节选）　对规范性文件进行审查，发现与党中央的重大决策部署或者与国家的重大改革方向不相符的，应当提出意见。
条件履责分支核对
-/
def check_94ecc577ad9b_18 : Rule := ⟨"对规范性文件进行审查，发现与党中央的重大决策部署或者与国家的重大改革方向不相符的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_94ecc577ad9b_18 (e : Evidence) :
    favorable (review check_94ecc577ad9b_18 e) ↔ supported check_94ecc577ad9b_18 e :=
  review_iff check_94ecc577ad9b_18 e
example : tests check_94ecc577ad9b_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二十四条（节选）　国家建设项目依法进行招标的，招标人可以在招标文件中载明投标人响应工程结算以审计结果作为工程价款结算依据的要求。
条件授权分支核对
-/
def check_17f1625481ff_24 : Rule := ⟨"国家建设项目依法进行招标的", .caseFact, "招标人", .permission, "在招标文件中载明投标人响应工程结算以审计结果作为工程价款结算依据的要求"⟩
theorem rule_17f1625481ff_24 (e : Evidence) :
    favorable (review check_17f1625481ff_24 e) ↔ supported check_17f1625481ff_24 e :=
  review_iff check_17f1625481ff_24 e
example : tests check_17f1625481ff_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第三十三条（节选）　法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和省人民代表大会代表等方面的意见。
条件履责分支核对
-/
def check_83bf6fcfef56_33 : Rule := ⟨"法规案有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和省人民代表大会代表等方面的意见"⟩
theorem rule_83bf6fcfef56_33 (e : Evidence) :
    favorable (review check_83bf6fcfef56_33 e) ↔ supported check_83bf6fcfef56_33 e :=
  review_iff check_83bf6fcfef56_33 e
example : tests check_83bf6fcfef56_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三十四条（节选）　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位应当向建设项目所在地设区的市、县（市）城乡规划主管部门申请建设用地规划许可证。
事后履责分支核对
-/
def check_ec7ce2025d74_34 : Rule := ⟨"在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后", .after, "建设单位", .duty, "向建设项目所在地设区的市、县（市）城乡规划主管部门申请建设用地规划许可证"⟩
theorem rule_ec7ce2025d74_34 (e : Evidence) :
    favorable (review check_ec7ce2025d74_34 e) ↔ supported check_ec7ce2025d74_34 e :=
  review_iff check_ec7ce2025d74_34 e
example : tests check_ec7ce2025d74_34 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十七条（节选）　地下管线工程覆土前，建设单位应当委托具备相应资质的工程测量单位进行竣工测量，形成准确的竣工测量数据文件和管线工程测量图。
事前履责分支核对
-/
def check_9243aba48f93_17 : Rule := ⟨"地下管线工程覆土前", .before, "建设单位", .duty, "委托具备相应资质的工程测量单位进行竣工测量，形成准确的竣工测量数据文件和管线工程测量图"⟩
theorem rule_9243aba48f93_17 (e : Evidence) :
    favorable (review check_9243aba48f93_17 e) ↔ supported check_9243aba48f93_17 e :=
  review_iff check_9243aba48f93_17 e
example : tests check_9243aba48f93_17 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十四条（节选）　以出让方式取得土地使用权的，转让房地产时，应当符合《中华人民共和国城市房地产管理法》第三十九条规定的条件。
当时履责分支核对
-/
def check_08a127f5685d_14 : Rule := ⟨"以出让方式取得土地使用权的，转让房地产时", .atEvent, "", .duty, "符合《中华人民共和国城市房地产管理法》第三十九条规定的条件"⟩
theorem rule_08a127f5685d_14 (e : Evidence) :
    favorable (review check_08a127f5685d_14 e) ↔ supported check_08a127f5685d_14 e :=
  review_iff check_08a127f5685d_14 e
example : tests check_08a127f5685d_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第三十一条（节选）　城市管理综合执法主管部门在城市管理综合执法活动中，需要有关行政主管部门协助的，有关行政主管部门应当予以协助。
条件履责分支核对
-/
def check_472d861e4bd9_31 : Rule := ⟨"城市管理综合执法主管部门在城市管理综合执法活动中，需要有关行政主管部门协助的", .caseFact, "有关行政主管部门", .duty, "予以协助"⟩
theorem rule_472d861e4bd9_31 (e : Evidence) :
    favorable (review check_472d861e4bd9_31 e) ↔ supported check_472d861e4bd9_31 e :=
  review_iff check_472d861e4bd9_31 e
example : tests check_472d861e4bd9_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十一条（节选）　省、设区的市人民政府及其有关部门，在组织编制工业、农业、林业、能源、水利、交通、城市和产业园区建设、旅游、自然资源开发的有关专项规划过程中，应当综合考虑规划实施对大气环境可能造成的影响，依法进行生态环境影响评价。
期间履责分支核对
-/
def check_580eaeaf8397_11 : Rule := ⟨"省、设区的市人民政府及其有关部门，在组织编制工业、农业、林业、能源、水利、交通、城市和产业园区建设、旅游、自然资源开发的有关专项规划过程中", .during, "", .duty, "综合考虑规划实施对大气环境可能造成的影响，依法进行生态环境影响评价"⟩
theorem rule_580eaeaf8397_11 (e : Evidence) :
    favorable (review check_580eaeaf8397_11 e) ↔ supported check_580eaeaf8397_11 e :=
  review_iff check_580eaeaf8397_11 e
example : tests check_580eaeaf8397_11 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第二十一条（节选）　国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的，县级以上人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_221747cf4789_21 : Rule := ⟨"国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "县级以上人民政府", .duty, "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_221747cf4789_21 (e : Evidence) :
    favorable (review check_221747cf4789_21 e) ↔ supported check_221747cf4789_21 e :=
  review_iff check_221747cf4789_21 e
example : tests check_221747cf4789_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十一条（节选）　如遇票数相等，不能确定当选人时，应当就票数相等的候选人重新投票。
当时履责分支核对
-/
def check_2d59d7ef1b29_11 : Rule := ⟨"如遇票数相等，不能确定当选人时", .atEvent, "", .duty, "就票数相等的候选人重新投票"⟩
theorem rule_2d59d7ef1b29_11 (e : Evidence) :
    favorable (review check_2d59d7ef1b29_11 e) ↔ supported check_2d59d7ef1b29_11 e :=
  review_iff check_2d59d7ef1b29_11 e
example : tests check_2d59d7ef1b29_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十六条（节选）　未成年人的父母或者其他监护人依法委托他人代为照护未成年人的，应当综合考虑被委托人的道德品质、身心健康状况等，并定期了解未成年人学习、生活情况和心理状况，与被委托人共同履行家庭教育责任。
条件履责分支核对
-/
def check_46d9e6c60d7d_16 : Rule := ⟨"未成年人的父母或者其他监护人依法委托他人代为照护未成年人的", .caseFact, "", .duty, "综合考虑被委托人的道德品质、身心健康状况等，并定期了解未成年人学习、生活情况和心理状况，与被委托人共同履行家庭教育责任"⟩
theorem rule_46d9e6c60d7d_16 (e : Evidence) :
    favorable (review check_46d9e6c60d7d_16 e) ↔ supported check_46d9e6c60d7d_16 e :=
  review_iff check_46d9e6c60d7d_16 e
example : tests check_46d9e6c60d7d_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第二十三条（节选）　中小学校、中等职业学校、幼儿园、托管机构等发现未成年人有心理或者行为异常的，应当进行疏导、及时告知未成年人的父母或者其他监护人，并协助其对未成年人实施家庭教育。
条件履责分支核对
-/
def check_46d9e6c60d7d_23 : Rule := ⟨"中小学校、中等职业学校、幼儿园、托管机构等发现未成年人有心理或者行为异常的", .caseFact, "", .duty, "进行疏导、及时告知未成年人的父母或者其他监护人，并协助其对未成年人实施家庭教育"⟩
theorem rule_46d9e6c60d7d_23 (e : Evidence) :
    favorable (review check_46d9e6c60d7d_23 e) ↔ supported check_46d9e6c60d7d_23 e :=
  review_iff check_46d9e6c60d7d_23 e
example : tests check_46d9e6c60d7d_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十七条（节选）　工会发现企业、事业单位、社会组织违反劳动法律、法规，侵害职工合法权益的，可以依照《陕西省工会劳动法律监督条例》和有关法律、法规规定，提请同级人民政府及有关部门处理。
条件授权分支核对
-/
def check_1e5dcf0eaa52_27 : Rule := ⟨"工会发现企业、事业单位、社会组织违反劳动法律、法规，侵害职工合法权益的", .caseFact, "", .permission, "依照《陕西省工会劳动法律监督条例》和有关法律、法规规定，提请同级人民政府及有关部门处理"⟩
theorem rule_1e5dcf0eaa52_27 (e : Evidence) :
    favorable (review check_1e5dcf0eaa52_27 e) ↔ supported check_1e5dcf0eaa52_27 e :=
  review_iff check_1e5dcf0eaa52_27 e
example : tests check_1e5dcf0eaa52_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第三十九条（节选）　慈善服务开展宣传报道，涉及具体受益人、志愿者的，应当尊重当事人的个人意愿。
条件履责分支核对
-/
def check_ede803ddb212_39 : Rule := ⟨"慈善服务开展宣传报道，涉及具体受益人、志愿者的", .caseFact, "", .duty, "尊重当事人的个人意愿"⟩
theorem rule_ede803ddb212_39 (e : Evidence) :
    favorable (review check_ede803ddb212_39 e) ↔ supported check_ede803ddb212_39 e :=
  review_iff check_ede803ddb212_39 e
example : tests check_ede803ddb212_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第三十九条（节选）　招标项目的投标人少于三个的，招标人应当重新招标，同时通知已提交投标文件的投标人，并原封退回投标文件。
条件履责分支核对
-/
def check_cea0dbc5abea_39 : Rule := ⟨"招标项目的投标人少于三个的", .caseFact, "招标人", .duty, "重新招标，同时通知已提交投标文件的投标人，并原封退回投标文件"⟩
theorem rule_cea0dbc5abea_39 (e : Evidence) :
    favorable (review check_cea0dbc5abea_39 e) ↔ supported check_cea0dbc5abea_39 e :=
  review_iff check_cea0dbc5abea_39 e
example : tests check_cea0dbc5abea_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第十二条（节选）　从本办法实施之日起，五年内仍未具备合格学历或者未通过国家教师资格考试的，应当调离教学岗位或者辞退。
条件履责分支核对
-/
def check_e0bc554e1d1d_12 : Rule := ⟨"从本办法实施之日起，五年内仍未具备合格学历或者未通过国家教师资格考试的", .caseFact, "", .duty, "调离教学岗位或者辞退"⟩
theorem rule_e0bc554e1d1d_12 (e : Evidence) :
    favorable (review check_e0bc554e1d1d_12 e) ↔ supported check_e0bc554e1d1d_12 e :=
  review_iff check_e0bc554e1d1d_12 e
example : tests check_e0bc554e1d1d_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第五十四条（节选）　老年人维护合法权益有困难的，其所在的乡（镇）人民政府、街道办事处和社区以及居民委员会、村民委员会应当提供帮助。
条件履责分支核对
-/
def check_d8db80da7842_54 : Rule := ⟨"老年人维护合法权益有困难的", .caseFact, "其所在的乡（镇）人民政府、街道办事处和社区以及居民委员会、村民委员会", .duty, "提供帮助"⟩
theorem rule_d8db80da7842_54 (e : Evidence) :
    favorable (review check_d8db80da7842_54 e) ↔ supported check_d8db80da7842_54 e :=
  review_iff check_d8db80da7842_54 e
example : tests check_d8db80da7842_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十六条（节选）　机动车行经有积水、泥泞、碎石或者易产生扬尘的道路，遇有行人或者非机动车时，应当减速慢行或者避让。
当时履责分支核对
-/
def check_d4eb0b0ee6bd_46 : Rule := ⟨"机动车行经有积水、泥泞、碎石或者易产生扬尘的道路，遇有行人或者非机动车时", .atEvent, "", .duty, "减速慢行或者避让"⟩
theorem rule_d4eb0b0ee6bd_46 (e : Evidence) :
    favorable (review check_d4eb0b0ee6bd_46 e) ↔ supported check_d4eb0b0ee6bd_46 e :=
  review_iff check_d4eb0b0ee6bd_46 e
example : tests check_d4eb0b0ee6bd_46 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第二十二条（节选）　延安革命旧址的保护范围和建设控制地带内已有的建筑物、构筑物与延安革命旧址环境风貌不协调的，延安市人民政府应当作出方案，依法进行改造或者拆除。
条件履责分支核对
-/
def check_d3a5f625d69f_22 : Rule := ⟨"延安革命旧址的保护范围和建设控制地带内已有的建筑物、构筑物与延安革命旧址环境风貌不协调的", .caseFact, "延安市人民政府", .duty, "作出方案，依法进行改造或者拆除"⟩
theorem rule_d3a5f625d69f_22 (e : Evidence) :
    favorable (review check_d3a5f625d69f_22 e) ↔ supported check_d3a5f625d69f_22 e :=
  review_iff check_d3a5f625d69f_22 e
example : tests check_d3a5f625d69f_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十四条（节选）　建设工程在规定的保修期内出现质量问题时，承包单位必须承担保修责任，保修费用和实际损失由责任方承担。
当时履责分支核对
-/
def check_7e62a9b07b49_34 : Rule := ⟨"建设工程在规定的保修期内出现质量问题时", .atEvent, "承包单位", .duty, "承担保修责任，保修费用和实际损失由责任方承担"⟩
theorem rule_7e62a9b07b49_34 (e : Evidence) :
    favorable (review check_7e62a9b07b49_34 e) ↔ supported check_7e62a9b07b49_34 e :=
  review_iff check_7e62a9b07b49_34 e
example : tests check_7e62a9b07b49_34 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二十一条（节选）　县级以上人民政府征兵办公室根据需要组织对体格检查合格的应征公民进行抽查，抽查人数不少于征兵任务数的三分之一，发现不合格比例较高的，应当全部进行复查。
条件履责分支核对
-/
def check_bdb3d05b3392_21 : Rule := ⟨"县级以上人民政府征兵办公室根据需要组织对体格检查合格的应征公民进行抽查，抽查人数不少于征兵任务数的三分之一，发现不合格比例较高的", .caseFact, "", .duty, "全部进行复查"⟩
theorem rule_bdb3d05b3392_21 (e : Evidence) :
    favorable (review check_bdb3d05b3392_21 e) ↔ supported check_bdb3d05b3392_21 e :=
  review_iff check_bdb3d05b3392_21 e
example : tests check_bdb3d05b3392_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第十九条（节选）　律师事务所分立、合并，需要对原律师事务所进行变更或者注销原律师事务所、设立新的律师事务所的，应当提交分立协议或者合并协议等申请材料，按照法定设立程序或者终止程序办理。
条件履责分支核对
-/
def check_90dd1051502b_19 : Rule := ⟨"律师事务所分立、合并，需要对原律师事务所进行变更或者注销原律师事务所、设立新的律师事务所的", .caseFact, "", .duty, "提交分立协议或者合并协议等申请材料，按照法定设立程序或者终止程序办理"⟩
theorem rule_90dd1051502b_19 (e : Evidence) :
    favorable (review check_90dd1051502b_19 e) ↔ supported check_90dd1051502b_19 e :=
  review_iff check_90dd1051502b_19 e
example : tests check_90dd1051502b_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第四十二条（节选）　利用余热、余压、煤层气、沼气以及煤矸石、煤泥、垃圾等低热值燃料发电或者热电联产项目，符合并网调度条件的，电网企业应当与综合利用资源发电企业签订并网协议，全额收购并网发电项目的上网电量。
条件履责分支核对
-/
def check_3d8e0b707c23_42 : Rule := ⟨"利用余热、余压、煤层气、沼气以及煤矸石、煤泥、垃圾等低热值燃料发电或者热电联产项目，符合并网调度条件的", .caseFact, "电网企业", .duty, "与综合利用资源发电企业签订并网协议，全额收购并网发电项目的上网电量"⟩
theorem rule_3d8e0b707c23_42 (e : Evidence) :
    favorable (review check_3d8e0b707c23_42 e) ↔ supported check_3d8e0b707c23_42 e :=
  review_iff check_3d8e0b707c23_42 e
example : tests check_3d8e0b707c23_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十条（节选）　依法取得旅行社业务经营许可证，通过网络经营旅行社业务的，应当在其网站主页的显著位置标明旅行社名称、法定代表人、许可证编号、业务经营范围和经营地址等业务经营许可证信息。
条件履责分支核对
-/
def check_115f71d614de_40 : Rule := ⟨"依法取得旅行社业务经营许可证，通过网络经营旅行社业务的", .caseFact, "", .duty, "在其网站主页的显著位置标明旅行社名称、法定代表人、许可证编号、业务经营范围和经营地址等业务经营许可证信息"⟩
theorem rule_115f71d614de_40 (e : Evidence) :
    favorable (review check_115f71d614de_40 e) ↔ supported check_115f71d614de_40 e :=
  review_iff check_115f71d614de_40 e
example : tests check_115f71d614de_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第三十八条（节选）　〔村委会成员补选〕村民委员会成员出现缺额时，应当及时补选，补选按照本办法规定的选举程序进行。
当时履责分支核对
-/
def check_9aa1d2537adf_38 : Rule := ⟨"〔村委会成员补选〕村民委员会成员出现缺额时", .atEvent, "", .duty, "及时补选，补选按照本办法规定的选举程序进行"⟩
theorem rule_9aa1d2537adf_38 (e : Evidence) :
    favorable (review check_9aa1d2537adf_38 e) ↔ supported check_9aa1d2537adf_38 e :=
  review_iff check_9aa1d2537adf_38 e
example : tests check_9aa1d2537adf_38 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第三十九条（节选）　〔职务变动备案〕因罢免、辞职、补选或者其他原因，村民委员会成员职务变动的，应当报乡镇人民政府和县级人民政府民政部门备案。
条件履责分支核对
-/
def check_9aa1d2537adf_39 : Rule := ⟨"〔职务变动备案〕因罢免、辞职、补选或者其他原因，村民委员会成员职务变动的", .caseFact, "", .duty, "报乡镇人民政府和县级人民政府民政部门备案"⟩
theorem rule_9aa1d2537adf_39 (e : Evidence) :
    favorable (review check_9aa1d2537adf_39 e) ↔ supported check_9aa1d2537adf_39 e :=
  review_iff check_9aa1d2537adf_39 e
example : tests check_9aa1d2537adf_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第七条（节选）　森林公园与风景名胜区、自然保护区、地质公园重合或者交叉的，县级以上人民政府应当整合管理组织，实施统一经营管理。
条件履责分支核对
-/
def check_47c4715ba7f8_7 : Rule := ⟨"森林公园与风景名胜区、自然保护区、地质公园重合或者交叉的", .caseFact, "县级以上人民政府", .duty, "整合管理组织，实施统一经营管理"⟩
theorem rule_47c4715ba7f8_7 (e : Evidence) :
    favorable (review check_47c4715ba7f8_7 e) ↔ supported check_47c4715ba7f8_7 e :=
  review_iff check_47c4715ba7f8_7 e
example : tests check_47c4715ba7f8_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第八条（节选）　两个以上的社会组织或者个人举办民办学校的，应当签订联合办学协议，明确出资方式、出资比例和权利义务。
条件履责分支核对
-/
def check_87562f6119c7_8 : Rule := ⟨"两个以上的社会组织或者个人举办民办学校的", .caseFact, "", .duty, "签订联合办学协议，明确出资方式、出资比例和权利义务"⟩
theorem rule_87562f6119c7_8 (e : Evidence) :
    favorable (review check_87562f6119c7_8 e) ↔ supported check_87562f6119c7_8 e :=
  review_iff check_87562f6119c7_8 e
example : tests check_87562f6119c7_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第四十一条（节选）　气象灾害发生后，县级以上气象主管机构应当组织有关气象台站利用移动监测设备开展灾情监测和评估，适时调整预警级别或者解除预警，及时向本级人民政府及其有关部门报告灾害性天气实况、发生发展趋势和评估结果。
事后履责分支核对
-/
def check_12e4d23439a2_41 : Rule := ⟨"气象灾害发生后", .after, "县级以上气象主管机构", .duty, "组织有关气象台站利用移动监测设备开展灾情监测和评估，适时调整预警级别或者解除预警，及时向本级人民政府及其有关部门报告灾害性天气实况、发生发展趋势和评估结果"⟩
theorem rule_12e4d23439a2_41 (e : Evidence) :
    favorable (review check_12e4d23439a2_41 e) ↔ supported check_12e4d23439a2_41 e :=
  review_iff check_12e4d23439a2_41 e
example : tests check_12e4d23439a2_41 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第三十七条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的，应当缴纳水土保持补偿费；
条件履责分支核对
-/
def check_882d21ad74e2_37 : Rule := ⟨"在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的", .caseFact, "", .duty, "缴纳水土保持补偿费"⟩
theorem rule_882d21ad74e2_37 (e : Evidence) :
    favorable (review check_882d21ad74e2_37 e) ↔ supported check_882d21ad74e2_37 e :=
  review_iff check_882d21ad74e2_37 e
example : tests check_882d21ad74e2_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第二十三条（节选）　船舶登记项目发生变更时，船舶所有人应当持船舶登记的有关证明文件和变更证明文件，到船籍港所在地设区的市级交通运输主管部门办理变更登记。
当时履责分支核对
-/
def check_6a6d80b280cc_23 : Rule := ⟨"船舶登记项目发生变更时", .atEvent, "船舶所有人", .duty, "持船舶登记的有关证明文件和变更证明文件，到船籍港所在地设区的市级交通运输主管部门办理变更登记"⟩
theorem rule_6a6d80b280cc_23 (e : Evidence) :
    favorable (review check_6a6d80b280cc_23 e) ↔ supported check_6a6d80b280cc_23 e :=
  review_iff check_6a6d80b280cc_23 e
example : tests check_6a6d80b280cc_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十九条（节选）　在行政管理、新闻广播、对外交流、教学等对社会公众有影响的活动中，需要使用本省重要地理信息数据的，应当使用依法公布的数据。
条件履责分支核对
-/
def check_089c427b2d2f_39 : Rule := ⟨"在行政管理、新闻广播、对外交流、教学等对社会公众有影响的活动中，需要使用本省重要地理信息数据的", .caseFact, "", .duty, "使用依法公布的数据"⟩
theorem rule_089c427b2d2f_39 (e : Evidence) :
    favorable (review check_089c427b2d2f_39 e) ↔ supported check_089c427b2d2f_39 e :=
  review_iff check_089c427b2d2f_39 e
example : tests check_089c427b2d2f_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十一条（节选）　以预收款方式提供商品或者服务的经营者，暂停营业、歇业或者变更经营场所的，应当提前三十日以电话、短信、电子邮件、公告等形式告知消费者。
条件履责分支核对
-/
def check_79513a30ca8f_31 : Rule := ⟨"以预收款方式提供商品或者服务的经营者，暂停营业、歇业或者变更经营场所的", .caseFact, "", .duty, "提前三十日以电话、短信、电子邮件、公告等形式告知消费者"⟩
theorem rule_79513a30ca8f_31 (e : Evidence) :
    favorable (review check_79513a30ca8f_31 e) ↔ supported check_79513a30ca8f_31 e :=
  review_iff check_79513a30ca8f_31 e
example : tests check_79513a30ca8f_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第六十九条（节选）　消费者在购买、使用商品或者接受服务时，其合法权益受到损害，因原企业分立、合并的，可以向变更后承受其权利义务的企业要求赔偿。
条件授权分支核对
-/
def check_79513a30ca8f_69 : Rule := ⟨"消费者在购买、使用商品或者接受服务时，其合法权益受到损害，因原企业分立、合并的", .caseFact, "", .permission, "向变更后承受其权利义务的企业要求赔偿"⟩
theorem rule_79513a30ca8f_69 (e : Evidence) :
    favorable (review check_79513a30ca8f_69 e) ↔ supported check_79513a30ca8f_69 e :=
  review_iff check_79513a30ca8f_69 e
example : tests check_79513a30ca8f_69 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十三条（节选）　经营者违反本条例规定，侵害消费者合法权益的，应当依法承担民事责任。
条件履责分支核对
-/
def check_79513a30ca8f_73 : Rule := ⟨"经营者违反本条例规定，侵害消费者合法权益的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_79513a30ca8f_73 (e : Evidence) :
    favorable (review check_79513a30ca8f_73 e) ↔ supported check_79513a30ca8f_73 e :=
  review_iff check_79513a30ca8f_73 e
example : tests check_79513a30ca8f_73 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第二十四条（节选）　对渭河流域已建小水电工程，不符合生态保护要求的，县级以上人民政府应当组织分类整改或者采取措施逐步退出。
条件履责分支核对
-/
def check_872bf1468634_24 : Rule := ⟨"对渭河流域已建小水电工程，不符合生态保护要求的", .caseFact, "县级以上人民政府", .duty, "组织分类整改或者采取措施逐步退出"⟩
theorem rule_872bf1468634_24 (e : Evidence) :
    favorable (review check_872bf1468634_24 e) ↔ supported check_872bf1468634_24 e :=
  review_iff check_872bf1468634_24 e
example : tests check_872bf1468634_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二十二条（节选）　建设项目投入生产或者使用前，开发单位应当按照国家规定的标准和程序，对配套建设的污染防治设施进行验收，编制验收报告。
事前履责分支核对
-/
def check_92a292533651_22 : Rule := ⟨"建设项目投入生产或者使用前", .before, "开发单位", .duty, "按照国家规定的标准和程序，对配套建设的污染防治设施进行验收，编制验收报告"⟩
theorem rule_92a292533651_22 (e : Evidence) :
    favorable (review check_92a292533651_22 e) ↔ supported check_92a292533651_22 e :=
  review_iff check_92a292533651_22 e
example : tests check_92a292533651_22 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第三十一条（节选）　被检单位对检验检测数据以及结论有异议的，可以自收到检验报告之日起，十五日内向所在地设区的市或者省特种设备安全监督管理部门申请复检。
条件授权分支核对
-/
def check_0d63188a0bfd_31 : Rule := ⟨"被检单位对检验检测数据以及结论有异议的", .caseFact, "", .permission, "自收到检验报告之日起，十五日内向所在地设区的市或者省特种设备安全监督管理部门申请复检"⟩
theorem rule_0d63188a0bfd_31 (e : Evidence) :
    favorable (review check_0d63188a0bfd_31 e) ↔ supported check_0d63188a0bfd_31 e :=
  review_iff check_0d63188a0bfd_31 e
example : tests check_0d63188a0bfd_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十三条（节选）　县级以上有关部门依法对生活垃圾处理设施、大型转运设施进行项目审核时，应当就项目建设是否符合本行政区域生活垃圾分类和处理设施建设专项规划、设施建设强制性标准等，征求同级环境卫生主管部门意见。
当时履责分支核对
-/
def check_8c4495325ef9_13 : Rule := ⟨"县级以上有关部门依法对生活垃圾处理设施、大型转运设施进行项目审核时", .atEvent, "", .duty, "就项目建设是否符合本行政区域生活垃圾分类和处理设施建设专项规划、设施建设强制性标准等，征求同级环境卫生主管部门意见"⟩
theorem rule_8c4495325ef9_13 (e : Evidence) :
    favorable (review check_8c4495325ef9_13 e) ↔ supported check_8c4495325ef9_13 e :=
  review_iff check_8c4495325ef9_13 e
example : tests check_8c4495325ef9_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第三十四条（节选）　获得取水权的取用水户，通过调整产品和产业结构、改革工艺、节水等措施节约水资源的，可以按照国家或者本省有关规定有偿转让相应取水权。
条件授权分支核对
-/
def check_d0ebfe740a93_34 : Rule := ⟨"获得取水权的取用水户，通过调整产品和产业结构、改革工艺、节水等措施节约水资源的", .caseFact, "", .permission, "按照国家或者本省有关规定有偿转让相应取水权"⟩
theorem rule_d0ebfe740a93_34 (e : Evidence) :
    favorable (review check_d0ebfe740a93_34 e) ↔ supported check_d0ebfe740a93_34 e :=
  review_iff check_d0ebfe740a93_34 e
example : tests check_d0ebfe740a93_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第八条（节选）　无本条例第五条规定的行政事业性收费依据，因行政管理或者提供特定公共服务需要收费的，收费单位应当按照规定程序向财政部门、价格主管部门提出申请。
条件履责分支核对
-/
def check_3a6329e2eed0_8 : Rule := ⟨"无本条例第五条规定的行政事业性收费依据，因行政管理或者提供特定公共服务需要收费的", .caseFact, "收费单位", .duty, "按照规定程序向财政部门、价格主管部门提出申请"⟩
theorem rule_3a6329e2eed0_8 (e : Evidence) :
    favorable (review check_3a6329e2eed0_8 e) ↔ supported check_3a6329e2eed0_8 e :=
  review_iff check_3a6329e2eed0_8 e
example : tests check_3a6329e2eed0_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第二十条（节选）　行政执法监督机关开展行政执法监督工作时，发现行政执法人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪以及其他违法违纪问题线索的，应当依法移送监察机关或者有关机关处理；
条件履责分支核对
-/
def check_7a14496b584e_20 : Rule := ⟨"行政执法监督机关开展行政执法监督工作时，发现行政执法人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪以及其他违法违纪问题线索的", .caseFact, "", .duty, "依法移送监察机关或者有关机关处理"⟩
theorem rule_7a14496b584e_20 (e : Evidence) :
    favorable (review check_7a14496b584e_20 e) ↔ supported check_7a14496b584e_20 e :=
  review_iff check_7a14496b584e_20 e
example : tests check_7a14496b584e_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第九条（节选）　财政部门、地方税务部门和其他预算执行部门，在接受审计时，必须按照审计部门的要求，及时、真实、完整地提供审计资料。
当时履责分支核对
-/
def check_e77297139ef6_9 : Rule := ⟨"财政部门、地方税务部门和其他预算执行部门，在接受审计时", .atEvent, "", .duty, "按照审计部门的要求，及时、真实、完整地提供审计资料"⟩
theorem rule_e77297139ef6_9 (e : Evidence) :
    favorable (review check_e77297139ef6_9 e) ↔ supported check_e77297139ef6_9 e :=
  review_iff check_e77297139ef6_9 e
example : tests check_e77297139ef6_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十四条（节选）　因城市改造需要拆迁邮政营业场所或者邮件处理和储运场所的，建设单位按照不少于原有面积在原址新建或者就近重建，不能在原址新建或者就近重建的，当地政府应当提供合理场所或者划拨土地重建。
条件履责分支核对
-/
def check_1dd78c77459d_14 : Rule := ⟨"因城市改造需要拆迁邮政营业场所或者邮件处理和储运场所的，建设单位按照不少于原有面积在原址新建或者就近重建，不能在原址新建或者就近重建的", .caseFact, "当地政府", .duty, "提供合理场所或者划拨土地重建"⟩
theorem rule_1dd78c77459d_14 (e : Evidence) :
    favorable (review check_1dd78c77459d_14 e) ↔ supported check_1dd78c77459d_14 e :=
  review_iff check_1dd78c77459d_14 e
example : tests check_1dd78c77459d_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十一条（节选）　快递企业终止经营快递业务的，应当交回快递业务经营许可证，办理注销手续。
条件履责分支核对
-/
def check_1dd78c77459d_41 : Rule := ⟨"快递企业终止经营快递业务的", .caseFact, "", .duty, "交回快递业务经营许可证，办理注销手续"⟩
theorem rule_1dd78c77459d_41 (e : Evidence) :
    favorable (review check_1dd78c77459d_41 e) ↔ supported check_1dd78c77459d_41 e :=
  review_iff check_1dd78c77459d_41 e
example : tests check_1dd78c77459d_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文节选
第五条（节选）　对经劝导或者警告后仍拒绝转移的，或者在紧急情况解除前，擅自返回撤出区域或者其他危险区域的，乡（镇）人民政府、街道办事处应当采取必要措施，保障人员安全撤离危险区域。
条件履责分支核对
-/
def check_566e97c064b0_5 : Rule := ⟨"对经劝导或者警告后仍拒绝转移的，或者在紧急情况解除前，擅自返回撤出区域或者其他危险区域的", .caseFact, "乡（镇）人民政府、街道办事处", .duty, "采取必要措施，保障人员安全撤离危险区域"⟩
theorem rule_566e97c064b0_5 (e : Evidence) :
    favorable (review check_566e97c064b0_5 e) ↔ supported check_566e97c064b0_5 e :=
  review_iff check_566e97c064b0_5 e
example : tests check_566e97c064b0_5 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第五十七条（节选）　地震灾害发生后，所在地县级以上人民政府应当按照国家规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作；
事后履责分支核对
-/
def check_0e4ea36d8450_57 : Rule := ⟨"地震灾害发生后", .after, "所在地县级以上人民政府", .duty, "按照国家规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作"⟩
theorem rule_0e4ea36d8450_57 (e : Evidence) :
    favorable (review check_0e4ea36d8450_57 e) ↔ supported check_0e4ea36d8450_57 e :=
  review_iff check_0e4ea36d8450_57 e
example : tests check_0e4ea36d8450_57 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第六十四条（节选）　特别重大地震灾害发生后，省人民政府应当配合国务院有关部门，编制地震灾后恢复重建规划。
事后履责分支核对
-/
def check_0e4ea36d8450_64 : Rule := ⟨"特别重大地震灾害发生后", .after, "省人民政府", .duty, "配合国务院有关部门，编制地震灾后恢复重建规划"⟩
theorem rule_0e4ea36d8450_64 (e : Evidence) :
    favorable (review check_0e4ea36d8450_64 e) ↔ supported check_0e4ea36d8450_64 e :=
  review_iff check_0e4ea36d8450_64 e
example : tests check_0e4ea36d8450_64 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第二十三条（节选）　高新技术产业发展项目和高新技术企业，需要进行环境影响评价的，应当优先办理。
条件履责分支核对
-/
def check_28b65dc24aef_23 : Rule := ⟨"高新技术产业发展项目和高新技术企业，需要进行环境影响评价的", .caseFact, "", .duty, "优先办理"⟩
theorem rule_28b65dc24aef_23 (e : Evidence) :
    favorable (review check_28b65dc24aef_23 e) ↔ supported check_28b65dc24aef_23 e :=
  review_iff check_28b65dc24aef_23 e
example : tests check_28b65dc24aef_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第四十三条（节选）　创业投资机构采取股权投资方式，投资未上市的中小高新技术企业两年以上的，可以按照投资额的一定比例抵扣应纳税所得额。
条件授权分支核对
-/
def check_28b65dc24aef_43 : Rule := ⟨"创业投资机构采取股权投资方式，投资未上市的中小高新技术企业两年以上的", .caseFact, "", .permission, "按照投资额的一定比例抵扣应纳税所得额"⟩
theorem rule_28b65dc24aef_43 (e : Evidence) :
    favorable (review check_28b65dc24aef_43 e) ↔ supported check_28b65dc24aef_43 e :=
  review_iff check_28b65dc24aef_43 e
example : tests check_28b65dc24aef_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
