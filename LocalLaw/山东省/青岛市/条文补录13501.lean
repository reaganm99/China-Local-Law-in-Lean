import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第四十条（节选）　驻本市全国人民代表大会代表和山东省人民代表大会代表，向市人民代表大会及其常务委员会提出的代表建议、批评和意见，参照本条例执行。
参照依据与可比性记录
-/
def check_7c242b95790f_40 : Rule :=
  ⟨"驻本市全国人民代表大会代表和山东省人民代表大会代表，向市人民代表大会及其常务委员会提出的代表建议、批评和意见，", "本条例", "执行", .reference⟩
theorem rule_7c242b95790f_40 (e : Evidence) :
    documented check_7c242b95790f_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_7c242b95790f_40.matter = .yes ∧
      e.identified check_7c242b95790f_40.basis = .yes ∧ e.fits check_7c242b95790f_40.matter check_7c242b95790f_40.basis = .yes ∧
      condition check_7c242b95790f_40.mode e = true ∧ e.performed check_7c242b95790f_40.basis check_7c242b95790f_40.action = .yes :=
  documented_iff check_7c242b95790f_40 e
example : tests check_7c242b95790f_40 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第四十一条（节选）　区(市)和镇人民代表大会代表建议、批评和意见工作，可以参照本条例执行。
参照依据与可比性记录
-/
def check_7c242b95790f_41 : Rule :=
  ⟨"区(市)和镇人民代表大会代表建议、批评和意见工作，可以", "本条例", "执行", .reference⟩
theorem rule_7c242b95790f_41 (e : Evidence) :
    documented check_7c242b95790f_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_7c242b95790f_41.matter = .yes ∧
      e.identified check_7c242b95790f_41.basis = .yes ∧ e.fits check_7c242b95790f_41.matter check_7c242b95790f_41.basis = .yes ∧
      condition check_7c242b95790f_41.mode e = true ∧ e.performed check_7c242b95790f_41.basis check_7c242b95790f_41.action = .yes :=
  documented_iff check_7c242b95790f_41 e
example : tests check_7c242b95790f_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第五十一条（节选）　对违反水利、环境保护、规划、建设、工商、价格、卫生、质量技术监督等管理规定的,按照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_4b925ffb6665_51 : Rule :=
  ⟨"对违反水利、环境保护、规划、建设、工商、价格、卫生、质量技术监督等管理规定的,", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_4b925ffb6665_51 (e : Evidence) :
    documented check_4b925ffb6665_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_4b925ffb6665_51.matter = .yes ∧
      e.identified check_4b925ffb6665_51.basis = .yes ∧ e.fits check_4b925ffb6665_51.matter check_4b925ffb6665_51.basis = .yes ∧
      condition check_4b925ffb6665_51.mode e = true ∧ e.performed check_4b925ffb6665_51.basis check_4b925ffb6665_51.action = .yes :=
  documented_iff check_4b925ffb6665_51 e
example : tests check_4b925ffb6665_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第十三条（节选）　市综合行政执法部门按照有关规定具体承担城市管理领域市级审批事项涉及的有关违法行为的查处，组织跨区域以及重大复杂违法行为的查处。
转引依据与办理记录
-/
def check_606dcbaa7d03_13 : Rule :=
  ⟨"市综合行政执法部门", "有关规定", "具体承担城市管理领域市级审批事项涉及的有关违法行为的查处，组织跨区域以及重大复杂违法行为的查处", .direct⟩
theorem rule_606dcbaa7d03_13 (e : Evidence) :
    documented check_606dcbaa7d03_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_606dcbaa7d03_13.matter = .yes ∧
      e.identified check_606dcbaa7d03_13.basis = .yes ∧ e.fits check_606dcbaa7d03_13.matter check_606dcbaa7d03_13.basis = .yes ∧
      condition check_606dcbaa7d03_13.mode e = true ∧ e.performed check_606dcbaa7d03_13.basis check_606dcbaa7d03_13.action = .yes :=
  documented_iff check_606dcbaa7d03_13 e
example : tests check_606dcbaa7d03_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第十九条（节选）　在城市风貌保护项目的保护范围内，不符合规划要求的现有建筑物、构筑物以及其他设施，应当在更新、改造时按照规划要求进行整修、迁建或者拆除。
转引依据与办理记录
-/
def check_f8e0212388ad_19 : Rule :=
  ⟨"在城市风貌保护项目的保护范围内，不符合规划要求的现有建筑物、构筑物以及其他设施，应当在更新、改造时", "规划要求", "进行整修、迁建或者拆除", .direct⟩
theorem rule_f8e0212388ad_19 (e : Evidence) :
    documented check_f8e0212388ad_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_f8e0212388ad_19.matter = .yes ∧
      e.identified check_f8e0212388ad_19.basis = .yes ∧ e.fits check_f8e0212388ad_19.matter check_f8e0212388ad_19.basis = .yes ∧
      condition check_f8e0212388ad_19.mode e = true ∧ e.performed check_f8e0212388ad_19.basis check_f8e0212388ad_19.action = .yes :=
  documented_iff check_f8e0212388ad_19 e
example : tests check_f8e0212388ad_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十二条（节选）　对优秀历史建筑的保护参照县级文物保护单位的保护规定实施。
参照依据与可比性记录
-/
def check_f8e0212388ad_42 : Rule :=
  ⟨"对优秀历史建筑的保护", "县级文物保护单位的保护规定", "实施", .reference⟩
theorem rule_f8e0212388ad_42 (e : Evidence) :
    documented check_f8e0212388ad_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_f8e0212388ad_42.matter = .yes ∧
      e.identified check_f8e0212388ad_42.basis = .yes ∧ e.fits check_f8e0212388ad_42.matter check_f8e0212388ad_42.basis = .yes ∧
      condition check_f8e0212388ad_42.mode e = true ∧ e.performed check_f8e0212388ad_42.basis check_f8e0212388ad_42.action = .yes :=
  documented_iff check_f8e0212388ad_42 e
example : tests check_f8e0212388ad_42 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第十六条（节选）　乡镇人民代表大会对本级人民政府实施执法责任制工作的监督方式和对违反本条例的处理办法，参照本条例第十四条、第十五条的规定执行。
参照依据与可比性记录
-/
def check_10df6be815cc_16 : Rule :=
  ⟨"乡镇人民代表大会对本级人民政府实施执法责任制工作的监督方式和对违反本条例的处理办法，", "本条例第十四条、第十五条的规定", "执行", .reference⟩
theorem rule_10df6be815cc_16 (e : Evidence) :
    documented check_10df6be815cc_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_10df6be815cc_16.matter = .yes ∧
      e.identified check_10df6be815cc_16.basis = .yes ∧ e.fits check_10df6be815cc_16.matter check_10df6be815cc_16.basis = .yes ∧
      condition check_10df6be815cc_16.mode e = true ∧ e.performed check_10df6be815cc_16.basis check_10df6be815cc_16.action = .yes :=
  documented_iff check_10df6be815cc_16 e
example : tests check_10df6be815cc_16 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第五十条（节选）　青岛前湾保税港区和青岛红岛经济区（高新区）编制预算、决算等相关事项，依照本条例有关规定，接受市人民代表大会及其常务委员会的审查监督。
转引依据与办理记录
-/
def check_b6efe121ab1a_50 : Rule :=
  ⟨"青岛前湾保税港区和青岛红岛经济区（高新区）编制预算、决算等相关事项，", "本条例有关规定", "接受市人民代表大会及其常务委员会的审查监督", .direct⟩
theorem rule_b6efe121ab1a_50 (e : Evidence) :
    documented check_b6efe121ab1a_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_b6efe121ab1a_50.matter = .yes ∧
      e.identified check_b6efe121ab1a_50.basis = .yes ∧ e.fits check_b6efe121ab1a_50.matter check_b6efe121ab1a_50.basis = .yes ∧
      condition check_b6efe121ab1a_50.mode e = true ∧ e.performed check_b6efe121ab1a_50.basis check_b6efe121ab1a_50.action = .yes :=
  documented_iff check_b6efe121ab1a_50 e
example : tests check_b6efe121ab1a_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十一条（节选）　因重大公共利益需要、水质状况变化、水源地功能改变等情况确需调整饮用水水源地的，应当按照前款规定程序对名录进行调整。
转引依据与办理记录
-/
def check_018cd44129b4_11 : Rule :=
  ⟨"因重大公共利益需要、水质状况变化、水源地功能改变等情况确需调整饮用水水源地的，应当", "前款规定程序", "对名录进行调整", .direct⟩
theorem rule_018cd44129b4_11 (e : Evidence) :
    documented check_018cd44129b4_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_018cd44129b4_11.matter = .yes ∧
      e.identified check_018cd44129b4_11.basis = .yes ∧ e.fits check_018cd44129b4_11.matter check_018cd44129b4_11.basis = .yes ∧
      condition check_018cd44129b4_11.mode e = true ∧ e.performed check_018cd44129b4_11.basis check_018cd44129b4_11.action = .yes :=
  documented_iff check_018cd44129b4_11 e
example : tests check_018cd44129b4_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
