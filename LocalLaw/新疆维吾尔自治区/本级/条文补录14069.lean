import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十一条（节选）　开发区财政部门在业务上接受自治区财政主管部门的指导，其税收分成以及企业和个人税收减、免、退的认定按照国家和自治区的有关规定执行。
转引依据与办理记录
-/
def check_71aceb39468a_11 : Rule :=
  ⟨"开发区财政部门在业务上接受自治区财政主管部门的指导，其税收分成以及企业和个人税收减、免、退的认定", "国家和自治区的有关规定", "执行", .direct⟩
theorem rule_71aceb39468a_11 (e : Evidence) :
    documented check_71aceb39468a_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_71aceb39468a_11.matter = .yes ∧
      e.identified check_71aceb39468a_11.basis = .yes ∧ e.fits check_71aceb39468a_11.matter check_71aceb39468a_11.basis = .yes ∧
      condition check_71aceb39468a_11.mode e = true ∧ e.performed check_71aceb39468a_11.basis check_71aceb39468a_11.action = .yes :=
  documented_iff check_71aceb39468a_11 e
example : tests check_71aceb39468a_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十三条（节选）　设立喀什综合保税区，综合保税区管理委员会由开发区管委会管理，其业务接受海关的监督和指导，所属功能和有关税收、外汇政策按照国家有关规定执行。
转引依据与办理记录
-/
def check_71aceb39468a_13 : Rule :=
  ⟨"设立喀什综合保税区，综合保税区管理委员会由开发区管委会管理，其业务接受海关的监督和指导，所属功能和有关税收、外汇政策", "国家有关规定", "执行", .direct⟩
theorem rule_71aceb39468a_13 (e : Evidence) :
    documented check_71aceb39468a_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_71aceb39468a_13.matter = .yes ∧
      e.identified check_71aceb39468a_13.basis = .yes ∧ e.fits check_71aceb39468a_13.matter check_71aceb39468a_13.basis = .yes ∧
      condition check_71aceb39468a_13.mode e = true ∧ e.performed check_71aceb39468a_13.basis check_71aceb39468a_13.action = .yes :=
  documented_iff check_71aceb39468a_13 e
example : tests check_71aceb39468a_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第十九条（节选）　培训收费应当按照财政、价格主管部门核定的收费项目和标准执行。
转引依据与办理记录
-/
def check_57e0f1838940_19 : Rule :=
  ⟨"培训收费应当", "财政、价格主管部门核定的收费项目和标准", "执行", .direct⟩
theorem rule_57e0f1838940_19 (e : Evidence) :
    documented check_57e0f1838940_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_57e0f1838940_19.matter = .yes ∧
      e.identified check_57e0f1838940_19.basis = .yes ∧ e.fits check_57e0f1838940_19.matter check_57e0f1838940_19.basis = .yes ∧
      condition check_57e0f1838940_19.mode e = true ∧ e.performed check_57e0f1838940_19.basis check_57e0f1838940_19.action = .yes :=
  documented_iff check_57e0f1838940_19 e
example : tests check_57e0f1838940_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第六条（节选）　对产生显著经济效益、社会效益的专利项目的单位和发明人、设计人，按照国家和自治区有关规定给予奖励。
转引依据与办理记录
-/
def check_eed0a35e25bf_6 : Rule :=
  ⟨"对产生显著经济效益、社会效益的专利项目的单位和发明人、设计人，", "国家和自治区有关规定", "给予奖励", .direct⟩
theorem rule_eed0a35e25bf_6 (e : Evidence) :
    documented check_eed0a35e25bf_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_eed0a35e25bf_6.matter = .yes ∧
      e.identified check_eed0a35e25bf_6.basis = .yes ∧ e.fits check_eed0a35e25bf_6.matter check_eed0a35e25bf_6.basis = .yes ∧
      condition check_eed0a35e25bf_6.mode e = true ∧ e.performed check_eed0a35e25bf_6.basis check_eed0a35e25bf_6.action = .yes :=
  documented_iff check_eed0a35e25bf_6 e
example : tests check_eed0a35e25bf_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十一条（节选）　企业事业单位为研究和开发专利产品所发生的费用，依照有关法律、法规的规定享受税收优惠。
转引依据与办理记录
-/
def check_eed0a35e25bf_11 : Rule :=
  ⟨"企业事业单位为研究和开发专利产品所发生的费用，", "有关法律、法规的规定", "享受税收优惠", .direct⟩
theorem rule_eed0a35e25bf_11 (e : Evidence) :
    documented check_eed0a35e25bf_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_eed0a35e25bf_11.matter = .yes ∧
      e.identified check_eed0a35e25bf_11.basis = .yes ∧ e.fits check_eed0a35e25bf_11.matter check_eed0a35e25bf_11.basis = .yes ∧
      condition check_eed0a35e25bf_11.mode e = true ∧ e.performed check_eed0a35e25bf_11.basis check_eed0a35e25bf_11.action = .yes :=
  documented_iff check_eed0a35e25bf_11 e
example : tests check_eed0a35e25bf_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十七条（节选）　专利申请权转让、专利权转让和专利实施许可取得的技术性收入，依照有关法律、法规的规定享受税收优惠。
转引依据与办理记录
-/
def check_eed0a35e25bf_17 : Rule :=
  ⟨"专利申请权转让、专利权转让和专利实施许可取得的技术性收入，", "有关法律、法规的规定", "享受税收优惠", .direct⟩
theorem rule_eed0a35e25bf_17 (e : Evidence) :
    documented check_eed0a35e25bf_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_eed0a35e25bf_17.matter = .yes ∧
      e.identified check_eed0a35e25bf_17.basis = .yes ∧ e.fits check_eed0a35e25bf_17.matter check_eed0a35e25bf_17.basis = .yes ∧
      condition check_eed0a35e25bf_17.mode e = true ∧ e.performed check_eed0a35e25bf_17.basis check_eed0a35e25bf_17.action = .yes :=
  documented_iff check_eed0a35e25bf_17 e
example : tests check_eed0a35e25bf_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十三条（节选）　监督抽查中发现产品质量不合格的，依照《中华人民共和国产品质量法》第十七条的规定予以处理。
转引依据与办理记录
-/
def check_8cdc854803cc_13 : Rule :=
  ⟨"监督抽查中发现产品质量不合格的，", "《中华人民共和国产品质量法》第十七条的规定", "予以处理", .direct⟩
theorem rule_8cdc854803cc_13 (e : Evidence) :
    documented check_8cdc854803cc_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_8cdc854803cc_13.matter = .yes ∧
      e.identified check_8cdc854803cc_13.basis = .yes ∧ e.fits check_8cdc854803cc_13.matter check_8cdc854803cc_13.basis = .yes ∧
      condition check_8cdc854803cc_13.mode e = true ∧ e.performed check_8cdc854803cc_13.basis check_8cdc854803cc_13.action = .yes :=
  documented_iff check_8cdc854803cc_13 e
example : tests check_8cdc854803cc_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三条（节选）　自治区人大常委会任命地方国家机关工作人员，坚持党管干部和民主集中制原则，严格依照法定程序进行。
转引依据与办理记录
-/
def check_0a61a79d654c_3 : Rule :=
  ⟨"自治区人大常委会任命地方国家机关工作人员，坚持党管干部和民主集中制原则，严格", "法定程序", "进行", .direct⟩
theorem rule_0a61a79d654c_3 (e : Evidence) :
    documented check_0a61a79d654c_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_0a61a79d654c_3.matter = .yes ∧
      e.identified check_0a61a79d654c_3.basis = .yes ∧ e.fits check_0a61a79d654c_3.matter check_0a61a79d654c_3.basis = .yes ∧
      condition check_0a61a79d654c_3.mode e = true ∧ e.performed check_0a61a79d654c_3.basis check_0a61a79d654c_3.action = .yes :=
  documented_iff check_0a61a79d654c_3 e
example : tests check_0a61a79d654c_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十一条（节选）　提请自治区人大常委会决定任命的人选未获通过时，可根据工作需要和本人条件，由提请人向下一次常委会会议继续提名。
转引依据与办理记录
-/
def check_0a61a79d654c_21 : Rule :=
  ⟨"提请自治区人大常委会决定任命的人选未获通过时，可", "工作需要和本人条件", "由提请人向下一次常委会会议继续提名", .direct⟩
theorem rule_0a61a79d654c_21 (e : Evidence) :
    documented check_0a61a79d654c_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_0a61a79d654c_21.matter = .yes ∧
      e.identified check_0a61a79d654c_21.basis = .yes ∧ e.fits check_0a61a79d654c_21.matter check_0a61a79d654c_21.basis = .yes ∧
      condition check_0a61a79d654c_21.mode e = true ∧ e.performed check_0a61a79d654c_21.basis check_0a61a79d654c_21.action = .yes :=
  documented_iff check_0a61a79d654c_21 e
example : tests check_0a61a79d654c_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十八条（节选）　确因工作需要进行个别调整时，应当按照法定程序进行。
转引依据与办理记录
-/
def check_0a61a79d654c_28 : Rule :=
  ⟨"确因工作需要进行个别调整时，应当", "法定程序", "进行", .direct⟩
theorem rule_0a61a79d654c_28 (e : Evidence) :
    documented check_0a61a79d654c_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_0a61a79d654c_28.matter = .yes ∧
      e.identified check_0a61a79d654c_28.basis = .yes ∧ e.fits check_0a61a79d654c_28.matter check_0a61a79d654c_28.basis = .yes ∧
      condition check_0a61a79d654c_28.mode e = true ∧ e.performed check_0a61a79d654c_28.basis check_0a61a79d654c_28.action = .yes :=
  documented_iff check_0a61a79d654c_28 e
example : tests check_0a61a79d654c_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十八条（节选）　常务委员会认为审议的重大事项需要提交自治区人民代表大会讨论决定的，应当依照法定程序提交自治区人民代表大会讨论决定。
转引依据与办理记录
-/
def check_0985764f5aa9_18 : Rule :=
  ⟨"常务委员会认为审议的重大事项需要提交自治区人民代表大会讨论决定的，应当", "法定程序", "提交自治区人民代表大会讨论决定", .direct⟩
theorem rule_0985764f5aa9_18 (e : Evidence) :
    documented check_0985764f5aa9_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_0985764f5aa9_18.matter = .yes ∧
      e.identified check_0985764f5aa9_18.basis = .yes ∧ e.fits check_0985764f5aa9_18.matter check_0985764f5aa9_18.basis = .yes ∧
      condition check_0985764f5aa9_18.mode e = true ∧ e.performed check_0985764f5aa9_18.basis check_0985764f5aa9_18.action = .yes :=
  documented_iff check_0985764f5aa9_18 e
example : tests check_0985764f5aa9_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二十二条（节选）　常务委员会审议、决定人事任免案、撤职案和辞职请求，依照自治区人民代表大会常务委员会人事任免办法办理。
转引依据与办理记录
-/
def check_f9fdba8a2601_22 : Rule :=
  ⟨"常务委员会审议、决定人事任免案、撤职案和辞职请求，", "自治区人民代表大会常务委员会人事任免办法", "办理", .direct⟩
theorem rule_f9fdba8a2601_22 (e : Evidence) :
    documented check_f9fdba8a2601_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_f9fdba8a2601_22.matter = .yes ∧
      e.identified check_f9fdba8a2601_22.basis = .yes ∧ e.fits check_f9fdba8a2601_22.matter check_f9fdba8a2601_22.basis = .yes ∧
      condition check_f9fdba8a2601_22.mode e = true ∧ e.performed check_f9fdba8a2601_22.basis check_f9fdba8a2601_22.action = .yes :=
  documented_iff check_f9fdba8a2601_22 e
example : tests check_f9fdba8a2601_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二十七条（节选）　向常务委员会报请批准的地方性法规和自治条例、单行条例的审查批准程序，依照自治区人民代表大会及其常务委员会立法条例的有关规定办理。
转引依据与办理记录
-/
def check_f9fdba8a2601_27 : Rule :=
  ⟨"向常务委员会报请批准的地方性法规和自治条例、单行条例的审查批准程序，", "自治区人民代表大会及其常务委员会立法条例的有关规定", "办理", .direct⟩
theorem rule_f9fdba8a2601_27 (e : Evidence) :
    documented check_f9fdba8a2601_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_f9fdba8a2601_27.matter = .yes ∧
      e.identified check_f9fdba8a2601_27.basis = .yes ∧ e.fits check_f9fdba8a2601_27.matter check_f9fdba8a2601_27.basis = .yes ∧
      condition check_f9fdba8a2601_27.mode e = true ∧ e.performed check_f9fdba8a2601_27.basis check_f9fdba8a2601_27.action = .yes :=
  documented_iff check_f9fdba8a2601_27 e
example : tests check_f9fdba8a2601_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第六条（节选）　依法登记设立的人民调解员协会依照其章程对会员进行自律管理，并接受同级人民政府司法行政部门指导监督。
转引依据与办理记录
-/
def check_9d83558788e6_6 : Rule :=
  ⟨"依法登记设立的人民调解员协会", "其章程", "对会员进行自律管理，并接受同级人民政府司法行政部门指导监督", .direct⟩
theorem rule_9d83558788e6_6 (e : Evidence) :
    documented check_9d83558788e6_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_9d83558788e6_6.matter = .yes ∧
      e.identified check_9d83558788e6_6.basis = .yes ∧ e.fits check_9d83558788e6_6.matter check_9d83558788e6_6.basis = .yes ∧
      condition check_9d83558788e6_6.mode e = true ∧ e.performed check_9d83558788e6_6.basis check_9d83558788e6_6.action = .yes :=
  documented_iff check_9d83558788e6_6 e
example : tests check_9d83558788e6_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十四条（节选）　个体工商户转型为企业的，可以按照国家有关规定通过直接变更或者“注销+设立”的方式向登记机关申请办理变更登记。
转引依据与办理记录
-/
def check_a23cba3fdac8_14 : Rule :=
  ⟨"个体工商户转型为企业的，可以", "国家有关规定", "通过直接变更或者“注销+设立”的方式向登记机关申请办理变更登记", .direct⟩
theorem rule_a23cba3fdac8_14 (e : Evidence) :
    documented check_a23cba3fdac8_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_a23cba3fdac8_14.matter = .yes ∧
      e.identified check_a23cba3fdac8_14.basis = .yes ∧ e.fits check_a23cba3fdac8_14.matter check_a23cba3fdac8_14.basis = .yes ∧
      condition check_a23cba3fdac8_14.mode e = true ∧ e.performed check_a23cba3fdac8_14.basis check_a23cba3fdac8_14.action = .yes :=
  documented_iff check_a23cba3fdac8_14 e
example : tests check_a23cba3fdac8_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十六条（节选）　县级以上人民政府市场监督管理、税务等部门应当优化经营主体注销登记办理流程，对符合条件的经营主体，可以按照简易程序及时办理注销登记。
转引依据与办理记录
-/
def check_a23cba3fdac8_16 : Rule :=
  ⟨"县级以上人民政府市场监督管理、税务等部门应当优化经营主体注销登记办理流程，对符合条件的经营主体，可以", "简易程序", "及时办理注销登记", .direct⟩
theorem rule_a23cba3fdac8_16 (e : Evidence) :
    documented check_a23cba3fdac8_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_a23cba3fdac8_16.matter = .yes ∧
      e.identified check_a23cba3fdac8_16.basis = .yes ∧ e.fits check_a23cba3fdac8_16.matter check_a23cba3fdac8_16.basis = .yes ∧
      condition check_a23cba3fdac8_16.mode e = true ∧ e.performed check_a23cba3fdac8_16.basis check_a23cba3fdac8_16.action = .yes :=
  documented_iff check_a23cba3fdac8_16 e
example : tests check_a23cba3fdac8_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第十四条（节选）　体育单项协会、行业体育协会等体育团体按照其章程，组织和开展体育活动，并接受县级以上人民政府体育行政部门的指导、监督。
转引依据与办理记录
-/
def check_bd907d978046_14 : Rule :=
  ⟨"体育单项协会、行业体育协会等体育团体", "其章程", "组织和开展体育活动，并接受县级以上人民政府体育行政部门的指导、监督", .direct⟩
theorem rule_bd907d978046_14 (e : Evidence) :
    documented check_bd907d978046_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_bd907d978046_14.matter = .yes ∧
      e.identified check_bd907d978046_14.basis = .yes ∧ e.fits check_bd907d978046_14.matter check_bd907d978046_14.basis = .yes ∧
      condition check_bd907d978046_14.mode e = true ∧ e.performed check_bd907d978046_14.basis check_bd907d978046_14.action = .yes :=
  documented_iff check_bd907d978046_14 e
example : tests check_bd907d978046_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第十七条（节选）　有体育特长、体育成绩突出的学生升学考试时，可以按照有关规定加分。
转引依据与办理记录
-/
def check_bd907d978046_17 : Rule :=
  ⟨"有体育特长、体育成绩突出的学生升学考试时，可以", "有关规定", "加分", .direct⟩
theorem rule_bd907d978046_17 (e : Evidence) :
    documented check_bd907d978046_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_bd907d978046_17.matter = .yes ∧
      e.identified check_bd907d978046_17.basis = .yes ∧ e.fits check_bd907d978046_17.matter check_bd907d978046_17.basis = .yes ∧
      condition check_bd907d978046_17.mode e = true ∧ e.performed check_bd907d978046_17.basis check_bd907d978046_17.action = .yes :=
  documented_iff check_bd907d978046_17 e
example : tests check_bd907d978046_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十五条（节选）　鼓励国内外组织和个人兴办体育事业，并按照国家和自治区有关规定享受优惠政策。
转引依据与办理记录
-/
def check_bd907d978046_35 : Rule :=
  ⟨"鼓励国内外组织和个人兴办体育事业，并", "国家和自治区有关规定", "享受优惠政策", .direct⟩
theorem rule_bd907d978046_35 (e : Evidence) :
    documented check_bd907d978046_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_bd907d978046_35.matter = .yes ∧
      e.identified check_bd907d978046_35.basis = .yes ∧ e.fits check_bd907d978046_35.matter check_bd907d978046_35.basis = .yes ∧
      condition check_bd907d978046_35.mode e = true ∧ e.performed check_bd907d978046_35.basis check_bd907d978046_35.action = .yes :=
  documented_iff check_bd907d978046_35 e
example : tests check_bd907d978046_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十四条（节选）　政务服务大厅和一体化平台协同运行、融合发展,按照统一标准办理政务服务事项。
转引依据与办理记录
-/
def check_cd4ddf46377b_34 : Rule :=
  ⟨"政务服务大厅和一体化平台协同运行、融合发展,", "统一标准", "办理政务服务事项", .direct⟩
theorem rule_cd4ddf46377b_34 (e : Evidence) :
    documented check_cd4ddf46377b_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd4ddf46377b_34.matter = .yes ∧
      e.identified check_cd4ddf46377b_34.basis = .yes ∧ e.fits check_cd4ddf46377b_34.matter check_cd4ddf46377b_34.basis = .yes ∧
      condition check_cd4ddf46377b_34.mode e = true ∧ e.performed check_cd4ddf46377b_34.basis check_cd4ddf46377b_34.action = .yes :=
  documented_iff check_cd4ddf46377b_34 e
example : tests check_cd4ddf46377b_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十八条（节选）　供水、电力、燃气、通信等公用企事业单位、中介服务机构等开展与政务服务便利化相关联的活动，参照本条例执行。
参照依据与可比性记录
-/
def check_cd4ddf46377b_48 : Rule :=
  ⟨"供水、电力、燃气、通信等公用企事业单位、中介服务机构等开展与政务服务便利化相关联的活动，", "本条例", "执行", .reference⟩
theorem rule_cd4ddf46377b_48 (e : Evidence) :
    documented check_cd4ddf46377b_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd4ddf46377b_48.matter = .yes ∧
      e.identified check_cd4ddf46377b_48.basis = .yes ∧ e.fits check_cd4ddf46377b_48.matter check_cd4ddf46377b_48.basis = .yes ∧
      condition check_cd4ddf46377b_48.mode e = true ∧ e.performed check_cd4ddf46377b_48.basis check_cd4ddf46377b_48.action = .yes :=
  documented_iff check_cd4ddf46377b_48 e
example : tests check_cd4ddf46377b_48 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十三条（节选）　从事互联网信息服务活动，应当按照国家规定取得相应许可或者履行备案手续，并在网站主页面公开经营主体信息、已取得相应许可或者备案的证明、服务规则和服务流程等相应信息。
转引依据与办理记录
-/
def check_1ac8ba9c4060_23 : Rule :=
  ⟨"从事互联网信息服务活动，应当", "国家规定", "取得相应许可或者履行备案手续，并在网站主页面公开经营主体信息、已取得相应许可或者备案的证明、服务规则和服务流程等相应信息", .direct⟩
theorem rule_1ac8ba9c4060_23 (e : Evidence) :
    documented check_1ac8ba9c4060_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_1ac8ba9c4060_23.matter = .yes ∧
      e.identified check_1ac8ba9c4060_23.basis = .yes ∧ e.fits check_1ac8ba9c4060_23.matter check_1ac8ba9c4060_23.basis = .yes ∧
      condition check_1ac8ba9c4060_23.mode e = true ∧ e.performed check_1ac8ba9c4060_23.basis check_1ac8ba9c4060_23.action = .yes :=
  documented_iff check_1ac8ba9c4060_23 e
example : tests check_1ac8ba9c4060_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十二条（节选）　从事具有自主知识产权电子信息产品制造、软件开发、信息服务的单位和个人，在经费投入、贷款贴息、土地使用、政府采购、税收等方面，按照国家和自治区有关规定享受优惠政策。
转引依据与办理记录
-/
def check_1ac8ba9c4060_32 : Rule :=
  ⟨"从事具有自主知识产权电子信息产品制造、软件开发、信息服务的单位和个人，在经费投入、贷款贴息、土地使用、政府采购、税收等方面，", "国家和自治区有关规定", "享受优惠政策", .direct⟩
theorem rule_1ac8ba9c4060_32 (e : Evidence) :
    documented check_1ac8ba9c4060_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_1ac8ba9c4060_32.matter = .yes ∧
      e.identified check_1ac8ba9c4060_32.basis = .yes ∧ e.fits check_1ac8ba9c4060_32.matter check_1ac8ba9c4060_32.basis = .yes ∧
      condition check_1ac8ba9c4060_32.mode e = true ∧ e.performed check_1ac8ba9c4060_32.basis check_1ac8ba9c4060_32.action = .yes :=
  documented_iff check_1ac8ba9c4060_32 e
example : tests check_1ac8ba9c4060_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第六条（节选）　各级机关、单位应当建立健全人大代表参与信访工作制度，畅通与人民群众联系的渠道，对通过人大代表接访收集到的群众意见和诉求，建立台账，分类分级，按照职权范围转交有权处理的部门办理。
转引依据与办理记录
-/
def check_8e0f9d24a332_6 : Rule :=
  ⟨"各级机关、单位应当建立健全人大代表参与信访工作制度，畅通与人民群众联系的渠道，对通过人大代表接访收集到的群众意见和诉求，建立台账，分类分级，", "职权范围", "转交有权处理的部门办理", .direct⟩
theorem rule_8e0f9d24a332_6 (e : Evidence) :
    documented check_8e0f9d24a332_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_8e0f9d24a332_6.matter = .yes ∧
      e.identified check_8e0f9d24a332_6.basis = .yes ∧ e.fits check_8e0f9d24a332_6.matter check_8e0f9d24a332_6.basis = .yes ∧
      condition check_8e0f9d24a332_6.mode e = true ∧ e.performed check_8e0f9d24a332_6.basis check_8e0f9d24a332_6.action = .yes :=
  documented_iff check_8e0f9d24a332_6 e
example : tests check_8e0f9d24a332_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十八条（节选）　对外国人、无国籍人、外国组织信访事项的处理，参照本条例执行。
参照依据与可比性记录
-/
def check_8e0f9d24a332_18 : Rule :=
  ⟨"对外国人、无国籍人、外国组织信访事项的处理，", "本条例", "执行", .reference⟩
theorem rule_8e0f9d24a332_18 (e : Evidence) :
    documented check_8e0f9d24a332_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_8e0f9d24a332_18.matter = .yes ∧
      e.identified check_8e0f9d24a332_18.basis = .yes ∧ e.fits check_8e0f9d24a332_18.matter check_8e0f9d24a332_18.basis = .yes ∧
      condition check_8e0f9d24a332_18.mode e = true ∧ e.performed check_8e0f9d24a332_18.basis check_8e0f9d24a332_18.action = .yes :=
  documented_iff check_8e0f9d24a332_18 e
example : tests check_8e0f9d24a332_18 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十八条（节选）　新建、改建、扩建居民住宅区，应当按照有关规定规划和建设配套的阅读设施。
转引依据与办理记录
-/
def check_31c23086a215_28 : Rule :=
  ⟨"新建、改建、扩建居民住宅区，应当", "有关规定", "规划和建设配套的阅读设施", .direct⟩
theorem rule_31c23086a215_28 (e : Evidence) :
    documented check_31c23086a215_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_31c23086a215_28.matter = .yes ∧
      e.identified check_31c23086a215_28.basis = .yes ∧ e.fits check_31c23086a215_28.matter check_31c23086a215_28.basis = .yes ∧
      condition check_31c23086a215_28.mode e = true ∧ e.performed check_31c23086a215_28.basis check_31c23086a215_28.action = .yes :=
  documented_iff check_31c23086a215_28 e
example : tests check_31c23086a215_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十条（节选）　施工总承包单位依法将公路建设工程分包给其他施工单位的，施工分包单位应当按照分包合同的约定对其分包工程的施工质量负责，施工总承包单位对分包工程的施工质量承担连带责任。
转引依据与办理记录
-/
def check_296239ff5565_20 : Rule :=
  ⟨"施工总承包单位依法将公路建设工程分包给其他施工单位的，施工分包单位应当", "分包合同的约定", "对其分包工程的施工质量负责，施工总承包单位对分包工程的施工质量承担连带责任", .direct⟩
theorem rule_296239ff5565_20 (e : Evidence) :
    documented check_296239ff5565_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_296239ff5565_20.matter = .yes ∧
      e.identified check_296239ff5565_20.basis = .yes ∧ e.fits check_296239ff5565_20.matter check_296239ff5565_20.basis = .yes ∧
      condition check_296239ff5565_20.mode e = true ∧ e.performed check_296239ff5565_20.basis check_296239ff5565_20.action = .yes :=
  documented_iff check_296239ff5565_20 e
example : tests check_296239ff5565_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第四十七条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_296239ff5565_47 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_296239ff5565_47 (e : Evidence) :
    documented check_296239ff5565_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_296239ff5565_47.matter = .yes ∧
      e.identified check_296239ff5565_47.basis = .yes ∧ e.fits check_296239ff5565_47.matter check_296239ff5565_47.basis = .yes ∧
      condition check_296239ff5565_47.mode e = true ∧ e.performed check_296239ff5565_47.basis check_296239ff5565_47.action = .yes :=
  documented_iff check_296239ff5565_47 e
example : tests check_296239ff5565_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十五条（节选）　从事农业机械科研开发、生产、销售、维修和作业的单位和个人，按照国家规定享受税收优惠。
转引依据与办理记录
-/
def check_1feeab2ab626_35 : Rule :=
  ⟨"从事农业机械科研开发、生产、销售、维修和作业的单位和个人，", "国家规定", "享受税收优惠", .direct⟩
theorem rule_1feeab2ab626_35 (e : Evidence) :
    documented check_1feeab2ab626_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_1feeab2ab626_35.matter = .yes ∧
      e.identified check_1feeab2ab626_35.basis = .yes ∧ e.fits check_1feeab2ab626_35.matter check_1feeab2ab626_35.basis = .yes ∧
      condition check_1feeab2ab626_35.mode e = true ∧ e.performed check_1feeab2ab626_35.basis check_1feeab2ab626_35.action = .yes :=
  documented_iff check_1feeab2ab626_35 e
example : tests check_1feeab2ab626_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第四十三条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_1feeab2ab626_43 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_1feeab2ab626_43 (e : Evidence) :
    documented check_1feeab2ab626_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_1feeab2ab626_43.matter = .yes ∧
      e.identified check_1feeab2ab626_43.basis = .yes ∧ e.fits check_1feeab2ab626_43.matter check_1feeab2ab626_43.basis = .yes ∧
      condition check_1feeab2ab626_43.mode e = true ∧ e.performed check_1feeab2ab626_43.basis check_1feeab2ab626_43.action = .yes :=
  documented_iff check_1feeab2ab626_43 e
example : tests check_1feeab2ab626_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十三条（节选）　养护工程应当依照有关法律、法规和规定，通过公开招标投标、政府采购等方式选择具备相应技术能力和资格条件的单位承担。
转引依据与办理记录
-/
def check_2cee74f49287_23 : Rule :=
  ⟨"养护工程应当", "有关法律、法规和规定", "通过公开招标投标、政府采购等方式选择具备相应技术能力和资格条件的单位承担", .direct⟩
theorem rule_2cee74f49287_23 (e : Evidence) :
    documented check_2cee74f49287_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_2cee74f49287_23.matter = .yes ∧
      e.identified check_2cee74f49287_23.basis = .yes ∧ e.fits check_2cee74f49287_23.matter check_2cee74f49287_23.basis = .yes ∧
      condition check_2cee74f49287_23.mode e = true ∧ e.performed check_2cee74f49287_23.basis check_2cee74f49287_23.action = .yes :=
  documented_iff check_2cee74f49287_23 e
example : tests check_2cee74f49287_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十条（节选）　县道、乡道的保护与管理，《中华人民共和国公路法》、国务院《公路安全保护条例》等相关法律、法规、规章已有规定的，按照其规定执行。
转引依据与办理记录
-/
def check_2cee74f49287_30 : Rule :=
  ⟨"县道、乡道的保护与管理，《中华人民共和国公路法》、国务院《公路安全保护条例》等相关法律、法规、规章已有规定的，", "其规定", "执行", .direct⟩
theorem rule_2cee74f49287_30 (e : Evidence) :
    documented check_2cee74f49287_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_2cee74f49287_30.matter = .yes ∧
      e.identified check_2cee74f49287_30.basis = .yes ∧ e.fits check_2cee74f49287_30.matter check_2cee74f49287_30.basis = .yes ∧
      condition check_2cee74f49287_30.mode e = true ∧ e.performed check_2cee74f49287_30.basis check_2cee74f49287_30.action = .yes :=
  documented_iff check_2cee74f49287_30 e
example : tests check_2cee74f49287_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十九条（节选）　违反本条例规定的其他行为，应当承担法律责任的，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_2cee74f49287_49 : Rule :=
  ⟨"违反本条例规定的其他行为，应当承担法律责任的，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_2cee74f49287_49 (e : Evidence) :
    documented check_2cee74f49287_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_2cee74f49287_49.matter = .yes ∧
      e.identified check_2cee74f49287_49.basis = .yes ∧ e.fits check_2cee74f49287_49.matter check_2cee74f49287_49.basis = .yes ∧
      condition check_2cee74f49287_49.mode e = true ∧ e.performed check_2cee74f49287_49.basis check_2cee74f49287_49.action = .yes :=
  documented_iff check_2cee74f49287_49 e
example : tests check_2cee74f49287_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二十五条（节选）　尚未建立集体经济组织的乡（镇）或村的集体资产管理工作，由乡（镇）人民政府指定的机构或村民委员会参照本条例执行。
参照依据与可比性记录
-/
def check_381786643e01_25 : Rule :=
  ⟨"尚未建立集体经济组织的乡（镇）或村的集体资产管理工作，由乡（镇）人民政府指定的机构或村民委员会", "本条例", "执行", .reference⟩
theorem rule_381786643e01_25 (e : Evidence) :
    documented check_381786643e01_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_381786643e01_25.matter = .yes ∧
      e.identified check_381786643e01_25.basis = .yes ∧ e.fits check_381786643e01_25.matter check_381786643e01_25.basis = .yes ∧
      condition check_381786643e01_25.mode e = true ∧ e.performed check_381786643e01_25.basis check_381786643e01_25.action = .yes :=
  documented_iff check_381786643e01_25 e
example : tests check_381786643e01_25 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第十一条（节选）　农田地膜使用者应当按照产品标签标注的期限使用符合标准的农田地膜。
转引依据与办理记录
-/
def check_dc94de050e7d_11 : Rule :=
  ⟨"农田地膜使用者应当", "产品标签标注的期限", "使用符合标准的农田地膜", .direct⟩
theorem rule_dc94de050e7d_11 (e : Evidence) :
    documented check_dc94de050e7d_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_dc94de050e7d_11.matter = .yes ∧
      e.identified check_dc94de050e7d_11.basis = .yes ∧ e.fits check_dc94de050e7d_11.matter check_dc94de050e7d_11.basis = .yes ∧
      condition check_dc94de050e7d_11.mode e = true ∧ e.performed check_dc94de050e7d_11.basis check_dc94de050e7d_11.action = .yes :=
  documented_iff check_dc94de050e7d_11 e
example : tests check_dc94de050e7d_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第十七条（节选）　农田地膜使用者购置纳入农机购置补贴名录且符合标准的揭膜、拾膜农用机械设备的，按照国家和自治区有关规定给予农机购置补贴。
转引依据与办理记录
-/
def check_dc94de050e7d_17 : Rule :=
  ⟨"农田地膜使用者购置纳入农机购置补贴名录且符合标准的揭膜、拾膜农用机械设备的，", "国家和自治区有关规定", "给予农机购置补贴", .direct⟩
theorem rule_dc94de050e7d_17 (e : Evidence) :
    documented check_dc94de050e7d_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_dc94de050e7d_17.matter = .yes ∧
      e.identified check_dc94de050e7d_17.basis = .yes ∧ e.fits check_dc94de050e7d_17.matter check_dc94de050e7d_17.basis = .yes ∧
      condition check_dc94de050e7d_17.mode e = true ∧ e.performed check_dc94de050e7d_17.basis check_dc94de050e7d_17.action = .yes :=
  documented_iff check_dc94de050e7d_17 e
example : tests check_dc94de050e7d_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第二十四条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照《中华人民共和国生态环境法典》《中华人民共和国产品质量法》等有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_dc94de050e7d_24 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "《中华人民共和国生态环境法典》《中华人民共和国产品质量法》等有关法律、法规的规定", "执行", .direct⟩
theorem rule_dc94de050e7d_24 (e : Evidence) :
    documented check_dc94de050e7d_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_dc94de050e7d_24.matter = .yes ∧
      e.identified check_dc94de050e7d_24.basis = .yes ∧ e.fits check_dc94de050e7d_24.matter check_dc94de050e7d_24.basis = .yes ∧
      condition check_dc94de050e7d_24.mode e = true ∧ e.performed check_dc94de050e7d_24.basis check_dc94de050e7d_24.action = .yes :=
  documented_iff check_dc94de050e7d_24 e
example : tests check_dc94de050e7d_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十八条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_9c89897a85b7_28 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_9c89897a85b7_28 (e : Evidence) :
    documented check_9c89897a85b7_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_9c89897a85b7_28.matter = .yes ∧
      e.identified check_9c89897a85b7_28.basis = .yes ∧ e.fits check_9c89897a85b7_28.matter check_9c89897a85b7_28.basis = .yes ∧
      condition check_9c89897a85b7_28.mode e = true ∧ e.performed check_9c89897a85b7_28.basis check_9c89897a85b7_28.action = .yes :=
  documented_iff check_9c89897a85b7_28 e
example : tests check_9c89897a85b7_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第三十一条（节选）　违反本条例应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_b0c8c12349de_31 : Rule :=
  ⟨"违反本条例应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_b0c8c12349de_31 (e : Evidence) :
    documented check_b0c8c12349de_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_b0c8c12349de_31.matter = .yes ∧
      e.identified check_b0c8c12349de_31.basis = .yes ∧ e.fits check_b0c8c12349de_31.matter check_b0c8c12349de_31.basis = .yes ∧
      condition check_b0c8c12349de_31.mode e = true ∧ e.performed check_b0c8c12349de_31.basis check_b0c8c12349de_31.action = .yes :=
  documented_iff check_b0c8c12349de_31 e
example : tests check_b0c8c12349de_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二十五条（节选）　经批准的历史文化名城、街区因保护不善或者其他原因，已经不具备规定的条件，历史建筑已经丧失保护价值的，按照审批程序由原批准机关取消其保护称号。
转引依据与办理记录
-/
def check_db524b3a98be_25 : Rule :=
  ⟨"经批准的历史文化名城、街区因保护不善或者其他原因，已经不具备规定的条件，历史建筑已经丧失保护价值的，", "审批程序", "由原批准机关取消其保护称号", .direct⟩
theorem rule_db524b3a98be_25 (e : Evidence) :
    documented check_db524b3a98be_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_db524b3a98be_25.matter = .yes ∧
      e.identified check_db524b3a98be_25.basis = .yes ∧ e.fits check_db524b3a98be_25.matter check_db524b3a98be_25.basis = .yes ∧
      condition check_db524b3a98be_25.mode e = true ∧ e.performed check_db524b3a98be_25.basis check_db524b3a98be_25.action = .yes :=
  documented_iff check_db524b3a98be_25 e
example : tests check_db524b3a98be_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第三十条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照国务院《历史文化名城名镇名村保护条例》和其他有关法律法规执行。
转引依据与办理记录
-/
def check_db524b3a98be_30 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "国务院《历史文化名城名镇名村保护条例》和其他有关法律法规", "执行", .direct⟩
theorem rule_db524b3a98be_30 (e : Evidence) :
    documented check_db524b3a98be_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_db524b3a98be_30.matter = .yes ∧
      e.identified check_db524b3a98be_30.basis = .yes ∧ e.fits check_db524b3a98be_30.matter check_db524b3a98be_30.basis = .yes ∧
      condition check_db524b3a98be_30.mode e = true ∧ e.performed check_db524b3a98be_30.basis check_db524b3a98be_30.action = .yes :=
  documented_iff check_db524b3a98be_30 e
example : tests check_db524b3a98be_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第三十三条（节选）　历史文化名镇、名村的申报、批准、规划、保护按照国务院《历史文化名城名镇名村保护条例》执行。
转引依据与办理记录
-/
def check_db524b3a98be_33 : Rule :=
  ⟨"历史文化名镇、名村的申报、批准、规划、保护", "国务院《历史文化名城名镇名村保护条例》", "执行", .direct⟩
theorem rule_db524b3a98be_33 (e : Evidence) :
    documented check_db524b3a98be_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_db524b3a98be_33.matter = .yes ∧
      e.identified check_db524b3a98be_33.basis = .yes ∧ e.fits check_db524b3a98be_33.matter check_db524b3a98be_33.basis = .yes ∧
      condition check_db524b3a98be_33.mode e = true ∧ e.performed check_db524b3a98be_33.basis check_db524b3a98be_33.action = .yes :=
  documented_iff check_db524b3a98be_33 e
example : tests check_db524b3a98be_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第五十一条（节选）　自治区人民政府可根据本条例，制定去极端化的具体规定和办法。
转引依据与办理记录
-/
def check_5d58f533b518_51 : Rule :=
  ⟨"自治区人民政府可", "本条例", "制定去极端化的具体规定和办法", .direct⟩
theorem rule_5d58f533b518_51 (e : Evidence) :
    documented check_5d58f533b518_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_5d58f533b518_51.matter = .yes ∧
      e.identified check_5d58f533b518_51.basis = .yes ∧ e.fits check_5d58f533b518_51.matter check_5d58f533b518_51.basis = .yes ∧
      condition check_5d58f533b518_51.mode e = true ∧ e.performed check_5d58f533b518_51.basis check_5d58f533b518_51.action = .yes :=
  documented_iff check_5d58f533b518_51 e
example : tests check_5d58f533b518_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十六条（节选）　选举委员会汇总各方面提出的代表候选人名单和各候选人的情况，确认身份，在选举日的十五日以前公布，由各选区的选民小组充分酝酿、讨论、协商，根据较多数选民的意见，确定正式代表候选人名单。
转引依据与办理记录
-/
def check_2661f2031802_36 : Rule :=
  ⟨"选举委员会汇总各方面提出的代表候选人名单和各候选人的情况，确认身份，在选举日的十五日以前公布，由各选区的选民小组充分酝酿、讨论、协商，", "较多数选民的意见", "确定正式代表候选人名单", .direct⟩
theorem rule_2661f2031802_36 (e : Evidence) :
    documented check_2661f2031802_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_2661f2031802_36.matter = .yes ∧
      e.identified check_2661f2031802_36.basis = .yes ∧ e.fits check_2661f2031802_36.matter check_2661f2031802_36.basis = .yes ∧
      condition check_2661f2031802_36.mode e = true ∧ e.performed check_2661f2031802_36.basis check_2661f2031802_36.action = .yes :=
  documented_iff check_2661f2031802_36 e
example : tests check_2661f2031802_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十八条（节选）　本细则未作规定的其他事项，依照《选举法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》办理。
补充转引与本地空缺记录
-/
def check_2661f2031802_48 : Rule :=
  ⟨"本细则未作规定的其他事项，", "《选举法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》", "办理", .gap⟩
theorem rule_2661f2031802_48 (e : Evidence) :
    documented check_2661f2031802_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_2661f2031802_48.matter = .yes ∧
      e.identified check_2661f2031802_48.basis = .yes ∧ e.fits check_2661f2031802_48.matter check_2661f2031802_48.basis = .yes ∧
      condition check_2661f2031802_48.mode e = true ∧ e.performed check_2661f2031802_48.basis check_2661f2031802_48.action = .yes :=
  documented_iff check_2661f2031802_48 e
example : tests check_2661f2031802_48 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第七条（节选）　对在促进口岸经济发展工作中做出突出贡献的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_a60e4d438bfa_7 : Rule :=
  ⟨"对在促进口岸经济发展工作中做出突出贡献的单位和个人，", "国家和自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_a60e4d438bfa_7 (e : Evidence) :
    documented check_a60e4d438bfa_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_a60e4d438bfa_7.matter = .yes ∧
      e.identified check_a60e4d438bfa_7.basis = .yes ∧ e.fits check_a60e4d438bfa_7.matter check_a60e4d438bfa_7.basis = .yes ∧
      condition check_a60e4d438bfa_7.mode e = true ∧ e.performed check_a60e4d438bfa_7.basis check_a60e4d438bfa_7.action = .yes :=
  documented_iff check_a60e4d438bfa_7 e
example : tests check_a60e4d438bfa_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十二条（节选）　边民互市贸易区所在地的州（地）人民政府（行政公署）应当提升边民参与边民互市贸易的组织化水平，扩大边民互市贸易规模，优化边民互市贸易交易流程，按照有关规定组织开展边民互市进口商品落地加工试点工作，推动特色加工产业发展。
转引依据与办理记录
-/
def check_a60e4d438bfa_22 : Rule :=
  ⟨"边民互市贸易区所在地的州（地）人民政府（行政公署）应当提升边民参与边民互市贸易的组织化水平，扩大边民互市贸易规模，优化边民互市贸易交易流程，", "有关规定", "组织开展边民互市进口商品落地加工试点工作，推动特色加工产业发展", .direct⟩
theorem rule_a60e4d438bfa_22 (e : Evidence) :
    documented check_a60e4d438bfa_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_a60e4d438bfa_22.matter = .yes ∧
      e.identified check_a60e4d438bfa_22.basis = .yes ∧ e.fits check_a60e4d438bfa_22.matter check_a60e4d438bfa_22.basis = .yes ∧
      condition check_a60e4d438bfa_22.mode e = true ∧ e.performed check_a60e4d438bfa_22.basis check_a60e4d438bfa_22.action = .yes :=
  documented_iff check_a60e4d438bfa_22 e
example : tests check_a60e4d438bfa_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第四十二条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_a60e4d438bfa_42 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_a60e4d438bfa_42 (e : Evidence) :
    documented check_a60e4d438bfa_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_a60e4d438bfa_42.matter = .yes ∧
      e.identified check_a60e4d438bfa_42.basis = .yes ∧ e.fits check_a60e4d438bfa_42.matter check_a60e4d438bfa_42.basis = .yes ∧
      condition check_a60e4d438bfa_42.mode e = true ∧ e.performed check_a60e4d438bfa_42.basis check_a60e4d438bfa_42.action = .yes :=
  documented_iff check_a60e4d438bfa_42 e
example : tests check_a60e4d438bfa_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二十一条（节选）　司法鉴定人变更有关登记事项的，应当由其执业的司法鉴定机构按照前款规定申请变更登记。
转引依据与办理记录
-/
def check_4a59f2d6ac94_21 : Rule :=
  ⟨"司法鉴定人变更有关登记事项的，应当由其执业的司法鉴定机构", "前款规定", "申请变更登记", .direct⟩
theorem rule_4a59f2d6ac94_21 (e : Evidence) :
    documented check_4a59f2d6ac94_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_4a59f2d6ac94_21.matter = .yes ∧
      e.identified check_4a59f2d6ac94_21.basis = .yes ∧ e.fits check_4a59f2d6ac94_21.matter check_4a59f2d6ac94_21.basis = .yes ∧
      condition check_4a59f2d6ac94_21.mode e = true ∧ e.performed check_4a59f2d6ac94_21.basis check_4a59f2d6ac94_21.action = .yes :=
  documented_iff check_4a59f2d6ac94_21 e
example : tests check_4a59f2d6ac94_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二十八条（节选）　司法鉴定机构、司法鉴定人有本条例第二十六条、第二十七条所列情形之一，依法办理注销的，由自治区司法行政部门发出注销预先告知书，拟被注销的司法鉴定机构或者司法鉴定人有权在五个工作日内作出陈述申辩，逾期未提出或者理由不成立的，按照本条例规定办理注销登记。
转引依据与办理记录
-/
def check_4a59f2d6ac94_28 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人有本条例第二十六条、第二十七条所列情形之一，依法办理注销的，由自治区司法行政部门发出注销预先告知书，拟被注销的司法鉴定机构或者司法鉴定人有权在五个工作日内作出陈述申辩，逾期未提出或者理由不成立的，", "本条例规定", "办理注销登记", .direct⟩
theorem rule_4a59f2d6ac94_28 (e : Evidence) :
    documented check_4a59f2d6ac94_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_4a59f2d6ac94_28.matter = .yes ∧
      e.identified check_4a59f2d6ac94_28.basis = .yes ∧ e.fits check_4a59f2d6ac94_28.matter check_4a59f2d6ac94_28.basis = .yes ∧
      condition check_4a59f2d6ac94_28.mode e = true ∧ e.performed check_4a59f2d6ac94_28.basis check_4a59f2d6ac94_28.action = .yes :=
  documented_iff check_4a59f2d6ac94_28 e
example : tests check_4a59f2d6ac94_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十六条（节选）　在诉讼活动之外，需要对本条例第十条规定事项进行鉴定的，参照本条例执行。
参照依据与可比性记录
-/
def check_4a59f2d6ac94_66 : Rule :=
  ⟨"在诉讼活动之外，需要对本条例第十条规定事项进行鉴定的，", "本条例", "执行", .reference⟩
theorem rule_4a59f2d6ac94_66 (e : Evidence) :
    documented check_4a59f2d6ac94_66 e = true ↔ e.sameVersion = true ∧ e.inScope check_4a59f2d6ac94_66.matter = .yes ∧
      e.identified check_4a59f2d6ac94_66.basis = .yes ∧ e.fits check_4a59f2d6ac94_66.matter check_4a59f2d6ac94_66.basis = .yes ∧
      condition check_4a59f2d6ac94_66.mode e = true ∧ e.performed check_4a59f2d6ac94_66.basis check_4a59f2d6ac94_66.action = .yes :=
  documented_iff check_4a59f2d6ac94_66 e
example : tests check_4a59f2d6ac94_66 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十四条（节选）　人大常委会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_b10fe4d451d5_14 : Rule :=
  ⟨"人大常委会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_b10fe4d451d5_14 (e : Evidence) :
    documented check_b10fe4d451d5_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_b10fe4d451d5_14.matter = .yes ∧
      e.identified check_b10fe4d451d5_14.basis = .yes ∧ e.fits check_b10fe4d451d5_14.matter check_b10fe4d451d5_14.basis = .yes ∧
      condition check_b10fe4d451d5_14.mode e = true ∧ e.performed check_b10fe4d451d5_14.basis check_b10fe4d451d5_14.action = .yes :=
  documented_iff check_b10fe4d451d5_14 e
example : tests check_b10fe4d451d5_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十四条（节选）　新疆生产建设兵团对兵团系统的监察委员会、人民法院、人民检察院开展规范性文件备案审查工作，参照本条例规定执行。
参照依据与可比性记录
-/
def check_b10fe4d451d5_54 : Rule :=
  ⟨"新疆生产建设兵团对兵团系统的监察委员会、人民法院、人民检察院开展规范性文件备案审查工作，", "本条例规定", "执行", .reference⟩
theorem rule_b10fe4d451d5_54 (e : Evidence) :
    documented check_b10fe4d451d5_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_b10fe4d451d5_54.matter = .yes ∧
      e.identified check_b10fe4d451d5_54.basis = .yes ∧ e.fits check_b10fe4d451d5_54.matter check_b10fe4d451d5_54.basis = .yes ∧
      condition check_b10fe4d451d5_54.mode e = true ∧ e.performed check_b10fe4d451d5_54.basis check_b10fe4d451d5_54.action = .yes :=
  documented_iff check_b10fe4d451d5_54 e
example : tests check_b10fe4d451d5_54 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十五条（节选）　人大常委会地区工作委员会依据《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》的规定，对地区行政公署、地区监察委员会、地区中级人民法院、人民检察院地区分院和本地区县级人大常委会的规范性文件进行审查，并将备案审查工作情况向派出机关报告。
转引依据与办理记录
-/
def check_b10fe4d451d5_55 : Rule :=
  ⟨"人大常委会地区工作委员会", "《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》的规定", "对地区行政公署、地区监察委员会、地区中级人民法院、人民检察院地区分院和本地区县级人大常委会的规范性文件进行审查，并将备案审查工作情况向派出机关报告", .direct⟩
theorem rule_b10fe4d451d5_55 (e : Evidence) :
    documented check_b10fe4d451d5_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_b10fe4d451d5_55.matter = .yes ∧
      e.identified check_b10fe4d451d5_55.basis = .yes ∧ e.fits check_b10fe4d451d5_55.matter check_b10fe4d451d5_55.basis = .yes ∧
      condition check_b10fe4d451d5_55.mode e = true ∧ e.performed check_b10fe4d451d5_55.basis check_b10fe4d451d5_55.action = .yes :=
  documented_iff check_b10fe4d451d5_55 e
example : tests check_b10fe4d451d5_55 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第十二条（节选）　在交河故城遗址进行考古发掘和考古调查活动，应当按照文物保护的法律、法规的有关规定执行。
转引依据与办理记录
-/
def check_06d78f834f30_12 : Rule :=
  ⟨"在交河故城遗址进行考古发掘和考古调查活动，应当", "文物保护的法律、法规的有关规定", "执行", .direct⟩
theorem rule_06d78f834f30_12 (e : Evidence) :
    documented check_06d78f834f30_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_06d78f834f30_12.matter = .yes ∧
      e.identified check_06d78f834f30_12.basis = .yes ∧ e.fits check_06d78f834f30_12.matter check_06d78f834f30_12.basis = .yes ∧
      condition check_06d78f834f30_12.mode e = true ∧ e.performed check_06d78f834f30_12.basis check_06d78f834f30_12.action = .yes :=
  documented_iff check_06d78f834f30_12 e
example : tests check_06d78f834f30_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第十三条（节选）　因制作出版物、影视节目和音像制品等须在交河故城遗址进行拍照、拍摄活动的，应当按照国家有关规定执行。
转引依据与办理记录
-/
def check_06d78f834f30_13 : Rule :=
  ⟨"因制作出版物、影视节目和音像制品等须在交河故城遗址进行拍照、拍摄活动的，应当", "国家有关规定", "执行", .direct⟩
theorem rule_06d78f834f30_13 (e : Evidence) :
    documented check_06d78f834f30_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_06d78f834f30_13.matter = .yes ∧
      e.identified check_06d78f834f30_13.basis = .yes ∧ e.fits check_06d78f834f30_13.matter check_06d78f834f30_13.basis = .yes ∧
      condition check_06d78f834f30_13.mode e = true ∧ e.performed check_06d78f834f30_13.basis check_06d78f834f30_13.action = .yes :=
  documented_iff check_06d78f834f30_13 e
example : tests check_06d78f834f30_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十八条（节选）　农牧民销售自产农副产品，城镇下岗职工、残疾人和经县级以上人民政府认可的贫困户从事商品经营活动的，按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_d1a373923578_48 : Rule :=
  ⟨"农牧民销售自产农副产品，城镇下岗职工、残疾人和经县级以上人民政府认可的贫困户从事商品经营活动的，", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_d1a373923578_48 (e : Evidence) :
    documented check_d1a373923578_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_d1a373923578_48.matter = .yes ∧
      e.identified check_d1a373923578_48.basis = .yes ∧ e.fits check_d1a373923578_48.matter check_d1a373923578_48.basis = .yes ∧
      condition check_d1a373923578_48.mode e = true ∧ e.performed check_d1a373923578_48.basis check_d1a373923578_48.action = .yes :=
  documented_iff check_d1a373923578_48 e
example : tests check_d1a373923578_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十九条（节选）　违反本条例规定，应当承担法律责任的行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_57cd084872b5_29 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_57cd084872b5_29 (e : Evidence) :
    documented check_57cd084872b5_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_57cd084872b5_29.matter = .yes ∧
      e.identified check_57cd084872b5_29.basis = .yes ∧ e.fits check_57cd084872b5_29.matter check_57cd084872b5_29.basis = .yes ∧
      condition check_57cd084872b5_29.mode e = true ∧ e.performed check_57cd084872b5_29.basis check_57cd084872b5_29.action = .yes :=
  documented_iff check_57cd084872b5_29 e
example : tests check_57cd084872b5_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第六条（节选）　自治区按照水资源刚性约束制度，建立地下水资源保护管理责任制度和考核评价制度，将地下水资源保护、管理和利用主要指标纳入经济社会发展综合评价体系。
转引依据与办理记录
-/
def check_3eeed51b503f_6 : Rule :=
  ⟨"自治区", "水资源刚性约束制度", "建立地下水资源保护管理责任制度和考核评价制度，将地下水资源保护、管理和利用主要指标纳入经济社会发展综合评价体系", .direct⟩
theorem rule_3eeed51b503f_6 (e : Evidence) :
    documented check_3eeed51b503f_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_3eeed51b503f_6.matter = .yes ∧
      e.identified check_3eeed51b503f_6.basis = .yes ∧ e.fits check_3eeed51b503f_6.matter check_3eeed51b503f_6.basis = .yes ∧
      condition check_3eeed51b503f_6.mode e = true ∧ e.performed check_3eeed51b503f_6.basis check_3eeed51b503f_6.action = .yes :=
  documented_iff check_3eeed51b503f_6 e
example : tests check_3eeed51b503f_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第十三条（节选）　取用地下水资源，应当按照国家和自治区有关规定申请取水许可。
转引依据与办理记录
-/
def check_3eeed51b503f_13 : Rule :=
  ⟨"取用地下水资源，应当", "国家和自治区有关规定", "申请取水许可", .direct⟩
theorem rule_3eeed51b503f_13 (e : Evidence) :
    documented check_3eeed51b503f_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_3eeed51b503f_13.matter = .yes ∧
      e.identified check_3eeed51b503f_13.basis = .yes ∧ e.fits check_3eeed51b503f_13.matter check_3eeed51b503f_13.basis = .yes ∧
      condition check_3eeed51b503f_13.mode e = true ∧ e.performed check_3eeed51b503f_13.basis check_3eeed51b503f_13.action = .yes :=
  documented_iff check_3eeed51b503f_13 e
example : tests check_3eeed51b503f_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第十八条（节选）　地下水取水工程建成后，取水单位或者个人应当安装符合标准的计量设施，保证计量设施正常使用，并按照国家和自治区有关规定组织验收。
转引依据与办理记录
-/
def check_3eeed51b503f_18 : Rule :=
  ⟨"地下水取水工程建成后，取水单位或者个人应当安装符合标准的计量设施，保证计量设施正常使用，并", "国家和自治区有关规定", "组织验收", .direct⟩
theorem rule_3eeed51b503f_18 (e : Evidence) :
    documented check_3eeed51b503f_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_3eeed51b503f_18.matter = .yes ∧
      e.identified check_3eeed51b503f_18.basis = .yes ∧ e.fits check_3eeed51b503f_18.matter check_3eeed51b503f_18.basis = .yes ∧
      condition check_3eeed51b503f_18.mode e = true ∧ e.performed check_3eeed51b503f_18.basis check_3eeed51b503f_18.action = .yes :=
  documented_iff check_3eeed51b503f_18 e
example : tests check_3eeed51b503f_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第三十四条（节选）　对违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_3eeed51b503f_34 : Rule :=
  ⟨"对违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_3eeed51b503f_34 (e : Evidence) :
    documented check_3eeed51b503f_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_3eeed51b503f_34.matter = .yes ∧
      e.identified check_3eeed51b503f_34.basis = .yes ∧ e.fits check_3eeed51b503f_34.matter check_3eeed51b503f_34.basis = .yes ∧
      condition check_3eeed51b503f_34.mode e = true ∧ e.performed check_3eeed51b503f_34.basis check_3eeed51b503f_34.action = .yes :=
  documented_iff check_3eeed51b503f_34 e
example : tests check_3eeed51b503f_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十条（节选）　县级以上人民政府对在地质环境保护工作中取得显著成绩的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_5338eb723ebe_10 : Rule :=
  ⟨"县级以上人民政府对在地质环境保护工作中取得显著成绩的单位和个人，", "国家和自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_5338eb723ebe_10 (e : Evidence) :
    documented check_5338eb723ebe_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_5338eb723ebe_10.matter = .yes ∧
      e.identified check_5338eb723ebe_10.basis = .yes ∧ e.fits check_5338eb723ebe_10.matter check_5338eb723ebe_10.basis = .yes ∧
      condition check_5338eb723ebe_10.mode e = true ∧ e.performed check_5338eb723ebe_10.basis check_5338eb723ebe_10.action = .yes :=
  documented_iff check_5338eb723ebe_10 e
example : tests check_5338eb723ebe_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十四条（节选）　在地质遗迹保护范围内从事参观、旅游、科学研究、教学实习以及标本、化石采集等活动，应当按照国家有关规定执行。
转引依据与办理记录
-/
def check_5338eb723ebe_24 : Rule :=
  ⟨"在地质遗迹保护范围内从事参观、旅游、科学研究、教学实习以及标本、化石采集等活动，应当", "国家有关规定", "执行", .direct⟩
theorem rule_5338eb723ebe_24 (e : Evidence) :
    documented check_5338eb723ebe_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_5338eb723ebe_24.matter = .yes ∧
      e.identified check_5338eb723ebe_24.basis = .yes ∧ e.fits check_5338eb723ebe_24.matter check_5338eb723ebe_24.basis = .yes ∧
      condition check_5338eb723ebe_24.mode e = true ∧ e.performed check_5338eb723ebe_24.basis check_5338eb723ebe_24.action = .yes :=
  documented_iff check_5338eb723ebe_24 e
example : tests check_5338eb723ebe_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第十一条（节选）　对保护、传承和利用坎儿井成绩显著的单位和个人，按照国家和自治区有关规定给予表彰和奖励。
转引依据与办理记录
-/
def check_b4af8d981ad3_11 : Rule :=
  ⟨"对保护、传承和利用坎儿井成绩显著的单位和个人，", "国家和自治区有关规定", "给予表彰和奖励", .direct⟩
theorem rule_b4af8d981ad3_11 (e : Evidence) :
    documented check_b4af8d981ad3_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_b4af8d981ad3_11.matter = .yes ∧
      e.identified check_b4af8d981ad3_11.basis = .yes ∧ e.fits check_b4af8d981ad3_11.matter check_b4af8d981ad3_11.basis = .yes ∧
      condition check_b4af8d981ad3_11.mode e = true ∧ e.performed check_b4af8d981ad3_11.basis check_b4af8d981ad3_11.action = .yes :=
  documented_iff check_b4af8d981ad3_11 e
example : tests check_b4af8d981ad3_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十二条（节选）　被认定为文物的坎儿井，相关工程的建设按照《中华人民共和国文物保护法》的相关规定执行。
转引依据与办理记录
-/
def check_b4af8d981ad3_22 : Rule :=
  ⟨"被认定为文物的坎儿井，相关工程的建设", "《中华人民共和国文物保护法》的相关规定", "执行", .direct⟩
theorem rule_b4af8d981ad3_22 (e : Evidence) :
    documented check_b4af8d981ad3_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_b4af8d981ad3_22.matter = .yes ∧
      e.identified check_b4af8d981ad3_22.basis = .yes ∧ e.fits check_b4af8d981ad3_22.matter check_b4af8d981ad3_22.basis = .yes ∧
      condition check_b4af8d981ad3_22.mode e = true ∧ e.performed check_b4af8d981ad3_22.basis check_b4af8d981ad3_22.action = .yes :=
  documented_iff check_b4af8d981ad3_22 e
example : tests check_b4af8d981ad3_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第三十四条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_b4af8d981ad3_34 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_b4af8d981ad3_34 (e : Evidence) :
    documented check_b4af8d981ad3_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_b4af8d981ad3_34.matter = .yes ∧
      e.identified check_b4af8d981ad3_34.basis = .yes ∧ e.fits check_b4af8d981ad3_34.matter check_b4af8d981ad3_34.basis = .yes ∧
      condition check_b4af8d981ad3_34.mode e = true ∧ e.performed check_b4af8d981ad3_34.basis check_b4af8d981ad3_34.action = .yes :=
  documented_iff check_b4af8d981ad3_34 e
example : tests check_b4af8d981ad3_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第十二条（节选）　从事房屋权属登记工作的人员，应当按照国家和自治区有关规定进行业务培训，并经考核合格后持证上岗。
转引依据与办理记录
-/
def check_9305dbd0e8f0_12 : Rule :=
  ⟨"从事房屋权属登记工作的人员，应当", "国家和自治区有关规定", "进行业务培训，并经考核合格后持证上岗", .direct⟩
theorem rule_9305dbd0e8f0_12 (e : Evidence) :
    documented check_9305dbd0e8f0_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_9305dbd0e8f0_12.matter = .yes ∧
      e.identified check_9305dbd0e8f0_12.basis = .yes ∧ e.fits check_9305dbd0e8f0_12.matter check_9305dbd0e8f0_12.basis = .yes ∧
      condition check_9305dbd0e8f0_12.mode e = true ∧ e.performed check_9305dbd0e8f0_12.basis check_9305dbd0e8f0_12.action = .yes :=
  documented_iff check_9305dbd0e8f0_12 e
example : tests check_9305dbd0e8f0_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十七条（节选）　城市规划区外国有土地上房屋权属登记，由房屋所在地市、县（市）人民政府房产管理部门参照本条例执行。
参照依据与可比性记录
-/
def check_9305dbd0e8f0_67 : Rule :=
  ⟨"城市规划区外国有土地上房屋权属登记，由房屋所在地市、县（市）人民政府房产管理部门", "本条例", "执行", .reference⟩
theorem rule_9305dbd0e8f0_67 (e : Evidence) :
    documented check_9305dbd0e8f0_67 e = true ↔ e.sameVersion = true ∧ e.inScope check_9305dbd0e8f0_67.matter = .yes ∧
      e.identified check_9305dbd0e8f0_67.basis = .yes ∧ e.fits check_9305dbd0e8f0_67.matter check_9305dbd0e8f0_67.basis = .yes ∧
      condition check_9305dbd0e8f0_67.mode e = true ∧ e.performed check_9305dbd0e8f0_67.basis check_9305dbd0e8f0_67.action = .yes :=
  documented_iff check_9305dbd0e8f0_67 e
example : tests check_9305dbd0e8f0_67 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四十六条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_ce80f8961a30_46 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_ce80f8961a30_46 (e : Evidence) :
    documented check_ce80f8961a30_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce80f8961a30_46.matter = .yes ∧
      e.identified check_ce80f8961a30_46.basis = .yes ∧ e.fits check_ce80f8961a30_46.matter check_ce80f8961a30_46.basis = .yes ∧
      condition check_ce80f8961a30_46.mode e = true ∧ e.performed check_ce80f8961a30_46.basis check_ce80f8961a30_46.action = .yes :=
  documented_iff check_ce80f8961a30_46 e
example : tests check_ce80f8961a30_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十三条（节选）　对在城镇生活垃圾管理工作中做出显著成绩的单位和个人，按照国家和自治区有关规定给予表彰奖励。
转引依据与办理记录
-/
def check_75d4392dc205_13 : Rule :=
  ⟨"对在城镇生活垃圾管理工作中做出显著成绩的单位和个人，", "国家和自治区有关规定", "给予表彰奖励", .direct⟩
theorem rule_75d4392dc205_13 (e : Evidence) :
    documented check_75d4392dc205_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_75d4392dc205_13.matter = .yes ∧
      e.identified check_75d4392dc205_13.basis = .yes ∧ e.fits check_75d4392dc205_13.matter check_75d4392dc205_13.basis = .yes ∧
      condition check_75d4392dc205_13.mode e = true ∧ e.performed check_75d4392dc205_13.basis check_75d4392dc205_13.action = .yes :=
  documented_iff check_75d4392dc205_13 e
example : tests check_75d4392dc205_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第四十五条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规和规章执行。
转引依据与办理记录
-/
def check_75d4392dc205_45 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规和规章", "执行", .direct⟩
theorem rule_75d4392dc205_45 (e : Evidence) :
    documented check_75d4392dc205_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_75d4392dc205_45.matter = .yes ∧
      e.identified check_75d4392dc205_45.basis = .yes ∧ e.fits check_75d4392dc205_45.matter check_75d4392dc205_45.basis = .yes ∧
      condition check_75d4392dc205_45.mode e = true ∧ e.performed check_75d4392dc205_45.basis check_75d4392dc205_45.action = .yes :=
  documented_iff check_75d4392dc205_45 e
example : tests check_75d4392dc205_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二条（节选）　塔里木河流域主要源流管理范围，按照自治区人民政府相关规定执行。
转引依据与办理记录
-/
def check_8786994bacf9_2 : Rule :=
  ⟨"塔里木河流域主要源流管理范围，", "自治区人民政府相关规定", "执行", .direct⟩
theorem rule_8786994bacf9_2 (e : Evidence) :
    documented check_8786994bacf9_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_8786994bacf9_2.matter = .yes ∧
      e.identified check_8786994bacf9_2.basis = .yes ∧ e.fits check_8786994bacf9_2.matter check_8786994bacf9_2.basis = .yes ∧
      condition check_8786994bacf9_2.mode e = true ∧ e.performed check_8786994bacf9_2.basis check_8786994bacf9_2.action = .yes :=
  documented_iff check_8786994bacf9_2 e
example : tests check_8786994bacf9_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第四十一条（节选）　违反本条例规定，在塔里木河流域内非法开垦荒地的，由国土资源和有关行政主管部门按照相关法律、法规的规定予以查处。
转引依据与办理记录
-/
def check_8786994bacf9_41 : Rule :=
  ⟨"违反本条例规定，在塔里木河流域内非法开垦荒地的，由国土资源和有关行政主管部门", "相关法律、法规的规定", "予以查处", .direct⟩
theorem rule_8786994bacf9_41 (e : Evidence) :
    documented check_8786994bacf9_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_8786994bacf9_41.matter = .yes ∧
      e.identified check_8786994bacf9_41.basis = .yes ∧ e.fits check_8786994bacf9_41.matter check_8786994bacf9_41.basis = .yes ∧
      condition check_8786994bacf9_41.mode e = true ∧ e.performed check_8786994bacf9_41.basis check_8786994bacf9_41.action = .yes :=
  documented_iff check_8786994bacf9_41 e
example : tests check_8786994bacf9_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第三十三条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_9ad033b7f82c_33 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_9ad033b7f82c_33 (e : Evidence) :
    documented check_9ad033b7f82c_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ad033b7f82c_33.matter = .yes ∧
      e.identified check_9ad033b7f82c_33.basis = .yes ∧ e.fits check_9ad033b7f82c_33.matter check_9ad033b7f82c_33.basis = .yes ∧
      condition check_9ad033b7f82c_33.mode e = true ∧ e.performed check_9ad033b7f82c_33.basis check_9ad033b7f82c_33.action = .yes :=
  documented_iff check_9ad033b7f82c_33 e
example : tests check_9ad033b7f82c_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十一条（节选）　奶畜养殖者按照国家和自治区的相关规定享受补贴、保费补助等优惠政策。
转引依据与办理记录
-/
def check_501be4bbe817_11 : Rule :=
  ⟨"奶畜养殖者", "国家和自治区的相关规定", "享受补贴、保费补助等优惠政策", .direct⟩
theorem rule_501be4bbe817_11 (e : Evidence) :
    documented check_501be4bbe817_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_501be4bbe817_11.matter = .yes ∧
      e.identified check_501be4bbe817_11.basis = .yes ∧ e.fits check_501be4bbe817_11.matter check_501be4bbe817_11.basis = .yes ∧
      condition check_501be4bbe817_11.mode e = true ∧ e.performed check_501be4bbe817_11.basis check_501be4bbe817_11.action = .yes :=
  documented_iff check_501be4bbe817_11 e
example : tests check_501be4bbe817_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第四十三条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照《中华人民共和国食品安全法》、国务院《乳品质量安全监督管理条例》和有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_501be4bbe817_43 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "《中华人民共和国食品安全法》、国务院《乳品质量安全监督管理条例》和有关法律、法规的规定", "执行", .direct⟩
theorem rule_501be4bbe817_43 (e : Evidence) :
    documented check_501be4bbe817_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_501be4bbe817_43.matter = .yes ∧
      e.identified check_501be4bbe817_43.basis = .yes ∧ e.fits check_501be4bbe817_43.matter check_501be4bbe817_43.basis = .yes ∧
      condition check_501be4bbe817_43.mode e = true ∧ e.performed check_501be4bbe817_43.basis check_501be4bbe817_43.action = .yes :=
  documented_iff check_501be4bbe817_43 e
example : tests check_501be4bbe817_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第三十四条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_6f3e0f6994b1_34 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_6f3e0f6994b1_34 (e : Evidence) :
    documented check_6f3e0f6994b1_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_6f3e0f6994b1_34.matter = .yes ∧
      e.identified check_6f3e0f6994b1_34.basis = .yes ∧ e.fits check_6f3e0f6994b1_34.matter check_6f3e0f6994b1_34.basis = .yes ∧
      condition check_6f3e0f6994b1_34.mode e = true ∧ e.performed check_6f3e0f6994b1_34.basis check_6f3e0f6994b1_34.action = .yes :=
  documented_iff check_6f3e0f6994b1_34 e
example : tests check_6f3e0f6994b1_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第九条（节选）　县级以上人民政府对在维护国家统一、民族团结、宗教和睦、社会稳定，遏制极端、抵御渗透、制止非法宗教活动等方面做出显著成绩的宗教团体、宗教院校、宗教活动场所、宗教教职人员及公民，按照国家和自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_bffa01816302_9 : Rule :=
  ⟨"县级以上人民政府对在维护国家统一、民族团结、宗教和睦、社会稳定，遏制极端、抵御渗透、制止非法宗教活动等方面做出显著成绩的宗教团体、宗教院校、宗教活动场所、宗教教职人员及公民，", "国家和自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_bffa01816302_9 (e : Evidence) :
    documented check_bffa01816302_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_bffa01816302_9.matter = .yes ∧
      e.identified check_bffa01816302_9.basis = .yes ∧ e.fits check_bffa01816302_9.matter check_bffa01816302_9.basis = .yes ∧
      condition check_bffa01816302_9.mode e = true ∧ e.performed check_bffa01816302_9.basis check_bffa01816302_9.action = .yes :=
  documented_iff check_bffa01816302_9 e
example : tests check_bffa01816302_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十条（节选）　宗教团体应当依照国家、自治区社会团体管理以及宗教事务管理有关规定制定章程，加强自我教育、自我管理、自我约束，全面从严治教。
转引依据与办理记录
-/
def check_bffa01816302_10 : Rule :=
  ⟨"宗教团体应当", "国家、自治区社会团体管理以及宗教事务管理有关规定", "制定章程，加强自我教育、自我管理、自我约束，全面从严治教", .direct⟩
theorem rule_bffa01816302_10 (e : Evidence) :
    documented check_bffa01816302_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_bffa01816302_10.matter = .yes ∧
      e.identified check_bffa01816302_10.basis = .yes ∧ e.fits check_bffa01816302_10.matter check_bffa01816302_10.basis = .yes ∧
      condition check_bffa01816302_10.mode e = true ∧ e.performed check_bffa01816302_10.basis check_bffa01816302_10.action = .yes :=
  documented_iff check_bffa01816302_10 e
example : tests check_bffa01816302_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十三条（节选）　申请设立、变更和终止宗教院校，应当按照国家有关规定办理。
转引依据与办理记录
-/
def check_bffa01816302_13 : Rule :=
  ⟨"申请设立、变更和终止宗教院校，应当", "国家有关规定", "办理", .direct⟩
theorem rule_bffa01816302_13 (e : Evidence) :
    documented check_bffa01816302_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_bffa01816302_13.matter = .yes ∧
      e.identified check_bffa01816302_13.basis = .yes ∧ e.fits check_bffa01816302_13.matter check_bffa01816302_13.basis = .yes ∧
      condition check_bffa01816302_13.mode e = true ∧ e.performed check_bffa01816302_13.basis check_bffa01816302_13.action = .yes :=
  documented_iff check_bffa01816302_13 e
example : tests check_bffa01816302_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十七条（节选）　具体事宜按照国家有关规定执行。
转引依据与办理记录
-/
def check_bffa01816302_17 : Rule :=
  ⟨"具体事宜", "国家有关规定", "执行", .direct⟩
theorem rule_bffa01816302_17 (e : Evidence) :
    documented check_bffa01816302_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_bffa01816302_17.matter = .yes ∧
      e.identified check_bffa01816302_17.basis = .yes ∧ e.fits check_bffa01816302_17.matter check_bffa01816302_17.basis = .yes ∧
      condition check_bffa01816302_17.mode e = true ∧ e.performed check_bffa01816302_17.basis check_bffa01816302_17.action = .yes :=
  documented_iff check_bffa01816302_17 e
example : tests check_bffa01816302_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十五条（节选）　宗教活动场所扩建、异地重建的，应当按照本条例第二十一条规定的程序办理。
转引依据与办理记录
-/
def check_bffa01816302_25 : Rule :=
  ⟨"宗教活动场所扩建、异地重建的，应当", "本条例第二十一条规定的程序", "办理", .direct⟩
theorem rule_bffa01816302_25 (e : Evidence) :
    documented check_bffa01816302_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_bffa01816302_25.matter = .yes ∧
      e.identified check_bffa01816302_25.basis = .yes ∧ e.fits check_bffa01816302_25.matter check_bffa01816302_25.basis = .yes ∧
      condition check_bffa01816302_25.mode e = true ∧ e.performed check_bffa01816302_25.basis check_bffa01816302_25.action = .yes :=
  documented_iff check_bffa01816302_25 e
example : tests check_bffa01816302_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十三条（节选）　宗教教职人员资格，由宗教团体按照有关规定的条件和程序认定，报县级以上人民政府宗教事务部门备案。
转引依据与办理记录
-/
def check_bffa01816302_33 : Rule :=
  ⟨"宗教教职人员资格，由宗教团体", "有关规定的条件和程序", "认定，报县级以上人民政府宗教事务部门备案", .direct⟩
theorem rule_bffa01816302_33 (e : Evidence) :
    documented check_bffa01816302_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_bffa01816302_33.matter = .yes ∧
      e.identified check_bffa01816302_33.basis = .yes ∧ e.fits check_bffa01816302_33.matter check_bffa01816302_33.basis = .yes ∧
      condition check_bffa01816302_33.mode e = true ∧ e.performed check_bffa01816302_33.basis check_bffa01816302_33.action = .yes :=
  documented_iff check_bffa01816302_33 e
example : tests check_bffa01816302_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十七条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法依规对中小企业因此受到的损失给予补偿。
转引依据与办理记录
-/
def check_161f631e2ab9_47 : Rule :=
  ⟨"因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当", "法定权限和程序", "进行，并依法依规对中小企业因此受到的损失给予补偿", .direct⟩
theorem rule_161f631e2ab9_47 (e : Evidence) :
    documented check_161f631e2ab9_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_161f631e2ab9_47.matter = .yes ∧
      e.identified check_161f631e2ab9_47.basis = .yes ∧ e.fits check_161f631e2ab9_47.matter check_161f631e2ab9_47.basis = .yes ∧
      condition check_161f631e2ab9_47.mode e = true ∧ e.performed check_161f631e2ab9_47.basis check_161f631e2ab9_47.action = .yes :=
  documented_iff check_161f631e2ab9_47 e
example : tests check_161f631e2ab9_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十八条（节选）　离岗创办企业、兼职创新或者在职创办企业期间的职称评审、社会保险待遇、获取报酬与奖金等权益按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_949a73e321a1_18 : Rule :=
  ⟨"离岗创办企业、兼职创新或者在职创办企业期间的职称评审、社会保险待遇、获取报酬与奖金等权益", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_949a73e321a1_18 (e : Evidence) :
    documented check_949a73e321a1_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_949a73e321a1_18.matter = .yes ∧
      e.identified check_949a73e321a1_18.basis = .yes ∧ e.fits check_949a73e321a1_18.matter check_949a73e321a1_18.basis = .yes ∧
      condition check_949a73e321a1_18.mode e = true ∧ e.performed check_949a73e321a1_18.basis check_949a73e321a1_18.action = .yes :=
  documented_iff check_949a73e321a1_18 e
example : tests check_949a73e321a1_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十三条（节选）　对政府设立的研究开发机构、高等院校的科技人员在科技成果转化工作中开展的技术开发、技术咨询、技术服务等活动给予奖励的，可以按照国家、自治区有关规定执行。
转引依据与办理记录
-/
def check_949a73e321a1_33 : Rule :=
  ⟨"对政府设立的研究开发机构、高等院校的科技人员在科技成果转化工作中开展的技术开发、技术咨询、技术服务等活动给予奖励的，可以", "国家、自治区有关规定", "执行", .direct⟩
theorem rule_949a73e321a1_33 (e : Evidence) :
    documented check_949a73e321a1_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_949a73e321a1_33.matter = .yes ∧
      e.identified check_949a73e321a1_33.basis = .yes ∧ e.fits check_949a73e321a1_33.matter check_949a73e321a1_33.basis = .yes ∧
      condition check_949a73e321a1_33.mode e = true ∧ e.performed check_949a73e321a1_33.basis check_949a73e321a1_33.action = .yes :=
  documented_iff check_949a73e321a1_33 e
example : tests check_949a73e321a1_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十六条（节选）　违反本办法规定的其他行为，应当承担法律责任的，依照《中华人民共和国促进科技成果转化法》及有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_949a73e321a1_36 : Rule :=
  ⟨"违反本办法规定的其他行为，应当承担法律责任的，", "《中华人民共和国促进科技成果转化法》及有关法律、法规的规定", "执行", .direct⟩
theorem rule_949a73e321a1_36 (e : Evidence) :
    documented check_949a73e321a1_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_949a73e321a1_36.matter = .yes ∧
      e.identified check_949a73e321a1_36.basis = .yes ∧ e.fits check_949a73e321a1_36.matter check_949a73e321a1_36.basis = .yes ∧
      condition check_949a73e321a1_36.mode e = true ∧ e.performed check_949a73e321a1_36.basis check_949a73e321a1_36.action = .yes :=
  documented_iff check_949a73e321a1_36 e
example : tests check_949a73e321a1_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十三条（节选）　公路建设应当按照公路基本建设程序、技术规范进行。
转引依据与办理记录
-/
def check_abedd4760fa5_13 : Rule :=
  ⟨"公路建设应当", "公路基本建设程序、技术规范", "进行", .direct⟩
theorem rule_abedd4760fa5_13 (e : Evidence) :
    documented check_abedd4760fa5_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_abedd4760fa5_13.matter = .yes ∧
      e.identified check_abedd4760fa5_13.basis = .yes ∧ e.fits check_abedd4760fa5_13.matter check_abedd4760fa5_13.basis = .yes ∧
      condition check_abedd4760fa5_13.mode e = true ∧ e.performed check_abedd4760fa5_13.basis check_abedd4760fa5_13.action = .yes :=
  documented_iff check_abedd4760fa5_13 e
example : tests check_abedd4760fa5_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十六条（节选）　收费公路收费站的设置、收费期限、收费标准依照国务院《收费公路管理条例》有关规定由自治区人民政府相关部门拟定，报经自治区人民政府批准后执行，并向社会公告。
转引依据与办理记录
-/
def check_abedd4760fa5_26 : Rule :=
  ⟨"收费公路收费站的设置、收费期限、收费标准", "国务院《收费公路管理条例》有关规定", "由自治区人民政府相关部门拟定，报经自治区人民政府批准后执行，并向社会公告", .direct⟩
theorem rule_abedd4760fa5_26 (e : Evidence) :
    documented check_abedd4760fa5_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_abedd4760fa5_26.matter = .yes ∧
      e.identified check_abedd4760fa5_26.basis = .yes ∧ e.fits check_abedd4760fa5_26.matter check_abedd4760fa5_26.basis = .yes ∧
      condition check_abedd4760fa5_26.mode e = true ∧ e.performed check_abedd4760fa5_26.basis check_abedd4760fa5_26.action = .yes :=
  documented_iff check_abedd4760fa5_26 e
example : tests check_abedd4760fa5_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第三十三条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_abedd4760fa5_33 : Rule :=
  ⟨"违反本办法规定，应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_abedd4760fa5_33 (e : Evidence) :
    documented check_abedd4760fa5_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_abedd4760fa5_33.matter = .yes ∧
      e.identified check_abedd4760fa5_33.basis = .yes ∧ e.fits check_abedd4760fa5_33.matter check_abedd4760fa5_33.basis = .yes ∧
      condition check_abedd4760fa5_33.mode e = true ∧ e.performed check_abedd4760fa5_33.basis check_abedd4760fa5_33.action = .yes :=
  documented_iff check_abedd4760fa5_33 e
example : tests check_abedd4760fa5_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第十五条（节选）　违反本办法应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_66632dc0095a_15 : Rule :=
  ⟨"违反本办法应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_66632dc0095a_15 (e : Evidence) :
    documented check_66632dc0095a_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_66632dc0095a_15.matter = .yes ∧
      e.identified check_66632dc0095a_15.basis = .yes ∧ e.fits check_66632dc0095a_15.matter check_66632dc0095a_15.basis = .yes ∧
      condition check_66632dc0095a_15.mode e = true ∧ e.performed check_66632dc0095a_15.basis check_66632dc0095a_15.action = .yes :=
  documented_iff check_66632dc0095a_15 e
example : tests check_66632dc0095a_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第三十四条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_45f2a7fda67e_34 : Rule :=
  ⟨"违反本办法规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_45f2a7fda67e_34 (e : Evidence) :
    documented check_45f2a7fda67e_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_45f2a7fda67e_34.matter = .yes ∧
      e.identified check_45f2a7fda67e_34.basis = .yes ∧ e.fits check_45f2a7fda67e_34.matter check_45f2a7fda67e_34.basis = .yes ∧
      condition check_45f2a7fda67e_34.mode e = true ∧ e.performed check_45f2a7fda67e_34.basis check_45f2a7fda67e_34.action = .yes :=
  documented_iff check_45f2a7fda67e_34 e
example : tests check_45f2a7fda67e_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十八条（节选）　发包程序按照本办法第十五条规定执行。
转引依据与办理记录
-/
def check_1a0bd231b1a7_28 : Rule :=
  ⟨"发包程序", "本办法第十五条规定", "执行", .direct⟩
theorem rule_1a0bd231b1a7_28 (e : Evidence) :
    documented check_1a0bd231b1a7_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_1a0bd231b1a7_28.matter = .yes ∧
      e.identified check_1a0bd231b1a7_28.basis = .yes ∧ e.fits check_1a0bd231b1a7_28.matter check_1a0bd231b1a7_28.basis = .yes ∧
      condition check_1a0bd231b1a7_28.mode e = true ∧ e.performed check_1a0bd231b1a7_28.basis check_1a0bd231b1a7_28.action = .yes :=
  documented_iff check_1a0bd231b1a7_28 e
example : tests check_1a0bd231b1a7_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十一条（节选）　征收、征用、占用农户承包地，应当依照《中华人民共和国土地管理法》等法律、法规有关规定执行，并依法给予补偿。
转引依据与办理记录
-/
def check_1a0bd231b1a7_31 : Rule :=
  ⟨"征收、征用、占用农户承包地，应当", "《中华人民共和国土地管理法》等法律、法规有关规定", "执行，并依法给予补偿", .direct⟩
theorem rule_1a0bd231b1a7_31 (e : Evidence) :
    documented check_1a0bd231b1a7_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_1a0bd231b1a7_31.matter = .yes ∧
      e.identified check_1a0bd231b1a7_31.basis = .yes ∧ e.fits check_1a0bd231b1a7_31.matter check_1a0bd231b1a7_31.basis = .yes ∧
      condition check_1a0bd231b1a7_31.mode e = true ∧ e.performed check_1a0bd231b1a7_31.basis check_1a0bd231b1a7_31.action = .yes :=
  documented_iff check_1a0bd231b1a7_31 e
example : tests check_1a0bd231b1a7_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第十四条（节选）　成员资格终止的，应当按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额。
转引依据与办理记录
-/
def check_1bb28c7ffae0_14 : Rule :=
  ⟨"成员资格终止的，应当", "章程规定的方式和期限", "退还记载在该成员账户内的出资额和公积金份额", .direct⟩
theorem rule_1bb28c7ffae0_14 (e : Evidence) :
    documented check_1bb28c7ffae0_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_1bb28c7ffae0_14.matter = .yes ∧
      e.identified check_1bb28c7ffae0_14.basis = .yes ∧ e.fits check_1bb28c7ffae0_14.matter check_1bb28c7ffae0_14.basis = .yes ∧
      condition check_1bb28c7ffae0_14.mode e = true ∧ e.performed check_1bb28c7ffae0_14.basis check_1bb28c7ffae0_14.action = .yes :=
  documented_iff check_1bb28c7ffae0_14 e
example : tests check_1bb28c7ffae0_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十一条（节选）　农民专业合作社合并、分立、解散、清算以及农民专业合作社联合社等有关规定，依照《中华人民共和国农民专业合作社法》和国家有关规定执行。
转引依据与办理记录
-/
def check_1bb28c7ffae0_21 : Rule :=
  ⟨"农民专业合作社合并、分立、解散、清算以及农民专业合作社联合社等有关规定，", "《中华人民共和国农民专业合作社法》和国家有关规定", "执行", .direct⟩
theorem rule_1bb28c7ffae0_21 (e : Evidence) :
    documented check_1bb28c7ffae0_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_1bb28c7ffae0_21.matter = .yes ∧
      e.identified check_1bb28c7ffae0_21.basis = .yes ∧ e.fits check_1bb28c7ffae0_21.matter check_1bb28c7ffae0_21.basis = .yes ∧
      condition check_1bb28c7ffae0_21.mode e = true ∧ e.performed check_1bb28c7ffae0_21.basis check_1bb28c7ffae0_21.action = .yes :=
  documented_iff check_1bb28c7ffae0_21 e
example : tests check_1bb28c7ffae0_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十八条（节选）　常务委员会开展规范性文件备案审查的程序和要求等，依照《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的规定执行。
转引依据与办理记录
-/
def check_6b08f83b555a_48 : Rule :=
  ⟨"常务委员会开展规范性文件备案审查的程序和要求等，", "《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的规定", "执行", .direct⟩
theorem rule_6b08f83b555a_48 (e : Evidence) :
    documented check_6b08f83b555a_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_6b08f83b555a_48.matter = .yes ∧
      e.identified check_6b08f83b555a_48.basis = .yes ∧ e.fits check_6b08f83b555a_48.matter check_6b08f83b555a_48.basis = .yes ∧
      condition check_6b08f83b555a_48.mode e = true ∧ e.performed check_6b08f83b555a_48.basis check_6b08f83b555a_48.action = .yes :=
  documented_iff check_6b08f83b555a_48 e
example : tests check_6b08f83b555a_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十五条（节选）　设区的市、县（市）人民政府征收土地，应当依法发布预公告，并按照国家和自治区有关规定开展拟征收土地现状调查和社会稳定风险评估。
转引依据与办理记录
-/
def check_07312b78c923_25 : Rule :=
  ⟨"设区的市、县（市）人民政府征收土地，应当依法发布预公告，并", "国家和自治区有关规定", "开展拟征收土地现状调查和社会稳定风险评估", .direct⟩
theorem rule_07312b78c923_25 (e : Evidence) :
    documented check_07312b78c923_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_07312b78c923_25.matter = .yes ∧
      e.identified check_07312b78c923_25.basis = .yes ∧ e.fits check_07312b78c923_25.matter check_07312b78c923_25.basis = .yes ∧
      condition check_07312b78c923_25.mode e = true ∧ e.performed check_07312b78c923_25.basis check_07312b78c923_25.action = .yes :=
  documented_iff check_07312b78c923_25 e
example : tests check_07312b78c923_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十四条（节选）　建设项目经依法批准使用国有农用地的，参照征收农民集体所有土地补偿标准执行。
参照依据与可比性记录
-/
def check_07312b78c923_34 : Rule :=
  ⟨"建设项目经依法批准使用国有农用地的，", "征收农民集体所有土地补偿标准", "执行", .reference⟩
theorem rule_07312b78c923_34 (e : Evidence) :
    documented check_07312b78c923_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_07312b78c923_34.matter = .yes ∧
      e.identified check_07312b78c923_34.basis = .yes ∧ e.fits check_07312b78c923_34.matter check_07312b78c923_34.basis = .yes ∧
      condition check_07312b78c923_34.mode e = true ∧ e.performed check_07312b78c923_34.basis check_07312b78c923_34.action = .yes :=
  documented_iff check_07312b78c923_34 e
example : tests check_07312b78c923_34 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
