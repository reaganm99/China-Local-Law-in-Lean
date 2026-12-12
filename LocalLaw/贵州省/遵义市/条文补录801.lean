import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第四条（节选）　县级人民政府负责辖区内历史文化名城保护对象的保护工作。
直接负责事项
-/
def check_44cd8f29d895_4 : Rule := ⟨.direct, "县级人民政府", "辖区内历史文化名城保护对象的保护工作"⟩
theorem rule_44cd8f29d895_4 (x : Record) :
    assess check_44cd8f29d895_4 x = .missing ↔
      x.inScope check_44cd8f29d895_4.office check_44cd8f29d895_4.matter = .yes ∧
      allocation check_44cd8f29d895_4 x = .yes ∧ x.performed check_44cd8f29d895_4.office check_44cd8f29d895_4.matter = .no :=
  missing_iff _ _
example : tests check_44cd8f29d895_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第五条（节选）　市、县级住房城乡建设主管部门负责历史文化名城保护规划的审查报批、实施以及监督管理等工作。
直接负责事项
-/
def check_44cd8f29d895_5 : Rule := ⟨.direct, "市、县级住房城乡建设主管部门", "历史文化名城保护规划的审查报批、实施以及监督管理等工作"⟩
theorem rule_44cd8f29d895_5 (x : Record) :
    assess check_44cd8f29d895_5 x = .missing ↔
      x.inScope check_44cd8f29d895_5.office check_44cd8f29d895_5.matter = .yes ∧
      allocation check_44cd8f29d895_5 x = .yes ∧ x.performed check_44cd8f29d895_5.office check_44cd8f29d895_5.matter = .no :=
  missing_iff _ _
example : tests check_44cd8f29d895_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第五条（节选）　市人民政府交通运输主管部门负责全市农村公路管理养护工作的监督和指导。
直接负责事项
-/
def check_be816bd445be_5 : Rule := ⟨.direct, "市人民政府交通运输主管部门", "全市农村公路管理养护工作的监督和指导"⟩
theorem rule_be816bd445be_5 (x : Record) :
    assess check_be816bd445be_5 x = .missing ↔
      x.inScope check_be816bd445be_5.office check_be816bd445be_5.matter = .yes ∧
      allocation check_be816bd445be_5 x = .yes ∧ x.performed check_be816bd445be_5.office check_be816bd445be_5.matter = .no :=
  missing_iff _ _
example : tests check_be816bd445be_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第六条（节选）　市人民代表大会法制委员会负责地方性法规草案的统一审议工作；
直接负责事项
-/
def check_125278d274f5_6 : Rule := ⟨.direct, "市人民代表大会法制委员会", "地方性法规草案的统一审议工作"⟩
theorem rule_125278d274f5_6 (x : Record) :
    assess check_125278d274f5_6 x = .missing ↔
      x.inScope check_125278d274f5_6.office check_125278d274f5_6.matter = .yes ∧
      allocation check_125278d274f5_6 x = .yes ∧ x.performed check_125278d274f5_6.office check_125278d274f5_6.matter = .no :=
  missing_iff _ _
example : tests check_125278d274f5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第三条（节选）　市、县级人民政府相关部门和乡镇人民政府、街道办事处、村（居）民委员会应当按照各自职责做好城市文明建设工作。
职责分工事项
-/
def check_8df35d46570e_3 : Rule := ⟨.allocated, "市、县级人民政府相关部门和乡镇人民政府、街道办事处、村（居）民委员会", "做好城市文明建设工作"⟩
theorem rule_8df35d46570e_3 (x : Record) :
    assess check_8df35d46570e_3 x = .missing ↔
      x.inScope check_8df35d46570e_3.office check_8df35d46570e_3.matter = .yes ∧
      allocation check_8df35d46570e_3 x = .yes ∧ x.performed check_8df35d46570e_3.office check_8df35d46570e_3.matter = .no :=
  missing_iff _ _
example : tests check_8df35d46570e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第五条（节选）　市、县级人民政府城市绿化行政主管部门负责本行政区域内城市绿化工作。
直接负责事项
-/
def check_1ee5a8e4eebe_5 : Rule := ⟨.direct, "市、县级人民政府城市绿化行政主管部门", "本行政区域内城市绿化工作"⟩
theorem rule_1ee5a8e4eebe_5 (x : Record) :
    assess check_1ee5a8e4eebe_5 x = .missing ↔
      x.inScope check_1ee5a8e4eebe_5.office check_1ee5a8e4eebe_5.matter = .yes ∧
      allocation check_1ee5a8e4eebe_5 x = .yes ∧ x.performed check_1ee5a8e4eebe_5.office check_1ee5a8e4eebe_5.matter = .no :=
  missing_iff _ _
example : tests check_1ee5a8e4eebe_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第五条（节选）　市场监督管理部门负责对燃气压力管道、压力容器和气瓶产品质量的监督检查。
直接负责事项
-/
def check_4d130ce14541_5 : Rule := ⟨.direct, "市场监督管理部门", "对燃气压力管道、压力容器和气瓶产品质量的监督检查"⟩
theorem rule_4d130ce14541_5 (x : Record) :
    assess check_4d130ce14541_5 x = .missing ↔
      x.inScope check_4d130ce14541_5.office check_4d130ce14541_5.matter = .yes ∧
      allocation check_4d130ce14541_5 x = .yes ∧ x.performed check_4d130ce14541_5.office check_4d130ce14541_5.matter = .no :=
  missing_iff _ _
example : tests check_4d130ce14541_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第五条（节选）　医疗保障部门负责落实基本医疗保险及长期护理保险待遇政策。
直接负责事项
-/
def check_512b1c21eed5_5 : Rule := ⟨.direct, "医疗保障部门", "落实基本医疗保险及长期护理保险待遇政策"⟩
theorem rule_512b1c21eed5_5 (x : Record) :
    assess check_512b1c21eed5_5 x = .missing ↔
      x.inScope check_512b1c21eed5_5.office check_512b1c21eed5_5.matter = .yes ∧
      allocation check_512b1c21eed5_5 x = .yes ∧ x.performed check_512b1c21eed5_5.office check_512b1c21eed5_5.matter = .no :=
  missing_iff _ _
example : tests check_512b1c21eed5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第九条（节选）　市和相关县级人民政府其他有关部门按照各自职责，共同做好湘江保护工作。
职责分工事项
-/
def check_1c72648fcff6_9 : Rule := ⟨.allocated, "市和相关县级人民政府其他有关部门", "共同做好湘江保护工作"⟩
theorem rule_1c72648fcff6_9 (x : Record) :
    assess check_1c72648fcff6_9 x = .missing ↔
      x.inScope check_1c72648fcff6_9.office check_1c72648fcff6_9.matter = .yes ∧
      allocation check_1c72648fcff6_9 x = .yes ∧ x.performed check_1c72648fcff6_9.office check_1c72648fcff6_9.matter = .no :=
  missing_iff _ _
example : tests check_1c72648fcff6_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第五条（节选）　市人民政府农业农村主管部门负责本市现代山地特色高效农业促进工作的统筹协调、规划编制、监督管理和指导服务。
直接负责事项
-/
def check_6e353f3c5383_5 : Rule := ⟨.direct, "市人民政府农业农村主管部门", "本市现代山地特色高效农业促进工作的统筹协调、规划编制、监督管理和指导服务"⟩
theorem rule_6e353f3c5383_5 (x : Record) :
    assess check_6e353f3c5383_5 x = .missing ↔
      x.inScope check_6e353f3c5383_5.office check_6e353f3c5383_5.matter = .yes ∧
      allocation check_6e353f3c5383_5 x = .yes ∧ x.performed check_6e353f3c5383_5.office check_6e353f3c5383_5.matter = .no :=
  missing_iff _ _
example : tests check_6e353f3c5383_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十二条（节选）　水利主管部门负责推进现代山地特色高效农业灌溉水源、骨干输配水渠道、泵站、节水设施等建设与更新改造。
直接负责事项
-/
def check_6e353f3c5383_22 : Rule := ⟨.direct, "水利主管部门", "推进现代山地特色高效农业灌溉水源、骨干输配水渠道、泵站、节水设施等建设与更新改造"⟩
theorem rule_6e353f3c5383_22 (x : Record) :
    assess check_6e353f3c5383_22 x = .missing ↔
      x.inScope check_6e353f3c5383_22.office check_6e353f3c5383_22.matter = .yes ∧
      allocation check_6e353f3c5383_22 x = .yes ∧ x.performed check_6e353f3c5383_22.office check_6e353f3c5383_22.matter = .no :=
  missing_iff _ _
example : tests check_6e353f3c5383_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第八条（节选）　党史部门负责红色场馆（所）的展览陈列、解说词等内容的审核和涉及红色文化遗存的文艺、影视、戏剧等作品的审读审看等工作。
直接负责事项
-/
def check_450d4ff73c7e_8 : Rule := ⟨.direct, "党史部门", "红色场馆（所）的展览陈列、解说词等内容的审核和涉及红色文化遗存的文艺、影视、戏剧等作品的审读审看等工作"⟩
theorem rule_450d4ff73c7e_8 (x : Record) :
    assess check_450d4ff73c7e_8 x = .missing ↔
      x.inScope check_450d4ff73c7e_8.office check_450d4ff73c7e_8.matter = .yes ∧
      allocation check_450d4ff73c7e_8 x = .yes ∧ x.performed check_450d4ff73c7e_8.office check_450d4ff73c7e_8.matter = .no :=
  missing_iff _ _
example : tests check_450d4ff73c7e_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第五条（节选）　农业农村、生态环境、工业和能源、发展改革、科技与大数据、财政、自然资源、水务、交通、市场监督管理和林业等有关部门应当按照各自职责，做好红高粱生产环境保护工作。
职责分工事项
-/
def check_784c67c78cf2_5 : Rule := ⟨.allocated, "农业农村、生态环境、工业和能源、发展改革、科技与大数据、财政、自然资源、水务、交通、市场监督管理和林业等有关部门", "做好红高粱生产环境保护工作"⟩
theorem rule_784c67c78cf2_5 (x : Record) :
    assess check_784c67c78cf2_5 x = .missing ↔
      x.inScope check_784c67c78cf2_5.office check_784c67c78cf2_5.matter = .yes ∧
      allocation check_784c67c78cf2_5 x = .yes ∧ x.performed check_784c67c78cf2_5.office check_784c67c78cf2_5.matter = .no :=
  missing_iff _ _
example : tests check_784c67c78cf2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本辖区城乡规划区内违法建设立案查处和规划许可的后续监管。
直接负责事项
-/
def check_a47651b214d0_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本辖区城乡规划区内违法建设立案查处和规划许可的后续监管"⟩
theorem rule_a47651b214d0_4 (x : Record) :
    assess check_a47651b214d0_4 x = .missing ↔
      x.inScope check_a47651b214d0_4.office check_a47651b214d0_4.matter = .yes ∧
      allocation check_a47651b214d0_4 x = .yes ∧ x.performed check_a47651b214d0_4.office check_a47651b214d0_4.matter = .no :=
  missing_iff _ _
example : tests check_a47651b214d0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
