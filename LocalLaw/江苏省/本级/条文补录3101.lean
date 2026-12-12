import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第九条（节选）　试验区可以设立由台湾地区和其他境内外相关团体、知名人士、专家学者等组成的顾问机构，
可选组织及规划
-/
def check_7fc69fc23cde_9 : Rule := ⟨"试验区", none, none, .organization, "设立", "由台湾地区和其他境内外相关团体、知名人士、专家学者等组成的顾问机构"⟩
theorem rule_7fc69fc23cde_9 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_9 e c = .supported ↔ supported check_7fc69fc23cde_9 e c :=
  supported_iff check_7fc69fc23cde_9 e c
example : tests check_7fc69fc23cde_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第十九条（节选）　非中医类别执业医师，按照规定通过西学中、跟师等系统的中医药专业知识培训后经考核合格，以及取得中医或者中西医结合专业学历、学位的，可以开展中医医疗活动。
可选组织及规划
-/
def check_ce5961234a58_19 : Rule := ⟨"非中医类别执业医师，按照规定通过西学中、跟师等系统的中医药专业知识培训后经考核合格，以及取得中医或者中西医结合专业学历、学位的，", none, none, .organization, "开展", "中医医疗活动"⟩
theorem rule_ce5961234a58_19 (e : Evidence) (c : Claim) :
    review check_ce5961234a58_19 e c = .supported ↔ supported check_ce5961234a58_19 e c :=
  supported_iff check_ce5961234a58_19 e c
example : tests check_ce5961234a58_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第八条（节选）　县级以上地方人民政府有关部门根据本级乡村振兴的目标任务，可以编制相关专项规划或者指导意见，
可选组织及规划
-/
def check_5137605e8517_8 : Rule := ⟨"县级以上地方人民政府有关部门根据本级乡村振兴的目标任务，", none, none, .organization, "编制", "相关专项规划或者指导意见"⟩
theorem rule_5137605e8517_8 (e : Evidence) (c : Claim) :
    review check_5137605e8517_8 e c = .supported ↔ supported check_5137605e8517_8 e c :=
  supported_iff check_5137605e8517_8 e c
example : tests check_5137605e8517_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第八条（节选）　其他有关机关和单位的负责人、本行政区域内的上级人民代表大会代表，经主席团决定可以列席会议。
可选议事与提交程序
-/
def check_b2708d2804de_8 : Rule := ⟨"其他有关机关和单位的负责人、本行政区域内的上级人民代表大会代表，经主席团决定", some "经主席团决定", none, .convene, "列席", "会议"⟩
theorem rule_b2708d2804de_8 (e : Evidence) (c : Claim) :
    review check_b2708d2804de_8 e c = .supported ↔ supported check_b2708d2804de_8 e c :=
  supported_iff check_b2708d2804de_8 e c
example : tests check_b2708d2804de_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十六条（节选）　乡镇人民代表大会举行会议时，主席团或者代表十人以上书面联名，可以提出本级人民代表大会主席、副主席，
可选申请及提议
-/
def check_b2708d2804de_16 : Rule := ⟨"乡镇人民代表大会举行会议时，主席团或者代表十人以上书面联名，", none, none, .request, "提出", "本级人民代表大会主席、副主席"⟩
theorem rule_b2708d2804de_16 (e : Evidence) (c : Claim) :
    review check_b2708d2804de_16 e c = .supported ↔ supported check_b2708d2804de_16 e c :=
  supported_iff check_b2708d2804de_16 e c
example : tests check_b2708d2804de_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三十九条（节选）　接受节育手术的公民，凭医疗单位的证明，可以按照规定享有相应的假期。
可选办理方式
-/
def check_eb2e8e50a99c_39 : Rule := ⟨"接受节育手术的公民，凭医疗单位的证明，", none, some "按照规定", .method, "享有", "相应的假期"⟩
theorem rule_eb2e8e50a99c_39 (e : Evidence) (c : Claim) :
    review check_eb2e8e50a99c_39 e c = .supported ↔ supported check_eb2e8e50a99c_39 e c :=
  supported_iff check_eb2e8e50a99c_39 e c
example : tests check_eb2e8e50a99c_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第十三条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员范围。
可选决策程序
-/
def check_4ed353778875_13 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员范围"⟩
theorem rule_4ed353778875_13 (e : Evidence) (c : Claim) :
    review check_4ed353778875_13 e c = .supported ↔ supported check_4ed353778875_13 e c :=
  supported_iff check_4ed353778875_13 e c
example : tests check_4ed353778875_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十四条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_4ed353778875_24 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_4ed353778875_24 (e : Evidence) (c : Claim) :
    review check_4ed353778875_24 e c = .supported ↔ supported check_4ed353778875_24 e c :=
  supported_iff check_4ed353778875_24 e c
example : tests check_4ed353778875_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十二条（节选）　常务委员会围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，可以召开联组会议、分组会议，
可选议事与提交程序
-/
def check_4ed353778875_42 : Rule := ⟨"常务委员会围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "联组会议、分组会议"⟩
theorem rule_4ed353778875_42 (e : Evidence) (c : Claim) :
    review check_4ed353778875_42 e c = .supported ↔ supported check_4ed353778875_42 e c :=
  supported_iff check_4ed353778875_42 e c
example : tests check_4ed353778875_42 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十七条（节选）　事先提出要求，经会议主持人同意的，可以延长发言时间。
可选决策程序
-/
def check_4ed353778875_47 : Rule := ⟨"事先提出要求，经会议主持人同意的，", some "经会议主持人同意的", none, .decision, "延长", "发言时间"⟩
theorem rule_4ed353778875_47 (e : Evidence) (c : Claim) :
    review check_4ed353778875_47 e c = .supported ↔ supported check_4ed353778875_47 e c :=
  supported_iff check_4ed353778875_47 e c
example : tests check_4ed353778875_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第六十五条（节选）　主任会议可以根据工作报告中的建议、常务委员会组成人员的审议意见，提出有关法规问题或者重大问题的决定的议案，
可选申请及提议
-/
def check_4ed353778875_65 : Rule := ⟨"主任会议", none, some "根据工作报告中的建议、常务委员会组成人员的审议意见", .request, "提出", "有关法规问题或者重大问题的决定的议案"⟩
theorem rule_4ed353778875_65 (e : Evidence) (c : Claim) :
    review check_4ed353778875_65 e c = .supported ↔ supported check_4ed353778875_65 e c :=
  supported_iff check_4ed353778875_65 e c
example : tests check_4ed353778875_65 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三十条（节选）　列入会议议程的议案，由各代表团审议，主席团可以一并交由有关的专门委员会进行审议、提出报告，
可选委托、授权及邀请
-/
def check_294b2a91c307_30 : Rule := ⟨"列入会议议程的议案，由各代表团审议，主席团", none, some "一并", .entrust, "交由", "有关的专门委员会进行审议、提出报告"⟩
theorem rule_294b2a91c307_30 (e : Evidence) (c : Claim) :
    review check_294b2a91c307_30 e c = .supported ↔ supported check_294b2a91c307_30 e c :=
  supported_iff check_294b2a91c307_30 e c
example : tests check_294b2a91c307_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三十六条（节选）　代表对答复不满意的，可以提出意见，
可选申请及提议
-/
def check_294b2a91c307_36 : Rule := ⟨"代表对答复不满意的，", none, none, .request, "提出", "意见"⟩
theorem rule_294b2a91c307_36 (e : Evidence) (c : Claim) :
    review check_294b2a91c307_36 e c = .supported ↔ supported check_294b2a91c307_36 e c :=
  supported_iff check_294b2a91c307_36 e c
example : tests check_294b2a91c307_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第十条（节选）　省、设区的市、县（市、区）可以依法设立人民调解员协会，
可选组织及规划
-/
def check_1ea037ef26d3_10 : Rule := ⟨"省、设区的市、县（市、区）", none, some "依法", .organization, "设立", "人民调解员协会"⟩
theorem rule_1ea037ef26d3_10 (e : Evidence) (c : Claim) :
    review check_1ea037ef26d3_10 e c = .supported ↔ supported check_1ea037ef26d3_10 e c :=
  supported_iff check_1ea037ef26d3_10 e c
example : tests check_1ea037ef26d3_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第十二条（节选）　乡镇、街道和县（市、区）可以设立本区域人民调解委员会。
可选组织及规划
-/
def check_1ea037ef26d3_12 : Rule := ⟨"乡镇、街道和县（市、区）", none, none, .organization, "设立", "本区域人民调解委员会"⟩
theorem rule_1ea037ef26d3_12 (e : Evidence) (c : Claim) :
    review check_1ea037ef26d3_12 e c = .supported ↔ supported check_1ea037ef26d3_12 e c :=
  supported_iff check_1ea037ef26d3_12 e c
example : tests check_1ea037ef26d3_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十四条（节选）　人民调解员在征得当事人同意后，可以邀请当事人的亲属、邻里、同事或者当事人所在单位派员协助调解，
可选委托、授权及邀请
-/
def check_1ea037ef26d3_24 : Rule := ⟨"人民调解员在征得当事人同意后，", none, none, .entrust, "邀请", "当事人的亲属、邻里、同事或者当事人所在单位派员协助调解"⟩
theorem rule_1ea037ef26d3_24 (e : Evidence) (c : Claim) :
    review check_1ea037ef26d3_24 e c = .supported ↔ supported check_1ea037ef26d3_24 e c :=
  supported_iff check_1ea037ef26d3_24 e c
example : tests check_1ea037ef26d3_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第四十四条（节选）　行政机关可以根据实际情况，选择在依法设立的开发区、新区、自由贸易试验区和其他有条件的区域，
可选办理方式
-/
def check_7f9882335c0b_44 : Rule := ⟨"行政机关", none, some "根据实际情况", .method, "选择", "在依法设立的开发区、新区、自由贸易试验区和其他有条件的区域"⟩
theorem rule_7f9882335c0b_44 (e : Evidence) (c : Claim) :
    review check_7f9882335c0b_44 e c = .supported ↔ supported check_7f9882335c0b_44 e c :=
  supported_iff check_7f9882335c0b_44 e c
example : tests check_7f9882335c0b_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第五十四条（节选）　地方各级人民政府和有关部门可以建立政务服务监督员制度，
可选组织及规划
-/
def check_7f9882335c0b_54 : Rule := ⟨"地方各级人民政府和有关部门", none, none, .organization, "建立", "政务服务监督员制度"⟩
theorem rule_7f9882335c0b_54 (e : Evidence) (c : Claim) :
    review check_7f9882335c0b_54 e c = .supported ↔ supported check_7f9882335c0b_54 e c :=
  supported_iff check_7f9882335c0b_54 e c
example : tests check_7f9882335c0b_54 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三十二条（节选）　企业或者个人以科技成果投资入股到境内居民企业，且被投资企业支付的对价全部为股票（权）的，可以按照规定选择适用递延纳税优惠政策，
可选办理方式
-/
def check_dffa907e08c8_32 : Rule := ⟨"企业或者个人以科技成果投资入股到境内居民企业，且被投资企业支付的对价全部为股票（权）的，", none, some "按照规定", .method, "选择", "适用递延纳税优惠政策"⟩
theorem rule_dffa907e08c8_32 (e : Evidence) (c : Claim) :
    review check_dffa907e08c8_32 e c = .supported ↔ supported check_dffa907e08c8_32 e c :=
  supported_iff check_dffa907e08c8_32 e c
example : tests check_dffa907e08c8_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十四条（节选）　省、苏州市人民代表大会常务委员会和省、苏州市人民政府可以根据示范区建设的需要，决定就特定事项在示范区内暂时调整或者暂时停止适用有关地方性法规、政府规章部分规定。
可选决策程序
-/
def check_49cd1e9671ef_54 : Rule := ⟨"省、苏州市人民代表大会常务委员会和省、苏州市人民政府", none, some "根据示范区建设的需要", .decision, "决定", "就特定事项在示范区内暂时调整或者暂时停止适用有关地方性法规、政府规章部分规定"⟩
theorem rule_49cd1e9671ef_54 (e : Evidence) (c : Claim) :
    review check_49cd1e9671ef_54 e c = .supported ↔ supported check_49cd1e9671ef_54 e c :=
  supported_iff check_49cd1e9671ef_54 e c
example : tests check_49cd1e9671ef_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十八条（节选）　华侨投资者本人、所聘华侨员工依照国家和本省的有关规定，可以参加各类政府奖励申报和评选；
可选议事与提交程序
-/
def check_1787c6279cac_18 : Rule := ⟨"华侨投资者本人、所聘华侨员工依照国家和本省的有关规定，", none, none, .convene, "参加", "各类政府奖励申报和评选"⟩
theorem rule_1787c6279cac_18 (e : Evidence) (c : Claim) :
    review check_1787c6279cac_18 e c = .supported ↔ supported check_1787c6279cac_18 e c :=
  supported_iff check_1787c6279cac_18 e c
example : tests check_1787c6279cac_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第六条（节选）　台湾同胞投资集中的设区的市、县（市、区）可以依法成立台湾同胞投资企业协会。
可选组织及规划
-/
def check_0ceedc21338d_6 : Rule := ⟨"台湾同胞投资集中的设区的市、县（市、区）", none, some "依法", .organization, "成立", "台湾同胞投资企业协会"⟩
theorem rule_0ceedc21338d_6 (e : Evidence) (c : Claim) :
    review check_0ceedc21338d_6 e c = .supported ↔ supported check_0ceedc21338d_6 e c :=
  supported_iff check_0ceedc21338d_6 e c
example : tests check_0ceedc21338d_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第九条（节选）　台湾同胞投资，可以举办全部或者部分由台湾同胞投资者投资的企业，
可选组织及规划
-/
def check_0ceedc21338d_9 : Rule := ⟨"台湾同胞投资，", none, none, .organization, "举办", "全部或者部分由台湾同胞投资者投资的企业"⟩
theorem rule_0ceedc21338d_9 (e : Evidence) (c : Claim) :
    review check_0ceedc21338d_9 e c = .supported ↔ supported check_0ceedc21338d_9 e c :=
  supported_iff check_0ceedc21338d_9 e c
example : tests check_0ceedc21338d_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第二十一条（节选）　台湾同胞投资者个人和台湾同胞投资企业中的台湾同胞职工，可以按照国家和本省的有关规定，参加相关专业技术职称、职业资格、职业技能等级的评审、评价或者认定，
可选议事与提交程序
-/
def check_0ceedc21338d_21 : Rule := ⟨"台湾同胞投资者个人和台湾同胞投资企业中的台湾同胞职工，", none, some "按照国家和本省的有关规定", .convene, "参加", "相关专业技术职称、职业资格、职业技能等级的评审、评价或者认定"⟩
theorem rule_0ceedc21338d_21 (e : Evidence) (c : Claim) :
    review check_0ceedc21338d_21 e c = .supported ↔ supported check_0ceedc21338d_21 e c :=
  supported_iff check_0ceedc21338d_21 e c
example : tests check_0ceedc21338d_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第四十一条（节选）　港澳投资者个人和港澳投资企业中的港澳职工，可以按照国家和本省的有关规定，参加相关专业技术职称、职业资格、职业技能等级的评审、评价或者认定，
可选议事与提交程序
-/
def check_9387840c209b_41 : Rule := ⟨"港澳投资者个人和港澳投资企业中的港澳职工，", none, some "按照国家和本省的有关规定", .convene, "参加", "相关专业技术职称、职业资格、职业技能等级的评审、评价或者认定"⟩
theorem rule_9387840c209b_41 (e : Evidence) (c : Claim) :
    review check_9387840c209b_41 e c = .supported ↔ supported check_9387840c209b_41 e c :=
  supported_iff check_9387840c209b_41 e c
example : tests check_9387840c209b_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第十四条（节选）　根据自然人、法人或者其他组织的申请，公证机构可以办理《中华人民共和国公证法》第十一条、第十二条规定的公证事项和事务。
可选组织及规划
-/
def check_0b7b3c3720a4_14 : Rule := ⟨"根据自然人、法人或者其他组织的申请，公证机构", none, none, .organization, "办理", "《中华人民共和国公证法》第十一条、第十二条规定的公证事项和事务"⟩
theorem rule_0b7b3c3720a4_14 (e : Evidence) (c : Claim) :
    review check_0b7b3c3720a4_14 e c = .supported ↔ supported check_0b7b3c3720a4_14 e c :=
  supported_iff check_0b7b3c3720a4_14 e c
example : tests check_0b7b3c3720a4_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第三十条（节选）　设区的市根据需要可以设立公证协会。
可选组织及规划
-/
def check_0b7b3c3720a4_30 : Rule := ⟨"设区的市根据需要", none, none, .organization, "设立", "公证协会"⟩
theorem rule_0b7b3c3720a4_30 (e : Evidence) (c : Claim) :
    review check_0b7b3c3720a4_30 e c = .supported ↔ supported check_0b7b3c3720a4_30 e c :=
  supported_iff check_0b7b3c3720a4_30 e c
example : tests check_0b7b3c3720a4_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第八条（节选）　经济薄弱村和低收入农户的认定标准由省人民政府制定，设区的市、县级人民政府可以制定高于省定标准的认定标准。
可选组织及规划
-/
def check_bd0e0ea9d2b9_8 : Rule := ⟨"经济薄弱村和低收入农户的认定标准由省人民政府制定，设区的市、县级人民政府", none, none, .organization, "制定", "高于省定标准的认定标准"⟩
theorem rule_bd0e0ea9d2b9_8 (e : Evidence) (c : Claim) :
    review check_bd0e0ea9d2b9_8 e c = .supported ↔ supported check_bd0e0ea9d2b9_8 e c :=
  supported_iff check_bd0e0ea9d2b9_8 e c
example : tests check_bd0e0ea9d2b9_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第十八条（节选）　县级人民政府可以制定县域范围内成员身份确认的指导性意见，
可选组织及规划
-/
def check_59d375b99fa9_18 : Rule := ⟨"县级人民政府", none, none, .organization, "制定", "县域范围内成员身份确认的指导性意见"⟩
theorem rule_59d375b99fa9_18 (e : Evidence) (c : Claim) :
    review check_59d375b99fa9_18 e c = .supported ↔ supported check_59d375b99fa9_18 e c :=
  supported_iff check_59d375b99fa9_18 e c
example : tests check_59d375b99fa9_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第二十五条（节选）　对经营性资产可以实行股份合作制改革，
可选办理方式
-/
def check_59d375b99fa9_25 : Rule := ⟨"对经营性资产", none, none, .method, "实行", "股份合作制改革"⟩
theorem rule_59d375b99fa9_25 (e : Evidence) (c : Claim) :
    review check_59d375b99fa9_25 e c = .supported ↔ supported check_59d375b99fa9_25 e c :=
  supported_iff check_59d375b99fa9_25 e c
example : tests check_59d375b99fa9_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第三十二条（节选）　列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b6c8d2f959a6_32 : Rule := ⟨"列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b6c8d2f959a6_32 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_32 e c = .supported ↔ supported check_b6c8d2f959a6_32 e c :=
  supported_iff check_b6c8d2f959a6_32 e c
example : tests check_b6c8d2f959a6_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第三十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b6c8d2f959a6_34 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b6c8d2f959a6_34 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_34 e c = .supported ↔ supported check_b6c8d2f959a6_34 e c :=
  supported_iff check_b6c8d2f959a6_34 e c
example : tests check_b6c8d2f959a6_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十三条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_b6c8d2f959a6_43 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_b6c8d2f959a6_43 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_43 e c = .supported ↔ supported check_b6c8d2f959a6_43 e c :=
  supported_iff check_b6c8d2f959a6_43 e c
example : tests check_b6c8d2f959a6_43 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十七条（节选）　有关专门委员会、常务委员会工作机构审议或者审查地方性法规案时，可以邀请其他有关专门委员会成员或者常务委员会工作机构负责人列席会议，
可选委托、授权及邀请
-/
def check_b6c8d2f959a6_47 : Rule := ⟨"有关专门委员会、常务委员会工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他有关专门委员会成员或者常务委员会工作机构负责人列席会议"⟩
theorem rule_b6c8d2f959a6_47 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_47 e c = .supported ↔ supported check_b6c8d2f959a6_47 e c :=
  supported_iff check_b6c8d2f959a6_47 e c
example : tests check_b6c8d2f959a6_47 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第五十七条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_b6c8d2f959a6_57 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_b6c8d2f959a6_57 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_57 e c = .supported ↔ supported check_b6c8d2f959a6_57 e c :=
  supported_iff check_b6c8d2f959a6_57 e c
example : tests check_b6c8d2f959a6_57 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第五十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_b6c8d2f959a6_58 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b6c8d2f959a6_58 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_58 e c = .supported ↔ supported check_b6c8d2f959a6_58 e c :=
  supported_iff check_b6c8d2f959a6_58 e c
example : tests check_b6c8d2f959a6_58 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十三条（节选）　法制委员会审议报请批准的地方性法规，可以邀请有关专门委员会成员或者常务委员会工作机构负责人列席会议，
可选委托、授权及邀请
-/
def check_b6c8d2f959a6_63 : Rule := ⟨"法制委员会审议报请批准的地方性法规，", none, none, .entrust, "邀请", "有关专门委员会成员或者常务委员会工作机构负责人列席会议"⟩
theorem rule_b6c8d2f959a6_63 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_63 e c = .supported ↔ supported check_b6c8d2f959a6_63 e c :=
  supported_iff check_b6c8d2f959a6_63 e c
example : tests check_b6c8d2f959a6_63 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八十三条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
可选组织及规划
-/
def check_b6c8d2f959a6_83 : Rule := ⟨"编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_b6c8d2f959a6_83 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_83 e c = .supported ↔ supported check_b6c8d2f959a6_83 e c :=
  supported_iff check_b6c8d2f959a6_83 e c
example : tests check_b6c8d2f959a6_83 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八十八条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用地方性法规的部分规定。
可选决策程序
-/
def check_b6c8d2f959a6_88 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用地方性法规的部分规定"⟩
theorem rule_b6c8d2f959a6_88 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_88 e c = .supported ↔ supported check_b6c8d2f959a6_88 e c :=
  supported_iff check_b6c8d2f959a6_88 e c
example : tests check_b6c8d2f959a6_88 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十条（节选）　用人单位拒不改正的，工会可以提请劳动行政等有关部门依法作出处理。
可选议事与提交程序
-/
def check_8878110c6bcf_50 : Rule := ⟨"用人单位拒不改正的，工会", none, none, .convene, "提请", "劳动行政等有关部门依法作出处理"⟩
theorem rule_8878110c6bcf_50 (e : Evidence) (c : Claim) :
    review check_8878110c6bcf_50 e c = .supported ↔ supported check_8878110c6bcf_50 e c :=
  supported_iff check_8878110c6bcf_50 e c
example : tests check_8878110c6bcf_50 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第二十二条（节选）　对在华侨捐赠工作中作出突出成绩的单位和个人，地方人民政府及有关部门和单位可以给予鼓励和表彰。
可选办理方式
-/
def check_920ea95cbe14_22 : Rule := ⟨"对在华侨捐赠工作中作出突出成绩的单位和个人，地方人民政府及有关部门和单位", none, none, .method, "给予", "鼓励和表彰"⟩
theorem rule_920ea95cbe14_22 (e : Evidence) (c : Claim) :
    review check_920ea95cbe14_22 e c = .supported ↔ supported check_920ea95cbe14_22 e c :=
  supported_iff check_920ea95cbe14_22 e c
example : tests check_920ea95cbe14_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第二十八条（节选）　对发展规划以及专项规划、区域规划实施情况的动态监测、中期评估、总结评估，可以依法委托专业机构、社会组织等第三方进行。
可选委托、授权及邀请
-/
def check_e55bd150b552_28 : Rule := ⟨"对发展规划以及专项规划、区域规划实施情况的动态监测、中期评估、总结评估，", none, some "依法", .entrust, "委托", "专业机构、社会组织等第三方进行"⟩
theorem rule_e55bd150b552_28 (e : Evidence) (c : Claim) :
    review check_e55bd150b552_28 e c = .supported ↔ supported check_e55bd150b552_28 e c :=
  supported_iff check_e55bd150b552_28 e c
example : tests check_e55bd150b552_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第三十五条（节选）　各级财政根据财力情况，可以安排一定资金对高新技术产业化贷款项目进行贴息，
可选组织及规划
-/
def check_84326c0042c0_35 : Rule := ⟨"各级财政根据财力情况，", none, none, .organization, "安排", "一定资金对高新技术产业化贷款项目进行贴息"⟩
theorem rule_84326c0042c0_35 (e : Evidence) (c : Claim) :
    review check_84326c0042c0_35 e c = .supported ↔ supported check_84326c0042c0_35 e c :=
  supported_iff check_84326c0042c0_35 e c
example : tests check_84326c0042c0_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十三条（节选）　省人大常委会根据省人民检察院检察长的建议，可以撤销下级人民检察院检察长、副检察长、检察委员会委员的职务。
可选决策程序
-/
def check_b945cfbd49e3_33 : Rule := ⟨"省人大常委会根据省人民检察院检察长的建议，", none, none, .decision, "撤销", "下级人民检察院检察长、副检察长、检察委员会委员的职务"⟩
theorem rule_b945cfbd49e3_33 (e : Evidence) (c : Claim) :
    review check_b945cfbd49e3_33 e c = .supported ↔ supported check_b945cfbd49e3_33 e c :=
  supported_iff check_b945cfbd49e3_33 e c
example : tests check_b945cfbd49e3_33 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十七条（节选）　省、设区的市人民代表大会常务委员会备案审查工作机构可以根据改革发展的需要，组织本行政区域内各级人民代表大会常务委员会备案审查工作机构，
可选组织及规划
-/
def check_9e5d8d8cfb92_27 : Rule := ⟨"省、设区的市人民代表大会常务委员会备案审查工作机构", none, some "根据改革发展的需要", .organization, "组织", "本行政区域内各级人民代表大会常务委员会备案审查工作机构"⟩
theorem rule_9e5d8d8cfb92_27 (e : Evidence) (c : Claim) :
    review check_9e5d8d8cfb92_27 e c = .supported ↔ supported check_9e5d8d8cfb92_27 e c :=
  supported_iff check_9e5d8d8cfb92_27 e c
example : tests check_9e5d8d8cfb92_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十四条（节选）　补选县、乡两级人民代表大会代表时，主持者可以组织代表候选人与选民见面，
可选组织及规划
-/
def check_85a0262c198f_64 : Rule := ⟨"补选县、乡两级人民代表大会代表时，主持者", none, none, .organization, "组织", "代表候选人与选民见面"⟩
theorem rule_85a0262c198f_64 (e : Evidence) (c : Claim) :
    review check_85a0262c198f_64 e c = .supported ↔ supported check_85a0262c198f_64 e c :=
  supported_iff check_85a0262c198f_64 e c
example : tests check_85a0262c198f_64 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府依法可以要求占用耕地的单位将所占用耕地耕作层的土壤剥离用于新开垦耕地、劣质地或者其他耕地的土壤改良，
可选申请及提议
-/
def check_9ab3ca9b6267_29 : Rule := ⟨"设区的市、县（市、区）人民政府依法", none, none, .request, "要求", "占用耕地的单位将所占用耕地耕作层的土壤剥离用于新开垦耕地、劣质地或者其他耕地的土壤改良"⟩
theorem rule_9ab3ca9b6267_29 (e : Evidence) (c : Claim) :
    review check_9ab3ca9b6267_29 e c = .supported ↔ supported check_9ab3ca9b6267_29 e c :=
  supported_iff check_9ab3ca9b6267_29 e c
example : tests check_9ab3ca9b6267_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十三条（节选）　县级以上地方人民政府可以根据国家规定编制土地储备规划和计划，
可选组织及规划
-/
def check_9ab3ca9b6267_63 : Rule := ⟨"县级以上地方人民政府", none, some "根据国家规定", .organization, "编制", "土地储备规划和计划"⟩
theorem rule_9ab3ca9b6267_63 (e : Evidence) (c : Claim) :
    review check_9ab3ca9b6267_63 e c = .supported ↔ supported check_9ab3ca9b6267_63 e c :=
  supported_iff check_9ab3ca9b6267_63 e c
example : tests check_9ab3ca9b6267_63 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第三十条（节选）　对本行政区域特别重大自然灾害，具有独立存史价值的重大事件、活动，以及独特的地域文化、地情特色，县级以上地方人民政府可以决定编纂地方专题志书。
可选决策程序
-/
def check_d1b8ff1eb0d5_30 : Rule := ⟨"对本行政区域特别重大自然灾害，具有独立存史价值的重大事件、活动，以及独特的地域文化、地情特色，县级以上地方人民政府", none, none, .decision, "决定", "编纂地方专题志书"⟩
theorem rule_d1b8ff1eb0d5_30 (e : Evidence) (c : Claim) :
    review check_d1b8ff1eb0d5_30 e c = .supported ↔ supported check_d1b8ff1eb0d5_30 e c :=
  supported_iff check_d1b8ff1eb0d5_30 e c
example : tests check_d1b8ff1eb0d5_30 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第二十三条（节选）　因上级人民政府制定的城乡规划发生变更提出修改乡规划、村庄规划要求，或者乡规划、村庄规划的审批机关经组织论证后认为确需修改规划的，可以修改乡规划、村庄规划。
可选决策程序
-/
def check_29cc7912d1b1_23 : Rule := ⟨"因上级人民政府制定的城乡规划发生变更提出修改乡规划、村庄规划要求，或者乡规划、村庄规划的审批机关经组织论证后认为确需修改规划的，", none, none, .decision, "修改", "乡规划、村庄规划"⟩
theorem rule_29cc7912d1b1_23 (e : Evidence) (c : Claim) :
    review check_29cc7912d1b1_23 e c = .supported ↔ supported check_29cc7912d1b1_23 e c :=
  supported_iff check_29cc7912d1b1_23 e c
example : tests check_29cc7912d1b1_23 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第十一条（节选）　本省在严格控制重点大气污染物排放总量、实行排放总量削减计划的前提下，按照有利于总量减少的原则，根据国家有关规定可以进行重点大气污染物排放总量控制指标的排污权交易。
可选办理方式
-/
def check_30fd59594ff7_11 : Rule := ⟨"本省在严格控制重点大气污染物排放总量、实行排放总量削减计划的前提下，按照有利于总量减少的原则，根据国家有关规定", none, none, .method, "进行", "重点大气污染物排放总量控制指标的排污权交易"⟩
theorem rule_30fd59594ff7_11 (e : Evidence) (c : Claim) :
    review check_30fd59594ff7_11 e c = .supported ↔ supported check_30fd59594ff7_11 e c :=
  supported_iff check_30fd59594ff7_11 e c
example : tests check_30fd59594ff7_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二十条（节选）　见义勇为基金会根据章程规定，可以给予见义勇为人员一定数额奖金，
可选办理方式
-/
def check_2e4bcff4c1f2_20 : Rule := ⟨"见义勇为基金会根据章程规定，", none, none, .method, "给予", "见义勇为人员一定数额奖金"⟩
theorem rule_2e4bcff4c1f2_20 (e : Evidence) (c : Claim) :
    review check_2e4bcff4c1f2_20 e c = .supported ↔ supported check_2e4bcff4c1f2_20 e c :=
  supported_iff check_2e4bcff4c1f2_20 e c
example : tests check_2e4bcff4c1f2_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三十九条（节选）　见义勇为人员因保护他人民事权益使自己受到损害的，由侵权人承担民事责任，受益人可以给予适当补偿。
可选办理方式
-/
def check_2e4bcff4c1f2_39 : Rule := ⟨"见义勇为人员因保护他人民事权益使自己受到损害的，由侵权人承担民事责任，受益人", none, none, .method, "给予", "适当补偿"⟩
theorem rule_2e4bcff4c1f2_39 (e : Evidence) (c : Claim) :
    review check_2e4bcff4c1f2_39 e c = .supported ↔ supported check_2e4bcff4c1f2_39 e c :=
  supported_iff check_2e4bcff4c1f2_39 e c
example : tests check_2e4bcff4c1f2_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第六条（节选）　安全生产委员会可以根据本地区重点行业、领域特点，设立安全生产专业委员会，
可选组织及规划
-/
def check_003a0d56f5bc_6 : Rule := ⟨"安全生产委员会", none, some "根据本地区重点行业、领域特点", .organization, "设立", "安全生产专业委员会"⟩
theorem rule_003a0d56f5bc_6 (e : Evidence) (c : Claim) :
    review check_003a0d56f5bc_6 e c = .supported ↔ supported check_003a0d56f5bc_6 e c :=
  supported_iff check_003a0d56f5bc_6 e c
example : tests check_003a0d56f5bc_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十七条（节选）　代表所在单位根据实际情况，可以指派工作人员为代表执行代表职务提供协助。
可选委托、授权及邀请
-/
def check_082aca1a2496_37 : Rule := ⟨"代表所在单位根据实际情况，", none, none, .entrust, "指派", "工作人员为代表执行代表职务提供协助"⟩
theorem rule_082aca1a2496_37 (e : Evidence) (c : Claim) :
    review check_082aca1a2496_37 e c = .supported ↔ supported check_082aca1a2496_37 e c :=
  supported_iff check_082aca1a2496_37 e c
example : tests check_082aca1a2496_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第十八条（节选）　县级以上地方语言文字工作部门根据需要可以聘请有关人员担任监督员，
可选委托、授权及邀请
-/
def check_19eec91bc319_18 : Rule := ⟨"县级以上地方语言文字工作部门根据需要", none, none, .entrust, "聘请", "有关人员担任监督员"⟩
theorem rule_19eec91bc319_18 (e : Evidence) (c : Claim) :
    review check_19eec91bc319_18 e c = .supported ↔ supported check_19eec91bc319_18 e c :=
  supported_iff check_19eec91bc319_18 e c
example : tests check_19eec91bc319_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第六条（节选）　职工较多的城市社区、村可以建立工会。
可选组织及规划
-/
def check_7c677d2a6b44_6 : Rule := ⟨"职工较多的城市社区、村", none, none, .organization, "建立", "工会"⟩
theorem rule_7c677d2a6b44_6 (e : Evidence) (c : Claim) :
    review check_7c677d2a6b44_6 e c = .supported ↔ supported check_7c677d2a6b44_6 e c :=
  supported_iff check_7c677d2a6b44_6 e c
example : tests check_7c677d2a6b44_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十二条（节选）　区域和行业工会组织可以组织职工与本区域、行业内企业代表组织开展集体协商，
可选组织及规划
-/
def check_7c677d2a6b44_12 : Rule := ⟨"区域和行业工会组织", none, none, .organization, "组织", "职工与本区域、行业内企业代表组织开展集体协商"⟩
theorem rule_7c677d2a6b44_12 (e : Evidence) (c : Claim) :
    review check_7c677d2a6b44_12 e c = .supported ↔ supported check_7c677d2a6b44_12 e c :=
  supported_iff check_7c677d2a6b44_12 e c
example : tests check_7c677d2a6b44_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第十九条（节选）　部门、企业和其他社会力量所办学校对教师的考核，可以根据教育行政部门的考核办法制定具体考核措施。
可选组织及规划
-/
def check_59e9445b233c_19 : Rule := ⟨"部门、企业和其他社会力量所办学校对教师的考核，", none, some "根据教育行政部门的考核办法", .organization, "制定", "具体考核措施"⟩
theorem rule_59e9445b233c_19 (e : Evidence) (c : Claim) :
    review check_59e9445b233c_19 e c = .supported ↔ supported check_59e9445b233c_19 e c :=
  supported_iff check_59e9445b233c_19 e c
example : tests check_59e9445b233c_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第二十一条（节选）　地方各级人民政府和教育行政部门可以设立教师教学科研专项经费，
可选组织及规划
-/
def check_59e9445b233c_21 : Rule := ⟨"地方各级人民政府和教育行政部门", none, none, .organization, "设立", "教师教学科研专项经费"⟩
theorem rule_59e9445b233c_21 (e : Evidence) (c : Claim) :
    review check_59e9445b233c_21 e c = .supported ↔ supported check_59e9445b233c_21 e c :=
  supported_iff check_59e9445b233c_21 e c
example : tests check_59e9445b233c_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第二十六条（节选）　凡到建制镇以下（不含建制镇）农村中小学、成人学校从事教育教学工作的中专以上（含中专）毕业生，可以直接享受定级工资，
可选办理方式
-/
def check_59e9445b233c_26 : Rule := ⟨"凡到建制镇以下（不含建制镇）农村中小学、成人学校从事教育教学工作的中专以上（含中专）毕业生，", none, some "直接", .method, "享受", "定级工资"⟩
theorem rule_59e9445b233c_26 (e : Evidence) (c : Claim) :
    review check_59e9445b233c_26 e c = .supported ↔ supported check_59e9445b233c_26 e c :=
  supported_iff check_59e9445b233c_26 e c
example : tests check_59e9445b233c_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第七条（节选）　乡镇人民政府（街道办事处）可以确定相关机构或者指定专职、兼职人员负责林业相关工作。
可选决策程序
-/
def check_00d744c7fbe9_7 : Rule := ⟨"乡镇人民政府（街道办事处）", none, none, .decision, "确定", "相关机构或者指定专职、兼职人员负责林业相关工作"⟩
theorem rule_00d744c7fbe9_7 (e : Evidence) (c : Claim) :
    review check_00d744c7fbe9_7 e c = .supported ↔ supported check_00d744c7fbe9_7 e c :=
  supported_iff check_00d744c7fbe9_7 e c
example : tests check_00d744c7fbe9_7 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第十九条（节选）　商品林由经营者依法自主经营，在不破坏生态的前提下，可以采取集约化经营措施，
可选办理方式
-/
def check_00d744c7fbe9_19 : Rule := ⟨"商品林由经营者依法自主经营，在不破坏生态的前提下，", none, none, .method, "采取", "集约化经营措施"⟩
theorem rule_00d744c7fbe9_19 (e : Evidence) (c : Claim) :
    review check_00d744c7fbe9_19 e c = .supported ↔ supported check_00d744c7fbe9_19 e c :=
  supported_iff check_00d744c7fbe9_19 e c
example : tests check_00d744c7fbe9_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第三十九条（节选）　县级以上地方人民政府可以设立母婴保健医学技术鉴定委员会，
可选组织及规划
-/
def check_74545fd0383b_39 : Rule := ⟨"县级以上地方人民政府", none, none, .organization, "设立", "母婴保健医学技术鉴定委员会"⟩
theorem rule_74545fd0383b_39 (e : Evidence) (c : Claim) :
    review check_74545fd0383b_39 e c = .supported ↔ supported check_74545fd0383b_39 e c :=
  supported_iff check_74545fd0383b_39 e c
example : tests check_74545fd0383b_39 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96
原文节选
第九条（节选）　宣誓仪式可以邀请人民代表大会代表、人民代表大会常务委员会组成人员和有关单位的人员、社会公众参加。
可选委托、授权及邀请
-/
def check_03ca84255abe_9 : Rule := ⟨"宣誓仪式", none, none, .entrust, "邀请", "人民代表大会代表、人民代表大会常务委员会组成人员和有关单位的人员、社会公众参加"⟩
theorem rule_03ca84255abe_9 (e : Evidence) (c : Claim) :
    review check_03ca84255abe_9 e c = .supported ↔ supported check_03ca84255abe_9 e c :=
  supported_iff check_03ca84255abe_9 e c
example : tests check_03ca84255abe_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十八条（节选）　台湾同胞投资企业可以申请高新技术企业认定，
可选申请及提议
-/
def check_d012392b9e7c_18 : Rule := ⟨"台湾同胞投资企业", none, none, .request, "申请", "高新技术企业认定"⟩
theorem rule_d012392b9e7c_18 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_18 e c = .supported ↔ supported check_d012392b9e7c_18 e c :=
  supported_iff check_d012392b9e7c_18 e c
example : tests check_d012392b9e7c_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第十一条（节选）　劳动法律监督委员会可以根据工作需要，聘请社会有关方面代表和专家担任顾问。
可选委托、授权及邀请
-/
def check_9ceba6c05c3d_11 : Rule := ⟨"劳动法律监督委员会", none, some "根据工作需要", .entrust, "聘请", "社会有关方面代表和专家担任顾问"⟩
theorem rule_9ceba6c05c3d_11 (e : Evidence) (c : Claim) :
    review check_9ceba6c05c3d_11 e c = .supported ↔ supported check_9ceba6c05c3d_11 e c :=
  supported_iff check_9ceba6c05c3d_11 e c
example : tests check_9ceba6c05c3d_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第十九条（节选）　作出处理意见前，工会可以根据需要征求职工、用人单位、企业代表组织、政府有关部门和专家学者的意见。
可选办理方式
-/
def check_9ceba6c05c3d_19 : Rule := ⟨"作出处理意见前，工会", none, some "根据需要", .method, "征求", "职工、用人单位、企业代表组织、政府有关部门和专家学者的意见"⟩
theorem rule_9ceba6c05c3d_19 (e : Evidence) (c : Claim) :
    review check_9ceba6c05c3d_19 e c = .supported ↔ supported check_9ceba6c05c3d_19 e c :=
  supported_iff check_9ceba6c05c3d_19 e c
example : tests check_9ceba6c05c3d_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第四十一条（节选）　县级以上地方人民政府可以组织市场监督管理部门、广告审查机关以及相关管理部门，
可选组织及规划
-/
def check_48cf6f57df5d_41 : Rule := ⟨"县级以上地方人民政府", none, none, .organization, "组织", "市场监督管理部门、广告审查机关以及相关管理部门"⟩
theorem rule_48cf6f57df5d_41 (e : Evidence) (c : Claim) :
    review check_48cf6f57df5d_41 e c = .supported ↔ supported check_48cf6f57df5d_41 e c :=
  supported_iff check_48cf6f57df5d_41 e c
example : tests check_48cf6f57df5d_41 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第三十一条（节选）　合同可以使用国家和省发布的示范文本。
可选办理方式
-/
def check_1c8035c2d78a_31 : Rule := ⟨"合同", none, none, .method, "使用", "国家和省发布的示范文本"⟩
theorem rule_1c8035c2d78a_31 (e : Evidence) (c : Claim) :
    review check_1c8035c2d78a_31 e c = .supported ↔ supported check_1c8035c2d78a_31 e c :=
  supported_iff check_1c8035c2d78a_31 e c
example : tests check_1c8035c2d78a_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十三条（节选）　招标人可以根据招标项目特点选择采用资格预审或者资格后审方式，
可选办理方式
-/
def check_1f012bf1d8d5_23 : Rule := ⟨"招标人", none, some "根据招标项目特点", .method, "选择", "采用资格预审或者资格后审方式"⟩
theorem rule_1f012bf1d8d5_23 (e : Evidence) (c : Claim) :
    review check_1f012bf1d8d5_23 e c = .supported ↔ supported check_1f012bf1d8d5_23 e c :=
  supported_iff check_1f012bf1d8d5_23 e c
example : tests check_1f012bf1d8d5_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第十一条（节选）　省交通运输主管部门可以决定对全省或者特定区域内的政府还贷公路，
可选决策程序
-/
def check_1fe930c4113d_11 : Rule := ⟨"省交通运输主管部门", none, none, .decision, "决定", "对全省或者特定区域内的政府还贷公路"⟩
theorem rule_1fe930c4113d_11 (e : Evidence) (c : Claim) :
    review check_1fe930c4113d_11 e c = .supported ↔ supported check_1fe930c4113d_11 e c :=
  supported_iff check_1fe930c4113d_11 e c
example : tests check_1fe930c4113d_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第二十五条（节选）　发生公路严重损毁、重大交通事故或者遇有恶劣天气等情形，严重影响车辆安全通行，需要快速疏导、分流交通的，省交通运输主管部门可以决定收费公路临时免费放行车辆。
可选决策程序
-/
def check_1fe930c4113d_25 : Rule := ⟨"发生公路严重损毁、重大交通事故或者遇有恶劣天气等情形，严重影响车辆安全通行，需要快速疏导、分流交通的，省交通运输主管部门", none, none, .decision, "决定", "收费公路临时免费放行车辆"⟩
theorem rule_1fe930c4113d_25 (e : Evidence) (c : Claim) :
    review check_1fe930c4113d_25 e c = .supported ↔ supported check_1fe930c4113d_25 e c :=
  supported_iff check_1fe930c4113d_25 e c
example : tests check_1fe930c4113d_25 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十三条（节选）　中国（江苏）自由贸易试验区在国家数据分类分级保护制度框架下，可以自行制定区内需要纳入数据出境安全评估、个人信息出境标准合同、个人信息保护认证管理范围的数据清单，
可选组织及规划
-/
def check_6b8312be9606_43 : Rule := ⟨"中国（江苏）自由贸易试验区在国家数据分类分级保护制度框架下，", none, some "自行", .organization, "制定", "区内需要纳入数据出境安全评估、个人信息出境标准合同、个人信息保护认证管理范围的数据清单"⟩
theorem rule_6b8312be9606_43 (e : Evidence) (c : Claim) :
    review check_6b8312be9606_43 e c = .supported ↔ supported check_6b8312be9606_43 e c :=
  supported_iff check_6b8312be9606_43 e c
example : tests check_6b8312be9606_43 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十九条（节选）　根据本地区历史发展沿革及地下文物分布的状况，省人民政府可以组织文物等行政部门经过勘查核实后划定地下文物埋藏区，
可选组织及规划
-/
def check_42e7901bd425_19 : Rule := ⟨"根据本地区历史发展沿革及地下文物分布的状况，省人民政府", none, none, .organization, "组织", "文物等行政部门经过勘查核实后划定地下文物埋藏区"⟩
theorem rule_42e7901bd425_19 (e : Evidence) (c : Claim) :
    review check_42e7901bd425_19 e c = .supported ↔ supported check_42e7901bd425_19 e c :=
  supported_iff check_42e7901bd425_19 e c
example : tests check_42e7901bd425_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第二十二条（节选）　因配合建设工程而进行的考古发掘，省文物行政部门可以委托有条件的设区的市文物行政部门组织相关考古发掘单位进行。
可选委托、授权及邀请
-/
def check_42e7901bd425_22 : Rule := ⟨"因配合建设工程而进行的考古发掘，省文物行政部门", none, none, .entrust, "委托", "有条件的设区的市文物行政部门组织相关考古发掘单位进行"⟩
theorem rule_42e7901bd425_22 (e : Evidence) (c : Claim) :
    review check_42e7901bd425_22 e c = .supported ↔ supported check_42e7901bd425_22 e c :=
  supported_iff check_42e7901bd425_22 e c
example : tests check_42e7901bd425_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第二十八条（节选）　国家机关、事业单位、国有企业的公务活动和工会组织的职工疗养休养活动，可以通过政府采购、购买服务等方式委托符合条件的旅行社、乡村旅游经营者按照有关规定提供交通、食宿、会务等服务。
可选办理方式
-/
def check_744ed1c0d3b9_28 : Rule := ⟨"国家机关、事业单位、国有企业的公务活动和工会组织的职工疗养休养活动，", none, none, .method, "通过", "政府采购、购买服务等方式委托符合条件的旅行社、乡村旅游经营者按照有关规定提供交通、食宿、会务等服务"⟩
theorem rule_744ed1c0d3b9_28 (e : Evidence) (c : Claim) :
    review check_744ed1c0d3b9_28 e c = .supported ↔ supported check_744ed1c0d3b9_28 e c :=
  supported_iff check_744ed1c0d3b9_28 e c
example : tests check_744ed1c0d3b9_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十三条（节选）　对非法使用的无线电频率，无线电管理部门可以采取必要的技术性阻断措施。
可选办理方式
-/
def check_e2af60b177f9_23 : Rule := ⟨"对非法使用的无线电频率，无线电管理部门", none, none, .method, "采取", "必要的技术性阻断措施"⟩
theorem rule_e2af60b177f9_23 (e : Evidence) (c : Claim) :
    review check_e2af60b177f9_23 e c = .supported ↔ supported check_e2af60b177f9_23 e c :=
  supported_iff check_e2af60b177f9_23 e c
example : tests check_e2af60b177f9_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第二十七条（节选）　因特殊原因不能填写选票的选民，可以要求公共代写人代为填写。
可选申请及提议
-/
def check_64d5cea611c1_27 : Rule := ⟨"因特殊原因不能填写选票的选民，", none, none, .request, "要求", "公共代写人代为填写"⟩
theorem rule_64d5cea611c1_27 (e : Evidence) (c : Claim) :
    review check_64d5cea611c1_27 e c = .supported ↔ supported check_64d5cea611c1_27 e c :=
  supported_iff check_64d5cea611c1_27 e c
example : tests check_64d5cea611c1_27 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第四十二条（节选）　法律援助机构之间可以根据需要建立法律援助办案互助机制，
可选组织及规划
-/
def check_32614bfcebe5_42 : Rule := ⟨"法律援助机构之间", none, some "根据需要", .organization, "建立", "法律援助办案互助机制"⟩
theorem rule_32614bfcebe5_42 (e : Evidence) (c : Claim) :
    review check_32614bfcebe5_42 e c = .supported ↔ supported check_32614bfcebe5_42 e c :=
  supported_iff check_32614bfcebe5_42 e c
example : tests check_32614bfcebe5_42 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第五条（节选）　其他设区的市、县（市、区）人民政府可以根据本行政区海洋经济发展情况，建立相应协调机制，
可选组织及规划
-/
def check_0a7fe08d0cdf_5 : Rule := ⟨"其他设区的市、县（市、区）人民政府", none, some "根据本行政区海洋经济发展情况", .organization, "建立", "相应协调机制"⟩
theorem rule_0a7fe08d0cdf_5 (e : Evidence) (c : Claim) :
    review check_0a7fe08d0cdf_5 e c = .supported ↔ supported check_0a7fe08d0cdf_5 e c :=
  supported_iff check_0a7fe08d0cdf_5 e c
example : tests check_0a7fe08d0cdf_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第八十一条（节选）　旧住宅小区改造整治中，经有利害关系的业主同意，并经法定程序批准可以建设物业服务用房和一定比例的物业服务经营性用房。
可选组织及规划
-/
def check_4ba1afce5484_81 : Rule := ⟨"旧住宅小区改造整治中，经有利害关系的业主同意，并经法定程序批准", some "经有利害关系的业主同意", none, .organization, "建设", "物业服务用房和一定比例的物业服务经营性用房"⟩
theorem rule_4ba1afce5484_81 (e : Evidence) (c : Claim) :
    review check_4ba1afce5484_81 e c = .supported ↔ supported check_4ba1afce5484_81 e c :=
  supported_iff check_4ba1afce5484_81 e c
example : tests check_4ba1afce5484_81 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十四条（节选）　县级以上地方人民政府根据生态建设的需要，在生态区位重要或者生态环境脆弱的区域，可以通过依法受让、租赁等方式取得非国有的森林、林木以及林地使用权，
可选办理方式
-/
def check_d0f5e6a79d4f_14 : Rule := ⟨"县级以上地方人民政府根据生态建设的需要，在生态区位重要或者生态环境脆弱的区域，", none, none, .method, "通过", "依法受让、租赁等方式取得非国有的森林、林木以及林地使用权"⟩
theorem rule_d0f5e6a79d4f_14 (e : Evidence) (c : Claim) :
    review check_d0f5e6a79d4f_14 e c = .supported ↔ supported check_d0f5e6a79d4f_14 e c :=
  supported_iff check_d0f5e6a79d4f_14 e c
example : tests check_d0f5e6a79d4f_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十九条（节选）　生态环境损害事实清楚、责任认定无争议、损害结果较小的可以适用专家意见、综合认定等简易评估认定和简易磋商程序。
可选办理方式
-/
def check_494db03361b4_49 : Rule := ⟨"生态环境损害事实清楚、责任认定无争议、损害结果较小的", none, none, .method, "适用", "专家意见、综合认定等简易评估认定和简易磋商程序"⟩
theorem rule_494db03361b4_49 (e : Evidence) (c : Claim) :
    review check_494db03361b4_49 e c = .supported ↔ supported check_494db03361b4_49 e c :=
  supported_iff check_494db03361b4_49 e c
example : tests check_494db03361b4_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第三十三条（节选）　对参与源网荷储友好互动的存量电力用户，供电企业依法履行相关手续后，可以实施负荷分类改造。
可选办理方式
-/
def check_f19cabe5c762_33 : Rule := ⟨"对参与源网荷储友好互动的存量电力用户，供电企业依法履行相关手续后，", none, none, .method, "实施", "负荷分类改造"⟩
theorem rule_f19cabe5c762_33 (e : Evidence) (c : Claim) :
    review check_f19cabe5c762_33 e c = .supported ↔ supported check_f19cabe5c762_33 e c :=
  supported_iff check_f19cabe5c762_33 e c
example : tests check_f19cabe5c762_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第十四条（节选）　对完成计算机软件著作权登记、软件产品登记的组织和个人，可以按照规定给予奖励。
可选办理方式
-/
def check_62f02681b3e1_14 : Rule := ⟨"对完成计算机软件著作权登记、软件产品登记的组织和个人，", none, some "按照规定", .method, "给予", "奖励"⟩
theorem rule_62f02681b3e1_14 (e : Evidence) (c : Claim) :
    review check_62f02681b3e1_14 e c = .supported ↔ supported check_62f02681b3e1_14 e c :=
  supported_iff check_62f02681b3e1_14 e c
example : tests check_62f02681b3e1_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十条（节选）　知识产权权利人依法可以采取入股、转让、许可、质押等方式运用知识产权。
可选办理方式
-/
def check_62f02681b3e1_20 : Rule := ⟨"知识产权权利人依法", none, none, .method, "采取", "入股、转让、许可、质押等方式运用知识产权"⟩
theorem rule_62f02681b3e1_20 (e : Evidence) (c : Claim) :
    review check_62f02681b3e1_20 e c = .supported ↔ supported check_62f02681b3e1_20 e c :=
  supported_iff check_62f02681b3e1_20 e c
example : tests check_62f02681b3e1_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第十一条（节选）　达到城镇职工法定退休年龄时，职工基本养老保险缴费年限不满十五年的进城务工的农村居民，可以申请延长缴费至满十五年享受城镇职工基本养老保险待遇；
可选申请及提议
-/
def check_5503d16dbad6_11 : Rule := ⟨"达到城镇职工法定退休年龄时，职工基本养老保险缴费年限不满十五年的进城务工的农村居民，", none, none, .request, "申请", "延长缴费至满十五年享受城镇职工基本养老保险待遇"⟩
theorem rule_5503d16dbad6_11 (e : Evidence) (c : Claim) :
    review check_5503d16dbad6_11 e c = .supported ↔ supported check_5503d16dbad6_11 e c :=
  supported_iff check_5503d16dbad6_11 e c
example : tests check_5503d16dbad6_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第六十七条（节选）　县级以上地方人民政府可以设立创新创业投资引导基金或者风险投资资金，
可选组织及规划
-/
def check_1ee820d50066_67 : Rule := ⟨"县级以上地方人民政府", none, none, .organization, "设立", "创新创业投资引导基金或者风险投资资金"⟩
theorem rule_1ee820d50066_67 (e : Evidence) (c : Claim) :
    review check_1ee820d50066_67 e c = .supported ↔ supported check_1ee820d50066_67 e c :=
  supported_iff check_1ee820d50066_67 e c
example : tests check_1ee820d50066_67 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十条（节选）　机关、企业事业单位以及有关团体可以依照中国红十字会章程申请参加红十字会，
可选议事与提交程序
-/
def check_b65dfe32da79_10 : Rule := ⟨"机关、企业事业单位以及有关团体", none, some "依照中国红十字会章程申请", .convene, "参加", "红十字会"⟩
theorem rule_b65dfe32da79_10 (e : Evidence) (c : Claim) :
    review check_b65dfe32da79_10 e c = .supported ↔ supported check_b65dfe32da79_10 e c :=
  supported_iff check_b65dfe32da79_10 e c
example : tests check_b65dfe32da79_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第五十一条（节选）　对侵害红色资源、保护不力、利用不当等损害国家利益、社会公共利益的行为，检察机关可以依法提起公益诉讼。
可选申请及提议
-/
def check_0b778cd6cc46_51 : Rule := ⟨"对侵害红色资源、保护不力、利用不当等损害国家利益、社会公共利益的行为，检察机关", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_0b778cd6cc46_51 (e : Evidence) (c : Claim) :
    review check_0b778cd6cc46_51 e c = .supported ↔ supported check_0b778cd6cc46_51 e c :=
  supported_iff check_0b778cd6cc46_51 e c
example : tests check_0b778cd6cc46_51 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第四十八条（节选）　老年人与家庭成员因赡养、扶养或者房屋、财产发生纠纷，可以申请人民调解委员会调解，
可选申请及提议
-/
def check_a0eebf2a4b94_48 : Rule := ⟨"老年人与家庭成员因赡养、扶养或者房屋、财产发生纠纷，", none, none, .request, "申请", "人民调解委员会调解"⟩
theorem rule_a0eebf2a4b94_48 (e : Evidence) (c : Claim) :
    review check_a0eebf2a4b94_48 e c = .supported ↔ supported check_a0eebf2a4b94_48 e c :=
  supported_iff check_a0eebf2a4b94_48 e c
example : tests check_a0eebf2a4b94_48 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第十五条（节选）　行政机关根据法律、法规、规章的规定，结合实际工作需要，可以委托其他行政机关或者具有管理公共事务职能的组织行使其行政职权。
可选委托、授权及邀请
-/
def check_9058c6e11002_15 : Rule := ⟨"行政机关根据法律、法规、规章的规定，结合实际工作需要，", none, none, .entrust, "委托", "其他行政机关或者具有管理公共事务职能的组织行使其行政职权"⟩
theorem rule_9058c6e11002_15 (e : Evidence) (c : Claim) :
    review check_9058c6e11002_15 e c = .supported ↔ supported check_9058c6e11002_15 e c :=
  supported_iff check_9058c6e11002_15 e c
example : tests check_9058c6e11002_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十八条（节选）　对事实清楚、权利义务关系明确、争议不大或者所涉赔偿、补偿数额较小的民事纠纷或者行政争议，经双方当事人同意，行政调解可以适用简易程序。
可选办理方式
-/
def check_9058c6e11002_138 : Rule := ⟨"对事实清楚、权利义务关系明确、争议不大或者所涉赔偿、补偿数额较小的民事纠纷或者行政争议，经双方当事人同意，行政调解", some "经双方当事人同意", none, .method, "适用", "简易程序"⟩
theorem rule_9058c6e11002_138 (e : Evidence) (c : Claim) :
    review check_9058c6e11002_138 e c = .supported ↔ supported check_9058c6e11002_138 e c :=
  supported_iff check_9058c6e11002_138 e c
example : tests check_9058c6e11002_138 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百五十二条（节选）　单次投诉举报人人数众多的，可以委托共同代理人，
可选委托、授权及邀请
-/
def check_9058c6e11002_152 : Rule := ⟨"单次投诉举报人人数众多的，", none, none, .entrust, "委托", "共同代理人"⟩
theorem rule_9058c6e11002_152 (e : Evidence) (c : Claim) :
    review check_9058c6e11002_152 e c = .supported ↔ supported check_9058c6e11002_152 e c :=
  supported_iff check_9058c6e11002_152 e c
example : tests check_9058c6e11002_152 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第二十四条（节选）　旅游客运按照国家有关规定可以实行定线营运或者非定线营运。
可选办理方式
-/
def check_11c787d5efb1_24 : Rule := ⟨"旅游客运按照国家有关规定", none, none, .method, "实行", "定线营运或者非定线营运"⟩
theorem rule_11c787d5efb1_24 (e : Evidence) (c : Claim) :
    review check_11c787d5efb1_24 e c = .supported ↔ supported check_11c787d5efb1_24 e c :=
  supported_iff check_11c787d5efb1_24 e c
example : tests check_11c787d5efb1_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第十五条（节选）　地震监测站点建设可以利用废弃或者闲置的油井、矿井、钻井和其他地下工程等设施，
可选办理方式
-/
def check_63d1cbdae674_15 : Rule := ⟨"地震监测站点建设", none, none, .method, "利用", "废弃或者闲置的油井、矿井、钻井和其他地下工程等设施"⟩
theorem rule_63d1cbdae674_15 (e : Evidence) (c : Claim) :
    review check_63d1cbdae674_15 e c = .supported ↔ supported check_63d1cbdae674_15 e c :=
  supported_iff check_63d1cbdae674_15 e c
example : tests check_63d1cbdae674_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五十条（节选）　集体协商发生争议，致使集体协商无法正常进行的，任何一方都可以提请人力资源社会保障部门协调处理。
可选议事与提交程序
-/
def check_7456336c1af2_50 : Rule := ⟨"集体协商发生争议，致使集体协商无法正常进行的，任何一方都", none, none, .convene, "提请", "人力资源社会保障部门协调处理"⟩
theorem rule_7456336c1af2_50 (e : Evidence) (c : Claim) :
    review check_7456336c1af2_50 e c = .supported ↔ supported check_7456336c1af2_50 e c :=
  supported_iff check_7456336c1af2_50 e c
example : tests check_7456336c1af2_50 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
