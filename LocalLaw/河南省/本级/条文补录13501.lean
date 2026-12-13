import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第三十一条（节选）　设区的市、县(市、区)、乡（镇）人民代表大会代表建议、批评和意见的办理工作，可以参照本办法执行。
参照依据与可比性记录
-/
def check_399f28a2a29b_31 : Rule :=
  ⟨"设区的市、县(市、区)、乡（镇）人民代表大会代表建议、批评和意见的办理工作，可以", "本办法", "执行", .reference⟩
theorem rule_399f28a2a29b_31 (e : Evidence) :
    documented check_399f28a2a29b_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_399f28a2a29b_31.matter = .yes ∧
      e.identified check_399f28a2a29b_31.basis = .yes ∧ e.fits check_399f28a2a29b_31.matter check_399f28a2a29b_31.basis = .yes ∧
      condition check_399f28a2a29b_31.mode e = true ∧ e.performed check_399f28a2a29b_31.basis check_399f28a2a29b_31.action = .yes :=
  documented_iff check_399f28a2a29b_31 e
example : tests check_399f28a2a29b_31 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第四十条（节选）　企业违法解除职工方协商代表劳动合同，扣发、降低职工方协商代表的工资、福利等劳动报酬，依照《中华人民共和国劳动合同法》处理。
转引依据与办理记录
-/
def check_1cd99d1303c2_40 : Rule :=
  ⟨"企业违法解除职工方协商代表劳动合同，扣发、降低职工方协商代表的工资、福利等劳动报酬，", "《中华人民共和国劳动合同法》", "处理", .direct⟩
theorem rule_1cd99d1303c2_40 (e : Evidence) :
    documented check_1cd99d1303c2_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_1cd99d1303c2_40.matter = .yes ∧
      e.identified check_1cd99d1303c2_40.basis = .yes ∧ e.fits check_1cd99d1303c2_40.matter check_1cd99d1303c2_40.basis = .yes ∧
      condition check_1cd99d1303c2_40.mode e = true ∧ e.performed check_1cd99d1303c2_40.basis check_1cd99d1303c2_40.action = .yes :=
  documented_iff check_1cd99d1303c2_40 e
example : tests check_1cd99d1303c2_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第四十三条（节选）　企业化管理的事业单位、民办非企业单位参照本条例进行工资集体协商。
参照依据与可比性记录
-/
def check_1cd99d1303c2_43 : Rule :=
  ⟨"企业化管理的事业单位、民办非企业单位", "本条例", "进行工资集体协商", .reference⟩
theorem rule_1cd99d1303c2_43 (e : Evidence) :
    documented check_1cd99d1303c2_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_1cd99d1303c2_43.matter = .yes ∧
      e.identified check_1cd99d1303c2_43.basis = .yes ∧ e.fits check_1cd99d1303c2_43.matter check_1cd99d1303c2_43.basis = .yes ∧
      condition check_1cd99d1303c2_43.mode e = true ∧ e.performed check_1cd99d1303c2_43.basis check_1cd99d1303c2_43.action = .yes :=
  documented_iff check_1cd99d1303c2_43 e
example : tests check_1cd99d1303c2_43 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第二十九条（节选）　本条例施行前省人民政府批准公布的省级历史文化名城的保护工作，参照本条例执行。
参照依据与可比性记录
-/
def check_053fc9e6f8cb_29 : Rule :=
  ⟨"本条例施行前省人民政府批准公布的省级历史文化名城的保护工作，", "本条例", "执行", .reference⟩
theorem rule_053fc9e6f8cb_29 (e : Evidence) :
    documented check_053fc9e6f8cb_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_053fc9e6f8cb_29.matter = .yes ∧
      e.identified check_053fc9e6f8cb_29.basis = .yes ∧ e.fits check_053fc9e6f8cb_29.matter check_053fc9e6f8cb_29.basis = .yes ∧
      condition check_053fc9e6f8cb_29.mode e = true ∧ e.performed check_053fc9e6f8cb_29.basis check_053fc9e6f8cb_29.action = .yes :=
  documented_iff check_053fc9e6f8cb_29 e
example : tests check_053fc9e6f8cb_29 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河南省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d4546a37067f
原文节选
第九条（节选）　设区的市、县（市、区）人民代表大会及其常务委员会选举或者任命、决定任命、批准任命、通过的国家工作人员，乡（镇）人民代表大会选举产生的国家工作人员，以及设区的市、县（市、区）人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，宪法宣誓的具体组织办法和程序，参照本办法执行。
参照依据与可比性记录
-/
def check_31696aa1c56c_9 : Rule :=
  ⟨"设区的市、县（市、区）人民代表大会及其常务委员会选举或者任命、决定任命、批准任命、通过的国家工作人员，乡（镇）人民代表大会选举产生的国家工作人员，以及设区的市、县（市、区）人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，宪法宣誓的具体组织办法和程序，", "本办法", "执行", .reference⟩
theorem rule_31696aa1c56c_9 (e : Evidence) :
    documented check_31696aa1c56c_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_31696aa1c56c_9.matter = .yes ∧
      e.identified check_31696aa1c56c_9.basis = .yes ∧ e.fits check_31696aa1c56c_9.matter check_31696aa1c56c_9.basis = .yes ∧
      condition check_31696aa1c56c_9.mode e = true ∧ e.performed check_31696aa1c56c_9.basis check_31696aa1c56c_9.action = .yes :=
  documented_iff check_31696aa1c56c_9 e
example : tests check_31696aa1c56c_9 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十八条（节选）　土地使用权和地上建筑物、其他附着物所有权分割转让的，应经县级以上人民政府土地管理部门和房产管理部门批准，并依照本规定第六条第二款规定办理过户手续和权属变更登记。
转引依据与办理记录
-/
def check_169e13b00238_28 : Rule :=
  ⟨"土地使用权和地上建筑物、其他附着物所有权分割转让的，应经县级以上人民政府土地管理部门和房产管理部门批准，并", "本规定第六条第二款规定", "办理过户手续和权属变更登记", .direct⟩
theorem rule_169e13b00238_28 (e : Evidence) :
    documented check_169e13b00238_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_169e13b00238_28.matter = .yes ∧
      e.identified check_169e13b00238_28.basis = .yes ∧ e.fits check_169e13b00238_28.matter check_169e13b00238_28.basis = .yes ∧
      condition check_169e13b00238_28.mode e = true ∧ e.performed check_169e13b00238_28.basis check_169e13b00238_28.action = .yes :=
  documented_iff check_169e13b00238_28 e
example : tests check_169e13b00238_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第九条（节选）　本省的归国华侨联合会依照其章程开展活动，维护归侨、侨眷的合法权益。
转引依据与办理记录
-/
def check_89606e9ec8ea_9 : Rule :=
  ⟨"本省的归国华侨联合会", "其章程", "开展活动，维护归侨、侨眷的合法权益", .direct⟩
theorem rule_89606e9ec8ea_9 (e : Evidence) :
    documented check_89606e9ec8ea_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_89606e9ec8ea_9.matter = .yes ∧
      e.identified check_89606e9ec8ea_9.basis = .yes ∧ e.fits check_89606e9ec8ea_9.matter check_89606e9ec8ea_9.basis = .yes ∧
      condition check_89606e9ec8ea_9.mode e = true ∧ e.performed check_89606e9ec8ea_9.basis check_89606e9ec8ea_9.action = .yes :=
  documented_iff check_89606e9ec8ea_9 e
example : tests check_89606e9ec8ea_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第四十四条（节选）　违反本条例规定的行为，按照有关法律、法规的规定予以处理。
转引依据与办理记录
-/
def check_e57ef731a3a7_44 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、法规的规定", "予以处理", .direct⟩
theorem rule_e57ef731a3a7_44 (e : Evidence) :
    documented check_e57ef731a3a7_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_e57ef731a3a7_44.matter = .yes ∧
      e.identified check_e57ef731a3a7_44.basis = .yes ∧ e.fits check_e57ef731a3a7_44.matter check_e57ef731a3a7_44.basis = .yes ∧
      condition check_e57ef731a3a7_44.mode e = true ∧ e.performed check_e57ef731a3a7_44.basis check_e57ef731a3a7_44.action = .yes :=
  documented_iff check_e57ef731a3a7_44 e
example : tests check_e57ef731a3a7_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第十七条（节选）　经济困难标准参照法律援助实施地最低工资标准执行。
参照依据与可比性记录
-/
def check_72ee10df47e5_17 : Rule :=
  ⟨"经济困难标准", "法律援助实施地最低工资标准", "执行", .reference⟩
theorem rule_72ee10df47e5_17 (e : Evidence) :
    documented check_72ee10df47e5_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_72ee10df47e5_17.matter = .yes ∧
      e.identified check_72ee10df47e5_17.basis = .yes ∧ e.fits check_72ee10df47e5_17.matter check_72ee10df47e5_17.basis = .yes ∧
      condition check_72ee10df47e5_17.mode e = true ∧ e.performed check_72ee10df47e5_17.basis check_72ee10df47e5_17.action = .yes :=
  documented_iff check_72ee10df47e5_17 e
example : tests check_72ee10df47e5_17 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第五十九条（节选）　消费者协会工作人员不履行职责或者偏袒、包庇侵害消费者合法权益的经营者的，由其所在的消费者协会依据章程和有关规定处理。
转引依据与办理记录
-/
def check_c45a9b0f604d_59 : Rule :=
  ⟨"消费者协会工作人员不履行职责或者偏袒、包庇侵害消费者合法权益的经营者的，由其所在的消费者协会", "章程和有关规定", "处理", .direct⟩
theorem rule_c45a9b0f604d_59 (e : Evidence) :
    documented check_c45a9b0f604d_59 e = true ↔ e.sameVersion = true ∧ e.inScope check_c45a9b0f604d_59.matter = .yes ∧
      e.identified check_c45a9b0f604d_59.basis = .yes ∧ e.fits check_c45a9b0f604d_59.matter check_c45a9b0f604d_59.basis = .yes ∧
      condition check_c45a9b0f604d_59.mode e = true ∧ e.performed check_c45a9b0f604d_59.basis check_c45a9b0f604d_59.action = .yes :=
  documented_iff check_c45a9b0f604d_59 e
example : tests check_c45a9b0f604d_59 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第六十七条（节选）　利用物业共用部位、共用设施设备产生的收入，在扣除合理成本之后，属于全体业主所有，主要用于补充专项维修资金，也可以按照业主大会的决定使用。
转引依据与办理记录
-/
def check_f97e84ca3def_67 : Rule :=
  ⟨"利用物业共用部位、共用设施设备产生的收入，在扣除合理成本之后，属于全体业主所有，主要用于补充专项维修资金，也可以", "业主大会的决定", "使用", .direct⟩
theorem rule_f97e84ca3def_67 (e : Evidence) :
    documented check_f97e84ca3def_67 e = true ↔ e.sameVersion = true ∧ e.inScope check_f97e84ca3def_67.matter = .yes ∧
      e.identified check_f97e84ca3def_67.basis = .yes ∧ e.fits check_f97e84ca3def_67.matter check_f97e84ca3def_67.basis = .yes ∧
      condition check_f97e84ca3def_67.mode e = true ∧ e.performed check_f97e84ca3def_67.basis check_f97e84ca3def_67.action = .yes :=
  documented_iff check_f97e84ca3def_67 e
example : tests check_f97e84ca3def_67 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第四十三条（节选）　牛、羊、鸡、鸭等定点屠宰，参照生猪定点屠宰的有关规定依法颁发定点屠宰证书和定点屠宰标志牌。
参照依据与可比性记录
-/
def check_f4d2cdaac189_43 : Rule :=
  ⟨"牛、羊、鸡、鸭等定点屠宰，", "生猪定点屠宰的有关规定", "依法颁发定点屠宰证书和定点屠宰标志牌", .reference⟩
theorem rule_f4d2cdaac189_43 (e : Evidence) :
    documented check_f4d2cdaac189_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_f4d2cdaac189_43.matter = .yes ∧
      e.identified check_f4d2cdaac189_43.basis = .yes ∧ e.fits check_f4d2cdaac189_43.matter check_f4d2cdaac189_43.basis = .yes ∧
      condition check_f4d2cdaac189_43.mode e = true ∧ e.performed check_f4d2cdaac189_43.basis check_f4d2cdaac189_43.action = .yes :=
  documented_iff check_f4d2cdaac189_43 e
example : tests check_f4d2cdaac189_43 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第七条（节选）　县级以上科学技术协会机关工作人员参照国家公务员制度进行管理。
参照依据与可比性记录
-/
def check_4fce27b38f0f_7 : Rule :=
  ⟨"县级以上科学技术协会机关工作人员", "国家公务员制度", "进行管理", .reference⟩
theorem rule_4fce27b38f0f_7 (e : Evidence) :
    documented check_4fce27b38f0f_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_4fce27b38f0f_7.matter = .yes ∧
      e.identified check_4fce27b38f0f_7.basis = .yes ∧ e.fits check_4fce27b38f0f_7.matter check_4fce27b38f0f_7.basis = .yes ∧
      condition check_4fce27b38f0f_7.mode e = true ∧ e.performed check_4fce27b38f0f_7.basis check_4fce27b38f0f_7.action = .yes :=
  documented_iff check_4fce27b38f0f_7 e
example : tests check_4fce27b38f0f_7 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第五十一条（节选）　省人民政府设立科学技术进步奖，科学技术星火奖，必要时按照规定的程序设立其他科学技术奖。
转引依据与办理记录
-/
def check_5f8c0b41b568_51 : Rule :=
  ⟨"省人民政府设立科学技术进步奖，科学技术星火奖，必要时", "规定的程序", "设立其他科学技术奖", .direct⟩
theorem rule_5f8c0b41b568_51 (e : Evidence) :
    documented check_5f8c0b41b568_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_5f8c0b41b568_51.matter = .yes ∧
      e.identified check_5f8c0b41b568_51.basis = .yes ∧ e.fits check_5f8c0b41b568_51.matter check_5f8c0b41b568_51.basis = .yes ∧
      condition check_5f8c0b41b568_51.mode e = true ∧ e.performed check_5f8c0b41b568_51.basis check_5f8c0b41b568_51.action = .yes :=
  documented_iff check_5f8c0b41b568_51 e
example : tests check_5f8c0b41b568_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第三十五条（节选）　省人民政府可根据本条例制定实施办法。
转引依据与办理记录
-/
def check_4b98b7353f48_35 : Rule :=
  ⟨"省人民政府可", "本条例", "制定实施办法", .direct⟩
theorem rule_4b98b7353f48_35 (e : Evidence) :
    documented check_4b98b7353f48_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_4b98b7353f48_35.matter = .yes ∧
      e.identified check_4b98b7353f48_35.basis = .yes ∧ e.fits check_4b98b7353f48_35.matter check_4b98b7353f48_35.basis = .yes ∧
      condition check_4b98b7353f48_35.mode e = true ∧ e.performed check_4b98b7353f48_35.basis check_4b98b7353f48_35.action = .yes :=
  documented_iff check_4b98b7353f48_35 e
example : tests check_4b98b7353f48_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十五条（节选）　对见义勇为牺牲人员，符合烈士评定条件的，依法评定为烈士，其遗属按照《烈士褒扬条例》享受相应待遇。
转引依据与办理记录
-/
def check_2ddc3bb664dd_25 : Rule :=
  ⟨"对见义勇为牺牲人员，符合烈士评定条件的，依法评定为烈士，其遗属", "《烈士褒扬条例》", "享受相应待遇", .direct⟩
theorem rule_2ddc3bb664dd_25 (e : Evidence) :
    documented check_2ddc3bb664dd_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_2ddc3bb664dd_25.matter = .yes ∧
      e.identified check_2ddc3bb664dd_25.basis = .yes ∧ e.fits check_2ddc3bb664dd_25.matter check_2ddc3bb664dd_25.basis = .yes ∧
      condition check_2ddc3bb664dd_25.mode e = true ∧ e.performed check_2ddc3bb664dd_25.basis check_2ddc3bb664dd_25.action = .yes :=
  documented_iff check_2ddc3bb664dd_25 e
example : tests check_2ddc3bb664dd_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
