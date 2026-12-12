import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第四条（节选）　娄星区人民政府自然资源、住房和城乡建设、水利、林业等部门应当按照各自职责，共同做好仙女寨区域的保护和管理工作。
职责分工事项
-/
def check_4f09f67f024d_4 : Rule := ⟨.allocated, "娄星区人民政府自然资源、住房和城乡建设、水利、林业等部门", "共同做好仙女寨区域的保护和管理工作"⟩
theorem rule_4f09f67f024d_4 (x : Record) :
    assess check_4f09f67f024d_4 x = .missing ↔
      x.inScope check_4f09f67f024d_4.office check_4f09f67f024d_4.matter = .yes ∧
      allocation check_4f09f67f024d_4 x = .yes ∧ x.performed check_4f09f67f024d_4.office check_4f09f67f024d_4.matter = .no :=
  missing_iff _ _
example : tests check_4f09f67f024d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第二条（节选）　市、县（市、区）人民政府发展和改革部门负责综合协调先进材料产业发展工作；
直接负责事项
-/
def check_ef897582b37c_2 : Rule := ⟨.direct, "市、县（市、区）人民政府发展和改革部门", "综合协调先进材料产业发展工作"⟩
theorem rule_ef897582b37c_2 (x : Record) :
    assess check_ef897582b37c_2 x = .missing ↔
      x.inScope check_ef897582b37c_2.office check_ef897582b37c_2.matter = .yes ∧
      allocation check_ef897582b37c_2 x = .yes ∧ x.performed check_ef897582b37c_2.office check_ef897582b37c_2.matter = .no :=
  missing_iff _ _
example : tests check_ef897582b37c_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责农村住房建设宅基地的改革和监督管理服务工作。
直接负责事项
-/
def check_a48e59a5e5f7_5 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "农村住房建设宅基地的改革和监督管理服务工作"⟩
theorem rule_a48e59a5e5f7_5 (x : Record) :
    assess check_a48e59a5e5f7_5 x = .missing ↔
      x.inScope check_a48e59a5e5f7_5.office check_a48e59a5e5f7_5.matter = .yes ∧
      allocation check_a48e59a5e5f7_5 x = .yes ∧ x.performed check_a48e59a5e5f7_5.office check_a48e59a5e5f7_5.matter = .no :=
  missing_iff _ _
example : tests check_a48e59a5e5f7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第十二条（节选）　市人民政府生态环境主管部门及其有关派出机构负责孙水河水污染防治和生态环境保护的统一监督管理。
直接负责事项
-/
def check_eda45f650239_12 : Rule := ⟨.direct, "市人民政府生态环境主管部门及其有关派出机构", "孙水河水污染防治和生态环境保护的统一监督管理"⟩
theorem rule_eda45f650239_12 (x : Record) :
    assess check_eda45f650239_12 x = .missing ↔
      x.inScope check_eda45f650239_12.office check_eda45f650239_12.matter = .yes ∧
      allocation check_eda45f650239_12 x = .yes ∧ x.performed check_eda45f650239_12.office check_eda45f650239_12.matter = .no :=
  missing_iff _ _
example : tests check_eda45f650239_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第十七条（节选）　市人民政府生态环境主管部门及其有关派出机构、孙水河流域县级以上人民政府水行政等主管部门应当依照各自职责权限建立孙水河流域重点污染物排放总量控制、污染物排放监测和水功能区限制纳污等制度。
职责分工事项
-/
def check_eda45f650239_17 : Rule := ⟨.allocated, "市人民政府生态环境主管部门及其有关派出机构、孙水河流域县级以上人民政府水行政等主管部门", "建立孙水河流域重点污染物排放总量控制、污染物排放监测和水功能区限制纳污等制度"⟩
theorem rule_eda45f650239_17 (x : Record) :
    assess check_eda45f650239_17 x = .missing ↔
      x.inScope check_eda45f650239_17.office check_eda45f650239_17.matter = .yes ∧
      allocation check_eda45f650239_17 x = .yes ∧ x.performed check_eda45f650239_17.office check_eda45f650239_17.matter = .no :=
  missing_iff _ _
example : tests check_eda45f650239_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文节选
第四条（节选）　自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、应急管理、市场监管、气象、消防救援等部门和机构按照各自职责做好户外广告和招牌设置的监督管理工作。
职责分工事项
-/
def check_e8a57e1c866d_4 : Rule := ⟨.allocated, "自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、应急管理、市场监管、气象、消防救援等部门和机构", "做好户外广告和招牌设置的监督管理工作"⟩
theorem rule_e8a57e1c866d_4 (x : Record) :
    assess check_e8a57e1c866d_4 x = .missing ↔
      x.inScope check_e8a57e1c866d_4.office check_e8a57e1c866d_4.matter = .yes ∧
      allocation check_e8a57e1c866d_4 x = .yes ∧ x.performed check_e8a57e1c866d_4.office check_e8a57e1c866d_4.matter = .no :=
  missing_iff _ _
example : tests check_e8a57e1c866d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第五条（节选）　娄底市人民政府、涟源市人民政府林业主管部门负责湄江风景名胜区的监督管理工作。
直接负责事项
-/
def check_b65071f4cc50_5 : Rule := ⟨.direct, "娄底市人民政府、涟源市人民政府林业主管部门", "湄江风景名胜区的监督管理工作"⟩
theorem rule_b65071f4cc50_5 (x : Record) :
    assess check_b65071f4cc50_5 x = .missing ↔
      x.inScope check_b65071f4cc50_5.office check_b65071f4cc50_5.matter = .yes ∧
      allocation check_b65071f4cc50_5 x = .yes ∧ x.performed check_b65071f4cc50_5.office check_b65071f4cc50_5.matter = .no :=
  missing_iff _ _
example : tests check_b65071f4cc50_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
