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

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第二十四条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_5618bb46c001_24 : Branch := ⟨.d, "不列入会议议程的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_5618bb46c001_24 (e) :
    evaluate check_5618bb46c001_24 e = .opposed ↔ Violated check_5618bb46c001_24 e :=
  conflict_iff _ _
example : tests check_5618bb46c001_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第二十五条（节选）　法规案经主任会议决定列入常务委员会会议议程的，有关的专门委员会应当将报告或者审议意见印发常务委员会会议；
分句条件义务
-/
def check_5618bb46c001_25 : Branch := ⟨.d, "法规案经主任会议决定列入常务委员会会议议程的", "有关的专门委员会", "将报告或者审议意见印发常务委员会会议", ""⟩
theorem rule_5618bb46c001_25 (e) :
    evaluate check_5618bb46c001_25 e = .opposed ↔ Violated check_5618bb46c001_25 e :=
  conflict_iff _ _
example : tests check_5618bb46c001_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三十六条（节选）　监察和法制委员会统一审议法规案时，应当召开全体会议审议；
分句条件义务
-/
def check_5618bb46c001_36 : Branch := ⟨.d, "监察和法制委员会统一审议法规案时", "", "召开全体会议审议", ""⟩
theorem rule_5618bb46c001_36 (e) :
    evaluate check_5618bb46c001_36 e = .opposed ↔ Violated check_5618bb46c001_36 e :=
  conflict_iff _ _
example : tests check_5618bb46c001_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第六十一条（节选）　地方性法规、自治条例和单行条例明确要求有关国家机关对专门事项作出配套具体规定的，有关国家机关应当自地方性法规、自治条例和单行条例施行之日起一年内作出规定；
分句条件义务
-/
def check_5618bb46c001_61 : Branch := ⟨.d, "地方性法规、自治条例和单行条例明确要求有关国家机关对专门事项作出配套具体规定的", "有关国家机关", "自地方性法规、自治条例和单行条例施行之日起一年内作出规定", ""⟩
theorem rule_5618bb46c001_61 (e) :
    evaluate check_5618bb46c001_61 e = .opposed ↔ Violated check_5618bb46c001_61 e :=
  conflict_iff _ _
example : tests check_5618bb46c001_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十五条（节选）　受质询以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_6c7a4130b23d_65 : Branch := ⟨.d, "受质询以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_6c7a4130b23d_65 (e) :
    evaluate check_6c7a4130b23d_65 e = .opposed ↔ Violated check_6c7a4130b23d_65 e :=
  conflict_iff _ _
example : tests check_6c7a4130b23d_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十四条（节选）　学校以外的单位和个人组织未成年人参加公益活动的，应当征得监护人同意；
分句条件义务
-/
def check_503b1aa3c4d5_14 : Branch := ⟨.d, "学校以外的单位和个人组织未成年人参加公益活动的", "", "征得监护人同意", ""⟩
theorem rule_503b1aa3c4d5_14 (e) :
    evaluate check_503b1aa3c4d5_14 e = .opposed ↔ Violated check_503b1aa3c4d5_14 e :=
  conflict_iff _ _
example : tests check_503b1aa3c4d5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第十七条（节选）　城乡规划组织编制机关在编制城乡规划时，应当对历史文化街区、历史建筑以及具有传统建筑艺术、历史文化内涵的具有保护价值的建筑物设立规划专篇，提出保护要求。
分句条件义务
-/
def check_da8b8b846083_17 : Branch := ⟨.d, "城乡规划组织编制机关在编制城乡规划时", "", "对历史文化街区、历史建筑以及具有传统建筑艺术、历史文化内涵的具有保护价值的建筑物设立规划专篇，提出保护要求", ""⟩
theorem rule_da8b8b846083_17 (e) :
    evaluate check_da8b8b846083_17 e = .opposed ↔ Violated check_da8b8b846083_17 e :=
  conflict_iff _ _
example : tests check_da8b8b846083_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十九条（节选）　建设项目核发建设工程规划许可证前，建设单位应当将项目修建性详细规划总平面图、建设工程设计方案在项目建设地点和规划区域的醒目位置设立公示牌进行公示，公示时间为7日。
分句条件义务
-/
def check_da8b8b846083_29 : Branch := ⟨.d, "建设项目核发建设工程规划许可证前", "建设单位", "将项目修建性详细规划总平面图、建设工程设计方案在项目建设地点和规划区域的醒目位置设立公示牌进行公示，公示时间为7日", ""⟩
theorem rule_da8b8b846083_29 (e) :
    evaluate check_da8b8b846083_29 e = .opposed ↔ Violated check_da8b8b846083_29 e :=
  conflict_iff _ _
example : tests check_da8b8b846083_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第三十三条（节选）　建设工程开工建设前，施工单位应当对建设单位建设工程规划许可证进行核实，并按照工程规划许可证的要求进行建设。
条件下的两项义务
-/
def check_da8b8b846083_33 : Branch := ⟨.dd, "建设工程开工建设前", "施工单位", "对建设单位建设工程规划许可证进行核实", "按照工程规划许可证的要求进行建设"⟩
theorem rule_da8b8b846083_33 (e) :
    evaluate check_da8b8b846083_33 e = .opposed ↔ Violated check_da8b8b846083_33 e :=
  conflict_iff _ _
example : tests check_da8b8b846083_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第四十三条（节选）　规划许可内容确需变更的，应当按照规定重新办理批准手续；
分句条件义务
-/
def check_da8b8b846083_43 : Branch := ⟨.d, "规划许可内容确需变更的", "", "按照规定重新办理批准手续", ""⟩
theorem rule_da8b8b846083_43 (e) :
    evaluate check_da8b8b846083_43 e = .opposed ↔ Violated check_da8b8b846083_43 e :=
  conflict_iff _ _
example : tests check_da8b8b846083_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
