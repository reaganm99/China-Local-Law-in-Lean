import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第七条（节选）　市、县人民政府教育部门应当会同自然资源和规划部门，依据国土空间规划，组织编制中小学校、幼儿园专项规划,经本级人民政府批准后实施，并报同级人民代表大会常务委员会备案。
并列行为核对
-/
def check_2e9d104412a2_7 : Rule := ⟨"市、县人民政府教育部门", "会同自然资源和规划部门，依据国土空间规划，组织编制中小学校、幼儿园专项规划,经本级人民政府批准后实施", .none, "报同级人民代表大会常务委员会备案"⟩
theorem rule_2e9d104412a2_7 (e : Evidence) :
    review check_2e9d104412a2_7 e = .met ↔ fulfilled check_2e9d104412a2_7 e :=
  met_iff check_2e9d104412a2_7 e
example : tests check_2e9d104412a2_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第十四条（节选）　市、县人民政府教育部门应当会同自然资源和规划部门、住房和城乡建设部门，对中小学校、幼儿园专项规划实施情况每三年组织一次评估，并向本级人民政府提交评估报告。
并列行为核对
-/
def check_2e9d104412a2_14 : Rule := ⟨"市、县人民政府教育部门", "会同自然资源和规划部门、住房和城乡建设部门，对中小学校、幼儿园专项规划实施情况每三年组织一次评估", .none, "向本级人民政府提交评估报告"⟩
theorem rule_2e9d104412a2_14 (e : Evidence) :
    review check_2e9d104412a2_14 e = .met ↔ fulfilled check_2e9d104412a2_14 e :=
  met_iff check_2e9d104412a2_14 e
example : tests check_2e9d104412a2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第三十一条（节选）　对投诉举报反映集中的中小学校幼儿园，教育行政部门应当组织开展供餐满意度复核并督促整改。
并列行为核对
-/
def check_1074fba9df06_31 : Rule := ⟨"对投诉举报反映集中的中小学校幼儿园，教育行政部门", "组织开展供餐满意度复核", .none, "督促整改"⟩
theorem rule_1074fba9df06_31 (e : Evidence) :
    review check_1074fba9df06_31 e = .met ↔ fulfilled check_1074fba9df06_31 e :=
  met_iff check_1074fba9df06_31 e
example : tests check_1074fba9df06_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三十二条（节选）　价格行政主管部门调整城市居民生活用水价格，应当依法审核、组织听证，并向社会公布水价调整方案。
并列公开核对
-/
def check_065526bfbc6a_32 : Rule := ⟨"价格行政主管部门调整城市居民生活用水价格，", "依法审核、组织听证", .audience "向社会", "公布水价调整方案"⟩
theorem rule_065526bfbc6a_32 (e : Evidence) :
    review check_065526bfbc6a_32 e = .met ↔ fulfilled check_065526bfbc6a_32 e :=
  met_iff check_065526bfbc6a_32 e
example : tests check_065526bfbc6a_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第十一条（节选）　市、县（区）人民政府应当按照上级人民政府煤炭消费总量控制规划和削减目标，制定本级的区域煤炭消费总量控制方案并组织实施。
并列行为核对
-/
def check_814908832c88_11 : Rule := ⟨"市、县（区）人民政府", "按照上级人民政府煤炭消费总量控制规划和削减目标，制定本级的区域煤炭消费总量控制方案", .none, "组织实施"⟩
theorem rule_814908832c88_11 (e : Evidence) :
    review check_814908832c88_11 e = .met ↔ fulfilled check_814908832c88_11 e :=
  met_iff check_814908832c88_11 e
example : tests check_814908832c88_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第十五条（节选）　市、县（区）工业和信息化部门应当对本区域内国家确定的严重污染大气环境的工艺、设备、产品进行登记，限期淘汰，并向社会公布。
并列公开核对
-/
def check_814908832c88_15 : Rule := ⟨"市、县（区）工业和信息化部门", "对本区域内国家确定的严重污染大气环境的工艺、设备、产品进行登记，限期淘汰", .audience "向社会", "公布"⟩
theorem rule_814908832c88_15 (e : Evidence) :
    review check_814908832c88_15 e = .met ↔ fulfilled check_814908832c88_15 e :=
  met_iff check_814908832c88_15 e
example : tests check_814908832c88_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第十条（节选）　电梯使用单位接到停电通知后应当予以公告，并采取必要的安全防护措施。
并列行为核对
-/
def check_a070b3695fb3_10 : Rule := ⟨"电梯使用单位接到停电通知后", "予以公告", .none, "采取必要的安全防护措施"⟩
theorem rule_a070b3695fb3_10 (e : Evidence) :
    review check_a070b3695fb3_10 e = .met ↔ fulfilled check_a070b3695fb3_10 e :=
  met_iff check_a070b3695fb3_10 e
example : tests check_a070b3695fb3_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
