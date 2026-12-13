import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第三条（节选）　本条例所称的黄山传统名茶，是指制作技艺被列入《人类非物质文化遗产代表作名录》的黄山毛峰、祁门红茶、太平猴魁。
本法规术语与完整定义的双向比对
-/
def check_804c3d8efeb6_3 : Rule :=
  ⟨"黄山传统名茶", "制作技艺被列入《人类非物质文化遗产代表作名录》的黄山毛峰、祁门红茶、太平猴魁"⟩
theorem rule_804c3d8efeb6_3 (e : Review) :
    assess check_804c3d8efeb6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_804c3d8efeb6_3.term = .yes ∧
      ((e.description check_804c3d8efeb6_3.meaning = .yes ∧ e.usage check_804c3d8efeb6_3.term = .no) ∨
       (e.description check_804c3d8efeb6_3.meaning = .no ∧ e.usage check_804c3d8efeb6_3.term = .yes)) :=
  conflict_iff check_804c3d8efeb6_3 e
example : tests check_804c3d8efeb6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第二十七条（节选）　本条例所称历史建筑，是指经市人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
本法规术语与完整定义的双向比对
-/
def check_0a4f9a15755d_27 : Rule :=
  ⟨"历史建筑", "经市人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物"⟩
theorem rule_0a4f9a15755d_27 (e : Review) :
    assess check_0a4f9a15755d_27 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0a4f9a15755d_27.term = .yes ∧
      ((e.description check_0a4f9a15755d_27.meaning = .yes ∧ e.usage check_0a4f9a15755d_27.term = .no) ∨
       (e.description check_0a4f9a15755d_27.meaning = .no ∧ e.usage check_0a4f9a15755d_27.term = .yes)) :=
  conflict_iff check_0a4f9a15755d_27 e
example : tests check_0a4f9a15755d_27 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第三条（节选）　本条例所称徽州文书档案，是指1949年10月1日以前，徽州及周边区域国家机构、社会组织和个人从事经济、政治、文化、社会、生态文明等活动直接形成的各种文字、图表及其他形式的历史记录。
本法规术语与完整定义的双向比对
-/
def check_29a86f92f04e_3 : Rule :=
  ⟨"徽州文书档案", "1949年10月1日以前，徽州及周边区域国家机构、社会组织和个人从事经济、政治、文化、社会、生态文明等活动直接形成的各种文字、图表及其他形式的历史记录"⟩
theorem rule_29a86f92f04e_3 (e : Review) :
    assess check_29a86f92f04e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_29a86f92f04e_3.term = .yes ∧
      ((e.description check_29a86f92f04e_3.meaning = .yes ∧ e.usage check_29a86f92f04e_3.term = .no) ∨
       (e.description check_29a86f92f04e_3.meaning = .no ∧ e.usage check_29a86f92f04e_3.term = .yes)) :=
  conflict_iff check_29a86f92f04e_3 e
example : tests check_29a86f92f04e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
