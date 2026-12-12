import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十条（节选）　因暴雨（雪）、冰冻、冻雨、大雾、大风、雷电等突发气象灾害严重影响交通安全时，本地人民政府、有关部门应当依法采取相应应急处置措施，并为受困人员提供基本生活保障。
条件下的两项义务
-/
def check_4be96bf117c6_40 : Branch := ⟨.dd, "因暴雨（雪）、冰冻、冻雨、大雾、大风、雷电等突发气象灾害严重影响交通安全时", "本地人民政府、有关部门", "依法采取相应应急处置措施", "为受困人员提供基本生活保障"⟩
theorem rule_4be96bf117c6_40 (e) :
    evaluate check_4be96bf117c6_40 e = .opposed ↔ Violated check_4be96bf117c6_40 e :=
  conflict_iff _ _
example : tests check_4be96bf117c6_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十五条（节选）　遇有紧急情况需要在其他水域停泊的，应当按照规定向管理该水域的航务海事管理机构及时报告。
分句条件义务
-/
def check_034771c40f9d_25 : Branch := ⟨.d, "遇有紧急情况需要在其他水域停泊的", "", "按照规定向管理该水域的航务海事管理机构及时报告", ""⟩
theorem rule_034771c40f9d_25 (e) :
    evaluate check_034771c40f9d_25 e = .opposed ↔ Violated check_034771c40f9d_25 e :=
  conflict_iff _ _
example : tests check_034771c40f9d_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十九条（节选）　任何单位或者个人不得擅自设置、迁移或者撤销渡口，不得将渡船移作它用。
两项禁止
-/
def check_034771c40f9d_29 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自设置、迁移或者撤销渡口", "将渡船移作它用"⟩
theorem rule_034771c40f9d_29 (e) :
    evaluate check_034771c40f9d_29 e = .opposed ↔ Violated check_034771c40f9d_29 e :=
  conflict_iff _ _
example : tests check_034771c40f9d_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十七条（节选）　任何单位和个人不得破坏、侵占、损毁水利工程建筑物、构筑物及其观测、防汛、通信、发电、输变电、水文、环境保护、交通、管理等附属设施，不得干扰或者妨碍水利工程管理单位的正常工作。
两项禁止
-/
def check_1ef748246169_27 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、侵占、损毁水利工程建筑物、构筑物及其观测、防汛、通信、发电、输变电、水文、环境保护、交通、管理等附属设施", "干扰或者妨碍水利工程管理单位的正常工作"⟩
theorem rule_1ef748246169_27 (e) :
    evaluate check_1ef748246169_27 e = .opposed ↔ Violated check_1ef748246169_27 e :=
  conflict_iff _ _
example : tests check_1ef748246169_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第三十四条（节选）　在危险坝、病坝除险加固前，水库管理单位应当对水库采取限制蓄水措施，险情严重的要空库运行。
分句条件义务
-/
def check_1ef748246169_34 : Branch := ⟨.d, "在危险坝、病坝除险加固前", "水库管理单位", "对水库采取限制蓄水措施，险情严重的要空库运行", ""⟩
theorem rule_1ef748246169_34 (e) :
    evaluate check_1ef748246169_34 e = .opposed ↔ Violated check_1ef748246169_34 e :=
  conflict_iff _ _
example : tests check_1ef748246169_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第四十条（节选）　确需变更用水计划的，应当向水利工程管理单位提出变更申请，并经有管辖权的水行政主管部门同意。
条件下的两项义务
-/
def check_1ef748246169_40 : Branch := ⟨.dd, "确需变更用水计划的", "", "向水利工程管理单位提出变更申请", "经有管辖权的水行政主管部门同意"⟩
theorem rule_1ef748246169_40 (e) :
    evaluate check_1ef748246169_40 e = .opposed ↔ Violated check_1ef748246169_40 e :=
  conflict_iff _ _
example : tests check_1ef748246169_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三十二条（节选）　任何单位和个人不得侵占、损毁、拆除、擅自移动或者使用水文监测设施设备，不得干扰水文监测。
两项禁止
-/
def check_4a58e0a5b1a2_32 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、拆除、擅自移动或者使用水文监测设施设备", "干扰水文监测"⟩
theorem rule_4a58e0a5b1a2_32 (e) :
    evaluate check_4a58e0a5b1a2_32 e = .opposed ↔ Violated check_4a58e0a5b1a2_32 e :=
  conflict_iff _ _
example : tests check_4a58e0a5b1a2_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三十三条（节选）　因重大工程建设影响确需迁移、改建国家基本水文测站和省人民政府水行政主管部门设立的专用水文测站的，建设单位应当在建设项目立项前报请有管理权限的水行政主管部门批准，所需费用由工程建设单位承担。
分句条件义务
-/
def check_4a58e0a5b1a2_33 : Branch := ⟨.d, "因重大工程建设影响确需迁移、改建国家基本水文测站和省人民政府水行政主管部门设立的专用水文测站的", "建设单位", "在建设项目立项前报请有管理权限的水行政主管部门批准，所需费用由工程建设单位承担", ""⟩
theorem rule_4a58e0a5b1a2_33 (e) :
    evaluate check_4a58e0a5b1a2_33 e = .opposed ↔ Violated check_4a58e0a5b1a2_33 e :=
  conflict_iff _ _
example : tests check_4a58e0a5b1a2_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第十三条（节选）　水路运输企业、水路运输服务企业合并、分立或变更经营范围的，应当报经原批准的航务管理机构批准；
分句条件义务
-/
def check_5395ba9b949f_13 : Branch := ⟨.d, "水路运输企业、水路运输服务企业合并、分立或变更经营范围的", "", "报经原批准的航务管理机构批准", ""⟩
theorem rule_5395ba9b949f_13 (e) :
    evaluate check_5395ba9b949f_13 e = .opposed ↔ Violated check_5395ba9b949f_13 e :=
  conflict_iff _ _
example : tests check_5395ba9b949f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十二条（节选）　水电站、水库或其他闸坝因作业可能影响船舶、设施安全的，应当在3日前通知航务管理机构，并协助采取安全保障措施。
条件下的两项义务
-/
def check_5395ba9b949f_22 : Branch := ⟨.dd, "水电站、水库或其他闸坝因作业可能影响船舶、设施安全的", "", "在3日前通知航务管理机构", "协助采取安全保障措施"⟩
theorem rule_5395ba9b949f_22 (e) :
    evaluate check_5395ba9b949f_22 e = .opposed ↔ Violated check_5395ba9b949f_22 e :=
  conflict_iff _ _
example : tests check_5395ba9b949f_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四十六条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境主管部门应当责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施，并通报饮用水供水单位和供水、卫生健康、水行政等部门；
条件下的两项义务
-/
def check_faf4e3e98b56_46 : Branch := ⟨.dd, "饮用水水源受到污染可能威胁供水安全的", "生态环境主管部门", "责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施", "通报饮用水供水单位和供水、卫生健康、水行政等部门"⟩
theorem rule_faf4e3e98b56_46 (e) :
    evaluate check_faf4e3e98b56_46 e = .opposed ↔ Violated check_faf4e3e98b56_46 e :=
  conflict_iff _ _
example : tests check_faf4e3e98b56_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二十六条（节选）　超出职责范围的，应当及时向本级总河长、上一级河湖长或者相关部门报告。
分句条件义务
-/
def check_f73a5d331b4b_26 : Branch := ⟨.d, "超出职责范围的", "", "及时向本级总河长、上一级河湖长或者相关部门报告", ""⟩
theorem rule_f73a5d331b4b_26 (e) :
    evaluate check_f73a5d331b4b_26 e = .opposed ↔ Violated check_f73a5d331b4b_26 e :=
  conflict_iff _ _
example : tests check_f73a5d331b4b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第七条（节选）　经查证属实的，应当对举报人员给予奖励。
分句条件义务
-/
def check_eed328498255_7 : Branch := ⟨.d, "经查证属实的", "", "对举报人员给予奖励", ""⟩
theorem rule_eed328498255_7 (e) :
    evaluate check_eed328498255_7 e = .opposed ↔ Violated check_eed328498255_7 e :=
  conflict_iff _ _
example : tests check_eed328498255_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第十三条（节选）　因经济困难申请法律援助的，申请人应当如实说明经济困难状况，并提交经济状况信息核对授权文书。
条件下的两项义务
-/
def check_7debec27dd99_13 : Branch := ⟨.dd, "因经济困难申请法律援助的", "申请人", "如实说明经济困难状况", "提交经济状况信息核对授权文书"⟩
theorem rule_7debec27dd99_13 (e) :
    evaluate check_7debec27dd99_13 e = .opposed ↔ Violated check_7debec27dd99_13 e :=
  conflict_iff _ _
example : tests check_7debec27dd99_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第二十四条（节选）　需要填报排污登记表的，应当依法填报有关排污信息。
分句条件义务
-/
def check_1c156a77d699_24 : Branch := ⟨.d, "需要填报排污登记表的", "", "依法填报有关排污信息", ""⟩
theorem rule_1c156a77d699_24 (e) :
    evaluate check_1c156a77d699_24 e = .opposed ↔ Violated check_1c156a77d699_24 e :=
  conflict_iff _ _
example : tests check_1c156a77d699_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第七条（节选）　建设卫星导航定位基准站的，建设单位应当按照国家有关规定报省人民政府测绘地理信息主管部门备案，并纳入全省卫星导航定位基准服务系统。
条件下的两项义务
-/
def check_1e26ca2df728_7 : Branch := ⟨.dd, "建设卫星导航定位基准站的", "建设单位", "按照国家有关规定报省人民政府测绘地理信息主管部门备案", "纳入全省卫星导航定位基准服务系统"⟩
theorem rule_1e26ca2df728_7 (e) :
    evaluate check_1e26ca2df728_7 e = .opposed ↔ Violated check_1e26ca2df728_7 e :=
  conflict_iff _ _
example : tests check_1e26ca2df728_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第十六条（节选）　代理经销进口商品的，应当告知代理商的名称、地址及附中文说明；
分句条件义务
-/
def check_4ba3cd5029e6_16 : Branch := ⟨.d, "代理经销进口商品的", "", "告知代理商的名称、地址及附中文说明", ""⟩
theorem rule_4ba3cd5029e6_16 (e) :
    evaluate check_4ba3cd5029e6_16 e = .opposed ↔ Violated check_4ba3cd5029e6_16 e :=
  conflict_iff _ _
example : tests check_4ba3cd5029e6_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二十八条（节选）　无法修复或者丢失的，应当按市场价格折价赔偿。
分句条件义务
-/
def check_4ba3cd5029e6_28 : Branch := ⟨.d, "无法修复或者丢失的", "", "按市场价格折价赔偿", ""⟩
theorem rule_4ba3cd5029e6_28 (e) :
    evaluate check_4ba3cd5029e6_28 e = .opposed ↔ Violated check_4ba3cd5029e6_28 e :=
  conflict_iff _ _
example : tests check_4ba3cd5029e6_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第三十七条（节选）　造成工期延期的，应当承担违约责任。
分句条件义务
-/
def check_4ba3cd5029e6_37 : Branch := ⟨.d, "造成工期延期的", "", "承担违约责任", ""⟩
theorem rule_4ba3cd5029e6_37 (e) :
    evaluate check_4ba3cd5029e6_37 e = .opposed ↔ Violated check_4ba3cd5029e6_37 e :=
  conflict_iff _ _
example : tests check_4ba3cd5029e6_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第五十七条（节选）　对造成消费者损失的，应当督促经营者对消费者作出赔偿。
分句条件义务
-/
def check_4ba3cd5029e6_57 : Branch := ⟨.d, "对造成消费者损失的", "", "督促经营者对消费者作出赔偿", ""⟩
theorem rule_4ba3cd5029e6_57 (e) :
    evaluate check_4ba3cd5029e6_57 e = .opposed ↔ Violated check_4ba3cd5029e6_57 e :=
  conflict_iff _ _
example : tests check_4ba3cd5029e6_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第二十八条（节选）　已经消防设计审查验收或者备案的建设工程发生改建、扩建、改变使用性质等情形的，建设单位应当依法办理相关手续，重新申请消防设计审查验收或者备案。
分句条件义务
-/
def check_f0d06874fe7c_28 : Branch := ⟨.d, "已经消防设计审查验收或者备案的建设工程发生改建、扩建、改变使用性质等情形的", "建设单位", "依法办理相关手续，重新申请消防设计审查验收或者备案", ""⟩
theorem rule_f0d06874fe7c_28 (e) :
    evaluate check_f0d06874fe7c_28 e = .opposed ↔ Violated check_f0d06874fe7c_28 e :=
  conflict_iff _ _
example : tests check_f0d06874fe7c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十一条（节选）　建筑物、场所实行承包、租赁或者委托经营、管理的，当事人应当以书面形式明确各方消防安全责任，严格履行消防安全义务。
分句条件义务
-/
def check_f0d06874fe7c_31 : Branch := ⟨.d, "建筑物、场所实行承包、租赁或者委托经营、管理的", "当事人", "以书面形式明确各方消防安全责任，严格履行消防安全义务", ""⟩
theorem rule_f0d06874fe7c_31 (e) :
    evaluate check_f0d06874fe7c_31 e = .opposed ↔ Violated check_f0d06874fe7c_31 e :=
  conflict_iff _ _
example : tests check_f0d06874fe7c_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十九条（节选）　没有国家标准的，必须符合行业标准和相关要求。
分句条件义务
-/
def check_f0d06874fe7c_39 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准和相关要求", ""⟩
theorem rule_f0d06874fe7c_39 (e) :
    evaluate check_f0d06874fe7c_39 e = .opposed ↔ Violated check_f0d06874fe7c_39 e :=
  conflict_iff _ _
example : tests check_f0d06874fe7c_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十条（节选）　确需撤销的，应当征求省人民政府消防救援部门意见。
分句条件义务
-/
def check_f0d06874fe7c_50 : Branch := ⟨.d, "确需撤销的", "", "征求省人民政府消防救援部门意见", ""⟩
theorem rule_f0d06874fe7c_50 (e) :
    evaluate check_f0d06874fe7c_50 e = .opposed ↔ Violated check_f0d06874fe7c_50 e :=
  conflict_iff _ _
example : tests check_f0d06874fe7c_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第十七条（节选）　对未按照要求落实维护国家安全责任的，市（州）国家安全机关应当责令其整改。
分句条件义务
-/
def check_728a3ac85c09_17 : Branch := ⟨.d, "对未按照要求落实维护国家安全责任的", "市（州）国家安全机关", "责令其整改", ""⟩
theorem rule_728a3ac85c09_17 (e) :
    evaluate check_728a3ac85c09_17 e = .opposed ↔ Violated check_728a3ac85c09_17 e :=
  conflict_iff _ _
example : tests check_728a3ac85c09_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第二十六条（节选）　港口阻塞严重的，港口所在地的港口行政管理部门应当及时采取有效措施进行疏港；
分句条件义务
-/
def check_23adc7135764_26 : Branch := ⟨.d, "港口阻塞严重的", "港口所在地的港口行政管理部门", "及时采取有效措施进行疏港", ""⟩
theorem rule_23adc7135764_26 (e) :
    evaluate check_23adc7135764_26 e = .opposed ↔ Violated check_23adc7135764_26 e :=
  conflict_iff _ _
example : tests check_23adc7135764_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十三条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_faf0861f09f6_13 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_faf0861f09f6_13 (e) :
    evaluate check_faf0861f09f6_13 e = .opposed ↔ Violated check_faf0861f09f6_13 e :=
  conflict_iff _ _
example : tests check_faf0861f09f6_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十七条（节选）　所运输的烟草专卖品不能使用同一运输工具的，应当分别开具准运证。
分句条件义务
-/
def check_faf0861f09f6_17 : Branch := ⟨.d, "所运输的烟草专卖品不能使用同一运输工具的", "", "分别开具准运证", ""⟩
theorem rule_faf0861f09f6_17 (e) :
    evaluate check_faf0861f09f6_17 e = .opposed ↔ Violated check_faf0861f09f6_17 e :=
  conflict_iff _ _
example : tests check_faf0861f09f6_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第三十一条（节选）　新建房屋建筑需要配套建设燃气设施的，应当安装智能燃气计量装置；
分句条件义务
-/
def check_ce5c5d4d2554_31 : Branch := ⟨.d, "新建房屋建筑需要配套建设燃气设施的", "", "安装智能燃气计量装置", ""⟩
theorem rule_ce5c5d4d2554_31 (e) :
    evaluate check_ce5c5d4d2554_31 e = .opposed ↔ Violated check_ce5c5d4d2554_31 e :=
  conflict_iff _ _
example : tests check_ce5c5d4d2554_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第三十三条（节选）　需要通知燃气用户补交少交燃气费的，不得收取因此产生的违约金。
分句条件禁止
-/
def check_ce5c5d4d2554_33 : Branch := ⟨.b, "需要通知燃气用户补交少交燃气费的", "", "收取因此产生的违约金", ""⟩
theorem rule_ce5c5d4d2554_33 (e) :
    evaluate check_ce5c5d4d2554_33 e = .opposed ↔ Violated check_ce5c5d4d2554_33 e :=
  conflict_iff _ _
example : tests check_ce5c5d4d2554_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四十四条（节选）　燃气用户委托第三方实施的，应当按照业主、第三方、燃气经营企业共同商定的设计方案实施，并经燃气经营企业检查合格后通气。
条件下的两项义务
-/
def check_ce5c5d4d2554_44 : Branch := ⟨.dd, "燃气用户委托第三方实施的", "", "按照业主、第三方、燃气经营企业共同商定的设计方案实施", "经燃气经营企业检查合格后通气"⟩
theorem rule_ce5c5d4d2554_44 (e) :
    evaluate check_ce5c5d4d2554_44 e = .opposed ↔ Violated check_ce5c5d4d2554_44 e :=
  conflict_iff _ _
example : tests check_ce5c5d4d2554_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第五十条（节选）　建设单位在开工前，应当查明建设工程施工范围内地下燃气管线的相关情况；
分句条件义务
-/
def check_ce5c5d4d2554_50 : Branch := ⟨.d, "建设单位在开工前", "", "查明建设工程施工范围内地下燃气管线的相关情况", ""⟩
theorem rule_ce5c5d4d2554_50 (e) :
    evaluate check_ce5c5d4d2554_50 e = .opposed ↔ Violated check_ce5c5d4d2554_50 e :=
  conflict_iff _ _
example : tests check_ce5c5d4d2554_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第五十三条（节选）　经劝阻、制止无效的，应当立即告知燃气企业或者向燃气管理、公安机关等有关部门报告。
分句条件义务
-/
def check_ce5c5d4d2554_53 : Branch := ⟨.d, "经劝阻、制止无效的", "", "立即告知燃气企业或者向燃气管理、公安机关等有关部门报告", ""⟩
theorem rule_ce5c5d4d2554_53 (e) :
    evaluate check_ce5c5d4d2554_53 e = .opposed ↔ Violated check_ce5c5d4d2554_53 e :=
  conflict_iff _ _
example : tests check_ce5c5d4d2554_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第五十八条（节选）　业主委员会根据业主共同决定通过招投标方式选聘物业服务人的，应当在街道办事处（乡镇人民政府）或者县（市、区）人民政府住房城乡建设主管部门监督指导下进行；
分句条件义务
-/
def check_c3961b007c34_58 : Branch := ⟨.d, "业主委员会根据业主共同决定通过招投标方式选聘物业服务人的", "", "在街道办事处（乡镇人民政府）或者县（市、区）人民政府住房城乡建设主管部门监督指导下进行", ""⟩
theorem rule_c3961b007c34_58 (e) :
    evaluate check_c3961b007c34_58 e = .opposed ↔ Violated check_c3961b007c34_58 e :=
  conflict_iff _ _
example : tests check_c3961b007c34_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十八条（节选）　物业服务合同解除或者终止后，物业服务人不得以业主欠交物业费、阶段工作未完成、对业主共同决定有异议、其他纠纷未解决等为由拒绝退出及办理交接，不得以任何理由阻挠新物业服务人进场服务。
条件下的两项禁止
-/
def check_c3961b007c34_68 : Branch := ⟨.bb, "物业服务合同解除或者终止后", "物业服务人", "以业主欠交物业费、阶段工作未完成、对业主共同决定有异议、其他纠纷未解决等为由拒绝退出及办理交接", "以任何理由阻挠新物业服务人进场服务"⟩
theorem rule_c3961b007c34_68 (e) :
    evaluate check_c3961b007c34_68 e = .opposed ↔ Violated check_c3961b007c34_68 e :=
  conflict_iff _ _
example : tests check_c3961b007c34_68 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第四十条（节选）　县级以上地方人民政府在突发环境事件应急处置结束后，应当立即组织开展环境损害鉴定评估，并及时将评估结果向社会公布。
条件下的两项义务
-/
def check_e344322d1fe5_40 : Branch := ⟨.dd, "县级以上地方人民政府在突发环境事件应急处置结束后", "", "立即组织开展环境损害鉴定评估", "及时将评估结果向社会公布"⟩
theorem rule_e344322d1fe5_40 (e) :
    evaluate check_e344322d1fe5_40 e = .opposed ↔ Violated check_e344322d1fe5_40 e :=
  conflict_iff _ _
example : tests check_e344322d1fe5_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第五十一条（节选）　发现违法焚烧秸秆的，应当及时制止，并报告县级以上环境保护主管部门及有关部门。
条件下的两项义务
-/
def check_e344322d1fe5_51 : Branch := ⟨.dd, "发现违法焚烧秸秆的", "", "及时制止", "报告县级以上环境保护主管部门及有关部门"⟩
theorem rule_e344322d1fe5_51 (e) :
    evaluate check_e344322d1fe5_51 e = .opposed ↔ Violated check_e344322d1fe5_51 e :=
  conflict_iff _ _
example : tests check_e344322d1fe5_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第三十一条（节选）　技术机构应当对其提出的技术评估意见负责，不得向建设单位、从事生态环境影响评价工作的单位收取任何费用。
义务与禁止
-/
def check_138321ee86d2_31 : Branch := ⟨.db, "", "技术机构", "对其提出的技术评估意见负责", "向建设单位、从事生态环境影响评价工作的单位收取任何费用"⟩
theorem rule_138321ee86d2_31 (e) :
    evaluate check_138321ee86d2_31 e = .opposed ↔ Violated check_138321ee86d2_31 e :=
  conflict_iff _ _
example : tests check_138321ee86d2_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第七条（节选）　任何单位和个人不得阻止或者妨碍依法进行的电信设施建设，不得破坏电信设施、危害电信设施安全。
两项禁止
-/
def check_6a83c535926b_7 : Branch := ⟨.bb, "", "任何单位和个人", "阻止或者妨碍依法进行的电信设施建设", "破坏电信设施、危害电信设施安全"⟩
theorem rule_6a83c535926b_7 (e) :
    evaluate check_6a83c535926b_7 e = .opposed ↔ Violated check_6a83c535926b_7 e :=
  conflict_iff _ _
example : tests check_6a83c535926b_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第二十二条（节选）　电力设施与新建、改建或者扩建工程相互妨碍的，应当以依法批准的建设文件为依据协商解决；
分句条件义务
-/
def check_3d0f2a230e2c_22 : Branch := ⟨.d, "电力设施与新建、改建或者扩建工程相互妨碍的", "", "以依法批准的建设文件为依据协商解决", ""⟩
theorem rule_3d0f2a230e2c_22 (e) :
    evaluate check_3d0f2a230e2c_22 e = .opposed ↔ Violated check_3d0f2a230e2c_22 e :=
  conflict_iff _ _
example : tests check_3d0f2a230e2c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十二条（节选）　物业小区、代收电费单位和受供电人委托的转供电单位不得擅自对用电人拉闸停电，不得提高电价或者加收其他费用。
两项禁止
-/
def check_3d0f2a230e2c_32 : Branch := ⟨.bb, "", "物业小区、代收电费单位和受供电人委托的转供电单位", "擅自对用电人拉闸停电", "提高电价或者加收其他费用"⟩
theorem rule_3d0f2a230e2c_32 (e) :
    evaluate check_3d0f2a230e2c_32 e = .opposed ↔ Violated check_3d0f2a230e2c_32 e :=
  conflict_iff _ _
example : tests check_3d0f2a230e2c_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第四十二条（节选）　造成毁损、灭失的，应当按照国家有关规定给予补偿。
分句条件义务
-/
def check_3d0f2a230e2c_42 : Branch := ⟨.d, "造成毁损、灭失的", "", "按照国家有关规定给予补偿", ""⟩
theorem rule_3d0f2a230e2c_42 (e) :
    evaluate check_3d0f2a230e2c_42 e = .opposed ↔ Violated check_3d0f2a230e2c_42 e :=
  conflict_iff _ _
example : tests check_3d0f2a230e2c_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第十七条（节选）　电梯改造完成后，电梯改造单位应当在电梯显著位置加贴电梯铭牌，标明改造单位名称、许可证编号、额定载重量、改造竣工日期等信息。
分句条件义务
-/
def check_435a94e3f23a_17 : Branch := ⟨.d, "电梯改造完成后", "电梯改造单位", "在电梯显著位置加贴电梯铭牌，标明改造单位名称、许可证编号、额定载重量、改造竣工日期等信息", ""⟩
theorem rule_435a94e3f23a_17 (e) :
    evaluate check_435a94e3f23a_17 e = .opposed ↔ Violated check_435a94e3f23a_17 e :=
  conflict_iff _ _
example : tests check_435a94e3f23a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第三十条（节选）　电梯重新启用的，应当经电梯管理单位自行检查合格后启用。
分句条件义务
-/
def check_435a94e3f23a_30 : Branch := ⟨.d, "电梯重新启用的", "", "经电梯管理单位自行检查合格后启用", ""⟩
theorem rule_435a94e3f23a_30 (e) :
    evaluate check_435a94e3f23a_30 e = .opposed ↔ Violated check_435a94e3f23a_30 e :=
  conflict_iff _ _
example : tests check_435a94e3f23a_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第三十七条（节选）　省外电梯维护保养单位在本省开展电梯维护保养业务或者本省电梯维护保养单位在省内跨市（州）开展电梯维护保养业务的，应当配备与电梯维护保养业务相适应的人员和仪器设备，并通过四川政务服务网向市（州）人民政府市场监管部门提供企业基本信息。
条件下的两项义务
-/
def check_435a94e3f23a_37 : Branch := ⟨.dd, "省外电梯维护保养单位在本省开展电梯维护保养业务或者本省电梯维护保养单位在省内跨市（州）开展电梯维护保养业务的", "", "配备与电梯维护保养业务相适应的人员和仪器设备", "通过四川政务服务网向市（州）人民政府市场监管部门提供企业基本信息"⟩
theorem rule_435a94e3f23a_37 (e) :
    evaluate check_435a94e3f23a_37 e = .opposed ↔ Violated check_435a94e3f23a_37 e :=
  conflict_iff _ _
example : tests check_435a94e3f23a_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第四十一条（节选）　电梯存在严重事故隐患的，电梯检验、检测机构应当立即告知电梯管理单位暂停使用电梯，并立即向电梯所在地县（市、区）人民政府市场监管部门报告。
条件下的两项义务
-/
def check_435a94e3f23a_41 : Branch := ⟨.dd, "电梯存在严重事故隐患的", "电梯检验、检测机构", "立即告知电梯管理单位暂停使用电梯", "立即向电梯所在地县（市、区）人民政府市场监管部门报告"⟩
theorem rule_435a94e3f23a_41 (e) :
    evaluate check_435a94e3f23a_41 e = .opposed ↔ Violated check_435a94e3f23a_41 e :=
  conflict_iff _ _
example : tests check_435a94e3f23a_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第三十六条（节选）　符合受理条件的，应当当场予以登记立案；
分句条件义务
-/
def check_679f42f8e08b_36 : Branch := ⟨.d, "符合受理条件的", "", "当场予以登记立案", ""⟩
theorem rule_679f42f8e08b_36 (e) :
    evaluate check_679f42f8e08b_36 e = .opposed ↔ Violated check_679f42f8e08b_36 e :=
  conflict_iff _ _
example : tests check_679f42f8e08b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第十五条（节选）　探矿权人因故撤销勘查项目或已完成勘查工作或勘查许可证有效期满不申请延续的，应当在勘查许可证有效期内向登记管理机关报告，办理注销登记手续。
分句条件义务
-/
def check_0f49f4e0d995_15 : Branch := ⟨.d, "探矿权人因故撤销勘查项目或已完成勘查工作或勘查许可证有效期满不申请延续的", "", "在勘查许可证有效期内向登记管理机关报告，办理注销登记手续", ""⟩
theorem rule_0f49f4e0d995_15 (e) :
    evaluate check_0f49f4e0d995_15 e = .opposed ↔ Violated check_0f49f4e0d995_15 e :=
  conflict_iff _ _
example : tests check_0f49f4e0d995_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第十九条（节选）　需要设立矿山企业或者需要申请立项的，应当根据划定的矿区范围，按照国家规定办理有关手续。
分句条件义务
-/
def check_0f49f4e0d995_19 : Branch := ⟨.d, "需要设立矿山企业或者需要申请立项的", "", "根据划定的矿区范围，按照国家规定办理有关手续", ""⟩
theorem rule_0f49f4e0d995_19 (e) :
    evaluate check_0f49f4e0d995_19 e = .opposed ↔ Violated check_0f49f4e0d995_19 e :=
  conflict_iff _ _
example : tests check_0f49f4e0d995_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第三十一条（节选）　给他人造成损害的，应当赔偿损失。
分句条件义务
-/
def check_0f49f4e0d995_31 : Branch := ⟨.d, "给他人造成损害的", "", "赔偿损失", ""⟩
theorem rule_0f49f4e0d995_31 (e) :
    evaluate check_0f49f4e0d995_31 e = .opposed ↔ Violated check_0f49f4e0d995_31 e :=
  conflict_iff _ _
example : tests check_0f49f4e0d995_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第四十五条（节选）　因泄露商业秘密给当事人造成损失的，应当依法赔偿。
分句条件义务
-/
def check_0f49f4e0d995_45 : Branch := ⟨.d, "因泄露商业秘密给当事人造成损失的", "", "依法赔偿", ""⟩
theorem rule_0f49f4e0d995_45 (e) :
    evaluate check_0f49f4e0d995_45 e = .opposed ↔ Violated check_0f49f4e0d995_45 e :=
  conflict_iff _ _
example : tests check_0f49f4e0d995_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第十一条（节选）　地方各级人民政府及其有关部门应当严格履行依法向社会作出的政策承诺以及订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_cce8bf4aba01_11 : Branch := ⟨.db, "", "地方各级人民政府及其有关部门", "严格履行依法向社会作出的政策承诺以及订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_cce8bf4aba01_11 (e) :
    evaluate check_cce8bf4aba01_11 e = .opposed ↔ Violated check_cce8bf4aba01_11 e :=
  conflict_iff _ _
example : tests check_cce8bf4aba01_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三十八条（节选）　任何单位不得在法律、法规和国家规定之外增设惩戒措施或者加重惩戒，不得擅自扩大惩戒对象范围。
两项禁止
-/
def check_cce8bf4aba01_38 : Branch := ⟨.bb, "", "任何单位", "在法律、法规和国家规定之外增设惩戒措施或者加重惩戒", "擅自扩大惩戒对象范围"⟩
theorem rule_cce8bf4aba01_38 (e) :
    evaluate check_cce8bf4aba01_38 e = .opposed ↔ Violated check_cce8bf4aba01_38 e :=
  conflict_iff _ _
example : tests check_cce8bf4aba01_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第五十条（节选）　公共信用信息提供单位发现其向社会信用信息平台提供的信用信息存在错误、遗漏的，应当及时更正、补充、删除，并将更改后的信息在三个工作日内报送社会信用信息平台。
条件下的两项义务
-/
def check_cce8bf4aba01_50 : Branch := ⟨.dd, "公共信用信息提供单位发现其向社会信用信息平台提供的信用信息存在错误、遗漏的", "", "及时更正、补充、删除", "将更改后的信息在三个工作日内报送社会信用信息平台"⟩
theorem rule_cce8bf4aba01_50 (e) :
    evaluate check_cce8bf4aba01_50 e = .opposed ↔ Violated check_cce8bf4aba01_50 e :=
  conflict_iff _ _
example : tests check_cce8bf4aba01_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第五十四条（节选）　失信信息因公示期限届满、信用信息修复等原因停止公示的，采集、使用该信用信息的信用服务机构等单位应当停止使用，并及时在其对外提供服务的系统上撤除该失信信息。
条件下的两项义务
-/
def check_cce8bf4aba01_54 : Branch := ⟨.dd, "失信信息因公示期限届满、信用信息修复等原因停止公示的", "采集、使用该信用信息的信用服务机构等单位", "停止使用", "及时在其对外提供服务的系统上撤除该失信信息"⟩
theorem rule_cce8bf4aba01_54 (e) :
    evaluate check_cce8bf4aba01_54 e = .opposed ↔ Violated check_cce8bf4aba01_54 e :=
  conflict_iff _ _
example : tests check_cce8bf4aba01_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第二十八条（节选）　符合法律援助条件的，法律援助机构应当依法为其提供法律援助。
分句条件义务
-/
def check_04f118b6afa8_28 : Branch := ⟨.d, "符合法律援助条件的", "法律援助机构", "依法为其提供法律援助", ""⟩
theorem rule_04f118b6afa8_28 (e) :
    evaluate check_04f118b6afa8_28 e = .opposed ↔ Violated check_04f118b6afa8_28 e :=
  conflict_iff _ _
example : tests check_04f118b6afa8_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十二条（节选）　纠纷化解单位、组织在受理纠纷时，应当向当事人告知纠纷化解途径的时效、成本和风险，引导当事人依法理性选择成本较低、对抗性较弱、有利于修复关系的方式化解纠纷。
分句条件义务
-/
def check_626c251a338b_32 : Branch := ⟨.d, "纠纷化解单位、组织在受理纠纷时", "", "向当事人告知纠纷化解途径的时效、成本和风险，引导当事人依法理性选择成本较低、对抗性较弱、有利于修复关系的方式化解纠纷", ""⟩
theorem rule_626c251a338b_32 (e) :
    evaluate check_626c251a338b_32 e = .opposed ↔ Violated check_626c251a338b_32 e :=
  conflict_iff _ _
example : tests check_626c251a338b_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十条（节选）　红十字会接受财产捐赠后，应当将受赠财产登记造册，妥善保管。
分句条件义务
-/
def check_1228c84fcc44_30 : Branch := ⟨.d, "红十字会接受财产捐赠后", "", "将受赠财产登记造册，妥善保管", ""⟩
theorem rule_1228c84fcc44_30 (e) :
    evaluate check_1228c84fcc44_30 e = .opposed ↔ Violated check_1228c84fcc44_30 e :=
  conflict_iff _ _
example : tests check_1228c84fcc44_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第三十七条（节选）　县级以上地方人民政府及公安、民政、自然资源、住房城乡建设、交通运输、文化和旅游、测绘地理信息等部门开发公众服务平台、建设公共交通站台、设置旅游交通标识时，应当包含不可移动红色资源标识；
分句条件义务
-/
def check_0896c3aaf8a9_37 : Branch := ⟨.d, "县级以上地方人民政府及公安、民政、自然资源、住房城乡建设、交通运输、文化和旅游、测绘地理信息等部门开发公众服务平台、建设公共交通站台、设置旅游交通标识时", "", "包含不可移动红色资源标识", ""⟩
theorem rule_0896c3aaf8a9_37 (e) :
    evaluate check_0896c3aaf8a9_37 e = .opposed ↔ Violated check_0896c3aaf8a9_37 e :=
  conflict_iff _ _
example : tests check_0896c3aaf8a9_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第三十三条（节选）　县级以上地方人民政府在制定城市总体规划、控制性详细规划时，应当按照人均用地不少于0.1平方米的标准，分区分级规划设置养老服务设施。
分句条件义务
-/
def check_8a406e4094cf_33 : Branch := ⟨.d, "县级以上地方人民政府在制定城市总体规划、控制性详细规划时", "", "按照人均用地不少于0.1平方米的标准，分区分级规划设置养老服务设施", ""⟩
theorem rule_8a406e4094cf_33 (e) :
    evaluate check_8a406e4094cf_33 e = .opposed ↔ Violated check_8a406e4094cf_33 e :=
  conflict_iff _ _
example : tests check_8a406e4094cf_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四十三条（节选）　养老机构及其工作人员应当依据法律、法规、服务协议履行义务，不得以任何方式侵犯老年人的权益。
义务与禁止
-/
def check_8a406e4094cf_43 : Branch := ⟨.db, "", "养老机构及其工作人员", "依据法律、法规、服务协议履行义务", "以任何方式侵犯老年人的权益"⟩
theorem rule_8a406e4094cf_43 (e) :
    evaluate check_8a406e4094cf_43 e = .opposed ↔ Violated check_8a406e4094cf_43 e :=
  conflict_iff _ _
example : tests check_8a406e4094cf_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三条（节选）　发现存在环境问题的，应当及时处理或者向有关部门报告。
分句条件义务
-/
def check_e9444439b58a_3 : Branch := ⟨.d, "发现存在环境问题的", "", "及时处理或者向有关部门报告", ""⟩
theorem rule_e9444439b58a_3 (e) :
    evaluate check_e9444439b58a_3 e = .opposed ↔ Violated check_e9444439b58a_3 e :=
  conflict_iff _ _
example : tests check_e9444439b58a_3 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十四条（节选）　已造成损害的，应当限期治理。
分句条件义务
-/
def check_b90efb018fd0_24 : Branch := ⟨.d, "已造成损害的", "", "限期治理", ""⟩
theorem rule_b90efb018fd0_24 (e) :
    evaluate check_b90efb018fd0_24 e = .opposed ↔ Violated check_b90efb018fd0_24 e :=
  conflict_iff _ _
example : tests check_b90efb018fd0_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十六条（节选）　航道上的桥梁、水闸、管道、缆线等建筑物、构筑物不符合航道规划等级通航标准和技术规范的，县级以上地方人民政府应当组织有关部门提出改建、扩建的具体计划，并组织逐步实施。
条件下的两项义务
-/
def check_ffaa3a4b6ce0_26 : Branch := ⟨.dd, "航道上的桥梁、水闸、管道、缆线等建筑物、构筑物不符合航道规划等级通航标准和技术规范的", "县级以上地方人民政府", "组织有关部门提出改建、扩建的具体计划", "组织逐步实施"⟩
theorem rule_ffaa3a4b6ce0_26 (e) :
    evaluate check_ffaa3a4b6ce0_26 e = .opposed ↔ Violated check_ffaa3a4b6ce0_26 e :=
  conflict_iff _ _
example : tests check_ffaa3a4b6ce0_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十七条（节选）　从事采砂、打捞、钻探等作业影响航道的，作业单位应当设置、维护专用航标，并承担相应费用。
条件下的两项义务
-/
def check_ffaa3a4b6ce0_27 : Branch := ⟨.dd, "从事采砂、打捞、钻探等作业影响航道的", "作业单位", "设置、维护专用航标", "承担相应费用"⟩
theorem rule_ffaa3a4b6ce0_27 (e) :
    evaluate check_ffaa3a4b6ce0_27 e = .opposed ↔ Violated check_ffaa3a4b6ce0_27 e :=
  conflict_iff _ _
example : tests check_ffaa3a4b6ce0_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第十一条（节选）　各地在利用经审定合格的新蚕品种时，应当经区域性试验和论证；
分句条件义务
-/
def check_d25c6b33b03c_11 : Branch := ⟨.d, "各地在利用经审定合格的新蚕品种时", "", "经区域性试验和论证", ""⟩
theorem rule_d25c6b33b03c_11 (e) :
    evaluate check_d25c6b33b03c_11 e = .opposed ↔ Violated check_d25c6b33b03c_11 e :=
  conflict_iff _ _
example : tests check_d25c6b33b03c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十条（节选）　计量检定机构和计量公正服务机构不得对未作检定、校准、测试的项目出具检定、校准、测试数据，不得伪造检定、校准、测试数据。
两项禁止
-/
def check_1cb93e0d50bb_20 : Branch := ⟨.bb, "", "计量检定机构和计量公正服务机构", "对未作检定、校准、测试的项目出具检定、校准、测试数据", "伪造检定、校准、测试数据"⟩
theorem rule_1cb93e0d50bb_20 (e) :
    evaluate check_1cb93e0d50bb_20 e = .opposed ↔ Violated check_1cb93e0d50bb_20 e :=
  conflict_iff _ _
example : tests check_1cb93e0d50bb_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十条（节选）　任何单位或个人不得拒绝、阻碍计量行政部门执法人员依法进行的计量监督检查，不得擅自处理、转移封存的计量器具。
两项禁止
-/
def check_1cb93e0d50bb_30 : Branch := ⟨.bb, "", "任何单位或个人", "拒绝、阻碍计量行政部门执法人员依法进行的计量监督检查", "擅自处理、转移封存的计量器具"⟩
theorem rule_1cb93e0d50bb_30 (e) :
    evaluate check_1cb93e0d50bb_30 e = .opposed ↔ Violated check_1cb93e0d50bb_30 e :=
  conflict_iff _ _
example : tests check_1cb93e0d50bb_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第二十条（节选）　拒不执行的，县级以上地方人民政府财政部门应当按照规定暂停财政拨款或者停止拨付与违法行为直接相关的款项；
分句条件义务
-/
def check_5fe52c96f18d_20 : Branch := ⟨.d, "拒不执行的", "县级以上地方人民政府财政部门", "按照规定暂停财政拨款或者停止拨付与违法行为直接相关的款项", ""⟩
theorem rule_5fe52c96f18d_20 (e) :
    evaluate check_5fe52c96f18d_20 e = .opposed ↔ Violated check_5fe52c96f18d_20 e :=
  conflict_iff _ _
example : tests check_5fe52c96f18d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第二十一条（节选）　对有财政、财务、会计违法行为的，县级以上地方人民政府财政部门和有关部门应当依法依规作出处理、处罚；
分句条件义务
-/
def check_5fe52c96f18d_21 : Branch := ⟨.d, "对有财政、财务、会计违法行为的", "县级以上地方人民政府财政部门和有关部门", "依法依规作出处理、处罚", ""⟩
theorem rule_5fe52c96f18d_21 (e) :
    evaluate check_5fe52c96f18d_21 e = .opposed ↔ Violated check_5fe52c96f18d_21 e :=
  conflict_iff _ _
example : tests check_5fe52c96f18d_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第二十六条（节选）　财会监督人员不得泄露知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息，不得将检查中取得的材料用于与检查工作无关的事项。
两项禁止
-/
def check_5fe52c96f18d_26 : Branch := ⟨.bb, "", "财会监督人员", "泄露知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息", "将检查中取得的材料用于与检查工作无关的事项"⟩
theorem rule_5fe52c96f18d_26 (e) :
    evaluate check_5fe52c96f18d_26 e = .opposed ↔ Violated check_5fe52c96f18d_26 e :=
  conflict_iff _ _
example : tests check_5fe52c96f18d_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第十七条（节选）　按照国家有关规定需要报批的，应当报批。
分句条件义务
-/
def check_1efee7485f97_17 : Branch := ⟨.d, "按照国家有关规定需要报批的", "", "报批", ""⟩
theorem rule_1efee7485f97_17 (e) :
    evaluate check_1efee7485f97_17 e = .opposed ↔ Violated check_1efee7485f97_17 e :=
  conflict_iff _ _
example : tests check_1efee7485f97_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第五十三条（节选）　城乡建设、旅游发展中涉及文化遗产的，应当依法加强保护和管理，不得对文化遗产造成损害。
条件下的义务与禁止
-/
def check_f328f43bb027_53 : Branch := ⟨.db, "城乡建设、旅游发展中涉及文化遗产的", "", "依法加强保护和管理", "对文化遗产造成损害"⟩
theorem rule_f328f43bb027_53 (e) :
    evaluate check_f328f43bb027_53 e = .opposed ↔ Violated check_f328f43bb027_53 e :=
  conflict_iff _ _
example : tests check_f328f43bb027_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十九条（节选）　未依法进行生态环境影响评价的，不得开工建设。
分句条件禁止
-/
def check_a693e8884dc3_39 : Branch := ⟨.b, "未依法进行生态环境影响评价的", "", "开工建设", ""⟩
theorem rule_a693e8884dc3_39 (e) :
    evaluate check_a693e8884dc3_39 e = .opposed ↔ Violated check_a693e8884dc3_39 e :=
  conflict_iff _ _
example : tests check_a693e8884dc3_39 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第十三条（节选）　班车客运、包车客运车辆每日单程运行里程超过四百公里（高速公路直达客运超过六百公里）的，应当配备两名以上驾驶员，并严格执行国家相关安全管理规定。
条件下的两项义务
-/
def check_64d4165d6897_13 : Branch := ⟨.dd, "班车客运、包车客运车辆每日单程运行里程超过四百公里（高速公路直达客运超过六百公里）的", "", "配备两名以上驾驶员", "严格执行国家相关安全管理规定"⟩
theorem rule_64d4165d6897_13 (e) :
    evaluate check_64d4165d6897_13 e = .opposed ↔ Violated check_64d4165d6897_13 e :=
  conflict_iff _ _
example : tests check_64d4165d6897_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第四十条（节选）　承接机动车二级维护、总成修理、整车修理的，应当与托修方签订维修合同，并按规定建立维修档案。
条件下的两项义务
-/
def check_64d4165d6897_40 : Branch := ⟨.dd, "承接机动车二级维护、总成修理、整车修理的", "", "与托修方签订维修合同", "按规定建立维修档案"⟩
theorem rule_64d4165d6897_40 (e) :
    evaluate check_64d4165d6897_40 e = .opposed ↔ Violated check_64d4165d6897_40 e :=
  conflict_iff _ _
example : tests check_64d4165d6897_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第四十八条（节选）　客车租赁经营者不得从事经营性运输，不得向承租人提供或者变相提供驾驶劳务。
两项禁止
-/
def check_64d4165d6897_48 : Branch := ⟨.bb, "", "客车租赁经营者", "从事经营性运输", "向承租人提供或者变相提供驾驶劳务"⟩
theorem rule_64d4165d6897_48 (e) :
    evaluate check_64d4165d6897_48 e = .opposed ↔ Violated check_64d4165d6897_48 e :=
  conflict_iff _ _
example : tests check_64d4165d6897_48 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第二十七条（节选）　接收邮件的单位和人员在接收邮政企业投交的邮件时，应当当面核对、签收，并承担保护和及时、准确递送的责任；
条件下的两项义务
-/
def check_128215ca4c03_27 : Branch := ⟨.dd, "接收邮件的单位和人员在接收邮政企业投交的邮件时", "", "当面核对、签收", "承担保护和及时、准确递送的责任"⟩
theorem rule_128215ca4c03_27 (e) :
    evaluate check_128215ca4c03_27 e = .opposed ↔ Violated check_128215ca4c03_27 e :=
  conflict_iff _ _
example : tests check_128215ca4c03_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十三条（节选）　未经许可，任何单位和个人不得经营快递业务。
分句条件禁止
-/
def check_128215ca4c03_33 : Branch := ⟨.b, "未经许可", "任何单位和个人", "经营快递业务", ""⟩
theorem rule_128215ca4c03_33 (e) :
    evaluate check_128215ca4c03_33 e = .opposed ↔ Violated check_128215ca4c03_33 e :=
  conflict_iff _ _
example : tests check_128215ca4c03_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第三十四条（节选）　对查证属实的，应当给予奖励，并为举报人保密。
条件下的两项义务
-/
def check_c970b2b2d406_34 : Branch := ⟨.dd, "对查证属实的", "", "给予奖励", "为举报人保密"⟩
theorem rule_c970b2b2d406_34 (e) :
    evaluate check_c970b2b2d406_34 e = .opposed ↔ Violated check_c970b2b2d406_34 e :=
  conflict_iff _ _
example : tests check_c970b2b2d406_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第十二条（节选）　生态环境主管部门在审批生态环境影响报告书、生态环境影响报告表时，应当事先征求野生植物保护主管部门的意见。
分句条件义务
-/
def check_8672e15a2269_12 : Branch := ⟨.d, "生态环境主管部门在审批生态环境影响报告书、生态环境影响报告表时", "", "事先征求野生植物保护主管部门的意见", ""⟩
theorem rule_8672e15a2269_12 (e) :
    evaluate check_8672e15a2269_12 e = .opposed ↔ Violated check_8672e15a2269_12 e :=
  conflict_iff _ _
example : tests check_8672e15a2269_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第十九条（节选）　对于发生扩散的，引进单位应当及时采取清除或其他补救措施，并及时向审批部门及所在地县级人民政府野生植物保护主管部门报告。
条件下的两项义务
-/
def check_8672e15a2269_19 : Branch := ⟨.dd, "对于发生扩散的", "引进单位", "及时采取清除或其他补救措施", "及时向审批部门及所在地县级人民政府野生植物保护主管部门报告"⟩
theorem rule_8672e15a2269_19 (e) :
    evaluate check_8672e15a2269_19 e = .opposed ↔ Violated check_8672e15a2269_19 e :=
  conflict_iff _ _
example : tests check_8672e15a2269_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第十条（节选）　对不属于本部门职责的，应当及时移送有关部门处理。
分句条件义务
-/
def check_48c372b2187b_10 : Branch := ⟨.d, "对不属于本部门职责的", "", "及时移送有关部门处理", ""⟩
theorem rule_48c372b2187b_10 (e) :
    evaluate check_48c372b2187b_10 e = .opposed ↔ Violated check_48c372b2187b_10 e :=
  conflict_iff _ _
example : tests check_48c372b2187b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第十九条（节选）　给铁路运输企业造成损失的，应当依法给予赔偿。
分句条件义务
-/
def check_48c372b2187b_19 : Branch := ⟨.d, "给铁路运输企业造成损失的", "", "依法给予赔偿", ""⟩
theorem rule_48c372b2187b_19 (e) :
    evaluate check_48c372b2187b_19 e = .opposed ↔ Violated check_48c372b2187b_19 e :=
  conflict_iff _ _
example : tests check_48c372b2187b_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二十八条（节选）　丧失使用价值或者存在安全隐患的，应当依法予以拆除或者填堵。
分句条件义务
-/
def check_48c372b2187b_28 : Branch := ⟨.d, "丧失使用价值或者存在安全隐患的", "", "依法予以拆除或者填堵", ""⟩
theorem rule_48c372b2187b_28 (e) :
    evaluate check_48c372b2187b_28 e = .opposed ↔ Violated check_48c372b2187b_28 e :=
  conflict_iff _ _
example : tests check_48c372b2187b_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第三十四条（节选）　铁路运输企业依法使用的无线电频率受到有害干扰的，应当立即采取排查措施并报告无线电管理机构、铁路监督管理机构；
分句条件义务
-/
def check_48c372b2187b_34 : Branch := ⟨.d, "铁路运输企业依法使用的无线电频率受到有害干扰的", "", "立即采取排查措施并报告无线电管理机构、铁路监督管理机构", ""⟩
theorem rule_48c372b2187b_34 (e) :
    evaluate check_48c372b2187b_34 e = .opposed ↔ Violated check_48c372b2187b_34 e :=
  conflict_iff _ _
example : tests check_48c372b2187b_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第三十八条（节选）　不属于职责范围内的，应当立即通报铁路运输企业和铁路监督管理机构处理。
分句条件义务
-/
def check_48c372b2187b_38 : Branch := ⟨.d, "不属于职责范围内的", "", "立即通报铁路运输企业和铁路监督管理机构处理", ""⟩
theorem rule_48c372b2187b_38 (e) :
    evaluate check_48c372b2187b_38 e = .opposed ↔ Violated check_48c372b2187b_38 e :=
  conflict_iff _ _
example : tests check_48c372b2187b_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十五条（节选）　阆中市规划主管部门在对古城保护区内的建设项目作出规划许可之前，应当征求阆中古城保护管理机构、古城保护专家委员会和有关部门的意见；
分句条件义务
-/
def check_0ee331bcb530_15 : Branch := ⟨.d, "阆中市规划主管部门在对古城保护区内的建设项目作出规划许可之前", "", "征求阆中古城保护管理机构、古城保护专家委员会和有关部门的意见", ""⟩
theorem rule_0ee331bcb530_15 (e) :
    evaluate check_0ee331bcb530_15 e = .opposed ↔ Violated check_0ee331bcb530_15 e :=
  conflict_iff _ _
example : tests check_0ee331bcb530_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第四条（节选）　情况紧急时，应当立即动员、组织受威胁人员避险转移。
分句条件义务
-/
def check_56826fc4c561_4 : Branch := ⟨.d, "情况紧急时", "", "立即动员、组织受威胁人员避险转移", ""⟩
theorem rule_56826fc4c561_4 (e) :
    evaluate check_56826fc4c561_4 e = .opposed ↔ Violated check_56826fc4c561_4 e :=
  conflict_iff _ _
example : tests check_56826fc4c561_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第四十条（节选）　对职工造成损害的，企业应当依法承担赔偿责任。
分句条件义务
-/
def check_88b13df21348_40 : Branch := ⟨.d, "对职工造成损害的", "企业", "依法承担赔偿责任", ""⟩
theorem rule_88b13df21348_40 (e) :
    evaluate check_88b13df21348_40 e = .opposed ↔ Violated check_88b13df21348_40 e :=
  conflict_iff _ _
example : tests check_88b13df21348_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十三条（节选）　地方各级人民政府及其有关部门不得违法设立非税收入项目，不得违法改变非税收入项目征收标准或者擅自调整非税收入项目征收范围。
两项禁止
-/
def check_9285a0a8458d_13 : Branch := ⟨.bb, "", "地方各级人民政府及其有关部门", "违法设立非税收入项目", "违法改变非税收入项目征收标准或者擅自调整非税收入项目征收范围"⟩
theorem rule_9285a0a8458d_13 (e) :
    evaluate check_9285a0a8458d_13 e = .opposed ↔ Violated check_9285a0a8458d_13 e :=
  conflict_iff _ _
example : tests check_9285a0a8458d_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四十二条（节选）　决算草案未获得通过的，本级人民政府应当依法重新编制决算草案，提请下一次本级人民代表大会常务委员会会议审查和批准。
分句条件义务
-/
def check_d224da2c6165_42 : Branch := ⟨.d, "决算草案未获得通过的", "本级人民政府", "依法重新编制决算草案，提请下一次本级人民代表大会常务委员会会议审查和批准", ""⟩
theorem rule_d224da2c6165_42 (e) :
    evaluate check_d224da2c6165_42 e = .opposed ↔ Violated check_d224da2c6165_42 e :=
  conflict_iff _ _
example : tests check_d224da2c6165_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十一条（节选）　风景名胜区批准设立并公布后，风景名胜区管理机构应当在风景名胜区主要入口建立入口标志并按批准的范围立桩，标明区界。
分句条件义务
-/
def check_176ca4b79cef_11 : Branch := ⟨.d, "风景名胜区批准设立并公布后", "风景名胜区管理机构", "在风景名胜区主要入口建立入口标志并按批准的范围立桩，标明区界", ""⟩
theorem rule_176ca4b79cef_11 (e) :
    evaluate check_176ca4b79cef_11 e = .opposed ↔ Violated check_176ca4b79cef_11 e :=
  conflict_iff _ _
example : tests check_176ca4b79cef_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十八条（节选）　涉及重大公共利益或者与他人有重大利害关系的，应当进行听证。
分句条件义务
-/
def check_176ca4b79cef_18 : Branch := ⟨.d, "涉及重大公共利益或者与他人有重大利害关系的", "", "进行听证", ""⟩
theorem rule_176ca4b79cef_18 (e) :
    evaluate check_176ca4b79cef_18 e = .opposed ↔ Violated check_176ca4b79cef_18 e :=
  conflict_iff _ _
example : tests check_176ca4b79cef_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十八条（节选）　风景名胜区管理机构不得从事以营利为目的的经营活动，不得将规划、管理和监督等行政管理职能委托给企业或者个人行使。
两项禁止
-/
def check_176ca4b79cef_38 : Branch := ⟨.bb, "", "风景名胜区管理机构", "从事以营利为目的的经营活动", "将规划、管理和监督等行政管理职能委托给企业或者个人行使"⟩
theorem rule_176ca4b79cef_38 (e) :
    evaluate check_176ca4b79cef_38 e = .opposed ↔ Violated check_176ca4b79cef_38 e :=
  conflict_iff _ _
example : tests check_176ca4b79cef_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第十二条（节选）　县级以上地方人民政府市场监督管理部门或者其他相关部门收到举报后，应当依法及时处理并对举报人的信息予以保密，保护举报人的合法权益。
分句条件义务
-/
def check_d040942681ff_12 : Branch := ⟨.d, "县级以上地方人民政府市场监督管理部门或者其他相关部门收到举报后", "", "依法及时处理并对举报人的信息予以保密，保护举报人的合法权益", ""⟩
theorem rule_d040942681ff_12 (e) :
    evaluate check_d040942681ff_12 e = .opposed ↔ Violated check_d040942681ff_12 e :=
  conflict_iff _ _
example : tests check_d040942681ff_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第六十八条（节选）　被采样单位应当配合开展样品采集、数据收集工作，不得隐瞒、拒绝或者阻挠。
义务与禁止
-/
def check_d040942681ff_68 : Branch := ⟨.db, "", "被采样单位", "配合开展样品采集、数据收集工作", "隐瞒、拒绝或者阻挠"⟩
theorem rule_d040942681ff_68 (e) :
    evaluate check_d040942681ff_68 e = .opposed ↔ Violated check_d040942681ff_68 e :=
  conflict_iff _ _
example : tests check_d040942681ff_68 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第三十五条（节选）　发生饮用水水源污染事故后，所在地人民政府应当及时启动饮用水水源污染事故应急预案；
分句条件义务
-/
def check_9a7ad601dfb4_35 : Branch := ⟨.d, "发生饮用水水源污染事故后", "所在地人民政府", "及时启动饮用水水源污染事故应急预案", ""⟩
theorem rule_9a7ad601dfb4_35 (e) :
    evaluate check_9a7ad601dfb4_35 e = .opposed ↔ Violated check_9a7ad601dfb4_35 e :=
  conflict_iff _ _
example : tests check_9a7ad601dfb4_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_e5669cdbddaf_17 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_e5669cdbddaf_17 (e) :
    evaluate check_e5669cdbddaf_17 e = .opposed ↔ Violated check_e5669cdbddaf_17 e :=
  conflict_iff _ _
example : tests check_e5669cdbddaf_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十九条（节选）　影响交通安全的，省人民政府交通运输主管部门应当征得公安机关交通管理部门同意后批准。
分句条件义务
-/
def check_e5669cdbddaf_19 : Branch := ⟨.d, "影响交通安全的", "省人民政府交通运输主管部门", "征得公安机关交通管理部门同意后批准", ""⟩
theorem rule_e5669cdbddaf_19 (e) :
    evaluate check_e5669cdbddaf_19 e = .opposed ↔ Violated check_e5669cdbddaf_19 e :=
  conflict_iff _ _
example : tests check_e5669cdbddaf_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第二十二条（节选）　发现不符合有关技术标准和车辆通行安全要求的，应当及时维修，并向社会公告。
条件下的两项义务
-/
def check_e5669cdbddaf_22 : Branch := ⟨.dd, "发现不符合有关技术标准和车辆通行安全要求的", "", "及时维修", "向社会公告"⟩
theorem rule_e5669cdbddaf_22 (e) :
    evaluate check_e5669cdbddaf_22 e = .opposed ↔ Violated check_e5669cdbddaf_22 e :=
  conflict_iff _ _
example : tests check_e5669cdbddaf_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第四十二条（节选）　影响交通安全的，省人民政府交通运输主管部门应当征求公安机关交通管理部门的意见。
分句条件义务
-/
def check_e5669cdbddaf_42 : Branch := ⟨.d, "影响交通安全的", "省人民政府交通运输主管部门", "征求公安机关交通管理部门的意见", ""⟩
theorem rule_e5669cdbddaf_42 (e) :
    evaluate check_e5669cdbddaf_42 e = .opposed ↔ Violated check_e5669cdbddaf_42 e :=
  conflict_iff _ _
example : tests check_e5669cdbddaf_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第四十七条（节选）　影响交通安全情形消除后，应当立即恢复交通，并及时发布相关信息。
条件下的两项义务
-/
def check_e5669cdbddaf_47 : Branch := ⟨.dd, "影响交通安全情形消除后", "", "立即恢复交通", "及时发布相关信息"⟩
theorem rule_e5669cdbddaf_47 (e) :
    evaluate check_e5669cdbddaf_47 e = .opposed ↔ Violated check_e5669cdbddaf_47 e :=
  conflict_iff _ _
example : tests check_e5669cdbddaf_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
