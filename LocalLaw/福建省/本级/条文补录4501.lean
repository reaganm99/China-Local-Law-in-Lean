import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十五条（节选）　具体办法由实验区管委会制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_f566009be44a_15 : Rule := ⟨"具体办法由实验区管委会制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_f566009be44a_15 (e : Evidence) : review check_f566009be44a_15 e = .met ↔ inOrder check_f566009be44a_15 e :=
  ordered_iff check_f566009be44a_15 e
example : tests check_f566009be44a_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十三条（节选）　设区的市、县（市、区）人民政府传统风貌建筑主管部门应当会同文化和旅游主管部门，筛选普查数据，提出传统风貌建筑保护名录的初步名单，经专家论证，并征求所有权人的意见，报同级人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_541ff0189d65_13 : Rule := ⟨"设区的市、县（市、区）人民政府传统风貌建筑主管部门应当会同文化和旅游主管部门，筛选普查数据，提出传统风貌建筑保护名录的初步名单，经专家论证，并征求所有权人的意见，", "报", "同级人民政府", .approval, .publicNotice, none⟩
theorem rule_541ff0189d65_13 (e : Evidence) : review check_541ff0189d65_13 e = .met ↔ inOrder check_541ff0189d65_13 e :=
  ordered_iff check_541ff0189d65_13 e
example : tests check_541ff0189d65_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十九条（节选）　设区的市、县（市、区）人民政府传统风貌建筑主管部门会同文化和旅游主管部门、自然资源主管部门，根据空间格局、景观形态等确定保护范围，组织有关部门、专家进行论证，报同级人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_541ff0189d65_19 : Rule := ⟨"设区的市、县（市、区）人民政府传统风貌建筑主管部门会同文化和旅游主管部门、自然资源主管部门，根据空间格局、景观形态等确定保护范围，组织有关部门、专家进行论证，", "报", "同级人民政府", .approval, .publicNotice, none⟩
theorem rule_541ff0189d65_19 (e : Evidence) : review check_541ff0189d65_19 e = .met ↔ inOrder check_541ff0189d65_19 e :=
  ordered_iff check_541ff0189d65_19 e
example : tests check_541ff0189d65_19 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第十七条（节选）　土地整理规划由土地行政主管都门和农业行政主管部门负责编制，并报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_bd5961d96c6d_17 : Rule := ⟨"土地整理规划由土地行政主管都门和农业行政主管部门负责编制，并", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_bd5961d96c6d_17 (e : Evidence) : review check_bd5961d96c6d_17 e = .met ↔ inOrder check_bd5961d96c6d_17 e :=
  ordered_iff check_bd5961d96c6d_17 e
example : tests check_bd5961d96c6d_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十一条（节选）　其他禁止拖拉机通行的道路，由设区的市人民政府根据当地情况提出方案，报请省人民政府批准后公布实施。
报批后两项程序核对
-/
def check_cfc84faa2a5f_31 : Rule := ⟨"其他禁止拖拉机通行的道路，由设区的市人民政府根据当地情况提出方案，", "报请", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_cfc84faa2a5f_31 (e : Evidence) : review check_cfc84faa2a5f_31 e = .met ↔ inOrder check_cfc84faa2a5f_31 e :=
  ordered_iff check_cfc84faa2a5f_31 e
example : tests check_cfc84faa2a5f_31 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十条（节选）　非住宅专项维修资金收取、使用、管理办法由省人民政府住房和城乡建设主管部门制定，报省人民政府批准后施行。
报批后单项程序核对
-/
def check_acc8978a5a84_50 : Rule := ⟨"非住宅专项维修资金收取、使用、管理办法由省人民政府住房和城乡建设主管部门制定，", "报", "省人民政府", .approval, .commence, none⟩
theorem rule_acc8978a5a84_50 (e : Evidence) : review check_acc8978a5a84_50 e = .met ↔ inOrder check_acc8978a5a84_50 e :=
  ordered_iff check_acc8978a5a84_50 e
example : tests check_acc8978a5a84_50 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第九条（节选）　省人民政府发展改革部门会同有关行政主管部门，依法制定本条例规定必须进行招标项目的具体范围和规模标准，报省人民政府批准后公布施行。
报批后两项程序核对
-/
def check_e6718b0a6d5c_9 : Rule := ⟨"省人民政府发展改革部门会同有关行政主管部门，依法制定本条例规定必须进行招标项目的具体范围和规模标准，", "报", "省人民政府", .approval, .publish, some .commence⟩
theorem rule_e6718b0a6d5c_9 (e : Evidence) : review check_e6718b0a6d5c_9 e = .met ↔ inOrder check_e6718b0a6d5c_9 e :=
  ordered_iff check_e6718b0a6d5c_9 e
example : tests check_e6718b0a6d5c_9 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十七条（节选）　村镇基础设施配套费收取办法由省建设委员会制定，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_75a7ddc08d4e_37 : Rule := ⟨"村镇基础设施配套费收取办法由省建设委员会制定，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_75a7ddc08d4e_37 (e : Evidence) : review check_75a7ddc08d4e_37 e = .met ↔ inOrder check_75a7ddc08d4e_37 e :=
  ordered_iff check_75a7ddc08d4e_37 e
example : tests check_75a7ddc08d4e_37 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第六十二条（节选）　专项维修资金收取、使用、管理和监督的具体办法，由省人民政府物业管理主管部门会同财政部门制定，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_52156570acf2_62 : Rule := ⟨"专项维修资金收取、使用、管理和监督的具体办法，由省人民政府物业管理主管部门会同财政部门制定，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_52156570acf2_62 (e : Evidence) : review check_52156570acf2_62 e = .met ↔ inOrder check_52156570acf2_62 e :=
  ordered_iff check_52156570acf2_62 e
example : tests check_52156570acf2_62 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第十四条（节选）　生态公益林区划界定和调整的具体办法由省人民政府林业主管部门会同财政部门制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_f4396bc09c9d_14 : Rule := ⟨"生态公益林区划界定和调整的具体办法由省人民政府林业主管部门会同财政部门制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_f4396bc09c9d_14 (e : Evidence) : review check_f4396bc09c9d_14 e = .met ↔ inOrder check_f4396bc09c9d_14 e :=
  ordered_iff check_f4396bc09c9d_14 e
example : tests check_f4396bc09c9d_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第三十五条（节选）　具体标准和实施时间由省人民政府粮食和储备主管部门提出，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_3eec6a90b5bc_35 : Rule := ⟨"具体标准和实施时间由省人民政府粮食和储备主管部门提出，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_3eec6a90b5bc_35 (e : Evidence) : review check_3eec6a90b5bc_35 e = .met ↔ inOrder check_3eec6a90b5bc_35 e :=
  ordered_iff check_3eec6a90b5bc_35 e
example : tests check_3eec6a90b5bc_35 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第三十三条（节选）　省级文化生态保护区管理办法，由省人民政府文化主管部门会同有关部门制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_a7b32e078eb1_33 : Rule := ⟨"省级文化生态保护区管理办法，由省人民政府文化主管部门会同有关部门制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_a7b32e078eb1_33 (e : Evidence) : review check_a7b32e078eb1_33 e = .met ↔ inOrder check_a7b32e078eb1_33 e :=
  ordered_iff check_a7b32e078eb1_33 e
example : tests check_a7b32e078eb1_33 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
