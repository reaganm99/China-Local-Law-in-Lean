import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十一条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_f76d631a3164_21 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_f76d631a3164_21 (e : Evidence) :
    review check_f76d631a3164_21 e = .unmet ↔ deficient check_f76d631a3164_21 e :=
  gap_iff check_f76d631a3164_21 e
example : tests check_f76d631a3164_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十五条（节选）　对列入常务委员会会议议程的议案，提议案机关、提议案人、有关专门委员会、常务委员会有关工作机构应当提供相关资料。
文书及材料核对
-/
def check_0328901fc30f_15 : Rule := ⟨"对列入常务委员会会议议程的议案，提议案机关、提议案人、有关专门委员会、常务委员会有关工作机构", .submit, none, "提供", "相关资料", []⟩
theorem rule_0328901fc30f_15 (e : Evidence) :
    review check_0328901fc30f_15 e = .unmet ↔ deficient check_0328901fc30f_15 e :=
  gap_iff check_0328901fc30f_15 e
example : tests check_0328901fc30f_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十九条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_0328901fc30f_29 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_0328901fc30f_29 (e : Evidence) :
    review check_0328901fc30f_29 e = .unmet ↔ deficient check_0328901fc30f_29 e :=
  gap_iff check_0328901fc30f_29 e
example : tests check_0328901fc30f_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十三条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_54d1c01650ec_53 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_54d1c01650ec_53 (e : Evidence) :
    review check_54d1c01650ec_53 e = .unmet ↔ deficient check_54d1c01650ec_53 e :=
  gap_iff check_54d1c01650ec_53 e
example : tests check_54d1c01650ec_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十九条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_54d1c01650ec_59 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_54d1c01650ec_59 (e : Evidence) :
    review check_54d1c01650ec_59 e = .unmet ↔ deficient check_54d1c01650ec_59 e :=
  gap_iff check_54d1c01650ec_59 e
example : tests check_54d1c01650ec_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第二十九条（节选）　对实行审批与监管分离的事项，设区的市、县（市、区）人民政府应当明确行政审批服务部门、行业主管部门、跨领域跨部门综合行政执法部门的职责边界，
明确事项核对
-/
def check_6c39065599ce_29 : Rule := ⟨"对实行审批与监管分离的事项，设区的市、县（市、区）人民政府", .specify, none, "明确", "行政审批服务部门、行业主管部门、跨领域跨部门综合行政执法部门的职责边界", []⟩
theorem rule_6c39065599ce_29 (e : Evidence) :
    review check_6c39065599ce_29 e = .unmet ↔ deficient check_6c39065599ce_29 e :=
  gap_iff check_6c39065599ce_29 e
example : tests check_6c39065599ce_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第十四条（节选）　农村集体经济组织直接经营集体资产的，必须明确经营责任、经营目标，
明确事项核对
-/
def check_d4b877a29718_14 : Rule := ⟨"农村集体经济组织直接经营集体资产的，", .specify, none, "明确", "经营责任、经营目标", []⟩
theorem rule_d4b877a29718_14 (e : Evidence) :
    review check_d4b877a29718_14 e = .unmet ↔ deficient check_d4b877a29718_14 e :=
  gap_iff check_d4b877a29718_14 e
example : tests check_d4b877a29718_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十二条（节选）　建立劳动关系应当订立书面劳动合同；
签署事项核对
-/
def check_7912c8cb29ce_12 : Rule := ⟨"建立劳动关系", .sign, none, "订立", "书面劳动合同", []⟩
theorem rule_7912c8cb29ce_12 (e : Evidence) :
    review check_7912c8cb29ce_12 e = .unmet ↔ deficient check_7912c8cb29ce_12 e :=
  gap_iff check_7912c8cb29ce_12 e
example : tests check_7912c8cb29ce_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十一条（节选）　省人民代表大会常务委员会在对报请批准的设区的市的地方性法规进行审查时，发现其同省人民政府的规章相抵触的，应当作出处理决定。
文书及材料核对
-/
def check_0a3ad8d73c99_61 : Rule := ⟨"省人民代表大会常务委员会在对报请批准的设区的市的地方性法规进行审查时，发现其同省人民政府的规章相抵触的，", .submit, none, "作出", "处理决定", []⟩
theorem rule_0a3ad8d73c99_61 (e : Evidence) :
    review check_0a3ad8d73c99_61 e = .unmet ↔ deficient check_0a3ad8d73c99_61 e :=
  gap_iff check_0a3ad8d73c99_61 e
example : tests check_0a3ad8d73c99_61 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十九条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_23bea56af515_19 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_23bea56af515_19 (e : Evidence) :
    review check_23bea56af515_19 e = .unmet ↔ deficient check_23bea56af515_19 e :=
  gap_iff check_23bea56af515_19 e
example : tests check_23bea56af515_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十条（节选）　罢免案应当写明罢免的理由。
明示记载内容核对
-/
def check_23bea56af515_20 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的理由", []⟩
theorem rule_23bea56af515_20 (e : Evidence) :
    review check_23bea56af515_20 e = .unmet ↔ deficient check_23bea56af515_20 e :=
  gap_iff check_23bea56af515_20 e
example : tests check_23bea56af515_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第十五条（节选）　自然资源主管部门对建设用地、建筑工程提出的规划条件、规划设计要求，应当包含建筑节能的内容。
明确事项核对
-/
def check_0962f592862f_15 : Rule := ⟨"自然资源主管部门对建设用地、建筑工程提出的规划条件、规划设计要求，", .specify, none, "包含", "建筑节能的内容", []⟩
theorem rule_0962f592862f_15 (e : Evidence) :
    review check_0962f592862f_15 e = .unmet ↔ deficient check_0962f592862f_15 e :=
  gap_iff check_0962f592862f_15 e
example : tests check_0962f592862f_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第十七条（节选）　设计企业编制的设计方案应当包括建筑节能设计专项说明，
明确事项核对
-/
def check_0962f592862f_17 : Rule := ⟨"设计企业编制的设计方案", .specify, none, "包括", "建筑节能设计专项说明", []⟩
theorem rule_0962f592862f_17 (e : Evidence) :
    review check_0962f592862f_17 e = .unmet ↔ deficient check_0962f592862f_17 e :=
  gap_iff check_0962f592862f_17 e
example : tests check_0962f592862f_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第九条（节选）　委托方与受托方应当签订委托协议，
签署事项核对
-/
def check_ccd185ade6df_9 : Rule := ⟨"委托方与受托方", .sign, none, "签订", "委托协议", []⟩
theorem rule_ccd185ade6df_9 (e : Evidence) :
    review check_ccd185ade6df_9 e = .unmet ↔ deficient check_ccd185ade6df_9 e :=
  gap_iff check_ccd185ade6df_9 e
example : tests check_ccd185ade6df_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第三十七条（节选）　承包治理荒山、荒沟、荒丘、荒滩和承包水土流失严重地区农村土地的，在依法签订的土地承包合同中应当包括预防和治理水土流失责任的内容。
明确事项核对
-/
def check_30cb59a90895_37 : Rule := ⟨"承包治理荒山、荒沟、荒丘、荒滩和承包水土流失严重地区农村土地的，在依法签订的土地承包合同中", .specify, none, "包括", "预防和治理水土流失责任的内容", []⟩
theorem rule_30cb59a90895_37 (e : Evidence) :
    review check_30cb59a90895_37 e = .unmet ↔ deficient check_30cb59a90895_37 e :=
  gap_iff check_30cb59a90895_37 e
example : tests check_30cb59a90895_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十五条（节选）　罚款必须出具省财政部门统一制发的罚款收据，
文书及材料核对
-/
def check_4a8782d81a4a_15 : Rule := ⟨"罚款", .submit, none, "出具", "省财政部门统一制发的罚款收据", []⟩
theorem rule_4a8782d81a4a_15 (e : Evidence) :
    review check_4a8782d81a4a_15 e = .unmet ↔ deficient check_4a8782d81a4a_15 e :=
  gap_iff check_4a8782d81a4a_15 e
example : tests check_4a8782d81a4a_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第十四条（节选）　劳动合同必须同时附有职业危害有关说明。
附件内容核对
-/
def check_35c975c35eb8_14 : Rule := ⟨"劳动合同", .attach, some "同时", "附有", "职业危害有关说明", []⟩
theorem rule_35c975c35eb8_14 (e : Evidence) :
    review check_35c975c35eb8_14 e = .unmet ↔ deficient check_35c975c35eb8_14 e :=
  gap_iff check_35c975c35eb8_14 e
example : tests check_35c975c35eb8_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第十六条（节选）　安置岗位计划应当明确接收安置单位名称、岗位性质和数量，
明确事项核对
-/
def check_264d51e8f2ad_16 : Rule := ⟨"安置岗位计划", .specify, none, "明确", "接收安置单位名称、岗位性质和数量", []⟩
theorem rule_264d51e8f2ad_16 (e : Evidence) :
    review check_264d51e8f2ad_16 e = .unmet ↔ deficient check_264d51e8f2ad_16 e :=
  gap_iff check_264d51e8f2ad_16 e
example : tests check_264d51e8f2ad_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第十八条（节选）　风景名胜区规划报送审批的材料应当包括社会各界的意见以及意见采纳的情况和未予采纳的理由。
明确事项核对
-/
def check_9e65b85b63f3_18 : Rule := ⟨"风景名胜区规划报送审批的材料", .specify, none, "包括", "社会各界的意见以及意见采纳的情况和未予采纳的理由", []⟩
theorem rule_9e65b85b63f3_18 (e : Evidence) :
    review check_9e65b85b63f3_18 e = .unmet ↔ deficient check_9e65b85b63f3_18 e :=
  gap_iff check_9e65b85b63f3_18 e
example : tests check_9e65b85b63f3_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第十三条（节选）　黄河防汛预案应当包括防汛基本情况、防汛任务、组织指挥与责任分工、队伍组织建设和保障措施等内容。
明确事项核对
-/
def check_cf0311615987_13 : Rule := ⟨"黄河防汛预案", .specify, none, "包括", "防汛基本情况、防汛任务、组织指挥与责任分工、队伍组织建设和保障措施等内容", []⟩
theorem rule_cf0311615987_13 (e : Evidence) :
    review check_cf0311615987_13 e = .unmet ↔ deficient check_cf0311615987_13 e :=
  gap_iff check_cf0311615987_13 e
example : tests check_cf0311615987_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
