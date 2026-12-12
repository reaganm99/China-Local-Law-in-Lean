import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第十七条（节选）　传统地方戏剧保护传承相关的企业事业单位、民营戏剧表演团体的专业技术人员，符合政策条件的，可以通过工作单位或者档案代理机构直接申报相应级别职称资格。
条件授权分支核对
-/
def check_16727c12d46f_17 : Rule := ⟨"传统地方戏剧保护传承相关的企业事业单位、民营戏剧表演团体的专业技术人员，符合政策条件的", .caseFact, "", .permission, "通过工作单位或者档案代理机构直接申报相应级别职称资格"⟩
theorem rule_16727c12d46f_17 (e : Evidence) :
    favorable (review check_16727c12d46f_17 e) ↔ supported check_16727c12d46f_17 e :=
  review_iff check_16727c12d46f_17 e
example : tests check_16727c12d46f_17 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第五十条（节选）　规章送审稿涉及重大利益调整的，市司法行政机关应当进行论证咨询，广泛听取有关方面的意见。
条件履责分支核对
-/
def check_578ea3df8164_50 : Rule := ⟨"规章送审稿涉及重大利益调整的", .caseFact, "市司法行政机关", .duty, "进行论证咨询，广泛听取有关方面的意见"⟩
theorem rule_578ea3df8164_50 (e : Evidence) :
    favorable (review check_578ea3df8164_50 e) ↔ supported check_578ea3df8164_50 e :=
  review_iff check_578ea3df8164_50 e
example : tests check_578ea3df8164_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第六十六条（节选）　对法规的内容与法律、行政法规相抵触，与现实情况不适应，或者与相关法规不协调的，应当提出修改或者废止的建议。
条件履责分支核对
-/
def check_578ea3df8164_66 : Rule := ⟨"对法规的内容与法律、行政法规相抵触，与现实情况不适应，或者与相关法规不协调的", .caseFact, "", .duty, "提出修改或者废止的建议"⟩
theorem rule_578ea3df8164_66 (e : Evidence) :
    favorable (review check_578ea3df8164_66 e) ↔ supported check_578ea3df8164_66 e :=
  review_iff check_578ea3df8164_66 e
example : tests check_578ea3df8164_66 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第三十三条（节选）　在城市、镇规划区内，进行建筑物、构筑物、道路、管线及其他工程建设的，建设单位或者个人应当向市、县（市）城乡规划主管部门或者省人民政府授权的镇人民政府申请办理建设工程规划许可证。
条件履责分支核对
-/
def check_9bed9089730c_33 : Rule := ⟨"在城市、镇规划区内，进行建筑物、构筑物、道路、管线及其他工程建设的", .caseFact, "建设单位或者个人", .duty, "向市、县（市）城乡规划主管部门或者省人民政府授权的镇人民政府申请办理建设工程规划许可证"⟩
theorem rule_9bed9089730c_33 (e : Evidence) :
    favorable (review check_9bed9089730c_33 e) ↔ supported check_9bed9089730c_33 e :=
  review_iff check_9bed9089730c_33 e
example : tests check_9bed9089730c_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第四十九条（节选）　毗邻机场、气象台（站）、地震台（站）、电台、电视台、输电线路走廊和通信设施，新建、扩建、改建建设工程的，应当在净空、视距、传输、抗干扰、安全等方面符合其专业控制要求。
条件履责分支核对
-/
def check_9bed9089730c_49 : Rule := ⟨"毗邻机场、气象台（站）、地震台（站）、电台、电视台、输电线路走廊和通信设施，新建、扩建、改建建设工程的", .caseFact, "", .duty, "在净空、视距、传输、抗干扰、安全等方面符合其专业控制要求"⟩
theorem rule_9bed9089730c_49 (e : Evidence) :
    favorable (review check_9bed9089730c_49 e) ↔ supported check_9bed9089730c_49 e :=
  review_iff check_9bed9089730c_49 e
example : tests check_9bed9089730c_49 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第五十六条（节选）　城市总体规划、镇总体规划已经依据法定程序修改或者因实施涉及公共利益的工程建设需要的，有关组织编制机关应当组织修改专项规划，并依照本条例第十三条规定的程序报批。
条件履责分支核对
-/
def check_9bed9089730c_56 : Rule := ⟨"城市总体规划、镇总体规划已经依据法定程序修改或者因实施涉及公共利益的工程建设需要的", .caseFact, "有关组织编制机关", .duty, "组织修改专项规划，并依照本条例第十三条规定的程序报批"⟩
theorem rule_9bed9089730c_56 (e : Evidence) :
    favorable (review check_9bed9089730c_56 e) ↔ supported check_9bed9089730c_56 e :=
  review_iff check_9bed9089730c_56 e
example : tests check_9bed9089730c_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第六十二条（节选）　在建设项目选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证发放后，因依法修改城乡规划给被许可人合法权益造成损失的，应当依法给予补偿。
条件履责分支核对
-/
def check_9bed9089730c_62 : Rule := ⟨"在建设项目选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证发放后，因依法修改城乡规划给被许可人合法权益造成损失的", .caseFact, "", .duty, "依法给予补偿"⟩
theorem rule_9bed9089730c_62 (e : Evidence) :
    favorable (review check_9bed9089730c_62 e) ↔ supported check_9bed9089730c_62 e :=
  review_iff check_9bed9089730c_62 e
example : tests check_9bed9089730c_62 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第二十五条（节选）　城市公共消火栓由消防部门专用，消防部门遇有火警开启使用消火栓后，应当按月将启用位置、用水时间、用水量通知城市公共供水企业。
事后履责分支核对
-/
def check_fa176c358cbc_25 : Rule := ⟨"城市公共消火栓由消防部门专用，消防部门遇有火警开启使用消火栓后", .after, "", .duty, "按月将启用位置、用水时间、用水量通知城市公共供水企业"⟩
theorem rule_fa176c358cbc_25 (e : Evidence) :
    favorable (review check_fa176c358cbc_25 e) ↔ supported check_fa176c358cbc_25 e :=
  review_iff check_fa176c358cbc_25 e
example : tests check_fa176c358cbc_25 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十一条（节选）　用热项目立项前，项目建设单位应当依据供热专项规划，结合供热设施建设实际，合理确定供热方式。
事前履责分支核对
-/
def check_f0c5a083d1f8_11 : Rule := ⟨"用热项目立项前", .before, "项目建设单位", .duty, "依据供热专项规划，结合供热设施建设实际，合理确定供热方式"⟩
theorem rule_f0c5a083d1f8_11 (e : Evidence) :
    favorable (review check_f0c5a083d1f8_11 e) ↔ supported check_f0c5a083d1f8_11 e :=
  review_iff check_f0c5a083d1f8_11 e
example : tests check_f0c5a083d1f8_11 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第八十二条（节选）　城市管理行政执法人员违反法律程序、超越职权范围执法，侵犯当事人合法权益造成损害的，城市管理行政主管部门应当依法赔偿。
条件履责分支核对
-/
def check_2b7615f24642_82 : Rule := ⟨"城市管理行政执法人员违反法律程序、超越职权范围执法，侵犯当事人合法权益造成损害的", .caseFact, "城市管理行政主管部门", .duty, "依法赔偿"⟩
theorem rule_2b7615f24642_82 (e : Evidence) :
    favorable (review check_2b7615f24642_82 e) ↔ supported check_2b7615f24642_82 e :=
  review_iff check_2b7615f24642_82 e
example : tests check_2b7615f24642_82 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第十六条（节选）　城市工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时，必须有城市人民政府城市绿化行政主管部门参加审查。
当时履责分支核对
-/
def check_1639ddf492bc_16 : Rule := ⟨"城市工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有城市人民政府城市绿化行政主管部门参加审查"⟩
theorem rule_1639ddf492bc_16 (e : Evidence) :
    favorable (review check_1639ddf492bc_16 e) ↔ supported check_1639ddf492bc_16 e :=
  review_iff check_1639ddf492bc_16 e
example : tests check_1639ddf492bc_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第十八条（节选）　城市工程建设项目竣工后，施工单位必须拆除绿化用地范围内的临时设施，清理场内建筑垃圾。
事后履责分支核对
-/
def check_1639ddf492bc_18 : Rule := ⟨"城市工程建设项目竣工后", .after, "施工单位", .duty, "拆除绿化用地范围内的临时设施，清理场内建筑垃圾"⟩
theorem rule_1639ddf492bc_18 (e : Evidence) :
    favorable (review check_1639ddf492bc_18 e) ↔ supported check_1639ddf492bc_18 e :=
  review_iff check_1639ddf492bc_18 e
example : tests check_1639ddf492bc_18 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十五条（节选）　占用农业灌溉水源、灌排工程设施，或者人为造成农业灌溉水量减少和灌排工程报废或者失去部分功能的，应当予以补偿或者兴建等效替代工程。
条件履责分支核对
-/
def check_5c1e708df34f_15 : Rule := ⟨"占用农业灌溉水源、灌排工程设施，或者人为造成农业灌溉水量减少和灌排工程报废或者失去部分功能的", .caseFact, "", .duty, "予以补偿或者兴建等效替代工程"⟩
theorem rule_5c1e708df34f_15 (e : Evidence) :
    favorable (review check_5c1e708df34f_15 e) ↔ supported check_5c1e708df34f_15 e :=
  review_iff check_5c1e708df34f_15 e
example : tests check_5c1e708df34f_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十七条（节选）　企业事业单位或者个人在建设和生产过程中，损毁水土保持设施的，应当缴纳水土保持补偿费，并对造成的水土流失负责治理。
条件履责分支核对
-/
def check_77b68d9072af_17 : Rule := ⟨"企业事业单位或者个人在建设和生产过程中，损毁水土保持设施的", .caseFact, "", .duty, "缴纳水土保持补偿费，并对造成的水土流失负责治理"⟩
theorem rule_77b68d9072af_17 (e : Evidence) :
    favorable (review check_77b68d9072af_17 e) ↔ supported check_77b68d9072af_17 e :=
  review_iff check_77b68d9072af_17 e
example : tests check_77b68d9072af_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二十六条（节选）　市和县（市、区）人民政府开发、利用和调节、调度水资源时，应当统筹兼顾，维持河流的合理流量和湖泊、水库以及地下水体的合理水位，维护水体的自然生态和自然净化能力。
当时履责分支核对
-/
def check_f0d16e0372f3_26 : Rule := ⟨"市和县（市、区）人民政府开发、利用和调节、调度水资源时", .atEvent, "", .duty, "统筹兼顾，维持河流的合理流量和湖泊、水库以及地下水体的合理水位，维护水体的自然生态和自然净化能力"⟩
theorem rule_f0d16e0372f3_26 (e : Evidence) :
    favorable (review check_f0d16e0372f3_26 e) ↔ supported check_f0d16e0372f3_26 e :=
  review_iff check_f0d16e0372f3_26 e
example : tests check_f0d16e0372f3_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十二条（节选）　获得市级以上见义勇为称号的见义勇为人员以及因见义勇为死亡或者致残的见义勇为人员，其子女在接受学前教育、义务教育时，应当按照规定同等条件下优先接收。
当时履责分支核对
-/
def check_4c1e339b97ca_22 : Rule := ⟨"获得市级以上见义勇为称号的见义勇为人员以及因见义勇为死亡或者致残的见义勇为人员，其子女在接受学前教育、义务教育时", .atEvent, "", .duty, "按照规定同等条件下优先接收"⟩
theorem rule_4c1e339b97ca_22 (e : Evidence) :
    favorable (review check_4c1e339b97ca_22 e) ↔ supported check_4c1e339b97ca_22 e :=
  review_iff check_4c1e339b97ca_22 e
example : tests check_4c1e339b97ca_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
