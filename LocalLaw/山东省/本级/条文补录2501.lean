import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第九条（节选）　县级以上人民政府制定自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件应急预案和采取应急处置措施，应当充分考虑辖区内乡镇人民政府的实际需要和应对能力，
办理程度核对
-/
def check_4b1bbe0b176b_9 : Rule := ⟨"县级以上人民政府制定自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件应急预案和采取应急处置措施，", .quality, "充分", "考虑辖区内乡镇人民政府的实际需要和应对能力"⟩
theorem rule_4b1bbe0b176b_9 (e : Evidence) :
    review check_4b1bbe0b176b_9 e = .met ↔ fulfilled check_4b1bbe0b176b_9 e :=
  met_iff check_4b1bbe0b176b_9 e
example : tests check_4b1bbe0b176b_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第二十七条（节选）　人才引进与流动应当充分发挥市场在人才资源配置中的决定性作用，
办理程度核对
-/
def check_1322f8e03c76_27 : Rule := ⟨"人才引进与流动", .quality, "充分", "发挥市场在人才资源配置中的决定性作用"⟩
theorem rule_1322f8e03c76_27 (e : Evidence) :
    review check_1322f8e03c76_27 e = .met ↔ fulfilled check_1322f8e03c76_27 e :=
  met_iff check_1322f8e03c76_27 e
example : tests check_1322f8e03c76_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第二十二条（节选）　常务委员会组成人员在外事活动中，应当严格遵守外事纪律，
办理程度核对
-/
def check_5938445851bf_22 : Rule := ⟨"常务委员会组成人员在外事活动中，", .quality, "严格", "遵守外事纪律"⟩
theorem rule_5938445851bf_22 (e : Evidence) :
    review check_5938445851bf_22 e = .met ↔ fulfilled check_5938445851bf_22 e :=
  met_iff check_5938445851bf_22 e
example : tests check_5938445851bf_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十三条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_54d1c01650ec_23 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_54d1c01650ec_23 (e : Evidence) :
    review check_54d1c01650ec_23 e = .met ↔ fulfilled check_54d1c01650ec_23 e :=
  met_iff check_54d1c01650ec_23 e
example : tests check_54d1c01650ec_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第二十条（节选）　从事检验检测、认证等活动的社会中介机构以及法律、法规授权的具有管理公共事务职能的组织，应当依法开展活动，
行动合法性核对
-/
def check_369c706ad985_20 : Rule := ⟨"从事检验检测、认证等活动的社会中介机构以及法律、法规授权的具有管理公共事务职能的组织，", .lawful, "依法", "开展活动"⟩
theorem rule_369c706ad985_20 (e : Evidence) :
    review check_369c706ad985_20 e = .met ↔ fulfilled check_369c706ad985_20 e :=
  met_iff check_369c706ad985_20 e
example : tests check_369c706ad985_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第六条（节选）　对保护公路做出突出贡献的单位和个人，县级以上人民政府应当按照规定给予表彰奖励。
行动与明示依据核对
-/
def check_2dc39b38b2df_6 : Rule := ⟨"对保护公路做出突出贡献的单位和个人，县级以上人民政府", .reference, "按照规定", "给予表彰奖励"⟩
theorem rule_2dc39b38b2df_6 (e : Evidence) :
    review check_2dc39b38b2df_6 e = .met ↔ fulfilled check_2dc39b38b2df_6 e :=
  met_iff check_2dc39b38b2df_6 e
example : tests check_2dc39b38b2df_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第十三条（节选）　农业机械销售者必须严格执行进货检查验收制度。
办理程度核对
-/
def check_cac238dd912a_13 : Rule := ⟨"农业机械销售者", .quality, "严格", "执行进货检查验收制度"⟩
theorem rule_cac238dd912a_13 (e : Evidence) :
    review check_cac238dd912a_13 e = .met ↔ fulfilled check_cac238dd912a_13 e :=
  met_iff check_cac238dd912a_13 e
example : tests check_cac238dd912a_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第十六条（节选）　市场监督管理部门应当依法加强对旧农业机械交易的监督管理，
行动合法性核对
-/
def check_cac238dd912a_16 : Rule := ⟨"市场监督管理部门", .lawful, "依法", "加强对旧农业机械交易的监督管理"⟩
theorem rule_cac238dd912a_16 (e : Evidence) :
    review check_cac238dd912a_16 e = .met ↔ fulfilled check_cac238dd912a_16 e :=
  met_iff check_cac238dd912a_16 e
example : tests check_cac238dd912a_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第三条（节选）　农村供水应当优先保障生活用水，
行动优先性核对
-/
def check_dc4831d2befc_3 : Rule := ⟨"农村供水", .priority, "优先", "保障生活用水"⟩
theorem rule_dc4831d2befc_3 (e : Evidence) :
    review check_dc4831d2befc_3 e = .met ↔ fulfilled check_dc4831d2befc_3 e :=
  met_iff check_dc4831d2befc_3 e
example : tests check_dc4831d2befc_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第四十条（节选）　县级以上人民政府水行政、生态环境、卫生健康等部门，应当按照各自职责对农村供水相关工作进行监督检查，
行动与明示依据核对
-/
def check_dc4831d2befc_40 : Rule := ⟨"县级以上人民政府水行政、生态环境、卫生健康等部门，", .reference, "按照各自职责", "对农村供水相关工作进行监督检查"⟩
theorem rule_dc4831d2befc_40 (e : Evidence) :
    review check_dc4831d2befc_40 e = .met ↔ fulfilled check_dc4831d2befc_40 e :=
  met_iff check_dc4831d2befc_40 e
example : tests check_dc4831d2befc_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第四十一条（节选）　接到举报的县级以上人民政府及其有关部门应当依法进行处理。
行动合法性核对
-/
def check_dc4831d2befc_41 : Rule := ⟨"接到举报的县级以上人民政府及其有关部门", .lawful, "依法", "进行处理"⟩
theorem rule_dc4831d2befc_41 (e : Evidence) :
    review check_dc4831d2befc_41 e = .met ↔ fulfilled check_dc4831d2befc_41 e :=
  met_iff check_dc4831d2befc_41 e
example : tests check_dc4831d2befc_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第十六条（节选）　农村公路建设项目的勘察、设计、施工和监理，符合法定招标条件的，应当依法进行招标。
行动合法性核对
-/
def check_c8ff79c0c7bf_16 : Rule := ⟨"农村公路建设项目的勘察、设计、施工和监理，符合法定招标条件的，", .lawful, "依法", "进行招标"⟩
theorem rule_c8ff79c0c7bf_16 (e : Evidence) :
    review check_c8ff79c0c7bf_16 e = .met ↔ fulfilled check_c8ff79c0c7bf_16 e :=
  met_iff check_c8ff79c0c7bf_16 e
example : tests check_c8ff79c0c7bf_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第八条（节选）　农村集体资产应当依法进行登记。
行动合法性核对
-/
def check_d4b877a29718_8 : Rule := ⟨"农村集体资产", .lawful, "依法", "进行登记"⟩
theorem rule_d4b877a29718_8 (e : Evidence) :
    review check_d4b877a29718_8 e = .met ↔ fulfilled check_d4b877a29718_8 e :=
  met_iff check_d4b877a29718_8 e
example : tests check_d4b877a29718_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第十二条（节选）　农村集体资产所有者与经营者之间应当依法签订合同，
行动合法性核对
-/
def check_d4b877a29718_12 : Rule := ⟨"农村集体资产所有者与经营者之间", .lawful, "依法", "签订合同"⟩
theorem rule_d4b877a29718_12 (e : Evidence) :
    review check_d4b877a29718_12 e = .met ↔ fulfilled check_d4b877a29718_12 e :=
  met_iff check_d4b877a29718_12 e
example : tests check_d4b877a29718_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第三十六条（节选）　供销合作社应当充分利用人才、网络、设施等条件，
办理程度核对
-/
def check_902dd3cdc014_36 : Rule := ⟨"供销合作社", .quality, "充分", "利用人才、网络、设施等条件"⟩
theorem rule_902dd3cdc014_36 (e : Evidence) :
    review check_902dd3cdc014_36 e = .met ↔ fulfilled check_902dd3cdc014_36 e :=
  met_iff check_902dd3cdc014_36 e
example : tests check_902dd3cdc014_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十七条（节选）　农民专业合作社兴办农产品加工业需要建设用地的，自然资源主管部门应当优先安排建设用地计划，
行动优先性核对
-/
def check_902dd3cdc014_47 : Rule := ⟨"农民专业合作社兴办农产品加工业需要建设用地的，自然资源主管部门", .priority, "优先", "安排建设用地计划"⟩
theorem rule_902dd3cdc014_47 (e : Evidence) :
    review check_902dd3cdc014_47 e = .met ↔ fulfilled check_902dd3cdc014_47 e :=
  met_iff check_902dd3cdc014_47 e
example : tests check_902dd3cdc014_47 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第四十四条（节选）　由此造成的损失，房地产开发企业应当依法承担赔偿责任。
行动合法性核对
-/
def check_7ee3cbba4920_44 : Rule := ⟨"由此造成的损失，房地产开发企业", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_7ee3cbba4920_44 (e : Evidence) :
    review check_7ee3cbba4920_44 e = .met ↔ fulfilled check_7ee3cbba4920_44 e :=
  met_iff check_7ee3cbba4920_44 e
example : tests check_7ee3cbba4920_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第四十二条（节选）　电器电子、机动车、铅蓄电池、动力电池等产品的生产者，应当依法落实生产者责任延伸制度，
行动合法性核对
-/
def check_0655d78b77ae_42 : Rule := ⟨"电器电子、机动车、铅蓄电池、动力电池等产品的生产者，", .lawful, "依法", "落实生产者责任延伸制度"⟩
theorem rule_0655d78b77ae_42 (e : Evidence) :
    review check_0655d78b77ae_42 e = .met ↔ fulfilled check_0655d78b77ae_42 e :=
  met_iff check_0655d78b77ae_42 e
example : tests check_0655d78b77ae_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第五条（节选）　国家安全机关开展国家安全技术保卫工作，应当依法行使职权，
行动合法性核对
-/
def check_68e7e3060abe_5 : Rule := ⟨"国家安全机关开展国家安全技术保卫工作，", .lawful, "依法", "行使职权"⟩
theorem rule_68e7e3060abe_5 (e : Evidence) :
    review check_68e7e3060abe_5 e = .met ↔ fulfilled check_68e7e3060abe_5 e :=
  met_iff check_68e7e3060abe_5 e
example : tests check_68e7e3060abe_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第十二条（节选）　开展国防教育，应当充分发挥培训机构、训练基地、爱国主义教育基地等多种教育机构和场所的作用。
办理程度核对
-/
def check_259f87002f4f_12 : Rule := ⟨"开展国防教育，", .quality, "充分", "发挥培训机构、训练基地、爱国主义教育基地等多种教育机构和场所的作用"⟩
theorem rule_259f87002f4f_12 (e : Evidence) :
    review check_259f87002f4f_12 e = .met ↔ fulfilled check_259f87002f4f_12 e :=
  met_iff check_259f87002f4f_12 e
example : tests check_259f87002f4f_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十五条（节选）　编制地方立法规划和年度立法计划，应当认真研究代表提出的有关议案、建议，
办理程度核对
-/
def check_0a3ad8d73c99_15 : Rule := ⟨"编制地方立法规划和年度立法计划，", .quality, "认真", "研究代表提出的有关议案、建议"⟩
theorem rule_0a3ad8d73c99_15 (e : Evidence) :
    review check_0a3ad8d73c99_15 e = .met ↔ fulfilled check_0a3ad8d73c99_15 e :=
  met_iff check_0a3ad8d73c99_15 e
example : tests check_0a3ad8d73c99_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十九条（节选）　设区的市的人民代表大会及其常务委员会制定、修改、废止地方性法规，报请省人民代表大会常务委员会批准时，应当按照规定提交报请批准地方性法规的书面报告、地方性法规文本和草案的说明、审议结果报告等有关资料。
行动与明示依据核对
-/
def check_0a3ad8d73c99_59 : Rule := ⟨"设区的市的人民代表大会及其常务委员会制定、修改、废止地方性法规，报请省人民代表大会常务委员会批准时，", .reference, "按照规定", "提交报请批准地方性法规的书面报告、地方性法规文本和草案的说明、审议结果报告等有关资料"⟩
theorem rule_0a3ad8d73c99_59 (e : Evidence) :
    review check_0a3ad8d73c99_59 e = .met ↔ fulfilled check_0a3ad8d73c99_59 e :=
  met_iff check_0a3ad8d73c99_59 e
example : tests check_0a3ad8d73c99_59 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第九条（节选）　小额贷款公司应当按照小额、分散的原则开展业务经营，
行动与明示依据核对
-/
def check_071ecaa0feff_9 : Rule := ⟨"小额贷款公司", .reference, "按照小额、分散的原则", "开展业务经营"⟩
theorem rule_071ecaa0feff_9 (e : Evidence) :
    review check_071ecaa0feff_9 e = .met ↔ fulfilled check_071ecaa0feff_9 e :=
  met_iff check_071ecaa0feff_9 e
example : tests check_071ecaa0feff_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第十七条（节选）　新建、改建、扩建大中型公共建筑、商业区和住宅区，应当按照国土空间规划的要求建设停车场。
行动与明示依据核对
-/
def check_64e2ab4459f9_17 : Rule := ⟨"新建、改建、扩建大中型公共建筑、商业区和住宅区，", .reference, "按照国土空间规划的要求", "建设停车场"⟩
theorem rule_64e2ab4459f9_17 (e : Evidence) :
    review check_64e2ab4459f9_17 e = .met ↔ fulfilled check_64e2ab4459f9_17 e :=
  met_iff check_64e2ab4459f9_17 e
example : tests check_64e2ab4459f9_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第五条（节选）　房地产开发经营必须严格执行文物保护和风景名胜区管理等法律、法规，
办理程度核对
-/
def check_3bf4cc48da8f_5 : Rule := ⟨"房地产开发经营", .quality, "严格", "执行文物保护和风景名胜区管理等法律、法规"⟩
theorem rule_3bf4cc48da8f_5 (e : Evidence) :
    review check_3bf4cc48da8f_5 e = .met ↔ fulfilled check_3bf4cc48da8f_5 e :=
  met_iff check_3bf4cc48da8f_5 e
example : tests check_3bf4cc48da8f_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十九条（节选）　各级人民政府和有关部门、人民法院、人民检察院以及新闻媒体应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_9c7edd3960be_59 : Rule := ⟨"各级人民政府和有关部门、人民法院、人民检察院以及新闻媒体", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_9c7edd3960be_59 (e : Evidence) :
    review check_9c7edd3960be_59 e = .met ↔ fulfilled check_9c7edd3960be_59 e :=
  met_iff check_9c7edd3960be_59 e
example : tests check_9c7edd3960be_59 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第十三条（节选）　建设项目应当依法进行生态环境影响评价。
行动合法性核对
-/
def check_3a96df763123_13 : Rule := ⟨"建设项目", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_3a96df763123_13 (e : Evidence) :
    review check_3a96df763123_13 e = .met ↔ fulfilled check_3a96df763123_13 e :=
  met_iff check_3a96df763123_13 e
example : tests check_3a96df763123_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十三条（节选）　建设单位应当按照县级以上人民政府自然资源主管部门提出的配套幼儿园规划设计要求进行建设。
行动与明示依据核对
-/
def check_1aa457435d95_13 : Rule := ⟨"建设单位", .reference, "按照县级以上人民政府自然资源主管部门提出的配套幼儿园规划设计要求", "进行建设"⟩
theorem rule_1aa457435d95_13 (e : Evidence) :
    review check_1aa457435d95_13 e = .met ↔ fulfilled check_1aa457435d95_13 e :=
  met_iff check_1aa457435d95_13 e
example : tests check_1aa457435d95_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第四十九条（节选）　学校和有关部门处理学生欺凌和暴力、校园性侵犯事件，应当依法保护当事人的隐私。
行动合法性核对
-/
def check_a9a199b748f7_49 : Rule := ⟨"学校和有关部门处理学生欺凌和暴力、校园性侵犯事件，", .lawful, "依法", "保护当事人的隐私"⟩
theorem rule_a9a199b748f7_49 (e : Evidence) :
    review check_a9a199b748f7_49 e = .met ↔ fulfilled check_a9a199b748f7_49 e :=
  met_iff check_a9a199b748f7_49 e
example : tests check_a9a199b748f7_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第二十一条（节选）　从业人员一百人以上的高危生产经营单位和从业人员三百人以上的其他生产经营单位，应当依法设置安全总监。
行动合法性核对
-/
def check_f2944509df6c_21 : Rule := ⟨"从业人员一百人以上的高危生产经营单位和从业人员三百人以上的其他生产经营单位，", .lawful, "依法", "设置安全总监"⟩
theorem rule_f2944509df6c_21 (e : Evidence) :
    review check_f2944509df6c_21 e = .met ↔ fulfilled check_f2944509df6c_21 e :=
  met_iff check_f2944509df6c_21 e
example : tests check_f2944509df6c_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十六条（节选）　宗教团体、宗教院校、宗教活动场所和宗教教职人员应当依法办理纳税申报，
行动合法性核对
-/
def check_7c497a7af6eb_46 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所和宗教教职人员", .lawful, "依法", "办理纳税申报"⟩
theorem rule_7c497a7af6eb_46 (e : Evidence) :
    review check_7c497a7af6eb_46 e = .met ↔ fulfilled check_7c497a7af6eb_46 e :=
  met_iff check_7c497a7af6eb_46 e
example : tests check_7c497a7af6eb_46 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十六条（节选）　对收回和退出的宅基地，应当依法办理集体土地使用权注销登记手续。
行动合法性核对
-/
def check_feb9c044a4c4_46 : Rule := ⟨"对收回和退出的宅基地，", .lawful, "依法", "办理集体土地使用权注销登记手续"⟩
theorem rule_feb9c044a4c4_46 (e : Evidence) :
    review check_feb9c044a4c4_46 e = .met ↔ fulfilled check_feb9c044a4c4_46 e :=
  met_iff check_feb9c044a4c4_46 e
example : tests check_feb9c044a4c4_46 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十九条（节选）　县级以上总工会应当积极参与劳动争议多元化解，
办理程度核对
-/
def check_b99f33e7e036_29 : Rule := ⟨"县级以上总工会", .quality, "积极", "参与劳动争议多元化解"⟩
theorem rule_b99f33e7e036_29 (e : Evidence) :
    review check_b99f33e7e036_29 e = .met ↔ fulfilled check_b99f33e7e036_29 e :=
  met_iff check_b99f33e7e036_29 e
example : tests check_b99f33e7e036_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十六条（节选）　工会经费的使用应当依法接受监督。
行动合法性核对
-/
def check_b99f33e7e036_36 : Rule := ⟨"工会经费的使用", .lawful, "依法", "接受监督"⟩
theorem rule_b99f33e7e036_36 (e : Evidence) :
    review check_b99f33e7e036_36 e = .met ↔ fulfilled check_b99f33e7e036_36 e :=
  met_iff check_b99f33e7e036_36 e
example : tests check_b99f33e7e036_36 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第七条（节选）　残疾人工作者应当依法履行职责，
行动合法性核对
-/
def check_e6aa27b1e2a6_7 : Rule := ⟨"残疾人工作者", .lawful, "依法", "履行职责"⟩
theorem rule_e6aa27b1e2a6_7 (e : Evidence) :
    review check_e6aa27b1e2a6_7 e = .met ↔ fulfilled check_e6aa27b1e2a6_7 e :=
  met_iff check_e6aa27b1e2a6_7 e
example : tests check_e6aa27b1e2a6_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第八条（节选）　在地方各级人民代表大会换届选举中，应当充分保障残疾人的选举权和被选举权。
办理程度核对
-/
def check_e6aa27b1e2a6_8 : Rule := ⟨"在地方各级人民代表大会换届选举中，", .quality, "充分", "保障残疾人的选举权和被选举权"⟩
theorem rule_e6aa27b1e2a6_8 (e : Evidence) :
    review check_e6aa27b1e2a6_8 e = .met ↔ fulfilled check_e6aa27b1e2a6_8 e :=
  met_iff check_e6aa27b1e2a6_8 e
example : tests check_e6aa27b1e2a6_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第二十七条（节选）　县级以上人民政府应当全面实施残疾儿童、少年免费义务教育，
办理程度核对
-/
def check_e6aa27b1e2a6_27 : Rule := ⟨"县级以上人民政府", .quality, "全面", "实施残疾儿童、少年免费义务教育"⟩
theorem rule_e6aa27b1e2a6_27 (e : Evidence) :
    review check_e6aa27b1e2a6_27 e = .met ↔ fulfilled check_e6aa27b1e2a6_27 e :=
  met_iff check_e6aa27b1e2a6_27 e
example : tests check_e6aa27b1e2a6_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第四条（节选）　各级劳动行政主管部门矿山安全监督机构和专职安全监督员应当依法履行矿山安全监督职责。
行动合法性核对
-/
def check_79f283f17670_4 : Rule := ⟨"各级劳动行政主管部门矿山安全监督机构和专职安全监督员", .lawful, "依法", "履行矿山安全监督职责"⟩
theorem rule_79f283f17670_4 (e : Evidence) :
    review check_79f283f17670_4 e = .met ↔ fulfilled check_79f283f17670_4 e :=
  met_iff check_79f283f17670_4 e
example : tests check_79f283f17670_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四十五条（节选）　机动车上道路行驶，必须严格遵守限速规定，
办理程度核对
-/
def check_f8d99323e4e3_45 : Rule := ⟨"机动车上道路行驶，", .quality, "严格", "遵守限速规定"⟩
theorem rule_f8d99323e4e3_45 (e : Evidence) :
    review check_f8d99323e4e3_45 e = .met ↔ fulfilled check_f8d99323e4e3_45 e :=
  met_iff check_f8d99323e4e3_45 e
example : tests check_f8d99323e4e3_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第六十四条（节选）　机动车发生交通事故造成人身伤亡、财产损失，属于该机动车一方责任的，承保机动车强制保险的保险人、承保机动车商业保险的保险人、交通事故责任人应当依法承担赔偿责任。
行动合法性核对
-/
def check_f8d99323e4e3_64 : Rule := ⟨"机动车发生交通事故造成人身伤亡、财产损失，属于该机动车一方责任的，承保机动车强制保险的保险人、承保机动车商业保险的保险人、交通事故责任人", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_f8d99323e4e3_64 (e : Evidence) :
    review check_f8d99323e4e3_64 e = .met ↔ fulfilled check_f8d99323e4e3_64 e :=
  met_iff check_f8d99323e4e3_64 e
example : tests check_f8d99323e4e3_64 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第七条（节选）　用人单位应当依法保障劳动者的合法权益，
行动合法性核对
-/
def check_b44000a27e24_7 : Rule := ⟨"用人单位", .lawful, "依法", "保障劳动者的合法权益"⟩
theorem rule_b44000a27e24_7 (e : Evidence) :
    review check_b44000a27e24_7 e = .met ↔ fulfilled check_b44000a27e24_7 e :=
  met_iff check_b44000a27e24_7 e
example : tests check_b44000a27e24_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第七条（节选）　建设工程勘察设计行业应当依法建立健全自律组织，
行动合法性核对
-/
def check_a1f0a083c243_7 : Rule := ⟨"建设工程勘察设计行业", .lawful, "依法", "建立健全自律组织"⟩
theorem rule_a1f0a083c243_7 (e : Evidence) :
    review check_a1f0a083c243_7 e = .met ↔ fulfilled check_a1f0a083c243_7 e :=
  met_iff check_a1f0a083c243_7 e
example : tests check_a1f0a083c243_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十二条（节选）　有关部门应当依法做好政策咨询、技术扶持等方面的引导和服务工作。
行动合法性核对
-/
def check_91da483a32ec_12 : Rule := ⟨"有关部门", .lawful, "依法", "做好政策咨询、技术扶持等方面的引导和服务工作"⟩
theorem rule_91da483a32ec_12 (e : Evidence) :
    review check_91da483a32ec_12 e = .met ↔ fulfilled check_91da483a32ec_12 e :=
  met_iff check_91da483a32ec_12 e
example : tests check_91da483a32ec_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第二十四条（节选）　用人单位以及归侨、侨眷应当依法参加当地的社会保险，
行动合法性核对
-/
def check_91da483a32ec_24 : Rule := ⟨"用人单位以及归侨、侨眷", .lawful, "依法", "参加当地的社会保险"⟩
theorem rule_91da483a32ec_24 (e : Evidence) :
    review check_91da483a32ec_24 e = .met ↔ fulfilled check_91da483a32ec_24 e :=
  met_iff check_91da483a32ec_24 e
example : tests check_91da483a32ec_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二十三条（节选）　高新技术产业开发区、经济开发区等园区，应当积极利用大数据、物联网等技术，
办理程度核对
-/
def check_9a5819594652_23 : Rule := ⟨"高新技术产业开发区、经济开发区等园区，", .quality, "积极", "利用大数据、物联网等技术"⟩
theorem rule_9a5819594652_23 (e : Evidence) :
    review check_9a5819594652_23 e = .met ↔ fulfilled check_9a5819594652_23 e :=
  met_iff check_9a5819594652_23 e
example : tests check_9a5819594652_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当积极开展志愿服务宣传活动，
办理程度核对
-/
def check_bc1e5508ad48_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "开展志愿服务宣传活动"⟩
theorem rule_bc1e5508ad48_8 (e : Evidence) :
    review check_bc1e5508ad48_8 e = .met ↔ fulfilled check_bc1e5508ad48_8 e :=
  met_iff check_bc1e5508ad48_8 e
example : tests check_bc1e5508ad48_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第八条（节选）　县级以上人民政府应当合理确定快递业的用地效益考核指标，
办理程度核对
-/
def check_95a1acd2776b_8 : Rule := ⟨"县级以上人民政府", .quality, "合理", "确定快递业的用地效益考核指标"⟩
theorem rule_95a1acd2776b_8 (e : Evidence) :
    review check_95a1acd2776b_8 e = .met ↔ fulfilled check_95a1acd2776b_8 e :=
  met_iff check_95a1acd2776b_8 e
example : tests check_95a1acd2776b_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十三条（节选）　合作双方应当依法签订书面协议，
行动合法性核对
-/
def check_5f75e283cdf8_23 : Rule := ⟨"合作双方", .lawful, "依法", "签订书面协议"⟩
theorem rule_5f75e283cdf8_23 (e : Evidence) :
    review check_5f75e283cdf8_23 e = .met ↔ fulfilled check_5f75e283cdf8_23 e :=
  met_iff check_5f75e283cdf8_23 e
example : tests check_5f75e283cdf8_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第五十五条（节选）　广播、电视、报刊、互联网等媒体应当积极开展慈善公益宣传，
办理程度核对
-/
def check_5f75e283cdf8_55 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .quality, "积极", "开展慈善公益宣传"⟩
theorem rule_5f75e283cdf8_55 (e : Evidence) :
    review check_5f75e283cdf8_55 e = .met ↔ fulfilled check_5f75e283cdf8_55 e :=
  met_iff check_5f75e283cdf8_55 e
example : tests check_5f75e283cdf8_55 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十九条（节选）　在文物保护单位的建设控制地带内进行建设工程，应当依法履行相关审批手续，
行动合法性核对
-/
def check_bf4fbe9dcf81_19 : Rule := ⟨"在文物保护单位的建设控制地带内进行建设工程，", .lawful, "依法", "履行相关审批手续"⟩
theorem rule_bf4fbe9dcf81_19 (e : Evidence) :
    review check_bf4fbe9dcf81_19 e = .met ↔ fulfilled check_bf4fbe9dcf81_19 e :=
  met_iff check_bf4fbe9dcf81_19 e
example : tests check_bf4fbe9dcf81_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十一条（节选）　不可移动文物的管理、使用单位和个人，应当依法履行消防安全职责；
行动合法性核对
-/
def check_bf4fbe9dcf81_21 : Rule := ⟨"不可移动文物的管理、使用单位和个人，", .lawful, "依法", "履行消防安全职责"⟩
theorem rule_bf4fbe9dcf81_21 (e : Evidence) :
    review check_bf4fbe9dcf81_21 e = .met ↔ fulfilled check_bf4fbe9dcf81_21 e :=
  met_iff check_bf4fbe9dcf81_21 e
example : tests check_bf4fbe9dcf81_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第八条（节选）　新闻媒体应当积极开展公益宣传活动，
办理程度核对
-/
def check_3fb46c567450_8 : Rule := ⟨"新闻媒体", .quality, "积极", "开展公益宣传活动"⟩
theorem rule_3fb46c567450_8 (e : Evidence) :
    review check_3fb46c567450_8 e = .met ↔ fulfilled check_3fb46c567450_8 e :=
  met_iff check_3fb46c567450_8 e
example : tests check_3fb46c567450_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第六十二条（节选）　县级以上人民政府有关部门和残疾人联合会应当依法加强残疾人康复服务信用体系建设，
行动合法性核对
-/
def check_3fb46c567450_62 : Rule := ⟨"县级以上人民政府有关部门和残疾人联合会", .lawful, "依法", "加强残疾人康复服务信用体系建设"⟩
theorem rule_3fb46c567450_62 (e : Evidence) :
    review check_3fb46c567450_62 e = .met ↔ fulfilled check_3fb46c567450_62 e :=
  met_iff check_3fb46c567450_62 e
example : tests check_3fb46c567450_62 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第十条（节选）　开展民族团结进步宣传活动应当充分运用新技术、新媒体，
办理程度核对
-/
def check_a9a5c0a9a0a5_10 : Rule := ⟨"开展民族团结进步宣传活动", .quality, "充分", "运用新技术、新媒体"⟩
theorem rule_a9a5c0a9a0a5_10 (e : Evidence) :
    review check_a9a5c0a9a0a5_10 e = .met ↔ fulfilled check_a9a5c0a9a0a5_10 e :=
  met_iff check_a9a5c0a9a0a5_10 e
example : tests check_a9a5c0a9a0a5_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第十四条（节选）　县级以上人民政府在经济社会发展过程中应当充分考虑碳源汇状况和气候承载力等生态环境要素，
办理程度核对
-/
def check_a4432ed75afa_14 : Rule := ⟨"县级以上人民政府在经济社会发展过程中", .quality, "充分", "考虑碳源汇状况和气候承载力等生态环境要素"⟩
theorem rule_a4432ed75afa_14 (e : Evidence) :
    review check_a4432ed75afa_14 e = .met ↔ fulfilled check_a4432ed75afa_14 e :=
  met_iff check_a4432ed75afa_14 e
example : tests check_a4432ed75afa_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第三条（节选）　水污染防治应当优先保护饮用水水源、保障饮用水安全，
行动优先性核对
-/
def check_8979e7549857_3 : Rule := ⟨"水污染防治", .priority, "优先", "保护饮用水水源、保障饮用水安全"⟩
theorem rule_8979e7549857_3 (e : Evidence) :
    review check_8979e7549857_3 e = .met ↔ fulfilled check_8979e7549857_3 e :=
  met_iff check_8979e7549857_3 e
example : tests check_8979e7549857_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第三十四条（节选）　水资源配置应当优先保障城乡居民生活用水，
行动优先性核对
-/
def check_c2914e3a6f34_34 : Rule := ⟨"水资源配置", .priority, "优先", "保障城乡居民生活用水"⟩
theorem rule_c2914e3a6f34_34 (e : Evidence) :
    review check_c2914e3a6f34_34 e = .met ↔ fulfilled check_c2914e3a6f34_34 e :=
  met_iff check_c2914e3a6f34_34 e
example : tests check_c2914e3a6f34_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第七条（节选）　交通运输主管部门以及海事管理机构、船舶检验机构应当严格履行管理服务职责，
办理程度核对
-/
def check_be691cf34257_7 : Rule := ⟨"交通运输主管部门以及海事管理机构、船舶检验机构", .quality, "严格", "履行管理服务职责"⟩
theorem rule_be691cf34257_7 (e : Evidence) :
    review check_be691cf34257_7 e = .met ↔ fulfilled check_be691cf34257_7 e :=
  met_iff check_be691cf34257_7 e
example : tests check_be691cf34257_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第十一条（节选）　燃气工程建设、勘察、设计、施工和监理单位，应当严格执行国家和省有关技术规范、标准和规定，
办理程度核对
-/
def check_ed4cfe40233d_11 : Rule := ⟨"燃气工程建设、勘察、设计、施工和监理单位，", .quality, "严格", "执行国家和省有关技术规范、标准和规定"⟩
theorem rule_ed4cfe40233d_11 (e : Evidence) :
    review check_ed4cfe40233d_11 e = .met ↔ fulfilled check_ed4cfe40233d_11 e :=
  met_iff check_ed4cfe40233d_11 e
example : tests check_ed4cfe40233d_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第十一条（节选）　物业服务区域内的配套建筑应当依法办理权属登记手续，
行动合法性核对
-/
def check_4a45af942e52_11 : Rule := ⟨"物业服务区域内的配套建筑", .lawful, "依法", "办理权属登记手续"⟩
theorem rule_4a45af942e52_11 (e : Evidence) :
    review check_4a45af942e52_11 e = .met ↔ fulfilled check_4a45af942e52_11 e :=
  met_iff check_4a45af942e52_11 e
example : tests check_4a45af942e52_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五十九条（节选）　物业服务人应当严格履行物业服务合同约定，
办理程度核对
-/
def check_4a45af942e52_59 : Rule := ⟨"物业服务人", .quality, "严格", "履行物业服务合同约定"⟩
theorem rule_4a45af942e52_59 (e : Evidence) :
    review check_4a45af942e52_59 e = .met ↔ fulfilled check_4a45af942e52_59 e :=
  met_iff check_4a45af942e52_59 e
example : tests check_4a45af942e52_59 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第十一条（节选）　县级以上人民政府有关部门以及广播、电视、报刊、互联网等媒体应当积极开展特殊教育公益宣传，
办理程度核对
-/
def check_8055cd1bac91_11 : Rule := ⟨"县级以上人民政府有关部门以及广播、电视、报刊、互联网等媒体", .quality, "积极", "开展特殊教育公益宣传"⟩
theorem rule_8055cd1bac91_11 (e : Evidence) :
    review check_8055cd1bac91_11 e = .met ↔ fulfilled check_8055cd1bac91_11 e :=
  met_iff check_8055cd1bac91_11 e
example : tests check_8055cd1bac91_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第四十条（节选）　特殊教育学校应当逐步改善办学条件，
办理程度核对
-/
def check_8055cd1bac91_40 : Rule := ⟨"特殊教育学校", .quality, "逐步", "改善办学条件"⟩
theorem rule_8055cd1bac91_40 (e : Evidence) :
    review check_8055cd1bac91_40 e = .met ↔ fulfilled check_8055cd1bac91_40 e :=
  met_iff check_8055cd1bac91_40 e
example : tests check_8055cd1bac91_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第四十一条（节选）　县级以上人民政府应当优先对特殊教育学校和其他从事特殊教育的机构进行无障碍环境建设和改造；
行动优先性核对
-/
def check_8055cd1bac91_41 : Rule := ⟨"县级以上人民政府", .priority, "优先", "对特殊教育学校和其他从事特殊教育的机构进行无障碍环境建设和改造"⟩
theorem rule_8055cd1bac91_41 (e : Evidence) :
    review check_8055cd1bac91_41 e = .met ↔ fulfilled check_8055cd1bac91_41 e :=
  met_iff check_8055cd1bac91_41 e
example : tests check_8055cd1bac91_41 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十一条（节选）　产品的生产者、销售者应当严格执行国家和省对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_199caf521fb5_11 : Rule := ⟨"产品的生产者、销售者", .quality, "严格", "执行国家和省对限制产品过度包装的标准和要求"⟩
theorem rule_199caf521fb5_11 (e : Evidence) :
    review check_199caf521fb5_11 e = .met ↔ fulfilled check_199caf521fb5_11 e :=
  met_iff check_199caf521fb5_11 e
example : tests check_199caf521fb5_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十九条（节选）　机关、事业单位、国有企业和道路、广场、绿地、公园、机场、车站、码头等公共场所的管理单位，应当严格执行生活垃圾分类要求，
办理程度核对
-/
def check_199caf521fb5_19 : Rule := ⟨"机关、事业单位、国有企业和道路、广场、绿地、公园、机场、车站、码头等公共场所的管理单位，", .quality, "严格", "执行生活垃圾分类要求"⟩
theorem rule_199caf521fb5_19 (e : Evidence) :
    review check_199caf521fb5_19 e = .met ↔ fulfilled check_199caf521fb5_19 e :=
  met_iff check_199caf521fb5_19 e
example : tests check_199caf521fb5_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十一条（节选）　社区矫正机构、受委托的司法所应当按照规定组织宣告，
行动与明示依据核对
-/
def check_510e976a94a3_21 : Rule := ⟨"社区矫正机构、受委托的司法所", .reference, "按照规定", "组织宣告"⟩
theorem rule_510e976a94a3_21 (e : Evidence) :
    review check_510e976a94a3_21 e = .met ↔ fulfilled check_510e976a94a3_21 e :=
  met_iff check_510e976a94a3_21 e
example : tests check_510e976a94a3_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十三条（节选）　社区矫正机构、受委托的司法所开展社区矫正工作，应当依法保护社区矫正对象的身份信息和个人隐私。
行动合法性核对
-/
def check_510e976a94a3_23 : Rule := ⟨"社区矫正机构、受委托的司法所开展社区矫正工作，", .lawful, "依法", "保护社区矫正对象的身份信息和个人隐私"⟩
theorem rule_510e976a94a3_23 (e : Evidence) :
    review check_510e976a94a3_23 e = .met ↔ fulfilled check_510e976a94a3_23 e :=
  met_iff check_510e976a94a3_23 e
example : tests check_510e976a94a3_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第十六条（节选）　对在种质资源普查、收集和保存等活动中受到损失的单位和个人，县级以上人民政府农业农村、林业主管部门应当依法给予补偿。
行动合法性核对
-/
def check_d9e5e12fe0d8_16 : Rule := ⟨"对在种质资源普查、收集和保存等活动中受到损失的单位和个人，县级以上人民政府农业农村、林业主管部门", .lawful, "依法", "给予补偿"⟩
theorem rule_d9e5e12fe0d8_16 (e : Evidence) :
    review check_d9e5e12fe0d8_16 e = .met ↔ fulfilled check_d9e5e12fe0d8_16 e :=
  met_iff check_d9e5e12fe0d8_16 e
example : tests check_d9e5e12fe0d8_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第五十条（节选）　县级以上人民政府农业农村、自然资源、交通运输、水利、生态环境、卫生健康、应急、气象、河务、地震等部门，应当根据应急管理职责加强专业应急物资储备，
行动与明示依据核对
-/
def check_b3e14f148fa0_50 : Rule := ⟨"县级以上人民政府农业农村、自然资源、交通运输、水利、生态环境、卫生健康、应急、气象、河务、地震等部门，", .reference, "根据应急管理职责", "加强专业应急物资储备"⟩
theorem rule_b3e14f148fa0_50 (e : Evidence) :
    review check_b3e14f148fa0_50 e = .met ↔ fulfilled check_b3e14f148fa0_50 e :=
  met_iff check_b3e14f148fa0_50 e
example : tests check_b3e14f148fa0_50 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第五十六条（节选）　慈善组织、红十字会以及其他款物接受单位应当依法履行信息公开义务，
行动合法性核对
-/
def check_b3e14f148fa0_56 : Rule := ⟨"慈善组织、红十字会以及其他款物接受单位", .lawful, "依法", "履行信息公开义务"⟩
theorem rule_b3e14f148fa0_56 (e : Evidence) :
    review check_b3e14f148fa0_56 e = .met ↔ fulfilled check_b3e14f148fa0_56 e :=
  met_iff check_b3e14f148fa0_56 e
example : tests check_b3e14f148fa0_56 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第九条（节选）　确需占用耕地的，应当依法落实补充耕地责任，
行动合法性核对
-/
def check_3d89f5a2f877_9 : Rule := ⟨"确需占用耕地的，", .lawful, "依法", "落实补充耕地责任"⟩
theorem rule_3d89f5a2f877_9 (e : Evidence) :
    review check_3d89f5a2f877_9 e = .met ↔ fulfilled check_3d89f5a2f877_9 e :=
  met_iff check_3d89f5a2f877_9 e
example : tests check_3d89f5a2f877_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第五十三条（节选）　粮食运输应当严格执行国家粮食运输的技术规范，
办理程度核对
-/
def check_3d89f5a2f877_53 : Rule := ⟨"粮食运输", .quality, "严格", "执行国家粮食运输的技术规范"⟩
theorem rule_3d89f5a2f877_53 (e : Evidence) :
    review check_3d89f5a2f877_53 e = .met ↔ fulfilled check_3d89f5a2f877_53 e :=
  met_iff check_3d89f5a2f877_53 e
example : tests check_3d89f5a2f877_53 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第二十八条（节选）　社区康复机构应当依法开展社区康复服务，
行动合法性核对
-/
def check_2ea357cf28ea_28 : Rule := ⟨"社区康复机构", .lawful, "依法", "开展社区康复服务"⟩
theorem rule_2ea357cf28ea_28 (e : Evidence) :
    review check_2ea357cf28ea_28 e = .met ↔ fulfilled check_2ea357cf28ea_28 e :=
  met_iff check_2ea357cf28ea_28 e
example : tests check_2ea357cf28ea_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第七条（节选）　企业应当依法落实绿色转型要求，
行动合法性核对
-/
def check_74e2876335f4_7 : Rule := ⟨"企业", .lawful, "依法", "落实绿色转型要求"⟩
theorem rule_74e2876335f4_7 (e : Evidence) :
    review check_74e2876335f4_7 e = .met ↔ fulfilled check_74e2876335f4_7 e :=
  met_iff check_74e2876335f4_7 e
example : tests check_74e2876335f4_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十六条（节选）　用人单位应当按照有关规定保障赡养人探亲休假的权利。
行动与明示依据核对
-/
def check_e3e16226b9ab_16 : Rule := ⟨"用人单位", .reference, "按照有关规定", "保障赡养人探亲休假的权利"⟩
theorem rule_e3e16226b9ab_16 (e : Evidence) :
    review check_e3e16226b9ab_16 e = .met ↔ fulfilled check_e3e16226b9ab_16 e :=
  met_iff check_e3e16226b9ab_16 e
example : tests check_e3e16226b9ab_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第九条（节选）　县级以上人民政府有关部门以及广播、电视、报刊、互联网等媒体应当积极开展职业教育公益宣传，
办理程度核对
-/
def check_e10d17b81038_9 : Rule := ⟨"县级以上人民政府有关部门以及广播、电视、报刊、互联网等媒体", .quality, "积极", "开展职业教育公益宣传"⟩
theorem rule_e10d17b81038_9 (e : Evidence) :
    review check_e10d17b81038_9 e = .met ↔ fulfilled check_e10d17b81038_9 e :=
  met_iff check_e10d17b81038_9 e
example : tests check_e10d17b81038_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第三十一条（节选）　经营洗车、洗浴、游泳、高尔夫球场、人工滑雪场和宾馆等服务业用水单位，应当严格执行用水定额，
办理程度核对
-/
def check_227739402b9a_31 : Rule := ⟨"经营洗车、洗浴、游泳、高尔夫球场、人工滑雪场和宾馆等服务业用水单位，", .quality, "严格", "执行用水定额"⟩
theorem rule_227739402b9a_31 (e : Evidence) :
    review check_227739402b9a_31 e = .met ↔ fulfilled check_227739402b9a_31 e :=
  met_iff check_227739402b9a_31 e
example : tests check_227739402b9a_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第三十三条（节选）　水资源短缺地区应当严格控制人造河湖等景观用水。
办理程度核对
-/
def check_227739402b9a_33 : Rule := ⟨"水资源短缺地区", .quality, "严格", "控制人造河湖等景观用水"⟩
theorem rule_227739402b9a_33 (e : Evidence) :
    review check_227739402b9a_33 e = .met ↔ fulfilled check_227739402b9a_33 e :=
  met_iff check_227739402b9a_33 e
example : tests check_227739402b9a_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第二十三条（节选）　设计单位应当按照有关可再生能源利用的标准进行设计。
行动与明示依据核对
-/
def check_62624f09fc8b_23 : Rule := ⟨"设计单位", .reference, "按照有关可再生能源利用的标准", "进行设计"⟩
theorem rule_62624f09fc8b_23 (e : Evidence) :
    review check_62624f09fc8b_23 e = .met ↔ fulfilled check_62624f09fc8b_23 e :=
  met_iff check_62624f09fc8b_23 e
example : tests check_62624f09fc8b_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第七条（节选）　广播、电视、报刊、互联网、移动通信等各类媒体应当积极宣传报道见义勇为先进事迹，
办理程度核对
-/
def check_0e08a8f891a9_7 : Rule := ⟨"广播、电视、报刊、互联网、移动通信等各类媒体", .quality, "积极", "宣传报道见义勇为先进事迹"⟩
theorem rule_0e08a8f891a9_7 (e : Evidence) :
    review check_0e08a8f891a9_7 e = .met ↔ fulfilled check_0e08a8f891a9_7 e :=
  met_iff check_0e08a8f891a9_7 e
example : tests check_0e08a8f891a9_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十一条（节选）　对符合农村危房改造条件的见义勇为人员家庭应当优先给予安排。
行动优先性核对
-/
def check_0e08a8f891a9_31 : Rule := ⟨"对符合农村危房改造条件的见义勇为人员家庭", .priority, "优先", "给予安排"⟩
theorem rule_0e08a8f891a9_31 (e : Evidence) :
    review check_0e08a8f891a9_31 e = .met ↔ fulfilled check_0e08a8f891a9_31 e :=
  met_iff check_0e08a8f891a9_31 e
example : tests check_0e08a8f891a9_31 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第二十三条（节选）　对以退休、逐月领取退役金、复员、自主就业、供养等方式安置的退役军人，安置地人民政府应当积极做好服务管理工作，
办理程度核对
-/
def check_264d51e8f2ad_23 : Rule := ⟨"对以退休、逐月领取退役金、复员、自主就业、供养等方式安置的退役军人，安置地人民政府", .quality, "积极", "做好服务管理工作"⟩
theorem rule_264d51e8f2ad_23 (e : Evidence) :
    review check_264d51e8f2ad_23 e = .met ↔ fulfilled check_264d51e8f2ad_23 e :=
  met_iff check_264d51e8f2ad_23 e
example : tests check_264d51e8f2ad_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第四十三条（节选）　机动车驾驶培训教练员应当按照规定接受驾驶新知识、新技术的教育，
行动与明示依据核对
-/
def check_9086c9792e3b_43 : Rule := ⟨"机动车驾驶培训教练员", .reference, "按照规定", "接受驾驶新知识、新技术的教育"⟩
theorem rule_9086c9792e3b_43 (e : Evidence) :
    review check_9086c9792e3b_43 e = .met ↔ fulfilled check_9086c9792e3b_43 e :=
  met_iff check_9086c9792e3b_43 e
example : tests check_9086c9792e3b_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十二条（节选）　从事邮政寄递业务、集邮票品经营业务等经营活动的经营者，因过错给用户造成损害的，应当依法承担赔偿责任。
行动合法性核对
-/
def check_e6384622f691_32 : Rule := ⟨"从事邮政寄递业务、集邮票品经营业务等经营活动的经营者，因过错给用户造成损害的，", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_e6384622f691_32 (e : Evidence) :
    review check_e6384622f691_32 e = .met ↔ fulfilled check_e6384622f691_32 e :=
  met_iff check_e6384622f691_32 e
example : tests check_e6384622f691_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第六条（节选）　铁路建设、运输和设备制造维修企业等的工作人员应当严格执行规章制度，
办理程度核对
-/
def check_643007594580_6 : Rule := ⟨"铁路建设、运输和设备制造维修企业等的工作人员", .quality, "严格", "执行规章制度"⟩
theorem rule_643007594580_6 (e : Evidence) :
    review check_643007594580_6 e = .met ↔ fulfilled check_643007594580_6 e :=
  met_iff check_643007594580_6 e
example : tests check_643007594580_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第十五条（节选）　铁路建设工程的勘察、设计、施工、监理以及建设物资、设备的采购，应当依法进行招标。
行动合法性核对
-/
def check_643007594580_15 : Rule := ⟨"铁路建设工程的勘察、设计、施工、监理以及建设物资、设备的采购，", .lawful, "依法", "进行招标"⟩
theorem rule_643007594580_15 (e : Evidence) :
    review check_643007594580_15 e = .met ↔ fulfilled check_643007594580_15 e :=
  met_iff check_643007594580_15 e
example : tests check_643007594580_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三十九条（节选）　省人民政府、烟台市人民政府应当充分考虑长岛试验区生态保护的需要，
办理程度核对
-/
def check_14f0b1457cd0_39 : Rule := ⟨"省人民政府、烟台市人民政府", .quality, "充分", "考虑长岛试验区生态保护的需要"⟩
theorem rule_14f0b1457cd0_39 (e : Evidence) :
    review check_14f0b1457cd0_39 e = .met ↔ fulfilled check_14f0b1457cd0_39 e :=
  met_iff check_14f0b1457cd0_39 e
example : tests check_14f0b1457cd0_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十八条（节选）　其他区域应当按照规定统筹安排地下综合管廊建设。
行动与明示依据核对
-/
def check_6408202c07ad_18 : Rule := ⟨"其他区域", .reference, "按照规定", "统筹安排地下综合管廊建设"⟩
theorem rule_6408202c07ad_18 (e : Evidence) :
    review check_6408202c07ad_18 e = .met ↔ fulfilled check_6408202c07ad_18 e :=
  met_iff check_6408202c07ad_18 e
example : tests check_6408202c07ad_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十二条（节选）　西海岸新区应当依法保障各类市场主体平等的法律地位，
行动合法性核对
-/
def check_6408202c07ad_22 : Rule := ⟨"西海岸新区", .lawful, "依法", "保障各类市场主体平等的法律地位"⟩
theorem rule_6408202c07ad_22 (e : Evidence) :
    review check_6408202c07ad_22 e = .met ↔ fulfilled check_6408202c07ad_22 e :=
  met_iff check_6408202c07ad_22 e
example : tests check_6408202c07ad_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十四条（节选）　西海岸新区应当按照国际通行标准推动体制机制改革创新和对外开放，
行动与明示依据核对
-/
def check_6408202c07ad_24 : Rule := ⟨"西海岸新区", .reference, "按照国际通行标准", "推动体制机制改革创新和对外开放"⟩
theorem rule_6408202c07ad_24 (e : Evidence) :
    review check_6408202c07ad_24 e = .met ↔ fulfilled check_6408202c07ad_24 e :=
  met_iff check_6408202c07ad_24 e
example : tests check_6408202c07ad_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十五条（节选）　西海岸新区应当科学编制生态环境保护与修复规划，
办理程度核对
-/
def check_6408202c07ad_35 : Rule := ⟨"西海岸新区", .quality, "科学", "编制生态环境保护与修复规划"⟩
theorem rule_6408202c07ad_35 (e : Evidence) :
    review check_6408202c07ad_35 e = .met ↔ fulfilled check_6408202c07ad_35 e :=
  met_iff check_6408202c07ad_35 e
example : tests check_6408202c07ad_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十条（节选）　新建居住建筑和商业、办公、服务业、教育、卫生等公共建筑，应当按照绿色建筑标准进行建设和管理。
行动与明示依据核对
-/
def check_6408202c07ad_40 : Rule := ⟨"新建居住建筑和商业、办公、服务业、教育、卫生等公共建筑，", .reference, "按照绿色建筑标准", "进行建设和管理"⟩
theorem rule_6408202c07ad_40 (e : Evidence) :
    review check_6408202c07ad_40 e = .met ↔ fulfilled check_6408202c07ad_40 e :=
  met_iff check_6408202c07ad_40 e
example : tests check_6408202c07ad_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第三十七条（节选）　科技人员以高新技术成果作价向企业投资的,应当依法进行评估。
行动合法性核对
-/
def check_320154dd1bad_37 : Rule := ⟨"科技人员以高新技术成果作价向企业投资的,", .lawful, "依法", "进行评估"⟩
theorem rule_320154dd1bad_37 (e : Evidence) :
    review check_320154dd1bad_37 e = .met ↔ fulfilled check_320154dd1bad_37 e :=
  met_iff check_320154dd1bad_37 e
example : tests check_320154dd1bad_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三十七条（节选）　高速公路监督检查车辆和清障救援的车辆，应当按照规定设置统一的标志和示警灯。
行动与明示依据核对
-/
def check_f7c97ebb36e0_37 : Rule := ⟨"高速公路监督检查车辆和清障救援的车辆，", .reference, "按照规定", "设置统一的标志和示警灯"⟩
theorem rule_f7c97ebb36e0_37 (e : Evidence) :
    review check_f7c97ebb36e0_37 e = .met ↔ fulfilled check_f7c97ebb36e0_37 e :=
  met_iff check_f7c97ebb36e0_37 e
example : tests check_f7c97ebb36e0_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第三十六条（节选）　黄河流域县级以上人民政府应当严格落实取水许可制度，
办理程度核对
-/
def check_74cfe4940d55_36 : Rule := ⟨"黄河流域县级以上人民政府", .quality, "严格", "落实取水许可制度"⟩
theorem rule_74cfe4940d55_36 (e : Evidence) :
    review check_74cfe4940d55_36 e = .met ↔ fulfilled check_74cfe4940d55_36 e :=
  met_iff check_74cfe4940d55_36 e
example : tests check_74cfe4940d55_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
