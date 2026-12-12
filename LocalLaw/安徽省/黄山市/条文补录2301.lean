import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十六条（节选）　建设项目以及设计方案应当组织专家论证，并将审批事项予以公示，
并列行为核对
-/
def check_e00c3f7fa86a_16 : Rule := ⟨"建设项目以及设计方案", "组织专家论证", .none, "将审批事项予以公示"⟩
theorem rule_e00c3f7fa86a_16 (e : Evidence) :
    review check_e00c3f7fa86a_16 e = .met ↔ fulfilled check_e00c3f7fa86a_16 e :=
  met_iff check_e00c3f7fa86a_16 e
example : tests check_e00c3f7fa86a_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第五条（节选）　市、县（区）人民政府应当严格执行国民经济和社会发展规划，制定产业引导政策，并向社会公开。
并列公开核对
-/
def check_8c9207a71c16_5 : Rule := ⟨"市、县（区）人民政府", "严格执行国民经济和社会发展规划，制定产业引导政策", .audience "向社会", "公开"⟩
theorem rule_8c9207a71c16_5 (e : Evidence) :
    review check_8c9207a71c16_5 e = .met ↔ fulfilled check_8c9207a71c16_5 e :=
  met_iff check_8c9207a71c16_5 e
example : tests check_8c9207a71c16_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十八条（节选）　太平湖水域渔业实行大水面生态增养殖，渔业养殖经营者应当按照规定缴纳渔业资源增殖保护费，并制定年度增殖放流计划，
并列行为核对
-/
def check_11481a4da9fc_18 : Rule := ⟨"太平湖水域渔业实行大水面生态增养殖，渔业养殖经营者", "按照规定缴纳渔业资源增殖保护费", .none, "制定年度增殖放流计划"⟩
theorem rule_11481a4da9fc_18 (e : Evidence) :
    review check_11481a4da9fc_18 e = .met ↔ fulfilled check_11481a4da9fc_18 e :=
  met_iff check_11481a4da9fc_18 e
example : tests check_11481a4da9fc_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
