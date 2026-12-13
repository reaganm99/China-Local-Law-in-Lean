import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三条（节选）　本条例所称的公路，是指自治区管辖的国道、省道、县道、乡道、村道、专用公路，包括公路的路基、路面、桥梁、涵洞、隧道、公路渡口和公路净空。
本法规术语与完整定义的双向比对
-/
def check_e82a8b2dd0b1_3 : Rule :=
  ⟨"公路", "自治区管辖的国道、省道、县道、乡道、村道、专用公路，包括公路的路基、路面、桥梁、涵洞、隧道、公路渡口和公路净空"⟩
theorem rule_e82a8b2dd0b1_3 (e : Review) :
    assess check_e82a8b2dd0b1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e82a8b2dd0b1_3.term = .yes ∧
      ((e.description check_e82a8b2dd0b1_3.meaning = .yes ∧ e.usage check_e82a8b2dd0b1_3.term = .no) ∨
       (e.description check_e82a8b2dd0b1_3.meaning = .no ∧ e.usage check_e82a8b2dd0b1_3.term = .yes)) :=
  conflict_iff check_e82a8b2dd0b1_3 e
example : tests check_e82a8b2dd0b1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第五十条（节选）　本办法所称县级以上人民政府统计机构，是指国家统计局派驻我区的各级调查机构、自治区人民政府统计机构、市（地）人民政府统计机构以及县人民政府统计机构。
本法规术语与完整定义的双向比对
-/
def check_e43192586c54_50 : Rule :=
  ⟨"县级以上人民政府统计机构", "国家统计局派驻我区的各级调查机构、自治区人民政府统计机构、市（地）人民政府统计机构以及县人民政府统计机构"⟩
theorem rule_e43192586c54_50 (e : Review) :
    assess check_e43192586c54_50 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e43192586c54_50.term = .yes ∧
      ((e.description check_e43192586c54_50.meaning = .yes ∧ e.usage check_e43192586c54_50.term = .no) ∨
       (e.description check_e43192586c54_50.meaning = .no ∧ e.usage check_e43192586c54_50.term = .yes)) :=
  conflict_iff check_e43192586c54_50 e
example : tests check_e43192586c54_50 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第二条（节选）　本条例所称布达拉宫文化遗产是指列入世界文化遗产名录的布达拉宫及其扩展项目大昭寺和罗布林卡。
本法规术语与完整定义的双向比对
-/
def check_bc75d3aab00d_2 : Rule :=
  ⟨"布达拉宫文化遗产", "列入世界文化遗产名录的布达拉宫及其扩展项目大昭寺和罗布林卡"⟩
theorem rule_bc75d3aab00d_2 (e : Review) :
    assess check_bc75d3aab00d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bc75d3aab00d_2.term = .yes ∧
      ((e.description check_bc75d3aab00d_2.meaning = .yes ∧ e.usage check_bc75d3aab00d_2.term = .no) ∨
       (e.description check_bc75d3aab00d_2.meaning = .no ∧ e.usage check_bc75d3aab00d_2.term = .yes)) :=
  conflict_iff check_bc75d3aab00d_2 e
example : tests check_bc75d3aab00d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第三条（节选）　本条例所称行政执法监督，是指上级人民政府对下级人民政府、县级以上人民政府对所属行政执法部门、上级行政执法部门对下级行政执法部门行政执法行为的监督。
本法规术语与完整定义的双向比对
-/
def check_d6e4d08b4c84_3 : Rule :=
  ⟨"行政执法监督", "上级人民政府对下级人民政府、县级以上人民政府对所属行政执法部门、上级行政执法部门对下级行政执法部门行政执法行为的监督"⟩
theorem rule_d6e4d08b4c84_3 (e : Review) :
    assess check_d6e4d08b4c84_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d6e4d08b4c84_3.term = .yes ∧
      ((e.description check_d6e4d08b4c84_3.meaning = .yes ∧ e.usage check_d6e4d08b4c84_3.term = .no) ∨
       (e.description check_d6e4d08b4c84_3.meaning = .no ∧ e.usage check_d6e4d08b4c84_3.term = .yes)) :=
  conflict_iff check_d6e4d08b4c84_3 e
example : tests check_d6e4d08b4c84_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
