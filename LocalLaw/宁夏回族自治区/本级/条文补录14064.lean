import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二条（节选）　本条例所称人才，是指具有一定的知识或者技能，能够进行创造性劳动，为经济建设、政治建设、文化建设、社会建设和生态文明建设做出积极贡献的人，包括党政人才、企业经营管理人才、专业技术人才、高技能人才和农村实用人才等。
本法规术语与完整定义的双向比对
-/
def check_6375452b8989_2 : Rule :=
  ⟨"人才", "具有一定的知识或者技能，能够进行创造性劳动，为经济建设、政治建设、文化建设、社会建设和生态文明建设做出积极贡献的人，包括党政人才、企业经营管理人才、专业技术人才、高技能人才和农村实用人才等"⟩
theorem rule_6375452b8989_2 (e : Review) :
    assess check_6375452b8989_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6375452b8989_2.term = .yes ∧
      ((e.description check_6375452b8989_2.meaning = .yes ∧ e.usage check_6375452b8989_2.term = .no) ∨
       (e.description check_6375452b8989_2.meaning = .no ∧ e.usage check_6375452b8989_2.term = .yes)) :=
  conflict_iff check_6375452b8989_2 e
example : tests check_6375452b8989_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三条（节选）　本条例所称人民调解，是指人民调解委员会通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决民间纠纷的活动。
本法规术语与完整定义的双向比对
-/
def check_ccf5c4647fde_3 : Rule :=
  ⟨"人民调解", "人民调解委员会通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决民间纠纷的活动"⟩
theorem rule_ccf5c4647fde_3 (e : Review) :
    assess check_ccf5c4647fde_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ccf5c4647fde_3.term = .yes ∧
      ((e.description check_ccf5c4647fde_3.meaning = .yes ∧ e.usage check_ccf5c4647fde_3.term = .no) ∨
       (e.description check_ccf5c4647fde_3.meaning = .no ∧ e.usage check_ccf5c4647fde_3.term = .yes)) :=
  conflict_iff check_ccf5c4647fde_3 e
example : tests check_ccf5c4647fde_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三条（节选）　本条例所称营商环境，是指企业、个体工商户等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
本法规术语与完整定义的双向比对
-/
def check_5c38f80eb4a8_3 : Rule :=
  ⟨"营商环境", "企业、个体工商户等市场主体在市场经济活动中所涉及的体制机制性因素和条件"⟩
theorem rule_5c38f80eb4a8_3 (e : Review) :
    assess check_5c38f80eb4a8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5c38f80eb4a8_3.term = .yes ∧
      ((e.description check_5c38f80eb4a8_3.meaning = .yes ∧ e.usage check_5c38f80eb4a8_3.term = .no) ∨
       (e.description check_5c38f80eb4a8_3.meaning = .no ∧ e.usage check_5c38f80eb4a8_3.term = .yes)) :=
  conflict_iff check_5c38f80eb4a8_3 e
example : tests check_5c38f80eb4a8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第五十一条（节选）　本条例所称电力需求侧管理是指通过采取有效的激励措施，引导用户改变用电方式，提高终端用电效率，优化资源配置，改善和保护环境，实现最小成本电力服务所进行的用电管理活动。
本法规术语与完整定义的双向比对
-/
def check_83a6481c4672_51 : Rule :=
  ⟨"电力需求侧管理", "通过采取有效的激励措施，引导用户改变用电方式，提高终端用电效率，优化资源配置，改善和保护环境，实现最小成本电力服务所进行的用电管理活动"⟩
theorem rule_83a6481c4672_51 (e : Review) :
    assess check_83a6481c4672_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_83a6481c4672_51.term = .yes ∧
      ((e.description check_83a6481c4672_51.meaning = .yes ∧ e.usage check_83a6481c4672_51.term = .no) ∨
       (e.description check_83a6481c4672_51.meaning = .no ∧ e.usage check_83a6481c4672_51.term = .yes)) :=
  conflict_iff check_83a6481c4672_51 e
example : tests check_83a6481c4672_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三条（节选）　本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
本法规术语与完整定义的双向比对
-/
def check_c500cf2f13d9_3 : Rule :=
  ⟨"公共文化服务", "由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务"⟩
theorem rule_c500cf2f13d9_3 (e : Review) :
    assess check_c500cf2f13d9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c500cf2f13d9_3.term = .yes ∧
      ((e.description check_c500cf2f13d9_3.meaning = .yes ∧ e.usage check_c500cf2f13d9_3.term = .no) ∨
       (e.description check_c500cf2f13d9_3.meaning = .no ∧ e.usage check_c500cf2f13d9_3.term = .yes)) :=
  conflict_iff check_c500cf2f13d9_3 e
example : tests check_c500cf2f13d9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三条（节选）　本条例所称公证，是指公证机构根据自然人、法人和非法人组织（以下统称当事人）的申请，依照法定程序对民事法律行为、有法律意义的事实和文书的真实性、合法性予以证明的活动。
本法规术语与完整定义的双向比对
-/
def check_84a55c1379d8_3 : Rule :=
  ⟨"公证", "公证机构根据自然人、法人和非法人组织（以下统称当事人）的申请，依照法定程序对民事法律行为、有法律意义的事实和文书的真实性、合法性予以证明的活动"⟩
theorem rule_84a55c1379d8_3 (e : Review) :
    assess check_84a55c1379d8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_84a55c1379d8_3.term = .yes ∧
      ((e.description check_84a55c1379d8_3.meaning = .yes ∧ e.usage check_84a55c1379d8_3.term = .no) ∨
       (e.description check_84a55c1379d8_3.meaning = .no ∧ e.usage check_84a55c1379d8_3.term = .yes)) :=
  conflict_iff check_84a55c1379d8_3 e
example : tests check_84a55c1379d8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
本法规术语与完整定义的双向比对
-/
def check_9325cd749710_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动"⟩
theorem rule_9325cd749710_3 (e : Review) :
    assess check_9325cd749710_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9325cd749710_3.term = .yes ∧
      ((e.description check_9325cd749710_3.meaning = .yes ∧ e.usage check_9325cd749710_3.term = .no) ∨
       (e.description check_9325cd749710_3.meaning = .no ∧ e.usage check_9325cd749710_3.term = .yes)) :=
  conflict_iff check_9325cd749710_3 e
example : tests check_9325cd749710_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十三条（节选）　本条例所称国土空间相关专项规划，是指在特定区域（流域）、特定领域，为体现特定功能，对空间开发保护利用作出的专门安排，是涉及空间利用的专项规划。
本法规术语与完整定义的双向比对
-/
def check_2621b1950e60_23 : Rule :=
  ⟨"国土空间相关专项规划", "在特定区域（流域）、特定领域，为体现特定功能，对空间开发保护利用作出的专门安排，是涉及空间利用的专项规划"⟩
theorem rule_2621b1950e60_23 (e : Review) :
    assess check_2621b1950e60_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2621b1950e60_23.term = .yes ∧
      ((e.description check_2621b1950e60_23.meaning = .yes ∧ e.usage check_2621b1950e60_23.term = .no) ∨
       (e.description check_2621b1950e60_23.meaning = .no ∧ e.usage check_2621b1950e60_23.term = .yes)) :=
  conflict_iff check_2621b1950e60_23 e
example : tests check_2621b1950e60_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十三条（节选）　本条所称一次性开发，是指用于同一个项目、在同一宗土地上所进行的开垦。
本法规术语与完整定义的双向比对
-/
def check_ff1f1d0a0ad6_23 : Rule :=
  ⟨"一次性开发", "用于同一个项目、在同一宗土地上所进行的开垦"⟩
theorem rule_ff1f1d0a0ad6_23 (e : Review) :
    assess check_ff1f1d0a0ad6_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ff1f1d0a0ad6_23.term = .yes ∧
      ((e.description check_ff1f1d0a0ad6_23.meaning = .yes ∧ e.usage check_ff1f1d0a0ad6_23.term = .no) ∨
       (e.description check_ff1f1d0a0ad6_23.meaning = .no ∧ e.usage check_ff1f1d0a0ad6_23.term = .yes)) :=
  conflict_iff check_ff1f1d0a0ad6_23 e
example : tests check_ff1f1d0a0ad6_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十六条（节选）　本条例所称原粮，是指收割、打碾、脱粒后尚未碾磨加工的粮食，包括小麦、稻谷、玉米等。
本法规术语与完整定义的双向比对
-/
def check_1fdda9137c3d_46 : Rule :=
  ⟨"原粮", "收割、打碾、脱粒后尚未碾磨加工的粮食，包括小麦、稻谷、玉米等"⟩
theorem rule_1fdda9137c3d_46 (e : Review) :
    assess check_1fdda9137c3d_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1fdda9137c3d_46.term = .yes ∧
      ((e.description check_1fdda9137c3d_46.meaning = .yes ∧ e.usage check_1fdda9137c3d_46.term = .no) ∨
       (e.description check_1fdda9137c3d_46.meaning = .no ∧ e.usage check_1fdda9137c3d_46.term = .yes)) :=
  conflict_iff check_1fdda9137c3d_46 e
example : tests check_1fdda9137c3d_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三条（节选）　本条例所称家庭服务业，是指以家庭为服务对象，向家庭提供各类劳务，满足家庭生活需求的服务行业。
本法规术语与完整定义的双向比对
-/
def check_0a83b2fe9373_3 : Rule :=
  ⟨"家庭服务业", "以家庭为服务对象，向家庭提供各类劳务，满足家庭生活需求的服务行业"⟩
theorem rule_0a83b2fe9373_3 (e : Review) :
    assess check_0a83b2fe9373_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0a83b2fe9373_3.term = .yes ∧
      ((e.description check_0a83b2fe9373_3.meaning = .yes ∧ e.usage check_0a83b2fe9373_3.term = .no) ∨
       (e.description check_0a83b2fe9373_3.meaning = .no ∧ e.usage check_0a83b2fe9373_3.term = .yes)) :=
  conflict_iff check_0a83b2fe9373_3 e
example : tests check_0a83b2fe9373_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第九条（节选）　本条例所称家庭服务经营者，是指依法经工商行政管理部门登记注册，与家庭服务人员签订劳动合同并为其缴纳社会保险费用，从事家庭服务经营活动，为家庭服务消费者提供家庭服务的员工制家庭服务企业和个体经济组织。
本法规术语与完整定义的双向比对
-/
def check_0a83b2fe9373_9 : Rule :=
  ⟨"家庭服务经营者", "依法经工商行政管理部门登记注册，与家庭服务人员签订劳动合同并为其缴纳社会保险费用，从事家庭服务经营活动，为家庭服务消费者提供家庭服务的员工制家庭服务企业和个体经济组织"⟩
theorem rule_0a83b2fe9373_9 (e : Review) :
    assess check_0a83b2fe9373_9 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0a83b2fe9373_9.term = .yes ∧
      ((e.description check_0a83b2fe9373_9.meaning = .yes ∧ e.usage check_0a83b2fe9373_9.term = .no) ∨
       (e.description check_0a83b2fe9373_9.meaning = .no ∧ e.usage check_0a83b2fe9373_9.term = .yes)) :=
  conflict_iff check_0a83b2fe9373_9 e
example : tests check_0a83b2fe9373_9 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第三条（节选）　本条例所称岩画，是指由古代人类在岩石上凿刻、磨刻、使用颜料绘制的具有历史、艺术、科学价值的图形、文字、符号的总称。
本法规术语与完整定义的双向比对
-/
def check_67b64eb1b442_3 : Rule :=
  ⟨"岩画", "由古代人类在岩石上凿刻、磨刻、使用颜料绘制的具有历史、艺术、科学价值的图形、文字、符号的总称"⟩
theorem rule_67b64eb1b442_3 (e : Review) :
    assess check_67b64eb1b442_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_67b64eb1b442_3.term = .yes ∧
      ((e.description check_67b64eb1b442_3.meaning = .yes ∧ e.usage check_67b64eb1b442_3.term = .no) ∨
       (e.description check_67b64eb1b442_3.meaning = .no ∧ e.usage check_67b64eb1b442_3.term = .yes)) :=
  conflict_iff check_67b64eb1b442_3 e
example : tests check_67b64eb1b442_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第九条（节选）　本条例所称环境卫生设施，是指城市公共卫生设施和维护城市环境卫生作业的专用设施和工具，包括环境卫生专用标志、环境卫生专用车辆及其停车场、垃圾转运站、垃圾容器和垃圾、粪便处理厂（场）、公共厕所、果皮箱、公共张贴栏等。
本法规术语与完整定义的双向比对
-/
def check_788d88d6087e_9 : Rule :=
  ⟨"环境卫生设施", "城市公共卫生设施和维护城市环境卫生作业的专用设施和工具，包括环境卫生专用标志、环境卫生专用车辆及其停车场、垃圾转运站、垃圾容器和垃圾、粪便处理厂（场）、公共厕所、果皮箱、公共张贴栏等"⟩
theorem rule_788d88d6087e_9 (e : Review) :
    assess check_788d88d6087e_9 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_788d88d6087e_9.term = .yes ∧
      ((e.description check_788d88d6087e_9.meaning = .yes ∧ e.usage check_788d88d6087e_9.term = .no) ∨
       (e.description check_788d88d6087e_9.meaning = .no ∧ e.usage check_788d88d6087e_9.term = .yes)) :=
  conflict_iff check_788d88d6087e_9 e
example : tests check_788d88d6087e_9 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第七条（节选）　本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
本法规术语与完整定义的双向比对
-/
def check_2ee503995010_7 : Rule :=
  ⟨"志愿者", "以自己的时间、知识、技能、体力等从事志愿服务的自然人"⟩
theorem rule_2ee503995010_7 (e : Review) :
    assess check_2ee503995010_7 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2ee503995010_7.term = .yes ∧
      ((e.description check_2ee503995010_7.meaning = .yes ∧ e.usage check_2ee503995010_7.term = .no) ∨
       (e.description check_2ee503995010_7.meaning = .no ∧ e.usage check_2ee503995010_7.term = .yes)) :=
  conflict_iff check_2ee503995010_7 e
example : tests check_2ee503995010_7 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第三条（节选）　本条例所称机动车，是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
本法规术语与完整定义的双向比对
-/
def check_5131b4984288_3 : Rule :=
  ⟨"机动车", "以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆"⟩
theorem rule_5131b4984288_3 (e : Review) :
    assess check_5131b4984288_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5131b4984288_3.term = .yes ∧
      ((e.description check_5131b4984288_3.meaning = .yes ∧ e.usage check_5131b4984288_3.term = .no) ∨
       (e.description check_5131b4984288_3.meaning = .no ∧ e.usage check_5131b4984288_3.term = .yes)) :=
  conflict_iff check_5131b4984288_3 e
example : tests check_5131b4984288_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第七条（节选）　本条例所称重点污染物，是指国家确定的实施重点控制的污染物。
本法规术语与完整定义的双向比对
-/
def check_bed5e5192b3f_7 : Rule :=
  ⟨"重点污染物", "国家确定的实施重点控制的污染物"⟩
theorem rule_bed5e5192b3f_7 (e : Review) :
    assess check_bed5e5192b3f_7 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bed5e5192b3f_7.term = .yes ∧
      ((e.description check_bed5e5192b3f_7.meaning = .yes ∧ e.usage check_bed5e5192b3f_7.term = .no) ∨
       (e.description check_bed5e5192b3f_7.meaning = .no ∧ e.usage check_bed5e5192b3f_7.term = .yes)) :=
  conflict_iff check_bed5e5192b3f_7 e
example : tests check_bed5e5192b3f_7 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三条（节选）　本条例所称电力设施，是指发电、变电、充（换）电、电力线路、电力专用通讯、电力调度和电力交易场所设施及其有关辅助设施。
本法规术语与完整定义的双向比对
-/
def check_cde6c0e0527e_3 : Rule :=
  ⟨"电力设施", "发电、变电、充（换）电、电力线路、电力专用通讯、电力调度和电力交易场所设施及其有关辅助设施"⟩
theorem rule_cde6c0e0527e_3 (e : Review) :
    assess check_cde6c0e0527e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cde6c0e0527e_3.term = .yes ∧
      ((e.description check_cde6c0e0527e_3.meaning = .yes ∧ e.usage check_cde6c0e0527e_3.term = .no) ∨
       (e.description check_cde6c0e0527e_3.meaning = .no ∧ e.usage check_cde6c0e0527e_3.term = .yes)) :=
  conflict_iff check_cde6c0e0527e_3 e
example : tests check_cde6c0e0527e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第三条（节选）　本条例所称社会保障资金，是指国家和地方财政预算安排、依法征收和社会筹集的，用于保障公民基本生活需要的资金。
本法规术语与完整定义的双向比对
-/
def check_4cfc2a16b61d_3 : Rule :=
  ⟨"社会保障资金", "国家和地方财政预算安排、依法征收和社会筹集的，用于保障公民基本生活需要的资金"⟩
theorem rule_4cfc2a16b61d_3 (e : Review) :
    assess check_4cfc2a16b61d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4cfc2a16b61d_3.term = .yes ∧
      ((e.description check_4cfc2a16b61d_3.meaning = .yes ∧ e.usage check_4cfc2a16b61d_3.term = .no) ∨
       (e.description check_4cfc2a16b61d_3.meaning = .no ∧ e.usage check_4cfc2a16b61d_3.term = .yes)) :=
  conflict_iff check_4cfc2a16b61d_3 e
example : tests check_4cfc2a16b61d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中履行法定义务或者约定义务的状态。
本法规术语与完整定义的双向比对
-/
def check_54615066a49c_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中履行法定义务或者约定义务的状态"⟩
theorem rule_54615066a49c_3 (e : Review) :
    assess check_54615066a49c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_54615066a49c_3.term = .yes ∧
      ((e.description check_54615066a49c_3.meaning = .yes ∧ e.usage check_54615066a49c_3.term = .no) ∨
       (e.description check_54615066a49c_3.meaning = .no ∧ e.usage check_54615066a49c_3.term = .yes)) :=
  conflict_iff check_54615066a49c_3 e
example : tests check_54615066a49c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十四条（节选）　本条例所称信用信息，是指可用以识别、分析、判断信用主体信用状况的客观数据和资料，包括公共信用信息和非公共信用信息。
本法规术语与完整定义的双向比对
-/
def check_54615066a49c_24 : Rule :=
  ⟨"信用信息", "可用以识别、分析、判断信用主体信用状况的客观数据和资料，包括公共信用信息和非公共信用信息"⟩
theorem rule_54615066a49c_24 (e : Review) :
    assess check_54615066a49c_24 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_54615066a49c_24.term = .yes ∧
      ((e.description check_54615066a49c_24.meaning = .yes ∧ e.usage check_54615066a49c_24.term = .no) ∨
       (e.description check_54615066a49c_24.meaning = .no ∧ e.usage check_54615066a49c_24.term = .yes)) :=
  conflict_iff check_54615066a49c_24 e
example : tests check_54615066a49c_24 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三条（节选）　本条例所称绿色建筑，是指在建筑的全寿命期内，最大限度地节约资源、保护环境和减少污染，为人们提供健康、适用和高效的使用空间，与自然和谐共生的民用建筑。
本法规术语与完整定义的双向比对
-/
def check_91cf92da8b5d_3 : Rule :=
  ⟨"绿色建筑", "在建筑的全寿命期内，最大限度地节约资源、保护环境和减少污染，为人们提供健康、适用和高效的使用空间，与自然和谐共生的民用建筑"⟩
theorem rule_91cf92da8b5d_3 (e : Review) :
    assess check_91cf92da8b5d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_91cf92da8b5d_3.term = .yes ∧
      ((e.description check_91cf92da8b5d_3.meaning = .yes ∧ e.usage check_91cf92da8b5d_3.term = .no) ∨
       (e.description check_91cf92da8b5d_3.meaning = .no ∧ e.usage check_91cf92da8b5d_3.term = .yes)) :=
  conflict_iff check_91cf92da8b5d_3 e
example : tests check_91cf92da8b5d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三条（节选）　本条例所称长城，是指自治区行政区域内由国务院文物主管部门认定并公布的长城墙体、壕堑、单体建筑、关堡、相关设施等各类遗存。
本法规术语与完整定义的双向比对
-/
def check_0653c7d0b8f3_3 : Rule :=
  ⟨"长城", "自治区行政区域内由国务院文物主管部门认定并公布的长城墙体、壕堑、单体建筑、关堡、相关设施等各类遗存"⟩
theorem rule_0653c7d0b8f3_3 (e : Review) :
    assess check_0653c7d0b8f3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0653c7d0b8f3_3.term = .yes ∧
      ((e.description check_0653c7d0b8f3_3.meaning = .yes ∧ e.usage check_0653c7d0b8f3_3.term = .no) ∨
       (e.description check_0653c7d0b8f3_3.meaning = .no ∧ e.usage check_0653c7d0b8f3_3.term = .yes)) :=
  conflict_iff check_0653c7d0b8f3_3 e
example : tests check_0653c7d0b8f3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三条（节选）　本条例所称食品小作坊，是指有固定生产经营场所，生产加工规模小、从业人员少、生产条件和工艺技术简单，从事食品生产加工的经营者。
本法规术语与完整定义的双向比对
-/
def check_a1ca83c44c25_3 : Rule :=
  ⟨"食品小作坊", "有固定生产经营场所，生产加工规模小、从业人员少、生产条件和工艺技术简单，从事食品生产加工的经营者"⟩
theorem rule_a1ca83c44c25_3 (e : Review) :
    assess check_a1ca83c44c25_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a1ca83c44c25_3.term = .yes ∧
      ((e.description check_a1ca83c44c25_3.meaning = .yes ∧ e.usage check_a1ca83c44c25_3.term = .no) ∨
       (e.description check_a1ca83c44c25_3.meaning = .no ∧ e.usage check_a1ca83c44c25_3.term = .yes)) :=
  conflict_iff check_a1ca83c44c25_3 e
example : tests check_a1ca83c44c25_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
