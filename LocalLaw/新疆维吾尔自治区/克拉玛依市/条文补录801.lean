import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第四十条（节选）　常务委员会相关工作机构、市司法行政部门负责组织实施立法规划和年度立法计划。
直接负责事项
-/
def check_cfaec50ad22c_40 : Rule := ⟨.direct, "常务委员会相关工作机构、市司法行政部门", "组织实施立法规划和年度立法计划"⟩
theorem rule_cfaec50ad22c_40 (x : Record) :
    assess check_cfaec50ad22c_40 x = .missing ↔
      x.inScope check_cfaec50ad22c_40.office check_cfaec50ad22c_40.matter = .yes ∧
      allocation check_cfaec50ad22c_40 x = .yes ∧ x.performed check_cfaec50ad22c_40.office check_cfaec50ad22c_40.matter = .no :=
  missing_iff _ _
example : tests check_cfaec50ad22c_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第四条（节选）　市自然资源主管部门负责全市城乡规划管理工作。
直接负责事项
-/
def check_19c1c03c1a7a_4 : Rule := ⟨.direct, "市自然资源主管部门", "全市城乡规划管理工作"⟩
theorem rule_19c1c03c1a7a_4 (x : Record) :
    assess check_19c1c03c1a7a_4 x = .missing ↔
      x.inScope check_19c1c03c1a7a_4.office check_19c1c03c1a7a_4.matter = .yes ∧
      allocation check_19c1c03c1a7a_4 x = .yes ∧ x.performed check_19c1c03c1a7a_4.office check_19c1c03c1a7a_4.matter = .no :=
  missing_iff _ _
example : tests check_19c1c03c1a7a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城区蚊虫治理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40
原文节选
第二条（节选）　住房和城乡建设、交通运输、城市管理、林业和草原、农业农村、水务等部门在各自职责范围内做好蚊虫治理相关工作。
职责分工事项
-/
def check_b112665c6913_2 : Rule := ⟨.allocated, "住房和城乡建设、交通运输、城市管理、林业和草原、农业农村、水务等部门", "做好蚊虫治理相关工作"⟩
theorem rule_b112665c6913_2 (x : Record) :
    assess check_b112665c6913_2 x = .missing ↔
      x.inScope check_b112665c6913_2.office check_b112665c6913_2.matter = .yes ∧
      allocation check_b112665c6913_2 x = .yes ∧ x.performed check_b112665c6913_2.office check_b112665c6913_2.matter = .no :=
  missing_iff _ _
example : tests check_b112665c6913_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第六条（节选）　文化体育和旅游部门负责公园广场文化体育设施、游戏游艺设备的监督管理。
直接负责事项
-/
def check_1ef173631a3d_6 : Rule := ⟨.direct, "文化体育和旅游部门", "公园广场文化体育设施、游戏游艺设备的监督管理"⟩
theorem rule_1ef173631a3d_6 (x : Record) :
    assess check_1ef173631a3d_6 x = .missing ↔
      x.inScope check_1ef173631a3d_6.office check_1ef173631a3d_6.matter = .yes ∧
      allocation check_1ef173631a3d_6 x = .yes ∧ x.performed check_1ef173631a3d_6.office check_1ef173631a3d_6.matter = .no :=
  missing_iff _ _
example : tests check_1ef173631a3d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第五条（节选）　公安机关交通管理部门负责本行政区域内城市道路交通秩序管理工作。
直接负责事项
-/
def check_d722b24661b9_5 : Rule := ⟨.direct, "公安机关交通管理部门", "本行政区域内城市道路交通秩序管理工作"⟩
theorem rule_d722b24661b9_5 (x : Record) :
    assess check_d722b24661b9_5 x = .missing ↔
      x.inScope check_d722b24661b9_5.office check_d722b24661b9_5.matter = .yes ∧
      allocation check_d722b24661b9_5 x = .yes ∧ x.performed check_d722b24661b9_5.office check_d722b24661b9_5.matter = .no :=
  missing_iff _ _
example : tests check_d722b24661b9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第五条（节选）　市、区人民政府相关部门按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_f4bd6b296c9f_5 : Rule := ⟨.allocated, "市、区人民政府相关部门", "做好文明行为促进工作"⟩
theorem rule_f4bd6b296c9f_5 (x : Record) :
    assess check_f4bd6b296c9f_5 x = .missing ↔
      x.inScope check_f4bd6b296c9f_5.office check_f4bd6b296c9f_5.matter = .yes ∧
      allocation check_f4bd6b296c9f_5 x = .yes ∧ x.performed check_f4bd6b296c9f_5.office check_f4bd6b296c9f_5.matter = .no :=
  missing_iff _ _
example : tests check_f4bd6b296c9f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第五条（节选）　市、区人民政府负责本行政区域内石油工业遗产保护工作。
直接负责事项
-/
def check_14f25fe57614_5 : Rule := ⟨.direct, "市、区人民政府", "本行政区域内石油工业遗产保护工作"⟩
theorem rule_14f25fe57614_5 (x : Record) :
    assess check_14f25fe57614_5 x = .missing ↔
      x.inScope check_14f25fe57614_5.office check_14f25fe57614_5.matter = .yes ∧
      allocation check_14f25fe57614_5 x = .yes ∧ x.performed check_14f25fe57614_5.office check_14f25fe57614_5.matter = .no :=
  missing_iff _ _
example : tests check_14f25fe57614_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
