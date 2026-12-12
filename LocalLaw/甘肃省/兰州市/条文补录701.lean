import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第二十八条（节选）　县级以上人民政府应当按照分级办学、分级管理的原则，指导设立本级的第三方学生人身伤害事故纠纷人民调解委员会，负责事故纠纷调解工作。
县级以上职责
-/
def check_96a78d067c72_28 : Rule := ⟨.countyUp, "县级以上人民政府", "按照分级办学、分级管理的原则，指导设立本级的第三方学生人身伤害事故纠纷人民调解委员会，负责事故纠纷调解工作", false⟩
theorem rule_96a78d067c72_28 (xs : List Entry) :
    review check_96a78d067c72_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96a78d067c72_28 x :=
  witness _ _
example : tests check_96a78d067c72_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第十五条（节选）　任何单位和个人不得擅自移动或者损毁古梨树保护牌及保护设施。
普遍禁止
-/
def check_452a65d7b3fd_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古梨树保护牌及保护设施", true⟩
theorem rule_452a65d7b3fd_15 (xs : List Entry) :
    review check_452a65d7b3fd_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452a65d7b3fd_15 x :=
  witness _ _
example : tests check_452a65d7b3fd_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在其职责范围内协助做好本辖区内的供用水相关工作。
乡镇和街道职责
-/
def check_e6bc8387b3b0_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在其职责范围内协助做好本辖区内的供用水相关工作", false⟩
theorem rule_e6bc8387b3b0_4 (xs : List Entry) :
    review check_e6bc8387b3b0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc8387b3b0_4 x :=
  witness _ _
example : tests check_e6bc8387b3b0_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第三十条（节选）　任何单位和个人不得阻挠或者干扰供水设施设备抢修。
普遍禁止
-/
def check_e6bc8387b3b0_30 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠或者干扰供水设施设备抢修", true⟩
theorem rule_e6bc8387b3b0_30 (xs : List Entry) :
    review check_e6bc8387b3b0_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6bc8387b3b0_30 x :=
  witness _ _
example : tests check_e6bc8387b3b0_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当配合做好养犬管理工作。
乡镇和街道职责
-/
def check_f2baaa8d7e87_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配合做好养犬管理工作", false⟩
theorem rule_f2baaa8d7e87_4 (xs : List Entry) :
    review check_f2baaa8d7e87_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2baaa8d7e87_4 x :=
  witness _ _
example : tests check_f2baaa8d7e87_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第六条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织的功能和优势，支持和协助做好养老服务工作。
村居委员会职责
-/
def check_e0f019f0edb5_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织的功能和优势，支持和协助做好养老服务工作", false⟩
theorem rule_e0f019f0edb5_6 (xs : List Entry) :
    review check_e0f019f0edb5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0f019f0edb5_6 x :=
  witness _ _
example : tests check_e0f019f0edb5_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十九条（节选）　各级人民政府以及市、县（区）人民政府相关部门应当加强组织和监督工作，引导养老服务机构提供持续稳定的服务。
各级职责
-/
def check_e0f019f0edb5_19 : Rule := ⟨.localLevels, "各级人民政府以及市、县（区）人民政府相关部门", "加强组织和监督工作，引导养老服务机构提供持续稳定的服务", false⟩
theorem rule_e0f019f0edb5_19 (xs : List Entry) :
    review check_e0f019f0edb5_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0f019f0edb5_19 x :=
  witness _ _
example : tests check_e0f019f0edb5_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四十九条（节选）　村民委员会、居民委员会应当建立老年人信息档案和巡访制度，加强对特殊困难老年人的定期巡访，督促家庭成员履行赡养扶养义务，提供必要的援助服务，帮助解决基本生活和安全问题。
村居委员会职责
-/
def check_e0f019f0edb5_49 : Rule := ⟨.committees, "村民委员会、居民委员会", "建立老年人信息档案和巡访制度，加强对特殊困难老年人的定期巡访，督促家庭成员履行赡养扶养义务，提供必要的援助服务，帮助解决基本生活和安全问题", false⟩
theorem rule_e0f019f0edb5_49 (xs : List Entry) :
    review check_e0f019f0edb5_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0f019f0edb5_49 x :=
  witness _ _
example : tests check_e0f019f0edb5_49 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第十一条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，服从规划管理。
普遍义务
-/
def check_63e4f5ba690c_11 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划，服从规划管理", false⟩
theorem rule_63e4f5ba690c_11 (xs : List Entry) :
    review check_63e4f5ba690c_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63e4f5ba690c_11 x :=
  witness _ _
example : tests check_63e4f5ba690c_11 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照职责对辖区内的城市安全发展工作进行监督检查，协助上级人民政府有关部门依法履行城市安全监督管理职责。
乡镇和街道职责
-/
def check_8329ec8dcfcf_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责对辖区内的城市安全发展工作进行监督检查，协助上级人民政府有关部门依法履行城市安全监督管理职责", false⟩
theorem rule_8329ec8dcfcf_6 (xs : List Entry) :
    review check_8329ec8dcfcf_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8329ec8dcfcf_6 x :=
  witness _ _
example : tests check_8329ec8dcfcf_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十五条（节选）　各级人民政府及市、县（区）人民政府有关部门应当加强城市安全发展法律法规和安全知识的宣传教育，增强全社会安全发展的法治意识和责任意识，普及安全知识，提高自救互救能力。
各级职责
-/
def check_8329ec8dcfcf_55 : Rule := ⟨.localLevels, "各级人民政府及市、县（区）人民政府有关部门", "加强城市安全发展法律法规和安全知识的宣传教育，增强全社会安全发展的法治意识和责任意识，普及安全知识，提高自救互救能力", false⟩
theorem rule_8329ec8dcfcf_55 (xs : List Entry) :
    review check_8329ec8dcfcf_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8329ec8dcfcf_55 x :=
  witness _ _
example : tests check_8329ec8dcfcf_55 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第五条（节选）　本市各级人民政府应当加强城市市容和环境卫生的宣传教育，增强市民的环境卫生意识，鼓励和支持先进技术的推广应用，提高市容环境卫生管理水平。
各级职责
-/
def check_1fa8fa7fea79_5 : Rule := ⟨.localLevels, "本市各级人民政府", "加强城市市容和环境卫生的宣传教育，增强市民的环境卫生意识，鼓励和支持先进技术的推广应用，提高市容环境卫生管理水平", false⟩
theorem rule_1fa8fa7fea79_5 (xs : List Entry) :
    review check_1fa8fa7fea79_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fa8fa7fea79_5 x :=
  witness _ _
example : tests check_1fa8fa7fea79_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五十九条（节选）　任何单位和个人不得擅自向社会发布重污染天气预报、预警信息。
普遍禁止
-/
def check_50618bb65177_59 : Rule := ⟨.publicActors, "任何单位和个人", "擅自向社会发布重污染天气预报、预警信息", true⟩
theorem rule_50618bb65177_59 (xs : List Entry) :
    review check_50618bb65177_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50618bb65177_59 x :=
  witness _ _
example : tests check_50618bb65177_59 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当落实本辖区内的文明城市建设促进相关工作。
乡镇和街道职责
-/
def check_24ab4220355f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实本辖区内的文明城市建设促进相关工作", false⟩
theorem rule_24ab4220355f_5 (xs : List Entry) :
    review check_24ab4220355f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24ab4220355f_5 x :=
  witness _ _
example : tests check_24ab4220355f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第十五条（节选）　任何单位和个人不得擅自拆除、闲置、更改油气回收装置。
普遍禁止
-/
def check_cb1297de6897_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、闲置、更改油气回收装置", true⟩
theorem rule_cb1297de6897_15 (xs : List Entry) :
    review check_cb1297de6897_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb1297de6897_15 x :=
  witness _ _
example : tests check_cb1297de6897_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当确定气象灾害防御协理人员，将气象灾害防御纳入社区安全建设和网格化管理体系，与气象主管机构和应急管理等部门共同做好气象灾害防御工作。
乡镇和街道职责
-/
def check_dd3e8bf2a08b_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定气象灾害防御协理人员，将气象灾害防御纳入社区安全建设和网格化管理体系，与气象主管机构和应急管理等部门共同做好气象灾害防御工作", false⟩
theorem rule_dd3e8bf2a08b_6 (xs : List Entry) :
    review check_dd3e8bf2a08b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd3e8bf2a08b_6 x :=
  witness _ _
example : tests check_dd3e8bf2a08b_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十六条（节选）　任何组织和个人不得侵占、损毁或者擅自移动气象灾害防御设施。
普遍禁止
-/
def check_dd3e8bf2a08b_16 : Rule := ⟨.publicActors, "任何组织和个人", "侵占、损毁或者擅自移动气象灾害防御设施", true⟩
theorem rule_dd3e8bf2a08b_16 (xs : List Entry) :
    review check_dd3e8bf2a08b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd3e8bf2a08b_16 x :=
  witness _ _
example : tests check_dd3e8bf2a08b_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在其职责范围内做好本辖区内的河道管理保护相关工作。
乡镇和街道职责
-/
def check_f772148ff8c2_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在其职责范围内做好本辖区内的河道管理保护相关工作", false⟩
theorem rule_f772148ff8c2_4 (xs : List Entry) :
    review check_f772148ff8c2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f772148ff8c2_4 x :=
  witness _ _
example : tests check_f772148ff8c2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第四条（节选）　乡、镇人民政府和街道办事处应当将烟花爆竹安全管理纳入基层社会治理工作，加强组织协调和监督检查，协同做好烟花爆竹安全管理工作。
乡镇和街道职责
-/
def check_ce5c991bd739_4 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "将烟花爆竹安全管理纳入基层社会治理工作，加强组织协调和监督检查，协同做好烟花爆竹安全管理工作", false⟩
theorem rule_ce5c991bd739_4 (xs : List Entry) :
    review check_ce5c991bd739_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce5c991bd739_4 x :=
  witness _ _
example : tests check_ce5c991bd739_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十条（节选）　村（居）民委员会应当落实基层群众性自治组织法人备案制度和村（居）民委员会成员履职承诺、述职制度。
村居委员会职责
-/
def check_a6cc13ee45bf_20 : Rule := ⟨.committees, "村（居）民委员会", "落实基层群众性自治组织法人备案制度和村（居）民委员会成员履职承诺、述职制度", false⟩
theorem rule_a6cc13ee45bf_20 (xs : List Entry) :
    review check_a6cc13ee45bf_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6cc13ee45bf_20 x :=
  witness _ _
example : tests check_a6cc13ee45bf_20 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在县（区）人民政府及其相关部门的指导下，做好辖区内黄河文化保护传承弘扬相关工作。
乡镇和街道职责
-/
def check_e5b7f3e671d2_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在县（区）人民政府及其相关部门的指导下，做好辖区内黄河文化保护传承弘扬相关工作", false⟩
theorem rule_e5b7f3e671d2_4 (xs : List Entry) :
    review check_e5b7f3e671d2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5b7f3e671d2_4 x :=
  witness _ _
example : tests check_e5b7f3e671d2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
