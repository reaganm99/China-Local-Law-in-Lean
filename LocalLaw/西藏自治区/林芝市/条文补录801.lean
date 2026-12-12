import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第五条（节选）　公安机关负责出租房治安的统一监督管理。
直接负责事项
-/
def check_f4fe4f2bf951_5 : Rule := ⟨.direct, "公安机关", "出租房治安的统一监督管理"⟩
theorem rule_f4fe4f2bf951_5 (x : Record) :
    assess check_f4fe4f2bf951_5 x = .missing ↔
      x.inScope check_f4fe4f2bf951_5.office check_f4fe4f2bf951_5.matter = .yes ∧
      allocation check_f4fe4f2bf951_5 x = .yes ∧ x.performed check_f4fe4f2bf951_5.office check_f4fe4f2bf951_5.matter = .no :=
  missing_iff _ _
example : tests check_f4fe4f2bf951_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第三十二条（节选）　市人民政府负责出租房信息服务与监管平台的开发建设、管理与维护。
直接负责事项
-/
def check_f4fe4f2bf951_32 : Rule := ⟨.direct, "市人民政府", "出租房信息服务与监管平台的开发建设、管理与维护"⟩
theorem rule_f4fe4f2bf951_32 (x : Record) :
    assess check_f4fe4f2bf951_32 x = .missing ↔
      x.inScope check_f4fe4f2bf951_32.office check_f4fe4f2bf951_32.matter = .yes ∧
      allocation check_f4fe4f2bf951_32 x = .yes ∧ x.performed check_f4fe4f2bf951_32.office check_f4fe4f2bf951_32.matter = .no :=
  missing_iff _ _
example : tests check_f4fe4f2bf951_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第五条（节选）　市、县（区）市容和环境卫生主管部门负责本辖区内的市容和环境卫生管理工作。
直接负责事项
-/
def check_c6fdfacb15a4_5 : Rule := ⟨.direct, "市、县（区）市容和环境卫生主管部门", "本辖区内的市容和环境卫生管理工作"⟩
theorem rule_c6fdfacb15a4_5 (x : Record) :
    assess check_c6fdfacb15a4_5 x = .missing ↔
      x.inScope check_c6fdfacb15a4_5.office check_c6fdfacb15a4_5.matter = .yes ∧
      allocation check_c6fdfacb15a4_5 x = .yes ∧ x.performed check_c6fdfacb15a4_5.office check_c6fdfacb15a4_5.matter = .no :=
  missing_iff _ _
example : tests check_c6fdfacb15a4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第六条（节选）　市场监督管理部门负责对民宿经营、食品安全、特种设备安全情况实施监督检查。
直接负责事项
-/
def check_1a0c1522651b_6 : Rule := ⟨.direct, "市场监督管理部门", "对民宿经营、食品安全、特种设备安全情况实施监督检查"⟩
theorem rule_1a0c1522651b_6 (x : Record) :
    assess check_1a0c1522651b_6 x = .missing ↔
      x.inScope check_1a0c1522651b_6.office check_1a0c1522651b_6.matter = .yes ∧
      allocation check_1a0c1522651b_6 x = .yes ∧ x.performed check_1a0c1522651b_6.office check_1a0c1522651b_6.matter = .no :=
  missing_iff _ _
example : tests check_1a0c1522651b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第二十二条（节选）　市、县（区）人民政府林业和草原主管部门负责本辖区生态公益林管护人员的定责、管理、培训、监督和考核。
直接负责事项
-/
def check_f5e18b26812c_22 : Rule := ⟨.direct, "市、县（区）人民政府林业和草原主管部门", "本辖区生态公益林管护人员的定责、管理、培训、监督和考核"⟩
theorem rule_f5e18b26812c_22 (x : Record) :
    assess check_f5e18b26812c_22 x = .missing ↔
      x.inScope check_f5e18b26812c_22.office check_f5e18b26812c_22.matter = .yes ∧
      allocation check_f5e18b26812c_22 x = .yes ∧ x.performed check_f5e18b26812c_22.office check_f5e18b26812c_22.matter = .no :=
  missing_iff _ _
example : tests check_f5e18b26812c_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第七条（节选）　市、县（市、区）人民政府文化（文物）和旅游主管部门负责指导、协调、监督和组织实施红色文化资源保护利用工作。
直接负责事项
-/
def check_baf2b0814e43_7 : Rule := ⟨.direct, "市、县（市、区）人民政府文化（文物）和旅游主管部门", "指导、协调、监督和组织实施红色文化资源保护利用工作"⟩
theorem rule_baf2b0814e43_7 (x : Record) :
    assess check_baf2b0814e43_7 x = .missing ↔
      x.inScope check_baf2b0814e43_7.office check_baf2b0814e43_7.matter = .yes ∧
      allocation check_baf2b0814e43_7 x = .yes ∧ x.performed check_baf2b0814e43_7.office check_baf2b0814e43_7.matter = .no :=
  missing_iff _ _
example : tests check_baf2b0814e43_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
