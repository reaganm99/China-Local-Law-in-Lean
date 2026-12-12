import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二十条（节选）　提案人提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_88a1a68cbcbc_20 : Rule := ⟨"提案人提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_88a1a68cbcbc_20 (e : Evidence) :
    review check_88a1a68cbcbc_20 e = .met ↔ fulfilled check_88a1a68cbcbc_20 e :=
  met_iff check_88a1a68cbcbc_20 e
example : tests check_88a1a68cbcbc_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第十六条（节选）　产权归属不明确的供水设施，供用水双方应当签订供用水合同，并按照合同约定进行管理维护。
并列行为核对
-/
def check_f00cbfab531b_16 : Rule := ⟨"产权归属不明确的供水设施，供用水双方", "签订供用水合同", .none, "按照合同约定进行管理维护"⟩
theorem rule_f00cbfab531b_16 (e : Evidence) :
    review check_f00cbfab531b_16 e = .met ↔ fulfilled check_f00cbfab531b_16 e :=
  met_iff check_f00cbfab531b_16 e
example : tests check_f00cbfab531b_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第十二条（节选）　城市规划区内新建、扩建、改建工程项目，需要绿化的，应当在项目可行性研究、初步设计中专项说明绿化设计方案，并在工程项目总投资中列出配套建设绿化费用。
并列行为核对
-/
def check_6b9dbf899700_12 : Rule := ⟨"城市规划区内新建、扩建、改建工程项目，需要绿化的，", "在项目可行性研究、初步设计中专项说明绿化设计方案", .none, "在工程项目总投资中列出配套建设绿化费用"⟩
theorem rule_6b9dbf899700_12 (e : Evidence) :
    review check_6b9dbf899700_12 e = .met ↔ fulfilled check_6b9dbf899700_12 e :=
  met_iff check_6b9dbf899700_12 e
example : tests check_6b9dbf899700_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第四十三条（节选）　物业服务人提供物业服务应当合理配置专职服务人员和专业技术人员，并定期组织人员培训，
并列时效核对
-/
def check_464a96bedbd1_43 : Rule := ⟨"物业服务人提供物业服务", "合理配置专职服务人员和专业技术人员", .timing "定期", "组织人员培训"⟩
theorem rule_464a96bedbd1_43 (e : Evidence) :
    review check_464a96bedbd1_43 e = .met ↔ fulfilled check_464a96bedbd1_43 e :=
  met_iff check_464a96bedbd1_43 e
example : tests check_464a96bedbd1_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第二十三条（节选）　电动自行车上道路行驶，车辆的制动器、车铃、夜间反光装置等应当保持性能良好，并在指定位置悬挂号牌。
并列行为核对
-/
def check_6d4f4192b9b5_23 : Rule := ⟨"电动自行车上道路行驶，车辆的制动器、车铃、夜间反光装置等", "保持性能良好", .none, "在指定位置悬挂号牌"⟩
theorem rule_6d4f4192b9b5_23 (e : Evidence) :
    review check_6d4f4192b9b5_23 e = .met ↔ fulfilled check_6d4f4192b9b5_23 e :=
  met_iff check_6d4f4192b9b5_23 e
example : tests check_6d4f4192b9b5_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第九条（节选）　市、县（区）人民政府文化和旅游主管部门应当对本级人民政府批准公布的非物质文化遗产代表性项目确定保护单位，认定代表性传承人，并向社会公布。
并列公开核对
-/
def check_3fc70492ab2d_9 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门", "对本级人民政府批准公布的非物质文化遗产代表性项目确定保护单位，认定代表性传承人", .audience "向社会", "公布"⟩
theorem rule_3fc70492ab2d_9 (e : Evidence) :
    review check_3fc70492ab2d_9 e = .met ↔ fulfilled check_3fc70492ab2d_9 e :=
  met_iff check_3fc70492ab2d_9 e
example : tests check_3fc70492ab2d_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
