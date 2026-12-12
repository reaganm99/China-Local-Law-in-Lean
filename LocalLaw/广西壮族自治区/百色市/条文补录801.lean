import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第五条（节选）　市、县（市、区）自然资源部门负责停车场的规划工作。
直接负责事项
-/
def check_d8bfaac483b1_5 : Rule := ⟨.direct, "市、县（市、区）自然资源部门", "停车场的规划工作"⟩
theorem rule_d8bfaac483b1_5 (x : Record) :
    assess check_d8bfaac483b1_5 x = .missing ↔
      x.inScope check_d8bfaac483b1_5.office check_d8bfaac483b1_5.matter = .yes ∧
      allocation check_d8bfaac483b1_5 x = .yes ∧ x.performed check_d8bfaac483b1_5.office check_d8bfaac483b1_5.matter = .no :=
  missing_iff _ _
example : tests check_d8bfaac483b1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第五条（节选）　市、县（市、区）人民政府负责组织领导和统筹协调本行政区域内农贸市场的规划、建设、监督管理工作。
直接负责事项
-/
def check_a218b639cc4c_5 : Rule := ⟨.direct, "市、县（市、区）人民政府", "组织领导和统筹协调本行政区域内农贸市场的规划、建设、监督管理工作"⟩
theorem rule_a218b639cc4c_5 (x : Record) :
    assess check_a218b639cc4c_5 x = .missing ↔
      x.inScope check_a218b639cc4c_5.office check_a218b639cc4c_5.matter = .yes ∧
      allocation check_a218b639cc4c_5 x = .yes ∧ x.performed check_a218b639cc4c_5.office check_a218b639cc4c_5.matter = .no :=
  missing_iff _ _
example : tests check_a218b639cc4c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第六条（节选）　市、县（市、区）人民政府城市管理部门负责农贸市场内以及周边市容与环境卫生的监督管理。
直接负责事项
-/
def check_a218b639cc4c_6 : Rule := ⟨.direct, "市、县（市、区）人民政府城市管理部门", "农贸市场内以及周边市容与环境卫生的监督管理"⟩
theorem rule_a218b639cc4c_6 (x : Record) :
    assess check_a218b639cc4c_6 x = .missing ↔
      x.inScope check_a218b639cc4c_6.office check_a218b639cc4c_6.matter = .yes ∧
      allocation check_a218b639cc4c_6 x = .yes ∧ x.performed check_a218b639cc4c_6.office check_a218b639cc4c_6.matter = .no :=
  missing_iff _ _
example : tests check_a218b639cc4c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二十九条（节选）　流域内县（市、区）人民政府负责本行政区域水域的漂浮物和水葫芦等水生植物清理。
直接负责事项
-/
def check_61ffad8d2e7d_29 : Rule := ⟨.direct, "流域内县（市、区）人民政府", "本行政区域水域的漂浮物和水葫芦等水生植物清理"⟩
theorem rule_61ffad8d2e7d_29 (x : Record) :
    assess check_61ffad8d2e7d_29 x = .missing ↔
      x.inScope check_61ffad8d2e7d_29.office check_61ffad8d2e7d_29.matter = .yes ∧
      allocation check_61ffad8d2e7d_29 x = .yes ∧ x.performed check_61ffad8d2e7d_29.office check_61ffad8d2e7d_29.matter = .no :=
  missing_iff _ _
example : tests check_61ffad8d2e7d_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第四条（节选）　发展和改革、住房和城乡建设、自然资源、生态环境、文化广电体育和旅游、林业、水利、交通运输、公安、财政、市场监督管理等有关部门在各自职责范围内做好城市绿化的相关工作。
职责分工事项
-/
def check_b254d3e25eaa_4 : Rule := ⟨.allocated, "发展和改革、住房和城乡建设、自然资源、生态环境、文化广电体育和旅游、林业、水利、交通运输、公安、财政、市场监督管理等有关部门", "做好城市绿化的相关工作"⟩
theorem rule_b254d3e25eaa_4 (x : Record) :
    assess check_b254d3e25eaa_4 x = .missing ↔
      x.inScope check_b254d3e25eaa_4.office check_b254d3e25eaa_4.matter = .yes ∧
      allocation check_b254d3e25eaa_4 x = .yes ∧ x.performed check_b254d3e25eaa_4.office check_b254d3e25eaa_4.matter = .no :=
  missing_iff _ _
example : tests check_b254d3e25eaa_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第五条（节选）　市、县（市、区）人民政府市容环境卫生行政主管部门负责本辖区的市容和环境卫生管理工作。
直接负责事项
-/
def check_5e148edcf900_5 : Rule := ⟨.direct, "市、县（市、区）人民政府市容环境卫生行政主管部门", "本辖区的市容和环境卫生管理工作"⟩
theorem rule_5e148edcf900_5 (x : Record) :
    assess check_5e148edcf900_5 x = .missing ↔
      x.inScope check_5e148edcf900_5.office check_5e148edcf900_5.matter = .yes ∧
      allocation check_5e148edcf900_5 x = .yes ∧ x.performed check_5e148edcf900_5.office check_5e148edcf900_5.matter = .no :=
  missing_iff _ _
example : tests check_5e148edcf900_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第五条（节选）　百色市人民政府农业农村主管部门负责德保矮马遗传资源保护与利用工作的指导和监督管理。
直接负责事项
-/
def check_08596994b7e2_5 : Rule := ⟨.direct, "百色市人民政府农业农村主管部门", "德保矮马遗传资源保护与利用工作的指导和监督管理"⟩
theorem rule_08596994b7e2_5 (x : Record) :
    assess check_08596994b7e2_5 x = .missing ↔
      x.inScope check_08596994b7e2_5.office check_08596994b7e2_5.matter = .yes ∧
      allocation check_08596994b7e2_5 x = .yes ∧ x.performed check_08596994b7e2_5.office check_08596994b7e2_5.matter = .no :=
  missing_iff _ _
example : tests check_08596994b7e2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第四条（节选）　城市管理行政主管部门负责市政设施维修养护作业、城市道路保洁作业、城市园林绿化作业、城市道路运输物料、建筑垃圾消纳场等扬尘污染防治的监督管理。
直接负责事项
-/
def check_dda2eaa1bdba_4 : Rule := ⟨.direct, "城市管理行政主管部门", "市政设施维修养护作业、城市道路保洁作业、城市园林绿化作业、城市道路运输物料、建筑垃圾消纳场等扬尘污染防治的监督管理"⟩
theorem rule_dda2eaa1bdba_4 (x : Record) :
    assess check_dda2eaa1bdba_4 x = .missing ↔
      x.inScope check_dda2eaa1bdba_4.office check_dda2eaa1bdba_4.matter = .yes ∧
      allocation check_dda2eaa1bdba_4 x = .yes ∧ x.performed check_dda2eaa1bdba_4.office check_dda2eaa1bdba_4.matter = .no :=
  missing_iff _ _
example : tests check_dda2eaa1bdba_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第六条（节选）　市、县（市、区）文物行政主管部门负责对本行政区域内旧石器时代遗址保护实施监督管理。
直接负责事项
-/
def check_751e73347d25_6 : Rule := ⟨.direct, "市、县（市、区）文物行政主管部门", "对本行政区域内旧石器时代遗址保护实施监督管理"⟩
theorem rule_751e73347d25_6 (x : Record) :
    assess check_751e73347d25_6 x = .missing ↔
      x.inScope check_751e73347d25_6.office check_751e73347d25_6.matter = .yes ∧
      allocation check_751e73347d25_6 x = .yes ∧ x.performed check_751e73347d25_6.office check_751e73347d25_6.matter = .no :=
  missing_iff _ _
example : tests check_751e73347d25_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第五条（节选）　市、县（市、区）人民政府住房城乡建设主管部门负责海绵城市建设的综合协调、技术指导、监督检查等工作。
直接负责事项
-/
def check_0201aaa4c06d_5 : Rule := ⟨.direct, "市、县（市、区）人民政府住房城乡建设主管部门", "海绵城市建设的综合协调、技术指导、监督检查等工作"⟩
theorem rule_0201aaa4c06d_5 (x : Record) :
    assess check_0201aaa4c06d_5 x = .missing ↔
      x.inScope check_0201aaa4c06d_5.office check_0201aaa4c06d_5.matter = .yes ∧
      allocation check_0201aaa4c06d_5 x = .yes ∧ x.performed check_0201aaa4c06d_5.office check_0201aaa4c06d_5.matter = .no :=
  missing_iff _ _
example : tests check_0201aaa4c06d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六十九条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编工作。
直接负责事项
-/
def check_a34a827487c2_69 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编工作"⟩
theorem rule_a34a827487c2_69 (x : Record) :
    assess check_a34a827487c2_69 x = .missing ↔
      x.inScope check_a34a827487c2_69.office check_a34a827487c2_69.matter = .yes ∧
      allocation check_a34a827487c2_69 x = .yes ∧ x.performed check_a34a827487c2_69.office check_a34a827487c2_69.matter = .no :=
  missing_iff _ _
example : tests check_a34a827487c2_69 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第六条（节选）　市、县（市、区）人民政府文化和旅游主管部门负责本行政区域内非物质文化遗产保护的组织、协调、监督、管理工作。
直接负责事项
-/
def check_7c6bd195432b_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化和旅游主管部门", "本行政区域内非物质文化遗产保护的组织、协调、监督、管理工作"⟩
theorem rule_7c6bd195432b_6 (x : Record) :
    assess check_7c6bd195432b_6 x = .missing ↔
      x.inScope check_7c6bd195432b_6.office check_7c6bd195432b_6.matter = .yes ∧
      allocation check_7c6bd195432b_6 x = .yes ∧ x.performed check_7c6bd195432b_6.office check_7c6bd195432b_6.matter = .no :=
  missing_iff _ _
example : tests check_7c6bd195432b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
