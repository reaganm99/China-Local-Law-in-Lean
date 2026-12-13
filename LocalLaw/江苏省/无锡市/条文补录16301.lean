import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第六十七条（节选）　当事人有下列行为之一，构成违反治安管理行为的，依法给予治安管理处罚；给他人造成损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）隐瞒有关情况、提供虚假材料或者冒充他人申请不动产登记；（二）隐瞒有关情况、提供虚假材料或者冒充他人申请查询、复制登记资料；
按引导语核对前两项的归属
-/
def check_adf5ac18c003_67 : Rule :=
  ⟨"当事人有下列行为之一，构成违反治安管理行为的，依法给予治安管理处罚；给他人造成损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "隐瞒有关情况、提供虚假材料或者冒充他人申请不动产登记", "隐瞒有关情况、提供虚假材料或者冒充他人申请查询、复制登记资料"⟩
theorem rule_adf5ac18c003_67 (e : Evidence) (i : Position) :
    review check_adf5ac18c003_67 e i = .listed ↔
    e.applies check_adf5ac18c003_67 i (words check_adf5ac18c003_67 i) = .yes ∧
    e.fact check_adf5ac18c003_67 i (words check_adf5ac18c003_67 i) = .yes :=
  positive_iff check_adf5ac18c003_67 e i
example : tests check_adf5ac18c003_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第九条（节选）　市、不设区的市产品质量监督部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反本条例规定的行为进行查处时，可以行使下列职权：（一）对当事人涉嫌从事违反本条例的生产、销售活动的场所实施现场检查；（二）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌从事违反本条例的生产、销售活动有关的情况；
按引导语核对前两项的归属
-/
def check_c211ec5f449d_9 : Rule :=
  ⟨"市、不设区的市产品质量监督部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反本条例规定的行为进行查处时，可以行使下列职权", .member, "对当事人涉嫌从事违反本条例的生产、销售活动的场所实施现场检查", "向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌从事违反本条例的生产、销售活动有关的情况"⟩
theorem rule_c211ec5f449d_9 (e : Evidence) (i : Position) :
    review check_c211ec5f449d_9 e i = .listed ↔
    e.applies check_c211ec5f449d_9 i (words check_c211ec5f449d_9 i) = .yes ∧
    e.fact check_c211ec5f449d_9 i (words check_c211ec5f449d_9 i) = .yes :=
  positive_iff check_c211ec5f449d_9 e i
example : tests check_c211ec5f449d_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第十七条（节选）　客运、货运出租汽车应当符合下列规定：（一）车辆整洁，号牌清晰，在规定位置安装标志牌、标明经营者名称、车费标准、监督电话等。（二）装置符合规定要求的计价器、顶灯；配备通讯调度设施、电子货币收费系统的，保持其完好。
按引导语核对前两项义务
-/
def check_75b813b18933_17 : Rule :=
  ⟨"客运、货运出租汽车应当符合下列规定", .must, "车辆整洁，号牌清晰，在规定位置安装标志牌、标明经营者名称、车费标准、监督电话等", "装置符合规定要求的计价器、顶灯；配备通讯调度设施、电子货币收费系统的，保持其完好"⟩
theorem rule_75b813b18933_17 (e : Evidence) (i : Position) :
    review check_75b813b18933_17 e i = .fulfilled ↔
    e.applies check_75b813b18933_17 i (words check_75b813b18933_17 i) = .yes ∧
    e.fact check_75b813b18933_17 i (words check_75b813b18933_17 i) = .yes :=
  positive_iff check_75b813b18933_17 e i
example : tests check_75b813b18933_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第二十六条（节选）　下列城市道路范围内禁止占用：（一）公交站台两侧二十米范围内；（二）医院、学校、幼儿园、敬老院门前两侧各五十米范围内；
按引导语核对前两项禁止事项
-/
def check_c208b48f7dc5_26 : Rule :=
  ⟨"下列城市道路范围内禁止占用", .ban, "公交站台两侧二十米范围内", "医院、学校、幼儿园、敬老院门前两侧各五十米范围内"⟩
theorem rule_c208b48f7dc5_26 (e : Evidence) (i : Position) :
    review check_c208b48f7dc5_26 e i = .prohibited ↔
    e.applies check_c208b48f7dc5_26 i (words check_c208b48f7dc5_26 i) = .yes ∧
    e.fact check_c208b48f7dc5_26 i (words check_c208b48f7dc5_26 i) = .yes :=
  positive_iff check_c208b48f7dc5_26 e i
example : tests check_c208b48f7dc5_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十三条（节选）　市人民政府、两河沿岸区人民政府、园区管理机构应当在滨水公共空间内按照有关标准规范，为社会公众户外活动提供下列配套服务设施：（一）管理中心、游客服务中心等管理服务设施；（二）母婴室、饮水点、无障碍设施、休憩座椅亭棚、照明充电、自行车租赁等便民服务设施；
按引导语核对前两项的归属
-/
def check_411d801f030f_23 : Rule :=
  ⟨"市人民政府、两河沿岸区人民政府、园区管理机构应当在滨水公共空间内按照有关标准规范，为社会公众户外活动提供下列配套服务设施", .member, "管理中心、游客服务中心等管理服务设施", "母婴室、饮水点、无障碍设施、休憩座椅亭棚、照明充电、自行车租赁等便民服务设施"⟩
theorem rule_411d801f030f_23 (e : Evidence) (i : Position) :
    review check_411d801f030f_23 e i = .listed ↔
    e.applies check_411d801f030f_23 i (words check_411d801f030f_23 i) = .yes ∧
    e.fact check_411d801f030f_23 i (words check_411d801f030f_23 i) = .yes :=
  positive_iff check_411d801f030f_23 e i
example : tests check_411d801f030f_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第三十六条（节选）　负有安全生产监督管理职责的部门依法履行下列行业、领域安全生产监管职责：（一）建立安全生产监督行政执法责任制和安全生产监督管理制度，指导、监督、检查生产经营单位建立、健全和落实相应的安全生产管理制度；（二）对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准、地方标准的情况，落实安全生产管理机构及人员、按规定提取安全生产费用的情况进行检查；
按引导语核对前两项义务
-/
def check_3f1138a69e6d_36 : Rule :=
  ⟨"负有安全生产监督管理职责的部门依法履行下列行业、领域安全生产监管职责", .must, "建立安全生产监督行政执法责任制和安全生产监督管理制度，指导、监督、检查生产经营单位建立、健全和落实相应的安全生产管理制度", "对生产经营单位执行有关安全生产法律、法规和国家标准、行业标准、地方标准的情况，落实安全生产管理机构及人员、按规定提取安全生产费用的情况进行检查"⟩
theorem rule_3f1138a69e6d_36 (e : Evidence) (i : Position) :
    review check_3f1138a69e6d_36 e i = .fulfilled ↔
    e.applies check_3f1138a69e6d_36 i (words check_3f1138a69e6d_36 i) = .yes ∧
    e.fact check_3f1138a69e6d_36 i (words check_3f1138a69e6d_36 i) = .yes :=
  positive_iff check_3f1138a69e6d_36 e i
example : tests check_3f1138a69e6d_36 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第四十六条（节选）　负有安全生产监督管理职责的部门应当对本行业、领域和重点监管单位定期开展安全风险报告工作，加强研究、分析，推进风险防控信息交流和成果运用，强化源头治理和安全防控，并利用互联网对生产经营单位安全风险、事故隐患和监管执法等数据的交流共享和运用拓展，开展下列数字化安全风险防控：（一）加强感知设备建设规划和运用；（二）实行在线监管、远程监管、移动监管和智能预警等非现场监管；
按引导语核对前两项的归属
-/
def check_3f1138a69e6d_46 : Rule :=
  ⟨"负有安全生产监督管理职责的部门应当对本行业、领域和重点监管单位定期开展安全风险报告工作，加强研究、分析，推进风险防控信息交流和成果运用，强化源头治理和安全防控，并利用互联网对生产经营单位安全风险、事故隐患和监管执法等数据的交流共享和运用拓展，开展下列数字化安全风险防控", .member, "加强感知设备建设规划和运用", "实行在线监管、远程监管、移动监管和智能预警等非现场监管"⟩
theorem rule_3f1138a69e6d_46 (e : Evidence) (i : Position) :
    review check_3f1138a69e6d_46 e i = .listed ↔
    e.applies check_3f1138a69e6d_46 i (words check_3f1138a69e6d_46 i) = .yes ∧
    e.fact check_3f1138a69e6d_46 i (words check_3f1138a69e6d_46 i) = .yes :=
  positive_iff check_3f1138a69e6d_46 e i
example : tests check_3f1138a69e6d_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第三十八条（节选）　禁止从事下列危及排水设施安全的活动：（一）堵塞排水管道或者向排水管道内倾倒垃圾、渣土、施工泥浆等易堵塞物；（二）擅自占压、拆卸、移动和穿凿排水设施；
按引导语核对前两项禁止事项
-/
def check_949201351e5f_38 : Rule :=
  ⟨"禁止从事下列危及排水设施安全的活动", .ban, "堵塞排水管道或者向排水管道内倾倒垃圾、渣土、施工泥浆等易堵塞物", "擅自占压、拆卸、移动和穿凿排水设施"⟩
theorem rule_949201351e5f_38 (e : Evidence) (i : Position) :
    review check_949201351e5f_38 e i = .prohibited ↔
    e.applies check_949201351e5f_38 i (words check_949201351e5f_38 i) = .yes ∧
    e.fact check_949201351e5f_38 i (words check_949201351e5f_38 i) = .yes :=
  positive_iff check_949201351e5f_38 e i
example : tests check_949201351e5f_38 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第十三条（节选）　对学校的教育督导，包括下列事项：（一）坚持党对教育工作的全面领导，加强党的建设，党建带团建队建，思想政治和意识形态工作，铸牢中华民族共同体意识情况；（二）贯彻落实国家教育方针政策、依法依规办学情况；
按引导语核对前两项的归属
-/
def check_a851c0dc8868_13 : Rule :=
  ⟨"对学校的教育督导，包括下列事项", .member, "坚持党对教育工作的全面领导，加强党的建设，党建带团建队建，思想政治和意识形态工作，铸牢中华民族共同体意识情况", "贯彻落实国家教育方针政策、依法依规办学情况"⟩
theorem rule_a851c0dc8868_13 (e : Evidence) (i : Position) :
    review check_a851c0dc8868_13 e i = .listed ↔
    e.applies check_a851c0dc8868_13 i (words check_a851c0dc8868_13 i) = .yes ∧
    e.fact check_a851c0dc8868_13 i (words check_a851c0dc8868_13 i) = .yes :=
  positive_iff check_a851c0dc8868_13 e i
example : tests check_a851c0dc8868_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第四十八条（节选）　本条例中下列用语的含义：（一）公共数据，是指公共管理和服务机构依法履行职责或者提供公共服务过程中收集、产生的数据，以及中央国家机关派驻本市的机关或者派出机构根据本市应用需求提供的数据。（二）公共管理和服务机构，是指本市国家机关、法律法规授权的具有管理公共事务职能的组织和教育、医疗、供水、供电、供气、供热、交通运输、文化旅游、体育、环境保护等公共企事业单位。
按引导语核对前两项的归属
-/
def check_e2b87a45285a_48 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "公共数据，是指公共管理和服务机构依法履行职责或者提供公共服务过程中收集、产生的数据，以及中央国家机关派驻本市的机关或者派出机构根据本市应用需求提供的数据", "公共管理和服务机构，是指本市国家机关、法律法规授权的具有管理公共事务职能的组织和教育、医疗、供水、供电、供气、供热、交通运输、文化旅游、体育、环境保护等公共企事业单位"⟩
theorem rule_e2b87a45285a_48 (e : Evidence) (i : Position) :
    review check_e2b87a45285a_48 e i = .listed ↔
    e.applies check_e2b87a45285a_48 i (words check_e2b87a45285a_48 i) = .yes ∧
    e.fact check_e2b87a45285a_48 i (words check_e2b87a45285a_48 i) = .yes :=
  positive_iff check_e2b87a45285a_48 e i
example : tests check_e2b87a45285a_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第二十二条（节选）　旅游经营者提供水上游览服务的，应当遵守下列规定：（一）经营场所醒目位置张贴安全注意事项、水上游览活动须知。（二）水上运载工具依法登记、检验，取得相应证书；依法不需要登记、检验的，定期进行检测和维护。
按引导语核对前两项义务
-/
def check_59f5b49100cd_22 : Rule :=
  ⟨"旅游经营者提供水上游览服务的，应当遵守下列规定", .must, "经营场所醒目位置张贴安全注意事项、水上游览活动须知", "水上运载工具依法登记、检验，取得相应证书；依法不需要登记、检验的，定期进行检测和维护"⟩
theorem rule_59f5b49100cd_22 (e : Evidence) (i : Position) :
    review check_59f5b49100cd_22 e i = .fulfilled ↔
    e.applies check_59f5b49100cd_22 i (words check_59f5b49100cd_22 i) = .yes ∧
    e.fact check_59f5b49100cd_22 i (words check_59f5b49100cd_22 i) = .yes :=
  positive_iff check_59f5b49100cd_22 e i
example : tests check_59f5b49100cd_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第七条（节选）　公民、法人和其他组织发现涉嫌下列犯罪行为之一的，有权利也有义务向检察机关举报：（一）国家工作人员贪污、贿赂、挪用公款、巨额财产来源不明的；（二）单位受贿、行贿，向单位行贿，以及集体私分国有资产的；
按引导语核对前两项的归属
-/
def check_814abf84965b_7 : Rule :=
  ⟨"公民、法人和其他组织发现涉嫌下列犯罪行为之一的，有权利也有义务向检察机关举报", .member, "国家工作人员贪污、贿赂、挪用公款、巨额财产来源不明的", "单位受贿、行贿，向单位行贿，以及集体私分国有资产的"⟩
theorem rule_814abf84965b_7 (e : Evidence) (i : Position) :
    review check_814abf84965b_7 e i = .listed ↔
    e.applies check_814abf84965b_7 i (words check_814abf84965b_7 i) = .yes ∧
    e.fact check_814abf84965b_7 i (words check_814abf84965b_7 i) = .yes :=
  positive_iff check_814abf84965b_7 e i
example : tests check_814abf84965b_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第十条（节选）　镇人民政府、街道办事处应当履行下列消防工作职责：（一）负责本辖区消防管理工作，加强消防安全组织建设，落实消防安全责任制，按照分级分类监管要求，监督、检查消防安全状况，明确负责消防工作的具体机构和人员，保障消防工作经费；（二）按照规定建立政府专职消防救援队、志愿消防队；
按引导语核对前两项义务
-/
def check_93335003cc38_10 : Rule :=
  ⟨"镇人民政府、街道办事处应当履行下列消防工作职责", .must, "负责本辖区消防管理工作，加强消防安全组织建设，落实消防安全责任制，按照分级分类监管要求，监督、检查消防安全状况，明确负责消防工作的具体机构和人员，保障消防工作经费", "按照规定建立政府专职消防救援队、志愿消防队"⟩
theorem rule_93335003cc38_10 (e : Evidence) (i : Position) :
    review check_93335003cc38_10 e i = .fulfilled ↔
    e.applies check_93335003cc38_10 i (words check_93335003cc38_10 i) = .yes ∧
    e.fact check_93335003cc38_10 i (words check_93335003cc38_10 i) = .yes :=
  positive_iff check_93335003cc38_10 e i
example : tests check_93335003cc38_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第十二条（节选）　市、县级市、区住房城乡建设部门应当履行下列消防工作职责：（一）对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行验收备案和抽查；（二）依法处理建设工程有关单位使用不合格或者国家明令淘汰的消防产品，防火性能不符合消防安全要求的建筑构件、建筑材料、室内装修装饰材料，以及违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为；
按引导语核对前两项义务
-/
def check_93335003cc38_12 : Rule :=
  ⟨"市、县级市、区住房城乡建设部门应当履行下列消防工作职责", .must, "对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行验收备案和抽查", "依法处理建设工程有关单位使用不合格或者国家明令淘汰的消防产品，防火性能不符合消防安全要求的建筑构件、建筑材料、室内装修装饰材料，以及违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为"⟩
theorem rule_93335003cc38_12 (e : Evidence) (i : Position) :
    review check_93335003cc38_12 e i = .fulfilled ↔
    e.applies check_93335003cc38_12 i (words check_93335003cc38_12 i) = .yes ∧
    e.fact check_93335003cc38_12 i (words check_93335003cc38_12 i) = .yes :=
  positive_iff check_93335003cc38_12 e i
example : tests check_93335003cc38_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第十四条（节选）　市、县级市、区人民政府有关部门应当履行下列消防工作职责：（一）根据行业、系统工作特点，将消防安全内容纳入相关行业法规政策、规划计划和应急预案，提高消防安全管理水平；（二）依法指导、督促本行业、本系统相关单位落实消防安全主体责任；
按引导语核对前两项义务
-/
def check_93335003cc38_14 : Rule :=
  ⟨"市、县级市、区人民政府有关部门应当履行下列消防工作职责", .must, "根据行业、系统工作特点，将消防安全内容纳入相关行业法规政策、规划计划和应急预案，提高消防安全管理水平", "依法指导、督促本行业、本系统相关单位落实消防安全主体责任"⟩
theorem rule_93335003cc38_14 (e : Evidence) (i : Position) :
    review check_93335003cc38_14 e i = .fulfilled ↔
    e.applies check_93335003cc38_14 i (words check_93335003cc38_14 i) = .yes ∧
    e.fact check_93335003cc38_14 i (words check_93335003cc38_14 i) = .yes :=
  positive_iff check_93335003cc38_14 e i
example : tests check_93335003cc38_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第二十七条（节选）　除按照国家规定应当安装火灾自动报警系统的外，下列场所应当实现具有联网功能的独立式火灾探测报警功能：（一）福利院、养老服务机构、婴幼儿活动场所、月子中心以及未成年人校外培训、托管机构等经营服务场所；（二）沿街门店、群租房、集体宿舍等场所；
按引导语核对前两项的归属
-/
def check_93335003cc38_27 : Rule :=
  ⟨"除按照国家规定应当安装火灾自动报警系统的外，下列场所应当实现具有联网功能的独立式火灾探测报警功能", .member, "福利院、养老服务机构、婴幼儿活动场所、月子中心以及未成年人校外培训、托管机构等经营服务场所", "沿街门店、群租房、集体宿舍等场所"⟩
theorem rule_93335003cc38_27 (e : Evidence) (i : Position) :
    review check_93335003cc38_27 e i = .listed ↔
    e.applies check_93335003cc38_27 i (words check_93335003cc38_27 i) = .yes ∧
    e.fact check_93335003cc38_27 i (words check_93335003cc38_27 i) = .yes :=
  positive_iff check_93335003cc38_27 e i
example : tests check_93335003cc38_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
