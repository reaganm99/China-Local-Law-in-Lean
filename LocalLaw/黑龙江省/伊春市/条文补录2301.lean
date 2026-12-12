import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第二十二条（节选）　专门委员会、常务委员会工作机构和市人民政府法制工作机构应当根据工作需要，对立法建议项目进行调研、评估、论证，并提出是否列入立法规划和年度立法计划的意见。
并列行为核对
-/
def check_b49fe23c210b_22 : Rule := ⟨"专门委员会、常务委员会工作机构和市人民政府法制工作机构", "根据工作需要，对立法建议项目进行调研、评估、论证", .none, "提出是否列入立法规划和年度立法计划的意见"⟩
theorem rule_b49fe23c210b_22 (e : Evidence) :
    review check_b49fe23c210b_22 e = .met ↔ fulfilled check_b49fe23c210b_22 e :=
  met_iff check_b49fe23c210b_22 e
example : tests check_b49fe23c210b_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第三十条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_b49fe23c210b_30 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_b49fe23c210b_30 (e : Evidence) :
    review check_b49fe23c210b_30 e = .met ↔ fulfilled check_b49fe23c210b_30 e :=
  met_iff check_b49fe23c210b_30 e
example : tests check_b49fe23c210b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第十三条（节选）　城乡规划行政主管部门应当严格审查建设工程项目绿地规划指标并监督实施。
并列行为核对
-/
def check_e84057daca7b_13 : Rule := ⟨"城乡规划行政主管部门", "严格审查建设工程项目绿地规划指标", .none, "监督实施"⟩
theorem rule_e84057daca7b_13 (e : Evidence) :
    review check_e84057daca7b_13 e = .met ↔ fulfilled check_e84057daca7b_13 e :=
  met_iff check_e84057daca7b_13 e
example : tests check_e84057daca7b_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第十四条（节选）　因特定用地条件限制，建设项目绿地面积达不到规定标准的，建设单位应当按照城市绿化行政主管部门会同相关部门依法确定的地点和范围异地补建，并承担建设费用。
并列行为核对
-/
def check_e84057daca7b_14 : Rule := ⟨"因特定用地条件限制，建设项目绿地面积达不到规定标准的，建设单位", "按照城市绿化行政主管部门会同相关部门依法确定的地点和范围异地补建", .none, "承担建设费用"⟩
theorem rule_e84057daca7b_14 (e : Evidence) :
    review check_e84057daca7b_14 e = .met ↔ fulfilled check_e84057daca7b_14 e :=
  met_iff check_e84057daca7b_14 e
example : tests check_e84057daca7b_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第二十三条（节选）　在城市公园、广场绿地内开设商业、服务摊点的，应当持有市场监督管理部门批准的营业执照，在公园、广场绿地管理责任单位指定的地点从事经营活动，并遵守公园、广场绿地和市场监督管理的有关规定。
并列行为核对
-/
def check_e84057daca7b_23 : Rule := ⟨"在城市公园、广场绿地内开设商业、服务摊点的，", "持有市场监督管理部门批准的营业执照，在公园、广场绿地管理责任单位指定的地点从事经营活动", .none, "遵守公园、广场绿地和市场监督管理的有关规定"⟩
theorem rule_e84057daca7b_23 (e : Evidence) :
    review check_e84057daca7b_23 e = .met ↔ fulfilled check_e84057daca7b_23 e :=
  met_iff check_e84057daca7b_23 e
example : tests check_e84057daca7b_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第十七条（节选）　市、县（市）区精神文明建设指导委员会应当对重点治理工作进行安排部署、检查考核，适时调整重点治理清单并向社会公布。
并列公开核对
-/
def check_4fdea2e1b9e2_17 : Rule := ⟨"市、县（市）区精神文明建设指导委员会", "对重点治理工作进行安排部署、检查考核，适时调整重点治理清单", .audience "向社会", "公布"⟩
theorem rule_4fdea2e1b9e2_17 (e : Evidence) :
    review check_4fdea2e1b9e2_17 e = .met ↔ fulfilled check_4fdea2e1b9e2_17 e :=
  met_iff check_4fdea2e1b9e2_17 e
example : tests check_4fdea2e1b9e2_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
