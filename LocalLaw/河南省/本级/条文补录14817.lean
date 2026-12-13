import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十一条（节选）　生产建设项目水土保持方案的编制办法，按照国务院水行政主管部门的规定执行。
转引依据与办理记录
-/
def check_2b68b592b27e_21 : Rule :=
  ⟨"生产建设项目水土保持方案的编制办法，", "国务院水行政主管部门的规定", "执行", .direct⟩
theorem rule_2b68b592b27e_21 (e : Evidence) :
    documented check_2b68b592b27e_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_2b68b592b27e_21.matter = .yes ∧
      e.identified check_2b68b592b27e_21.basis = .yes ∧ e.fits check_2b68b592b27e_21.matter check_2b68b592b27e_21.basis = .yes ∧
      condition check_2b68b592b27e_21.mode e = true ∧ e.performed check_2b68b592b27e_21.basis check_2b68b592b27e_21.action = .yes :=
  documented_iff check_2b68b592b27e_21 e
example : tests check_2b68b592b27e_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十一条（节选）　防雷装置的设计审核、施工监督、竣工验收，依照国家有关规定执行。
转引依据与办理记录
-/
def check_62eec632d8a4_21 : Rule :=
  ⟨"防雷装置的设计审核、施工监督、竣工验收，", "国家有关规定", "执行", .direct⟩
theorem rule_62eec632d8a4_21 (e : Evidence) :
    documented check_62eec632d8a4_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_62eec632d8a4_21.matter = .yes ∧
      e.identified check_62eec632d8a4_21.basis = .yes ∧ e.fits check_62eec632d8a4_21.matter check_62eec632d8a4_21.basis = .yes ∧
      condition check_62eec632d8a4_21.mode e = true ∧ e.performed check_62eec632d8a4_21.basis check_62eec632d8a4_21.action = .yes :=
  documented_iff check_62eec632d8a4_21 e
example : tests check_62eec632d8a4_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第十一条（节选）　变更或者撤销科学技术协会领导机构成员的，应当按照科学技术协会章程规定的程序进行。
转引依据与办理记录
-/
def check_4fce27b38f0f_11 : Rule :=
  ⟨"变更或者撤销科学技术协会领导机构成员的，应当", "科学技术协会章程规定的程序", "进行", .direct⟩
theorem rule_4fce27b38f0f_11 (e : Evidence) :
    documented check_4fce27b38f0f_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_4fce27b38f0f_11.matter = .yes ∧
      e.identified check_4fce27b38f0f_11.basis = .yes ∧ e.fits check_4fce27b38f0f_11.matter check_4fce27b38f0f_11.basis = .yes ∧
      condition check_4fce27b38f0f_11.mode e = true ∧ e.performed check_4fce27b38f0f_11.basis check_4fce27b38f0f_11.action = .yes :=
  documented_iff check_4fce27b38f0f_11 e
example : tests check_4fce27b38f0f_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第四十六条（节选）　老年人随赡养人或者扶养人生活居住的，可以凭相关证明将户籍迁入赡养人或者扶养人户籍所在地，按照有关规定享受迁入地基本公共服务。
转引依据与办理记录
-/
def check_74d5716a033c_46 : Rule :=
  ⟨"老年人随赡养人或者扶养人生活居住的，可以凭相关证明将户籍迁入赡养人或者扶养人户籍所在地，", "有关规定", "享受迁入地基本公共服务", .direct⟩
theorem rule_74d5716a033c_46 (e : Evidence) :
    documented check_74d5716a033c_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_74d5716a033c_46.matter = .yes ∧
      e.identified check_74d5716a033c_46.basis = .yes ∧ e.fits check_74d5716a033c_46.matter check_74d5716a033c_46.basis = .yes ∧
      condition check_74d5716a033c_46.mode e = true ∧ e.performed check_74d5716a033c_46.basis check_74d5716a033c_46.action = .yes :=
  documented_iff check_74d5716a033c_46 e
example : tests check_74d5716a033c_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第二十五条（节选）　参加职业培训的贫困人口、毕业年度高校毕业生、城乡未继续升学的应届中学毕业生、农村转移就业劳动者、城镇登记失业人员，以及符合条件的企业在职职工，可以按照国家规定享受职业培训补贴。
转引依据与办理记录
-/
def check_04015588d653_25 : Rule :=
  ⟨"参加职业培训的贫困人口、毕业年度高校毕业生、城乡未继续升学的应届中学毕业生、农村转移就业劳动者、城镇登记失业人员，以及符合条件的企业在职职工，可以", "国家规定", "享受职业培训补贴", .direct⟩
theorem rule_04015588d653_25 (e : Evidence) :
    documented check_04015588d653_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_04015588d653_25.matter = .yes ∧
      e.identified check_04015588d653_25.basis = .yes ∧ e.fits check_04015588d653_25.matter check_04015588d653_25.basis = .yes ∧
      condition check_04015588d653_25.mode e = true ∧ e.performed check_04015588d653_25.basis check_04015588d653_25.action = .yes :=
  documented_iff check_04015588d653_25 e
example : tests check_04015588d653_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第三十一条（节选）　非物质文化遗产代表性项目的代表性传承人应当按照本条例有关非物质文化遗产代表性项目评审的规定进行认定。
转引依据与办理记录
-/
def check_29e69fa4323d_31 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人应当", "本条例有关非物质文化遗产代表性项目评审的规定", "进行认定", .direct⟩
theorem rule_29e69fa4323d_31 (e : Evidence) :
    documented check_29e69fa4323d_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_29e69fa4323d_31.matter = .yes ∧
      e.identified check_29e69fa4323d_31.basis = .yes ∧ e.fits check_29e69fa4323d_31.matter check_29e69fa4323d_31.basis = .yes ∧
      condition check_29e69fa4323d_31.mode e = true ∧ e.performed check_29e69fa4323d_31.basis check_29e69fa4323d_31.action = .yes :=
  documented_iff check_29e69fa4323d_31 e
example : tests check_29e69fa4323d_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
