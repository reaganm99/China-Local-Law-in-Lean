import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第四十七条（节选）　本条例所称建筑市场活动，是指在建设工程新建、扩建、改建过程中，各方主体进行发包、承包、中介服务，订立并履行合同等活动。
本法规术语与完整定义的双向比对
-/
def check_3cff60a6dfe5_47 : Rule :=
  ⟨"建筑市场活动", "在建设工程新建、扩建、改建过程中，各方主体进行发包、承包、中介服务，订立并履行合同等活动"⟩
theorem rule_3cff60a6dfe5_47 (e : Review) :
    assess check_3cff60a6dfe5_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3cff60a6dfe5_47.term = .yes ∧
      ((e.description check_3cff60a6dfe5_47.meaning = .yes ∧ e.usage check_3cff60a6dfe5_47.term = .no) ∨
       (e.description check_3cff60a6dfe5_47.meaning = .no ∧ e.usage check_3cff60a6dfe5_47.term = .yes)) :=
  conflict_iff check_3cff60a6dfe5_47 e
example : tests check_3cff60a6dfe5_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第二条（节选）　本条例所称机动车维修，是指汽车、摩托车、农用运输车、轮式专用机械车等机动车辆的整车大修、总成修理、二级维护、一级维护、小修和专项修理。
本法规术语与完整定义的双向比对
-/
def check_cb80a7714523_2 : Rule :=
  ⟨"机动车维修", "汽车、摩托车、农用运输车、轮式专用机械车等机动车辆的整车大修、总成修理、二级维护、一级维护、小修和专项修理"⟩
theorem rule_cb80a7714523_2 (e : Review) :
    assess check_cb80a7714523_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cb80a7714523_2.term = .yes ∧
      ((e.description check_cb80a7714523_2.meaning = .yes ∧ e.usage check_cb80a7714523_2.term = .no) ∨
       (e.description check_cb80a7714523_2.meaning = .no ∧ e.usage check_cb80a7714523_2.term = .yes)) :=
  conflict_iff check_cb80a7714523_2 e
example : tests check_cb80a7714523_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第三十五条（节选）　本条例所称丧事承办人，是指死者的亲属。
本法规术语与完整定义的双向比对
-/
def check_4793a41b5594_35 : Rule :=
  ⟨"丧事承办人", "死者的亲属"⟩
theorem rule_4793a41b5594_35 (e : Review) :
    assess check_4793a41b5594_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4793a41b5594_35.term = .yes ∧
      ((e.description check_4793a41b5594_35.meaning = .yes ∧ e.usage check_4793a41b5594_35.term = .no) ∨
       (e.description check_4793a41b5594_35.meaning = .no ∧ e.usage check_4793a41b5594_35.term = .yes)) :=
  conflict_iff check_4793a41b5594_35 e
example : tests check_4793a41b5594_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二条（节选）　本条例所称燃气是指天然气、液化石油气、人工煤气等气体燃料。
本法规术语与完整定义的双向比对
-/
def check_c436ee3d9097_2 : Rule :=
  ⟨"燃气", "天然气、液化石油气、人工煤气等气体燃料"⟩
theorem rule_c436ee3d9097_2 (e : Review) :
    assess check_c436ee3d9097_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c436ee3d9097_2.term = .yes ∧
      ((e.description check_c436ee3d9097_2.meaning = .yes ∧ e.usage check_c436ee3d9097_2.term = .no) ∨
       (e.description check_c436ee3d9097_2.meaning = .no ∧ e.usage check_c436ee3d9097_2.term = .yes)) :=
  conflict_iff check_c436ee3d9097_2 e
example : tests check_c436ee3d9097_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第二条（节选）　本条例所称生态林，是指在批准的森林生态城总体规划范围内，以改善和保护城市生态功能为目的的森林、林木和林地。
本法规术语与完整定义的双向比对
-/
def check_ffd240a1b87f_2 : Rule :=
  ⟨"生态林", "在批准的森林生态城总体规划范围内，以改善和保护城市生态功能为目的的森林、林木和林地"⟩
theorem rule_ffd240a1b87f_2 (e : Review) :
    assess check_ffd240a1b87f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ffd240a1b87f_2.term = .yes ∧
      ((e.description check_ffd240a1b87f_2.meaning = .yes ∧ e.usage check_ffd240a1b87f_2.term = .no) ∨
       (e.description check_ffd240a1b87f_2.meaning = .no ∧ e.usage check_ffd240a1b87f_2.term = .yes)) :=
  conflict_iff check_ffd240a1b87f_2 e
example : tests check_ffd240a1b87f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十九条（节选）　本条例所称科技三项费用是指中间试验费、新产品试制费、重大科研项目补助费。
本法规术语与完整定义的双向比对
-/
def check_f1bcee1d83e9_39 : Rule :=
  ⟨"科技三项费用", "中间试验费、新产品试制费、重大科研项目补助费"⟩
theorem rule_f1bcee1d83e9_39 (e : Review) :
    assess check_f1bcee1d83e9_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f1bcee1d83e9_39.term = .yes ∧
      ((e.description check_f1bcee1d83e9_39.meaning = .yes ∧ e.usage check_f1bcee1d83e9_39.term = .no) ∨
       (e.description check_f1bcee1d83e9_39.meaning = .no ∧ e.usage check_f1bcee1d83e9_39.term = .yes)) :=
  conflict_iff check_f1bcee1d83e9_39 e
example : tests check_f1bcee1d83e9_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
