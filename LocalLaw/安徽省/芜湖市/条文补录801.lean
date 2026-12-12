import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第十九条（节选）　生态环境部门负责餐饮服务业油烟污染防治的统一监督管理。
直接负责事项
-/
def check_f4b7ae0af577_19 : Rule := ⟨.direct, "生态环境部门", "餐饮服务业油烟污染防治的统一监督管理"⟩
theorem rule_f4b7ae0af577_19 (x : Record) :
    assess check_f4b7ae0af577_19 x = .missing ↔
      x.inScope check_f4b7ae0af577_19.office check_f4b7ae0af577_19.matter = .yes ∧
      allocation check_f4b7ae0af577_19 x = .yes ∧ x.performed check_f4b7ae0af577_19.office check_f4b7ae0af577_19.matter = .no :=
  missing_iff _ _
example : tests check_f4b7ae0af577_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第六条（节选）　市、县（区）人民政府民政部门负责居家养老服务的指导、监督和管理工作。
直接负责事项
-/
def check_1904fff16654_6 : Rule := ⟨.direct, "市、县（区）人民政府民政部门", "居家养老服务的指导、监督和管理工作"⟩
theorem rule_1904fff16654_6 (x : Record) :
    assess check_1904fff16654_6 x = .missing ↔
      x.inScope check_1904fff16654_6.office check_1904fff16654_6.matter = .yes ∧
      allocation check_1904fff16654_6 x = .yes ∧ x.performed check_1904fff16654_6.office check_1904fff16654_6.matter = .no :=
  missing_iff _ _
example : tests check_1904fff16654_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第六条（节选）　市、县（市）区人民政府城市管理部门负责建筑垃圾的管理工作。
直接负责事项
-/
def check_307eb7b3cb39_6 : Rule := ⟨.direct, "市、县（市）区人民政府城市管理部门", "建筑垃圾的管理工作"⟩
theorem rule_307eb7b3cb39_6 (x : Record) :
    assess check_307eb7b3cb39_6 x = .missing ↔
      x.inScope check_307eb7b3cb39_6.office check_307eb7b3cb39_6.matter = .yes ∧
      allocation check_307eb7b3cb39_6 x = .yes ∧ x.performed check_307eb7b3cb39_6.office check_307eb7b3cb39_6.matter = .no :=
  missing_iff _ _
example : tests check_307eb7b3cb39_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第五条（节选）　发展和改革、司法行政、财政、交通运输、体育、城市管理、数据资源管理、民族宗教、消防救援等部门和机构应当在各自职责范围内，依法做好房屋使用安全管理的相关工作。
职责分工事项
-/
def check_c2db54eb4bf2_5 : Rule := ⟨.allocated, "发展和改革、司法行政、财政、交通运输、体育、城市管理、数据资源管理、民族宗教、消防救援等部门和机构", "依法做好房屋使用安全管理的相关工作"⟩
theorem rule_c2db54eb4bf2_5 (x : Record) :
    assess check_c2db54eb4bf2_5 x = .missing ↔
      x.inScope check_c2db54eb4bf2_5.office check_c2db54eb4bf2_5.matter = .yes ∧
      allocation check_c2db54eb4bf2_5 x = .yes ∧ x.performed check_c2db54eb4bf2_5.office check_c2db54eb4bf2_5.matter = .no :=
  missing_iff _ _
example : tests check_c2db54eb4bf2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第六条（节选）　交通运输部门负责对从事瓶装燃气运输的危险货物道路运输企业和车辆的监管工作。
直接负责事项
-/
def check_ad0bf28ba75d_6 : Rule := ⟨.direct, "交通运输部门", "对从事瓶装燃气运输的危险货物道路运输企业和车辆的监管工作"⟩
theorem rule_ad0bf28ba75d_6 (x : Record) :
    assess check_ad0bf28ba75d_6 x = .missing ↔
      x.inScope check_ad0bf28ba75d_6.office check_ad0bf28ba75d_6.matter = .yes ∧
      allocation check_ad0bf28ba75d_6 x = .yes ∧ x.performed check_ad0bf28ba75d_6.office check_ad0bf28ba75d_6.matter = .no :=
  missing_iff _ _
example : tests check_ad0bf28ba75d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第五条（节选）　生态环境部门负责生活垃圾处理污染防治和有害垃圾的监督管理。
直接负责事项
-/
def check_2488ea1ba969_5 : Rule := ⟨.direct, "生态环境部门", "生活垃圾处理污染防治和有害垃圾的监督管理"⟩
theorem rule_2488ea1ba969_5 (x : Record) :
    assess check_2488ea1ba969_5 x = .missing ↔
      x.inScope check_2488ea1ba969_5.office check_2488ea1ba969_5.matter = .yes ∧
      allocation check_2488ea1ba969_5 x = .yes ∧ x.performed check_2488ea1ba969_5.office check_2488ea1ba969_5.matter = .no :=
  missing_iff _ _
example : tests check_2488ea1ba969_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第五条（节选）　市、县（区）人民政府负责特种设备安全监督管理的部门对本行政区域内电梯安全实施监督管理。
直接负责事项
-/
def check_6ff06faa899d_5 : Rule := ⟨.direct, "市、县（区）人民政府", "特种设备安全监督管理的部门对本行政区域内电梯安全实施监督管理"⟩
theorem rule_6ff06faa899d_5 (x : Record) :
    assess check_6ff06faa899d_5 x = .missing ↔
      x.inScope check_6ff06faa899d_5.office check_6ff06faa899d_5.matter = .yes ∧
      allocation check_6ff06faa899d_5 x = .yes ∧ x.performed check_6ff06faa899d_5.office check_6ff06faa899d_5.matter = .no :=
  missing_iff _ _
example : tests check_6ff06faa899d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第六条（节选）　市和有关县（区）人民政府文化主管部门负责本行政区域内芜湖铁画的保护和发展工作。
直接负责事项
-/
def check_6c5f913967a1_6 : Rule := ⟨.direct, "市和有关县（区）人民政府文化主管部门", "本行政区域内芜湖铁画的保护和发展工作"⟩
theorem rule_6c5f913967a1_6 (x : Record) :
    assess check_6c5f913967a1_6 x = .missing ↔
      x.inScope check_6c5f913967a1_6.office check_6c5f913967a1_6.matter = .yes ∧
      allocation check_6c5f913967a1_6 x = .yes ∧ x.performed check_6c5f913967a1_6.office check_6c5f913967a1_6.matter = .no :=
  missing_iff _ _
example : tests check_6c5f913967a1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
