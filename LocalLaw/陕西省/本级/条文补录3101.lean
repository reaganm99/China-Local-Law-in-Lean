import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十条（节选）　在围网区域申报非涉检出境的货物，可以实行先出区、后报关的通关模式。
可选办理方式
-/
def check_614625c854e5_20 : Rule := ⟨"在围网区域申报非涉检出境的货物，", none, none, .method, "实行", "先出区、后报关的通关模式"⟩
theorem rule_614625c854e5_20 (e : Evidence) (c : Claim) :
    review check_614625c854e5_20 e c = .supported ↔ supported check_614625c854e5_20 e c :=
  supported_iff check_614625c854e5_20 e c
example : tests check_614625c854e5_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十二条（节选）　在海关特殊监管区域内可以开展面向国内外市场的高技术、高附加值的检测、研发、维修等保税服务业务。
可选组织及规划
-/
def check_614625c854e5_22 : Rule := ⟨"在海关特殊监管区域内", none, none, .organization, "开展", "面向国内外市场的高技术、高附加值的检测、研发、维修等保税服务业务"⟩
theorem rule_614625c854e5_22 (e : Evidence) (c : Claim) :
    review check_614625c854e5_22 e c = .supported ↔ supported check_614625c854e5_22 e c :=
  supported_iff check_614625c854e5_22 e c
example : tests check_614625c854e5_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第十条（节选）　鼓励和支持专利权人提出专利开放许可声明，对于开放专利许可并且许可达成的专利权人，可以给予资金奖励和补贴。
可选办理方式
-/
def check_f7f5119d8a14_10 : Rule := ⟨"鼓励和支持专利权人提出专利开放许可声明，对于开放专利许可并且许可达成的专利权人，", none, none, .method, "给予", "资金奖励和补贴"⟩
theorem rule_f7f5119d8a14_10 (e : Evidence) (c : Claim) :
    review check_f7f5119d8a14_10 e c = .supported ↔ supported check_f7f5119d8a14_10 e c :=
  supported_iff check_f7f5119d8a14_10 e c
example : tests check_f7f5119d8a14_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第十条（节选）　其他有关机关、团体和企业、事业单位的负责人，经主席团决定，可以列席会议。
可选议事与提交程序
-/
def check_3a51a5bc3d4f_10 : Rule := ⟨"其他有关机关、团体和企业、事业单位的负责人，经主席团决定，", some "经主席团决定", none, .convene, "列席", "会议"⟩
theorem rule_3a51a5bc3d4f_10 (e : Evidence) (c : Claim) :
    review check_3a51a5bc3d4f_10 e c = .supported ↔ supported check_3a51a5bc3d4f_10 e c :=
  supported_iff check_3a51a5bc3d4f_10 e c
example : tests check_3a51a5bc3d4f_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第十一条（节选）　乡镇人民代表大会举行会议的时候，主席团、乡镇人民政府可以提出属于本级人民代表大会职权范围内的议案，
可选申请及提议
-/
def check_3a51a5bc3d4f_11 : Rule := ⟨"乡镇人民代表大会举行会议的时候，主席团、乡镇人民政府", none, none, .request, "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_3a51a5bc3d4f_11 (e : Evidence) (c : Claim) :
    review check_3a51a5bc3d4f_11 e c = .supported ↔ supported check_3a51a5bc3d4f_11 e c :=
  supported_iff check_3a51a5bc3d4f_11 e c
example : tests check_3a51a5bc3d4f_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三十条（节选）　乡镇人民代表大会主席、副主席，可以参加乡镇人民政府召开的重要会议。
可选议事与提交程序
-/
def check_3a51a5bc3d4f_30 : Rule := ⟨"乡镇人民代表大会主席、副主席，", none, none, .convene, "参加", "乡镇人民政府召开的重要会议"⟩
theorem rule_3a51a5bc3d4f_30 (e : Evidence) (c : Claim) :
    review check_3a51a5bc3d4f_30 e c = .supported ↔ supported check_3a51a5bc3d4f_30 e c :=
  supported_iff check_3a51a5bc3d4f_30 e c
example : tests check_3a51a5bc3d4f_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第二十条（节选）　不愿通过协商、调解解决或协商、调解无效的，可以申请仲裁，
可选申请及提议
-/
def check_e3da6f85d14c_20 : Rule := ⟨"不愿通过协商、调解解决或协商、调解无效的，", none, none, .request, "申请", "仲裁"⟩
theorem rule_e3da6f85d14c_20 (e : Evidence) (c : Claim) :
    review check_e3da6f85d14c_20 e c = .supported ↔ supported check_e3da6f85d14c_20 e c :=
  supported_iff check_e3da6f85d14c_20 e c
example : tests check_e3da6f85d14c_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十六条（节选）　常务委员会或者主任会议认为必要时，可以要求有关部门对提请常务委员会任免职的人员进行了解和考察。
可选申请及提议
-/
def check_c57462ae784f_16 : Rule := ⟨"常务委员会或者主任会议认为必要时，", none, none, .request, "要求", "有关部门对提请常务委员会任免职的人员进行了解和考察"⟩
theorem rule_c57462ae784f_16 (e : Evidence) (c : Claim) :
    review check_c57462ae784f_16 e c = .supported ↔ supported check_c57462ae784f_16 e c :=
  supported_iff check_c57462ae784f_16 e c
example : tests check_c57462ae784f_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十三条（节选）　任免省高级人民法院庭长、副庭长、审判员，铁路运输中级法院副院长、审判委员会委员、庭长、副庭长、审判员，铁路运输基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，可以合并表决。
可选办理方式
-/
def check_c57462ae784f_23 : Rule := ⟨"任免省高级人民法院庭长、副庭长、审判员，铁路运输中级法院副院长、审判委员会委员、庭长、副庭长、审判员，铁路运输基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，", none, none, .method, "合并", "表决"⟩
theorem rule_c57462ae784f_23 (e : Evidence) (c : Claim) :
    review check_c57462ae784f_23 e c = .supported ↔ supported check_c57462ae784f_23 e c :=
  supported_iff check_c57462ae784f_23 e c
example : tests check_c57462ae784f_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第六条（节选）　有特殊需要的时候，可以临时召集会议。
可选议事与提交程序
-/
def check_52d9ef2a5f71_6 : Rule := ⟨"有特殊需要的时候，", none, some "临时", .convene, "召集", "会议"⟩
theorem rule_52d9ef2a5f71_6 (e : Evidence) (c : Claim) :
    review check_52d9ef2a5f71_6 e c = .supported ↔ supported check_52d9ef2a5f71_6 e c :=
  supported_iff check_52d9ef2a5f71_6 e c
example : tests check_52d9ef2a5f71_6 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第七条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_52d9ef2a5f71_7 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_52d9ef2a5f71_7 (e : Evidence) (c : Claim) :
    review check_52d9ef2a5f71_7 e c = .supported ↔ supported check_52d9ef2a5f71_7 e c :=
  supported_iff check_52d9ef2a5f71_7 e c
example : tests check_52d9ef2a5f71_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十二条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_52d9ef2a5f71_12 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_52d9ef2a5f71_12 (e : Evidence) (c : Claim) :
    review check_52d9ef2a5f71_12 e c = .supported ↔ supported check_52d9ef2a5f71_12 e c :=
  supported_iff check_52d9ef2a5f71_12 e c
example : tests check_52d9ef2a5f71_12 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十五条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_52d9ef2a5f71_25 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_52d9ef2a5f71_25 (e : Evidence) (c : Claim) :
    review check_52d9ef2a5f71_25 e c = .supported ↔ supported check_52d9ef2a5f71_25 e c :=
  supported_iff check_52d9ef2a5f71_25 e c
example : tests check_52d9ef2a5f71_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四条（节选）　遇有特殊情况，常务委员会可以决定适当提前或者推迟召开会议。
可选决策程序
-/
def check_39dd36ea59f5_4 : Rule := ⟨"遇有特殊情况，常务委员会", none, none, .decision, "决定", "适当提前或者推迟召开会议"⟩
theorem rule_39dd36ea59f5_4 (e : Evidence) (c : Claim) :
    review check_39dd36ea59f5_4 e c = .supported ↔ supported check_39dd36ea59f5_4 e c :=
  supported_iff check_39dd36ea59f5_4 e c
example : tests check_39dd36ea59f5_4 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十四条（节选）　主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_39dd36ea59f5_14 : Rule := ⟨"主席团常务主席", none, none, .convene, "召开", "代表团团长会议"⟩
theorem rule_39dd36ea59f5_14 (e : Evidence) (c : Claim) :
    review check_39dd36ea59f5_14 e c = .supported ↔ supported check_39dd36ea59f5_14 e c :=
  supported_iff check_39dd36ea59f5_14 e c
example : tests check_39dd36ea59f5_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第十九条（节选）　未设立人民调解委员会的企业事业单位，可以委托所在地的乡镇、街道人民调解委员会对本单位员工自愿选择调解的民间纠纷进行调解。
可选委托、授权及邀请
-/
def check_5f75d21c9deb_19 : Rule := ⟨"未设立人民调解委员会的企业事业单位，", none, none, .entrust, "委托", "所在地的乡镇、街道人民调解委员会对本单位员工自愿选择调解的民间纠纷进行调解"⟩
theorem rule_5f75d21c9deb_19 (e : Evidence) (c : Claim) :
    review check_5f75d21c9deb_19 e c = .supported ↔ supported check_5f75d21c9deb_19 e c :=
  supported_iff check_5f75d21c9deb_19 e c
example : tests check_5f75d21c9deb_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第三十二条（节选）　粮食、生猪等重要农产品的市场收购价持续降低且降幅较大时，县级以上人民政府可以采取扩大收储、临时性价格补贴或者制定保护性价格政策等调控措施，
可选办理方式
-/
def check_1a4f310e09fc_32 : Rule := ⟨"粮食、生猪等重要农产品的市场收购价持续降低且降幅较大时，县级以上人民政府", none, none, .method, "采取", "扩大收储、临时性价格补贴或者制定保护性价格政策等调控措施"⟩
theorem rule_1a4f310e09fc_32 (e : Evidence) (c : Claim) :
    review check_1a4f310e09fc_32 e c = .supported ↔ supported check_1a4f310e09fc_32 e c :=
  supported_iff check_1a4f310e09fc_32 e c
example : tests check_1a4f310e09fc_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第三十四条（节选）　市场价格总水平出现剧烈波动等异常状态，省人民政府可以采取临时集中定价权限、冻结部分重要商品价格等紧急措施，
可选办理方式
-/
def check_1a4f310e09fc_34 : Rule := ⟨"市场价格总水平出现剧烈波动等异常状态，省人民政府", none, none, .method, "采取", "临时集中定价权限、冻结部分重要商品价格等紧急措施"⟩
theorem rule_1a4f310e09fc_34 (e : Evidence) (c : Claim) :
    review check_1a4f310e09fc_34 e c = .supported ↔ supported check_1a4f310e09fc_34 e c :=
  supported_iff check_1a4f310e09fc_34 e c
example : tests check_1a4f310e09fc_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十六条（节选）　用人单位因生产经营困难,无法按时支付工资的,经与本单位工会或者职工代表协商一致后,可以延期在三十日内支付工资。
可选决策程序
-/
def check_0abbfd823baa_26 : Rule := ⟨"用人单位因生产经营困难,无法按时支付工资的,经与本单位工会或者职工代表协商一致后,", none, none, .decision, "延期", "在三十日内支付工资"⟩
theorem rule_0abbfd823baa_26 (e : Evidence) (c : Claim) :
    review check_0abbfd823baa_26 e c = .supported ↔ supported check_0abbfd823baa_26 e c :=
  supported_iff check_0abbfd823baa_26 e c
example : tests check_0abbfd823baa_26 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第十二条（节选）　〔专委会和联席会〕职工代表大会可以设立专门委员会或者专门小组，
可选组织及规划
-/
def check_e69b71c6de7d_12 : Rule := ⟨"〔专委会和联席会〕职工代表大会", none, none, .organization, "设立", "专门委员会或者专门小组"⟩
theorem rule_e69b71c6de7d_12 (e : Evidence) (c : Claim) :
    review check_e69b71c6de7d_12 e c = .supported ↔ supported check_e69b71c6de7d_12 e c :=
  supported_iff check_e69b71c6de7d_12 e c
example : tests check_e69b71c6de7d_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第十三条（节选）　职工代表十人以上联名可以提出职工代表大会职权范围内的议题，
可选申请及提议
-/
def check_e69b71c6de7d_13 : Rule := ⟨"职工代表十人以上联名", none, none, .request, "提出", "职工代表大会职权范围内的议题"⟩
theorem rule_e69b71c6de7d_13 (e : Evidence) (c : Claim) :
    review check_e69b71c6de7d_13 e c = .supported ↔ supported check_e69b71c6de7d_13 e c :=
  supported_iff check_e69b71c6de7d_13 e c
example : tests check_e69b71c6de7d_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第四十五条（节选）　国家设立的研究开发机构、高等院校及其所属具有独立法人资格单位的法定代表人或者主要负责人，是科技成果的主要完成人或者对科技成果转化做出重要贡献的，可以按照本条例规定获得现金奖励。
可选办理方式
-/
def check_5ca6a00e416d_45 : Rule := ⟨"国家设立的研究开发机构、高等院校及其所属具有独立法人资格单位的法定代表人或者主要负责人，是科技成果的主要完成人或者对科技成果转化做出重要贡献的，", none, some "按照本条例规定", .method, "获得", "现金奖励"⟩
theorem rule_5ca6a00e416d_45 (e : Evidence) (c : Claim) :
    review check_5ca6a00e416d_45 e c = .supported ↔ supported check_5ca6a00e416d_45 e c :=
  supported_iff check_5ca6a00e416d_45 e c
example : tests check_5ca6a00e416d_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十四条（节选）　案情复杂，一时不能结案的，可以延长三个月。
可选决策程序
-/
def check_b7a54b5d0b4a_14 : Rule := ⟨"案情复杂，一时不能结案的，", none, none, .decision, "延长", "三个月"⟩
theorem rule_b7a54b5d0b4a_14 (e : Evidence) (c : Claim) :
    review check_b7a54b5d0b4a_14 e c = .supported ↔ supported check_b7a54b5d0b4a_14 e c :=
  supported_iff check_b7a54b5d0b4a_14 e c
example : tests check_b7a54b5d0b4a_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第八条（节选）　人大街道工委会议每季度至少举行一次，根据实际需要可以临时召开会议。
可选议事与提交程序
-/
def check_87fbb739f86f_8 : Rule := ⟨"人大街道工委会议每季度至少举行一次，根据实际需要", some "根据实际需要", some "临时", .convene, "召开", "会议"⟩
theorem rule_87fbb739f86f_8 (e : Evidence) (c : Claim) :
    review check_87fbb739f86f_8 e c = .supported ↔ supported check_87fbb739f86f_8 e c :=
  supported_iff check_87fbb739f86f_8 e c
example : tests check_87fbb739f86f_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第四十四条（节选）　司法鉴定行业协会根据章程，可以设立专业委员会。
可选组织及规划
-/
def check_081fce7e2528_44 : Rule := ⟨"司法鉴定行业协会根据章程，", none, none, .organization, "设立", "专业委员会"⟩
theorem rule_081fce7e2528_44 (e : Evidence) (c : Claim) :
    review check_081fce7e2528_44 e c = .supported ↔ supported check_081fce7e2528_44 e c :=
  supported_iff check_081fce7e2528_44 e c
example : tests check_081fce7e2528_44 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第四十三条（节选）　县级以上人民代表大会常务委员会可以要求本级人民政府对本级人民代表大会常务委员会监督发现或者社会普遍反映的国有资产管理有关问题，
可选申请及提议
-/
def check_b507347d699a_43 : Rule := ⟨"县级以上人民代表大会常务委员会", none, none, .request, "要求", "本级人民政府对本级人民代表大会常务委员会监督发现或者社会普遍反映的国有资产管理有关问题"⟩
theorem rule_b507347d699a_43 (e : Evidence) (c : Claim) :
    review check_b507347d699a_43 e c = .supported ↔ supported check_b507347d699a_43 e c :=
  supported_iff check_b507347d699a_43 e c
example : tests check_b507347d699a_43 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第十一条（节选）　审计机关可以聘请专业技术人员参与国家建设项目审计，
可选委托、授权及邀请
-/
def check_17f1625481ff_11 : Rule := ⟨"审计机关", none, none, .entrust, "聘请", "专业技术人员参与国家建设项目审计"⟩
theorem rule_17f1625481ff_11 (e : Evidence) (c : Claim) :
    review check_17f1625481ff_11 e c = .supported ↔ supported check_17f1625481ff_11 e c :=
  supported_iff check_17f1625481ff_11 e c
example : tests check_17f1625481ff_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第十七条（节选）　未列入年度审计计划的国家建设项目，主管部门、项目法人或者建设单位告知审计机关后，可以自行组织项目竣工决算审计，
可选组织及规划
-/
def check_17f1625481ff_17 : Rule := ⟨"未列入年度审计计划的国家建设项目，主管部门、项目法人或者建设单位告知审计机关后，", none, some "自行", .organization, "组织", "项目竣工决算审计"⟩
theorem rule_17f1625481ff_17 (e : Evidence) (c : Claim) :
    review check_17f1625481ff_17 e c = .supported ↔ supported check_17f1625481ff_17 e c :=
  supported_iff check_17f1625481ff_17 e c
example : tests check_17f1625481ff_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第九条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省地方性法规的部分规定。
可选决策程序
-/
def check_83bf6fcfef56_9 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省地方性法规的部分规定"⟩
theorem rule_83bf6fcfef56_9 (e : Evidence) (c : Claim) :
    review check_83bf6fcfef56_9 e c = .supported ↔ supported check_83bf6fcfef56_9 e c :=
  supported_iff check_83bf6fcfef56_9 e c
example : tests check_83bf6fcfef56_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十八条（节选）　列入省人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_83bf6fcfef56_18 : Rule := ⟨"列入省人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_83bf6fcfef56_18 (e : Evidence) (c : Claim) :
    review check_83bf6fcfef56_18 e c = .supported ↔ supported check_83bf6fcfef56_18 e c :=
  supported_iff check_83bf6fcfef56_18 e c
example : tests check_83bf6fcfef56_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_83bf6fcfef56_20 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_83bf6fcfef56_20 (e : Evidence) (c : Claim) :
    review check_83bf6fcfef56_20 e c = .supported ↔ supported check_83bf6fcfef56_20 e c :=
  supported_iff check_83bf6fcfef56_20 e c
example : tests check_83bf6fcfef56_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十六条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_83bf6fcfef56_26 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_83bf6fcfef56_26 (e : Evidence) (c : Claim) :
    review check_83bf6fcfef56_26 e c = .supported ↔ supported check_83bf6fcfef56_26 e c :=
  supported_iff check_83bf6fcfef56_26 e c
example : tests check_83bf6fcfef56_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_83bf6fcfef56_40 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_83bf6fcfef56_40 (e : Evidence) (c : Claim) :
    review check_83bf6fcfef56_40 e c = .supported ↔ supported check_83bf6fcfef56_40 e c :=
  supported_iff check_83bf6fcfef56_40 e c
example : tests check_83bf6fcfef56_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第十三条（节选）　地方金融组织在风险可控的前提下，可以依法开展业务创新。
可选组织及规划
-/
def check_7c3dff007c0a_13 : Rule := ⟨"地方金融组织在风险可控的前提下，", none, some "依法", .organization, "开展", "业务创新"⟩
theorem rule_7c3dff007c0a_13 (e : Evidence) (c : Claim) :
    review check_7c3dff007c0a_13 e c = .supported ↔ supported check_7c3dff007c0a_13 e c :=
  supported_iff check_7c3dff007c0a_13 e c
example : tests check_7c3dff007c0a_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第二十条（节选）　用水户共有的供水设施，经验收合格后，可以委托供水单位统一管理。
可选委托、授权及邀请
-/
def check_d676c5667999_20 : Rule := ⟨"用水户共有的供水设施，经验收合格后，", none, none, .entrust, "委托", "供水单位统一管理"⟩
theorem rule_d676c5667999_20 (e : Evidence) (c : Claim) :
    review check_d676c5667999_20 e c = .supported ↔ supported check_d676c5667999_20 e c :=
  supported_iff check_d676c5667999_20 e c
example : tests check_d676c5667999_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第九条（节选）　设区的市、县（市）人民政府根据城乡统筹发展的需要，可以组织编制城乡一体化建设规划，
可选组织及规划
-/
def check_ec7ce2025d74_9 : Rule := ⟨"设区的市、县（市）人民政府根据城乡统筹发展的需要，", none, none, .organization, "组织编制", "城乡一体化建设规划"⟩
theorem rule_ec7ce2025d74_9 (e : Evidence) (c : Claim) :
    review check_ec7ce2025d74_9 e c = .supported ↔ supported check_ec7ce2025d74_9 e c :=
  supported_iff check_ec7ce2025d74_9 e c
example : tests check_ec7ce2025d74_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第十四条（节选）　设区的市、县（市）规划主管部门和镇人民政府，可以依据控制性详细规划，组织编制重要地块的修建性详细规划，
可选组织及规划
-/
def check_ec7ce2025d74_14 : Rule := ⟨"设区的市、县（市）规划主管部门和镇人民政府，", none, some "依据控制性详细规划", .organization, "组织编制", "重要地块的修建性详细规划"⟩
theorem rule_ec7ce2025d74_14 (e : Evidence) (c : Claim) :
    review check_ec7ce2025d74_14 e c = .supported ↔ supported check_ec7ce2025d74_14 e c :=
  supported_iff check_ec7ce2025d74_14 e c
example : tests check_ec7ce2025d74_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三十条（节选）　鼓励有专用停车场和停车条件的单位向社会开放停车场地，专用停车场向公众提供停车服务的，可以按照同路段公共停车场的收费标准收取停车费用。
可选办理方式
-/
def check_36bb073df22f_30 : Rule := ⟨"鼓励有专用停车场和停车条件的单位向社会开放停车场地，专用停车场向公众提供停车服务的，", none, some "按照同路段公共停车场的收费标准", .method, "收取", "停车费用"⟩
theorem rule_36bb073df22f_30 (e : Evidence) (c : Claim) :
    review check_36bb073df22f_30 e c = .supported ↔ supported check_36bb073df22f_30 e c :=
  supported_iff check_36bb073df22f_30 e c
example : tests check_36bb073df22f_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十四条（节选）　与道路同步建设的地下管线工程，可以委托道路建设单位与道路工程一并办理建设工程规划许可证。
可选委托、授权及邀请
-/
def check_9243aba48f93_14 : Rule := ⟨"与道路同步建设的地下管线工程，", none, none, .entrust, "委托", "道路建设单位与道路工程一并办理建设工程规划许可证"⟩
theorem rule_9243aba48f93_14 (e : Evidence) (c : Claim) :
    review check_9243aba48f93_14 e c = .supported ↔ supported check_9243aba48f93_14 e c :=
  supported_iff check_9243aba48f93_14 e c
example : tests check_9243aba48f93_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第八条（节选）　县级以上人民政府鼓励和支持社会团体和公众参与大气污染防治工作和公益活动，可以聘请社会监督员，
可选委托、授权及邀请
-/
def check_580eaeaf8397_8 : Rule := ⟨"县级以上人民政府鼓励和支持社会团体和公众参与大气污染防治工作和公益活动，", none, none, .entrust, "聘请", "社会监督员"⟩
theorem rule_580eaeaf8397_8 (e : Evidence) (c : Claim) :
    review check_580eaeaf8397_8 e c = .supported ↔ supported check_580eaeaf8397_8 e c :=
  supported_iff check_580eaeaf8397_8 e c
example : tests check_580eaeaf8397_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十条（节选）　省市场监督管理、生态环境主管部门依据法律规定，结合本省大气环境质量状况及经济技术条件，可以制定严于国家标准的本省大气环境质量标准、大气污染物排放标准，
可选组织及规划
-/
def check_580eaeaf8397_10 : Rule := ⟨"省市场监督管理、生态环境主管部门依据法律规定，结合本省大气环境质量状况及经济技术条件，", none, none, .organization, "制定", "严于国家标准的本省大气环境质量标准、大气污染物排放标准"⟩
theorem rule_580eaeaf8397_10 (e : Evidence) (c : Claim) :
    review check_580eaeaf8397_10 e c = .supported ↔ supported check_580eaeaf8397_10 e c :=
  supported_iff check_580eaeaf8397_10 e c
example : tests check_580eaeaf8397_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第二十九条（节选）　集体或者个人所有的天然林，经林权所有者同意可以委托其他组织和个人管护。
可选委托、授权及邀请
-/
def check_06f6b2a2872b_29 : Rule := ⟨"集体或者个人所有的天然林，经林权所有者同意", some "经林权所有者同意", none, .entrust, "委托", "其他组织和个人管护"⟩
theorem rule_06f6b2a2872b_29 (e : Evidence) (c : Claim) :
    review check_06f6b2a2872b_29 e c = .supported ↔ supported check_06f6b2a2872b_29 e c :=
  supported_iff check_06f6b2a2872b_29 e c
example : tests check_06f6b2a2872b_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十四条（节选）　宗教教职人员和宗教团体专职工作人员依法享有社会保障的权利，符合基本社会保险条件的，按照国家和本省有关规定可以参加养老、医疗等基本社会保险。
可选议事与提交程序
-/
def check_c35710361adb_14 : Rule := ⟨"宗教教职人员和宗教团体专职工作人员依法享有社会保障的权利，符合基本社会保险条件的，按照国家和本省有关规定", none, none, .convene, "参加", "养老、医疗等基本社会保险"⟩
theorem rule_c35710361adb_14 (e : Evidence) (c : Claim) :
    review check_c35710361adb_14 e c = .supported ↔ supported check_c35710361adb_14 e c :=
  supported_iff check_c35710361adb_14 e c
example : tests check_c35710361adb_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十七条（节选）　经全省性宗教团体同意，外国人在本省可以邀请中国宗教教职人员为其举行洗礼、婚礼、葬礼和道场、法会等宗教仪式。
可选委托、授权及邀请
-/
def check_c35710361adb_37 : Rule := ⟨"经全省性宗教团体同意，外国人在本省", some "经全省性宗教团体同意", none, .entrust, "邀请", "中国宗教教职人员为其举行洗礼、婚礼、葬礼和道场、法会等宗教仪式"⟩
theorem rule_c35710361adb_37 (e : Evidence) (c : Claim) :
    review check_c35710361adb_37 e c = .supported ↔ supported check_c35710361adb_37 e c :=
  supported_iff check_c35710361adb_37 e c
example : tests check_c35710361adb_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第十一条（节选）　中小企业改造或者重组企业物流体系、投资建立区域性商品交流中心和行业性产品购销中心、新办独立核算的物流企业，可以按照国家规定享受税收减免、国债贴息支持等优惠政策。
可选办理方式
-/
def check_4bdb5d66fb2b_11 : Rule := ⟨"中小企业改造或者重组企业物流体系、投资建立区域性商品交流中心和行业性产品购销中心、新办独立核算的物流企业，", none, some "按照国家规定", .method, "享受", "税收减免、国债贴息支持等优惠政策"⟩
theorem rule_4bdb5d66fb2b_11 (e : Evidence) (c : Claim) :
    review check_4bdb5d66fb2b_11 e c = .supported ↔ supported check_4bdb5d66fb2b_11 e c :=
  supported_iff check_4bdb5d66fb2b_11 e c
example : tests check_4bdb5d66fb2b_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第十七条（节选）　农业技术推广专业技术人员和长期从事农业技术推广工作的科技人员以及农业院校、农业职业中学教师可以按照国家有关规定，取得农业技术职称。
可选办理方式
-/
def check_62363bf19671_17 : Rule := ⟨"农业技术推广专业技术人员和长期从事农业技术推广工作的科技人员以及农业院校、农业职业中学教师", none, some "按照国家有关规定", .method, "取得", "农业技术职称"⟩
theorem rule_62363bf19671_17 (e : Evidence) (c : Claim) :
    review check_62363bf19671_17 e c = .supported ↔ supported check_62363bf19671_17 e c :=
  supported_iff check_62363bf19671_17 e c
example : tests check_62363bf19671_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第四十条（节选）　对于聘任的农民专业合作社辅导员，县级以上农业农村主管部门或者乡（镇）人民政府可以给予适当补助。
可选办理方式
-/
def check_b9076149f48b_40 : Rule := ⟨"对于聘任的农民专业合作社辅导员，县级以上农业农村主管部门或者乡（镇）人民政府", none, none, .method, "给予", "适当补助"⟩
theorem rule_b9076149f48b_40 (e : Evidence) (c : Claim) :
    review check_b9076149f48b_40 e c = .supported ↔ supported check_b9076149f48b_40 e c :=
  supported_iff check_b9076149f48b_40 e c
example : tests check_b9076149f48b_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第五十一条（节选）　农民专业合作社与成员之间发生纠纷时，可以协商解决或者申请调解，
可选办理方式
-/
def check_b9076149f48b_51 : Rule := ⟨"农民专业合作社与成员之间发生纠纷时，", none, none, .method, "协商", "解决或者申请调解"⟩
theorem rule_b9076149f48b_51 (e : Evidence) (c : Claim) :
    review check_b9076149f48b_51 e c = .supported ↔ supported check_b9076149f48b_51 e c :=
  supported_iff check_b9076149f48b_51 e c
example : tests check_b9076149f48b_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第十条（节选）　常务委员会可以邀请参加视察或者专题调查研究的人大代表列席常务委员会会议，
可选委托、授权及邀请
-/
def check_221747cf4789_10 : Rule := ⟨"常务委员会", none, none, .entrust, "邀请", "参加视察或者专题调查研究的人大代表列席常务委员会会议"⟩
theorem rule_221747cf4789_10 (e : Evidence) (c : Claim) :
    review check_221747cf4789_10 e c = .supported ↔ supported check_221747cf4789_10 e c :=
  supported_iff check_221747cf4789_10 e c
example : tests check_221747cf4789_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十四条（节选）　常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，可以召开全体会议、联组会议或者分组会议，
可选议事与提交程序
-/
def check_221747cf4789_44 : Rule := ⟨"常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "全体会议、联组会议或者分组会议"⟩
theorem rule_221747cf4789_44 (e : Evidence) (c : Claim) :
    review check_221747cf4789_44 e c = .supported ↔ supported check_221747cf4789_44 e c :=
  supported_iff check_221747cf4789_44 e c
example : tests check_221747cf4789_44 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十五条（节选）　主任会议可以决定将研究处理情况报告提请常务委员会会议审议，
可选决策程序
-/
def check_221747cf4789_45 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将研究处理情况报告提请常务委员会会议审议"⟩
theorem rule_221747cf4789_45 (e : Evidence) (c : Claim) :
    review check_221747cf4789_45 e c = .supported ↔ supported check_221747cf4789_45 e c :=
  supported_iff check_221747cf4789_45 e c
example : tests check_221747cf4789_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十九条（节选）　质询案提案人在受质询机关答复前，可以撤回质询案，
可选决策程序
-/
def check_221747cf4789_49 : Rule := ⟨"质询案提案人在受质询机关答复前，", none, none, .decision, "撤回", "质询案"⟩
theorem rule_221747cf4789_49 (e : Evidence) (c : Claim) :
    review check_221747cf4789_49 e c = .supported ↔ supported check_221747cf4789_49 e c :=
  supported_iff check_221747cf4789_49 e c
example : tests check_221747cf4789_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五十九条（节选）　必要时，可以召开审议意见交办会。
可选议事与提交程序
-/
def check_221747cf4789_59 : Rule := ⟨"必要时，", some "必要时", none, .convene, "召开", "审议意见交办会"⟩
theorem rule_221747cf4789_59 (e : Evidence) (c : Claim) :
    review check_221747cf4789_59 e c = .supported ↔ supported check_221747cf4789_59 e c :=
  supported_iff check_221747cf4789_59 e c
example : tests check_221747cf4789_59 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十五条（节选）　国家机关和具有管理公共事务职能的事业单位工作人员执行公务时，根据沟通和交流的需要可以使用方言。
可选办理方式
-/
def check_c41f018e438d_15 : Rule := ⟨"国家机关和具有管理公共事务职能的事业单位工作人员执行公务时，根据沟通和交流的需要", none, none, .method, "使用", "方言"⟩
theorem rule_c41f018e438d_15 (e : Evidence) (c : Claim) :
    review check_c41f018e438d_15 e c = .supported ↔ supported check_c41f018e438d_15 e c :=
  supported_iff check_c41f018e438d_15 e c
example : tests check_c41f018e438d_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二十二条（节选）　村民会议可以根据本村人数较多或者居住分散的实际情况，决定设立村民代表会议。
可选决策程序
-/
def check_30bb1f1dd100_22 : Rule := ⟨"村民会议", none, some "根据本村人数较多或者居住分散的实际情况", .decision, "决定", "设立村民代表会议"⟩
theorem rule_30bb1f1dd100_22 (e : Evidence) (c : Claim) :
    review check_30bb1f1dd100_22 e c = .supported ↔ supported check_30bb1f1dd100_22 e c :=
  supported_iff check_30bb1f1dd100_22 e c
example : tests check_30bb1f1dd100_22 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第三十二条（节选）　村民监督委员会、村民小组长、村民代表可以提出村民委员会职权范围内的议题建议，
可选申请及提议
-/
def check_30bb1f1dd100_32 : Rule := ⟨"村民监督委员会、村民小组长、村民代表", none, none, .request, "提出", "村民委员会职权范围内的议题建议"⟩
theorem rule_30bb1f1dd100_32 (e : Evidence) (c : Claim) :
    review check_30bb1f1dd100_32 e c = .supported ↔ supported check_30bb1f1dd100_32 e c :=
  supported_iff check_30bb1f1dd100_32 e c
example : tests check_30bb1f1dd100_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第十条（节选）　发生自然灾害、重大事故等突发事件，出现需要大量用血的紧急情况，在急救用血调剂不能保障时，当地人民政府可以指定有关单位组织人员向血站自愿应急献血。
可选委托、授权及邀请
-/
def check_ab29e1352fde_10 : Rule := ⟨"发生自然灾害、重大事故等突发事件，出现需要大量用血的紧急情况，在急救用血调剂不能保障时，当地人民政府", none, none, .entrust, "指定", "有关单位组织人员向血站自愿应急献血"⟩
theorem rule_ab29e1352fde_10 (e : Evidence) (c : Claim) :
    review check_ab29e1352fde_10 e c = .supported ↔ supported check_ab29e1352fde_10 e c :=
  supported_iff check_ab29e1352fde_10 e c
example : tests check_ab29e1352fde_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第八条（节选）　县级以上红十字会按照国家有关规定可以设立红十字救助基金，
可选组织及规划
-/
def check_16098ed68b90_8 : Rule := ⟨"县级以上红十字会按照国家有关规定", none, none, .organization, "设立", "红十字救助基金"⟩
theorem rule_16098ed68b90_8 (e : Evidence) (c : Claim) :
    review check_16098ed68b90_8 e c = .supported ↔ supported check_16098ed68b90_8 e c :=
  supported_iff check_16098ed68b90_8 e c
example : tests check_16098ed68b90_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十三条（节选）　本省国家级经济技术开发区、高新技术产业开发区（示范区）、新区，根据工作需要可以依法建立红十字会。
可选组织及规划
-/
def check_16098ed68b90_13 : Rule := ⟨"本省国家级经济技术开发区、高新技术产业开发区（示范区）、新区，根据工作需要", some "根据工作需要", some "依法", .organization, "建立", "红十字会"⟩
theorem rule_16098ed68b90_13 (e : Evidence) (c : Claim) :
    review check_16098ed68b90_13 e c = .supported ↔ supported check_16098ed68b90_13 e c :=
  supported_iff check_16098ed68b90_13 e c
example : tests check_16098ed68b90_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第七条（节选）　社区以及居民委员会、村民委员会和其他组织可以依法设立老年人协会等老年人组织，
可选组织及规划
-/
def check_d8db80da7842_7 : Rule := ⟨"社区以及居民委员会、村民委员会和其他组织", none, some "依法", .organization, "设立", "老年人协会等老年人组织"⟩
theorem rule_d8db80da7842_7 (e : Evidence) (c : Claim) :
    review check_d8db80da7842_7 e c = .supported ↔ supported check_d8db80da7842_7 e c :=
  supported_iff check_d8db80da7842_7 e c
example : tests check_d8db80da7842_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第二十一条（节选）　具备完全民事行为能力的老年人，可以依法确定自己的监护人。
可选决策程序
-/
def check_d8db80da7842_21 : Rule := ⟨"具备完全民事行为能力的老年人，", none, some "依法", .decision, "确定", "自己的监护人"⟩
theorem rule_d8db80da7842_21 (e : Evidence) (c : Claim) :
    review check_d8db80da7842_21 e c = .supported ↔ supported check_d8db80da7842_21 e c :=
  supported_iff check_d8db80da7842_21 e c
example : tests check_d8db80da7842_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六十六条（节选）　老年人与家庭成员因赡养、扶养或者住房、财产等发生纠纷，可以申请人民调解委员会或者其他有关组织进行调解，
可选申请及提议
-/
def check_d8db80da7842_66 : Rule := ⟨"老年人与家庭成员因赡养、扶养或者住房、财产等发生纠纷，", none, none, .request, "申请", "人民调解委员会或者其他有关组织进行调解"⟩
theorem rule_d8db80da7842_66 (e : Evidence) (c : Claim) :
    review check_d8db80da7842_66 e c = .supported ↔ supported check_d8db80da7842_66 e c :=
  supported_iff check_d8db80da7842_66 e c
example : tests check_d8db80da7842_66 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十二条（节选）　机动车与机动车、机动车与非机动车发生财产损失事故，当事人对事实及成因无争议的，可以自行协商处理损害赔偿事宜或者通过快速理赔方式处理。
可选办理方式
-/
def check_d4eb0b0ee6bd_62 : Rule := ⟨"机动车与机动车、机动车与非机动车发生财产损失事故，当事人对事实及成因无争议的，", none, some "自行", .method, "协商", "处理损害赔偿事宜或者通过快速理赔方式处理"⟩
theorem rule_d4eb0b0ee6bd_62 (e : Evidence) (c : Claim) :
    review check_d4eb0b0ee6bd_62 e c = .supported ↔ supported check_d4eb0b0ee6bd_62 e c :=
  supported_iff check_d4eb0b0ee6bd_62 e c
example : tests check_d4eb0b0ee6bd_62 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十八条（节选）　律师因开庭日期冲突等正当理由申请变更开庭日期的，人民法院在不影响案件审理期限的情况下，可以调整开庭日期并及时通知律师。
可选决策程序
-/
def check_90dd1051502b_38 : Rule := ⟨"律师因开庭日期冲突等正当理由申请变更开庭日期的，人民法院在不影响案件审理期限的情况下，", none, none, .decision, "调整", "开庭日期并及时通知律师"⟩
theorem rule_90dd1051502b_38 (e : Evidence) (c : Claim) :
    review check_90dd1051502b_38 e c = .supported ↔ supported check_90dd1051502b_38 e c :=
  supported_iff check_90dd1051502b_38 e c
example : tests check_90dd1051502b_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第十条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织可以成立志愿者协会或者其他志愿服务组织，
可选组织及规划
-/
def check_9a8640773da2_10 : Rule := ⟨"国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", none, none, .organization, "成立", "志愿者协会或者其他志愿服务组织"⟩
theorem rule_9a8640773da2_10 (e : Evidence) (c : Claim) :
    review check_9a8640773da2_10 e c = .supported ↔ supported check_9a8640773da2_10 e c :=
  supported_iff check_9a8640773da2_10 e c
example : tests check_9a8640773da2_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第三十六条（节选）　旅行社可以参与政府采购和服务外包，
可选组织及规划
-/
def check_115f71d614de_36 : Rule := ⟨"旅行社", none, none, .organization, "参与", "政府采购和服务外包"⟩
theorem rule_115f71d614de_36 (e : Evidence) (c : Claim) :
    review check_115f71d614de_36 e c = .supported ↔ supported check_115f71d614de_36 e c :=
  supported_iff check_115f71d614de_36 e c
example : tests check_115f71d614de_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十八条（节选）　鼓励多渠道投资，建设城镇污水和固体废弃物集中处理设施，可以进行有偿经营。
可选办理方式
-/
def check_57107dad1d56_18 : Rule := ⟨"鼓励多渠道投资，建设城镇污水和固体废弃物集中处理设施，", none, none, .method, "进行", "有偿经营"⟩
theorem rule_57107dad1d56_18 (e : Evidence) (c : Claim) :
    review check_57107dad1d56_18 e c = .supported ↔ supported check_57107dad1d56_18 e c :=
  supported_iff check_57107dad1d56_18 e c
example : tests check_57107dad1d56_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第九条（节选）　对工人、农民、个体工商户等，可以利用业余、农闲时间，
可选办理方式
-/
def check_c5a4f7aee71e_9 : Rule := ⟨"对工人、农民、个体工商户等，", none, none, .method, "利用", "业余、农闲时间"⟩
theorem rule_c5a4f7aee71e_9 (e : Evidence) (c : Claim) :
    review check_c5a4f7aee71e_9 e c = .supported ↔ supported check_c5a4f7aee71e_9 e c :=
  supported_iff check_c5a4f7aee71e_9 e c
example : tests check_c5a4f7aee71e_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七十五条（节选）　县级以上人民政府可以直接组织事故调查组进行调查，
可选组织及规划
-/
def check_a983eb2c3aed_75 : Rule := ⟨"县级以上人民政府", none, some "直接", .organization, "组织", "事故调查组进行调查"⟩
theorem rule_a983eb2c3aed_75 (e : Evidence) (c : Claim) :
    review check_a983eb2c3aed_75 e c = .supported ↔ supported check_a983eb2c3aed_75 e c :=
  supported_iff check_a983eb2c3aed_75 e c
example : tests check_a983eb2c3aed_75 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第二十二条（节选）　价格认定结论书可以采取直接送达、邮寄送达、电子送达等方式送达提出机关。
可选办理方式
-/
def check_9667a1721f6c_22 : Rule := ⟨"价格认定结论书", none, none, .method, "采取", "直接送达、邮寄送达、电子送达等方式送达提出机关"⟩
theorem rule_9667a1721f6c_22 (e : Evidence) (c : Claim) :
    review check_9667a1721f6c_22 e c = .supported ↔ supported check_9667a1721f6c_22 e c :=
  supported_iff check_9667a1721f6c_22 e c
example : tests check_9667a1721f6c_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百零三条（节选）　对破坏、污染渭河流域生态环境的行为，检察机关、法律规定的其他机关和符合条件的社会组织，可以依法提起环境公益诉讼。
可选申请及提议
-/
def check_872bf1468634_103 : Rule := ⟨"对破坏、污染渭河流域生态环境的行为，检察机关、法律规定的其他机关和符合条件的社会组织，", none, some "依法", .request, "提起", "环境公益诉讼"⟩
theorem rule_872bf1468634_103 (e : Evidence) (c : Claim) :
    review check_872bf1468634_103 e c = .supported ↔ supported check_872bf1468634_103 e c :=
  supported_iff check_872bf1468634_103 e c
example : tests check_872bf1468634_103 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第二十六条（节选）　具有显著湿地生态功能和文化特征，适宜开展自然教育、生态旅游等活动的湿地，可以按照有关规定设立湿地公园。
可选组织及规划
-/
def check_ec8e9484c4d5_26 : Rule := ⟨"具有显著湿地生态功能和文化特征，适宜开展自然教育、生态旅游等活动的湿地，", none, some "按照有关规定", .organization, "设立", "湿地公园"⟩
theorem rule_ec8e9484c4d5_26 (e : Evidence) (c : Claim) :
    review check_ec8e9484c4d5_26 e c = .supported ↔ supported check_ec8e9484c4d5_26 e c :=
  supported_iff check_ec8e9484c4d5_26 e c
example : tests check_ec8e9484c4d5_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第五十条（节选）　对破坏、污染湿地生态环境的行为，检察机关、法律规定的其他机关和符合条件的社会组织，可以依法提起环境公益诉讼。
可选申请及提议
-/
def check_ec8e9484c4d5_50 : Rule := ⟨"对破坏、污染湿地生态环境的行为，检察机关、法律规定的其他机关和符合条件的社会组织，", none, some "依法", .request, "提起", "环境公益诉讼"⟩
theorem rule_ec8e9484c4d5_50 (e : Evidence) (c : Claim) :
    review check_ec8e9484c4d5_50 e c = .supported ↔ supported check_ec8e9484c4d5_50 e c :=
  supported_iff check_ec8e9484c4d5_50 e c
example : tests check_ec8e9484c4d5_50 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十九条（节选）　已售公有住房的维修改造，可以申请使用公有住房维修资金或者公有住房出售资金进行维修改造。
可选申请及提议
-/
def check_8fbd45f5ed53_89 : Rule := ⟨"已售公有住房的维修改造，", none, none, .request, "申请", "使用公有住房维修资金或者公有住房出售资金进行维修改造"⟩
theorem rule_8fbd45f5ed53_89 (e : Evidence) (c : Claim) :
    review check_8fbd45f5ed53_89 e c = .supported ↔ supported check_8fbd45f5ed53_89 e c :=
  supported_iff check_8fbd45f5ed53_89 e c
example : tests check_8fbd45f5ed53_89 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第十一条（节选）　集体经济组织受农户书面委托，可以组织本集体经济组织农户与园区经营者协商，
可选组织及规划
-/
def check_959e08de7261_11 : Rule := ⟨"集体经济组织受农户书面委托，", none, none, .organization, "组织", "本集体经济组织农户与园区经营者协商"⟩
theorem rule_959e08de7261_11 (e : Evidence) (c : Claim) :
    review check_959e08de7261_11 e c = .supported ↔ supported check_959e08de7261_11 e c :=
  supported_iff check_959e08de7261_11 e c
example : tests check_959e08de7261_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第二十八条（节选）　临潼区人民政府、秦始皇陵保护机构根据文物保护需要，可以设立群众性文物保护组织或者聘请文物保护员，
可选组织及规划
-/
def check_b8971c3d0208_28 : Rule := ⟨"临潼区人民政府、秦始皇陵保护机构根据文物保护需要，", none, none, .organization, "设立", "群众性文物保护组织或者聘请文物保护员"⟩
theorem rule_b8971c3d0208_28 (e : Evidence) (c : Claim) :
    review check_b8971c3d0208_28 e c = .supported ↔ supported check_b8971c3d0208_28 e c :=
  supported_iff check_b8971c3d0208_28 e c
example : tests check_b8971c3d0208_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第十三条（节选）　股份合作企业根据需要可以设置职工个人股、集体股、法人股和社会个人股。
可选组织及规划
-/
def check_10fc39ce3a38_13 : Rule := ⟨"股份合作企业根据需要", none, none, .organization, "设置", "职工个人股、集体股、法人股和社会个人股"⟩
theorem rule_10fc39ce3a38_13 (e : Evidence) (c : Claim) :
    review check_10fc39ce3a38_13 e c = .supported ↔ supported check_10fc39ce3a38_13 e c :=
  supported_iff check_10fc39ce3a38_13 e c
example : tests check_10fc39ce3a38_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第十九条（节选）　企业召开股东会或者股东代表会，优先股股东可以列席会议。
可选议事与提交程序
-/
def check_10fc39ce3a38_19 : Rule := ⟨"企业召开股东会或者股东代表会，优先股股东", none, none, .convene, "列席", "会议"⟩
theorem rule_10fc39ce3a38_19 (e : Evidence) (c : Claim) :
    review check_10fc39ce3a38_19 e c = .supported ↔ supported check_10fc39ce3a38_19 e c :=
  supported_iff check_10fc39ce3a38_19 e c
example : tests check_10fc39ce3a38_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第十四条（节选）　行政执法监督机关可以选聘人大代表、政协委员、行业代表、专家学者、媒体记者、社会公众代表等作为行政执法社会监督员，
可选委托、授权及邀请
-/
def check_7a14496b584e_14 : Rule := ⟨"行政执法监督机关", none, none, .entrust, "选聘", "人大代表、政协委员、行业代表、专家学者、媒体记者、社会公众代表等作为行政执法社会监督员"⟩
theorem rule_7a14496b584e_14 (e : Evidence) (c : Claim) :
    review check_7a14496b584e_14 e c = .supported ↔ supported check_7a14496b584e_14 e c :=
  supported_iff check_7a14496b584e_14 e c
example : tests check_7a14496b584e_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第二十九条（节选）　各级计量测试协会是计量行业的自律组织，可以开展计量培训、计量咨询和发布计量信息等活动，
可选组织及规划
-/
def check_8f2b8b2069c3_29 : Rule := ⟨"各级计量测试协会是计量行业的自律组织，", none, none, .organization, "开展", "计量培训、计量咨询和发布计量信息等活动"⟩
theorem rule_8f2b8b2069c3_29 (e : Evidence) (c : Claim) :
    review check_8f2b8b2069c3_29 e c = .supported ↔ supported check_8f2b8b2069c3_29 e c :=
  supported_iff check_8f2b8b2069c3_29 e c
example : tests check_8f2b8b2069c3_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第七条（节选）　审计部门对本级财政预算执行部门和下一级人民政府在预算执行和决算中，分配、使用上级财政补助资金和管理、使用其他资金的情况，可以定期进行专项审计。
可选办理方式
-/
def check_e77297139ef6_7 : Rule := ⟨"审计部门对本级财政预算执行部门和下一级人民政府在预算执行和决算中，分配、使用上级财政补助资金和管理、使用其他资金的情况，", none, some "定期", .method, "进行", "专项审计"⟩
theorem rule_e77297139ef6_7 (e : Evidence) (c : Claim) :
    review check_e77297139ef6_7 e c = .supported ↔ supported check_e77297139ef6_7 e c :=
  supported_iff check_e77297139ef6_7 e c
example : tests check_e77297139ef6_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第十六条（节选）　因发生公共卫生、环境污染、安全事故等突发性公共事件或者其他情况，确需检验机构立即进行未经计量认证的检验活动的，省市场监督管理部门可以实行一次性计量认证授权。
可选办理方式
-/
def check_de5a51cdc7f9_16 : Rule := ⟨"因发生公共卫生、环境污染、安全事故等突发性公共事件或者其他情况，确需检验机构立即进行未经计量认证的检验活动的，省市场监督管理部门", none, none, .method, "实行", "一次性计量认证授权"⟩
theorem rule_de5a51cdc7f9_16 (e : Evidence) (c : Claim) :
    review check_de5a51cdc7f9_16 e c = .supported ↔ supported check_de5a51cdc7f9_16 e c :=
  supported_iff check_de5a51cdc7f9_16 e c
example : tests check_de5a51cdc7f9_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处根据需要可以确定专门人员负责野生植物的保护管理工作。
可选决策程序
-/
def check_dfa9e110d150_7 : Rule := ⟨"乡（镇）人民政府、街道办事处根据需要", none, none, .decision, "确定", "专门人员负责野生植物的保护管理工作"⟩
theorem rule_dfa9e110d150_7 (e : Evidence) (c : Claim) :
    review check_dfa9e110d150_7 e c = .supported ↔ supported check_dfa9e110d150_7 e c :=
  supported_iff check_dfa9e110d150_7 e c
example : tests check_dfa9e110d150_7 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第十八条（节选）　县级野生植物保护主管部门根据需要可以设立野生植物监测点，
可选组织及规划
-/
def check_dfa9e110d150_18 : Rule := ⟨"县级野生植物保护主管部门根据需要", none, none, .organization, "设立", "野生植物监测点"⟩
theorem rule_dfa9e110d150_18 (e : Evidence) (c : Claim) :
    review check_dfa9e110d150_18 e c = .supported ↔ supported check_dfa9e110d150_18 e c :=
  supported_iff check_dfa9e110d150_18 e c
example : tests check_dfa9e110d150_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第二十七条（节选）　已发布地震短期预报的设区的市、县（市、区）人民政府，发现明显临震异常，在紧急情况下，可以发布本行政区域内的四十八小时临震预报，
可选办理方式
-/
def check_0e4ea36d8450_27 : Rule := ⟨"已发布地震短期预报的设区的市、县（市、区）人民政府，发现明显临震异常，在紧急情况下，", none, none, .method, "发布", "本行政区域内的四十八小时临震预报"⟩
theorem rule_0e4ea36d8450_27 (e : Evidence) (c : Claim) :
    review check_0e4ea36d8450_27 e c = .supported ↔ supported check_0e4ea36d8450_27 e c :=
  supported_iff check_0e4ea36d8450_27 e c
example : tests check_0e4ea36d8450_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十六条（节选）　县级以上人民代表大会常务委员会可以要求本级人民政府责成审计机关对预算执行中的突出问题、政府债务、国有资产管理、财政专项资金、重点支出和重大投资项目等进行专项审计，
可选申请及提议
-/
def check_6fa6cdae210a_46 : Rule := ⟨"县级以上人民代表大会常务委员会", none, none, .request, "要求", "本级人民政府责成审计机关对预算执行中的突出问题、政府债务、国有资产管理、财政专项资金、重点支出和重大投资项目等进行专项审计"⟩
theorem rule_6fa6cdae210a_46 (e : Evidence) (c : Claim) :
    review check_6fa6cdae210a_46 e c = .supported ↔ supported check_6fa6cdae210a_46 e c :=
  supported_iff check_6fa6cdae210a_46 e c
example : tests check_6fa6cdae210a_46 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十八条（节选）　必要时，可以要求被审计单位及其主管部门单独作整改情况报告。
可选申请及提议
-/
def check_6fa6cdae210a_48 : Rule := ⟨"必要时，", some "必要时", none, .request, "要求", "被审计单位及其主管部门单独作整改情况报告"⟩
theorem rule_6fa6cdae210a_48 (e : Evidence) (c : Claim) :
    review check_6fa6cdae210a_48 e c = .supported ↔ supported check_6fa6cdae210a_48 e c :=
  supported_iff check_6fa6cdae210a_48 e c
example : tests check_6fa6cdae210a_48 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第十条（节选）　对破坏、污染饮用水水源生态环境的行为，检察机关、法律规定的其他机关和符合条件的社会组织，可以依法提起环境公益诉讼。
可选申请及提议
-/
def check_0d6822fc71dd_10 : Rule := ⟨"对破坏、污染饮用水水源生态环境的行为，检察机关、法律规定的其他机关和符合条件的社会组织，", none, some "依法", .request, "提起", "环境公益诉讼"⟩
theorem rule_0d6822fc71dd_10 (e : Evidence) (c : Claim) :
    review check_0d6822fc71dd_10 e c = .supported ↔ supported check_0d6822fc71dd_10 e c :=
  supported_iff check_0d6822fc71dd_10 e c
example : tests check_0d6822fc71dd_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第三十六条（节选）　根据饮用水水源保护的需要，县（市、区）人民政府可以建立健全生态环境综合执法队伍，
可选组织及规划
-/
def check_0d6822fc71dd_36 : Rule := ⟨"根据饮用水水源保护的需要，县（市、区）人民政府", none, none, .organization, "建立", "健全生态环境综合执法队伍"⟩
theorem rule_0d6822fc71dd_36 (e : Evidence) (c : Claim) :
    review check_0d6822fc71dd_36 e c = .supported ↔ supported check_0d6822fc71dd_36 e c :=
  supported_iff check_0d6822fc71dd_36 e c
example : tests check_0d6822fc71dd_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十二条（节选）　县级以上人民政府对本行政区域内高新技术产业发展所需的专业技术人才、经营管理人才和高技能生产人才，可以制定优惠政策，
可选组织及规划
-/
def check_28b65dc24aef_32 : Rule := ⟨"县级以上人民政府对本行政区域内高新技术产业发展所需的专业技术人才、经营管理人才和高技能生产人才，", none, none, .organization, "制定", "优惠政策"⟩
theorem rule_28b65dc24aef_32 (e : Evidence) (c : Claim) :
    review check_28b65dc24aef_32 e c = .supported ↔ supported check_28b65dc24aef_32 e c :=
  supported_iff check_28b65dc24aef_32 e c
example : tests check_28b65dc24aef_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
