import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第十三条（节选）　鼓励公民、法人和其他组织挖掘文化、工业和生态等旅游资源，开展具有地方特色、民族特色、文化内涵的旅游节庆活动，培育旅游品牌。
政策表述与事项
-/
def check_81282ad65c31_13 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织挖掘文化、工业和生态等旅游资源，开展具有地方特色、民族特色、文化内涵的旅游节庆活动，培育旅游品牌"⟩
theorem rule_81282ad65c31_13 (e : Evidence) (cs : List Claim) :
    review check_81282ad65c31_13 e cs = .matchesText ↔ applies check_81282ad65c31_13 e cs :=
  matches_iff check_81282ad65c31_13 e cs
example : tests check_81282ad65c31_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十一条（节选）　引导和鼓励各类科技企业孵化器与天使投资、创业投资相结合，加速企业孵化。
政策表述与事项
-/
def check_80aaaaa7d9dc_11 : Rule := ⟨"", [.guide, .encourage], .none, "各类科技企业孵化器与天使投资、创业投资相结合，加速企业孵化"⟩
theorem rule_80aaaaa7d9dc_11 (e : Evidence) (cs : List Claim) :
    review check_80aaaaa7d9dc_11 e cs = .matchesText ↔ applies check_80aaaaa7d9dc_11 e cs :=
  matches_iff check_80aaaaa7d9dc_11 e cs
example : tests check_80aaaaa7d9dc_11 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十四条（节选）　鼓励发展跨境电子商务，建立贸易平台和国际营销网络，依靠产品和技术大规模开拓市场。
政策表述与事项
-/
def check_80aaaaa7d9dc_14 : Rule := ⟨"", [.encourage], .none, "发展跨境电子商务，建立贸易平台和国际营销网络，依靠产品和技术大规模开拓市场"⟩
theorem rule_80aaaaa7d9dc_14 (e : Evidence) (cs : List Claim) :
    review check_80aaaaa7d9dc_14 e cs = .matchesText ↔ applies check_80aaaaa7d9dc_14 e cs :=
  matches_iff check_80aaaaa7d9dc_14 e cs
example : tests check_80aaaaa7d9dc_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第二十九条（节选）　鼓励引进符合产业发展规划和产业政策，成长性好、市场前景广阔，具有示范带动作用的项目和企业。
政策表述与事项
-/
def check_80aaaaa7d9dc_29 : Rule := ⟨"", [.encourage], .none, "引进符合产业发展规划和产业政策，成长性好、市场前景广阔，具有示范带动作用的项目和企业"⟩
theorem rule_80aaaaa7d9dc_29 (e : Evidence) (cs : List Claim) :
    review check_80aaaaa7d9dc_29 e cs = .matchesText ↔ applies check_80aaaaa7d9dc_29 e cs :=
  matches_iff check_80aaaaa7d9dc_29 e cs
example : tests check_80aaaaa7d9dc_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第二十六条（节选）　鼓励对公路、城市道路改造时，采用低噪声路面材料及技术、改进减速带、提升路面平整度、种植绿化带等措施，降低交通运输噪声污染。
政策表述与事项
-/
def check_eddb072bf372_26 : Rule := ⟨"", [.encourage], .none, "对公路、城市道路改造时，采用低噪声路面材料及技术、改进减速带、提升路面平整度、种植绿化带等措施，降低交通运输噪声污染"⟩
theorem rule_eddb072bf372_26 (e : Evidence) (cs : List Claim) :
    review check_eddb072bf372_26 e cs = .matchesText ↔ applies check_eddb072bf372_26 e cs :=
  matches_iff check_eddb072bf372_26 e cs
example : tests check_eddb072bf372_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第三十五条（节选）　鼓励工业园区进行噪声污染分区管控，优化设备布局和物流运输路线，采用低噪声设备和运输工具。
政策表述与事项
-/
def check_eddb072bf372_35 : Rule := ⟨"", [.encourage], .none, "工业园区进行噪声污染分区管控，优化设备布局和物流运输路线，采用低噪声设备和运输工具"⟩
theorem rule_eddb072bf372_35 (e : Evidence) (cs : List Claim) :
    review check_eddb072bf372_35 e cs = .matchesText ↔ applies check_eddb072bf372_35 e cs :=
  matches_iff check_eddb072bf372_35 e cs
example : tests check_eddb072bf372_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第七条（节选）　鼓励供水企业开展科技研发，推广应用新技术、新设备和新材料，建立智能化管理方式，提升供水质量和管理水平。
政策表述与事项
-/
def check_80292d0d0b18_7 : Rule := ⟨"", [.encourage], .none, "供水企业开展科技研发，推广应用新技术、新设备和新材料，建立智能化管理方式，提升供水质量和管理水平"⟩
theorem rule_80292d0d0b18_7 (e : Evidence) (cs : List Claim) :
    review check_80292d0d0b18_7 e cs = .matchesText ↔ applies check_80292d0d0b18_7 e cs :=
  matches_iff check_80292d0d0b18_7 e cs
example : tests check_80292d0d0b18_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第十二条（节选）　鼓励二次供水实施统一规划设计、统一组织建设、统一管理维护，保障城市正常供水、安全供水。
政策表述与事项
-/
def check_80292d0d0b18_12 : Rule := ⟨"", [.encourage], .none, "二次供水实施统一规划设计、统一组织建设、统一管理维护，保障城市正常供水、安全供水"⟩
theorem rule_80292d0d0b18_12 (e : Evidence) (cs : List Claim) :
    review check_80292d0d0b18_12 e cs = .matchesText ↔ applies check_80292d0d0b18_12 e cs :=
  matches_iff check_80292d0d0b18_12 e cs
example : tests check_80292d0d0b18_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第六条（节选）　鼓励单位和个人投资、捐资兴建环境卫生设施，兴办环境卫生企业，逐步实行社会化服务。
政策表述与事项
-/
def check_06e405dce61d_6 : Rule := ⟨"", [.encourage], .none, "单位和个人投资、捐资兴建环境卫生设施，兴办环境卫生企业，逐步实行社会化服务"⟩
theorem rule_06e405dce61d_6 (e : Evidence) (cs : List Claim) :
    review check_06e405dce61d_6 e cs = .matchesText ↔ applies check_06e405dce61d_6 e cs :=
  matches_iff check_06e405dce61d_6 e cs
example : tests check_06e405dce61d_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第七条（节选）　倡导家庭成员与老年人共同生活或者就近居住，承担照料责任。
政策表述与事项
-/
def check_2adb98857260_7 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住，承担照料责任"⟩
theorem rule_2adb98857260_7 (e : Evidence) (cs : List Claim) :
    review check_2adb98857260_7 e cs = .matchesText ↔ applies check_2adb98857260_7 e cs :=
  matches_iff check_2adb98857260_7 e cs
example : tests check_2adb98857260_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十一条（节选）　鼓励和支持养老机构嵌入社区，参与居家养老服务设施运营管理，为老年人提供专业、便利的居家养老服务。
政策表述与事项
-/
def check_2adb98857260_11 : Rule := ⟨"", [.encourage, .support], .none, "养老机构嵌入社区，参与居家养老服务设施运营管理，为老年人提供专业、便利的居家养老服务"⟩
theorem rule_2adb98857260_11 (e : Evidence) (cs : List Claim) :
    review check_2adb98857260_11 e cs = .matchesText ↔ applies check_2adb98857260_11 e cs :=
  matches_iff check_2adb98857260_11 e cs
example : tests check_2adb98857260_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第二十三条（节选）　鼓励有关单位在招工、招生时，在同等条件下优先录用、录取有志愿服务经历者。
政策表述与事项
-/
def check_50f6d1ab0b4c_23 : Rule := ⟨"", [.encourage], .none, "有关单位在招工、招生时，在同等条件下优先录用、录取有志愿服务经历者"⟩
theorem rule_50f6d1ab0b4c_23 (e : Evidence) (cs : List Claim) :
    review check_50f6d1ab0b4c_23 e cs = .matchesText ↔ applies check_50f6d1ab0b4c_23 e cs :=
  matches_iff check_50f6d1ab0b4c_23 e cs
example : tests check_50f6d1ab0b4c_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第五条（节选）　鼓励和支持排水和污水处理的科学研究，引进和推广新技术、新工艺、新材料，提高排水的现代化水平。
政策表述与事项
-/
def check_dab99ad0a425_5 : Rule := ⟨"", [.encourage, .support], .none, "排水和污水处理的科学研究，引进和推广新技术、新工艺、新材料，提高排水的现代化水平"⟩
theorem rule_dab99ad0a425_5 (e : Evidence) (cs : List Claim) :
    review check_dab99ad0a425_5 e cs = .matchesText ↔ applies check_dab99ad0a425_5 e cs :=
  matches_iff check_dab99ad0a425_5 e cs
example : tests check_dab99ad0a425_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第二十条（节选）　鼓励和支持公民采取合法方式进行见义勇为，奖励和保护见义勇为人员，并在需要时为其提供法律援助。
政策表述与事项
-/
def check_87b01219eacf_20 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法方式进行见义勇为，奖励和保护见义勇为人员，并在需要时为其提供法律援助"⟩
theorem rule_87b01219eacf_20 (e : Evidence) (cs : List Claim) :
    review check_87b01219eacf_20 e cs = .matchesText ↔ applies check_87b01219eacf_20 e cs :=
  matches_iff check_87b01219eacf_20 e cs
example : tests check_87b01219eacf_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第二十二条（节选）　鼓励和支持国家机关、企事业单位、人民团体、社会组织为开展志愿服务提供场所和便利条件，设立爱心服务点，为环卫工人和其他户外工作者等需要帮助的人员提供饮用水、饭菜加热、休憩如厕等便利服务。
政策表述与事项
-/
def check_87b01219eacf_22 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位、人民团体、社会组织为开展志愿服务提供场所和便利条件，设立爱心服务点，为环卫工人和其他户外工作者等需要帮助的人员提供饮用水、饭菜加热、休憩如厕等便利服务"⟩
theorem rule_87b01219eacf_22 (e : Evidence) (cs : List Claim) :
    review check_87b01219eacf_22 e cs = .matchesText ↔ applies check_87b01219eacf_22 e cs :=
  matches_iff check_87b01219eacf_22 e cs
example : tests check_87b01219eacf_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第十八条（节选）　鼓励法律专家、法律工作者、法律专业学生等成立法治宣传志愿者协会，参与法治宣传教育工作，开展法治讲座、法治文艺、法律服务等法治宣传教育志愿公益活动。
政策表述与事项
-/
def check_f7b888c6c7c2_18 : Rule := ⟨"", [.encourage], .none, "法律专家、法律工作者、法律专业学生等成立法治宣传志愿者协会，参与法治宣传教育工作，开展法治讲座、法治文艺、法律服务等法治宣传教育志愿公益活动"⟩
theorem rule_f7b888c6c7c2_18 (e : Evidence) (cs : List Claim) :
    review check_f7b888c6c7c2_18 e cs = .matchesText ↔ applies check_f7b888c6c7c2_18 e cs :=
  matches_iff check_f7b888c6c7c2_18 e cs
example : tests check_f7b888c6c7c2_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第二十九条（节选）　鼓励生产者、销售者通过自主回收、联合回收或者委托回收等模式，提高废弃产品和包装物的回收再利用率。
政策表述与事项
-/
def check_5bd3e7a2b4f3_29 : Rule := ⟨"", [.encourage], .none, "生产者、销售者通过自主回收、联合回收或者委托回收等模式，提高废弃产品和包装物的回收再利用率"⟩
theorem rule_5bd3e7a2b4f3_29 (e : Evidence) (cs : List Claim) :
    review check_5bd3e7a2b4f3_29 e cs = .matchesText ↔ applies check_5bd3e7a2b4f3_29 e cs :=
  matches_iff check_5bd3e7a2b4f3_29 e cs
example : tests check_5bd3e7a2b4f3_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二十条（节选）　鼓励档案馆、博物馆、纪念馆、科技馆、方志馆、图书馆等收藏研究单位开展红色资源保护利用的业务交流，探索成立馆际联盟，推动在资源共享、展览展示、保护利用等领域的合作。
政策表述与事项
-/
def check_b828ce1a951d_20 : Rule := ⟨"", [.encourage], .none, "档案馆、博物馆、纪念馆、科技馆、方志馆、图书馆等收藏研究单位开展红色资源保护利用的业务交流，探索成立馆际联盟，推动在资源共享、展览展示、保护利用等领域的合作"⟩
theorem rule_b828ce1a951d_20 (e : Evidence) (cs : List Claim) :
    review check_b828ce1a951d_20 e cs = .matchesText ↔ applies check_b828ce1a951d_20 e cs :=
  matches_iff check_b828ce1a951d_20 e cs
example : tests check_b828ce1a951d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二十二条（节选）　鼓励社会资本依法投入红色资源保护利用工作，拓宽保护利用资金来源渠道。
政策表述与事项
-/
def check_b828ce1a951d_22 : Rule := ⟨"", [.encourage], .none, "社会资本依法投入红色资源保护利用工作，拓宽保护利用资金来源渠道"⟩
theorem rule_b828ce1a951d_22 (e : Evidence) (cs : List Claim) :
    review check_b828ce1a951d_22 e cs = .matchesText ↔ applies check_b828ce1a951d_22 e cs :=
  matches_iff check_b828ce1a951d_22 e cs
example : tests check_b828ce1a951d_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二十九条（节选）　鼓励编辑出版红色资源通俗读物和宣传资料，推动红色资源宣传进机关、进学校、进社区、进乡村、进企事业单位等。
政策表述与事项
-/
def check_b828ce1a951d_29 : Rule := ⟨"", [.encourage], .none, "编辑出版红色资源通俗读物和宣传资料，推动红色资源宣传进机关、进学校、进社区、进乡村、进企事业单位等"⟩
theorem rule_b828ce1a951d_29 (e : Evidence) (cs : List Claim) :
    review check_b828ce1a951d_29 e cs = .matchesText ↔ applies check_b828ce1a951d_29 e cs :=
  matches_iff check_b828ce1a951d_29 e cs
example : tests check_b828ce1a951d_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十六条（节选）　鼓励社会团体、企业事业单位设在社区内适合老年人特点的活动设施向老年人开放，形成资源共享。
政策表述与事项
-/
def check_1d737ae02982_26 : Rule := ⟨"", [.encourage], .none, "社会团体、企业事业单位设在社区内适合老年人特点的活动设施向老年人开放，形成资源共享"⟩
theorem rule_1d737ae02982_26 (e : Evidence) (cs : List Claim) :
    review check_1d737ae02982_26 e cs = .matchesText ↔ applies check_1d737ae02982_26 e cs :=
  matches_iff check_1d737ae02982_26 e cs
example : tests check_1d737ae02982_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第十二条（节选）　引导中小微企业与行业龙头企业建立创新战略合作关系，扶持中小微企业成长壮大。
政策表述与事项
-/
def check_a3d245287a44_12 : Rule := ⟨"", [.guide], .none, "中小微企业与行业龙头企业建立创新战略合作关系，扶持中小微企业成长壮大"⟩
theorem rule_a3d245287a44_12 (e : Evidence) (cs : List Claim) :
    review check_a3d245287a44_12 e cs = .matchesText ↔ applies check_a3d245287a44_12 e cs :=
  matches_iff check_a3d245287a44_12 e cs
example : tests check_a3d245287a44_12 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第十四条（节选）　鼓励公民、法人和其他组织申请和运用知识产权，发挥知识产权在建设创新型城市中的作用。
政策表述与事项
-/
def check_a3d245287a44_14 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织申请和运用知识产权，发挥知识产权在建设创新型城市中的作用"⟩
theorem rule_a3d245287a44_14 (e : Evidence) (cs : List Claim) :
    review check_a3d245287a44_14 e cs = .matchesText ↔ applies check_a3d245287a44_14 e cs :=
  matches_iff check_a3d245287a44_14 e cs
example : tests check_a3d245287a44_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第二十一条（节选）　鼓励高等学校、科研机构科学技术人员从事科技成果转化、技术咨询和技术服务工作，落实国家、省成果转化激励政策。
政策表述与事项
-/
def check_a3d245287a44_21 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构科学技术人员从事科技成果转化、技术咨询和技术服务工作，落实国家、省成果转化激励政策"⟩
theorem rule_a3d245287a44_21 (e : Evidence) (cs : List Claim) :
    review check_a3d245287a44_21 e cs = .matchesText ↔ applies check_a3d245287a44_21 e cs :=
  matches_iff check_a3d245287a44_21 e cs
example : tests check_a3d245287a44_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
