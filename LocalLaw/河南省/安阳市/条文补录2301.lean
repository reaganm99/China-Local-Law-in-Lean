import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第十条（节选）　因公共利益需要确需变更的，应当征得教育行政部门同意，按照原审批程序报请批准并向社会公布。
并列公开核对
-/
def check_1854fdbb75aa_10 : Rule := ⟨"因公共利益需要确需变更的，", "征得教育行政部门同意，按照原审批程序报请批准", .audience "向社会", "公布"⟩
theorem rule_1854fdbb75aa_10 (e : Evidence) :
    review check_1854fdbb75aa_10 e = .met ↔ fulfilled check_1854fdbb75aa_10 e :=
  met_iff check_1854fdbb75aa_10 e
example : tests check_1854fdbb75aa_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第十九条（节选）　市、县人民政府水行政主管部门应当会同本级生态环境主管部门和海河水利委员会及其所属管理机构，按照国家和省确定的卫河生态流量目标，制定保障方案并组织实施。
并列行为核对
-/
def check_47cf90c40795_19 : Rule := ⟨"市、县人民政府水行政主管部门", "会同本级生态环境主管部门和海河水利委员会及其所属管理机构，按照国家和省确定的卫河生态流量目标，制定保障方案", .none, "组织实施"⟩
theorem rule_47cf90c40795_19 (e : Evidence) :
    review check_47cf90c40795_19 e = .met ↔ fulfilled check_47cf90c40795_19 e :=
  met_iff check_47cf90c40795_19 e
example : tests check_47cf90c40795_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第三十四条（节选）　市、县（市）、区人民政府应当根据建筑垃圾消纳场所和中转场所建设专项规划，投资建设和经营建筑垃圾消纳场所和中转场所，并向社会公布消纳场所、中转场所具体位置和可消纳量。
并列公开核对
-/
def check_9c84fe52b9f0_34 : Rule := ⟨"市、县（市）、区人民政府", "根据建筑垃圾消纳场所和中转场所建设专项规划，投资建设和经营建筑垃圾消纳场所和中转场所", .audience "向社会", "公布消纳场所、中转场所具体位置和可消纳量"⟩
theorem rule_9c84fe52b9f0_34 (e : Evidence) :
    review check_9c84fe52b9f0_34 e = .met ↔ fulfilled check_9c84fe52b9f0_34 e :=
  met_iff check_9c84fe52b9f0_34 e
example : tests check_9c84fe52b9f0_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第十三条（节选）　编制城市更新专项规划、片区策划方案、年度计划等，应当充分征求社会意见，并向社会公布。
并列公开核对
-/
def check_5c2b80da91fe_13 : Rule := ⟨"编制城市更新专项规划、片区策划方案、年度计划等，", "充分征求社会意见", .audience "向社会", "公布"⟩
theorem rule_5c2b80da91fe_13 (e : Evidence) :
    review check_5c2b80da91fe_13 e = .met ↔ fulfilled check_5c2b80da91fe_13 e :=
  met_iff check_5c2b80da91fe_13 e
example : tests check_5c2b80da91fe_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第二十一条（节选）　红旗渠保护、维修经费和资金，应当专款专用，严格管理，并接受财政、审计部门的监督。
并列行为核对
-/
def check_b7491f1d1ecf_21 : Rule := ⟨"红旗渠保护、维修经费和资金，", "专款专用，严格管理", .none, "接受财政、审计部门的监督"⟩
theorem rule_b7491f1d1ecf_21 (e : Evidence) :
    review check_b7491f1d1ecf_21 e = .met ↔ fulfilled check_b7491f1d1ecf_21 e :=
  met_iff check_b7491f1d1ecf_21 e
example : tests check_b7491f1d1ecf_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第十九条（节选）　在城市雨水行泄通道、易发生内涝路段、地下通道、坑塘和雨水湿地等海绵城市设施建设区域，运营维护责任人应当设置必要的警示标志，并制定应急处理预案。
并列行为核对
-/
def check_91f45789c93e_19 : Rule := ⟨"在城市雨水行泄通道、易发生内涝路段、地下通道、坑塘和雨水湿地等海绵城市设施建设区域，运营维护责任人", "设置必要的警示标志", .none, "制定应急处理预案"⟩
theorem rule_91f45789c93e_19 (e : Evidence) :
    review check_91f45789c93e_19 e = .met ↔ fulfilled check_91f45789c93e_19 e :=
  met_iff check_91f45789c93e_19 e
example : tests check_91f45789c93e_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第十条（节选）　农村燃气工程建设应当按照市政基础设施工程有关建设程序组织实施，并执行国家和省相关标准。
并列行为核对
-/
def check_d80167cab51c_10 : Rule := ⟨"农村燃气工程建设", "按照市政基础设施工程有关建设程序组织实施", .none, "执行国家和省相关标准"⟩
theorem rule_d80167cab51c_10 (e : Evidence) :
    review check_d80167cab51c_10 e = .met ↔ fulfilled check_d80167cab51c_10 e :=
  met_iff check_d80167cab51c_10 e
example : tests check_d80167cab51c_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第五条（节选）　市、县（市）、区人民政府应当履行社会治理职责，将社会治理纳入国民经济和社会发展规划，并将社会治理工作经费列入本级财政预算，
并列行为核对
-/
def check_04113739a785_5 : Rule := ⟨"市、县（市）、区人民政府", "履行社会治理职责，将社会治理纳入国民经济和社会发展规划", .none, "将社会治理工作经费列入本级财政预算"⟩
theorem rule_04113739a785_5 (e : Evidence) :
    review check_04113739a785_5 e = .met ↔ fulfilled check_04113739a785_5 e :=
  met_iff check_04113739a785_5 e
example : tests check_04113739a785_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
