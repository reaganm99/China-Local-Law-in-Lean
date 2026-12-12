import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第十四条（节选）　代表提出的质询案，应当写明质询对象、质询的问题和内容，
明示记载内容核对
-/
def check_c2c6ff74b783_14 : Rule := ⟨"代表提出的质询案，", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_c2c6ff74b783_14 (e : Evidence) :
    review check_c2c6ff74b783_14 e = .unmet ↔ deficient check_c2c6ff74b783_14 e :=
  gap_iff check_c2c6ff74b783_14 e
example : tests check_c2c6ff74b783_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十九条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_c2c6ff74b783_29 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_c2c6ff74b783_29 (e : Evidence) :
    review check_c2c6ff74b783_29 e = .unmet ↔ deficient check_c2c6ff74b783_29 e :=
  gap_iff check_c2c6ff74b783_29 e
example : tests check_c2c6ff74b783_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第四十二条（节选）　罢免要求应当写明罢免理由。
明示记载内容核对
-/
def check_c2c6ff74b783_42 : Rule := ⟨"罢免要求", .record, none, "写明", "罢免理由", []⟩
theorem rule_c2c6ff74b783_42 (e : Evidence) :
    review check_c2c6ff74b783_42 e = .unmet ↔ deficient check_c2c6ff74b783_42 e :=
  gap_iff check_c2c6ff74b783_42 e
example : tests check_c2c6ff74b783_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十四条（节选）　报请批准法规，应当提交书面报告、法规文本及其说明和有关参阅资料。
文书及材料核对
-/
def check_f6f074ff7291_54 : Rule := ⟨"报请批准法规，", .submit, none, "提交", "书面报告、法规文本及其说明和有关参阅资料", []⟩
theorem rule_f6f074ff7291_54 (e : Evidence) :
    review check_f6f074ff7291_54 e = .unmet ↔ deficient check_f6f074ff7291_54 e :=
  gap_iff check_f6f074ff7291_54 e
example : tests check_f6f074ff7291_54 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十一条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_718df954bca4_61 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_718df954bca4_61 (e : Evidence) :
    review check_718df954bca4_61 e = .unmet ↔ deficient check_718df954bca4_61 e :=
  gap_iff check_718df954bca4_61 e
example : tests check_718df954bca4_61 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十七条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_718df954bca4_67 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_718df954bca4_67 (e : Evidence) :
    review check_718df954bca4_67 e = .unmet ↔ deficient check_718df954bca4_67 e :=
  gap_iff check_718df954bca4_67 e
example : tests check_718df954bca4_67 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第八条（节选）　一项服务可分解为多个项目和标准的，经营者应当明确标示每一个项目和标准，
明示记载内容核对
-/
def check_a3d6ad48f021_8 : Rule := ⟨"一项服务可分解为多个项目和标准的，经营者", .record, some "明确", "标示", "每一个项目和标准", []⟩
theorem rule_a3d6ad48f021_8 (e : Evidence) :
    review check_a3d6ad48f021_8 e = .unmet ↔ deficient check_a3d6ad48f021_8 e :=
  gap_iff check_a3d6ad48f021_8 e
example : tests check_a3d6ad48f021_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第七条（节选）　经营者销售商品应当标示商品的品名、价格和计价单位。
明示记载内容核对
-/
def check_5ab207dc2548_7 : Rule := ⟨"经营者销售商品", .record, none, "标示", "商品的品名、价格和计价单位", []⟩
theorem rule_5ab207dc2548_7 (e : Evidence) :
    review check_5ab207dc2548_7 e = .unmet ↔ deficient check_5ab207dc2548_7 e :=
  gap_iff check_5ab207dc2548_7 e
example : tests check_5ab207dc2548_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第四条（节选）　清单应当明确事项名称、服务方式、责任部门等内容。
明确事项核对
-/
def check_d681ea955b8e_4 : Rule := ⟨"清单", .specify, none, "明确", "事项名称、服务方式、责任部门等内容", []⟩
theorem rule_d681ea955b8e_4 (e : Evidence) :
    review check_d681ea955b8e_4 e = .unmet ↔ deficient check_d681ea955b8e_4 e :=
  gap_iff check_d681ea955b8e_4 e
example : tests check_d681ea955b8e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十二条（节选）　年度监督工作计划应当明确监督议题、监督方式、时间安排、责任单位等内容。
明确事项核对
-/
def check_4c700194e7f5_12 : Rule := ⟨"年度监督工作计划", .specify, none, "明确", "监督议题、监督方式、时间安排、责任单位等内容", []⟩
theorem rule_4c700194e7f5_12 (e : Evidence) :
    review check_4c700194e7f5_12 e = .unmet ↔ deficient check_4c700194e7f5_12 e :=
  gap_iff check_4c700194e7f5_12 e
example : tests check_4c700194e7f5_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十一条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_4c700194e7f5_41 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_4c700194e7f5_41 (e : Evidence) :
    review check_4c700194e7f5_41 e = .unmet ↔ deficient check_4c700194e7f5_41 e :=
  gap_iff check_4c700194e7f5_41 e
example : tests check_4c700194e7f5_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第四十二条（节选）　人民代表大会常务委员会工作报告应当包括开展备案审查工作的有关情况，
明确事项核对
-/
def check_b59bc37483d7_42 : Rule := ⟨"人民代表大会常务委员会工作报告", .specify, none, "包括", "开展备案审查工作的有关情况", []⟩
theorem rule_b59bc37483d7_42 (e : Evidence) :
    review check_b59bc37483d7_42 e = .unmet ↔ deficient check_b59bc37483d7_42 e :=
  gap_iff check_b59bc37483d7_42 e
example : tests check_b59bc37483d7_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第十三条（节选）　生产经营单位的全员安全生产责任制应当明确各岗位的责任人员、责任范围和考核标准等内容。
明确事项核对
-/
def check_685a58746ce8_13 : Rule := ⟨"生产经营单位的全员安全生产责任制", .specify, none, "明确", "各岗位的责任人员、责任范围和考核标准等内容", []⟩
theorem rule_685a58746ce8_13 (e : Evidence) :
    review check_685a58746ce8_13 e = .unmet ↔ deficient check_685a58746ce8_13 e :=
  gap_iff check_685a58746ce8_13 e
example : tests check_685a58746ce8_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十二条（节选）　罢免案应当写明罢免的理由。
明示记载内容核对
-/
def check_18ed021294cb_12 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的理由", []⟩
theorem rule_18ed021294cb_12 (e : Evidence) :
    review check_18ed021294cb_12 e = .unmet ↔ deficient check_18ed021294cb_12 e :=
  gap_iff check_18ed021294cb_12 e
example : tests check_18ed021294cb_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第三十八条（节选）　后期管理计划应当包含实施主体、环境监测计划、运行与维护措施、制度控制措施、应急预案、资金保障计划等内容。
明确事项核对
-/
def check_f81f171ae96c_38 : Rule := ⟨"后期管理计划", .specify, none, "包含", "实施主体、环境监测计划、运行与维护措施、制度控制措施、应急预案、资金保障计划等内容", []⟩
theorem rule_f81f171ae96c_38 (e : Evidence) :
    review check_f81f171ae96c_38 e = .unmet ↔ deficient check_f81f171ae96c_38 e :=
  gap_iff check_f81f171ae96c_38 e
example : tests check_f81f171ae96c_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第九条（节选）　公布的最高投标限价，应当包括总价和各单位工程的分部分项工程费、措施项目费、其他项目费、不可竞争性费用。
明确事项核对
-/
def check_49976b2cb930_9 : Rule := ⟨"公布的最高投标限价，", .specify, none, "包括", "总价和各单位工程的分部分项工程费、措施项目费、其他项目费、不可竞争性费用", []⟩
theorem rule_49976b2cb930_9 (e : Evidence) :
    review check_49976b2cb930_9 e = .unmet ↔ deficient check_49976b2cb930_9 e :=
  gap_iff check_49976b2cb930_9 e
example : tests check_49976b2cb930_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第十三条（节选）　技术交易应当订立技术合同。
签署事项核对
-/
def check_ddacd40fa304_13 : Rule := ⟨"技术交易", .sign, none, "订立", "技术合同", []⟩
theorem rule_ddacd40fa304_13 (e : Evidence) :
    review check_ddacd40fa304_13 e = .unmet ↔ deficient check_ddacd40fa304_13 e :=
  gap_iff check_ddacd40fa304_13 e
example : tests check_ddacd40fa304_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第十九条（节选）　林权流转应当签订书面合同。
签署事项核对
-/
def check_bad1e7055965_19 : Rule := ⟨"林权流转", .sign, none, "签订", "书面合同", []⟩
theorem rule_bad1e7055965_19 (e : Evidence) :
    review check_bad1e7055965_19 e = .unmet ↔ deficient check_bad1e7055965_19 e :=
  gap_iff check_bad1e7055965_19 e
example : tests check_bad1e7055965_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第二十一条（节选）　水工程管理范围内的大中型建设项目，其建设方案应当附具防洪评价报告。
附件内容核对
-/
def check_8c4a1da34f05_21 : Rule := ⟨"水工程管理范围内的大中型建设项目，其建设方案", .attach, none, "附具", "防洪评价报告", []⟩
theorem rule_8c4a1da34f05_21 (e : Evidence) :
    review check_8c4a1da34f05_21 e = .unmet ↔ deficient check_8c4a1da34f05_21 e :=
  gap_iff check_8c4a1da34f05_21 e
example : tests check_8c4a1da34f05_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三十五条（节选）　生产、销售定量预包装的商品，应当标明内装商品的净量值，
明示记载内容核对
-/
def check_e8ba5ef856ed_35 : Rule := ⟨"生产、销售定量预包装的商品，", .record, none, "标明", "内装商品的净量值", []⟩
theorem rule_e8ba5ef856ed_35 (e : Evidence) :
    review check_e8ba5ef856ed_35 e = .unmet ↔ deficient check_e8ba5ef856ed_35 e :=
  gap_iff check_e8ba5ef856ed_35 e
example : tests check_e8ba5ef856ed_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第二十五条（节选）　被加盟人与加盟人应当签订书面协议，
签署事项核对
-/
def check_38ca8aab94c8_25 : Rule := ⟨"被加盟人与加盟人", .sign, none, "签订", "书面协议", []⟩
theorem rule_38ca8aab94c8_25 (e : Evidence) :
    review check_38ca8aab94c8_25 e = .unmet ↔ deficient check_38ca8aab94c8_25 e :=
  gap_iff check_38ca8aab94c8_25 e
example : tests check_38ca8aab94c8_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第三十二条（节选）　提议的一方应当以书面形式说明理由，
说明与告知内容核对
-/
def check_cd8f31594cfb_32 : Rule := ⟨"提议的一方", .explain, some "以书面形式", "说明", "理由", []⟩
theorem rule_cd8f31594cfb_32 (e : Evidence) :
    review check_cd8f31594cfb_32 e = .unmet ↔ deficient check_cd8f31594cfb_32 e :=
  gap_iff check_cd8f31594cfb_32 e
example : tests check_cd8f31594cfb_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
