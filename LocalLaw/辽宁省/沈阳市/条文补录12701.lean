import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二条（节选）　本条例所称再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物，包括废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料、废轻化工原料、废玻璃和其他可再利用的废物。
本法规术语与完整定义的双向比对
-/
def check_66861cdfde92_2 : Rule :=
  ⟨"再生资源", "在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物，包括废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料、废轻化工原料、废玻璃和其他可再利用的废物"⟩
theorem rule_66861cdfde92_2 (e : Review) :
    assess check_66861cdfde92_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_66861cdfde92_2.term = .yes ∧
      ((e.description check_66861cdfde92_2.meaning = .yes ∧ e.usage check_66861cdfde92_2.term = .no) ∨
       (e.description check_66861cdfde92_2.meaning = .no ∧ e.usage check_66861cdfde92_2.term = .yes)) :=
  conflict_iff check_66861cdfde92_2 e
example : tests check_66861cdfde92_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第二条（节选）　本条例所称城市排水，是指城市规划区内的污水、雨水、地下水的接纳、输送、排放和处理。
本法规术语与完整定义的双向比对
-/
def check_e391dbe112de_2 : Rule :=
  ⟨"城市排水", "城市规划区内的污水、雨水、地下水的接纳、输送、排放和处理"⟩
theorem rule_e391dbe112de_2 (e : Review) :
    assess check_e391dbe112de_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e391dbe112de_2.term = .yes ∧
      ((e.description check_e391dbe112de_2.meaning = .yes ∧ e.usage check_e391dbe112de_2.term = .no) ∨
       (e.description check_e391dbe112de_2.meaning = .no ∧ e.usage check_e391dbe112de_2.term = .yes)) :=
  conflict_iff check_e391dbe112de_2 e
example : tests check_e391dbe112de_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第三条（节选）　本条例所称城市社区建设，是指践行“与邻为善、以邻为伴”理念，建立党组织统一领导、政府依法履责、各类组织积极协同、群众广泛参与，自治、法治、德治相结合的社区治理体系的活动。
本法规术语与完整定义的双向比对
-/
def check_d4a0d6f40023_3 : Rule :=
  ⟨"城市社区建设", "践行“与邻为善、以邻为伴”理念，建立党组织统一领导、政府依法履责、各类组织积极协同、群众广泛参与，自治、法治、德治相结合的社区治理体系的活动"⟩
theorem rule_d4a0d6f40023_3 (e : Review) :
    assess check_d4a0d6f40023_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d4a0d6f40023_3.term = .yes ∧
      ((e.description check_d4a0d6f40023_3.meaning = .yes ∧ e.usage check_d4a0d6f40023_3.term = .no) ∨
       (e.description check_d4a0d6f40023_3.meaning = .no ∧ e.usage check_d4a0d6f40023_3.term = .yes)) :=
  conflict_iff check_d4a0d6f40023_3 e
example : tests check_d4a0d6f40023_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第二条（节选）　本条例所称城市道路，是指城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_986a460e49dd_2 : Rule :=
  ⟨"城市道路", "城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施"⟩
theorem rule_986a460e49dd_2 (e : Review) :
    assess check_986a460e49dd_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_986a460e49dd_2.term = .yes ∧
      ((e.description check_986a460e49dd_2.meaning = .yes ∧ e.usage check_986a460e49dd_2.term = .no) ∨
       (e.description check_986a460e49dd_2.meaning = .no ∧ e.usage check_986a460e49dd_2.term = .yes)) :=
  conflict_iff check_986a460e49dd_2 e
example : tests check_986a460e49dd_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第二十七条（节选）　本条例所称室内是指有顶部遮蔽且四周封闭总面积达百分之五十以上的建筑物、构筑物内的所有空间。
本法规术语与完整定义的双向比对
-/
def check_2b3a1814a6e5_27 : Rule :=
  ⟨"室内", "有顶部遮蔽且四周封闭总面积达百分之五十以上的建筑物、构筑物内的所有空间"⟩
theorem rule_2b3a1814a6e5_27 (e : Review) :
    assess check_2b3a1814a6e5_27 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2b3a1814a6e5_27.term = .yes ∧
      ((e.description check_2b3a1814a6e5_27.meaning = .yes ∧ e.usage check_2b3a1814a6e5_27.term = .no) ∨
       (e.description check_2b3a1814a6e5_27.meaning = .no ∧ e.usage check_2b3a1814a6e5_27.term = .yes)) :=
  conflict_iff check_2b3a1814a6e5_27 e
example : tests check_2b3a1814a6e5_27 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第二条（节选）　本条例所称教育督导，是指市和区、县（市）人民政府对所管辖的各级各类教育及其相关工作的监督、检查、评估和指导。
本法规术语与完整定义的双向比对
-/
def check_93e1e9685eff_2 : Rule :=
  ⟨"教育督导", "市和区、县（市）人民政府对所管辖的各级各类教育及其相关工作的监督、检查、评估和指导"⟩
theorem rule_93e1e9685eff_2 (e : Review) :
    assess check_93e1e9685eff_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_93e1e9685eff_2.term = .yes ∧
      ((e.description check_93e1e9685eff_2.meaning = .yes ∧ e.usage check_93e1e9685eff_2.term = .no) ∨
       (e.description check_93e1e9685eff_2.meaning = .no ∧ e.usage check_93e1e9685eff_2.term = .yes)) :=
  conflict_iff check_93e1e9685eff_2 e
example : tests check_93e1e9685eff_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
