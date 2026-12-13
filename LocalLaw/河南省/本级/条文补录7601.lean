import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十一条（节选）　自贸试验区应当建设海关、外汇、税务和商务等跨部门的综合管理服务平台，
正向行为及其限定核对
-/
def check_47349151b751_21 : Rule :=
  ⟨"自贸试验区", .duty, none, "建设", "海关、外汇、税务和商务等跨部门的综合管理服务平台"⟩
theorem rule_47349151b751_21 (e : Evidence) :
    review check_47349151b751_21 e = .fulfilled ∨ review check_47349151b751_21 e = .exercised ∨
      review check_47349151b751_21 e = .prohibited ↔ occurred check_47349151b751_21 e :=
  event_iff check_47349151b751_21 e
example : tests check_47349151b751_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十三条（节选）　自贸试验区应当发展贸易新业态、新模式，
正向行为及其限定核对
-/
def check_47349151b751_23 : Rule :=
  ⟨"自贸试验区", .duty, none, "发展", "贸易新业态、新模式"⟩
theorem rule_47349151b751_23 (e : Evidence) :
    review check_47349151b751_23 e = .fulfilled ∨ review check_47349151b751_23 e = .exercised ∨
      review check_47349151b751_23 e = .prohibited ↔ occurred check_47349151b751_23 e :=
  event_iff check_47349151b751_23 e
example : tests check_47349151b751_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十一条（节选）　降低自贸试验区内企业用电、用气、用热、用水等成本，供电、供气、供热、供水等公用企事业单位应当优化报装流程，
正向行为及其限定核对
-/
def check_47349151b751_51 : Rule :=
  ⟨"降低自贸试验区内企业用电、用气、用热、用水等成本，供电、供气、供热、供水等公用企事业单位", .duty, none, "优化", "报装流程"⟩
theorem rule_47349151b751_51 (e : Evidence) :
    review check_47349151b751_51 e = .fulfilled ∨ review check_47349151b751_51 e = .exercised ∨
      review check_47349151b751_51 e = .prohibited ↔ occurred check_47349151b751_51 e :=
  event_iff check_47349151b751_51 e
example : tests check_47349151b751_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十六条（节选）　中原农谷应当进行种子产业技术基础研究，
正向行为及其限定核对
-/
def check_1fe9cc259ca2_16 : Rule :=
  ⟨"中原农谷", .duty, none, "进行", "种子产业技术基础研究"⟩
theorem rule_1fe9cc259ca2_16 (e : Evidence) :
    review check_1fe9cc259ca2_16 e = .fulfilled ∨ review check_1fe9cc259ca2_16 e = .exercised ∨
      review check_1fe9cc259ca2_16 e = .prohibited ↔ occurred check_1fe9cc259ca2_16 e :=
  event_iff check_1fe9cc259ca2_16 e
example : tests check_1fe9cc259ca2_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文节选
第六条（节选）　省人民政府在审批中原科技城总体规划前，应当提请省人民代表大会常务委员会审议，
正向行为及其限定核对
-/
def check_118ab34e5335_6 : Rule :=
  ⟨"省人民政府在审批中原科技城总体规划前，", .duty, none, "提请", "省人民代表大会常务委员会审议"⟩
theorem rule_118ab34e5335_6 (e : Evidence) :
    review check_118ab34e5335_6 e = .fulfilled ∨ review check_118ab34e5335_6 e = .exercised ∨
      review check_118ab34e5335_6 e = .prohibited ↔ occurred check_118ab34e5335_6 e :=
  event_iff check_118ab34e5335_6 e
example : tests check_118ab34e5335_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第四条（节选）　专门委员会应当贯彻落实党中央决策部署和省委、省人大常委会党组的决定和要求，
正向行为及其限定核对
-/
def check_5030e1fb82bc_4 : Rule :=
  ⟨"专门委员会", .duty, none, "贯彻", "落实党中央决策部署和省委、省人大常委会党组的决定和要求"⟩
theorem rule_5030e1fb82bc_4 (e : Evidence) :
    review check_5030e1fb82bc_4 e = .fulfilled ∨ review check_5030e1fb82bc_4 e = .exercised ∨
      review check_5030e1fb82bc_4 e = .prohibited ↔ occurred check_5030e1fb82bc_4 e :=
  event_iff check_5030e1fb82bc_4 e
example : tests check_5030e1fb82bc_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第十九条（节选）　办理过程中，承办单位应当确定专人加强与代表的沟通、联系，
正向行为及其限定核对
-/
def check_399f28a2a29b_19 : Rule :=
  ⟨"办理过程中，承办单位", .duty, none, "确定", "专人加强与代表的沟通、联系"⟩
theorem rule_399f28a2a29b_19 (e : Evidence) :
    review check_399f28a2a29b_19 e = .fulfilled ∨ review check_399f28a2a29b_19 e = .exercised ∨
      review check_399f28a2a29b_19 e = .prohibited ↔ occurred check_399f28a2a29b_19 e :=
  event_iff check_399f28a2a29b_19 e
example : tests check_399f28a2a29b_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十五条（节选）　提请省人大常委会集中任命的地方国家机关工作人员，任前应当进行法律知识测试，
正向行为及其限定核对
-/
def check_a3d9d05d8c08_35 : Rule :=
  ⟨"提请省人大常委会集中任命的地方国家机关工作人员，任前", .duty, none, "进行", "法律知识测试"⟩
theorem rule_a3d9d05d8c08_35 (e : Evidence) :
    review check_a3d9d05d8c08_35 e = .fulfilled ∨ review check_a3d9d05d8c08_35 e = .exercised ∨
      review check_a3d9d05d8c08_35 e = .prohibited ↔ occurred check_a3d9d05d8c08_35 e :=
  event_iff check_a3d9d05d8c08_35 e
example : tests check_a3d9d05d8c08_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第十四条（节选）　常委会组成人员应当贯彻执行中央八项规定及其实施细则精神和省委实施办法，
正向行为及其限定核对
-/
def check_f5dfc67c0671_14 : Rule :=
  ⟨"常委会组成人员", .duty, none, "贯彻", "执行中央八项规定及其实施细则精神和省委实施办法"⟩
theorem rule_f5dfc67c0671_14 (e : Evidence) :
    review check_f5dfc67c0671_14 e = .fulfilled ∨ review check_f5dfc67c0671_14 e = .exercised ∨
      review check_f5dfc67c0671_14 e = .prohibited ↔ occurred check_f5dfc67c0671_14 e :=
  event_iff check_f5dfc67c0671_14 e
example : tests check_f5dfc67c0671_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十四条（节选）　如果表决器系统在使用过程中发生故障，可以采用举手方式或者其他方式。
可选行为及其限定核对
-/
def check_eeb93629a5ec_44 : Rule :=
  ⟨"如果表决器系统在使用过程中发生故障，", .option, none, "采用", "举手方式或者其他方式"⟩
theorem rule_eeb93629a5ec_44 (e : Evidence) :
    review check_eeb93629a5ec_44 e = .fulfilled ∨ review check_eeb93629a5ec_44 e = .exercised ∨
      review check_eeb93629a5ec_44 e = .prohibited ↔ occurred check_eeb93629a5ec_44 e :=
  event_iff check_eeb93629a5ec_44 e
example : tests check_eeb93629a5ec_44 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第三十八条（节选）　供用电设施的设计、建设、安装、试验和运行，应当符合国家标准或者电力行业标准，
正向行为及其限定核对
-/
def check_257d9f1ff3e6_38 : Rule :=
  ⟨"供用电设施的设计、建设、安装、试验和运行，", .duty, none, "符合", "国家标准或者电力行业标准"⟩
theorem rule_257d9f1ff3e6_38 (e : Evidence) :
    review check_257d9f1ff3e6_38 e = .fulfilled ∨ review check_257d9f1ff3e6_38 e = .exercised ∨
      review check_257d9f1ff3e6_38 e = .prohibited ↔ occurred check_257d9f1ff3e6_38 e :=
  event_iff check_257d9f1ff3e6_38 e
example : tests check_257d9f1ff3e6_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第二十条（节选）　信息资源开发利用应当保护知识产权、商业秘密和个人隐私。
正向行为及其限定核对
-/
def check_87e005b3f4a7_20 : Rule :=
  ⟨"信息资源开发利用", .duty, none, "保护", "知识产权、商业秘密和个人隐私"⟩
theorem rule_87e005b3f4a7_20 (e : Evidence) :
    review check_87e005b3f4a7_20 e = .fulfilled ∨ review check_87e005b3f4a7_20 e = .exercised ∨
      review check_87e005b3f4a7_20 e = .prohibited ↔ occurred check_87e005b3f4a7_20 e :=
  event_iff check_87e005b3f4a7_20 e
example : tests check_87e005b3f4a7_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第二十三条（节选）　信阳市、浉河区人民政府水行政主管部门和南湾湖风景区管理委员会应当做好水土保持、水土流失状况和入库水量监测工作，
正向行为及其限定核对
-/
def check_396681e8ad0c_23 : Rule :=
  ⟨"信阳市、浉河区人民政府水行政主管部门和南湾湖风景区管理委员会", .duty, none, "做好", "水土保持、水土流失状况和入库水量监测工作"⟩
theorem rule_396681e8ad0c_23 (e : Evidence) :
    review check_396681e8ad0c_23 e = .fulfilled ∨ review check_396681e8ad0c_23 e = .exercised ∨
      review check_396681e8ad0c_23 e = .prohibited ↔ occurred check_396681e8ad0c_23 e :=
  event_iff check_396681e8ad0c_23 e
example : tests check_396681e8ad0c_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第三十六条（节选）　养老机构提供的服务应当符合有关国家标准或者行业标准和规范。
正向行为及其限定核对
-/
def check_6c7ad6bbc85f_36 : Rule :=
  ⟨"养老机构提供的服务", .duty, none, "符合", "有关国家标准或者行业标准和规范"⟩
theorem rule_6c7ad6bbc85f_36 (e : Evidence) :
    review check_6c7ad6bbc85f_36 e = .fulfilled ∨ review check_6c7ad6bbc85f_36 e = .exercised ∨
      review check_6c7ad6bbc85f_36 e = .prohibited ↔ occurred check_6c7ad6bbc85f_36 e :=
  event_iff check_6c7ad6bbc85f_36 e
example : tests check_6c7ad6bbc85f_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十九条（节选）　桥梁的管理、维护单位应当采取必要的防撞措施。
正向行为及其限定核对
-/
def check_35f68b6191dd_29 : Rule :=
  ⟨"桥梁的管理、维护单位", .duty, none, "采取", "必要的防撞措施"⟩
theorem rule_35f68b6191dd_29 (e : Evidence) :
    review check_35f68b6191dd_29 e = .fulfilled ∨ review check_35f68b6191dd_29 e = .exercised ∨
      review check_35f68b6191dd_29 e = .prohibited ↔ occurred check_35f68b6191dd_29 e :=
  event_iff check_35f68b6191dd_29 e
example : tests check_35f68b6191dd_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第十条（节选）　农业机械新产品、新技术的推广应当尊重农民和农业生产经营组织的意愿，
正向行为及其限定核对
-/
def check_479d8f8e07ee_10 : Rule :=
  ⟨"农业机械新产品、新技术的推广", .duty, none, "尊重", "农民和农业生产经营组织的意愿"⟩
theorem rule_479d8f8e07ee_10 (e : Evidence) :
    review check_479d8f8e07ee_10 e = .fulfilled ∨ review check_479d8f8e07ee_10 e = .exercised ∨
      review check_479d8f8e07ee_10 e = .prohibited ↔ occurred check_479d8f8e07ee_10 e :=
  event_iff check_479d8f8e07ee_10 e
example : tests check_479d8f8e07ee_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第十五条（节选）　从事农业机械维修应当具备国家规定的相关条件，
正向行为及其限定核对
-/
def check_479d8f8e07ee_15 : Rule :=
  ⟨"从事农业机械维修", .duty, none, "具备", "国家规定的相关条件"⟩
theorem rule_479d8f8e07ee_15 (e : Evidence) :
    review check_479d8f8e07ee_15 e = .fulfilled ∨ review check_479d8f8e07ee_15 e = .exercised ∨
      review check_479d8f8e07ee_15 e = .prohibited ↔ occurred check_479d8f8e07ee_15 e :=
  event_iff check_479d8f8e07ee_15 e
example : tests check_479d8f8e07ee_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第六条（节选）　任何单位和个人不得侵犯农民专业合作社及其成员的合法权益，
禁止行为与对象同案核对
-/
def check_7d6005b5c16f_6 : Rule :=
  ⟨"任何单位和个人", .ban, none, "侵犯", "农民专业合作社及其成员的合法权益"⟩
theorem rule_7d6005b5c16f_6 (e : Evidence) :
    review check_7d6005b5c16f_6 e = .fulfilled ∨ review check_7d6005b5c16f_6 e = .exercised ∨
      review check_7d6005b5c16f_6 e = .prohibited ↔ occurred check_7d6005b5c16f_6 e :=
  event_iff check_7d6005b5c16f_6 e
example : tests check_7d6005b5c16f_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第二十九条（节选）　农民专业合作社应当实行社务公开，
正向行为及其限定核对
-/
def check_7d6005b5c16f_29 : Rule :=
  ⟨"农民专业合作社", .duty, none, "实行", "社务公开"⟩
theorem rule_7d6005b5c16f_29 (e : Evidence) :
    review check_7d6005b5c16f_29 e = .fulfilled ∨ review check_7d6005b5c16f_29 e = .exercised ∨
      review check_7d6005b5c16f_29 e = .prohibited ↔ occurred check_7d6005b5c16f_29 e :=
  event_iff check_7d6005b5c16f_29 e
example : tests check_7d6005b5c16f_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第十四条（节选）　输水沿线总干渠内的水质应当达到国家规定的Ⅱ类标准。
正向行为及其限定核对
-/
def check_8c4887704ab6_14 : Rule :=
  ⟨"输水沿线总干渠内的水质", .duty, none, "达到", "国家规定的Ⅱ类标准"⟩
theorem rule_8c4887704ab6_14 (e : Evidence) :
    review check_8c4887704ab6_14 e = .fulfilled ∨ review check_8c4887704ab6_14 e = .exercised ∨
      review check_8c4887704ab6_14 e = .prohibited ↔ occurred check_8c4887704ab6_14 e :=
  event_iff check_8c4887704ab6_14 e
example : tests check_8c4887704ab6_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第二十三条（节选）　南水北调工程应当依法划定管理范围和保护范围并公布。
正向行为及其限定核对
-/
def check_8c4887704ab6_23 : Rule :=
  ⟨"南水北调工程", .duty, (some "依法"), "划定", "管理范围和保护范围并公布"⟩
theorem rule_8c4887704ab6_23 (e : Evidence) :
    review check_8c4887704ab6_23 e = .fulfilled ∨ review check_8c4887704ab6_23 e = .exercised ∨
      review check_8c4887704ab6_23 e = .prohibited ↔ occurred check_8c4887704ab6_23 e :=
  event_iff check_8c4887704ab6_23 e
example : tests check_8c4887704ab6_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第八条（节选）　经营者不得采用伪造或者冒用手段，
禁止行为与对象同案核对
-/
def check_3f887d66067d_8 : Rule :=
  ⟨"经营者", .ban, none, "采用", "伪造或者冒用手段"⟩
theorem rule_3f887d66067d_8 (e : Evidence) :
    review check_3f887d66067d_8 e = .fulfilled ∨ review check_3f887d66067d_8 e = .exercised ∨
      review check_3f887d66067d_8 e = .prohibited ↔ occurred check_3f887d66067d_8 e :=
  event_iff check_3f887d66067d_8 e
example : tests check_3f887d66067d_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第十七条（节选）　经营者销售商品，不得违背购买者的意愿，
禁止行为与对象同案核对
-/
def check_3f887d66067d_17 : Rule :=
  ⟨"经营者销售商品，", .ban, none, "违背", "购买者的意愿"⟩
theorem rule_3f887d66067d_17 (e : Evidence) :
    review check_3f887d66067d_17 e = .fulfilled ∨ review check_3f887d66067d_17 e = .exercised ∨
      review check_3f887d66067d_17 e = .prohibited ↔ occurred check_3f887d66067d_17 e :=
  event_iff check_3f887d66067d_17 e
example : tests check_3f887d66067d_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第二十五条（节选）　各级人民政府或科技行政部门对在经济建设和社会发展中做出突出贡献的民营科技企业和民营科技企业的科技人员，应当给予表彰或奖励。
正向行为及其限定核对
-/
def check_dbcb42a5546b_25 : Rule :=
  ⟨"各级人民政府或科技行政部门对在经济建设和社会发展中做出突出贡献的民营科技企业和民营科技企业的科技人员，", .duty, none, "给予", "表彰或奖励"⟩
theorem rule_dbcb42a5546b_25 (e : Evidence) :
    review check_dbcb42a5546b_25 e = .fulfilled ∨ review check_dbcb42a5546b_25 e = .exercised ∨
      review check_dbcb42a5546b_25 e = .prohibited ↔ occurred check_dbcb42a5546b_25 e :=
  event_iff check_dbcb42a5546b_25 e
example : tests check_dbcb42a5546b_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第七条（节选）　编制规划应当贯彻国家经济社会发展方针政策和战略部署，
正向行为及其限定核对
-/
def check_d8803f276de1_7 : Rule :=
  ⟨"编制规划", .duty, none, "贯彻", "国家经济社会发展方针政策和战略部署"⟩
theorem rule_d8803f276de1_7 (e : Evidence) :
    review check_d8803f276de1_7 e = .fulfilled ∨ review check_d8803f276de1_7 e = .exercised ∨
      review check_d8803f276de1_7 e = .prohibited ↔ occurred check_d8803f276de1_7 e :=
  event_iff check_d8803f276de1_7 e
example : tests check_d8803f276de1_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十六条（节选）　代表参加视察，其所在单位必须给予时间保障，
正向行为及其限定核对
-/
def check_79487aff9e8d_26 : Rule :=
  ⟨"代表参加视察，其所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_79487aff9e8d_26 (e : Evidence) :
    review check_79487aff9e8d_26 e = .fulfilled ∨ review check_79487aff9e8d_26 e = .exercised ∨
      review check_79487aff9e8d_26 e = .prohibited ↔ occurred check_79487aff9e8d_26 e :=
  event_iff check_79487aff9e8d_26 e
example : tests check_79487aff9e8d_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第五十四条（节选）　对暂不开发利用或者暂不具备治理与修复条件的被污染建设用地，所在地生态环境主管部门应当制定被污染建设用地风险管控年度计划，
正向行为及其限定核对
-/
def check_e299141fd178_54 : Rule :=
  ⟨"对暂不开发利用或者暂不具备治理与修复条件的被污染建设用地，所在地生态环境主管部门", .duty, none, "制定", "被污染建设用地风险管控年度计划"⟩
theorem rule_e299141fd178_54 (e : Evidence) :
    review check_e299141fd178_54 e = .fulfilled ∨ review check_e299141fd178_54 e = .exercised ∨
      review check_e299141fd178_54 e = .prohibited ↔ occurred check_e299141fd178_54 e :=
  event_iff check_e299141fd178_54 e
example : tests check_e299141fd178_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第五十五条（节选）　各级人民政府应当加大土壤污染防治资金投入，
正向行为及其限定核对
-/
def check_e299141fd178_55 : Rule :=
  ⟨"各级人民政府", .duty, none, "加大", "土壤污染防治资金投入"⟩
theorem rule_e299141fd178_55 (e : Evidence) :
    review check_e299141fd178_55 e = .fulfilled ∨ review check_e299141fd178_55 e = .exercised ∨
      review check_e299141fd178_55 e = .prohibited ↔ occurred check_e299141fd178_55 e :=
  event_iff check_e299141fd178_55 e
example : tests check_e299141fd178_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_8f72b9c1c125_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_8f72b9c1c125_6 (e : Evidence) :
    review check_8f72b9c1c125_6 e = .fulfilled ∨ review check_8f72b9c1c125_6 e = .exercised ∨
      review check_8f72b9c1c125_6 e = .prohibited ↔ occurred check_8f72b9c1c125_6 e :=
  event_iff check_8f72b9c1c125_6 e
example : tests check_8f72b9c1c125_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_8f72b9c1c125_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_8f72b9c1c125_9 (e : Evidence) :
    review check_8f72b9c1c125_9 e = .fulfilled ∨ review check_8f72b9c1c125_9 e = .exercised ∨
      review check_8f72b9c1c125_9 e = .prohibited ↔ occurred check_8f72b9c1c125_9 e :=
  event_iff check_8f72b9c1c125_9 e
example : tests check_8f72b9c1c125_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十九条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_8f72b9c1c125_59 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_8f72b9c1c125_59 (e : Evidence) :
    review check_8f72b9c1c125_59 e = .fulfilled ∨ review check_8f72b9c1c125_59 e = .exercised ∨
      review check_8f72b9c1c125_59 e = .prohibited ↔ occurred check_8f72b9c1c125_59 e :=
  event_iff check_8f72b9c1c125_59 e
example : tests check_8f72b9c1c125_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三条（节选）　地方铁路建设和运营，必须纳入本省国民经济和社会发展计划。
正向行为及其限定核对
-/
def check_0a94fb1f6351_3 : Rule :=
  ⟨"地方铁路建设和运营，", .duty, none, "纳入", "本省国民经济和社会发展计划"⟩
theorem rule_0a94fb1f6351_3 (e : Evidence) :
    review check_0a94fb1f6351_3 e = .fulfilled ∨ review check_0a94fb1f6351_3 e = .exercised ∨
      review check_0a94fb1f6351_3 e = .prohibited ↔ occurred check_0a94fb1f6351_3 e :=
  event_iff check_0a94fb1f6351_3 e
example : tests check_0a94fb1f6351_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第十四条（节选）　地方铁路建设用地应当纳入土地利用总体规划，
正向行为及其限定核对
-/
def check_0a94fb1f6351_14 : Rule :=
  ⟨"地方铁路建设用地", .duty, none, "纳入", "土地利用总体规划"⟩
theorem rule_0a94fb1f6351_14 (e : Evidence) :
    review check_0a94fb1f6351_14 e = .fulfilled ∨ review check_0a94fb1f6351_14 e = .exercised ∨
      review check_0a94fb1f6351_14 e = .prohibited ↔ occurred check_0a94fb1f6351_14 e :=
  event_iff check_0a94fb1f6351_14 e
example : tests check_0a94fb1f6351_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二十七条（节选）　房地产开发企业、房地产中介服务机构不得进行虚假广告宣传，
禁止行为与对象同案核对
-/
def check_05959a896a9e_27 : Rule :=
  ⟨"房地产开发企业、房地产中介服务机构", .ban, none, "进行", "虚假广告宣传"⟩
theorem rule_05959a896a9e_27 (e : Evidence) :
    review check_05959a896a9e_27 e = .fulfilled ∨ review check_05959a896a9e_27 e = .exercised ∨
      review check_05959a896a9e_27 e = .prohibited ↔ occurred check_05959a896a9e_27 e :=
  event_iff check_05959a896a9e_27 e
example : tests check_05959a896a9e_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第十七条（节选）　土地使用权出让可以采取协议、招标和拍卖的方式。
可选行为及其限定核对
-/
def check_169e13b00238_17 : Rule :=
  ⟨"土地使用权出让", .option, none, "采取", "协议、招标和拍卖的方式"⟩
theorem rule_169e13b00238_17 (e : Evidence) :
    review check_169e13b00238_17 e = .fulfilled ∨ review check_169e13b00238_17 e = .exercised ∨
      review check_169e13b00238_17 e = .prohibited ↔ occurred check_169e13b00238_17 e :=
  event_iff check_169e13b00238_17 e
example : tests check_169e13b00238_17 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第四十二条（节选）　在本省生产、进口、销售和使用的船舶，应当符合国家和本省大气污染物排放标准，
正向行为及其限定核对
-/
def check_770015c23e98_42 : Rule :=
  ⟨"在本省生产、进口、销售和使用的船舶，", .duty, none, "符合", "国家和本省大气污染物排放标准"⟩
theorem rule_770015c23e98_42 (e : Evidence) :
    review check_770015c23e98_42 e = .fulfilled ∨ review check_770015c23e98_42 e = .exercised ∨
      review check_770015c23e98_42 e = .prohibited ↔ occurred check_770015c23e98_42 e :=
  event_iff check_770015c23e98_42 e
example : tests check_770015c23e98_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第四十九条（节选）　矿产资源开采、加工企业应当采用减尘工艺、技术和设备，
正向行为及其限定核对
-/
def check_770015c23e98_49 : Rule :=
  ⟨"矿产资源开采、加工企业", .duty, none, "采用", "减尘工艺、技术和设备"⟩
theorem rule_770015c23e98_49 (e : Evidence) :
    review check_770015c23e98_49 e = .fulfilled ∨ review check_770015c23e98_49 e = .exercised ∨
      review check_770015c23e98_49 e = .prohibited ↔ occurred check_770015c23e98_49 e :=
  event_iff check_770015c23e98_49 e
example : tests check_770015c23e98_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四十条（节选）　宗教活动不得违背公序良俗，
禁止行为与对象同案核对
-/
def check_8ac7202f8442_40 : Rule :=
  ⟨"宗教活动", .ban, none, "违背", "公序良俗"⟩
theorem rule_8ac7202f8442_40 (e : Evidence) :
    review check_8ac7202f8442_40 e = .fulfilled ∨ review check_8ac7202f8442_40 e = .exercised ∨
      review check_8ac7202f8442_40 e = .prohibited ↔ occurred check_8ac7202f8442_40 e :=
  event_iff check_8ac7202f8442_40 e
example : tests check_8ac7202f8442_40 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十七条（节选）　景区、游览参观点等地方已有的具有宗教建筑特征但不属于宗教活动场所的建筑物、构筑物内，不得设置宗教设施，
禁止行为与对象同案核对
-/
def check_8ac7202f8442_57 : Rule :=
  ⟨"景区、游览参观点等地方已有的具有宗教建筑特征但不属于宗教活动场所的建筑物、构筑物内，", .ban, none, "设置", "宗教设施"⟩
theorem rule_8ac7202f8442_57 (e : Evidence) :
    review check_8ac7202f8442_57 e = .fulfilled ∨ review check_8ac7202f8442_57 e = .exercised ∨
      review check_8ac7202f8442_57 e = .prohibited ↔ occurred check_8ac7202f8442_57 e :=
  event_iff check_8ac7202f8442_57 e
example : tests check_8ac7202f8442_57 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十九条（节选）　宗教团体、宗教院校、宗教活动场所注销或者终止的，应当进行财产清算，
正向行为及其限定核对
-/
def check_8ac7202f8442_59 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所注销或者终止的，", .duty, none, "进行", "财产清算"⟩
theorem rule_8ac7202f8442_59 (e : Evidence) :
    review check_8ac7202f8442_59 e = .fulfilled ∨ review check_8ac7202f8442_59 e = .exercised ∨
      review check_8ac7202f8442_59 e = .prohibited ↔ occurred check_8ac7202f8442_59 e :=
  event_iff check_8ac7202f8442_59 e
example : tests check_8ac7202f8442_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第三条（节选）　义务教育必须贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_4f5560a58513_3 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_4f5560a58513_3 (e : Evidence) :
    review check_4f5560a58513_3 e = .fulfilled ∨ review check_4f5560a58513_3 e = .exercised ∨
      review check_4f5560a58513_3 e = .prohibited ↔ occurred check_4f5560a58513_3 e :=
  event_iff check_4f5560a58513_3 e
example : tests check_4f5560a58513_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第四十一条（节选）　教育教学工作应当符合教育规律和学生身心发展特点，
正向行为及其限定核对
-/
def check_4f5560a58513_41 : Rule :=
  ⟨"教育教学工作", .duty, none, "符合", "教育规律和学生身心发展特点"⟩
theorem rule_4f5560a58513_41 (e : Evidence) :
    review check_4f5560a58513_41 e = .fulfilled ∨ review check_4f5560a58513_41 e = .exercised ∨
      review check_4f5560a58513_41 e = .prohibited ↔ occurred check_4f5560a58513_41 e :=
  event_iff check_4f5560a58513_41 e
example : tests check_4f5560a58513_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十四条（节选）　代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位必须给予时间保障。
正向行为及其限定核对
-/
def check_f1c7849e8b92_34 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_f1c7849e8b92_34 (e : Evidence) :
    review check_f1c7849e8b92_34 e = .fulfilled ∨ review check_f1c7849e8b92_34 e = .exercised ∨
      review check_f1c7849e8b92_34 e = .prohibited ↔ occurred check_f1c7849e8b92_34 e :=
  event_iff check_f1c7849e8b92_34 e
example : tests check_f1c7849e8b92_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十五条（节选）　代表的活动经费，应当列入本级财政预算予以保障，
正向行为及其限定核对
-/
def check_f1c7849e8b92_35 : Rule :=
  ⟨"代表的活动经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_f1c7849e8b92_35 (e : Evidence) :
    review check_f1c7849e8b92_35 e = .fulfilled ∨ review check_f1c7849e8b92_35 e = .exercised ∨
      review check_f1c7849e8b92_35 e = .prohibited ↔ occurred check_f1c7849e8b92_35 e :=
  event_iff check_f1c7849e8b92_35 e
example : tests check_f1c7849e8b92_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第六条（节选）　地方各级人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_e172c3ca7463_6 : Rule :=
  ⟨"地方各级人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_e172c3ca7463_6 (e : Evidence) :
    review check_e172c3ca7463_6 e = .fulfilled ∨ review check_e172c3ca7463_6 e = .exercised ∨
      review check_e172c3ca7463_6 e = .prohibited ↔ occurred check_e172c3ca7463_6 e :=
  event_iff check_e172c3ca7463_6 e
example : tests check_e172c3ca7463_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十二条（节选）　重点农业技术推广项目应当列入科技发展计划，
正向行为及其限定核对
-/
def check_961dcc051eac_12 : Rule :=
  ⟨"重点农业技术推广项目", .duty, none, "列入", "科技发展计划"⟩
theorem rule_961dcc051eac_12 (e : Evidence) :
    review check_961dcc051eac_12 e = .fulfilled ∨ review check_961dcc051eac_12 e = .exercised ∨
      review check_961dcc051eac_12 e = .prohibited ↔ occurred check_961dcc051eac_12 e :=
  event_iff check_961dcc051eac_12 e
example : tests check_961dcc051eac_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第四十二条（节选）　征收集体所有土地，应当给予公平、合理的补偿，
正向行为及其限定核对
-/
def check_c587b7d92cc5_42 : Rule :=
  ⟨"征收集体所有土地，", .duty, none, "给予", "公平、合理的补偿"⟩
theorem rule_c587b7d92cc5_42 (e : Evidence) :
    review check_c587b7d92cc5_42 e = .fulfilled ∨ review check_c587b7d92cc5_42 e = .exercised ∨
      review check_c587b7d92cc5_42 e = .prohibited ↔ occurred check_c587b7d92cc5_42 e :=
  event_iff check_c587b7d92cc5_42 e
example : tests check_c587b7d92cc5_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第五条（节选）　各类城镇新区、开发区、产业集聚区、园区等应当纳入城市、镇总体规划统一管理。
正向行为及其限定核对
-/
def check_dfa23be1148e_5 : Rule :=
  ⟨"各类城镇新区、开发区、产业集聚区、园区等", .duty, none, "纳入", "城市、镇总体规划统一管理"⟩
theorem rule_dfa23be1148e_5 (e : Evidence) :
    review check_dfa23be1148e_5 e = .fulfilled ∨ review check_dfa23be1148e_5 e = .exercised ∨
      review check_dfa23be1148e_5 e = .prohibited ↔ occurred check_dfa23be1148e_5 e :=
  event_iff check_dfa23be1148e_5 e
example : tests check_dfa23be1148e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第六条（节选）　各级妇联组织及有关部门应当做好妇女代表候选人的推荐、宣传工作，
正向行为及其限定核对
-/
def check_cdbfca7e26ee_6 : Rule :=
  ⟨"各级妇联组织及有关部门", .duty, none, "做好", "妇女代表候选人的推荐、宣传工作"⟩
theorem rule_cdbfca7e26ee_6 (e : Evidence) :
    review check_cdbfca7e26ee_6 e = .fulfilled ∨ review check_cdbfca7e26ee_6 e = .exercised ∨
      review check_cdbfca7e26ee_6 e = .prohibited ↔ occurred check_cdbfca7e26ee_6 e :=
  event_iff check_cdbfca7e26ee_6 e
example : tests check_cdbfca7e26ee_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第十八条（节选）　用人单位在执行国家退休制度时，不得歧视妇女，
禁止行为与对象同案核对
-/
def check_cdbfca7e26ee_18 : Rule :=
  ⟨"用人单位在执行国家退休制度时，", .ban, none, "歧视", "妇女"⟩
theorem rule_cdbfca7e26ee_18 (e : Evidence) :
    review check_cdbfca7e26ee_18 e = .fulfilled ∨ review check_cdbfca7e26ee_18 e = .exercised ∨
      review check_cdbfca7e26ee_18 e = .prohibited ↔ occurred check_cdbfca7e26ee_18 e :=
  event_iff check_cdbfca7e26ee_18 e
example : tests check_cdbfca7e26ee_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二十条（节选）　出卖、抵押或者以其他方式处分夫妻共有财产或者家庭共有财产，其他共有人应当征得女性共有人同意。
正向行为及其限定核对
-/
def check_cdbfca7e26ee_20 : Rule :=
  ⟨"出卖、抵押或者以其他方式处分夫妻共有财产或者家庭共有财产，其他共有人", .duty, none, "征得", "女性共有人同意"⟩
theorem rule_cdbfca7e26ee_20 (e : Evidence) :
    review check_cdbfca7e26ee_20 e = .fulfilled ∨ review check_cdbfca7e26ee_20 e = .exercised ∨
      review check_cdbfca7e26ee_20 e = .prohibited ↔ occurred check_cdbfca7e26ee_20 e :=
  event_iff check_cdbfca7e26ee_20 e
example : tests check_cdbfca7e26ee_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第十二条（节选）　对介绍境外亲友、社会团体、企业捐赠财物用于公益事业的归侨、侨眷，有关部门应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_89606e9ec8ea_12 : Rule :=
  ⟨"对介绍境外亲友、社会团体、企业捐赠财物用于公益事业的归侨、侨眷，有关部门", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_89606e9ec8ea_12 (e : Evidence) :
    review check_89606e9ec8ea_12 e = .fulfilled ∨ review check_89606e9ec8ea_12 e = .exercised ∨
      review check_89606e9ec8ea_12 e = .prohibited ↔ occurred check_89606e9ec8ea_12 e :=
  event_iff check_89606e9ec8ea_12 e
example : tests check_89606e9ec8ea_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十九条（节选）　招标文件不得含有倾向或排斥潜在投标人的内容，
禁止行为与对象同案核对
-/
def check_25a91bd07b24_29 : Rule :=
  ⟨"招标文件", .ban, none, "含有", "倾向或排斥潜在投标人的内容"⟩
theorem rule_25a91bd07b24_29 (e : Evidence) :
    review check_25a91bd07b24_29 e = .fulfilled ∨ review check_25a91bd07b24_29 e = .exercised ∨
      review check_25a91bd07b24_29 e = .prohibited ↔ occurred check_25a91bd07b24_29 e :=
  event_iff check_25a91bd07b24_29 e
example : tests check_25a91bd07b24_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第七条（节选）　取得教师资格应当具备《中华人民共和国教师法》第十条、第十一条规定的条件。
正向行为及其限定核对
-/
def check_4b1068a9293d_7 : Rule :=
  ⟨"取得教师资格", .duty, none, "具备", "《中华人民共和国教师法》第十条、第十一条规定的条件"⟩
theorem rule_4b1068a9293d_7 (e : Evidence) :
    review check_4b1068a9293d_7 e = .fulfilled ∨ review check_4b1068a9293d_7 e = .exercised ∨
      review check_4b1068a9293d_7 e = .prohibited ↔ occurred check_4b1068a9293d_7 e :=
  event_iff check_4b1068a9293d_7 e
example : tests check_4b1068a9293d_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十九条（节选）　使用、管理不可移动文物的所有人、管理人或者使用人必须保持文物原有的整体性，
正向行为及其限定核对
-/
def check_25ba3f7da0ea_19 : Rule :=
  ⟨"使用、管理不可移动文物的所有人、管理人或者使用人", .duty, none, "保持", "文物原有的整体性"⟩
theorem rule_25ba3f7da0ea_19 (e : Evidence) :
    review check_25ba3f7da0ea_19 e = .fulfilled ∨ review check_25ba3f7da0ea_19 e = .exercised ∨
      review check_25ba3f7da0ea_19 e = .prohibited ↔ occurred check_25ba3f7da0ea_19 e :=
  event_iff check_25ba3f7da0ea_19 e
example : tests check_25ba3f7da0ea_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第二十七条（节选）　进行大型基本建设工程，以及在历史文化名城、名镇、名村保护规划范围内进行工程建设，建设单位应当事先报请当地文物行政部门组织从事考古发掘的单位在工程项目范围内及其取土区进行考古调查、勘探。
正向行为及其限定核对
-/
def check_25ba3f7da0ea_27 : Rule :=
  ⟨"进行大型基本建设工程，以及在历史文化名城、名镇、名村保护规划范围内进行工程建设，建设单位", .duty, (some "事先"), "报请", "当地文物行政部门组织从事考古发掘的单位在工程项目范围内及其取土区进行考古调查、勘探"⟩
theorem rule_25ba3f7da0ea_27 (e : Evidence) :
    review check_25ba3f7da0ea_27 e = .fulfilled ∨ review check_25ba3f7da0ea_27 e = .exercised ∨
      review check_25ba3f7da0ea_27 e = .prohibited ↔ occurred check_25ba3f7da0ea_27 e :=
  event_iff check_25ba3f7da0ea_27 e
example : tests check_25ba3f7da0ea_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第四十一条（节选）　禁止采伐国家和省重点保护的珍贵树木，
禁止行为与对象同案核对
-/
def check_e22dfacb51db_41 : Rule :=
  ⟨"", .ban, none, "采伐", "国家和省重点保护的珍贵树木"⟩
theorem rule_e22dfacb51db_41 (e : Evidence) :
    review check_e22dfacb51db_41 e = .fulfilled ∨ review check_e22dfacb51db_41 e = .exercised ∨
      review check_e22dfacb51db_41 e = .prohibited ↔ occurred check_e22dfacb51db_41 e :=
  event_iff check_e22dfacb51db_41 e
example : tests check_e22dfacb51db_41 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十五条（节选）　建设水电站，应当保护生态环境，
正向行为及其限定核对
-/
def check_3241d34b8d9a_15 : Rule :=
  ⟨"建设水电站，", .duty, none, "保护", "生态环境"⟩
theorem rule_3241d34b8d9a_15 (e : Evidence) :
    review check_3241d34b8d9a_15 e = .fulfilled ∨ review check_3241d34b8d9a_15 e = .exercised ∨
      review check_3241d34b8d9a_15 e = .prohibited ↔ occurred check_3241d34b8d9a_15 e :=
  event_iff check_3241d34b8d9a_15 e
example : tests check_3241d34b8d9a_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十六条（节选）　兴建跨流域引水工程，必须进行全面规划和科学论证，
正向行为及其限定核对
-/
def check_3241d34b8d9a_16 : Rule :=
  ⟨"兴建跨流域引水工程，", .duty, none, "进行", "全面规划和科学论证"⟩
theorem rule_3241d34b8d9a_16 (e : Evidence) :
    review check_3241d34b8d9a_16 e = .fulfilled ∨ review check_3241d34b8d9a_16 e = .exercised ∨
      review check_3241d34b8d9a_16 e = .prohibited ↔ occurred check_3241d34b8d9a_16 e :=
  event_iff check_3241d34b8d9a_16 e
example : tests check_3241d34b8d9a_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十九条（节选）　开采矿藏或者建设地下工程需疏干排水的，采矿单位或者建设单位应当进行地下水监测，
正向行为及其限定核对
-/
def check_3241d34b8d9a_19 : Rule :=
  ⟨"开采矿藏或者建设地下工程需疏干排水的，采矿单位或者建设单位", .duty, none, "进行", "地下水监测"⟩
theorem rule_3241d34b8d9a_19 (e : Evidence) :
    review check_3241d34b8d9a_19 e = .fulfilled ∨ review check_3241d34b8d9a_19 e = .exercised ∨
      review check_3241d34b8d9a_19 e = .prohibited ↔ occurred check_3241d34b8d9a_19 e :=
  event_iff check_3241d34b8d9a_19 e
example : tests check_3241d34b8d9a_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第九条（节选）　红十字会应当参与输血献血工作，
正向行为及其限定核对
-/
def check_43d84fba478b_9 : Rule :=
  ⟨"红十字会", .duty, none, "参与", "输血献血工作"⟩
theorem rule_43d84fba478b_9 (e : Evidence) :
    review check_43d84fba478b_9 e = .fulfilled ∨ review check_43d84fba478b_9 e = .exercised ∨
      review check_43d84fba478b_9 e = .prohibited ↔ occurred check_43d84fba478b_9 e :=
  event_iff check_43d84fba478b_9 e
example : tests check_43d84fba478b_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十九条（节选）　各级红十字会对在红十字工作中做出显著成绩的单位、工作人员和会员，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_43d84fba478b_19 : Rule :=
  ⟨"各级红十字会对在红十字工作中做出显著成绩的单位、工作人员和会员，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_43d84fba478b_19 (e : Evidence) :
    review check_43d84fba478b_19 e = .fulfilled ∨ review check_43d84fba478b_19 e = .exercised ∨
      review check_43d84fba478b_19 e = .prohibited ↔ occurred check_43d84fba478b_19 e :=
  event_iff check_43d84fba478b_19 e
example : tests check_43d84fba478b_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第三十条（节选）　有防汛任务的水利工程的使用权采取承包、租赁、拍卖、股份制或者合作制等方式经营的，经营者应当保证工程的安全运行和防汛、供水、排水等原设计的基本功能，
正向行为及其限定核对
-/
def check_2c856d295ec0_30 : Rule :=
  ⟨"有防汛任务的水利工程的使用权采取承包、租赁、拍卖、股份制或者合作制等方式经营的，经营者", .duty, none, "保证", "工程的安全运行和防汛、供水、排水等原设计的基本功能"⟩
theorem rule_2c856d295ec0_30 (e : Evidence) :
    review check_2c856d295ec0_30 e = .fulfilled ∨ review check_2c856d295ec0_30 e = .exercised ∨
      review check_2c856d295ec0_30 e = .prohibited ↔ occurred check_2c856d295ec0_30 e :=
  event_iff check_2c856d295ec0_30 e
example : tests check_2c856d295ec0_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第六十五条（节选）　黄河流域设区的市、县（市、区）人民政府应当统一规划建设城乡、开发区、工业园区污水和污泥处理设施，
正向行为及其限定核对
-/
def check_4cc19201a494_65 : Rule :=
  ⟨"黄河流域设区的市、县（市、区）人民政府", .duty, (some "统一"), "规划", "建设城乡、开发区、工业园区污水和污泥处理设施"⟩
theorem rule_4cc19201a494_65 (e : Evidence) :
    review check_4cc19201a494_65 e = .fulfilled ∨ review check_4cc19201a494_65 e = .exercised ∨
      review check_4cc19201a494_65 e = .prohibited ↔ occurred check_4cc19201a494_65 e :=
  event_iff check_4cc19201a494_65 e
example : tests check_4cc19201a494_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三十二条（节选）　少数民族考生报考本省各级各类学校，在考试总成绩上应当给予增加分数的照顾，
正向行为及其限定核对
-/
def check_07f843d22685_32 : Rule :=
  ⟨"少数民族考生报考本省各级各类学校，在考试总成绩上", .duty, none, "给予", "增加分数的照顾"⟩
theorem rule_07f843d22685_32 (e : Evidence) :
    review check_07f843d22685_32 e = .fulfilled ∨ review check_07f843d22685_32 e = .exercised ∨
      review check_07f843d22685_32 e = .prohibited ↔ occurred check_07f843d22685_32 e :=
  event_iff check_07f843d22685_32 e
example : tests check_07f843d22685_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十二条（节选）　用人单位行政主要负责人、法定代表人、合伙人以及他们的近亲属不得作为本单位工会委员会成员的人选。
禁止行为与对象同案核对
-/
def check_7ed7c9915be5_12 : Rule :=
  ⟨"用人单位行政主要负责人、法定代表人、合伙人以及他们的近亲属", .ban, none, "作为", "本单位工会委员会成员的人选"⟩
theorem rule_7ed7c9915be5_12 (e : Evidence) :
    review check_7ed7c9915be5_12 e = .fulfilled ∨ review check_7ed7c9915be5_12 e = .exercised ∨
      review check_7ed7c9915be5_12 e = .prohibited ↔ occurred check_7ed7c9915be5_12 e :=
  event_iff check_7ed7c9915be5_12 e
example : tests check_7ed7c9915be5_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第八条（节选）　用人单位、政府部门、工会组织及行业协会应当共同推进工伤预防工作，
正向行为及其限定核对
-/
def check_8c347c7af640_8 : Rule :=
  ⟨"用人单位、政府部门、工会组织及行业协会", .duty, (some "共同"), "推进", "工伤预防工作"⟩
theorem rule_8c347c7af640_8 (e : Evidence) :
    review check_8c347c7af640_8 e = .fulfilled ∨ review check_8c347c7af640_8 e = .exercised ∨
      review check_8c347c7af640_8 e = .prohibited ↔ occurred check_8c347c7af640_8 e :=
  event_iff check_8c347c7af640_8 e
example : tests check_8c347c7af640_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十一条（节选）　开办广播电台、电视台应当具备法律、法规和国务院广播电视行政部门规定的条件。
正向行为及其限定核对
-/
def check_ea0cb3dc4372_11 : Rule :=
  ⟨"开办广播电台、电视台", .duty, none, "具备", "法律、法规和国务院广播电视行政部门规定的条件"⟩
theorem rule_ea0cb3dc4372_11 (e : Evidence) :
    review check_ea0cb3dc4372_11 e = .fulfilled ∨ review check_ea0cb3dc4372_11 e = .exercised ∨
      review check_ea0cb3dc4372_11 e = .prohibited ↔ occurred check_ea0cb3dc4372_11 e :=
  event_iff check_ea0cb3dc4372_11 e
example : tests check_ea0cb3dc4372_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十四条（节选）　广播电台、电视台、有线广播电视站应当使用规范化的语言文字和国家法定计量标准。
正向行为及其限定核对
-/
def check_ea0cb3dc4372_34 : Rule :=
  ⟨"广播电台、电视台、有线广播电视站", .duty, none, "使用", "规范化的语言文字和国家法定计量标准"⟩
theorem rule_ea0cb3dc4372_34 (e : Evidence) :
    review check_ea0cb3dc4372_34 e = .fulfilled ∨ review check_ea0cb3dc4372_34 e = .exercised ∨
      review check_ea0cb3dc4372_34 e = .prohibited ↔ occurred check_ea0cb3dc4372_34 e :=
  event_iff check_ea0cb3dc4372_34 e
example : tests check_ea0cb3dc4372_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三十六条（节选）　开发区应当贯彻落实创新驱动发展战略，
正向行为及其限定核对
-/
def check_1674a4dea68b_36 : Rule :=
  ⟨"开发区", .duty, none, "贯彻", "落实创新驱动发展战略"⟩
theorem rule_1674a4dea68b_36 (e : Evidence) :
    review check_1674a4dea68b_36 e = .fulfilled ∨ review check_1674a4dea68b_36 e = .exercised ∨
      review check_1674a4dea68b_36 e = .prohibited ↔ occurred check_1674a4dea68b_36 e :=
  event_iff check_1674a4dea68b_36 e
example : tests check_1674a4dea68b_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十四条（节选）　在扶贫对象精准识别、精准帮扶、精准脱贫工作中，任何单位和个人不得采取弄虚作假或者胁迫等不正当手段，
禁止行为与对象同案核对
-/
def check_67d22869f36d_64 : Rule :=
  ⟨"在扶贫对象精准识别、精准帮扶、精准脱贫工作中，任何单位和个人", .ban, none, "采取", "弄虚作假或者胁迫等不正当手段"⟩
theorem rule_67d22869f36d_64 (e : Evidence) :
    review check_67d22869f36d_64 e = .fulfilled ∨ review check_67d22869f36d_64 e = .exercised ∨
      review check_67d22869f36d_64 e = .prohibited ↔ occurred check_67d22869f36d_64 e :=
  event_iff check_67d22869f36d_64 e
example : tests check_67d22869f36d_64 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第五条（节选）　审计机关实施政府投资建设项目审计所需经费应当列入财政预算，
正向行为及其限定核对
-/
def check_53c7c4463d2e_5 : Rule :=
  ⟨"审计机关实施政府投资建设项目审计所需经费", .duty, none, "列入", "财政预算"⟩
theorem rule_53c7c4463d2e_5 (e : Evidence) :
    review check_53c7c4463d2e_5 e = .fulfilled ∨ review check_53c7c4463d2e_5 e = .exercised ∨
      review check_53c7c4463d2e_5 e = .prohibited ↔ occurred check_53c7c4463d2e_5 e :=
  event_iff check_53c7c4463d2e_5 e
example : tests check_53c7c4463d2e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第十一条（节选）　督学应当具备国家规定的政治素质、政策水平、道德品质、学历、教育教学经验、业务能力和身体条件。
正向行为及其限定核对
-/
def check_7fe741706a5f_11 : Rule :=
  ⟨"督学", .duty, none, "具备", "国家规定的政治素质、政策水平、道德品质、学历、教育教学经验、业务能力和身体条件"⟩
theorem rule_7fe741706a5f_11 (e : Evidence) :
    review check_7fe741706a5f_11 e = .fulfilled ∨ review check_7fe741706a5f_11 e = .exercised ∨
      review check_7fe741706a5f_11 e = .prohibited ↔ occurred check_7fe741706a5f_11 e :=
  event_iff check_7fe741706a5f_11 e
example : tests check_7fe741706a5f_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第二十二条（节选）　公民在各种国际场合、涉外活动和交流交往中，应当尊重对方文化习俗，
正向行为及其限定核对
-/
def check_ac54bbdeaf28_22 : Rule :=
  ⟨"公民在各种国际场合、涉外活动和交流交往中，", .duty, none, "尊重", "对方文化习俗"⟩
theorem rule_ac54bbdeaf28_22 (e : Evidence) :
    review check_ac54bbdeaf28_22 e = .fulfilled ∨ review check_ac54bbdeaf28_22 e = .exercised ∨
      review check_ac54bbdeaf28_22 e = .prohibited ↔ occurred check_ac54bbdeaf28_22 e :=
  event_iff check_ac54bbdeaf28_22 e
example : tests check_ac54bbdeaf28_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十一条（节选）　景区开放应当具备法律、行政法规规定的条件。
正向行为及其限定核对
-/
def check_3a12a0ee0679_71 : Rule :=
  ⟨"景区开放", .duty, none, "具备", "法律、行政法规规定的条件"⟩
theorem rule_3a12a0ee0679_71 (e : Evidence) :
    review check_3a12a0ee0679_71 e = .fulfilled ∨ review check_3a12a0ee0679_71 e = .exercised ∨
      review check_3a12a0ee0679_71 e = .prohibited ↔ occurred check_3a12a0ee0679_71 e :=
  event_iff check_3a12a0ee0679_71 e
example : tests check_3a12a0ee0679_71 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第二十一条（节选）　森林、林木、林地的经营单位应当配备专职或者兼职护林员，
正向行为及其限定核对
-/
def check_af5eaa2da33e_21 : Rule :=
  ⟨"森林、林木、林地的经营单位", .duty, none, "配备", "专职或者兼职护林员"⟩
theorem rule_af5eaa2da33e_21 (e : Evidence) :
    review check_af5eaa2da33e_21 e = .fulfilled ∨ review check_af5eaa2da33e_21 e = .exercised ∨
      review check_af5eaa2da33e_21 e = .prohibited ↔ occurred check_af5eaa2da33e_21 e :=
  event_iff check_af5eaa2da33e_21 e
example : tests check_af5eaa2da33e_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第四十二条（节选）　机场范围内设置的广告设施以及宣传牌、指示牌、霓虹灯等非广告设施应当保持整洁和功能完好。
正向行为及其限定核对
-/
def check_4f52c375c26f_42 : Rule :=
  ⟨"机场范围内设置的广告设施以及宣传牌、指示牌、霓虹灯等非广告设施", .duty, none, "保持", "整洁和功能完好"⟩
theorem rule_4f52c375c26f_42 (e : Evidence) :
    review check_4f52c375c26f_42 e = .fulfilled ∨ review check_4f52c375c26f_42 e = .exercised ∨
      review check_4f52c375c26f_42 e = .prohibited ↔ occurred check_4f52c375c26f_42 e :=
  event_iff check_4f52c375c26f_42 e
example : tests check_4f52c375c26f_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第八条（节选）　从事测绘活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_8d56befcd458_8 : Rule :=
  ⟨"从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_8d56befcd458_8 (e : Evidence) :
    review check_8d56befcd458_8 e = .fulfilled ∨ review check_8d56befcd458_8 e = .exercised ∨
      review check_8d56befcd458_8 e = .prohibited ↔ occurred check_8d56befcd458_8 e :=
  event_iff check_8d56befcd458_8 e
example : tests check_8d56befcd458_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十八条（节选）　消费者协会和其他消费者组织不得从事商品经营和营利性服务，
禁止行为与对象同案核对
-/
def check_c45a9b0f604d_38 : Rule :=
  ⟨"消费者协会和其他消费者组织", .ban, none, "从事", "商品经营和营利性服务"⟩
theorem rule_c45a9b0f604d_38 (e : Evidence) :
    review check_c45a9b0f604d_38 e = .fulfilled ∨ review check_c45a9b0f604d_38 e = .exercised ∨
      review check_c45a9b0f604d_38 e = .prohibited ↔ occurred check_c45a9b0f604d_38 e :=
  event_iff check_c45a9b0f604d_38 e
example : tests check_c45a9b0f604d_38 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第四十七条（节选）　消费者投诉、申诉，应当提供购货凭证、服务单据或者其他有关证据。
正向行为及其限定核对
-/
def check_c45a9b0f604d_47 : Rule :=
  ⟨"消费者投诉、申诉，", .duty, none, "提供", "购货凭证、服务单据或者其他有关证据"⟩
theorem rule_c45a9b0f604d_47 (e : Evidence) :
    review check_c45a9b0f604d_47 e = .fulfilled ∨ review check_c45a9b0f604d_47 e = .exercised ∨
      review check_c45a9b0f604d_47 e = .prohibited ↔ occurred check_c45a9b0f604d_47 e :=
  event_iff check_c45a9b0f604d_47 e
example : tests check_c45a9b0f604d_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第八条（节选）　集中统一保管场所应当建立来源去向明晰、管理全程可控、全面接受监督的涉案财物集中统一保管信息系统。
正向行为及其限定核对
-/
def check_7a7a9e3bc31f_8 : Rule :=
  ⟨"集中统一保管场所", .duty, none, "建立", "来源去向明晰、管理全程可控、全面接受监督的涉案财物集中统一保管信息系统"⟩
theorem rule_7a7a9e3bc31f_8 (e : Evidence) :
    review check_7a7a9e3bc31f_8 e = .fulfilled ∨ review check_7a7a9e3bc31f_8 e = .exercised ∨
      review check_7a7a9e3bc31f_8 e = .prohibited ↔ occurred check_7a7a9e3bc31f_8 e :=
  event_iff check_7a7a9e3bc31f_8 e
example : tests check_7a7a9e3bc31f_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十九条（节选）　价格不明或者价格有争议的涉案财物应当进行价格认定。
正向行为及其限定核对
-/
def check_7a7a9e3bc31f_19 : Rule :=
  ⟨"价格不明或者价格有争议的涉案财物", .duty, none, "进行", "价格认定"⟩
theorem rule_7a7a9e3bc31f_19 (e : Evidence) :
    review check_7a7a9e3bc31f_19 e = .fulfilled ∨ review check_7a7a9e3bc31f_19 e = .exercised ∨
      review check_7a7a9e3bc31f_19 e = .prohibited ↔ occurred check_7a7a9e3bc31f_19 e :=
  event_iff check_7a7a9e3bc31f_19 e
example : tests check_7a7a9e3bc31f_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第三十一条（节选）　价格认定机构办理价格认定事项不得收取任何费用。
禁止行为与对象同案核对
-/
def check_7a7a9e3bc31f_31 : Rule :=
  ⟨"价格认定机构办理价格认定事项", .ban, none, "收取", "任何费用"⟩
theorem rule_7a7a9e3bc31f_31 (e : Evidence) :
    review check_7a7a9e3bc31f_31 e = .fulfilled ∨ review check_7a7a9e3bc31f_31 e = .exercised ∨
      review check_7a7a9e3bc31f_31 e = .prohibited ↔ occurred check_7a7a9e3bc31f_31 e :=
  event_iff check_7a7a9e3bc31f_31 e
example : tests check_7a7a9e3bc31f_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第三十六条（节选）　因黄河河道滚动新产生的滩涂湿地，应当列入黄河湿地保护范围，
正向行为及其限定核对
-/
def check_759913f3cad4_36 : Rule :=
  ⟨"因黄河河道滚动新产生的滩涂湿地，", .duty, none, "列入", "黄河湿地保护范围"⟩
theorem rule_759913f3cad4_36 (e : Evidence) :
    review check_759913f3cad4_36 e = .fulfilled ∨ review check_759913f3cad4_36 e = .exercised ∨
      review check_759913f3cad4_36 e = .prohibited ↔ occurred check_759913f3cad4_36 e :=
  event_iff check_759913f3cad4_36 e
example : tests check_759913f3cad4_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二十条（节选）　烟草制品批发企业批发的烟草制品应当具有国家烟草专卖行政主管部门监制的货源识别标识。
正向行为及其限定核对
-/
def check_c80d7d012819_20 : Rule :=
  ⟨"烟草制品批发企业批发的烟草制品", .duty, none, "具有", "国家烟草专卖行政主管部门监制的货源识别标识"⟩
theorem rule_c80d7d012819_20 (e : Evidence) :
    review check_c80d7d012819_20 e = .fulfilled ∨ review check_c80d7d012819_20 e = .exercised ∨
      review check_c80d7d012819_20 e = .prohibited ↔ occurred check_c80d7d012819_20 e :=
  event_iff check_c80d7d012819_20 e
example : tests check_c80d7d012819_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第四条（节选）　煤炭开发应当实行统一规划、合理布局、综合利用的方针。
正向行为及其限定核对
-/
def check_8ea8d7d183af_4 : Rule :=
  ⟨"煤炭开发", .duty, none, "实行", "统一规划、合理布局、综合利用的方针"⟩
theorem rule_8ea8d7d183af_4 (e : Evidence) :
    review check_8ea8d7d183af_4 e = .fulfilled ∨ review check_8ea8d7d183af_4 e = .exercised ∨
      review check_8ea8d7d183af_4 e = .prohibited ↔ occurred check_8ea8d7d183af_4 e :=
  event_iff check_8ea8d7d183af_4 e
example : tests check_8ea8d7d183af_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第三十九条（节选）　从事物业服务的企业应当具有独立的法人资格，
正向行为及其限定核对
-/
def check_f97e84ca3def_39 : Rule :=
  ⟨"从事物业服务的企业", .duty, none, "具有", "独立的法人资格"⟩
theorem rule_f97e84ca3def_39 (e : Evidence) :
    review check_f97e84ca3def_39 e = .fulfilled ∨ review check_f97e84ca3def_39 e = .exercised ∨
      review check_f97e84ca3def_39 e = .prohibited ↔ occurred check_f97e84ca3def_39 e :=
  event_iff check_f97e84ca3def_39 e
example : tests check_f97e84ca3def_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第四十六条（节选）　畜禽养殖和畜禽产品生产应当严格执行国家质量安全标准，
正向行为及其限定核对
-/
def check_f4d2cdaac189_46 : Rule :=
  ⟨"畜禽养殖和畜禽产品生产", .duty, (some "严格"), "执行", "国家质量安全标准"⟩
theorem rule_f4d2cdaac189_46 (e : Evidence) :
    review check_f4d2cdaac189_46 e = .fulfilled ∨ review check_f4d2cdaac189_46 e = .exercised ∨
      review check_f4d2cdaac189_46 e = .prohibited ↔ occurred check_f4d2cdaac189_46 e :=
  event_iff check_f4d2cdaac189_46 e
example : tests check_f4d2cdaac189_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第二十六条（节选）　人民调解组织依法调解民间矛盾纠纷，可以接受其他单位或者组织委派、委托、邀请调解矛盾纠纷。
可选行为及其限定核对
-/
def check_2b4ffb3c0643_26 : Rule :=
  ⟨"人民调解组织依法调解民间矛盾纠纷，", .option, none, "接受", "其他单位或者组织委派、委托、邀请调解矛盾纠纷"⟩
theorem rule_2b4ffb3c0643_26 (e : Evidence) :
    review check_2b4ffb3c0643_26 e = .fulfilled ∨ review check_2b4ffb3c0643_26 e = .exercised ∨
      review check_2b4ffb3c0643_26 e = .prohibited ↔ occurred check_2b4ffb3c0643_26 e :=
  event_iff check_2b4ffb3c0643_26 e
example : tests check_2b4ffb3c0643_26 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第九条（节选）　广播、电视、报刊、网络等媒体应当加强诚信宣传,营造良好的社会诚信氛围。
正向行为及其限定核对
-/
def check_d26d6050f7b1_9 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", .duty, none, "加强", "诚信宣传,营造良好的社会诚信氛围"⟩
theorem rule_d26d6050f7b1_9 (e : Evidence) :
    review check_d26d6050f7b1_9 e = .fulfilled ∨ review check_d26d6050f7b1_9 e = .exercised ∨
      review check_d26d6050f7b1_9 e = .prohibited ↔ occurred check_d26d6050f7b1_9 e :=
  event_iff check_d26d6050f7b1_9 e
example : tests check_d26d6050f7b1_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第九条（节选）　社会治理工作应当尊重人民群众的主体地位，
正向行为及其限定核对
-/
def check_414b8e932f98_9 : Rule :=
  ⟨"社会治理工作", .duty, none, "尊重", "人民群众的主体地位"⟩
theorem rule_414b8e932f98_9 (e : Evidence) :
    review check_414b8e932f98_9 e = .fulfilled ∨ review check_414b8e932f98_9 e = .exercised ∨
      review check_414b8e932f98_9 e = .prohibited ↔ occurred check_414b8e932f98_9 e :=
  event_iff check_414b8e932f98_9 e
example : tests check_414b8e932f98_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第十六条（节选）　各类学校及其他教育机构、职业培训机构应当结合教育培训规划,根据教育培训对象的身心特点、工作性质,重点开展理想信念、人文素养、法律知识、社会公德、职业道德、安全常识等内容的社会科学普及活动。
正向行为及其限定核对
-/
def check_6dc7fcfb8e83_16 : Rule :=
  ⟨"各类学校及其他教育机构、职业培训机构", .duty, none, "结合", "教育培训规划,根据教育培训对象的身心特点、工作性质,重点开展理想信念、人文素养、法律知识、社会公德、职业道德、安全常识等内容的社会科学普及活动"⟩
theorem rule_6dc7fcfb8e83_16 (e : Evidence) :
    review check_6dc7fcfb8e83_16 e = .fulfilled ∨ review check_6dc7fcfb8e83_16 e = .exercised ∨
      review check_6dc7fcfb8e83_16 e = .prohibited ↔ occurred check_6dc7fcfb8e83_16 e :=
  event_iff check_6dc7fcfb8e83_16 e
example : tests check_6dc7fcfb8e83_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第十四条（节选）　国家机关、社会团体、企业事业单位以及其他组织，应当参与社会性禁毒宣传教育工作，
正向行为及其限定核对
-/
def check_cfdbd5f9f651_14 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织，", .duty, none, "参与", "社会性禁毒宣传教育工作"⟩
theorem rule_cfdbd5f9f651_14 (e : Evidence) :
    review check_cfdbd5f9f651_14 e = .fulfilled ∨ review check_cfdbd5f9f651_14 e = .exercised ∨
      review check_cfdbd5f9f651_14 e = .prohibited ↔ occurred check_cfdbd5f9f651_14 e :=
  event_iff check_cfdbd5f9f651_14 e
example : tests check_cfdbd5f9f651_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十三条（节选）　河南省科学院应当建设高端科技智库，
正向行为及其限定核对
-/
def check_beedab703199_23 : Rule :=
  ⟨"河南省科学院", .duty, none, "建设", "高端科技智库"⟩
theorem rule_beedab703199_23 (e : Evidence) :
    review check_beedab703199_23 e = .fulfilled ∨ review check_beedab703199_23 e = .exercised ∨
      review check_beedab703199_23 e = .prohibited ↔ occurred check_beedab703199_23 e :=
  event_iff check_beedab703199_23 e
example : tests check_beedab703199_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十三条（节选）　经济功能区负责统计工作的机构应当配备专职或者兼职统计人员，
正向行为及其限定核对
-/
def check_13b32714f667_13 : Rule :=
  ⟨"经济功能区负责统计工作的机构", .duty, none, "配备", "专职或者兼职统计人员"⟩
theorem rule_13b32714f667_13 (e : Evidence) :
    review check_13b32714f667_13 e = .fulfilled ∨ review check_13b32714f667_13 e = .exercised ∨
      review check_13b32714f667_13 e = .prohibited ↔ occurred check_13b32714f667_13 e :=
  event_iff check_13b32714f667_13 e
example : tests check_13b32714f667_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十五条（节选）　乡镇人民政府、街道办事处统计员的调动，应当征得县级人民政府统计机构的同意。
正向行为及其限定核对
-/
def check_13b32714f667_15 : Rule :=
  ⟨"乡镇人民政府、街道办事处统计员的调动，", .duty, none, "征得", "县级人民政府统计机构的同意"⟩
theorem rule_13b32714f667_15 (e : Evidence) :
    review check_13b32714f667_15 e = .fulfilled ∨ review check_13b32714f667_15 e = .exercised ∨
      review check_13b32714f667_15 e = .prohibited ↔ occurred check_13b32714f667_15 e :=
  event_iff check_13b32714f667_15 e
example : tests check_13b32714f667_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第五十四条（节选）　各级人民政府应当发展老年教育，
正向行为及其限定核对
-/
def check_74d5716a033c_54 : Rule :=
  ⟨"各级人民政府", .duty, none, "发展", "老年教育"⟩
theorem rule_74d5716a033c_54 (e : Evidence) :
    review check_74d5716a033c_54 e = .fulfilled ∨ review check_74d5716a033c_54 e = .exercised ∨
      review check_74d5716a033c_54 e = .prohibited ↔ occurred check_74d5716a033c_54 e :=
  event_iff check_74d5716a033c_54 e
example : tests check_74d5716a033c_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第三十三条（节选）　从事职业教育的教师应当具有国家规定的任职资格。
正向行为及其限定核对
-/
def check_c0c90a627d25_33 : Rule :=
  ⟨"从事职业教育的教师", .duty, none, "具有", "国家规定的任职资格"⟩
theorem rule_c0c90a627d25_33 (e : Evidence) :
    review check_c0c90a627d25_33 e = .fulfilled ∨ review check_c0c90a627d25_33 e = .exercised ∨
      review check_c0c90a627d25_33 e = .prohibited ↔ occurred check_c0c90a627d25_33 e :=
  event_iff check_c0c90a627d25_33 e
example : tests check_c0c90a627d25_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第十六条（节选）　人大街道工委干部的培养、选拔和任用应当纳入本地干部队伍建设总体规划。
正向行为及其限定核对
-/
def check_b24ce65ddeb5_16 : Rule :=
  ⟨"人大街道工委干部的培养、选拔和任用", .duty, none, "纳入", "本地干部队伍建设总体规划"⟩
theorem rule_b24ce65ddeb5_16 (e : Evidence) :
    review check_b24ce65ddeb5_16 e = .fulfilled ∨ review check_b24ce65ddeb5_16 e = .exercised ∨
      review check_b24ce65ddeb5_16 e = .prohibited ↔ occurred check_b24ce65ddeb5_16 e :=
  event_iff check_b24ce65ddeb5_16 e
example : tests check_b24ce65ddeb5_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十二条（节选）　对务工人员集中的用人单位，劳动保障行政部门应当进行经常性指导和检查，
正向行为及其限定核对
-/
def check_22cf6d0080c0_42 : Rule :=
  ⟨"对务工人员集中的用人单位，劳动保障行政部门", .duty, none, "进行", "经常性指导和检查"⟩
theorem rule_22cf6d0080c0_42 (e : Evidence) :
    review check_22cf6d0080c0_42 e = .fulfilled ∨ review check_22cf6d0080c0_42 e = .exercised ∨
      review check_22cf6d0080c0_42 e = .prohibited ↔ occurred check_22cf6d0080c0_42 e :=
  event_iff check_22cf6d0080c0_42 e
example : tests check_22cf6d0080c0_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第十四条（节选）　露天矿山企业应当采用合理的开采顺序、方法和选矿工艺，
正向行为及其限定核对
-/
def check_b8bf1e4c36dc_14 : Rule :=
  ⟨"露天矿山企业", .duty, none, "采用", "合理的开采顺序、方法和选矿工艺"⟩
theorem rule_b8bf1e4c36dc_14 (e : Evidence) :
    review check_b8bf1e4c36dc_14 e = .fulfilled ∨ review check_b8bf1e4c36dc_14 e = .exercised ∨
      review check_b8bf1e4c36dc_14 e = .prohibited ↔ occurred check_b8bf1e4c36dc_14 e :=
  event_iff check_b8bf1e4c36dc_14 e
example : tests check_b8bf1e4c36dc_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第七条（节选）　文化馆（站）、博物馆、图书馆、美术馆、科技馆等公共文化机构，以及村（居）民委员会组织开展非物质文化遗产保护、保存工作，文化主管部门应当予以指导和支持。
正向行为及其限定核对
-/
def check_29e69fa4323d_7 : Rule :=
  ⟨"文化馆（站）、博物馆、图书馆、美术馆、科技馆等公共文化机构，以及村（居）民委员会组织开展非物质文化遗产保护、保存工作，文化主管部门", .duty, none, "予以", "指导和支持"⟩
theorem rule_29e69fa4323d_7 (e : Evidence) :
    review check_29e69fa4323d_7 e = .fulfilled ∨ review check_29e69fa4323d_7 e = .exercised ∨
      review check_29e69fa4323d_7 e = .prohibited ↔ occurred check_29e69fa4323d_7 e :=
  event_iff check_29e69fa4323d_7 e
example : tests check_29e69fa4323d_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第十三条（节选）　开展非物质文化遗产调查活动时，应当征得被调查对象同意，
正向行为及其限定核对
-/
def check_29e69fa4323d_13 : Rule :=
  ⟨"开展非物质文化遗产调查活动时，", .duty, none, "征得", "被调查对象同意"⟩
theorem rule_29e69fa4323d_13 (e : Evidence) :
    review check_29e69fa4323d_13 e = .fulfilled ∨ review check_29e69fa4323d_13 e = .exercised ∨
      review check_29e69fa4323d_13 e = .prohibited ↔ occurred check_29e69fa4323d_13 e :=
  event_iff check_29e69fa4323d_13 e
example : tests check_29e69fa4323d_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十四条（节选）　小作坊向商场、超市、单位食堂、餐饮服务单位或者通过网络销售其生产加工的食品，应当提供登记证或者食品检验合格证明文件。
正向行为及其限定核对
-/
def check_a3d89c95c867_24 : Rule :=
  ⟨"小作坊向商场、超市、单位食堂、餐饮服务单位或者通过网络销售其生产加工的食品，", .duty, none, "提供", "登记证或者食品检验合格证明文件"⟩
theorem rule_a3d89c95c867_24 (e : Evidence) :
    review check_a3d89c95c867_24 e = .fulfilled ∨ review check_a3d89c95c867_24 e = .exercised ∨
      review check_a3d89c95c867_24 e = .prohibited ↔ occurred check_a3d89c95c867_24 e :=
  event_iff check_a3d89c95c867_24 e
example : tests check_a3d89c95c867_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第二十七条（节选）　高速公路经营者应当加强对所管辖高速公路桥下空间和涵洞的日常巡查和管理，
正向行为及其限定核对
-/
def check_36a9e4726305_27 : Rule :=
  ⟨"高速公路经营者", .duty, none, "加强", "对所管辖高速公路桥下空间和涵洞的日常巡查和管理"⟩
theorem rule_36a9e4726305_27 (e : Evidence) :
    review check_36a9e4726305_27 e = .fulfilled ∨ review check_36a9e4726305_27 e = .exercised ∨
      review check_36a9e4726305_27 e = .prohibited ↔ occurred check_36a9e4726305_27 e :=
  event_iff check_36a9e4726305_27 e
example : tests check_36a9e4726305_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十一条（节选）　严格控制在黄河大堤上修建工程，确需修建的，应当事先征得当地黄河河务部门的意见，
正向行为及其限定核对
-/
def check_c05832e41427_11 : Rule :=
  ⟨"严格控制在黄河大堤上修建工程，确需修建的，", .duty, (some "事先"), "征得", "当地黄河河务部门的意见"⟩
theorem rule_c05832e41427_11 (e : Evidence) :
    review check_c05832e41427_11 e = .fulfilled ∨ review check_c05832e41427_11 e = .exercised ∨
      review check_c05832e41427_11 e = .prohibited ↔ occurred check_c05832e41427_11 e :=
  event_iff check_c05832e41427_11 e
example : tests check_c05832e41427_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第二十三条（节选）　黄河汛期的工程管理运用，应当服从有管辖权的防汛指挥部统一指挥、调度，
正向行为及其限定核对
-/
def check_c05832e41427_23 : Rule :=
  ⟨"黄河汛期的工程管理运用，", .duty, none, "服从", "有管辖权的防汛指挥部统一指挥、调度"⟩
theorem rule_c05832e41427_23 (e : Evidence) :
    review check_c05832e41427_23 e = .fulfilled ∨ review check_c05832e41427_23 e = .exercised ∨
      review check_c05832e41427_23 e = .prohibited ↔ occurred check_c05832e41427_23 e :=
  event_iff check_c05832e41427_23 e
example : tests check_c05832e41427_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第三十一条（节选）　汛期或者黄河工程抢险期间，船舶行驶和停靠应当遵守防汛抗旱指挥部的规定或者指令。
正向行为及其限定核对
-/
def check_af5bc69ebd3e_31 : Rule :=
  ⟨"汛期或者黄河工程抢险期间，船舶行驶和停靠", .duty, none, "遵守", "防汛抗旱指挥部的规定或者指令"⟩
theorem rule_af5bc69ebd3e_31 (e : Evidence) :
    review check_af5bc69ebd3e_31 e = .fulfilled ∨ review check_af5bc69ebd3e_31 e = .exercised ∨
      review check_af5bc69ebd3e_31 e = .prohibited ↔ occurred check_af5bc69ebd3e_31 e :=
  event_iff check_af5bc69ebd3e_31 e
example : tests check_af5bc69ebd3e_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
