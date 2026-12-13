import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第五条（节选）　对在探索中出现失误或者偏差的有关单位和个人，符合国家和省确定的改革方向、决策程序以及法律、法规规定，勤勉尽责、未谋取私利且主动挽回损失、消除不良影响或者有效阻止危害结果发生的，按照有关规定从轻、减轻或者免予追责。
按明文援引核对办理
-/
def check_fa8180bf238a_5 : Rule :=
  ⟨"对在探索中出现失误或者偏差的有关单位和个人，符合国家和省确定的改革方向、决策程序以及法律、法规规定，勤勉尽责、未谋取私利且主动挽回损失、消除不良影响或者有效阻止危害结果发生的，", "按照", "有关规定", "从轻、减轻或者免予追责", .direct⟩
theorem rule_fa8180bf238a_5 (e : Evidence) :
    review check_fa8180bf238a_5 e = success check_fa8180bf238a_5.mode ↔
    e.scope check_fa8180bf238a_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fa8180bf238a_5.authority = .yes ∧ e.version check_fa8180bf238a_5.authority = .yes ∧
    route check_fa8180bf238a_5 e = .yes ∧ e.performed check_fa8180bf238a_5.act = .yes ∧
    e.conformity check_fa8180bf238a_5.authority check_fa8180bf238a_5.act = .yes :=
  success_iff check_fa8180bf238a_5 e
example : tests check_fa8180bf238a_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第十条（节选）　各类城乡规划、风景名胜区规划、历史文化名城、名镇、名村保护规划等的编制、审批、备案以及修改，依照城乡规划等相关法律、法规的规定执行。
按明文援引核对办理
-/
def check_0c9ba6bfcf7f_10 : Rule :=
  ⟨"各类城乡规划、风景名胜区规划、历史文化名城、名镇、名村保护规划等的编制、审批、备案以及修改，", "依照", "城乡规划等相关法律、法规的规定", "执行", .direct⟩
theorem rule_0c9ba6bfcf7f_10 (e : Evidence) :
    review check_0c9ba6bfcf7f_10 e = success check_0c9ba6bfcf7f_10.mode ↔
    e.scope check_0c9ba6bfcf7f_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0c9ba6bfcf7f_10.authority = .yes ∧ e.version check_0c9ba6bfcf7f_10.authority = .yes ∧
    route check_0c9ba6bfcf7f_10 e = .yes ∧ e.performed check_0c9ba6bfcf7f_10.act = .yes ∧
    e.conformity check_0c9ba6bfcf7f_10.authority check_0c9ba6bfcf7f_10.act = .yes :=
  success_iff check_0c9ba6bfcf7f_10 e
example : tests check_0c9ba6bfcf7f_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第二十四条（节选）　在并联审批工作中因改革创新、先行先试、政策不明等出现失误和偏差、造成一定损失或者影响的，可以按照有关规定从轻、减轻或者免予追责。
按明文援引核对办理
-/
def check_69cd73b828e4_24 : Rule :=
  ⟨"在并联审批工作中因改革创新、先行先试、政策不明等出现失误和偏差、造成一定损失或者影响的，可以", "按照", "有关规定", "从轻、减轻或者免予追责", .direct⟩
theorem rule_69cd73b828e4_24 (e : Evidence) :
    review check_69cd73b828e4_24 e = success check_69cd73b828e4_24.mode ↔
    e.scope check_69cd73b828e4_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_69cd73b828e4_24.authority = .yes ∧ e.version check_69cd73b828e4_24.authority = .yes ∧
    route check_69cd73b828e4_24 e = .yes ∧ e.performed check_69cd73b828e4_24.act = .yes ∧
    e.conformity check_69cd73b828e4_24.authority check_69cd73b828e4_24.act = .yes :=
  success_iff check_69cd73b828e4_24 e
example : tests check_69cd73b828e4_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
