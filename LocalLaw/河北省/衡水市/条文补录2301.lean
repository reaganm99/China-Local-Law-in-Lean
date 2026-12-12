import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第十九条（节选）　养犬人应当向养犬登记机关缴纳养犬管理服务费，具体费用标准由市发展改革部门会同市财政主管部门核定并向社会公布。
并列公开核对
-/
def check_12861f829f4b_19 : Rule := ⟨"养犬人", "向养犬登记机关缴纳养犬管理服务费，具体费用标准由市发展改革部门会同市财政主管部门核定", .audience "向社会", "公布"⟩
theorem rule_12861f829f4b_19 (e : Evidence) :
    review check_12861f829f4b_19 e = .met ↔ fulfilled check_12861f829f4b_19 e :=
  met_iff check_12861f829f4b_19 e
example : tests check_12861f829f4b_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十五条（节选）　城市供水应当实现终端价格，逐步实行二次供水同城同价，并将二次供水费用纳入终端水价成本。
并列行为核对
-/
def check_56d1cfab6dd6_35 : Rule := ⟨"城市供水", "实现终端价格，逐步实行二次供水同城同价", .none, "将二次供水费用纳入终端水价成本"⟩
theorem rule_56d1cfab6dd6_35 (e : Evidence) :
    review check_56d1cfab6dd6_35 e = .met ↔ fulfilled check_56d1cfab6dd6_35 e :=
  met_iff check_56d1cfab6dd6_35 e
example : tests check_56d1cfab6dd6_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第十条（节选）　公众聚集场所和住宅小区的电梯应当根据相关规定和标准配备视频监控设施，并保证正常运行。
并列行为核对
-/
def check_3c3275fb22f5_10 : Rule := ⟨"公众聚集场所和住宅小区的电梯", "根据相关规定和标准配备视频监控设施", .none, "保证正常运行"⟩
theorem rule_3c3275fb22f5_10 (e : Evidence) :
    review check_3c3275fb22f5_10 e = .met ↔ fulfilled check_3c3275fb22f5_10 e :=
  met_iff check_3c3275fb22f5_10 e
example : tests check_3c3275fb22f5_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第九条（节选）　市、县（市、区）文化主管部门应当全面掌握非物质文化遗产的存续状况，建立非物质文化遗产档案及相关数据库，并将电子档案报上一级文化主管部门备份。
并列行为核对
-/
def check_21ca395ce06e_9 : Rule := ⟨"市、县（市、区）文化主管部门", "全面掌握非物质文化遗产的存续状况，建立非物质文化遗产档案及相关数据库", .none, "将电子档案报上一级文化主管部门备份"⟩
theorem rule_21ca395ce06e_9 (e : Evidence) :
    review check_21ca395ce06e_9 e = .met ↔ fulfilled check_21ca395ce06e_9 e :=
  met_iff check_21ca395ce06e_9 e
example : tests check_21ca395ce06e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
