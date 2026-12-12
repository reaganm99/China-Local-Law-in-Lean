import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第十条（节选）　没有居民身份证的应当提供其他有效身份证明。
文书及材料核对
-/
def check_704c7a13bc7c_10 : Rule := ⟨"没有居民身份证的", .submit, none, "提供", "其他有效身份证明", []⟩
theorem rule_704c7a13bc7c_10 (e : Evidence) :
    review check_704c7a13bc7c_10 e = .unmet ↔ deficient check_704c7a13bc7c_10 e :=
  gap_iff check_704c7a13bc7c_10 e
example : tests check_704c7a13bc7c_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第八条（节选）　地下空间开发利用专项规划应当包括开发利用现状、发展预测、战略目标、总体规模、结构特征、功能布局、重点建设区域、地上地下空间统筹、开发步骤等内容，
明确事项核对
-/
def check_6af9e89ced0c_8 : Rule := ⟨"地下空间开发利用专项规划", .specify, none, "包括", "开发利用现状、发展预测、战略目标、总体规模、结构特征、功能布局、重点建设区域、地上地下空间统筹、开发步骤等内容", []⟩
theorem rule_6af9e89ced0c_8 (e : Evidence) :
    review check_6af9e89ced0c_8 e = .unmet ↔ deficient check_6af9e89ced0c_8 e :=
  gap_iff check_6af9e89ced0c_8 e
example : tests check_6af9e89ced0c_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第九条（节选）　涉及地下空间安排的详细规划，应当包括地下空间开发利用范围、深度、强度、使用性质、公共空间布局、各类设施布局和规模、景观等的规划控制和引导要求，
明确事项核对
-/
def check_6af9e89ced0c_9 : Rule := ⟨"涉及地下空间安排的详细规划，", .specify, none, "包括", "地下空间开发利用范围、深度、强度、使用性质、公共空间布局、各类设施布局和规模、景观等的规划控制和引导要求", []⟩
theorem rule_6af9e89ced0c_9 (e : Evidence) :
    review check_6af9e89ced0c_9 e = .unmet ↔ deficient check_6af9e89ced0c_9 e :=
  gap_iff check_6af9e89ced0c_9 e
example : tests check_6af9e89ced0c_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第九条（节选）　生态文明城市建设规划，应当包括总体要求、空间开发格局、产业体系构建、生态建设和环境保护、宜居城市建设、生态文化建设、生态社会建设和制度保障等内容。
明确事项核对
-/
def check_870b444ca203_9 : Rule := ⟨"生态文明城市建设规划，", .specify, none, "包括", "总体要求、空间开发格局、产业体系构建、生态建设和环境保护、宜居城市建设、生态文化建设、生态社会建设和制度保障等内容", []⟩
theorem rule_870b444ca203_9 (e : Evidence) :
    review check_870b444ca203_9 e = .unmet ↔ deficient check_870b444ca203_9 e :=
  gap_iff check_870b444ca203_9 e
example : tests check_870b444ca203_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第十一条（节选）　生态文明建设指标体系应当包括资源消耗、环境损害、生态效益、生态产业、生态文化、基础设施、民生改善和政府责任等指标，
明确事项核对
-/
def check_870b444ca203_11 : Rule := ⟨"生态文明建设指标体系", .specify, none, "包括", "资源消耗、环境损害、生态效益、生态产业、生态文化、基础设施、民生改善和政府责任等指标", []⟩
theorem rule_870b444ca203_11 (e : Evidence) :
    review check_870b444ca203_11 e = .unmet ↔ deficient check_870b444ca203_11 e :=
  gap_iff check_870b444ca203_11 e
example : tests check_870b444ca203_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第十四条（节选）　寄存档案，应当签订合同。
签署事项核对
-/
def check_aeb66d2ed47f_14 : Rule := ⟨"寄存档案，", .sign, none, "签订", "合同", []⟩
theorem rule_aeb66d2ed47f_14 (e : Evidence) :
    review check_aeb66d2ed47f_14 e = .unmet ↔ deficient check_aeb66d2ed47f_14 e :=
  gap_iff check_aeb66d2ed47f_14 e
example : tests check_aeb66d2ed47f_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
