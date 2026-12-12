import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第五条（节选）　自然资源和规划部门负责农村村民住房建设的规划、农用地转用和不动产登记等监督管理工作。
直接负责事项
-/
def check_b4cd5f3e43f3_5 : Rule := ⟨.direct, "自然资源和规划部门", "农村村民住房建设的规划、农用地转用和不动产登记等监督管理工作"⟩
theorem rule_b4cd5f3e43f3_5 (x : Record) :
    assess check_b4cd5f3e43f3_5 x = .missing ↔
      x.inScope check_b4cd5f3e43f3_5.office check_b4cd5f3e43f3_5.matter = .yes ∧
      allocation check_b4cd5f3e43f3_5 x = .yes ∧ x.performed check_b4cd5f3e43f3_5.office check_b4cd5f3e43f3_5.matter = .no :=
  missing_iff _ _
example : tests check_b4cd5f3e43f3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第三条（节选）　自然资源和规划部门负责集体土地上房屋拆迁和国有储备土地范围内扬尘污染的监督管理。
直接负责事项
-/
def check_cb3c27fdc79d_3 : Rule := ⟨.direct, "自然资源和规划部门", "集体土地上房屋拆迁和国有储备土地范围内扬尘污染的监督管理"⟩
theorem rule_cb3c27fdc79d_3 (x : Record) :
    assess check_cb3c27fdc79d_3 x = .missing ↔
      x.inScope check_cb3c27fdc79d_3.office check_cb3c27fdc79d_3.matter = .yes ∧
      allocation check_cb3c27fdc79d_3 x = .yes ∧ x.performed check_cb3c27fdc79d_3.office check_cb3c27fdc79d_3.matter = .no :=
  missing_iff _ _
example : tests check_cb3c27fdc79d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第四条（节选）　市、县（市、区）人民政府发展改革、教育、公安、民政、财政、交通运输、卫生健康、市场监督管理、城市管理和综合执法等部门应当按照各自职责做好文明行为促进有关工作。
职责分工事项
-/
def check_4abf8979d4ce_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府发展改革、教育、公安、民政、财政、交通运输、卫生健康、市场监督管理、城市管理和综合执法等部门", "做好文明行为促进有关工作"⟩
theorem rule_4abf8979d4ce_4 (x : Record) :
    assess check_4abf8979d4ce_4 x = .missing ↔
      x.inScope check_4abf8979d4ce_4.office check_4abf8979d4ce_4.matter = .yes ∧
      allocation check_4abf8979d4ce_4 x = .yes ∧ x.performed check_4abf8979d4ce_4.office check_4abf8979d4ce_4.matter = .no :=
  missing_iff _ _
example : tests check_4abf8979d4ce_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
