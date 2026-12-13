import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第五十三条（节选）　县级以上人民政府中医药主管部门及其他有关部门未履行本条例规定职责的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_a5727a6fbf98_53 : Rule :=
  ⟨"县级以上人民政府中医药主管部门及其他有关部门未履行本条例规定职责的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_a5727a6fbf98_53 (e : Evidence) :
    inspectCase check_a5727a6fbf98_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5727a6fbf98_53.situation = .yes ∧ e.responseScope check_a5727a6fbf98_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5727a6fbf98_53.branch e = .yes ∧
    e.record check_a5727a6fbf98_53.branch check_a5727a6fbf98_53.response = .yes :=
  documented_iff check_a5727a6fbf98_53 e
example : tests check_a5727a6fbf98_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第四十条（节选）　企业有关人员有本条例第二十二条第二项、第三项、第四项，或者第二十三条第一项规定的行为，违反治安管理规定的，按照《中华人民共和国治安管理处罚法》有关规定处理；
明示条件分句·处理依据转引核对
-/
def check_bc12a371715c_40 : Rule :=
  ⟨"企业有关人员有本条例第二十二条第二项、第三项、第四项，或者第二十三条第一项规定的行为，违反治安管理规定的", "按照《中华人民共和国治安管理处罚法》有关规定处理", .refer⟩
theorem rule_bc12a371715c_40 (e : Evidence) :
    inspectCase check_bc12a371715c_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc12a371715c_40.situation = .yes ∧ e.responseScope check_bc12a371715c_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc12a371715c_40.branch e = .yes ∧
    e.record check_bc12a371715c_40.branch check_bc12a371715c_40.response = .yes :=
  documented_iff check_bc12a371715c_40 e
example : tests check_bc12a371715c_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第四十一条（节选）　提供公共服务的企业事业单位或者职工拒不执行当地人民政府根据本条例第三十七条规定发布的命令，违反治安管理规定的，按照《中华人民共和国治安管理处罚法》有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_bc12a371715c_41 : Rule :=
  ⟨"提供公共服务的企业事业单位或者职工拒不执行当地人民政府根据本条例第三十七条规定发布的命令，违反治安管理规定的", "按照《中华人民共和国治安管理处罚法》有关规定处理", .refer⟩
theorem rule_bc12a371715c_41 (e : Evidence) :
    inspectCase check_bc12a371715c_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc12a371715c_41.situation = .yes ∧ e.responseScope check_bc12a371715c_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc12a371715c_41.branch e = .yes ∧
    e.record check_bc12a371715c_41.branch check_bc12a371715c_41.response = .yes :=
  documented_iff check_bc12a371715c_41 e
example : tests check_bc12a371715c_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第十四条（节选）　保税区企业、机构、个人违反本条例规定，应当给予行政处罚的，由海关或者保税区有关行政管理部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_10d60a1ac5a5_14 : Rule :=
  ⟨"保税区企业、机构、个人违反本条例规定，应当给予行政处罚的", "由海关或者保税区有关行政管理部门依法处罚", .impose⟩
theorem rule_10d60a1ac5a5_14 (e : Evidence) :
    inspectCase check_10d60a1ac5a5_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10d60a1ac5a5_14.situation = .yes ∧ e.responseScope check_10d60a1ac5a5_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10d60a1ac5a5_14.branch e = .yes ∧
    e.record check_10d60a1ac5a5_14.branch check_10d60a1ac5a5_14.response = .yes :=
  documented_iff check_10d60a1ac5a5_14 e
example : tests check_10d60a1ac5a5_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第三十二条（节选）　法律、行政法规对违反医疗废物管理行为有处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_2ea226a6781a_32 : Rule :=
  ⟨"法律、行政法规对违反医疗废物管理行为有处罚规定的", "从其规定", .refer⟩
theorem rule_2ea226a6781a_32 (e : Evidence) :
    inspectCase check_2ea226a6781a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ea226a6781a_32.situation = .yes ∧ e.responseScope check_2ea226a6781a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ea226a6781a_32.branch e = .yes ∧
    e.record check_2ea226a6781a_32.branch check_2ea226a6781a_32.response = .yes :=
  documented_iff check_2ea226a6781a_32 e
example : tests check_2ea226a6781a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十九条（节选）　个体工商户未按照国家有关规定报送年度报告的，由登记机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_9722add26f57_59 : Rule :=
  ⟨"个体工商户未按照国家有关规定报送年度报告的", "由登记机关责令改正", .rectify⟩
theorem rule_9722add26f57_59 (e : Evidence) :
    inspectCase check_9722add26f57_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9722add26f57_59.situation = .yes ∧ e.responseScope check_9722add26f57_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9722add26f57_59.branch e = .yes ∧
    e.record check_9722add26f57_59.branch check_9722add26f57_59.response = .yes :=
  documented_iff check_9722add26f57_59 e
example : tests check_9722add26f57_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第二十八条（节选）　市场开办者或者市场服务管理机构违反本条例第十二条第六项规定的，依照《中华人民共和国食品安全法》《中华人民共和国药品管理法》《化妆品监督管理条例》等法律法规的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_a240eddbb710_28 : Rule :=
  ⟨"市场开办者或者市场服务管理机构违反本条例第十二条第六项规定的", "依照《中华人民共和国食品安全法》《中华人民共和国药品管理法》《化妆品监督管理条例》等法律法规的规定处罚", .refer⟩
theorem rule_a240eddbb710_28 (e : Evidence) :
    inspectCase check_a240eddbb710_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a240eddbb710_28.situation = .yes ∧ e.responseScope check_a240eddbb710_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a240eddbb710_28.branch e = .yes ∧
    e.record check_a240eddbb710_28.branch check_a240eddbb710_28.response = .yes :=
  documented_iff check_a240eddbb710_28 e
example : tests check_a240eddbb710_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第七十三条（节选）　违反本条例第三十八条第一款规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_2365ca7868c5_73 : Rule :=
  ⟨"违反本条例第三十八条第一款规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_2365ca7868c5_73 (e : Evidence) :
    inspectCase check_2365ca7868c5_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2365ca7868c5_73.situation = .yes ∧ e.responseScope check_2365ca7868c5_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2365ca7868c5_73.branch e = .yes ∧
    e.record check_2365ca7868c5_73.branch check_2365ca7868c5_73.response = .yes :=
  documented_iff check_2365ca7868c5_73 e
example : tests check_2365ca7868c5_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十七条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构、人民调解组织及其工作人员违反本办法第二十二条第一款规定，未及时向公安机关报案，造成严重后果的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_ba712d508c39_47 : Rule :=
  ⟨"学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构、人民调解组织及其工作人员违反本办法第二十二条第一款规定，未及时向公安机关报案，造成严重后果的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ba712d508c39_47 (e : Evidence) :
    inspectCase check_ba712d508c39_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba712d508c39_47.situation = .yes ∧ e.responseScope check_ba712d508c39_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba712d508c39_47.branch e = .yes ∧
    e.record check_ba712d508c39_47.branch check_ba712d508c39_47.response = .yes :=
  documented_iff check_ba712d508c39_47 e
example : tests check_ba712d508c39_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第四十六条（节选）　提供消防技术服务的单位和执业人员违反本办法第二十条规定，未依照法律、行政法规、国家标准、行业标准和执业准则提供消防技术服务的，由消防救援机构、住房城乡建设等有关部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_376e2d9f083a_46 : Rule :=
  ⟨"提供消防技术服务的单位和执业人员违反本办法第二十条规定，未依照法律、行政法规、国家标准、行业标准和执业准则提供消防技术服务的", "由消防救援机构、住房城乡建设等有关部门依法处罚", .impose⟩
theorem rule_376e2d9f083a_46 (e : Evidence) :
    inspectCase check_376e2d9f083a_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_376e2d9f083a_46.situation = .yes ∧ e.responseScope check_376e2d9f083a_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_376e2d9f083a_46.branch e = .yes ∧
    e.record check_376e2d9f083a_46.branch check_376e2d9f083a_46.response = .yes :=
  documented_iff check_376e2d9f083a_46 e
example : tests check_376e2d9f083a_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第四十七条（节选）　违反本条例有关规定的单位和个人，引发危害公共安全等重大事故、造成严重后果的，依照国家有关法律法规追究责任。
明示条件分句·追责前提及认定核对
-/
def check_ffc39548f648_47 : Rule :=
  ⟨"违反本条例有关规定的单位和个人，引发危害公共安全等重大事故、造成严重后果的", "依照国家有关法律法规追究责任", .liability⟩
theorem rule_ffc39548f648_47 (e : Evidence) :
    inspectCase check_ffc39548f648_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffc39548f648_47.situation = .yes ∧ e.responseScope check_ffc39548f648_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffc39548f648_47.branch e = .yes ∧
    e.record check_ffc39548f648_47.branch check_ffc39548f648_47.response = .yes :=
  documented_iff check_ffc39548f648_47 e
example : tests check_ffc39548f648_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第五十六条（节选）　违反本条例第二十三条规定，不执行种子种苗生产技术规程，影响岭南中药材生产质量的，由县级以上人民政府农业农村或者林业主管部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_9a527fc6e3f4_56 : Rule :=
  ⟨"违反本条例第二十三条规定，不执行种子种苗生产技术规程，影响岭南中药材生产质量的", "由县级以上人民政府农业农村或者林业主管部门责令改正", .rectify⟩
theorem rule_9a527fc6e3f4_56 (e : Evidence) :
    inspectCase check_9a527fc6e3f4_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a527fc6e3f4_56.situation = .yes ∧ e.responseScope check_9a527fc6e3f4_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a527fc6e3f4_56.branch e = .yes ∧
    e.record check_9a527fc6e3f4_56.branch check_9a527fc6e3f4_56.response = .yes :=
  documented_iff check_9a527fc6e3f4_56 e
example : tests check_9a527fc6e3f4_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第三十一条（节选）　勘察、设计和施工图设计文件审查的执业人员在建设工程勘察、设计文件的编制、审查以及质量事故调查中弄虚作假的，吊销资格证书，依法追究责任。
明示条件分句·处罚条件及认定核对
-/
def check_7dc95508f848_31 : Rule :=
  ⟨"勘察、设计和施工图设计文件审查的执业人员在建设工程勘察、设计文件的编制、审查以及质量事故调查中弄虚作假的", "吊销资格证书，依法追究责任", .impose⟩
theorem rule_7dc95508f848_31 (e : Evidence) :
    inspectCase check_7dc95508f848_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7dc95508f848_31.situation = .yes ∧ e.responseScope check_7dc95508f848_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7dc95508f848_31.branch e = .yes ∧
    e.record check_7dc95508f848_31.branch check_7dc95508f848_31.response = .yes :=
  documented_iff check_7dc95508f848_31 e
example : tests check_7dc95508f848_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第五十条（节选）　有违反本条例第十条第三项、第五项，第十三条，第十四条规定行为，情节严重的，依法责令停业整顿、降低资质等级或者吊销资质证书。
明示条件分句·处罚条件及认定核对
-/
def check_fd2496bc8ea2_50 : Rule :=
  ⟨"有违反本条例第十条第三项、第五项，第十三条，第十四条规定行为，情节严重的", "依法责令停业整顿、降低资质等级或者吊销资质证书", .impose⟩
theorem rule_fd2496bc8ea2_50 (e : Evidence) :
    inspectCase check_fd2496bc8ea2_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd2496bc8ea2_50.situation = .yes ∧ e.responseScope check_fd2496bc8ea2_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd2496bc8ea2_50.branch e = .yes ∧
    e.record check_fd2496bc8ea2_50.branch check_fd2496bc8ea2_50.response = .yes :=
  documented_iff check_fd2496bc8ea2_50 e
example : tests check_fd2496bc8ea2_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第五十一条（节选）　违反本条例规定，注册执业人员因过错造成工程质量事故的，责令停止执业一年；
明示条件分句·责令事项及前提核对
-/
def check_fd2496bc8ea2_51 : Rule :=
  ⟨"违反本条例规定，注册执业人员因过错造成工程质量事故的", "责令停止执业一年", .rectify⟩
theorem rule_fd2496bc8ea2_51 (e : Evidence) :
    inspectCase check_fd2496bc8ea2_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd2496bc8ea2_51.situation = .yes ∧ e.responseScope check_fd2496bc8ea2_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd2496bc8ea2_51.branch e = .yes ∧
    e.record check_fd2496bc8ea2_51.branch check_fd2496bc8ea2_51.response = .yes :=
  documented_iff check_fd2496bc8ea2_51 e
example : tests check_fd2496bc8ea2_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第三十五条（节选）　任何组织和个人违反本条例第二十条第三款规定，伪造、变造或者使用伪造、变造的志愿服务记录证明的，由民政部门予以警告，责令改正，并可以向社会和有关单位通报。
明示条件分句·处罚条件及认定核对
-/
def check_2965f1952397_35 : Rule :=
  ⟨"任何组织和个人违反本条例第二十条第三款规定，伪造、变造或者使用伪造、变造的志愿服务记录证明的", "由民政部门予以警告，责令改正，并可以向社会和有关单位通报", .impose⟩
theorem rule_2965f1952397_35 (e : Evidence) :
    inspectCase check_2965f1952397_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2965f1952397_35.situation = .yes ∧ e.responseScope check_2965f1952397_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2965f1952397_35.branch e = .yes ∧
    e.record check_2965f1952397_35.branch check_2965f1952397_35.response = .yes :=
  documented_iff check_2965f1952397_35 e
example : tests check_2965f1952397_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第二十七条（节选）　擅自占用已规划的公共文化设施建设预留用地或者将其改作他用的，由县级以上自然资源行政主管部门依据各自的职责责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_296539ecca20_27 : Rule :=
  ⟨"擅自占用已规划的公共文化设施建设预留用地或者将其改作他用的", "由县级以上自然资源行政主管部门依据各自的职责责令限期改正", .rectify⟩
theorem rule_296539ecca20_27 (e : Evidence) :
    inspectCase check_296539ecca20_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_296539ecca20_27.situation = .yes ∧ e.responseScope check_296539ecca20_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_296539ecca20_27.branch e = .yes ∧
    e.record check_296539ecca20_27.branch check_296539ecca20_27.response = .yes :=
  documented_iff check_296539ecca20_27 e
example : tests check_296539ecca20_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十九条（节选）　学校、幼儿园、托儿所教职员工违反本条例规定，侵犯学生受教育权、实施体罚、变相体罚或者其他侮辱学生人格等行为的，由其所在单位或者上级机关责令改正，依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_a2efe1393b67_59 : Rule :=
  ⟨"学校、幼儿园、托儿所教职员工违反本条例规定，侵犯学生受教育权、实施体罚、变相体罚或者其他侮辱学生人格等行为的", "由其所在单位或者上级机关责令改正，依法给予处分", .discipline⟩
theorem rule_a2efe1393b67_59 (e : Evidence) :
    inspectCase check_a2efe1393b67_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2efe1393b67_59.situation = .yes ∧ e.responseScope check_a2efe1393b67_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2efe1393b67_59.branch e = .yes ∧
    e.record check_a2efe1393b67_59.branch check_a2efe1393b67_59.response = .yes :=
  documented_iff check_a2efe1393b67_59 e
example : tests check_a2efe1393b67_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第六十条（节选）　经营、管理单位违反第三十条和第三十一条第一款规定，向未成年人开放的活动场所和设施不符合国家和行业安全标准，或者生产、销售不符合国家标准或者行业标准的食品、药品、玩具等产品，或者没有在显著位置标明注意事项的，由质量监督部门或者工商行政管理部门责令改正，依法给予行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a2efe1393b67_60 : Rule :=
  ⟨"经营、管理单位违反第三十条和第三十一条第一款规定，向未成年人开放的活动场所和设施不符合国家和行业安全标准，或者生产、销售不符合国家标准或者行业标准的食品、药品、玩具等产品，或者没有在显著位置标明注意事项的", "由质量监督部门或者工商行政管理部门责令改正，依法给予行政处罚", .impose⟩
theorem rule_a2efe1393b67_60 (e : Evidence) :
    inspectCase check_a2efe1393b67_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2efe1393b67_60.situation = .yes ∧ e.responseScope check_a2efe1393b67_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2efe1393b67_60.branch e = .yes ∧
    e.record check_a2efe1393b67_60.branch check_a2efe1393b67_60.response = .yes :=
  documented_iff check_a2efe1393b67_60 e
example : tests check_a2efe1393b67_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第二十九条（节选）　违反本条例第十一条规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由县级以上人民政府公安机关交通管理部门处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_648788fd1c7e_29 : Rule :=
  ⟨"违反本条例第十一条规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由县级以上人民政府公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_648788fd1c7e_29 (e : Evidence) :
    inspectCase check_648788fd1c7e_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_648788fd1c7e_29.situation = .yes ∧ e.responseScope check_648788fd1c7e_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_648788fd1c7e_29.branch e = .yes ∧
    e.record check_648788fd1c7e_29.branch check_648788fd1c7e_29.response = .yes :=
  documented_iff check_648788fd1c7e_29 e
example : tests check_648788fd1c7e_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第三十条（节选）　违反本条例第十二条、第十三条规定的，由市场监督管理、能源等主管部门依照有关法律、法规进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_648788fd1c7e_30 : Rule :=
  ⟨"违反本条例第十二条、第十三条规定的", "由市场监督管理、能源等主管部门依照有关法律、法规进行处罚", .impose⟩
theorem rule_648788fd1c7e_30 (e : Evidence) :
    inspectCase check_648788fd1c7e_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_648788fd1c7e_30.situation = .yes ∧ e.responseScope check_648788fd1c7e_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_648788fd1c7e_30.branch e = .yes ∧
    e.record check_648788fd1c7e_30.branch check_648788fd1c7e_30.response = .yes :=
  documented_iff check_648788fd1c7e_30 e
example : tests check_648788fd1c7e_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第四十四条（节选）　违反本条例第二十八条规定，拒不执行县级以上人民政府发布的森林防火命令的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c93d9065b1c4_44 : Rule :=
  ⟨"违反本条例第二十八条规定，拒不执行县级以上人民政府发布的森林防火命令的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚", .impose⟩
theorem rule_c93d9065b1c4_44 (e : Evidence) :
    inspectCase check_c93d9065b1c4_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c93d9065b1c4_44.situation = .yes ∧ e.responseScope check_c93d9065b1c4_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c93d9065b1c4_44.branch e = .yes ∧
    e.record check_c93d9065b1c4_44.branch check_c93d9065b1c4_44.response = .yes :=
  documented_iff check_c93d9065b1c4_44 e
example : tests check_c93d9065b1c4_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第四十三条（节选）　违反本条例第二十九条第二项规定，因安装车用气瓶导致机动车车辆技术数据发生变化未按照规定申请变更登记的，由公安机关交通管理部门责令恢复原状，并处警告或者五百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_77abbe477540_43 : Rule :=
  ⟨"违反本条例第二十九条第二项规定，因安装车用气瓶导致机动车车辆技术数据发生变化未按照规定申请变更登记的", "由公安机关交通管理部门责令恢复原状，并处警告或者五百元以下罚款", .impose⟩
theorem rule_77abbe477540_43 (e : Evidence) :
    inspectCase check_77abbe477540_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77abbe477540_43.situation = .yes ∧ e.responseScope check_77abbe477540_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77abbe477540_43.branch e = .yes ∧
    e.record check_77abbe477540_43.branch check_77abbe477540_43.response = .yes :=
  documented_iff check_77abbe477540_43 e
example : tests check_77abbe477540_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十五条（节选）　违反本条例第二十三条规定，水产品生产企业、渔民专业合作经济组织伪造检测结果的，由县级以上人民政府农业农村行政主管部门或者渔政监督管理机构责令改正，没收违法所得，并处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_60ca16bfb4cf_45 : Rule :=
  ⟨"违反本条例第二十三条规定，水产品生产企业、渔民专业合作经济组织伪造检测结果的", "由县级以上人民政府农业农村行政主管部门或者渔政监督管理机构责令改正，没收违法所得，并处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款", .impose⟩
theorem rule_60ca16bfb4cf_45 (e : Evidence) :
    inspectCase check_60ca16bfb4cf_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60ca16bfb4cf_45.situation = .yes ∧ e.responseScope check_60ca16bfb4cf_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60ca16bfb4cf_45.branch e = .yes ∧
    e.record check_60ca16bfb4cf_45.branch check_60ca16bfb4cf_45.response = .yes :=
  documented_iff check_60ca16bfb4cf_45 e
example : tests check_60ca16bfb4cf_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第五十条（节选）　违反本条例规定，阻挠、拒绝水产品质量安全监管执法人员或者水产品质量检测人员依法实施检查、抽检，情节严重的，由县级以上人民政府农业农村行政主管部门或者渔政监督管理机构、市场监督管理部门按照职责分工责令停产停业，并处二千元以上五万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_60ca16bfb4cf_50 : Rule :=
  ⟨"违反本条例规定，阻挠、拒绝水产品质量安全监管执法人员或者水产品质量检测人员依法实施检查、抽检，情节严重的", "由县级以上人民政府农业农村行政主管部门或者渔政监督管理机构、市场监督管理部门按照职责分工责令停产停业，并处二千元以上五万元以下罚款", .impose⟩
theorem rule_60ca16bfb4cf_50 (e : Evidence) :
    inspectCase check_60ca16bfb4cf_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60ca16bfb4cf_50.situation = .yes ∧ e.responseScope check_60ca16bfb4cf_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60ca16bfb4cf_50.branch e = .yes ∧
    e.record check_60ca16bfb4cf_50.branch check_60ca16bfb4cf_50.response = .yes :=
  documented_iff check_60ca16bfb4cf_50 e
example : tests check_60ca16bfb4cf_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第二十九条（节选）　流动人口未按照本条例第十条第一款、第二款规定申报居住登记、居住变更登记的，由公安机关责令限期改正，并可以给予警告。
明示条件分句·处罚条件及认定核对
-/
def check_a6d1dc385501_29 : Rule :=
  ⟨"流动人口未按照本条例第十条第一款、第二款规定申报居住登记、居住变更登记的", "由公安机关责令限期改正，并可以给予警告", .impose⟩
theorem rule_a6d1dc385501_29 (e : Evidence) :
    inspectCase check_a6d1dc385501_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6d1dc385501_29.situation = .yes ∧ e.responseScope check_a6d1dc385501_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6d1dc385501_29.branch e = .yes ∧
    e.record check_a6d1dc385501_29.branch check_a6d1dc385501_29.response = .yes :=
  documented_iff check_a6d1dc385501_29 e
example : tests check_a6d1dc385501_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第三十条（节选）　房屋出租人或者其委托代理人未按照本条例第十二条规定报告流动人口基本情况或者流动人口终止居住情况的，由公安机关依照有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_a6d1dc385501_30 : Rule :=
  ⟨"房屋出租人或者其委托代理人未按照本条例第十二条规定报告流动人口基本情况或者流动人口终止居住情况的", "由公安机关依照有关规定处理", .refer⟩
theorem rule_a6d1dc385501_30 (e : Evidence) :
    inspectCase check_a6d1dc385501_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6d1dc385501_30.situation = .yes ∧ e.responseScope check_a6d1dc385501_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6d1dc385501_30.branch e = .yes ∧
    e.record check_a6d1dc385501_30.branch check_a6d1dc385501_30.response = .yes :=
  documented_iff check_a6d1dc385501_30 e
example : tests check_a6d1dc385501_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第四十一条（节选）　违反本条例规定，医疗卫生、公安消防等部门及其工作人员在电梯事故救援工作中失职的，由其上级机关或者监察机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_14da31b3fd67_41 : Rule :=
  ⟨"违反本条例规定，医疗卫生、公安消防等部门及其工作人员在电梯事故救援工作中失职的", "由其上级机关或者监察机关责令改正", .rectify⟩
theorem rule_14da31b3fd67_41 (e : Evidence) :
    inspectCase check_14da31b3fd67_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14da31b3fd67_41.situation = .yes ∧ e.responseScope check_14da31b3fd67_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14da31b3fd67_41.branch e = .yes ∧
    e.record check_14da31b3fd67_41.branch check_14da31b3fd67_41.response = .yes :=
  documented_iff check_14da31b3fd67_41 e
example : tests check_14da31b3fd67_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四十二条（节选）　违反本条例第二十五条、第二十六条规定的，没收违法经营的盐产品和违法所得，并可处以盐产品价值和违法所得三倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c7a0b5ac66f3_42 : Rule :=
  ⟨"违反本条例第二十五条、第二十六条规定的", "没收违法经营的盐产品和违法所得，并可处以盐产品价值和违法所得三倍以下的罚款", .impose⟩
theorem rule_c7a0b5ac66f3_42 (e : Evidence) :
    inspectCase check_c7a0b5ac66f3_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7a0b5ac66f3_42.situation = .yes ∧ e.responseScope check_c7a0b5ac66f3_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7a0b5ac66f3_42.branch e = .yes ∧
    e.record check_c7a0b5ac66f3_42.branch check_c7a0b5ac66f3_42.response = .yes :=
  documented_iff check_c7a0b5ac66f3_42 e
example : tests check_c7a0b5ac66f3_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四十四条（节选）　违反本条例第三十条规定的，没收违法运输的盐产品，对货主处以盐产品价值三倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c7a0b5ac66f3_44 : Rule :=
  ⟨"违反本条例第三十条规定的", "没收违法运输的盐产品，对货主处以盐产品价值三倍以下的罚款", .impose⟩
theorem rule_c7a0b5ac66f3_44 (e : Evidence) :
    inspectCase check_c7a0b5ac66f3_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7a0b5ac66f3_44.situation = .yes ∧ e.responseScope check_c7a0b5ac66f3_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7a0b5ac66f3_44.branch e = .yes ∧
    e.record check_c7a0b5ac66f3_44.branch check_c7a0b5ac66f3_44.response = .yes :=
  documented_iff check_c7a0b5ac66f3_44 e
example : tests check_c7a0b5ac66f3_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第五十条（节选）　企事业单位滥用知识产权实施垄断或者不正当竞争行为，应当追究法律责任的，依照《中华人民共和国反垄断法》《中华人民共和国反不正当竞争法》及相关法律法规进行处理。
明示条件分句·处理依据转引核对
-/
def check_8e1f04055e97_50 : Rule :=
  ⟨"企事业单位滥用知识产权实施垄断或者不正当竞争行为，应当追究法律责任的", "依照《中华人民共和国反垄断法》《中华人民共和国反不正当竞争法》及相关法律法规进行处理", .refer⟩
theorem rule_8e1f04055e97_50 (e : Evidence) :
    inspectCase check_8e1f04055e97_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e1f04055e97_50.situation = .yes ∧ e.responseScope check_8e1f04055e97_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e1f04055e97_50.branch e = .yes ∧
    e.record check_8e1f04055e97_50.branch check_8e1f04055e97_50.response = .yes :=
  documented_iff check_8e1f04055e97_50 e
example : tests check_8e1f04055e97_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第八十九条（节选）　托养机构违反本条例第六十七条规定，对托养对象未履行生活照料、疾病治疗、寻亲服务、档案保管等基本托养服务的，依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_8df9b92c80c1_89 : Rule :=
  ⟨"托养机构违反本条例第六十七条规定，对托养对象未履行生活照料、疾病治疗、寻亲服务、档案保管等基本托养服务的", "依法追究法律责任", .liability⟩
theorem rule_8df9b92c80c1_89 (e : Evidence) :
    inspectCase check_8df9b92c80c1_89 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8df9b92c80c1_89.situation = .yes ∧ e.responseScope check_8df9b92c80c1_89.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8df9b92c80c1_89.branch e = .yes ∧
    e.record check_8df9b92c80c1_89.branch check_8df9b92c80c1_89.response = .yes :=
  documented_iff check_8df9b92c80c1_89 e
example : tests check_8df9b92c80c1_89 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第二十二条（节选）　出租人未按照规定登记租赁房屋治安信息的，由公安机关依照《中华人民共和国治安管理处罚法》有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d6857baa7519_22 : Rule :=
  ⟨"出租人未按照规定登记租赁房屋治安信息的", "由公安机关依照《中华人民共和国治安管理处罚法》有关规定予以处罚", .impose⟩
theorem rule_d6857baa7519_22 (e : Evidence) :
    inspectCase check_d6857baa7519_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6857baa7519_22.situation = .yes ∧ e.responseScope check_d6857baa7519_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6857baa7519_22.branch e = .yes ∧
    e.record check_d6857baa7519_22.branch check_d6857baa7519_22.response = .yes :=
  documented_iff check_d6857baa7519_22 e
example : tests check_d6857baa7519_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第六十一条（节选）　各级人民政府和县级以上人民政府有关部门违反本条例有关规定，不履行或者不正确履行法定职责的，由其上级行政机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_200647ffa78f_61 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门违反本条例有关规定，不履行或者不正确履行法定职责的", "由其上级行政机关责令改正", .rectify⟩
theorem rule_200647ffa78f_61 (e : Evidence) :
    inspectCase check_200647ffa78f_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_200647ffa78f_61.situation = .yes ∧ e.responseScope check_200647ffa78f_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_200647ffa78f_61.branch e = .yes ∧
    e.record check_200647ffa78f_61.branch check_200647ffa78f_61.response = .yes :=
  documented_iff check_200647ffa78f_61 e
example : tests check_200647ffa78f_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第三十条（节选）　指挥部未依照本办法第六条的规定履行职责的，对指挥部负责人、负有责任的主管人员和其他责任人员依法给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_e2a7e3873933_30 : Rule :=
  ⟨"指挥部未依照本办法第六条的规定履行职责的", "对指挥部负责人、负有责任的主管人员和其他责任人员依法给予行政处分", .discipline⟩
theorem rule_e2a7e3873933_30 (e : Evidence) :
    inspectCase check_e2a7e3873933_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2a7e3873933_30.situation = .yes ∧ e.responseScope check_e2a7e3873933_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2a7e3873933_30.branch e = .yes ∧
    e.record check_e2a7e3873933_30.branch check_e2a7e3873933_30.response = .yes :=
  documented_iff check_e2a7e3873933_30 e
example : tests check_e2a7e3873933_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第三十一条（节选）　负责突发事件应急日常工作的机构未依照本办法第十条的规定履行职责的，由同级人民政府对主要负责人、负有责任的主管人员和其他责任人员依法给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_e2a7e3873933_31 : Rule :=
  ⟨"负责突发事件应急日常工作的机构未依照本办法第十条的规定履行职责的", "由同级人民政府对主要负责人、负有责任的主管人员和其他责任人员依法给予行政处分", .discipline⟩
theorem rule_e2a7e3873933_31 (e : Evidence) :
    inspectCase check_e2a7e3873933_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2a7e3873933_31.situation = .yes ∧ e.responseScope check_e2a7e3873933_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2a7e3873933_31.branch e = .yes ∧
    e.record check_e2a7e3873933_31.branch check_e2a7e3873933_31.response = .yes :=
  documented_iff check_e2a7e3873933_31 e
example : tests check_e2a7e3873933_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第三十二条（节选）　各级人民政府及其所属部门未依照本办法的规定履行应急处理职责的，由上级行政机关对主要负责人、负有责任的主管人员和其他责任人员依法给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_e2a7e3873933_32 : Rule :=
  ⟨"各级人民政府及其所属部门未依照本办法的规定履行应急处理职责的", "由上级行政机关对主要负责人、负有责任的主管人员和其他责任人员依法给予行政处分", .discipline⟩
theorem rule_e2a7e3873933_32 (e : Evidence) :
    inspectCase check_e2a7e3873933_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2a7e3873933_32.situation = .yes ∧ e.responseScope check_e2a7e3873933_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2a7e3873933_32.branch e = .yes ∧
    e.record check_e2a7e3873933_32.branch check_e2a7e3873933_32.response = .yes :=
  documented_iff check_e2a7e3873933_32 e
example : tests check_e2a7e3873933_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第三十一条（节选）　违反本条例造成航行事故的，有关责任单位或个人应承担法律责任。
明示条件分句·追责前提及认定核对
-/
def check_07285a1726b2_31 : Rule :=
  ⟨"违反本条例造成航行事故的", "有关责任单位或个人应承担法律责任", .liability⟩
theorem rule_07285a1726b2_31 (e : Evidence) :
    inspectCase check_07285a1726b2_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07285a1726b2_31.situation = .yes ∧ e.responseScope check_07285a1726b2_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07285a1726b2_31.branch e = .yes ∧
    e.record check_07285a1726b2_31.branch check_07285a1726b2_31.response = .yes :=
  documented_iff check_07285a1726b2_31 e
example : tests check_07285a1726b2_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第四十六条（节选）　违反本条例第二十七条规定，驾驶机动车通过上跨铁路桥梁或者下穿铁路桥梁、涵洞的道路未遵守限载、限高、限宽、限长等规定的，由公安机关或者交通运输主管部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e0da50bc38ba_46 : Rule :=
  ⟨"违反本条例第二十七条规定，驾驶机动车通过上跨铁路桥梁或者下穿铁路桥梁、涵洞的道路未遵守限载、限高、限宽、限长等规定的", "由公安机关或者交通运输主管部门依法处罚", .impose⟩
theorem rule_e0da50bc38ba_46 (e : Evidence) :
    inspectCase check_e0da50bc38ba_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e0da50bc38ba_46.situation = .yes ∧ e.responseScope check_e0da50bc38ba_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e0da50bc38ba_46.branch e = .yes ∧
    e.record check_e0da50bc38ba_46.branch check_e0da50bc38ba_46.response = .yes :=
  documented_iff check_e0da50bc38ba_46 e
example : tests check_e0da50bc38ba_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第五十七条（节选）　食品小作坊或者食品摊贩在一年内累计三次因违反本条例规定受到责令停产停业、吊销食品小作坊登记证或者食品摊贩登记卡以外处罚的，由食品药品监督管理部门责令停产停业，直至吊销食品小作坊登记证或者食品摊贩登记卡。
明示条件分句·处罚条件及认定核对
-/
def check_3a2b557dc59b_57 : Rule :=
  ⟨"食品小作坊或者食品摊贩在一年内累计三次因违反本条例规定受到责令停产停业、吊销食品小作坊登记证或者食品摊贩登记卡以外处罚的", "由食品药品监督管理部门责令停产停业，直至吊销食品小作坊登记证或者食品摊贩登记卡", .impose⟩
theorem rule_3a2b557dc59b_57 (e : Evidence) :
    inspectCase check_3a2b557dc59b_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a2b557dc59b_57.situation = .yes ∧ e.responseScope check_3a2b557dc59b_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a2b557dc59b_57.branch e = .yes ∧
    e.record check_3a2b557dc59b_57.branch check_3a2b557dc59b_57.response = .yes :=
  documented_iff check_3a2b557dc59b_57 e
example : tests check_3a2b557dc59b_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第五十九条（节选）　实习指导教师未按照本条例规定履行指导、教育和管理职责的，由学校依照有关规定予以处理；
明示条件分句·处理依据转引核对
-/
def check_ba9d2c273243_59 : Rule :=
  ⟨"实习指导教师未按照本条例规定履行指导、教育和管理职责的", "由学校依照有关规定予以处理", .refer⟩
theorem rule_ba9d2c273243_59 (e : Evidence) :
    inspectCase check_ba9d2c273243_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba9d2c273243_59.situation = .yes ∧ e.responseScope check_ba9d2c273243_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba9d2c273243_59.branch e = .yes ∧
    e.record check_ba9d2c273243_59.branch check_ba9d2c273243_59.response = .yes :=
  documented_iff check_ba9d2c273243_59 e
example : tests check_ba9d2c273243_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
