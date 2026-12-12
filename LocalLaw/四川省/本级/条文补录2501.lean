import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十五条（节选）　自贸试验区应当严格执行环境保护法律规范和标准，
办理程度核对
-/
def check_ad3144615eaa_45 : Rule := ⟨"自贸试验区", .quality, "严格", "执行环境保护法律规范和标准"⟩
theorem rule_ad3144615eaa_45 (e : Evidence) :
    review check_ad3144615eaa_45 e = .met ↔ fulfilled check_ad3144615eaa_45 e :=
  met_iff check_ad3144615eaa_45 e
example : tests check_ad3144615eaa_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十八条（节选）　天府新区应当全面实施乡村振兴战略，
办理程度核对
-/
def check_58ca21d3338a_28 : Rule := ⟨"天府新区", .quality, "全面", "实施乡村振兴战略"⟩
theorem rule_58ca21d3338a_28 (e : Evidence) :
    review check_58ca21d3338a_28 e = .met ↔ fulfilled check_58ca21d3338a_28 e :=
  met_iff check_58ca21d3338a_28 e
example : tests check_58ca21d3338a_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十九条（节选）　行业协会、商会等组织应当依法维护中小企业会员合法权益，
行动合法性核对
-/
def check_34ba5e16deec_49 : Rule := ⟨"行业协会、商会等组织", .lawful, "依法", "维护中小企业会员合法权益"⟩
theorem rule_34ba5e16deec_49 (e : Evidence) :
    review check_34ba5e16deec_49 e = .met ↔ fulfilled check_34ba5e16deec_49 e :=
  met_iff check_34ba5e16deec_49 e
example : tests check_34ba5e16deec_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第八条（节选）　公路建设资金应当依法加强管理，
行动合法性核对
-/
def check_2767d51d3de0_8 : Rule := ⟨"公路建设资金", .lawful, "依法", "加强管理"⟩
theorem rule_2767d51d3de0_8 (e : Evidence) :
    review check_2767d51d3de0_8 e = .met ↔ fulfilled check_2767d51d3de0_8 e :=
  met_iff check_2767d51d3de0_8 e
example : tests check_2767d51d3de0_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十七条（节选）　代理人应当认真履行自己的责任和义务，
办理程度核对
-/
def check_831bb188b522_17 : Rule := ⟨"代理人", .quality, "认真", "履行自己的责任和义务"⟩
theorem rule_831bb188b522_17 (e : Evidence) :
    review check_831bb188b522_17 e = .met ↔ fulfilled check_831bb188b522_17 e :=
  met_iff check_831bb188b522_17 e
example : tests check_831bb188b522_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第八条（节选）　地方各级人民政府文化行政主管部门及新闻媒体应当积极做好妇女权益保障的宣传工作。
办理程度核对
-/
def check_b7a8eaecd83d_8 : Rule := ⟨"地方各级人民政府文化行政主管部门及新闻媒体", .quality, "积极", "做好妇女权益保障的宣传工作"⟩
theorem rule_b7a8eaecd83d_8 (e : Evidence) :
    review check_b7a8eaecd83d_8 e = .met ↔ fulfilled check_b7a8eaecd83d_8 e :=
  met_iff check_b7a8eaecd83d_8 e
example : tests check_b7a8eaecd83d_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三十九条（节选）　城镇保障性住房、农村危房改造等应当优先安排符合条件的残疾人家庭。
行动优先性核对
-/
def check_37f5db8a9828_39 : Rule := ⟨"城镇保障性住房、农村危房改造等", .priority, "优先", "安排符合条件的残疾人家庭"⟩
theorem rule_37f5db8a9828_39 (e : Evidence) :
    review check_37f5db8a9828_39 e = .met ↔ fulfilled check_37f5db8a9828_39 e :=
  met_iff check_37f5db8a9828_39 e
example : tests check_37f5db8a9828_39 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第四十一条（节选）　新建、扩建和改建公共建筑、居住建筑、城市道路和居住区内道路、公共服务设施的建设单位，应当按照无障碍环境建设发展规划和国家无障碍设施标准建设无障碍设施。
行动与明示依据核对
-/
def check_37f5db8a9828_41 : Rule := ⟨"新建、扩建和改建公共建筑、居住建筑、城市道路和居住区内道路、公共服务设施的建设单位，", .reference, "按照无障碍环境建设发展规划和国家无障碍设施标准", "建设无障碍设施"⟩
theorem rule_37f5db8a9828_41 (e : Evidence) :
    review check_37f5db8a9828_41 e = .met ↔ fulfilled check_37f5db8a9828_41 e :=
  met_iff check_37f5db8a9828_41 e
example : tests check_37f5db8a9828_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十八条（节选）　从事母婴保健工作的人员应当严格遵守职业道德，
办理程度核对
-/
def check_9d360930a176_38 : Rule := ⟨"从事母婴保健工作的人员", .quality, "严格", "遵守职业道德"⟩
theorem rule_9d360930a176_38 (e : Evidence) :
    review check_9d360930a176_38 e = .met ↔ fulfilled check_9d360930a176_38 e :=
  met_iff check_9d360930a176_38 e
example : tests check_9d360930a176_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十一条（节选）　使用全民所有的水域、滩涂从事养殖生产的单位和个人，必须依法申请领取养殖证。
行动合法性核对
-/
def check_9fa4ccb2e777_11 : Rule := ⟨"使用全民所有的水域、滩涂从事养殖生产的单位和个人，", .lawful, "依法", "申请领取养殖证"⟩
theorem rule_9fa4ccb2e777_11 (e : Evidence) :
    review check_9fa4ccb2e777_11 e = .met ↔ fulfilled check_9fa4ccb2e777_11 e :=
  met_iff check_9fa4ccb2e777_11 e
example : tests check_9fa4ccb2e777_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第十二条（节选）　以政府财政资金安排和设立的创业风险投资资金和创业风险投资机构，应当优先支持专利技术产业化项目。
行动优先性核对
-/
def check_f1f6318e690d_12 : Rule := ⟨"以政府财政资金安排和设立的创业风险投资资金和创业风险投资机构，", .priority, "优先", "支持专利技术产业化项目"⟩
theorem rule_f1f6318e690d_12 (e : Evidence) :
    review check_f1f6318e690d_12 e = .met ↔ fulfilled check_f1f6318e690d_12 e :=
  met_iff check_f1f6318e690d_12 e
example : tests check_f1f6318e690d_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第二十八条（节选）　展会主办方、承办方应当依法做好展会专利保护工作，
行动合法性核对
-/
def check_f1f6318e690d_28 : Rule := ⟨"展会主办方、承办方", .lawful, "依法", "做好展会专利保护工作"⟩
theorem rule_f1f6318e690d_28 (e : Evidence) :
    review check_f1f6318e690d_28 e = .met ↔ fulfilled check_f1f6318e690d_28 e :=
  met_iff check_f1f6318e690d_28 e
example : tests check_f1f6318e690d_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第六十二条（节选）　县级以上地方人民政府设立的相关专项资金、基金应当按照规定加强对乡村振兴的支持。
行动与明示依据核对
-/
def check_4f55605d201f_62 : Rule := ⟨"县级以上地方人民政府设立的相关专项资金、基金", .reference, "按照规定", "加强对乡村振兴的支持"⟩
theorem rule_4f55605d201f_62 (e : Evidence) :
    review check_4f55605d201f_62 e = .met ↔ fulfilled check_4f55605d201f_62 e :=
  met_iff check_4f55605d201f_62 e
example : tests check_4f55605d201f_62 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十六条（节选）　销售者应当严格执行进货检查验收制度。
办理程度核对
-/
def check_cbb4cd943c9c_26 : Rule := ⟨"销售者", .quality, "严格", "执行进货检查验收制度"⟩
theorem rule_cbb4cd943c9c_26 (e : Evidence) :
    review check_cbb4cd943c9c_26 e = .met ↔ fulfilled check_cbb4cd943c9c_26 e :=
  met_iff check_cbb4cd943c9c_26 e
example : tests check_cbb4cd943c9c_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十九条（节选）　省人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_1760ab9b4aa8_19 : Rule := ⟨"省人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_1760ab9b4aa8_19 (e : Evidence) :
    review check_1760ab9b4aa8_19 e = .met ↔ fulfilled check_1760ab9b4aa8_19 e :=
  met_iff check_1760ab9b4aa8_19 e
example : tests check_1760ab9b4aa8_19 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第七条（节选）　制定省人民代表大会常务委员会讨论、决定重大事项和省人民政府重大决策出台前向省人民代表大会常务委员会报告事项的年度工作计划，应当充分听取省人民政府、省高级人民法院和省人民检察院的意见。
办理程度核对
-/
def check_efa39aeb7dc5_7 : Rule := ⟨"制定省人民代表大会常务委员会讨论、决定重大事项和省人民政府重大决策出台前向省人民代表大会常务委员会报告事项的年度工作计划，", .quality, "充分", "听取省人民政府、省高级人民法院和省人民检察院的意见"⟩
theorem rule_efa39aeb7dc5_7 (e : Evidence) :
    review check_efa39aeb7dc5_7 e = .met ↔ fulfilled check_efa39aeb7dc5_7 e :=
  met_iff check_efa39aeb7dc5_7 e
example : tests check_efa39aeb7dc5_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_ccd1be703674_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_ccd1be703674_5 (e : Evidence) :
    review check_ccd1be703674_5 e = .met ↔ fulfilled check_ccd1be703674_5 e :=
  met_iff check_ccd1be703674_5 e
example : tests check_ccd1be703674_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十一条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_9e9f764b8b56_21 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_9e9f764b8b56_21 (e : Evidence) :
    review check_9e9f764b8b56_21 e = .met ↔ fulfilled check_9e9f764b8b56_21 e :=
  met_iff check_9e9f764b8b56_21 e
example : tests check_9e9f764b8b56_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三十九条（节选）　提出报告的机关应当认真研究处理代表的意见，
办理程度核对
-/
def check_9e9f764b8b56_39 : Rule := ⟨"提出报告的机关", .quality, "认真", "研究处理代表的意见"⟩
theorem rule_9e9f764b8b56_39 (e : Evidence) :
    review check_9e9f764b8b56_39 e = .met ↔ fulfilled check_9e9f764b8b56_39 e :=
  met_iff check_9e9f764b8b56_39 e
example : tests check_9e9f764b8b56_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十三条（节选）　行政机关开展行政执法，应当严格执行执法公示制度、执法全过程记录制度、重大执法决定法制审核制度。
办理程度核对
-/
def check_09cb5b8524e2_63 : Rule := ⟨"行政机关开展行政执法，", .quality, "严格", "执行执法公示制度、执法全过程记录制度、重大执法决定法制审核制度"⟩
theorem rule_09cb5b8524e2_63 (e : Evidence) :
    review check_09cb5b8524e2_63 e = .met ↔ fulfilled check_09cb5b8524e2_63 e :=
  met_iff check_09cb5b8524e2_63 e
example : tests check_09cb5b8524e2_63 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第四条（节选）　体育彩票公益金应当按国家规定安排资金用于开展全民健身活动及健身设施的建设、管理和维护。
行动与明示依据核对
-/
def check_b9927828a38e_4 : Rule := ⟨"体育彩票公益金", .reference, "按国家规定", "安排资金用于开展全民健身活动及健身设施的建设、管理和维护"⟩
theorem rule_b9927828a38e_4 (e : Evidence) :
    review check_b9927828a38e_4 e = .met ↔ fulfilled check_b9927828a38e_4 e :=
  met_iff check_b9927828a38e_4 e
example : tests check_b9927828a38e_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第五十二条（节选）　县级以上地方人民政府及其文化主管部门应当依法对公共图书馆进行监督管理，
行动合法性核对
-/
def check_34b61cae5968_52 : Rule := ⟨"县级以上地方人民政府及其文化主管部门", .lawful, "依法", "对公共图书馆进行监督管理"⟩
theorem rule_34b61cae5968_52 (e : Evidence) :
    review check_34b61cae5968_52 e = .met ↔ fulfilled check_34b61cae5968_52 e :=
  met_iff check_34b61cae5968_52 e
example : tests check_34b61cae5968_52 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第二十九条（节选）　乡镇（街道）、村（社区）综合性文化服务中心应当充分发挥统筹服务功能，
办理程度核对
-/
def check_82476df2b9e5_29 : Rule := ⟨"乡镇（街道）、村（社区）综合性文化服务中心", .quality, "充分", "发挥统筹服务功能"⟩
theorem rule_82476df2b9e5_29 (e : Evidence) :
    review check_82476df2b9e5_29 e = .met ↔ fulfilled check_82476df2b9e5_29 e :=
  met_iff check_82476df2b9e5_29 e
example : tests check_82476df2b9e5_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第三十一条（节选）　完全市场型养老机构应当充分参与市场竞争，
办理程度核对
-/
def check_45cf83735c66_31 : Rule := ⟨"完全市场型养老机构", .quality, "充分", "参与市场竞争"⟩
theorem rule_45cf83735c66_31 (e : Evidence) :
    review check_45cf83735c66_31 e = .met ↔ fulfilled check_45cf83735c66_31 e :=
  met_iff check_45cf83735c66_31 e
example : tests check_45cf83735c66_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十五条（节选）　有关部门应当按照国家有关规定提出方案，
行动与明示依据核对
-/
def check_e3cbfb10407a_45 : Rule := ⟨"有关部门", .reference, "按照国家有关规定", "提出方案"⟩
theorem rule_e3cbfb10407a_45 (e : Evidence) :
    review check_e3cbfb10407a_45 e = .met ↔ fulfilled check_e3cbfb10407a_45 e :=
  met_iff check_e3cbfb10407a_45 e
example : tests check_e3cbfb10407a_45 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十三条（节选）　用水单位和个人必须按规定缴纳机电提灌水费。
行动与明示依据核对
-/
def check_b6471b7a2ca4_23 : Rule := ⟨"用水单位和个人", .reference, "按规定", "缴纳机电提灌水费"⟩
theorem rule_b6471b7a2ca4_23 (e : Evidence) :
    review check_b6471b7a2ca4_23 e = .met ↔ fulfilled check_b6471b7a2ca4_23 e :=
  met_iff check_b6471b7a2ca4_23 e
example : tests check_b6471b7a2ca4_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第二十三条（节选）　用人单位和华侨应当按照规定缴存、提取和使用住房公积金。
行动与明示依据核对
-/
def check_3b792411e3e0_23 : Rule := ⟨"用人单位和华侨", .reference, "按照规定", "缴存、提取和使用住房公积金"⟩
theorem rule_3b792411e3e0_23 (e : Evidence) :
    review check_3b792411e3e0_23 e = .met ↔ fulfilled check_3b792411e3e0_23 e :=
  met_iff check_3b792411e3e0_23 e
example : tests check_3b792411e3e0_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第三十五条（节选）　司法鉴定意见书应当充分说明鉴定过程和理由。
办理程度核对
-/
def check_7268988f6dfc_35 : Rule := ⟨"司法鉴定意见书", .quality, "充分", "说明鉴定过程和理由"⟩
theorem rule_7268988f6dfc_35 (e : Evidence) :
    review check_7268988f6dfc_35 e = .met ↔ fulfilled check_7268988f6dfc_35 e :=
  met_iff check_7268988f6dfc_35 e
example : tests check_7268988f6dfc_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第十七条（节选）　县（市、区）人民政府应当根据土壤污染防治分区管控方案落实相应管控措施。
行动与明示依据核对
-/
def check_bc2c28dcaf05_17 : Rule := ⟨"县（市、区）人民政府", .reference, "根据土壤污染防治分区管控方案", "落实相应管控措施"⟩
theorem rule_bc2c28dcaf05_17 (e : Evidence) :
    review check_bc2c28dcaf05_17 e = .met ↔ fulfilled check_bc2c28dcaf05_17 e :=
  met_iff check_bc2c28dcaf05_17 e
example : tests check_bc2c28dcaf05_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十七条（节选）　采矿权人应当切实履行矿山污染防治和生态环境修复责任，
办理程度核对
-/
def check_bc2c28dcaf05_27 : Rule := ⟨"采矿权人", .quality, "切实", "履行矿山污染防治和生态环境修复责任"⟩
theorem rule_bc2c28dcaf05_27 (e : Evidence) :
    review check_bc2c28dcaf05_27 e = .met ↔ fulfilled check_bc2c28dcaf05_27 e :=
  met_iff check_bc2c28dcaf05_27 e
example : tests check_bc2c28dcaf05_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五十二条（节选）　风险管控、修复活动完成后，需要实施后期管理的，土壤污染责任人、土地使用权人应当按照要求实施后期管理。
行动与明示依据核对
-/
def check_bc2c28dcaf05_52 : Rule := ⟨"风险管控、修复活动完成后，需要实施后期管理的，土壤污染责任人、土地使用权人", .reference, "按照要求", "实施后期管理"⟩
theorem rule_bc2c28dcaf05_52 (e : Evidence) :
    review check_bc2c28dcaf05_52 e = .met ↔ fulfilled check_bc2c28dcaf05_52 e :=
  met_iff check_bc2c28dcaf05_52 e
example : tests check_bc2c28dcaf05_52 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十九条（节选）　县（市、区）人民政府组织实施避险搬迁应当依法保障村（居）民原有耕地、林地、草地等承包经营权等合法权益。
行动合法性核对
-/
def check_8e7ec063d542_49 : Rule := ⟨"县（市、区）人民政府组织实施避险搬迁", .lawful, "依法", "保障村（居）民原有耕地、林地、草地等承包经营权等合法权益"⟩
theorem rule_8e7ec063d542_49 (e : Evidence) :
    review check_8e7ec063d542_49 e = .met ↔ fulfilled check_8e7ec063d542_49 e :=
  met_iff check_8e7ec063d542_49 e
example : tests check_8e7ec063d542_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五十一条（节选）　城镇应当统一建设地下污水管网，
办理程度核对
-/
def check_3b3cf57934b0_51 : Rule := ⟨"城镇", .quality, "统一", "建设地下污水管网"⟩
theorem rule_3b3cf57934b0_51 (e : Evidence) :
    review check_3b3cf57934b0_51 e = .met ↔ fulfilled check_3b3cf57934b0_51 e :=
  met_iff check_3b3cf57934b0_51 e
example : tests check_3b3cf57934b0_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十四条（节选）　新建、改建、扩建居民住宅供水设施，设计、建设单位应当按照一户一表、水表出户、计量到户的要求进行设计和建设。
行动与明示依据核对
-/
def check_c9d1e62c7bd2_24 : Rule := ⟨"新建、改建、扩建居民住宅供水设施，设计、建设单位", .reference, "按照一户一表、水表出户、计量到户的要求", "进行设计和建设"⟩
theorem rule_c9d1e62c7bd2_24 (e : Evidence) :
    review check_c9d1e62c7bd2_24 e = .met ↔ fulfilled check_c9d1e62c7bd2_24 e :=
  met_iff check_c9d1e62c7bd2_24 e
example : tests check_c9d1e62c7bd2_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第三十九条（节选）　城市供水企业、自建设施对外供水的单位应当依法实行职工持证上岗制度。
行动合法性核对
-/
def check_c9d1e62c7bd2_39 : Rule := ⟨"城市供水企业、自建设施对外供水的单位", .lawful, "依法", "实行职工持证上岗制度"⟩
theorem rule_c9d1e62c7bd2_39 (e : Evidence) :
    review check_c9d1e62c7bd2_39 e = .met ↔ fulfilled check_c9d1e62c7bd2_39 e :=
  met_iff check_c9d1e62c7bd2_39 e
example : tests check_c9d1e62c7bd2_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第八条（节选）　新建、改建、扩建城镇排水与污水处理设施项目，应当优先安排污水收集系统建设。
行动优先性核对
-/
def check_54a1352e089c_8 : Rule := ⟨"新建、改建、扩建城镇排水与污水处理设施项目，", .priority, "优先", "安排污水收集系统建设"⟩
theorem rule_54a1352e089c_8 (e : Evidence) :
    review check_54a1352e089c_8 e = .met ↔ fulfilled check_54a1352e089c_8 e :=
  met_iff check_54a1352e089c_8 e
example : tests check_54a1352e089c_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第十三条（节选）　企业事业单位和其他生产经营者建设对大气环境有影响的项目，应当依法进行生态环境影响评价；
行动合法性核对
-/
def check_f8489137bad8_13 : Rule := ⟨"企业事业单位和其他生产经营者建设对大气环境有影响的项目，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_f8489137bad8_13 (e : Evidence) :
    review check_f8489137bad8_13 e = .met ↔ fulfilled check_f8489137bad8_13 e :=
  met_iff check_f8489137bad8_13 e
example : tests check_f8489137bad8_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第四十一条（节选）　宗教团体、宗教院校、宗教活动场所应当依法履行相关义务，
行动合法性核对
-/
def check_41b71eea06fb_41 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", .lawful, "依法", "履行相关义务"⟩
theorem rule_41b71eea06fb_41 (e : Evidence) :
    review check_41b71eea06fb_41 e = .met ↔ fulfilled check_41b71eea06fb_41 e :=
  met_iff check_41b71eea06fb_41 e
example : tests check_41b71eea06fb_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十一条（节选）　有线广播电视台（站）应按国家技术标准和有关规定确保播出质量，实行有偿服务，有线电视终端用户应当依照国家或省财政、物价部门的规定交纳费用。
行动与明示依据核对
-/
def check_e334d9eded5e_11 : Rule := ⟨"有线广播电视台（站）应按国家技术标准和有关规定确保播出质量，实行有偿服务，有线电视终端用户", .reference, "依照国家或省财政、物价部门的规定", "交纳费用"⟩
theorem rule_e334d9eded5e_11 (e : Evidence) :
    review check_e334d9eded5e_11 e = .met ↔ fulfilled check_e334d9eded5e_11 e :=
  met_iff check_e334d9eded5e_11 e
example : tests check_e334d9eded5e_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第十二条（节选）　新建、改建预拌混凝土和预拌砂浆搅拌站，应当按照无粉尘污染、低噪音生产、废弃物零排放的绿色环保标准进行设计和建设。
行动与明示依据核对
-/
def check_94f90ffcbcdb_12 : Rule := ⟨"新建、改建预拌混凝土和预拌砂浆搅拌站，", .reference, "按照无粉尘污染、低噪音生产、废弃物零排放的绿色环保标准", "进行设计和建设"⟩
theorem rule_94f90ffcbcdb_12 (e : Evidence) :
    review check_94f90ffcbcdb_12 e = .met ↔ fulfilled check_94f90ffcbcdb_12 e :=
  met_iff check_94f90ffcbcdb_12 e
example : tests check_94f90ffcbcdb_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第三十四条（节选）　学校、幼儿园应当充分利用社会资源，
办理程度核对
-/
def check_fc14fff78fca_34 : Rule := ⟨"学校、幼儿园", .quality, "充分", "利用社会资源"⟩
theorem rule_fc14fff78fca_34 (e : Evidence) :
    review check_fc14fff78fca_34 e = .met ↔ fulfilled check_fc14fff78fca_34 e :=
  met_iff check_fc14fff78fca_34 e
example : tests check_fc14fff78fca_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第十八条（节选）　各级机关应当严格执行办公用房配置、使用、维修等相关标准，
办理程度核对
-/
def check_95d83ec817d1_18 : Rule := ⟨"各级机关", .quality, "严格", "执行办公用房配置、使用、维修等相关标准"⟩
theorem rule_95d83ec817d1_18 (e : Evidence) :
    review check_95d83ec817d1_18 e = .met ↔ fulfilled check_95d83ec817d1_18 e :=
  met_iff check_95d83ec817d1_18 e
example : tests check_95d83ec817d1_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十七条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当按照国家有关规定配置适宜档案保存的库房和必要的设施设备；
行动与明示依据核对
-/
def check_0228fd29d47e_17 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", .reference, "按照国家有关规定", "配置适宜档案保存的库房和必要的设施设备"⟩
theorem rule_0228fd29d47e_17 (e : Evidence) :
    review check_0228fd29d47e_17 e = .met ↔ fulfilled check_0228fd29d47e_17 e :=
  met_iff check_0228fd29d47e_17 e
example : tests check_0228fd29d47e_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第三十七条（节选）　森林火灾应急预案启动后，森林防火指挥机构应当合理确定扑救方案，
办理程度核对
-/
def check_b96fa3783d71_37 : Rule := ⟨"森林火灾应急预案启动后，森林防火指挥机构", .quality, "合理", "确定扑救方案"⟩
theorem rule_b96fa3783d71_37 (e : Evidence) :
    review check_b96fa3783d71_37 e = .met ↔ fulfilled check_b96fa3783d71_37 e :=
  met_iff check_b96fa3783d71_37 e
example : tests check_b96fa3783d71_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第三十七条（节选）　地方各级人民政府及其有关部门（单位）、审判机关、检察机关应当依法保障各民族公民合法权益，
行动合法性核对
-/
def check_3442ad3a94db_37 : Rule := ⟨"地方各级人民政府及其有关部门（单位）、审判机关、检察机关", .lawful, "依法", "保障各民族公民合法权益"⟩
theorem rule_3442ad3a94db_37 (e : Evidence) :
    review check_3442ad3a94db_37 e = .met ↔ fulfilled check_3442ad3a94db_37 e :=
  met_iff check_3442ad3a94db_37 e
example : tests check_3442ad3a94db_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第九条（节选）　确实不能清除的，障碍物所有者必须按照国家及民航有关技术标准设置障碍灯和障碍标志，
行动与明示依据核对
-/
def check_1547c0c6a78f_9 : Rule := ⟨"确实不能清除的，障碍物所有者", .reference, "按照国家及民航有关技术标准", "设置障碍灯和障碍标志"⟩
theorem rule_1547c0c6a78f_9 (e : Evidence) :
    review check_1547c0c6a78f_9 e = .met ↔ fulfilled check_1547c0c6a78f_9 e :=
  met_iff check_1547c0c6a78f_9 e
example : tests check_1547c0c6a78f_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十六条（节选）　气象灾害应急处置工作结束后，县级以上地方各级人民政府应当依法组织气象、应急管理、自然资源、住房城乡建设、水行政、农业农村、林业草原等有关部门对气象灾害造成的影响和损失进行调查评估，
行动合法性核对
-/
def check_4be96bf117c6_46 : Rule := ⟨"气象灾害应急处置工作结束后，县级以上地方各级人民政府", .lawful, "依法", "组织气象、应急管理、自然资源、住房城乡建设、水行政、农业农村、林业草原等有关部门对气象灾害造成的影响和损失进行调查评估"⟩
theorem rule_4be96bf117c6_46 (e : Evidence) :
    review check_4be96bf117c6_46 e = .met ↔ fulfilled check_4be96bf117c6_46 e :=
  met_iff check_4be96bf117c6_46 e
example : tests check_4be96bf117c6_46 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十九条（节选）　水利工程建设应当依法实行项目法人责任制、招标投标制、工程监理制、合同管理制和工程质量终身责任制。
行动合法性核对
-/
def check_1ef748246169_19 : Rule := ⟨"水利工程建设", .lawful, "依法", "实行项目法人责任制、招标投标制、工程监理制、合同管理制和工程质量终身责任制"⟩
theorem rule_1ef748246169_19 (e : Evidence) :
    review check_1ef748246169_19 e = .met ↔ fulfilled check_1ef748246169_19 e :=
  met_iff check_1ef748246169_19 e
example : tests check_1ef748246169_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第四十二条（节选）　用水单位和个人应当按照规定交纳水费；
行动与明示依据核对
-/
def check_1ef748246169_42 : Rule := ⟨"用水单位和个人", .reference, "按照规定", "交纳水费"⟩
theorem rule_1ef748246169_42 (e : Evidence) :
    review check_1ef748246169_42 e = .met ↔ fulfilled check_1ef748246169_42 e :=
  met_iff check_1ef748246169_42 e
example : tests check_1ef748246169_42 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第十五条（节选）　教育主管部门、学校应当充分运用多种形式广泛开展水资源保护、节约用水知识的宣传教育。
办理程度核对
-/
def check_f870708159c4_15 : Rule := ⟨"教育主管部门、学校", .quality, "充分", "运用多种形式广泛开展水资源保护、节约用水知识的宣传教育"⟩
theorem rule_f870708159c4_15 (e : Evidence) :
    review check_f870708159c4_15 e = .met ↔ fulfilled check_f870708159c4_15 e :=
  met_iff check_f870708159c4_15 e
example : tests check_f870708159c4_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十一条（节选）　水资源配置应当优先保证生活用水，
行动优先性核对
-/
def check_f870708159c4_31 : Rule := ⟨"水资源配置", .priority, "优先", "保证生活用水"⟩
theorem rule_f870708159c4_31 (e : Evidence) :
    review check_f870708159c4_31 e = .met ↔ fulfilled check_f870708159c4_31 e :=
  met_iff check_f870708159c4_31 e
example : tests check_f870708159c4_31 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第十一条（节选）　因水路运输、水路运输服务单位或个人的过错，给当事人造成经济损失的，应当依法承担赔偿责任。
行动合法性核对
-/
def check_5395ba9b949f_11 : Rule := ⟨"因水路运输、水路运输服务单位或个人的过错，给当事人造成经济损失的，", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_5395ba9b949f_11 (e : Evidence) :
    review check_5395ba9b949f_11 e = .met ↔ fulfilled check_5395ba9b949f_11 e :=
  met_iff check_5395ba9b949f_11 e
example : tests check_5395ba9b949f_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第六条（节选）　律师事务所、基层法律服务所和公证机构、司法鉴定机构等法律服务机构应当积极履行法律援助义务，
办理程度核对
-/
def check_7debec27dd99_6 : Rule := ⟨"律师事务所、基层法律服务所和公证机构、司法鉴定机构等法律服务机构", .quality, "积极", "履行法律援助义务"⟩
theorem rule_7debec27dd99_6 (e : Evidence) :
    review check_7debec27dd99_6 e = .met ↔ fulfilled check_7debec27dd99_6 e :=
  met_iff check_7debec27dd99_6 e
example : tests check_7debec27dd99_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三十一条（节选）　泸沽湖应当严格落实耕地保护制度，
办理程度核对
-/
def check_1c156a77d699_31 : Rule := ⟨"泸沽湖", .quality, "严格", "落实耕地保护制度"⟩
theorem rule_1c156a77d699_31 (e : Evidence) :
    review check_1c156a77d699_31 e = .met ↔ fulfilled check_1c156a77d699_31 e :=
  met_iff check_1c156a77d699_31 e
example : tests check_1c156a77d699_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十四条（节选）　县、镇人民政府应当合理利用泸沽湖自然风光、自然遗产、人文景观、优秀传统文化，
办理程度核对
-/
def check_1c156a77d699_44 : Rule := ⟨"县、镇人民政府", .quality, "合理", "利用泸沽湖自然风光、自然遗产、人文景观、优秀传统文化"⟩
theorem rule_1c156a77d699_44 (e : Evidence) :
    review check_1c156a77d699_44 e = .met ↔ fulfilled check_1c156a77d699_44 e :=
  met_iff check_1c156a77d699_44 e
example : tests check_1c156a77d699_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第二十六条（节选）　有适宜测绘成果的，应当充分利用已有的测绘成果，
办理程度核对
-/
def check_1e26ca2df728_26 : Rule := ⟨"有适宜测绘成果的，", .quality, "充分", "利用已有的测绘成果"⟩
theorem rule_1e26ca2df728_26 (e : Evidence) :
    review check_1e26ca2df728_26 e = .met ↔ fulfilled check_1e26ca2df728_26 e :=
  met_iff check_1e26ca2df728_26 e
example : tests check_1e26ca2df728_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第十六条（节选）　安全控制区域内的建设项目投资人、所有人、管理人、使用人应当按照许可确定的条件进行项目建设、管理、使用，
行动与明示依据核对
-/
def check_728a3ac85c09_16 : Rule := ⟨"安全控制区域内的建设项目投资人、所有人、管理人、使用人", .reference, "按照许可确定的条件", "进行项目建设、管理、使用"⟩
theorem rule_728a3ac85c09_16 (e : Evidence) :
    review check_728a3ac85c09_16 e = .met ↔ fulfilled check_728a3ac85c09_16 e :=
  met_iff check_728a3ac85c09_16 e
example : tests check_728a3ac85c09_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第二十五条（节选）　县级以上地方人民政府水行政主管部门在制定水资源开发、利用规划和调度水资源时，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_885e8e373a45_25 : Rule := ⟨"县级以上地方人民政府水行政主管部门在制定水资源开发、利用规划和调度水资源时，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_885e8e373a45_25 (e : Evidence) :
    review check_885e8e373a45_25 e = .met ↔ fulfilled check_885e8e373a45_25 e :=
  met_iff check_885e8e373a45_25 e
example : tests check_885e8e373a45_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第九条（节选）　县级以上烟草专卖行政主管部门应当规范管理未列入名晾晒烟名录的其他晾晒烟的销售流通。
办理程度核对
-/
def check_faf0861f09f6_9 : Rule := ⟨"县级以上烟草专卖行政主管部门", .quality, "规范", "管理未列入名晾晒烟名录的其他晾晒烟的销售流通"⟩
theorem rule_faf0861f09f6_9 (e : Evidence) :
    review check_faf0861f09f6_9 e = .met ↔ fulfilled check_faf0861f09f6_9 e :=
  met_iff check_faf0861f09f6_9 e
example : tests check_faf0861f09f6_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第三十四条（节选）　公共厕所应当按照规定配备无障碍设施，
行动与明示依据核对
-/
def check_8e0aa98900ac_34 : Rule := ⟨"公共厕所", .reference, "按照规定", "配备无障碍设施"⟩
theorem rule_8e0aa98900ac_34 (e : Evidence) :
    review check_8e0aa98900ac_34 e = .met ↔ fulfilled check_8e0aa98900ac_34 e :=
  met_iff check_8e0aa98900ac_34 e
example : tests check_8e0aa98900ac_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八条（节选）　对于物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人以及相关人员应当依法予以配合。
行动合法性核对
-/
def check_c3961b007c34_8 : Rule := ⟨"对于物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人以及相关人员", .lawful, "依法", "予以配合"⟩
theorem rule_c3961b007c34_8 (e : Evidence) :
    review check_c3961b007c34_8 e = .met ↔ fulfilled check_c3961b007c34_8 e :=
  met_iff check_c3961b007c34_8 e
example : tests check_c3961b007c34_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十六条（节选）　新建物业应当按照有关标准配置机动车、非机动车专用停放车位（库），
行动与明示依据核对
-/
def check_c3961b007c34_16 : Rule := ⟨"新建物业", .reference, "按照有关标准", "配置机动车、非机动车专用停放车位（库）"⟩
theorem rule_c3961b007c34_16 (e : Evidence) :
    review check_c3961b007c34_16 e = .met ↔ fulfilled check_c3961b007c34_16 e :=
  met_iff check_c3961b007c34_16 e
example : tests check_c3961b007c34_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第十五条（节选）　省人民政府组织制定经济、技术政策，应当充分考虑对环境的影响，
办理程度核对
-/
def check_e344322d1fe5_15 : Rule := ⟨"省人民政府组织制定经济、技术政策，", .quality, "充分", "考虑对环境的影响"⟩
theorem rule_e344322d1fe5_15 (e : Evidence) :
    review check_e344322d1fe5_15 e = .met ↔ fulfilled check_e344322d1fe5_15 e :=
  met_iff check_e344322d1fe5_15 e
example : tests check_e344322d1fe5_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第三十一条（节选）　地方各级人民政府应当依法保护、规划、建设、利用、管理各类重要生态用地，
行动合法性核对
-/
def check_e344322d1fe5_31 : Rule := ⟨"地方各级人民政府", .lawful, "依法", "保护、规划、建设、利用、管理各类重要生态用地"⟩
theorem rule_e344322d1fe5_31 (e : Evidence) :
    review check_e344322d1fe5_31 e = .met ↔ fulfilled check_e344322d1fe5_31 e :=
  met_iff check_e344322d1fe5_31 e
example : tests check_e344322d1fe5_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第十一条（节选）　现代农业园区的建设和经营应当严格执行现代农业园区相关规划。
办理程度核对
-/
def check_2bb447e90871_11 : Rule := ⟨"现代农业园区的建设和经营", .quality, "严格", "执行现代农业园区相关规划"⟩
theorem rule_2bb447e90871_11 (e : Evidence) :
    review check_2bb447e90871_11 e = .met ↔ fulfilled check_2bb447e90871_11 e :=
  met_iff check_2bb447e90871_11 e
example : tests check_2bb447e90871_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第十五条（节选）　现代农业园区内经营主体应当依法依规开展园区建设和经营活动。
行动合法性核对
-/
def check_2bb447e90871_15 : Rule := ⟨"现代农业园区内经营主体", .lawful, "依法依规", "开展园区建设和经营活动"⟩
theorem rule_2bb447e90871_15 (e : Evidence) :
    review check_2bb447e90871_15 e = .met ↔ fulfilled check_2bb447e90871_15 e :=
  met_iff check_2bb447e90871_15 e
example : tests check_2bb447e90871_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第六条（节选）　县级以上地方各级人民政府及其有关部门在政策制定、规划编制、执法监管中应当严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单管控要求，
办理程度核对
-/
def check_138321ee86d2_6 : Rule := ⟨"县级以上地方各级人民政府及其有关部门在政策制定、规划编制、执法监管中", .quality, "严格", "落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单管控要求"⟩
theorem rule_138321ee86d2_6 (e : Evidence) :
    review check_138321ee86d2_6 e = .met ↔ fulfilled check_138321ee86d2_6 e :=
  met_iff check_138321ee86d2_6 e
example : tests check_138321ee86d2_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第五条（节选）　开采矿产资源必须依法缴纳资源税和资源补偿费。
行动合法性核对
-/
def check_0f49f4e0d995_5 : Rule := ⟨"开采矿产资源", .lawful, "依法", "缴纳资源税和资源补偿费"⟩
theorem rule_0f49f4e0d995_5 (e : Evidence) :
    review check_0f49f4e0d995_5 e = .met ↔ fulfilled check_0f49f4e0d995_5 e :=
  met_iff check_0f49f4e0d995_5 e
example : tests check_0f49f4e0d995_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二十七条（节选）　科普场馆应当充分发挥科普教育功能，
办理程度核对
-/
def check_25cf2ed37aa3_27 : Rule := ⟨"科普场馆", .quality, "充分", "发挥科普教育功能"⟩
theorem rule_25cf2ed37aa3_27 (e : Evidence) :
    review check_25cf2ed37aa3_27 e = .met ↔ fulfilled check_25cf2ed37aa3_27 e :=
  met_iff check_25cf2ed37aa3_27 e
example : tests check_25cf2ed37aa3_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第五条（节选）　地方人民政府及其有关部门、负责纠纷多元化解指导工作的机构、人民法院、人民检察院、人民团体、基层群众性自治组织以及其他社会组织，应当按照职责分工建立健全纠纷风险预防、排查分析、依法处理等机制；
行动与明示依据核对
-/
def check_626c251a338b_5 : Rule := ⟨"地方人民政府及其有关部门、负责纠纷多元化解指导工作的机构、人民法院、人民检察院、人民团体、基层群众性自治组织以及其他社会组织，", .reference, "按照职责分工", "建立健全纠纷风险预防、排查分析、依法处理等机制"⟩
theorem rule_626c251a338b_5 (e : Evidence) :
    review check_626c251a338b_5 e = .met ↔ fulfilled check_626c251a338b_5 e :=
  met_iff check_626c251a338b_5 e
example : tests check_626c251a338b_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第十四条（节选）　教育、民政、人力资源社会保障、自然资源、生态环境、住房城乡建设、农业农村、卫生健康、市场监督管理、交通运输、财政、文化旅游、发展和改革等行政主管部门，应当依法开展行政调解、行政裁决和行政复议工作，
行动合法性核对
-/
def check_626c251a338b_14 : Rule := ⟨"教育、民政、人力资源社会保障、自然资源、生态环境、住房城乡建设、农业农村、卫生健康、市场监督管理、交通运输、财政、文化旅游、发展和改革等行政主管部门，", .lawful, "依法", "开展行政调解、行政裁决和行政复议工作"⟩
theorem rule_626c251a338b_14 (e : Evidence) :
    review check_626c251a338b_14 e = .met ↔ fulfilled check_626c251a338b_14 e :=
  met_iff check_626c251a338b_14 e
example : tests check_626c251a338b_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第四十条（节选）　法律援助机构对符合法律援助条件的当事人，应当依法提供法律援助。
行动合法性核对
-/
def check_626c251a338b_40 : Rule := ⟨"法律援助机构对符合法律援助条件的当事人，", .lawful, "依法", "提供法律援助"⟩
theorem rule_626c251a338b_40 (e : Evidence) :
    review check_626c251a338b_40 e = .met ↔ fulfilled check_626c251a338b_40 e :=
  met_iff check_626c251a338b_40 e
example : tests check_626c251a338b_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十七条（节选）　县级以上地方红十字会应当依法建立健全信息公开制度，
行动合法性核对
-/
def check_1228c84fcc44_37 : Rule := ⟨"县级以上地方红十字会", .lawful, "依法", "建立健全信息公开制度"⟩
theorem rule_1228c84fcc44_37 (e : Evidence) :
    review check_1228c84fcc44_37 e = .met ↔ fulfilled check_1228c84fcc44_37 e :=
  met_iff check_1228c84fcc44_37 e
example : tests check_1228c84fcc44_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十八条（节选）　对经济困难的高龄、失能等老年人，地方各级人民政府应当逐步给予养老服务补贴。
办理程度核对
-/
def check_8a406e4094cf_28 : Rule := ⟨"对经济困难的高龄、失能等老年人，地方各级人民政府", .quality, "逐步", "给予养老服务补贴"⟩
theorem rule_8a406e4094cf_28 (e : Evidence) :
    review check_8a406e4094cf_28 e = .met ↔ fulfilled check_8a406e4094cf_28 e :=
  met_iff check_8a406e4094cf_28 e
example : tests check_8a406e4094cf_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第十一条（节选）　会计师事务所、资产评估机构、税务师事务所、代理记账机构等中介机构应当依法依规开展审计鉴证、资产评估、税收服务、会计服务等活动；
行动合法性核对
-/
def check_5fe52c96f18d_11 : Rule := ⟨"会计师事务所、资产评估机构、税务师事务所、代理记账机构等中介机构", .lawful, "依法依规", "开展审计鉴证、资产评估、税收服务、会计服务等活动"⟩
theorem rule_5fe52c96f18d_11 (e : Evidence) :
    review check_5fe52c96f18d_11 e = .met ↔ fulfilled check_5fe52c96f18d_11 e :=
  met_iff check_5fe52c96f18d_11 e
example : tests check_5fe52c96f18d_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第十四条（节选）　赤水河流域县级以上地方人民政府及其有关部门编制有关规划应当严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等要求。
办理程度核对
-/
def check_f328f43bb027_14 : Rule := ⟨"赤水河流域县级以上地方人民政府及其有关部门编制有关规划", .quality, "严格", "落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等要求"⟩
theorem rule_f328f43bb027_14 (e : Evidence) :
    review check_f328f43bb027_14 e = .met ↔ fulfilled check_f328f43bb027_14 e :=
  met_iff check_f328f43bb027_14 e
example : tests check_f328f43bb027_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第四十一条（节选）　污水、垃圾处理设施服务范围内的单位和个人，应当按照规定缴纳污水处理费和垃圾处理费。
行动与明示依据核对
-/
def check_f328f43bb027_41 : Rule := ⟨"污水、垃圾处理设施服务范围内的单位和个人，", .reference, "按照规定", "缴纳污水处理费和垃圾处理费"⟩
theorem rule_f328f43bb027_41 (e : Evidence) :
    review check_f328f43bb027_41 e = .met ↔ fulfilled check_f328f43bb027_41 e :=
  met_iff check_f328f43bb027_41 e
example : tests check_f328f43bb027_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第五十七条（节选）　赤水河流域县级以上地方人民政府及其有关部门在编制涉及赤水河流域的相关规划时，应当严格落实国家有关规划和管控要求，
办理程度核对
-/
def check_f328f43bb027_57 : Rule := ⟨"赤水河流域县级以上地方人民政府及其有关部门在编制涉及赤水河流域的相关规划时，", .quality, "严格", "落实国家有关规划和管控要求"⟩
theorem rule_f328f43bb027_57 (e : Evidence) :
    review check_f328f43bb027_57 e = .met ↔ fulfilled check_f328f43bb027_57 e :=
  met_iff check_f328f43bb027_57 e
example : tests check_f328f43bb027_57 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三十九条（节选）　县级以上地方各级人民政府及其有关部门应当依法保护通用航空企业的生产经营权，
行动合法性核对
-/
def check_1cce285f864f_39 : Rule := ⟨"县级以上地方各级人民政府及其有关部门", .lawful, "依法", "保护通用航空企业的生产经营权"⟩
theorem rule_1cce285f864f_39 (e : Evidence) :
    review check_1cce285f864f_39 e = .met ↔ fulfilled check_1cce285f864f_39 e :=
  met_iff check_1cce285f864f_39 e
example : tests check_1cce285f864f_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十条（节选）　对提供邮政普遍服务的邮政企业交运的邮件，铁路、公路、水路、航空等运输企业应当优先安排运输，
行动优先性核对
-/
def check_128215ca4c03_30 : Rule := ⟨"对提供邮政普遍服务的邮政企业交运的邮件，铁路、公路、水路、航空等运输企业", .priority, "优先", "安排运输"⟩
theorem rule_128215ca4c03_30 (e : Evidence) :
    review check_128215ca4c03_30 e = .met ↔ fulfilled check_128215ca4c03_30 e :=
  met_iff check_128215ca4c03_30 e
example : tests check_128215ca4c03_30 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第四十条（节选）　邮政管理部门应当依法对在本行政区域内从事邮政业务、快递业务的企业进行监督检查，
行动合法性核对
-/
def check_128215ca4c03_40 : Rule := ⟨"邮政管理部门", .lawful, "依法", "对在本行政区域内从事邮政业务、快递业务的企业进行监督检查"⟩
theorem rule_128215ca4c03_40 (e : Evidence) :
    review check_128215ca4c03_40 e = .met ↔ fulfilled check_128215ca4c03_40 e :=
  met_iff check_128215ca4c03_40 e
example : tests check_128215ca4c03_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十二条（节选）　省都江堰水利工程管理单位应当根据用水户所报的用水计划编制年度供水计划，
行动与明示依据核对
-/
def check_5cd03b01ac95_32 : Rule := ⟨"省都江堰水利工程管理单位", .reference, "根据用水户所报的用水计划", "编制年度供水计划"⟩
theorem rule_5cd03b01ac95_32 (e : Evidence) :
    review check_5cd03b01ac95_32 e = .met ↔ fulfilled check_5cd03b01ac95_32 e :=
  met_iff check_5cd03b01ac95_32 e
example : tests check_5cd03b01ac95_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十九条（节选）　超计划用水，应当按规定缴纳加价水费。
行动与明示依据核对
-/
def check_5cd03b01ac95_39 : Rule := ⟨"超计划用水，", .reference, "按规定", "缴纳加价水费"⟩
theorem rule_5cd03b01ac95_39 (e : Evidence) :
    review check_5cd03b01ac95_39 e = .met ↔ fulfilled check_5cd03b01ac95_39 e :=
  met_iff check_5cd03b01ac95_39 e
example : tests check_5cd03b01ac95_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第十条（节选）　酒类生产经营应当严格执行法律、法规相关规定和酒类食品安全国家标准，
办理程度核对
-/
def check_c970b2b2d406_10 : Rule := ⟨"酒类生产经营", .quality, "严格", "执行法律、法规相关规定和酒类食品安全国家标准"⟩
theorem rule_c970b2b2d406_10 (e : Evidence) :
    review check_c970b2b2d406_10 e = .met ↔ fulfilled check_c970b2b2d406_10 e :=
  met_iff check_c970b2b2d406_10 e
example : tests check_c970b2b2d406_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第二十五条（节选）　获准使用酒类地理标志产品专用标志资格的酒类生产企业应当按照地理标志产品的标准组织生产，
行动与明示依据核对
-/
def check_c970b2b2d406_25 : Rule := ⟨"获准使用酒类地理标志产品专用标志资格的酒类生产企业", .reference, "按照地理标志产品的标准", "组织生产"⟩
theorem rule_c970b2b2d406_25 (e : Evidence) :
    review check_c970b2b2d406_25 e = .met ↔ fulfilled check_c970b2b2d406_25 e :=
  met_iff check_c970b2b2d406_25 e
example : tests check_c970b2b2d406_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第九条（节选）　县级以上地方人民政府野生植物保护主管部门在国家重点保护野生植物物种和地方重点保护野生植物物种的天然集中分布区域，应当依法建立自然保护地；
行动合法性核对
-/
def check_8672e15a2269_9 : Rule := ⟨"县级以上地方人民政府野生植物保护主管部门在国家重点保护野生植物物种和地方重点保护野生植物物种的天然集中分布区域，", .lawful, "依法", "建立自然保护地"⟩
theorem rule_8672e15a2269_9 (e : Evidence) :
    review check_8672e15a2269_9 e = .met ↔ fulfilled check_8672e15a2269_9 e :=
  met_iff check_8672e15a2269_9 e
example : tests check_8672e15a2269_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第十七条（节选）　铁路线路安全保护区范围应当依法纳入地方国土空间规划。
行动合法性核对
-/
def check_48c372b2187b_17 : Rule := ⟨"铁路线路安全保护区范围", .lawful, "依法", "纳入地方国土空间规划"⟩
theorem rule_48c372b2187b_17 (e : Evidence) :
    review check_48c372b2187b_17 e = .met ↔ fulfilled check_48c372b2187b_17 e :=
  met_iff check_48c372b2187b_17 e
example : tests check_48c372b2187b_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第六条（节选）　机关、团体、企业、事业等单位（以下简称单位）应当全面落实主体责任，
办理程度核对
-/
def check_56826fc4c561_6 : Rule := ⟨"机关、团体、企业、事业等单位（以下简称单位）", .quality, "全面", "落实主体责任"⟩
theorem rule_56826fc4c561_6 (e : Evidence) :
    review check_56826fc4c561_6 e = .met ↔ fulfilled check_56826fc4c561_6 e :=
  met_iff check_56826fc4c561_6 e
example : tests check_56826fc4c561_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第三十一条（节选）　学校、医院等人员密集场所的建设工程，应当按照高于当地房屋建筑的抗震设防要求进行设计和施工。
行动与明示依据核对
-/
def check_e6dde9287e30_31 : Rule := ⟨"学校、医院等人员密集场所的建设工程，", .reference, "按照高于当地房屋建筑的抗震设防要求", "进行设计和施工"⟩
theorem rule_e6dde9287e30_31 (e : Evidence) :
    review check_e6dde9287e30_31 e = .met ↔ fulfilled check_e6dde9287e30_31 e :=
  met_iff check_e6dde9287e30_31 e
example : tests check_e6dde9287e30_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十二条（节选）　风景名胜区经批准设立后应当依法编制风景名胜区规划。
行动合法性核对
-/
def check_176ca4b79cef_12 : Rule := ⟨"风景名胜区经批准设立后", .lawful, "依法", "编制风景名胜区规划"⟩
theorem rule_176ca4b79cef_12 (e : Evidence) :
    review check_176ca4b79cef_12 e = .met ↔ fulfilled check_176ca4b79cef_12 e :=
  met_iff check_176ca4b79cef_12 e
example : tests check_176ca4b79cef_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第二十七条（节选）　风景名胜区内的河溪、湖泊应当按风景名胜区规划要求进行保护、整修，
行动与明示依据核对
-/
def check_176ca4b79cef_27 : Rule := ⟨"风景名胜区内的河溪、湖泊", .reference, "按风景名胜区规划要求", "进行保护、整修"⟩
theorem rule_176ca4b79cef_27 (e : Evidence) :
    review check_176ca4b79cef_27 e = .met ↔ fulfilled check_176ca4b79cef_27 e :=
  met_iff check_176ca4b79cef_27 e
example : tests check_176ca4b79cef_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十五条（节选）　高速公路建设应当严格执行批准工期。
办理程度核对
-/
def check_e5669cdbddaf_15 : Rule := ⟨"高速公路建设", .quality, "严格", "执行批准工期"⟩
theorem rule_e5669cdbddaf_15 (e : Evidence) :
    review check_e5669cdbddaf_15 e = .met ↔ fulfilled check_e5669cdbddaf_15 e :=
  met_iff check_e5669cdbddaf_15 e
example : tests check_e5669cdbddaf_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十二条（节选）　三江新区规划建设应当严格保护耕地和永久基本农田，
办理程度核对
-/
def check_0f9fd624a703_12 : Rule := ⟨"三江新区规划建设", .quality, "严格", "保护耕地和永久基本农田"⟩
theorem rule_0f9fd624a703_12 (e : Evidence) :
    review check_0f9fd624a703_12 e = .met ↔ fulfilled check_0f9fd624a703_12 e :=
  met_iff check_0f9fd624a703_12 e
example : tests check_0f9fd624a703_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十九条（节选）　三江新区应当全面实施乡村振兴战略，
办理程度核对
-/
def check_0f9fd624a703_29 : Rule := ⟨"三江新区", .quality, "全面", "实施乡村振兴战略"⟩
theorem rule_0f9fd624a703_29 (e : Evidence) :
    review check_0f9fd624a703_29 e = .met ↔ fulfilled check_0f9fd624a703_29 e :=
  met_iff check_0f9fd624a703_29 e
example : tests check_0f9fd624a703_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三十条（节选）　三江新区应当依法制定支持产业发展的政策措施，
行动合法性核对
-/
def check_0f9fd624a703_30 : Rule := ⟨"三江新区", .lawful, "依法", "制定支持产业发展的政策措施"⟩
theorem rule_0f9fd624a703_30 (e : Evidence) :
    review check_0f9fd624a703_30 e = .met ↔ fulfilled check_0f9fd624a703_30 e :=
  met_iff check_0f9fd624a703_30 e
example : tests check_0f9fd624a703_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五条（节选）　东部新区应当充分发挥位于成渝主轴的区位优势和区域辐射带动作用，
办理程度核对
-/
def check_422eb1c415b2_5 : Rule := ⟨"东部新区", .quality, "充分", "发挥位于成渝主轴的区位优势和区域辐射带动作用"⟩
theorem rule_422eb1c415b2_5 (e : Evidence) :
    review check_422eb1c415b2_5 e = .met ↔ fulfilled check_422eb1c415b2_5 e :=
  met_iff check_422eb1c415b2_5 e
example : tests check_422eb1c415b2_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十条（节选）　东部新区应当全面实施乡村振兴战略，
办理程度核对
-/
def check_422eb1c415b2_20 : Rule := ⟨"东部新区", .quality, "全面", "实施乡村振兴战略"⟩
theorem rule_422eb1c415b2_20 (e : Evidence) :
    review check_422eb1c415b2_20 e = .met ↔ fulfilled check_422eb1c415b2_20 e :=
  met_iff check_422eb1c415b2_20 e
example : tests check_422eb1c415b2_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
