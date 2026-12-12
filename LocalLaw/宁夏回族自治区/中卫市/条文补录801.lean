import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第六条（节选）　自然资源部门负责停车场的规划审核、用地保障等工作。
直接负责事项
-/
def check_be880f346a46_6 : Rule := ⟨.direct, "自然资源部门", "停车场的规划审核、用地保障等工作"⟩
theorem rule_be880f346a46_6 (x : Record) :
    assess check_be880f346a46_6 x = .missing ↔
      x.inScope check_be880f346a46_6.office check_be880f346a46_6.matter = .yes ∧
      allocation check_be880f346a46_6 x = .yes ∧ x.performed check_be880f346a46_6.office check_be880f346a46_6.matter = .no :=
  missing_iff _ _
example : tests check_be880f346a46_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第六条（节选）　卫生健康行政主管部门负责辖区内城乡居民生活饮用水卫生的监测工作。
直接负责事项
-/
def check_c4b1c1c3b9c8_6 : Rule := ⟨.direct, "卫生健康行政主管部门", "辖区内城乡居民生活饮用水卫生的监测工作"⟩
theorem rule_c4b1c1c3b9c8_6 (x : Record) :
    assess check_c4b1c1c3b9c8_6 x = .missing ↔
      x.inScope check_c4b1c1c3b9c8_6.office check_c4b1c1c3b9c8_6.matter = .yes ∧
      allocation check_c4b1c1c3b9c8_6 x = .yes ∧ x.performed check_c4b1c1c3b9c8_6.office check_c4b1c1c3b9c8_6.matter = .no :=
  missing_iff _ _
example : tests check_c4b1c1c3b9c8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第六条（节选）　市、县（区）人民政府水行政主管部门负责清水河流域水安全、水资源、水土保持、水域岸线等监督管理工作。
直接负责事项
-/
def check_0c516cd0c8c6_6 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "清水河流域水安全、水资源、水土保持、水域岸线等监督管理工作"⟩
theorem rule_0c516cd0c8c6_6 (x : Record) :
    assess check_0c516cd0c8c6_6 x = .missing ↔
      x.inScope check_0c516cd0c8c6_6.office check_0c516cd0c8c6_6.matter = .yes ∧
      allocation check_0c516cd0c8c6_6 x = .yes ∧ x.performed check_0c516cd0c8c6_6.office check_0c516cd0c8c6_6.matter = .no :=
  missing_iff _ _
example : tests check_0c516cd0c8c6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第七条（节选）　市、县（区）人民政府自然资源主管部门负责湿地保护、修复、利用的监督管理、组织协调。
直接负责事项
-/
def check_cbccb66906a4_7 : Rule := ⟨.direct, "市、县（区）人民政府自然资源主管部门", "湿地保护、修复、利用的监督管理、组织协调"⟩
theorem rule_cbccb66906a4_7 (x : Record) :
    assess check_cbccb66906a4_7 x = .missing ↔
      x.inScope check_cbccb66906a4_7.office check_cbccb66906a4_7.matter = .yes ∧
      allocation check_cbccb66906a4_7 x = .yes ∧ x.performed check_cbccb66906a4_7.office check_cbccb66906a4_7.matter = .no :=
  missing_iff _ _
example : tests check_cbccb66906a4_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
