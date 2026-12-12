import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第八条（节选）　漳州市人民政府负责漳州古城的保护和监督管理工作。
直接负责事项
-/
def check_ee2e672cd247_8 : Rule := ⟨.direct, "漳州市人民政府", "漳州古城的保护和监督管理工作"⟩
theorem rule_ee2e672cd247_8 (x : Record) :
    assess check_ee2e672cd247_8 x = .missing ↔
      x.inScope check_ee2e672cd247_8.office check_ee2e672cd247_8.matter = .yes ∧
      allocation check_ee2e672cd247_8 x = .yes ∧ x.performed check_ee2e672cd247_8.office check_ee2e672cd247_8.matter = .no :=
  missing_iff _ _
example : tests check_ee2e672cd247_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第五十八条（节选）　常务委员会法制工作委员会负责报送备案规章的接收、登记、分送、存档和组织协调等工作。
直接负责事项
-/
def check_a97c2fdcdf8b_58 : Rule := ⟨.direct, "常务委员会法制工作委员会", "报送备案规章的接收、登记、分送、存档和组织协调等工作"⟩
theorem rule_a97c2fdcdf8b_58 (x : Record) :
    assess check_a97c2fdcdf8b_58 x = .missing ↔
      x.inScope check_a97c2fdcdf8b_58.office check_a97c2fdcdf8b_58.matter = .yes ∧
      allocation check_a97c2fdcdf8b_58 x = .yes ∧ x.performed check_a97c2fdcdf8b_58.office check_a97c2fdcdf8b_58.matter = .no :=
  missing_iff _ _
example : tests check_a97c2fdcdf8b_58 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第五条（节选）　林业、水利、海洋与渔业等主管部门在各自职责范围内对农用地土壤污染防治工作实施监督管理。
职责分工事项
-/
def check_14f6752e9731_5 : Rule := ⟨.allocated, "林业、水利、海洋与渔业等主管部门", "对农用地土壤污染防治工作实施监督管理"⟩
theorem rule_14f6752e9731_5 (x : Record) :
    assess check_14f6752e9731_5 x = .missing ↔
      x.inScope check_14f6752e9731_5.office check_14f6752e9731_5.matter = .yes ∧
      allocation check_14f6752e9731_5 x = .yes ∧ x.performed check_14f6752e9731_5.office check_14f6752e9731_5.matter = .no :=
  missing_iff _ _
example : tests check_14f6752e9731_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第五条（节选）　住房和城乡建设主管部门负责公共停车设施建设的监督管理工作。
直接负责事项
-/
def check_9d8a6119fcd8_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "公共停车设施建设的监督管理工作"⟩
theorem rule_9d8a6119fcd8_5 (x : Record) :
    assess check_9d8a6119fcd8_5 x = .missing ↔
      x.inScope check_9d8a6119fcd8_5.office check_9d8a6119fcd8_5.matter = .yes ∧
      allocation check_9d8a6119fcd8_5 x = .yes ∧ x.performed check_9d8a6119fcd8_5.office check_9d8a6119fcd8_5.matter = .no :=
  missing_iff _ _
example : tests check_9d8a6119fcd8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第四条（节选）　市、县（区）人民政府其他有关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_63f46cd41419_4 : Rule := ⟨.allocated, "市、县（区）人民政府其他有关部门", "对大气污染防治实施监督管理"⟩
theorem rule_63f46cd41419_4 (x : Record) :
    assess check_63f46cd41419_4 x = .missing ↔
      x.inScope check_63f46cd41419_4.office check_63f46cd41419_4.matter = .yes ∧
      allocation check_63f46cd41419_4 x = .yes ∧ x.performed check_63f46cd41419_4.office check_63f46cd41419_4.matter = .no :=
  missing_iff _ _
example : tests check_63f46cd41419_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第七条（节选）　市水利主管部门负责市区内河防洪排涝和水利设施建设、维护和管理。
直接负责事项
-/
def check_f69eb893d04a_7 : Rule := ⟨.direct, "市水利主管部门", "市区内河防洪排涝和水利设施建设、维护和管理"⟩
theorem rule_f69eb893d04a_7 (x : Record) :
    assess check_f69eb893d04a_7 x = .missing ↔
      x.inScope check_f69eb893d04a_7.office check_f69eb893d04a_7.matter = .yes ∧
      allocation check_f69eb893d04a_7 x = .yes ∧ x.performed check_f69eb893d04a_7.office check_f69eb893d04a_7.matter = .no :=
  missing_iff _ _
example : tests check_f69eb893d04a_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第五条（节选）　县级人民政府城市管理主管部门负责本辖区建筑垃圾的监督管理工作。
直接负责事项
-/
def check_06ea1a0f2454_5 : Rule := ⟨.direct, "县级人民政府城市管理主管部门", "本辖区建筑垃圾的监督管理工作"⟩
theorem rule_06ea1a0f2454_5 (x : Record) :
    assess check_06ea1a0f2454_5 x = .missing ↔
      x.inScope check_06ea1a0f2454_5.office check_06ea1a0f2454_5.matter = .yes ∧
      allocation check_06ea1a0f2454_5 x = .yes ∧ x.performed check_06ea1a0f2454_5.office check_06ea1a0f2454_5.matter = .no :=
  missing_iff _ _
example : tests check_06ea1a0f2454_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第五条（节选）　县（区）人民政府城市管理部门负责本行政区域内户外广告和招牌设置管理工作。
直接负责事项
-/
def check_5385b59c8073_5 : Rule := ⟨.direct, "县（区）人民政府城市管理部门", "本行政区域内户外广告和招牌设置管理工作"⟩
theorem rule_5385b59c8073_5 (x : Record) :
    assess check_5385b59c8073_5 x = .missing ↔
      x.inScope check_5385b59c8073_5.office check_5385b59c8073_5.matter = .yes ∧
      allocation check_5385b59c8073_5 x = .yes ∧ x.performed check_5385b59c8073_5.office check_5385b59c8073_5.matter = .no :=
  missing_iff _ _
example : tests check_5385b59c8073_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第五条（节选）　生态环境、自然资源、农业农村、市场监督管理、港口、海事、水利、林业等部门应当根据各自职责，做好海域养殖污染防治相关监督管理工作。
职责分工事项
-/
def check_d9b4be4ef8e4_5 : Rule := ⟨.allocated, "生态环境、自然资源、农业农村、市场监督管理、港口、海事、水利、林业等部门", "做好海域养殖污染防治相关监督管理工作"⟩
theorem rule_d9b4be4ef8e4_5 (x : Record) :
    assess check_d9b4be4ef8e4_5 x = .missing ↔
      x.inScope check_d9b4be4ef8e4_5.office check_d9b4be4ef8e4_5.matter = .yes ∧
      allocation check_d9b4be4ef8e4_5 x = .yes ∧ x.performed check_d9b4be4ef8e4_5.office check_d9b4be4ef8e4_5.matter = .no :=
  missing_iff _ _
example : tests check_d9b4be4ef8e4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第六条（节选）　发展改革、财政、自然资源、生态环境、交通运输、水利、应急管理、城市管理、气象等部门按照各自职责，做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_643663e2c9d1_6 : Rule := ⟨.allocated, "发展改革、财政、自然资源、生态环境、交通运输、水利、应急管理、城市管理、气象等部门", "做好海绵城市建设管理相关工作"⟩
theorem rule_643663e2c9d1_6 (x : Record) :
    assess check_643663e2c9d1_6 x = .missing ↔
      x.inScope check_643663e2c9d1_6.office check_643663e2c9d1_6.matter = .yes ∧
      allocation check_643663e2c9d1_6 x = .yes ∧ x.performed check_643663e2c9d1_6.office check_643663e2c9d1_6.matter = .no :=
  missing_iff _ _
example : tests check_643663e2c9d1_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第六条（节选）　市人民政府生态环境主管部门负责对本行政区域内饮用水水源污染防治以及流域水环境保护实施统一监督管理。
直接负责事项
-/
def check_2b80cc9487a2_6 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "对本行政区域内饮用水水源污染防治以及流域水环境保护实施统一监督管理"⟩
theorem rule_2b80cc9487a2_6 (x : Record) :
    assess check_2b80cc9487a2_6 x = .missing ↔
      x.inScope check_2b80cc9487a2_6.office check_2b80cc9487a2_6.matter = .yes ∧
      allocation check_2b80cc9487a2_6 x = .yes ∧ x.performed check_2b80cc9487a2_6.office check_2b80cc9487a2_6.matter = .no :=
  missing_iff _ _
example : tests check_2b80cc9487a2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第三条（节选）　市林业部门作为主管部门负责漳州水仙花保护管理工作。
直接负责事项
-/
def check_711183634ab7_3 : Rule := ⟨.direct, "市林业部门作为主管部门", "漳州水仙花保护管理工作"⟩
theorem rule_711183634ab7_3 (x : Record) :
    assess check_711183634ab7_3 x = .missing ↔
      x.inScope check_711183634ab7_3.office check_711183634ab7_3.matter = .yes ∧
      allocation check_711183634ab7_3 x = .yes ∧ x.performed check_711183634ab7_3.office check_711183634ab7_3.matter = .no :=
  missing_iff _ _
example : tests check_711183634ab7_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
