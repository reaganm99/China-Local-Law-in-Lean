import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第四条（节选）　市、旗区人民政府应当对本行政区域内的大气环境质量负责。苏木乡镇人民政府和街道办事处应当对本辖区内的大气污染防治履行监督管理职责。
两项义务分句核对
-/
def check_b092dfed780c_4 : Rule :=
  ⟨⟨"市、旗区人民政府", .must, "对本行政区域内的大气环境质量负责"⟩, ⟨"苏木乡镇人民政府和街道办事处", .must, "对本辖区内的大气污染防治履行监督管理职责"⟩⟩
theorem rule_b092dfed780c_4 (e : Evidence) :
    review check_b092dfed780c_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b092dfed780c_4.first = .yes ∧ e.happened true check_b092dfed780c_4.first = desired .must) ∧
      (e.applies false check_b092dfed780c_4.second = .yes ∧ e.happened false check_b092dfed780c_4.second = desired .must) :=
  both_iff check_b092dfed780c_4 e
example : tests check_b092dfed780c_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第十条（节选）　施工图审查机构应当审查施工图设计的海绵城市专篇，未达到海绵城市建设标准和技术规范的，不得出具施工图设计文件审查合格证书。
先义务后禁止分句核对
-/
def check_3c3d3079b2da_10 : Rule :=
  ⟨⟨"施工图审查机构", .must, "审查施工图设计的海绵城市专篇，未达到海绵城市建设标准和技术规范的"⟩, ⟨"施工图审查机构", .mustNot, "出具施工图设计文件审查合格证书"⟩⟩
theorem rule_3c3d3079b2da_10 (e : Evidence) :
    review check_3c3d3079b2da_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3c3d3079b2da_10.first = .yes ∧ e.happened true check_3c3d3079b2da_10.first = desired .must) ∧
      (e.applies false check_3c3d3079b2da_10.second = .yes ∧ e.happened false check_3c3d3079b2da_10.second = desired .mustNot) :=
  both_iff check_3c3d3079b2da_10 e
example : tests check_3c3d3079b2da_10 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
