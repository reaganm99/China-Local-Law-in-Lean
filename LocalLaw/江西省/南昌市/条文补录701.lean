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

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第十一条（节选）　任何单位和个人不得在公园内新建、扩建与公园功能无关或者污染公园环境的建筑物、构筑物或者其他设施。
普遍禁止
-/
def check_448c2ac7e967_11 : Rule := ⟨.publicActors, "任何单位和个人", "在公园内新建、扩建与公园功能无关或者污染公园环境的建筑物、构筑物或者其他设施", true⟩
theorem rule_448c2ac7e967_11 (xs : List Entry) :
    review check_448c2ac7e967_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_448c2ac7e967_11 x :=
  witness _ _
example : tests check_448c2ac7e967_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第十一条（节选）　任何单位和个人不得饲养未经免疫、登记的犬只。
普遍禁止
-/
def check_9646b249413f_11 : Rule := ⟨.publicActors, "任何单位和个人", "饲养未经免疫、登记的犬只", true⟩
theorem rule_9646b249413f_11 (xs : List Entry) :
    review check_9646b249413f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9646b249413f_11 x :=
  witness _ _
example : tests check_9646b249413f_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第七条（节选）　乡(镇)人民政府和街道办事处应当做好历史文化名城的相关保护工作。
乡镇和街道职责
-/
def check_1b54e1fab548_7 : Rule := ⟨.townAndStreet, "乡(镇)人民政府和街道办事处", "做好历史文化名城的相关保护工作", false⟩
theorem rule_1b54e1fab548_7 (xs : List Entry) :
    review check_1b54e1fab548_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b54e1fab548_7 x :=
  witness _ _
example : tests check_1b54e1fab548_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十四条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_1b54e1fab548_34 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_1b54e1fab548_34 (xs : List Entry) :
    review check_1b54e1fab548_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b54e1fab548_34 x :=
  witness _ _
example : tests check_1b54e1fab548_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第四条（节选）　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算并予以保障。
各级职责
-/
def check_452da1ed019b_4 : Rule := ⟨.localLevels, "各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算并予以保障", false⟩
theorem rule_452da1ed019b_4 (xs : List Entry) :
    review check_452da1ed019b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452da1ed019b_4 x :=
  witness _ _
example : tests check_452da1ed019b_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第九条（节选）　任何单位或者个人不得在中小学校用地范围内新建、改建、扩建与教学无关的永久性建筑物、构筑物和其他设施。
普遍禁止
-/
def check_df496f307854_9 : Rule := ⟨.publicActors, "任何单位或者个人", "在中小学校用地范围内新建、改建、扩建与教学无关的永久性建筑物、构筑物和其他设施", true⟩
theorem rule_df496f307854_9 (xs : List Entry) :
    review check_df496f307854_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df496f307854_9 x :=
  witness _ _
example : tests check_df496f307854_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第十九条（节选）　任何单位和个人不得采取虚报、隐瞒、伪造等手段骗取政府补助资金。
普遍禁止
-/
def check_4883b5fc2504_19 : Rule := ⟨.publicActors, "任何单位和个人", "采取虚报、隐瞒、伪造等手段骗取政府补助资金", true⟩
theorem rule_4883b5fc2504_19 (xs : List Entry) :
    review check_4883b5fc2504_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4883b5fc2504_19 x :=
  witness _ _
example : tests check_4883b5fc2504_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定有关机构和人员负责文明行为促进工作。
乡镇和街道职责
-/
def check_ba6bf778f9ca_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入工作日程，确定有关机构和人员负责文明行为促进工作", false⟩
theorem rule_ba6bf778f9ca_6 (xs : List Entry) :
    review check_ba6bf778f9ca_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba6bf778f9ca_6 x :=
  witness _ _
example : tests check_ba6bf778f9ca_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第七条（节选）　各级人民政府应当在土葬改革的地区大力宣传、提倡殡葬改革，积极创造条件推行火葬。
各级职责
-/
def check_0929beb286f5_7 : Rule := ⟨.localLevels, "各级人民政府", "在土葬改革的地区大力宣传、提倡殡葬改革，积极创造条件推行火葬", false⟩
theorem rule_0929beb286f5_7 (xs : List Entry) :
    review check_0929beb286f5_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0929beb286f5_7 x :=
  witness _ _
example : tests check_0929beb286f5_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第四条（节选）　乡、镇人民政府和街道办事处应当按照上级人民政府和水行政主管部门的要求，做好水资源的管理和监督工作。
乡镇和街道职责
-/
def check_05eb593f5e0d_4 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "按照上级人民政府和水行政主管部门的要求，做好水资源的管理和监督工作", false⟩
theorem rule_05eb593f5e0d_4 (xs : List Entry) :
    review check_05eb593f5e0d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05eb593f5e0d_4 x :=
  witness _ _
example : tests check_05eb593f5e0d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当成立消防安全委员会，组织、指导辖区内村（居）民委员会和单位做好消防工作。
乡镇和街道职责
-/
def check_41fd782ea5b0_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "成立消防安全委员会，组织、指导辖区内村（居）民委员会和单位做好消防工作", false⟩
theorem rule_41fd782ea5b0_7 (xs : List Entry) :
    review check_41fd782ea5b0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fd782ea5b0_7 x :=
  witness _ _
example : tests check_41fd782ea5b0_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十四条（节选）　任何单位和个人不得占用消防车通道和消防登高面、消防车回车场等消防车作业场地。
普遍禁止
-/
def check_41fd782ea5b0_14 : Rule := ⟨.publicActors, "任何单位和个人", "占用消防车通道和消防登高面、消防车回车场等消防车作业场地", true⟩
theorem rule_41fd782ea5b0_14 (xs : List Entry) :
    review check_41fd782ea5b0_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fd782ea5b0_14 x :=
  witness _ _
example : tests check_41fd782ea5b0_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第三十二条（节选）　各级人民政府应当在消防宣传月组织集中开展消防宣传教育活动。
各级职责
-/
def check_41fd782ea5b0_32 : Rule := ⟨.localLevels, "各级人民政府", "在消防宣传月组织集中开展消防宣传教育活动", false⟩
theorem rule_41fd782ea5b0_32 (xs : List Entry) :
    review check_41fd782ea5b0_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fd782ea5b0_32 x :=
  witness _ _
example : tests check_41fd782ea5b0_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当指导和组织村（居）民委员会和驻地单位开展群众性消防宣传教育，普及火灾预防和逃生自救知识。
乡镇和街道职责
-/
def check_41fd782ea5b0_33 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导和组织村（居）民委员会和驻地单位开展群众性消防宣传教育，普及火灾预防和逃生自救知识", false⟩
theorem rule_41fd782ea5b0_33 (xs : List Entry) :
    review check_41fd782ea5b0_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fd782ea5b0_33 x :=
  witness _ _
example : tests check_41fd782ea5b0_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作。
乡镇和街道职责
-/
def check_fc47150c1b83_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作", false⟩
theorem rule_fc47150c1b83_4 (xs : List Entry) :
    review check_fc47150c1b83_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc47150c1b83_4 x :=
  witness _ _
example : tests check_fc47150c1b83_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当依法协助有关部门做好本辖区内电梯安全管理相关工作，及时协调处理电梯安全管理中出现的矛盾和纠纷，组织和协调业主委员会等自治组织筹措电梯改造、修理、更新资金。
乡镇和街道职责
-/
def check_0b990ed5de5e_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法协助有关部门做好本辖区内电梯安全管理相关工作，及时协调处理电梯安全管理中出现的矛盾和纠纷，组织和协调业主委员会等自治组织筹措电梯改造、修理、更新资金", false⟩
theorem rule_0b990ed5de5e_3 (xs : List Entry) :
    review check_0b990ed5de5e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b990ed5de5e_3 x :=
  witness _ _
example : tests check_0b990ed5de5e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处应当维护社区稳定，协助市、县（区）人民政府市场监督管理部门督促相关单位及时采取措施消除隐患。
乡镇和街道职责
-/
def check_0b990ed5de5e_36 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "维护社区稳定，协助市、县（区）人民政府市场监督管理部门督促相关单位及时采取措施消除隐患", false⟩
theorem rule_0b990ed5de5e_36 (xs : List Entry) :
    review check_0b990ed5de5e_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b990ed5de5e_36 x :=
  witness _ _
example : tests check_0b990ed5de5e_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二十一条（节选）　任何单位或者个人不得非法阻挠粉煤灰的装卸、运输。
普遍禁止
-/
def check_9c8449e245f8_21 : Rule := ⟨.publicActors, "任何单位或者个人", "非法阻挠粉煤灰的装卸、运输", true⟩
theorem rule_9c8449e245f8_21 (xs : List Entry) :
    review check_9c8449e245f8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c8449e245f8_21 x :=
  witness _ _
example : tests check_9c8449e245f8_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第三十三条（节选）　任何组织和个人不得挪用、克扣职业教育经费。
普遍禁止
-/
def check_d4e08f31507b_33 : Rule := ⟨.publicActors, "任何组织和个人", "挪用、克扣职业教育经费", true⟩
theorem rule_d4e08f31507b_33 (xs : List Entry) :
    review check_d4e08f31507b_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4e08f31507b_33 x :=
  witness _ _
example : tests check_d4e08f31507b_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第八条（节选）　任何单位和个人不得在青山湖保护区内填湖造地。
普遍禁止
-/
def check_69694ad9599f_8 : Rule := ⟨.publicActors, "任何单位和个人", "在青山湖保护区内填湖造地", true⟩
theorem rule_69694ad9599f_8 (xs : List Entry) :
    review check_69694ad9599f_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_69694ad9599f_8 x :=
  witness _ _
example : tests check_69694ad9599f_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当依法做好本辖区内饮用水水源保护工作，配合有关部门做好饮用水水源保护监督管理工作。
乡镇和街道职责
-/
def check_acf80030145a_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法做好本辖区内饮用水水源保护工作，配合有关部门做好饮用水水源保护监督管理工作", false⟩
theorem rule_acf80030145a_7 (xs : List Entry) :
    review check_acf80030145a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_acf80030145a_7 x :=
  witness _ _
example : tests check_acf80030145a_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
