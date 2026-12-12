import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十一条（节选）　风景区内的民居应当在统一规划的居民点、村庄内建设，对其建设规模、用地面积实行严格控制，并按照城乡规划法律、法规规定办理相关审批手续。
并列行为核对
-/
def check_e398a73395eb_21 : Rule := ⟨"风景区内的民居", "在统一规划的居民点、村庄内建设，对其建设规模、用地面积实行严格控制", .none, "按照城乡规划法律、法规规定办理相关审批手续"⟩
theorem rule_e398a73395eb_21 (e : Evidence) :
    review check_e398a73395eb_21 e = .met ↔ fulfilled check_e398a73395eb_21 e :=
  met_iff check_e398a73395eb_21 e
example : tests check_e398a73395eb_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十三条（节选）　用人单位自主招用人员，需要建立劳动关系的，应当依法与劳动者订立劳动合同，并按照国家有关规定办理社会保险等相关手续。
并列行为核对
-/
def check_9979e6132a52_33 : Rule := ⟨"用人单位自主招用人员，需要建立劳动关系的，", "依法与劳动者订立劳动合同", .none, "按照国家有关规定办理社会保险等相关手续"⟩
theorem rule_9979e6132a52_33 (e : Evidence) :
    review check_9979e6132a52_33 e = .met ↔ fulfilled check_9979e6132a52_33 e :=
  met_iff check_9979e6132a52_33 e
example : tests check_9979e6132a52_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第四十一条（节选）　经营性人力资源服务机构应当按照国家有关规定在服务场所明示营业执照、服务项目、收费标准、监督管理机关和监督电话等事项，并接受人力资源社会保障行政部门和市场监督管理、价格等主管部门的监督检查。
并列行为核对
-/
def check_9979e6132a52_41 : Rule := ⟨"经营性人力资源服务机构", "按照国家有关规定在服务场所明示营业执照、服务项目、收费标准、监督管理机关和监督电话等事项", .none, "接受人力资源社会保障行政部门和市场监督管理、价格等主管部门的监督检查"⟩
theorem rule_9979e6132a52_41 (e : Evidence) :
    review check_9979e6132a52_41 e = .met ↔ fulfilled check_9979e6132a52_41 e :=
  met_iff check_9979e6132a52_41 e
example : tests check_9979e6132a52_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十六条（节选）　专门委员会、工作委员会应当通过发送法规草案，邀请参加立法调研、论证和起草等多种形式，听取有关法律顾问、立法专家顾问的意见，并将有关情况予以反馈。
并列行为核对
-/
def check_f6f074ff7291_36 : Rule := ⟨"专门委员会、工作委员会", "通过发送法规草案，邀请参加立法调研、论证和起草等多种形式，听取有关法律顾问、立法专家顾问的意见", .none, "将有关情况予以反馈"⟩
theorem rule_f6f074ff7291_36 (e : Evidence) :
    review check_f6f074ff7291_36 e = .met ↔ fulfilled check_f6f074ff7291_36 e :=
  met_iff check_f6f074ff7291_36 e
example : tests check_f6f074ff7291_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十一条（节选）　提出法规案，应当同时提交法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_f6f074ff7291_81 : Rule := ⟨"提出法规案，", "同时提交法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_f6f074ff7291_81 (e : Evidence) :
    review check_f6f074ff7291_81 e = .met ↔ fulfilled check_f6f074ff7291_81 e :=
  met_iff check_f6f074ff7291_81 e
example : tests check_f6f074ff7291_81 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十六条（节选）　提请省人大常委会讨论、决定的重大事项，省人大常委会一般应当在两个月内审议，并作出决议、决定。
并列行为核对
-/
def check_5e3c62c7c5ba_16 : Rule := ⟨"提请省人大常委会讨论、决定的重大事项，省人大常委会一般", "在两个月内审议", .none, "作出决议、决定"⟩
theorem rule_5e3c62c7c5ba_16 (e : Evidence) :
    review check_5e3c62c7c5ba_16 e = .met ↔ fulfilled check_5e3c62c7c5ba_16 e :=
  met_iff check_5e3c62c7c5ba_16 e
example : tests check_5e3c62c7c5ba_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十七条（节选）　省人民代表大会会议在审议工作报告时，提出工作报告的机关应当根据代表的审议意见，对工作报告作必要的修改，并将修改情况向主席团汇报；
并列行为核对
-/
def check_718df954bca4_47 : Rule := ⟨"省人民代表大会会议在审议工作报告时，提出工作报告的机关", "根据代表的审议意见，对工作报告作必要的修改", .none, "将修改情况向主席团汇报"⟩
theorem rule_718df954bca4_47 (e : Evidence) :
    review check_718df954bca4_47 e = .met ↔ fulfilled check_718df954bca4_47 e :=
  met_iff check_718df954bca4_47 e
example : tests check_718df954bca4_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第二十一条（节选）　召开职工代表大会的会议议题草案，应当在会议召开七个工作日前以书面形式送达职工代表，并向职工公布。
并列行为核对
-/
def check_a57eea822575_21 : Rule := ⟨"召开职工代表大会的会议议题草案，", "在会议召开七个工作日前以书面形式送达职工代表", .none, "向职工公布"⟩
theorem rule_a57eea822575_21 (e : Evidence) :
    review check_a57eea822575_21 e = .met ↔ fulfilled check_a57eea822575_21 e :=
  met_iff check_a57eea822575_21 e
example : tests check_a57eea822575_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第三十二条（节选）　号牌应当悬挂在机前、机后指定位置并保持清晰、完整。
并列行为核对
-/
def check_ad99656251ee_32 : Rule := ⟨"号牌", "悬挂在机前、机后指定位置", .none, "保持清晰、完整"⟩
theorem rule_ad99656251ee_32 (e : Evidence) :
    review check_ad99656251ee_32 e = .met ↔ fulfilled check_ad99656251ee_32 e :=
  met_iff check_ad99656251ee_32 e
example : tests check_ad99656251ee_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十条（节选）　农村能源产品的生产经营者，必须对产品质量负责，并做好售后服务。
并列行为核对
-/
def check_4d620c48defe_20 : Rule := ⟨"农村能源产品的生产经营者，", "对产品质量负责", .none, "做好售后服务"⟩
theorem rule_4d620c48defe_20 (e : Evidence) :
    review check_4d620c48defe_20 e = .met ↔ fulfilled check_4d620c48defe_20 e :=
  met_iff check_4d620c48defe_20 e
example : tests check_4d620c48defe_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第十八条（节选）　人民代表大会常务委员会有关工作机构、乡镇人民代表大会主席团应当加强对人大代表建议、批评和意见办理工作的检查和督促，并向有关方面通报办理工作情况。
并列行为核对
-/
def check_ae8044a84025_18 : Rule := ⟨"人民代表大会常务委员会有关工作机构、乡镇人民代表大会主席团", "加强对人大代表建议、批评和意见办理工作的检查和督促", .none, "向有关方面通报办理工作情况"⟩
theorem rule_ae8044a84025_18 (e : Evidence) :
    review check_ae8044a84025_18 e = .met ↔ fulfilled check_ae8044a84025_18 e :=
  met_iff check_ae8044a84025_18 e
example : tests check_ae8044a84025_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第十一条（节选）　受赠人接受捐赠后，应当向捐赠人开具合法、有效的收据，将受赠财产登记造册，并建立健全受赠财产的使用、管理制度，
并列行为核对
-/
def check_0cd88a91fe5b_11 : Rule := ⟨"受赠人接受捐赠后，", "向捐赠人开具合法、有效的收据，将受赠财产登记造册", .none, "建立健全受赠财产的使用、管理制度"⟩
theorem rule_0cd88a91fe5b_11 (e : Evidence) :
    review check_0cd88a91fe5b_11 e = .met ↔ fulfilled check_0cd88a91fe5b_11 e :=
  met_iff check_0cd88a91fe5b_11 e
example : tests check_0cd88a91fe5b_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第十九条（节选）　因公共利益需要拆迁捐赠的已建工程，应当事先告知捐赠人和原备案部门，并按照法定程序进行。
并列行为核对
-/
def check_0cd88a91fe5b_19 : Rule := ⟨"因公共利益需要拆迁捐赠的已建工程，", "事先告知捐赠人和原备案部门", .none, "按照法定程序进行"⟩
theorem rule_0cd88a91fe5b_19 (e : Evidence) :
    review check_0cd88a91fe5b_19 e = .met ↔ fulfilled check_0cd88a91fe5b_19 e :=
  met_iff check_0cd88a91fe5b_19 e
example : tests check_0cd88a91fe5b_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第三十六条（节选）　司法鉴定人应当独立进行鉴定，对鉴定意见负责并在鉴定意见书上签名。
并列行为核对
-/
def check_f750bbe7913a_36 : Rule := ⟨"司法鉴定人", "独立进行鉴定，对鉴定意见负责", .none, "在鉴定意见书上签名"⟩
theorem rule_f750bbe7913a_36 (e : Evidence) :
    review check_f750bbe7913a_36 e = .met ↔ fulfilled check_f750bbe7913a_36 e :=
  met_iff check_f750bbe7913a_36 e
example : tests check_f750bbe7913a_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第二十一条（节选）　商会应当依法向民政部门报送年度工作报告，并向社会公开。
并列公开核对
-/
def check_9a2f85d84462_21 : Rule := ⟨"商会", "依法向民政部门报送年度工作报告", .audience "向社会", "公开"⟩
theorem rule_9a2f85d84462_21 (e : Evidence) :
    review check_9a2f85d84462_21 e = .met ↔ fulfilled check_9a2f85d84462_21 e :=
  met_iff check_9a2f85d84462_21 e
example : tests check_9a2f85d84462_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十六条（节选）　城市生活废弃物应当按照规定的时间清运到指定的场所，做到日产日清，并逐步做到无害化处理和综合利用。
并列行为核对
-/
def check_1c86b9f9bc44_26 : Rule := ⟨"城市生活废弃物", "按照规定的时间清运到指定的场所，做到日产日清", .none, "逐步做到无害化处理和综合利用"⟩
theorem rule_1c86b9f9bc44_26 (e : Evidence) :
    review check_1c86b9f9bc44_26 e = .met ↔ fulfilled check_1c86b9f9bc44_26 e :=
  met_iff check_1c86b9f9bc44_26 e
example : tests check_1c86b9f9bc44_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第二十六条（节选）　在城镇公共供水管网覆盖范围内，对原有取用地下水作自备水源的，县级以上人民政府应当限期关闭，并监督实施。
并列行为核对
-/
def check_d8df6690cc69_26 : Rule := ⟨"在城镇公共供水管网覆盖范围内，对原有取用地下水作自备水源的，县级以上人民政府", "限期关闭", .none, "监督实施"⟩
theorem rule_d8df6690cc69_26 (e : Evidence) :
    review check_d8df6690cc69_26 e = .met ↔ fulfilled check_d8df6690cc69_26 e :=
  met_iff check_d8df6690cc69_26 e
example : tests check_d8df6690cc69_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第三十七条（节选）　价格行政主管部门制定和调整城镇居民生活用水价格，应当依法组织听证，并向社会公布水价、水价调整方案。
并列公开核对
-/
def check_d8df6690cc69_37 : Rule := ⟨"价格行政主管部门制定和调整城镇居民生活用水价格，", "依法组织听证", .audience "向社会", "公布水价、水价调整方案"⟩
theorem rule_d8df6690cc69_37 (e : Evidence) :
    review check_d8df6690cc69_37 e = .met ↔ fulfilled check_d8df6690cc69_37 e :=
  met_iff check_d8df6690cc69_37 e
example : tests check_d8df6690cc69_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十七条（节选）　宗教团体、宗教院校和寺观教堂依照国家有关规定编印、发送宗教内部资料性出版物，应当经省宗教事务主管部门批准，并向省出版主管部门申请准印证。
并列行为核对
-/
def check_761811f510b9_37 : Rule := ⟨"宗教团体、宗教院校和寺观教堂依照国家有关规定编印、发送宗教内部资料性出版物，", "经省宗教事务主管部门批准", .none, "向省出版主管部门申请准印证"⟩
theorem rule_761811f510b9_37 (e : Evidence) :
    review check_761811f510b9_37 e = .met ↔ fulfilled check_761811f510b9_37 e :=
  met_iff check_761811f510b9_37 e
example : tests check_761811f510b9_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第四十四条（节选）　公共体育场地设施的设计和施工，应当符合建筑、消防、卫生、环保、体育等标准和规范，并按照规定配置无障碍和公共场所母婴设施，
并列行为核对
-/
def check_e178674ad6ff_44 : Rule := ⟨"公共体育场地设施的设计和施工，", "符合建筑、消防、卫生、环保、体育等标准和规范", .none, "按照规定配置无障碍和公共场所母婴设施"⟩
theorem rule_e178674ad6ff_44 (e : Evidence) :
    review check_e178674ad6ff_44 e = .met ↔ fulfilled check_e178674ad6ff_44 e :=
  met_iff check_e178674ad6ff_44 e
example : tests check_e178674ad6ff_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第十一条（节选）　妇联、共青团应当发挥妇女维权公益服务热线、青少年维权和心理咨询服务热线作用，提供法律、婚姻、家庭、心理等方面的咨询，并受理有关家庭暴力的投诉。
并列行为核对
-/
def check_d3fa09ece13e_11 : Rule := ⟨"妇联、共青团", "发挥妇女维权公益服务热线、青少年维权和心理咨询服务热线作用，提供法律、婚姻、家庭、心理等方面的咨询", .none, "受理有关家庭暴力的投诉"⟩
theorem rule_d3fa09ece13e_11 (e : Evidence) :
    review check_d3fa09ece13e_11 e = .met ↔ fulfilled check_d3fa09ece13e_11 e :=
  met_iff check_d3fa09ece13e_11 e
example : tests check_d3fa09ece13e_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十二条（节选）　农村集体经济组织对征地补偿费用应当专账核算、专款专用，定期公布收支状况，接受集体经济组织成员监督，并依法接受农业农村、民政等有关部门的监督。
并列依据核对
-/
def check_9f8569187095_42 : Rule := ⟨"农村集体经济组织对征地补偿费用", "专账核算、专款专用，定期公布收支状况，接受集体经济组织成员监督", .legalBasis "依法", "接受农业农村、民政等有关部门的监督"⟩
theorem rule_9f8569187095_42 (e : Evidence) :
    review check_9f8569187095_42 e = .met ↔ fulfilled check_9f8569187095_42 e :=
  met_iff check_9f8569187095_42 e
example : tests check_9f8569187095_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十六条（节选）　土壤污染重点监管单位拆除活动应当按照有关规定实施，对残留物料、污染物、污染设备设施进行安全处理，并做好拆除活动相关记录。
并列行为核对
-/
def check_f81f171ae96c_16 : Rule := ⟨"土壤污染重点监管单位拆除活动", "按照有关规定实施，对残留物料、污染物、污染设备设施进行安全处理", .none, "做好拆除活动相关记录"⟩
theorem rule_f81f171ae96c_16 (e : Evidence) :
    review check_f81f171ae96c_16 e = .met ↔ fulfilled check_f81f171ae96c_16 e :=
  met_iff check_f81f171ae96c_16 e
example : tests check_f81f171ae96c_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十一条（节选）　不设区的市、市辖区的人民政府应当鼓励居民委员会积极发展经济，兴办便民利民的社区服务事业，并在资金、场地、设施等方面给予支持。
并列行为核对
-/
def check_207c37535c43_21 : Rule := ⟨"不设区的市、市辖区的人民政府", "鼓励居民委员会积极发展经济，兴办便民利民的社区服务事业", .none, "在资金、场地、设施等方面给予支持"⟩
theorem rule_207c37535c43_21 (e : Evidence) :
    review check_207c37535c43_21 e = .met ↔ fulfilled check_207c37535c43_21 e :=
  met_iff check_207c37535c43_21 e
example : tests check_207c37535c43_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十一条（节选）　在旧城区改建、土地成片开发中，县级以上人民政府应当事先组织进行相关区域内不可移动文物调查，及时开展核定、登记、公布工作，并依法采取保护措施。
并列依据核对
-/
def check_13b2d9a92c3e_11 : Rule := ⟨"在旧城区改建、土地成片开发中，县级以上人民政府", "事先组织进行相关区域内不可移动文物调查，及时开展核定、登记、公布工作", .legalBasis "依法", "采取保护措施"⟩
theorem rule_13b2d9a92c3e_11 (e : Evidence) :
    review check_13b2d9a92c3e_11 e = .met ↔ fulfilled check_13b2d9a92c3e_11 e :=
  met_iff check_13b2d9a92c3e_11 e
example : tests check_13b2d9a92c3e_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十一条（节选）　网络服务提供者应当依法加强网络信息内容管理，建立健全投诉、举报机制，及时处置恶意侵害当事人合法权益的违法信息，并向有关主管部门报告。
并列行为核对
-/
def check_3156a40e9e32_51 : Rule := ⟨"网络服务提供者", "依法加强网络信息内容管理，建立健全投诉、举报机制，及时处置恶意侵害当事人合法权益的违法信息", .none, "向有关主管部门报告"⟩
theorem rule_3156a40e9e32_51 (e : Evidence) :
    review check_3156a40e9e32_51 e = .met ↔ fulfilled check_3156a40e9e32_51 e :=
  met_iff check_3156a40e9e32_51 e
example : tests check_3156a40e9e32_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第二十七条（节选）　不能综合利用的，应当清运到水土保持方案确定的专门存放地，分类集中堆放，并采取苫盖、拦挡、排水、沉沙和植物防护措施。
并列行为核对
-/
def check_7613982e552a_27 : Rule := ⟨"不能综合利用的，", "清运到水土保持方案确定的专门存放地，分类集中堆放", .none, "采取苫盖、拦挡、排水、沉沙和植物防护措施"⟩
theorem rule_7613982e552a_27 (e : Evidence) :
    review check_7613982e552a_27 e = .met ↔ fulfilled check_7613982e552a_27 e :=
  met_iff check_7613982e552a_27 e
example : tests check_7613982e552a_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三十四条（节选）　取得取水许可证的单位和个人，应当在取水口安装符合国家标准的取水计量设施，并保证其正常运行。
并列行为核对
-/
def check_d947b7882b46_34 : Rule := ⟨"取得取水许可证的单位和个人，", "在取水口安装符合国家标准的取水计量设施", .none, "保证其正常运行"⟩
theorem rule_d947b7882b46_34 (e : Evidence) :
    review check_d947b7882b46_34 e = .met ↔ fulfilled check_d947b7882b46_34 e :=
  met_iff check_d947b7882b46_34 e
example : tests check_d947b7882b46_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第八条（节选）　烟叶收购站点应当展示符合国家标准的烟叶等级样品，公布等级价格，并严格执行计量标准和质量等级标准。
并列行为核对
-/
def check_88171c16cdfe_8 : Rule := ⟨"烟叶收购站点", "展示符合国家标准的烟叶等级样品，公布等级价格", .none, "严格执行计量标准和质量等级标准"⟩
theorem rule_88171c16cdfe_8 (e : Evidence) :
    review check_88171c16cdfe_8 e = .met ↔ fulfilled check_88171c16cdfe_8 e :=
  met_iff check_88171c16cdfe_8 e
example : tests check_88171c16cdfe_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第三十五条（节选）　发电企业、电网企业、售电企业、电力用户应当按照电力市场信息披露要求提供有关信息，并对所提供信息的真实性、准确性、完整性和及时性负责。
并列行为核对
-/
def check_b06286f3bb1d_35 : Rule := ⟨"发电企业、电网企业、售电企业、电力用户", "按照电力市场信息披露要求提供有关信息", .none, "对所提供信息的真实性、准确性、完整性和及时性负责"⟩
theorem rule_b06286f3bb1d_35 (e : Evidence) :
    review check_b06286f3bb1d_35 e = .met ↔ fulfilled check_b06286f3bb1d_35 e :=
  met_iff check_b06286f3bb1d_35 e
example : tests check_b06286f3bb1d_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十一条（节选）　矿山开采必须具备安全保障条件，并严格执行本行业矿山安全规程和技术规范。
并列行为核对
-/
def check_f641ea2e23fc_11 : Rule := ⟨"矿山开采", "具备安全保障条件", .none, "严格执行本行业矿山安全规程和技术规范"⟩
theorem rule_f641ea2e23fc_11 (e : Evidence) :
    review check_f641ea2e23fc_11 e = .met ↔ fulfilled check_f641ea2e23fc_11 e :=
  met_iff check_f641ea2e23fc_11 e
example : tests check_f641ea2e23fc_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第五十三条（节选）　商贸、餐饮、维修、供水、供电、供热、燃气、有线电视、通讯、电信、邮政、快递等各类服务行业，应当为老年人提供便利服务并给予优待。
并列行为核对
-/
def check_c7d8836680aa_53 : Rule := ⟨"商贸、餐饮、维修、供水、供电、供热、燃气、有线电视、通讯、电信、邮政、快递等各类服务行业，", "为老年人提供便利服务", .none, "给予优待"⟩
theorem rule_c7d8836680aa_53 (e : Evidence) :
    review check_c7d8836680aa_53 e = .met ↔ fulfilled check_c7d8836680aa_53 e :=
  met_iff check_c7d8836680aa_53 e
example : tests check_c7d8836680aa_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第十五条（节选）　工会劳动法律监督员应当经过县级以上地方总工会培训、考核，并取得《工会劳动法律监督员证书》。
并列行为核对
-/
def check_eb2a0b9854ef_15 : Rule := ⟨"工会劳动法律监督员", "经过县级以上地方总工会培训、考核", .none, "取得《工会劳动法律监督员证书》"⟩
theorem rule_eb2a0b9854ef_15 (e : Evidence) :
    review check_eb2a0b9854ef_15 e = .met ↔ fulfilled check_eb2a0b9854ef_15 e :=
  met_iff check_eb2a0b9854ef_15 e
example : tests check_eb2a0b9854ef_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十二条（节选）　市政设施主管部门对其管理的市政设施，应当按照市政设施的等级、数量和养护、维修定额核定养护、维修经费，并报送养护、维修经费计划，
并列行为核对
-/
def check_e721475e534e_22 : Rule := ⟨"市政设施主管部门对其管理的市政设施，", "按照市政设施的等级、数量和养护、维修定额核定养护、维修经费", .none, "报送养护、维修经费计划"⟩
theorem rule_e721475e534e_22 (e : Evidence) :
    review check_e721475e534e_22 e = .met ↔ fulfilled check_e721475e534e_22 e :=
  met_iff check_e721475e534e_22 e
example : tests check_e721475e534e_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第十七条（节选）　县级以上人民政府水行政主管部门和乡镇人民政府应当按照水工程管理权限，对其管辖的水工程进行定期检查，并负责组织维修和养护，
并列行为核对
-/
def check_38276d6bed22_17 : Rule := ⟨"县级以上人民政府水行政主管部门和乡镇人民政府", "按照水工程管理权限，对其管辖的水工程进行定期检查", .none, "负责组织维修和养护"⟩
theorem rule_38276d6bed22_17 (e : Evidence) :
    review check_38276d6bed22_17 e = .met ↔ fulfilled check_38276d6bed22_17 e :=
  met_iff check_38276d6bed22_17 e
example : tests check_38276d6bed22_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第六十条（节选）　县级以上人民政府旅游主管部门应当建立旅游投诉举报制度，设立并公布投诉电话、网站，
并列行为核对
-/
def check_950f5ebbbdd9_60 : Rule := ⟨"县级以上人民政府旅游主管部门", "建立旅游投诉举报制度，设立", .none, "公布投诉电话、网站"⟩
theorem rule_950f5ebbbdd9_60 (e : Evidence) :
    review check_950f5ebbbdd9_60 e = .met ↔ fulfilled check_950f5ebbbdd9_60 e :=
  met_iff check_950f5ebbbdd9_60 e
example : tests check_950f5ebbbdd9_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第十四条（节选）　设立省级森林公园的行政许可决定书，应当明确省级森林公园的名称、位置、面积和四至界线，并向社会公告。
并列公开核对
-/
def check_e7ee7db05ead_14 : Rule := ⟨"设立省级森林公园的行政许可决定书，", "明确省级森林公园的名称、位置、面积和四至界线", .audience "向社会", "公告"⟩
theorem rule_e7ee7db05ead_14 (e : Evidence) :
    review check_e7ee7db05ead_14 e = .met ↔ fulfilled check_e7ee7db05ead_14 e :=
  met_iff check_e7ee7db05ead_14 e
example : tests check_e7ee7db05ead_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第二十条（节选）　森林公园内的居民新建住宅应当在统一规划的居民点内建设，并依法办理审批手续。
并列依据核对
-/
def check_e7ee7db05ead_20 : Rule := ⟨"森林公园内的居民新建住宅", "在统一规划的居民点内建设", .legalBasis "依法", "办理审批手续"⟩
theorem rule_e7ee7db05ead_20 (e : Evidence) :
    review check_e7ee7db05ead_20 e = .met ↔ fulfilled check_e7ee7db05ead_20 e :=
  met_iff check_e7ee7db05ead_20 e
example : tests check_e7ee7db05ead_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第二十六条（节选）　残疾人从事个体经营的，有关部门应当在经营场地等方面给予照顾，免除管理类、登记类和证照类等行政事业性收费，并依法给予税收优惠。
并列依据核对
-/
def check_37b92f9c4313_26 : Rule := ⟨"残疾人从事个体经营的，有关部门", "在经营场地等方面给予照顾，免除管理类、登记类和证照类等行政事业性收费", .legalBasis "依法", "给予税收优惠"⟩
theorem rule_37b92f9c4313_26 (e : Evidence) :
    review check_37b92f9c4313_26 e = .met ↔ fulfilled check_37b92f9c4313_26 e :=
  met_iff check_37b92f9c4313_26 e
example : tests check_37b92f9c4313_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十三条（节选）　非国有水工程的所有者、经营管理者应当保障工程完好和安全运行，依法服从防汛抗旱和水资源调度，并接受县级以上水行政主管部门的业务指导和监督。
并列行为核对
-/
def check_8c4a1da34f05_13 : Rule := ⟨"非国有水工程的所有者、经营管理者", "保障工程完好和安全运行，依法服从防汛抗旱和水资源调度", .none, "接受县级以上水行政主管部门的业务指导和监督"⟩
theorem rule_8c4a1da34f05_13 (e : Evidence) :
    review check_8c4a1da34f05_13 e = .met ↔ fulfilled check_8c4a1da34f05_13 e :=
  met_iff check_8c4a1da34f05_13 e
example : tests check_8c4a1da34f05_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第十八条（节选）　大中型水库（水电站）、大中型闸坝、城市防洪工程、重要取水口和退水口以及对防洪安全有重大影响的小型水库等水工程管理单位，应当设置水文监测设施，并在水文机构的指导下，
并列行为核对
-/
def check_bca1ff00ceb9_18 : Rule := ⟨"大中型水库（水电站）、大中型闸坝、城市防洪工程、重要取水口和退水口以及对防洪安全有重大影响的小型水库等水工程管理单位，", "设置水文监测设施", .none, "在水文机构的指导下"⟩
theorem rule_bca1ff00ceb9_18 (e : Evidence) :
    review check_bca1ff00ceb9_18 e = .met ↔ fulfilled check_bca1ff00ceb9_18 e :=
  met_iff check_bca1ff00ceb9_18 e
example : tests check_bca1ff00ceb9_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第二十九条（节选）　有管辖权的水文机构应当会同水文测站所在地的县级人民政府水行政主管部门，提出水文监测环境保护范围的具体方案，报县级人民政府确定，并在保护范围边界设立地面标志。
并列行为核对
-/
def check_bca1ff00ceb9_29 : Rule := ⟨"有管辖权的水文机构", "会同水文测站所在地的县级人民政府水行政主管部门，提出水文监测环境保护范围的具体方案，报县级人民政府确定", .none, "在保护范围边界设立地面标志"⟩
theorem rule_bca1ff00ceb9_29 (e : Evidence) :
    review check_bca1ff00ceb9_29 e = .met ↔ fulfilled check_bca1ff00ceb9_29 e :=
  met_iff check_bca1ff00ceb9_29 e
example : tests check_bca1ff00ceb9_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第三十三条（节选）　实行排污许可管理的排污单位应当按照国家有关规定和监测规范，对所排放的水污染物自行监测，并保存原始监测记录。
并列行为核对
-/
def check_4cf22a455649_33 : Rule := ⟨"实行排污许可管理的排污单位", "按照国家有关规定和监测规范，对所排放的水污染物自行监测", .none, "保存原始监测记录"⟩
theorem rule_4cf22a455649_33 (e : Evidence) :
    review check_4cf22a455649_33 e = .met ↔ fulfilled check_4cf22a455649_33 e :=
  met_iff check_4cf22a455649_33 e
example : tests check_4cf22a455649_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十六条（节选）　湖泊港口、码头等场所应当配备船舶污染物接收设施，并将污染物转移至其他场所进行无害化处理。
并列行为核对
-/
def check_859254ef0180_36 : Rule := ⟨"湖泊港口、码头等场所", "配备船舶污染物接收设施", .none, "将污染物转移至其他场所进行无害化处理"⟩
theorem rule_859254ef0180_36 (e : Evidence) :
    review check_859254ef0180_36 e = .met ↔ fulfilled check_859254ef0180_36 e :=
  met_iff check_859254ef0180_36 e
example : tests check_859254ef0180_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第七十四条（节选）　对物业共用部位、共用设施设备运行状况应当于每年第四季度向业主委员会书面报告，并在物业管理区域内显著位置公告。
并列行为核对
-/
def check_4e5abe519af4_74 : Rule := ⟨"对物业共用部位、共用设施设备运行状况", "于每年第四季度向业主委员会书面报告", .none, "在物业管理区域内显著位置公告"⟩
theorem rule_4e5abe519af4_74 (e : Evidence) :
    review check_4e5abe519af4_74 e = .met ↔ fulfilled check_4e5abe519af4_74 e :=
  met_iff check_4e5abe519af4_74 e
example : tests check_4e5abe519af4_74 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第三十一条（节选）　体积较大的应当按照大件垃圾的管理要求予以回收，并按照国家有关废弃电器电子产品的规定进行处理。
并列行为核对
-/
def check_10eb88f5813f_31 : Rule := ⟨"体积较大的", "按照大件垃圾的管理要求予以回收", .none, "按照国家有关废弃电器电子产品的规定进行处理"⟩
theorem rule_10eb88f5813f_31 (e : Evidence) :
    review check_10eb88f5813f_31 e = .met ↔ fulfilled check_10eb88f5813f_31 e :=
  met_iff check_10eb88f5813f_31 e
example : tests check_10eb88f5813f_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第三十一条（节选）　探矿权人、采矿权人应当在开工前持勘查许可证、采矿许可证等资料，向勘查作业区、矿区所在地的地质矿产主管部门报告，并接受其监督管理。
并列行为核对
-/
def check_a5e857bb1b65_31 : Rule := ⟨"探矿权人、采矿权人", "在开工前持勘查许可证、采矿许可证等资料，向勘查作业区、矿区所在地的地质矿产主管部门报告", .none, "接受其监督管理"⟩
theorem rule_a5e857bb1b65_31 (e : Evidence) :
    review check_a5e857bb1b65_31 e = .met ↔ fulfilled check_a5e857bb1b65_31 e :=
  met_iff check_a5e857bb1b65_31 e
example : tests check_a5e857bb1b65_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第三十四条（节选）　采矿权人开采矿产资源的开采回采率、采矿贫化率和选（洗）矿回收率，应当达到设计要求并制定年度计划。
并列行为核对
-/
def check_a5e857bb1b65_34 : Rule := ⟨"采矿权人开采矿产资源的开采回采率、采矿贫化率和选（洗）矿回收率，", "达到设计要求", .none, "制定年度计划"⟩
theorem rule_a5e857bb1b65_34 (e : Evidence) :
    review check_a5e857bb1b65_34 e = .met ↔ fulfilled check_a5e857bb1b65_34 e :=
  met_iff check_a5e857bb1b65_34 e
example : tests check_a5e857bb1b65_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第十六条（节选）　受委托的工程质量检测机构应当按照建设工程质量管理要求和相关标准，对绿色建筑相关工程材料和设备进行检测，出具检测报告，并对其真实性、准确性负责。
并列行为核对
-/
def check_f0a440e9a47d_16 : Rule := ⟨"受委托的工程质量检测机构", "按照建设工程质量管理要求和相关标准，对绿色建筑相关工程材料和设备进行检测，出具检测报告", .none, "对其真实性、准确性负责"⟩
theorem rule_f0a440e9a47d_16 (e : Evidence) :
    review check_f0a440e9a47d_16 e = .met ↔ fulfilled check_f0a440e9a47d_16 e :=
  met_iff check_f0a440e9a47d_16 e
example : tests check_f0a440e9a47d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十条（节选）　计量检定机构、产品质量检验机构和计量公正服务机构，在计量考核、认证有效期内，应当符合原考核、认证条件，并按照规定申请复查。
并列行为核对
-/
def check_e8ba5ef856ed_20 : Rule := ⟨"计量检定机构、产品质量检验机构和计量公正服务机构，在计量考核、认证有效期内，", "符合原考核、认证条件", .none, "按照规定申请复查"⟩
theorem rule_e8ba5ef856ed_20 (e : Evidence) :
    review check_e8ba5ef856ed_20 e = .met ↔ fulfilled check_e8ba5ef856ed_20 e :=
  met_iff check_e8ba5ef856ed_20 e
example : tests check_e8ba5ef856ed_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第二十七条（节选）　快递运单应当在显著位置注明赔偿责任等影响用户权益的内容，并符合《中华人民共和国合同法》有关格式条款的规定。
并列行为核对
-/
def check_38ca8aab94c8_27 : Rule := ⟨"快递运单", "在显著位置注明赔偿责任等影响用户权益的内容", .none, "符合《中华人民共和国合同法》有关格式条款的规定"⟩
theorem rule_38ca8aab94c8_27 (e : Evidence) :
    review check_38ca8aab94c8_27 e = .met ↔ fulfilled check_38ca8aab94c8_27 e :=
  met_iff check_38ca8aab94c8_27 e
example : tests check_38ca8aab94c8_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第三十二条（节选）　铁路桥梁下的铁路用地用于群众休闲娱乐、体育健身、小型车辆停放等公益用途的，应当征得铁路运输企业同意，并采取安全防护措施，
并列行为核对
-/
def check_312269b9ddcc_32 : Rule := ⟨"铁路桥梁下的铁路用地用于群众休闲娱乐、体育健身、小型车辆停放等公益用途的，", "征得铁路运输企业同意", .none, "采取安全防护措施"⟩
theorem rule_312269b9ddcc_32 (e : Evidence) :
    review check_312269b9ddcc_32 e = .met ↔ fulfilled check_312269b9ddcc_32 e :=
  met_iff check_312269b9ddcc_32 e
example : tests check_312269b9ddcc_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第十条（节选）　港口、码头、装卸站、水上服务区和从事船舶洗舱、修造、拆解、打捞等作业活动的单位，应当按照规定配备相应的污染防治设施设备和器材，并做好与城市公共转运、处置设施的衔接。
并列行为核对
-/
def check_a0207cd7bf41_10 : Rule := ⟨"港口、码头、装卸站、水上服务区和从事船舶洗舱、修造、拆解、打捞等作业活动的单位，", "按照规定配备相应的污染防治设施设备和器材", .none, "做好与城市公共转运、处置设施的衔接"⟩
theorem rule_a0207cd7bf41_10 (e : Evidence) :
    review check_a0207cd7bf41_10 e = .met ↔ fulfilled check_a0207cd7bf41_10 e :=
  met_iff check_a0207cd7bf41_10 e
example : tests check_a0207cd7bf41_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第二十九条（节选）　县级以上人民政府应当采取有效措施，对与非物质文化遗产直接关联的建筑物、场所、遗迹及其附属物，予以维护、修缮并划定保护范围，
并列行为核对
-/
def check_68013b865e6c_29 : Rule := ⟨"县级以上人民政府", "采取有效措施，对与非物质文化遗产直接关联的建筑物、场所、遗迹及其附属物，予以维护、修缮", .none, "划定保护范围"⟩
theorem rule_68013b865e6c_29 (e : Evidence) :
    review check_68013b865e6c_29 e = .met ↔ fulfilled check_68013b865e6c_29 e :=
  met_iff check_68013b865e6c_29 e
example : tests check_68013b865e6c_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第十四条（节选）　各级人民政府的全部收入和支出应当纳入预算，并细化预算编制。
并列行为核对
-/
def check_b59635758246_14 : Rule := ⟨"各级人民政府的全部收入和支出", "纳入预算", .none, "细化预算编制"⟩
theorem rule_b59635758246_14 (e : Evidence) :
    review check_b59635758246_14 e = .met ↔ fulfilled check_b59635758246_14 e :=
  met_iff check_b59635758246_14 e
example : tests check_b59635758246_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十八条（节选）　制定、修订食品安全地方标准应当以食品安全风险评估结果为依据，并组织专家论证，
并列行为核对
-/
def check_fc44524b33ec_58 : Rule := ⟨"制定、修订食品安全地方标准", "以食品安全风险评估结果为依据", .none, "组织专家论证"⟩
theorem rule_fc44524b33ec_58 (e : Evidence) :
    review check_fc44524b33ec_58 e = .met ↔ fulfilled check_fc44524b33ec_58 e :=
  met_iff check_fc44524b33ec_58 e
example : tests check_fc44524b33ec_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十九条（节选）　管委会应当确定风景名胜区的环境容量和游览路线，制定、实施旅游者流量控制方案，并向社会公布，
并列公开核对
-/
def check_f60178427837_19 : Rule := ⟨"管委会", "确定风景名胜区的环境容量和游览路线，制定、实施旅游者流量控制方案", .audience "向社会", "公布"⟩
theorem rule_f60178427837_19 (e : Evidence) :
    review check_f60178427837_19 e = .met ↔ fulfilled check_f60178427837_19 e :=
  met_iff check_f60178427837_19 e
example : tests check_f60178427837_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
