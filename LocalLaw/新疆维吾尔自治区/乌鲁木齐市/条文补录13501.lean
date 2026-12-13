import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第五条（节选）　前款规定的重大事项应当按照市人大常委会的要求报告。
转引依据与办理记录
-/
def check_f41fe4b5c920_5 : Rule :=
  ⟨"前款规定的重大事项应当", "市人大常委会的要求", "报告", .direct⟩
theorem rule_f41fe4b5c920_5 (e : Evidence) :
    documented check_f41fe4b5c920_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_f41fe4b5c920_5.matter = .yes ∧
      e.identified check_f41fe4b5c920_5.basis = .yes ∧ e.fits check_f41fe4b5c920_5.matter check_f41fe4b5c920_5.basis = .yes ∧
      condition check_f41fe4b5c920_5.mode e = true ∧ e.performed check_f41fe4b5c920_5.basis check_f41fe4b5c920_5.action = .yes :=
  documented_iff check_f41fe4b5c920_5 e
example : tests check_f41fe4b5c920_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第七条（节选）　市人大常委会讨论、决定重大事项，应按照《乌鲁木齐市人大常委会议事规则》规定的程序进行。
转引依据与办理记录
-/
def check_f41fe4b5c920_7 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，应", "《乌鲁木齐市人大常委会议事规则》规定的程序", "进行", .direct⟩
theorem rule_f41fe4b5c920_7 (e : Evidence) :
    documented check_f41fe4b5c920_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_f41fe4b5c920_7.matter = .yes ∧
      e.identified check_f41fe4b5c920_7.basis = .yes ∧ e.fits check_f41fe4b5c920_7.matter check_f41fe4b5c920_7.basis = .yes ∧
      condition check_f41fe4b5c920_7.mode e = true ∧ e.performed check_f41fe4b5c920_7.basis check_f41fe4b5c920_7.action = .yes :=
  documented_iff check_f41fe4b5c920_7 e
example : tests check_f41fe4b5c920_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第十二条（节选）　新建住宅的供水设施应当按照“水表出户、一户一表”的要求进行设计和建设。
转引依据与办理记录
-/
def check_59caad0b5898_12 : Rule :=
  ⟨"新建住宅的供水设施应当", "“水表出户、一户一表”的要求", "进行设计和建设", .direct⟩
theorem rule_59caad0b5898_12 (e : Evidence) :
    documented check_59caad0b5898_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_59caad0b5898_12.matter = .yes ∧
      e.identified check_59caad0b5898_12.basis = .yes ∧ e.fits check_59caad0b5898_12.matter check_59caad0b5898_12.basis = .yes ∧
      condition check_59caad0b5898_12.mode e = true ∧ e.performed check_59caad0b5898_12.basis check_59caad0b5898_12.action = .yes :=
  documented_iff check_59caad0b5898_12 e
example : tests check_59caad0b5898_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第二十九条（节选）　违反本条例应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_1593c14a785c_29 : Rule :=
  ⟨"违反本条例应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_1593c14a785c_29 (e : Evidence) :
    documented check_1593c14a785c_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_1593c14a785c_29.matter = .yes ∧
      e.identified check_1593c14a785c_29.basis = .yes ∧ e.fits check_1593c14a785c_29.matter check_1593c14a785c_29.basis = .yes ∧
      condition check_1593c14a785c_29.mode e = true ∧ e.performed check_1593c14a785c_29.basis check_1593c14a785c_29.action = .yes :=
  documented_iff check_1593c14a785c_29 e
example : tests check_1593c14a785c_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六十六条（节选）　司法机关工作人员在司法活动中，违反本条例规定，由其所在机关按照《中华人民共和国法官法》、《中华人民共和国检察官法》以及最高人民法院、最高人民检察院有关规定处理。
转引依据与办理记录
-/
def check_55bb1cc815a9_66 : Rule :=
  ⟨"司法机关工作人员在司法活动中，违反本条例规定，由其所在机关", "《中华人民共和国法官法》、《中华人民共和国检察官法》以及最高人民法院、最高人民检察院有关规定", "处理", .direct⟩
theorem rule_55bb1cc815a9_66 (e : Evidence) :
    documented check_55bb1cc815a9_66 e = true ↔ e.sameVersion = true ∧ e.inScope check_55bb1cc815a9_66.matter = .yes ∧
      e.identified check_55bb1cc815a9_66.basis = .yes ∧ e.fits check_55bb1cc815a9_66.matter check_55bb1cc815a9_66.basis = .yes ∧
      condition check_55bb1cc815a9_66.mode e = true ∧ e.performed check_55bb1cc815a9_66.basis check_55bb1cc815a9_66.action = .yes :=
  documented_iff check_55bb1cc815a9_66 e
example : tests check_55bb1cc815a9_66 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
