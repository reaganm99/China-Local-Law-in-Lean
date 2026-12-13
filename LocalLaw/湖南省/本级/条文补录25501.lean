import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第十一条（节选）　监狱、看守所、拘留所、社区矫正机构、强制隔离戒毒所应当按照各自职责
明示依据与义务适用事项
-/
def check_2eaf0377d442_11 : Rule :=
  ⟨"监狱、看守所、拘留所、社区矫正机构、强制隔离戒毒所", "各自职责", "应当按照", .direct⟩
theorem rule_2eaf0377d442_11 (e : Evidence) :
    documented check_2eaf0377d442_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_2eaf0377d442_11.matter = .yes ∧
      e.identified check_2eaf0377d442_11.basis = .yes ∧ e.fits check_2eaf0377d442_11.matter check_2eaf0377d442_11.basis = .yes ∧
      condition check_2eaf0377d442_11.mode e = true ∧ e.performed check_2eaf0377d442_11.basis check_2eaf0377d442_11.action = .yes :=
  documented_iff check_2eaf0377d442_11 e
example : tests check_2eaf0377d442_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二十三条（节选）　重点环境监控企业和重点用能企业，应当按照省人民政府工业和信息化、生态环境等行政主管部门的规定
明示依据与义务适用事项
-/
def check_60933b87521f_23 : Rule :=
  ⟨"重点环境监控企业和重点用能企业，", "省人民政府工业和信息化、生态环境等行政主管部门的规定", "应当按照", .direct⟩
theorem rule_60933b87521f_23 (e : Evidence) :
    documented check_60933b87521f_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_60933b87521f_23.matter = .yes ∧
      e.identified check_60933b87521f_23.basis = .yes ∧ e.fits check_60933b87521f_23.matter check_60933b87521f_23.basis = .yes ∧
      condition check_60933b87521f_23.mode e = true ∧ e.performed check_60933b87521f_23.basis check_60933b87521f_23.action = .yes :=
  documented_iff check_60933b87521f_23 e
example : tests check_60933b87521f_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第十三条（节选）　矿山企业应当按照矿山安全规程和行业技术规范
明示依据与义务适用事项
-/
def check_fd41d37ee818_13 : Rule :=
  ⟨"矿山企业", "矿山安全规程和行业技术规范", "应当按照", .direct⟩
theorem rule_fd41d37ee818_13 (e : Evidence) :
    documented check_fd41d37ee818_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd41d37ee818_13.matter = .yes ∧
      e.identified check_fd41d37ee818_13.basis = .yes ∧ e.fits check_fd41d37ee818_13.matter check_fd41d37ee818_13.basis = .yes ∧
      condition check_fd41d37ee818_13.mode e = true ∧ e.performed check_fd41d37ee818_13.basis check_fd41d37ee818_13.action = .yes :=
  documented_iff check_fd41d37ee818_13 e
example : tests check_fd41d37ee818_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十六条（节选）　在重点林区应当按照国家规定
明示依据与义务适用事项
-/
def check_0dada6e1046a_26 : Rule :=
  ⟨"在重点林区", "国家规定", "应当按照", .direct⟩
theorem rule_0dada6e1046a_26 (e : Evidence) :
    documented check_0dada6e1046a_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_0dada6e1046a_26.matter = .yes ∧
      e.identified check_0dada6e1046a_26.basis = .yes ∧ e.fits check_0dada6e1046a_26.matter check_0dada6e1046a_26.basis = .yes ∧
      condition check_0dada6e1046a_26.mode e = true ∧ e.performed check_0dada6e1046a_26.basis check_0dada6e1046a_26.action = .yes :=
  documented_iff check_0dada6e1046a_26 e
example : tests check_0dada6e1046a_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十条（节选）　因科研、药用、展示等特殊情况，需要对野生动物进行非食用性利用的，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_34c58cabc6c3_20 : Rule :=
  ⟨"因科研、药用、展示等特殊情况，需要对野生动物进行非食用性利用的，", "国家有关规定", "应当按照", .direct⟩
theorem rule_34c58cabc6c3_20 (e : Evidence) :
    documented check_34c58cabc6c3_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_34c58cabc6c3_20.matter = .yes ∧
      e.identified check_34c58cabc6c3_20.basis = .yes ∧ e.fits check_34c58cabc6c3_20.matter check_34c58cabc6c3_20.basis = .yes ∧
      condition check_34c58cabc6c3_20.mode e = true ∧ e.performed check_34c58cabc6c3_20.basis check_34c58cabc6c3_20.action = .yes :=
  documented_iff check_34c58cabc6c3_20 e
example : tests check_34c58cabc6c3_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
